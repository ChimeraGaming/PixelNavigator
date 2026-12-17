.class public final Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Actor;
.super Ljava/lang/Object;
.source "PoolRadianceState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Actor"
.end annotation


# instance fields
.field public final faction:I

.field public final glyph:I

.field public final hp:I

.field public final maxHp:I

.field public final name:Ljava/lang/String;

.field public final nameId:I

.field public final orientation:I

.field public final roster:I

.field public final slot:I

.field public final status:I

.field public final x:I

.field public final y:I


# direct methods
.method constructor <init>([B[BII)V
    .locals 3

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    add-int/lit16 p4, p4, -0x6000

    const/4 v0, 0x0

    if-gez p4, :cond_0

    move v1, v0

    goto :goto_0

    :cond_0
    add-int/lit8 v1, p4, 0x2

    aget-byte v1, p2, v1

    and-int/lit8 v1, v1, 0xf

    :goto_0
    mul-int/lit8 v1, v1, 0x75

    add-int/lit16 v1, v1, 0x6001

    add-int/lit16 v1, v1, -0x6000

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Actor;->slot:I

    mul-int/lit8 p3, p3, 0x4

    add-int/lit16 v2, p3, 0x69a

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->u([BI)I

    move-result v2

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Actor;->x:I

    add-int/lit16 v2, p3, 0x69b

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->u([BI)I

    move-result v2

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Actor;->y:I

    add-int/lit16 v2, p3, 0x69c

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->u([BI)I

    move-result v2

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Actor;->glyph:I

    add-int/lit16 p3, p3, 0x69d

    invoke-static {p1, p3}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->u([BI)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Actor;->orientation:I

    if-gez p4, :cond_1

    move p1, v0

    goto :goto_1

    :cond_1
    add-int/lit8 p1, p4, 0x2

    aget-byte p1, p2, p1

    and-int/lit8 p1, p1, 0xf

    :goto_1
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Actor;->roster:I

    invoke-static {p2, p4}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->u([BI)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Actor;->status:I

    add-int/lit8 p1, p4, 0x1

    invoke-static {p2, p1}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->u([BI)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Actor;->hp:I

    add-int/lit8 p1, v1, 0x20

    invoke-static {p2, p1}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->u([BI)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Actor;->maxHp:I

    add-int/lit8 p4, p4, 0x2

    invoke-static {p2, p4}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->u([BI)I

    move-result p1

    and-int/lit16 p1, p1, 0xc0

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Actor;->faction:I

    invoke-static {p2, v1}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->u([BI)I

    move-result p1

    const/16 p3, 0x11

    if-eq p1, p3, :cond_3

    const/16 p3, 0x12

    if-ne p1, p3, :cond_2

    goto :goto_2

    :cond_2
    move p1, v0

    goto :goto_3

    :cond_3
    :goto_2
    add-int/lit8 p1, v1, 0x1

    invoke-static {p2, p1}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->u([BI)I

    move-result p1

    :goto_3
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Actor;->nameId:I

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget p3, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Actor;->nameId:I

    if-nez p3, :cond_5

    :goto_4
    const/16 p3, 0x8

    if-ge v0, p3, :cond_5

    add-int p3, v1, v0

    invoke-static {p2, p3}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->u([BI)I

    move-result p3

    if-nez p3, :cond_4

    goto :goto_5

    :cond_4
    int-to-char p3, p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    :cond_5
    :goto_5
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Actor;->name:Ljava/lang/String;

    return-void
.end method
