.class public final Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;
.super Ljava/lang/Object;
.source "RetroArchTestSetup.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;,
        Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$SetupError;
    }
.end annotation


# static fields
.field private static final ACCESS:I = 0x3

.field private static final PENDING:Ljava/lang/String; = "retroarch_test_pending_mode"

.field private static final STATES:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/app/Activity;",
            "Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;",
            ">;"
        }
    .end annotation
.end field

.field private static final TARGET:Ljava/lang/String; = "retroarch_test_pending_package"

.field private static final WORK:Ljava/util/concurrent/ExecutorService;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 40
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->WORK:Ljava/util/concurrent/ExecutorService;

    .line 41
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->STATES:Ljava/util/WeakHashMap;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static basename(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 150
    const/16 v0, 0x2f

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static call(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 302
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    filled-new-array {p2}, [Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    filled-new-array {p3}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 303
    return-void
.end method

.method public static choice(Landroid/app/Activity;Ljava/lang/Object;Ljava/lang/String;Z)Z
    .locals 4

    .line 104
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->isTest(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_7

    const-string v0, "ENABLE"

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_2

    .line 105
    :cond_0
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->state(Landroid/app/Activity;)Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;

    move-result-object p1

    .line 106
    iget-boolean v0, p1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;->busy:Z

    const/4 v2, 0x1

    if-nez v0, :cond_6

    iget-boolean v0, p1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;->reporting:Z

    if-eqz v0, :cond_1

    goto :goto_1

    .line 107
    :cond_1
    const-string v0, ""

    if-nez p2, :cond_2

    move-object p2, v0

    :cond_2
    iput-object p2, p1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;->target:Ljava/lang/String;

    .line 108
    if-eqz p3, :cond_3

    const-string p2, "YES"

    goto :goto_0

    :cond_3
    const-string p2, "NO"

    :goto_0
    iput-object p2, p1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;->mode:Ljava/lang/String;

    .line 109
    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;->profile:Ljava/lang/String;

    .line 110
    iget-object p2, p1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;->target:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_4

    .line 111
    const-string p2, "RA_NOT_FOUND"

    const-string p3, "RetroArch was not detected. Install or enable RetroArch, then reopen setup."

    invoke-static {p0, p1, p2, p3, v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->report(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 112
    return v2

    .line 114
    :cond_4
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;->target:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ".documents"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0, v1}, Landroid/content/pm/PackageManager;->resolveContentProvider(Ljava/lang/String;I)Landroid/content/pm/ProviderInfo;

    move-result-object p2

    if-nez p2, :cond_5

    .line 115
    const-string p2, "RA_PROVIDER_NOT_FOUND"

    const-string p3, "This RetroArch installation does not expose its configuration folder to Android. Check that the supported RetroArch build is installed."

    invoke-static {p0, p1, p2, p3, v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->report(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 116
    return v2

    .line 118
    :cond_5
    iput-boolean v2, p1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;->busy:Z

    .line 119
    sget-object p2, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->WORK:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p1, p3}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$$ExternalSyntheticLambda3;-><init>(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;Z)V

    invoke-interface {p2, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 127
    return v2

    .line 106
    :cond_6
    :goto_1
    return v2

    .line 104
    :cond_7
    :goto_2
    return v1
.end method

.method private static configure(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;Landroid/net/Uri;Z)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 221
    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 222
    nop

    .line 223
    invoke-static {p2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->folder(Landroid/net/Uri;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 224
    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;->target:Ljava/lang/String;

    invoke-static {p2, v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchConfigAccess;->validateFolder(Landroid/net/Uri;Ljava/lang/String;)V

    .line 225
    invoke-static {p2}, Landroid/provider/DocumentsContract;->getTreeDocumentId(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;->profile:Ljava/lang/String;

    .line 226
    if-eqz p3, :cond_0

    invoke-static {v0, p2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->discoverExisting(Landroid/content/ContentResolver;Landroid/net/Uri;)Landroid/net/Uri;

    move-result-object p2

    goto :goto_0

    .line 227
    :cond_0
    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;->target:Ljava/lang/String;

    invoke-static {v0, p2, v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchConfigAccess;->prepareFolder(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    :goto_0
    nop

    .line 229
    :cond_1
    invoke-static {p2}, Landroid/provider/DocumentsContract;->getDocumentId(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;->profile:Ljava/lang/String;

    .line 230
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;->profile:Ljava/lang/String;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->basename(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 231
    const-string v1, "retroarch.cfg"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "pixelnavigator.cfg"

    if-nez v1, :cond_3

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_1

    .line 232
    :cond_2
    new-instance p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$SetupError;

    const-string p1, "RA_CFG_FILENAME"

    const-string p2, "Choose retroarch.cfg or pixelnavigator.cfg. This test build cannot launch other profile filenames."

    invoke-direct {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$SetupError;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw p0

    .line 234
    :cond_3
    :goto_1
    if-nez p3, :cond_5

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_2

    .line 235
    :cond_4
    new-instance p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$SetupError;

    const-string p1, "RA_WRONG_PROFILE"

    const-string p2, "No-profile setup needs the RetroArch folder so it can create pixelnavigator.cfg."

    invoke-direct {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$SetupError;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw p0

    .line 237
    :cond_5
    :goto_2
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;->target:Ljava/lang/String;

    invoke-static {p0, p2, v0, p3}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->saveVerified(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;Z)V

    .line 238
    new-instance p2, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$$ExternalSyntheticLambda5;

    invoke-direct {p2, p1, p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$$ExternalSyntheticLambda5;-><init>(Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;Landroid/app/Activity;)V

    invoke-virtual {p0, p2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 244
    return-void
.end method

.method static discoverExisting(Landroid/content/ContentResolver;Landroid/net/Uri;)Landroid/net/Uri;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 196
    invoke-static {p1}, Landroid/provider/DocumentsContract;->getTreeDocumentId(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v0

    .line 197
    const-string v1, "retroarch.cfg"

    const/4 v2, 0x0

    invoke-static {p0, p1, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->findChild(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Z)Landroid/net/Uri;

    move-result-object v3

    .line 198
    if-eqz v3, :cond_0

    return-object v3

    .line 199
    :cond_0
    const-string v3, "files"

    const/4 v4, 0x1

    invoke-static {p0, p1, v0, v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->findChild(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Z)Landroid/net/Uri;

    move-result-object v0

    .line 200
    if-eqz v0, :cond_1

    .line 201
    invoke-static {v0}, Landroid/provider/DocumentsContract;->getDocumentId(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, p1, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->findChild(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Z)Landroid/net/Uri;

    move-result-object p0

    .line 202
    if-eqz p0, :cond_1

    return-object p0

    .line 204
    :cond_1
    new-instance p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$SetupError;

    const-string p1, "RA_CFG_NOT_FOUND"

    const-string v0, "No retroarch.cfg was found in the authorized RetroArch folder or its files subfolder. If you use a different profile, choose its configuration file. If you have no existing profile, choose No."

    invoke-direct {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$SetupError;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw p0
.end method

.method public static drawTest(Landroid/view/View;Landroid/graphics/Canvas;)V
    .locals 5

    .line 74
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->isTest(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 75
    :cond_0
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    .line 76
    const/16 v1, 0xd2

    const/16 v2, 0x60

    const/16 v3, 0xff

    invoke-static {v3, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 77
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 78
    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 79
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    int-to-float v1, v1

    const v2, 0x3d6147ae    # 0.055f

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 80
    const/high16 v1, 0x40000000    # 2.0f

    const/high16 v2, -0x1000000

    const/high16 v3, 0x40400000    # 3.0f

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4, v1, v2}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 81
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v1, v2

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result p0

    int-to-float p0, p0

    const v2, 0x3dcccccd    # 0.1f

    mul-float/2addr p0, v2

    const-string v2, "TEST"

    invoke-virtual {p1, v2, v1, p0, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 82
    return-void
.end method

.method public static entered(Landroid/app/Activity;Ljava/lang/Object;)V
    .locals 2

    .line 84
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->isTest(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 85
    :cond_0
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->state(Landroid/app/Activity;)Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;

    move-result-object v0

    .line 86
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 87
    const-string v1, "ENABLE"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;->lastStep:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    .line 88
    :goto_0
    iput-object p1, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;->lastStep:Ljava/lang/String;

    .line 89
    if-eqz v1, :cond_3

    iget-boolean p1, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;->reporting:Z

    if-eqz p1, :cond_2

    goto :goto_1

    .line 90
    :cond_2
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$$ExternalSyntheticLambda4;-><init>(Landroid/app/Activity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 94
    return-void

    .line 89
    :cond_3
    :goto_1
    return-void
.end method

.method private static failed(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;Ljava/lang/Exception;)V
    .locals 1

    .line 309
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1, p2, p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$$ExternalSyntheticLambda0;-><init>(Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;Ljava/lang/Exception;Landroid/app/Activity;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 315
    return-void
.end method

.method private static field(Landroid/app/Activity;Ljava/lang/String;)Ljava/lang/reflect/Field;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 299
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    return-object p0
.end method

.method private static findChild(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Z)Landroid/net/Uri;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 207
    invoke-static {p1, p2}, Landroid/provider/DocumentsContract;->buildChildDocumentsUriUsingTree(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 208
    const-string p2, "_display_name"

    const-string v0, "mime_type"

    const-string v2, "document_id"

    filled-new-array {v2, p2, v0}, [Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0

    .line 210
    if-eqz p0, :cond_5

    .line 211
    const/4 p2, 0x0

    .line 212
    :cond_0
    :goto_0
    :try_start_0
    invoke-interface {p0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 213
    const/4 v0, 0x1

    invoke-interface {p0, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "vnd.android.document/directory"

    const/4 v1, 0x2

    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eq p4, v0, :cond_1

    goto :goto_0

    .line 214
    :cond_1
    if-nez p2, :cond_2

    .line 215
    const/4 p2, 0x0

    invoke-interface {p0, p2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/provider/DocumentsContract;->buildDocumentUriUsingTree(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    goto :goto_0

    .line 214
    :cond_2
    new-instance p1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$SetupError;

    const-string p2, "RA_CFG_AMBIGUOUS"

    const-string p3, "More than one configuration has the same filename. Choose the intended file."

    invoke-direct {p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$SetupError;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 217
    :cond_3
    nop

    .line 218
    if-eqz p0, :cond_4

    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    .line 217
    :cond_4
    return-object p2

    .line 210
    :cond_5
    :try_start_1
    new-instance p1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$SetupError;

    const-string p2, "RA_FOLDER_UNREADABLE"

    const-string p3, "RetroArch did not allow its configuration folder to be read."

    invoke-direct {p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$SetupError;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 208
    :catchall_0
    move-exception p1

    if-eqz p0, :cond_6

    :try_start_2
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_6
    :goto_1
    throw p1
.end method

.method private static folder(Landroid/net/Uri;)Z
    .locals 1

    .line 148
    invoke-static {p0}, Landroid/provider/DocumentsContract;->isTreeUri(Landroid/net/Uri;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    const/4 v0, 0x2

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static holdVerification(Landroid/app/Activity;)Z
    .locals 1

    .line 323
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->isTest(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->state(Landroid/app/Activity;)Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;

    move-result-object p0

    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;->lastStep:Ljava/lang/String;

    const-string v0, "ENABLE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static introduction()Ljava/lang/String;
    .locals 1

    .line 96
    const-string v0, "This build tests automatic RetroArch configuration without root. Setup runs again each time you launch PixelNavigator.\n\nYES: Find your existing retroarch.cfg and enable live map tracking, keeping your other settings.\n\nNO: Create or reuse pixelnavigator.cfg inside the RetroArch folder automatically.\n\nAndroid may ask you to allow folder access once. Choose RetroArch in the picker\'s side menu and allow its folder.\n\nAfter saving, restart RetroArch and verify the connection. If an error appears, screenshot the error popup and send it back to the developer.\n\nTap OK, then choose the red X for No or the green check for Yes."

    return-object v0
.end method

.method public static isTest(Landroid/content/Context;)Z
    .locals 2

    .line 58
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    iget-object p0, p0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    const-string v1, "-retroarch-test"

    .line 59
    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 58
    return p0

    .line 60
    :catch_0
    move-exception p0

    return v0
.end method

.method static synthetic lambda$choice$1(Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;Landroid/app/Activity;)V
    .locals 1

    .line 123
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;->busy:Z

    const/4 v0, 0x1

    invoke-static {p1, p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->picker(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;Z)V

    return-void
.end method

.method static synthetic lambda$choice$2(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;Z)V
    .locals 1

    .line 121
    :try_start_0
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;->target:Ljava/lang/String;

    invoke-static {p0, v0, p2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->savedGrant(Landroid/content/Context;Ljava/lang/String;Z)Landroid/net/Uri;

    move-result-object v0

    .line 122
    if-nez v0, :cond_0

    .line 123
    new-instance p2, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$$ExternalSyntheticLambda10;

    invoke-direct {p2, p1, p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$$ExternalSyntheticLambda10;-><init>(Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;Landroid/app/Activity;)V

    invoke-virtual {p0, p2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 124
    :cond_0
    invoke-static {p0, p1, v0, p2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->configure(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;Landroid/net/Uri;Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 125
    :goto_0
    goto :goto_1

    :catch_0
    move-exception p2

    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->failed(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;Ljava/lang/Exception;)V

    .line 126
    :goto_1
    return-void
.end method

.method static synthetic lambda$configure$4(Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;Landroid/app/Activity;)V
    .locals 3

    .line 239
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;->busy:Z

    .line 240
    invoke-virtual {p1}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p1}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 241
    :cond_0
    :try_start_0
    const-string v0, "completeRetroArchConfiguration"

    const-class v1, Ljava/lang/String;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;->target:Ljava/lang/String;

    invoke-static {p1, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->call(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 242
    goto :goto_0

    :catch_0
    move-exception v0

    invoke-static {p1, p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->failed(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;Ljava/lang/Exception;)V

    .line 243
    :goto_0
    return-void

    .line 240
    :cond_1
    :goto_1
    return-void
.end method

.method static synthetic lambda$entered$0(Landroid/app/Activity;)V
    .locals 3

    .line 91
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 92
    :cond_0
    const-string v0, "TEST: RetroArch setup"

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->introduction()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {p0, v0, v1, v2, v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->showDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;)Landroid/app/AlertDialog;

    .line 93
    return-void

    .line 91
    :cond_1
    :goto_0
    return-void
.end method

.method static synthetic lambda$failed$5(Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;Ljava/lang/Exception;Landroid/app/Activity;)V
    .locals 3

    .line 310
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;->busy:Z

    .line 311
    instance-of v0, p1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$SetupError;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$SetupError;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$SetupError;->code:Ljava/lang/String;

    goto :goto_0

    .line 312
    :cond_0
    instance-of v0, p1, Ljava/lang/SecurityException;

    if-eqz v0, :cond_1

    const-string v0, "RA_ACCESS_DENIED"

    goto :goto_0

    :cond_1
    const-string v0, "RA_SETUP_FAILED"

    .line 313
    :goto_0
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->message(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;->mode:Ljava/lang/String;

    const-string v2, "YES"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    invoke-static {p2, p0, v0, p1, v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->report(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 314
    return-void
.end method

.method static synthetic lambda$report$6(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;)V
    .locals 1

    .line 338
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->picker(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;Z)V

    return-void
.end method

.method static synthetic lambda$report$7(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;)V
    .locals 1

    .line 340
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->picker(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;Z)V

    return-void
.end method

.method static synthetic lambda$report$8(Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;Landroid/content/DialogInterface;)V
    .locals 0

    .line 343
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;->reporting:Z

    return-void
.end method

.method static synthetic lambda$selection$3(Landroid/app/Activity;Landroid/net/Uri;Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;Ljava/lang/String;)V
    .locals 2

    .line 188
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v1, 0x3

    invoke-virtual {v0, p1, v1}, Landroid/content/ContentResolver;->takePersistableUriPermission(Landroid/net/Uri;I)V

    .line 189
    const-string v0, "YES"

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    invoke-static {p0, p2, p1, p3}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->configure(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;Landroid/net/Uri;Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 190
    goto :goto_0

    :catch_0
    move-exception p1

    invoke-static {p0, p2, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->failed(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;Ljava/lang/Exception;)V

    .line 191
    :goto_0
    return-void
.end method

.method static synthetic lambda$showDialog$10(Ljava/lang/Runnable;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 356
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$showDialog$9(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 355
    invoke-interface {p0}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method

.method private static message(Ljava/lang/Throwable;)Ljava/lang/String;
    .locals 2

    .line 305
    nop

    :goto_0
    instance-of v0, p0, Ljava/lang/reflect/InvocationTargetException;

    if-eqz v0, :cond_0

    move-object v0, p0

    check-cast v0, Ljava/lang/reflect/InvocationTargetException;

    invoke-virtual {v0}, Ljava/lang/reflect/InvocationTargetException;->getTargetException()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Ljava/lang/reflect/InvocationTargetException;->getTargetException()Ljava/lang/Throwable;

    move-result-object p0

    goto :goto_0

    .line 306
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static picker(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;Z)V
    .locals 6

    .line 153
    const-string v0, "retroarch_test_pending_package"

    const-string v1, "retroarch_test_pending_mode"

    :try_start_0
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->settings(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;->mode:Ljava/lang/String;

    invoke-interface {v2, v1, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;->target:Ljava/lang/String;

    invoke-interface {v2, v0, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 154
    const-string v2, "pendingRetroArchConfigPackage"

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->field(Landroid/app/Activity;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;->target:Ljava/lang/String;

    invoke-virtual {v2, p0, v3}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 155
    new-instance v2, Landroid/content/Intent;

    if-eqz p2, :cond_0

    const-string v3, "android.intent.action.OPEN_DOCUMENT_TREE"

    goto :goto_0

    :cond_0
    const-string v3, "android.intent.action.OPEN_DOCUMENT"

    :goto_0
    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 156
    if-nez p2, :cond_1

    const-string p2, "*/*"

    invoke-virtual {v2, p2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const-string p2, "android.intent.category.OPENABLE"

    invoke-virtual {v2, p2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 157
    :cond_1
    const/16 p2, 0xc3

    invoke-virtual {v2, p2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 158
    const-string p2, "android.provider.extra.INITIAL_URI"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;->target:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ".documents"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "/data/user/0/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;->target:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/provider/DocumentsContract;->buildDocumentUri(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-virtual {v2, p2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 160
    const-string p2, "retroArchConfigCreator"

    invoke-static {p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->field(Landroid/app/Activity;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    .line 161
    const-string v3, "androidx.activity.result.ActivityResultLauncher"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const-string v4, "launch"

    const-class v5, Ljava/lang/Object;

    filled-new-array {v5}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    .line 162
    invoke-virtual {v3, p2, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 166
    goto :goto_1

    .line 163
    :catch_0
    move-exception p2

    .line 164
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->settings(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 165
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$SetupError;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Android could not open the RetroArch folder picker: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->message(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v1, "RA_PICKER_FAILED"

    invoke-direct {v0, v1, p2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$SetupError;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->failed(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;Ljava/lang/Exception;)V

    .line 167
    :goto_1
    return-void
.end method

.method public static prepareLaunch(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 2

    .line 68
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->isTest(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    if-nez p1, :cond_1

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "companion_game"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 69
    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "retroarch_setup_step"

    const-string v1, "ENABLE"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 70
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->settings(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "retroarch_network_verified"

    const/4 v0, 0x0

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 71
    const-string p1, "retroarch_test_pending_mode"

    invoke-interface {p0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "retroarch_test_pending_package"

    invoke-interface {p0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 72
    return-void

    .line 68
    :cond_1
    :goto_0
    return-void
.end method

.method private static read(Landroid/content/ContentResolver;Landroid/net/Uri;)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 282
    invoke-virtual {p0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p0

    :try_start_0
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 283
    if-eqz p0, :cond_3

    .line 284
    const/16 v0, 0x2000

    :try_start_1
    new-array v0, v0, [B

    .line 285
    :goto_0
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_1

    .line 286
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v2

    add-int/2addr v2, v1

    const/high16 v3, 0x800000

    if-gt v2, v3, :cond_0

    .line 287
    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 286
    :cond_0
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Configuration exceeds the 8 MB test limit"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 289
    :cond_1
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 290
    :try_start_2
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 289
    :cond_2
    return-object v0

    .line 282
    :catchall_0
    move-exception v0

    goto :goto_1

    .line 283
    :cond_3
    :try_start_3
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Configuration could not be opened for reading"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 282
    :goto_1
    :try_start_4
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p1

    :try_start_5
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :catchall_2
    move-exception p1

    if-eqz p0, :cond_4

    :try_start_6
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4
    :goto_3
    throw p1
.end method

.method private static report(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 2

    .line 329
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_5

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_5

    iget-boolean v0, p1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;->reporting:Z

    if-eqz v0, :cond_0

    goto/16 :goto_3

    .line 330
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;->reporting:Z

    .line 331
    nop

    .line 332
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Please screenshot this popup and report it back to the developer. Scroll down if needed to include the details.\n\nError: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, "\n\nBuild: "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, "0.4.2-retroarch-test"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, "\nDevice: "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    sget-object v0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, " "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, "\nAndroid API: "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, "\nChoice: "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;->mode:Ljava/lang/String;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, "\nRetroArch: "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;->target:Ljava/lang/String;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, "\nProfile: "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    .line 336
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;->profile:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "Not located"

    goto :goto_0

    :cond_1
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;->profile:Ljava/lang/String;

    :goto_0
    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, "\nAccess: Android document permission. No root requested."

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    .line 338
    if-eqz p4, :cond_2

    new-instance p2, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$$ExternalSyntheticLambda7;

    invoke-direct {p2, p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$$ExternalSyntheticLambda7;-><init>(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;)V

    goto :goto_1

    .line 340
    :cond_2
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;->mode:Ljava/lang/String;

    .line 339
    const-string v1, "NO"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;->target:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    .line 340
    const-string v0, "RA_PROVIDER_NOT_FOUND"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_3

    new-instance p2, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$$ExternalSyntheticLambda8;

    invoke-direct {p2, p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$$ExternalSyntheticLambda8;-><init>(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;)V

    goto :goto_1

    :cond_3
    const/4 p2, 0x0

    .line 341
    :goto_1
    nop

    .line 342
    if-eqz p4, :cond_4

    const-string p4, "Choose config"

    goto :goto_2

    :cond_4
    const-string p4, "Allow folder"

    .line 341
    :goto_2
    const-string v0, "TEST: setup error"

    invoke-static {p0, v0, p3, p2, p4}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->showDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;)Landroid/app/AlertDialog;

    move-result-object p0

    .line 343
    new-instance p2, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$$ExternalSyntheticLambda9;

    invoke-direct {p2, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$$ExternalSyntheticLambda9;-><init>(Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;)V

    invoke-virtual {p0, p2}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 344
    return-void

    .line 329
    :cond_5
    :goto_3
    return-void
.end method

.method static saveVerified(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;Z)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 246
    const-string v0, "RA_CFG_WRITE_FAILED"

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 247
    invoke-static {v1, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->read(Landroid/content/ContentResolver;Landroid/net/Uri;)[B

    move-result-object v2

    .line 248
    if-eqz p3, :cond_1

    array-length p3, v2

    if-eqz p3, :cond_0

    goto :goto_0

    :cond_0
    new-instance p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$SetupError;

    const-string p1, "RA_CFG_EMPTY"

    const-string p2, "The selected existing configuration is empty. No settings were changed."

    invoke-direct {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$SetupError;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw p0

    .line 249
    :cond_1
    :goto_0
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "retroarch_managed_config_uri.v2."

    invoke-virtual {p3, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    .line 250
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->settings(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    .line 251
    invoke-interface {v3, p3}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v4

    .line 252
    const-string v5, ""

    invoke-interface {v3, p3, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 253
    array-length v6, v2

    if-lez v6, :cond_4

    .line 254
    new-instance v6, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v7

    const-string v8, "retroarch-test-backups"

    invoke-direct {v6, v7, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 255
    invoke-virtual {v6}, Ljava/io/File;->isDirectory()Z

    move-result v7

    if-nez v7, :cond_3

    invoke-virtual {v6}, Ljava/io/File;->mkdirs()Z

    move-result v7

    if-eqz v7, :cond_2

    goto :goto_1

    :cond_2
    new-instance p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$SetupError;

    const-string p1, "RA_BACKUP_FAILED"

    const-string p2, "Could not create a backup before changing your profile."

    invoke-direct {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$SetupError;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw p0

    .line 256
    :cond_3
    :goto_1
    const-string v7, "profile-"

    const-string v8, ".cfg"

    invoke-static {v7, v8, v6}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v6

    .line 257
    new-instance v7, Ljava/io/FileOutputStream;

    invoke-direct {v7, v6}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    :try_start_0
    invoke-virtual {v7, v2}, Ljava/io/FileOutputStream;->write([B)V

    invoke-virtual {v7}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v6

    invoke-virtual {v6}, Ljava/io/FileDescriptor;->sync()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v7}, Ljava/io/FileOutputStream;->close()V

    goto :goto_3

    :catchall_0
    move-exception p0

    :try_start_1
    invoke-virtual {v7}, Ljava/io/FileOutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p0

    .line 260
    :cond_4
    :goto_3
    :try_start_2
    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchConfigAccess;->writeSelection(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 261
    instance-of p2, p0, Ljava/lang/String;

    if-eqz p2, :cond_6

    .line 265
    invoke-static {v1, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->read(Landroid/content/ContentResolver;Landroid/net/Uri;)[B

    move-result-object p0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestConfigPolicy;->normalize([B)[B

    move-result-object p0

    .line 266
    invoke-static {v2, p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestConfigPolicy;->verify([B[B)V

    .line 267
    invoke-static {v1, p1, p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->write(Landroid/content/ContentResolver;Landroid/net/Uri;[B)V

    .line 268
    invoke-static {v1, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->read(Landroid/content/ContentResolver;Landroid/net/Uri;)[B

    move-result-object p2

    invoke-static {p0, p2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p0

    if-eqz p0, :cond_5

    .line 279
    nop

    .line 280
    return-void

    .line 268
    :cond_5
    new-instance p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$SetupError;

    const-string p2, "RA_CFG_READBACK_FAILED"

    const-string v6, "Saved configuration did not match its readback."

    invoke-direct {p0, p2, v6}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$SetupError;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw p0

    .line 262
    :cond_6
    const-string p2, "kotlin.ResultKt"

    invoke-static {p2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p2

    const-string v6, "throwOnFailure"

    const-class v7, Ljava/lang/Object;

    filled-new-array {v7}, [Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {p2, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const/4 v6, 0x0

    invoke-virtual {p2, v6, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 263
    new-instance p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$SetupError;

    const-string p2, "RetroArch did not return a saved configuration path."

    invoke-direct {p0, v0, p2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$SetupError;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw p0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 269
    :catch_0
    move-exception p0

    .line 270
    nop

    .line 272
    :try_start_3
    invoke-static {v1, p1, v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->write(Landroid/content/ContentResolver;Landroid/net/Uri;[B)V

    .line 273
    invoke-static {v1, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->read(Landroid/content/ContentResolver;Landroid/net/Uri;)[B

    move-result-object p1

    invoke-static {v2, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p1
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    if-eqz p1, :cond_7

    .line 274
    const-string p1, "Original configuration restored."

    goto :goto_4

    .line 273
    :cond_7
    :try_start_4
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Readback mismatch"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    .line 274
    :catch_1
    move-exception p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Restoring the original failed: "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->message(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ". A backup was retained inside PixelNavigator."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 275
    :goto_4
    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    .line 276
    if-eqz v4, :cond_8

    invoke-interface {p2, p3, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_5

    :cond_8
    invoke-interface {p2, p3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 277
    :goto_5
    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p2

    if-nez p2, :cond_9

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " Previous profile selection could not be restored."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 278
    :cond_9
    new-instance p2, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$SetupError;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->message(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p3, "\n"

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, v0, p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$SetupError;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw p2
.end method

.method private static savedGrant(Landroid/content/Context;Ljava/lang/String;Z)Landroid/net/Uri;
    .locals 4

    .line 130
    nop

    .line 131
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/ContentResolver;->getPersistedUriPermissions()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/UriPermission;

    .line 132
    invoke-virtual {v1}, Landroid/content/UriPermission;->isReadPermission()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Landroid/content/UriPermission;->isWritePermission()Z

    move-result v2

    if-nez v2, :cond_1

    goto :goto_0

    .line 133
    :cond_1
    invoke-virtual {v1}, Landroid/content/UriPermission;->getUri()Landroid/net/Uri;

    move-result-object v1

    .line 135
    :try_start_0
    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->folder(Landroid/net/Uri;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 136
    invoke-static {v1, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchConfigAccess;->validateFolder(Landroid/net/Uri;Ljava/lang/String;)V

    .line 137
    return-object v1

    .line 139
    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".documents"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 140
    invoke-static {v1}, Landroid/provider/DocumentsContract;->getDocumentId(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->basename(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 141
    if-eqz p2, :cond_3

    const-string v3, "retroarch.cfg"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    goto :goto_1

    :cond_3
    const-string v3, "pixelnavigator.cfg"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v2, :cond_4

    :goto_1
    move-object v0, v1

    goto :goto_2

    .line 143
    :catch_0
    move-exception v1

    :cond_4
    :goto_2
    nop

    .line 144
    goto :goto_0

    .line 145
    :cond_5
    return-object v0
.end method

.method public static selection(Landroid/app/Activity;Ljava/lang/Object;)Z
    .locals 9

    .line 169
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->isTest(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 170
    :cond_0
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->settings(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 171
    const-string v2, "retroarch_test_pending_mode"

    const-string v3, ""

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 172
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_1

    return v1

    .line 173
    :cond_1
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->state(Landroid/app/Activity;)Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;

    move-result-object v5

    .line 174
    iput-object v4, v5, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;->mode:Ljava/lang/String;

    .line 175
    const-string v6, "retroarch_test_pending_package"

    invoke-interface {v0, v6, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v5, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;->target:Ljava/lang/String;

    .line 176
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v6}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 178
    const/4 v0, 0x1

    :try_start_0
    const-string v2, "pendingRetroArchConfigPackage"

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->field(Landroid/app/Activity;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, p0, v3}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 179
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v6, "getData"

    new-array v7, v1, [Ljava/lang/Class;

    invoke-virtual {v2, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v6, v1, [Ljava/lang/Object;

    invoke-virtual {v2, p1, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/Intent;

    .line 180
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    const-string v7, "getResultCode"

    new-array v8, v1, [Ljava/lang/Class;

    invoke-virtual {v6, v7, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v6, p1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 181
    if-nez v2, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {v2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v3

    .line 182
    :goto_0
    const/4 v1, -0x1

    if-ne p1, v1, :cond_3

    if-eqz v3, :cond_3

    .line 185
    iput-boolean v0, v5, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;->busy:Z

    .line 186
    sget-object p1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->WORK:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0, v3, v5, v4}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$$ExternalSyntheticLambda6;-><init>(Landroid/app/Activity;Landroid/net/Uri;Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;Ljava/lang/String;)V

    invoke-interface {p1, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 192
    goto :goto_1

    .line 183
    :cond_3
    new-instance p1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$SetupError;

    const-string v1, "RA_ACCESS_CANCELLED"

    const-string v2, "Folder or file access was cancelled. No configuration was changed. Choose Yes or No to try again."

    invoke-direct {p1, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$SetupError;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 192
    :catch_0
    move-exception p1

    invoke-static {p0, v5, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->failed(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;Ljava/lang/Exception;)V

    .line 193
    :goto_1
    return v0
.end method

.method private static settings(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 55
    const-string v0, "pixelnavigator_settings"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method private static showDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;)Landroid/app/AlertDialog;
    .locals 4

    .line 346
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 347
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 348
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    const/high16 v3, 0x41a00000    # 20.0f

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 349
    div-int/lit8 v3, v2, 0x2

    invoke-virtual {v1, v2, v3, v2, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 350
    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v3, 0x41800000    # 16.0f

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p2, 0x1

    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 351
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 352
    new-instance p2, Landroid/text/SpannableString;

    invoke-direct {p2, p1}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 353
    new-instance p1, Landroid/text/style/ForegroundColorSpan;

    invoke-direct {p1, v2}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {p2}, Landroid/text/SpannableString;->length()I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p2, p1, v2, v1, v2}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 354
    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance p2, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$$ExternalSyntheticLambda1;

    invoke-direct {p2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$$ExternalSyntheticLambda1;-><init>()V

    .line 355
    const-string v0, "CLOSE"

    invoke-virtual {p1, v0, p2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 356
    if-eqz p3, :cond_0

    new-instance p2, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$$ExternalSyntheticLambda2;

    invoke-direct {p2, p3}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$$ExternalSyntheticLambda2;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1, p4, p2}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 357
    :cond_0
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 358
    invoke-virtual {p1, v2}, Landroid/app/AlertDialog;->setCanceledOnTouchOutside(Z)V

    invoke-virtual {p1, v2}, Landroid/app/AlertDialog;->setCancelable(Z)V

    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    .line 359
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/PopupTheme;->apply(Landroid/app/Dialog;)V

    .line 360
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/View;->getWidth()I

    move-result p2

    .line 361
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result p0

    .line 362
    if-lez p2, :cond_1

    if-lez p0, :cond_1

    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p3

    int-to-float p2, p2

    const p4, 0x3f666666    # 0.9f

    mul-float/2addr p2, p4

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    int-to-float p0, p0

    const p4, 0x3f6147ae    # 0.88f

    mul-float/2addr p0, p4

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    invoke-virtual {p3, p2, p0}, Landroid/view/Window;->setLayout(II)V

    .line 363
    :cond_1
    return-object p1
.end method

.method private static state(Landroid/app/Activity;)Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;
    .locals 2

    .line 63
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->STATES:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;

    .line 64
    if-nez v0, :cond_0

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;-><init>(Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$1;)V

    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->STATES:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0, v0}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 65
    :cond_0
    return-object v0
.end method

.method public static verificationFailed(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 3

    .line 317
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->isTest(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 318
    :cond_0
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->state(Landroid/app/Activity;)Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;

    move-result-object v0

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;->lastStep:Ljava/lang/String;

    const-string v1, "VERIFY"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 319
    :cond_1
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->state(Landroid/app/Activity;)Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "\nRestart RetroArch after saving the configuration and try verification again."

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    const-string v2, "RA_CONNECTION_FAILED"

    invoke-static {p0, v0, v2, p1, v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->report(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 321
    return-void
.end method

.method public static verified(Landroid/app/Activity;)V
    .locals 1

    .line 326
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->isTest(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->state(Landroid/app/Activity;)Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;

    move-result-object p0

    const-string v0, ""

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;->lastStep:Ljava/lang/String;

    .line 327
    :cond_0
    return-void
.end method

.method private static write(Landroid/content/ContentResolver;Landroid/net/Uri;[B)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 293
    const-string v0, "wt"

    invoke-virtual {p0, p1, v0}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/OutputStream;

    move-result-object p0

    .line 294
    if-eqz p0, :cond_1

    .line 295
    :try_start_0
    invoke-virtual {p0, p2}, Ljava/io/OutputStream;->write([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 296
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V

    .line 297
    :cond_0
    return-void

    .line 293
    :catchall_0
    move-exception p1

    goto :goto_0

    .line 294
    :cond_1
    :try_start_1
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Configuration could not be opened for writing"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 293
    :goto_0
    if-eqz p0, :cond_2

    :try_start_2
    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_1
    throw p1
.end method
