.class final Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;
.super Landroid/widget/ScrollView;
.source "DragonQuestIVPickupList.java"


# instance fields
.field final colors:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final entries:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/Integer;",
            "Landroid/widget/TextView;",
            ">;"
        }
    .end annotation
.end field

.field fieldKey:Ljava/lang/String;

.field maxWidthPixels:I

.field final rows:Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 17
    invoke-direct {p0, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 13
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->entries:Ljava/util/LinkedHashMap;

    .line 14
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->colors:Ljava/util/HashMap;

    .line 15
    const-string v0, ""

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->fieldKey:Ljava/lang/String;

    const v0, 0x7fffffff

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->maxWidthPixels:I

    .line 17
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->setFillViewport(Z)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->setClipToPadding(Z)V

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->setOverScrollMode(I)V

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->setVerticalScrollBarEnabled(Z)V

    const-string v2, "Uncollected items"

    invoke-virtual {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 18
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->rows:Landroid/widget/LinearLayout;

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->rows:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->rows:Landroid/widget/LinearLayout;

    const/high16 v1, 0x40400000    # 3.0f

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->dp(F)I

    move-result v2

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->dp(F)I

    move-result v1

    invoke-virtual {p1, v0, v2, v0, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->rows:Landroid/widget/LinearLayout;

    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 19
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->setVisibility(I)V

    .line 20
    return-void
.end method

.method static color(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Pickup;)I
    .locals 3

    .line 22
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Pickup;->kind:I

    const/4 v1, 0x2

    const/16 v2, 0xff

    if-ne v0, v1, :cond_0

    const/16 p0, 0xd0

    const/16 v0, 0x37

    :goto_0
    invoke-static {v2, p0, v0}, Landroid/graphics/Color;->rgb(III)I

    move-result p0

    goto :goto_1

    :cond_0
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Pickup;->kind:I

    const/4 v0, 0x3

    if-ne p0, v0, :cond_1

    const/16 p0, 0x8b

    const/16 v0, 0x3e

    goto :goto_0

    :cond_1
    const/16 p0, 0x4a

    const/16 v0, 0xe0

    invoke-static {p0, v0, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result p0

    :goto_1
    return p0
.end method


# virtual methods
.method dp(F)I
    .locals 1

    .line 21
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method protected onMeasure(II)V
    .locals 2

    .line 42
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v0

    if-lez v0, :cond_0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->maxWidthPixels:I

    if-le v0, v1, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->maxWidthPixels:I

    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result p1

    invoke-static {v0, p1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p1

    .line 43
    :cond_0
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v0

    if-lez v0, :cond_1

    const/high16 p2, 0x42100000    # 36.0f

    invoke-virtual {p0, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->dp(F)I

    move-result p2

    int-to-float v0, v0

    const v1, 0x3ecccccd    # 0.4f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {p2, v0}, Ljava/lang/Math;->max(II)I

    move-result p2

    const/high16 v0, -0x80000000

    invoke-static {p2, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    .line 44
    :cond_1
    invoke-super {p0, p1, p2}, Landroid/widget/ScrollView;->onMeasure(II)V

    .line 45
    return-void
.end method

.method update(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;)V
    .locals 9

    .line 24
    const/16 v0, 0x8

    const/4 v1, 0x0

    if-eqz p1, :cond_f

    iget-boolean v2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->hasPickups:Z

    if-eqz v2, :cond_f

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->hasFlags()Z

    move-result v2

    if-nez v2, :cond_0

    goto/16 :goto_4

    .line 25
    :cond_0
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->fieldKey:Ljava/lang/String;

    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->fieldKey:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->entries:Ljava/util/LinkedHashMap;

    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->clear()V

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->colors:Ljava/util/HashMap;

    invoke-virtual {v2}, Ljava/util/HashMap;->clear()V

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->rows:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->removeAllViews()V

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->fieldKey:Ljava/lang/String;

    iput-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->fieldKey:Ljava/lang/String;

    invoke-virtual {p0, v1, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->scrollTo(II)V

    .line 26
    :cond_1
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 27
    iget-object v4, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->pickups:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_2
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Pickup;

    iget v6, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Pickup;->flag:I

    invoke-virtual {p1, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->isClaimed(I)Z

    move-result v6

    if-nez v6, :cond_2

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget v5, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Pickup;->slot:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 28
    :cond_3
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->entries:Ljava/util/LinkedHashMap;

    invoke-virtual {p1}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_4
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_4

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->rows:Landroid/widget/LinearLayout;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/view/View;

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->colors:Ljava/util/HashMap;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {p1}, Ljava/util/Iterator;->remove()V

    goto :goto_1

    .line 29
    :cond_5
    move p1, v1

    :goto_2
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge p1, v3, :cond_c

    .line 30
    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Pickup;

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->entries:Ljava/util/LinkedHashMap;

    iget v5, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Pickup;->slot:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 31
    if-nez v4, :cond_6

    .line 32
    new-instance v4, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/high16 v5, 0x41600000    # 14.0f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v5, 0xef

    const/16 v6, 0xf6

    const/16 v7, 0xe5

    invoke-static {v7, v5, v6}, Landroid/graphics/Color;->rgb(III)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v5, 0x10

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v5, 0x41400000    # 12.0f

    invoke-virtual {p0, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->dp(F)I

    move-result v6

    const/high16 v7, 0x40a00000    # 5.0f

    invoke-virtual {p0, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->dp(F)I

    move-result v8

    invoke-virtual {p0, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->dp(F)I

    move-result v5

    invoke-virtual {p0, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->dp(F)I

    move-result v7

    invoke-virtual {v4, v6, v8, v5, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    iget v5, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Pickup;->slot:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    const/high16 v5, 0x42000000    # 32.0f

    invoke-virtual {p0, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->dp(F)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setMinHeight(I)V

    .line 33
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->entries:Ljava/util/LinkedHashMap;

    iget v6, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Pickup;->slot:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v6, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 35
    :cond_6
    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Pickup;->label()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_7

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 36
    :cond_7
    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->color(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Pickup;)I

    move-result v5

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->colors:Ljava/util/HashMap;

    iget v7, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Pickup;->slot:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    instance-of v7, v6, Ljava/lang/Integer;

    if-eqz v7, :cond_8

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    if-eq v6, v5, :cond_9

    :cond_8
    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v6}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v7, 0x1

    invoke-virtual {v6, v7}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    invoke-virtual {v6, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v7, 0x41000000    # 8.0f

    invoke-virtual {p0, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->dp(F)I

    move-result v8

    invoke-virtual {p0, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->dp(F)I

    move-result v7

    invoke-virtual {v6, v8, v7}, Landroid/graphics/drawable/GradientDrawable;->setSize(II)V

    const/4 v7, 0x0

    invoke-virtual {v4, v6, v7, v7, v7}, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    const/high16 v6, 0x41100000    # 9.0f

    invoke-virtual {p0, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->dp(F)I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->colors:Ljava/util/HashMap;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Pickup;->slot:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v6, v3, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 37
    :cond_9
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->rows:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->indexOfChild(Landroid/view/View;)I

    move-result v3

    if-eq v3, p1, :cond_b

    invoke-virtual {v4}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->rows:Landroid/widget/LinearLayout;

    if-ne v3, v5, :cond_a

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->rows:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    :cond_a
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->rows:Landroid/widget/LinearLayout;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    const/4 v7, -0x2

    invoke-direct {v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, p1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 29
    :cond_b
    add-int/lit8 p1, p1, 0x1

    goto/16 :goto_2

    .line 39
    :cond_c
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_d

    goto :goto_3

    :cond_d
    move v0, v1

    :goto_3
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->getVisibility()I

    move-result p1

    if-eq p1, v0, :cond_e

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->setVisibility(I)V

    .line 40
    :cond_e
    return-void

    .line 24
    :cond_f
    :goto_4
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->entries:Ljava/util/LinkedHashMap;

    invoke-virtual {p1}, Ljava/util/LinkedHashMap;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_10

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->entries:Ljava/util/LinkedHashMap;

    invoke-virtual {p1}, Ljava/util/LinkedHashMap;->clear()V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->colors:Ljava/util/HashMap;

    invoke-virtual {p1}, Ljava/util/HashMap;->clear()V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->rows:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    const-string p1, ""

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->fieldKey:Ljava/lang/String;

    invoke-virtual {p0, v1, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->scrollTo(II)V

    :cond_10
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->getVisibility()I

    move-result p1

    if-eq p1, v0, :cond_11

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->setVisibility(I)V

    :cond_11
    return-void
.end method
