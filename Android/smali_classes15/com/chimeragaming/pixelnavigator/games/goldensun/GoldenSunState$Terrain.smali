.class public final Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;
.super Ljava/lang/Object;
.source "GoldenSunState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Terrain"
.end annotation


# instance fields
.field public final charBase:[I

.field public final grid:[B

.field public final height:I

.field public final map:I

.field public final meta:[B

.field public final palette:[B

.field public final priority:[I

.field public final startX:[I

.field public final startY:[I

.field public final tiles:[B

.field public final width:I

.field public final x:I

.field public final y:I


# direct methods
.method constructor <init>(IIIII[B[B[B[B[B[B)V
    .locals 2

    .line 197
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 196
    const/4 v0, 0x3

    new-array v1, v0, [I

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->startX:[I

    new-array v1, v0, [I

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->startY:[I

    new-array v1, v0, [I

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->charBase:[I

    new-array v1, v0, [I

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->priority:[I

    .line 198
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->map:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->x:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->y:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->width:I

    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->height:I

    iput-object p6, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->grid:[B

    iput-object p7, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->meta:[B

    iput-object p8, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->tiles:[B

    iput-object p9, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->palette:[B

    .line 199
    const/4 p1, 0x0

    :goto_0
    if-ge p1, v0, :cond_0

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->startX:[I

    mul-int/lit8 p3, p1, 0x30

    add-int/lit16 p4, p3, 0x10c

    invoke-static {p10, p4}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->integer([BI)I

    move-result p4

    shr-int/lit8 p4, p4, 0x10

    aput p4, p2, p1

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->startY:[I

    add-int/lit16 p3, p3, 0x110

    invoke-static {p10, p3}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->integer([BI)I

    move-result p3

    shr-int/lit8 p3, p3, 0x10

    aput p3, p2, p1

    mul-int/lit8 p2, p1, 0x2

    rsub-int/lit8 p2, p2, 0xe

    invoke-static {p11, p2}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->half([BI)I

    move-result p2

    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->charBase:[I

    shr-int/lit8 p4, p2, 0x2

    and-int/2addr p4, v0

    mul-int/lit16 p4, p4, 0x4000

    aput p4, p3, p1

    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->priority:[I

    and-int/2addr p2, v0

    aput p2, p3, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 200
    :cond_0
    return-void
.end method


# virtual methods
.method same(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;)Z
    .locals 2

    .line 201
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->map:I

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->map:I

    if-ne v0, v1, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->x:I

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->x:I

    if-ne v0, v1, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->y:I

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->y:I

    if-ne v0, v1, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->width:I

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->width:I

    if-ne v0, v1, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->height:I

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->height:I

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->grid:[B

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->grid:[B

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->meta:[B

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->meta:[B

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->tiles:[B

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->tiles:[B

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->startX:[I

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->startX:[I

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([I[I)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->startY:[I

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->startY:[I

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([I[I)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->charBase:[I

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->charBase:[I

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([I[I)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->priority:[I

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->priority:[I

    invoke-static {v0, p1}, Ljava/util/Arrays;->equals([I[I)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
