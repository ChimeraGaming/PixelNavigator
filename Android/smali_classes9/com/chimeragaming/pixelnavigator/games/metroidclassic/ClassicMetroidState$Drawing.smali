.class public final Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Drawing;
.super Ljava/lang/Object;
.source "ClassicMetroidState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Drawing"
.end annotation


# instance fields
.field public final attr:I

.field public final renderY:F

.field public final tile:I

.field public final x:I

.field public final y:I


# direct methods
.method constructor <init>(IIII)V
    .locals 6

    .line 206
    int-to-float v5, p2

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Drawing;-><init>(IIIIF)V

    return-void
.end method

.method constructor <init>(IIIIF)V
    .locals 0

    .line 206
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Drawing;->x:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Drawing;->y:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Drawing;->tile:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Drawing;->attr:I

    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Drawing;->renderY:F

    return-void
.end method


# virtual methods
.method key()J
    .locals 5

    .line 206
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Drawing;->x:I

    int-to-long v0, v0

    const/16 v2, 0x18

    shl-long/2addr v0, v2

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Drawing;->y:I

    int-to-long v2, v2

    const/16 v4, 0x8

    shl-long/2addr v2, v4

    or-long/2addr v0, v2

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Drawing;->tile:I

    int-to-long v2, v2

    or-long/2addr v0, v2

    return-wide v0
.end method
