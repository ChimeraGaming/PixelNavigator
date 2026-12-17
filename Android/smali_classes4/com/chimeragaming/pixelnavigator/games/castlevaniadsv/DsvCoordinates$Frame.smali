.class public final Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;
.super Ljava/lang/Object;
.source "DsvCoordinates.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Frame"
.end annotation


# instance fields
.field public final affine:[F

.field public final cameraX:F

.field public final cameraY:F

.field public final character:I

.field private final defeatedBosses:I

.field private final events:[B

.field public final flipX:Z

.field public final flipY:Z

.field public final hardMode:Z

.field public final julius:Z

.field private final pickups:[B

.field public final room:J

.field public final x:F

.field public final y:F


# direct methods
.method constructor <init>(JFFFF[BIII[F)V
    .locals 0

    .line 84
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 85
    iput-wide p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;->room:J

    .line 86
    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;->x:F

    .line 87
    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;->y:F

    .line 88
    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;->cameraX:F

    .line 89
    iput p6, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;->cameraY:F

    .line 90
    array-length p1, p7

    const/4 p2, 0x1

    const/4 p3, 0x0

    const/16 p4, 0x40

    if-ne p1, p4, :cond_0

    move p1, p2

    goto :goto_0

    :cond_0
    move p1, p3

    .line 91
    :goto_0
    const/16 p5, 0x8

    if-eqz p1, :cond_1

    const/16 p6, 0xc

    goto :goto_1

    :cond_1
    move p6, p5

    :goto_1
    invoke-static {p7, p3, p6}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p6

    iput-object p6, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;->events:[B

    .line 92
    if-eqz p1, :cond_2

    const/16 p6, 0x1c

    goto :goto_2

    :cond_2
    const/16 p6, 0x24

    :goto_2
    if-eqz p1, :cond_3

    goto :goto_3

    :cond_3
    const/16 p4, 0x38

    :goto_3
    invoke-static {p7, p6, p4}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p4

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;->pickups:[B

    .line 93
    if-eqz p1, :cond_4

    move p4, p3

    goto :goto_4

    :cond_4
    const/16 p4, 0x42

    aget-byte p4, p7, p4

    and-int/lit16 p4, p4, 0xff

    const/16 p6, 0x43

    aget-byte p6, p7, p6

    and-int/lit16 p6, p6, 0xff

    shl-int/lit8 p5, p6, 0x8

    or-int/2addr p4, p5

    :goto_4
    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;->defeatedBosses:I

    .line 94
    and-int/lit8 p4, p8, 0x10

    if-eqz p4, :cond_5

    move p4, p2

    goto :goto_5

    :cond_5
    move p4, p3

    :goto_5
    iput-boolean p4, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;->hardMode:Z

    .line 95
    iput p9, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;->character:I

    .line 96
    if-nez p1, :cond_6

    if-ne p9, p2, :cond_6

    move p1, p2

    goto :goto_6

    :cond_6
    move p1, p3

    :goto_6
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;->julius:Z

    .line 97
    iput-object p11, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;->affine:[F

    .line 98
    and-int/lit8 p1, p10, 0x40

    if-eqz p1, :cond_7

    move p1, p2

    goto :goto_7

    :cond_7
    move p1, p3

    :goto_7
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;->flipX:Z

    and-int/lit16 p1, p10, 0x80

    if-eqz p1, :cond_8

    goto :goto_8

    :cond_8
    move p2, p3

    :goto_8
    iput-boolean p2, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;->flipY:Z

    .line 99
    return-void
.end method


# virtual methods
.method public bossDefeated(I)Z
    .locals 2

    .line 107
    if-ltz p1, :cond_0

    const/16 v0, 0x10

    if-ge p1, v0, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;->defeatedBosses:I

    const/4 v1, 0x1

    shl-int p1, v1, p1

    and-int/2addr p1, v0

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public collected(I)Z
    .locals 2

    .line 101
    if-ltz p1, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;->pickups:[B

    array-length v0, v0

    mul-int/lit8 v0, v0, 0x8

    if-ge p1, v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;->pickups:[B

    div-int/lit8 v1, p1, 0x8

    aget-byte v0, v0, v1

    and-int/lit8 p1, p1, 0x7

    const/4 v1, 0x1

    shl-int p1, v1, p1

    and-int/2addr p1, v0

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public event(I)Z
    .locals 2

    .line 104
    if-ltz p1, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;->events:[B

    array-length v0, v0

    mul-int/lit8 v0, v0, 0x8

    if-ge p1, v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;->events:[B

    div-int/lit8 v1, p1, 0x8

    aget-byte v0, v0, v1

    and-int/lit8 p1, p1, 0x7

    const/4 v1, 0x1

    shl-int p1, v1, p1

    and-int/2addr p1, v0

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method
