.class public final Lcom/chimeragaming/pixelnavigator/ui/DawnOfSoulsMods;
.super Ljava/lang/Object;
.source "DawnOfSoulsMods.java"


# static fields
.field private static final ACKNOWLEDGED:Ljava/lang/String; = "final_fantasy_i_ii_dawn_of_souls_mob22.acknowledged"

.field private static final GAME_ID:Ljava/lang/String; = "final_fantasy_i_ii_dawn_of_souls_mob22"

.field private static final NOTICE_PREFS:Ljava/lang/String; = "pixelnavigator_mod_notices"

.field private static continuingLaunch:Z


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static colored(Ljava/lang/String;I)Ljava/lang/CharSequence;
    .locals 2

    .line 70
    new-instance v0, Landroid/text/SpannableString;

    invoke-direct {v0, p0}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 71
    new-instance p0, Landroid/text/style/ForegroundColorSpan;

    invoke-direct {p0, p1}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    const/4 p1, 0x0

    invoke-virtual {v0}, Landroid/text/SpannableString;->length()I

    move-result v1

    invoke-virtual {v0, p0, p1, v1, p1}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 72
    return-object v0
.end method

.method private static continueLaunch(Landroid/app/Activity;Ljava/lang/Object;)V
    .locals 5

    .line 76
    const/4 v0, 0x1

    sput-boolean v0, Lcom/chimeragaming/pixelnavigator/ui/DawnOfSoulsMods;->continuingLaunch:Z

    .line 78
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

    .line 79
    invoke-virtual {v2, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 80
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v2, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 81
    const-string p1, "pixelnavigator_mod_notices"

    invoke-virtual {p0, p1, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v2, "final_fantasy_i_ii_dawn_of_souls_mob22.acknowledged"

    invoke-interface {p1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 85
    :catchall_0
    move-exception p0

    goto :goto_1

    .line 82
    :catch_0
    move-exception p1

    .line 83
    :try_start_1
    const-string p1, "Could not launch game"

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 85
    :goto_0
    sput-boolean v1, Lcom/chimeragaming/pixelnavigator/ui/DawnOfSoulsMods;->continuingLaunch:Z

    .line 86
    nop

    .line 87
    return-void

    .line 85
    :goto_1
    sput-boolean v1, Lcom/chimeragaming/pixelnavigator/ui/DawnOfSoulsMods;->continuingLaunch:Z

    .line 86
    throw p0
.end method

.method public static isTarget(Ljava/lang/Object;)Z
    .locals 4

    .line 20
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 22
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getId"

    new-array v3, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 23
    const-string v2, "final_fantasy_i_ii_dawn_of_souls_mob22"

    new-array v3, v0, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    .line 24
    :catch_0
    move-exception p0

    .line 25
    return v0
.end method

.method static synthetic lambda$noticeDialog$0(Landroid/app/Activity;Ljava/lang/Object;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 55
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/DawnOfSoulsMods;->continueLaunch(Landroid/app/Activity;Ljava/lang/Object;)V

    return-void
.end method

.method public static modList()Ljava/lang/String;
    .locals 1

    .line 30
    const-string v0, "This game has been modified with mods:\n\n- Mod of Balance 2.2\n- Critical Hit Rate Fix\n- Improved Equipment Stat Viewing\n- Unrunnable Battle Notification\n- Auto-Name Update 0.2\n- Angel Ring as a Drop"

    return-object v0
.end method

.method static needsNotice(Landroid/app/Activity;Ljava/lang/Object;)Z
    .locals 3

    .line 40
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/DawnOfSoulsMods;->isTarget(Ljava/lang/Object;)Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_3

    sget-boolean p1, Lcom/chimeragaming/pixelnavigator/ui/DawnOfSoulsMods;->continuingLaunch:Z

    if-eqz p1, :cond_0

    goto :goto_0

    .line 41
    :cond_0
    const-string p1, "pixelnavigator_settings"

    invoke-virtual {p0, p1, v0}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v1, "quick_launch"

    const/4 v2, 0x1

    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    .line 42
    if-eqz p1, :cond_1

    const-string p1, "pixelnavigator_mod_notices"

    invoke-virtual {p0, p1, v0}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string p1, "final_fantasy_i_ii_dawn_of_souls_mob22.acknowledged"

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-nez p0, :cond_2

    :cond_1
    move v0, v2

    :cond_2
    return v0

    .line 40
    :cond_3
    :goto_0
    return v0
.end method

.method static noticeDialog(Landroid/app/Activity;Ljava/lang/Object;)Landroid/app/AlertDialog;
    .locals 5

    .line 52
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 53
    const-string v1, "Final Fantasy I & II: Dawn of Souls"

    const/4 v2, -0x1

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/DawnOfSoulsMods;->colored(Ljava/lang/String;I)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 54
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/DawnOfSoulsMods;->modList()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0xe1

    const/16 v3, 0xea

    const/16 v4, 0xd7

    invoke-static {v4, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/DawnOfSoulsMods;->colored(Ljava/lang/String;I)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/DawnOfSoulsMods$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/DawnOfSoulsMods$$ExternalSyntheticLambda0;-><init>(Landroid/app/Activity;Ljava/lang/Object;)V

    .line 55
    const-string p0, "Launch game"

    invoke-virtual {v0, p0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 56
    const-string p1, "Cancel"

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 57
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    .line 52
    return-object p0
.end method

.method public static showBeforeLaunch(Landroid/app/Activity;Ljava/lang/Object;)Z
    .locals 1

    .line 46
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/DawnOfSoulsMods;->needsNotice(Landroid/app/Activity;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 47
    :cond_0
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/DawnOfSoulsMods;->noticeDialog(Landroid/app/Activity;Ljava/lang/Object;)Landroid/app/AlertDialog;

    move-result-object p0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/PopupTheme;->show(Landroid/app/Dialog;)V

    .line 48
    const/4 p0, 0x1

    return p0
.end method

.method public static showSettings(Landroid/app/Activity;)V
    .locals 4

    .line 61
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 62
    const-string p0, "Game Settings"

    const/4 v1, -0x1

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/DawnOfSoulsMods;->colored(Ljava/lang/String;I)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 63
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/DawnOfSoulsMods;->modList()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xe1

    const/16 v2, 0xea

    const/16 v3, 0xd7

    invoke-static {v3, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/DawnOfSoulsMods;->colored(Ljava/lang/String;I)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 64
    const-string v0, "Close"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 65
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    .line 66
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/PopupTheme;->show(Landroid/app/Dialog;)V

    .line 67
    return-void
.end method
