.class public final Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;
.super Ljava/lang/Object;
.source "BardsTaleState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Snapshot"
.end annotation


# instance fields
.field public final battle:Z

.field public encounter:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattle;

.field public final facing:I

.field public final frameDrawn:Z

.field private final inventory:[B

.field public final layers:[B

.field public final level:I

.field public final party:I

.field public final x:I

.field public final y:I


# direct methods
.method constructor <init>(IIIII[BZ[BZ)V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p9, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;->battle:Z

    iput-object p8, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;->inventory:[B

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;->level:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;->x:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;->y:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;->facing:I

    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;->party:I

    iput-object p6, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;->layers:[B

    iput-boolean p7, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;->frameDrawn:Z

    return-void
.end method


# virtual methods
.method public cell(III)I
    .locals 3

    .line 13
    if-ltz p1, :cond_2

    const/4 v0, 0x4

    if-gt p1, v0, :cond_2

    if-ltz p2, :cond_2

    const/16 v1, 0xf

    if-gt p2, v1, :cond_2

    if-ltz p3, :cond_2

    if-le p3, v1, :cond_0

    goto :goto_1

    :cond_0
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;->layers:[B

    mul-int/lit16 p1, p1, 0x80

    mul-int/lit8 p3, p3, 0x8

    add-int/2addr p1, p3

    div-int/lit8 p3, p2, 0x2

    add-int/2addr p1, p3

    aget-byte p1, v2, p1

    and-int/lit16 p1, p1, 0xff

    and-int/lit8 p2, p2, 0x1

    if-nez p2, :cond_1

    ushr-int/2addr p1, v0

    goto :goto_0

    :cond_1
    and-int/2addr p1, v1

    :goto_0
    return p1

    :cond_2
    :goto_1
    const/4 p1, 0x0

    return p1
.end method

.method public owns(I)Z
    .locals 5

    .line 11
    const/4 v0, 0x0

    if-lez p1, :cond_3

    const/16 v1, 0xff

    if-le p1, v1, :cond_0

    goto :goto_2

    :cond_0
    move v1, v0

    :goto_0
    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;->party:I

    if-ge v1, v2, :cond_3

    move v2, v0

    :goto_1
    const/16 v3, 0x8

    if-ge v2, v3, :cond_2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;->inventory:[B

    mul-int/lit8 v4, v1, 0x2b

    add-int/2addr v4, v2

    aget-byte v3, v3, v4

    and-int/lit8 v3, v3, 0x7f

    if-ne v3, p1, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    :goto_2
    return v0
.end method

.method public rawOwns(I)Z
    .locals 6

    .line 10
    const/4 v0, 0x0

    if-lez p1, :cond_3

    const/16 v1, 0xff

    if-le p1, v1, :cond_0

    goto :goto_2

    :cond_0
    move v2, v0

    :goto_0
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;->party:I

    if-ge v2, v3, :cond_3

    move v3, v0

    :goto_1
    const/16 v4, 0x8

    if-ge v3, v4, :cond_2

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;->inventory:[B

    mul-int/lit8 v5, v2, 0x2b

    add-int/2addr v5, v3

    aget-byte v4, v4, v5

    and-int/2addr v4, v1

    if-ne v4, p1, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    :goto_2
    return v0
.end method

.method public townEntrance(III)Z
    .locals 1

    .line 12
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;->level:I

    if-nez v0, :cond_0

    if-ltz p3, :cond_0

    const/4 v0, 0x4

    if-ge p3, v0, :cond_0

    const/4 v0, 0x1

    invoke-virtual {p0, v0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;->cell(III)I

    move-result p1

    shl-int p2, v0, p3

    and-int/2addr p1, p2

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
