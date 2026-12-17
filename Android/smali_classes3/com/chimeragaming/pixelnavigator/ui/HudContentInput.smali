.class final Lcom/chimeragaming/pixelnavigator/ui/HudContentInput;
.super Ljava/lang/Object;
.source "HudContentInput.java"


# instance fields
.field private detailButton:I

.field private dexGrid:Landroid/widget/GridView;

.field private dexPosition:I

.field private motionAt:J


# direct methods
.method constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static button(I)I
    .locals 0

    .line 23
    sparse-switch p0, :sswitch_data_0

    .line 32
    const/4 p0, 0x0

    return p0

    .line 30
    :sswitch_0
    const/4 p0, 0x4

    return p0

    .line 31
    :sswitch_1
    const/16 p0, 0x8

    return p0

    .line 28
    :sswitch_2
    const/4 p0, 0x1

    return p0

    .line 27
    :sswitch_3
    const/16 p0, 0x10

    return p0

    .line 26
    :sswitch_4
    const/16 p0, 0x20

    return p0

    .line 25
    :sswitch_5
    const/16 p0, 0x80

    return p0

    .line 24
    :sswitch_6
    const/16 p0, 0x40

    return p0

    .line 29
    :sswitch_7
    const/4 p0, 0x2

    return p0

    :sswitch_data_0
    .sparse-switch
        0x4 -> :sswitch_7
        0x13 -> :sswitch_6
        0x14 -> :sswitch_5
        0x15 -> :sswitch_4
        0x16 -> :sswitch_3
        0x17 -> :sswitch_2
        0x42 -> :sswitch_2
        0x60 -> :sswitch_2
        0x61 -> :sswitch_7
        0x66 -> :sswitch_4
        0x67 -> :sswitch_3
        0x6c -> :sswitch_1
        0x6d -> :sswitch_0
        0x6f -> :sswitch_7
    .end sparse-switch
.end method

.method private static buttons(Landroid/view/View;Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Ljava/util/List<",
            "Landroid/widget/Button;",
            ">;)V"
        }
    .end annotation

    .line 74
    instance-of v0, p0, Landroid/widget/Button;

    if-eqz v0, :cond_0

    check-cast p0, Landroid/widget/Button;

    invoke-interface {p1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_0
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_1

    check-cast p0, Landroid/view/ViewGroup;

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_1

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, p1}, Lcom/chimeragaming/pixelnavigator/ui/HudContentInput;->buttons(Landroid/view/View;Ljava/util/List;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method

.method private static find(Landroid/view/View;Ljava/lang/Class;)Landroid/view/View;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Ljava/lang/Class<",
            "*>;)",
            "Landroid/view/View;"
        }
    .end annotation

    .line 73
    invoke-virtual {p1, p0}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    :cond_0
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_2

    check-cast p0, Landroid/view/ViewGroup;

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_2

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, p1}, Lcom/chimeragaming/pixelnavigator/ui/HudContentInput;->find(Landroid/view/View;Ljava/lang/Class;)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_1

    return-object v1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method dex(Landroid/view/ViewGroup;I)V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 52
    const-class v0, Landroid/widget/GridView;

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/HudContentInput;->find(Landroid/view/View;Ljava/lang/Class;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/GridView;

    .line 53
    const/16 v1, 0x10

    const/16 v2, 0x80

    const/4 v3, 0x2

    const/16 v4, 0x20

    const/16 v5, 0x40

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-eqz v0, :cond_8

    .line 54
    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/ui/HudContentInput;->dexGrid:Landroid/widget/GridView;

    if-eq v0, v8, :cond_0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/HudContentInput;->dexGrid:Landroid/widget/GridView;

    iget v8, p0, Lcom/chimeragaming/pixelnavigator/ui/HudContentInput;->dexPosition:I

    invoke-virtual {v0}, Landroid/widget/GridView;->getCount()I

    move-result v9

    sub-int/2addr v9, v7

    invoke-static {v6, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    invoke-static {v8, v9}, Ljava/lang/Math;->min(II)I

    move-result v8

    iput v8, p0, Lcom/chimeragaming/pixelnavigator/ui/HudContentInput;->dexPosition:I

    new-instance v8, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v8}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v8, v6}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {v0}, Landroid/widget/GridView;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    invoke-virtual {v9}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v9

    iget v9, v9, Landroid/util/DisplayMetrics;->density:F

    const/high16 v10, 0x40400000    # 3.0f

    mul-float/2addr v9, v10

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    invoke-static {v3, v9}, Ljava/lang/Math;->max(II)I

    move-result v3

    const/16 v9, 0xc4

    const/16 v10, 0xc7

    const/16 v11, 0x72

    invoke-static {v11, v9, v10}, Landroid/graphics/Color;->rgb(III)I

    move-result v9

    invoke-virtual {v8, v3, v9}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v0}, Landroid/widget/GridView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    const/high16 v9, 0x41000000    # 8.0f

    mul-float/2addr v3, v9

    invoke-virtual {v8, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {v0, v8}, Landroid/widget/GridView;->setSelector(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v0, v7}, Landroid/widget/GridView;->setDrawSelectorOnTop(Z)V

    invoke-virtual {v0, v7}, Landroid/widget/GridView;->setFocusableInTouchMode(Z)V

    .line 55
    :cond_0
    invoke-virtual {v0}, Landroid/widget/GridView;->getSelectedItemPosition()I

    move-result v3

    if-ltz v3, :cond_1

    iput v3, p0, Lcom/chimeragaming/pixelnavigator/ui/HudContentInput;->dexPosition:I

    .line 56
    :cond_1
    invoke-virtual {v0}, Landroid/widget/GridView;->getNumColumns()I

    move-result v3

    invoke-static {v7, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 57
    if-ne p2, v5, :cond_2

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/HudContentInput;->dexPosition:I

    sub-int/2addr v1, v3

    :goto_0
    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/HudContentInput;->dexPosition:I

    goto :goto_1

    :cond_2
    if-ne p2, v2, :cond_3

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/HudContentInput;->dexPosition:I

    add-int/2addr v1, v3

    goto :goto_0

    :cond_3
    if-ne p2, v4, :cond_4

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/HudContentInput;->dexPosition:I

    sub-int/2addr v1, v7

    goto :goto_0

    :cond_4
    if-ne p2, v1, :cond_5

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/HudContentInput;->dexPosition:I

    add-int/2addr v1, v7

    goto :goto_0

    .line 58
    :cond_5
    :goto_1
    invoke-virtual {v0}, Landroid/widget/GridView;->getCount()I

    move-result v1

    sub-int/2addr v1, v7

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/HudContentInput;->dexPosition:I

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v6, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/HudContentInput;->dexPosition:I

    .line 59
    invoke-virtual {v0}, Landroid/widget/GridView;->getCount()I

    move-result v1

    if-nez v1, :cond_6

    return-void

    .line 60
    :cond_6
    invoke-virtual {v0}, Landroid/widget/GridView;->requestFocus()Z

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/HudContentInput;->dexPosition:I

    invoke-virtual {v0, v1}, Landroid/widget/GridView;->setSelection(I)V

    .line 61
    if-ne p2, v7, :cond_7

    invoke-virtual {v0}, Landroid/widget/GridView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object p2

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/HudContentInput;->dexPosition:I

    invoke-interface {p2, v0}, Landroid/widget/ListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "showDetail"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    iput v6, p0, Lcom/chimeragaming/pixelnavigator/ui/HudContentInput;->detailButton:I

    .line 62
    :cond_7
    goto/16 :goto_3

    :cond_8
    if-ne p2, v3, :cond_a

    .line 63
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    const-string v0, "showIndex"

    new-array v1, v6, [Ljava/lang/Class;

    invoke-virtual {p2, v0, v1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    invoke-virtual {p2, v7}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    new-array v0, v6, [Ljava/lang/Object;

    invoke-virtual {p2, p1, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 64
    const-class p2, Landroid/widget/GridView;

    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/HudContentInput;->find(Landroid/view/View;Ljava/lang/Class;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/GridView;

    if-eqz p1, :cond_9

    invoke-virtual {p1, v7}, Landroid/widget/GridView;->setFocusableInTouchMode(Z)V

    invoke-virtual {p1}, Landroid/widget/GridView;->requestFocus()Z

    invoke-virtual {p1}, Landroid/widget/GridView;->getCount()I

    move-result p2

    sub-int/2addr p2, v7

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/HudContentInput;->dexPosition:I

    invoke-static {p2, v0}, Ljava/lang/Math;->min(II)I

    move-result p2

    invoke-static {v6, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/GridView;->setSelection(I)V

    .line 65
    :cond_9
    goto :goto_3

    .line 66
    :cond_a
    const-class v0, Landroid/widget/ScrollView;

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/HudContentInput;->find(Landroid/view/View;Ljava/lang/Class;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ScrollView;

    .line 67
    if-eq p2, v5, :cond_b

    if-ne p2, v2, :cond_d

    :cond_b
    if-eqz v0, :cond_d

    invoke-virtual {v0}, Landroid/widget/ScrollView;->getHeight()I

    move-result p1

    div-int/lit8 p1, p1, 0x3

    const/16 v1, 0x30

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    if-ne p2, v5, :cond_c

    neg-int p1, p1

    :cond_c
    invoke-virtual {v0, v6, p1}, Landroid/widget/ScrollView;->smoothScrollBy(II)V

    return-void

    .line 68
    :cond_d
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/HudContentInput;->buttons(Landroid/view/View;Ljava/util/List;)V

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_e

    return-void

    .line 69
    :cond_e
    if-eq p2, v4, :cond_f

    if-ne p2, v1, :cond_11

    :cond_f
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    sub-int/2addr p1, v7

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/HudContentInput;->detailButton:I

    if-ne p2, v4, :cond_10

    const/4 v2, -0x1

    goto :goto_2

    :cond_10
    move v2, v7

    :goto_2
    add-int/2addr v1, v2

    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v6, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/HudContentInput;->detailButton:I

    .line 70
    :cond_11
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/HudContentInput;->detailButton:I

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    sub-int/2addr v1, v7

    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    invoke-virtual {p1, v7}, Landroid/widget/Button;->setFocusableInTouchMode(Z)V

    invoke-virtual {p1}, Landroid/widget/Button;->requestFocus()Z

    if-ne p2, v7, :cond_12

    invoke-virtual {p1}, Landroid/widget/Button;->performClick()Z

    .line 72
    :cond_12
    :goto_3
    return-void
.end method

.method key(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;Landroid/view/KeyEvent;)Z
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 36
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/HudContentInput;->button(I)I

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p2}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p1

    invoke-static {p1}, Landroid/view/KeyEvent;->isGamepadButton(I)Z

    move-result p1

    return p1

    .line 37
    :cond_0
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v1

    const/16 v2, 0x66

    const/16 v3, 0x67

    if-eq v1, v2, :cond_1

    if-ne v1, v3, :cond_3

    :cond_1
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->shoulderButtons()Z

    move-result v2

    if-eqz v2, :cond_3

    if-ne v1, v3, :cond_2

    const/16 v0, 0x200

    goto :goto_0

    :cond_2
    const/16 v0, 0x100

    .line 38
    :cond_3
    :goto_0
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getAction()I

    move-result v1

    if-nez v1, :cond_5

    invoke-virtual {p2}, Landroid/view/KeyEvent;->isCanceled()Z

    move-result v1

    if-nez v1, :cond_5

    invoke-virtual {p2}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p2

    if-eqz p2, :cond_4

    const/16 p2, 0x10

    if-lt v0, p2, :cond_5

    :cond_4
    invoke-virtual {p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->controllerButton(I)V

    .line 39
    :cond_5
    const/4 p1, 0x1

    return p1
.end method

.method motion(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;Landroid/view/MotionEvent;)Z
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 42
    const v0, 0x1000010

    invoke-virtual {p2, v0}, Landroid/view/MotionEvent;->isFromSource(I)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 43
    :cond_0
    const/16 v0, 0xf

    invoke-virtual {p2, v0}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v0

    const/16 v2, 0x10

    invoke-virtual {p2, v2}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v3

    .line 44
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v4

    const/high16 v5, 0x3f000000    # 0.5f

    cmpg-float v4, v4, v5

    const/4 v6, 0x1

    if-gez v4, :cond_1

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v4

    cmpg-float v4, v4, v5

    if-gez v4, :cond_1

    invoke-virtual {p2, v1}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v0

    invoke-virtual {p2, v6}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v3

    .line 45
    :cond_1
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v1

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v4

    invoke-static {v1, v4}, Ljava/lang/Math;->max(FF)F

    move-result v1

    const v4, 0x3f19999a    # 0.6f

    cmpg-float v1, v1, v4

    const-wide/16 v4, 0x0

    if-gez v1, :cond_2

    iput-wide v4, p0, Lcom/chimeragaming/pixelnavigator/ui/HudContentInput;->motionAt:J

    return v6

    .line 46
    :cond_2
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    const/4 v7, 0x2

    if-ne v1, v7, :cond_7

    iget-wide v7, p0, Lcom/chimeragaming/pixelnavigator/ui/HudContentInput;->motionAt:J

    cmp-long v1, v7, v4

    if-eqz v1, :cond_3

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v4

    iget-wide v7, p0, Lcom/chimeragaming/pixelnavigator/ui/HudContentInput;->motionAt:J

    sub-long/2addr v4, v7

    const-wide/16 v7, 0xa0

    cmp-long v1, v4, v7

    if-ltz v1, :cond_7

    .line 47
    :cond_3
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v4

    iput-wide v4, p0, Lcom/chimeragaming/pixelnavigator/ui/HudContentInput;->motionAt:J

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result p2

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpl-float p2, p2, v1

    const/4 v1, 0x0

    if-lez p2, :cond_4

    cmpg-float p2, v0, v1

    if-gez p2, :cond_6

    const/16 v2, 0x20

    goto :goto_0

    :cond_4
    cmpg-float p2, v3, v1

    if-gez p2, :cond_5

    const/16 v2, 0x40

    goto :goto_0

    :cond_5
    const/16 v2, 0x80

    :cond_6
    :goto_0
    invoke-virtual {p1, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->controllerButton(I)V

    .line 49
    :cond_7
    return v6
.end method
