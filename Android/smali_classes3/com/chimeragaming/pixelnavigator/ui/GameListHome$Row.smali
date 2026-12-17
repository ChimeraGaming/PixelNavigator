.class final Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Row;
.super Ljava/lang/Object;
.source "GameListHome.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/GameListHome;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Row"
.end annotation


# instance fields
.field boundId:Ljava/lang/String;

.field cover:Landroid/widget/FrameLayout;

.field details:Landroid/widget/TextView;

.field options:Landroid/widget/TextView;

.field time:Landroid/widget/TextView;

.field title:Landroid/widget/TextView;

.field view:Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>(Landroid/app/Activity;Z)V
    .locals 12

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 70
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Row;->view:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Row;->view:Landroid/widget/LinearLayout;

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Row;->view:Landroid/widget/LinearLayout;

    const/16 v2, 0xa

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->access$000(Landroid/app/Activity;I)I

    move-result v3

    const/4 v4, 0x7

    invoke-static {p1, v4}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->access$000(Landroid/app/Activity;I)I

    move-result v5

    const/4 v6, 0x5

    invoke-static {p1, v6}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->access$000(Landroid/app/Activity;I)I

    move-result v7

    invoke-static {p1, v4}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->access$000(Landroid/app/Activity;I)I

    move-result v4

    invoke-virtual {v0, v3, v5, v7, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 71
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Row;->view:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/AbsListView$LayoutParams;

    if-eqz p2, :cond_0

    const/16 v4, 0x4d

    goto :goto_0

    :cond_0
    const/16 v4, 0x53

    :goto_0
    invoke-static {p1, v4}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->access$000(Landroid/app/Activity;I)I

    move-result v4

    const/4 v5, -0x1

    invoke-direct {v3, v5, v4}, Landroid/widget/AbsListView$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 72
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Row;->view:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/graphics/drawable/RippleDrawable;

    const/16 v4, 0x3a

    const/16 v7, 0x52

    const/16 v8, 0x14

    invoke-static {v8, v4, v7}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    invoke-static {v4}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v4

    const/16 v7, 0x1e

    const/16 v8, 0x11

    invoke-static {v6, v8, v7}, Landroid/graphics/Color;->rgb(III)I

    move-result v7

    invoke-static {p1, v7}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->access$100(Landroid/app/Activity;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    const/4 v9, 0x0

    invoke-direct {v3, v4, v7, v9}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 73
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Row;->cover:Landroid/widget/FrameLayout;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Row;->view:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Row;->cover:Landroid/widget/FrameLayout;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v7, 0x3b

    if-eqz p2, :cond_1

    const/16 v9, 0x35

    goto :goto_1

    :cond_1
    move v9, v7

    :goto_1
    invoke-static {p1, v9}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->access$000(Landroid/app/Activity;I)I

    move-result v9

    if-eqz p2, :cond_2

    goto :goto_2

    :cond_2
    const/16 v7, 0x41

    :goto_2
    invoke-static {p1, v7}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->access$000(Landroid/app/Activity;I)I

    move-result v7

    invoke-direct {v4, v9, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 74
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v4, 0xc

    invoke-static {p1, v4}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->access$000(Landroid/app/Activity;I)I

    move-result v4

    const/16 v7, 0x8

    invoke-static {p1, v7}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->access$000(Landroid/app/Activity;I)I

    move-result v9

    const/4 v10, 0x0

    invoke-virtual {v0, v4, v10, v9, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 75
    if-eqz p2, :cond_3

    const/16 v1, 0xe

    :cond_3
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->access$200()I

    move-result v4

    const-string v9, ""

    invoke-static {p1, v9, v1, v4}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->access$300(Landroid/app/Activity;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Row;->title:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Row;->title:Landroid/widget/TextView;

    sget-object v4, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v1, v4, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Row;->title:Landroid/widget/TextView;

    const/4 v4, 0x2

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setMaxLines(I)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Row;->title:Landroid/widget/TextView;

    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Row;->title:Landroid/widget/TextView;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    invoke-direct {v4, v5, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 76
    if-eqz p2, :cond_4

    goto :goto_3

    :cond_4
    const/16 v2, 0xb

    :goto_3
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->access$400()I

    move-result v1

    invoke-static {p1, v9, v2, v1}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->access$300(Landroid/app/Activity;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Row;->details:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Row;->details:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Row;->details:Landroid/widget/TextView;

    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v5, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v2, 0x4

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->access$000(Landroid/app/Activity;I)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Row;->details:Landroid/widget/TextView;

    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 77
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Row;->view:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v2, v10, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 78
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0x15

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 79
    if-eqz p2, :cond_5

    goto :goto_4

    :cond_5
    const/16 v7, 0x9

    :goto_4
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->access$400()I

    move-result v1

    const-string v2, "PLAYTIME"

    invoke-static {p1, v2, v7, v1}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->access$300(Landroid/app/Activity;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setGravity(I)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v5, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 80
    if-eqz p2, :cond_6

    const/16 v1, 0xd

    goto :goto_5

    :cond_6
    const/16 v1, 0xf

    :goto_5
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->access$500()I

    move-result v2

    invoke-static {p1, v9, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->access$300(Landroid/app/Activity;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Row;->time:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Row;->time:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Row;->time:Landroid/widget/TextView;

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setGravity(I)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Row;->time:Landroid/widget/TextView;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v5, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Row;->view:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz p2, :cond_7

    const/16 p2, 0x4b

    goto :goto_6

    :cond_7
    const/16 p2, 0x58

    :goto_6
    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->access$000(Landroid/app/Activity;I)I

    move-result p2

    invoke-direct {v2, p2, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 81
    const/16 p2, 0x16

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->access$400()I

    move-result v0

    const-string v1, "..."

    invoke-static {p1, v1, p2, v0}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->access$300(Landroid/app/Activity;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p2

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Row;->options:Landroid/widget/TextView;

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Row;->options:Landroid/widget/TextView;

    invoke-virtual {p2, v8}, Landroid/widget/TextView;->setGravity(I)V

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Row;->options:Landroid/widget/TextView;

    invoke-virtual {p2, v10}, Landroid/widget/TextView;->setFocusable(Z)V

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Row;->view:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Row;->options:Landroid/widget/TextView;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v2, 0x28

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->access$000(Landroid/app/Activity;I)I

    move-result p1

    invoke-direct {v1, p1, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 82
    return-void
.end method

.method static synthetic lambda$bind$0(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;Landroid/view/View;)V
    .locals 0

    .line 91
    const/4 p2, 0x1

    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->access$600(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;Z)V

    return-void
.end method


# virtual methods
.method bind(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;)V
    .locals 4

    .line 84
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Row;->title:Landroid/widget/TextView;

    iget-object v1, p2, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->name:Ljava/lang/String;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/LibraryOrder;->cardName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Row;->details:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "COMING_SOON"

    iget-object v3, p2, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->support:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, "Coming soon"

    goto :goto_0

    :cond_0
    iget-object v2, p2, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->category:Ljava/lang/String;

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->familyName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " | "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p2, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->system:Ljava/lang/String;

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->systemName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Row;->time:Landroid/widget/TextView;

    iget-wide v1, p2, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->playtime:J

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/GamePlaytime;->compactDuration(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Row;->time:Landroid/widget/TextView;

    iget-wide v1, p2, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->playtime:J

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/GamePlaytime;->readableDuration(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 85
    iget-object v0, p2, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->id:Ljava/lang/String;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Row;->boundId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 86
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Row;->cover:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 87
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "gameBoxArt"

    iget-object v2, p2, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->profile:Ljava/lang/Object;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    iget-object v1, p2, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->profile:Ljava/lang/Object;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 88
    goto :goto_1

    :catch_0
    move-exception v0

    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iget v1, p2, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->cover:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    iget-object v1, p2, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->id:Ljava/lang/String;

    iget-object v2, p2, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->name:Ljava/lang/String;

    invoke-static {p1, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->wrap(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 89
    :goto_1
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Row;->cover:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p2, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->id:Ljava/lang/String;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Row;->boundId:Ljava/lang/String;

    .line 91
    :cond_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Row;->options:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Options for "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p2, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Row;->options:Landroid/widget/TextView;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Row$$ExternalSyntheticLambda0;

    invoke-direct {v1, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Row$$ExternalSyntheticLambda0;-><init>(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Row;->view:Landroid/widget/LinearLayout;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p2, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p2, p2, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->system:Ljava/lang/String;

    invoke-static {p2}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->systemName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 92
    return-void
.end method
