.class public final Lcom/chimeragaming/pixelnavigator/ui/RetroArchConfigAccess;
.super Ljava/lang/Object;
.source "RetroArchConfigAccess.java"


# static fields
.field private static final ACCESS:I = 0x3

.field private static final FILE_NAME:Ljava/lang/String; = "pixelnavigator.cfg"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static accessSummary(I)Ljava/lang/String;
    .locals 1

    .line 168
    and-int/lit8 v0, p0, 0x4

    if-eqz v0, :cond_0

    const-string p0, "read_write"

    return-object p0

    .line 169
    :cond_0
    packed-switch p0, :pswitch_data_0

    .line 173
    const-string p0, "none"

    return-object p0

    .line 172
    :pswitch_0
    const-string p0, "separate_read_write"

    return-object p0

    .line 171
    :pswitch_1
    const-string p0, "write_only"

    return-object p0

    .line 170
    :pswitch_2
    const-string p0, "read_only"

    return-object p0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static automatic(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 4

    .line 82
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/ContentResolver;->getPersistedUriPermissions()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/UriPermission;

    .line 83
    invoke-virtual {v1}, Landroid/content/UriPermission;->isReadPermission()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Landroid/content/UriPermission;->isWritePermission()Z

    move-result v2

    if-nez v2, :cond_1

    goto :goto_0

    .line 84
    :cond_1
    invoke-virtual {v1}, Landroid/content/UriPermission;->getUri()Landroid/net/Uri;

    move-result-object v1

    .line 86
    :try_start_0
    invoke-static {p0, v1, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->validateProvider(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;)V

    .line 87
    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchConfigAccess;->isFolderSelection(Landroid/net/Uri;)Z

    move-result v2

    .line 88
    if-eqz v2, :cond_2

    .line 89
    invoke-static {v1, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchConfigAccess;->validateFolder(Landroid/net/Uri;Ljava/lang/String;)V

    .line 90
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    invoke-static {v3, v1, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchConfigAccess;->prepareFolder(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    goto :goto_1

    .line 92
    :cond_2
    invoke-static {v1, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchConfigAccess;->isManagedFile(Landroid/net/Uri;Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_3

    goto :goto_0

    .line 94
    :cond_3
    :goto_1
    invoke-static {p0, v1, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchConfigAccess;->write(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    instance-of v3, v3, Ljava/lang/String;

    if-eqz v3, :cond_4

    .line 95
    const/4 v3, 0x1

    invoke-static {v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchConfigAccess;->logProvider(Landroid/net/Uri;ZZ)V

    .line 96
    const-string v1, "setup folder=persisted_read_write_grant_used"

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 97
    return v3

    .line 101
    :cond_4
    goto :goto_2

    .line 99
    :catch_0
    move-exception v1

    .line 100
    const-string v2, "RetroArchConfigAccess"

    const-string v3, "Saved configuration access unavailable"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 102
    :goto_2
    goto :goto_0

    .line 103
    :cond_5
    const-string p0, "setup folder=no_usable_saved_grant"

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V

    .line 104
    const/4 p0, 0x0

    return p0
.end method

.method private static coversSavedDocument(Landroid/net/Uri;Landroid/net/Uri;)Z
    .locals 2

    .line 163
    invoke-virtual {p0}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p1}, Landroid/provider/DocumentsContract;->isTreeUri(Landroid/net/Uri;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 164
    invoke-static {p0}, Landroid/provider/DocumentsContract;->getTreeDocumentId(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1}, Landroid/provider/DocumentsContract;->getTreeDocumentId(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 163
    :goto_0
    return p0
.end method

.method static debugGrantSummary(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Landroid/content/UriPermission;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 137
    if-nez p3, :cond_0

    const-string p0, " persisted_grant=unknown saved_config_grant=unknown"

    return-object p0

    .line 138
    :cond_0
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p2, 0x0

    goto :goto_0

    :cond_1
    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    .line 139
    :goto_0
    nop

    .line 140
    nop

    .line 141
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    :goto_1
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_b

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/UriPermission;

    .line 142
    invoke-virtual {v3}, Landroid/content/UriPermission;->getUri()Landroid/net/Uri;

    move-result-object v4

    .line 144
    :try_start_0
    invoke-static {p0, v4, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->isAllowedProvider(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_2

    goto :goto_1

    .line 145
    :cond_2
    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchConfigAccess;->isFolderSelection(Landroid/net/Uri;)Z

    move-result v5

    .line 146
    if-eqz v5, :cond_3

    invoke-static {v4, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchConfigAccess;->isTargetFolder(Landroid/net/Uri;Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_3

    goto :goto_1

    .line 147
    :cond_3
    const/4 v6, 0x1

    if-eqz p2, :cond_5

    invoke-virtual {v4, p2}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_4

    if-eqz v5, :cond_5

    .line 148
    invoke-static {v4, p2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchConfigAccess;->coversSavedDocument(Landroid/net/Uri;Landroid/net/Uri;)Z

    move-result v7

    if-eqz v7, :cond_5

    :cond_4
    move v7, v6

    goto :goto_2

    :cond_5
    move v7, v0

    .line 149
    :goto_2
    if-nez v5, :cond_6

    if-nez v7, :cond_6

    invoke-static {v4, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchConfigAccess;->isManagedFile(Landroid/net/Uri;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_6

    goto :goto_1

    .line 150
    :cond_6
    invoke-virtual {v3}, Landroid/content/UriPermission;->isReadPermission()Z

    move-result v4

    if-eqz v4, :cond_7

    goto :goto_3

    :cond_7
    move v6, v0

    :goto_3
    invoke-virtual {v3}, Landroid/content/UriPermission;->isWritePermission()Z

    move-result v3
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v3, :cond_8

    const/4 v3, 0x2

    goto :goto_4

    :cond_8
    move v3, v0

    :goto_4
    or-int/2addr v3, v6

    .line 151
    const/4 v4, 0x3

    if-ne v3, v4, :cond_9

    const/4 v3, 0x4

    .line 152
    :cond_9
    or-int/2addr v1, v3

    .line 153
    if-eqz v7, :cond_a

    or-int/2addr v2, v3

    .line 156
    :cond_a
    goto :goto_5

    .line 154
    :catch_0
    move-exception v3

    .line 157
    :goto_5
    goto :goto_1

    .line 158
    :cond_b
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, " persisted_grant="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchConfigAccess;->accessSummary(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " saved_config_grant="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 159
    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchConfigAccess;->accessSummary(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 158
    return-object p0
.end method

.method public static explainFolderSelection(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 3

    .line 27
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 28
    const-string v1, "Choose RetroArch\'s folder"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 29
    const-string v1, "Before opening RetroArch, PixelNavigator needs folder access to create its profile. Android may reopen your last location, such as ROMs. Tap the menu at the top left, choose RetroArch, then tap USE THIS FOLDER and Allow. Do not choose your ROMs folder. After saving the profile, PixelNavigator will prompt you to open RetroArch for verification."

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchConfigAccess$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchConfigAccess$$ExternalSyntheticLambda0;-><init>()V

    .line 30
    const-string v2, "CANCEL"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchConfigAccess$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchConfigAccess$$ExternalSyntheticLambda1;-><init>(Landroid/app/Activity;Ljava/lang/String;)V

    .line 34
    const-string p0, "OPEN FOLDER PICKER"

    invoke-virtual {v0, p0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 38
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object p0

    .line 27
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/PopupTheme;->apply(Landroid/app/Dialog;)V

    .line 39
    return-void
.end method

.method private static inside(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 7

    .line 209
    const-string v0, "/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_2

    aget-object v5, v1, v4

    .line 210
    const-string v6, ".."

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1

    const-string v6, "."

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    goto :goto_1

    .line 209
    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 210
    :cond_1
    :goto_1
    return v3

    .line 212
    :cond_2
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_4

    :cond_3
    const/4 v3, 0x1

    :cond_4
    return v3
.end method

.method private static isFolderSelection(Landroid/net/Uri;)Z
    .locals 1

    .line 184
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

.method private static isManagedFile(Landroid/net/Uri;Ljava/lang/String;)Z
    .locals 1

    .line 178
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ".documents"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 179
    :cond_0
    invoke-static {p0}, Landroid/provider/DocumentsContract;->getDocumentId(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p0

    .line 180
    const/16 p1, 0x2f

    invoke-virtual {p0, p1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    const-string p1, "pixelnavigator"

    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static isTargetFolder(Landroid/net/Uri;Ljava/lang/String;)Z
    .locals 6

    .line 195
    invoke-static {p0}, Landroid/provider/DocumentsContract;->getTreeDocumentId(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v0

    .line 196
    invoke-virtual {p0}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object p0

    .line 197
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".documents"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "/data/user/0/"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 198
    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchConfigAccess;->inside(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "/data/data/"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 199
    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchConfigAccess;->inside(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "/storage/emulated/0/Android/data/"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 200
    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchConfigAccess;->inside(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    move v1, v3

    goto :goto_0

    :cond_1
    move v1, v2

    .line 201
    :goto_0
    const/16 v4, 0x3a

    invoke-virtual {v0, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    .line 202
    const-string v5, "com.android.externalstorage.documents"

    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    if-lez v4, :cond_2

    add-int/2addr v4, v3

    .line 204
    invoke-virtual {v0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Android/data/"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchConfigAccess;->inside(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_2

    move p0, v3

    goto :goto_1

    :cond_2
    move p0, v2

    .line 205
    :goto_1
    if-nez v1, :cond_3

    if-eqz p0, :cond_4

    :cond_3
    move v2, v3

    :cond_4
    return v2
.end method

.method static synthetic lambda$explainFolderSelection$0(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 31
    const-string p0, "Declined to open the RetroArch folder picker"

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->action(Ljava/lang/String;)V

    .line 32
    const-string p0, "setup folder=picker_declined"

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V

    .line 33
    return-void
.end method

.method static synthetic lambda$explainFolderSelection$1(Landroid/app/Activity;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 35
    const-string p2, "Opened the RetroArch folder picker"

    invoke-static {p2}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->action(Ljava/lang/String;)V

    .line 36
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchConfigAccess;->openFolderPicker(Landroid/app/Activity;Ljava/lang/String;)V

    .line 37
    return-void
.end method

.method static launchFolderPicker(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 61
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "retroArchConfigCreator"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 62
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 63
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 64
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT_TREE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 65
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "/data/user/0/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 66
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, ".documents"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v1}, Landroid/provider/DocumentsContract;->buildTreeDocumentUri(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 67
    const-string v2, "android.provider.extra.INITIAL_URI"

    invoke-static {p1, v1}, Landroid/provider/DocumentsContract;->buildDocumentUriUsingTree(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {v0, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 68
    const/16 p1, 0xc3

    invoke-virtual {v0, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 69
    const-string p1, "androidx.activity.result.ActivityResultLauncher"

    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    const-class v1, Ljava/lang/Object;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    .line 70
    const-string v2, "launch"

    invoke-virtual {p1, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 71
    return-void
.end method

.method private static logProvider(Landroid/net/Uri;ZZ)V
    .locals 2

    .line 74
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->isLive()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 75
    :cond_0
    const-string v0, "com.android.externalstorage.documents"

    invoke-virtual {p0}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const-string p0, "external_storage"

    goto :goto_0

    :cond_1
    const-string p0, "retroarch"

    .line 76
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setup folder="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-eqz p2, :cond_2

    const-string p2, "reused"

    goto :goto_1

    :cond_2
    const-string p2, "selected"

    :goto_1
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " provider="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, " document="

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 77
    if-eqz p1, :cond_3

    const-string p1, "folder"

    goto :goto_2

    :cond_3
    const-string p1, "file"

    :goto_2
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 76
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V

    .line 78
    return-void
.end method

.method private static openFolderPicker(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 3

    .line 43
    const-string v0, "pendingRetroArchConfigPackage"

    const/4 v1, 0x1

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 44
    invoke-virtual {v2, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 45
    invoke-virtual {v2, p0, p1}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 46
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchConfigAccess;->launchFolderPicker(Landroid/app/Activity;Ljava/lang/String;)V

    .line 47
    const-string p1, "setup folder=picker_opened"

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 57
    goto :goto_1

    .line 48
    :catch_0
    move-exception p1

    .line 49
    const-string v2, "RetroArch folder picker could not open"

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->major(Ljava/lang/String;)V

    .line 50
    const-string v2, "setup folder=picker_failed"

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V

    .line 52
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 53
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 54
    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    .line 55
    :catch_1
    move-exception v0

    :goto_0
    nop

    .line 56
    const-string v0, "RetroArch folder unavailable"

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/ErrorExplainer;->show(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    .line 58
    :goto_1
    return-void
.end method

.method static prepareFolder(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 217
    move-object/from16 v0, p1

    const-string v1, "vnd.android.document/directory"

    invoke-static/range {p1 .. p2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchConfigAccess;->validateFolder(Landroid/net/Uri;Ljava/lang/String;)V

    .line 218
    invoke-static/range {p1 .. p1}, Landroid/provider/DocumentsContract;->getTreeDocumentId(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v2

    .line 219
    invoke-static {v0, v2}, Landroid/provider/DocumentsContract;->buildDocumentUriUsingTree(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v9

    .line 220
    const-string v10, "mime_type"

    filled-new-array {v10}, [Ljava/lang/String;

    move-result-object v5

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v6, 0x0

    move-object/from16 v3, p0

    move-object v4, v9

    invoke-virtual/range {v3 .. v8}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3

    .line 222
    if-eqz v3, :cond_c

    :try_start_0
    invoke-interface {v3}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v4

    if-eqz v4, :cond_c

    .line 223
    const/4 v4, 0x0

    invoke-interface {v3, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    if-eqz v5, :cond_c

    .line 226
    if-eqz v3, :cond_0

    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    .line 227
    :cond_0
    invoke-static {v0, v2}, Landroid/provider/DocumentsContract;->buildChildDocumentsUriUsingTree(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v12

    .line 228
    const-string v2, "document_id"

    const-string v3, "_display_name"

    filled-new-array {v2, v3, v10}, [Ljava/lang/String;

    move-result-object v13

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/4 v14, 0x0

    move-object/from16 v11, p0

    invoke-virtual/range {v11 .. v16}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    .line 230
    if-eqz v2, :cond_a

    .line 231
    :goto_0
    :try_start_1
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    const-string v6, "pixelnavigator.cfg"

    if-eqz v5, :cond_4

    .line 232
    const/4 v5, 0x1

    :try_start_2
    invoke-interface {v2, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    goto :goto_0

    .line 233
    :cond_1
    const/4 v3, 0x2

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 236
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/provider/DocumentsContract;->buildDocumentUriUsingTree(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 238
    if-eqz v2, :cond_2

    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 236
    :cond_2
    return-object v0

    .line 234
    :cond_3
    :try_start_3
    new-instance v0, Ljava/io/IOException;

    const-string v1, "pixelnavigator.cfg is a folder instead of a configuration file"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 238
    :cond_4
    if-eqz v2, :cond_5

    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 239
    :cond_5
    const-string v1, "application/octet-stream"

    move-object/from16 v2, p0

    invoke-static {v2, v9, v1, v6}, Landroid/provider/DocumentsContract;->createDocument(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 241
    if-eqz v1, :cond_9

    .line 242
    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v12

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/4 v13, 0x0

    move-object/from16 v10, p0

    move-object v11, v1

    invoke-virtual/range {v10 .. v15}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    .line 244
    if-eqz v2, :cond_7

    :try_start_4
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-interface {v2, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-eqz v3, :cond_7

    .line 247
    if-eqz v2, :cond_6

    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 248
    :cond_6
    invoke-static {v1}, Landroid/provider/DocumentsContract;->getDocumentId(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/provider/DocumentsContract;->buildDocumentUriUsingTree(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    return-object v0

    .line 245
    :cond_7
    :try_start_5
    new-instance v0, Ljava/io/IOException;

    const-string v1, "RetroArch could not create pixelnavigator.cfg with the required filename"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 242
    :catchall_0
    move-exception v0

    move-object v1, v0

    if-eqz v2, :cond_8

    :try_start_6
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    move-object v2, v0

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_8
    :goto_1
    throw v1

    .line 241
    :cond_9
    new-instance v0, Ljava/io/IOException;

    const-string v1, "RetroArch did not allow the configuration file to be created"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 228
    :catchall_2
    move-exception v0

    move-object v1, v0

    goto :goto_2

    .line 230
    :cond_a
    :try_start_7
    new-instance v0, Ljava/io/IOException;

    const-string v1, "RetroArch did not allow its folder to be read"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 228
    :goto_2
    if-eqz v2, :cond_b

    :try_start_8
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception v0

    move-object v2, v0

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_b
    :goto_3
    throw v1

    .line 224
    :cond_c
    :try_start_9
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Choose a writable RetroArch folder"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    .line 220
    :catchall_4
    move-exception v0

    move-object v1, v0

    if-eqz v3, :cond_d

    :try_start_a
    invoke-interface {v3}, Landroid/database/Cursor;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    goto :goto_4

    :catchall_5
    move-exception v0

    move-object v2, v0

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_d
    :goto_4
    throw v1
.end method

.method static validateFolder(Landroid/net/Uri;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 188
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchConfigAccess;->isTargetFolder(Landroid/net/Uri;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 192
    return-void

    .line 189
    :cond_0
    const-string p0, "setup folder=outside_selected_retroarch"

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V

    .line 190
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Choose the RetroArch folder from RetroArch on the left side of the picker"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static write(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;)Ljava/lang/Object;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 253
    const-string v0, "com.chimeragaming.pixelnavigator.emulation.RetroArchManagedConfig"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 254
    const-class v1, Landroid/content/Context;

    const-class v2, Landroid/net/Uri;

    sget-object v3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const-class v4, Ljava/lang/String;

    filled-new-array {v1, v2, v3, v4}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "authorizeAndWrite-BWLJW6A"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 255
    const-string v2, "INSTANCE"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 256
    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    filled-new-array {p0, p1, v2, p2}, [Ljava/lang/Object;

    move-result-object p0

    .line 255
    invoke-virtual {v1, v0, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 254
    return-object p0
.end method

.method public static writeSelection(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;)Ljava/lang/Object;
    .locals 3

    .line 109
    :try_start_0
    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->validateProvider(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;)V

    .line 110
    nop

    .line 111
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchConfigAccess;->isFolderSelection(Landroid/net/Uri;)Z

    move-result v0

    .line 112
    if-eqz v0, :cond_0

    .line 113
    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchConfigAccess;->validateFolder(Landroid/net/Uri;Ljava/lang/String;)V

    .line 114
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const/4 v2, 0x3

    invoke-virtual {v1, p1, v2}, Landroid/content/ContentResolver;->takePersistableUriPermission(Landroid/net/Uri;I)V

    .line 115
    const-string v1, "setup folder=read_write_grant_saved"

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V

    .line 116
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-static {v1, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchConfigAccess;->prepareFolder(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    goto :goto_0

    .line 112
    :cond_0
    move-object v1, p1

    .line 118
    :goto_0
    const/4 v2, 0x0

    invoke-static {p1, v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchConfigAccess;->logProvider(Landroid/net/Uri;ZZ)V

    .line 119
    invoke-static {p0, v1, p2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchConfigAccess;->write(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 120
    instance-of p1, p0, Ljava/lang/String;

    if-eqz p1, :cond_1

    const-string p1, "setup folder=profile_write_succeeded"

    goto :goto_1

    :cond_1
    const-string p1, "setup folder=profile_write_failed"

    :goto_1
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 121
    return-object p0

    .line 122
    :catch_0
    move-exception p0

    .line 123
    instance-of p1, p0, Ljava/lang/reflect/InvocationTargetException;

    if-eqz p1, :cond_2

    .line 124
    check-cast p0, Ljava/lang/reflect/InvocationTargetException;

    invoke-virtual {p0}, Ljava/lang/reflect/InvocationTargetException;->getTargetException()Ljava/lang/Throwable;

    move-result-object p0

    goto :goto_2

    :cond_2
    nop

    .line 125
    :goto_2
    instance-of p1, p0, Ljava/lang/SecurityException;

    if-eqz p1, :cond_3

    const-string p1, "setup folder=selection_permission_denied"

    goto :goto_3

    .line 126
    :cond_3
    const-string p1, "setup folder=selection_failed"

    .line 125
    :goto_3
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V

    .line 128
    :try_start_1
    const-string p1, "kotlin.ResultKt"

    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    const-string p2, "createFailure"

    const-class v0, Ljava/lang/Throwable;

    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p2

    .line 129
    const/4 v0, 0x0

    invoke-virtual {p1, v0, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_1
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_1 .. :try_end_1} :catch_1

    .line 128
    return-object p0

    .line 130
    :catch_1
    move-exception p1

    .line 131
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "RetroArch configuration could not be saved"

    invoke-direct {p1, p2, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1
.end method
