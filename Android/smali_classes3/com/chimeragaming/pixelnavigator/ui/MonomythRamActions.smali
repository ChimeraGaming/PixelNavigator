.class public final Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;
.super Ljava/lang/Object;
.source "MonomythRamActions.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Memory;,
        Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$BatchMemory;,
        Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;,
        Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;,
        Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Write;
    }
.end annotation


# static fields
.field private static final ACTION_LOCK:Ljava/lang/Object;

.field private static final BAG:J = 0x203c18cL

.field private static final CAPACITY:[I

.field private static final COUNT:J = 0x2025905L

.field private static final IMPORTANT:[J

.field private static final ITEMS:J = 0x89f15ccL

.field private static final OFFSETS:[I

.field private static final PARTY:J = 0x2025908L

.field private static final SAVES:J = 0x3001240L


# instance fields
.field private final memory:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Memory;

.field private starterRomVerified:Z

.field private starterSave2:J


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 11
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->ACTION_LOCK:Ljava/lang/Object;

    .line 13
    const/16 v0, 0x8

    new-array v1, v0, [I

    fill-array-data v1, :array_0

    sput-object v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->CAPACITY:[I

    new-array v0, v0, [I

    fill-array-data v0, :array_1

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->OFFSETS:[I

    .line 15
    const/4 v0, 0x7

    new-array v0, v0, [J

    fill-array-data v0, :array_2

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->IMPORTANT:[J

    return-void

    :array_0
    .array-data 4
        0x32
        0x32
        0x32
        0x32
        0x3b
        0x3d
        0x28
        0x1e
    .end array-data

    :array_1
    .array-data 4
        0x49c
        0x564
        0x6f4
        0x62c
        0x85c
        0x948
        0x7bc
        0xa3c
    .end array-data

    :array_2
    .array-data 8
        0x0
        0x500000000000000L
        0x0
        0x0
        0x100000000000000L
        -0x1
        0x5ff3ff01026100ffL    # 1.6756499427324726E154
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 19
    const-string p1, "com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient"

    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Class;

    invoke-virtual {p1, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p1

    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->clientMemory(Ljava/lang/Object;Z)Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Memory;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;-><init>(Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Memory;)V

    return-void
.end method

.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Memory;)V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->memory:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Memory;

    return-void
.end method

.method static synthetic access$000(Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 8
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->guard()V

    return-void
.end method

.method static synthetic access$100(Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;JI)[B
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 8
    invoke-direct {p0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->read(JI)[B

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1000([BIII)V
    .locals 0

    .line 8
    invoke-static {p0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->removeSlots([BIII)V

    return-void
.end method

.method static synthetic access$1100([BIIII)V
    .locals 0

    .line 8
    invoke-static {p0, p1, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->addSlots([BIIII)V

    return-void
.end method

.method static synthetic access$1200(Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;)Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Memory;
    .locals 0

    .line 8
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->memory:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Memory;

    return-object p0
.end method

.method static synthetic access$200([BI)J
    .locals 0

    .line 8
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->word([BI)J

    move-result-wide p0

    return-wide p0
.end method

.method static synthetic access$300(JI)Z
    .locals 0

    .line 8
    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->ram(JI)Z

    move-result p0

    return p0
.end method

.method static synthetic access$400([BI)I
    .locals 0

    .line 8
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->u([BI)I

    move-result p0

    return p0
.end method

.method static synthetic access$500([BI)I
    .locals 0

    .line 8
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->half([BI)I

    move-result p0

    return p0
.end method

.method static synthetic access$600()[I
    .locals 1

    .line 8
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->OFFSETS:[I

    return-object v0
.end method

.method static synthetic access$700()[I
    .locals 1

    .line 8
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->CAPACITY:[I

    return-object v0
.end method

.method static synthetic access$800(Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;I)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 8
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->pocket(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$900([BII)I
    .locals 0

    .line 8
    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->index([BII)I

    move-result p0

    return p0
.end method

.method private static addSlots([BIIII)V
    .locals 5

    .line 100
    const/4 v0, 0x1

    if-lt p2, v0, :cond_5

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_1

    if-lez p2, :cond_1

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->half([BI)I

    move-result v2

    if-ne v2, p1, :cond_0

    add-int/lit8 v2, v1, 0x2

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->half([BI)I

    move-result v3

    xor-int/2addr v3, p3

    sub-int v4, p4, v3

    invoke-static {v0, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-static {v4, p2}, Ljava/lang/Math;->min(II)I

    move-result v4

    add-int/2addr v3, v4

    xor-int/2addr v3, p3

    invoke-static {p0, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->half([BII)V

    sub-int/2addr p2, v4

    :cond_0
    add-int/lit8 v1, v1, 0x4

    goto :goto_0

    :cond_1
    :goto_1
    array-length v1, p0

    if-ge v0, v1, :cond_3

    if-lez p2, :cond_3

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->half([BI)I

    move-result v1

    if-nez v1, :cond_2

    invoke-static {p4, p2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {p0, v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->half([BII)V

    add-int/lit8 v2, v0, 0x2

    xor-int v3, v1, p3

    invoke-static {p0, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->half([BII)V

    sub-int/2addr p2, v1

    :cond_2
    add-int/lit8 v0, v0, 0x4

    goto :goto_1

    :cond_3
    if-gtz p2, :cond_4

    return-void

    :cond_4
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "That pouch is full."

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_5
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Invalid item quantity."

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static canToss(I)Z
    .locals 5

    .line 99
    if-lez p0, :cond_1

    const/16 v0, 0x1be

    if-gt p0, v0, :cond_1

    const/4 v0, 0x1

    if-eq p0, v0, :cond_1

    const/16 v1, 0x19b

    if-lt p0, v1, :cond_0

    const/16 v1, 0x19d

    if-le p0, v1, :cond_1

    :cond_0
    const/16 v1, 0x1bd

    if-eq p0, v1, :cond_1

    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->IMPORTANT:[J

    ushr-int/lit8 v2, p0, 0x6

    aget-wide v2, v1, v2

    and-int/lit8 p0, p0, 0x3f

    ushr-long v1, v2, p0

    const-wide/16 v3, 0x1

    and-long/2addr v1, v3

    const-wide/16 v3, 0x0

    cmp-long p0, v1, v3

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static canUseOnParty(I)Z
    .locals 1

    .line 105
    const/16 v0, 0x20

    if-lt p0, v0, :cond_0

    const/16 v0, 0x30

    if-le p0, v0, :cond_4

    :cond_0
    const/16 v0, 0x35

    if-lt p0, v0, :cond_1

    const/16 v0, 0x3a

    if-le p0, v0, :cond_4

    :cond_1
    const/16 v0, 0x3f

    if-eq p0, v0, :cond_4

    const/16 v0, 0x40

    if-eq p0, v0, :cond_4

    const/16 v0, 0x41

    if-eq p0, v0, :cond_4

    const/16 v0, 0x42

    if-eq p0, v0, :cond_4

    const/16 v0, 0x85

    if-lt p0, v0, :cond_2

    const/16 v0, 0x8b

    if-le p0, v0, :cond_4

    :cond_2
    const/16 v0, 0x8d

    if-eq p0, v0, :cond_4

    const/16 v0, 0x8e

    if-ne p0, v0, :cond_3

    goto :goto_0

    :cond_3
    const/4 p0, 0x0

    goto :goto_1

    :cond_4
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method private static clientMemory(Ljava/lang/Object;Z)Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Memory;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 30
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    sget-object v1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v1, v2}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "read"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    sget-object v1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const-class v2, [B

    filled-new-array {v1, v2}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "write"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Class;

    const-string v2, "close"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v9

    .line 31
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "readBatch"

    const-class v2, Ljava/util/List;

    sget-object v3, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {v2, v3}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const/4 v0, 0x0

    :goto_0
    move-object v6, v0

    .line 32
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$1;

    move-object v3, v0

    move-object v5, p0

    move v8, p1

    invoke-direct/range {v3 .. v9}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$1;-><init>(Ljava/lang/reflect/Method;Ljava/lang/Object;Ljava/lang/reflect/Method;Ljava/lang/reflect/Method;ZLjava/lang/reflect/Method;)V

    return-object v0
.end method

.method private static compact([BI)V
    .locals 4

    .line 96
    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    :goto_0
    array-length v3, p0

    if-ge v1, v3, :cond_2

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->half([BI)I

    move-result v3

    if-eqz v3, :cond_1

    if-eq v2, v1, :cond_0

    const/4 v3, 0x4

    invoke-static {p0, v1, p0, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_0
    add-int/lit8 v2, v2, 0x4

    :cond_1
    add-int/lit8 v1, v1, 0x4

    goto :goto_0

    :cond_2
    :goto_1
    array-length v1, p0

    if-ge v2, v1, :cond_3

    invoke-static {p0, v2, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->half([BII)V

    add-int/lit8 v1, v2, 0x2

    invoke-static {p0, v1, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->half([BII)V

    add-int/lit8 v2, v2, 0x4

    goto :goto_1

    :cond_3
    return-void
.end method

.method private static compactRegistered([I)V
    .locals 6

    .line 103
    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    :goto_0
    if-ge v2, v0, :cond_1

    aget v4, p0, v2

    if-eqz v4, :cond_0

    add-int/lit8 v5, v3, 0x1

    aput v4, p0, v3

    move v3, v5

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    array-length v0, p0

    if-ge v3, v0, :cond_2

    add-int/lit8 v0, v3, 0x1

    aput v1, p0, v3

    move v3, v0

    goto :goto_1

    :cond_2
    return-void
.end method

.method private effect(I)[B
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 106
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->canUseOnParty(I)Z

    move-result v0

    const-string v1, "This item needs its native game action."

    if-eqz v0, :cond_2

    add-int/lit8 p1, p1, -0x20

    int-to-long v2, p1

    const-wide/16 v4, 0x4

    mul-long/2addr v2, v4

    const-wide/32 v4, 0x84f50d0

    add-long/2addr v2, v4

    const/4 p1, 0x4

    invoke-direct {p0, v2, v3, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->read(JI)[B

    move-result-object v0

    const/4 v2, 0x0

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->word([BI)J

    move-result-wide v3

    const/4 v0, 0x7

    invoke-static {v3, v4, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->rom(JI)Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-direct {p0, v3, v4, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->read(JI)[B

    move-result-object v0

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->u([BI)I

    move-result v2

    if-nez v2, :cond_0

    const/4 v2, 0x1

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->u([BI)I

    move-result v2

    if-nez v2, :cond_0

    const/4 v2, 0x2

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->u([BI)I

    move-result v2

    if-nez v2, :cond_0

    const/4 v2, 0x5

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->u([BI)I

    move-result v2

    if-nez v2, :cond_0

    const/4 v2, 0x3

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->u([BI)I

    move-result v2

    and-int/lit8 v2, v2, -0x40

    if-nez v2, :cond_0

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->u([BI)I

    move-result p1

    and-int/lit8 p1, p1, -0x5d

    if-nez p1, :cond_0

    return-object v0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Native item effect unavailable."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private guard()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 46
    const-wide/32 v0, 0x80000ac

    const/4 v2, 0x4

    invoke-direct {p0, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->read(JI)[B

    move-result-object v0

    new-array v1, v2, [B

    fill-array-data v1, :array_0

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_1

    const-wide/32 v0, 0x8056d3a

    const/16 v3, 0x10

    invoke-direct {p0, v0, v1, v3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->read(JI)[B

    move-result-object v0

    new-array v1, v3, [B

    fill-array-data v1, :array_1

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 47
    const-wide/32 v0, 0x2020600

    const/16 v3, 0x28

    invoke-direct {p0, v0, v1, v3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->read(JI)[B

    move-result-object v0

    const-wide/32 v3, 0x203bf64

    invoke-direct {p0, v3, v4, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->read(JI)[B

    move-result-object v1

    .line 48
    const/4 v2, 0x1

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->u([BI)I

    move-result v2

    and-int/lit8 v2, v2, 0x22

    if-nez v2, :cond_0

    const/16 v2, 0x18

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->word([BI)J

    move-result-wide v2

    const-wide/32 v4, 0x8076971

    cmp-long v2, v2, v4

    if-nez v2, :cond_0

    const/16 v2, 0x1c

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->word([BI)J

    move-result-wide v2

    const-wide/32 v4, 0x8076c7d

    cmp-long v0, v2, v4

    if-nez v0, :cond_0

    const/4 v0, 0x0

    invoke-static {v1, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->u([BI)I

    move-result v0

    const/4 v2, 0x2

    if-ne v0, v2, :cond_0

    const/4 v0, 0x3

    invoke-static {v1, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->u([BI)I

    move-result v0

    if-nez v0, :cond_0

    .line 49
    return-void

    .line 48
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Wait for the field and close the game\'s menu or dialogue."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 46
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "This Monomyth cartridge version is unavailable."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :array_0
    .array-data 1
        0x4dt
        0x4ft
        0x4et
        0x45t
    .end array-data

    :array_1
    .array-data 1
        0x62t
        0x68t
        0x23t
        0x68t
        -0x2et
        0x20t
        -0x40t
        0x0t
        0x58t
        0x40t
        0x7t
        0x21t
        -0x38t
        0x41t
        0x15t
        0x18t
    .end array-data
.end method

.method private static half([BI)I
    .locals 1

    .line 39
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->u([BI)I

    move-result v0

    add-int/lit8 p1, p1, 0x1

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->u([BI)I

    move-result p0

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method private static half([BII)V
    .locals 1

    .line 41
    int-to-byte v0, p2

    aput-byte v0, p0, p1

    add-int/lit8 p1, p1, 0x1

    ushr-int/lit8 p2, p2, 0x8

    int-to-byte p2, p2

    aput-byte p2, p0, p1

    return-void
.end method

.method private static index([BII)I
    .locals 2

    .line 94
    const/4 v0, 0x0

    :goto_0
    array-length v1, p0

    if-ge v0, v1, :cond_1

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->half([BI)I

    move-result v1

    if-ne v1, p1, :cond_0

    return v0

    :cond_0
    add-int/2addr v0, p2

    goto :goto_0

    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method private item(I)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 92
    const/4 v0, 0x1

    if-lt p1, v0, :cond_0

    const/16 v0, 0x1be

    if-gt p1, v0, :cond_0

    int-to-long v0, p1

    const-wide/16 v2, 0x20

    mul-long/2addr v0, v2

    const-wide/32 v2, 0x89f15cc

    add-long/2addr v0, v2

    const/16 p1, 0x20

    invoke-direct {p0, v0, v1, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->read(JI)[B

    move-result-object p1

    return-object p1

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Unknown native item."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static synthetic lambda$starterPoller$0(Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 25
    invoke-virtual {p3}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "invoke"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    if-eqz p4, :cond_0

    array-length p2, p4

    if-ne p2, v1, :cond_0

    sget-object p2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    aget-object p3, p4, v2

    invoke-virtual {p2, p3}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    :try_start_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->enforceStarter()Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    :cond_0
    :goto_0
    return-object p1

    .line 26
    :cond_1
    invoke-virtual {p3}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p0

    const-string p1, "hashCode"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    invoke-static {p2}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :cond_2
    invoke-virtual {p3}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p0

    const-string p1, "equals"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4

    aget-object p0, p4, v2

    if-ne p2, p0, :cond_3

    goto :goto_1

    :cond_3
    move v1, v2

    :goto_1
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :cond_4
    const-string p0, "Monomyth native shiny starter"

    return-object p0
.end method

.method private pocket(I)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 93
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->item(I)[B

    move-result-object p1

    const/4 v0, 0x3

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->u([BI)I

    move-result p1

    ushr-int/2addr p1, v0

    const/4 v0, 0x1

    if-lt p1, v0, :cond_0

    const/16 v1, 0x8

    if-gt p1, v1, :cond_0

    sub-int/2addr p1, v0

    return p1

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Unknown native item pouch."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static quantity([BII)I
    .locals 3

    .line 95
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    array-length v2, p0

    if-ge v0, v2, :cond_1

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->half([BI)I

    move-result v2

    if-ne v2, p1, :cond_0

    add-int/lit8 v2, v0, 0x2

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->half([BI)I

    move-result v2

    xor-int/2addr v2, p2

    add-int/2addr v1, v2

    :cond_0
    add-int/lit8 v0, v0, 0x4

    goto :goto_0

    :cond_1
    return v1
.end method

.method private static ram(JI)Z
    .locals 2

    .line 43
    const-wide/32 v0, 0x2000000

    cmp-long v0, p0, v0

    if-ltz v0, :cond_0

    int-to-long v0, p2

    add-long/2addr p0, v0

    const-wide/32 v0, 0x2040000

    cmp-long p0, p0, v0

    if-gtz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private read(JI)[B
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 36
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->memory:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Memory;

    invoke-interface {v0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Memory;->read(JI)[B

    move-result-object p1

    if-eqz p1, :cond_0

    array-length p2, p1

    if-ne p2, p3, :cond_0

    return-object p1

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Waiting for Monomyth game data."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private readBatch([J[I)[[B
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 37
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->memory:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Memory;

    instance-of v0, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$BatchMemory;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->memory:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Memory;

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$BatchMemory;

    invoke-interface {v0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$BatchMemory;->read([J[I)[[B

    move-result-object v0

    goto :goto_1

    :cond_0
    array-length v0, p1

    new-array v2, v0, [[B

    move v3, v1

    :goto_0
    if-ge v3, v0, :cond_1

    aget-wide v4, p1, v3

    aget v6, p2, v3

    invoke-direct {p0, v4, v5, v6}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->read(JI)[B

    move-result-object v4

    aput-object v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    move-object v0, v2

    :goto_1
    const-string v2, "Waiting for Monomyth game data."

    if-eqz v0, :cond_4

    array-length v3, v0

    array-length p1, p1

    if-ne v3, p1, :cond_4

    :goto_2
    array-length p1, v0

    if-ge v1, p1, :cond_3

    aget-object p1, v0, v1

    if-eqz p1, :cond_2

    aget-object p1, v0, v1

    array-length p1, p1

    aget v3, p2, v1

    if-ne p1, v3, :cond_2

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3
    return-object v0

    :cond_4
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static registered(Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;[I)V
    .locals 4

    .line 102
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->registered:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;->after:[B

    const/4 v1, 0x0

    aget v2, p1, v1

    invoke-static {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->half([BII)V

    const/4 v0, 0x1

    :goto_0
    const/16 v1, 0x8

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->registeredExtra:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;->after:[B

    add-int/lit8 v2, v0, -0x1

    mul-int/lit8 v2, v2, 0x2

    aget v3, p1, v0

    invoke-static {v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->half([BII)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private static registered(Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;)[I
    .locals 5

    .line 101
    const/16 v0, 0x8

    new-array v1, v0, [I

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->registered:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;->after:[B

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->half([BI)I

    move-result v2

    aput v2, v1, v3

    const/4 v2, 0x1

    :goto_0
    if-ge v2, v0, :cond_0

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->registeredExtra:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;->after:[B

    add-int/lit8 v4, v2, -0x1

    mul-int/lit8 v4, v4, 0x2

    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->half([BI)I

    move-result v3

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method private static removeSlots([BIII)V
    .locals 6

    .line 97
    const/4 v0, 0x1

    if-lt p2, v0, :cond_3

    invoke-static {p0, p1, p3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->quantity([BII)I

    move-result v0

    if-gt p2, v0, :cond_3

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_2

    if-lez p2, :cond_2

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->half([BI)I

    move-result v2

    if-ne v2, p1, :cond_1

    add-int/lit8 v2, v1, 0x2

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->half([BI)I

    move-result v3

    xor-int/2addr v3, p3

    invoke-static {v3, p2}, Ljava/lang/Math;->min(II)I

    move-result v4

    sub-int v5, v3, v4

    xor-int/2addr v5, p3

    invoke-static {p0, v2, v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->half([BII)V

    if-ne v4, v3, :cond_0

    invoke-static {p0, v1, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->half([BII)V

    :cond_0
    sub-int/2addr p2, v4

    :cond_1
    add-int/lit8 v1, v1, 0x4

    goto :goto_0

    :cond_2
    invoke-static {p0, p3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->compact([BI)V

    return-void

    :cond_3
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "That item quantity changed."

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static removeStack([BIIII)V
    .locals 6

    .line 98
    ushr-int/lit8 v0, p3, 0x10

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    const v2, 0xffff

    and-int/2addr p3, v2

    const-string v2, "That item quantity changed."

    if-lt p2, v1, :cond_4

    if-gt p2, p3, :cond_4

    const/4 v1, 0x0

    move v3, v1

    :goto_0
    array-length v4, p0

    if-ge v3, v4, :cond_3

    if-ltz v0, :cond_0

    div-int/lit8 v4, v3, 0x4

    if-ne v4, v0, :cond_2

    :cond_0
    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->half([BI)I

    move-result v4

    if-ne v4, p1, :cond_2

    add-int/lit8 v4, v3, 0x2

    invoke-static {p0, v4}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->half([BI)I

    move-result v5

    xor-int/2addr v5, p4

    if-ne v5, p3, :cond_2

    sub-int p1, p3, p2

    xor-int/2addr p1, p4

    invoke-static {p0, v4, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->half([BII)V

    if-ne p2, p3, :cond_1

    invoke-static {p0, v3, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->half([BII)V

    :cond_1
    invoke-static {p0, p4}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->compact([BI)V

    return-void

    :cond_2
    add-int/lit8 v3, v3, 0x4

    goto :goto_0

    :cond_3
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_4
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static rom(JI)Z
    .locals 2

    .line 44
    const-wide/32 v0, 0x8000000

    cmp-long v0, p0, v0

    if-ltz v0, :cond_0

    int-to-long v0, p2

    add-long/2addr p0, v0

    const-wide/32 v0, 0xa000000

    cmp-long p0, p0, v0

    if-gtz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private starterContext([B[B[B)Z
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 129
    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->u([BI)I

    move-result v1

    and-int/lit8 v1, v1, 0x22

    const/4 v2, 0x0

    if-nez v1, :cond_7

    const/16 v1, 0x18

    invoke-static {p1, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->word([BI)J

    move-result-wide v3

    const-wide/32 v5, 0x8076971

    cmp-long v1, v3, v5

    if-nez v1, :cond_7

    const/16 v1, 0x1c

    invoke-static {p1, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->word([BI)J

    move-result-wide v3

    const-wide/32 v5, 0x8076c7d

    cmp-long p1, v3, v5

    if-eqz p1, :cond_0

    goto/16 :goto_2

    .line 130
    :cond_0
    invoke-static {p2, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->u([BI)I

    move-result p1

    const/4 v1, 0x3

    const/4 v3, 0x2

    if-ne p1, v3, :cond_1

    invoke-static {p2, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->u([BI)I

    move-result p1

    if-nez p1, :cond_1

    return v0

    .line 131
    :cond_1
    invoke-static {p3, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->word([BI)J

    move-result-wide v4

    const/16 p1, 0x10

    invoke-static {v4, v5, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->ram(JI)Z

    move-result p1

    if-eqz p1, :cond_6

    const-wide/32 v6, 0x2025905

    invoke-direct {p0, v6, v7, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->read(JI)[B

    move-result-object p1

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->u([BI)I

    move-result p1

    if-eq p1, v0, :cond_2

    goto :goto_1

    :cond_2
    const-wide/16 v6, 0x8

    add-long/2addr v4, v6

    invoke-direct {p0, v4, v5, v3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->read(JI)[B

    move-result-object p1

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->u([BI)I

    move-result p3

    const/16 v3, 0x20

    if-ne p3, v3, :cond_6

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->u([BI)I

    move-result p1

    if-nez p1, :cond_6

    invoke-static {p2, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->u([BI)I

    move-result p1

    if-eq p1, v0, :cond_3

    goto :goto_1

    .line 132
    :cond_3
    const-wide/32 p1, 0x203bf70

    const/4 p3, 0x4

    invoke-direct {p0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->read(JI)[B

    move-result-object p1

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->word([BI)J

    move-result-wide p1

    const-wide/32 v3, 0x8299c57

    cmp-long p3, p1, v3

    if-eqz p3, :cond_5

    const-wide/32 v3, 0x8299c58

    cmp-long p3, p1, v3

    if-eqz p3, :cond_5

    const-wide/32 v3, 0x82e46d0

    cmp-long p3, p1, v3

    if-eqz p3, :cond_5

    const-wide/32 v3, 0x82e46d1

    cmp-long p3, p1, v3

    if-eqz p3, :cond_5

    const-wide/32 v3, 0x82e474e

    cmp-long p3, p1, v3

    if-eqz p3, :cond_5

    const-wide/32 v3, 0x82e47b0

    cmp-long p3, p1, v3

    if-eqz p3, :cond_5

    const-wide/32 v3, 0x82e47e9

    cmp-long p3, p1, v3

    if-eqz p3, :cond_5

    const-wide/32 v3, 0x82e48bc

    cmp-long p1, p1, v3

    if-nez p1, :cond_4

    goto :goto_0

    :cond_4
    move v0, v2

    :cond_5
    :goto_0
    return v0

    .line 131
    :cond_6
    :goto_1
    return v2

    .line 129
    :cond_7
    :goto_2
    return v2
.end method

.method public static starterPoller(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 23
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->withClient(Ljava/lang/Object;)Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;

    move-result-object p0

    const-string v0, "kotlin.jvm.functions.Function1"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "kotlin.Unit"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "INSTANCE"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 24
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v0

    new-instance v3, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$$ExternalSyntheticLambda0;-><init>(Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;Ljava/lang/Object;)V

    invoke-static {v2, v0, v3}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static swap([BIII)V
    .locals 5

    .line 104
    const/4 v0, 0x0

    :goto_0
    if-ge v0, p3, :cond_0

    add-int v1, p1, v0

    aget-byte v2, p0, v1

    add-int v3, p2, v0

    aget-byte v4, p0, v3

    aput-byte v4, p0, v1

    aput-byte v2, p0, v3

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private static u([BI)I
    .locals 0

    .line 38
    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    return p0
.end method

.method private use(Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;ILcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;II)V
    .locals 22
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 108
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    invoke-virtual/range {p1 .. p2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->secure(I)[B

    move-result-object v6

    invoke-direct {v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->effect(I)[B

    move-result-object v7

    iget-boolean v8, v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->egg:Z

    if-nez v8, :cond_1d

    iget-object v8, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->party:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;

    iget-object v8, v8, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;->before:[B

    add-int/lit8 v9, v2, 0x56

    invoke-static {v8, v9}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->half([BI)I

    move-result v8

    iget-object v10, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->party:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;

    iget-object v10, v10, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;->before:[B

    add-int/lit8 v11, v2, 0x58

    invoke-static {v10, v11}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->half([BI)I

    move-result v10

    iget-object v11, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->party:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;

    iget-object v11, v11, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;->before:[B

    add-int/lit8 v12, v2, 0x50

    invoke-static {v11, v12}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->word([BI)J

    move-result-wide v13

    long-to-int v11, v13

    iget v13, v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    if-ne v8, v13, :cond_1c

    iget v13, v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    if-ne v10, v13, :cond_1c

    iget v13, v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->status:I

    if-ne v11, v13, :cond_1c

    .line 109
    const/4 v13, 0x4

    invoke-static {v7, v13}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->u([BI)I

    move-result v14

    const/4 v15, 0x3

    invoke-static {v7, v15}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->u([BI)I

    move-result v16

    and-int/lit8 v17, v14, 0x18

    const-string v15, "It has no effect."

    const/16 v18, 0x0

    if-eqz v17, :cond_7

    if-ltz v5, :cond_6

    const/4 v8, 0x4

    if-ge v5, v8, :cond_6

    move/from16 v9, v18

    move v10, v9

    :goto_0
    if-ge v9, v8, :cond_5

    const/16 v8, 0x10

    and-int/lit8 v11, v14, 0x10

    if-eqz v11, :cond_0

    if-eq v9, v5, :cond_0

    move-object v12, v6

    goto :goto_3

    :cond_0
    mul-int/lit8 v11, v9, 0x2

    add-int/lit8 v12, v11, 0xc

    invoke-static {v6, v12}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->half([BI)I

    move-result v12

    iget-object v13, v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    aget v13, v13, v9

    if-ne v12, v13, :cond_4

    add-int/lit8 v13, v9, 0x14

    invoke-static {v6, v13}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->u([BI)I

    move-result v8

    iget-object v5, v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->pp:[I

    aget v5, v5, v9

    if-ne v8, v5, :cond_4

    move-object/from16 v19, v6

    if-nez v12, :cond_1

    move/from16 v5, v18

    const/4 v6, 0x5

    goto :goto_1

    :cond_1
    int-to-long v5, v12

    const-wide/16 v20, 0x10

    mul-long v5, v5, v20

    const-wide/32 v20, 0x84f17e0

    add-long v5, v5, v20

    const/16 v12, 0x10

    invoke-direct {v0, v5, v6, v12}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->read(JI)[B

    move-result-object v5

    const/4 v6, 0x5

    invoke-static {v5, v6}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->u([BI)I

    move-result v5

    :goto_1
    const/16 v8, 0x8

    move-object/from16 v12, v19

    invoke-static {v12, v8}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->u([BI)I

    move-result v8

    shr-int/2addr v8, v11

    const/4 v11, 0x3

    and-int/2addr v8, v11

    mul-int/2addr v8, v5

    div-int/2addr v8, v6

    add-int/2addr v5, v8

    invoke-static {v12, v13}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->u([BI)I

    move-result v6

    const/4 v8, 0x6

    invoke-static {v7, v8}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->u([BI)I

    move-result v11

    const/16 v8, 0x7f

    if-ne v11, v8, :cond_2

    move v11, v5

    goto :goto_2

    :cond_2
    const/4 v8, 0x6

    invoke-static {v7, v8}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->u([BI)I

    move-result v11

    add-int/2addr v11, v6

    :goto_2
    invoke-static {v5, v11}, Ljava/lang/Math;->min(II)I

    move-result v5

    if-eq v5, v6, :cond_3

    int-to-byte v5, v5

    aput-byte v5, v12, v13

    const/4 v10, 0x1

    :cond_3
    :goto_3
    add-int/lit8 v9, v9, 0x1

    move/from16 v5, p5

    move-object v6, v12

    const/4 v8, 0x4

    goto :goto_0

    :cond_4
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Moves changed."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_5
    move-object v12, v6

    move/from16 v18, v10

    move-object v3, v12

    goto/16 :goto_b

    :cond_6
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Choose a learned move."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 110
    :cond_7
    move-object v3, v6

    and-int/lit8 v5, v14, 0x40

    if-eqz v5, :cond_8

    const/4 v5, 0x1

    goto :goto_4

    :cond_8
    move/from16 v5, v18

    :goto_4
    if-eqz v5, :cond_a

    if-nez v8, :cond_9

    goto :goto_5

    :cond_9
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v15}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_a
    :goto_5
    const/4 v6, 0x4

    and-int/2addr v6, v14

    if-eqz v6, :cond_10

    if-nez v5, :cond_b

    if-lez v8, :cond_10

    :cond_b
    const/4 v6, 0x6

    invoke-static {v7, v6}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->u([BI)I

    move-result v6

    const/16 v7, 0xff

    if-ne v6, v7, :cond_c

    move v6, v10

    goto :goto_7

    :cond_c
    const/16 v7, 0xfe

    if-ne v6, v7, :cond_d

    div-int/lit8 v6, v10, 0x2

    const/4 v7, 0x1

    :goto_6
    invoke-static {v7, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    goto :goto_7

    :cond_d
    const/4 v7, 0x1

    const/16 v13, 0xfc

    if-ne v6, v13, :cond_e

    div-int/lit8 v6, v10, 0x4

    goto :goto_6

    :cond_e
    :goto_7
    if-eqz v5, :cond_f

    goto :goto_8

    :cond_f
    add-int/2addr v6, v8

    :goto_8
    invoke-static {v10, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    goto :goto_9

    :cond_10
    move v5, v8

    :goto_9
    and-int/lit8 v6, v16, 0x20

    if-eqz v6, :cond_11

    and-int/lit8 v6, v11, -0x8

    goto :goto_a

    :cond_11
    move v6, v11

    :goto_a
    and-int/lit8 v7, v16, 0x10

    if-eqz v7, :cond_12

    and-int/lit16 v6, v6, -0x89

    :cond_12
    and-int/lit8 v7, v16, 0x8

    if-eqz v7, :cond_13

    and-int/lit8 v6, v6, -0x11

    :cond_13
    and-int/lit8 v7, v16, 0x4

    if-eqz v7, :cond_14

    and-int/lit8 v6, v6, -0x21

    :cond_14
    and-int/lit8 v7, v16, 0x2

    if-eqz v7, :cond_15

    and-int/lit8 v6, v6, -0x41

    :cond_15
    if-ne v5, v8, :cond_16

    if-eq v6, v11, :cond_17

    :cond_16
    iget-object v7, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->party:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;

    iget-object v7, v7, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;->after:[B

    invoke-static {v7, v9, v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->half([BII)V

    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->party:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;->after:[B

    int-to-long v6, v6

    const-wide v8, 0xffffffffL

    and-long/2addr v6, v8

    invoke-static {v5, v12, v6, v7}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->word([BIJ)V

    const/16 v18, 0x1

    .line 111
    :cond_17
    :goto_b
    if-eqz v18, :cond_1b

    invoke-virtual/range {p1 .. p2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->secure(I)[B

    move-result-object v5

    invoke-static {v3, v5}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v5

    if-nez v5, :cond_18

    invoke-virtual {v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->seal(I[B)V

    :cond_18
    const/16 v2, 0x3a

    if-lt v4, v2, :cond_19

    const/16 v2, 0x3c

    if-le v4, v2, :cond_1a

    :cond_19
    const/4 v2, 0x1

    invoke-virtual {v1, v4, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->remove(II)V

    .line 112
    :cond_1a
    return-void

    .line 111
    :cond_1b
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v15}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 108
    :cond_1c
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Party health changed."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1d
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "It cannot be used on an Egg."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public static withClient(Ljava/lang/Object;)Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 21
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;

    const/4 v1, 0x0

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->clientMemory(Ljava/lang/Object;Z)Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Memory;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;-><init>(Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Memory;)V

    return-object v0
.end method

.method private static word([BI)J
    .locals 4

    .line 40
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->half([BI)I

    move-result v0

    int-to-long v0, v0

    const-wide/32 v2, 0xffff

    and-long/2addr v0, v2

    add-int/lit8 p1, p1, 0x2

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->half([BI)I

    move-result p0

    int-to-long p0, p0

    const/16 v2, 0x10

    shl-long/2addr p0, v2

    or-long/2addr p0, v0

    return-wide p0
.end method

.method private static word([BIJ)V
    .locals 4

    .line 42
    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x4

    if-ge v0, v1, :cond_0

    add-int v1, p1, v0

    mul-int/lit8 v2, v0, 0x8

    ushr-long v2, p2, v2

    long-to-int v2, v2

    int-to-byte v2, v2

    aput-byte v2, p0, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public apply(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)Ljava/lang/String;
    .locals 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 113
    move-object/from16 v7, p0

    move-object/from16 v0, p1

    move-object/from16 v4, p2

    move/from16 v5, p3

    move/from16 v6, p4

    move/from16 v1, p5

    sget-object v8, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->ACTION_LOCK:Ljava/lang/Object;

    monitor-enter v8

    :try_start_0
    new-instance v9, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;

    invoke-direct {v9, v7}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;-><init>(Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;)V

    .line 114
    const-string v2, "toss"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x3

    const/4 v10, 0x2

    const/4 v11, 0x0

    if-eqz v2, :cond_1

    invoke-virtual {v9, v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->pocketOf(I)I

    move-result v2

    invoke-static/range {p3 .. p3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->canToss(I)Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-direct {v7, v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->item(I)[B

    move-result-object v4

    invoke-static {v4, v3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->u([BI)I

    move-result v3

    and-int/2addr v3, v10

    if-nez v3, :cond_0

    iget-object v3, v9, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->pockets:[Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;

    aget-object v2, v3, v2

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;->after:[B

    iget v3, v9, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->key:I

    invoke-static {v2, v5, v6, v1, v3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->removeStack([BIIII)V

    move v3, v11

    goto/16 :goto_17

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "That important item cannot be tossed."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 115
    :cond_1
    const-string v2, "bag_move"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v12, 0x4

    if-eqz v2, :cond_7

    ushr-int/lit8 v2, v6, 0x10

    const v3, 0xffff

    and-int/2addr v3, v6

    invoke-virtual {v9, v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->pocketOf(I)I

    move-result v4

    iget-object v6, v9, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->pockets:[Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;

    aget-object v4, v6, v4

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;->after:[B

    iget v6, v9, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->key:I

    invoke-static {v4, v6}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->compact([BI)V

    move v6, v11

    :goto_0
    array-length v10, v4

    div-int/2addr v10, v12

    if-ge v6, v10, :cond_2

    mul-int/lit8 v10, v6, 0x4

    invoke-static {v4, v10}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->half([BI)I

    move-result v10

    if-eqz v10, :cond_2

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_2
    if-ltz v3, :cond_6

    if-ge v3, v6, :cond_6

    if-ltz v1, :cond_6

    if-gt v1, v6, :cond_6

    mul-int/lit8 v6, v3, 0x4

    invoke-static {v4, v6}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->half([BI)I

    move-result v10

    if-ne v10, v5, :cond_6

    if-eqz v2, :cond_3

    add-int/lit8 v5, v6, 0x2

    invoke-static {v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->half([BI)I

    move-result v5

    iget v10, v9, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->key:I

    xor-int/2addr v5, v10

    if-ne v5, v2, :cond_6

    :cond_3
    if-le v1, v3, :cond_4

    add-int/lit8 v1, v1, -0x1

    :cond_4
    add-int/lit8 v2, v6, 0x4

    invoke-static {v4, v6, v2}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v2

    if-ge v3, v1, :cond_5

    add-int/lit8 v5, v3, 0x1

    mul-int/2addr v5, v12

    sub-int v3, v1, v3

    mul-int/2addr v3, v12

    invoke-static {v4, v5, v4, v6, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_1

    :cond_5
    mul-int/lit8 v5, v1, 0x4

    add-int/lit8 v6, v1, 0x1

    mul-int/2addr v6, v12

    sub-int/2addr v3, v1

    mul-int/2addr v3, v12

    invoke-static {v4, v5, v4, v6, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :goto_1
    mul-int/2addr v1, v12

    invoke-static {v2, v11, v4, v1, v12}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move v3, v11

    goto/16 :goto_17

    :cond_6
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Choose an item position in the same pouch."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 116
    :cond_7
    const-string v2, "move_free"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v13, 0x1

    if-nez v2, :cond_28

    const-string v2, "move_back"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    goto/16 :goto_13

    .line 117
    :cond_8
    const-string v2, "register"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/16 v14, 0x8

    if-eqz v2, :cond_15

    invoke-direct {v7, v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->item(I)[B

    iget-object v1, v9, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->pockets:[Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;

    invoke-virtual {v9, v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->pocketOf(I)I

    move-result v2

    aget-object v1, v1, v2

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;->before:[B

    iget v2, v9, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->key:I

    invoke-static {v1, v5, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->quantity([BII)I

    move-result v1

    if-lt v1, v13, :cond_14

    invoke-static {v9}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->registered(Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;)[I

    move-result-object v1

    move v2, v11

    :goto_2
    const/4 v3, -0x1

    if-ge v2, v14, :cond_a

    aget v4, v1, v2

    if-ne v4, v5, :cond_9

    goto :goto_3

    :cond_9
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_a
    move v2, v3

    :goto_3
    if-ltz v2, :cond_b

    aput v11, v1, v2

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->compactRegistered([I)V

    goto :goto_9

    :cond_b
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    move v4, v11

    :goto_4
    if-ge v4, v14, :cond_e

    aget v6, v1, v4

    if-lt v6, v13, :cond_c

    aget v6, v1, v4

    const/16 v10, 0x1be

    if-gt v6, v10, :cond_c

    aget v6, v1, v4

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v2, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_d

    :cond_c
    aput v11, v1, v4

    :cond_d
    add-int/lit8 v4, v4, 0x1

    goto :goto_4

    :cond_e
    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->compactRegistered([I)V

    move v2, v11

    :goto_5
    if-ge v2, v14, :cond_10

    aget v4, v1, v2

    if-nez v4, :cond_f

    move v3, v2

    goto :goto_6

    :cond_f
    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :cond_10
    :goto_6
    if-gez v3, :cond_12

    move v2, v11

    :goto_7
    if-ge v2, v14, :cond_12

    iget-object v4, v9, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->pockets:[Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;

    aget v6, v1, v2

    invoke-virtual {v9, v6}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->pocketOf(I)I

    move-result v6

    aget-object v4, v4, v6

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;->after:[B

    aget v6, v1, v2

    iget v10, v9, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->key:I

    invoke-static {v4, v6, v10}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->quantity([BII)I

    move-result v4

    if-nez v4, :cond_11

    move v3, v2

    goto :goto_8

    :cond_11
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_12
    :goto_8
    if-ltz v3, :cond_13

    aput v5, v1, v3

    :goto_9
    invoke-static {v9, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->registered(Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;[I)V

    move v3, v11

    goto/16 :goto_17

    :cond_13
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "All eight registered-item slots are in use."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    :goto_a
    throw v0

    :cond_14
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "That item is no longer in the Bag."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    goto :goto_a

    .line 119
    :cond_15
    invoke-virtual {v9, v4}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->expectedMon(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)I

    move-result v15

    invoke-virtual {v9, v15}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->secure(I)[B

    move-result-object v2

    iget-boolean v11, v4, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->egg:Z

    if-eqz v11, :cond_17

    const-string v11, "switch"

    invoke-virtual {v0, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_16

    goto :goto_b

    :cond_16
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "This action is not available for an Egg."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 120
    :cond_17
    :goto_b
    const-string v11, "switch"

    invoke-virtual {v0, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_1c

    if-ltz v1, :cond_1b

    iget v2, v9, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->count:I

    if-ge v1, v2, :cond_1b

    iget v2, v4, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->slot:I

    if-eq v1, v2, :cond_1b

    iget-object v2, v9, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->party:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;->before:[B

    const/16 v3, 0x64

    mul-int/2addr v1, v3

    add-int/lit8 v4, v1, 0x64

    invoke-static {v2, v1, v4}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v2

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->decode([B)Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;

    move-result-object v2

    if-lez v5, :cond_18

    iget v4, v2, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;->species:I

    if-ne v4, v5, :cond_19

    :cond_18
    if-eqz v6, :cond_1a

    iget-wide v4, v2, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;->personality:J

    invoke-static/range {p4 .. p4}, Ljava/lang/Integer;->toUnsignedLong(I)J

    move-result-wide v10

    cmp-long v2, v4, v10

    if-nez v2, :cond_19

    goto :goto_d

    :cond_19
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "The other party member changed."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    :goto_c
    throw v0

    :cond_1a
    :goto_d
    iget-object v2, v9, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->party:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;->after:[B

    invoke-static {v2, v15, v1, v3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->swap([BIII)V

    move v11, v13

    goto/16 :goto_18

    :cond_1b
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Choose another party member."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    goto :goto_c

    .line 121
    :cond_1c
    const-string v11, "move"

    invoke-virtual {v0, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_20

    if-ltz v6, :cond_1f

    if-ge v6, v12, :cond_1f

    if-ltz v1, :cond_1f

    if-ge v1, v12, :cond_1f

    if-eq v6, v1, :cond_1f

    mul-int/lit8 v5, v6, 0x2

    add-int/lit8 v11, v5, 0xc

    invoke-static {v2, v11}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->half([BI)I

    move-result v16

    if-eqz v16, :cond_1f

    mul-int/lit8 v16, v1, 0x2

    add-int/lit8 v3, v16, 0xc

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->half([BI)I

    move-result v17

    if-eqz v17, :cond_1f

    const/4 v14, 0x0

    :goto_e
    if-ge v14, v12, :cond_1e

    mul-int/lit8 v18, v14, 0x2

    add-int/lit8 v12, v18, 0xc

    invoke-static {v2, v12}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->half([BI)I

    move-result v12

    iget-object v13, v4, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    aget v13, v13, v14

    if-ne v12, v13, :cond_1d

    add-int/lit8 v12, v14, 0x14

    invoke-static {v2, v12}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->u([BI)I

    move-result v12

    iget-object v13, v4, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->pp:[I

    aget v13, v13, v14

    if-ne v12, v13, :cond_1d

    add-int/lit8 v14, v14, 0x1

    const/4 v12, 0x4

    const/4 v13, 0x1

    goto :goto_e

    :cond_1d
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Moves changed."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    :goto_f
    throw v0

    :cond_1e
    invoke-static {v2, v11, v3, v10}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->swap([BIII)V

    add-int/lit8 v3, v6, 0x14

    add-int/lit8 v1, v1, 0x14

    const/4 v4, 0x1

    invoke-static {v2, v3, v1, v4}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->swap([BIII)V

    const/16 v1, 0x8

    invoke-static {v2, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->u([BI)I

    move-result v3

    ushr-int v1, v3, v5

    const/4 v4, 0x3

    and-int/2addr v1, v4

    ushr-int v6, v3, v16

    and-int/2addr v6, v4

    shl-int v10, v4, v5

    shl-int v4, v4, v16

    or-int/2addr v4, v10

    not-int v4, v4

    and-int/2addr v3, v4

    shl-int v1, v1, v16

    or-int/2addr v1, v3

    shl-int v3, v6, v5

    or-int/2addr v1, v3

    int-to-byte v1, v1

    const/16 v3, 0x8

    aput-byte v1, v2, v3

    invoke-virtual {v9, v15, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->seal(I[B)V

    const/4 v3, 0x0

    goto/16 :goto_17

    :cond_1f
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Choose two learned moves."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    goto :goto_f

    .line 122
    :cond_20
    const-string v1, "give"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_23

    const-string v1, "take"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_21

    goto :goto_10

    .line 123
    :cond_21
    const-string v1, "use"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_22

    move-object/from16 v1, p0

    move-object v2, v9

    move v3, v15

    move-object/from16 v4, p2

    move/from16 v5, p3

    move/from16 v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->use(Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;ILcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;II)V

    const/4 v3, 0x0

    goto/16 :goto_17

    .line 124
    :cond_22
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "This native Monomyth action is unavailable."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 122
    :cond_23
    :goto_10
    invoke-static {v2, v10}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->half([BI)I

    move-result v1

    const-string v3, "give"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_26

    invoke-direct {v7, v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->pocket(I)I

    move-result v3

    const/4 v4, 0x6

    if-eq v3, v4, :cond_25

    invoke-direct {v7, v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->item(I)[B

    move-result-object v3

    const/4 v4, 0x3

    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->u([BI)I

    move-result v3

    and-int/2addr v3, v10

    if-nez v3, :cond_25

    const/4 v3, 0x1

    invoke-virtual {v9, v5, v3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->remove(II)V

    if-eqz v1, :cond_24

    invoke-virtual {v9, v1, v3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->add(II)V

    :cond_24
    invoke-static {v2, v10, v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->half([BII)V

    goto :goto_12

    :cond_25
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "That item cannot be held from the companion."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    :goto_11
    throw v0

    :cond_26
    if-eqz v1, :cond_27

    const/4 v3, 0x1

    invoke-virtual {v9, v1, v3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->add(II)V

    const/4 v1, 0x0

    invoke-static {v2, v10, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->half([BII)V

    :goto_12
    invoke-virtual {v9, v15, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->seal(I[B)V

    const/4 v3, 0x0

    goto/16 :goto_17

    :cond_27
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "That Pok\u00e9mon has no held item."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    goto :goto_11

    .line 116
    :cond_28
    :goto_13
    invoke-virtual {v9, v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->pocketOf(I)I

    move-result v1

    const-string v2, "move_free"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x7

    if-eqz v2, :cond_29

    move v2, v3

    goto :goto_14

    :cond_29
    invoke-direct {v7, v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->pocket(I)I

    move-result v2

    :goto_14
    if-eq v1, v2, :cond_37

    iget-object v4, v9, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->pockets:[Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;

    aget-object v4, v4, v1

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;->after:[B

    iget v6, v9, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->key:I

    invoke-static {v4, v5, v6}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->quantity([BII)I

    move-result v4

    const/4 v6, 0x1

    if-lt v4, v6, :cond_36

    iget-object v6, v9, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->pockets:[Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;

    aget-object v6, v6, v2

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;->after:[B

    iget v11, v9, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->key:I

    const/4 v12, 0x5

    if-ne v2, v12, :cond_2a

    const/16 v12, 0x3e7

    goto :goto_15

    :cond_2a
    const/16 v12, 0x63

    :goto_15
    invoke-static {v6, v5, v4, v11, v12}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->addSlots([BIIII)V

    iget-object v6, v9, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->pockets:[Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;

    aget-object v1, v6, v1

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;->after:[B

    iget v6, v9, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->key:I

    invoke-static {v1, v5, v4, v6}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->removeSlots([BIII)V

    iget-object v1, v9, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->free:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;->after:[B

    invoke-static {v1, v5, v10}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->index([BII)I

    move-result v1

    if-ne v2, v3, :cond_2d

    if-gez v1, :cond_2b

    iget-object v1, v9, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->free:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;->after:[B

    const/4 v2, 0x0

    invoke-static {v1, v2, v10}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->index([BII)I

    move-result v1

    :cond_2b
    if-ltz v1, :cond_2c

    iget-object v2, v9, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->free:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;->after:[B

    invoke-static {v2, v1, v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->half([BII)V

    const/4 v3, 0x0

    goto :goto_17

    :cond_2c
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Free Space is full."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    :goto_16
    throw v0

    :cond_2d
    if-ltz v1, :cond_35

    iget-object v2, v9, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->free:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;->after:[B

    const/4 v3, 0x0

    invoke-static {v2, v1, v3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->half([BII)V

    .line 125
    :goto_17
    move v11, v3

    :goto_18
    invoke-virtual {v9, v11}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->commit(Z)V

    const-string v1, "switch"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2e

    const-string v0, "Party order changed."

    goto :goto_19

    :cond_2e
    const-string v1, "move"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2f

    const-string v0, "Moves switched."

    goto :goto_19

    :cond_2f
    const-string v1, "give"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_30

    const-string v0, "Item was given."

    goto :goto_19

    :cond_30
    const-string v1, "take"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_31

    const-string v0, "Item was taken."

    goto :goto_19

    :cond_31
    const-string v1, "use"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_32

    const-string v0, "Used the item."

    goto :goto_19

    :cond_32
    const-string v1, "toss"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_33

    const-string v0, "Tossed the items."

    goto :goto_19

    :cond_33
    const-string v1, "register"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_34

    const-string v0, "Registered item updated."

    goto :goto_19

    :cond_34
    const-string v0, "Bag updated."

    :goto_19
    monitor-exit v8

    return-object v0

    .line 116
    :cond_35
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Free Space changed."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    goto :goto_16

    :cond_36
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "That item is no longer in the Bag."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    goto :goto_16

    :cond_37
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "That item is already in this pouch."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    goto :goto_16

    .line 126
    :catchall_0
    move-exception v0

    monitor-exit v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public close()V
    .locals 1

    .line 145
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->memory:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Memory;

    invoke-interface {v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Memory;->close()V

    return-void
.end method

.method public enforceStarter()Z
    .locals 31
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 134
    move-object/from16 v1, p0

    sget-object v2, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->ACTION_LOCK:Ljava/lang/Object;

    monitor-enter v2

    .line 135
    :try_start_0
    iget-boolean v0, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->starterRomVerified:Z

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x4

    const/4 v6, 0x0

    if-nez v0, :cond_2

    new-array v0, v3, [J

    fill-array-data v0, :array_0

    const/16 v7, 0x10

    filled-new-array {v5, v7}, [I

    move-result-object v8

    invoke-direct {v1, v0, v8}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->readBatch([J[I)[[B

    move-result-object v0

    aget-object v8, v0, v6

    new-array v9, v5, [B

    fill-array-data v9, :array_1

    invoke-static {v8, v9}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v8

    if-eqz v8, :cond_1

    aget-object v0, v0, v4

    new-array v7, v7, [B

    fill-array-data v7, :array_2

    invoke-static {v0, v7}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iput-boolean v4, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->starterRomVerified:Z

    goto :goto_1

    :cond_1
    :goto_0
    monitor-exit v2

    return v6

    .line 136
    :cond_2
    :goto_1
    iget-wide v7, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->starterSave2:J

    const/16 v0, 0xe

    invoke-static {v7, v8, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->ram(JI)Z

    move-result v7

    const/4 v8, 0x5

    const-wide/16 v9, 0xa

    const-wide/32 v11, 0x2020600

    const-wide/32 v13, 0x3001240

    const/16 v19, 0x3

    if-eqz v7, :cond_3

    iget-wide v3, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->starterSave2:J

    add-long/2addr v3, v9

    new-array v15, v8, [J

    aput-wide v13, v15, v6

    const/16 v16, 0x1

    aput-wide v11, v15, v16

    const-wide/32 v16, 0x203bf64

    const/16 v18, 0x2

    aput-wide v16, v15, v18

    const-wide/32 v22, 0x2025905

    aput-wide v22, v15, v19

    aput-wide v3, v15, v5

    goto :goto_2

    :cond_3
    new-array v15, v5, [J

    fill-array-data v15, :array_3

    :goto_2
    const/16 v3, 0x25b

    const/16 v4, 0x28

    const/16 v11, 0x8

    if-eqz v7, :cond_4

    filled-new-array {v11, v4, v5, v3, v5}, [I

    move-result-object v3

    goto :goto_3

    :cond_4
    filled-new-array {v11, v4, v5, v3}, [I

    move-result-object v3

    :goto_3
    invoke-direct {v1, v15, v3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->readBatch([J[I)[[B

    move-result-object v3

    .line 137
    aget-object v12, v3, v6

    const/4 v15, 0x1

    aget-object v4, v3, v15

    const/4 v15, 0x2

    aget-object v15, v3, v15

    aget-object v11, v3, v19

    invoke-static {v11, v6}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->u([BI)I

    move-result v13

    const/4 v14, 0x1

    if-lt v13, v14, :cond_16

    const/4 v14, 0x6

    if-gt v13, v14, :cond_16

    invoke-direct {v1, v4, v15, v12}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->starterContext([B[B[B)Z

    move-result v4

    if-nez v4, :cond_5

    goto/16 :goto_b

    :cond_5
    invoke-static {v12, v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->word([BI)J

    move-result-wide v14

    invoke-static {v14, v15, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->ram(JI)Z

    move-result v0

    if-nez v0, :cond_6

    monitor-exit v2

    return v6

    :cond_6
    if-eqz v7, :cond_7

    iget-wide v6, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->starterSave2:J

    cmp-long v6, v6, v14

    if-nez v6, :cond_7

    aget-object v3, v3, v5

    goto :goto_4

    :cond_7
    add-long v6, v14, v9

    invoke-direct {v1, v6, v7, v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->read(JI)[B

    move-result-object v3

    :goto_4
    iput-wide v14, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->starterSave2:J

    .line 138
    const/4 v6, 0x0

    :goto_5
    if-ge v6, v13, :cond_15

    int-to-long v9, v6

    const-wide/16 v26, 0x64

    mul-long v9, v9, v26

    const-wide/32 v26, 0x2025908

    add-long v9, v9, v26

    mul-int/lit8 v7, v6, 0x64

    add-int/lit8 v7, v7, 0x3

    add-int/lit8 v6, v6, 0x1

    mul-int/lit8 v26, v6, 0x64

    add-int/lit8 v0, v26, 0x3

    invoke-static {v11, v7, v0}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v7

    invoke-static {v7}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->decode([B)Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;

    move-result-object v0

    if-eqz v0, :cond_14

    iget-boolean v4, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;->shiny:Z

    if-nez v4, :cond_14

    iget-boolean v4, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;->egg:Z

    if-nez v4, :cond_14

    move/from16 v28, v6

    iget-wide v5, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;->otId:J

    const/4 v4, 0x0

    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->word([BI)J

    move-result-wide v29

    move-object v4, v0

    cmp-long v5, v5, v29

    if-eqz v5, :cond_8

    const/4 v4, 0x4

    const/4 v5, 0x1

    const/16 v6, 0x8

    const-wide/32 v8, 0x3001240

    const/16 v10, 0x28

    const-wide/32 v16, 0x2025905

    const-wide/32 v20, 0x203bf64

    const-wide/32 v22, 0x2020600

    const-wide/16 v24, 0xa

    goto/16 :goto_a

    :cond_8
    iget-object v5, v4, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;->secure:[B

    invoke-virtual {v5}, [B->clone()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    iget v6, v4, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;->species:I

    const/16 v0, 0xad

    if-eq v6, v0, :cond_a

    const/16 v0, 0xb0

    if-eq v6, v0, :cond_a

    const/16 v0, 0xc2

    if-eq v6, v0, :cond_a

    const/16 v0, 0x14f

    if-eq v6, v0, :cond_a

    const/16 v0, 0x152

    if-eq v6, v0, :cond_a

    const/16 v0, 0x155

    if-ne v6, v0, :cond_9

    goto :goto_6

    :cond_9
    const/4 v0, 0x0

    goto :goto_7

    :cond_a
    :goto_6
    const/4 v0, 0x1

    .line 139
    :goto_7
    if-eqz v0, :cond_13

    iget v0, v4, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;->extra:I

    const/4 v6, 0x1

    if-ne v0, v6, :cond_12

    const/16 v0, 0xa

    invoke-static {v5, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->u([BI)I

    move-result v0

    and-int/lit16 v0, v0, 0x80

    if-eqz v0, :cond_13

    const/16 v0, 0x25

    invoke-static {v5, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->u([BI)I

    move-result v0

    const/16 v6, 0x3c

    if-ne v0, v6, :cond_13

    const/16 v0, 0x26

    invoke-static {v5, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->half([BI)I

    move-result v0

    and-int/lit8 v0, v0, 0x7f

    if-ne v0, v8, :cond_13

    const/16 v0, 0x26

    invoke-static {v5, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->half([BI)I

    move-result v0

    ushr-int/lit8 v0, v0, 0x7

    and-int/lit8 v0, v0, 0xf

    const/4 v6, 0x6

    if-ne v0, v6, :cond_13

    const/16 v0, 0xa

    invoke-static {v5, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->u([BI)I

    move-result v0

    and-int/lit8 v0, v0, 0x1f

    const/4 v6, 0x4

    if-eq v0, v6, :cond_b

    const/4 v4, 0x4

    const/4 v5, 0x1

    const/16 v6, 0x8

    const-wide/32 v8, 0x3001240

    const/16 v10, 0x28

    const-wide/32 v16, 0x2025905

    const-wide/32 v20, 0x203bf64

    const-wide/32 v22, 0x2020600

    const-wide/16 v24, 0xa

    goto/16 :goto_a

    .line 140
    :cond_b
    move-object v0, v4

    const/16 v6, 0x27

    aget-byte v6, v5, v6

    and-int/lit8 v6, v6, -0x79

    move-wide/from16 v29, v9

    iget-wide v8, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;->personality:J

    invoke-static {v8, v9}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->shinyCoat(J)I

    move-result v0

    shl-int/lit8 v0, v0, 0x3

    or-int/2addr v0, v6

    int-to-byte v0, v0

    const/16 v6, 0x27

    aput-byte v0, v5, v6

    invoke-static {v7, v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->encode([B[B)[B

    move-result-object v5

    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->decode([B)Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;

    move-result-object v0

    iget-boolean v0, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;->shiny:Z

    if-nez v0, :cond_c

    const/4 v4, 0x4

    const/4 v5, 0x1

    const/16 v6, 0x8

    const-wide/32 v8, 0x3001240

    const/16 v10, 0x28

    const-wide/32 v16, 0x2025905

    const-wide/32 v20, 0x203bf64

    const-wide/32 v22, 0x2020600

    const-wide/16 v24, 0xa

    goto/16 :goto_a

    .line 141
    :cond_c
    const/16 v6, 0x8

    const-wide/32 v8, 0x3001240

    invoke-direct {v1, v8, v9, v6}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->read(JI)[B

    move-result-object v0

    invoke-static {v12, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_11

    const-wide/16 v24, 0xa

    add-long v14, v14, v24

    const/4 v0, 0x4

    invoke-direct {v1, v14, v15, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->read(JI)[B

    move-result-object v6

    invoke-static {v3, v6}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_11

    const/4 v3, 0x1

    const-wide/32 v8, 0x2025905

    invoke-direct {v1, v8, v9, v3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->read(JI)[B

    move-result-object v0

    const/4 v3, 0x0

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->u([BI)I

    move-result v6

    if-ne v6, v13, :cond_11

    const-wide/32 v8, 0x2020600

    const/16 v10, 0x28

    invoke-direct {v1, v8, v9, v10}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->read(JI)[B

    move-result-object v3

    const/4 v4, 0x4

    const-wide/32 v8, 0x203bf64

    invoke-direct {v1, v8, v9, v4}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->read(JI)[B

    move-result-object v4

    invoke-direct {v1, v3, v4, v12}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->starterContext([B[B[B)Z

    move-result v3

    if-eqz v3, :cond_11

    const/16 v3, 0x64

    move-wide/from16 v9, v29

    invoke-direct {v1, v9, v10, v3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->read(JI)[B

    move-result-object v4

    invoke-static {v7, v4}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v4

    if-nez v4, :cond_d

    goto :goto_8

    .line 142
    :cond_d
    const/16 v4, 0x50

    const/16 v6, 0x1c

    invoke-static {v7, v6, v4}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v7

    invoke-static {v5, v6, v4}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->memory:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Memory;

    const-wide/16 v11, 0x1c

    add-long/2addr v11, v9

    invoke-interface {v0, v11, v12, v8}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Memory;->write(J[B)V

    invoke-direct {v1, v9, v10, v3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->read(JI)[B

    move-result-object v0

    invoke-static {v0, v5}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v0, :cond_e

    :try_start_2
    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const/4 v2, 0x1

    return v2

    :cond_e
    :try_start_3
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v11, "Starter changed during its native update."

    invoke-direct {v0, v11}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :catch_0
    move-exception v0

    :try_start_4
    invoke-direct {v1, v9, v10, v3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->read(JI)[B

    move-result-object v3

    invoke-static {v3, v5}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v5

    if-eqz v5, :cond_f

    monitor-exit v2

    const/4 v5, 0x1

    return v5

    :cond_f
    invoke-static {v3, v6, v4}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v3

    invoke-static {v3, v8}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v3

    if-eqz v3, :cond_10

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->memory:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Memory;

    const-wide/16 v4, 0x1c

    add-long/2addr v9, v4

    invoke-interface {v3, v9, v10, v7}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Memory;->write(J[B)V

    const/16 v3, 0x34

    invoke-direct {v1, v9, v10, v3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->read(JI)[B

    move-result-object v3

    invoke-static {v3, v7}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v3

    if-nez v3, :cond_10

    new-instance v3, Ljava/lang/IllegalStateException;

    const-string v4, "Check the original starter before trying again."

    invoke-direct {v3, v4, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v3

    :cond_10
    throw v0

    .line 141
    :cond_11
    :goto_8
    monitor-exit v2

    const/4 v0, 0x0

    return v0

    .line 139
    :cond_12
    move v5, v6

    const/4 v4, 0x4

    goto :goto_9

    :cond_13
    const/4 v4, 0x4

    const/4 v5, 0x1

    :goto_9
    const/16 v6, 0x8

    const-wide/32 v8, 0x3001240

    const/16 v10, 0x28

    const-wide/32 v16, 0x2025905

    const-wide/32 v20, 0x203bf64

    const-wide/32 v22, 0x2020600

    const-wide/16 v24, 0xa

    goto :goto_a

    .line 138
    :cond_14
    move v4, v5

    move/from16 v28, v6

    const/4 v5, 0x1

    const/16 v6, 0x8

    const-wide/32 v8, 0x3001240

    const/16 v10, 0x28

    const-wide/32 v16, 0x2025905

    const-wide/32 v20, 0x203bf64

    const-wide/32 v22, 0x2020600

    const-wide/16 v24, 0xa

    :goto_a
    move v5, v4

    move-wide/from16 v9, v24

    move/from16 v6, v28

    const/4 v8, 0x5

    goto/16 :goto_5

    .line 143
    :cond_15
    monitor-exit v2

    const/4 v0, 0x0

    return v0

    .line 137
    :cond_16
    :goto_b
    monitor-exit v2

    const/4 v0, 0x0

    return v0

    .line 144
    :catchall_0
    move-exception v0

    monitor-exit v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw v0

    :array_0
    .array-data 8
        0x80000ac
        0x8056d3a
    .end array-data

    :array_1
    .array-data 1
        0x4dt
        0x4ft
        0x4et
        0x45t
    .end array-data

    :array_2
    .array-data 1
        0x62t
        0x68t
        0x23t
        0x68t
        -0x2et
        0x20t
        -0x40t
        0x0t
        0x58t
        0x40t
        0x7t
        0x21t
        -0x38t
        0x41t
        0x15t
        0x18t
    .end array-data

    :array_3
    .array-data 8
        0x3001240
        0x2020600
        0x203bf64
        0x2025905
    .end array-data
.end method

.method public registeredItems()[I
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 127
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->ACTION_LOCK:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x4

    const-wide/32 v2, 0x3001240

    :try_start_0
    invoke-direct {p0, v2, v3, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->read(JI)[B

    move-result-object v4

    const/4 v5, 0x0

    invoke-static {v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->word([BI)J

    move-result-wide v6

    const/16 v8, 0x3b66

    invoke-static {v6, v7, v8}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->ram(JI)Z

    move-result v8

    if-eqz v8, :cond_2

    const/16 v8, 0x8

    new-array v9, v8, [I

    const-wide/16 v10, 0x49a

    add-long/2addr v10, v6

    const/4 v12, 0x2

    invoke-direct {p0, v10, v11, v12}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->read(JI)[B

    move-result-object v10

    invoke-static {v10, v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->half([BI)I

    move-result v10

    aput v10, v9, v5

    const-wide/16 v10, 0x3b58

    add-long/2addr v6, v10

    const/16 v5, 0xe

    invoke-direct {p0, v6, v7, v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->read(JI)[B

    move-result-object v5

    const/4 v6, 0x1

    :goto_0
    if-ge v6, v8, :cond_0

    add-int/lit8 v7, v6, -0x1

    mul-int/2addr v7, v12

    invoke-static {v5, v7}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->half([BI)I

    move-result v7

    aput v7, v9, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_0
    invoke-direct {p0, v2, v3, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->read(JI)[B

    move-result-object v1

    invoke-static {v4, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-eqz v1, :cond_1

    monitor-exit v0

    return-object v9

    :cond_1
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Game save changed."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    :goto_1
    throw v1

    :cond_2
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Waiting for game save data."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    goto :goto_1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
