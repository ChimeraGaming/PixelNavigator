.class public final Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;
.super Ljava/lang/Object;
.source "DragonNativeLogic.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic$Hook;
    }
.end annotation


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
.field public a:I

.field final code:[B

.field highBank:I

.field public hook:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic$Hook;

.field public instructions:J

.field lowBank:I

.field public final memory:[I

.field mode:I

.field public p:I

.field public pc:I

.field public randomRead:Z

.field select:I

.field public sp:I

.field public x:I

.field public y:I


# direct methods
.method public constructor <init>([B)V
    .locals 2

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    const v0, 0x8000

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->memory:[I

    const/4 v0, 0x0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->lowBank:I

    const/4 v0, 0x1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->highBank:I

    const/4 v0, 0x6

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->select:I

    .line 7
    if-eqz p1, :cond_0

    array-length v0, p1

    const/high16 v1, 0x40000

    if-ne v0, v1, :cond_0

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->code:[B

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

    .line 14
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->a:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->a:I

    add-int/2addr v1, p1

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->p:I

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
    invoke-virtual {p0, v3, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->flag(IZ)V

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

    invoke-virtual {p0, p1, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->flag(IZ)V

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->nz(I)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->a:I

    return-void
.end method

.method address(II)I
    .locals 1

    .line 15
    const p2, 0xffff

    packed-switch p1, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Native address mode"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->word()I

    move-result p1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->x:I

    add-int/2addr p1, v0

    and-int/2addr p1, p2

    return p1

    :pswitch_1
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->word()I

    move-result p1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->y:I

    add-int/2addr p1, v0

    and-int/2addr p1, p2

    return p1

    :pswitch_2
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->fetch()I

    move-result p1

    iget p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->x:I

    add-int/2addr p1, p2

    and-int/lit16 p1, p1, 0xff

    return p1

    :pswitch_3
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->fetch()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->zeroWord(I)I

    move-result p1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->y:I

    add-int/2addr p1, v0

    and-int/2addr p1, p2

    return p1

    :pswitch_4
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->word()I

    move-result p1

    return p1

    :pswitch_5
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->pc:I

    add-int/lit8 v0, p1, 0x1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->pc:I

    and-int/2addr p1, p2

    return p1

    :pswitch_6
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->fetch()I

    move-result p1

    return p1

    :pswitch_7
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->fetch()I

    move-result p1

    iget p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->x:I

    add-int/2addr p1, p2

    and-int/lit16 p1, p1, 0xff

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->zeroWord(I)I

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

.method public bank(I)V
    .locals 2

    .line 9
    if-ltz p1, :cond_0

    const/16 v0, 0xf

    if-gt p1, v0, :cond_0

    mul-int/lit8 v0, p1, 0x2

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->lowBank:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->highBank:I

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->memory:[I

    const/16 v1, 0xc

    aput p1, v0, v1

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->memory:[I

    const/16 v0, 0xd

    const/4 v1, 0x0

    aput v1, p1, v0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->memory:[I

    const/16 v0, 0xe

    aput v1, p1, v0

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->mode:I

    return-void

    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Native bank"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method compare(II)V
    .locals 2

    .line 14
    const/4 v0, 0x1

    if-lt p1, p2, :cond_0

    move v1, v0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->flag(IZ)V

    sub-int/2addr p1, p2

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->nz(I)I

    return-void
.end method

.method public execute(IIIII)V
    .locals 0

    .line 16
    and-int/lit16 p2, p2, 0xff

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->a:I

    and-int/lit16 p2, p3, 0xff

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->x:I

    and-int/lit16 p2, p4, 0xff

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->y:I

    const/16 p2, 0x30

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->p:I

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->pc:I

    const/16 p1, 0xfd

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->sp:I

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->memory:[I

    const/16 p3, 0x1fe

    aput p1, p2, p3

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->memory:[I

    const/16 p2, 0x1ff

    const/16 p3, 0x5f

    aput p3, p1, p2

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->randomRead:Z

    .line 17
    nop

    :goto_0
    const p2, 0x30d40

    if-ge p1, p2, :cond_3

    iget p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->pc:I

    const/16 p3, 0x5ffe

    if-ne p2, p3, :cond_0

    iget-wide p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->instructions:J

    int-to-long p4, p1

    add-long/2addr p2, p4

    iput-wide p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->instructions:J

    return-void

    :cond_0
    iget p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->pc:I

    const p3, 0x8000

    if-lt p2, p3, :cond_2

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->hook:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic$Hook;

    if-eqz p2, :cond_1

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->hook:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic$Hook;

    invoke-interface {p2, p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic$Hook;->before(Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;)Z

    move-result p2

    if-eqz p2, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->step()V

    :goto_1
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Native code address "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->pc:I

    invoke-static {p3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Native helper instruction bound at "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->pc:I

    invoke-static {p3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " bank "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->lowBank:I

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method fetch()I
    .locals 3

    .line 12
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->pc:I

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->read(I)I

    move-result v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->pc:I

    add-int/lit8 v1, v1, 0x1

    const v2, 0xffff

    and-int/2addr v1, v2

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->pc:I

    return v0
.end method

.method flag(IZ)V
    .locals 0

    .line 13
    if-eqz p2, :cond_0

    iget p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->p:I

    or-int/2addr p1, p2

    goto :goto_0

    :cond_0
    iget p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->p:I

    not-int p1, p1

    and-int/2addr p1, p2

    :goto_0
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->p:I

    return-void
.end method

.method public handler(III)V
    .locals 7

    .line 36
    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->bank(I)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->memory:[I

    add-int/lit8 p2, p2, 0x1

    and-int/lit16 v0, p2, 0xff

    const/16 v1, 0xb0

    aput v0, p1, v1

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->memory:[I

    ushr-int/lit8 p2, p2, 0x8

    const/16 v0, 0xb1

    aput p2, p1, v0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v1, p0

    move v2, p3

    invoke-virtual/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->execute(IIIII)V

    return-void
.end method

.method indirect(I)I
    .locals 2

    .line 12
    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->read(I)I

    move-result v0

    add-int/lit8 p1, p1, 0x1

    const v1, 0xffff

    and-int/2addr p1, v1

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->read(I)I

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

    if-ne v0, v1, :cond_2

    array-length v0, p2

    const/16 v2, 0x2000

    if-ne v0, v2, :cond_2

    const/4 v0, 0x0

    move v3, v0

    :goto_0
    if-ge v3, v1, :cond_0

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->memory:[I

    aget-byte v5, p1, v3

    and-int/lit16 v5, v5, 0xff

    aput v5, v4, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    :goto_1
    if-ge v0, v2, :cond_1

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->memory:[I

    add-int/lit16 v1, v0, 0x6000

    aget-byte v3, p2, v0

    and-int/lit16 v3, v3, 0xff

    aput v3, p1, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1
    return-void

    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Native memory size"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method nz(I)I
    .locals 4

    .line 13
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

    invoke-virtual {p0, v3, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->flag(IZ)V

    and-int/lit16 v2, p1, 0x80

    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    move v0, v1

    :goto_1
    const/16 v1, 0x80

    invoke-virtual {p0, v1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->flag(IZ)V

    return p1
.end method

.method pop()I
    .locals 2

    .line 13
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->sp:I

    add-int/lit8 v0, v0, 0x1

    and-int/lit16 v0, v0, 0xff

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->sp:I

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->memory:[I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->sp:I

    add-int/lit16 v1, v1, 0x100

    aget v0, v0, v1

    return v0
.end method

.method push(I)V
    .locals 2

    .line 13
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->memory:[I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->sp:I

    add-int/lit16 v1, v1, 0x100

    and-int/lit16 p1, p1, 0xff

    aput p1, v0, v1

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->sp:I

    add-int/lit8 p1, p1, -0x1

    and-int/lit16 p1, p1, 0xff

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->sp:I

    return-void
.end method

.method public read(I)I
    .locals 4

    .line 10
    const v0, 0xffff

    and-int/2addr p1, v0

    const v0, 0xe000

    if-lt p1, v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->code:[B

    const v1, 0x3e000

    and-int/lit16 p1, p1, 0x1fff

    add-int/2addr p1, v1

    aget-byte p1, v0, p1

    and-int/lit16 p1, p1, 0xff

    return p1

    :cond_0
    const v0, 0xc000

    const/16 v1, 0x1e

    const/16 v2, 0x2000

    if-lt p1, v0, :cond_2

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->code:[B

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->mode:I

    and-int/lit8 v3, v3, 0x40

    if-eqz v3, :cond_1

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->lowBank:I

    :cond_1
    mul-int/2addr v1, v2

    and-int/lit16 p1, p1, 0x1fff

    add-int/2addr v1, p1

    aget-byte p1, v0, v1

    and-int/lit16 p1, p1, 0xff

    return p1

    :cond_2
    const v0, 0xa000

    if-lt p1, v0, :cond_3

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->code:[B

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->highBank:I

    mul-int/2addr v1, v2

    and-int/lit16 p1, p1, 0x1fff

    add-int/2addr v1, p1

    aget-byte p1, v0, v1

    and-int/lit16 p1, p1, 0xff

    return p1

    :cond_3
    const v0, 0x8000

    if-lt p1, v0, :cond_5

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->code:[B

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->mode:I

    and-int/lit8 v3, v3, 0x40

    if-eqz v3, :cond_4

    goto :goto_0

    :cond_4
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->lowBank:I

    :goto_0
    mul-int/2addr v1, v2

    and-int/lit16 p1, p1, 0x1fff

    add-int/2addr v1, p1

    aget-byte p1, v0, v1

    and-int/lit16 p1, p1, 0xff

    return p1

    :cond_5
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->memory:[I

    if-ge p1, v2, :cond_6

    and-int/lit16 p1, p1, 0x7ff

    :cond_6
    aget p1, v0, p1

    return p1
.end method

.method public ret()V
    .locals 2

    .line 13
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->pop()I

    move-result v0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->pop()I

    move-result v1

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    add-int/lit8 v0, v0, 0x1

    const v1, 0xffff

    and-int/2addr v0, v1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->pc:I

    return-void
.end method

.method step()V
    .locals 13

    .line 19
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->fetch()I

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

    .line 31
    and-int/lit8 v9, v0, 0x1f

    const/4 v10, 0x3

    const/4 v11, 0x5

    if-ne v9, v1, :cond_18

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->fetch()I

    move-result v1

    if-lt v1, v4, :cond_e

    add-int/lit16 v1, v1, -0x100

    goto/16 :goto_8

    .line 21
    :sswitch_0
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->p:I

    or-int/lit8 v0, v0, 0x8

    :goto_0
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->p:I

    return-void

    .line 24
    :sswitch_1
    return-void

    .line 23
    :sswitch_2
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->x:I

    add-int/2addr v0, v8

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->nz(I)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->x:I

    return-void

    .line 29
    :sswitch_3
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->x:I

    const/16 v2, 0xe0

    if-ne v0, v2, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->pc:I

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->pc:I

    goto :goto_1

    :cond_0
    const/16 v2, 0xe4

    if-ne v0, v2, :cond_1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->fetch()I

    move-result v0

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->word()I

    move-result v0

    :goto_1
    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->read(I)I

    move-result v0

    invoke-virtual {p0, v1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->compare(II)V

    return-void

    .line 21
    :sswitch_4
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->p:I

    and-int/lit8 v0, v0, -0x9

    goto :goto_0

    .line 23
    :sswitch_5
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->x:I

    sub-int/2addr v0, v8

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->nz(I)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->x:I

    return-void

    :sswitch_6
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->y:I

    add-int/2addr v0, v8

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->nz(I)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->y:I

    return-void

    .line 28
    :sswitch_7
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->y:I

    const/16 v2, 0xc0

    if-ne v0, v2, :cond_2

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->pc:I

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->pc:I

    goto :goto_2

    :cond_2
    const/16 v2, 0xc4

    if-ne v0, v2, :cond_3

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->fetch()I

    move-result v0

    goto :goto_2

    :cond_3
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->word()I

    move-result v0

    :goto_2
    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->read(I)I

    move-result v0

    invoke-virtual {p0, v1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->compare(II)V

    return-void

    .line 24
    :sswitch_8
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->sp:I

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->nz(I)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->x:I

    return-void

    .line 21
    :sswitch_9
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->p:I

    and-int/lit8 v0, v0, -0x41

    goto :goto_0

    .line 24
    :sswitch_a
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->a:I

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->nz(I)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->x:I

    return-void

    :sswitch_b
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->a:I

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->nz(I)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->y:I

    return-void

    .line 26
    :sswitch_c
    const/16 v1, 0xa0

    if-ne v0, v1, :cond_4

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->pc:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->pc:I

    goto :goto_3

    :cond_4
    const/16 v1, 0xa4

    if-ne v0, v1, :cond_5

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->fetch()I

    move-result v0

    goto :goto_3

    :cond_5
    const/16 v1, 0xac

    if-ne v0, v1, :cond_6

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->word()I

    move-result v0

    goto :goto_3

    :cond_6
    const/16 v1, 0xb4

    if-ne v0, v1, :cond_7

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->fetch()I

    move-result v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->x:I

    add-int/2addr v0, v1

    and-int/lit16 v0, v0, 0xff

    goto :goto_3

    :cond_7
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->word()I

    move-result v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->x:I

    add-int/2addr v0, v1

    and-int/2addr v0, v3

    :goto_3
    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->read(I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->nz(I)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->y:I

    return-void

    .line 24
    :sswitch_d
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->x:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->sp:I

    return-void

    :sswitch_e
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->y:I

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->nz(I)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->a:I

    return-void

    :sswitch_f
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->x:I

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->nz(I)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->a:I

    return-void

    .line 23
    :sswitch_10
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->y:I

    sub-int/2addr v0, v8

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->nz(I)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->y:I

    return-void

    .line 27
    :sswitch_11
    const/16 v1, 0x84

    if-ne v0, v1, :cond_8

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->fetch()I

    move-result v0

    goto :goto_4

    :cond_8
    const/16 v1, 0x8c

    if-ne v0, v1, :cond_9

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->word()I

    move-result v0

    goto :goto_4

    :cond_9
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->fetch()I

    move-result v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->x:I

    add-int/2addr v0, v1

    and-int/lit16 v0, v0, 0xff

    :goto_4
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->y:I

    invoke-virtual {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->write(II)V

    return-void

    .line 21
    :sswitch_12
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->p:I

    or-int/2addr v0, v5

    goto/16 :goto_0

    .line 22
    :sswitch_13
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->word()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->read(I)I

    move-result v1

    const v2, 0xff00

    and-int/2addr v2, v0

    add-int/2addr v0, v8

    and-int/lit16 v0, v0, 0xff

    or-int/2addr v0, v2

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->read(I)I

    move-result v0

    shl-int/lit8 v0, v0, 0x8

    or-int/2addr v0, v1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->pc:I

    return-void

    .line 20
    :sswitch_14
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->pop()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->nz(I)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->a:I

    return-void

    .line 22
    :sswitch_15
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->ret()V

    return-void

    .line 21
    :sswitch_16
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->p:I

    and-int/lit8 v0, v0, -0x5

    goto/16 :goto_0

    .line 22
    :sswitch_17
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->word()I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->pc:I

    return-void

    .line 20
    :sswitch_18
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->a:I

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->push(I)V

    return-void

    .line 22
    :sswitch_19
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->pop()I

    move-result v0

    or-int/lit8 v0, v0, 0x20

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->p:I

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->pop()I

    move-result v0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->pop()I

    move-result v1

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->pc:I

    return-void

    .line 21
    :sswitch_1a
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->p:I

    or-int/2addr v0, v8

    goto/16 :goto_0

    .line 20
    :sswitch_1b
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->pop()I

    move-result v0

    or-int/lit8 v0, v0, 0x20

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->p:I

    return-void

    .line 25
    :sswitch_1c
    const/16 v1, 0x24

    if-ne v0, v1, :cond_a

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->fetch()I

    move-result v0

    goto :goto_5

    :cond_a
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->word()I

    move-result v0

    :goto_5
    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->read(I)I

    move-result v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->a:I

    and-int/2addr v1, v0

    if-nez v1, :cond_b

    move v1, v8

    goto :goto_6

    :cond_b
    move v1, v7

    :goto_6
    invoke-virtual {p0, v6, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->flag(IZ)V

    and-int/lit16 v1, v0, 0x80

    if-eqz v1, :cond_c

    move v1, v8

    goto :goto_7

    :cond_c
    move v1, v7

    :goto_7
    invoke-virtual {p0, v4, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->flag(IZ)V

    and-int/2addr v0, v2

    if-eqz v0, :cond_d

    move v7, v8

    :cond_d
    invoke-virtual {p0, v2, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->flag(IZ)V

    return-void

    .line 22
    :sswitch_1d
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->word()I

    move-result v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->pc:I

    sub-int/2addr v1, v8

    and-int/2addr v1, v3

    ushr-int/lit8 v2, v1, 0x8

    invoke-virtual {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->push(I)V

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->push(I)V

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->pc:I

    return-void

    .line 21
    :sswitch_1e
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->p:I

    and-int/lit8 v0, v0, -0x2

    goto/16 :goto_0

    .line 20
    :sswitch_1f
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->p:I

    or-int/2addr v0, v1

    or-int/lit8 v0, v0, 0x20

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->push(I)V

    return-void

    .line 31
    :cond_e
    :goto_8
    ushr-int/2addr v0, v11

    if-nez v0, :cond_f

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->p:I

    and-int/2addr v0, v4

    if-nez v0, :cond_16

    :goto_9
    move v7, v8

    goto :goto_a

    :cond_f
    if-ne v0, v8, :cond_10

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->p:I

    and-int/2addr v0, v4

    if-eqz v0, :cond_16

    goto :goto_9

    :cond_10
    if-ne v0, v6, :cond_11

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->p:I

    and-int/2addr v0, v2

    if-nez v0, :cond_16

    goto :goto_9

    :cond_11
    if-ne v0, v10, :cond_12

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->p:I

    and-int/2addr v0, v2

    if-eqz v0, :cond_16

    goto :goto_9

    :cond_12
    if-ne v0, v5, :cond_13

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->p:I

    and-int/2addr v0, v8

    if-nez v0, :cond_16

    goto :goto_9

    :cond_13
    if-ne v0, v11, :cond_14

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->p:I

    and-int/2addr v0, v8

    if-eqz v0, :cond_16

    goto :goto_9

    :cond_14
    const/4 v2, 0x6

    if-ne v0, v2, :cond_15

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->p:I

    and-int/2addr v0, v6

    if-nez v0, :cond_16

    goto :goto_9

    :cond_15
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->p:I

    and-int/2addr v0, v6

    if-eqz v0, :cond_16

    goto :goto_9

    :cond_16
    :goto_a
    if-eqz v7, :cond_17

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->pc:I

    add-int/2addr v0, v1

    and-int/2addr v0, v3

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->pc:I

    :cond_17
    return-void

    .line 32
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
    invoke-virtual {p0, v4, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->address(II)I

    move-result v4

    if-ne v9, v5, :cond_1b

    move v12, v7

    goto :goto_c

    :cond_1b
    invoke-virtual {p0, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->read(I)I

    move-result v12

    :goto_c
    packed-switch v9, :pswitch_data_0

    goto :goto_d

    :pswitch_0
    xor-int/lit16 v0, v12, 0xff

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->adc(I)V

    return-void

    :pswitch_1
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->a:I

    invoke-virtual {p0, v0, v12}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->compare(II)V

    return-void

    :pswitch_2
    invoke-virtual {p0, v12}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->nz(I)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->a:I

    return-void

    :pswitch_3
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->a:I

    invoke-virtual {p0, v4, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->write(II)V

    return-void

    :pswitch_4
    invoke-virtual {p0, v12}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->adc(I)V

    return-void

    :pswitch_5
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->a:I

    xor-int/2addr v0, v12

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->nz(I)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->a:I

    return-void

    :pswitch_6
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->a:I

    and-int/2addr v0, v12

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->nz(I)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->a:I

    return-void

    :pswitch_7
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->a:I

    or-int/2addr v0, v12

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->nz(I)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->a:I

    return-void

    .line 33
    :cond_1c
    :goto_d
    if-ne v1, v6, :cond_2c

    ushr-int/lit8 v1, v0, 0x2

    and-int/2addr v1, v2

    ushr-int/lit8 v4, v0, 0x5

    if-ne v1, v6, :cond_1d

    if-ge v4, v5, :cond_1d

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->a:I

    const/4 v1, -0x1

    goto :goto_13

    :cond_1d
    if-nez v1, :cond_1e

    if-ne v4, v11, :cond_1e

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->pc:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->pc:I

    goto :goto_e

    :cond_1e
    if-ne v1, v8, :cond_1f

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->fetch()I

    move-result v0

    :goto_e
    move v1, v0

    goto :goto_12

    :cond_1f
    if-ne v1, v10, :cond_20

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->word()I

    move-result v0

    goto :goto_e

    :cond_20
    if-ne v1, v11, :cond_23

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->fetch()I

    move-result v0

    if-eq v4, v5, :cond_22

    if-ne v4, v11, :cond_21

    goto :goto_f

    :cond_21
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->x:I

    goto :goto_10

    :cond_22
    :goto_f
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->y:I

    :goto_10
    add-int/2addr v0, v1

    and-int/lit16 v0, v0, 0xff

    goto :goto_e

    :cond_23
    if-ne v1, v2, :cond_2b

    if-eq v4, v5, :cond_2b

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->word()I

    move-result v0

    if-ne v4, v11, :cond_24

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->y:I

    goto :goto_11

    :cond_24
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->x:I

    :goto_11
    add-int/2addr v0, v1

    and-int/2addr v0, v3

    goto :goto_e

    :goto_12
    if-ne v4, v5, :cond_25

    move v0, v7

    goto :goto_13

    :cond_25
    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->read(I)I

    move-result v0

    :goto_13
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->p:I

    and-int/2addr v3, v8

    packed-switch v4, :pswitch_data_1

    goto :goto_15

    :pswitch_8
    add-int/lit8 v0, v0, 0x1

    goto :goto_14

    :pswitch_9
    add-int/lit8 v0, v0, -0x1

    :goto_14
    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->nz(I)I

    move-result v0

    goto :goto_15

    :pswitch_a
    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->nz(I)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->x:I

    return-void

    :pswitch_b
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->x:I

    invoke-virtual {p0, v1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->write(II)V

    return-void

    :pswitch_c
    and-int/lit8 v4, v0, 0x1

    if-eqz v4, :cond_26

    move v7, v8

    :cond_26
    invoke-virtual {p0, v8, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->flag(IZ)V

    ushr-int/lit8 v0, v0, 0x1

    shl-int/lit8 v2, v3, 0x7

    or-int/2addr v0, v2

    goto :goto_14

    :pswitch_d
    and-int/lit8 v2, v0, 0x1

    if-eqz v2, :cond_27

    move v7, v8

    :cond_27
    invoke-virtual {p0, v8, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->flag(IZ)V

    ushr-int/lit8 v0, v0, 0x1

    goto :goto_14

    :pswitch_e
    and-int/lit16 v2, v0, 0x80

    if-eqz v2, :cond_28

    move v7, v8

    :cond_28
    invoke-virtual {p0, v8, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->flag(IZ)V

    shl-int/lit8 v0, v0, 0x1

    or-int/2addr v0, v3

    goto :goto_14

    :pswitch_f
    and-int/lit16 v2, v0, 0x80

    if-eqz v2, :cond_29

    move v7, v8

    :cond_29
    invoke-virtual {p0, v8, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->flag(IZ)V

    shl-int/lit8 v0, v0, 0x1

    goto :goto_14

    :goto_15
    if-gez v1, :cond_2a

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->a:I

    goto :goto_16

    :cond_2a
    invoke-virtual {p0, v1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->write(II)V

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

    .line 34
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

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->pc:I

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

    .line 12
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->fetch()I

    move-result v0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->fetch()I

    move-result v1

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    return v0
.end method

.method write(II)V
    .locals 2

    .line 11
    const v0, 0xffff

    and-int/2addr p1, v0

    and-int/lit16 p2, p2, 0xff

    const v0, 0x8000

    if-ne p1, v0, :cond_0

    and-int/lit8 p1, p2, 0x7

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->select:I

    and-int/lit16 p1, p2, 0xc0

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->mode:I

    goto :goto_0

    :cond_0
    const v1, 0x8001

    if-ne p1, v1, :cond_2

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->select:I

    const/4 v0, 0x6

    if-ne p1, v0, :cond_1

    and-int/lit8 p1, p2, 0x1f

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->lowBank:I

    goto :goto_0

    :cond_1
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->select:I

    const/4 v0, 0x7

    if-ne p1, v0, :cond_4

    and-int/lit8 p1, p2, 0x1f

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->highBank:I

    goto :goto_0

    :cond_2
    if-ge p1, v0, :cond_4

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->memory:[I

    const/16 v1, 0x2000

    if-ge p1, v1, :cond_3

    and-int/lit16 p1, p1, 0x7ff

    :cond_3
    aput p2, v0, p1

    :cond_4
    :goto_0
    return-void
.end method

.method zeroWord(I)I
    .locals 1

    .line 12
    and-int/lit16 v0, p1, 0xff

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->read(I)I

    move-result v0

    add-int/lit8 p1, p1, 0x1

    and-int/lit16 p1, p1, 0xff

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->read(I)I

    move-result p1

    shl-int/lit8 p1, p1, 0x8

    or-int/2addr p1, v0

    return p1
.end method
