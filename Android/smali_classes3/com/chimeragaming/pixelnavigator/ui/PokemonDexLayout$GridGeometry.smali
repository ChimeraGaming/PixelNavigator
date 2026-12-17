.class final Lcom/chimeragaming/pixelnavigator/ui/PokemonDexLayout$GridGeometry;
.super Ljava/lang/Object;
.source "PokemonDexLayout.java"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/PokemonDexLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "GridGeometry"
.end annotation


# instance fields
.field private final grid:Landroid/widget/GridView;

.field private final handler:Landroid/os/Handler;

.field private pending:Z


# direct methods
.method constructor <init>(Landroid/widget/GridView;)V
    .locals 2

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonDexLayout$GridGeometry;->handler:Landroid/os/Handler;

    .line 54
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonDexLayout$GridGeometry;->grid:Landroid/widget/GridView;

    return-void
.end method


# virtual methods
.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
    .locals 0

    .line 56
    if-le p4, p2, :cond_1

    if-le p5, p3, :cond_1

    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonDexLayout$GridGeometry;->pending:Z

    if-eqz p1, :cond_0

    goto :goto_0

    .line 57
    :cond_0
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonDexLayout$GridGeometry;->pending:Z

    .line 59
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonDexLayout$GridGeometry;->handler:Landroid/os/Handler;

    invoke-virtual {p1, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 60
    return-void

    .line 56
    :cond_1
    :goto_0
    return-void
.end method

.method public run()V
    .locals 8

    .line 62
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonDexLayout$GridGeometry;->pending:Z

    .line 63
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonDexLayout$GridGeometry;->grid:Landroid/widget/GridView;

    invoke-virtual {v1}, Landroid/widget/GridView;->getWidth()I

    move-result v1

    if-lez v1, :cond_a

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonDexLayout$GridGeometry;->grid:Landroid/widget/GridView;

    invoke-virtual {v1}, Landroid/widget/GridView;->getHeight()I

    move-result v1

    if-gtz v1, :cond_0

    goto/16 :goto_2

    .line 64
    :cond_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonDexLayout$GridGeometry;->grid:Landroid/widget/GridView;

    invoke-virtual {v1}, Landroid/widget/GridView;->getEmptyView()Landroid/view/View;

    move-result-object v1

    if-nez v1, :cond_2

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonDexLayout$GridGeometry;->grid:Landroid/widget/GridView;

    invoke-virtual {v1}, Landroid/widget/GridView;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/widget/LinearLayout;

    if-eqz v1, :cond_2

    .line 65
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonDexLayout$GridGeometry;->grid:Landroid/widget/GridView;

    invoke-virtual {v1}, Landroid/widget/GridView;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    .line 66
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonDexLayout$GridGeometry;->grid:Landroid/widget/GridView;

    invoke-virtual {v3}, Landroid/widget/GridView;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 67
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonDexLayout$GridGeometry;->grid:Landroid/widget/GridView;

    invoke-virtual {v3}, Landroid/widget/GridView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v3

    if-eqz v3, :cond_1

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonDexLayout$GridGeometry;->grid:Landroid/widget/GridView;

    invoke-virtual {v3}, Landroid/widget/GridView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v3

    invoke-interface {v3}, Landroid/widget/ListAdapter;->getCount()I

    move-result v3

    if-lez v3, :cond_1

    const-string v3, "No Pok\u00e9mon match this search."

    goto :goto_0

    :cond_1
    const-string v3, "Pok\u00e9dex data is unavailable for this game."

    :goto_0
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 68
    const/16 v3, 0xaa

    const/16 v4, 0xb7

    const/16 v5, 0x96

    invoke-static {v5, v3, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v3, 0x41800000    # 16.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 69
    const/16 v3, 0x11

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonDexLayout$GridGeometry;->grid:Landroid/widget/GridView;

    const/16 v4, 0x10

    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonDexLayout;->access$000(Landroid/view/View;I)I

    move-result v3

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonDexLayout$GridGeometry;->grid:Landroid/widget/GridView;

    invoke-static {v5, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonDexLayout;->access$000(Landroid/view/View;I)I

    move-result v5

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonDexLayout$GridGeometry;->grid:Landroid/widget/GridView;

    invoke-static {v6, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonDexLayout;->access$000(Landroid/view/View;I)I

    move-result v6

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonDexLayout$GridGeometry;->grid:Landroid/widget/GridView;

    invoke-static {v7, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonDexLayout;->access$000(Landroid/view/View;I)I

    move-result v4

    invoke-virtual {v2, v3, v5, v6, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 70
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonDexLayout$GridGeometry;->grid:Landroid/widget/GridView;

    invoke-virtual {v4}, Landroid/widget/GridView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    check-cast v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(Landroid/widget/LinearLayout$LayoutParams;)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 71
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonDexLayout$GridGeometry;->grid:Landroid/widget/GridView;

    invoke-virtual {v1, v2}, Landroid/widget/GridView;->setEmptyView(Landroid/view/View;)V

    .line 73
    :cond_2
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonDexLayout$GridGeometry;->grid:Landroid/widget/GridView;

    invoke-virtual {v1}, Landroid/widget/GridView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    .line 74
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonDexLayout$GridGeometry;->grid:Landroid/widget/GridView;

    invoke-virtual {v2}, Landroid/widget/GridView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x43700000    # 240.0f

    mul-float/2addr v3, v1

    div-float/2addr v2, v3

    float-to-int v2, v2

    const/4 v3, 0x3

    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/4 v3, 0x1

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 75
    const/high16 v4, 0x41200000    # 10.0f

    mul-float/2addr v4, v1

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    const/high16 v5, 0x41000000    # 8.0f

    mul-float/2addr v1, v5

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 76
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonDexLayout$GridGeometry;->grid:Landroid/widget/GridView;

    invoke-virtual {v5}, Landroid/widget/GridView;->getNumColumns()I

    move-result v5

    if-ne v5, v2, :cond_4

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonDexLayout$GridGeometry;->grid:Landroid/widget/GridView;

    invoke-virtual {v5}, Landroid/widget/GridView;->getHorizontalSpacing()I

    move-result v5

    if-ne v5, v4, :cond_4

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonDexLayout$GridGeometry;->grid:Landroid/widget/GridView;

    invoke-virtual {v5}, Landroid/widget/GridView;->getVerticalSpacing()I

    move-result v5

    if-eq v5, v1, :cond_3

    goto :goto_1

    :cond_3
    move v3, v0

    .line 77
    :cond_4
    :goto_1
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonDexLayout$GridGeometry;->grid:Landroid/widget/GridView;

    invoke-virtual {v5}, Landroid/widget/GridView;->getNumColumns()I

    move-result v5

    if-eq v5, v2, :cond_5

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonDexLayout$GridGeometry;->grid:Landroid/widget/GridView;

    invoke-virtual {v5, v2}, Landroid/widget/GridView;->setNumColumns(I)V

    .line 78
    :cond_5
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonDexLayout$GridGeometry;->grid:Landroid/widget/GridView;

    invoke-virtual {v2}, Landroid/widget/GridView;->getHorizontalSpacing()I

    move-result v2

    if-eq v2, v4, :cond_6

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonDexLayout$GridGeometry;->grid:Landroid/widget/GridView;

    invoke-virtual {v2, v4}, Landroid/widget/GridView;->setHorizontalSpacing(I)V

    .line 79
    :cond_6
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonDexLayout$GridGeometry;->grid:Landroid/widget/GridView;

    invoke-virtual {v2}, Landroid/widget/GridView;->getVerticalSpacing()I

    move-result v2

    if-eq v2, v1, :cond_7

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonDexLayout$GridGeometry;->grid:Landroid/widget/GridView;

    invoke-virtual {v2, v1}, Landroid/widget/GridView;->setVerticalSpacing(I)V

    .line 80
    :cond_7
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonDexLayout$GridGeometry;->grid:Landroid/widget/GridView;

    invoke-virtual {v1, v0}, Landroid/widget/GridView;->setClipToPadding(Z)V

    .line 81
    if-nez v3, :cond_8

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonDexLayout$GridGeometry;->grid:Landroid/widget/GridView;

    invoke-virtual {v0}, Landroid/widget/GridView;->getChildCount()I

    move-result v0

    if-nez v0, :cond_9

    :cond_8
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonDexLayout$GridGeometry;->grid:Landroid/widget/GridView;

    invoke-virtual {v0}, Landroid/widget/GridView;->requestLayout()V

    .line 82
    :cond_9
    return-void

    .line 63
    :cond_a
    :goto_2
    return-void
.end method
