.class public final Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;
.super Ljava/lang/Object;
.source "RetroAchievementsLink.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$Badge;,
        Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$Store;
    }
.end annotation


# static fields
.field private static final OWNED:[Ljava/lang/String;

.field private static final PREFS:Ljava/lang/String; = "pixelnavigator_achievements"

.field private static final REFRESHING:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private static final WORKER:Ljava/util/concurrent/ExecutorService;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 21
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->WORKER:Ljava/util/concurrent/ExecutorService;

    .line 22
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->REFRESHING:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 23
    const-string v0, "pixelnavigator-wizardry.cfg"

    const-string v1, "pixelnavigator-dragon-quest-iv.cfg"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->OWNED:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/content/Context;)Ljava/lang/String;
    .locals 0

    .line 19
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->status(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Landroid/content/Context;)Z
    .locals 0

    .line 19
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->verified(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$200(Landroid/content/Context;I)I
    .locals 0

    .line 19
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->dp(Landroid/content/Context;I)I

    move-result p0

    return p0
.end method

.method static synthetic access$300()[Ljava/lang/String;
    .locals 1

    .line 19
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->OWNED:[Ljava/lang/String;

    return-object v0
.end method

.method static accountConfig(Landroid/content/Context;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 132
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->target(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$Store;

    invoke-direct {v1, p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$Store;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 133
    iget-object p0, v1, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$Store;->main:Ljava/lang/String;

    invoke-virtual {v1, p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$Store;->read(Ljava/lang/String;)[B

    move-result-object p0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/Dq4RendererPolicy;->text([B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static attachSettings(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .locals 16

    .line 42
    move-object/from16 v0, p0

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v3, 0xc

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->dp(Landroid/content/Context;I)I

    move-result v4

    const/16 v5, 0x8

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->dp(Landroid/content/Context;I)I

    move-result v8

    invoke-virtual {v1, v4, v6, v7, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 43
    const-string v4, "retroachievements_settings"

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->badge(Landroid/app/Activity;)Landroid/view/View;

    move-result-object v4

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v7, 0x34

    invoke-static {v0, v7}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->dp(Landroid/content/Context;I)I

    move-result v7

    const/16 v8, 0x2c

    invoke-static {v0, v8}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->dp(Landroid/content/Context;I)I

    move-result v8

    invoke-direct {v6, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 44
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v6, 0x1

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->dp(Landroid/content/Context;I)I

    move-result v3

    const/4 v7, 0x0

    invoke-virtual {v4, v3, v7, v7, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 45
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v8, "RetroAchievements"

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v8, 0x41800000    # 16.0f

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v8, -0x1

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 46
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v9, "retroachievements_detail"

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->status(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v9, 0xc5

    const/16 v10, 0xa6

    const/16 v11, 0xb4

    invoke-static {v10, v11, v9}, Landroid/graphics/Color;->rgb(III)I

    move-result v9

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v9, 0x41500000    # 13.0f

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 47
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v10, -0x2

    invoke-direct {v3, v7, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v4, "retroachievements_action"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->verified(Landroid/content/Context;)Z

    move-result v4

    if-eqz v4, :cond_0

    const-string v4, "ACCOUNT"

    goto :goto_0

    :cond_0
    const-string v4, "SIGN IN"

    :goto_0
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v4, 0x41400000    # 12.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v9, 0xc2

    const/16 v12, 0xed

    invoke-static {v2, v9, v12}, Landroid/graphics/Color;->rgb(III)I

    move-result v13

    invoke-virtual {v3, v13}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 48
    new-instance v13, Landroid/widget/LinearLayout;

    invoke-direct {v13, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const v14, 0x800005

    invoke-virtual {v13, v14}, Landroid/widget/LinearLayout;->setGravity(I)V

    invoke-virtual {v13, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 49
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    new-instance v15, Landroid/widget/TextView;

    invoke-direct {v15, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v5, "retroachievements_counter"

    invoke-virtual {v15, v5}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    invoke-virtual {v15, v14}, Landroid/widget/TextView;->setGravity(I)V

    invoke-static {v2, v9, v12}, Landroid/graphics/Color;->rgb(III)I

    move-result v5

    invoke-virtual {v15, v5}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v15, v4}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v5, 0x2

    invoke-virtual {v15, v5}, Landroid/widget/TextView;->setMaxLines(I)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v8, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v13, v15, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v13, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v5, "retroachievements_sign_out"

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    const-string v5, "SIGN OUT"

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-static {v2, v9, v12}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v2, 0x15

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setGravity(I)V

    const/16 v2, 0x20

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setMinHeight(I)V

    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->verified(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_2

    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsWeb;->linked(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    const/16 v5, 0x8

    goto :goto_2

    :cond_2
    :goto_1
    move v5, v7

    :goto_2
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setVisibility(I)V

    invoke-virtual {v13, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda23;

    invoke-direct {v2, v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda23;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v0, v11}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-direct {v2, v3, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v13, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 50
    invoke-static {v0, v15}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->summary(Landroid/app/Activity;Landroid/widget/TextView;)V

    .line 51
    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda24;

    invoke-direct {v2, v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda24;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v8, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    move-object/from16 v2, p1

    invoke-virtual {v2, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 52
    return-void
.end method

.method public static badge(Landroid/app/Activity;)Landroid/view/View;
    .locals 2

    .line 32
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$Badge;

    invoke-direct {v0, p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$Badge;-><init>(Landroid/app/Activity;)V

    const-string v1, "retroachievements_status"

    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$Badge;->setTag(Ljava/lang/Object;)V

    .line 33
    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda1;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$Badge;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$Badge;->setFocusable(Z)V

    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$Badge;->setClickable(Z)V

    .line 34
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->refresh(Landroid/app/Activity;)V

    return-object v0
.end method

.method private static button(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/Button;
    .locals 3

    .line 89
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x41500000    # 13.0f

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setTextSize(F)V

    const/16 p1, 0xc2

    const/16 v1, 0xed

    const/16 v2, 0x10

    invoke-static {v2, p1, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setTextColor(I)V

    const/4 p1, 0x6

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->dp(Landroid/content/Context;I)I

    move-result p0

    const/4 p1, 0x0

    invoke-virtual {v0, v1, p1, p0, p1}, Landroid/widget/Button;->setPadding(IIII)V

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setMinWidth(I)V

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setMinimumWidth(I)V

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setBackgroundColor(I)V

    return-object v0
.end method

.method private static confirmSignOut(Landroid/app/Activity;)V
    .locals 3

    .line 91
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "Sign out of RetroAchievements?"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "CANCEL"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda3;-><init>(Landroid/app/Activity;)V

    const-string p0, "SIGN OUT"

    invoke-virtual {v0, p0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/PopupTheme;->show(Landroid/app/Dialog;)V

    .line 92
    return-void
.end method

.method private static dp(Landroid/content/Context;I)I
    .locals 0

    .line 169
    int-to-float p1, p1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method public static headerBadge(Landroid/app/Activity;)Landroid/view/View;
    .locals 1

    .line 37
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->badge(Landroid/app/Activity;)Landroid/view/View;

    move-result-object p0

    check-cast p0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$Badge;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$Badge;->compact:Z

    return-object p0
.end method

.method private static input(Landroid/app/Activity;Ljava/lang/String;Z)Landroid/widget/EditText;
    .locals 2

    .line 88
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    const/4 p0, -0x1

    invoke-virtual {v0, p0}, Landroid/widget/EditText;->setTextColor(I)V

    const/16 p0, 0xb4

    const/16 p1, 0xc5

    const/16 v1, 0xa6

    invoke-static {v1, p0, p1}, Landroid/graphics/Color;->rgb(III)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/widget/EditText;->setHintTextColor(I)V

    const/high16 p0, 0x41400000    # 12.0f

    invoke-virtual {v0, p0}, Landroid/widget/EditText;->setTextSize(F)V

    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Landroid/widget/EditText;->setSingleLine(Z)V

    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setSaveEnabled(Z)V

    if-eqz p2, :cond_0

    const/16 p1, 0x80

    goto :goto_0

    :cond_0
    const/16 p1, 0x90

    :goto_0
    or-int/2addr p0, p1

    invoke-virtual {v0, p0}, Landroid/widget/EditText;->setInputType(I)V

    return-object v0
.end method

.method private static key(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 31
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "."

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$attachSettings$1(Landroid/app/Activity;Landroid/view/View;)V
    .locals 0

    .line 49
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->confirmSignOut(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic lambda$attachSettings$2(Landroid/app/Activity;Landroid/view/View;)V
    .locals 0

    .line 51
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->show(Landroid/app/Activity;)Landroid/app/Dialog;

    return-void
.end method

.method static synthetic lambda$badge$0(Landroid/app/Activity;Landroid/view/View;)V
    .locals 0

    .line 33
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->show(Landroid/app/Activity;)Landroid/app/Dialog;

    return-void
.end method

.method static synthetic lambda$confirmSignOut$19(Landroid/app/Activity;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 91
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->signOut(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic lambda$refresh$23(Landroid/app/Activity;)V
    .locals 0

    .line 114
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->update(Landroid/view/View;)V

    return-void
.end method

.method static synthetic lambda$refresh$24(Landroid/app/Activity;)V
    .locals 18

    .line 103
    move-object/from16 v1, p0

    const-string v2, "status"

    const-string v3, "verified"

    const/4 v4, 0x0

    :try_start_0
    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->target(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_4
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v0, :cond_0

    .line 114
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->REFRESHING:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda14;

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda14;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 103
    return-void

    :cond_0
    :try_start_1
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$Store;

    invoke-direct {v0, v1, v5}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$Store;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-static {v1, v5, v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->synchronize(Landroid/content/Context;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$Store;)Ljava/lang/String;

    move-result-object v6

    .line 104
    invoke-static {v6}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsPolicy;->fingerprint(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v6}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsPolicy;->enabled(Ljava/lang/String;)Z

    move-result v8

    invoke-static {v6}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsPolicy;->account(Ljava/lang/String;)Z

    move-result v0

    .line 105
    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v9

    invoke-static {v5, v3}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->key(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-interface {v9, v10, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v9
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_4
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const-string v11, ""

    const-string v12, "verified_fingerprint"

    if-eqz v9, :cond_1

    :try_start_2
    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v9

    invoke-static {v5, v12}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->key(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-interface {v9, v13, v11}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1

    const/4 v9, 0x1

    goto :goto_0

    :cond_1
    move v9, v4

    .line 106
    :goto_0
    if-nez v8, :cond_2

    const-string v13, "Achievements switched off"

    goto :goto_1

    :cond_2
    if-nez v0, :cond_3

    const-string v13, "Not signed in"

    goto :goto_1

    :cond_3
    const-string v13, "Account saved; launch a supported game to sign in"
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_4
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 107
    :goto_1
    if-eqz v8, :cond_7

    if-eqz v0, :cond_7

    :try_start_3
    invoke-static {v6}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsPolicy;->token(Ljava/lang/String;)Z

    move-result v0
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz v0, :cond_7

    .line 108
    const-string v0, "verified_at"

    if-eqz v9, :cond_4

    :try_start_4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v10

    invoke-static {v5, v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->key(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    move-object/from16 v16, v2

    const-wide/16 v1, 0x0

    :try_start_5
    invoke-interface {v10, v4, v1, v2}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v1
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_3
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    sub-long/2addr v14, v1

    const-wide/32 v1, 0x927c0

    cmp-long v1, v14, v1

    if-lez v1, :cond_5

    goto :goto_2

    :cond_4
    move-object/from16 v16, v2

    :goto_2
    :try_start_6
    invoke-static {v6}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->verify(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_5

    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-static {v5, v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->key(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    invoke-interface {v1, v0, v14, v15}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_0
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_3
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    goto :goto_3

    :catch_0
    move-exception v0

    :try_start_7
    const-string v13, "Account saved; could not verify online"

    const/4 v9, 0x0

    .line 109
    :cond_5
    :goto_3
    if-eqz v9, :cond_6

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Signed in as "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "cheevos_username"

    invoke-static {v6, v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsPolicy;->value(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    goto :goto_4

    .line 110
    :cond_6
    const-string v0, "online"

    invoke-virtual {v13, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_8

    const-string v13, "Sign in again"

    goto :goto_4

    .line 113
    :catch_1
    move-exception v0

    move-object/from16 v16, v2

    goto :goto_7

    .line 107
    :cond_7
    move-object/from16 v16, v2

    .line 112
    :cond_8
    :goto_4
    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-static {v5, v3}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->key(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v9, :cond_9

    if-eqz v8, :cond_9

    const/4 v10, 0x1

    goto :goto_5

    :cond_9
    const/4 v10, 0x0

    :goto_5
    invoke-interface {v0, v1, v10}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-static {v5, v12}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->key(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v9, :cond_a

    goto :goto_6

    :cond_a
    move-object v7, v11

    :goto_6
    invoke-interface {v0, v1, v7}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_3
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    move-object/from16 v1, v16

    :try_start_8
    invoke-static {v5, v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->key(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2, v13}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_2
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 114
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->REFRESHING:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda14;

    move-object/from16 v2, p0

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda14;-><init>(Landroid/app/Activity;)V

    goto :goto_9

    .line 113
    :catch_2
    move-exception v0

    move-object/from16 v2, p0

    goto :goto_8

    .line 114
    :catchall_0
    move-exception v0

    move-object/from16 v2, p0

    goto :goto_a

    .line 113
    :catch_3
    move-exception v0

    :goto_7
    move-object/from16 v2, p0

    move-object/from16 v1, v16

    goto :goto_8

    .line 114
    :catchall_1
    move-exception v0

    move-object v2, v1

    goto :goto_a

    .line 113
    :catch_4
    move-exception v0

    move-object/from16 v17, v2

    move-object v2, v1

    move-object/from16 v1, v17

    :goto_8
    :try_start_9
    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->target(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v4

    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->key(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x0

    invoke-interface {v4, v3, v5}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->key(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Link RetroArch\'s folder to check your account"

    invoke-interface {v3, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    .line 114
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->REFRESHING:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda14;

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda14;-><init>(Landroid/app/Activity;)V

    :goto_9
    invoke-virtual {v2, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    :catchall_2
    move-exception v0

    :goto_a
    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->REFRESHING:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda14;

    invoke-direct {v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda14;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v2, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    throw v0
.end method

.method static synthetic lambda$show$3()V
    .locals 0

    .line 58
    return-void
.end method

.method static synthetic lambda$signIn$10(Landroid/widget/TextView;)V
    .locals 1

    .line 78
    const-string v0, "Could not verify the Web API key. Check it and your connection."

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic lambda$signIn$11(Landroid/widget/Button;)V
    .locals 1

    .line 78
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/widget/Button;->setEnabled(Z)V

    return-void
.end method

.method static synthetic lambda$signIn$12(Landroid/app/Dialog;Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Landroid/widget/TextView;Landroid/widget/EditText;Landroid/widget/Button;)V
    .locals 1

    .line 78
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    new-instance p0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda15;

    invoke-direct {p0, p6}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda15;-><init>(Landroid/widget/Button;)V

    invoke-virtual {p1, p0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    :cond_0
    :try_start_1
    invoke-static {p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsWeb;->verifyAndSave(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    new-instance p2, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda16;

    invoke-direct {p2, p0, p4, p5, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda16;-><init>(Landroid/app/Dialog;Landroid/widget/TextView;Landroid/widget/EditText;Landroid/app/Activity;)V

    invoke-virtual {p1, p2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    new-instance p0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda15;

    invoke-direct {p0, p6}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda15;-><init>(Landroid/widget/Button;)V

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_1

    :catch_0
    move-exception p0

    :try_start_2
    new-instance p0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda17;

    invoke-direct {p0, p4}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda17;-><init>(Landroid/widget/TextView;)V

    invoke-virtual {p1, p0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    new-instance p0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda15;

    invoke-direct {p0, p6}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda15;-><init>(Landroid/widget/Button;)V

    :goto_0
    invoke-virtual {p1, p0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    :goto_1
    new-instance p2, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda15;

    invoke-direct {p2, p6}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda15;-><init>(Landroid/widget/Button;)V

    invoke-virtual {p1, p2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    throw p0
.end method

.method static synthetic lambda$signIn$13(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/Button;Landroid/app/Dialog;Landroid/app/Activity;Landroid/view/View;)V
    .locals 8

    .line 78
    invoke-virtual {p0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_1

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const-string p0, ""

    invoke-virtual {p1, p0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const/4 p0, 0x0

    invoke-virtual {p3, p0}, Landroid/widget/Button;->setEnabled(Z)V

    const-string p0, "Verifying Web API key..."

    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    sget-object p0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->WORKER:Ljava/util/concurrent/ExecutorService;

    new-instance p6, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda13;

    move-object v0, p6

    move-object v1, p4

    move-object v2, p5

    move-object v5, p2

    move-object v6, p1

    move-object v7, p3

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda13;-><init>(Landroid/app/Dialog;Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Landroid/widget/TextView;Landroid/widget/EditText;Landroid/widget/Button;)V

    invoke-interface {p0, p6}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void

    :cond_1
    :goto_0
    const-string p0, "Enter your username and Web API key."

    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic lambda$signIn$14(Landroid/widget/TextView;Ljava/lang/String;Landroid/widget/EditText;Landroid/widget/TextView;Landroid/app/Activity;)V
    .locals 2

    .line 83
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Signed in as "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p2, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const-string p0, "Signed in to RetroArch."

    invoke-virtual {p3, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p4}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->update(Landroid/view/View;)V

    return-void
.end method

.method static synthetic lambda$signIn$15(Landroid/widget/TextView;)V
    .locals 1

    .line 84
    const-string v0, "Could not sign in. Check your username, password, connection and RetroArch folder access."

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic lambda$signIn$16(Landroid/widget/Button;)V
    .locals 1

    .line 84
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/widget/Button;->setEnabled(Z)V

    return-void
.end method

.method static synthetic lambda$signIn$17(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Landroid/app/Dialog;Landroid/widget/TextView;Landroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/Button;)V
    .locals 10

    .line 80
    move-object v7, p0

    move-object v0, p1

    move-object/from16 v8, p7

    :try_start_0
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->target(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$Store;

    invoke-direct {v2, p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$Store;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$Store;->main:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$Store;->read(Ljava/lang/String;)[B

    move-result-object v3

    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/ui/Dq4RendererPolicy;->text([B)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_3

    const/4 v4, 0x0

    move-object v5, p2

    invoke-static {p1, p2, v4}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->request(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "Success"

    const/4 v6, 0x0

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_2

    const-string v5, "Token"

    const-string v9, ""

    invoke-virtual {v4, v5, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v9, "User"

    invoke-virtual {v4, v9, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1

    invoke-virtual {p3}, Landroid/app/Dialog;->isShowing()Z

    move-result v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v4, :cond_0

    .line 84
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda20;

    invoke-direct {v0, v8}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda20;-><init>(Landroid/widget/Button;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 80
    return-void

    .line 81
    :cond_0
    :try_start_1
    const-string v4, "cheevos_enable"

    const-string v9, "true"

    invoke-static {v3, v4, v9}, Lcom/chimeragaming/pixelnavigator/ui/Dq4RendererPolicy;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "cheevos_username"

    invoke-static {v3, v4, v0}, Lcom/chimeragaming/pixelnavigator/ui/Dq4RendererPolicy;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "cheevos_token"

    invoke-static {v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/Dq4RendererPolicy;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "cheevos_password"

    const-string v5, ""

    invoke-static {v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/Dq4RendererPolicy;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 82
    const-class v4, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;

    monitor-enter v4
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$Store;->names()Ljava/util/List;

    move-result-object v5

    invoke-static {v2, v5, v3}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsPolicy;->synchronize(Lcom/chimeragaming/pixelnavigator/ui/Dq4RendererPolicy$Store;Ljava/util/List;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v5, "initialized"

    invoke-static {v1, v5}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->key(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/4 v9, 0x1

    invoke-interface {v2, v5, v9}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v5, "pending"

    invoke-static {v1, v5}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->key(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v5, v6}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v5, "verified"

    invoke-static {v1, v5}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->key(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v5, v9}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v5, "verified_fingerprint"

    invoke-static {v1, v5}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->key(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsPolicy;->fingerprint(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v5, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "verified_at"

    invoke-static {v1, v3}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->key(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-interface {v2, v3, v5, v6}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "display_user"

    invoke-static {v1, v3}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->key(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "status"

    invoke-static {v1, v3}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->key(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Signed in as "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v1, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    monitor-exit v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 83
    :try_start_3
    new-instance v9, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda21;

    move-object v1, v9

    move-object v2, p4

    move-object v3, v0

    move-object v4, p5

    move-object/from16 v5, p6

    move-object v6, p0

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda21;-><init>(Landroid/widget/TextView;Ljava/lang/String;Landroid/widget/EditText;Landroid/widget/TextView;Landroid/app/Activity;)V

    invoke-virtual {p0, v9}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 84
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda20;

    invoke-direct {v0, v8}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda20;-><init>(Landroid/widget/Button;)V

    goto :goto_1

    .line 82
    :catchall_0
    move-exception v0

    :try_start_4
    monitor-exit v4
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :try_start_5
    throw v0

    .line 80
    :cond_1
    new-instance v0, Ljava/io/IOException;

    const-string v1, "No login token"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    :goto_0
    throw v0

    :cond_2
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid credentials"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    new-instance v0, Ljava/io/IOException;

    const-string v1, "RetroArch folder missing"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_0

    .line 84
    :catchall_1
    move-exception v0

    goto :goto_2

    :catch_0
    move-exception v0

    :try_start_6
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda22;

    move-object/from16 v1, p6

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda22;-><init>(Landroid/widget/TextView;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda20;

    invoke-direct {v0, v8}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda20;-><init>(Landroid/widget/Button;)V

    :goto_1
    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    :goto_2
    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda20;

    invoke-direct {v1, v8}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda20;-><init>(Landroid/widget/Button;)V

    invoke-virtual {p0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    throw v0
.end method

.method static synthetic lambda$signIn$18(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/Button;Landroid/app/Activity;Landroid/app/Dialog;Landroid/widget/TextView;Landroid/view/View;)V
    .locals 11

    .line 79
    move-object v7, p2

    invoke-virtual {p0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, ""

    move-object v1, p1

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const/4 v0, 0x0

    move-object v8, p3

    invoke-virtual {p3, v0}, Landroid/widget/Button;->setEnabled(Z)V

    const-string v0, "Signing in..."

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 80
    sget-object v9, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->WORKER:Ljava/util/concurrent/ExecutorService;

    new-instance v10, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda2;

    move-object v0, v10

    move-object v1, p4

    move-object/from16 v4, p5

    move-object/from16 v5, p6

    move-object v6, p0

    move-object v7, p2

    invoke-direct/range {v0 .. v8}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda2;-><init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Landroid/app/Dialog;Landroid/widget/TextView;Landroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/Button;)V

    invoke-interface {v9, v10}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 85
    return-void

    .line 79
    :cond_1
    :goto_0
    const-string v0, "Enter your username and password."

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic lambda$signIn$4(Landroid/app/Activity;Landroid/widget/TextView;Landroid/view/View;)V
    .locals 2

    .line 72
    :try_start_0
    new-instance p2, Landroid/content/Intent;

    const-string v0, "android.intent.action.VIEW"

    const-string v1, "https://retroachievements.org/settings?tab=applications"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-direct {p2, v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, p2}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    const-string p0, "Open retroachievements.org/settings?tab=applications in your browser."

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_0
    return-void
.end method

.method static synthetic lambda$signIn$5(Ljava/util/concurrent/atomic/AtomicBoolean;Ljava/lang/Runnable;)V
    .locals 2

    .line 75
    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method

.method static synthetic lambda$signIn$6(Landroid/widget/EditText;Landroid/widget/EditText;Ljava/lang/Runnable;Landroid/content/DialogInterface;)V
    .locals 0

    .line 75
    const-string p3, ""

    invoke-virtual {p0, p3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p1, p3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$signIn$7(Landroid/app/Dialog;Landroid/view/View;)V
    .locals 0

    .line 76
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method

.method static synthetic lambda$signIn$8(Landroid/app/Dialog;Landroid/view/View;)V
    .locals 0

    .line 77
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method

.method static synthetic lambda$signIn$9(Landroid/app/Dialog;Landroid/widget/TextView;Landroid/widget/EditText;Landroid/app/Activity;)V
    .locals 0

    .line 78
    invoke-virtual {p0}, Landroid/app/Dialog;->isShowing()Z

    move-result p0

    if-eqz p0, :cond_0

    const-string p0, "Web API key verified."

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string p0, "Web API key (linked)"

    invoke-virtual {p2, p0}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    :cond_0
    invoke-virtual {p3}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->update(Landroid/view/View;)V

    return-void
.end method

.method static synthetic lambda$signOut$20(Landroid/app/Activity;)V
    .locals 0

    .line 96
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->update(Landroid/view/View;)V

    return-void
.end method

.method static synthetic lambda$signOut$21(Landroid/app/Activity;)V
    .locals 2

    .line 97
    const-string v0, "Could not sign out"

    const-string v1, "Check RetroArch folder access, then try again."

    invoke-static {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/ErrorExplainer;->show(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$signOut$22(Landroid/app/Activity;)V
    .locals 8

    .line 94
    :try_start_0
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->target(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$Store;

    invoke-direct {v1, p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$Store;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$Store;->main:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$Store;->read(Ljava/lang/String;)[B

    move-result-object v2

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/ui/Dq4RendererPolicy;->text([B)Ljava/lang/String;

    move-result-object v2

    const-string v3, "cheevos_username"

    const-string v4, "cheevos_token"

    const-string v5, "cheevos_password"

    filled-new-array {v3, v4, v5}, [Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    const/4 v6, 0x3

    if-ge v5, v6, :cond_0

    aget-object v6, v3, v5

    const-string v7, ""

    invoke-static {v2, v6, v7}, Lcom/chimeragaming/pixelnavigator/ui/Dq4RendererPolicy;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 95
    :cond_0
    const-class v3, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;

    monitor-enter v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$Store;->names()Ljava/util/List;

    move-result-object v5

    invoke-static {v1, v5, v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsPolicy;->synchronize(Lcom/chimeragaming/pixelnavigator/ui/Dq4RendererPolicy$Store;Ljava/util/List;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsWeb;->clear(Landroid/content/Context;)V

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "verified"

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->key(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "verified_fingerprint"

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->key(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v5, ""

    invoke-interface {v1, v2, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "pending"

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->key(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "status"

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->key(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "Not signed in"

    invoke-interface {v1, v0, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 96
    :try_start_2
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda18;

    invoke-direct {v0, p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda18;-><init>(Landroid/app/Activity;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 97
    goto :goto_1

    .line 95
    :catchall_0
    move-exception v0

    :try_start_3
    monitor-exit v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 97
    :catch_0
    move-exception v0

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda19;

    invoke-direct {v0, p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda19;-><init>(Landroid/app/Activity;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :goto_1
    return-void
.end method

.method public static offerSetup(Landroid/app/Activity;Ljava/lang/Runnable;)V
    .locals 3

    .line 54
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "setup_offered"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void

    .line 55
    :cond_0
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v1, 0x1

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 56
    invoke-static {p0, p1, v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->signIn(Landroid/app/Activity;Ljava/lang/Runnable;Z)Landroid/app/Dialog;

    .line 57
    return-void
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 25
    const-string v0, "pixelnavigator_achievements"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method public static prepare(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 136
    if-eqz p2, :cond_1

    const-string v0, "pixelnavigator_settings"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "retroarch_managed_config_uri.v2."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 137
    :cond_0
    const-class v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;

    monitor-enter v0

    :try_start_0
    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$Store;

    invoke-direct {v1, p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$Store;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-static {p0, p1, v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->synchronize(Landroid/content/Context;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$Store;)Ljava/lang/String;

    monitor-exit v0

    return-object p2

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    .line 136
    :cond_1
    :goto_0
    return-object p2
.end method

.method public static refresh(Landroid/app/Activity;)V
    .locals 3

    .line 100
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->REFRESHING:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 101
    :cond_0
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->invalidateProgress(Landroid/content/Context;)V

    .line 102
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->WORKER:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda4;-><init>(Landroid/app/Activity;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 115
    return-void
.end method

.method private static request(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 120
    const-string v0, "UTF-8"

    new-instance v1, Ljava/net/URL;

    const-string v2, "https://retroachievements.org/dorequest.php"

    invoke-direct {v1, v2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v1

    check-cast v1, Ljava/net/HttpURLConnection;

    .line 121
    const/16 v2, 0x1770

    :try_start_0
    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v2, 0x1f40

    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    const-string v3, "POST"

    invoke-virtual {v1, v3}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 122
    const-string v3, "Content-Type"

    const-string v4, "application/x-www-form-urlencoded; charset=UTF-8"

    invoke-virtual {v1, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "User-Agent"

    const-string v4, "PixelNavigator/0.5.3"

    invoke-virtual {v1, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 123
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "r=login2&u="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {p0, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    if-nez p2, :cond_0

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "&p="

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-static {p1, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "&t="

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {p2, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    :goto_0
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 124
    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    array-length p1, p0

    invoke-virtual {v1, p1}, Ljava/net/HttpURLConnection;->setFixedLengthStreamingMode(I)V

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_6

    :try_start_1
    invoke-virtual {p1, p0}, Ljava/io/OutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    if-eqz p1, :cond_1

    :try_start_2
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V

    :cond_1
    invoke-static {p0, v2}, Ljava/util/Arrays;->fill([BB)V

    .line 125
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p0

    const/16 p1, 0xc8

    if-ne p0, p1, :cond_6

    .line 126
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_6

    :try_start_3
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 127
    const/16 p2, 0x800

    :try_start_4
    new-array p2, p2, [B

    :goto_1
    invoke-virtual {p0, p2}, Ljava/io/InputStream;->read([B)I

    move-result v3
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    const/4 v4, -0x1

    const-string v5, "Invalid account response"

    if-eq v3, v4, :cond_3

    :try_start_5
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v4

    add-int/2addr v4, v3

    const/high16 v6, 0x10000

    if-gt v4, v6, :cond_2

    invoke-virtual {p1, p2, v2, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_1

    :cond_2
    new-instance p2, Ljava/io/IOException;

    invoke-direct {p2, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 128
    :cond_3
    :try_start_6
    new-instance p2, Lorg/json/JSONObject;

    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p2, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    :try_start_7
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    if-eqz p0, :cond_4

    :try_start_8
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_6

    .line 129
    :cond_4
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 128
    return-object p2

    :catch_0
    move-exception p2

    :try_start_9
    new-instance p2, Ljava/io/IOException;

    invoke-direct {p2, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    .line 126
    :catchall_0
    move-exception p2

    :try_start_a
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p1

    :try_start_b
    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p2
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_2

    :catchall_2
    move-exception p1

    if-eqz p0, :cond_5

    :try_start_c
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception p0

    :try_start_d
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5
    :goto_3
    throw p1

    .line 125
    :cond_6
    new-instance p0, Ljava/io/IOException;

    const-string p1, "RetroAchievements is unavailable. Try again later."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_6

    .line 124
    :catchall_4
    move-exception p0

    if-eqz p1, :cond_7

    :try_start_e
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_5

    goto :goto_4

    :catchall_5
    move-exception p1

    :try_start_f
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_7
    :goto_4
    throw p0
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_6

    .line 129
    :catchall_6
    move-exception p0

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    throw p0
.end method

.method public static show(Landroid/app/Activity;)Landroid/app/Dialog;
    .locals 2

    .line 58
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda0;-><init>()V

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->signIn(Landroid/app/Activity;Ljava/lang/Runnable;Z)Landroid/app/Dialog;

    move-result-object p0

    return-object p0
.end method

.method private static signIn(Landroid/app/Activity;Ljava/lang/Runnable;Z)Landroid/app/Dialog;
    .locals 17

    .line 60
    move-object/from16 v7, p0

    new-instance v8, Landroid/app/Dialog;

    invoke-direct {v8, v7}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    invoke-virtual {v8, v0}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 61
    new-instance v9, Landroid/widget/FrameLayout;

    invoke-direct {v9, v7}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const-string v1, "ra_account_setup"

    invoke-virtual {v9, v1}, Landroid/widget/FrameLayout;->setTag(Ljava/lang/Object;)V

    const/4 v1, 0x2

    const/4 v2, 0x7

    const/16 v3, 0x11

    invoke-static {v1, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v9, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 62
    new-instance v1, Landroid/widget/ImageView;

    invoke-direct {v1, v7}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const-string v5, "drawable"

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v6

    const-string v10, "retroarch_setup_background"

    invoke-virtual {v4, v10, v5, v6}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    invoke-static {v2, v4}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v2

    const/16 v4, 0xa

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    sub-int/2addr v5, v4

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    sub-int/2addr v6, v4

    const/4 v10, 0x5

    invoke-static {v2, v10, v10, v5, v6}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :cond_0
    sget-object v2, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v10, -0x1

    invoke-direct {v2, v10, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 63
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, v7}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v11, -0x2

    invoke-direct {v6, v10, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v5, v6}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 64
    const/16 v6, 0x190

    invoke-static {v7, v6}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v12

    invoke-virtual {v12}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v12

    iget v12, v12, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v12, v12

    const v13, 0x3f5c28f6    # 0.86f

    mul-float/2addr v12, v13

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v12

    invoke-static {v6, v12}, Ljava/lang/Math;->min(II)I

    move-result v6

    new-instance v12, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v12, v6, v11, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/16 v6, 0x3a

    invoke-static {v7, v6}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->dp(Landroid/content/Context;I)I

    move-result v6

    const/16 v13, 0x38

    invoke-static {v7, v13}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->dp(Landroid/content/Context;I)I

    move-result v13

    invoke-virtual {v12, v2, v6, v2, v13}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {v9, v1, v12}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 65
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v6, "RETROACHIEVEMENTS"

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v6, 0x41a00000    # 20.0f

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v1, v10}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setGravity(I)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v12, 0x26

    invoke-static {v7, v12}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->dp(Landroid/content/Context;I)I

    move-result v12

    invoke-direct {v6, v10, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 66
    new-instance v12, Landroid/widget/TextView;

    invoke-direct {v12, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, ""

    if-eqz p2, :cond_1

    const-string v13, "Optional. "

    goto :goto_0

    :cond_1
    move-object v13, v6

    :goto_0
    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->status(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v12, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v1, 0xbe

    const/16 v13, 0xc8

    const/16 v14, 0xcf

    invoke-static {v1, v13, v14}, Landroid/graphics/Color;->rgb(III)I

    move-result v15

    invoke-virtual {v12, v15}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v15, 0x41400000    # 12.0f

    invoke-virtual {v12, v15}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v12, v3}, Landroid/widget/TextView;->setGravity(I)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v15, 0x1c

    invoke-static {v7, v15}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-direct {v4, v10, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v12, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 67
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v4, 0x10

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 68
    const-string v15, "Username"

    invoke-static {v7, v15, v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->input(Landroid/app/Activity;Ljava/lang/String;Z)Landroid/widget/EditText;

    move-result-object v15

    const-string v4, "retroachievements_username"

    invoke-virtual {v15, v4}, Landroid/widget/EditText;->setTag(Ljava/lang/Object;)V

    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v4

    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->target(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    const-string v13, "display_user"

    invoke-static {v1, v13}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->key(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v4, v1, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v4, 0x2c

    invoke-static {v7, v4}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->dp(Landroid/content/Context;I)I

    move-result v6

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-direct {v1, v2, v6, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v15, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 69
    const-string v1, "Password"

    invoke-static {v7, v1, v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->input(Landroid/app/Activity;Ljava/lang/String;Z)Landroid/widget/EditText;

    move-result-object v6

    const-string v1, "retroachievements_password"

    invoke-virtual {v6, v1}, Landroid/widget/EditText;->setTag(Ljava/lang/Object;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v7, v4}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->dp(Landroid/content/Context;I)I

    move-result v0

    invoke-direct {v1, v2, v0, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v0, "LOGIN"

    invoke-static {v7, v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->button(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v1

    const-string v0, "retroachievements_login"

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setTag(Ljava/lang/Object;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v13, 0x4c

    invoke-static {v7, v13}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-static {v7, v4}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->dp(Landroid/content/Context;I)I

    move-result v13

    invoke-direct {v0, v2, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 70
    new-instance v13, Landroid/widget/TextView;

    invoke-direct {v13, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v0, "retroachievements_login_detail"

    invoke-virtual {v13, v0}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    const-string v0, "Sign in to earn achievements in RetroArch."

    invoke-virtual {v13, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v0, 0xc8

    const/16 v2, 0xbe

    invoke-static {v2, v0, v14}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-virtual {v13, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v0, 0x41300000    # 11.0f

    invoke-virtual {v13, v0}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v2, 0x11

    invoke-virtual {v13, v2}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v2, 0x4

    invoke-static {v7, v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->dp(Landroid/content/Context;I)I

    move-result v3

    const/4 v0, 0x0

    invoke-virtual {v13, v0, v3, v0, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 71
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v3, "retroachievements_get_api"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    const-string v3, "GET WEB API KEY"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v3, 0x41400000    # 12.0f

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v3, 0x11

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setGravity(I)V

    const/16 v3, 0xc2

    const/16 v14, 0xed

    const/16 v11, 0x10

    invoke-static {v11, v3, v14}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v3, 0xa

    invoke-static {v7, v3}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-static {v7, v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->dp(Landroid/content/Context;I)I

    move-result v11

    const/4 v14, 0x0

    invoke-virtual {v0, v14, v3, v14, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v11, 0x24

    invoke-static {v7, v11}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->dp(Landroid/content/Context;I)I

    move-result v11

    invoke-direct {v3, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v11, 0x1c

    invoke-static {v7, v11}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->dp(Landroid/content/Context;I)I

    move-result v11

    iput v11, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {v5, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 72
    new-instance v3, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda6;

    invoke-direct {v3, v7, v12}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda6;-><init>(Landroid/app/Activity;Landroid/widget/TextView;)V

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 73
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v3, 0x10

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsWeb;->linked(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_2

    const-string v3, "Web API key (linked)"

    goto :goto_1

    :cond_2
    const-string v3, "Web API key"

    :goto_1
    const/4 v11, 0x1

    invoke-static {v7, v3, v11}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->input(Landroid/app/Activity;Ljava/lang/String;Z)Landroid/widget/EditText;

    move-result-object v3

    const-string v11, "retroachievements_web_api"

    invoke-virtual {v3, v11}, Landroid/widget/EditText;->setTag(Ljava/lang/Object;)V

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v7, v4}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->dp(Landroid/content/Context;I)I

    move-result v14

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v10, 0x0

    invoke-direct {v11, v10, v14, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v3, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v2, "VERIFY"

    invoke-static {v7, v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->button(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v10

    const-string v2, "retroachievements_verify_api"

    invoke-virtual {v10, v2}, Landroid/widget/Button;->setTag(Ljava/lang/Object;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v11, 0x4c

    invoke-static {v7, v11}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->dp(Landroid/content/Context;I)I

    move-result v11

    invoke-static {v7, v4}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->dp(Landroid/content/Context;I)I

    move-result v14

    invoke-direct {v2, v11, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v10, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    const/4 v14, -0x1

    invoke-direct {v2, v14, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 74
    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v0, "retroachievements_api_detail"

    invoke-virtual {v11, v0}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    const-string v0, "Verify your Web API key to view achievements here."

    invoke-virtual {v11, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v0, 0xcf

    const/16 v2, 0xc8

    const/16 v14, 0xbe

    invoke-static {v14, v2, v0}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-virtual {v11, v0}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v0, 0x41300000    # 11.0f

    invoke-virtual {v11, v0}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v0, 0x11

    invoke-virtual {v11, v0}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v0, 0x4

    invoke-static {v7, v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->dp(Landroid/content/Context;I)I

    move-result v0

    const/4 v2, 0x0

    invoke-virtual {v11, v2, v0, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    const/4 v14, -0x1

    invoke-direct {v0, v14, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v11, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 75
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda7;

    move-object/from16 v5, p1

    invoke-direct {v2, v0, v5}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda7;-><init>(Ljava/util/concurrent/atomic/AtomicBoolean;Ljava/lang/Runnable;)V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda8;

    invoke-direct {v0, v6, v3, v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda8;-><init>(Landroid/widget/EditText;Landroid/widget/EditText;Ljava/lang/Runnable;)V

    invoke-virtual {v8, v0}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 76
    const-string v0, "CLOSE"

    invoke-static {v7, v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->button(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v0

    const/4 v2, -0x1

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setTextColor(I)V

    const-string v2, "ra_account_setup_close"

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setTag(Ljava/lang/Object;)V

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v5, 0x5c

    invoke-static {v7, v5}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-static {v7, v4}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->dp(Landroid/content/Context;I)I

    move-result v14

    const/16 v4, 0x35

    invoke-direct {v2, v5, v14, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/16 v4, 0xe

    invoke-static {v7, v4}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->dp(Landroid/content/Context;I)I

    move-result v5

    const/16 v14, 0x12

    invoke-static {v7, v14}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->dp(Landroid/content/Context;I)I

    move-result v14

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v5, v14, v4}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {v9, v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda9;

    invoke-direct {v2, v8}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda9;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 77
    if-eqz p2, :cond_3

    const-string v0, "CONTINUE"

    invoke-static {v7, v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->button(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v0

    const-string v2, "ra_account_setup_continue"

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setTag(Ljava/lang/Object;)V

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v4, 0xaa

    invoke-static {v7, v4}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->dp(Landroid/content/Context;I)I

    move-result v4

    const/16 v5, 0x2c

    invoke-static {v7, v5}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->dp(Landroid/content/Context;I)I

    move-result v5

    const/16 v14, 0x51

    invoke-direct {v2, v4, v5, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/16 v4, 0xe

    invoke-static {v7, v4}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->dp(Landroid/content/Context;I)I

    move-result v4

    iput v4, v2, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v9, v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda10;

    invoke-direct {v2, v8}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda10;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 78
    :cond_3
    new-instance v14, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda11;

    move-object v0, v14

    move-object v5, v1

    move-object v1, v15

    move-object v2, v3

    move-object v3, v11

    move-object v4, v10

    move-object v11, v5

    move-object v5, v8

    move-object/from16 v16, v6

    move-object/from16 v6, p0

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda11;-><init>(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/Button;Landroid/app/Dialog;Landroid/app/Activity;)V

    invoke-virtual {v10, v14}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 79
    new-instance v10, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda12;

    move-object v0, v10

    move-object/from16 v2, v16

    move-object v3, v13

    move-object v4, v11

    move-object/from16 v5, p0

    move-object v6, v8

    move-object v7, v12

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda12;-><init>(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/Button;Landroid/app/Activity;Landroid/app/Dialog;Landroid/widget/TextView;)V

    invoke-virtual {v11, v10}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 86
    invoke-virtual {v8, v9}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    invoke-virtual {v8}, Landroid/app/Dialog;->show()V

    invoke-virtual {v8}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const v1, 0x106000d

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    const/4 v1, -0x1

    invoke-virtual {v0, v1, v1}, Landroid/view/Window;->setLayout(II)V

    const/16 v1, 0x2400

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    const/16 v1, 0x13

    invoke-virtual {v0, v1}, Landroid/view/Window;->setSoftInputMode(I)V

    return-object v8
.end method

.method private static signOut(Landroid/app/Activity;)V
    .locals 2

    .line 94
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->WORKER:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda5;-><init>(Landroid/app/Activity;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 98
    return-void
.end method

.method private static status(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 39
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->target(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "status"

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->key(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Not signed in"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static declared-synchronized synchronize(Landroid/content/Context;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$Store;)Ljava/lang/String;
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-class v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;

    monitor-enter v0

    .line 140
    :try_start_0
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    iget-object v1, p2, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$Store;->main:Ljava/lang/String;

    invoke-virtual {p2, v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$Store;->read(Ljava/lang/String;)[B

    move-result-object v1

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/Dq4RendererPolicy;->text([B)Ljava/lang/String;

    move-result-object v1

    .line 141
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_f

    .line 142
    nop

    .line 143
    const-string v2, "pending"

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->key(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-interface {p0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    const/4 v4, 0x0

    if-eqz v2, :cond_4

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$Store;->names()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move-object v5, v4

    move-object v6, v5

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 144
    invoke-virtual {p2, v7}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$Store;->read(Ljava/lang/String;)[B

    move-result-object v8

    if-nez v8, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {v8}, Lcom/chimeragaming/pixelnavigator/ui/Dq4RendererPolicy;->text([B)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsPolicy;->fingerprint(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 145
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "before."

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {p1, v7}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->key(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-interface {p0, v7, v9}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v9, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_3

    .line 146
    if-eqz v6, :cond_2

    invoke-virtual {v9, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Multiple account profiles changed"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    :goto_1
    move-object v5, v8

    move-object v6, v9

    .line 148
    :cond_3
    goto :goto_0

    .line 143
    :cond_4
    move-object v5, v4

    .line 149
    :cond_5
    if-eqz v5, :cond_6

    move-object v1, v5

    .line 150
    :cond_6
    const-string v2, "initialized"

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->key(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_d

    .line 151
    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsPolicy;->account(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_c

    .line 152
    nop

    .line 153
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$Store;->names()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move-object v6, v4

    :cond_7
    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {p2, v7}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$Store;->read(Ljava/lang/String;)[B

    move-result-object v7

    if-nez v7, :cond_8

    goto :goto_2

    :cond_8
    invoke-static {v7}, Lcom/chimeragaming/pixelnavigator/ui/Dq4RendererPolicy;->text([B)Ljava/lang/String;

    move-result-object v7

    .line 154
    invoke-static {v7}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsPolicy;->account(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_7

    invoke-static {v7}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsPolicy;->fingerprint(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v6, :cond_a

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_9

    goto :goto_3

    :cond_9
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Multiple saved accounts"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_a
    :goto_3
    move-object v6, v4

    move-object v4, v7

    goto :goto_2

    .line 155
    :cond_b
    if-eqz v4, :cond_c

    move-object v1, v4

    .line 157
    :cond_c
    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsPolicy;->enable(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 159
    :cond_d
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$Store;->names()Ljava/util/List;

    move-result-object v2

    invoke-static {p2, v2, v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsPolicy;->synchronize(Lcom/chimeragaming/pixelnavigator/ui/Dq4RendererPolicy$Store;Ljava/util/List;Ljava/lang/String;)V

    .line 160
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p2, "initialized"

    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->key(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const/4 v2, 0x1

    invoke-interface {p0, p2, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 161
    if-eqz v5, :cond_e

    const-string p2, "pending"

    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->key(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    :cond_e
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    .line 141
    :cond_f
    :try_start_1
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Managed profile missing"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 139
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static target(Landroid/content/Context;)Ljava/lang/String;
    .locals 6

    .line 26
    const-string v0, "pixelnavigator_settings"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "retroarch_package"

    const-string v3, ""

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 27
    const-string v2, "com.retroarch.aarch64"

    const-string v4, "com.retroarch.ra32"

    const-string v5, "com.retroarch"

    filled-new-array {v0, v5, v2, v4}, [Ljava/lang/String;

    move-result-object v0

    :goto_0
    const/4 v2, 0x4

    if-ge v1, v2, :cond_1

    aget-object v2, v0, v1

    .line 28
    const-string v4, "com\\.retroarch(?:\\.aarch64|\\.ra32)?"

    invoke-virtual {v2, v4}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    invoke-virtual {v4, v2}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v4

    if-eqz v4, :cond_0

    return-object v2

    .line 27
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 29
    :cond_1
    return-object v3
.end method

.method private static update(Landroid/view/View;)V
    .locals 3

    .line 163
    instance-of v0, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$Badge;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RetroAchievements: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->status(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 164
    :cond_0
    const-string v0, "retroachievements_counter"

    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    instance-of v0, p0, Landroid/widget/TextView;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    move-object v1, p0

    check-cast v1, Landroid/widget/TextView;

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->summary(Landroid/app/Activity;Landroid/widget/TextView;)V

    .line 165
    :cond_1
    const-string v0, "retroachievements_sign_out"

    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->verified(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsWeb;->linked(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    const/16 v0, 0x8

    goto :goto_1

    :cond_3
    :goto_0
    move v0, v1

    :goto_1
    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    .line 166
    :cond_4
    const-string v0, "retroachievements_action"

    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    instance-of v0, p0, Landroid/widget/TextView;

    if-eqz v0, :cond_6

    move-object v0, p0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->verified(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_5

    const-string v2, "ACCOUNT"

    goto :goto_2

    :cond_5
    const-string v2, "SIGN IN"

    :goto_2
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 167
    :cond_6
    const-string v0, "retroachievements_detail"

    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    instance-of v0, p0, Landroid/widget/TextView;

    if-eqz v0, :cond_7

    move-object v0, p0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->status(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 168
    :cond_7
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_8

    :goto_3
    move-object v0, p0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_8

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->update(Landroid/view/View;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_8
    return-void
.end method

.method private static verified(Landroid/content/Context;)Z
    .locals 2

    .line 40
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->target(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "verified"

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->key(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    invoke-interface {v0, p0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method private static verify(Ljava/lang/String;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 117
    const-string v0, "cheevos_username"

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsPolicy;->value(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "cheevos_token"

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsPolicy;->value(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    invoke-static {v0, v1, p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->request(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    const-string v0, "Success"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method
