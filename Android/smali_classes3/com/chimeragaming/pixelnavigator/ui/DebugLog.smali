.class public final Lcom/chimeragaming/pixelnavigator/ui/DebugLog;
.super Ljava/lang/Object;
.source "DebugLog.java"


# static fields
.field private static final DISK:Ljava/util/concurrent/Executor;

.field private static final FILE_LOCK:Ljava/lang/Object;

.field private static final FORMAT:I = 0x2

.field private static final MAX_ENTRY:I = 0xaf0

.field private static final MAX_SECTION_BYTES:I = 0x27100

.field private static final TAG:Ljava/lang/String; = "PixelNavigatorDebugLog"

.field private static file:Landroid/util/AtomicFile;

.field private static volatile latest:Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;

.field private static writeQueued:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 34
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->DISK:Ljava/util/concurrent/Executor;

    .line 35
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->FILE_LOCK:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 0

    .line 29
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->lifecycle(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method public static action(Ljava/lang/String;)V
    .locals 1

    .line 197
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->add(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static add(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    .line 275
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->isLive()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 276
    :cond_0
    const-class v0, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;

    monitor-enter v0

    .line 277
    :try_start_0
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->isLive()Z

    move-result v1

    if-eqz v1, :cond_1

    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->latest:Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->cap(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->cap(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, v2, v3, p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;->record(JLjava/lang/String;Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;

    move-result-object p0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->update(Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;)V

    .line 278
    :cond_1
    monitor-exit v0

    .line 279
    return-void

    .line 278
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private static cap(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 282
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0xaf0

    if-gt v0, v1, :cond_0

    goto :goto_0

    .line 283
    :cond_0
    const/16 v0, 0xaef

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isHighSurrogate(C)Z

    move-result v2

    if-eqz v2, :cond_1

    move v1, v0

    .line 284
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " [truncated]"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 282
    :cond_2
    :goto_0
    return-object p0
.end method

.method private static deviceInfo(Landroid/app/Activity;)Ljava/lang/String;
    .locals 7

    .line 157
    const-string v0, ")"

    .line 159
    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v2

    .line 160
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1c

    if-lt v3, v4, :cond_0

    invoke-virtual {v2}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide v3

    goto :goto_0

    :cond_0
    iget v3, v2, Landroid/content/pm/PackageInfo;->versionCode:I

    int-to-long v3, v3

    .line 161
    :goto_0
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, v2, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->deviceLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " (build "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 164
    goto :goto_1

    .line 162
    :catch_0
    move-exception v2

    .line 163
    const-string v2, "PixelNavigatorDebugLog"

    const-string v3, "Could not read app version for the debug log"

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const-string v2, "unavailable"

    .line 165
    :goto_1
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "PixelNavigator "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 166
    const-string v3, "\nAndroid "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->deviceLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 167
    const-string v3, " (SDK "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 168
    const-string v2, "\nDevice "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->deviceLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v2, 0x20

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v3, Landroid/os/Build;->MODEL:Ljava/lang/String;

    .line 169
    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->deviceLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 170
    const-string v3, "\nABI "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v3, Landroid/os/Build;->SUPPORTED_ABIS:[Ljava/lang/String;

    array-length v3, v3

    if-nez v3, :cond_1

    const-string v3, "unknown"

    goto :goto_2

    :cond_1
    sget-object v3, Landroid/os/Build;->SUPPORTED_ABIS:[Ljava/lang/String;

    aget-object v3, v3, v1

    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->deviceLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :goto_2
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 171
    const-string v3, "\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->displaySummary(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 172
    const-class v3, Landroid/hardware/display/DisplayManager;

    invoke-virtual {p0, v3}, Landroid/app/Activity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/display/DisplayManager;

    .line 173
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Landroid/hardware/display/DisplayManager;->getDisplays()[Landroid/view/Display;

    move-result-object p0

    array-length v3, p0

    :goto_3
    if-ge v1, v3, :cond_2

    aget-object v4, p0, v1

    .line 174
    new-instance v5, Landroid/graphics/Point;

    invoke-direct {v5}, Landroid/graphics/Point;-><init>()V

    .line 175
    invoke-virtual {v4, v5}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    .line 176
    const-string v6, "\nDisplay "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v4}, Landroid/view/Display;->getDisplayId()I

    move-result v4

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v6, v5, Landroid/graphics/Point;->x:I

    .line 177
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v6, 0x78

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, v5, Landroid/graphics/Point;->y:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 173
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 179
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static deviceLabel(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 190
    if-nez p0, :cond_0

    const-string p0, "unknown"

    return-object p0

    .line 191
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x48

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    const-string v0, "[^A-Za-z0-9._ +()-]"

    const-string v1, "_"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static displaySummary(Landroid/app/Activity;)Ljava/lang/String;
    .locals 3

    .line 183
    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    .line 184
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    .line 185
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Display "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Landroid/view/Display;->getDisplayId()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", window "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/util/DisplayMetrics;->widthPixels:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", density "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget p0, p0, Landroid/util/DisplayMetrics;->densityDpi:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " dpi"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static declared-synchronized end(Landroid/app/Activity;)V
    .locals 3

    const-class v0, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;

    monitor-enter v0

    .line 142
    :try_start_0
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->isLive()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    monitor-exit v0

    return-void

    .line 143
    :cond_0
    :try_start_1
    const-string v1, "End"

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->snapshot(Landroid/app/Activity;Ljava/lang/String;)V

    .line 144
    sget-object p0, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->latest:Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {p0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;->end(J)Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;

    move-result-object p0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->update(Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 145
    monitor-exit v0

    return-void

    .line 141
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static errorType(Ljava/lang/Throwable;)Ljava/lang/String;
    .locals 1

    .line 223
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    .line 225
    nop

    .line 224
    const-string v0, "java."

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "android."

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 225
    const-string v0, "com.chimeragaming.pixelnavigator."

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const-string p0, "external exception"

    goto :goto_1

    :cond_1
    :goto_0
    nop

    .line 224
    :goto_1
    return-object p0
.end method

.method public static failure(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 1

    .line 202
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->isLive()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 203
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " failed"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 204
    return-void
.end method

.method public static gameAction(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 244
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->isLive()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " ["

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->gameId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "]"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->action(Ljava/lang/String;)V

    .line 245
    :cond_0
    return-void
.end method

.method public static gameEvent(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 240
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->isLive()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " ["

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->gameId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "]"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V

    .line 241
    :cond_0
    return-void
.end method

.method private static gameId(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 271
    if-eqz p0, :cond_0

    const-string v0, "[a-z][a-z0-9_]{0,90}"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const-string p0, "unknown game"

    :goto_0
    return-object p0
.end method

.method public static gameLaunch(Ljava/lang/Object;)V
    .locals 1

    .line 248
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->isLive()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "Requested game launch"

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->profileId(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->gameAction(Ljava/lang/String;Ljava/lang/String;)V

    .line 249
    :cond_0
    return-void
.end method

.method public static gameLaunchResult(Ljava/lang/Object;Z)V
    .locals 1

    .line 256
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->isLive()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 257
    :cond_0
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->profileId(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 258
    if-eqz p1, :cond_1

    const-string p1, "Emulator accepted launch"

    invoke-static {p1, p0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->gameEvent(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 259
    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Emulator could not launch game ["

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->gameId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "]"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->major(Ljava/lang/String;)V

    .line 260
    :goto_0
    return-void
.end method

.method public static gameTarget(Ljava/lang/Object;I)V
    .locals 2

    .line 252
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->isLive()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Emulator launch requested on display "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->profileId(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->gameEvent(Ljava/lang/String;Ljava/lang/String;)V

    .line 253
    :cond_0
    return-void
.end method

.method public static declared-synchronized initialize(Landroid/app/Activity;)V
    .locals 12

    const-class v0, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;

    monitor-enter v0

    .line 43
    :try_start_0
    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->file:Landroid/util/AtomicFile;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    .line 44
    :cond_0
    :try_start_1
    invoke-virtual {p0}, Landroid/app/Activity;->getNoBackupFilesDir()Ljava/io/File;

    move-result-object v1

    .line 45
    new-instance v2, Landroid/util/AtomicFile;

    new-instance v3, Ljava/io/File;

    const-string v4, "latest-debug-log-v2"

    invoke-direct {v3, v1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v2, v3}, Landroid/util/AtomicFile;-><init>(Ljava/io/File;)V

    sput-object v2, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->file:Landroid/util/AtomicFile;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 46
    :try_start_2
    new-instance v2, Ljava/io/DataInputStream;

    sget-object v3, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->file:Landroid/util/AtomicFile;

    invoke-virtual {v3}, Landroid/util/AtomicFile;->openRead()Ljava/io/FileInputStream;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_2
    .catch Ljava/io/FileNotFoundException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 47
    :try_start_3
    invoke-virtual {v2}, Ljava/io/DataInputStream;->readInt()I

    move-result v3

    const/4 v4, 0x2

    if-ne v3, v4, :cond_1

    .line 48
    new-instance v3, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;

    invoke-virtual {v2}, Ljava/io/DataInputStream;->readLong()J

    move-result-wide v6

    invoke-virtual {v2}, Ljava/io/DataInputStream;->readBoolean()Z

    move-result v8

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->readSection(Ljava/io/DataInputStream;)Ljava/lang/String;

    move-result-object v9

    .line 49
    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->readSection(Ljava/io/DataInputStream;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->readSection(Ljava/io/DataInputStream;)Ljava/lang/String;

    move-result-object v11

    move-object v5, v3

    invoke-direct/range {v5 .. v11}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;-><init>(JZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v3, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->latest:Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 50
    :try_start_4
    invoke-virtual {v2}, Ljava/io/DataInputStream;->close()V
    :try_end_4
    .catch Ljava/io/FileNotFoundException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_1

    .line 47
    :cond_1
    :try_start_5
    new-instance v3, Ljava/io/IOException;

    const-string v4, "Unknown diagnostic format"

    invoke-direct {v3, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 46
    :catchall_0
    move-exception v3

    :try_start_6
    invoke-virtual {v2}, Ljava/io/DataInputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v2

    :try_start_7
    invoke-virtual {v3, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v3
    :try_end_7
    .catch Ljava/io/FileNotFoundException; {:try_start_7 .. :try_end_7} :catch_1
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_0
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 52
    :catch_0
    move-exception v1

    .line 53
    :try_start_8
    const-string v1, "PixelNavigatorDebugLog"

    const-string v2, "Could not restore the latest debug log"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    .line 50
    :catch_1
    move-exception v2

    .line 51
    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->restoreLegacy(Ljava/io/File;)V

    .line 54
    :goto_1
    nop

    .line 56
    :goto_2
    invoke-virtual {p0}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    move-result-object v1

    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/DebugLog$1;

    invoke-direct {v2}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog$1;-><init>()V

    invoke-virtual {v1, v2}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    .line 68
    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v1

    .line 69
    if-eqz v1, :cond_2

    .line 70
    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/DebugLog$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog$$ExternalSyntheticLambda0;-><init>(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    invoke-static {v2}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    .line 84
    :cond_2
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->isLive()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 85
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    if-lt v1, v2, :cond_3

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->recordPreviousExit(Landroid/app/Activity;)V

    .line 86
    :cond_3
    const-string p0, "App process restarted during a live debug session"

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    .line 88
    :cond_4
    monitor-exit v0

    return-void

    .line 42
    :catchall_2
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static isLive()Z
    .locals 1

    .line 130
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->latest:Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;

    .line 131
    if-eqz v0, :cond_0

    iget-boolean v0, v0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;->live:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method static synthetic lambda$initialize$0(Ljava/lang/Thread$UncaughtExceptionHandler;Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .locals 1

    .line 72
    :try_start_0
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->isLive()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 73
    const-string v0, "PixelNavigator crashed"

    invoke-static {v0, p2}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->report(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 74
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->writeLatest()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 79
    :catchall_0
    move-exception v0

    invoke-interface {p0, p1, p2}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    .line 80
    throw v0

    .line 76
    :catch_0
    move-exception v0

    goto :goto_0

    :catch_1
    move-exception v0

    .line 79
    :cond_0
    :goto_0
    invoke-interface {p0, p1, p2}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    .line 80
    nop

    .line 81
    return-void
.end method

.method static synthetic lambda$update$1()V
    .locals 2

    .line 292
    const-class v0, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;

    monitor-enter v0

    const/4 v1, 0x0

    :try_start_0
    sput-boolean v1, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->writeQueued:Z

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 293
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->writeLatest()V

    .line 294
    return-void

    .line 292
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method static latest()Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;
    .locals 1

    .line 127
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->latest:Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;

    return-object v0
.end method

.method private static lifecycle(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 2

    .line 235
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->isLive()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Activity "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ", "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 236
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->displaySummary(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 235
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V

    .line 237
    :cond_0
    return-void
.end method

.method public static major(Ljava/lang/String;)V
    .locals 2

    .line 199
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Error: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->add(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static profileId(Ljava/lang/Object;)Ljava/lang/String;
    .locals 5

    .line 264
    const/4 v0, 0x0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getId"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, p0

    :goto_0
    return-object v0

    .line 265
    :catch_0
    move-exception p0

    goto :goto_1

    :catch_1
    move-exception p0

    .line 266
    :goto_1
    return-object v0
.end method

.method private static readSection(Ljava/io/DataInputStream;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 321
    invoke-virtual {p0}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    .line 322
    if-ltz v0, :cond_0

    const v1, 0x27100

    if-gt v0, v1, :cond_0

    .line 323
    new-array v0, v0, [B

    .line 324
    invoke-virtual {p0, v0}, Ljava/io/DataInputStream;->readFully([B)V

    .line 325
    new-instance p0, Ljava/lang/String;

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p0, v0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object p0

    .line 322
    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Invalid diagnostic section"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static record(Ljava/lang/String;)V
    .locals 1

    .line 195
    const/4 v0, 0x0

    invoke-static {v0, p0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->add(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static recordPreviousExit(Landroid/app/Activity;)V
    .locals 8

    .line 104
    :try_start_0
    const-class v0, Landroid/app/ActivityManager;

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    .line 105
    if-nez v0, :cond_0

    return-void

    .line 106
    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    const/4 v2, 0x4

    invoke-virtual {v0, p0, v1, v2}, Landroid/app/ActivityManager;->getHistoricalProcessExitReasons(Ljava/lang/String;II)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ApplicationExitInfo;

    .line 107
    invoke-virtual {v0}, Landroid/app/ApplicationExitInfo;->getTimestamp()J

    move-result-wide v1

    sget-object v3, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->latest:Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;

    iget-wide v3, v3, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;->started:J

    cmp-long v1, v1, v3

    if-gez v1, :cond_1

    goto :goto_0

    .line 109
    :cond_1
    invoke-virtual {v0}, Landroid/app/ApplicationExitInfo;->getReason()I

    move-result v1

    packed-switch v1, :pswitch_data_0

    .line 112
    goto :goto_0

    .line 110
    :pswitch_0
    const-string v1, "App stopped responding"

    goto :goto_1

    .line 111
    :pswitch_1
    const-string v1, "PixelNavigator native crash"

    .line 115
    :goto_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " (Android exit status "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Landroid/app/ApplicationExitInfo;->getStatus()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 116
    const-class v3, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;

    monitor-enter v3
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 117
    :try_start_1
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->isLive()Z

    move-result v4

    if-eqz v4, :cond_3

    sget-object v4, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->latest:Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;->technical:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Landroid/app/ApplicationExitInfo;->getTimestamp()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "  "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_2

    .line 119
    :cond_2
    sget-object v4, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->latest:Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;

    invoke-virtual {v0}, Landroid/app/ApplicationExitInfo;->getTimestamp()J

    move-result-wide v5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Error: "

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v5, v6, v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;->record(JLjava/lang/String;Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;

    move-result-object v0

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->update(Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;)V

    .line 120
    monitor-exit v3

    .line 121
    goto/16 :goto_0

    .line 118
    :cond_3
    :goto_2
    monitor-exit v3

    goto/16 :goto_0

    .line 120
    :catchall_0
    move-exception p0

    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw p0
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0

    .line 124
    :cond_4
    goto :goto_3

    .line 122
    :catch_0
    move-exception p0

    .line 123
    const-string p0, "Previous process exit status unavailable"

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V

    .line 125
    :goto_3
    return-void

    :pswitch_data_0
    .packed-switch 0x5
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static report(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 10

    .line 207
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 208
    nop

    .line 209
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-eqz p1, :cond_5

    const/4 v3, 0x3

    if-ge v2, v3, :cond_5

    .line 210
    if-nez v2, :cond_0

    const-string v3, ": "

    goto :goto_1

    :cond_0
    const-string v3, " | caused by "

    :goto_1
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->errorType(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 211
    nop

    .line 212
    invoke-virtual {p1}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v3

    array-length v4, v3

    move v5, v1

    move v6, v5

    :goto_2
    if-ge v5, v4, :cond_4

    aget-object v7, v3, v5

    .line 213
    invoke-virtual {v7}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v8

    const-string v9, "com.chimeragaming.pixelnavigator."

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_1

    goto :goto_3

    .line 214
    :cond_1
    const-string v8, "\n    at "

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v7}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const/16 v9, 0x2e

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v7}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 215
    invoke-virtual {v7}, Ljava/lang/StackTraceElement;->getLineNumber()I

    move-result v8

    if-ltz v8, :cond_2

    const/16 v8, 0x3a

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v7}, Ljava/lang/StackTraceElement;->getLineNumber()I

    move-result v7

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 216
    :cond_2
    add-int/lit8 v6, v6, 0x1

    const/4 v7, 0x6

    if-ge v6, v7, :cond_4

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v7

    const/16 v8, 0xa28

    if-lt v7, v8, :cond_3

    goto :goto_4

    .line 212
    :cond_3
    :goto_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 209
    :cond_4
    :goto_4
    invoke-virtual {p1}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 219
    :cond_5
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Error: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->add(Ljava/lang/String;Ljava/lang/String;)V

    .line 220
    return-void
.end method

.method private static restoreLegacy(Ljava/io/File;)V
    .locals 8

    .line 91
    new-instance v0, Landroid/util/AtomicFile;

    new-instance v1, Ljava/io/File;

    const-string v2, "latest-debug-log"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Landroid/util/AtomicFile;-><init>(Ljava/io/File;)V

    .line 92
    :try_start_0
    new-instance p0, Ljava/io/DataInputStream;

    invoke-virtual {v0}, Landroid/util/AtomicFile;->openRead()Ljava/io/FileInputStream;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 93
    :try_start_1
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;

    invoke-virtual {p0}, Ljava/io/DataInputStream;->readLong()J

    move-result-wide v2

    invoke-virtual {p0}, Ljava/io/DataInputStream;->readBoolean()Z

    move-result v4

    const-string v5, "This log started before device snapshots were available."

    const-string v6, ""

    .line 94
    invoke-virtual {p0}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;

    move-result-object v7

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;-><init>(JZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->latest:Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 95
    :try_start_2
    invoke-virtual {p0}, Ljava/io/DataInputStream;->close()V
    :try_end_2
    .catch Ljava/io/FileNotFoundException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    .line 92
    :catchall_0
    move-exception v0

    :try_start_3
    invoke-virtual {p0}, Ljava/io/DataInputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p0

    :try_start_4
    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v0
    :try_end_4
    .catch Ljava/io/FileNotFoundException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    .line 97
    :catch_0
    move-exception p0

    .line 98
    const-string p0, "PixelNavigatorDebugLog"

    const-string v0, "Could not restore the previous debug log"

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    .line 95
    :catch_1
    move-exception p0

    .line 99
    :goto_1
    nop

    .line 100
    :goto_2
    return-void
.end method

.method public static screen(Landroid/app/Activity;Ljava/lang/Object;)V
    .locals 2

    .line 229
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->isLive()Z

    move-result v0

    if-eqz v0, :cond_0

    instance-of v0, p1, Ljava/lang/Enum;

    if-eqz v0, :cond_0

    .line 230
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Screen "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    check-cast p1, Ljava/lang/Enum;

    invoke-virtual {p1}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ", "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->displaySummary(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V

    .line 232
    :cond_0
    return-void
.end method

.method private static snapshot(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 1

    .line 148
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " snapshot: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->displaySummary(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V

    .line 150
    :try_start_0
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->debugSnapshot(Landroid/app/Activity;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 153
    goto :goto_0

    .line 151
    :catch_0
    move-exception p0

    .line 152
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "RetroArch snapshot unavailable: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->errorType(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V

    .line 154
    :goto_0
    return-void
.end method

.method static declared-synchronized start(Landroid/app/Activity;)V
    .locals 4

    const-class v0, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;

    monitor-enter v0

    .line 135
    :try_start_0
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->initialize(Landroid/app/Activity;)V

    .line 136
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->isLive()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    .line 137
    :cond_0
    :try_start_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->deviceInfo(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;->start(JLjava/lang/String;)Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;

    move-result-object v1

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->update(Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;)V

    .line 138
    const-string v1, "Start"

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->snapshot(Landroid/app/Activity;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 139
    monitor-exit v0

    return-void

    .line 134
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static update(Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;)V
    .locals 1

    .line 288
    sput-object p0, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->latest:Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;

    .line 289
    sget-boolean p0, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->writeQueued:Z

    if-eqz p0, :cond_0

    return-void

    .line 290
    :cond_0
    const/4 p0, 0x1

    sput-boolean p0, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->writeQueued:Z

    .line 291
    sget-object p0, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->DISK:Ljava/util/concurrent/Executor;

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/DebugLog$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {p0, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 295
    return-void
.end method

.method private static writeLatest()V
    .locals 6

    .line 298
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->FILE_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 299
    :try_start_0
    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->latest:Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;

    .line 300
    if-nez v1, :cond_0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    .line 301
    :cond_0
    nop

    .line 303
    const/4 v2, 0x0

    :try_start_1
    sget-object v3, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->file:Landroid/util/AtomicFile;

    invoke-virtual {v3}, Landroid/util/AtomicFile;->startWrite()Ljava/io/FileOutputStream;

    move-result-object v2

    .line 304
    new-instance v3, Ljava/io/DataOutputStream;

    invoke-direct {v3, v2}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 305
    const/4 v4, 0x2

    invoke-virtual {v3, v4}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 306
    iget-wide v4, v1, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;->started:J

    invoke-virtual {v3, v4, v5}, Ljava/io/DataOutputStream;->writeLong(J)V

    .line 307
    iget-boolean v4, v1, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;->live:Z

    invoke-virtual {v3, v4}, Ljava/io/DataOutputStream;->writeBoolean(Z)V

    .line 308
    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;->device:Ljava/lang/String;

    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->writeSection(Ljava/io/DataOutputStream;Ljava/lang/String;)V

    .line 309
    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;->actions:Ljava/lang/String;

    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->writeSection(Ljava/io/DataOutputStream;Ljava/lang/String;)V

    .line 310
    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;->technical:Ljava/lang/String;

    invoke-static {v3, v1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->writeSection(Ljava/io/DataOutputStream;Ljava/lang/String;)V

    .line 311
    invoke-virtual {v3}, Ljava/io/DataOutputStream;->flush()V

    .line 312
    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->file:Landroid/util/AtomicFile;

    invoke-virtual {v1, v2}, Landroid/util/AtomicFile;->finishWrite(Ljava/io/FileOutputStream;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 316
    goto :goto_0

    .line 313
    :catch_0
    move-exception v1

    .line 314
    if-eqz v2, :cond_1

    :try_start_2
    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->file:Landroid/util/AtomicFile;

    invoke-virtual {v1, v2}, Landroid/util/AtomicFile;->failWrite(Ljava/io/FileOutputStream;)V

    .line 315
    :cond_1
    const-string v1, "PixelNavigatorDebugLog"

    const-string v2, "Could not store the latest debug log"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 317
    :goto_0
    monitor-exit v0

    .line 318
    return-void

    .line 317
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method private static writeSection(Ljava/io/DataOutputStream;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 329
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    .line 330
    array-length v0, p1

    invoke-virtual {p0, v0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 331
    invoke-virtual {p0, p1}, Ljava/io/DataOutputStream;->write([B)V

    .line 332
    return-void
.end method
