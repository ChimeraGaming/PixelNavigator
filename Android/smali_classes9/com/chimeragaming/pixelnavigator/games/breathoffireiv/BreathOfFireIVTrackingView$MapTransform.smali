.class final Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;
.super Ljava/lang/Object;
.source "BreathOfFireIVTrackingView.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "MapTransform"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00006\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\t\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\'\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0004\u0008\u0008\u0010\tJ\"\u0010\u0010\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u00112\u0006\u0010\u0012\u001a\u00020\u00032\u0006\u0010\u0013\u001a\u00020\u0003J\t\u0010\u0014\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0015\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0016\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0017\u001a\u00020\u0007H\u00c6\u0003J1\u0010\u0018\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0007H\u00c6\u0001J\u0013\u0010\u0019\u001a\u00020\u001a2\u0008\u0010\u001b\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001c\u001a\u00020\u001dH\u00d6\u0001J\t\u0010\u001e\u001a\u00020\u001fH\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\u000bR\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000bR\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000f\u00a8\u0006 "
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;",
        "",
        "left",
        "",
        "top",
        "scale",
        "camera",
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;",
        "<init>",
        "(FFFLcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;)V",
        "getLeft",
        "()F",
        "getTop",
        "getScale",
        "getCamera",
        "()Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;",
        "point",
        "Lkotlin/Pair;",
        "pixelX",
        "pixelY",
        "component1",
        "component2",
        "component3",
        "component4",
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
.field private final camera:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;

.field private final left:F

.field private final scale:F

.field private final top:F


# direct methods
.method public constructor <init>(FFFLcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;)V
    .locals 1
    .param p1, "left"    # F
    .param p2, "top"    # F
    .param p3, "scale"    # F
    .param p4, "camera"    # Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;

    const-string v0, "camera"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;->left:F

    .line 58
    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;->top:F

    .line 59
    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;->scale:F

    .line 60
    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;->camera:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;

    .line 56
    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;FFFLcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;ILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;
    .locals 0

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_0

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;->left:F

    :cond_0
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_1

    iget p2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;->top:F

    :cond_1
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_2

    iget p3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;->scale:F

    :cond_2
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_3

    iget-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;->camera:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;

    :cond_3
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;->copy(FFFLcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()F
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;->left:F

    return v0
.end method

.method public final component2()F
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;->top:F

    return v0
.end method

.method public final component3()F
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;->scale:F

    return v0
.end method

.method public final component4()Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;->camera:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;

    return-object v0
.end method

.method public final copy(FFFLcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;
    .locals 1

    const-string v0, "camera"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;-><init>(FFFLcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;->left:F

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;->left:F

    invoke-static {v3, v4}, Ljava/lang/Float;->compare(FF)I

    move-result v3

    if-eqz v3, :cond_2

    return v2

    :cond_2
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;->top:F

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;->top:F

    invoke-static {v3, v4}, Ljava/lang/Float;->compare(FF)I

    move-result v3

    if-eqz v3, :cond_3

    return v2

    :cond_3
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;->scale:F

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;->scale:F

    invoke-static {v3, v4}, Ljava/lang/Float;->compare(FF)I

    move-result v3

    if-eqz v3, :cond_4

    return v2

    :cond_4
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;->camera:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;->camera:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final getCamera()Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;
    .locals 1

    .line 60
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;->camera:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;

    return-object v0
.end method

.method public final getLeft()F
    .locals 1

    .line 57
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;->left:F

    return v0
.end method

.method public final getScale()F
    .locals 1

    .line 59
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;->scale:F

    return v0
.end method

.method public final getTop()F
    .locals 1

    .line 58
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;->top:F

    return v0
.end method

.method public hashCode()I
    .locals 3

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;->left:F

    invoke-static {v0}, Ljava/lang/Float;->hashCode(F)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;->top:F

    invoke-static {v2}, Ljava/lang/Float;->hashCode(F)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;->scale:F

    invoke-static {v2}, Ljava/lang/Float;->hashCode(F)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;->camera:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    return v1
.end method

.method public final point(FF)Lkotlin/Pair;
    .locals 5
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

    .line 63
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;->camera:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;

    invoke-virtual {v0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;->map(FF)Lkotlin/Pair;

    move-result-object v0

    .line 64
    .local v0, "mapped":Lkotlin/Pair;
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;->left:F

    invoke-virtual {v0}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;->scale:F

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;->top:F

    invoke-virtual {v0}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v3

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;->scale:F

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    return-object v1
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;->left:F

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;->top:F

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;->scale:F

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;->camera:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "MapTransform(left="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ", top="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", scale="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", camera="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
