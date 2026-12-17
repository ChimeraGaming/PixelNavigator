.class final Lcom/chimeragaming/pixelnavigator/ui/UnboundSpriteBitmaps$Key;
.super Ljava/lang/Object;
.source "UnboundSpriteBitmaps.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/UnboundSpriteBitmaps;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Key"
.end annotation


# instance fields
.field final hash:I

.field final height:I

.field final pixels:[I

.field final width:I


# direct methods
.method constructor <init>([IIIZ)V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    if-eqz p4, :cond_0

    invoke-virtual {p1}, [I->clone()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, [I

    goto :goto_0

    :cond_0
    move-object p4, p1

    :goto_0
    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundSpriteBitmaps$Key;->pixels:[I

    .line 17
    iput p2, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundSpriteBitmaps$Key;->width:I

    .line 18
    iput p3, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundSpriteBitmaps$Key;->height:I

    .line 19
    invoke-static {p1}, Ljava/util/Arrays;->hashCode([I)I

    move-result p1

    mul-int/lit8 p1, p1, 0x1f

    add-int/2addr p1, p2

    mul-int/lit8 p1, p1, 0x1f

    add-int/2addr p1, p3

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundSpriteBitmaps$Key;->hash:I

    .line 20
    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 3

    .line 23
    instance-of v0, p1, Lcom/chimeragaming/pixelnavigator/ui/UnboundSpriteBitmaps$Key;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 24
    :cond_0
    check-cast p1, Lcom/chimeragaming/pixelnavigator/ui/UnboundSpriteBitmaps$Key;

    .line 25
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundSpriteBitmaps$Key;->width:I

    iget v2, p1, Lcom/chimeragaming/pixelnavigator/ui/UnboundSpriteBitmaps$Key;->width:I

    if-ne v0, v2, :cond_1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundSpriteBitmaps$Key;->height:I

    iget v2, p1, Lcom/chimeragaming/pixelnavigator/ui/UnboundSpriteBitmaps$Key;->height:I

    if-ne v0, v2, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundSpriteBitmaps$Key;->pixels:[I

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/ui/UnboundSpriteBitmaps$Key;->pixels:[I

    invoke-static {v0, p1}, Ljava/util/Arrays;->equals([I[I)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method public hashCode()I
    .locals 1

    .line 21
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundSpriteBitmaps$Key;->hash:I

    return v0
.end method
