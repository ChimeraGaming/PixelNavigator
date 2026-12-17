.class public final Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;
.super Ljava/lang/Object;
.source "UnboundRamActions.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Memory;,
        Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;,
        Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Write;
    }
.end annotation


# static fields
.field private static final CAPACITY:[I

.field private static final COUNT:J = 0x2024029L

.field private static final PARTY:J = 0x2024284L

.field private static final POCKETS:J = 0x203988cL


# instance fields
.field private final memory:Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Memory;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 12
    const/16 v0, 0x32

    const/16 v1, 0x80

    const/16 v2, 0x1c2

    const/16 v3, 0x4b

    filled-new-array {v2, v3, v0, v1, v3}, [I

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->CAPACITY:[I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    const-string p1, "com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient"

    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Class;

    invoke-virtual {p1, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p1

    new-array v1, v0, [Ljava/lang/Object;

    invoke-virtual {p1, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 15
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    sget-object v1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v1, v2}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "read"

    invoke-virtual {p1, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    sget-object v1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const-class v2, [B

    filled-new-array {v1, v2}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "write"

    invoke-virtual {p1, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-string v1, "close"

    new-array v0, v0, [Ljava/lang/Class;

    invoke-virtual {p1, v1, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    .line 16
    new-instance p1, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$1;

    move-object v2, p1

    move-object v3, p0

    invoke-direct/range {v2 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$1;-><init>(Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;Ljava/lang/reflect/Method;Ljava/lang/Object;Ljava/lang/reflect/Method;Ljava/lang/reflect/Method;)V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->memory:Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Memory;

    .line 17
    return-void
.end method

.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Memory;)V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->memory:Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Memory;

    return-void
.end method

.method static synthetic access$000(Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;JI)[B
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 8
    invoke-direct {p0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->read(JI)[B

    move-result-object p0

    return-object p0
.end method

.method private static add([BII)V
    .locals 2

    .line 49
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->stack([BI)I

    move-result v0

    if-ltz v0, :cond_1

    add-int/lit8 v0, v0, 0x2

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->half([BI)I

    move-result p1

    xor-int/2addr p1, p2

    const/16 v1, 0x3e7

    if-ge p1, v1, :cond_0

    add-int/lit8 p1, p1, 0x1

    xor-int/2addr p1, p2

    :goto_0
    invoke-static {p0, v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->half([BII)V

    return-void

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "That stack is full."

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->stack([BI)I

    move-result v0

    if-ltz v0, :cond_2

    invoke-static {p0, v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->half([BII)V

    add-int/lit8 v0, v0, 0x2

    xor-int/lit8 p1, p2, 0x1

    goto :goto_0

    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "The Bag is full."

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static compareName([B[B)I
    .locals 5

    .line 54
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    array-length v2, p0

    array-length v3, p1

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    if-ge v1, v2, :cond_5

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->u([BI)I

    move-result v2

    invoke-static {p1, v1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->u([BI)I

    move-result v3

    const/16 v4, 0xff

    if-eq v2, v4, :cond_2

    if-ne v3, v4, :cond_0

    goto :goto_1

    :cond_0
    if-eq v2, v3, :cond_1

    invoke-static {v2, v3}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    if-ne v2, v3, :cond_3

    goto :goto_2

    :cond_3
    if-ne v2, v4, :cond_4

    const/4 v0, -0x1

    goto :goto_2

    :cond_4
    const/4 v0, 0x1

    :cond_5
    :goto_2
    return v0
.end method

.method private guard()V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 26
    const-wide/32 v0, 0x88770c8

    const/16 v2, 0xe

    invoke-direct {p0, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->read(JI)[B

    move-result-object v0

    .line 27
    new-array v1, v2, [B

    fill-array-data v1, :array_0

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    .line 28
    new-array v2, v2, [B

    fill-array-data v2, :array_1

    invoke-static {v0, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    .line 29
    if-nez v1, :cond_0

    if-eqz v0, :cond_2

    :cond_0
    const-wide/32 v0, 0x8069960

    const/4 v2, 0x4

    invoke-direct {p0, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->read(JI)[B

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->word([BI)J

    move-result-wide v3

    const-wide/32 v5, 0x3000f9c

    cmp-long v0, v3, v5

    if-nez v0, :cond_2

    const-wide/32 v3, 0x8a003d0

    invoke-direct {p0, v3, v4, v2}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->read(JI)[B

    move-result-object v0

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->word([BI)J

    move-result-wide v3

    const-wide/32 v7, 0x203c748

    cmp-long v0, v3, v7

    if-nez v0, :cond_2

    .line 30
    const-wide/32 v3, 0x30030f4

    const/16 v0, 0xc

    invoke-direct {p0, v3, v4, v0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->read(JI)[B

    move-result-object v0

    .line 31
    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->word([BI)J

    move-result-wide v3

    const-wide/32 v7, 0x80565b5

    cmp-long v3, v3, v7

    if-nez v3, :cond_1

    const/16 v3, 0x8

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->word([BI)J

    move-result-wide v3

    const-wide/32 v7, 0x8056a15

    cmp-long v0, v3, v7

    if-nez v0, :cond_1

    const/4 v0, 0x1

    invoke-direct {p0, v5, v6, v0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->read(JI)[B

    move-result-object v0

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->u([BI)I

    move-result v0

    if-nez v0, :cond_1

    const-wide/32 v3, 0x2023bcc

    invoke-direct {p0, v3, v4, v2}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->read(JI)[B

    move-result-object v0

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->word([BI)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_1

    .line 32
    return-void

    .line 31
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Wait for the field and close the game menu."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 29
    :cond_2
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "This cartridge layout is unavailable."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    nop

    :array_0
    .array-data 1
        -0x34t
        -0x27t
        -0x1ct
        -0x27t
        -0x20t
        -0x1t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
    .end array-data

    nop

    :array_1
    .array-data 1
        -0x34t
        -0x27t
        -0x1ct
        -0x1dt
        -0x17t
        -0x19t
        -0x19t
        -0x27t
        -0x1t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
    .end array-data
.end method

.method private static half([BI)I
    .locals 1

    .line 21
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->u([BI)I

    move-result v0

    add-int/lit8 p1, p1, 0x1

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->u([BI)I

    move-result p0

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method private static half([BII)V
    .locals 1

    .line 23
    int-to-byte v0, p2

    aput-byte v0, p0, p1

    add-int/lit8 p1, p1, 0x1

    shr-int/lit8 p2, p2, 0x8

    int-to-byte p2, p2

    aput-byte p2, p0, p1

    return-void
.end method

.method private itemName(I)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 52
    int-to-long v0, p1

    const-wide/16 v2, 0x2c

    mul-long/2addr v0, v2

    const-wide/32 v2, 0x8876200

    add-long/2addr v0, v2

    const/16 p1, 0x2c

    invoke-direct {p0, v0, v1, p1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->read(JI)[B

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->word([BI)J

    move-result-wide v0

    const-wide/32 v2, 0x8000000

    cmp-long v2, v0, v2

    if-ltz v2, :cond_0

    const-wide/32 v2, 0xa000000

    cmp-long v2, v0, v2

    if-gez v2, :cond_0

    const/16 p1, 0x40

    invoke-direct {p0, v0, v1, p1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->read(JI)[B

    move-result-object p1

    :cond_0
    return-object p1
.end method

.method static synthetic lambda$apply$0(Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;ILjava/util/Map;ILjava/util/Map;Ljava/lang/Integer;Ljava/lang/Integer;)I
    .locals 3

    .line 75
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->before:[B

    invoke-virtual {p5}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->half([BI)I

    move-result v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->before:[B

    invoke-virtual {p6}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->half([BI)I

    move-result v1

    const/4 v2, 0x1

    if-ne p1, v2, :cond_0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {p2, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {p0, p1}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p2, 0x2

    if-ne p1, p2, :cond_1

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->before:[B

    invoke-virtual {p5}, Ljava/lang/Integer;->intValue()I

    move-result p5

    add-int/2addr p5, p2

    invoke-static {p1, p5}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->half([BI)I

    move-result p1

    xor-int/2addr p1, p3

    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->before:[B

    invoke-virtual {p6}, Ljava/lang/Integer;->intValue()I

    move-result p5

    add-int/2addr p5, p2

    invoke-static {p0, p5}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->half([BI)I

    move-result p0

    xor-int/2addr p0, p3

    invoke-static {p1, p0}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_2

    goto :goto_1

    :cond_2
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {p4, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p4, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->compareName([B[B)I

    move-result p0

    :goto_1
    return p0
.end method

.method private static mon([BLcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;I)I
    .locals 5

    .line 43
    const-string v0, "Party changed."

    if-eqz p1, :cond_1

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->slot:I

    if-ltz v1, :cond_1

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->slot:I

    if-ge v1, p2, :cond_1

    iget p2, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->slot:I

    mul-int/lit8 p2, p2, 0x64

    .line 44
    invoke-static {p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->word([BI)J

    move-result-wide v1

    iget-wide v3, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->personality:J

    cmp-long v1, v1, v3

    if-nez v1, :cond_0

    add-int/lit8 v1, p2, 0x4

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->word([BI)J

    move-result-wide v1

    iget-wide v3, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->otId:J

    cmp-long v1, v1, v3

    if-nez v1, :cond_0

    add-int/lit8 v1, p2, 0x20

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->half([BI)I

    move-result v1

    and-int/lit16 v1, v1, 0x7ff

    iget v2, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    if-ne v1, v2, :cond_0

    add-int/lit8 v1, p2, 0x54

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->u([BI)I

    move-result p0

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->level:I

    if-ne p0, p1, :cond_0

    return p2

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 43
    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private pocket(I)I
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 50
    const-string v0, "Unknown item."

    const/4 v1, 0x1

    if-lt p1, v1, :cond_1

    const/16 v2, 0x2d8

    if-gt p1, v2, :cond_1

    int-to-long v3, p1

    const-wide/16 v5, 0x2c

    mul-long/2addr v3, v5

    const-wide/32 v5, 0x8876200

    add-long/2addr v3, v5

    const/16 p1, 0x2c

    invoke-direct {p0, v3, v4, p1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->read(JI)[B

    move-result-object p1

    const/16 v3, 0xe

    invoke-static {p1, v3}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->half([BI)I

    move-result v4

    if-lt v4, v1, :cond_0

    invoke-static {p1, v3}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->half([BI)I

    move-result v3

    if-gt v3, v2, :cond_0

    const/16 v2, 0x1a

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->u([BI)I

    move-result v3

    if-lt v3, v1, :cond_0

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->u([BI)I

    move-result v3

    const/4 v4, 0x5

    if-gt v3, v4, :cond_0

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->u([BI)I

    move-result p1

    sub-int/2addr p1, v1

    return p1

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private read(JI)[B
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 19
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->memory:Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Memory;

    invoke-interface {v0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Memory;->read(JI)[B

    move-result-object p1

    if-eqz p1, :cond_0

    array-length p2, p1

    if-ne p2, p3, :cond_0

    return-object p1

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Waiting for game RAM."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static remove([BIII)V
    .locals 3

    .line 48
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->stack([BI)I

    move-result p1

    if-ltz p1, :cond_2

    add-int/lit8 v0, p1, 0x2

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->half([BI)I

    move-result v1

    xor-int/2addr v1, p3

    const/4 v2, 0x1

    if-lt p2, v2, :cond_1

    if-gt p2, v1, :cond_1

    if-ge p2, v1, :cond_0

    sub-int/2addr v1, p2

    xor-int p1, v1, p3

    invoke-static {p0, v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->half([BII)V

    return-void

    :cond_0
    add-int/lit8 p2, p1, 0x4

    array-length v0, p0

    sub-int/2addr v0, p1

    add-int/lit8 v0, v0, -0x4

    invoke-static {p0, p2, p0, p1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length p1, p0

    add-int/lit8 p1, p1, -0x4

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->half([BII)V

    array-length p1, p0

    add-int/lit8 p1, p1, -0x2

    invoke-static {p0, p1, p3}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->half([BII)V

    return-void

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Bag changed."

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Item is no longer here."

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static stack([BI)I
    .locals 2

    .line 47
    const/4 v0, 0x0

    :goto_0
    array-length v1, p0

    if-ge v0, v1, :cond_1

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->half([BI)I

    move-result v1

    if-ne v1, p1, :cond_0

    return v0

    :cond_0
    add-int/lit8 v0, v0, 0x4

    goto :goto_0

    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method private static swap([BIII)V
    .locals 5

    .line 46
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

    .line 20
    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    return p0
.end method

.method private static word([BI)J
    .locals 4

    .line 22
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->half([BI)I

    move-result v0

    int-to-long v0, v0

    const-wide/32 v2, 0xffff

    and-long/2addr v0, v2

    add-int/lit8 p1, p1, 0x2

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->half([BI)I

    move-result p0

    int-to-long p0, p0

    const/16 v2, 0x10

    shl-long/2addr p0, v2

    or-long/2addr p0, v0

    return-wide p0
.end method


# virtual methods
.method public declared-synchronized apply(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)Ljava/lang/String;
    .locals 28
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    monitor-enter p0

    .line 56
    :try_start_0
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->guard()V

    const-wide/32 v7, 0x2024029

    const/4 v9, 0x1

    invoke-direct {v1, v7, v8, v9}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->read(JI)[B

    move-result-object v7

    const/4 v10, 0x0

    invoke-static {v7, v10}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->u([BI)I

    move-result v11

    const/4 v7, 0x6

    if-gt v11, v7, :cond_8c

    .line 57
    new-instance v8, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;

    mul-int/lit8 v12, v11, 0x64

    const-wide/32 v13, 0x2024284

    invoke-direct {v8, v1, v13, v14, v12}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;-><init>(Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;JI)V

    new-instance v12, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;

    const-wide/32 v13, 0x203988c

    const/16 v15, 0x28

    invoke-direct {v12, v1, v13, v14, v15}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;-><init>(Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;JI)V

    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v13, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {v13, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 58
    const/4 v14, 0x5

    new-array v15, v14, [Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;

    .line 59
    const/16 v17, 0x0

    move v7, v10

    :goto_0
    const-wide/32 v19, 0x2040000

    const-wide/32 v21, 0x2000000

    if-ge v7, v14, :cond_5

    iget-object v14, v12, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->before:[B

    mul-int/lit8 v10, v7, 0x8

    invoke-static {v14, v10}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->word([BI)J

    move-result-wide v5

    iget-object v14, v12, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->before:[B

    add-int/lit8 v10, v10, 0x4

    invoke-static {v14, v10}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->half([BI)I

    move-result v10

    sget-object v14, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->CAPACITY:[I

    aget v14, v14, v7

    if-ne v10, v14, :cond_4

    cmp-long v14, v5, v21

    if-ltz v14, :cond_4

    mul-int/lit8 v10, v10, 0x4

    move v14, v11

    move-object/from16 v23, v12

    int-to-long v11, v10

    add-long/2addr v11, v5

    cmp-long v11, v11, v19

    if-gtz v11, :cond_4

    new-instance v11, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;

    invoke-direct {v11, v1, v5, v6, v10}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;-><init>(Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;JI)V

    aput-object v11, v15, v7

    aget-object v5, v15, v7

    invoke-interface {v13, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v5, 0x0

    :goto_1
    aget-object v6, v15, v7

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->before:[B

    array-length v6, v6

    if-ge v5, v6, :cond_3

    aget-object v6, v15, v7

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->before:[B

    invoke-static {v6, v5}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->half([BI)I

    move-result v6

    if-nez v6, :cond_2

    aget-object v6, v15, v7

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->before:[B

    add-int/lit8 v10, v5, 0x2

    invoke-static {v6, v10}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->half([BI)I

    move-result v6

    if-eqz v17, :cond_1

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Integer;->intValue()I

    move-result v10

    if-ne v10, v6, :cond_0

    goto :goto_3

    :cond_0
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "Bag changed."

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    :goto_2
    throw v2

    :cond_1
    :goto_3
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    :cond_2
    add-int/lit8 v5, v5, 0x4

    goto :goto_1

    :cond_3
    add-int/lit8 v7, v7, 0x1

    move/from16 v5, p4

    move/from16 v6, p5

    move v11, v14

    move-object/from16 v12, v23

    const/4 v10, 0x0

    const/4 v14, 0x5

    goto :goto_0

    :cond_4
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "Bag changed."

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    goto :goto_2

    .line 60
    :cond_5
    move v14, v11

    if-eqz v17, :cond_8b

    if-nez v3, :cond_6

    move v10, v14

    const/4 v6, -0x1

    goto :goto_4

    :cond_6
    iget-object v6, v8, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->before:[B

    move v10, v14

    invoke-static {v6, v3, v10}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->mon([BLcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;I)I

    move-result v6

    .line 61
    :goto_4
    if-gez v6, :cond_8

    const-string v7, "move"

    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_7

    const-string v7, "switch"

    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_7

    const-string v7, "give"

    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_7

    const-string v7, "take"

    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_7

    const-string v7, "teach"

    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_7

    goto :goto_5

    :cond_7
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "Choose a Pok\u00e9mon."

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 62
    :cond_8
    :goto_5
    if-ltz v6, :cond_a

    iget-boolean v7, v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->egg:Z

    if-eqz v7, :cond_a

    const-string v7, "switch"

    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_9

    goto :goto_6

    :cond_9
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "It has no effect on an Egg."

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 63
    :cond_a
    :goto_6
    const-string v7, "register"

    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    const/16 v11, 0xc

    const/4 v14, 0x2

    const/4 v12, 0x4

    if-eqz v7, :cond_12

    .line 64
    invoke-direct {v1, v4}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->pocket(I)I

    move-result v3

    if-ne v3, v9, :cond_11

    aget-object v3, v15, v9

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->before:[B

    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->stack([BI)I

    move-result v3

    if-ltz v3, :cond_11

    .line 65
    const-wide/32 v6, 0x3005008

    invoke-direct {v1, v6, v7, v12}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->read(JI)[B

    move-result-object v3

    const/4 v6, 0x0

    invoke-static {v3, v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->word([BI)J

    move-result-wide v7

    cmp-long v3, v7, v21

    if-ltz v3, :cond_10

    const-wide/16 v15, 0x3d30

    add-long/2addr v15, v7

    cmp-long v3, v15, v19

    if-gtz v3, :cond_10

    const-wide/32 v5, 0x89f4038

    invoke-direct {v1, v5, v6, v12}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->read(JI)[B

    move-result-object v3

    const/4 v5, 0x0

    invoke-static {v3, v5}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->word([BI)J

    move-result-wide v15

    const-wide/16 v5, 0x3d24

    cmp-long v3, v15, v5

    if-nez v3, :cond_10

    .line 66
    new-instance v3, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;

    const-wide/16 v5, 0x3d24

    add-long/2addr v7, v5

    invoke-direct {v3, v1, v7, v8, v11}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;-><init>(Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;JI)V

    invoke-interface {v13, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 67
    const/4 v5, -0x1

    const/4 v6, 0x0

    const/16 v24, -0x1

    :goto_7
    const/4 v7, 0x6

    if-ge v6, v7, :cond_d

    iget-object v7, v3, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->before:[B

    mul-int/lit8 v8, v6, 0x2

    invoke-static {v7, v8}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->half([BI)I

    move-result v7

    if-ne v7, v4, :cond_b

    move v5, v6

    :cond_b
    if-nez v7, :cond_c

    if-gez v24, :cond_c

    move/from16 v24, v6

    :cond_c
    add-int/lit8 v6, v6, 0x1

    goto :goto_7

    .line 68
    :cond_d
    if-ltz v5, :cond_e

    iget-object v4, v3, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->after:[B

    add-int/lit8 v6, v5, 0x1

    mul-int/2addr v6, v14

    iget-object v7, v3, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->after:[B

    mul-int/lit8 v8, v5, 0x2

    const/4 v11, 0x5

    rsub-int/lit8 v5, v5, 0x5

    mul-int/2addr v5, v14

    invoke-static {v4, v6, v7, v8, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->after:[B

    const/16 v4, 0xa

    const/4 v5, 0x0

    invoke-static {v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->half([BII)V

    goto :goto_8

    .line 69
    :cond_e
    if-gez v24, :cond_f

    iget-object v5, v3, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->after:[B

    iget-object v6, v3, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->after:[B

    const/16 v7, 0xa

    const/4 v8, 0x0

    invoke-static {v5, v14, v6, v8, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/16 v24, 0x5

    :cond_f
    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->after:[B

    mul-int/lit8 v5, v24, 0x2

    invoke-static {v3, v5, v4}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->half([BII)V

    .line 70
    :goto_8
    move v6, v10

    move-object v5, v13

    goto/16 :goto_2d

    .line 65
    :cond_10
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "Registered items unavailable."

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 64
    :cond_11
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "Cannot register that item."

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 70
    :cond_12
    const-string v5, "sort"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1a

    .line 71
    move/from16 v5, p4

    if-ltz v5, :cond_19

    const/4 v3, 0x5

    if-ge v5, v3, :cond_19

    move/from16 v7, p5

    if-ltz v7, :cond_19

    if-gt v7, v14, :cond_19

    .line 72
    aget-object v11, v15, v5

    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    new-instance v8, Ljava/util/HashMap;

    invoke-direct {v8}, Ljava/util/HashMap;-><init>()V

    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    .line 73
    const-wide/32 v3, 0x89f335c

    invoke-direct {v1, v3, v4, v12}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->read(JI)[B

    move-result-object v3

    const/4 v4, 0x0

    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->word([BI)J

    move-result-wide v15

    const-wide/32 v3, 0x8a7b77c

    cmp-long v3, v15, v3

    if-nez v3, :cond_18

    .line 74
    const/4 v3, 0x0

    :goto_9
    iget-object v4, v11, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->before:[B

    array-length v4, v4

    if-ge v3, v4, :cond_15

    iget-object v4, v11, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->before:[B

    invoke-static {v4, v3}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->half([BI)I

    move-result v4

    if-nez v4, :cond_13

    move/from16 v25, v10

    goto :goto_a

    :cond_13
    invoke-direct {v1, v4}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->pocket(I)I

    move-result v15

    if-ne v15, v5, :cond_14

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-interface {v14, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-direct {v1, v4}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->itemName(I)[B

    move-result-object v12

    invoke-interface {v8, v15, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    move/from16 v25, v10

    int-to-long v9, v4

    const-wide/16 v15, 0x2

    mul-long/2addr v9, v15

    const-wide/32 v15, 0x8a7b77c

    add-long/2addr v9, v15

    const/4 v4, 0x1

    invoke-direct {v1, v9, v10, v4}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->read(JI)[B

    move-result-object v9

    const/4 v4, 0x0

    invoke-static {v9, v4}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->u([BI)I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v6, v12, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_a
    add-int/lit8 v3, v3, 0x4

    move/from16 v10, v25

    const/4 v9, 0x1

    const/4 v12, 0x4

    goto :goto_9

    :cond_14
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "Bag changed."

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 75
    :cond_15
    move/from16 v25, v10

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Integer;->intValue()I

    move-result v9

    new-instance v10, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$$ExternalSyntheticLambda0;

    move-object v3, v10

    move-object v4, v11

    move/from16 v5, p5

    move v7, v9

    invoke-direct/range {v3 .. v8}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$$ExternalSyntheticLambda0;-><init>(Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;ILjava/util/Map;ILjava/util/Map;)V

    invoke-interface {v14, v10}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 76
    const/4 v3, 0x0

    :goto_b
    iget-object v4, v11, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->after:[B

    array-length v4, v4

    if-ge v3, v4, :cond_16

    iget-object v4, v11, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->after:[B

    const/4 v5, 0x0

    invoke-static {v4, v3, v5}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->half([BII)V

    iget-object v4, v11, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->after:[B

    add-int/lit8 v5, v3, 0x2

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-static {v4, v5, v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->half([BII)V

    add-int/lit8 v3, v3, 0x4

    goto :goto_b

    :cond_16
    const/4 v3, 0x0

    :goto_c
    invoke-interface {v14}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_17

    iget-object v4, v11, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->before:[B

    invoke-interface {v14, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    iget-object v6, v11, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->after:[B

    mul-int/lit8 v7, v3, 0x4

    const/4 v8, 0x4

    invoke-static {v4, v5, v6, v7, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_c

    .line 77
    :cond_17
    move-object v5, v13

    move/from16 v6, v25

    goto/16 :goto_2d

    .line 73
    :cond_18
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "Item sorting unavailable."

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 71
    :cond_19
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "Choose a pocket and sort order."

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 77
    :cond_1a
    move/from16 v5, p4

    move/from16 v7, p5

    move/from16 v25, v10

    const-string v9, "shiny"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    const/16 v10, 0x10

    if-eqz v9, :cond_25

    .line 78
    iget-object v4, v8, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->before:[B

    add-int/lit8 v5, v6, 0x20

    invoke-static {v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->half([BI)I

    move-result v4

    and-int/lit16 v4, v4, 0x7ff

    .line 79
    const/16 v5, 0xf6

    if-eq v4, v5, :cond_1b

    const/16 v5, 0x18e

    if-eq v4, v5, :cond_1b

    const/16 v5, 0x1f0

    if-ne v4, v5, :cond_24

    :cond_1b
    iget-object v4, v8, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->before:[B

    add-int/lit8 v5, v6, 0x45

    invoke-static {v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->u([BI)I

    move-result v4

    const/16 v5, 0x85

    if-ne v4, v5, :cond_24

    iget-object v4, v8, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->before:[B

    add-int/lit8 v5, v6, 0x46

    invoke-static {v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->half([BI)I

    move-result v4

    and-int/lit8 v4, v4, 0x7f

    const/16 v9, 0xa

    if-ne v4, v9, :cond_24

    iget-object v4, v8, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->before:[B

    add-int/lit8 v5, v6, 0x48

    invoke-static {v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->word([BI)J

    move-result-wide v11

    const-wide/32 v14, 0x40000000

    and-long/2addr v11, v14

    const-wide/16 v14, 0x0

    cmp-long v4, v11, v14

    if-nez v4, :cond_24

    .line 80
    const-wide/32 v11, 0x300500c

    const/4 v4, 0x4

    invoke-direct {v1, v11, v12, v4}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->read(JI)[B

    move-result-object v7

    const/4 v4, 0x0

    invoke-static {v7, v4}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->word([BI)J

    move-result-wide v11

    .line 81
    cmp-long v4, v11, v21

    if-ltz v4, :cond_23

    const-wide/16 v14, 0xe

    add-long/2addr v14, v11

    cmp-long v4, v14, v19

    if-gtz v4, :cond_23

    const-wide/16 v14, 0xa

    add-long/2addr v11, v14

    const/4 v4, 0x4

    invoke-direct {v1, v11, v12, v4}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->read(JI)[B

    move-result-object v7

    const/4 v4, 0x0

    invoke-static {v7, v4}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->word([BI)J

    move-result-wide v11

    iget-wide v3, v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->otId:J

    cmp-long v3, v11, v3

    if-nez v3, :cond_23

    .line 82
    iget-object v3, v8, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->before:[B

    invoke-static {v3, v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->word([BI)J

    move-result-wide v3

    iget-object v7, v8, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->before:[B

    add-int/lit8 v9, v6, 0x4

    invoke-static {v7, v9}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->word([BI)J

    move-result-wide v11

    ushr-long v14, v3, v10

    const-wide/32 v16, 0xffff

    and-long v16, v3, v16

    xor-long v14, v14, v16

    move/from16 p3, v5

    move/from16 v23, v6

    ushr-long v5, v11, v10

    xor-long/2addr v14, v5

    const-wide/32 v16, 0xffff

    and-long v11, v11, v16

    xor-long/2addr v14, v11

    const-wide/16 v16, 0x8

    cmp-long v7, v14, v16

    if-gez v7, :cond_1c

    move-wide v14, v3

    goto :goto_d

    :cond_1c
    const-wide/16 v14, -0x1

    .line 83
    :goto_d
    const/4 v7, 0x0

    :goto_e
    const/16 v9, 0x100

    if-ge v7, v9, :cond_1f

    const-wide/16 v16, 0x0

    cmp-long v9, v14, v16

    if-gez v9, :cond_1f

    const/4 v9, 0x0

    :goto_f
    const/16 v10, 0x8

    if-ge v9, v10, :cond_1e

    .line 84
    shl-int/lit8 v10, v7, 0x8

    move-object/from16 v26, v13

    long-to-int v13, v3

    and-int/lit16 v13, v13, 0xff

    or-int/2addr v10, v13

    long-to-int v13, v11

    xor-int/2addr v13, v10

    move-wide/from16 p4, v11

    long-to-int v11, v5

    xor-int/2addr v11, v13

    xor-int/2addr v11, v9

    .line 85
    int-to-long v11, v11

    const/16 v13, 0x10

    shl-long/2addr v11, v13

    move-wide/from16 v16, v5

    int-to-long v5, v10

    or-long/2addr v5, v11

    .line 86
    const-wide/16 v10, 0x19

    rem-long v10, v5, v10

    const-wide/16 v12, 0x19

    rem-long v12, v3, v12

    cmp-long v10, v10, v12

    if-nez v10, :cond_1d

    const-wide/16 v10, 0xa

    rem-long v10, v5, v10

    const-wide/16 v12, 0xa

    rem-long v12, v3, v12

    cmp-long v10, v10, v12

    if-nez v10, :cond_1d

    move-wide v14, v5

    goto :goto_10

    .line 83
    :cond_1d
    add-int/lit8 v9, v9, 0x1

    move-wide/from16 v11, p4

    move-wide/from16 v5, v16

    move-object/from16 v13, v26

    const/16 v10, 0x10

    goto :goto_f

    :cond_1e
    move-wide/from16 v16, v5

    move-wide/from16 p4, v11

    move-object/from16 v26, v13

    :goto_10
    add-int/lit8 v7, v7, 0x1

    move-wide/from16 v11, p4

    move-wide/from16 v5, v16

    move-object/from16 v13, v26

    const/16 v10, 0x10

    goto :goto_e

    :cond_1f
    move-object/from16 v26, v13

    .line 88
    const-wide/16 v3, 0x0

    cmp-long v3, v14, v3

    if-ltz v3, :cond_22

    .line 89
    const/4 v3, 0x0

    :goto_11
    const/4 v4, 0x4

    if-ge v3, v4, :cond_20

    iget-object v4, v8, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->after:[B

    add-int v6, v23, v3

    mul-int/lit8 v5, v3, 0x8

    ushr-long v9, v14, v5

    long-to-int v5, v9

    int-to-byte v5, v5

    aput-byte v5, v4, v6

    add-int/lit8 v3, v3, 0x1

    goto :goto_11

    .line 90
    :cond_20
    iget-object v3, v8, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->after:[B

    add-int/lit8 v6, v23, 0x1e

    iget-object v4, v8, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->before:[B

    invoke-static {v4, v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->half([BI)I

    move-result v4

    and-int/lit16 v4, v4, -0x4001

    invoke-static {v3, v6, v4}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->half([BII)V

    .line 91
    iget-object v3, v8, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->before:[B

    move/from16 v6, p3

    invoke-static {v3, v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->word([BI)J

    move-result-wide v3

    const-wide/32 v9, 0x3fffffff

    or-long/2addr v3, v9

    .line 92
    const/4 v5, 0x0

    :goto_12
    const/4 v7, 0x4

    if-ge v5, v7, :cond_21

    iget-object v7, v8, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->after:[B

    add-int v9, v6, v5

    mul-int/lit8 v10, v5, 0x8

    ushr-long v10, v3, v10

    long-to-int v10, v10

    int-to-byte v10, v10

    aput-byte v10, v7, v9

    add-int/lit8 v5, v5, 0x1

    goto :goto_12

    .line 93
    :cond_21
    move/from16 v6, v25

    move-object/from16 v5, v26

    goto/16 :goto_2d

    .line 88
    :cond_22
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "Starter personality unavailable."

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 81
    :cond_23
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "Starter trainer changed."

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 79
    :cond_24
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "This is not the original starter."

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 93
    :cond_25
    move/from16 v23, v6

    move-object/from16 v26, v13

    const/16 v9, 0xa

    const-string v6, "move"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    const/4 v10, 0x3

    if-eqz v6, :cond_29

    .line 94
    if-ltz v5, :cond_28

    if-gt v5, v10, :cond_28

    if-ltz v7, :cond_28

    if-gt v7, v10, :cond_28

    iget-object v4, v8, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->before:[B

    add-int/lit8 v6, v23, 0x2c

    mul-int/lit8 v9, v5, 0x2

    add-int v11, v6, v9

    invoke-static {v4, v11}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->half([BI)I

    move-result v4

    if-eqz v4, :cond_28

    iget-object v4, v8, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->before:[B

    mul-int/lit8 v12, v7, 0x2

    add-int v13, v6, v12

    invoke-static {v4, v13}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->half([BI)I

    move-result v4

    if-eqz v4, :cond_28

    .line 95
    const/4 v4, 0x0

    :goto_13
    const/4 v15, 0x4

    if-ge v4, v15, :cond_27

    iget-object v15, v8, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->before:[B

    mul-int/lit8 v17, v4, 0x2

    add-int v10, v6, v17

    invoke-static {v15, v10}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->half([BI)I

    move-result v10

    iget-object v15, v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    aget v15, v15, v4

    if-ne v10, v15, :cond_26

    iget-object v10, v8, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->before:[B

    add-int/lit8 v15, v23, 0x34

    add-int/2addr v15, v4

    invoke-static {v10, v15}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->u([BI)I

    move-result v10

    iget-object v15, v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->pp:[I

    aget v15, v15, v4

    if-ne v10, v15, :cond_26

    add-int/lit8 v4, v4, 0x1

    const/4 v10, 0x3

    goto :goto_13

    :cond_26
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "Moves changed."

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 96
    :cond_27
    iget-object v3, v8, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->after:[B

    invoke-static {v3, v11, v13, v14}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->swap([BIII)V

    iget-object v3, v8, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->after:[B

    add-int/lit8 v6, v23, 0x34

    add-int v4, v6, v5

    add-int/2addr v6, v7

    const/4 v5, 0x1

    invoke-static {v3, v4, v6, v5}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->swap([BIII)V

    .line 97
    iget-object v3, v8, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->before:[B

    const/16 v4, 0x28

    add-int/lit8 v6, v23, 0x28

    invoke-static {v3, v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->u([BI)I

    move-result v3

    shr-int v4, v3, v9

    const/4 v5, 0x3

    and-int/2addr v4, v5

    shr-int v7, v3, v12

    and-int/2addr v7, v5

    iget-object v8, v8, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->after:[B

    shl-int v10, v5, v9

    shl-int/2addr v5, v12

    or-int/2addr v5, v10

    not-int v5, v5

    and-int/2addr v3, v5

    shl-int/2addr v4, v12

    or-int/2addr v3, v4

    shl-int v4, v7, v9

    or-int/2addr v3, v4

    int-to-byte v3, v3

    aput-byte v3, v8, v6

    .line 98
    move/from16 v6, v25

    goto :goto_14

    .line 94
    :cond_28
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "Choose two moves."

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 98
    :cond_29
    const-string v6, "switch"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    const/16 v10, 0x64

    if-eqz v6, :cond_2b

    if-ltz v7, :cond_2a

    move/from16 v6, v25

    if-ge v7, v6, :cond_2a

    iget-object v3, v8, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->before:[B

    mul-int/2addr v7, v10

    invoke-static {v3, v7}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->word([BI)J

    move-result-wide v11

    invoke-static/range {p4 .. p4}, Ljava/lang/Integer;->toUnsignedLong(I)J

    move-result-wide v13

    cmp-long v3, v11, v13

    if-nez v3, :cond_2a

    iget-object v3, v8, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->before:[B

    add-int/lit8 v5, v7, 0x20

    invoke-static {v3, v5}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->half([BI)I

    move-result v3

    rem-int/lit16 v3, v3, 0x800

    if-ne v3, v4, :cond_2a

    iget-object v3, v8, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->after:[B

    move/from16 v12, v23

    invoke-static {v3, v12, v7, v10}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->swap([BIII)V

    :goto_14
    move-object/from16 v5, v26

    goto/16 :goto_2d

    :cond_2a
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "Party changed."

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 99
    :cond_2b
    move/from16 v12, v23

    move/from16 v6, v25

    const-string v13, "give"

    invoke-virtual {v2, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    const/16 v9, 0x22

    if-nez v13, :cond_6c

    const-string v13, "take"

    invoke-virtual {v2, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_2c

    move/from16 v27, v12

    move-object/from16 v16, v15

    move-object/from16 v5, v26

    goto/16 :goto_29

    .line 103
    :cond_2c
    const-string v13, "toss"

    invoke-virtual {v2, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    const/16 v10, 0x2c

    if-eqz v13, :cond_2f

    invoke-direct {v1, v4}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->pocket(I)I

    move-result v3

    int-to-long v8, v4

    const-wide/16 v11, 0x2c

    mul-long/2addr v8, v11

    const-wide/32 v11, 0x8876200

    add-long/2addr v8, v11

    invoke-direct {v1, v8, v9, v10}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->read(JI)[B

    move-result-object v8

    const/4 v9, 0x1

    if-eq v3, v9, :cond_2e

    const/16 v9, 0x18

    invoke-static {v8, v9}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->u([BI)I

    move-result v8

    if-nez v8, :cond_2e

    aget-object v8, v15, v3

    iget-object v8, v8, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->before:[B

    invoke-static {v8, v4}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->stack([BI)I

    move-result v8

    if-ltz v8, :cond_2d

    aget-object v9, v15, v3

    iget-object v9, v9, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->before:[B

    add-int/2addr v8, v14

    invoke-static {v9, v8}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->half([BI)I

    move-result v8

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Integer;->intValue()I

    move-result v9

    xor-int/2addr v8, v9

    if-ne v7, v8, :cond_2d

    aget-object v3, v15, v3

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->after:[B

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Integer;->intValue()I

    move-result v7

    invoke-static {v3, v4, v5, v7}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->remove([BIII)V

    .line 104
    move-object/from16 v5, v26

    goto/16 :goto_2d

    .line 103
    :cond_2d
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "Bag changed."

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    :goto_15
    throw v2

    :cond_2e
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "Cannot toss that item."

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    goto :goto_15

    .line 104
    :cond_2f
    const-string v13, "teach"

    invoke-virtual {v2, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_39

    .line 105
    invoke-direct {v1, v4}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->pocket(I)I

    move-result v9

    const/4 v13, 0x3

    if-ne v9, v13, :cond_38

    aget-object v9, v15, v13

    iget-object v9, v9, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->before:[B

    invoke-static {v9, v4}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->stack([BI)I

    move-result v9

    if-ltz v9, :cond_38

    if-ltz v5, :cond_38

    const/4 v9, 0x3

    if-gt v5, v9, :cond_38

    .line 106
    move/from16 v27, v12

    int-to-long v11, v4

    const-wide/16 v17, 0x2c

    mul-long v11, v11, v17

    const-wide/32 v17, 0x8876200

    add-long v11, v11, v17

    invoke-direct {v1, v11, v12, v10}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->read(JI)[B

    move-result-object v4

    const/16 v9, 0x19

    invoke-static {v4, v9}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->u([BI)I

    move-result v4

    const/4 v9, 0x1

    sub-int/2addr v4, v9

    if-ltz v4, :cond_37

    const/16 v9, 0x80

    if-ge v4, v9, :cond_37

    .line 107
    const-wide/32 v9, 0x8043c68

    const/4 v11, 0x4

    invoke-direct {v1, v9, v10, v11}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->read(JI)[B

    move-result-object v9

    const/4 v10, 0x0

    invoke-static {v9, v10}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->word([BI)J

    move-result-wide v11

    const-wide/32 v9, 0x9650484

    cmp-long v9, v11, v9

    if-nez v9, :cond_36

    .line 108
    iget v9, v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    int-to-long v9, v9

    const-wide/16 v17, 0x10

    mul-long v9, v9, v17

    add-long/2addr v11, v9

    const/16 v9, 0x10

    invoke-direct {v1, v11, v12, v9}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->read(JI)[B

    move-result-object v9

    div-int/lit8 v10, v4, 0x8

    invoke-static {v9, v10}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->u([BI)I

    move-result v9

    rem-int/lit8 v10, v4, 0x8

    const/4 v11, 0x1

    shl-int v10, v11, v10

    and-int/2addr v9, v10

    if-eqz v9, :cond_35

    .line 109
    int-to-long v9, v4

    const-wide/16 v11, 0x2

    mul-long/2addr v9, v11

    const-wide/32 v11, 0x9a42b2a

    add-long/2addr v9, v11

    invoke-direct {v1, v9, v10, v14}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->read(JI)[B

    move-result-object v4

    const/4 v9, 0x0

    invoke-static {v4, v9}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->half([BI)I

    move-result v4

    const/4 v9, 0x1

    if-lt v4, v9, :cond_34

    const/16 v9, 0x339

    if-gt v4, v9, :cond_34

    .line 110
    const/4 v9, 0x0

    :goto_16
    const/4 v10, 0x4

    if-ge v9, v10, :cond_32

    iget-object v10, v8, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->before:[B

    add-int/lit8 v11, v27, 0x2c

    mul-int/lit8 v12, v9, 0x2

    add-int/2addr v11, v12

    invoke-static {v10, v11}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->half([BI)I

    move-result v10

    iget-object v11, v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    aget v11, v11, v9

    if-ne v10, v11, :cond_31

    iget-object v10, v8, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->before:[B

    add-int/lit8 v11, v27, 0x34

    add-int/2addr v11, v9

    invoke-static {v10, v11}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->u([BI)I

    move-result v10

    iget-object v11, v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->pp:[I

    aget v11, v11, v9

    if-ne v10, v11, :cond_31

    iget-object v10, v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    aget v10, v10, v9

    if-eq v10, v4, :cond_30

    add-int/lit8 v9, v9, 0x1

    goto :goto_16

    :cond_30
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "It already knows this move."

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    :goto_17
    throw v2

    :cond_31
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "Moves changed."

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    goto :goto_17

    .line 111
    :cond_32
    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    aget v3, v3, v5

    if-ne v7, v3, :cond_33

    .line 112
    iget-object v3, v8, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->after:[B

    add-int/lit8 v7, v27, 0x2c

    mul-int/lit8 v9, v5, 0x2

    add-int/2addr v7, v9

    invoke-static {v3, v7, v4}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->half([BII)V

    iget-object v3, v8, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->after:[B

    add-int/lit8 v7, v27, 0x34

    add-int/2addr v7, v5

    int-to-long v4, v4

    const-wide/16 v10, 0xc

    mul-long/2addr v4, v10

    const-wide/32 v10, 0x8a769af

    add-long/2addr v4, v10

    const/16 v10, 0xc

    invoke-direct {v1, v4, v5, v10}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->read(JI)[B

    move-result-object v4

    const/4 v5, 0x4

    invoke-static {v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->u([BI)I

    move-result v4

    int-to-byte v4, v4

    aput-byte v4, v3, v7

    iget-object v3, v8, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->after:[B

    const/16 v4, 0x28

    add-int/lit8 v4, v27, 0x28

    iget-object v5, v8, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->before:[B

    invoke-static {v5, v4}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->u([BI)I

    move-result v5

    const/4 v7, 0x3

    shl-int/2addr v7, v9

    not-int v7, v7

    and-int/2addr v5, v7

    int-to-byte v5, v5

    aput-byte v5, v3, v4

    .line 113
    move-object/from16 v5, v26

    goto/16 :goto_2d

    .line 111
    :cond_33
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "Move slot changed."

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 109
    :cond_34
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "TM changed."

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 108
    :cond_35
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "It is not compatible."

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 107
    :cond_36
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "TM compatibility unavailable."

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 106
    :cond_37
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "TM changed."

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 105
    :cond_38
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "Choose a TM and move slot."

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 113
    :cond_39
    move/from16 v27, v12

    const-string v7, "use"

    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_52

    const/16 v7, 0xd

    if-lt v4, v7, :cond_3a

    const/16 v7, 0x1d

    if-le v4, v7, :cond_3c

    :cond_3a
    const/16 v7, 0x26

    if-eq v4, v7, :cond_3c

    const/16 v7, 0x27

    if-eq v4, v7, :cond_3c

    const/16 v7, 0x85

    if-lt v4, v7, :cond_3b

    const/16 v7, 0x8e

    if-gt v4, v7, :cond_3b

    const/16 v7, 0x8a

    if-eq v4, v7, :cond_3b

    goto :goto_18

    :cond_3b
    move-object/from16 v16, v15

    goto/16 :goto_1f

    .line 114
    :cond_3c
    :goto_18
    if-ltz v27, :cond_51

    .line 115
    add-int/lit8 v5, v4, -0xd

    int-to-long v9, v5

    const-wide/16 v11, 0x4

    mul-long/2addr v9, v11

    const-wide/32 v11, 0x8800ff0

    add-long/2addr v9, v11

    const/4 v5, 0x4

    invoke-direct {v1, v9, v10, v5}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->read(JI)[B

    move-result-object v7

    const/4 v5, 0x0

    invoke-static {v7, v5}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->word([BI)J

    move-result-wide v9

    const-wide/32 v11, 0x8000000

    cmp-long v5, v9, v11

    if-ltz v5, :cond_50

    const-wide/16 v11, 0x7

    add-long/2addr v11, v9

    const-wide/32 v19, 0xa000000

    cmp-long v5, v11, v19

    if-gtz v5, :cond_50

    const/4 v5, 0x7

    invoke-direct {v1, v9, v10, v5}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->read(JI)[B

    move-result-object v5

    .line 116
    const/4 v7, 0x0

    invoke-static {v5, v7}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->u([BI)I

    move-result v9

    if-nez v9, :cond_4f

    const/4 v7, 0x1

    invoke-static {v5, v7}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->u([BI)I

    move-result v9

    if-nez v9, :cond_4f

    invoke-static {v5, v14}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->u([BI)I

    move-result v7

    if-nez v7, :cond_4f

    const/4 v7, 0x5

    invoke-static {v5, v7}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->u([BI)I

    move-result v7

    if-nez v7, :cond_4f

    const/4 v7, 0x4

    invoke-static {v5, v7}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->u([BI)I

    move-result v9

    and-int/lit8 v7, v9, -0x45

    if-nez v7, :cond_4f

    const/4 v7, 0x3

    invoke-static {v5, v7}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->u([BI)I

    move-result v9

    and-int/lit8 v7, v9, -0x40

    if-nez v7, :cond_4f

    .line 117
    iget-object v7, v8, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->before:[B

    add-int/lit8 v9, v27, 0x56

    invoke-static {v7, v9}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->half([BI)I

    move-result v7

    iget-object v10, v8, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->before:[B

    add-int/lit8 v11, v27, 0x58

    invoke-static {v10, v11}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->half([BI)I

    move-result v10

    iget-object v11, v8, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->before:[B

    add-int/lit8 v12, v27, 0x50

    move-object/from16 v16, v15

    invoke-static {v11, v12}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->word([BI)J

    move-result-wide v14

    long-to-int v11, v14

    .line 118
    iget v13, v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    if-ne v7, v13, :cond_4e

    iget v13, v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    if-ne v10, v13, :cond_4e

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->status:I

    if-ne v11, v3, :cond_4e

    const/4 v3, 0x1

    if-lt v10, v3, :cond_4e

    if-gt v7, v10, :cond_4e

    .line 119
    const/4 v3, 0x4

    invoke-static {v5, v3}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->u([BI)I

    move-result v13

    and-int/lit8 v3, v13, 0x40

    if-eqz v3, :cond_3d

    const/4 v3, 0x1

    goto :goto_19

    :cond_3d
    const/4 v3, 0x0

    :goto_19
    if-eqz v3, :cond_3e

    if-nez v7, :cond_3f

    :cond_3e
    if-nez v3, :cond_40

    if-eqz v7, :cond_3f

    goto :goto_1a

    :cond_3f
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "It has no effect."

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 120
    :cond_40
    :goto_1a
    const/4 v13, 0x4

    invoke-static {v5, v13}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->u([BI)I

    move-result v14

    and-int/2addr v14, v13

    if-eqz v14, :cond_45

    const/4 v13, 0x6

    invoke-static {v5, v13}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->u([BI)I

    move-result v13

    if-eqz v3, :cond_42

    const/16 v3, 0xff

    if-ne v13, v3, :cond_41

    goto :goto_1b

    :cond_41
    div-int/lit8 v10, v10, 0x2

    const/4 v3, 0x1

    invoke-static {v3, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    goto :goto_1b

    :cond_42
    const/16 v3, 0xff

    if-ne v13, v3, :cond_43

    goto :goto_1b

    :cond_43
    const/16 v3, 0xfe

    if-ne v13, v3, :cond_44

    div-int/lit8 v3, v10, 0x4

    const/4 v13, 0x1

    invoke-static {v13, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    move v13, v3

    :cond_44
    add-int/2addr v13, v7

    invoke-static {v10, v13}, Ljava/lang/Math;->min(II)I

    move-result v10

    goto :goto_1b

    :cond_45
    move v10, v7

    .line 121
    :goto_1b
    const/4 v3, 0x3

    invoke-static {v5, v3}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->u([BI)I

    move-result v3

    and-int/lit8 v5, v3, 0x20

    if-eqz v5, :cond_46

    and-int/lit8 v5, v11, -0x8

    goto :goto_1c

    :cond_46
    move v5, v11

    :goto_1c
    and-int/lit8 v13, v3, 0x10

    if-eqz v13, :cond_47

    and-int/lit16 v5, v5, -0x89

    :cond_47
    and-int/lit8 v13, v3, 0x8

    if-eqz v13, :cond_48

    and-int/lit8 v5, v5, -0x11

    :cond_48
    and-int/lit8 v13, v3, 0x4

    if-eqz v13, :cond_49

    and-int/lit8 v5, v5, -0x21

    :cond_49
    const/4 v13, 0x2

    and-int/2addr v3, v13

    if-eqz v3, :cond_4a

    and-int/lit8 v5, v5, -0x41

    .line 122
    :cond_4a
    if-ne v10, v7, :cond_4c

    if-eq v5, v11, :cond_4b

    goto :goto_1d

    :cond_4b
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "It has no effect."

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_4c
    :goto_1d
    iget-object v3, v8, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->after:[B

    invoke-static {v3, v9, v10}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->half([BII)V

    const/4 v3, 0x0

    :goto_1e
    const/4 v7, 0x4

    if-ge v3, v7, :cond_4d

    iget-object v7, v8, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->after:[B

    add-int v9, v12, v3

    mul-int/lit8 v10, v3, 0x8

    ushr-int v10, v5, v10

    int-to-byte v10, v10

    aput-byte v10, v7, v9

    add-int/lit8 v3, v3, 0x1

    goto :goto_1e

    :cond_4d
    invoke-direct {v1, v4}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->pocket(I)I

    move-result v3

    aget-object v3, v16, v3

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->after:[B

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Integer;->intValue()I

    move-result v5

    const/4 v7, 0x1

    invoke-static {v3, v4, v7, v5}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->remove([BIII)V

    .line 123
    move-object/from16 v5, v26

    goto/16 :goto_2d

    .line 118
    :cond_4e
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "Party changed."

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 116
    :cond_4f
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "Item effect unavailable."

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 115
    :cond_50
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "Item effect unavailable."

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 114
    :cond_51
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "Choose a Pok\u00e9mon."

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 113
    :cond_52
    move-object/from16 v16, v15

    .line 123
    :goto_1f
    const-string v7, "use"

    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_65

    const/16 v7, 0x47

    const/16 v11, 0x45

    if-lt v4, v9, :cond_53

    const/16 v12, 0x25

    if-le v4, v12, :cond_54

    :cond_53
    const/16 v12, 0x8a

    if-eq v4, v12, :cond_54

    if-eq v4, v11, :cond_54

    if-ne v4, v7, :cond_65

    .line 124
    :cond_54
    if-ltz v27, :cond_64

    if-ltz v5, :cond_64

    const/4 v10, 0x3

    if-gt v5, v10, :cond_64

    iget v10, v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    if-lez v10, :cond_64

    .line 125
    const/4 v10, 0x0

    :goto_20
    const/4 v12, 0x4

    if-ge v10, v12, :cond_56

    iget-object v12, v8, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->before:[B

    add-int/lit8 v14, v27, 0x2c

    mul-int/lit8 v15, v10, 0x2

    add-int/2addr v14, v15

    invoke-static {v12, v14}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->half([BI)I

    move-result v12

    iget-object v14, v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    aget v14, v14, v10

    if-ne v12, v14, :cond_55

    iget-object v12, v8, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->before:[B

    add-int/lit8 v14, v27, 0x34

    add-int/2addr v14, v10

    invoke-static {v12, v14}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->u([BI)I

    move-result v12

    iget-object v14, v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->pp:[I

    aget v14, v14, v10

    if-ne v12, v14, :cond_55

    add-int/lit8 v10, v10, 0x1

    goto :goto_20

    :cond_55
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "Moves changed."

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 126
    :cond_56
    nop

    .line 127
    const/4 v10, 0x0

    const/4 v12, 0x0

    :goto_21
    const/4 v14, 0x4

    if-ge v10, v14, :cond_62

    .line 128
    if-eq v4, v9, :cond_57

    const/16 v14, 0x23

    if-eq v4, v14, :cond_57

    const/16 v14, 0x8a

    if-eq v4, v14, :cond_57

    if-eq v4, v11, :cond_57

    if-ne v4, v7, :cond_58

    :cond_57
    if-eq v10, v5, :cond_58

    goto/16 :goto_26

    .line 129
    :cond_58
    iget-object v14, v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    aget v14, v14, v10

    if-nez v14, :cond_59

    goto/16 :goto_26

    :cond_59
    int-to-long v14, v14

    const-wide/16 v18, 0xc

    mul-long v14, v14, v18

    const-wide/32 v18, 0x8a769af

    add-long v14, v14, v18

    const/16 v13, 0xc

    invoke-direct {v1, v14, v15, v13}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->read(JI)[B

    move-result-object v14

    const/4 v15, 0x4

    invoke-static {v14, v15}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->u([BI)I

    move-result v14

    iget-object v15, v8, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->before:[B

    add-int/lit8 v13, v27, 0x28

    invoke-static {v15, v13}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->u([BI)I

    move-result v15

    mul-int/lit8 v19, v10, 0x2

    shr-int v15, v15, v19

    const/16 v20, 0x3

    and-int/lit8 v15, v15, 0x3

    mul-int v20, v14, v15

    div-int/lit8 v21, v20, 0x5

    add-int v9, v14, v21

    iget-object v7, v8, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->before:[B

    add-int/lit8 v21, v27, 0x34

    add-int v11, v21, v10

    invoke-static {v7, v11}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->u([BI)I

    move-result v7

    .line 130
    const/4 v5, 0x1

    if-lt v14, v5, :cond_61

    const/16 v5, 0x40

    if-gt v14, v5, :cond_61

    if-gt v7, v9, :cond_61

    .line 131
    const/16 v5, 0x45

    if-eq v4, v5, :cond_5d

    const/16 v5, 0x47

    if-ne v4, v5, :cond_5a

    goto :goto_24

    .line 132
    :cond_5a
    const/16 v5, 0x23

    if-eq v4, v5, :cond_5c

    const/16 v5, 0x25

    if-ne v4, v5, :cond_5b

    goto :goto_22

    :cond_5b
    const/16 v5, 0xa

    goto :goto_23

    :cond_5c
    :goto_22
    move v5, v9

    :goto_23
    add-int/2addr v5, v7

    invoke-static {v9, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    if-eq v5, v7, :cond_60

    iget-object v7, v8, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->after:[B

    int-to-byte v5, v5

    aput-byte v5, v7, v11

    const/4 v12, 0x1

    goto :goto_26

    .line 131
    :cond_5d
    :goto_24
    const/16 v5, 0x47

    if-ne v4, v5, :cond_5e

    const/4 v9, 0x3

    goto :goto_25

    :cond_5e
    add-int/lit8 v9, v15, 0x1

    :goto_25
    const/4 v5, 0x3

    if-eq v15, v5, :cond_60

    const/4 v5, 0x1

    if-gt v14, v5, :cond_5f

    goto :goto_26

    :cond_5f
    mul-int/2addr v14, v9

    const/4 v5, 0x5

    div-int/2addr v14, v5

    div-int/lit8 v20, v20, 0x5

    sub-int v14, v14, v20

    iget-object v12, v8, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->after:[B

    iget-object v15, v8, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->after:[B

    invoke-static {v15, v13}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->u([BI)I

    move-result v15

    const/16 v20, 0x3

    shl-int v5, v20, v19

    not-int v5, v5

    and-int/2addr v5, v15

    shl-int v9, v9, v19

    or-int/2addr v5, v9

    int-to-byte v5, v5

    aput-byte v5, v12, v13

    iget-object v5, v8, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->after:[B

    add-int/2addr v7, v14

    int-to-byte v7, v7

    aput-byte v7, v5, v11

    const/4 v12, 0x1

    .line 127
    :cond_60
    :goto_26
    add-int/lit8 v10, v10, 0x1

    move/from16 v5, p4

    const/16 v7, 0x47

    const/16 v9, 0x22

    const/16 v11, 0x45

    goto/16 :goto_21

    .line 130
    :cond_61
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "Moves changed."

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 134
    :cond_62
    if-eqz v12, :cond_63

    invoke-direct {v1, v4}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->pocket(I)I

    move-result v3

    aget-object v3, v16, v3

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->after:[B

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Integer;->intValue()I

    move-result v5

    const/4 v7, 0x1

    invoke-static {v3, v4, v7, v5}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->remove([BIII)V

    .line 135
    move-object/from16 v5, v26

    goto/16 :goto_2d

    .line 134
    :cond_63
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "It has no effect."

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 124
    :cond_64
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "Choose a Pok\u00e9mon and move."

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 135
    :cond_65
    const-string v3, "use"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6b

    const/16 v3, 0x53

    if-eq v4, v3, :cond_66

    const/16 v3, 0x54

    if-eq v4, v3, :cond_66

    const/16 v3, 0x56

    if-ne v4, v3, :cond_6b

    .line 136
    :cond_66
    const-wide/32 v7, 0x3005008

    const/4 v3, 0x4

    invoke-direct {v1, v7, v8, v3}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->read(JI)[B

    move-result-object v3

    const/4 v5, 0x0

    invoke-static {v3, v5}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->word([BI)J

    move-result-wide v7

    cmp-long v3, v7, v21

    if-ltz v3, :cond_6a

    const-wide/16 v11, 0x1042

    add-long/2addr v11, v7

    cmp-long v3, v11, v19

    if-gtz v3, :cond_6a

    .line 137
    new-instance v3, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;

    const-wide/16 v11, 0x1040

    add-long/2addr v7, v11

    const/4 v5, 0x2

    invoke-direct {v3, v1, v7, v8, v5}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;-><init>(Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;JI)V

    new-instance v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;

    const-wide/32 v8, 0x203c748

    invoke-direct {v7, v1, v8, v9, v5}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;-><init>(Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;JI)V

    iget-object v5, v3, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->before:[B

    const/4 v8, 0x0

    invoke-static {v5, v8}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->half([BI)I

    move-result v5

    if-nez v5, :cond_69

    int-to-long v8, v4

    const-wide/16 v11, 0x2c

    mul-long/2addr v8, v11

    const-wide/32 v11, 0x8876200

    add-long/2addr v8, v11

    invoke-direct {v1, v8, v9, v10}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->read(JI)[B

    move-result-object v5

    const/16 v8, 0x13

    invoke-static {v5, v8}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->u([BI)I

    move-result v5

    const/16 v8, 0x64

    if-eq v5, v8, :cond_68

    const/16 v8, 0xc8

    if-eq v5, v8, :cond_68

    const/16 v8, 0xfa

    if-ne v5, v8, :cond_67

    goto :goto_28

    :cond_67
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "Repel effect unavailable."

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    :goto_27
    throw v2

    :cond_68
    :goto_28
    iget-object v8, v3, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->after:[B

    const/4 v9, 0x0

    invoke-static {v8, v9, v5}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->half([BII)V

    iget-object v5, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->after:[B

    invoke-static {v5, v9, v4}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->half([BII)V

    move-object/from16 v5, v26

    invoke-interface {v5, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {v5, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-direct {v1, v4}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->pocket(I)I

    move-result v3

    aget-object v3, v16, v3

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->after:[B

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Integer;->intValue()I

    move-result v7

    const/4 v8, 0x1

    invoke-static {v3, v4, v8, v7}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->remove([BIII)V

    .line 138
    goto/16 :goto_2d

    .line 137
    :cond_69
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "Repel is still active."

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    goto :goto_27

    .line 136
    :cond_6a
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "Save pointer changed."

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 138
    :cond_6b
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "This item action is still being verified."

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 99
    :cond_6c
    move/from16 v27, v12

    move-object/from16 v16, v15

    move-object/from16 v5, v26

    .line 100
    :goto_29
    iget-object v7, v8, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->before:[B

    const/16 v9, 0x22

    add-int/lit8 v9, v27, 0x22

    invoke-static {v7, v9}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->half([BI)I

    move-result v7

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->heldItem:I

    if-ne v7, v3, :cond_8a

    .line 101
    const/16 v3, 0x79

    if-lt v7, v3, :cond_6d

    const/16 v3, 0x84

    if-le v7, v3, :cond_6e

    :cond_6d
    const/16 v3, 0x79

    if-lt v4, v3, :cond_6f

    const/16 v3, 0x84

    if-le v4, v3, :cond_6e

    goto :goto_2a

    :cond_6e
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "Use the game for Mail."

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 102
    :cond_6f
    :goto_2a
    const-string v3, "give"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_72

    invoke-direct {v1, v4}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->pocket(I)I

    move-result v3

    const/4 v10, 0x1

    if-eq v3, v10, :cond_71

    const/4 v10, 0x3

    if-eq v3, v10, :cond_71

    aget-object v3, v16, v3

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->after:[B

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Integer;->intValue()I

    move-result v10

    const/4 v11, 0x1

    invoke-static {v3, v4, v11, v10}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->remove([BIII)V

    if-eqz v7, :cond_70

    invoke-direct {v1, v7}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->pocket(I)I

    move-result v3

    aget-object v3, v16, v3

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->after:[B

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Integer;->intValue()I

    move-result v10

    invoke-static {v3, v7, v10}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->add([BII)V

    :cond_70
    iget-object v3, v8, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->after:[B

    invoke-static {v3, v9, v4}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->half([BII)V

    goto :goto_2c

    :cond_71
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "Cannot give that item."

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    :goto_2b
    throw v2

    :cond_72
    if-eqz v7, :cond_89

    invoke-direct {v1, v7}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->pocket(I)I

    move-result v3

    aget-object v3, v16, v3

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->after:[B

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-static {v3, v7, v4}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->add([BII)V

    iget-object v3, v8, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->after:[B

    const/4 v4, 0x0

    invoke-static {v3, v9, v4}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->half([BII)V

    .line 103
    :goto_2c
    nop

    .line 139
    :goto_2d
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->guard()V

    const-wide/32 v3, 0x2024029

    const/4 v7, 0x1

    invoke-direct {v1, v3, v4, v7}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->read(JI)[B

    move-result-object v3

    const/4 v4, 0x0

    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->u([BI)I

    move-result v3

    if-ne v3, v6, :cond_88

    .line 140
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_2e
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_74

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;

    iget-object v8, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->before:[B

    iget-wide v9, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->at:J

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->before:[B

    array-length v6, v6

    invoke-direct {v1, v9, v10, v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->read(JI)[B

    move-result-object v6

    invoke-static {v8, v6}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v6

    if-eqz v6, :cond_73

    goto :goto_2e

    :cond_73
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "Game state changed."

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 141
    :cond_74
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 142
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_75
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_78

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;

    move v8, v4

    :goto_2f
    iget-object v9, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->before:[B

    array-length v9, v9

    if-ge v8, v9, :cond_75

    .line 143
    iget-object v9, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->before:[B

    aget-byte v9, v9, v8

    iget-object v10, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->after:[B

    aget-byte v10, v10, v8

    if-ne v9, v10, :cond_76

    add-int/lit8 v8, v8, 0x1

    goto :goto_2f

    .line 144
    :cond_76
    add-int/lit8 v9, v8, 0x1

    :goto_30
    iget-object v10, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->before:[B

    array-length v10, v10

    if-ge v9, v10, :cond_77

    sub-int v10, v9, v8

    const/16 v11, 0x20

    if-ge v10, v11, :cond_77

    iget-object v10, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->before:[B

    aget-byte v10, v10, v9

    iget-object v11, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->after:[B

    aget-byte v11, v11, v9

    if-eq v10, v11, :cond_77

    add-int/lit8 v9, v9, 0x1

    goto :goto_30

    .line 145
    :cond_77
    new-instance v10, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Write;

    invoke-direct {v10, v6, v8, v9}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Write;-><init>(Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;II)V

    invoke-interface {v3, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 146
    move v8, v9

    goto :goto_2f

    .line 147
    :cond_78
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 148
    :try_start_1
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_31
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_7b

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Write;

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->guard()V

    iget-object v8, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Write;->before:[B

    iget-wide v9, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Write;->at:J

    iget-object v11, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Write;->before:[B

    array-length v11, v11

    invoke-direct {v1, v9, v10, v11}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->read(JI)[B

    move-result-object v9

    invoke-static {v8, v9}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v8

    if-eqz v8, :cond_7a

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v8, v1, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->memory:Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Memory;

    iget-wide v9, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Write;->at:J

    iget-object v11, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Write;->after:[B

    invoke-interface {v8, v9, v10, v11}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Memory;->write(J[B)V

    iget-object v8, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Write;->after:[B

    iget-wide v9, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Write;->at:J

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Write;->after:[B

    array-length v6, v6

    invoke-direct {v1, v9, v10, v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->read(JI)[B

    move-result-object v6

    invoke-static {v8, v6}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v6

    if-eqz v6, :cond_79

    goto :goto_31

    :cond_79
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "RAM update changed."

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    :goto_32
    throw v2

    :cond_7a
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "Game state changed."

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_32

    .line 151
    :cond_7b
    nop

    .line 152
    :try_start_2
    const-string v3, "register"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7c

    const-string v2, "Registered items updated."

    goto :goto_33

    :cond_7c
    const-string v3, "sort"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7d

    const-string v2, "Items were sorted."

    goto :goto_33

    :cond_7d
    const-string v3, "move"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7e

    const-string v2, "Moves switched."

    goto :goto_33

    :cond_7e
    const-string v3, "teach"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7f

    const-string v2, "Learned the move."

    goto :goto_33

    :cond_7f
    const-string v3, "switch"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_80

    const-string v2, "Party switched."

    goto :goto_33

    :cond_80
    const-string v3, "give"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_81

    const-string v2, "Item was given."

    goto :goto_33

    :cond_81
    const-string v3, "take"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_82

    const-string v2, "Item was taken."

    goto :goto_33

    :cond_82
    const-string v3, "toss"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_83

    const-string v2, "Tossed the items."

    goto :goto_33

    :cond_83
    const-string v2, "Used the item."
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :goto_33
    monitor-exit p0

    return-object v2

    .line 149
    :catch_0
    move-exception v0

    move-object v2, v0

    .line 150
    :try_start_3
    invoke-static {v5}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_84
    :goto_34
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_87

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Write;

    iget-wide v8, v5, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Write;->at:J

    iget-object v6, v5, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Write;->after:[B

    array-length v6, v6

    invoke-direct {v1, v8, v9, v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->read(JI)[B

    move-result-object v6

    move v8, v4

    :goto_35
    array-length v9, v6

    if-ge v8, v9, :cond_86

    aget-byte v9, v6, v8

    iget-object v10, v5, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Write;->before:[B

    aget-byte v10, v10, v8

    if-eq v9, v10, :cond_85

    aget-byte v9, v6, v8

    iget-object v10, v5, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Write;->after:[B

    aget-byte v10, v10, v8

    if-eq v9, v10, :cond_85

    move v6, v4

    goto :goto_36

    :cond_85
    add-int/lit8 v8, v8, 0x1

    goto :goto_35

    :cond_86
    move v6, v7

    :goto_36
    if-eqz v6, :cond_84

    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->memory:Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Memory;

    iget-wide v8, v5, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Write;->at:J

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Write;->before:[B

    invoke-interface {v6, v8, v9, v5}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Memory;->write(J[B)V

    goto :goto_34

    :cond_87
    throw v2

    .line 139
    :cond_88
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "Party changed."

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 102
    :cond_89
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "No held item."

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    goto/16 :goto_2b

    .line 100
    :cond_8a
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "Held item changed."

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 60
    :cond_8b
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "Waiting for a complete Bag."

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 56
    :cond_8c
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "Party changed."

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 55
    :catchall_0
    move-exception v0

    move-object v2, v0

    monitor-exit p0

    throw v2
.end method

.method public close()V
    .locals 1

    .line 154
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->memory:Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Memory;

    invoke-interface {v0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Memory;->close()V

    return-void
.end method
