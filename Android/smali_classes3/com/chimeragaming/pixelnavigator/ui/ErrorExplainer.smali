.class public final Lcom/chimeragaming/pixelnavigator/ui/ErrorExplainer;
.super Ljava/lang/Object;
.source "ErrorExplainer.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static createDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)Landroid/app/AlertDialog;
    .locals 11

    .line 56
    if-eqz p2, :cond_1

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    goto :goto_1

    :cond_1
    :goto_0
    const-string p2, "Unknown error"

    .line 57
    :goto_1
    const-string v0, "\n"

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_2

    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_3

    :cond_3
    :goto_2
    move-object v1, p2

    .line 58
    :goto_3
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    if-nez p1, :cond_4

    const-string p1, ""

    goto :goto_4

    :cond_4
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_4
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/ErrorExplainer;->explain(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 59
    new-instance p2, Landroid/widget/ScrollView;

    invoke-direct {p2, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 60
    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 61
    const/4 v2, 0x0

    invoke-virtual {p2, v2}, Landroid/widget/ScrollView;->setScrollbarFadingEnabled(Z)V

    .line 62
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 63
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 64
    const/16 v4, 0x10

    invoke-static {p0, v4}, Lcom/chimeragaming/pixelnavigator/ui/ErrorExplainer;->dp(Landroid/app/Activity;I)I

    move-result v5

    .line 65
    invoke-virtual {v3, v5, v5, v5, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 67
    const/16 v5, 0x97

    const/16 v6, 0x8f

    const/16 v7, 0xff

    invoke-static {v7, v5, v6}, Landroid/graphics/Color;->rgb(III)I

    move-result v5

    const-string v6, "ERROR"

    const/16 v7, 0x14

    invoke-static {p0, v6, v7, v5}, Lcom/chimeragaming/pixelnavigator/ui/ErrorExplainer;->label(Landroid/app/Activity;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v5

    .line 68
    sget-object v6, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 69
    const/16 v6, 0x11

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 70
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 72
    const/16 v5, 0xf

    const/4 v7, -0x1

    invoke-static {p0, v1, v5, v7}, Lcom/chimeragaming/pixelnavigator/ui/ErrorExplainer;->label(Landroid/app/Activity;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    .line 73
    sget-object v5, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 74
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 75
    const/16 v5, 0xc

    invoke-static {p0, v5}, Lcom/chimeragaming/pixelnavigator/ui/ErrorExplainer;->dp(Landroid/app/Activity;I)I

    move-result v8

    invoke-static {p0, v5}, Lcom/chimeragaming/pixelnavigator/ui/ErrorExplainer;->dp(Landroid/app/Activity;I)I

    move-result v9

    invoke-virtual {v1, v2, v8, v2, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 76
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 78
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 79
    const/16 v8, 0x65

    const/16 v9, 0x7b

    const/16 v10, 0x42

    invoke-static {v10, v8, v9}, Landroid/graphics/Color;->rgb(III)I

    move-result v8

    invoke-virtual {v1, v8}, Landroid/view/View;->setBackgroundColor(I)V

    .line 80
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/ErrorExplainer;->dp(Landroid/app/Activity;I)I

    move-result v0

    invoke-direct {v8, v7, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v1, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 82
    const-string v0, "What does this mean?"

    invoke-static {p0, v0, v6, v7}, Lcom/chimeragaming/pixelnavigator/ui/ErrorExplainer;->label(Landroid/app/Activity;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    .line 83
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 84
    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 85
    invoke-static {p0, v4}, Lcom/chimeragaming/pixelnavigator/ui/ErrorExplainer;->dp(Landroid/app/Activity;I)I

    move-result v1

    invoke-static {p0, v5}, Lcom/chimeragaming/pixelnavigator/ui/ErrorExplainer;->dp(Landroid/app/Activity;I)I

    move-result v5

    invoke-virtual {v0, v2, v1, v2, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 86
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 88
    const/16 v0, 0xe1

    const/16 v1, 0xea

    const/16 v5, 0xd7

    invoke-static {v5, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-static {p0, p1, v4, v0}, Lcom/chimeragaming/pixelnavigator/ui/ErrorExplainer;->label(Landroid/app/Activity;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p1

    .line 89
    const/16 v0, 0x8

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/ErrorExplainer;->dp(Landroid/app/Activity;I)I

    move-result v0

    invoke-virtual {p1, v2, v2, v2, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 90
    invoke-virtual {v3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 91
    invoke-virtual {p2, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 93
    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 94
    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 95
    const-string p1, "CLOSE"

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 96
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    .line 93
    return-object p0
.end method

.method private static diagnosticCategory(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 38
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 39
    const-string v0, "cancelled"

    const-string v1, "canceled"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/ErrorExplainer;->has(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 40
    :cond_0
    const-string v0, "signatures do not match"

    const-string v1, "install_failed_update_incompatible"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/ErrorExplainer;->has(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p0, "App signature mismatch"

    return-object p0

    .line 41
    :cond_1
    const-string v0, "storage full"

    const-string v1, "insufficient storage"

    const-string v2, "no space"

    const-string v3, "enospc"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/ErrorExplainer;->has(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string p0, "Storage full"

    return-object p0

    .line 42
    :cond_2
    const-string v0, "hash mismatch"

    const-string v1, "size mismatch"

    const-string v2, "sha256"

    const-string v3, "checksum"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/ErrorExplainer;->has(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string p0, "Download integrity check failed"

    return-object p0

    .line 43
    :cond_3
    const-string v0, "unknownhost"

    const-string v1, "unable to resolve host"

    const-string v2, "android_getaddrinfo"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/ErrorExplainer;->has(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string p0, "Server address lookup failed"

    return-object p0

    .line 44
    :cond_4
    const-string v0, "failed to connect"

    const-string v1, "connection refused"

    const-string v2, "timed out"

    const-string v3, "timeout"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/ErrorExplainer;->has(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    const-string p0, "Connection failed"

    return-object p0

    .line 45
    :cond_5
    const-string v0, "permission denied"

    const-string v1, "securityexception"

    const-string v2, "http 401"

    const-string v3, "http 403"

    const-string v4, "access denied"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/ErrorExplainer;->has(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    const-string p0, "Access denied"

    return-object p0

    .line 46
    :cond_6
    const-string v0, "file not found"

    const-string v1, "not found on server"

    const-string v2, "http 404"

    const-string v3, "http 410"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/ErrorExplainer;->has(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    const-string p0, "File unavailable"

    return-object p0

    .line 47
    :cond_7
    const-string v0, "http 429"

    const-string v1, "rate limit"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/ErrorExplainer;->has(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8

    const-string p0, "Server rate limit"

    return-object p0

    .line 48
    :cond_8
    const-string v0, "http 5"

    const-string v1, "server error"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/ErrorExplainer;->has(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_9

    const-string p0, "Server error"

    return-object p0

    .line 49
    :cond_9
    const-string v0, "rom import"

    const-string v1, "rom file"

    const-string v2, "rom not found"

    const-string v3, "missing rom"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/ErrorExplainer;->has(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a

    const-string p0, "Game file unavailable"

    return-object p0

    .line 50
    :cond_a
    const-string v0, "profile"

    const-string v1, "configuration"

    const-string v2, "retroarch"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/ErrorExplainer;->has(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    const-string p0, "RetroArch setup or launch failed"

    return-object p0

    .line 51
    :cond_b
    const-string v0, "archive"

    const-string v1, "corrupt"

    const-string v2, "zip"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/ErrorExplainer;->has(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_c

    const-string p0, "Package could not be opened"

    return-object p0

    .line 52
    :cond_c
    const-string p0, "Operation failed"

    return-object p0
.end method

.method private static dp(Landroid/app/Activity;I)I
    .locals 0

    .line 154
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

.method public static explain(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 100
    if-nez p0, :cond_0

    const-string p0, ""

    goto :goto_0

    :cond_0
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 101
    :goto_0
    const-string v0, "retroarch"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "signatures do not match"

    const-string v2, "conflicts with an existing package"

    const-string v3, "install_failed_update_incompatible"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/ErrorExplainer;->has(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 102
    const-string p0, "Android blocked the RetroArch update because the installed app and the downloaded APK do not match. Keep your saves and settings. Check the selected installation and use the supported Nightly build."

    return-object p0

    .line 103
    :cond_1
    const-string v1, "pixelnavigator.cfg"

    const-string v2, "configuration authorization was cancelled"

    const-string v3, "retroarch setup needs a folder"

    const-string v4, "choose retroarch"

    const-string v5, "retroarch folder"

    filled-new-array {v3, v4, v5, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/ErrorExplainer;->has(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 104
    const-string p0, "1. In the folder picker, open the top-left menu and choose RetroArch.\n\n2. Tap USE THIS FOLDER, then Allow. Do not choose ROMs or Downloads. PixelNavigator creates pixelnavigator.cfg automatically.\n\nIf more than one RetroArch entry is shown, use CHANGE in setup to choose the intended Nightly installation and grant access to its folder. Existing folder permissions are retained."

    return-object p0

    .line 107
    :cond_2
    const-string v1, "unable to resolve host"

    const-string v2, "no address associated with hostname"

    const-string v3, "android_getaddrinfo"

    const-string v4, "unknownhost"

    filled-new-array {v3, v4, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/ErrorExplainer;->has(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 108
    const-string p0, "The device cannot look up the server\'s address. This usually means Wi-Fi is disconnected or connected without internet. Check the connection, then retry. The request never reached the server."

    return-object p0

    .line 109
    :cond_3
    const-string v1, "no internet"

    const-string v2, "not connected to the internet"

    const-string v3, "network is unreachable"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/ErrorExplainer;->has(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 110
    const-string p0, "The device has no working internet connection. Reconnect Wi-Fi and try again."

    return-object p0

    .line 111
    :cond_4
    const-string v1, "connection refused"

    const-string v2, "connection reset"

    const-string v3, "timed out"

    const-string v4, "timeout"

    const-string v5, "failed to connect"

    filled-new-array {v3, v4, v5, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/ErrorExplainer;->has(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 112
    const-string p0, "The connection to the server did not complete. Check the device\'s internet connection and retry. If other sites work, the server may be temporarily unavailable."

    return-object p0

    .line 113
    :cond_5
    const-string v1, "file not found"

    const-string v2, "not found on server"

    const-string v3, "http 404"

    const-string v4, "http 410"

    filled-new-array {v3, v4, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/ErrorExplainer;->has(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 114
    const-string p0, "The requested file is missing at its download address. The map link or published file may need updating."

    return-object p0

    .line 115
    :cond_6
    const-string v1, "permission denied"

    const-string v2, "securityexception"

    const-string v3, "http 403"

    const-string v4, "http 401"

    const-string v5, "access denied"

    filled-new-array {v3, v4, v5, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/ErrorExplainer;->has(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 116
    const-string p0, "Access was denied. Check the app\'s file permission or the server\'s access settings, depending on what you were trying to open."

    return-object p0

    .line 117
    :cond_7
    const-string v1, "http 429"

    const-string v2, "rate limit"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/ErrorExplainer;->has(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 118
    const-string p0, "The server is temporarily limiting requests. Wait a little, then retry."

    return-object p0

    .line 119
    :cond_8
    const-string v1, "hosted pack mismatch"

    const-string v2, "size mismatch"

    const-string v3, "sha256"

    const-string v4, "checksum"

    const-string v5, "hash mismatch"

    filled-new-array {v3, v4, v5, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/ErrorExplainer;->has(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_9

    .line 120
    const-string p0, "The downloaded file does not match the version the app expects. Retry the download. If it repeats, the published map package or app registry needs updating."

    return-object p0

    .line 121
    :cond_9
    const-string v1, "archive"

    const-string v2, "corrupt"

    const-string v3, "zip"

    const-string v4, "unzip"

    filled-new-array {v3, v4, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/ErrorExplainer;->has(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_a

    .line 122
    const-string p0, "The downloaded package could not be opened. It may be incomplete or damaged. Retry the download."

    return-object p0

    .line 123
    :cond_a
    const-string v1, "storage full"

    const-string v2, "insufficient storage"

    const-string v3, "no space"

    const-string v4, "enospc"

    filled-new-array {v3, v4, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/ErrorExplainer;->has(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 124
    const-string p0, "The device may be out of storage. Free some space and retry."

    return-object p0

    .line 125
    :cond_b
    const-string v1, "rom import"

    const-string v2, "rom file"

    const-string v3, "rom not found"

    const-string v4, "missing rom"

    filled-new-array {v3, v4, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/ErrorExplainer;->has(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_c

    .line 126
    const-string p0, "The app could not find or read the selected game file. Check the ROM location and select the file again."

    return-object p0

    .line 127
    :cond_c
    const-string v1, "profile"

    const-string v2, "configuration"

    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/ErrorExplainer;->has(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 128
    const-string p0, "The app could not complete the emulator setup or launch. Check the selected RetroArch folder or profile, then retry."

    return-object p0

    .line 129
    :cond_d
    const-string v0, "http 5"

    const-string v1, "server error"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/ErrorExplainer;->has(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_e

    .line 130
    const-string p0, "The server reported a problem. Try again later."

    return-object p0

    .line 131
    :cond_e
    const-string p0, "The error text does not identify one clear cause. Try the action again. If it keeps happening, keep the exact error text so the problem can be traced."

    return-object p0
.end method

.method private static varargs has(Ljava/lang/String;[Ljava/lang/String;)Z
    .locals 4

    .line 141
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, p1, v2

    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 142
    :cond_1
    return v1
.end method

.method private static label(Landroid/app/Activity;Ljava/lang/String;II)Landroid/widget/TextView;
    .locals 1

    .line 146
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 147
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 148
    int-to-float p0, p2

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 149
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 150
    return-object v0
.end method

.method public static show(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 1

    .line 19
    const/4 v0, 0x0

    invoke-static {p0, v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/ErrorExplainer;->show(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    .line 20
    return-void
.end method

.method public static show(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    .line 23
    if-eqz p0, :cond_5

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_5

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_2

    .line 24
    :cond_0
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->isLive()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 25
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ""

    if-nez p1, :cond_1

    move-object v2, v1

    goto :goto_0

    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_0
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 26
    if-nez p2, :cond_2

    goto :goto_1

    :cond_2
    move-object v1, p2

    :goto_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 25
    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/ErrorExplainer;->diagnosticCategory(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 27
    if-eqz v0, :cond_3

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "App error dialog: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->major(Ljava/lang/String;)V

    .line 29
    :cond_3
    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/ErrorExplainer;->createDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)Landroid/app/AlertDialog;

    move-result-object p1

    .line 30
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/PopupTheme;->show(Landroid/app/Dialog;)V

    .line 31
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p2

    if-eqz p2, :cond_4

    .line 32
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/View;->getWidth()I

    move-result p2

    .line 33
    if-lez p2, :cond_4

    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x208

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/ErrorExplainer;->dp(Landroid/app/Activity;I)I

    move-result p0

    int-to-float p2, p2

    const v0, 0x3f5c28f6    # 0.86f

    mul-float/2addr p2, v0

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-static {p0, p2}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 p2, -0x2

    invoke-virtual {p1, p0, p2}, Landroid/view/Window;->setLayout(II)V

    .line 35
    :cond_4
    return-void

    .line 23
    :cond_5
    :goto_2
    return-void
.end method

.method public static withMeaning(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 136
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_1
    :goto_0
    const-string p0, "Unknown error"

    .line 137
    :goto_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n\nWhat does this mean?\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/ErrorExplainer;->explain(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
