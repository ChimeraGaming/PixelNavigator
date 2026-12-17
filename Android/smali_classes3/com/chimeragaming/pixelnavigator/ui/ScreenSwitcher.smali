.class public final Lcom/chimeragaming/pixelnavigator/ui/ScreenSwitcher;
.super Ljava/lang/Object;
.source "ScreenSwitcher.java"


# static fields
.field private static final BACKGROUND:I

.field private static final OUTLINE:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 25
    const/16 v0, 0xb

    const/16 v1, 0xd

    const/16 v2, 0x8

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lcom/chimeragaming/pixelnavigator/ui/ScreenSwitcher;->BACKGROUND:I

    .line 26
    const/16 v0, 0x46

    const/16 v1, 0x37

    const/16 v2, 0xe1

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lcom/chimeragaming/pixelnavigator/ui/ScreenSwitcher;->OUTLINE:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static activity(Landroid/content/Context;)Landroid/app/Activity;
    .locals 1

    .line 201
    nop

    :goto_0
    instance-of v0, p0, Landroid/content/ContextWrapper;

    if-eqz v0, :cond_1

    .line 202
    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_0

    check-cast p0, Landroid/app/Activity;

    return-object p0

    .line 203
    :cond_0
    check-cast p0, Landroid/content/ContextWrapper;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    goto :goto_0

    .line 205
    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static addChoice(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 3

    .line 95
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 96
    invoke-virtual {v0, p2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 97
    const/4 p2, 0x0

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 98
    const/4 p2, -0x1

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setTextColor(I)V

    .line 99
    const/high16 v1, 0x41800000    # 16.0f

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextSize(F)V

    .line 100
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/ScreenSwitcher;->dialogBox(Landroid/app/Activity;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 101
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    .line 102
    const/16 v2, 0x34

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/ScreenSwitcher;->dp(Landroid/app/Activity;I)I

    move-result v2

    invoke-direct {v1, p2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 103
    const/16 p2, 0xc

    invoke-static {p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/ScreenSwitcher;->dp(Landroid/app/Activity;I)I

    move-result p0

    iput p0, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 104
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 105
    new-instance p0, Lcom/chimeragaming/pixelnavigator/ui/ScreenSwitcher$$ExternalSyntheticLambda3;

    invoke-direct {p0, p3}, Lcom/chimeragaming/pixelnavigator/ui/ScreenSwitcher$$ExternalSyntheticLambda3;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 106
    return-void
.end method

.method public static attach(Landroid/view/View;Landroid/widget/LinearLayout;)V
    .locals 5

    .line 30
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/ScreenSwitcher;->activity(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v0

    .line 31
    if-nez v0, :cond_0

    return-void

    .line 32
    :cond_0
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/ScreenSwitcher;->gameId(Landroid/view/View;)Ljava/lang/String;

    move-result-object p0

    .line 33
    if-nez p0, :cond_1

    return-void

    .line 34
    :cond_1
    new-instance v1, Landroid/widget/Button;

    invoke-direct {v1, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 35
    const-string v2, "SWITCH SCREENS"

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 36
    const/high16 v2, 0x41900000    # 18.0f

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setTextSize(F)V

    .line 37
    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setTextColor(I)V

    .line 38
    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/ScreenSwitcher;->box(Landroid/app/Activity;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 39
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    .line 40
    const/16 v4, 0x3c

    invoke-static {v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/ScreenSwitcher;->dp(Landroid/app/Activity;I)I

    move-result v4

    invoke-direct {v3, v2, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 41
    const/16 v2, 0xe

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/ScreenSwitcher;->dp(Landroid/app/Activity;I)I

    move-result v2

    iput v2, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 42
    invoke-virtual {p1, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 43
    new-instance p1, Lcom/chimeragaming/pixelnavigator/ui/ScreenSwitcher$$ExternalSyntheticLambda0;

    invoke-direct {p1, v0, p0}, Lcom/chimeragaming/pixelnavigator/ui/ScreenSwitcher$$ExternalSyntheticLambda0;-><init>(Landroid/app/Activity;Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 44
    return-void
.end method

.method private static box(Landroid/app/Activity;)Landroid/graphics/drawable/GradientDrawable;
    .locals 3

    .line 109
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 110
    sget v1, Lcom/chimeragaming/pixelnavigator/ui/ScreenSwitcher;->BACKGROUND:I

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 111
    const/4 v1, 0x1

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/ScreenSwitcher;->dp(Landroid/app/Activity;I)I

    move-result v1

    sget v2, Lcom/chimeragaming/pixelnavigator/ui/ScreenSwitcher;->OUTLINE:I

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 112
    const/4 v1, 0x4

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/ScreenSwitcher;->dp(Landroid/app/Activity;I)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 113
    return-object v0
.end method

.method private static choose(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 8

    .line 47
    const-string v0, "display"

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/display/DisplayManager;

    .line 48
    if-eqz v0, :cond_6

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object v2

    if-nez v2, :cond_0

    goto/16 :goto_2

    .line 52
    :cond_0
    nop

    .line 53
    invoke-virtual {v0}, Landroid/hardware/display/DisplayManager;->getDisplays()[Landroid/view/Display;

    move-result-object v0

    array-length v2, v0

    :goto_0
    const/4 v3, -0x1

    if-ge v1, v2, :cond_2

    aget-object v4, v0, v1

    .line 54
    invoke-virtual {v4}, Landroid/view/Display;->getDisplayId()I

    move-result v5

    if-eqz v5, :cond_1

    .line 55
    invoke-virtual {v4}, Landroid/view/Display;->getDisplayId()I

    move-result v0

    .line 56
    goto :goto_1

    .line 53
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    move v0, v3

    .line 59
    :goto_1
    if-gez v0, :cond_3

    .line 60
    const-string p1, "A second screen is unavailable."

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/ScreenSwitcher;->message(Landroid/app/Activity;Ljava/lang/String;)V

    .line 61
    return-void

    .line 63
    :cond_3
    nop

    .line 64
    new-instance v1, Landroid/app/Dialog;

    invoke-direct {v1, p0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 65
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 66
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 67
    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 68
    const/16 v2, 0x16

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/ScreenSwitcher;->dp(Landroid/app/Activity;I)I

    move-result v5

    const/16 v6, 0x12

    invoke-static {p0, v6}, Lcom/chimeragaming/pixelnavigator/ui/ScreenSwitcher;->dp(Landroid/app/Activity;I)I

    move-result v7

    .line 69
    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/ScreenSwitcher;->dp(Landroid/app/Activity;I)I

    move-result v2

    invoke-static {p0, v6}, Lcom/chimeragaming/pixelnavigator/ui/ScreenSwitcher;->dp(Landroid/app/Activity;I)I

    move-result v6

    .line 68
    invoke-virtual {v4, v5, v7, v2, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 70
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/ScreenSwitcher;->dialogBox(Landroid/app/Activity;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 71
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 72
    const-string v5, "Show RetroArch on"

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 73
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 74
    const/high16 v3, 0x41980000    # 19.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 75
    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 76
    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/ScreenSwitcher$$ExternalSyntheticLambda1;

    invoke-direct {v2, v1, p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/ScreenSwitcher$$ExternalSyntheticLambda1;-><init>(Landroid/app/Dialog;Landroid/app/Activity;Ljava/lang/String;I)V

    const-string v3, "Top screen (Display 0)"

    invoke-static {p0, v4, v3, v2}, Lcom/chimeragaming/pixelnavigator/ui/ScreenSwitcher;->addChoice(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 80
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Bottom screen (Display "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/chimeragaming/pixelnavigator/ui/ScreenSwitcher$$ExternalSyntheticLambda2;

    invoke-direct {v3, v1, p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/ScreenSwitcher$$ExternalSyntheticLambda2;-><init>(Landroid/app/Dialog;Landroid/app/Activity;Ljava/lang/String;I)V

    invoke-static {p0, v4, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/ScreenSwitcher;->addChoice(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 84
    invoke-virtual {v1, v4}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 85
    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    .line 86
    if-eqz p1, :cond_4

    const v0, 0x106000d

    invoke-virtual {p1, v0}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    .line 87
    :cond_4
    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    .line 88
    if-eqz p1, :cond_5

    const/16 v0, 0x1a4

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/ScreenSwitcher;->dp(Landroid/app/Activity;I)I

    move-result v0

    .line 89
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    const/16 v2, 0x20

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/ScreenSwitcher;->dp(Landroid/app/Activity;I)I

    move-result p0

    sub-int/2addr v1, p0

    .line 88
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 v0, -0x2

    invoke-virtual {p1, p0, v0}, Landroid/view/Window;->setLayout(II)V

    .line 91
    :cond_5
    return-void

    .line 49
    :cond_6
    :goto_2
    const-string p1, "The top screen is unavailable."

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/ScreenSwitcher;->message(Landroid/app/Activity;Ljava/lang/String;)V

    .line 50
    return-void
.end method

.method private static dialogBox(Landroid/app/Activity;)Landroid/graphics/drawable/GradientDrawable;
    .locals 5

    .line 117
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 118
    const/4 v1, 0x7

    const/16 v2, 0x11

    const/4 v3, 0x2

    invoke-static {v3, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 119
    const/4 v1, 0x1

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/ScreenSwitcher;->dp(Landroid/app/Activity;I)I

    move-result v1

    const/16 v2, 0x4e

    const/16 v3, 0x63

    const/16 v4, 0x28

    invoke-static {v4, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 120
    const/16 v1, 0x8

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/ScreenSwitcher;->dp(Landroid/app/Activity;I)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 121
    return-object v0
.end method

.method private static dp(Landroid/app/Activity;I)I
    .locals 0

    .line 224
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

.method private static gameId(Landroid/view/View;)Ljava/lang/String;
    .locals 4

    .line 210
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "game"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 211
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 212
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 213
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getId"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 214
    :catch_0
    move-exception p0

    .line 215
    const/4 p0, 0x0

    return-object p0
.end method

.method static synthetic lambda$addChoice$3(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 105
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$attach$0(Landroid/app/Activity;Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    .line 43
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/ScreenSwitcher;->choose(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$choose$1(Landroid/app/Dialog;Landroid/app/Activity;Ljava/lang/String;I)V
    .locals 0

    .line 77
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    .line 78
    const/4 p0, 0x0

    invoke-static {p1, p2, p0, p3}, Lcom/chimeragaming/pixelnavigator/ui/ScreenSwitcher;->switchScreens(Landroid/app/Activity;Ljava/lang/String;II)V

    .line 79
    return-void
.end method

.method static synthetic lambda$choose$2(Landroid/app/Dialog;Landroid/app/Activity;Ljava/lang/String;I)V
    .locals 0

    .line 81
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    .line 82
    const/4 p0, 0x0

    invoke-static {p1, p2, p3, p0}, Lcom/chimeragaming/pixelnavigator/ui/ScreenSwitcher;->switchScreens(Landroid/app/Activity;Ljava/lang/String;II)V

    .line 83
    return-void
.end method

.method private static message(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 1

    .line 220
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 221
    return-void
.end method

.method private static moveCompanion(Landroid/app/Activity;Ljava/lang/String;I)Z
    .locals 2

    .line 147
    invoke-virtual {p0}, Landroid/app/Activity;->getDisplay()Landroid/view/Display;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/app/Activity;->getDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Display;->getDisplayId()I

    move-result v0

    if-ne v0, p2, :cond_0

    .line 148
    const/4 p0, 0x0

    return p0

    .line 149
    :cond_0
    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 150
    const/high16 v1, 0x18000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 151
    const-string v1, "companion_game"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 152
    const-string p1, "companion_only"

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 153
    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/app/ActivityOptions;->setLaunchDisplayId(I)Landroid/app/ActivityOptions;

    move-result-object p1

    .line 154
    invoke-virtual {p1}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;Landroid/os/Bundle;)V

    .line 155
    return v1
.end method

.method private static moveRetroArch(Landroid/app/Activity;Landroid/content/ComponentName;I)V
    .locals 2

    .line 173
    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/app/ActivityOptions;->setLaunchDisplayId(I)Landroid/app/ActivityOptions;

    move-result-object p2

    .line 174
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.MAIN"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 175
    invoke-virtual {v0, p1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 176
    const/high16 p1, 0x30020000

    invoke-virtual {v0, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 178
    invoke-virtual {p2}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;Landroid/os/Bundle;)V

    .line 179
    return-void
.end method

.method private static retroActivity(Landroid/app/Activity;Ljava/lang/String;)Landroid/content/ComponentName;
    .locals 5

    .line 159
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".browser.retroactivity.RetroActivityFuture"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.retroarch.browser.retroactivity.RetroActivityFuture"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x2

    if-ge v2, v3, :cond_0

    aget-object v3, v0, v2

    .line 162
    new-instance v4, Landroid/content/ComponentName;

    invoke-direct {v4, p1, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 164
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    invoke-virtual {v3, v4, v1}, Landroid/content/pm/PackageManager;->getActivityInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 165
    return-object v4

    .line 166
    :catch_0
    move-exception v3

    .line 159
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 168
    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static retroArchPackage(Landroid/app/Activity;Landroid/app/ActivityManager;)Ljava/lang/String;
    .locals 6

    .line 182
    const/16 v0, 0x1e

    invoke-virtual {p1, v0}, Landroid/app/ActivityManager;->getRunningTasks(I)Ljava/util/List;

    move-result-object p1

    .line 183
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const-string v1, "com.retroarch.ra32"

    const-string v2, "com.retroarch.aarch64"

    const-string v3, "com.retroarch"

    if-eqz v0, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager$RunningTaskInfo;

    .line 184
    iget-object v4, v0, Landroid/app/ActivityManager$RunningTaskInfo;->topActivity:Landroid/content/ComponentName;

    if-nez v4, :cond_0

    goto :goto_0

    .line 185
    :cond_0
    iget-object v0, v0, Landroid/app/ActivityManager$RunningTaskInfo;->topActivity:Landroid/content/ComponentName;

    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 186
    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 187
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_1

    .line 188
    :cond_1
    goto :goto_0

    .line 187
    :cond_2
    :goto_1
    return-object v0

    .line 189
    :cond_3
    const-string p1, "pixelnavigator_settings"

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 190
    const-string v4, "retroarch_package"

    const/4 v5, 0x0

    invoke-interface {p1, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 191
    if-eqz p1, :cond_4

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    invoke-virtual {v4, p1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v4

    if-eqz v4, :cond_4

    .line 192
    return-object p1

    .line 193
    :cond_4
    filled-new-array {v3, v2, v1}, [Ljava/lang/String;

    move-result-object p1

    :goto_2
    const/4 v1, 0x3

    if-ge v0, v1, :cond_6

    aget-object v1, p1, v0

    .line 195
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    if-eqz v2, :cond_5

    return-object v1

    .line 193
    :cond_5
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 197
    :cond_6
    return-object v5
.end method

.method private static switchScreens(Landroid/app/Activity;Ljava/lang/String;II)V
    .locals 1

    .line 127
    :try_start_0
    const-string v0, "activity"

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    .line 128
    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/ScreenSwitcher;->retroArchPackage(Landroid/app/Activity;Landroid/app/ActivityManager;)Ljava/lang/String;

    move-result-object v0

    .line 129
    if-nez v0, :cond_0

    .line 130
    const-string p1, "Open RetroArch first, then try Switch Screens again."

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/ScreenSwitcher;->message(Landroid/app/Activity;Ljava/lang/String;)V

    .line 131
    return-void

    .line 133
    :cond_0
    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/ScreenSwitcher;->retroActivity(Landroid/app/Activity;Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v0

    .line 134
    if-nez v0, :cond_1

    .line 135
    const-string p1, "The active RetroArch screen could not be found."

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/ScreenSwitcher;->message(Landroid/app/Activity;Ljava/lang/String;)V

    .line 136
    return-void

    .line 138
    :cond_1
    invoke-static {p0, p1, p3}, Lcom/chimeragaming/pixelnavigator/ui/ScreenSwitcher;->moveCompanion(Landroid/app/Activity;Ljava/lang/String;I)Z

    move-result p1

    .line 139
    invoke-static {p0, v0, p2}, Lcom/chimeragaming/pixelnavigator/ui/ScreenSwitcher;->moveRetroArch(Landroid/app/Activity;Landroid/content/ComponentName;I)V

    .line 140
    if-eqz p1, :cond_2

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 143
    :cond_2
    goto :goto_0

    .line 141
    :catch_0
    move-exception p1

    .line 142
    const-string p1, "Could not switch both screens. Try again with RetroArch open."

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/ScreenSwitcher;->message(Landroid/app/Activity;Ljava/lang/String;)V

    .line 144
    :goto_0
    return-void
.end method
