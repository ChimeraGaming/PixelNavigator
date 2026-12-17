.class public final Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;
.super Ljava/lang/Object;
.source "FinalFantasyVState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Actor"
.end annotation


# instance fields
.field public final affine:Z

.field public final attr0:I

.field public final attr1:I

.field public final attr2:I

.field public final bpp8:Z

.field public final direction:I

.field public final doubleSize:Z

.field public final drawBucket:I

.field public final drawOffsetX:I

.field public final drawOffsetY:I

.field public final flipX:Z

.field public final flipY:Z

.field public final height:I

.field public final hidden:Z

.field public final index:I

.field public final mosaic:Z

.field public final objectWindow:Z

.field public final paletteBank:I

.field public final player:Z

.field public final priority:I

.field public final screenHeight:I

.field public final screenWidth:I

.field public final screenX:I

.field public final screenY:I

.field public final semiTransparent:Z

.field public final tile:I

.field public final width:I

.field public final worldX:F

.field public final worldY:F


# direct methods
.method private constructor <init>(FFI)V
    .locals 2

    .line 221
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 218
    const/4 v0, 0x0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->drawOffsetX:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->drawOffsetY:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->drawBucket:I

    .line 219
    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->hidden:Z

    .line 222
    const/4 v1, -0x1

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->index:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->priority:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->paletteBank:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->tile:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->screenHeight:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->screenWidth:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->height:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->width:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->screenY:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->screenX:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->attr2:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->attr1:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->attr0:I

    .line 223
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->worldX:F

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->worldY:F

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->direction:I

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->player:Z

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->objectWindow:Z

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->mosaic:Z

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->semiTransparent:Z

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->flipY:Z

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->flipX:Z

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->bpp8:Z

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->doubleSize:Z

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->affine:Z

    .line 224
    return-void
.end method

.method synthetic constructor <init>(FFILcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$1;)V
    .locals 0

    .line 216
    invoke-direct {p0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;-><init>(FFI)V

    return-void
.end method

.method constructor <init>(IIIIIIIIII)V
    .locals 2

    .line 225
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 218
    const/4 v0, 0x0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->drawOffsetX:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->drawOffsetY:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->drawBucket:I

    .line 219
    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->hidden:Z

    .line 226
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->index:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->attr0:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->attr1:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->attr2:I

    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->screenX:I

    iput p6, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->screenY:I

    iput p7, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->width:I

    iput p8, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->height:I

    .line 227
    and-int/lit16 p1, p2, 0x100

    const/4 v1, 0x1

    if-eqz p1, :cond_0

    move p1, v1

    goto :goto_0

    :cond_0
    move p1, v0

    :goto_0
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->affine:Z

    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->affine:Z

    if-eqz p1, :cond_1

    and-int/lit16 p1, p2, 0x200

    if-eqz p1, :cond_1

    move p1, v1

    goto :goto_1

    :cond_1
    move p1, v0

    :goto_1
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->doubleSize:Z

    and-int/lit16 p1, p2, 0x2000

    if-eqz p1, :cond_2

    move p1, v1

    goto :goto_2

    :cond_2
    move p1, v0

    :goto_2
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->bpp8:Z

    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->affine:Z

    if-nez p1, :cond_3

    and-int/lit16 p1, p3, 0x1000

    if-eqz p1, :cond_3

    move p1, v1

    goto :goto_3

    :cond_3
    move p1, v0

    :goto_3
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->flipX:Z

    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->affine:Z

    if-nez p1, :cond_4

    and-int/lit16 p1, p3, 0x2000

    if-eqz p1, :cond_4

    move p1, v1

    goto :goto_4

    :cond_4
    move p1, v0

    :goto_4
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->flipY:Z

    .line 228
    ushr-int/lit8 p1, p2, 0xa

    and-int/lit8 p1, p1, 0x3

    if-ne p1, v1, :cond_5

    move p3, v1

    goto :goto_5

    :cond_5
    move p3, v0

    :goto_5
    iput-boolean p3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->semiTransparent:Z

    const/4 p3, 0x2

    if-ne p1, p3, :cond_6

    move p1, v1

    goto :goto_6

    :cond_6
    move p1, v0

    :goto_6
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->objectWindow:Z

    and-int/lit16 p1, p2, 0x1000

    if-eqz p1, :cond_7

    goto :goto_7

    :cond_7
    move v1, v0

    :goto_7
    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->mosaic:Z

    and-int/lit16 p1, p4, 0x3ff

    iget-boolean p2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->bpp8:Z

    if-eqz p2, :cond_8

    const/16 p2, 0x3fe

    goto :goto_8

    :cond_8
    const/16 p2, 0x3ff

    :goto_8
    and-int/2addr p1, p2

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->tile:I

    ushr-int/lit8 p1, p4, 0xc

    and-int/lit8 p1, p1, 0xf

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->paletteBank:I

    ushr-int/lit8 p1, p4, 0xa

    and-int/lit8 p1, p1, 0x3

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->priority:I

    .line 229
    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->doubleSize:Z

    if-eqz p1, :cond_9

    mul-int/lit8 p7, p7, 0x2

    :cond_9
    iput p7, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->screenWidth:I

    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->doubleSize:Z

    if-eqz p1, :cond_a

    mul-int/lit8 p8, p8, 0x2

    :cond_a
    iput p8, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->screenHeight:I

    add-int/2addr p9, p5

    int-to-float p1, p9

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->worldX:F

    add-int/2addr p10, p6

    int-to-float p1, p10

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->worldY:F

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->direction:I

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->player:Z

    .line 230
    return-void
.end method
