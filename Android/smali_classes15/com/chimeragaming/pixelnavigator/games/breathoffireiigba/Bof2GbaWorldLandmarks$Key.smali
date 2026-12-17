.class final Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks$Key;
.super Ljava/lang/Object;
.source "Bof2GbaWorldLandmarks.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Key"
.end annotation


# instance fields
.field final bank:I

.field final count:I

.field final hash:I

.field final pose:I


# direct methods
.method constructor <init>(IIII)V
    .locals 0

    .line 157
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 158
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks$Key;->pose:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks$Key;->count:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks$Key;->bank:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks$Key;->hash:I

    .line 159
    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 3

    .line 164
    instance-of v0, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks$Key;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 165
    :cond_0
    check-cast p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks$Key;

    .line 166
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks$Key;->pose:I

    iget v2, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks$Key;->pose:I

    if-ne v0, v2, :cond_1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks$Key;->count:I

    iget v2, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks$Key;->count:I

    if-ne v0, v2, :cond_1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks$Key;->bank:I

    iget v2, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks$Key;->bank:I

    if-ne v0, v2, :cond_1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks$Key;->hash:I

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks$Key;->hash:I

    if-ne v0, p1, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method public hashCode()I
    .locals 2

    .line 161
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks$Key;->pose:I

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks$Key;->count:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks$Key;->bank:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks$Key;->hash:I

    add-int/2addr v0, v1

    return v0
.end method
