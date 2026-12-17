.class public final Lcom/chimeragaming/pixelnavigator/ui/RetroArchLinkProgressView;
.super Landroid/view/View;
.source "RetroArchLinkProgressView.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nRetroArchLinkProgressView.kt\nKotlin\n*S Kotlin\n*F\n+ 1 RetroArchLinkProgressView.kt\ncom/chimeragaming/pixelnavigator/ui/RetroArchLinkProgressView\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,70:1\n1#2:71\n1863#3,2:72\n*S KotlinDebug\n*F\n+ 1 RetroArchLinkProgressView.kt\ncom/chimeragaming/pixelnavigator/ui/RetroArchLinkProgressView\n*L\n39#1:72,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000J\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0006\n\u0002\u0010 \n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0014\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0000\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0010\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u001a\u001a\u00020\u001bH\u0014J\u0010\u0010\u001c\u001a\u00020\u001d2\u0006\u0010\u0006\u001a\u00020\u001dH\u0002R$\u0010\u0008\u001a\u00020\u00072\u0006\u0010\u0006\u001a\u00020\u0007@FX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\t\u0010\n\"\u0004\u0008\u000b\u0010\u000cR\u0014\u0010\r\u001a\u0008\u0012\u0004\u0012\u00020\u000f0\u000eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0011X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0013X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u0013X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u0013X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0017X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001e"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/ui/RetroArchLinkProgressView;",
        "Landroid/view/View;",
        "context",
        "Landroid/content/Context;",
        "<init>",
        "(Landroid/content/Context;)V",
        "value",
        "",
        "activeStep",
        "getActiveStep",
        "()I",
        "setActiveStep",
        "(I)V",
        "labels",
        "",
        "",
        "weights",
        "",
        "fill",
        "Landroid/graphics/Paint;",
        "stroke",
        "text",
        "path",
        "Landroid/graphics/Path;",
        "onDraw",
        "",
        "canvas",
        "Landroid/graphics/Canvas;",
        "dp",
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
.field private activeStep:I

.field private final fill:Landroid/graphics/Paint;

.field private final labels:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final path:Landroid/graphics/Path;

.field private final stroke:Landroid/graphics/Paint;

.field private final text:Landroid/graphics/Paint;

.field private final weights:[F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 7
    .param p1, "context"    # Landroid/content/Context;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 12
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 19
    const/4 v0, 0x3

    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "RetroArch Version"

    aput-object v3, v1, v2

    const-string v2, "Enable Net Commands"

    const/4 v3, 0x1

    aput-object v2, v1, v3

    const/4 v2, 0x2

    const-string v4, "Verify"

    aput-object v4, v1, v2

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchLinkProgressView;->labels:Ljava/util/List;

    .line 20
    new-array v0, v0, [F

    fill-array-data v0, :array_0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchLinkProgressView;->weights:[F

    .line 21
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v3}, Landroid/graphics/Paint;-><init>(I)V

    .line 71
    move-object v1, v0

    .local v1, "$this$fill_u24lambda_u240":Landroid/graphics/Paint;
    const/4 v2, 0x0

    .line 21
    .local v2, "$i$a$-apply-RetroArchLinkProgressView$fill$1":I
    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .end local v1    # "$this$fill_u24lambda_u240":Landroid/graphics/Paint;
    .end local v2    # "$i$a$-apply-RetroArchLinkProgressView$fill$1":I
    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchLinkProgressView;->fill:Landroid/graphics/Paint;

    .line 22
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v3}, Landroid/graphics/Paint;-><init>(I)V

    move-object v1, v0

    .local v1, "$this$stroke_u24lambda_u241":Landroid/graphics/Paint;
    const/4 v2, 0x0

    .line 23
    .local v2, "$i$a$-apply-RetroArchLinkProgressView$stroke$1":I
    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 24
    const/high16 v4, 0x40000000    # 2.0f

    invoke-direct {p0, v4}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchLinkProgressView;->dp(F)F

    move-result v4

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 25
    const/16 v4, 0x54

    const/16 v5, 0x5c

    const/16 v6, 0x4c

    invoke-static {v6, v4, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 26
    nop

    .line 22
    .end local v1    # "$this$stroke_u24lambda_u241":Landroid/graphics/Paint;
    .end local v2    # "$i$a$-apply-RetroArchLinkProgressView$stroke$1":I
    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchLinkProgressView;->stroke:Landroid/graphics/Paint;

    .line 27
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v3}, Landroid/graphics/Paint;-><init>(I)V

    move-object v1, v0

    .local v1, "$this$text_u24lambda_u242":Landroid/graphics/Paint;
    const/4 v2, 0x0

    .line 28
    .local v2, "$i$a$-apply-RetroArchLinkProgressView$text$1":I
    const/4 v3, -0x1

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 29
    sget-object v3, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 30
    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 31
    const/high16 v3, 0x41400000    # 12.0f

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchLinkProgressView;->dp(F)F

    move-result v3

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 32
    nop

    .line 27
    .end local v1    # "$this$text_u24lambda_u242":Landroid/graphics/Paint;
    .end local v2    # "$i$a$-apply-RetroArchLinkProgressView$text$1":I
    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchLinkProgressView;->text:Landroid/graphics/Paint;

    .line 33
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchLinkProgressView;->path:Landroid/graphics/Path;

    .line 12
    return-void

    nop

    :array_0
    .array-data 4
        0x3e947ae1    # 0.29f
        0x3ef5c28f    # 0.48f
        0x3e6b851f    # 0.23f
    .end array-data
.end method

.method private final dp(F)F
    .locals 1
    .param p1, "value"    # F

    .line 68
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchLinkProgressView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, p1

    return v0
.end method


# virtual methods
.method public final getActiveStep()I
    .locals 1

    .line 13
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchLinkProgressView;->activeStep:I

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 16
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "canvas"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 36
    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 37
    const/high16 v2, 0x41900000    # 18.0f

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchLinkProgressView;->dp(F)F

    move-result v2

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchLinkProgressView;->getWidth()I

    move-result v3

    int-to-float v3, v3

    const v4, 0x3ccccccd    # 0.025f

    mul-float/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 38
    .local v2, "arrow":F
    const/4 v3, 0x0

    .line 39
    .local v3, "left":F
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchLinkProgressView;->labels:Ljava/util/List;

    check-cast v4, Ljava/util/Collection;

    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->getIndices(Ljava/util/Collection;)Lkotlin/ranges/IntRange;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    .local v4, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 72
    .local v5, "$i$f$forEach":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_9

    move-object v7, v6

    check-cast v7, Lkotlin/collections/IntIterator;

    invoke-virtual {v7}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v7

    .local v7, "element$iv":I
    move v8, v7

    .local v8, "index":I
    const/4 v9, 0x0

    .line 40
    .local v9, "$i$a$-forEach-RetroArchLinkProgressView$onDraw$1":I
    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchLinkProgressView;->labels:Ljava/util/List;

    invoke-static {v10}, Lkotlin/collections/CollectionsKt;->getLastIndex(Ljava/util/List;)I

    move-result v10

    if-ne v8, v10, :cond_0

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchLinkProgressView;->getWidth()I

    move-result v10

    int-to-float v10, v10

    sub-float/2addr v10, v3

    goto :goto_1

    :cond_0
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchLinkProgressView;->getWidth()I

    move-result v10

    int-to-float v10, v10

    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchLinkProgressView;->weights:[F

    aget v11, v11, v8

    mul-float/2addr v10, v11

    .line 41
    .local v10, "segmentWidth":F
    :goto_1
    add-float v11, v3, v10

    .line 42
    .local v11, "right":F
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchLinkProgressView;->path:Landroid/graphics/Path;

    invoke-virtual {v12}, Landroid/graphics/Path;->reset()V

    .line 43
    const/4 v12, 0x0

    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchLinkProgressView;->path:Landroid/graphics/Path;

    if-nez v8, :cond_1

    invoke-virtual {v13, v3, v12}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_2

    :cond_1
    add-float v14, v3, v2

    invoke-virtual {v13, v14, v12}, Landroid/graphics/Path;->moveTo(FF)V

    .line 44
    :goto_2
    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchLinkProgressView;->path:Landroid/graphics/Path;

    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchLinkProgressView;->labels:Ljava/util/List;

    invoke-static {v14}, Lkotlin/collections/CollectionsKt;->getLastIndex(Ljava/util/List;)I

    move-result v14

    if-ne v8, v14, :cond_2

    move v14, v12

    goto :goto_3

    :cond_2
    move v14, v2

    :goto_3
    sub-float v14, v11, v14

    invoke-virtual {v13, v14, v12}, Landroid/graphics/Path;->lineTo(FF)V

    .line 45
    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchLinkProgressView;->labels:Ljava/util/List;

    invoke-static {v13}, Lkotlin/collections/CollectionsKt;->getLastIndex(Ljava/util/List;)I

    move-result v13

    const/high16 v14, 0x40000000    # 2.0f

    if-eq v8, v13, :cond_3

    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchLinkProgressView;->path:Landroid/graphics/Path;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchLinkProgressView;->getHeight()I

    move-result v15

    int-to-float v15, v15

    div-float/2addr v15, v14

    invoke-virtual {v13, v11, v15}, Landroid/graphics/Path;->lineTo(FF)V

    .line 46
    :cond_3
    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchLinkProgressView;->path:Landroid/graphics/Path;

    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchLinkProgressView;->labels:Ljava/util/List;

    invoke-static {v15}, Lkotlin/collections/CollectionsKt;->getLastIndex(Ljava/util/List;)I

    move-result v15

    if-ne v8, v15, :cond_4

    goto :goto_4

    :cond_4
    move v12, v2

    :goto_4
    sub-float v12, v11, v12

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchLinkProgressView;->getHeight()I

    move-result v15

    int-to-float v15, v15

    invoke-virtual {v13, v12, v15}, Landroid/graphics/Path;->lineTo(FF)V

    .line 47
    if-nez v8, :cond_5

    .line 48
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchLinkProgressView;->path:Landroid/graphics/Path;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchLinkProgressView;->getHeight()I

    move-result v13

    int-to-float v13, v13

    invoke-virtual {v12, v3, v13}, Landroid/graphics/Path;->lineTo(FF)V

    goto :goto_5

    .line 50
    :cond_5
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchLinkProgressView;->path:Landroid/graphics/Path;

    add-float v13, v3, v2

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchLinkProgressView;->getHeight()I

    move-result v15

    int-to-float v15, v15

    invoke-virtual {v12, v13, v15}, Landroid/graphics/Path;->lineTo(FF)V

    .line 51
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchLinkProgressView;->path:Landroid/graphics/Path;

    mul-float v13, v2, v14

    add-float/2addr v13, v3

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchLinkProgressView;->getHeight()I

    move-result v15

    int-to-float v15, v15

    div-float/2addr v15, v14

    invoke-virtual {v12, v13, v15}, Landroid/graphics/Path;->lineTo(FF)V

    .line 53
    :goto_5
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchLinkProgressView;->path:Landroid/graphics/Path;

    invoke-virtual {v12}, Landroid/graphics/Path;->close()V

    .line 54
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchLinkProgressView;->fill:Landroid/graphics/Paint;

    .line 55
    iget v13, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchLinkProgressView;->activeStep:I

    const/16 v15, 0x16

    if-ne v8, v13, :cond_6

    const/16 v13, 0x58

    const/16 v14, 0x1c

    invoke-static {v13, v14, v15}, Landroid/graphics/Color;->rgb(III)I

    move-result v13

    goto :goto_6

    .line 56
    :cond_6
    iget v13, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchLinkProgressView;->activeStep:I

    if-ge v8, v13, :cond_7

    const/16 v13, 0x22

    const/16 v14, 0x26

    const/16 v15, 0x19

    invoke-static {v15, v13, v14}, Landroid/graphics/Color;->rgb(III)I

    move-result v13

    goto :goto_6

    .line 57
    :cond_7
    const/16 v13, 0x11

    const/16 v14, 0x1b

    invoke-static {v13, v15, v14}, Landroid/graphics/Color;->rgb(III)I

    move-result v13

    .line 54
    :goto_6
    invoke-virtual {v12, v13}, Landroid/graphics/Paint;->setColor(I)V

    .line 59
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchLinkProgressView;->path:Landroid/graphics/Path;

    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchLinkProgressView;->fill:Landroid/graphics/Paint;

    invoke-virtual {v1, v12, v13}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 60
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchLinkProgressView;->path:Landroid/graphics/Path;

    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchLinkProgressView;->stroke:Landroid/graphics/Paint;

    invoke-virtual {v1, v12, v13}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 61
    if-nez v8, :cond_8

    add-float v12, v3, v11

    sub-float/2addr v12, v2

    const/high16 v13, 0x40000000    # 2.0f

    goto :goto_7

    :cond_8
    const/high16 v13, 0x40000000    # 2.0f

    add-float v12, v3, v11

    add-float/2addr v12, v2

    :goto_7
    div-float/2addr v12, v13

    .line 62
    .local v12, "centerX":F
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchLinkProgressView;->getHeight()I

    move-result v14

    int-to-float v14, v14

    div-float/2addr v14, v13

    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchLinkProgressView;->text:Landroid/graphics/Paint;

    invoke-virtual {v15}, Landroid/graphics/Paint;->ascent()F

    move-result v15

    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchLinkProgressView;->text:Landroid/graphics/Paint;

    invoke-virtual {v13}, Landroid/graphics/Paint;->descent()F

    move-result v13

    add-float/2addr v15, v13

    const/high16 v13, 0x40000000    # 2.0f

    div-float/2addr v15, v13

    sub-float/2addr v14, v15

    .line 63
    .local v14, "baseline":F
    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchLinkProgressView;->labels:Ljava/util/List;

    invoke-interface {v15, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/String;

    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchLinkProgressView;->text:Landroid/graphics/Paint;

    invoke-virtual {v1, v15, v12, v14, v13}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 64
    const/high16 v13, 0x40000000    # 2.0f

    mul-float/2addr v13, v2

    sub-float v3, v11, v13

    .line 65
    nop

    .line 72
    .end local v8    # "index":I
    .end local v9    # "$i$a$-forEach-RetroArchLinkProgressView$onDraw$1":I
    .end local v10    # "segmentWidth":F
    .end local v11    # "right":F
    .end local v12    # "centerX":F
    .end local v14    # "baseline":F
    nop

    .end local v7    # "element$iv":I
    goto/16 :goto_0

    .line 73
    :cond_9
    nop

    .line 66
    .end local v4    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$forEach":I
    return-void
.end method

.method public final setActiveStep(I)V
    .locals 2
    .param p1, "value"    # I

    .line 15
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchLinkProgressView;->labels:Ljava/util/List;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->getLastIndex(Ljava/util/List;)I

    move-result v0

    const/4 v1, 0x0

    invoke-static {p1, v1, v0}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchLinkProgressView;->activeStep:I

    .line 16
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchLinkProgressView;->invalidate()V

    .line 17
    return-void
.end method
