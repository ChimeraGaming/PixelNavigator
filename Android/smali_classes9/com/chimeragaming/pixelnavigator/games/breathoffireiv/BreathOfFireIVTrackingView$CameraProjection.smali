.class final Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;
.super Ljava/lang/Object;
.source "BreathOfFireIVTrackingView.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "CameraProjection"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00004\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\t\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\u0007\u0010\u0008J\"\u0010\u000e\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u000f2\u0006\u0010\u0010\u001a\u00020\u00052\u0006\u0010\u0011\u001a\u00020\u0005J\t\u0010\u0012\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0013\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0014\u001a\u00020\u0005H\u00c6\u0003J\'\u0010\u0015\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0005H\u00c6\u0001J\u0013\u0010\u0016\u001a\u00020\u00172\u0008\u0010\u0018\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0019\u001a\u00020\u001aH\u00d6\u0001J\t\u0010\u001b\u001a\u00020\u001cH\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0011\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000c\u00a8\u0006\u001d"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;",
        "",
        "matrix",
        "Landroid/graphics/Matrix;",
        "width",
        "",
        "height",
        "<init>",
        "(Landroid/graphics/Matrix;FF)V",
        "getMatrix",
        "()Landroid/graphics/Matrix;",
        "getWidth",
        "()F",
        "getHeight",
        "map",
        "Lkotlin/Pair;",
        "pixelX",
        "pixelY",
        "component1",
        "component2",
        "component3",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "",
        "toString",
        "",
        "app_debug"
    }
    k = 0x1
    mv = {
        0x2,
        0x0,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private final height:F

.field private final matrix:Landroid/graphics/Matrix;

.field private final width:F


# direct methods
.method public constructor <init>(Landroid/graphics/Matrix;FF)V
    .locals 1
    .param p1, "matrix"    # Landroid/graphics/Matrix;
    .param p2, "width"    # F
    .param p3, "height"    # F

    const-string v0, "matrix"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;->matrix:Landroid/graphics/Matrix;

    .line 46
    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;->width:F

    .line 47
    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;->height:F

    .line 44
    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;Landroid/graphics/Matrix;FFILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;->matrix:Landroid/graphics/Matrix;

    :cond_0
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_1

    iget p2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;->width:F

    :cond_1
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_2

    iget p3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;->height:F

    :cond_2
    invoke-virtual {p0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;->copy(Landroid/graphics/Matrix;FF)Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Landroid/graphics/Matrix;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;->matrix:Landroid/graphics/Matrix;

    return-object v0
.end method

.method public final component2()F
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;->width:F

    return v0
.end method

.method public final component3()F
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;->height:F

    return v0
.end method

.method public final copy(Landroid/graphics/Matrix;FF)Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;
    .locals 1

    const-string v0, "matrix"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;

    invoke-direct {v0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;-><init>(Landroid/graphics/Matrix;FF)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;->matrix:Landroid/graphics/Matrix;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;->matrix:Landroid/graphics/Matrix;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    return v2

    :cond_2
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;->width:F

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;->width:F

    invoke-static {v3, v4}, Ljava/lang/Float;->compare(FF)I

    move-result v3

    if-eqz v3, :cond_3

    return v2

    :cond_3
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;->height:F

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;->height:F

    invoke-static {v3, v1}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getHeight()F
    .locals 1

    .line 47
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;->height:F

    return v0
.end method

.method public final getMatrix()Landroid/graphics/Matrix;
    .locals 1

    .line 45
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;->matrix:Landroid/graphics/Matrix;

    return-object v0
.end method

.method public final getWidth()F
    .locals 1

    .line 46
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;->width:F

    return v0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {v0}, Landroid/graphics/Matrix;->hashCode()I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;->width:F

    invoke-static {v2}, Ljava/lang/Float;->hashCode(F)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;->height:F

    invoke-static {v2}, Ljava/lang/Float;->hashCode(F)I

    move-result v2

    add-int/2addr v0, v2

    return v0
.end method

.method public final map(FF)Lkotlin/Pair;
    .locals 4
    .param p1, "pixelX"    # F
    .param p2, "pixelY"    # F
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(FF)",
            "Lkotlin/Pair<",
            "Ljava/lang/Float;",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    .line 50
    const/4 v0, 0x2

    new-array v0, v0, [F

    const/4 v1, 0x0

    aput p1, v0, v1

    const/4 v2, 0x1

    aput p2, v0, v2

    .line 51
    .local v0, "point":[F
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {v3, v0}, Landroid/graphics/Matrix;->mapPoints([F)V

    .line 52
    aget v1, v0, v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    aget v2, v0, v2

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    return-object v1
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;->matrix:Landroid/graphics/Matrix;

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;->width:F

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;->height:F

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "CameraProjection(matrix="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", width="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", height="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
