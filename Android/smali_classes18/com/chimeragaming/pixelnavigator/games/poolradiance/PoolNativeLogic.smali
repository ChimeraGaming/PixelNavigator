.class public final Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;
.super Ljava/lang/Object;
.source "PoolNativeLogic.java"


# static fields
.field static final B:I = 0x10

.field static final C:I = 0x1

.field static final D:I = 0x8

.field static final I:I = 0x4

.field static final N:I = 0x80

.field static final U:I = 0x20

.field static final V:I = 0x40

.field static final Z:I = 0x2


# instance fields
.field a:I

.field public final chrBanks:[I

.field final code:[B

.field highBank:I

.field public instructions:J

.field lowBank:I

.field public final memory:[I

.field p:I

.field pc:I

.field public randomRead:Z

.field select:I

.field public skipClockDisplay:Z

.field sp:I

.field x:I

.field y:I


# direct methods
.method public constructor <init>([B)V
    .locals 2

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    const v0, 0x8000

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->memory:[I

    const/4 v0, 0x6

    new-array v1, v0, [I

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->chrBanks:[I

    const/16 v1, 0x3b

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->lowBank:I

    const/16 v1, 0x3c

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->highBank:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->select:I

    .line 7
    if-eqz p1, :cond_0

    array-length v0, p1

    const/high16 v1, 0x80000

    if-ne v0, v1, :cond_0

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->code:[B

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->memory:[I

    const/16 v0, 0x32

    const/16 v1, 0x2b

    aput v1, p1, v0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->memory:[I

    const/16 v0, 0x33

    const/16 v1, 0x2c

    aput v1, p1, v0

    return-void

    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Native PRG size"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method adc(I)V
    .locals 5

    .line 13
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->a:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->a:I

    add-int/2addr v1, p1

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->p:I

    const/4 v3, 0x1

    and-int/2addr v2, v3

    add-int/2addr v1, v2

    const/16 v2, 0xff

    const/4 v4, 0x0

    if-le v1, v2, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    move v2, v4

    :goto_0
    invoke-virtual {p0, v3, v2}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->flag(IZ)V

    xor-int/2addr p1, v0

    not-int p1, p1

    xor-int/2addr v0, v1

    and-int/2addr p1, v0

    and-int/lit16 p1, p1, 0x80

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    move v3, v4

    :goto_1
    const/16 p1, 0x40

    invoke-virtual {p0, p1, v3}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->flag(IZ)V

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->nz(I)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->a:I

    return-void
.end method

.method address(II)I
    .locals 1

    .line 14
    const p2, 0xffff

    packed-switch p1, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Native address mode"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->word()I

    move-result p1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->x:I

    add-int/2addr p1, v0

    and-int/2addr p1, p2

    return p1

    :pswitch_1
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->word()I

    move-result p1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->y:I

    add-int/2addr p1, v0

    and-int/2addr p1, p2

    return p1

    :pswitch_2
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->fetch()I

    move-result p1

    iget p2, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->x:I

    add-int/2addr p1, p2

    and-int/lit16 p1, p1, 0xff

    return p1

    :pswitch_3
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->fetch()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->zeroWord(I)I

    move-result p1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->y:I

    add-int/2addr p1, v0

    and-int/2addr p1, p2

    return p1

    :pswitch_4
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->word()I

    move-result p1

    return p1

    :pswitch_5
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->pc:I

    add-int/lit8 v0, p1, 0x1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->pc:I

    and-int/2addr p1, p2

    return p1

    :pswitch_6
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->fetch()I

    move-result p1

    return p1

    :pswitch_7
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->fetch()I

    move-result p1

    iget p2, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->x:I

    add-int/2addr p1, p2

    and-int/lit16 p1, p1, 0xff

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->zeroWord(I)I

    move-result p1

    return p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method compare(II)V
    .locals 2

    .line 13
    const/4 v0, 0x1

    if-lt p1, p2, :cond_0

    move v1, v0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->flag(IZ)V

    sub-int/2addr p1, p2

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->nz(I)I

    return-void
.end method

.method public execute(IIIII)V
    .locals 2

    .line 15
    and-int/lit16 p2, p2, 0xff

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->a:I

    and-int/lit16 p2, p3, 0xff

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->x:I

    and-int/lit16 p2, p4, 0xff

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->y:I

    const/16 p2, 0x30

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->p:I

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->pc:I

    const/16 p1, 0xfd

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->sp:I

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->memory:[I

    const/16 p3, 0x1fe

    aput p1, p2, p3

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->memory:[I

    const/16 p2, 0x1ff

    const/16 p3, 0x5f

    aput p3, p1, p2

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->randomRead:Z

    .line 16
    move p2, p1

    :goto_0
    const p3, 0x30d40

    if-ge p2, p3, :cond_4

    iget p3, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->pc:I

    const/16 p4, 0x5ffe

    if-ne p3, p4, :cond_0

    iget-wide p3, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->instructions:J

    int-to-long p1, p2

    add-long/2addr p3, p1

    iput-wide p3, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->instructions:J

    return-void

    :cond_0
    iget p3, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->pc:I

    const p4, 0x8000

    if-lt p3, p4, :cond_3

    iget-boolean p3, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->skipClockDisplay:Z

    if-eqz p3, :cond_1

    iget p3, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->pc:I

    const p4, 0x8d8b

    if-ne p3, p4, :cond_1

    goto :goto_1

    :cond_1
    iget p3, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->pc:I

    const p4, 0xfc2a

    if-ne p3, p4, :cond_2

    const/4 p3, 0x1

    iput-boolean p3, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->randomRead:Z

    iget-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->memory:[I

    aget p4, p4, p1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->memory:[I

    aget v0, v0, p3

    shl-int/lit8 v0, v0, 0x8

    or-int/2addr p4, v0

    invoke-static {p1, p5}, Ljava/lang/Math;->max(II)I

    move-result v0

    sub-int/2addr p4, p3

    invoke-static {p1, p4}, Ljava/lang/Math;->max(II)I

    move-result p4

    invoke-static {v0, p4}, Ljava/lang/Math;->min(II)I

    move-result p4

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->memory:[I

    and-int/lit16 v1, p4, 0xff

    aput v1, v0, p1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->memory:[I

    ushr-int/lit8 p4, p4, 0x8

    aput p4, v0, p3

    :goto_1
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->ret()V

    goto :goto_2

    :cond_2
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->step()V

    :goto_2
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_3
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Native code address "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget p3, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->pc:I

    invoke-static {p3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_4
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Native helper instruction bound"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method fetch()I
    .locals 3

    .line 11
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->pc:I

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->read(I)I

    move-result v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->pc:I

    add-int/lit8 v1, v1, 0x1

    const v2, 0xffff

    and-int/2addr v1, v2

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->pc:I

    return v0
.end method

.method flag(IZ)V
    .locals 0

    .line 12
    if-eqz p2, :cond_0

    iget p2, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->p:I

    or-int/2addr p1, p2

    goto :goto_0

    :cond_0
    iget p2, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->p:I

    not-int p1, p1

    and-int/2addr p1, p2

    :goto_0
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->p:I

    return-void
.end method

.method public handler(IIII)V
    .locals 7

    .line 35
    const/16 v0, 0x3b

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->lowBank:I

    const/16 v0, 0x3c

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->highBank:I

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->memory:[I

    const/16 v1, 0x32

    const/16 v2, 0x2b

    aput v2, v0, v1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->memory:[I

    const/16 v1, 0x33

    const/16 v2, 0x2c

    aput v2, v0, v1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->memory:[I

    const/16 v1, 0x6b

    aput p1, v0, v1

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->memory:[I

    add-int/lit8 p2, p2, 0x1

    and-int/lit16 v0, p2, 0xff

    const/16 v1, 0x71

    aput v0, p1, v1

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->memory:[I

    ushr-int/lit8 p2, p2, 0x8

    const/16 v0, 0x72

    aput p2, p1, v0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v3, 0x0

    move-object v1, p0

    move v2, p3

    move v6, p4

    invoke-virtual/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->execute(IIIII)V

    return-void
.end method

.method indirect(I)I
    .locals 2

    .line 11
    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->read(I)I

    move-result v0

    add-int/lit8 p1, p1, 0x1

    const v1, 0xffff

    and-int/2addr p1, v1

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->read(I)I

    move-result p1

    shl-int/lit8 p1, p1, 0x8

    or-int/2addr p1, v0

    return p1
.end method

.method public load([B[B)V
    .locals 6

    .line 8
    array-length v0, p1

    const/16 v1, 0x800

    if-ne v0, v1, :cond_3

    array-length v0, p2

    const/16 v2, 0x2000

    if-ne v0, v2, :cond_3

    const/4 v0, 0x0

    move v3, v0

    :goto_0
    if-ge v3, v1, :cond_0

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->memory:[I

    aget-byte v5, p1, v3

    and-int/lit16 v5, v5, 0xff

    aput v5, v4, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    move p1, v0

    :goto_1
    if-ge p1, v2, :cond_1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->memory:[I

    add-int/lit16 v3, p1, 0x6000

    aget-byte v4, p2, p1

    and-int/lit16 v4, v4, 0xff

    aput v4, v1, v3

    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    :cond_1
    :goto_2
    const/4 p1, 0x6

    if-ge v0, p1, :cond_2

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->chrBanks:[I

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->memory:[I

    add-int/lit8 v1, v0, 0x2c

    aget p2, p2, v1

    aput p2, p1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_2
    return-void

    :cond_3
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Native memory size"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method nz(I)I
    .locals 4

    .line 12
    and-int/lit16 p1, p1, 0xff

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p1, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    const/4 v3, 0x2

    invoke-virtual {p0, v3, v2}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->flag(IZ)V

    and-int/lit16 v2, p1, 0x80

    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    move v0, v1

    :goto_1
    const/16 v1, 0x80

    invoke-virtual {p0, v1, v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->flag(IZ)V

    return p1
.end method

.method pop()I
    .locals 2

    .line 12
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->sp:I

    add-int/lit8 v0, v0, 0x1

    and-int/lit16 v0, v0, 0xff

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->sp:I

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->memory:[I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->sp:I

    add-int/lit16 v1, v1, 0x100

    aget v0, v0, v1

    return v0
.end method

.method push(I)V
    .locals 2

    .line 12
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->memory:[I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->sp:I

    add-int/lit16 v1, v1, 0x100

    and-int/lit16 p1, p1, 0xff

    aput p1, v0, v1

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->sp:I

    add-int/lit8 p1, p1, -0x1

    and-int/lit16 p1, p1, 0xff

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->sp:I

    return-void
.end method

.method read(I)I
    .locals 3

    .line 9
    const v0, 0xffff

    and-int/2addr p1, v0

    const v0, 0xc000

    if-lt p1, v0, :cond_0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->code:[B

    const v2, 0x7c000

    add-int/2addr p1, v2

    sub-int/2addr p1, v0

    aget-byte p1, v1, p1

    and-int/lit16 p1, p1, 0xff

    return p1

    :cond_0
    const v0, 0xa000

    if-lt p1, v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->code:[B

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->highBank:I

    mul-int/lit16 v1, v1, 0x2000

    and-int/lit16 p1, p1, 0x1fff

    add-int/2addr v1, p1

    aget-byte p1, v0, v1

    and-int/lit16 p1, p1, 0xff

    return p1

    :cond_1
    const v0, 0x8000

    if-lt p1, v0, :cond_2

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->code:[B

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->lowBank:I

    mul-int/lit16 v1, v1, 0x2000

    and-int/lit16 p1, p1, 0x1fff

    add-int/2addr v1, p1

    aget-byte p1, v0, v1

    and-int/lit16 p1, p1, 0xff

    return p1

    :cond_2
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->memory:[I

    aget p1, v0, p1

    return p1
.end method

.method ret()V
    .locals 2

    .line 12
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->pop()I

    move-result v0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->pop()I

    move-result v1

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    add-int/lit8 v0, v0, 0x1

    const v1, 0xffff

    and-int/2addr v0, v1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->pc:I

    return-void
.end method

.method step()V
    .locals 13

    .line 18
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->fetch()I

    move-result v0

    const/16 v1, 0x10

    const/16 v2, 0x40

    const v3, 0xffff

    const/16 v4, 0x80

    const/4 v5, 0x4

    const/4 v6, 0x2

    const/4 v7, 0x0

    const/4 v8, 0x1

    sparse-switch v0, :sswitch_data_0

    .line 30
    and-int/lit8 v9, v0, 0x1f

    const/4 v10, 0x3

    const/4 v11, 0x5

    if-ne v9, v1, :cond_18

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->fetch()I

    move-result v1

    if-lt v1, v4, :cond_e

    add-int/lit16 v1, v1, -0x100

    goto/16 :goto_8

    .line 20
    :sswitch_0
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->p:I

    or-int/lit8 v0, v0, 0x8

    :goto_0
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->p:I

    return-void

    .line 23
    :sswitch_1
    return-void

    .line 22
    :sswitch_2
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->x:I

    add-int/2addr v0, v8

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->nz(I)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->x:I

    return-void

    .line 28
    :sswitch_3
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->x:I

    const/16 v2, 0xe0

    if-ne v0, v2, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->pc:I

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->pc:I

    goto :goto_1

    :cond_0
    const/16 v2, 0xe4

    if-ne v0, v2, :cond_1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->fetch()I

    move-result v0

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->word()I

    move-result v0

    :goto_1
    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->read(I)I

    move-result v0

    invoke-virtual {p0, v1, v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->compare(II)V

    return-void

    .line 20
    :sswitch_4
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->p:I

    and-int/lit8 v0, v0, -0x9

    goto :goto_0

    .line 22
    :sswitch_5
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->x:I

    sub-int/2addr v0, v8

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->nz(I)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->x:I

    return-void

    :sswitch_6
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->y:I

    add-int/2addr v0, v8

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->nz(I)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->y:I

    return-void

    .line 27
    :sswitch_7
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->y:I

    const/16 v2, 0xc0

    if-ne v0, v2, :cond_2

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->pc:I

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->pc:I

    goto :goto_2

    :cond_2
    const/16 v2, 0xc4

    if-ne v0, v2, :cond_3

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->fetch()I

    move-result v0

    goto :goto_2

    :cond_3
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->word()I

    move-result v0

    :goto_2
    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->read(I)I

    move-result v0

    invoke-virtual {p0, v1, v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->compare(II)V

    return-void

    .line 23
    :sswitch_8
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->sp:I

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->nz(I)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->x:I

    return-void

    .line 20
    :sswitch_9
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->p:I

    and-int/lit8 v0, v0, -0x41

    goto :goto_0

    .line 23
    :sswitch_a
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->a:I

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->nz(I)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->x:I

    return-void

    :sswitch_b
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->a:I

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->nz(I)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->y:I

    return-void

    .line 25
    :sswitch_c
    const/16 v1, 0xa0

    if-ne v0, v1, :cond_4

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->pc:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->pc:I

    goto :goto_3

    :cond_4
    const/16 v1, 0xa4

    if-ne v0, v1, :cond_5

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->fetch()I

    move-result v0

    goto :goto_3

    :cond_5
    const/16 v1, 0xac

    if-ne v0, v1, :cond_6

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->word()I

    move-result v0

    goto :goto_3

    :cond_6
    const/16 v1, 0xb4

    if-ne v0, v1, :cond_7

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->fetch()I

    move-result v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->x:I

    add-int/2addr v0, v1

    and-int/lit16 v0, v0, 0xff

    goto :goto_3

    :cond_7
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->word()I

    move-result v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->x:I

    add-int/2addr v0, v1

    and-int/2addr v0, v3

    :goto_3
    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->read(I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->nz(I)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->y:I

    return-void

    .line 23
    :sswitch_d
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->x:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->sp:I

    return-void

    :sswitch_e
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->y:I

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->nz(I)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->a:I

    return-void

    :sswitch_f
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->x:I

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->nz(I)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->a:I

    return-void

    .line 22
    :sswitch_10
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->y:I

    sub-int/2addr v0, v8

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->nz(I)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->y:I

    return-void

    .line 26
    :sswitch_11
    const/16 v1, 0x84

    if-ne v0, v1, :cond_8

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->fetch()I

    move-result v0

    goto :goto_4

    :cond_8
    const/16 v1, 0x8c

    if-ne v0, v1, :cond_9

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->word()I

    move-result v0

    goto :goto_4

    :cond_9
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->fetch()I

    move-result v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->x:I

    add-int/2addr v0, v1

    and-int/lit16 v0, v0, 0xff

    :goto_4
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->y:I

    invoke-virtual {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->write(II)V

    return-void

    .line 20
    :sswitch_12
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->p:I

    or-int/2addr v0, v5

    goto/16 :goto_0

    .line 21
    :sswitch_13
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->word()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->read(I)I

    move-result v1

    const v2, 0xff00

    and-int/2addr v2, v0

    add-int/2addr v0, v8

    and-int/lit16 v0, v0, 0xff

    or-int/2addr v0, v2

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->read(I)I

    move-result v0

    shl-int/lit8 v0, v0, 0x8

    or-int/2addr v0, v1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->pc:I

    return-void

    .line 19
    :sswitch_14
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->pop()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->nz(I)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->a:I

    return-void

    .line 21
    :sswitch_15
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->ret()V

    return-void

    .line 20
    :sswitch_16
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->p:I

    and-int/lit8 v0, v0, -0x5

    goto/16 :goto_0

    .line 21
    :sswitch_17
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->word()I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->pc:I

    return-void

    .line 19
    :sswitch_18
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->a:I

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->push(I)V

    return-void

    .line 21
    :sswitch_19
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->pop()I

    move-result v0

    or-int/lit8 v0, v0, 0x20

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->p:I

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->pop()I

    move-result v0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->pop()I

    move-result v1

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->pc:I

    return-void

    .line 20
    :sswitch_1a
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->p:I

    or-int/2addr v0, v8

    goto/16 :goto_0

    .line 19
    :sswitch_1b
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->pop()I

    move-result v0

    or-int/lit8 v0, v0, 0x20

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->p:I

    return-void

    .line 24
    :sswitch_1c
    const/16 v1, 0x24

    if-ne v0, v1, :cond_a

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->fetch()I

    move-result v0

    goto :goto_5

    :cond_a
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->word()I

    move-result v0

    :goto_5
    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->read(I)I

    move-result v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->a:I

    and-int/2addr v1, v0

    if-nez v1, :cond_b

    move v1, v8

    goto :goto_6

    :cond_b
    move v1, v7

    :goto_6
    invoke-virtual {p0, v6, v1}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->flag(IZ)V

    and-int/lit16 v1, v0, 0x80

    if-eqz v1, :cond_c

    move v1, v8

    goto :goto_7

    :cond_c
    move v1, v7

    :goto_7
    invoke-virtual {p0, v4, v1}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->flag(IZ)V

    and-int/2addr v0, v2

    if-eqz v0, :cond_d

    move v7, v8

    :cond_d
    invoke-virtual {p0, v2, v7}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->flag(IZ)V

    return-void

    .line 21
    :sswitch_1d
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->word()I

    move-result v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->pc:I

    sub-int/2addr v1, v8

    and-int/2addr v1, v3

    ushr-int/lit8 v2, v1, 0x8

    invoke-virtual {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->push(I)V

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->push(I)V

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->pc:I

    return-void

    .line 20
    :sswitch_1e
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->p:I

    and-int/lit8 v0, v0, -0x2

    goto/16 :goto_0

    .line 19
    :sswitch_1f
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->p:I

    or-int/2addr v0, v1

    or-int/lit8 v0, v0, 0x20

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->push(I)V

    return-void

    .line 30
    :cond_e
    :goto_8
    ushr-int/2addr v0, v11

    if-nez v0, :cond_f

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->p:I

    and-int/2addr v0, v4

    if-nez v0, :cond_16

    :goto_9
    move v7, v8

    goto :goto_a

    :cond_f
    if-ne v0, v8, :cond_10

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->p:I

    and-int/2addr v0, v4

    if-eqz v0, :cond_16

    goto :goto_9

    :cond_10
    if-ne v0, v6, :cond_11

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->p:I

    and-int/2addr v0, v2

    if-nez v0, :cond_16

    goto :goto_9

    :cond_11
    if-ne v0, v10, :cond_12

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->p:I

    and-int/2addr v0, v2

    if-eqz v0, :cond_16

    goto :goto_9

    :cond_12
    if-ne v0, v5, :cond_13

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->p:I

    and-int/2addr v0, v8

    if-nez v0, :cond_16

    goto :goto_9

    :cond_13
    if-ne v0, v11, :cond_14

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->p:I

    and-int/2addr v0, v8

    if-eqz v0, :cond_16

    goto :goto_9

    :cond_14
    const/4 v2, 0x6

    if-ne v0, v2, :cond_15

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->p:I

    and-int/2addr v0, v6

    if-nez v0, :cond_16

    goto :goto_9

    :cond_15
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->p:I

    and-int/2addr v0, v6

    if-eqz v0, :cond_16

    goto :goto_9

    :cond_16
    :goto_a
    if-eqz v7, :cond_17

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->pc:I

    add-int/2addr v0, v1

    and-int/2addr v0, v3

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->pc:I

    :cond_17
    return-void

    .line 31
    :cond_18
    and-int/lit8 v1, v0, 0x3

    const/4 v2, 0x7

    if-ne v1, v8, :cond_1c

    ushr-int/lit8 v4, v0, 0x2

    and-int/2addr v4, v2

    ushr-int/lit8 v9, v0, 0x5

    if-ne v9, v5, :cond_1a

    if-eq v4, v6, :cond_19

    goto :goto_b

    :cond_19
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Native invalid store"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1a
    :goto_b
    invoke-virtual {p0, v4, v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->address(II)I

    move-result v4

    if-ne v9, v5, :cond_1b

    move v12, v7

    goto :goto_c

    :cond_1b
    invoke-virtual {p0, v4}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->read(I)I

    move-result v12

    :goto_c
    packed-switch v9, :pswitch_data_0

    goto :goto_d

    :pswitch_0
    xor-int/lit16 v0, v12, 0xff

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->adc(I)V

    return-void

    :pswitch_1
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->a:I

    invoke-virtual {p0, v0, v12}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->compare(II)V

    return-void

    :pswitch_2
    invoke-virtual {p0, v12}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->nz(I)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->a:I

    return-void

    :pswitch_3
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->a:I

    invoke-virtual {p0, v4, v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->write(II)V

    return-void

    :pswitch_4
    invoke-virtual {p0, v12}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->adc(I)V

    return-void

    :pswitch_5
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->a:I

    xor-int/2addr v0, v12

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->nz(I)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->a:I

    return-void

    :pswitch_6
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->a:I

    and-int/2addr v0, v12

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->nz(I)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->a:I

    return-void

    :pswitch_7
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->a:I

    or-int/2addr v0, v12

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->nz(I)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->a:I

    return-void

    .line 32
    :cond_1c
    :goto_d
    if-ne v1, v6, :cond_2c

    ushr-int/lit8 v1, v0, 0x2

    and-int/2addr v1, v2

    ushr-int/lit8 v4, v0, 0x5

    if-ne v1, v6, :cond_1d

    if-ge v4, v5, :cond_1d

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->a:I

    const/4 v1, -0x1

    goto :goto_13

    :cond_1d
    if-nez v1, :cond_1e

    if-ne v4, v11, :cond_1e

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->pc:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->pc:I

    goto :goto_e

    :cond_1e
    if-ne v1, v8, :cond_1f

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->fetch()I

    move-result v0

    :goto_e
    move v1, v0

    goto :goto_12

    :cond_1f
    if-ne v1, v10, :cond_20

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->word()I

    move-result v0

    goto :goto_e

    :cond_20
    if-ne v1, v11, :cond_23

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->fetch()I

    move-result v0

    if-eq v4, v5, :cond_22

    if-ne v4, v11, :cond_21

    goto :goto_f

    :cond_21
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->x:I

    goto :goto_10

    :cond_22
    :goto_f
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->y:I

    :goto_10
    add-int/2addr v0, v1

    and-int/lit16 v0, v0, 0xff

    goto :goto_e

    :cond_23
    if-ne v1, v2, :cond_2b

    if-eq v4, v5, :cond_2b

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->word()I

    move-result v0

    if-ne v4, v11, :cond_24

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->y:I

    goto :goto_11

    :cond_24
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->x:I

    :goto_11
    add-int/2addr v0, v1

    and-int/2addr v0, v3

    goto :goto_e

    :goto_12
    if-ne v4, v5, :cond_25

    move v0, v7

    goto :goto_13

    :cond_25
    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->read(I)I

    move-result v0

    :goto_13
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->p:I

    and-int/2addr v3, v8

    packed-switch v4, :pswitch_data_1

    goto :goto_15

    :pswitch_8
    add-int/lit8 v0, v0, 0x1

    goto :goto_14

    :pswitch_9
    add-int/lit8 v0, v0, -0x1

    :goto_14
    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->nz(I)I

    move-result v0

    goto :goto_15

    :pswitch_a
    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->nz(I)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->x:I

    return-void

    :pswitch_b
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->x:I

    invoke-virtual {p0, v1, v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->write(II)V

    return-void

    :pswitch_c
    and-int/lit8 v4, v0, 0x1

    if-eqz v4, :cond_26

    move v7, v8

    :cond_26
    invoke-virtual {p0, v8, v7}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->flag(IZ)V

    ushr-int/lit8 v0, v0, 0x1

    shl-int/lit8 v2, v3, 0x7

    or-int/2addr v0, v2

    goto :goto_14

    :pswitch_d
    and-int/lit8 v2, v0, 0x1

    if-eqz v2, :cond_27

    move v7, v8

    :cond_27
    invoke-virtual {p0, v8, v7}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->flag(IZ)V

    ushr-int/lit8 v0, v0, 0x1

    goto :goto_14

    :pswitch_e
    and-int/lit16 v2, v0, 0x80

    if-eqz v2, :cond_28

    move v7, v8

    :cond_28
    invoke-virtual {p0, v8, v7}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->flag(IZ)V

    shl-int/lit8 v0, v0, 0x1

    or-int/2addr v0, v3

    goto :goto_14

    :pswitch_f
    and-int/lit16 v2, v0, 0x80

    if-eqz v2, :cond_29

    move v7, v8

    :cond_29
    invoke-virtual {p0, v8, v7}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->flag(IZ)V

    shl-int/lit8 v0, v0, 0x1

    goto :goto_14

    :goto_15
    if-gez v1, :cond_2a

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->a:I

    goto :goto_16

    :cond_2a
    invoke-virtual {p0, v1, v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->write(II)V

    :goto_16
    return-void

    :cond_2b
    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Native group2 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 33
    :cond_2c
    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unsupported native opcode "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " at "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->pc:I

    sub-int/2addr v2, v8

    and-int/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :sswitch_data_0
    .sparse-switch
        0x8 -> :sswitch_1f
        0x18 -> :sswitch_1e
        0x20 -> :sswitch_1d
        0x24 -> :sswitch_1c
        0x28 -> :sswitch_1b
        0x2c -> :sswitch_1c
        0x38 -> :sswitch_1a
        0x40 -> :sswitch_19
        0x48 -> :sswitch_18
        0x4c -> :sswitch_17
        0x58 -> :sswitch_16
        0x60 -> :sswitch_15
        0x68 -> :sswitch_14
        0x6c -> :sswitch_13
        0x78 -> :sswitch_12
        0x84 -> :sswitch_11
        0x88 -> :sswitch_10
        0x8a -> :sswitch_f
        0x8c -> :sswitch_11
        0x94 -> :sswitch_11
        0x98 -> :sswitch_e
        0x9a -> :sswitch_d
        0xa0 -> :sswitch_c
        0xa4 -> :sswitch_c
        0xa8 -> :sswitch_b
        0xaa -> :sswitch_a
        0xac -> :sswitch_c
        0xb4 -> :sswitch_c
        0xb8 -> :sswitch_9
        0xba -> :sswitch_8
        0xbc -> :sswitch_c
        0xc0 -> :sswitch_7
        0xc4 -> :sswitch_7
        0xc8 -> :sswitch_6
        0xca -> :sswitch_5
        0xcc -> :sswitch_7
        0xd8 -> :sswitch_4
        0xe0 -> :sswitch_3
        0xe4 -> :sswitch_3
        0xe8 -> :sswitch_2
        0xea -> :sswitch_1
        0xec -> :sswitch_3
        0xf8 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
    .end packed-switch
.end method

.method word()I
    .locals 2

    .line 11
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->fetch()I

    move-result v0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->fetch()I

    move-result v1

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    return v0
.end method

.method write(II)V
    .locals 3

    .line 10
    const v0, 0xffff

    and-int/2addr p1, v0

    and-int/lit16 p2, p2, 0xff

    const/4 v0, 0x7

    const v1, 0x8000

    if-ne p1, v1, :cond_0

    and-int/lit8 p1, p2, 0x7

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->select:I

    goto :goto_0

    :cond_0
    const v2, 0x8001

    if-ne p1, v2, :cond_3

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->select:I

    const/4 v1, 0x6

    if-ne p1, v1, :cond_1

    and-int/lit8 p1, p2, 0x3f

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->lowBank:I

    goto :goto_0

    :cond_1
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->select:I

    if-ne p1, v0, :cond_2

    and-int/lit8 p1, p2, 0x3f

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->highBank:I

    goto :goto_0

    :cond_2
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->select:I

    if-ge p1, v1, :cond_4

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->chrBanks:[I

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->select:I

    aput p2, p1, v0

    goto :goto_0

    :cond_3
    if-ge p1, v1, :cond_4

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->memory:[I

    aput p2, v0, p1

    :cond_4
    :goto_0
    return-void
.end method

.method zeroWord(I)I
    .locals 1

    .line 11
    and-int/lit16 v0, p1, 0xff

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->read(I)I

    move-result v0

    add-int/lit8 p1, p1, 0x1

    and-int/lit16 p1, p1, 0xff

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->read(I)I

    move-result p1

    shl-int/lit8 p1, p1, 0x8

    or-int/2addr p1, v0

    return p1
.end method
