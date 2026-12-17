.class public final Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;
.super Ljava/lang/Object;
.source "RetroArchSetupFlow.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;,
        Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;,
        Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;
    }
.end annotation


# static fields
.field private static final KNOWN_PACKAGES:[Ljava/lang/String;

.field private static final PREFS:Ljava/lang/String; = "pixelnavigator_retroarch_setup"

.field private static final SETTINGS:Ljava/lang/String; = "pixelnavigator_settings"

.field private static final STATES:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/app/Activity;",
            "Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;",
            ">;"
        }
    .end annotation
.end field

.field private static final VERIFICATION_FOLDER_REQUEST:Ljava/lang/String; = "verification_folder_request"

.field private static final WORK:Ljava/util/concurrent/ExecutorService;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 42
    const-string v0, "com.retroarch.aarch64"

    const-string v1, "com.retroarch.ra32"

    const-string v2, "com.retroarch"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->KNOWN_PACKAGES:[Ljava/lang/String;

    .line 43
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->WORK:Ljava/util/concurrent/ExecutorService;

    .line 44
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->STATES:Ljava/util/WeakHashMap;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/content/pm/PackageInfo;)J
    .locals 2

    .line 38
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->versionCode(Landroid/content/pm/PackageInfo;)J

    move-result-wide v0

    return-wide v0
.end method

.method public static attach(Landroid/app/Activity;Landroid/view/View;)V
    .locals 6

    .line 315
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->test(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/widget/FrameLayout;

    if-nez v0, :cond_0

    goto :goto_0

    .line 316
    :cond_0
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->selected(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->target(Landroid/content/Context;Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    .line 317
    :cond_1
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;->description()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "   CHANGE"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v0, 0x41400000    # 12.0f

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 318
    const/16 v0, 0xc2

    const/16 v2, 0xed

    const/16 v3, 0x10

    invoke-static {v3, v0, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v0, 0x11

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 319
    const-string v0, "Selected RetroArch. Tap to change installation."

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 320
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    .line 321
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v3, 0x30

    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->dp(Landroid/content/Context;I)I

    move-result v3

    const/16 v4, 0x31

    const/4 v5, -0x2

    invoke-direct {v2, v5, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 322
    const/16 v3, 0x40

    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->dp(Landroid/content/Context;I)I

    move-result v3

    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 323
    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda15;

    invoke-direct {v2, p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda15;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 324
    new-instance p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$1;

    invoke-direct {p0, v1, v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$1;-><init>(Landroid/widget/TextView;Landroid/widget/FrameLayout;)V

    invoke-virtual {p1, p0}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 328
    return-void

    .line 315
    :cond_2
    :goto_0
    return-void
.end method

.method public static beginConfiguration(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 3

    .line 330
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->test(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 331
    :cond_0
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->target(Landroid/content/Context;Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;

    move-result-object p1

    if-nez p1, :cond_1

    return-void

    .line 332
    :cond_1
    const-string v0, "setup configuration=started"

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V

    .line 333
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "attempt.folder"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 334
    :try_start_0
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->select(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 335
    :goto_0
    return-void
.end method

.method private static binding(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;)Ljava/lang/String;
    .locals 2

    .line 89
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;->identity:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;->pkg:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->configUri(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static bringBack(Landroid/app/Activity;)V
    .locals 2

    .line 724
    :try_start_0
    const-string v0, "activity"

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    invoke-virtual {p0}, Landroid/app/Activity;->getTaskId()I

    move-result p0

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Landroid/app/ActivityManager;->moveTaskToFront(II)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 725
    :catch_0
    move-exception p0

    :goto_0
    nop

    .line 726
    return-void
.end method

.method private static busy(Landroid/app/Activity;)V
    .locals 7

    .line 734
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->removeOverlay(Landroid/app/Activity;)V

    .line 735
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x2

    const/4 v2, 0x7

    const/16 v3, 0x11

    invoke-static {v1, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 736
    new-instance v1, Landroid/widget/ImageView;

    invoke-direct {v1, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 737
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v4, "drawable"

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "retroarch_setup_background"

    invoke-virtual {v2, v6, v4, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 738
    if-eqz v2, :cond_0

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-static {v4, v2}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 739
    if-eqz v2, :cond_0

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    add-int/lit8 v4, v4, -0xa

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    add-int/lit8 v5, v5, -0xa

    const/4 v6, 0x5

    invoke-static {v2, v6, v6, v4, v5}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 740
    :cond_0
    sget-object v2, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v2, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 741
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v2, "Checking the selected RetroArch...\n\nFolder access is saved."

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v2, 0x41900000    # 18.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 742
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 743
    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda5;-><init>(Landroid/app/Activity;)V

    invoke-static {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/SetupPageClose;->add(Landroid/app/Activity;Landroid/widget/FrameLayout;Ljava/lang/Runnable;)V

    .line 744
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "networkSetupCard"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {v1, p0, v0}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 745
    :catch_0
    move-exception v1

    :goto_0
    nop

    .line 746
    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v1, v4, v4}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 747
    return-void
.end method

.method private static varargs call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Class<",
            "*>;[",
            "Ljava/lang/Object;",
            ")",
            "Ljava/lang/Object;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 80
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    invoke-virtual {p1, p0, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static certificate(Landroid/content/pm/PackageInfo;)Ljava/lang/String;
    .locals 1

    .line 749
    iget-object v0, p0, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    if-eqz v0, :cond_1

    iget-object v0, p0, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    array-length v0, v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 750
    :cond_0
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    const/4 v0, 0x0

    aget-object p0, p0, v0

    invoke-virtual {p0}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object p0

    const/4 v0, 0x2

    invoke-static {p0, v0}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->hash(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 749
    :cond_1
    :goto_0
    const-string p0, ""

    return-object p0
.end method

.method private static changeTarget(Landroid/app/Activity;)V
    .locals 2

    .line 304
    const-string v0, "Opened the RetroArch installation picker"

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->action(Ljava/lang/String;)V

    .line 305
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->targets(Landroid/app/Activity;)Ljava/util/List;

    move-result-object v0

    const-string v1, "Choose RetroArch Nightly"

    invoke-static {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->chooseDialog(Landroid/app/Activity;Ljava/util/List;Ljava/lang/String;)V

    .line 306
    return-void
.end method

.method private static checkProvider(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;
    .locals 2

    .line 364
    invoke-virtual {p1}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object p1

    .line 365
    if-nez p1, :cond_0

    sget-object p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;->MISSING_AUTHORITY:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;

    return-object p0

    .line 366
    :cond_0
    const-string v0, "@"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;->OTHER_PROFILE:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;

    return-object p0

    .line 367
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".documents"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 368
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/content/pm/PackageManager;->resolveContentProvider(Ljava/lang/String;I)Landroid/content/pm/ProviderInfo;

    move-result-object p0

    .line 369
    if-eqz p0, :cond_2

    iget-object p0, p0, Landroid/content/pm/ProviderInfo;->packageName:Ljava/lang/String;

    invoke-virtual {p2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    :cond_2
    sget-object p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;->WRONG_OWNER:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;

    return-object p0

    .line 370
    :cond_3
    const-string p0, "com.android.externalstorage.documents"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    .line 371
    sget-object p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;->WRONG_PROVIDER:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;

    return-object p0

    .line 370
    :cond_4
    nop

    .line 373
    sget-object p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;->ALLOWED:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;

    return-object p0
.end method

.method public static choice(Landroid/app/Activity;Ljava/lang/Object;Ljava/lang/String;Z)Z
    .locals 1

    .line 248
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->test(Landroid/content/Context;)Z

    move-result p2

    const/4 v0, 0x0

    if-nez p2, :cond_7

    const-string p2, "VERSION_CHECK"

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto/16 :goto_2

    .line 249
    :cond_0
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->closeWork(Landroid/app/Activity;)V

    .line 250
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "pending"

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "closed"

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 251
    if-eqz p3, :cond_1

    const-string p1, "Confirmed that RetroArch is installed"

    goto :goto_0

    :cond_1
    const-string p1, "Indicated that RetroArch is not installed"

    :goto_0
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->action(Ljava/lang/String;)V

    .line 252
    if-nez p3, :cond_2

    return v0

    .line 253
    :cond_2
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->targets(Landroid/app/Activity;)Ljava/util/List;

    move-result-object p1

    .line 254
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->isLive()Z

    move-result p2

    if-eqz p2, :cond_3

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "setup visible_retroarch_candidates="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V

    .line 255
    :cond_3
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p2

    const/4 p3, 0x1

    if-eqz p2, :cond_4

    const-string p1, "RetroArch Nightly was not detected. Install Nightly before granting its folder access."

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->nightlyRequired(Landroid/app/Activity;Ljava/lang/String;)V

    return p3

    .line 256
    :cond_4
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->preferredTarget(Landroid/app/Activity;Ljava/util/List;)Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;

    move-result-object p2

    .line 257
    if-eqz p2, :cond_5

    invoke-static {p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->choose(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;)V

    goto :goto_1

    .line 258
    :cond_5
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p2

    if-ne p2, p3, :cond_6

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->choose(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;)V

    goto :goto_1

    .line 259
    :cond_6
    const-string p2, "Choose RetroArch Nightly"

    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->chooseDialog(Landroid/app/Activity;Ljava/util/List;Ljava/lang/String;)V

    .line 260
    :goto_1
    return p3

    .line 248
    :cond_7
    :goto_2
    return v0
.end method

.method private static choose(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;)V
    .locals 4

    .line 263
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->logTarget(Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;)V

    .line 264
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;->version:Ljava/lang/String;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupPolicy;->version(Ljava/lang/String;)[I

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;->version:Ljava/lang/String;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupPolicy;->supportedVersion(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 265
    const-string v0, "setup target_selection=unsupported_version"

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V

    .line 266
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;->description()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " does not meet the required version. Use RetroArch Nightly 1.22.2 or newer."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->nightlyRequired(Landroid/app/Activity;Ljava/lang/String;)V

    return-void

    .line 268
    :cond_0
    iget-wide v0, p1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;->buildTimestamp:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    iget-wide v0, p1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;->buildTimestamp:J

    const-wide/32 v2, 0x6a1ccb80

    cmp-long v0, v0, v2

    if-gez v0, :cond_1

    .line 269
    const-string v0, "setup target_selection=build_too_old"

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V

    .line 270
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;->description()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " was built on "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;->buildTimestamp:J

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupPolicy;->buildDate(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ". Install a RetroArch Nightly built June 1, 2026 or later."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->nightlyRequired(Landroid/app/Activity;Ljava/lang/String;)V

    .line 272
    return-void

    .line 274
    :cond_1
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->hasSetupFolder(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 275
    const-string v0, "setup target_selection=folder_provider_missing"

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V

    .line 276
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;->description()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " does not expose the folder access required by setup. Choose the supported Nightly build."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->nightlyRequired(Landroid/app/Activity;Ljava/lang/String;)V

    return-void

    .line 278
    :cond_2
    :try_start_0
    const-string v0, "user"

    invoke-static {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->pin(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;Ljava/lang/String;)V

    const-string p1, "setup target_selection=accepted"

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V

    const-string p1, "ENABLE"

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->step(Landroid/app/Activity;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 279
    goto :goto_0

    :catch_0
    move-exception p1

    const-string p1, "RetroArch unavailable"

    const-string v0, "The selected installation could not be selected. Reopen setup and try again."

    invoke-static {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->message(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    .line 280
    :goto_0
    return-void
.end method

.method private static chooseDialog(Landroid/app/Activity;Ljava/util/List;Ljava/lang/String;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 282
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/CharSequence;

    .line 283
    const/4 v1, 0x0

    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 284
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;

    .line 285
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;->description()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;->buildDescription()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;->pkg:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    .line 283
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 287
    :cond_0
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, p2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda7;-><init>(Landroid/app/Activity;Ljava/util/List;)V

    .line 288
    invoke-virtual {p2, v0, v1}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance p2, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda8;

    invoke-direct {p2, p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda8;-><init>(Landroid/app/Activity;)V

    .line 292
    const-string v0, "DOWNLOAD NIGHTLY"

    invoke-virtual {p1, v0, p2}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance p2, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda9;

    invoke-direct {p2, p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda9;-><init>(Landroid/app/Activity;)V

    .line 293
    const-string p0, "CLOSE"

    invoke-virtual {p1, p0, p2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    .line 294
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->show(Landroid/app/AlertDialog;)V

    .line 295
    return-void
.end method

.method private static clearFailures(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;Ljava/lang/String;)V
    .locals 1

    .line 406
    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->failureKey(Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, ".count"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p0, p2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, ".prompt"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p0, p2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ".attempt"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 407
    return-void
.end method

.method public static close(Landroid/app/Activity;)V
    .locals 4

    .line 465
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->test(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 466
    :cond_0
    const-string v0, "Closed RetroArch setup"

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->action(Ljava/lang/String;)V

    .line 467
    const-string v0, "setup flow=closed"

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V

    .line 468
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->closeWork(Landroid/app/Activity;)V

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "pending"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "closed"

    const/4 v3, 0x1

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 469
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "pendingRetroArchConfigPackage"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 470
    :goto_0
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "waitingForRetroArchDetectionAccess"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Field;->setBoolean(Ljava/lang/Object;Z)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception p0

    .line 471
    :goto_1
    return-void
.end method

.method private static closeAndRemove(Landroid/app/Activity;)V
    .locals 0

    .line 727
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->close(Landroid/app/Activity;)V

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->removeOverlay(Landroid/app/Activity;)V

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->refresh(Landroid/app/Activity;)V

    return-void
.end method

.method private static closeVerificationProfile(Lcom/chimeragaming/pixelnavigator/ui/RetroArchVerificationProfile;)V
    .locals 0

    .line 704
    if-nez p0, :cond_0

    return-void

    .line 705
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchVerificationProfile;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 706
    goto :goto_0

    :catch_0
    move-exception p0

    const-string p0, "setup verification_profile=temporary_cleanup_unavailable"

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V

    .line 707
    :goto_0
    return-void
.end method

.method private static closeWork(Landroid/app/Activity;)V
    .locals 5

    .line 461
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->state(Landroid/app/Activity;)Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;

    move-result-object v0

    iget-wide v1, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;->generation:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    iput-wide v1, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;->generation:J

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;->busy:Z

    .line 462
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "verification_folder_request"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 463
    return-void
.end method

.method private static configUri(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 88
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->settings(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "retroarch_managed_config_uri.v2."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, ""

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static configurationSaved(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 3

    .line 337
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->test(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 338
    :cond_0
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->target(Landroid/content/Context;Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    .line 339
    :cond_1
    :try_start_0
    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->select(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 340
    const-string v1, "setup configuration=saved"

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V

    .line 341
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "profile"

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->configUri(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v1, "pending"

    const/4 v2, 0x1

    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v1, "step"

    const-string v2, "VERIFY"

    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 342
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->settings(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v1, "retroarch_network_verified"

    const/4 v2, 0x0

    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 343
    const-string p1, "folder"

    invoke-static {p0, v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->clearFailures(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;Ljava/lang/String;)V

    .line 344
    return-void

    .line 339
    :catch_0
    move-exception p0

    return-void
.end method

.method public static consumeClosedResult(Landroid/app/Activity;)Z
    .locals 2

    .line 472
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->test(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "closed"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method private static current(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;JLcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;)Z
    .locals 2

    .line 474
    iget-wide v0, p1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;->generation:J

    cmp-long p1, v0, p2

    const/4 p2, 0x0

    if-nez p1, :cond_2

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_2

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 475
    :cond_0
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->selected(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->target(Landroid/content/Context;Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;

    move-result-object p0

    if-eqz p0, :cond_1

    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;->identity:Ljava/lang/String;

    iget-object p1, p4, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;->identity:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p2, 0x1

    :cond_1
    return p2

    .line 474
    :cond_2
    :goto_0
    return p2
.end method

.method public static debugSnapshot(Landroid/app/Activity;)V
    .locals 18

    .line 157
    move-object/from16 v7, p0

    const-string v8, "retroarch candidate="

    const-string v9, ""

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->isLive()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 159
    :cond_0
    :try_start_0
    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v10

    .line 160
    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->settings(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 161
    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->selected(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v11

    .line 162
    const-string v1, "retroarch_package"

    invoke-interface {v0, v1, v9}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 163
    invoke-static {v7, v12}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->target(Landroid/content/Context;Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;

    move-result-object v1

    .line 164
    const-string v2, "verified"

    invoke-interface {v10, v2, v9}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 165
    const-string v3, "absent"

    .line 166
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_2

    .line 168
    if-eqz v1, :cond_1

    .line 167
    invoke-static {v7, v12}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->configUri(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    .line 168
    invoke-static {v7, v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->binding(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "matches"

    goto :goto_0

    :cond_1
    const-string v1, "stale"

    :goto_0
    move-object v3, v1

    .line 170
    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "retroarch snapshot selected="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v11}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->diagnosticPackage(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " configured="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 171
    invoke-static {v12}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->diagnosticPackage(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " pending="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "pending"

    .line 172
    const/4 v4, 0x0

    invoke-interface {v10, v2, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " step="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "step"

    .line 173
    invoke-interface {v10, v2, v9}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->diagnosticStep(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " closed="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "closed"

    .line 174
    invoke-interface {v10, v2, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " verified_flag="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "retroarch_network_verified"

    .line 175
    invoke-interface {v0, v2, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " verification_binding="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 170
    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_5

    .line 179
    nop

    .line 180
    :try_start_1
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/ContentResolver;->getPersistedUriPermissions()Ljava/util/List;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    .line 181
    goto :goto_1

    :catch_0
    move-exception v0

    :try_start_2
    const-string v0, "retroarch snapshot grants=unavailable"

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V

    const/4 v0, 0x0

    :goto_1
    move-object v13, v0

    .line 182
    sget-object v14, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->KNOWN_PACKAGES:[Ljava/lang/String;

    array-length v15, v14

    move v6, v4

    :goto_2
    if-ge v6, v15, :cond_5

    aget-object v5, v14, v6
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_5

    .line 184
    :try_start_3
    invoke-virtual {v5, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    invoke-virtual {v5, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const-string v0, "confirmed_nightly"

    .line 185
    invoke-interface {v10, v0, v9}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_3
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_3 .. :try_end_3} :catch_4
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_3

    .line 184
    move-object/from16 v1, p0

    move-object v2, v5

    move-object/from16 v16, v5

    move-object v5, v0

    move/from16 v17, v6

    move-object v6, v13

    :try_start_4
    invoke-static/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->logCandidate(Landroid/app/Activity;Ljava/lang/String;ZZLjava/lang/String;Ljava/util/List;)V
    :try_end_4
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_4 .. :try_end_4} :catch_2
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_1

    goto :goto_5

    .line 190
    :catch_1
    move-exception v0

    goto :goto_3

    .line 186
    :catch_2
    move-exception v0

    goto :goto_4

    .line 190
    :catch_3
    move-exception v0

    move-object/from16 v16, v5

    move/from16 v17, v6

    .line 191
    :goto_3
    :try_start_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static/range {v16 .. v16}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->diagnosticPackage(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " snapshot=unavailable"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V

    goto :goto_6

    .line 186
    :catch_4
    move-exception v0

    move-object/from16 v16, v5

    move/from16 v17, v6

    .line 187
    :goto_4
    move-object/from16 v1, v16

    invoke-virtual {v1, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {v1, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 188
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->diagnosticPackage(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " installed=false"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V
    :try_end_5
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_5} :catch_5

    .line 192
    :cond_4
    :goto_5
    nop

    .line 182
    :goto_6
    add-int/lit8 v6, v17, 0x1

    goto :goto_2

    .line 196
    :cond_5
    goto :goto_7

    .line 194
    :catch_5
    move-exception v0

    .line 195
    const-string v0, "retroarch snapshot state=unavailable"

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V

    .line 197
    :goto_7
    return-void
.end method

.method private static diagnosticBuildDate(J)Ljava/lang/String;
    .locals 2

    .line 138
    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-nez v0, :cond_0

    const-string p0, "unknown"

    goto :goto_0

    :cond_0
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupPolicy;->buildDate(J)Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method private static diagnosticPackage(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 127
    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "N/A"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 128
    :cond_0
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->KNOWN_PACKAGES:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, v0, v2

    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    return-object v3

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 129
    :cond_2
    const-string p0, "other"

    return-object p0

    .line 127
    :cond_3
    :goto_1
    const-string p0, "none"

    return-object p0
.end method

.method private static diagnosticStep(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 142
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    :cond_0
    goto :goto_0

    :sswitch_0
    const-string v0, "ENABLE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_1

    :sswitch_1
    const-string v0, "VERSION_CHECK"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    goto :goto_1

    :sswitch_2
    const-string v0, "VERIFY"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x2

    goto :goto_1

    :goto_0
    const/4 p0, -0x1

    :goto_1
    packed-switch p0, :pswitch_data_0

    .line 146
    const-string p0, "none"

    return-object p0

    .line 145
    :pswitch_0
    const-string p0, "verify"

    return-object p0

    .line 144
    :pswitch_1
    const-string p0, "enable"

    return-object p0

    .line 143
    :pswitch_2
    const-string p0, "version_check"

    return-object p0

    :sswitch_data_0
    .sparse-switch
        -0x694c8387 -> :sswitch_2
        0x320b8ea1 -> :sswitch_1
        0x7a281983 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static diagnosticVersion(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 133
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupPolicy;->version(Ljava/lang/String;)[I

    move-result-object p0

    .line 134
    if-nez p0, :cond_0

    const-string p0, "unknown"

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    aget v1, p0, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v2, 0x1

    aget v2, p0, v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x2

    aget p0, p0, v1

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method private static download(Landroid/app/Activity;)V
    .locals 3

    .line 309
    const-string v0, "Requested the RetroArch Nightly download"

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->action(Ljava/lang/String;)V

    .line 310
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->closeWork(Landroid/app/Activity;)V

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "pending"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 311
    :try_start_0
    const-string v0, "prepareRetroArchNightlyDownload"

    new-array v1, v2, [Ljava/lang/Class;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p0, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 312
    goto :goto_0

    :catch_0
    move-exception v0

    const-string v0, "Nightly download"

    const-string v1, "Close setup and reopen it to retry the Nightly download."

    invoke-static {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->message(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    .line 313
    :goto_0
    return-void
.end method

.method private static dp(Landroid/content/Context;I)I
    .locals 0

    .line 785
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

.method public static entered(Landroid/app/Activity;Ljava/lang/Object;)Z
    .locals 11

    .line 231
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->test(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 232
    :cond_0
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 233
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->isLive()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setup step="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->diagnosticStep(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V

    .line 234
    :cond_1
    const-string v0, "VERSION_CHECK"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "closed"

    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 235
    :cond_2
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->selected(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->target(Landroid/content/Context;Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;

    move-result-object v2

    .line 236
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v3, 0x1

    const-string v4, "step"

    const-string v5, "VERIFY"

    const-string v6, "pending"

    const-string v7, "ENABLE"

    if-eqz v0, :cond_4

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0, v6, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_4

    if-eqz v2, :cond_4

    iget-object v0, v2, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;->identity:Ljava/lang/String;

    .line 237
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v8

    const-string v9, "confirmed_nightly"

    const-string v10, ""

    invoke-interface {v8, v9, v10}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 238
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0, v4, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 239
    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_3

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_4

    :cond_3
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda6;-><init>(Landroid/app/Activity;Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return v3

    .line 241
    :cond_4
    invoke-virtual {v7, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    :cond_5
    if-eqz v2, :cond_6

    .line 242
    :try_start_0
    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->select(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;)V

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v6, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v4, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 243
    :catch_0
    move-exception p0

    :goto_0
    nop

    .line 245
    :cond_6
    return v1
.end method

.method private static failure(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;)Z
    .locals 10

    .line 409
    const/4 p2, 0x0

    if-nez p3, :cond_0

    return p2

    .line 410
    :cond_0
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-static {p3, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->failureKey(Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 411
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "attempt."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, ""

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 412
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v2

    .line 413
    :cond_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ".count"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v4, p2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ".prompt"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v0, v6, p2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v6

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ".attempt"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 414
    invoke-interface {v0, v8, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 413
    invoke-static {v4, v6, v3, v2, p2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupPolicy;->fail(IILjava/lang/String;Ljava/lang/String;Z)Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupPolicy$Failure;

    move-result-object v2

    .line 415
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget v5, v2, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupPolicy$Failure;->count:I

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget v5, v2, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupPolicy$Failure;->promptedAt:I

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupPolicy$Failure;->attempt:Ljava/lang/String;

    invoke-interface {v3, v1, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 416
    iget-boolean v1, v2, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupPolicy$Failure;->prompt:Z

    if-nez v1, :cond_2

    return p2

    .line 417
    :cond_2
    const-string p2, "folder"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    const-string v1, "setup recovery=folder_retries"

    goto :goto_0

    :cond_3
    const-string v1, "setup recovery=verification_retries"

    :goto_0
    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V

    .line 418
    new-instance v1, Ljava/util/HashSet;

    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    const-string v3, "tried"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    iget-object v2, p3, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;->identity:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 419
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->state(Landroid/app/Activity;)Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;

    move-result-object v0

    iget-boolean v2, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;->recoveryVisible:Z

    const/4 v3, 0x1

    if-eqz v2, :cond_4

    return v3

    :cond_4
    iput-boolean v3, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;->recoveryVisible:Z

    .line 420
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 421
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->targets(Landroid/app/Activity;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;

    iget-object v6, v5, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;->identity:Ljava/lang/String;

    invoke-interface {v1, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_5

    iget-object v6, v5, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;->version:Ljava/lang/String;

    iget-wide v7, v5, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;->buildTimestamp:J

    .line 422
    invoke-static {v6, v7, v8}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupPolicy;->eligibleBuild(Ljava/lang/String;J)Z

    move-result v6

    if-eqz v6, :cond_5

    .line 423
    invoke-static {p0, v5}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->hasSetupFolder(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;)Z

    move-result v6

    if-eqz v6, :cond_5

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 421
    :cond_5
    goto :goto_1

    .line 424
    :cond_6
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "PixelNavigator could not finish linking "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p3}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;->description()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v1, " after three attempts. The wrong installation or profile may be selected.\n\n"

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    .line 425
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_7

    const-string p2, "Check the folder permission for this RetroArch."

    goto :goto_2

    :cond_7
    const-string p2, "Use Quit RetroArch before retrying so it can load the saved profile."

    :goto_2
    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 426
    new-instance p3, Landroid/app/AlertDialog$Builder;

    invoke-direct {p3, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "Setup keeps repeating"

    invoke-virtual {p3, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p3

    invoke-virtual {p3, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    .line 427
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_8

    const-string p3, "DOWNLOAD NIGHTLY"

    goto :goto_3

    :cond_8
    const-string p3, "TRY ANOTHER RETROARCH"

    :goto_3
    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda31;

    invoke-direct {v1, v2, p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda31;-><init>(Ljava/util/List;Landroid/app/Activity;)V

    invoke-virtual {p2, p3, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    new-instance p3, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda32;

    invoke-direct {p3, p1, p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda32;-><init>(Ljava/lang/String;Landroid/app/Activity;)V

    .line 434
    const-string p1, "RETRY THIS RETROARCH"

    invoke-virtual {p2, p1, p3}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance p2, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda33;

    invoke-direct {p2, p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda33;-><init>(Landroid/app/Activity;)V

    .line 440
    const-string p0, "CLOSE"

    invoke-virtual {p1, p0, p2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    .line 441
    new-instance p1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda34;

    invoke-direct {p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda34;-><init>(Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;)V

    invoke-virtual {p0, p1}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->show(Landroid/app/AlertDialog;)V

    return v3
.end method

.method private static failureKey(Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 404
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "fail."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;->identity:Ljava/lang/String;

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->hash(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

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

.method private static finishFailure(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;JLcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;Ljava/lang/String;)V
    .locals 0

    .line 709
    invoke-static {p0, p1, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->current(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;JLcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;)Z

    move-result p2

    if-nez p2, :cond_0

    return-void

    .line 710
    :cond_0
    const-string p2, "RetroArch verification failed"

    invoke-static {p2}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->major(Ljava/lang/String;)V

    .line 711
    const-string p2, "setup verification=failed"

    invoke-static {p2}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V

    .line 712
    const/4 p2, 0x0

    iput-boolean p2, p1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;->busy:Z

    const-string p1, "VERIFY"

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->step(Landroid/app/Activity;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->bringBack(Landroid/app/Activity;)V

    .line 713
    const-string p1, "verify"

    invoke-static {p0, p1, p5, p4}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->failure(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;)Z

    move-result p1

    if-eqz p1, :cond_1

    return-void

    .line 714
    :cond_1
    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string p2, "RetroArch connection not verified"

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1, p5}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance p2, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda25;

    invoke-direct {p2, p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda25;-><init>(Landroid/app/Activity;)V

    .line 715
    const-string p3, "RETRY"

    invoke-virtual {p1, p3, p2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance p2, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda26;

    invoke-direct {p2, p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda26;-><init>(Landroid/app/Activity;)V

    .line 716
    const-string p3, "CHANGE RETROARCH"

    invoke-virtual {p1, p3, p2}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance p2, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda27;

    invoke-direct {p2, p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda27;-><init>(Landroid/app/Activity;)V

    .line 717
    const-string p0, "CLOSE"

    invoke-virtual {p1, p0, p2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->show(Landroid/app/AlertDialog;)V

    .line 718
    return-void
.end method

.method public static folderFailure(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 2

    .line 394
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->test(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 395
    :cond_0
    if-eqz p1, :cond_1

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "cancel"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 396
    const-string p0, "Cancelled RetroArch folder authorization"

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->action(Ljava/lang/String;)V

    .line 397
    const-string p0, "setup folder=cancelled"

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V

    .line 398
    const/4 p0, 0x1

    return p0

    .line 400
    :cond_1
    const-string v0, "RetroArch folder access failed"

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->major(Ljava/lang/String;)V

    .line 401
    const-string v0, "setup folder=failed"

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V

    .line 402
    const-string v0, "folder"

    invoke-static {p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->target(Landroid/content/Context;Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;

    move-result-object p2

    invoke-static {p0, v0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->failure(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;)Z

    move-result p0

    return p0
.end method

.method private static generated(Landroid/app/Activity;)V
    .locals 4

    .line 356
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->selected(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->target(Landroid/content/Context;Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;

    move-result-object v0

    .line 357
    if-nez v0, :cond_0

    const-string v0, "The selected RetroArch is no longer installed."

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->nightlyRequired(Landroid/app/Activity;Ljava/lang/String;)V

    return-void

    .line 358
    :cond_0
    :try_start_0
    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->select(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;)V

    const-string v1, "configureGeneratedRetroArchProfile"

    const-class v2, Ljava/lang/String;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;->pkg:Ljava/lang/String;

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {p0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 359
    goto :goto_0

    :catch_0
    move-exception v1

    const-string v1, "The PixelNavigator profile could not be created."

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;->pkg:Ljava/lang/String;

    invoke-static {p0, v1, v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->folderFailure(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)Z

    .line 360
    :goto_0
    return-void
.end method

.method private static hasSetupFolder(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;)Z
    .locals 1

    .line 107
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;->pkg:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ".documents"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/content/pm/PackageManager;->resolveContentProvider(Ljava/lang/String;I)Landroid/content/pm/ProviderInfo;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0
.end method

.method private static hash(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 91
    :try_start_0
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-byte v3, p0, v2

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v5, "%02x"

    and-int/lit16 v3, v3, 0xff

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v4, v5, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 92
    :catch_0
    move-exception p0

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method public static installerReturned(Landroid/app/Activity;)Z
    .locals 18

    .line 760
    move-object/from16 v1, p0

    const-string v2, "install_version"

    const-string v3, "install_certificate"

    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->test(Landroid/content/Context;)Z

    move-result v0

    const/4 v4, 0x0

    if-eqz v0, :cond_0

    return v4

    .line 761
    :cond_0
    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v5

    const-string v0, "closed"

    invoke-interface {v5, v0, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6

    const-string v7, "install_package"

    const-string v0, ""

    invoke-interface {v5, v7, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 763
    :try_start_0
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v10

    const/16 v11, 0x40

    invoke-virtual {v10, v8, v11}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v10

    .line 764
    invoke-interface {v5, v3, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 765
    invoke-static {v10}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->versionCode(Landroid/content/pm/PackageInfo;)J

    move-result-wide v11

    .line 766
    iget-object v13, v10, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    const-wide/16 v16, 0x3e8

    div-long v14, v14, v16

    invoke-static {v13, v11, v12, v14, v15}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupPolicy;->buildTimestamp(Ljava/lang/String;JJ)J

    move-result-wide v13

    .line 767
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v15

    if-nez v15, :cond_1

    move-object/from16 v16, v10

    const-wide/16 v9, -0x1

    invoke-interface {v5, v2, v9, v10}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v9

    cmp-long v9, v11, v9

    if-nez v9, :cond_1

    .line 768
    invoke-static/range {v16 .. v16}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->certificate(Landroid/content/pm/PackageInfo;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    move-object/from16 v0, v16

    iget-object v9, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-static {v9}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupPolicy;->supportedVersion(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_1

    iget-object v0, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    .line 769
    invoke-static {v0, v13, v14}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupPolicy;->eligibleBuild(Ljava/lang/String;J)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    move v0, v4

    .line 770
    :goto_0
    move v9, v0

    goto :goto_1

    :catch_0
    move-exception v0

    move v9, v4

    .line 771
    :goto_1
    :try_start_1
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v10, "pendingUpdateFile"

    invoke-virtual {v0, v10}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v10, 0x1

    invoke-virtual {v0, v10}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/io/File;

    .line 772
    const-string v11, "com.chimeragaming.pixelnavigator.updates.AppUpdateInstaller"

    invoke-static {v11}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->singleton(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v11

    const-string v12, "delete"

    const-class v13, Ljava/io/File;

    filled-new-array {v13}, [Ljava/lang/Class;

    move-result-object v13

    filled-new-array {v10}, [Ljava/lang/Object;

    move-result-object v10

    invoke-static {v11, v12, v13, v10}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v10, 0x0

    invoke-virtual {v0, v1, v10}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    .line 773
    :catch_1
    move-exception v0

    :goto_2
    nop

    .line 774
    invoke-interface {v5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v7}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "pending"

    invoke-interface {v0, v2, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 775
    if-eqz v6, :cond_2

    const/4 v1, 0x1

    return v1

    .line 776
    :cond_2
    const-string v2, "VERSION_CHECK"

    if-eqz v9, :cond_3

    .line 777
    :try_start_2
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;

    invoke-direct {v0, v1, v8}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const-string v3, "official_download"

    invoke-static {v1, v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->pin(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;Ljava/lang/String;)V

    const-string v0, "ENABLE"

    invoke-static {v1, v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->step(Landroid/app/Activity;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .line 778
    goto :goto_3

    :catch_2
    move-exception v0

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->step(Landroid/app/Activity;Ljava/lang/String;)V

    goto :goto_3

    .line 780
    :cond_3
    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->step(Landroid/app/Activity;Ljava/lang/String;)V

    .line 781
    const-string v0, "Nightly installation not confirmed"

    const-string v2, "Installation may have been cancelled or blocked. Retry the Nightly download, or select Yes if you installed a supported Nightly elsewhere. Folder permissions already granted are retained."

    invoke-static {v1, v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->message(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    .line 783
    :goto_3
    const/4 v1, 0x1

    return v1
.end method

.method static isAllowedProvider(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;)Z
    .locals 0

    .line 377
    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->checkProvider(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;

    move-result-object p0

    sget-object p1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;->ALLOWED:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isVerified(Landroid/content/Context;)Z
    .locals 4

    .line 444
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->settings(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "retroarch_network_verified"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_0

    return v2

    .line 445
    :cond_0
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->settings(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "retroarch_package"

    const-string v3, ""

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->target(Landroid/content/Context;Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;

    move-result-object v1

    .line 446
    if-eqz v1, :cond_3

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->configUri(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 447
    :cond_1
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "verified"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 448
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 449
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->binding(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, v2, p0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/4 p0, 0x1

    return p0

    .line 451
    :cond_2
    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->binding(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 446
    :cond_3
    :goto_0
    return v2
.end method

.method static synthetic lambda$attach$8(Landroid/app/Activity;Landroid/view/View;)V
    .locals 2

    .line 323
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->closeWork(Landroid/app/Activity;)V

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "pending"

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->targets(Landroid/app/Activity;)Ljava/util/List;

    move-result-object p1

    const-string v0, "Choose RetroArch Nightly"

    invoke-static {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->chooseDialog(Landroid/app/Activity;Ljava/util/List;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$busy$38(Landroid/app/Activity;)V
    .locals 0

    .line 743
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->closeAndRemove(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic lambda$chooseDialog$2(Landroid/app/Activity;Ljava/util/List;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 289
    const-string p2, "Selected a RetroArch installation"

    invoke-static {p2}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->action(Ljava/lang/String;)V

    .line 290
    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->choose(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;)V

    .line 291
    return-void
.end method

.method static synthetic lambda$chooseDialog$3(Landroid/app/Activity;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 292
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->download(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic lambda$chooseDialog$4(Landroid/app/Activity;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 293
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->closeAndRemove(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic lambda$entered$1(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 0

    .line 239
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->step(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$failure$11(Ljava/util/List;Landroid/app/Activity;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 428
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->download(Landroid/app/Activity;)V

    goto :goto_0

    .line 430
    :cond_0
    const-string p2, "Chose to try another RetroArch installation"

    invoke-static {p2}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->action(Ljava/lang/String;)V

    .line 431
    const-string p2, "Choose another RetroArch Nightly"

    invoke-static {p1, p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->chooseDialog(Landroid/app/Activity;Ljava/util/List;Ljava/lang/String;)V

    .line 433
    :goto_0
    return-void
.end method

.method static synthetic lambda$failure$12(Ljava/lang/String;Landroid/app/Activity;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 435
    const-string p2, "folder"

    invoke-virtual {p2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 436
    const-string p0, "Retried RetroArch profile setup"

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->action(Ljava/lang/String;)V

    .line 437
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->generated(Landroid/app/Activity;)V

    goto :goto_0

    .line 438
    :cond_0
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->retry(Landroid/app/Activity;)V

    .line 439
    :goto_0
    return-void
.end method

.method static synthetic lambda$failure$13(Landroid/app/Activity;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 440
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->closeAndRemove(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic lambda$failure$14(Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;Landroid/content/DialogInterface;)V
    .locals 0

    .line 441
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;->recoveryVisible:Z

    return-void
.end method

.method static synthetic lambda$finishFailure$35(Landroid/app/Activity;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 715
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->retry(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic lambda$finishFailure$36(Landroid/app/Activity;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 716
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->changeTarget(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic lambda$finishFailure$37(Landroid/app/Activity;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 717
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->closeAndRemove(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic lambda$launchVerification$23(Lcom/chimeragaming/pixelnavigator/ui/RetroArchVerificationProfile;)V
    .locals 0

    .line 631
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->closeVerificationProfile(Lcom/chimeragaming/pixelnavigator/ui/RetroArchVerificationProfile;)V

    return-void
.end method

.method static synthetic lambda$launchVerification$24(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;JLcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection;Lcom/chimeragaming/pixelnavigator/ui/RetroArchVerificationProfile;)V
    .locals 0

    .line 641
    invoke-static/range {p0 .. p6}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->verifySession(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;JLcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection;Lcom/chimeragaming/pixelnavigator/ui/RetroArchVerificationProfile;)V

    return-void
.end method

.method static synthetic lambda$launchVerification$25(Lcom/chimeragaming/pixelnavigator/ui/RetroArchVerificationProfile;)V
    .locals 0

    .line 643
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->closeVerificationProfile(Lcom/chimeragaming/pixelnavigator/ui/RetroArchVerificationProfile;)V

    return-void
.end method

.method static synthetic lambda$message$39(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 787
    return-void
.end method

.method static synthetic lambda$nightlyRequired$5(Landroid/app/Activity;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 299
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->download(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic lambda$nightlyRequired$6(Landroid/app/Activity;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 300
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->changeTarget(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic lambda$nightlyRequired$7(Landroid/app/Activity;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 301
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->closeAndRemove(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic lambda$openVerification$17(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;JLcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;ILandroid/net/Uri;Ljava/lang/String;)V
    .locals 0

    .line 588
    invoke-static/range {p0 .. p7}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->prepareVerification(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;JLcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;ILandroid/net/Uri;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$prepareVerification$18(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;JLcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;)Z
    .locals 0

    .line 596
    invoke-static {p0, p1, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->current(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;JLcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method static synthetic lambda$prepareVerification$19(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;JLcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;)V
    .locals 6

    .line 598
    const-string v5, "RetroArch is already answering on the tracking connection. Use Quit RetroArch in the running sessions, then retry the selected Nightly. Folder access is already saved."

    move-object v0, p0

    move-object v1, p1

    move-wide v2, p2

    move-object v4, p4

    invoke-static/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->finishFailure(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;JLcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$prepareVerification$20(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;JLcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;)V
    .locals 6

    .line 611
    const-string v5, "PixelNavigator could not open a temporary verification profile. Check the RetroArch folder access and try again."

    move-object v0, p0

    move-object v1, p1

    move-wide v2, p2

    move-object v4, p4

    invoke-static/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->finishFailure(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;JLcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$prepareVerification$21(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;JLcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;ILcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection;Lcom/chimeragaming/pixelnavigator/ui/RetroArchVerificationProfile;)V
    .locals 9

    .line 618
    nop

    .line 619
    invoke-virtual/range {p7 .. p7}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchVerificationProfile;->path()Ljava/lang/String;

    move-result-object v7

    .line 618
    move-object v0, p0

    move-object v1, p1

    move-wide v2, p2

    move-object v4, p4

    move v5, p5

    move-object v6, p6

    move-object/from16 v8, p7

    invoke-static/range {v0 .. v8}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->launchVerification(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;JLcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;ILcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/RetroArchVerificationProfile;)V

    return-void
.end method

.method static synthetic lambda$prepareVerification$22(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;JLcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;)V
    .locals 6

    .line 622
    const-string v5, "The local RetroArch connection could not be checked. Retry verification."

    move-object v0, p0

    move-object v1, p1

    move-wide v2, p2

    move-object v4, p4

    invoke-static/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->finishFailure(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;JLcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$requestVerificationFolder$15(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;Landroid/content/DialogInterface;I)V
    .locals 1

    .line 500
    const-string p2, "Opened the RetroArch verification folder picker"

    invoke-static {p2}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->action(Ljava/lang/String;)V

    .line 501
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->binding(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;)Ljava/lang/String;

    move-result-object p3

    const-string v0, "verification_folder_request"

    invoke-interface {p2, v0, p3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 503
    :try_start_0
    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;->pkg:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchConfigAccess;->launchFolderPicker(Landroid/app/Activity;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 508
    goto :goto_1

    .line 504
    :catch_0
    move-exception p1

    goto :goto_0

    :catch_1
    move-exception p1

    .line 505
    :goto_0
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 506
    const-string p1, "RetroArch verification folder picker could not open"

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->major(Ljava/lang/String;)V

    .line 507
    const-string p1, "RetroArch folder unavailable"

    const-string p2, "Reopen verification and try again."

    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->message(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    .line 509
    :goto_1
    return-void
.end method

.method static synthetic lambda$targets$0(Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;)J
    .locals 2

    .line 103
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;->buildTimestamp:J

    return-wide v0
.end method

.method static synthetic lambda$verificationFolderResult$16(Landroid/app/Activity;Ljava/lang/String;Landroid/content/SharedPreferences;)V
    .locals 1

    .line 539
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->selected(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->target(Landroid/content/Context;Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;

    move-result-object v0

    .line 540
    if-eqz v0, :cond_0

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->binding(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "closed"

    const/4 v0, 0x0

    invoke-interface {p2, p1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_0

    .line 541
    const-string p1, "verify_display"

    invoke-interface {p2, p1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->openVerification(Landroid/app/Activity;I)Z

    .line 543
    :cond_0
    return-void
.end method

.method static synthetic lambda$verifySession$26(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;JLcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;)Z
    .locals 0

    .line 654
    invoke-static {p0, p1, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->current(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;JLcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method static synthetic lambda$verifySession$27(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;JLcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;)V
    .locals 6

    .line 657
    const-string v5, "The RetroArch connection could not be checked. Quit RetroArch and retry."

    move-object v0, p0

    move-object v1, p1

    move-wide v2, p2

    move-object v4, p4

    invoke-static/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->finishFailure(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;JLcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$verifySession$28(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;JLcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$Verification;)V
    .locals 6

    .line 663
    iget-object v5, p5, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$Verification;->error:Ljava/lang/String;

    move-object v0, p0

    move-object v1, p1

    move-wide v2, p2

    move-object v4, p4

    invoke-static/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->finishFailure(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;JLcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$verifySession$29(Lcom/chimeragaming/pixelnavigator/ui/RetroArchVerificationProfile;)V
    .locals 0

    .line 668
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->closeVerificationProfile(Lcom/chimeragaming/pixelnavigator/ui/RetroArchVerificationProfile;)V

    return-void
.end method

.method static synthetic lambda$verifySession$30(Lcom/chimeragaming/pixelnavigator/ui/RetroArchVerificationProfile;)V
    .locals 0

    .line 675
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->closeVerificationProfile(Lcom/chimeragaming/pixelnavigator/ui/RetroArchVerificationProfile;)V

    return-void
.end method

.method static synthetic lambda$verifySession$31(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;JLcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;)Z
    .locals 0

    .line 685
    invoke-static {p0, p1, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->current(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;JLcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method static synthetic lambda$verifySession$32(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;JLcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;)V
    .locals 0

    .line 692
    invoke-static {p0, p1, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->current(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;JLcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    iput-boolean p0, p1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;->busy:Z

    :cond_0
    return-void
.end method

.method static synthetic lambda$verifySession$33(Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$Verification;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;JLcom/chimeragaming/pixelnavigator/ui/RetroArchVerificationProfile;)V
    .locals 7

    .line 683
    :try_start_0
    iget-boolean p0, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$Verification;->contentless:Z

    if-eqz p0, :cond_0

    iget-object p0, p2, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;->version:Ljava/lang/String;

    new-instance v6, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda10;

    move-object v0, v6

    move-object v1, p3

    move-object v2, p4

    move-wide v3, p5

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda10;-><init>(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;JLcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;)V

    .line 684
    invoke-virtual {p1, p0, v6}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection;->quitVerifiedContentless(Ljava/lang/String;Ljava/util/function/BooleanSupplier;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 686
    :goto_0
    if-eqz p0, :cond_1

    const-string p0, "setup verification_return=temporary_session_exit_requested"

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V

    goto :goto_1

    .line 687
    :cond_1
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->logVerificationExitFailure()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 691
    :goto_1
    invoke-static {p7}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->closeVerificationProfile(Lcom/chimeragaming/pixelnavigator/ui/RetroArchVerificationProfile;)V

    .line 692
    new-instance p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda11;

    move-object v0, p0

    move-object v1, p3

    move-object v2, p4

    move-wide v3, p5

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda11;-><init>(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;JLcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;)V

    goto :goto_2

    .line 691
    :catchall_0
    move-exception p0

    goto :goto_3

    .line 688
    :catch_0
    move-exception p0

    .line 689
    :try_start_1
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->logVerificationExitFailure()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 691
    invoke-static {p7}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->closeVerificationProfile(Lcom/chimeragaming/pixelnavigator/ui/RetroArchVerificationProfile;)V

    .line 692
    new-instance p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda11;

    move-object v0, p0

    move-object v1, p3

    move-object v2, p4

    move-wide v3, p5

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda11;-><init>(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;JLcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;)V

    :goto_2
    invoke-virtual {p3, p0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 693
    nop

    .line 694
    return-void

    .line 691
    :goto_3
    invoke-static {p7}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->closeVerificationProfile(Lcom/chimeragaming/pixelnavigator/ui/RetroArchVerificationProfile;)V

    .line 692
    new-instance p1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda11;

    move-object v0, p1

    move-object v1, p3

    move-object v2, p4

    move-wide v3, p5

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda11;-><init>(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;JLcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;)V

    invoke-virtual {p3, p1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 693
    throw p0
.end method

.method static synthetic lambda$verifySession$34(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;JLcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;Lcom/chimeragaming/pixelnavigator/ui/RetroArchVerificationProfile;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$Verification;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection;)V
    .locals 11

    .line 667
    move-object/from16 v9, p5

    invoke-static {p0, p1, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->current(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;JLcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 668
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->WORK:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda28;

    invoke-direct {v1, v9}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda28;-><init>(Lcom/chimeragaming/pixelnavigator/ui/RetroArchVerificationProfile;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 669
    return-void

    .line 672
    :cond_0
    :try_start_0
    const-string v0, "acceptVerifiedRetroArchNetwork"

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    new-array v1, v1, [Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    move-object v5, p0

    :try_start_1
    invoke-static {p0, v0, v2, v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 673
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->refresh(Landroid/app/Activity;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 680
    nop

    .line 681
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->WORK:Ljava/util/concurrent/ExecutorService;

    new-instance v10, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda30;

    move-object v1, v10

    move-object/from16 v2, p6

    move-object/from16 v3, p7

    move-object v4, p4

    move-object v5, p0

    move-object v6, p1

    move-wide v7, p2

    move-object/from16 v9, p5

    invoke-direct/range {v1 .. v9}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda30;-><init>(Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$Verification;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;JLcom/chimeragaming/pixelnavigator/ui/RetroArchVerificationProfile;)V

    invoke-interface {v0, v10}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 695
    return-void

    .line 674
    :catch_0
    move-exception v0

    goto :goto_0

    :catch_1
    move-exception v0

    move-object v5, p0

    .line 675
    :goto_0
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->WORK:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda29;

    invoke-direct {v1, v9}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda29;-><init>(Lcom/chimeragaming/pixelnavigator/ui/RetroArchVerificationProfile;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 676
    const-string v0, "setup verification=completion_failed"

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V

    .line 677
    const-string v8, "The connection passed, but setup could not finish. Retry verification."

    move-object v3, p0

    move-object v4, p1

    move-wide v5, p2

    move-object v7, p4

    invoke-static/range {v3 .. v8}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->finishFailure(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;JLcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;Ljava/lang/String;)V

    .line 679
    return-void
.end method

.method static synthetic lambda$withoutRoot$10(Landroid/app/Activity;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 353
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->closeAndRemove(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic lambda$withoutRoot$9(Landroid/app/Activity;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 350
    const-string p1, "Chose to create a PixelNavigator profile"

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->action(Ljava/lang/String;)V

    .line 351
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->generated(Landroid/app/Activity;)V

    .line 352
    return-void
.end method

.method private static launchVerification(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;JLcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;ILcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/RetroArchVerificationProfile;)V
    .locals 13

    .line 630
    move-object/from16 v9, p8

    invoke-static/range {p0 .. p4}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->current(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;JLcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 631
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->WORK:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda2;

    invoke-direct {v1, v9}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda2;-><init>(Lcom/chimeragaming/pixelnavigator/ui/RetroArchVerificationProfile;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 632
    return-void

    .line 635
    :cond_0
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.MAIN"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    new-instance v1, Landroid/content/ComponentName;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    move-object/from16 v10, p4

    :try_start_1
    iget-object v2, v10, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;->pkg:Ljava/lang/String;

    const-string v3, "com.retroarch.browser.retroactivity.RetroActivityFuture"

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object v0

    .line 637
    const/high16 v1, 0x14000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 638
    const-string v1, "CONFIGFILE"

    move-object/from16 v2, p7

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 639
    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object v1

    move/from16 v2, p5

    invoke-virtual {v1, v2}, Landroid/app/ActivityOptions;->setLaunchDisplayId(I)Landroid/app/ActivityOptions;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    move-object v11, p0

    :try_start_2
    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;Landroid/os/Bundle;)V

    .line 640
    const-string v0, "setup verification=retroarch_launch_requested"

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V

    .line 641
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->WORK:Ljava/util/concurrent/ExecutorService;

    new-instance v12, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda3;

    move-object v1, v12

    move-object v2, p0

    move-object v3, p1

    move-wide v4, p2

    move-object/from16 v6, p4

    move-object/from16 v7, p6

    move-object/from16 v8, p8

    invoke-direct/range {v1 .. v8}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda3;-><init>(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;JLcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection;Lcom/chimeragaming/pixelnavigator/ui/RetroArchVerificationProfile;)V

    invoke-interface {v0, v12}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 647
    goto :goto_1

    .line 642
    :catch_0
    move-exception v0

    goto :goto_0

    :catch_1
    move-exception v0

    move-object v11, p0

    goto :goto_0

    :catch_2
    move-exception v0

    move-object v11, p0

    move-object/from16 v10, p4

    .line 643
    :goto_0
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->WORK:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda4;

    invoke-direct {v1, v9}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda4;-><init>(Lcom/chimeragaming/pixelnavigator/ui/RetroArchVerificationProfile;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 644
    const-string v0, "setup verification=retroarch_launch_failed"

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V

    .line 645
    const-string v7, "The selected RetroArch could not be opened. Choose its Nightly installation or retry."

    move-object v2, p0

    move-object v3, p1

    move-wide v4, p2

    move-object/from16 v6, p4

    invoke-static/range {v2 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->finishFailure(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;JLcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;Ljava/lang/String;)V

    .line 648
    :goto_1
    return-void
.end method

.method private static launcher()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 77
    const-string v0, "com.chimeragaming.pixelnavigator.emulation.RetroArchLauncher"

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->singleton(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method private static logCandidate(Landroid/app/Activity;Ljava/lang/String;ZZLjava/lang/String;Ljava/util/List;)V
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/lang/String;",
            "ZZ",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Landroid/content/UriPermission;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/content/pm/PackageManager$NameNotFoundException;
        }
    .end annotation

    .line 201
    move-object v0, p1

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 202
    const/4 v2, 0x0

    invoke-virtual {v1, p1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v3

    .line 203
    iget-object v4, v3, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->versionCode(Landroid/content/pm/PackageInfo;)J

    move-result-wide v5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    const-wide/16 v9, 0x3e8

    div-long/2addr v7, v9

    invoke-static {v4, v5, v6, v7, v8}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupPolicy;->buildTimestamp(Ljava/lang/String;JJ)J

    move-result-wide v4

    .line 204
    iget-object v6, v3, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    const/4 v7, 0x1

    if-eqz v6, :cond_0

    iget-object v6, v3, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-boolean v6, v6, Landroid/content/pm/ApplicationInfo;->enabled:Z

    if-eqz v6, :cond_0

    move v6, v7

    goto :goto_0

    :cond_0
    move v6, v2

    .line 205
    :goto_0
    iget-object v8, v3, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-eqz v8, :cond_1

    iget-object v8, v3, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v8, v8, Landroid/content/pm/ApplicationInfo;->uid:I

    const v9, 0x186a0

    div-int/2addr v8, v9

    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v10

    div-int/2addr v10, v9

    if-ne v8, v10, :cond_1

    move v8, v7

    goto :goto_1

    :cond_1
    move v8, v2

    .line 206
    :goto_1
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ".documents"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v1, v9, v2}, Landroid/content/pm/PackageManager;->resolveContentProvider(Ljava/lang/String;I)Landroid/content/pm/ProviderInfo;

    move-result-object v1

    .line 207
    if-nez v1, :cond_2

    const-string v1, "missing"

    goto :goto_2

    :cond_2
    iget-object v1, v1, Landroid/content/pm/ProviderInfo;->packageName:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    const-string v1, "available"

    goto :goto_2

    :cond_3
    const-string v1, "wrong_owner"

    .line 208
    :goto_2
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->target(Landroid/content/Context;Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;

    move-result-object v9

    .line 209
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->configUri(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 210
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "retroarch candidate="

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->diagnosticPackage(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, " selected="

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    move v12, p2

    invoke-virtual {v11, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, " configured="

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    move/from16 v12, p3

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, " version="

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    iget-object v12, v3, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    .line 211
    invoke-static {v12}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->diagnosticVersion(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, " build_date="

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-static {v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->diagnosticBuildDate(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, " enabled="

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v11, " same_profile="

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, " provider="

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v6, " eligible_build="

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, v3, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    .line 213
    invoke-static {v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupPolicy;->eligibleBuild(Ljava/lang/String;J)Z

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " nightly_confirmed="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-eqz v9, :cond_4

    iget-object v3, v9, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;->identity:Ljava/lang/String;

    .line 214
    move-object/from16 v4, p4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    move v2, v7

    goto :goto_3

    :cond_4
    nop

    :goto_3
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " saved_config="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 215
    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    xor-int/2addr v2, v7

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 216
    move-object v2, p0

    move-object/from16 v3, p5

    invoke-static {p0, p1, v10, v3}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchConfigAccess;->debugGrantSummary(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 210
    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V

    .line 217
    return-void
.end method

.method private static logTarget(Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;)V
    .locals 3

    .line 151
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->isLive()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 152
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setup target="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;->pkg:Ljava/lang/String;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->diagnosticPackage(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " version="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;->version:Ljava/lang/String;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->diagnosticVersion(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " build_date="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;->buildTimestamp:J

    .line 153
    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->diagnosticBuildDate(J)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 152
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V

    .line 154
    return-void
.end method

.method private static logVerificationExitFailure()V
    .locals 1

    .line 699
    const-string v0, "RetroArch verified, but the automatic return could not be requested"

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->major(Ljava/lang/String;)V

    .line 700
    const-string v0, "setup verification_return=temporary_session_exit_unavailable"

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V

    .line 701
    return-void
.end method

.method private static managed()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 78
    const-string v0, "com.chimeragaming.pixelnavigator.emulation.RetroArchManagedConfig"

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->singleton(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method private static message(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 787
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    new-instance p1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda1;

    invoke-direct {p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda1;-><init>()V

    const-string p2, "CLOSE"

    invoke-virtual {p0, p2, p1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->show(Landroid/app/AlertDialog;)V

    .line 788
    return-void
.end method

.method public static nightlyDownloaded(Landroid/app/Activity;Ljava/io/File;)V
    .locals 3

    .line 753
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->test(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_3

    if-nez p1, :cond_0

    goto :goto_1

    .line 754
    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    const/16 v1, 0x40

    invoke-virtual {v0, p1, v1}, Landroid/content/pm/PackageManager;->getPackageArchiveInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p1

    .line 755
    if-eqz p1, :cond_2

    const-string v0, "com.retroarch"

    iget-object v1, p1, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 756
    :cond_1
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "install_package"

    iget-object v1, p1, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "install_version"

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->versionCode(Landroid/content/pm/PackageInfo;)J

    move-result-wide v1

    invoke-interface {p0, v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 757
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->certificate(Landroid/content/pm/PackageInfo;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "install_certificate"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 758
    return-void

    .line 755
    :cond_2
    :goto_0
    return-void

    .line 753
    :cond_3
    :goto_1
    return-void
.end method

.method private static nightlyRequired(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 2

    .line 297
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "RetroArch Nightly required"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "\n\nHaving RetroArch installed does not confirm that it is Nightly. The download option remains available."

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda18;

    invoke-direct {v0, p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda18;-><init>(Landroid/app/Activity;)V

    .line 299
    const-string v1, "DOWNLOAD NIGHTLY"

    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda19;

    invoke-direct {v0, p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda19;-><init>(Landroid/app/Activity;)V

    .line 300
    const-string v1, "CHOOSE RETROARCH"

    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda20;

    invoke-direct {v0, p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda20;-><init>(Landroid/app/Activity;)V

    .line 301
    const-string p0, "CLOSE"

    invoke-virtual {p1, p0, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->show(Landroid/app/AlertDialog;)V

    .line 302
    return-void
.end method

.method public static openVerification(Landroid/app/Activity;I)Z
    .locals 13

    .line 548
    const-string v0, "folder"

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->test(Landroid/content/Context;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    return v2

    .line 549
    :cond_0
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->state(Landroid/app/Activity;)Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;

    move-result-object v5

    iget-boolean v1, v5, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;->busy:Z

    const/4 v12, 0x1

    if-eqz v1, :cond_1

    return v12

    .line 550
    :cond_1
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->selected(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->target(Landroid/content/Context;Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;

    move-result-object v8

    .line 551
    if-nez v8, :cond_2

    .line 552
    const-string p1, "setup verification=target_unavailable"

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V

    .line 553
    const-string p1, "The selected RetroArch was not detected."

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->nightlyRequired(Landroid/app/Activity;Ljava/lang/String;)V

    .line 554
    return v12

    .line 556
    :cond_2
    invoke-static {v8}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->logTarget(Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;)V

    .line 557
    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;->identity:Ljava/lang/String;

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v4, "confirmed_nightly"

    const-string v6, ""

    invoke-interface {v3, v4, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 558
    const-string p1, "setup verification=target_unconfirmed"

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V

    .line 559
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "pending"

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    const-string p1, "VERSION_CHECK"

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->step(Landroid/app/Activity;Ljava/lang/String;)V

    return v12

    .line 561
    :cond_3
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "attempt.folder"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 563
    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;->pkg:Ljava/lang/String;

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->configUri(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v10

    .line 565
    :try_start_0
    invoke-static {p0, v8}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->select(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;)V

    .line 566
    invoke-static {p0, v8}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->profilePath(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;)Ljava/lang/String;

    move-result-object v11

    .line 567
    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;->pkg:Ljava/lang/String;

    invoke-static {p0, v1, v10}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchVerificationProfile;->hasVerificationFolder(Landroid/content/Context;Ljava/lang/String;Landroid/net/Uri;)Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v2, "verify_display"

    if-nez v1, :cond_4

    .line 568
    :try_start_1
    const-string v1, "setup verification_folder=required"

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V

    .line 569
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 570
    const-string p1, "Folder access lets PixelNavigator run a temporary verification session with your existing profile."

    invoke-static {p0, v8, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->requestVerificationFolder(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;Ljava/lang/String;)V

    .line 571
    return v12

    .line 573
    :cond_4
    invoke-static {p0, v8}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->saveProfile(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;)V

    .line 574
    invoke-static {p0, v8, v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->clearFailures(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;Ljava/lang/String;)V

    .line 575
    const-string v1, "setup verification=profile_saved"

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 582
    nop

    .line 583
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->settings(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "emulator_launch_display"

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 584
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v2, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "step"

    const-string v2, "VERIFY"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "attempt.verify"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 585
    iget-wide v0, v5, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;->generation:J

    const-wide/16 v2, 0x1

    add-long v6, v0, v2

    iput-wide v6, v5, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;->generation:J

    iput-boolean v12, v5, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;->busy:Z

    .line 586
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->busy(Landroid/app/Activity;)V

    .line 587
    const-string v0, "setup verification=started"

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V

    .line 588
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->WORK:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda17;

    move-object v3, v1

    move-object v4, p0

    move v9, p1

    invoke-direct/range {v3 .. v11}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda17;-><init>(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;JLcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;ILandroid/net/Uri;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 589
    return v12

    .line 576
    :catch_0
    move-exception p1

    .line 577
    const-string p1, "RetroArch profile could not be saved"

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->major(Ljava/lang/String;)V

    .line 578
    const-string p1, "setup verification=profile_unavailable"

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V

    .line 579
    const-string p1, "ENABLE"

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->step(Landroid/app/Activity;Ljava/lang/String;)V

    .line 580
    nop

    .line 581
    const-string p1, "The selected RetroArch profile could not be saved. Check its folder access."

    invoke-static {p0, v0, p1, v8}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->failure(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;)Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "RetroArch folder access"

    invoke-static {p0, v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->message(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    return v12
.end method

.method private static pin(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 220
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->select(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;)V

    .line 221
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "confirmed_nightly"

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;->identity:Ljava/lang/String;

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "confirmation"

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 222
    const-string p2, "pending"

    const/4 v0, 0x1

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "step"

    const-string v0, "ENABLE"

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 223
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->settings(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "retroarch_network_verified"

    const/4 p2, 0x0

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 224
    return-void
.end method

.method private static preferredTarget(Landroid/app/Activity;Ljava/util/List;)Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;",
            ">;)",
            "Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;"
        }
    .end annotation

    .line 110
    nop

    .line 111
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    move-object v1, v0

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;

    .line 112
    iget-wide v3, v2, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;->buildTimestamp:J

    const-wide/32 v5, 0x6a1ccb80

    cmp-long v3, v3, v5

    if-ltz v3, :cond_0

    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;->version:Ljava/lang/String;

    .line 113
    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupPolicy;->supportedVersion(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->hasSetupFolder(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;)Z

    move-result v3

    if-nez v3, :cond_1

    goto :goto_0

    .line 114
    :cond_1
    if-nez v1, :cond_2

    .line 117
    move-object v1, v2

    goto :goto_0

    .line 115
    :cond_2
    iget-wide p0, v1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;->buildTimestamp:J

    iget-wide v2, v2, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;->buildTimestamp:J

    cmp-long p0, p0, v2

    if-nez p0, :cond_3

    return-object v0

    .line 118
    :cond_3
    return-object v1
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 71
    const-string v0, "pixelnavigator_retroarch_setup"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method private static prepareVerification(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;JLcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;ILandroid/net/Uri;Ljava/lang/String;)V
    .locals 12

    .line 595
    move-object v10, p0

    :try_start_0
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection;-><init>()V

    .line 596
    new-instance v7, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda35;

    move-object v1, v7

    move-object v2, p0

    move-object v3, p1

    move-wide v4, p2

    move-object/from16 v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda35;-><init>(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;JLcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;)V

    invoke-virtual {v0, v7}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection;->alreadyRunning(Ljava/util/function/BooleanSupplier;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 597
    const-string v0, "setup verification=existing_responder"

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V

    .line 598
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda36;

    move-object v1, v0

    move-object v2, p0

    move-object v3, p1

    move-wide v4, p2

    move-object/from16 v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda36;-><init>(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;JLcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 600
    return-void

    .line 602
    :cond_0
    invoke-static/range {p0 .. p4}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->current(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;JLcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3

    if-nez v0, :cond_1

    return-void

    .line 607
    :cond_1
    :try_start_1
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection;->availableVerificationPort()I

    move-result v0
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_3

    .line 608
    move-object/from16 v11, p4

    :try_start_2
    iget-object v1, v11, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;->pkg:Ljava/lang/String;

    move-object/from16 v2, p6

    move-object/from16 v3, p7

    invoke-static {p0, v1, v2, v3, v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchVerificationProfile;->create(Landroid/content/Context;Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;I)Lcom/chimeragaming/pixelnavigator/ui/RetroArchVerificationProfile;

    move-result-object v9
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 614
    nop

    .line 615
    :try_start_3
    new-instance v8, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection;

    const/4 v1, 0x4

    new-array v1, v1, [B

    fill-array-data v1, :array_0

    .line 616
    invoke-static {v1}, Ljava/net/InetAddress;->getByAddress([B)Ljava/net/InetAddress;

    move-result-object v1

    invoke-direct {v8, v1, v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection;-><init>(Ljava/net/InetAddress;I)V

    .line 617
    const-string v0, "setup verification_session=temporary"

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V

    .line 618
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda38;

    move-object v1, v0

    move-object v2, p0

    move-object v3, p1

    move-wide v4, p2

    move-object/from16 v6, p4

    move/from16 v7, p5

    invoke-direct/range {v1 .. v9}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda38;-><init>(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;JLcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;ILcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection;Lcom/chimeragaming/pixelnavigator/ui/RetroArchVerificationProfile;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 624
    goto :goto_2

    .line 620
    :catch_0
    move-exception v0

    goto :goto_1

    .line 609
    :catch_1
    move-exception v0

    goto :goto_0

    :catch_2
    move-exception v0

    move-object/from16 v11, p4

    .line 610
    :goto_0
    const-string v0, "setup verification_profile=temporary_unavailable"

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V

    .line 611
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda37;

    move-object v1, v0

    move-object v2, p0

    move-object v3, p1

    move-wide v4, p2

    move-object/from16 v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda37;-><init>(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;JLcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    .line 613
    return-void

    .line 620
    :catch_3
    move-exception v0

    move-object/from16 v11, p4

    .line 621
    :goto_1
    const-string v0, "setup verification=prelaunch_probe_failed"

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V

    .line 622
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda39;

    move-object v1, v0

    move-object v2, p0

    move-object v3, p1

    move-wide v4, p2

    move-object/from16 v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda39;-><init>(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;JLcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 625
    :goto_2
    return-void

    :array_0
    .array-data 1
        0x7ft
        0x0t
        0x0t
        0x1t
    .end array-data
.end method

.method private static profilePath(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 478
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->managed()Ljava/lang/Object;

    move-result-object v0

    const-class v1, Landroid/content/Context;

    const-class v2, Ljava/lang/String;

    filled-new-array {v1, v2}, [Ljava/lang/Class;

    move-result-object v1

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;->pkg:Ljava/lang/String;

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "path"

    invoke-static {v0, p1, v1, p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    .line 479
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_0

    .line 483
    return-object p0

    .line 480
    :cond_0
    const-string p0, "setup verification_profile=missing_launch_path"

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V

    .line 481
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Grant access to this RetroArch folder before verification."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static removeOverlay(Landroid/app/Activity;)V
    .locals 3

    .line 729
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "networkSetupCard"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 730
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    instance-of v2, v2, Landroid/view/ViewGroup;

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_0
    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 731
    :catch_0
    move-exception p0

    :goto_0
    nop

    .line 732
    return-void
.end method

.method private static requestVerificationFolder(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;Ljava/lang/String;)V
    .locals 2

    .line 496
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 497
    const-string v1, "Allow RetroArch folder access"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, "\n\nChoose RetroArch in the folder picker and tap Use This Folder. PixelNavigator will verify the connection and return here automatically."

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 498
    invoke-virtual {v0, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda16;

    invoke-direct {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda16;-><init>(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;)V

    .line 499
    const-string p0, "OPEN FOLDER PICKER"

    invoke-virtual {p2, p0, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 510
    const-string p1, "CANCEL"

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    .line 511
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->show(Landroid/app/AlertDialog;)V

    .line 512
    return-void
.end method

.method private static retry(Landroid/app/Activity;)V
    .locals 4

    .line 720
    const-string v0, "Retried RetroArch verification"

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->action(Ljava/lang/String;)V

    .line 721
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->settings(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "emulator_launch_display"

    const-string v3, "0"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    const/4 v1, 0x4

    :goto_0
    const-string v2, "verify_display"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->openVerification(Landroid/app/Activity;I)Z

    .line 722
    return-void
.end method

.method private static saveProfile(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 486
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;->pkg:Ljava/lang/String;

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->configUri(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;->pkg:Ljava/lang/String;

    invoke-static {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->validateProvider(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;)V

    .line 487
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->managed()Ljava/lang/Object;

    move-result-object v0

    const-class v1, Landroid/content/Context;

    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const-class v3, Ljava/lang/String;

    filled-new-array {v1, v2, v3}, [Ljava/lang/Class;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;->pkg:Ljava/lang/String;

    filled-new-array {p0, v3, p1}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "write-0E7RQCE"

    invoke-static {v0, p1, v1, p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 488
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    const-string v0, "kotlin.Result$Failure"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 489
    const-string p1, "setup verification_profile=write_failed"

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V

    .line 490
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-string v0, "exception"

    invoke-virtual {p1, v0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 491
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Throwable;

    new-instance p1, Ljava/io/IOException;

    if-nez p0, :cond_0

    const-string p0, "The profile could not be saved."

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    :goto_0
    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 493
    :cond_1
    return-void
.end method

.method private static select(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 121
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->launcher()Ljava/lang/Object;

    move-result-object v0

    const-class v1, Landroid/app/Activity;

    const-class v2, Ljava/lang/String;

    filled-new-array {v1, v2}, [Ljava/lang/Class;

    move-result-object v1

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;->pkg:Ljava/lang/String;

    filled-new-array {p0, v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "select"

    invoke-static {v0, v3, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 122
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, ""

    const-string v2, "identity"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 123
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v3, "target"

    iget-object v4, p1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;->pkg:Ljava/lang/String;

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;->identity:Ljava/lang/String;

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 124
    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;->identity:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->settings(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "retroarch_network_verified"

    const/4 v0, 0x0

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 125
    :cond_0
    return-void
.end method

.method private static selected(Landroid/app/Activity;)Ljava/lang/String;
    .locals 5

    .line 83
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "target"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 84
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    return-object v0

    .line 85
    :cond_0
    :try_start_0
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->launcher()Ljava/lang/Object;

    move-result-object v0

    const-string v1, "selectedPackage"

    const-class v3, Landroid/app/Activity;

    const-class v4, Ljava/lang/String;

    filled-new-array {v3, v4}, [Ljava/lang/Class;

    move-result-object v3

    const-string v4, "game_boy"

    filled-new-array {p0, v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v0, v1, v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 86
    :catch_0
    move-exception v0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->settings(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "retroarch_package"

    invoke-interface {p0, v0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static settings(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 72
    const-string v0, "pixelnavigator_settings"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method private static show(Landroid/app/AlertDialog;)V
    .locals 9

    .line 790
    invoke-virtual {p0}, Landroid/app/AlertDialog;->show()V

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/PopupTheme;->apply(Landroid/app/Dialog;)V

    .line 791
    const/4 v0, -0x1

    const/4 v1, -0x3

    const/4 v2, -0x2

    filled-new-array {v0, v1, v2}, [I

    move-result-object v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    const/4 v5, 0x3

    if-ge v4, v5, :cond_2

    aget v5, v1, v4

    .line 792
    invoke-virtual {p0, v5}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v6

    .line 793
    if-eqz v6, :cond_1

    invoke-virtual {v6, v3}, Landroid/widget/Button;->setBackgroundColor(I)V

    if-ne v5, v2, :cond_0

    move v5, v0

    goto :goto_1

    :cond_0
    const/16 v5, 0xc2

    const/16 v7, 0xed

    const/16 v8, 0x10

    invoke-static {v8, v5, v7}, Landroid/graphics/Color;->rgb(III)I

    move-result v5

    :goto_1
    invoke-virtual {v6, v5}, Landroid/widget/Button;->setTextColor(I)V

    .line 791
    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 795
    :cond_2
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 796
    if-eqz v0, :cond_3

    invoke-virtual {p0}, Landroid/app/AlertDialog;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v1, v1

    const v3, 0x3f6b851f    # 0.92f

    mul-float/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {p0}, Landroid/app/AlertDialog;->getContext()Landroid/content/Context;

    move-result-object p0

    const/16 v3, 0x2a8

    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->dp(Landroid/content/Context;I)I

    move-result p0

    invoke-static {v1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-virtual {v0, p0, v2}, Landroid/view/Window;->setLayout(II)V

    .line 797
    :cond_3
    return-void
.end method

.method private static singleton(Ljava/lang/String;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 76
    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    const-string v0, "INSTANCE"

    invoke-virtual {p0, v0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static state(Landroid/app/Activity;)Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;
    .locals 2

    .line 73
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->STATES:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;

    if-nez v0, :cond_0

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;-><init>(Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$1;)V

    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->STATES:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0, v0}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-object v0
.end method

.method private static step(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 3

    .line 226
    :try_start_0
    const-string v0, "com.chimeragaming.pixelnavigator.MainActivity$RetroArchLinkStep"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 227
    const-string v1, "showRetroArchNetworkSetup"

    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p0, v1, v2, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 228
    goto :goto_0

    :catch_0
    move-exception p1

    const-string p1, "RetroArch setup"

    const-string v0, "Close setup and reopen the RetroArch link to continue."

    invoke-static {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/ErrorExplainer;->show(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    .line 229
    :goto_0
    return-void
.end method

.method private static target(Landroid/content/Context;Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;
    .locals 2

    .line 94
    const/4 v0, 0x0

    if-eqz p1, :cond_1

    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;

    invoke-direct {v1, p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;-><init>(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v1

    goto :goto_0

    :catch_0
    move-exception p0

    :cond_1
    :goto_0
    return-object v0
.end method

.method private static targets(Landroid/app/Activity;)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            ")",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;",
            ">;"
        }
    .end annotation

    .line 96
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 98
    :try_start_0
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->launcher()Ljava/lang/Object;

    move-result-object v2

    const-string v3, "targets"

    const-class v4, Landroid/app/Activity;

    filled-new-array {v4}, [Ljava/lang/Class;

    move-result-object v4

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v2, v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 99
    const-string v4, "getPackageName"

    const/4 v5, 0x0

    new-array v6, v5, [Ljava/lang/Class;

    new-array v5, v5, [Ljava/lang/Object;

    invoke-static {v3, v4, v6, v5}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 100
    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->target(Landroid/content/Context;Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;

    move-result-object v3

    if-eqz v3, :cond_0

    iget-object v4, v3, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;->identity:Ljava/lang/String;

    invoke-interface {v1, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 101
    :cond_0
    goto :goto_0

    .line 102
    :catch_0
    move-exception p0

    :cond_1
    nop

    .line 103
    new-instance p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda0;

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p0}, Ljava/util/Comparator;->comparingLong(Ljava/util/function/ToLongFunction;)Ljava/util/Comparator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Comparator;->reversed()Ljava/util/Comparator;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 104
    return-object v0
.end method

.method private static test(Landroid/content/Context;)Z
    .locals 0

    .line 74
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->isTest(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method public static validateProvider(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 381
    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->checkProvider(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;

    move-result-object p0

    .line 382
    sget-object p1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;->ALLOWED:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;

    if-eq p0, p1, :cond_0

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->isLive()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 383
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "setup folder_provider="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;->name()Ljava/lang/String;

    move-result-object p2

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p2, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V

    .line 385
    :cond_0
    sget-object p1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$2;->$SwitchMap$com$chimeragaming$pixelnavigator$ui$RetroArchSetupFlow$ProviderCheck:[I

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$ProviderCheck;->ordinal()I

    move-result p0

    aget p0, p1, p0

    packed-switch p0, :pswitch_data_0

    .line 390
    return-void

    .line 389
    :pswitch_0
    new-instance p0, Ljava/io/IOException;

    const-string p1, "This folder belongs to a different provider. Choose the selected RetroArch folder, or use CHANGE to select another RetroArch."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 388
    :pswitch_1
    new-instance p0, Ljava/io/IOException;

    const-string p1, "This folder does not belong to the selected RetroArch. Use CHANGE in setup to select the correct installation."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 387
    :pswitch_2
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Choose RetroArch in the same Android profile as PixelNavigator."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 386
    :pswitch_3
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Choose the selected RetroArch folder."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static verificationFolderResult(Landroid/app/Activity;ILandroid/content/Intent;)Z
    .locals 6

    .line 515
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 516
    const-string v1, ""

    const-string v2, "verification_folder_request"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 517
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_0

    return v4

    .line 518
    :cond_0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 519
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->selected(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->target(Landroid/content/Context;Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;

    move-result-object v2

    .line 520
    const/4 v3, 0x1

    if-eqz v2, :cond_6

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->binding(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6

    const-string v5, "closed"

    invoke-interface {v0, v5, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_2

    .line 521
    :cond_1
    const/4 v4, -0x1

    if-ne p1, v4, :cond_5

    if-eqz p2, :cond_5

    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-nez p1, :cond_2

    goto :goto_1

    .line 525
    :cond_2
    nop

    .line 527
    :try_start_0
    invoke-virtual {p2}, Landroid/content/Intent;->getFlags()I

    move-result p1

    const/4 v4, 0x3

    and-int/2addr p1, v4

    if-ne p1, v4, :cond_4

    .line 528
    iget-object p1, v2, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;->pkg:Ljava/lang/String;

    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchVerificationProfile;->persistVerificationFolder(Landroid/content/Context;Ljava/lang/String;Landroid/net/Uri;)V

    .line 529
    iget-object p1, v2, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;->pkg:Ljava/lang/String;

    iget-object p2, v2, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;->pkg:Ljava/lang/String;

    invoke-static {p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->configUri(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchVerificationProfile;->hasVerificationFolder(Landroid/content/Context;Ljava/lang/String;Landroid/net/Uri;)Z

    move-result p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p1, :cond_3

    .line 536
    nop

    .line 537
    const-string p1, "setup verification_folder=granted"

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V

    .line 538
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    new-instance p2, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda12;

    invoke-direct {p2, p0, v1, v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda12;-><init>(Landroid/app/Activity;Ljava/lang/String;Landroid/content/SharedPreferences;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 544
    return v3

    .line 530
    :cond_3
    :try_start_1
    new-instance p1, Ljava/io/IOException;

    const-string p2, "No usable folder grant"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 527
    :cond_4
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Missing folder permissions"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    .line 532
    :catch_0
    move-exception p1

    goto :goto_0

    :catch_1
    move-exception p1

    .line 533
    :goto_0
    const-string p1, "setup verification_folder=unavailable"

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V

    .line 534
    const-string p1, "PixelNavigator needs read and write access to the selected RetroArch folder."

    invoke-static {p0, v2, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->requestVerificationFolder(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;Ljava/lang/String;)V

    .line 535
    return v3

    .line 522
    :cond_5
    :goto_1
    const-string p0, "Cancelled RetroArch verification folder access"

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->action(Ljava/lang/String;)V

    .line 523
    return v3

    .line 520
    :cond_6
    :goto_2
    return v3
.end method

.method public static verified(Landroid/app/Activity;)V
    .locals 4

    .line 454
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->test(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 455
    :cond_0
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->selected(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->target(Landroid/content/Context;Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;->pkg:Ljava/lang/String;

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->configUri(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 456
    :cond_1
    const-string v1, "setup verification=completed"

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V

    .line 457
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "verified"

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->binding(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "pending"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "tried"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 458
    const-string v1, "folder"

    invoke-static {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->clearFailures(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;Ljava/lang/String;)V

    const-string v1, "verify"

    invoke-static {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->clearFailures(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;Ljava/lang/String;)V

    .line 459
    return-void

    .line 455
    :cond_2
    :goto_0
    return-void
.end method

.method private static verifySession(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;JLcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection;Lcom/chimeragaming/pixelnavigator/ui/RetroArchVerificationProfile;)V
    .locals 11

    .line 654
    move-object v10, p0

    move-object v7, p4

    :try_start_0
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;->version:Ljava/lang/String;

    new-instance v8, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda21;

    move-object v1, v8

    move-object v2, p0

    move-object v3, p1

    move-wide v4, p2

    move-object v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda21;-><init>(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;JLcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;)V

    move-object/from16 v9, p5

    invoke-virtual {v9, v0, v8}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection;->verifySession(Ljava/lang/String;Ljava/util/function/BooleanSupplier;)Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$Verification;

    move-result-object v8
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 660
    nop

    .line 661
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$Verification;->error:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 662
    invoke-static/range {p6 .. p6}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->closeVerificationProfile(Lcom/chimeragaming/pixelnavigator/ui/RetroArchVerificationProfile;)V

    .line 663
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda23;

    move-object v1, v0

    move-object v2, p0

    move-object v3, p1

    move-wide v4, p2

    move-object v6, p4

    move-object v7, v8

    invoke-direct/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda23;-><init>(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;JLcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$Verification;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 664
    return-void

    .line 666
    :cond_0
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda24;

    move-object v1, v0

    move-object v2, p0

    move-object v3, p1

    move-wide v4, p2

    move-object v6, p4

    move-object/from16 v7, p6

    move-object/from16 v9, p5

    invoke-direct/range {v1 .. v9}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda24;-><init>(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;JLcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;Lcom/chimeragaming/pixelnavigator/ui/RetroArchVerificationProfile;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$Verification;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 696
    return-void

    .line 655
    :catch_0
    move-exception v0

    .line 656
    invoke-static/range {p6 .. p6}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->closeVerificationProfile(Lcom/chimeragaming/pixelnavigator/ui/RetroArchVerificationProfile;)V

    .line 657
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda22;

    move-object v1, v0

    move-object v2, p0

    move-object v3, p1

    move-wide v4, p2

    move-object v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda22;-><init>(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;JLcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 659
    return-void
.end method

.method private static versionCode(Landroid/content/pm/PackageInfo;)J
    .locals 2

    .line 75
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_0

    invoke-virtual {p0}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide v0

    goto :goto_0

    :cond_0
    iget p0, p0, Landroid/content/pm/PackageInfo;->versionCode:I

    int-to-long v0, p0

    :goto_0
    return-wide v0
.end method

.method public static withoutRoot(Landroid/app/Activity;)V
    .locals 3

    .line 346
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->test(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "ENABLE"

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->step(Landroid/app/Activity;Ljava/lang/String;)V

    return-void

    .line 347
    :cond_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "Create a PixelNavigator profile?"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 348
    const-string v1, "Root is not needed for a separate PixelNavigator profile. Grant access to the selected RetroArch folder and PixelNavigator will create pixelnavigator.cfg."

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda13;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda13;-><init>(Landroid/app/Activity;)V

    .line 349
    const-string v2, "CREATE PROFILE"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda14;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda14;-><init>(Landroid/app/Activity;)V

    .line 353
    const-string p0, "CLOSE"

    invoke-virtual {v0, p0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->show(Landroid/app/AlertDialog;)V

    .line 354
    return-void
.end method
