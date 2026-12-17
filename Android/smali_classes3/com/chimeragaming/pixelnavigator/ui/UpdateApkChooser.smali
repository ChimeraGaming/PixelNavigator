.class public final Lcom/chimeragaming/pixelnavigator/ui/UpdateApkChooser;
.super Ljava/lang/Object;
.source "UpdateApkChooser.java"


# static fields
.field private static final BACKGROUND:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 22
    const/4 v0, 0x7

    const/16 v1, 0x11

    const/4 v2, 0x2

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lcom/chimeragaming/pixelnavigator/ui/UpdateApkChooser;->BACKGROUND:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/app/Activity;Ljava/lang/String;F)Landroid/widget/TextView;
    .locals 0

    .line 21
    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/UpdateApkChooser;->text(Landroid/app/Activity;Ljava/lang/String;F)Landroid/widget/TextView;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Landroid/app/Activity;I)I
    .locals 0

    .line 21
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/UpdateApkChooser;->dp(Landroid/app/Activity;I)I

    move-result p0

    return p0
.end method

.method public static begin(Landroid/app/Activity;Ljava/lang/Object;)V
    .locals 2

    .line 25
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 27
    :cond_0
    :try_start_0
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/ReleaseApkBridge;->choices(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 28
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/UpdateApkChooser;->download(Landroid/app/Activity;Ljava/lang/Object;)V

    return-void

    .line 29
    :cond_1
    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/ReleaseApkCatalog;->requiresChoice(Ljava/util/List;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 30
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/ReleaseApkCatalog;->select(Ljava/util/List;I)Lcom/chimeragaming/pixelnavigator/ui/ReleaseApkCatalog$Entry;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/ReleaseApkBridge;->selected(Ljava/lang/Object;Lcom/chimeragaming/pixelnavigator/ui/ReleaseApkCatalog$Entry;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/UpdateApkChooser;->download(Landroid/app/Activity;Ljava/lang/Object;)V

    .line 31
    return-void

    .line 33
    :cond_2
    invoke-static {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/UpdateApkChooser;->show(Landroid/app/Activity;Ljava/lang/Object;Ljava/util/List;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 34
    goto :goto_0

    :catch_0
    move-exception p1

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/UpdateApkChooser;->failed(Landroid/app/Activity;Ljava/lang/Exception;)V

    .line 35
    :goto_0
    return-void

    .line 25
    :cond_3
    :goto_1
    return-void
.end method

.method private static download(Landroid/app/Activity;Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 94
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "downloadSelectedUpdate"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 95
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 96
    return-void
.end method

.method private static dp(Landroid/app/Activity;I)I
    .locals 0

    .line 92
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

.method private static failed(Landroid/app/Activity;Ljava/lang/Exception;)V
    .locals 1

    .line 98
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 99
    :cond_0
    nop

    .line 100
    instance-of v0, p1, Ljava/lang/reflect/InvocationTargetException;

    if-eqz v0, :cond_1

    check-cast p1, Ljava/lang/reflect/InvocationTargetException;

    invoke-virtual {p1}, Ljava/lang/reflect/InvocationTargetException;->getTargetException()Ljava/lang/Throwable;

    move-result-object p1

    .line 101
    :cond_1
    const-string v0, "APK download unavailable"

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/ErrorExplainer;->show(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    .line 102
    return-void

    .line 98
    :cond_2
    :goto_0
    return-void
.end method

.method static synthetic lambda$show$0(Ljava/lang/Object;Ljava/util/List;Landroid/app/Dialog;Landroid/app/Activity;Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    .line 69
    :try_start_0
    invoke-static {p1, p6}, Lcom/chimeragaming/pixelnavigator/ui/ReleaseApkCatalog;->select(Ljava/util/List;I)Lcom/chimeragaming/pixelnavigator/ui/ReleaseApkCatalog$Entry;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/ReleaseApkBridge;->selected(Ljava/lang/Object;Lcom/chimeragaming/pixelnavigator/ui/ReleaseApkCatalog$Entry;)Ljava/lang/Object;

    move-result-object p0

    .line 70
    invoke-virtual {p2}, Landroid/app/Dialog;->dismiss()V

    invoke-static {p3, p0}, Lcom/chimeragaming/pixelnavigator/ui/UpdateApkChooser;->download(Landroid/app/Activity;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 71
    goto :goto_0

    :catch_0
    move-exception p0

    invoke-static {p3, p0}, Lcom/chimeragaming/pixelnavigator/ui/UpdateApkChooser;->failed(Landroid/app/Activity;Ljava/lang/Exception;)V

    .line 72
    :goto_0
    return-void
.end method

.method static synthetic lambda$show$1(Landroid/app/Dialog;Landroid/view/View;)V
    .locals 0

    .line 77
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method

.method private static show(Landroid/app/Activity;Ljava/lang/Object;Ljava/util/List;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/lang/Object;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/ReleaseApkCatalog$Entry;",
            ">;)V"
        }
    .end annotation

    .line 37
    new-instance v0, Landroid/app/Dialog;

    invoke-direct {v0, p0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 38
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 39
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 40
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    sget v3, Lcom/chimeragaming/pixelnavigator/ui/UpdateApkChooser;->BACKGROUND:I

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 41
    const/16 v3, 0x10

    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/ui/UpdateApkChooser;->dp(Landroid/app/Activity;I)I

    move-result v3

    .line 42
    const-string v4, "Choose an APK"

    const/high16 v5, 0x41a00000    # 20.0f

    invoke-static {p0, v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/UpdateApkChooser;->text(Landroid/app/Activity;Ljava/lang/String;F)Landroid/widget/TextView;

    move-result-object v4

    .line 43
    sget-object v5, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/16 v5, 0x8

    invoke-static {p0, v5}, Lcom/chimeragaming/pixelnavigator/ui/UpdateApkChooser;->dp(Landroid/app/Activity;I)I

    move-result v5

    invoke-virtual {v4, v3, v3, v3, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 44
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 45
    const-string v4, "Select the file to download and install."

    const/high16 v5, 0x41600000    # 14.0f

    invoke-static {p0, v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/UpdateApkChooser;->text(Landroid/app/Activity;Ljava/lang/String;F)Landroid/widget/TextView;

    move-result-object v4

    .line 46
    const/4 v5, 0x0

    invoke-virtual {v4, v3, v5, v3, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 47
    new-instance v4, Landroid/widget/ListView;

    invoke-direct {v4, p0}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    .line 48
    new-instance v6, Landroid/graphics/drawable/ColorDrawable;

    const/16 v7, 0x3d

    const/16 v8, 0x4d

    const/16 v9, 0x29

    invoke-static {v9, v7, v8}, Landroid/graphics/Color;->rgb(III)I

    move-result v7

    invoke-direct {v6, v7}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v4, v6}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/UpdateApkChooser;->dp(Landroid/app/Activity;I)I

    move-result v1

    invoke-virtual {v4, v1}, Landroid/widget/ListView;->setDividerHeight(I)V

    .line 49
    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/UpdateApkChooser$1;

    invoke-direct {v1, p2, p0, v3}, Lcom/chimeragaming/pixelnavigator/ui/UpdateApkChooser$1;-><init>(Ljava/util/List;Landroid/app/Activity;I)V

    invoke-virtual {v4, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 67
    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/UpdateApkChooser$$ExternalSyntheticLambda0;

    invoke-direct {v1, p1, p2, v0, p0}, Lcom/chimeragaming/pixelnavigator/ui/UpdateApkChooser$$ExternalSyntheticLambda0;-><init>(Ljava/lang/Object;Ljava/util/List;Landroid/app/Dialog;Landroid/app/Activity;)V

    invoke-virtual {v4, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 73
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p2, 0x3f800000    # 1.0f

    const/4 v1, -0x1

    invoke-direct {p1, v1, v5, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v4, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 74
    new-instance p1, Landroid/widget/Button;

    invoke-direct {p1, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 75
    const-string p2, "Cancel"

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p1, v5}, Landroid/widget/Button;->setAllCaps(Z)V

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setTextColor(I)V

    .line 76
    const/16 p2, 0x27

    const/16 v3, 0x37

    const/16 v4, 0x18

    invoke-static {v4, p2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setBackgroundColor(I)V

    const/16 p2, 0x30

    invoke-static {p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/UpdateApkChooser;->dp(Landroid/app/Activity;I)I

    move-result v3

    invoke-virtual {p1, v3}, Landroid/widget/Button;->setMinHeight(I)V

    .line 77
    new-instance v3, Lcom/chimeragaming/pixelnavigator/ui/UpdateApkChooser$$ExternalSyntheticLambda1;

    invoke-direct {v3, v0}, Lcom/chimeragaming/pixelnavigator/ui/UpdateApkChooser$$ExternalSyntheticLambda1;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {p1, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 78
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/UpdateApkChooser;->dp(Landroid/app/Activity;I)I

    move-result p2

    invoke-direct {v3, v1, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, p1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 79
    invoke-virtual {v0, v2}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    invoke-virtual {v0, v5}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 80
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p1

    .line 81
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/View;->getHeight()I

    move-result p2

    .line 82
    if-gtz p1, :cond_0

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 83
    :cond_0
    if-gtz p2, :cond_1

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 84
    :cond_1
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    .line 85
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object p0

    .line 84
    const-string v3, "pixel_dialog_background"

    const-string v4, "drawable"

    invoke-virtual {v2, v3, v4, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    invoke-virtual {v1, p0}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    .line 86
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    int-to-float p1, p1

    const v0, 0x3f666666    # 0.9f

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    int-to-float p2, p2

    const v0, 0x3f4ccccd    # 0.8f

    mul-float/2addr p2, v0

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Landroid/view/Window;->setLayout(II)V

    .line 87
    return-void
.end method

.method private static text(Landroid/app/Activity;Ljava/lang/String;F)Landroid/widget/TextView;
    .locals 1

    .line 89
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 p0, -0x1

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 90
    return-object v0
.end method
