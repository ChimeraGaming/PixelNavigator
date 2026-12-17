.class public final Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;
.super Landroid/view/View;
.source "DragonWarriorTrackingView.java"

# interfaces
.implements Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;,
        Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Drawing;,
        Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;
    }
.end annotation


# instance fields
.field volatile active:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;

.field bounds:Landroid/graphics/RectF;

.field brightness:I

.field current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;

.field detected:Z

.field dialog:Landroid/app/AlertDialog;

.field dialogCollected:Z

.field embedded:Z

.field following:Z

.field final gestures:Landroid/view/GestureDetector;

.field message:Ljava/lang/String;

.field final nativeClamp:Landroid/graphics/Paint;

.field nativeColors:Landroid/graphics/ColorFilter;

.field overview:Z

.field final paint:Landroid/graphics/Paint;

.field panX:F

.field panY:F

.field final pinch:Landroid/view/ScaleGestureDetector;

.field selectedChest:Ljava/lang/String;

.field selectedChestIndex:I

.field selectedPart:I

.field title:Landroid/graphics/Bitmap;

.field titleArt:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTitleArt;

.field zoom:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 36
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 17
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->paint:Landroid/graphics/Paint;

    .line 18
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->nativeClamp:Landroid/graphics/Paint;

    .line 26
    const/high16 v0, -0x80000000

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->brightness:I

    .line 27
    const/4 v0, 0x1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->selectedPart:I

    .line 28
    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->overview:Z

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->following:Z

    .line 29
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->zoom:F

    .line 30
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->bounds:Landroid/graphics/RectF;

    .line 31
    const-string v0, "Waiting for Dragon Warrior I & II"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->message:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->selectedChest:Ljava/lang/String;

    .line 33
    const/4 v0, -0x1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->selectedChestIndex:I

    .line 36
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->nativeClamp:Landroid/graphics/Paint;

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas;->brightnessClamp()Landroid/graphics/ColorFilter;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    const/4 v0, 0x7

    const/16 v1, 0x11

    const/4 v2, 0x2

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->setBackgroundColor(I)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 37
    new-instance v0, Landroid/view/ScaleGestureDetector;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$1;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;)V

    invoke-direct {v0, p1, v1}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    .line 44
    new-instance v0, Landroid/view/GestureDetector;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$2;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$2;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;)V

    invoke-direct {v0, p1, v1}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->gestures:Landroid/view/GestureDetector;

    .line 53
    return-void
.end method

.method static synthetic lambda$poll$7(Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Drawing;Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Drawing;)I
    .locals 0

    .line 90
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Drawing;->y:I

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Drawing;->y:I

    invoke-static {p0, p1}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0
.end method


# virtual methods
.method apply(Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;)V
    .locals 7

    .line 98
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->part:I

    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->part:I

    if-ne v0, v3, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas$MapImage;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas$MapImage;->key:Ljava/lang/String;

    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas$MapImage;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas$MapImage;->key:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    goto :goto_1

    :cond_1
    :goto_0
    move v0, v2

    .line 99
    :goto_1
    if-nez v0, :cond_3

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->x:I

    iget-object v4, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->x:I

    if-ne v3, v4, :cond_3

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->y:I

    iget-object v4, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->y:I

    if-eq v3, v4, :cond_2

    goto :goto_2

    :cond_2
    move v3, v1

    goto :goto_3

    :cond_3
    :goto_2
    move v3, v2

    .line 100
    :goto_3
    iget-object v4, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas$MapImage;

    iget-object v5, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;

    iget v5, v5, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->x:I

    iget-object v6, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;

    iget v6, v6, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->y:I

    invoke-virtual {v4, v5, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas$MapImage;->bounds(II)Landroid/graphics/RectF;

    move-result-object v4

    .line 101
    if-nez v0, :cond_5

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v4, v5}, Landroid/graphics/RectF;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_4

    goto :goto_4

    :cond_4
    move v5, v1

    goto :goto_5

    :cond_5
    :goto_4
    move v5, v2

    .line 102
    :goto_5
    if-nez v0, :cond_6

    if-eqz v5, :cond_8

    :cond_6
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->dismiss()V

    const-string v0, ""

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->selectedChest:Ljava/lang/String;

    iput-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->bounds:Landroid/graphics/RectF;

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->zoom:F

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->group:I

    if-eqz v0, :cond_7

    move v0, v2

    goto :goto_6

    :cond_7
    move v0, v1

    :goto_6
    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->overview:Z

    iput-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->following:Z

    .line 103
    :cond_8
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->brightness:I

    iget-object v4, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->brightness:I

    if-eq v0, v4, :cond_9

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->brightness:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->brightness:I

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->brightness:I

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas;->brightness(I)Landroid/graphics/ColorFilter;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->nativeColors:Landroid/graphics/ColorFilter;

    .line 104
    :cond_9
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->title:Landroid/graphics/Bitmap;

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->part:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->selectedPart:I

    iput-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->detected:Z

    const-string v0, "Live"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->message:Ljava/lang/String;

    .line 105
    if-nez v5, :cond_a

    if-eqz v3, :cond_b

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->following:Z

    if-eqz v0, :cond_b

    :cond_a
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->center()V

    .line 106
    :cond_b
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->dialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_11

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->terrain:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_10

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Terrain;

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Terrain;->index:I

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->selectedChestIndex:I

    if-ne v3, v4, :cond_c

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Terrain;->chest()Z

    move-result v3

    if-eqz v3, :cond_c

    .line 107
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Terrain;->closed()Z

    move-result p1

    xor-int/2addr p1, v2

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->dialogCollected:Z

    if-eq p1, v0, :cond_f

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->dialogCollected:Z

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->dialog:Landroid/app/AlertDialog;

    if-eqz p1, :cond_d

    const-string v1, "Collected"

    goto :goto_7

    :cond_d
    const-string v1, "Not collected"

    :goto_7
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setMessage(Ljava/lang/CharSequence;)V

    if-eqz p1, :cond_e

    const-string p1, "Treasure chest (collected)"

    goto :goto_8

    :cond_e
    const-string p1, "Treasure chest"

    :goto_8
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->selectedChest:Ljava/lang/String;

    .line 108
    :cond_f
    move v1, v2

    :cond_10
    if-nez v1, :cond_11

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->dismiss()V

    .line 109
    :cond_11
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->invalidate()V

    .line 110
    return-void
.end method

.method center()V
    .locals 4

    .line 112
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->scale()F

    move-result v0

    .line 113
    iget-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->overview:Z

    const/high16 v2, 0x40000000    # 2.0f

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->x:I

    int-to-float v3, v3

    :goto_0
    mul-float/2addr v3, v0

    sub-float/2addr v1, v3

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->panX:F

    .line 114
    iget-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->overview:Z

    if-eqz v1, :cond_2

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v2

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    goto :goto_1

    :cond_2
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v2

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->y:I

    int-to-float v2, v2

    :goto_1
    mul-float/2addr v2, v0

    sub-float/2addr v1, v2

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->panY:F

    .line 115
    return-void
.end method

.method dismiss()V
    .locals 1

    .line 151
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->dialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->dialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->dialog:Landroid/app/AlertDialog;

    :cond_0
    const/4 v0, -0x1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->selectedChestIndex:I

    return-void
.end method

.method dp(F)F
    .locals 1

    .line 152
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    return p1
.end method

.method draw(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FF)V
    .locals 6

    .line 118
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->scale()F

    move-result v0

    new-instance v1, Landroid/graphics/RectF;

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->panX:F

    mul-float v3, p3, v0

    add-float/2addr v2, v3

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->panY:F

    mul-float v4, p4, v0

    add-float/2addr v3, v4

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->panX:F

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    int-to-float v5, v5

    add-float/2addr p3, v5

    mul-float/2addr p3, v0

    add-float/2addr v4, p3

    iget p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->panY:F

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-float v5, v5

    add-float/2addr p4, v5

    mul-float/2addr p4, v0

    add-float/2addr p3, p4

    invoke-direct {v1, v2, v3, v4, p3}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->paint:Landroid/graphics/Paint;

    const/4 p4, 0x0

    invoke-virtual {p1, p2, p4, v1, p3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    return-void
.end method

.method public hasDetectedGame()Z
    .locals 1

    .line 156
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->detected:Z

    return v0
.end method

.method public hudTelemetry()Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;
    .locals 10

    .line 160
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Dragon Warrior "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->selectedPart:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    const-string v1, "I"

    goto :goto_0

    :cond_0
    const-string v1, "II"

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->selectedChest:Ljava/lang/String;

    .line 161
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;

    const/4 v3, 0x0

    if-eqz v2, :cond_4

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " - "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas$MapImage;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas$MapImage;->name:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 162
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->terrain:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move v4, v3

    move v5, v4

    :cond_1
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Terrain;

    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Terrain;->chest()Z

    move-result v7

    if-eqz v7, :cond_1

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->bounds:Landroid/graphics/RectF;

    iget v8, v6, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Terrain;->x:I

    mul-int/lit8 v8, v8, 0x10

    add-int/lit8 v8, v8, 0x8

    int-to-float v8, v8

    iget v9, v6, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Terrain;->y:I

    mul-int/lit8 v9, v9, 0x10

    add-int/lit8 v9, v9, 0x8

    int-to-float v9, v9

    invoke-virtual {v7, v8, v9}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v7

    if-eqz v7, :cond_1

    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Terrain;->closed()Z

    move-result v6

    if-eqz v6, :cond_1

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 163
    :cond_2
    if-lez v4, :cond_3

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Chests "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " / "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    move-object v6, v0

    move-object v7, v1

    goto :goto_2

    .line 165
    :cond_3
    move-object v6, v0

    move-object v7, v1

    goto :goto_2

    .line 161
    :cond_4
    move-object v6, v0

    move-object v7, v1

    .line 165
    :goto_2
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->message:Ljava/lang/String;

    new-array v8, v3, [Z

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v9

    move-object v4, v0

    invoke-direct/range {v4 .. v9}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[ZLjava/util/List;)V

    return-object v0
.end method

.method synthetic lambda$onAttachedToWindow$0$com-chimeragaming-pixelnavigator-games-dragonwarrior-DragonWarriorTrackingView(Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;)V
    .locals 0

    .line 60
    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->poll(Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;)V

    return-void
.end method

.method synthetic lambda$onAttachedToWindow$1$com-chimeragaming-pixelnavigator-games-dragonwarrior-DragonWarriorTrackingView(Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;)V
    .locals 1

    .line 61
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;

    if-ne v0, p1, :cond_0

    const-string p1, "Map package unavailable"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->message:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->invalidate()V

    :cond_0
    return-void
.end method

.method synthetic lambda$onAttachedToWindow$2$com-chimeragaming-pixelnavigator-games-dragonwarrior-DragonWarriorTrackingView(Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;)V
    .locals 10

    .line 58
    :try_start_0
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas;-><init>(Landroid/content/Context;)V

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;->atlas:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas;

    .line 59
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;

    const-string v1, "com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;->atlas:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas;->header:[B

    invoke-direct {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;-><init>(Ljava/lang/Object;[B)V

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;

    .line 60
    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$$ExternalSyntheticLambda1;

    invoke-direct {v4, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$$ExternalSyntheticLambda1;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;)V

    sget-object v9, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v5, 0x0

    const-wide/16 v7, 0x8

    invoke-interface/range {v3 .. v9}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleWithFixedDelay(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 61
    goto :goto_0

    :catch_0
    move-exception v0

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$$ExternalSyntheticLambda2;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->post(Ljava/lang/Runnable;)Z

    .line 62
    :goto_0
    return-void
.end method

.method synthetic lambda$poll$3$com-chimeragaming-pixelnavigator-games-dragonwarrior-DragonWarriorTrackingView(Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;Ljava/lang/String;)V
    .locals 1

    .line 68
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;

    if-eq v0, p1, :cond_0

    return-void

    :cond_0
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->message:Ljava/lang/String;

    .line 69
    const-string p1, "Different game"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->dismiss()V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->title:Landroid/graphics/Bitmap;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->detected:Z

    .line 70
    :cond_1
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->invalidate()V

    return-void
.end method

.method synthetic lambda$poll$4$com-chimeragaming-pixelnavigator-games-dragonwarrior-DragonWarriorTrackingView(Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;Landroid/graphics/Bitmap;ILcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;)V
    .locals 1

    .line 79
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;

    if-eq v0, p1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->dismiss()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->title:Landroid/graphics/Bitmap;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;->titleArt:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTitleArt;

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->titleArt:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTitleArt;

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->selectedPart:I

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->detected:Z

    iget p2, p4, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->selection:I

    if-ltz p2, :cond_1

    const-string p1, "Select a game"

    goto :goto_1

    :cond_1
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "Dragon Warrior "

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    if-ne p3, p1, :cond_2

    const-string p1, "I"

    goto :goto_0

    :cond_2
    const-string p1, "II"

    :goto_0
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_1
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->message:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->invalidate()V

    return-void
.end method

.method synthetic lambda$poll$5$com-chimeragaming-pixelnavigator-games-dragonwarrior-DragonWarriorTrackingView(Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;)V
    .locals 1

    .line 80
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;

    if-ne v0, p1, :cond_0

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->status:Ljava/lang/String;

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->message:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->invalidate()V

    :cond_0
    return-void
.end method

.method synthetic lambda$poll$6$com-chimeragaming-pixelnavigator-games-dragonwarrior-DragonWarriorTrackingView(Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;)V
    .locals 1

    .line 84
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;

    if-ne v0, p1, :cond_0

    const-string p1, "Entering area"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->message:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->invalidate()V

    :cond_0
    return-void
.end method

.method synthetic lambda$poll$8$com-chimeragaming-pixelnavigator-games-dragonwarrior-DragonWarriorTrackingView(Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;)V
    .locals 2

    .line 93
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;->posted:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;->pending:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;

    if-ne v1, p1, :cond_0

    if-eqz v0, :cond_0

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->apply(Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;)V

    .line 94
    :cond_0
    return-void
.end method

.method synthetic lambda$poll$9$com-chimeragaming-pixelnavigator-games-dragonwarrior-DragonWarriorTrackingView(Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;)V
    .locals 1

    .line 95
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;

    if-ne v0, p1, :cond_0

    const-string p1, "Map package unavailable"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->message:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->invalidate()V

    :cond_0
    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 3

    .line 55
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;

    .line 56
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$$ExternalSyntheticLambda0;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ScheduledExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 63
    return-void
.end method

.method public onCompanionSettingsChanged()V
    .locals 0

    .line 158
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->invalidate()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .line 155
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->dismiss()V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;->close()V

    :cond_0
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 16

    .line 120
    move-object/from16 v0, p0

    move-object/from16 v7, p1

    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v8, 0xff

    invoke-virtual {v1, v8}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v9, 0x0

    invoke-virtual {v1, v9}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v10, 0x0

    invoke-virtual {v1, v10}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 121
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->title:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->titleArt:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTitleArt;

    if-eqz v1, :cond_0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->titleArt:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTitleArt;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->getWidth()I

    move-result v3

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->getHeight()I

    move-result v4

    iget v5, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->selectedPart:I

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->title:Landroid/graphics/Bitmap;

    move-object/from16 v2, p1

    invoke-virtual/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTitleArt;->draw(Landroid/graphics/Canvas;IIILandroid/graphics/Bitmap;)V

    return-void

    .line 122
    :cond_0
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->title:Landroid/graphics/Bitmap;

    const/high16 v11, 0x40000000    # 2.0f

    if-eqz v1, :cond_1

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->title:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->title:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->title:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v1

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->title:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v1

    .line 123
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->title:Landroid/graphics/Bitmap;

    new-instance v4, Landroid/graphics/RectF;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->getWidth()I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v5, v2

    div-float/2addr v5, v11

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->getHeight()I

    move-result v6

    int-to-float v6, v6

    sub-float/2addr v6, v3

    div-float/2addr v6, v11

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->getWidth()I

    move-result v8

    int-to-float v8, v8

    add-float/2addr v8, v2

    div-float/2addr v8, v11

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v2, v3

    div-float/2addr v2, v11

    invoke-direct {v4, v5, v6, v8, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v10, v4, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    return-void

    .line 124
    :cond_1
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;

    if-nez v1, :cond_3

    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->embedded:Z

    if-nez v1, :cond_2

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->paint:Landroid/graphics/Paint;

    const v2, -0x333334

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v2, 0x41800000    # 16.0f

    invoke-virtual {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->dp(F)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->message:Ljava/lang/String;

    const/high16 v2, 0x41a00000    # 20.0f

    invoke-virtual {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->dp(F)F

    move-result v2

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v11

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_2
    return-void

    .line 125
    :cond_3
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->scale()F

    move-result v12

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 126
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->group:I

    if-eqz v1, :cond_4

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->panX:F

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->bounds:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    mul-float/2addr v2, v12

    add-float/2addr v1, v2

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->panY:F

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->bounds:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    mul-float/2addr v3, v12

    add-float/2addr v2, v3

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->panX:F

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->bounds:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->right:F

    mul-float/2addr v4, v12

    add-float/2addr v3, v4

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->panY:F

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->bounds:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->bottom:F

    mul-float/2addr v5, v12

    add-float/2addr v4, v5

    invoke-virtual {v7, v1, v2, v3, v4}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 127
    :cond_4
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->nativeColors:Landroid/graphics/ColorFilter;

    if-eqz v1, :cond_5

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->getWidth()I

    move-result v1

    int-to-float v4, v1

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->getHeight()I

    move-result v1

    int-to-float v5, v1

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->nativeClamp:Landroid/graphics/Paint;

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->saveLayer(FFFFLandroid/graphics/Paint;)I

    .line 128
    :cond_5
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->paint:Landroid/graphics/Paint;

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->nativeColors:Landroid/graphics/ColorFilter;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas$MapImage;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas$MapImage;->image:Landroid/graphics/Bitmap;

    const/4 v2, 0x0

    invoke-virtual {v0, v7, v1, v2, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->draw(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FF)V

    .line 129
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->terrain:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Terrain;

    iget v4, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Terrain;->tile:I

    and-int/lit8 v4, v4, 0xf

    mul-int/lit8 v4, v4, 0x10

    iget v5, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Terrain;->tile:I

    shr-int/lit8 v5, v5, 0x4

    mul-int/lit8 v5, v5, 0x10

    .line 130
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas$MapImage;

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas$MapImage;->sheet:Landroid/graphics/Bitmap;

    new-instance v13, Landroid/graphics/Rect;

    add-int/lit8 v14, v4, 0x10

    add-int/lit8 v15, v5, 0x10

    invoke-direct {v13, v4, v5, v14, v15}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v4, Landroid/graphics/RectF;

    iget v5, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->panX:F

    iget v14, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Terrain;->x:I

    mul-int/lit8 v14, v14, 0x10

    int-to-float v14, v14

    mul-float/2addr v14, v12

    add-float/2addr v5, v14

    iget v14, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->panY:F

    iget v15, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Terrain;->y:I

    mul-int/lit8 v15, v15, 0x10

    int-to-float v15, v15

    mul-float/2addr v15, v12

    add-float/2addr v14, v15

    iget v15, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->panX:F

    iget v9, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Terrain;->x:I

    add-int/2addr v9, v3

    mul-int/lit8 v9, v9, 0x10

    int-to-float v9, v9

    mul-float/2addr v9, v12

    add-float/2addr v15, v9

    iget v9, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->panY:F

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Terrain;->y:I

    add-int/2addr v2, v3

    mul-int/lit8 v2, v2, 0x10

    int-to-float v2, v2

    mul-float/2addr v2, v12

    add-float/2addr v9, v2

    invoke-direct {v4, v5, v14, v15, v9}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v6, v13, v4, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    const/4 v9, 0x0

    goto :goto_0

    .line 131
    :cond_6
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v10}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    long-to-double v1, v1

    const-wide v4, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v1, v4

    const-wide v4, 0x407c200000000000L    # 450.0

    div-double/2addr v1, v4

    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    const-wide/high16 v4, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v1, v4

    add-double/2addr v1, v4

    double-to-float v1, v1

    .line 132
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v4, 0x3fc00000    # 1.5f

    invoke-virtual {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->dp(F)F

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v4, 0xd2

    const/16 v5, 0x46

    invoke-static {v8, v4, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v4, 0x42c80000    # 100.0f

    mul-float v5, v1, v4

    add-float/2addr v5, v4

    float-to-int v4, v5

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 133
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->terrain:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v9, 0x0

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_8

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Terrain;

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Terrain;->closed()Z

    move-result v5

    if-eqz v5, :cond_7

    .line 134
    iget v5, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->panX:F

    iget v6, v4, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Terrain;->x:I

    mul-int/lit8 v6, v6, 0x10

    add-int/lit8 v6, v6, 0x8

    int-to-float v6, v6

    mul-float/2addr v6, v12

    add-float/2addr v5, v6

    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->panY:F

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Terrain;->y:I

    mul-int/lit8 v4, v4, 0x10

    add-int/lit8 v4, v4, 0x8

    int-to-float v4, v4

    mul-float/2addr v4, v12

    add-float/2addr v6, v4

    const/high16 v4, 0x40e00000    # 7.0f

    mul-float v9, v1, v11

    add-float/2addr v9, v4

    invoke-virtual {v0, v9}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->dp(F)F

    move-result v4

    const/high16 v9, 0x41100000    # 9.0f

    mul-float/2addr v9, v12

    invoke-static {v4, v9}, Ljava/lang/Math;->max(FF)F

    move-result v4

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v5, v6, v4, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    move v9, v3

    .line 133
    :cond_7
    goto :goto_1

    .line 135
    :cond_8
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v8}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 136
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->paint:Landroid/graphics/Paint;

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->nativeColors:Landroid/graphics/ColorFilter;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;->actors:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_9

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Drawing;

    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Drawing;->image:Landroid/graphics/Bitmap;

    iget v4, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Drawing;->x:I

    int-to-float v4, v4

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Drawing;->y:I

    int-to-float v2, v2

    invoke-virtual {v0, v7, v3, v4, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->draw(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FF)V

    goto :goto_2

    .line 137
    :cond_9
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v10}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->nativeColors:Landroid/graphics/ColorFilter;

    if-eqz v1, :cond_a

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    :cond_a
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    if-eqz v9, :cond_b

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->isShown()Z

    move-result v1

    if-eqz v1, :cond_b

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->postInvalidateOnAnimation()V

    .line 138
    :cond_b
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 117
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->following:Z

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->center()V

    :cond_0
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 153
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->gestures:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->performClick()Z

    :cond_0
    return v0
.end method

.method public performClick()Z
    .locals 1

    .line 154
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    const/4 v0, 0x1

    return v0
.end method

.method poll(Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;)V
    .locals 10

    .line 65
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;

    if-ne v0, p1, :cond_e

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->isShown()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_6

    .line 66
    :cond_0
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->readNative()Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;

    move-result-object v6

    .line 67
    if-nez v6, :cond_1

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->status:Ljava/lang/String;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$$ExternalSyntheticLambda3;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->post(Ljava/lang/Runnable;)Z

    .line 70
    return-void

    .line 72
    :cond_1
    :try_start_0
    iget-boolean v0, v6, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->field:Z

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_7

    .line 73
    iget v0, v6, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->selection:I

    if-ltz v0, :cond_2

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->selection:I

    add-int/2addr v0, v2

    goto :goto_0

    :cond_2
    iget v0, v6, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->part:I

    :goto_0
    move v5, v0

    .line 74
    iget v0, v6, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->mode:I

    if-nez v0, :cond_6

    .line 75
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;->titleArt:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTitleArt;

    if-nez v0, :cond_3

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTitleArt;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTitleArt;-><init>(Landroid/content/Context;)V

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;->titleArt:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTitleArt;

    .line 76
    :cond_3
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;->titles:[Landroid/graphics/Bitmap;

    add-int/lit8 v2, v5, -0x1

    aget-object v0, v0, v2

    if-nez v0, :cond_5

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "games/dragon_warrior_i_ii/menu/select-"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ".png"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetOpener;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 77
    :try_start_1
    new-instance v3, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v3}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    iput-boolean v1, v3, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;->titles:[Landroid/graphics/Bitmap;

    const/4 v4, 0x0

    invoke-static {v0, v4, v3}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v3

    aput-object v3, v1, v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 78
    if-eqz v0, :cond_5

    :try_start_2
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_2

    .line 76
    :catchall_0
    move-exception v1

    if-eqz v0, :cond_4

    :try_start_3
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4
    :goto_1
    throw v1

    .line 79
    :cond_5
    :goto_2
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;->titles:[Landroid/graphics/Bitmap;

    aget-object v4, v0, v2

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$$ExternalSyntheticLambda4;

    move-object v1, v0

    move-object v2, p0

    move-object v3, p1

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$$ExternalSyntheticLambda4;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;Landroid/graphics/Bitmap;ILcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->post(Ljava/lang/Runnable;)Z

    goto :goto_3

    .line 80
    :cond_6
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$$ExternalSyntheticLambda5;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->post(Ljava/lang/Runnable;)Z

    :goto_3
    nop

    .line 81
    return-void

    .line 83
    :cond_7
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;->atlas:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas;

    invoke-virtual {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas;->map(Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;)Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas$MapImage;

    move-result-object v0

    .line 84
    if-nez v0, :cond_8

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$$ExternalSyntheticLambda6;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 85
    :cond_8
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 86
    iget-object v4, v6, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->actors:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_9
    :goto_4
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_c

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Actor;

    .line 87
    iget v7, v5, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Actor;->x:I

    if-ltz v7, :cond_9

    iget v7, v5, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Actor;->y:I

    if-ltz v7, :cond_9

    iget v7, v5, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Actor;->x:I

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas$MapImage;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    add-int/lit8 v8, v8, 0x10

    if-gt v7, v8, :cond_9

    iget v7, v5, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Actor;->y:I

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas$MapImage;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    add-int/lit8 v8, v8, 0x10

    if-le v7, v8, :cond_a

    goto :goto_4

    .line 88
    :cond_a
    iget-object v7, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;->atlas:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas;

    invoke-virtual {v7, v6, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas;->actor(Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Actor;)Landroid/graphics/Bitmap;

    move-result-object v7

    if-eqz v7, :cond_b

    new-instance v8, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Drawing;

    iget v9, v5, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Actor;->x:I

    add-int/lit8 v9, v9, -0x8

    iget v5, v5, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Actor;->y:I

    add-int/lit8 v5, v5, -0x8

    invoke-direct {v8, v9, v5, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Drawing;-><init>(IILandroid/graphics/Bitmap;)V

    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 89
    :cond_b
    goto :goto_4

    .line 90
    :cond_c
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$$ExternalSyntheticLambda7;

    invoke-direct {v4}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$$ExternalSyntheticLambda7;-><init>()V

    invoke-static {v3, v4}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 91
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;

    invoke-direct {v4, v6, v0, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas$MapImage;Ljava/util/List;)V

    iput-object v4, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;->pending:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;

    .line 92
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;->posted:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_d

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$$ExternalSyntheticLambda8;

    invoke-direct {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$$ExternalSyntheticLambda8;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->post(Ljava/lang/Runnable;)Z
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 95
    :cond_d
    goto :goto_5

    :catch_0
    move-exception v0

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$$ExternalSyntheticLambda9;

    invoke-direct {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$$ExternalSyntheticLambda9;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->post(Ljava/lang/Runnable;)Z

    .line 96
    :goto_5
    return-void

    .line 65
    :cond_e
    :goto_6
    return-void
.end method

.method scale()F
    .locals 4

    .line 116
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;

    if-nez v0, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_2

    :cond_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->overview:Z

    const/high16 v2, 0x41800000    # 16.0f

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    goto :goto_0

    :cond_1
    const/high16 v1, 0x43f00000    # 480.0f

    :goto_0
    div-float/2addr v0, v1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    iget-boolean v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->overview:Z

    if-eqz v3, :cond_2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    goto :goto_1

    :cond_2
    const/high16 v2, 0x43a00000    # 320.0f

    :goto_1
    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->zoom:F

    mul-float/2addr v0, v1

    :goto_2
    return v0
.end method

.method select(FFZ)V
    .locals 9

    .line 140
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->scale()F

    move-result v0

    const/high16 v1, 0x41c00000    # 24.0f

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->dp(F)F

    move-result v2

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->dp(F)F

    move-result v1

    mul-float/2addr v2, v1

    .line 141
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->terrain:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v3, 0x0

    move-object v4, v3

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Terrain;

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Terrain;->chest()Z

    move-result v6

    if-eqz v6, :cond_2

    .line 142
    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->bounds:Landroid/graphics/RectF;

    iget v7, v5, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Terrain;->x:I

    mul-int/lit8 v7, v7, 0x10

    add-int/lit8 v7, v7, 0x8

    int-to-float v7, v7

    iget v8, v5, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Terrain;->y:I

    mul-int/lit8 v8, v8, 0x10

    add-int/lit8 v8, v8, 0x8

    int-to-float v8, v8

    invoke-virtual {v6, v7, v8}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v6

    if-nez v6, :cond_1

    goto :goto_0

    .line 143
    :cond_1
    iget v6, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->panX:F

    sub-float v6, p1, v6

    iget v7, v5, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Terrain;->x:I

    mul-int/lit8 v7, v7, 0x10

    add-int/lit8 v7, v7, 0x8

    int-to-float v7, v7

    mul-float/2addr v7, v0

    sub-float/2addr v6, v7

    iget v7, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->panY:F

    sub-float v7, p2, v7

    iget v8, v5, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Terrain;->y:I

    mul-int/lit8 v8, v8, 0x10

    add-int/lit8 v8, v8, 0x8

    int-to-float v8, v8

    mul-float/2addr v8, v0

    sub-float/2addr v7, v8

    .line 144
    mul-float/2addr v6, v6

    mul-float/2addr v7, v7

    add-float/2addr v6, v7

    cmpg-float v7, v6, v2

    if-gez v7, :cond_2

    move-object v4, v5

    move v2, v6

    .line 141
    :cond_2
    goto :goto_0

    .line 146
    :cond_3
    const-string p1, "Treasure chest"

    if-nez v4, :cond_4

    const-string p2, ""

    goto :goto_1

    :cond_4
    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Terrain;->closed()Z

    move-result p2

    if-eqz p2, :cond_5

    move-object p2, p1

    goto :goto_1

    :cond_5
    const-string p2, "Treasure chest (collected)"

    :goto_1
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->selectedChest:Ljava/lang/String;

    .line 147
    if-eqz p3, :cond_7

    if-eqz v4, :cond_7

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->dismiss()V

    iget p2, v4, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Terrain;->index:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->selectedChestIndex:I

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Terrain;->closed()Z

    move-result p2

    xor-int/lit8 p2, p2, 0x1

    iput-boolean p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->dialogCollected:Z

    .line 148
    new-instance p2, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-direct {p2, p3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {p2, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    iget-boolean p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->dialogCollected:Z

    if-eqz p2, :cond_6

    const-string p2, "Collected"

    goto :goto_2

    :cond_6
    const-string p2, "Not collected"

    :goto_2
    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string p2, "Close"

    invoke-virtual {p1, p2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->dialog:Landroid/app/AlertDialog;

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->dialog:Landroid/app/AlertDialog;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/PopupTheme;->show(Landroid/app/Dialog;)V

    .line 149
    :cond_7
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->invalidate()V

    .line 150
    return-void
.end method

.method public setHudEmbedded(Z)V
    .locals 0

    .line 157
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->embedded:Z

    return-void
.end method
