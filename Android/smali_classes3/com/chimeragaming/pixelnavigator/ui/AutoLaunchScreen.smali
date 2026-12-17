.class public final Lcom/chimeragaming/pixelnavigator/ui/AutoLaunchScreen;
.super Ljava/lang/Object;
.source "AutoLaunchScreen.java"


# static fields
.field private static final KEY:Ljava/lang/String; = "auto_launch_screen"

.field private static final LAUNCH_DISPLAY_KEY:Ljava/lang/String; = "emulator_launch_display"

.field private static final PREFS:Ljava/lang/String; = "pixelnavigator_settings"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addToGrid(Landroid/app/Activity;Landroid/widget/GridLayout;)V
    .locals 9

    .line 23
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 24
    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 25
    const/16 v1, 0xc

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/AutoLaunchScreen;->dp(Landroid/app/Activity;I)I

    move-result v1

    const/4 v2, 0x3

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/AutoLaunchScreen;->dp(Landroid/app/Activity;I)I

    move-result v3

    const/16 v4, 0x8

    invoke-static {p0, v4}, Lcom/chimeragaming/pixelnavigator/ui/AutoLaunchScreen;->dp(Landroid/app/Activity;I)I

    move-result v4

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/AutoLaunchScreen;->dp(Landroid/app/Activity;I)I

    move-result v5

    invoke-virtual {v0, v1, v3, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 27
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 28
    const-string v3, "Auto Launch Screen"

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 29
    const/high16 v3, 0x41600000    # 14.0f

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 30
    const/4 v3, -0x1

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 31
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 33
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 34
    const/high16 v4, 0x41400000    # 12.0f

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 35
    const/16 v4, 0xa0

    const/16 v5, 0xff

    const/16 v6, 0x50

    invoke-static {v6, v4, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 36
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/AutoLaunchScreen;->selectedLabel(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " \u25be"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 37
    const v4, 0x800015

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 38
    const/4 v4, 0x1

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 39
    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 40
    const/4 v4, 0x6

    invoke-static {p0, v4}, Lcom/chimeragaming/pixelnavigator/ui/AutoLaunchScreen;->dp(Landroid/app/Activity;I)I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {v1, v4, v5, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 41
    new-instance v4, Lcom/chimeragaming/pixelnavigator/ui/AutoLaunchScreen$$ExternalSyntheticLambda0;

    invoke-direct {v4, p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/AutoLaunchScreen$$ExternalSyntheticLambda0;-><init>(Landroid/app/Activity;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 42
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v4, v5, v3, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 44
    new-instance v4, Lcom/chimeragaming/pixelnavigator/ui/AutoLaunchScreen$$ExternalSyntheticLambda1;

    invoke-direct {v4, p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/AutoLaunchScreen$$ExternalSyntheticLambda1;-><init>(Landroid/app/Activity;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 46
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 47
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    .line 48
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->settingsLabelWidth(Landroid/content/Context;)I

    move-result v7

    const/16 v8, 0x46

    invoke-static {p0, v8}, Lcom/chimeragaming/pixelnavigator/ui/AutoLaunchScreen;->dp(Landroid/app/Activity;I)I

    move-result v8

    add-int/2addr v7, v8

    invoke-direct {v4, v7, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 47
    invoke-virtual {v1, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 51
    new-instance v0, Landroid/widget/GridLayout$LayoutParams;

    invoke-direct {v0}, Landroid/widget/GridLayout$LayoutParams;-><init>()V

    .line 52
    iput v5, v0, Landroid/widget/GridLayout$LayoutParams;->width:I

    .line 53
    const/16 v3, 0x36

    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/ui/AutoLaunchScreen;->dp(Landroid/app/Activity;I)I

    move-result v3

    iput v3, v0, Landroid/widget/GridLayout$LayoutParams;->height:I

    .line 54
    invoke-static {v5, v6}, Landroid/widget/GridLayout;->spec(IF)Landroid/widget/GridLayout$Spec;

    move-result-object v3

    iput-object v3, v0, Landroid/widget/GridLayout$LayoutParams;->columnSpec:Landroid/widget/GridLayout$Spec;

    .line 55
    const/4 v3, 0x4

    invoke-static {v3}, Landroid/widget/GridLayout;->spec(I)Landroid/widget/GridLayout$Spec;

    move-result-object v3

    iput-object v3, v0, Landroid/widget/GridLayout$LayoutParams;->rowSpec:Landroid/widget/GridLayout$Spec;

    .line 56
    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/AutoLaunchScreen;->dp(Landroid/app/Activity;I)I

    move-result p0

    .line 57
    invoke-virtual {v0, p0, p0, p0, p0}, Landroid/widget/GridLayout$LayoutParams;->setMargins(IIII)V

    .line 58
    invoke-virtual {p1, v1, v0}, Landroid/widget/GridLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 59
    return-void
.end method

.method private static dp(Landroid/app/Activity;I)I
    .locals 0

    .line 123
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

.method static synthetic lambda$addToGrid$0(Landroid/app/Activity;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/view/View;)V
    .locals 0

    .line 41
    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/AutoLaunchScreen;->showChoices(Landroid/app/Activity;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    return-void
.end method

.method static synthetic lambda$addToGrid$1(Landroid/app/Activity;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/view/View;)V
    .locals 0

    .line 44
    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/AutoLaunchScreen;->showChoices(Landroid/app/Activity;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    return-void
.end method

.method static synthetic lambda$showChoices$2(Landroid/app/Activity;Landroid/widget/TextView;I)V
    .locals 3

    .line 65
    const-string v0, "pixelnavigator_settings"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 66
    const-string v1, "auto_launch_screen"

    if-nez p2, :cond_0

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_1

    .line 67
    :cond_0
    const/4 v2, 0x3

    if-ne p2, v2, :cond_1

    const-string p2, "opposite"

    invoke-interface {v0, v1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_1

    .line 69
    :cond_1
    const/4 v2, 0x1

    if-ne p2, v2, :cond_2

    const-string p2, "0"

    goto :goto_0

    :cond_2
    const-string p2, "4"

    .line 70
    :goto_0
    invoke-interface {v0, v1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 71
    const-string v1, "emulator_launch_display"

    invoke-interface {v0, v1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 73
    :goto_1
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 74
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/AutoLaunchScreen;->selectedLabel(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, " \u25be"

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 75
    return-void
.end method

.method public static preferredDisplay(Landroid/app/Activity;Ljava/util/List;)Ljava/lang/Integer;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/util/List<",
            "*>;)",
            "Ljava/lang/Integer;"
        }
    .end annotation

    .line 79
    const-string v0, "pixelnavigator_settings"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "auto_launch_screen"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 80
    if-nez v0, :cond_0

    return-object v3

    .line 81
    :cond_0
    const-string v2, "opposite"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    .line 82
    invoke-virtual {p0}, Landroid/app/Activity;->getDisplay()Landroid/view/Display;

    move-result-object p0

    .line 83
    if-nez p0, :cond_1

    return-object v3

    .line 84
    :cond_1
    invoke-virtual {p0}, Landroid/view/Display;->getDisplayId()I

    move-result p0

    .line 85
    const/4 v0, -0x1

    const/4 v2, 0x4

    if-nez p0, :cond_2

    move v1, v2

    goto :goto_0

    :cond_2
    if-ne p0, v2, :cond_3

    goto :goto_0

    :cond_3
    move v1, v0

    .line 86
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 87
    check-cast v4, Landroid/view/Display;

    invoke-virtual {v4}, Landroid/view/Display;->getDisplayId()I

    move-result v4

    .line 88
    if-ne v4, v1, :cond_4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 89
    :cond_4
    goto :goto_1

    .line 90
    :cond_5
    if-ne v1, v0, :cond_7

    .line 91
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 92
    check-cast v0, Landroid/view/Display;

    invoke-virtual {v0}, Landroid/view/Display;->getDisplayId()I

    move-result v0

    .line 93
    if-eq v0, p0, :cond_6

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 94
    :cond_6
    goto :goto_2

    .line 96
    :cond_7
    return-object v3

    .line 100
    :cond_8
    :try_start_0
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 103
    nop

    .line 104
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 105
    check-cast v0, Landroid/view/Display;

    invoke-virtual {v0}, Landroid/view/Display;->getDisplayId()I

    move-result v0

    if-ne v0, p0, :cond_9

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 106
    :cond_9
    goto :goto_3

    .line 107
    :cond_a
    return-object v3

    .line 101
    :catch_0
    move-exception p0

    .line 102
    return-object v3
.end method

.method private static selectedIndex(Landroid/app/Activity;)I
    .locals 3

    .line 111
    const-string v0, "pixelnavigator_settings"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "auto_launch_screen"

    const/4 v2, 0x0

    invoke-interface {p0, v0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 112
    const-string v0, "0"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const-string v0, "4"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v1, 0x2

    goto :goto_0

    .line 113
    :cond_1
    const-string v0, "opposite"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    const/4 v1, 0x3

    .line 112
    :cond_2
    :goto_0
    return v1
.end method

.method private static selectedLabel(Landroid/app/Activity;)Ljava/lang/String;
    .locals 1

    .line 117
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/AutoLaunchScreen;->selectedIndex(Landroid/app/Activity;)I

    move-result p0

    .line 118
    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    const-string p0, "Top (0)"

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    if-ne p0, v0, :cond_1

    const-string p0, "Bottom (4)"

    goto :goto_0

    .line 119
    :cond_1
    const/4 v0, 0x3

    if-ne p0, v0, :cond_2

    const-string p0, "Opposite"

    goto :goto_0

    :cond_2
    const-string p0, "Ask"

    .line 118
    :goto_0
    return-object p0
.end method

.method private static showChoices(Landroid/app/Activity;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V
    .locals 4

    .line 62
    const-string v0, "Bottom screen (Display 4)"

    const-string v1, "Opposite screen"

    const-string v2, "Ask every time"

    const-string v3, "Top screen (Display 0)"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 64
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/AutoLaunchScreen;->selectedIndex(Landroid/app/Activity;)I

    move-result v1

    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/AutoLaunchScreen$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/AutoLaunchScreen$$ExternalSyntheticLambda2;-><init>(Landroid/app/Activity;Landroid/widget/TextView;)V

    invoke-static {p0, p1, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/DarkDropdown;->show(Landroid/app/Activity;Landroid/view/View;[Ljava/lang/String;ILcom/chimeragaming/pixelnavigator/ui/DarkDropdown$OnSelect;)V

    .line 76
    return-void
.end method
