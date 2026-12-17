.class public final Lcom/chimeragaming/pixelnavigator/ui/JakGameSupport;
.super Ljava/lang/Object;
.source "JakGameSupport.java"


# static fields
.field private static final JAK_3:Ljava/lang/String; = "jak_3_ps2"

.field private static final JAK_II:Ljava/lang/String; = "jak_ii_ps2"

.field private static final LOST_FRONTIER:Ljava/lang/String; = "jak_lost_frontier_ps2"

.field private static final NOTICE_PREFS:Ljava/lang/String; = "pixelnavigator_mod_notices"

.field private static final PRECURSOR_LEGACY:Ljava/lang/String; = "jak_precursor_legacy_ps2"

.field private static continuing:Z


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static isGameId(Ljava/lang/String;)Z
    .locals 1

    .line 19
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/JakGameSupport;->isPatched(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "jak_lost_frontier_ps2"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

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

.method private static isPatched(Ljava/lang/String;)Z
    .locals 1

    .line 23
    const-string v0, "jak_precursor_legacy_ps2"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "jak_ii_ps2"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "jak_3_ps2"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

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

.method static synthetic lambda$showBeforeLaunch$0(Landroid/app/Activity;Ljava/lang/Object;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 54
    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/JakGameSupport;->launch(Landroid/app/Activity;Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method private static launch(Landroid/app/Activity;Ljava/lang/Object;Ljava/lang/String;)V
    .locals 5

    .line 62
    const/4 v0, 0x1

    sput-boolean v0, Lcom/chimeragaming/pixelnavigator/ui/JakGameSupport;->continuing:Z

    .line 64
    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "launchGame"

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 65
    invoke-virtual {v2, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 66
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v2, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 67
    const-string p1, "pixelnavigator_mod_notices"

    invoke-virtual {p0, p1, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 68
    invoke-static {p2}, Lcom/chimeragaming/pixelnavigator/ui/JakGameSupport;->noticeKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 72
    :catchall_0
    move-exception p0

    goto :goto_1

    .line 69
    :catch_0
    move-exception p1

    .line 70
    :try_start_1
    const-string p2, "Could not launch game"

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p2, p1}, Lcom/chimeragaming/pixelnavigator/ui/ErrorExplainer;->show(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 72
    :goto_0
    sput-boolean v1, Lcom/chimeragaming/pixelnavigator/ui/JakGameSupport;->continuing:Z

    .line 73
    nop

    .line 74
    return-void

    .line 72
    :goto_1
    sput-boolean v1, Lcom/chimeragaming/pixelnavigator/ui/JakGameSupport;->continuing:Z

    .line 73
    throw p0
.end method

.method static needsNotice(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 4

    .line 40
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/JakGameSupport;->isPatched(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    sget-boolean v0, Lcom/chimeragaming/pixelnavigator/ui/JakGameSupport;->continuing:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 41
    :cond_0
    const-string v0, "pixelnavigator_settings"

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 42
    const-string v2, "quick_launch"

    const/4 v3, 0x1

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 43
    const-string v2, "pixelnavigator_mod_notices"

    invoke-virtual {p0, v2, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 44
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/JakGameSupport;->noticeKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    .line 45
    if-eqz v0, :cond_1

    if-nez p0, :cond_2

    :cond_1
    move v1, v3

    :cond_2
    return v1

    .line 40
    :cond_3
    :goto_0
    return v1
.end method

.method private static noticeKey(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 36
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ".ra_debug_patch.acknowledged"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static property(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 27
    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    .line 29
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v1, p1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {p1, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 30
    :catch_0
    move-exception p0

    .line 31
    return-object v0
.end method

.method public static showBeforeLaunch(Landroid/app/Activity;Ljava/lang/Object;)Z
    .locals 3

    .line 49
    const-string v0, "getId"

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/JakGameSupport;->property(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 50
    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/JakGameSupport;->needsNotice(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 51
    :cond_0
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 52
    const-string v2, "getDisplayName"

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/ui/JakGameSupport;->property(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 53
    const-string v2, "The prepared disc uses Bartis1989\'s RetroAchievements compatibility patch, which disables debug mode."

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/JakGameSupport$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/JakGameSupport$$ExternalSyntheticLambda0;-><init>(Landroid/app/Activity;Ljava/lang/Object;Ljava/lang/String;)V

    .line 54
    const-string p0, "Launch game"

    invoke-virtual {v1, p0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 55
    const-string p1, "Cancel"

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 56
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    .line 57
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/PopupTheme;->show(Landroid/app/Dialog;)V

    .line 58
    const/4 p0, 0x1

    return p0
.end method
