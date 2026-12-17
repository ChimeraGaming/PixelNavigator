.class final Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$Badge;
.super Landroid/view/View;
.source "RetroAchievementsLink.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Badge"
.end annotation


# static fields
.field private static artwork:Landroid/graphics/Bitmap;


# instance fields
.field compact:Z

.field private final paint:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 5

    .line 172
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 171
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$Badge;->paint:Landroid/graphics/Paint;

    .line 172
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$Badge;->artwork:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v1, 0x0

    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$Badge;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "drawable"

    invoke-virtual {p1}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "retroachievements_status"

    invoke-virtual {v1, v4, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$Badge;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-static {v2, v1, v0}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$Badge;->artwork:Landroid/graphics/Bitmap;

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RetroAchievements: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->access$000(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$Badge;->setContentDescription(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 9

    .line 173
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$Badge;->artwork:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    return-void

    .line 174
    :cond_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$Badge;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->access$100(Landroid/content/Context;)Z

    move-result v0

    const/16 v1, 0x32f

    const/16 v2, 0xaf

    if-eqz v0, :cond_1

    new-instance v0, Landroid/graphics/Rect;

    const/16 v3, 0x1e

    const/16 v4, 0x33a

    invoke-direct {v0, v3, v2, v4, v1}, Landroid/graphics/Rect;-><init>(IIII)V

    goto :goto_0

    :cond_1
    new-instance v0, Landroid/graphics/Rect;

    const/16 v3, 0x379

    const/16 v4, 0x68a

    invoke-direct {v0, v3, v2, v4, v1}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 175
    :goto_0
    iget-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$Badge;->compact:Z

    const/4 v2, 0x6

    if-eqz v1, :cond_2

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$Badge;->getHeight()I

    move-result v1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$Badge;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->access$200(Landroid/content/Context;I)I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$Badge;->getContext()Landroid/content/Context;

    move-result-object v2

    const/16 v3, 0x11

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->access$200(Landroid/content/Context;I)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    goto :goto_1

    :cond_2
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$Badge;->getHeight()I

    move-result v1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$Badge;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->access$200(Landroid/content/Context;I)I

    move-result v2

    sub-int/2addr v1, v2

    :goto_1
    int-to-float v1, v1

    .line 176
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$Badge;->getWidth()I

    move-result v2

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$Badge;->getContext()Landroid/content/Context;

    move-result-object v3

    const/4 v4, 0x4

    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->access$200(Landroid/content/Context;I)I

    move-result v3

    sub-int/2addr v2, v3

    int-to-float v2, v2

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v1, v3

    invoke-static {v2, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 177
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v1

    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$Badge;->artwork:Landroid/graphics/Bitmap;

    new-instance v4, Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$Badge;->getWidth()I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v5, v2

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$Badge;->getHeight()I

    move-result v7

    int-to-float v7, v7

    sub-float/2addr v7, v3

    div-float/2addr v7, v6

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$Badge;->getWidth()I

    move-result v8

    int-to-float v8, v8

    add-float/2addr v8, v2

    div-float/2addr v8, v6

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$Badge;->getHeight()I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v2, v3

    div-float/2addr v2, v6

    invoke-direct {v4, v5, v7, v8, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$Badge;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v4, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    return-void
.end method
