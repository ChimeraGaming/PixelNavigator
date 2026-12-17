.class final Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera;
.super Ljava/lang/Object;
.source "Bof2GbaCamera.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera$Area;,
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera$Position;
    }
.end annotation


# instance fields
.field private final areas:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera$Area;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>()V
    .locals 1

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera;->areas:Ljava/util/Map;

    return-void
.end method

.method private static half([BI)I
    .locals 1

    .line 36
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method private static unwrap(IIII)I
    .locals 0

    .line 33
    add-int/2addr p0, p1

    .line 34
    sub-int/2addr p2, p0

    int-to-float p1, p2

    int-to-float p2, p3

    div-float/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    mul-int/2addr p1, p3

    add-int/2addr p0, p1

    return p0
.end method


# virtual methods
.method locate(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera$Position;
    .locals 8

    .line 11
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera;->areas:Ljava/util/Map;

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->areaId:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera$Area;

    .line 12
    if-nez v0, :cond_0

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera$Area;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera$Area;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera$1;)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera;->areas:Ljava/util/Map;

    iget v2, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->areaId:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 13
    :cond_0
    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->io:[B

    const/16 v2, 0xc

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera;->half([BI)I

    move-result v1

    .line 14
    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->io:[B

    const/16 v3, 0x18

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera;->half([BI)I

    move-result v2

    and-int/lit16 v2, v2, 0x1ff

    .line 15
    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->io:[B

    const/16 v4, 0x1a

    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera;->half([BI)I

    move-result v3

    and-int/lit16 v3, v3, 0x1ff

    .line 16
    and-int/lit16 v4, v1, 0x4000

    const/16 v5, 0x200

    const/16 v6, 0x100

    if-eqz v4, :cond_1

    move v4, v5

    goto :goto_0

    :cond_1
    move v4, v6

    .line 17
    :goto_0
    const v7, 0x8000

    and-int/2addr v1, v7

    if-eqz v1, :cond_2

    goto :goto_1

    :cond_2
    move v5, v6

    .line 18
    :goto_1
    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->worldX:F

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    iget v6, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->playerFootX:I

    sub-int/2addr v1, v6

    .line 19
    iget v6, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->worldY:F

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->playerFootY:I

    sub-int/2addr v6, p1

    .line 20
    iget-boolean p1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera$Area;->calibrated:Z

    if-nez p1, :cond_3

    .line 21
    sub-int p1, v1, v2

    iput p1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera$Area;->baseX:I

    .line 22
    sub-int p1, v6, v3

    iput p1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera$Area;->baseY:I

    .line 23
    const/4 p1, 0x1

    iput-boolean p1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera$Area;->calibrated:Z

    .line 25
    :cond_3
    iget p1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera$Area;->baseX:I

    invoke-static {p1, v2, v1, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera;->unwrap(IIII)I

    move-result p1

    .line 26
    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera$Area;->baseY:I

    invoke-static {v0, v3, v6, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera;->unwrap(IIII)I

    move-result v0

    .line 27
    sub-int v2, p1, v1

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    const/16 v3, 0x8

    if-le v2, v3, :cond_4

    goto :goto_2

    :cond_4
    move v1, p1

    .line 28
    :goto_2
    sub-int p1, v0, v6

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    if-le p1, v3, :cond_5

    goto :goto_3

    :cond_5
    move v6, v0

    .line 29
    :goto_3
    new-instance p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera$Position;

    invoke-direct {p1, v1, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera$Position;-><init>(II)V

    return-object p1
.end method
