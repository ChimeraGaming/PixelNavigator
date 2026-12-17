.class final Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;
.super Ljava/lang/Object;
.source "ClassicMetroidTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Update"
.end annotation


# instance fields
.field final a:Landroid/graphics/Bitmap;

.field final b:Landroid/graphics/Bitmap;

.field final height:F

.field final images:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Image;",
            ">;"
        }
    .end annotation
.end field

.field final left:F

.field final maxX:I

.field final maxY:I

.field final minX:I

.field final minY:I

.field final state:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;

.field final top:F

.field final width:F


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;",
            "Landroid/graphics/Bitmap;",
            "Landroid/graphics/Bitmap;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Image;",
            ">;)V"
        }
    .end annotation

    .line 114
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;->a:Landroid/graphics/Bitmap;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;->b:Landroid/graphics/Bitmap;

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;->images:Ljava/util/List;

    .line 115
    iget-object p2, p1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;->region:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;

    iget-object p3, p1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;->cpu:[B

    iget-object p4, p1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;->wram:[B

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;->a:[I

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;->b:[I

    invoke-static {p2, p3, p4, v0, p1}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->bounds(Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;[B[B[I[I)[I

    move-result-object p1

    const/4 p2, 0x0

    aget p2, p1, p2

    const/4 p3, 0x1

    aget p4, p1, p3

    const/4 v0, 0x2

    aget v0, p1, v0

    const/4 v1, 0x3

    aget p1, p1, v1

    .line 116
    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;->minX:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;->maxX:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;->minY:I

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;->maxY:I

    mul-int/lit16 v1, p2, 0x100

    int-to-float v1, v1

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;->left:F

    mul-int/lit16 v1, v0, 0xf0

    int-to-float v1, v1

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;->top:F

    sub-int/2addr p4, p2

    add-int/2addr p4, p3

    mul-int/lit16 p4, p4, 0x100

    int-to-float p2, p4

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;->width:F

    sub-int/2addr p1, v0

    add-int/2addr p1, p3

    mul-int/lit16 p1, p1, 0xf0

    int-to-float p1, p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;->height:F

    .line 117
    return-void
.end method


# virtual methods
.method contains(II)Z
    .locals 1

    .line 118
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;->minX:I

    if-lt p1, v0, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;->maxX:I

    if-gt p1, v0, :cond_0

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;->minY:I

    if-lt p2, p1, :cond_0

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;->maxY:I

    if-gt p2, p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
