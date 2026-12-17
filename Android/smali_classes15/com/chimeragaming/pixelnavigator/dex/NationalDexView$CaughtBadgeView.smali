.class final Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$CaughtBadgeView;
.super Landroid/view/View;
.source "NationalDexView.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "CaughtBadgeView"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0002\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0010\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u0011H\u0014R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R$\u0010\n\u001a\u00020\t2\u0006\u0010\u0008\u001a\u00020\t@FX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\n\u0010\u000b\"\u0004\u0008\u000c\u0010\r\u00a8\u0006\u0012"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$CaughtBadgeView;",
        "Landroid/view/View;",
        "context",
        "Landroid/content/Context;",
        "<init>",
        "(Landroid/content/Context;)V",
        "paint",
        "Landroid/graphics/Paint;",
        "value",
        "",
        "isCaught",
        "()Z",
        "setCaught",
        "(Z)V",
        "onDraw",
        "",
        "canvas",
        "Landroid/graphics/Canvas;",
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
.field private isCaught:Z

.field private final paint:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 408
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 409
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$CaughtBadgeView;->paint:Landroid/graphics/Paint;

    .line 408
    return-void
.end method


# virtual methods
.method public final isCaught()Z
    .locals 1

    .line 410
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$CaughtBadgeView;->isCaught:Z

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 14
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    const-string v0, "canvas"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 417
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$CaughtBadgeView;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$CaughtBadgeView;->getHeight()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v0, v0

    const v1, 0x3ef5c28f    # 0.48f

    mul-float/2addr v0, v1

    .line 418
    .local v0, "radius":F
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$CaughtBadgeView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    .line 419
    .local v1, "cx":F
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$CaughtBadgeView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v2

    .line 420
    .local v3, "cy":F
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$CaughtBadgeView;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 421
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$CaughtBadgeView;->paint:Landroid/graphics/Paint;

    const v4, 0x3df5c28f    # 0.12f

    mul-float/2addr v4, v0

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 422
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$CaughtBadgeView;->paint:Landroid/graphics/Paint;

    const/16 v4, 0xb3

    const/16 v5, 0xb8

    const/16 v6, 0xb0

    invoke-static {v6, v4, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 423
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$CaughtBadgeView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v3, v0, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 424
    iget-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$CaughtBadgeView;->isCaught:Z

    if-nez v2, :cond_0

    return-void

    .line 425
    :cond_0
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$CaughtBadgeView;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 426
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$CaughtBadgeView;->paint:Landroid/graphics/Paint;

    const/16 v4, 0x32

    const/16 v5, 0x27

    const/16 v6, 0xdc

    invoke-static {v6, v4, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 427
    sub-float v6, v1, v0

    sub-float v7, v3, v0

    add-float v8, v1, v0

    add-float v9, v3, v0

    const/4 v12, 0x1

    iget-object v13, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$CaughtBadgeView;->paint:Landroid/graphics/Paint;

    const/high16 v10, 0x43340000    # 180.0f

    const/high16 v11, 0x43340000    # 180.0f

    move-object v5, p1

    invoke-virtual/range {v5 .. v13}, Landroid/graphics/Canvas;->drawArc(FFFFFFZLandroid/graphics/Paint;)V

    .line 428
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$CaughtBadgeView;->paint:Landroid/graphics/Paint;

    const/16 v4, 0xed

    const/16 v5, 0xef

    const/16 v6, 0xeb

    invoke-static {v6, v4, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 429
    sub-float v6, v1, v0

    sub-float v7, v3, v0

    add-float v8, v1, v0

    add-float v9, v3, v0

    iget-object v13, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$CaughtBadgeView;->paint:Landroid/graphics/Paint;

    const/4 v10, 0x0

    move-object v5, p1

    invoke-virtual/range {v5 .. v13}, Landroid/graphics/Canvas;->drawArc(FFFFFFZLandroid/graphics/Paint;)V

    .line 430
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$CaughtBadgeView;->paint:Landroid/graphics/Paint;

    const/16 v4, 0x1b

    const/16 v5, 0x1e

    const/16 v6, 0x19

    invoke-static {v6, v4, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 431
    sub-float v6, v1, v0

    const v2, 0x3dcccccd    # 0.1f

    mul-float v4, v0, v2

    sub-float v7, v3, v4

    add-float v8, v1, v0

    mul-float/2addr v2, v0

    add-float v9, v3, v2

    iget-object v10, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$CaughtBadgeView;->paint:Landroid/graphics/Paint;

    move-object v5, p1

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 432
    const v2, 0x3ea3d70a    # 0.32f

    mul-float/2addr v2, v0

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$CaughtBadgeView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v3, v2, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 433
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$CaughtBadgeView;->paint:Landroid/graphics/Paint;

    const/4 v4, -0x1

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 434
    const v2, 0x3e2e147b    # 0.17f

    mul-float/2addr v2, v0

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$CaughtBadgeView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v3, v2, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 435
    return-void
.end method

.method public final setCaught(Z)V
    .locals 0
    .param p1, "value"    # Z

    .line 412
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$CaughtBadgeView;->isCaught:Z

    .line 413
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$CaughtBadgeView;->invalidate()V

    .line 414
    return-void
.end method
