.class public final Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;
.super Landroid/view/View;
.source "PermissionsSetup.java"


# static fields
.field private static final PREFS:Ljava/lang/String; = "pixelnavigator_permissions_setup"

.field private static final RELEASE_SETUP_INSTALL:Ljava/lang/String; = "completed_0_4_5_install"

.field private static final RELEASE_SETUP_VERSION:Ljava/lang/String; = "0.4.5"

.field private static final returnToSettings:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/app/Activity;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final activity:Landroid/app/Activity;

.field private final background:Landroid/graphics/Bitmap;

.field private final buttons:[Landroid/graphics/RectF;

.field private final continueButton:Landroid/graphics/RectF;

.field private final fromSettings:Z

.field private final imagePaint:Landroid/graphics/Paint;

.field private final names:[Ljava/lang/String;

.field private final paint:Landroid/graphics/Paint;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 29
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->returnToSettings:Ljava/util/WeakHashMap;

    return-void
.end method

.method private constructor <init>(Landroid/app/Activity;)V
    .locals 4

    .line 42
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 33
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->paint:Landroid/graphics/Paint;

    .line 34
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->imagePaint:Landroid/graphics/Paint;

    .line 35
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2}, Landroid/graphics/RectF;-><init>()V

    new-instance v3, Landroid/graphics/RectF;

    invoke-direct {v3}, Landroid/graphics/RectF;-><init>()V

    filled-new-array {v0, v1, v2, v3}, [Landroid/graphics/RectF;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->buttons:[Landroid/graphics/RectF;

    .line 36
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->continueButton:Landroid/graphics/RectF;

    .line 37
    const-string v0, "Playtime Tracking"

    const-string v1, "App Updates"

    const-string v2, "Retroarch Profile"

    const-string v3, "ROM Library"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->names:[Ljava/lang/String;

    .line 43
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->activity:Landroid/app/Activity;

    .line 44
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->returnToSettings:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p1}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->fromSettings:Z

    .line 45
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 46
    invoke-virtual {p1}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object p1

    .line 45
    const-string v1, "retroarch_setup_background"

    const-string v2, "drawable"

    invoke-virtual {v0, v1, v2, p1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 47
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-static {v0, p1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->background:Landroid/graphics/Bitmap;

    .line 48
    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->fromSettings:Z

    if-eqz p1, :cond_0

    .line 49
    const-string p1, "Permissions checklist. Review access, then return to Settings."

    goto :goto_0

    .line 50
    :cond_0
    const-string p1, "Permissions setup. Grant access for each row, then continue."

    .line 48
    :goto_0
    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 51
    return-void
.end method

.method public static attachSettings(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .locals 1

    .line 101
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 102
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 103
    const-string v0, "Open permissions checklist"

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 104
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup$$ExternalSyntheticLambda2;-><init>(Landroid/app/Activity;)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 108
    return-void
.end method

.method private granted(I)Z
    .locals 5

    .line 111
    if-nez p1, :cond_0

    .line 112
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->activity:Landroid/app/Activity;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->isVerified(Landroid/content/Context;)Z

    move-result p1

    return p1

    .line 114
    :cond_0
    const/4 v0, 0x1

    if-ne p1, v0, :cond_4

    .line 115
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->activity:Landroid/app/Activity;

    const-string v1, "pixelnavigator_system_rom_folders"

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 116
    const-string v1, "root_rom_directory"

    const/4 v3, 0x0

    invoke-interface {p1, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 117
    if-nez p1, :cond_1

    return v2

    .line 118
    :cond_1
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->activity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/ContentResolver;->getPersistedUriPermissions()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/UriPermission;

    .line 119
    invoke-virtual {v3}, Landroid/content/UriPermission;->getUri()Landroid/net/Uri;

    move-result-object v4

    invoke-virtual {v4}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-virtual {v3}, Landroid/content/UriPermission;->isReadPermission()Z

    move-result v3

    if-eqz v3, :cond_2

    return v0

    .line 120
    :cond_2
    goto :goto_0

    .line 121
    :cond_3
    return v2

    .line 123
    :cond_4
    const/4 v0, 0x2

    if-ne p1, v0, :cond_5

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->activity:Landroid/app/Activity;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/GamePlaytime;->usageAccess(Landroid/content/Context;)Z

    move-result p1

    return p1

    .line 124
    :cond_5
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->activity:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/pm/PackageManager;->canRequestPackageInstalls()Z

    move-result p1

    return p1
.end method

.method private static invalidateSetup(Landroid/view/View;)V
    .locals 3

    .line 95
    instance-of v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void

    .line 96
    :cond_0
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    :goto_0
    move-object v1, p0

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v0, v2, :cond_1

    .line 97
    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->invalidateSetup(Landroid/view/View;)V

    .line 96
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 98
    :cond_1
    return-void
.end method

.method public static isPending(Landroid/app/Activity;)Z
    .locals 7

    .line 66
    const-string v0, "pixelnavigator_permissions_setup"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 67
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->packageInfo(Landroid/app/Activity;)Landroid/content/pm/PackageInfo;

    move-result-object p0

    .line 68
    const/4 v2, 0x1

    if-eqz p0, :cond_1

    const-string v3, "0.4.5"

    iget-object v4, p0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 69
    const-string v3, "completed_0_4_5_install"

    const-wide/16 v4, -0x1

    invoke-interface {v0, v3, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v3

    iget-wide v5, p0, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    cmp-long p0, v3, v5

    if-eqz p0, :cond_0

    move v1, v2

    :cond_0
    return v1

    .line 71
    :cond_1
    const-string p0, "completed"

    invoke-interface {v0, p0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    xor-int/2addr p0, v2

    return p0
.end method

.method static synthetic lambda$attachSettings$1(Landroid/app/Activity;Landroid/view/View;)V
    .locals 1

    .line 105
    sget-object p1, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->returnToSettings:Ljava/util/WeakHashMap;

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {p1, p0, v0}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 106
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->show(Landroid/app/Activity;)V

    .line 107
    return-void
.end method

.method static synthetic lambda$show$0(Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;Landroid/app/Activity;)V
    .locals 1

    .line 85
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->fromSettings:Z

    if-eqz v0, :cond_0

    const-string p1, "SETTINGS"

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->showPage(Ljava/lang/String;)V

    goto :goto_0

    .line 86
    :cond_0
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->isPending(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Landroid/app/Activity;->finish()V

    goto :goto_0

    .line 87
    :cond_1
    const-string p1, "SYSTEMS"

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->showPage(Ljava/lang/String;)V

    .line 88
    :goto_0
    return-void
.end method

.method public static maybeShow(Landroid/app/Activity;Ljava/lang/Object;)Z
    .locals 1

    .line 54
    const-string v0, "SYSTEMS"

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 55
    :cond_0
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->maybeShowOnLaunch(Landroid/app/Activity;)Z

    move-result p0

    return p0
.end method

.method public static maybeShowOnLaunch(Landroid/app/Activity;)Z
    .locals 1

    .line 59
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->isPending(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 60
    :cond_0
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->returnToSettings:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 61
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->show(Landroid/app/Activity;)V

    .line 62
    const/4 p0, 0x1

    return p0
.end method

.method private static packageInfo(Landroid/app/Activity;)Landroid/content/pm/PackageInfo;
    .locals 2

    .line 76
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 77
    :catch_0
    move-exception p0

    .line 78
    const/4 p0, 0x0

    return-object p0
.end method

.method public static refresh(Landroid/app/Activity;)V
    .locals 1

    .line 92
    const v0, 0x1020002

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->invalidateSetup(Landroid/view/View;)V

    .line 93
    return-void
.end method

.method private request(I)V
    .locals 4

    .line 243
    const/4 v0, 0x1

    if-nez p1, :cond_0

    .line 245
    :try_start_0
    const-string p1, "com.chimeragaming.pixelnavigator.MainActivity$RetroArchLinkStep"

    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    .line 246
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->activity:Landroid/app/Activity;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "showRetroArchNetworkSetup"

    filled-new-array {p1}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 247
    invoke-virtual {v1, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 248
    const-string v0, "VERSION_CHECK"

    invoke-virtual {p1, v0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 249
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->activity:Landroid/app/Activity;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v1, v0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 250
    :catch_0
    move-exception p1

    :goto_0
    goto :goto_1

    .line 251
    :cond_0
    if-ne p1, v0, :cond_1

    .line 252
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->activity:Landroid/app/Activity;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->show(Landroid/app/Activity;)V

    goto :goto_1

    .line 253
    :cond_1
    const/4 v0, 0x2

    if-ne p1, v0, :cond_2

    .line 254
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->activity:Landroid/app/Activity;

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.USAGE_ACCESS_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    goto :goto_1

    .line 256
    :cond_2
    new-instance p1, Landroid/content/Intent;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "package:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->activity:Landroid/app/Activity;

    .line 257
    invoke-virtual {v1}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    const-string v1, "android.settings.MANAGE_UNKNOWN_APP_SOURCES"

    invoke-direct {p1, v1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 258
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->activity:Landroid/app/Activity;

    invoke-virtual {v0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 260
    :goto_1
    return-void
.end method

.method public static show(Landroid/app/Activity;)V
    .locals 2

    .line 83
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;

    invoke-direct {v0, p0}, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;-><init>(Landroid/app/Activity;)V

    .line 84
    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0, p0}, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup$$ExternalSyntheticLambda0;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;Landroid/app/Activity;)V

    invoke-static {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/SetupPageClose;->show(Landroid/app/Activity;Landroid/view/View;Ljava/lang/Runnable;)V

    .line 89
    return-void
.end method

.method private showPage(Ljava/lang/String;)V
    .locals 4

    .line 264
    :try_start_0
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->returnToSettings:Ljava/util/WeakHashMap;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->activity:Landroid/app/Activity;

    invoke-virtual {v0, v1}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 265
    const-string v0, "com.chimeragaming.pixelnavigator.MainActivity$Page"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 266
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->activity:Landroid/app/Activity;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "showShell"

    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 267
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 268
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->activity:Landroid/app/Activity;

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v1, v2, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 271
    goto :goto_0

    .line 269
    :catch_0
    move-exception p1

    .line 270
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->activity:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->recreate()V

    .line 272
    :goto_0
    return-void
.end method


# virtual methods
.method synthetic lambda$onTouchEvent$2$com-chimeragaming-pixelnavigator-ui-PermissionsSetup()V
    .locals 1

    .line 237
    const-string v0, "SYSTEMS"

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->showPage(Ljava/lang/String;)V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 25

    .line 128
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 129
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->getHeight()I

    move-result v3

    int-to-float v3, v3

    .line 130
    const/4 v4, 0x7

    const/16 v5, 0x11

    const/4 v6, 0x2

    invoke-static {v6, v4, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    invoke-virtual {v1, v4}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 131
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->background:Landroid/graphics/Bitmap;

    if-eqz v4, :cond_0

    .line 132
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->background:Landroid/graphics/Bitmap;

    new-instance v5, Landroid/graphics/Rect;

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->background:Landroid/graphics/Bitmap;

    .line 133
    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    const/4 v8, 0x5

    sub-int/2addr v7, v8

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v9}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    sub-int/2addr v9, v8

    invoke-direct {v5, v8, v8, v7, v9}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v7, Landroid/graphics/RectF;

    const/4 v8, 0x0

    invoke-direct {v7, v8, v8, v2, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->imagePaint:Landroid/graphics/Paint;

    .line 132
    invoke-virtual {v1, v4, v5, v7, v8}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 136
    :cond_0
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->paint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 137
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->paint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 138
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->paint:Landroid/graphics/Paint;

    const/4 v5, -0x1

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 139
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->paint:Landroid/graphics/Paint;

    const v7, 0x3d71a9fc    # 0.059f

    mul-float/2addr v7, v3

    const v8, 0x3d449ba6    # 0.048f

    mul-float/2addr v8, v2

    invoke-static {v7, v8}, Ljava/lang/Math;->min(FF)F

    move-result v7

    invoke-virtual {v4, v7}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 140
    const/high16 v4, 0x3f000000    # 0.5f

    mul-float v7, v2, v4

    const v8, 0x3e3851ec    # 0.18f

    mul-float/2addr v8, v3

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->paint:Landroid/graphics/Paint;

    const-string v10, "PERMISSIONS"

    invoke-virtual {v1, v10, v7, v8, v9}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 141
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->paint:Landroid/graphics/Paint;

    sget-object v9, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 142
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->paint:Landroid/graphics/Paint;

    const/16 v9, 0xbe

    const/16 v10, 0xc8

    const/16 v11, 0xcf

    invoke-static {v9, v10, v11}, Landroid/graphics/Color;->rgb(III)I

    move-result v12

    invoke-virtual {v8, v12}, Landroid/graphics/Paint;->setColor(I)V

    .line 143
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->paint:Landroid/graphics/Paint;

    const v12, 0x3cd4fdf4    # 0.026f

    mul-float/2addr v12, v3

    const v13, 0x3cbc6a7f    # 0.023f

    mul-float/2addr v13, v2

    invoke-static {v12, v13}, Ljava/lang/Math;->min(FF)F

    move-result v12

    invoke-virtual {v8, v12}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 144
    iget-boolean v8, v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->fromSettings:Z

    if-eqz v8, :cond_1

    const-string v8, "Review access for each feature."

    goto :goto_0

    .line 145
    :cond_1
    const-string v8, "Retroarch Profile and ROM Library are required to continue."

    :goto_0
    const v12, 0x3e666666    # 0.225f

    mul-float/2addr v12, v3

    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->paint:Landroid/graphics/Paint;

    .line 144
    invoke-virtual {v1, v8, v7, v12, v13}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 148
    const v8, 0x3dd70a3d    # 0.105f

    mul-float v12, v2, v8

    const v13, 0x3f651eb8    # 0.895f

    mul-float/2addr v13, v2

    .line 149
    mul-float/2addr v8, v3

    const v14, 0x3c75c28f    # 0.015f

    mul-float v15, v3, v14

    .line 150
    const/4 v14, 0x0

    :goto_1
    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->names:[Ljava/lang/String;

    array-length v9, v9

    const v19, 0x3d03126f    # 0.032f

    const v20, 0x3c449ba6    # 0.012f

    const v21, 0x3eb851ec    # 0.36f

    const/16 v11, 0xe

    if-ge v14, v9, :cond_5

    .line 151
    const v9, 0x3e99999a    # 0.3f

    mul-float/2addr v9, v3

    int-to-float v6, v14

    add-float v22, v8, v15

    mul-float v6, v6, v22

    add-float/2addr v9, v6

    .line 152
    new-instance v6, Landroid/graphics/RectF;

    add-float v4, v9, v8

    invoke-direct {v6, v12, v9, v13, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 153
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->paint:Landroid/graphics/Paint;

    sget-object v10, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v10}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 154
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->paint:Landroid/graphics/Paint;

    const/4 v10, 0x3

    move/from16 v23, v8

    const/16 v8, 0x18

    invoke-static {v10, v11, v8}, Landroid/graphics/Color;->rgb(III)I

    move-result v8

    invoke-virtual {v5, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 155
    mul-float v5, v3, v20

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v6, v5, v5, v8}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 156
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->paint:Landroid/graphics/Paint;

    sget-object v10, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v8, v10}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 157
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->paint:Landroid/graphics/Paint;

    const v10, 0x3aded289    # 0.0017f

    mul-float/2addr v10, v3

    const/high16 v11, 0x40000000    # 2.0f

    invoke-static {v11, v10}, Ljava/lang/Math;->max(FF)F

    move-result v10

    invoke-virtual {v8, v10}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 158
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->paint:Landroid/graphics/Paint;

    const/16 v10, 0x4e

    const/16 v11, 0x63

    move/from16 v24, v15

    const/16 v15, 0x28

    invoke-static {v15, v10, v11}, Landroid/graphics/Color;->rgb(III)I

    move-result v10

    invoke-virtual {v8, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 159
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v6, v5, v5, v8}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 160
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->paint:Landroid/graphics/Paint;

    sget-object v8, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v8}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 161
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->paint:Landroid/graphics/Paint;

    sget-object v8, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v5, v8}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 162
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->paint:Landroid/graphics/Paint;

    const/4 v8, -0x1

    invoke-virtual {v5, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 163
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->paint:Landroid/graphics/Paint;

    sget-object v10, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v5, v10}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 164
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->paint:Landroid/graphics/Paint;

    mul-float v10, v3, v19

    const v11, 0x3cdd2f1b    # 0.027f

    mul-float/2addr v11, v2

    invoke-static {v10, v11}, Ljava/lang/Math;->min(FF)F

    move-result v10

    invoke-virtual {v5, v10}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 165
    const v5, 0x3ccccccd    # 0.025f

    mul-float/2addr v5, v2

    add-float/2addr v5, v12

    .line 166
    invoke-virtual {v6}, Landroid/graphics/RectF;->centerY()F

    move-result v6

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->paint:Landroid/graphics/Paint;

    invoke-virtual {v10}, Landroid/graphics/Paint;->ascent()F

    move-result v10

    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->paint:Landroid/graphics/Paint;

    invoke-virtual {v11}, Landroid/graphics/Paint;->descent()F

    move-result v11

    add-float/2addr v10, v11

    const/high16 v11, 0x3f000000    # 0.5f

    mul-float/2addr v10, v11

    sub-float/2addr v6, v10

    .line 167
    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->names:[Ljava/lang/String;

    aget-object v10, v10, v14

    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v10, v5, v6, v11}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 168
    const/4 v10, 0x2

    if-lt v14, v10, :cond_2

    .line 169
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->paint:Landroid/graphics/Paint;

    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->names:[Ljava/lang/String;

    aget-object v15, v15, v14

    invoke-virtual {v11, v15}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v11

    add-float/2addr v5, v11

    .line 170
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->paint:Landroid/graphics/Paint;

    move/from16 v17, v12

    const/16 v8, 0xc8

    const/16 v10, 0xbe

    const/16 v15, 0xcf

    invoke-static {v10, v8, v15}, Landroid/graphics/Color;->rgb(III)I

    move-result v12

    invoke-virtual {v11, v12}, Landroid/graphics/Paint;->setColor(I)V

    .line 171
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->paint:Landroid/graphics/Paint;

    const v12, 0x3cb43958    # 0.022f

    mul-float/2addr v12, v3

    const v18, 0x3c9374bc    # 0.018f

    mul-float v8, v2, v18

    invoke-static {v12, v8}, Ljava/lang/Math;->min(FF)F

    move-result v8

    invoke-virtual {v11, v8}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 172
    const-string v8, " (Optional)"

    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v8, v5, v6, v11}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_2

    .line 168
    :cond_2
    move/from16 v17, v12

    const/16 v10, 0xbe

    const/16 v15, 0xcf

    .line 175
    :goto_2
    invoke-direct {v0, v14}, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->granted(I)Z

    move-result v5

    .line 176
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->buttons:[Landroid/graphics/RectF;

    aget-object v6, v6, v14

    .line 177
    const/high16 v8, 0x3e800000    # 0.25f

    mul-float/2addr v8, v2

    mul-float v11, v3, v21

    invoke-static {v8, v11}, Ljava/lang/Math;->min(FF)F

    move-result v8

    .line 178
    sub-float v11, v13, v8

    const v12, 0x3c75c28f    # 0.015f

    mul-float v16, v2, v12

    sub-float v11, v11, v16

    const v18, 0x3c83126f    # 0.016f

    mul-float v18, v18, v3

    add-float v9, v9, v18

    sub-float v10, v13, v16

    sub-float v4, v4, v18

    invoke-virtual {v6, v11, v9, v10, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 180
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->paint:Landroid/graphics/Paint;

    if-eqz v5, :cond_3

    const/16 v9, 0xb2

    const/16 v10, 0x6d

    const/16 v11, 0x20

    invoke-static {v11, v9, v10}, Landroid/graphics/Color;->rgb(III)I

    move-result v9

    goto :goto_3

    :cond_3
    const/16 v9, 0xe0

    const/16 v10, 0x97

    const/16 v11, 0xe

    invoke-static {v11, v10, v9}, Landroid/graphics/Color;->rgb(III)I

    move-result v9

    :goto_3
    invoke-virtual {v4, v9}, Landroid/graphics/Paint;->setColor(I)V

    .line 181
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->paint:Landroid/graphics/Paint;

    sget-object v9, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v9}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 182
    const v4, 0x3c03126f    # 0.008f

    mul-float/2addr v4, v3

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v6, v4, v4, v9}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 183
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->paint:Landroid/graphics/Paint;

    sget-object v9, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v9}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 184
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->paint:Landroid/graphics/Paint;

    sget-object v9, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v4, v9}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 185
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->paint:Landroid/graphics/Paint;

    sget-object v9, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v4, v9}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 186
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->paint:Landroid/graphics/Paint;

    const v9, 0x3cc49ba6    # 0.024f

    mul-float/2addr v9, v3

    const v10, 0x3da9fbe7    # 0.083f

    mul-float/2addr v8, v10

    invoke-static {v9, v8}, Ljava/lang/Math;->min(FF)F

    move-result v8

    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 187
    if-eqz v5, :cond_4

    const-string v4, "ACCESS GRANTED"

    goto :goto_4

    :cond_4
    const-string v4, "GRANT ACCESS"

    .line 188
    :goto_4
    invoke-virtual {v6}, Landroid/graphics/RectF;->centerX()F

    move-result v5

    invoke-virtual {v6}, Landroid/graphics/RectF;->centerY()F

    move-result v6

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->paint:Landroid/graphics/Paint;

    invoke-virtual {v8}, Landroid/graphics/Paint;->ascent()F

    move-result v8

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->paint:Landroid/graphics/Paint;

    invoke-virtual {v9}, Landroid/graphics/Paint;->descent()F

    move-result v9

    add-float/2addr v8, v9

    const/high16 v9, 0x3f000000    # 0.5f

    mul-float/2addr v8, v9

    sub-float/2addr v6, v8

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->paint:Landroid/graphics/Paint;

    .line 187
    invoke-virtual {v1, v4, v5, v6, v8}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 150
    add-int/lit8 v14, v14, 0x1

    move v11, v15

    move/from16 v12, v17

    move/from16 v8, v23

    move/from16 v15, v24

    const/high16 v4, 0x3f000000    # 0.5f

    const/4 v5, -0x1

    const/4 v6, 0x2

    const/16 v9, 0xbe

    const/16 v10, 0xc8

    goto/16 :goto_1

    .line 191
    :cond_5
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->continueButton:Landroid/graphics/RectF;

    mul-float v5, v2, v21

    const v6, 0x3f51eb85    # 0.82f

    mul-float/2addr v6, v3

    const v8, 0x3f23d70a    # 0.64f

    mul-float/2addr v2, v8

    const v8, 0x3f6b851f    # 0.92f

    mul-float/2addr v8, v3

    invoke-virtual {v4, v5, v6, v2, v8}, Landroid/graphics/RectF;->set(FFFF)V

    .line 192
    iget-boolean v2, v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->fromSettings:Z

    if-nez v2, :cond_7

    const/4 v2, 0x0

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->granted(I)Z

    move-result v2

    if-eqz v2, :cond_6

    const/4 v2, 0x1

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->granted(I)Z

    move-result v2

    if-nez v2, :cond_7

    .line 193
    :cond_6
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->continueButton:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->setEmpty()V

    .line 194
    return-void

    .line 196
    :cond_7
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 197
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->paint:Landroid/graphics/Paint;

    const v4, 0x3b03126f    # 0.002f

    mul-float/2addr v4, v3

    const/high16 v5, 0x40000000    # 2.0f

    invoke-static {v5, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 198
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->paint:Landroid/graphics/Paint;

    const/16 v4, 0xe0

    const/16 v5, 0x97

    const/16 v6, 0xe

    invoke-static {v6, v5, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 199
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->continueButton:Landroid/graphics/RectF;

    mul-float v4, v3, v20

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v4, v4, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 200
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 201
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->paint:Landroid/graphics/Paint;

    mul-float v3, v3, v19

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 202
    iget-boolean v2, v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->fromSettings:Z

    if-eqz v2, :cond_8

    const-string v2, "BACK TO SETTINGS"

    goto :goto_5

    :cond_8
    const-string v2, "CONTINUE"

    :goto_5
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->continueButton:Landroid/graphics/RectF;

    .line 203
    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->paint:Landroid/graphics/Paint;

    invoke-virtual {v4}, Landroid/graphics/Paint;->ascent()F

    move-result v4

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->paint:Landroid/graphics/Paint;

    invoke-virtual {v5}, Landroid/graphics/Paint;->descent()F

    move-result v5

    add-float/2addr v4, v5

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float/2addr v4, v5

    sub-float/2addr v3, v4

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->paint:Landroid/graphics/Paint;

    .line 202
    invoke-virtual {v1, v2, v7, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 204
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 5

    .line 212
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    return v1

    .line 213
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    .line 214
    const/4 v2, 0x0

    move v3, v2

    :goto_0
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->buttons:[Landroid/graphics/RectF;

    array-length v4, v4

    if-ge v3, v4, :cond_2

    .line 215
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->buttons:[Landroid/graphics/RectF;

    aget-object v4, v4, v3

    invoke-virtual {v4, v0, p1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v4

    if-nez v4, :cond_1

    .line 214
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 216
    :cond_1
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->performClick()Z

    .line 217
    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->request(I)V

    .line 218
    return v1

    .line 220
    :cond_2
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->continueButton:Landroid/graphics/RectF;

    invoke-virtual {v3, v0, p1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-eqz p1, :cond_7

    .line 221
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->performClick()Z

    .line 222
    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->fromSettings:Z

    if-eqz p1, :cond_3

    .line 223
    const-string p1, "SETTINGS"

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->showPage(Ljava/lang/String;)V

    .line 224
    return v1

    .line 226
    :cond_3
    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->granted(I)Z

    move-result p1

    if-eqz p1, :cond_6

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->granted(I)Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_1

    .line 230
    :cond_4
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->activity:Landroid/app/Activity;

    const-string v0, "pixelnavigator_permissions_setup"

    invoke-virtual {p1, v0, v2}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 231
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "completed"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 232
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->packageInfo(Landroid/app/Activity;)Landroid/content/pm/PackageInfo;

    move-result-object v0

    .line 233
    if-eqz v0, :cond_5

    const-string v2, "0.4.5"

    iget-object v3, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 234
    const-string v2, "completed_0_4_5_install"

    iget-wide v3, v0, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    invoke-interface {p1, v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 236
    :cond_5
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 237
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->activity:Landroid/app/Activity;

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup$$ExternalSyntheticLambda1;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;)V

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->offerSetup(Landroid/app/Activity;Ljava/lang/Runnable;)V

    goto :goto_2

    .line 227
    :cond_6
    :goto_1
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->invalidate()V

    .line 228
    return v1

    .line 239
    :cond_7
    :goto_2
    return v1
.end method

.method public onWindowFocusChanged(Z)V
    .locals 0

    .line 207
    invoke-super {p0, p1}, Landroid/view/View;->onWindowFocusChanged(Z)V

    .line 208
    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->invalidate()V

    .line 209
    :cond_0
    return-void
.end method

.method public performClick()Z
    .locals 1

    .line 275
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    .line 276
    const/4 v0, 0x1

    return v0
.end method
