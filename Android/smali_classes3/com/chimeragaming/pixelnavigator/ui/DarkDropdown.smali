.class public final Lcom/chimeragaming/pixelnavigator/ui/DarkDropdown;
.super Ljava/lang/Object;
.source "DarkDropdown.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/DarkDropdown$OnSelect;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static dp(Landroid/app/Activity;I)I
    .locals 0

    .line 110
    int-to-float p1, p1

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$show$0(Landroid/widget/PopupWindow;Lcom/chimeragaming/pixelnavigator/ui/DarkDropdown$OnSelect;ILandroid/view/View;)V
    .locals 0

    .line 65
    invoke-virtual {p0}, Landroid/widget/PopupWindow;->dismiss()V

    .line 66
    invoke-interface {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/DarkDropdown$OnSelect;->select(I)V

    .line 67
    return-void
.end method

.method static synthetic lambda$showMapView$1(Landroid/widget/PopupMenu$OnMenuItemClickListener;[Landroid/view/MenuItem;I)V
    .locals 0

    .line 93
    aget-object p1, p1, p2

    invoke-interface {p0, p1}, Landroid/widget/PopupMenu$OnMenuItemClickListener;->onMenuItemClick(Landroid/view/MenuItem;)Z

    return-void
.end method

.method static synthetic lambda$showMenu$2(Landroid/widget/PopupMenu$OnMenuItemClickListener;[Landroid/view/MenuItem;I)V
    .locals 0

    .line 106
    aget-object p1, p1, p2

    invoke-interface {p0, p1}, Landroid/widget/PopupMenu$OnMenuItemClickListener;->onMenuItemClick(Landroid/view/MenuItem;)Z

    return-void
.end method

.method public static show(Landroid/app/Activity;Landroid/view/View;[Ljava/lang/String;ILcom/chimeragaming/pixelnavigator/ui/DarkDropdown$OnSelect;)V
    .locals 16

    .line 26
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p3

    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 27
    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 28
    const/4 v6, 0x5

    invoke-static {v0, v6}, Lcom/chimeragaming/pixelnavigator/ui/DarkDropdown;->dp(Landroid/app/Activity;I)I

    move-result v6

    .line 29
    invoke-virtual {v4, v6, v6, v6, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 31
    const/16 v6, 0xd1

    const/16 v7, 0xd9

    const/16 v8, 0xc9

    invoke-static {v8, v6, v7}, Landroid/graphics/Color;->rgb(III)I

    move-result v6

    .line 32
    const/16 v7, 0xa6

    const/16 v8, 0xff

    const/16 v9, 0x58

    invoke-static {v9, v7, v8}, Landroid/graphics/Color;->rgb(III)I

    move-result v7

    .line 33
    const/4 v8, 0x0

    move v9, v8

    :goto_0
    array-length v10, v2

    const/16 v11, 0x33

    const/16 v12, 0xa

    const/16 v13, 0x2a

    if-ge v9, v10, :cond_2

    .line 34
    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 35
    aget-object v14, v2, v9

    invoke-virtual {v10, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 36
    const/high16 v14, 0x41600000    # 14.0f

    invoke-virtual {v10, v14}, Landroid/widget/TextView;->setTextSize(F)V

    .line 37
    if-ne v9, v3, :cond_0

    move v14, v7

    goto :goto_1

    :cond_0
    move v14, v6

    :goto_1
    invoke-virtual {v10, v14}, Landroid/widget/TextView;->setTextColor(I)V

    .line 38
    const/16 v14, 0x10

    invoke-virtual {v10, v14}, Landroid/widget/TextView;->setGravity(I)V

    .line 39
    const/16 v14, 0xe

    invoke-static {v0, v14}, Lcom/chimeragaming/pixelnavigator/ui/DarkDropdown;->dp(Landroid/app/Activity;I)I

    move-result v14

    const/16 v15, 0xc

    invoke-static {v0, v15}, Lcom/chimeragaming/pixelnavigator/ui/DarkDropdown;->dp(Landroid/app/Activity;I)I

    move-result v15

    invoke-virtual {v10, v14, v8, v15, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 40
    if-ne v9, v3, :cond_1

    .line 41
    const/4 v14, 0x0

    invoke-virtual {v10, v14, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 42
    new-instance v14, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v14}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 43
    const/16 v15, 0x20

    invoke-static {v12, v15, v11}, Landroid/graphics/Color;->rgb(III)I

    move-result v11

    invoke-virtual {v14, v11}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 44
    const/4 v11, 0x4

    invoke-static {v0, v11}, Lcom/chimeragaming/pixelnavigator/ui/DarkDropdown;->dp(Landroid/app/Activity;I)I

    move-result v11

    int-to-float v11, v11

    invoke-virtual {v14, v11}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 45
    invoke-virtual {v10, v14}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 47
    :cond_1
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    .line 48
    invoke-static {v0, v13}, Lcom/chimeragaming/pixelnavigator/ui/DarkDropdown;->dp(Landroid/app/Activity;I)I

    move-result v12

    const/4 v13, -0x1

    invoke-direct {v11, v13, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 47
    invoke-virtual {v4, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 33
    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    .line 51
    :cond_2
    array-length v3, v2

    const/4 v6, 0x2

    if-le v3, v6, :cond_3

    const/16 v3, 0xf5

    goto :goto_2

    :cond_3
    const/16 v3, 0x9b

    :goto_2
    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/DarkDropdown;->dp(Landroid/app/Activity;I)I

    move-result v3

    .line 52
    array-length v2, v2

    mul-int/2addr v2, v13

    add-int/2addr v2, v12

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/DarkDropdown;->dp(Landroid/app/Activity;I)I

    move-result v2

    .line 53
    new-instance v7, Landroid/widget/PopupWindow;

    invoke-direct {v7, v4, v3, v2, v5}, Landroid/widget/PopupWindow;-><init>(Landroid/view/View;IIZ)V

    .line 54
    new-instance v9, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v9}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 55
    const/4 v10, 0x7

    const/16 v12, 0x11

    invoke-static {v6, v10, v12}, Landroid/graphics/Color;->rgb(III)I

    move-result v10

    invoke-virtual {v9, v10}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 56
    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/ui/DarkDropdown;->dp(Landroid/app/Activity;I)I

    move-result v10

    const/16 v12, 0x4e

    const/16 v13, 0x63

    const/16 v14, 0x28

    invoke-static {v14, v12, v13}, Landroid/graphics/Color;->rgb(III)I

    move-result v12

    invoke-virtual {v9, v10, v12}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 57
    const/4 v10, 0x6

    invoke-static {v0, v10}, Lcom/chimeragaming/pixelnavigator/ui/DarkDropdown;->dp(Landroid/app/Activity;I)I

    move-result v10

    int-to-float v10, v10

    invoke-virtual {v9, v10}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 58
    invoke-virtual {v7, v9}, Landroid/widget/PopupWindow;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 59
    const/16 v9, 0x8

    invoke-static {v0, v9}, Lcom/chimeragaming/pixelnavigator/ui/DarkDropdown;->dp(Landroid/app/Activity;I)I

    move-result v10

    int-to-float v10, v10

    invoke-virtual {v7, v10}, Landroid/widget/PopupWindow;->setElevation(F)V

    .line 60
    invoke-virtual {v7, v5}, Landroid/widget/PopupWindow;->setOutsideTouchable(Z)V

    .line 62
    move v10, v8

    :goto_3
    invoke-virtual {v4}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v12

    if-ge v10, v12, :cond_4

    .line 63
    nop

    .line 64
    invoke-virtual {v4, v10}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v12

    new-instance v13, Lcom/chimeragaming/pixelnavigator/ui/DarkDropdown$$ExternalSyntheticLambda0;

    move-object/from16 v14, p4

    invoke-direct {v13, v7, v14, v10}, Lcom/chimeragaming/pixelnavigator/ui/DarkDropdown$$ExternalSyntheticLambda0;-><init>(Landroid/widget/PopupWindow;Lcom/chimeragaming/pixelnavigator/ui/DarkDropdown$OnSelect;I)V

    invoke-virtual {v12, v13}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 62
    add-int/lit8 v10, v10, 0x1

    goto :goto_3

    .line 69
    :cond_4
    new-instance v4, Landroid/graphics/Point;

    invoke-direct {v4}, Landroid/graphics/Point;-><init>()V

    .line 70
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getDisplay()Landroid/view/Display;

    move-result-object v10

    invoke-virtual {v10, v4}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    .line 71
    new-array v10, v6, [I

    .line 72
    invoke-virtual {v1, v10}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 73
    invoke-static {v0, v9}, Lcom/chimeragaming/pixelnavigator/ui/DarkDropdown;->dp(Landroid/app/Activity;I)I

    move-result v9

    .line 74
    aget v8, v10, v8

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getWidth()I

    move-result v12

    add-int/2addr v8, v12

    sub-int/2addr v8, v3

    iget v12, v4, Landroid/graphics/Point;->x:I

    sub-int/2addr v12, v3

    sub-int/2addr v12, v9

    invoke-static {v8, v12}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v9, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 76
    aget v8, v10, v5

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getHeight()I

    move-result v12

    add-int/2addr v8, v12

    invoke-static {v0, v6}, Lcom/chimeragaming/pixelnavigator/ui/DarkDropdown;->dp(Landroid/app/Activity;I)I

    move-result v12

    add-int/2addr v8, v12

    .line 77
    add-int v12, v8, v2

    iget v4, v4, Landroid/graphics/Point;->y:I

    sub-int/2addr v4, v9

    if-gt v12, v4, :cond_5

    .line 78
    goto :goto_4

    :cond_5
    aget v4, v10, v5

    sub-int/2addr v4, v2

    invoke-static {v0, v6}, Lcom/chimeragaming/pixelnavigator/ui/DarkDropdown;->dp(Landroid/app/Activity;I)I

    move-result v0

    sub-int v8, v4, v0

    .line 79
    :goto_4
    invoke-static {v9, v8}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 80
    invoke-virtual {v7, v1, v11, v3, v0}, Landroid/widget/PopupWindow;->showAtLocation(Landroid/view/View;III)V

    .line 81
    return-void
.end method

.method public static showMapView(Landroid/app/Activity;Landroid/view/View;Landroid/widget/TextView;Landroid/widget/PopupMenu$OnMenuItemClickListener;)V
    .locals 7

    .line 85
    const-string v0, "Full Map"

    const-string v1, "Fit Map"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 86
    new-instance v1, Landroid/widget/PopupMenu;

    invoke-direct {v1, p0, p1}, Landroid/widget/PopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    .line 87
    const/4 v2, 0x2

    new-array v3, v2, [Landroid/view/MenuItem;

    .line 88
    const/4 v4, 0x0

    :goto_0
    if-ge v4, v2, :cond_0

    .line 89
    invoke-virtual {v1}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object v5

    aget-object v6, v0, v4

    invoke-interface {v5, v6}, Landroid/view/Menu;->add(Ljava/lang/CharSequence;)Landroid/view/MenuItem;

    move-result-object v5

    aput-object v5, v3, v4

    .line 88
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 91
    :cond_0
    invoke-virtual {p2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p2

    invoke-interface {p2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v1, "Fit"

    invoke-virtual {p2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    .line 92
    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/DarkDropdown$$ExternalSyntheticLambda1;

    invoke-direct {v1, p3, v3}, Lcom/chimeragaming/pixelnavigator/ui/DarkDropdown$$ExternalSyntheticLambda1;-><init>(Landroid/widget/PopupMenu$OnMenuItemClickListener;[Landroid/view/MenuItem;)V

    invoke-static {p0, p1, v0, p2, v1}, Lcom/chimeragaming/pixelnavigator/ui/DarkDropdown;->show(Landroid/app/Activity;Landroid/view/View;[Ljava/lang/String;ILcom/chimeragaming/pixelnavigator/ui/DarkDropdown$OnSelect;)V

    .line 94
    return-void
.end method

.method public static showMenu(Landroid/app/Activity;Landroid/view/View;Landroid/widget/PopupMenu;Landroid/widget/PopupMenu$OnMenuItemClickListener;)V
    .locals 5

    .line 98
    invoke-virtual {p2}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/Menu;->size()I

    move-result v0

    .line 99
    new-array v1, v0, [Ljava/lang/String;

    .line 100
    new-array v2, v0, [Landroid/view/MenuItem;

    .line 101
    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_0

    .line 102
    invoke-virtual {p2}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object v4

    invoke-interface {v4, v3}, Landroid/view/Menu;->getItem(I)Landroid/view/MenuItem;

    move-result-object v4

    aput-object v4, v2, v3

    .line 103
    aget-object v4, v2, v3

    invoke-interface {v4}, Landroid/view/MenuItem;->getTitle()Ljava/lang/CharSequence;

    move-result-object v4

    invoke-interface {v4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v1, v3

    .line 101
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 105
    :cond_0
    new-instance p2, Lcom/chimeragaming/pixelnavigator/ui/DarkDropdown$$ExternalSyntheticLambda2;

    invoke-direct {p2, p3, v2}, Lcom/chimeragaming/pixelnavigator/ui/DarkDropdown$$ExternalSyntheticLambda2;-><init>(Landroid/widget/PopupMenu$OnMenuItemClickListener;[Landroid/view/MenuItem;)V

    const/4 p3, -0x1

    invoke-static {p0, p1, v1, p3, p2}, Lcom/chimeragaming/pixelnavigator/ui/DarkDropdown;->show(Landroid/app/Activity;Landroid/view/View;[Ljava/lang/String;ILcom/chimeragaming/pixelnavigator/ui/DarkDropdown$OnSelect;)V

    .line 107
    return-void
.end method
