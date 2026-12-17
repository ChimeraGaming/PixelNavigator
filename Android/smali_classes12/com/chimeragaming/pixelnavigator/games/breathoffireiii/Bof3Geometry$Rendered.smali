.class final Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Rendered;
.super Ljava/lang/Object;
.source "Bof3Geometry.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Rendered"
.end annotation


# instance fields
.field camera:[F

.field image:Landroid/graphics/Bitmap;

.field minX:F

.field minY:F

.field scale:F


# direct methods
.method constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method depth(FFF)F
    .locals 2

    .line 24
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Rendered;->camera:[F

    const/high16 v1, 0x41800000    # 16.0f

    mul-float/2addr p1, v1

    mul-float/2addr p2, v1

    invoke-static {v0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry;->access$200([FFFF)F

    move-result p1

    return p1
.end method

.method point(FFF)Landroid/graphics/PointF;
    .locals 4

    .line 21
    new-instance v0, Landroid/graphics/PointF;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Rendered;->camera:[F

    const/high16 v2, 0x41800000    # 16.0f

    mul-float/2addr p1, v2

    mul-float/2addr p2, v2

    invoke-static {v1, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry;->access$000([FFFF)F

    move-result v1

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Rendered;->minX:F

    sub-float/2addr v1, v3

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Rendered;->scale:F

    mul-float/2addr v1, v3

    add-float/2addr v1, v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Rendered;->camera:[F

    .line 22
    invoke-static {v3, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry;->access$100([FFFF)F

    move-result p1

    iget p2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Rendered;->minY:F

    sub-float/2addr p1, p2

    iget p2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Rendered;->scale:F

    mul-float/2addr p1, p2

    add-float/2addr p1, v2

    invoke-direct {v0, v1, p1}, Landroid/graphics/PointF;-><init>(FF)V

    .line 21
    return-object v0
.end method
