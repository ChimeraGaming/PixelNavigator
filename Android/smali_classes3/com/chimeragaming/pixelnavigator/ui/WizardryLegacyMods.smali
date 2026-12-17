.class public final Lcom/chimeragaming/pixelnavigator/ui/WizardryLegacyMods;
.super Ljava/lang/Object;
.source "WizardryLegacyMods.java"


# static fields
.field private static final ACK:Ljava/lang/String; = "wizardry_legacy_of_llylgamyn_nes.english_menu_1_1.acknowledged"

.field private static final GAME_ID:Ljava/lang/String; = "wizardry_legacy_of_llylgamyn_nes"

.field private static final PREFS:Ljava/lang/String; = "pixelnavigator_mod_notices"

.field private static continuing:Z


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static colored(Ljava/lang/String;I)Ljava/lang/CharSequence;
    .locals 2

    .line 24
    new-instance v0, Landroid/text/SpannableString;

    invoke-direct {v0, p0}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    new-instance p0, Landroid/text/style/ForegroundColorSpan;

    invoke-direct {p0, p1}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    const/4 p1, 0x0

    invoke-virtual {v0}, Landroid/text/SpannableString;->length()I

    move-result v1

    invoke-virtual {v0, p0, p1, v1, p1}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    return-object v0
.end method

.method private static continueLaunch(Landroid/app/Activity;Ljava/lang/Object;)V
    .locals 5

    .line 25
    const/4 v0, 0x1

    sput-boolean v0, Lcom/chimeragaming/pixelnavigator/ui/WizardryLegacyMods;->continuing:Z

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

    invoke-virtual {v2, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v2, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "pixelnavigator_mod_notices"

    invoke-virtual {p0, p1, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v2, "wizardry_legacy_of_llylgamyn_nes.english_menu_1_1.acknowledged"

    invoke-interface {p1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_1

    :catch_0
    move-exception p1

    :try_start_1
    const-string v0, "Could not launch game"

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/ErrorExplainer;->show(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_0
    sput-boolean v1, Lcom/chimeragaming/pixelnavigator/ui/WizardryLegacyMods;->continuing:Z

    return-void

    :goto_1
    sput-boolean v1, Lcom/chimeragaming/pixelnavigator/ui/WizardryLegacyMods;->continuing:Z

    throw p0
.end method

.method public static isTarget(Ljava/lang/Object;)Z
    .locals 5

    .line 16
    const/4 v0, 0x0

    if-eqz p0, :cond_0

    :try_start_0
    const-string v1, "wizardry_legacy_of_llylgamyn_nes"

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "getId"

    new-array v4, v0, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v0, [Ljava/lang/Object;

    invoke-virtual {v2, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :catch_0
    move-exception p0

    :cond_0
    :goto_0
    return v0
.end method

.method static synthetic lambda$noticeDialog$0(Landroid/app/Activity;Ljava/lang/Object;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 22
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/WizardryLegacyMods;->continueLaunch(Landroid/app/Activity;Ljava/lang/Object;)V

    return-void
.end method

.method public static modList()Ljava/lang/String;
    .locals 1

    .line 17
    const-string v0, "The download includes MrRichard999\'s English menu translation v1.1 for Wizardry III: Legacy of Llylgamyn.\n\nRetroAchievements: not supported for this English translation.\n\nThe companion maps and battle information work with this download. No additional gameplay patches are included."

    return-object v0
.end method

.method static needsNotice(Landroid/app/Activity;Ljava/lang/Object;)Z
    .locals 3

    .line 20
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/WizardryLegacyMods;->isTarget(Ljava/lang/Object;)Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    sget-boolean p1, Lcom/chimeragaming/pixelnavigator/ui/WizardryLegacyMods;->continuing:Z

    if-nez p1, :cond_1

    const-string p1, "pixelnavigator_settings"

    invoke-virtual {p0, p1, v0}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v1, "quick_launch"

    const/4 v2, 0x1

    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "pixelnavigator_mod_notices"

    invoke-virtual {p0, p1, v0}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string p1, "wizardry_legacy_of_llylgamyn_nes.english_menu_1_1.acknowledged"

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-nez p0, :cond_1

    :cond_0
    move v0, v2

    :cond_1
    return v0
.end method

.method static noticeDialog(Landroid/app/Activity;Ljava/lang/Object;)Landroid/app/AlertDialog;
    .locals 5

    .line 22
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "Wizardry III: Legacy of Llylgamyn"

    const/4 v2, -0x1

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/WizardryLegacyMods;->colored(Ljava/lang/String;I)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/WizardryLegacyMods;->modList()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0xe1

    const/16 v3, 0xea

    const/16 v4, 0xd7

    invoke-static {v4, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/WizardryLegacyMods;->colored(Ljava/lang/String;I)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/WizardryLegacyMods$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/WizardryLegacyMods$$ExternalSyntheticLambda0;-><init>(Landroid/app/Activity;Ljava/lang/Object;)V

    const-string p0, "Launch game"

    invoke-virtual {v0, p0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string p1, "Cancel"

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    return-object p0
.end method

.method public static showBeforeLaunch(Landroid/app/Activity;Ljava/lang/Object;)Z
    .locals 1

    .line 21
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/WizardryLegacyMods;->needsNotice(Landroid/app/Activity;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/WizardryLegacyMods;->noticeDialog(Landroid/app/Activity;Ljava/lang/Object;)Landroid/app/AlertDialog;

    move-result-object p0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/PopupTheme;->show(Landroid/app/Dialog;)V

    const/4 p0, 0x1

    return p0
.end method

.method public static showSettings(Landroid/app/Activity;)V
    .locals 4

    .line 23
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string p0, "Game Settings"

    const/4 v1, -0x1

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/WizardryLegacyMods;->colored(Ljava/lang/String;I)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/WizardryLegacyMods;->modList()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xe1

    const/16 v2, 0xea

    const/16 v3, 0xd7

    invoke-static {v3, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/WizardryLegacyMods;->colored(Ljava/lang/String;I)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string v0, "Close"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/PopupTheme;->show(Landroid/app/Dialog;)V

    return-void
.end method
