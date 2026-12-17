.class final Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Animation;
.super Ljava/lang/Object;
.source "PrecursorTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Animation"
.end annotation


# static fields
.field static final DIRECTIONS:I = 0x8

.field static final ROOT:Ljava/lang/String; = "jak_precursor_actors/animations/"

.field static final STANDING_HEIGHT:I = 0x2f


# instance fields
.field final columns:I

.field final frames:I

.field final height:I

.field final image:Landroid/graphics/Bitmap;

.field final left:I

.field final name:Ljava/lang/String;

.field final top:I

.field final width:I


# direct methods
.method constructor <init>(Ljava/lang/String;Landroid/graphics/Bitmap;IIIIII)V
    .locals 0

    .line 2176
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2177
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Animation;->name:Ljava/lang/String;

    .line 2178
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Animation;->image:Landroid/graphics/Bitmap;

    .line 2179
    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Animation;->frames:I

    .line 2180
    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Animation;->columns:I

    .line 2181
    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Animation;->width:I

    .line 2182
    iput p6, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Animation;->height:I

    .line 2183
    iput p7, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Animation;->left:I

    .line 2184
    iput p8, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Animation;->top:I

    .line 2185
    return-void
.end method

.method static direction(FF)I
    .locals 1

    .line 2188
    invoke-static {p0}, Ljava/lang/Float;->isFinite(F)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2189
    sub-float/2addr p0, p1

    const/high16 p1, 0x42340000    # 45.0f

    div-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    const/16 p1, 0x8

    invoke-static {p0, p1}, Ljava/lang/Math;->floorMod(II)I

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 2188
    :goto_0
    return p0
.end method
