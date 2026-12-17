.class final Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$State;
.super Ljava/lang/Object;
.source "TreJohtoStartMenuPixels.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "State"
.end annotation


# instance fields
.field final bagY:I

.field final cursorY:I

.field final partyY:I


# direct methods
.method constructor <init>(III)V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$State;->partyY:I

    .line 23
    iput p2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$State;->bagY:I

    .line 24
    iput p3, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$State;->cursorY:I

    .line 25
    return-void
.end method


# virtual methods
.method stepsTo(Z)I
    .locals 3

    .line 28
    if-eqz p1, :cond_0

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$State;->bagY:I

    goto :goto_0

    :cond_0
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$State;->partyY:I

    :goto_0
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$State;->cursorY:I

    sub-int/2addr p1, v0

    .line 29
    int-to-float v0, p1

    const/high16 v1, 0x41800000    # 16.0f

    div-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 30
    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v1

    const/4 v2, 0x7

    if-gt v1, v2, :cond_2

    mul-int/lit8 v1, v0, 0x10

    sub-int/2addr p1, v1

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    const/4 v1, 0x1

    if-le p1, v1, :cond_1

    goto :goto_1

    .line 32
    :cond_1
    return v0

    .line 31
    :cond_2
    :goto_1
    const/high16 p1, -0x80000000

    return p1
.end method
