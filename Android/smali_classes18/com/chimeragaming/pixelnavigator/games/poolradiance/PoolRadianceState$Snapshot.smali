.class public final Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;
.super Ljava/lang/Object;
.source "PoolRadianceState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Snapshot"
.end annotation


# instance fields
.field public final battle:Z

.field public final enemies:[Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Actor;

.field public final facing:I

.field public final layout:I

.field public final mode:I

.field public final party:[Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Actor;

.field public final ram:[B

.field public final region:I

.field public final sram:[B

.field public final walkable:Z

.field public final world:Z

.field public final worldX:I

.field public final worldY:I

.field public final x:I

.field public final y:I


# direct methods
.method constructor <init>([B[BI)V
    .locals 6

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->ram:[B

    invoke-virtual {p2}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->sram:[B

    const/16 v0, 0x6b

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->u([BI)I

    move-result v1

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->region:I

    const/16 v1, 0x6c

    invoke-static {p1, v1}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->u([BI)I

    move-result v1

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->layout:I

    const/16 v1, 0x600

    invoke-static {p1, v1}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->u([BI)I

    move-result v1

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->x:I

    const/16 v1, 0x601

    invoke-static {p1, v1}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->u([BI)I

    move-result v1

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->y:I

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->u([BI)I

    move-result v1

    const/4 v2, 0x2

    const/16 v3, 0x1b

    const/16 v4, 0x19

    if-lt v1, v4, :cond_0

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->u([BI)I

    move-result v0

    if-gt v0, v3, :cond_0

    const/16 v0, 0x605

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->u([BI)I

    move-result v0

    div-int/2addr v0, v2

    and-int/lit8 v0, v0, 0x3

    goto :goto_0

    :cond_0
    const/16 v0, 0x602

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->u([BI)I

    move-result v0

    :goto_0
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->facing:I

    const/16 v0, 0x15d5

    invoke-static {p2, v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->u([BI)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->worldX:I

    const/16 v0, 0x15d6

    invoke-static {p2, v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->u([BI)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->worldY:I

    const/16 v0, 0xa6

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->u([BI)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->mode:I

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->mode:I

    const/4 v1, 0x0

    const/4 v5, 0x1

    if-ne v0, v2, :cond_1

    move v0, v5

    goto :goto_1

    :cond_1
    move v0, v1

    :goto_1
    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->battle:Z

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->region:I

    if-lt v0, v4, :cond_2

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->region:I

    if-gt v0, v3, :cond_2

    move v0, v5

    goto :goto_2

    :cond_2
    move v0, v1

    :goto_2
    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->world:Z

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->mode:I

    if-ne v0, v5, :cond_3

    goto :goto_3

    :cond_3
    move v5, v1

    :goto_3
    iput-boolean v5, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->walkable:Z

    new-array v0, p3, [Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Actor;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->party:[Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Actor;

    move v0, v1

    :goto_4
    if-ge v0, p3, :cond_4

    add-int/lit16 v2, v0, 0x170b

    invoke-static {p2, v2}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->u([BI)I

    move-result v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->party:[Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Actor;

    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Actor;

    mul-int/lit8 v5, v2, 0x16

    add-int/lit16 v5, v5, 0x6ccd

    invoke-direct {v4, p1, p2, v2, v5}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Actor;-><init>([B[BII)V

    aput-object v4, v3, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    :cond_4
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->battle:Z

    if-eqz v0, :cond_6

    const/16 v0, 0xc

    :goto_5
    const/16 v2, 0x20

    if-ge v0, v2, :cond_6

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Actor;

    mul-int/lit8 v3, v0, 0x16

    add-int/lit16 v3, v3, 0x6ccd

    invoke-direct {v2, p1, p2, v0, v3}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Actor;-><init>([B[BII)V

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Actor;->status:I

    if-eqz v3, :cond_5

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Actor;->status:I

    and-int/lit16 v3, v3, 0x80

    if-nez v3, :cond_5

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Actor;->hp:I

    if-lez v3, :cond_5

    invoke-interface {p3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_5
    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    :cond_6
    new-array p1, v1, [Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Actor;

    invoke-interface {p3, p1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Actor;

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->enemies:[Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Actor;

    return-void
.end method


# virtual methods
.method public read(I)I
    .locals 2

    .line 13
    const/16 v0, 0x800

    if-ge p1, v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->ram:[B

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->u([BI)I

    move-result p1

    goto :goto_0

    :cond_0
    const/16 v0, 0x6000

    if-lt p1, v0, :cond_1

    const v1, 0x8000

    if-ge p1, v1, :cond_1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->sram:[B

    sub-int/2addr p1, v0

    invoke-static {v1, p1}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->u([BI)I

    move-result p1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
