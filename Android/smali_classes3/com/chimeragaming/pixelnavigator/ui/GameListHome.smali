.class public final Lcom/chimeragaming/pixelnavigator/ui/GameListHome;
.super Ljava/lang/Object;
.source "GameListHome.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Memory;,
        Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Games;,
        Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Row;
    }
.end annotation


# static fields
.field private static final BLUE:I

.field private static final LINE:I

.field private static final MEMORY:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/app/Activity;",
            "Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Memory;",
            ">;"
        }
    .end annotation
.end field

.field private static final MUTED:I

.field private static final WHITE:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 37
    const/16 v0, 0xf5

    const/16 v1, 0xfd

    const/16 v2, 0xee

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->WHITE:I

    const/16 v0, 0xad

    const/16 v1, 0xc3

    const/16 v2, 0x97

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->MUTED:I

    .line 38
    const/16 v0, 0xba

    const/16 v1, 0xef

    const/16 v2, 0x2f

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->BLUE:I

    const/16 v0, 0x30

    const/16 v1, 0x44

    const/16 v2, 0x1b

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->LINE:I

    .line 39
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->MEMORY:Ljava/util/WeakHashMap;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/app/Activity;I)I
    .locals 0

    .line 36
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->dp(Landroid/app/Activity;I)I

    move-result p0

    return p0
.end method

.method static synthetic access$100(Landroid/app/Activity;I)Landroid/graphics/drawable/GradientDrawable;
    .locals 0

    .line 36
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->box(Landroid/app/Activity;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200()I
    .locals 1

    .line 36
    sget v0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->WHITE:I

    return v0
.end method

.method static synthetic access$300(Landroid/app/Activity;Ljava/lang/String;II)Landroid/widget/TextView;
    .locals 0

    .line 36
    invoke-static {p0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->label(Landroid/app/Activity;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$400()I
    .locals 1

    .line 36
    sget v0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->MUTED:I

    return v0
.end method

.method static synthetic access$500()I
    .locals 1

    .line 36
    sget v0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->BLUE:I

    return v0
.end method

.method static synthetic access$600(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;Z)V
    .locals 0

    .line 36
    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->action(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;Z)V

    return-void
.end method

.method static synthetic access$700(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 36
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->systemAliases(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$800(Ljava/lang/String;)Z
    .locals 0

    .line 36
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->systemAbbreviation(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static action(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;Z)V
    .locals 4

    .line 62
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "gameCard"

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->profile:Ljava/lang/Object;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v2, v3}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 63
    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->profile:Ljava/lang/Object;

    const/4 v1, 0x3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {p1, v1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    .line 64
    if-eqz p2, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->performLongClick()Z

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->performClick()Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 65
    :goto_0
    goto :goto_1

    :catch_0
    move-exception p1

    const-string p2, "Could not open this game"

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p2, p1}, Lcom/chimeragaming/pixelnavigator/ui/ErrorExplainer;->show(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    .line 66
    :goto_1
    return-void
.end method

.method private static box(Landroid/app/Activity;I)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 47
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/16 p1, 0x8

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->dp(Landroid/app/Activity;I)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 p1, 0x1

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->dp(Landroid/app/Activity;I)I

    move-result p0

    sget p1, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->LINE:I

    invoke-virtual {v0, p0, p1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    return-object v0
.end method

.method public static create(Landroid/app/Activity;Ljava/util/List;)Landroid/view/View;
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;",
            ">;)",
            "Landroid/view/View;"
        }
    .end annotation

    .line 112
    move-object/from16 v0, p0

    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->MEMORY:Ljava/util/WeakHashMap;

    invoke-virtual {v1, v0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Memory;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Memory;

    invoke-direct {v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Memory;-><init>(Lcom/chimeragaming/pixelnavigator/ui/GameListHome$1;)V

    sget-object v3, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->MEMORY:Ljava/util/WeakHashMap;

    invoke-virtual {v3, v0, v1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    iget v3, v1, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Memory;->first:I

    iget v10, v1, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Memory;->top:I

    iget-object v11, v1, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Memory;->query:Ljava/lang/String;

    .line 113
    new-instance v12, Landroid/widget/LinearLayout;

    invoke-direct {v12, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x1

    invoke-virtual {v12, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const-string v5, "game_list_home"

    invoke-virtual {v12, v5}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    const/4 v5, 0x5

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->dp(Landroid/app/Activity;I)I

    move-result v6

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->dp(Landroid/app/Activity;I)I

    move-result v7

    const/4 v8, 0x0

    invoke-virtual {v12, v6, v8, v7, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    invoke-virtual {v12, v4}, Landroid/widget/LinearLayout;->setFocusableInTouchMode(Z)V

    .line 114
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v7, 0x10

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v9, 0x9

    invoke-static {v0, v9}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->dp(Landroid/app/Activity;I)I

    move-result v13

    invoke-virtual {v6, v8, v8, v8, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 115
    new-instance v13, Landroid/widget/LinearLayout;

    invoke-direct {v13, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v13, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v7, 0xc

    invoke-static {v0, v7}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->dp(Landroid/app/Activity;I)I

    move-result v7

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->dp(Landroid/app/Activity;I)I

    move-result v14

    invoke-virtual {v13, v7, v8, v14, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/4 v7, 0x6

    const/16 v14, 0x24

    const/16 v15, 0x15

    invoke-static {v7, v15, v14}, Landroid/graphics/Color;->rgb(III)I

    move-result v7

    invoke-static {v0, v7}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->box(Landroid/app/Activity;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v13, v7}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 116
    new-instance v7, Landroid/widget/ImageView;

    invoke-direct {v7, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const v14, 0x108004f

    invoke-virtual {v7, v14}, Landroid/widget/ImageView;->setImageResource(I)V

    sget v14, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->MUTED:I

    invoke-virtual {v7, v14}, Landroid/widget/ImageView;->setColorFilter(I)V

    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v2, 0x13

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->dp(Landroid/app/Activity;I)I

    move-result v15

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->dp(Landroid/app/Activity;I)I

    move-result v2

    invoke-direct {v14, v15, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v13, v7, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 117
    new-instance v2, Landroid/widget/EditText;

    invoke-direct {v2, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const-string v7, "game_list_search"

    invoke-virtual {v2, v7}, Landroid/widget/EditText;->setTag(Ljava/lang/Object;)V

    invoke-virtual {v2, v4}, Landroid/widget/EditText;->setSingleLine(Z)V

    const/high16 v7, 0x41600000    # 14.0f

    invoke-virtual {v2, v7}, Landroid/widget/EditText;->setTextSize(F)V

    sget v7, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->WHITE:I

    invoke-virtual {v2, v7}, Landroid/widget/EditText;->setTextColor(I)V

    sget v7, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->MUTED:I

    invoke-virtual {v2, v7}, Landroid/widget/EditText;->setHintTextColor(I)V

    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/ThorScreen;->bottomLayout(Landroid/app/Activity;)Z

    move-result v7

    if-eqz v7, :cond_1

    const-string v7, "Search games or systems"

    goto :goto_0

    :cond_1
    const-string v7, "Search games, families, or systems"

    :goto_0
    invoke-virtual {v2, v7}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    const-string v7, "Search games"

    invoke-virtual {v2, v7}, Landroid/widget/EditText;->setContentDescription(Ljava/lang/CharSequence;)V

    invoke-virtual {v2, v8}, Landroid/widget/EditText;->setBackgroundColor(I)V

    invoke-static {v0, v9}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->dp(Landroid/app/Activity;I)I

    move-result v7

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->dp(Landroid/app/Activity;I)I

    move-result v5

    invoke-virtual {v2, v7, v8, v5, v8}, Landroid/widget/EditText;->setPadding(IIII)V

    const v5, 0x80001

    invoke-virtual {v2, v5}, Landroid/widget/EditText;->setInputType(I)V

    const v5, 0x12000003

    invoke-virtual {v2, v5}, Landroid/widget/EditText;->setImeOptions(I)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x1

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v5, v8, v7, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v13, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 118
    const-string v5, "Clear"

    sget v14, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->BLUE:I

    const/16 v15, 0xb

    invoke-static {v0, v5, v15, v14}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->label(Landroid/app/Activity;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v14

    const/16 v5, 0x11

    invoke-virtual {v14, v5}, Landroid/widget/TextView;->setGravity(I)V

    const-string v5, "Clear game search"

    invoke-virtual {v14, v5}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v4, 0x2b

    invoke-static {v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->dp(Landroid/app/Activity;I)I

    move-result v4

    invoke-direct {v5, v4, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v13, v14, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v8, v7, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v13, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 119
    const-string v4, ""

    sget v5, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->MUTED:I

    invoke-static {v0, v4, v15, v5}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->label(Landroid/app/Activity;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v13

    const/16 v4, 0x15

    invoke-virtual {v13, v4}, Landroid/widget/TextView;->setGravity(I)V

    const/16 v4, 0x8

    invoke-static {v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->dp(Landroid/app/Activity;I)I

    move-result v5

    invoke-virtual {v13, v5, v8, v8, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v15, 0x4d

    invoke-static {v0, v15}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->dp(Landroid/app/Activity;I)I

    move-result v15

    invoke-direct {v5, v15, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v13, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v15, 0x36

    invoke-static {v0, v15}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->dp(Landroid/app/Activity;I)I

    move-result v15

    invoke-direct {v5, v7, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v12, v6, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 120
    new-instance v5, Landroid/widget/FrameLayout;

    invoke-direct {v5, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v12, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v15, Landroid/widget/ListView;

    invoke-direct {v15, v0}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    const-string v6, "game_list_rows"

    invoke-virtual {v15, v6}, Landroid/widget/ListView;->setTag(Ljava/lang/Object;)V

    const/4 v6, 0x0

    invoke-virtual {v15, v6}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v15, v8}, Landroid/widget/ListView;->setDividerHeight(I)V

    invoke-virtual {v15, v8}, Landroid/widget/ListView;->setClipToPadding(Z)V

    const/4 v6, 0x3

    invoke-static {v0, v6}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->dp(Landroid/app/Activity;I)I

    move-result v6

    invoke-virtual {v15, v8, v8, v6, v8}, Landroid/widget/ListView;->setPadding(IIII)V

    const/high16 v6, 0x2000000

    invoke-virtual {v15, v6}, Landroid/widget/ListView;->setScrollBarStyle(I)V

    const/4 v6, 0x1

    invoke-virtual {v15, v6}, Landroid/widget/ListView;->setVerticalScrollBarEnabled(Z)V

    invoke-virtual {v15, v8}, Landroid/widget/ListView;->setCacheColorHint(I)V

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v6, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v15, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 121
    const/16 v6, 0xf

    sget v9, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->MUTED:I

    const-string v4, "No games found\nTry another title, family, or system."

    invoke-static {v0, v4, v6, v9}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->label(Landroid/app/Activity;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v4

    const/16 v6, 0x11

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setGravity(I)V

    const-string v6, "game_list_empty"

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v6, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v4, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v15, v4}, Landroid/widget/ListView;->setEmptyView(Landroid/view/View;)V

    .line 122
    new-instance v9, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Games;

    move-object/from16 v4, p1

    invoke-direct {v9, v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Games;-><init>(Landroid/app/Activity;Ljava/util/List;)V

    invoke-virtual {v9, v11}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Games;->filter(Ljava/lang/String;)V

    invoke-virtual {v15, v9}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Games;->getCount()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " results"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v13, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v2, v11}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_2

    const/16 v8, 0x8

    :cond_2
    invoke-virtual {v14, v8}, Landroid/widget/TextView;->setVisibility(I)V

    .line 123
    new-instance v4, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$$ExternalSyntheticLambda0;

    invoke-direct {v4, v0, v9}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$$ExternalSyntheticLambda0;-><init>(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Games;)V

    invoke-virtual {v15, v4}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    new-instance v4, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$$ExternalSyntheticLambda1;

    invoke-direct {v4, v0, v9}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$$ExternalSyntheticLambda1;-><init>(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Games;)V

    invoke-virtual {v15, v4}, Landroid/widget/ListView;->setOnItemLongClickListener(Landroid/widget/AdapterView$OnItemLongClickListener;)V

    .line 124
    new-instance v4, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$1;

    invoke-direct {v4, v1}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$1;-><init>(Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Memory;)V

    invoke-virtual {v15, v4}, Landroid/widget/ListView;->setOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V

    .line 125
    new-instance v8, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$2;

    move-object v4, v8

    move-object v5, v1

    move-object v6, v9

    move-object v7, v13

    move-object v13, v8

    move-object v8, v14

    move-object/from16 v16, v9

    move-object v9, v15

    invoke-direct/range {v4 .. v9}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$2;-><init>(Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Memory;Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Games;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ListView;)V

    invoke-virtual {v2, v13}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 126
    new-instance v4, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$$ExternalSyntheticLambda2;

    invoke-direct {v4, v2}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$$ExternalSyntheticLambda2;-><init>(Landroid/widget/EditText;)V

    invoke-virtual {v14, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v4, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$$ExternalSyntheticLambda3;

    invoke-direct {v4, v0, v2, v12}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$$ExternalSyntheticLambda3;-><init>(Landroid/app/Activity;Landroid/widget/EditText;Landroid/widget/LinearLayout;)V

    invoke-virtual {v2, v4}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 127
    invoke-virtual {v12}, Landroid/widget/LinearLayout;->requestFocus()Z

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$$ExternalSyntheticLambda4;

    move-object v4, v0

    move-object v6, v11

    move-object v7, v15

    move v8, v3

    move-object/from16 v9, v16

    invoke-direct/range {v4 .. v10}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$$ExternalSyntheticLambda4;-><init>(Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Memory;Ljava/lang/String;Landroid/widget/ListView;ILcom/chimeragaming/pixelnavigator/ui/GameListHome$Games;I)V

    invoke-virtual {v15, v0}, Landroid/widget/ListView;->post(Ljava/lang/Runnable;)Z

    return-object v12
.end method

.method private static dp(Landroid/app/Activity;I)I
    .locals 0

    .line 42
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

.method static handleBack(Landroid/app/Activity;)Z
    .locals 2

    .line 129
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    const-string v0, "game_list_search"

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p0

    instance-of v0, p0, Landroid/widget/EditText;

    if-eqz v0, :cond_1

    move-object v0, p0

    check-cast v0, Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-interface {v1}, Landroid/text/Editable;->length()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p0}, Landroid/view/View;->clearFocus()V

    const/4 p0, 0x1

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method private static label(Landroid/app/Activity;Ljava/lang/String;II)Landroid/widget/TextView;
    .locals 1

    .line 44
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    int-to-float p0, p2

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 p0, 0x10

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setGravity(I)V

    return-object v0
.end method

.method static synthetic lambda$create$0(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Games;Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    .line 123
    invoke-virtual {p1, p4}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Games;->getItem(I)Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;

    move-result-object p1

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->action(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;Z)V

    return-void
.end method

.method static synthetic lambda$create$1(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Games;Landroid/widget/AdapterView;Landroid/view/View;IJ)Z
    .locals 0

    .line 123
    invoke-virtual {p1, p4}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Games;->getItem(I)Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;

    move-result-object p1

    const/4 p2, 0x1

    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->action(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;Z)V

    return p2
.end method

.method static synthetic lambda$create$2(Landroid/widget/EditText;Landroid/view/View;)V
    .locals 0

    .line 126
    const-string p1, ""

    invoke-virtual {p0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic lambda$create$3(Landroid/app/Activity;Landroid/widget/EditText;Landroid/widget/LinearLayout;Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 126
    const/4 p3, 0x3

    const/4 p5, 0x0

    if-eq p4, p3, :cond_0

    return p5

    :cond_0
    const-string p3, "input_method"

    invoke-virtual {p0, p3}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {p1}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object p3

    invoke-virtual {p0, p3, p5}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    invoke-virtual {p1}, Landroid/widget/EditText;->clearFocus()V

    invoke-virtual {p2}, Landroid/widget/LinearLayout;->requestFocus()Z

    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$create$4(Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Memory;Ljava/lang/String;Landroid/widget/ListView;ILcom/chimeragaming/pixelnavigator/ui/GameListHome$Games;I)V
    .locals 0

    .line 127
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Memory;->query:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-virtual {p4}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Games;->getCount()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    const/4 p1, 0x0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-static {p3, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-virtual {p2, p0, p5}, Landroid/widget/ListView;->setSelectionFromTop(II)V

    :cond_0
    return-void
.end method

.method static normalize(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 49
    sget-object v0, Ljava/text/Normalizer$Form;->NFD:Ljava/text/Normalizer$Form;

    invoke-static {p0, v0}, Ljava/text/Normalizer;->normalize(Ljava/lang/CharSequence;Ljava/text/Normalizer$Form;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\\p{M}+"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "[^\\p{L}\\p{N}]+"

    const-string v1, " "

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static systemAbbreviation(Ljava/lang/String;)Z
    .locals 1

    .line 59
    const-string v0, "nes"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "fc"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "gb"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "gbc"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "gba"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "ps1"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "psx"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "psone"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "ps2"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method private static systemAliases(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 51
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 52
    const-string v0, "nes"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    const-string v0, "famicom"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    const-string v0, "nintendo entertainment system"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_4

    .line 53
    :cond_0
    const-string v0, "gba"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    const-string v1, "game boy advance"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_3

    .line 54
    :cond_1
    const-string v0, "gb"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    const-string v0, "gbc"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    const-string v0, "game boy"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    const-string v0, "game boy color"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_2

    .line 55
    :cond_2
    const-string v0, "ps1"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    const-string v0, "psx"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    const-string v0, "playstation"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_1

    .line 56
    :cond_3
    const-string v0, "ps2"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "playstation 2"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4

    goto :goto_0

    .line 57
    :cond_4
    const-string p0, ""

    return-object p0

    .line 56
    :cond_5
    :goto_0
    return-object v0

    .line 55
    :cond_6
    :goto_1
    const-string p0, "ps1 psx psone"

    return-object p0

    .line 54
    :cond_7
    :goto_2
    const-string p0, "gb gbc"

    return-object p0

    .line 53
    :cond_8
    :goto_3
    return-object v0

    .line 52
    :cond_9
    :goto_4
    const-string p0, "nes famicom fc"

    return-object p0
.end method
