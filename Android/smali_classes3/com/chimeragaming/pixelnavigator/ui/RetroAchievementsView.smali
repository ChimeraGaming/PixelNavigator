.class public final Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;
.super Ljava/lang/Object;
.source "RetroAchievementsView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$Badges;
    }
.end annotation


# static fields
.field private static final VERIFIED:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final WORKER:Ljava/util/concurrent/ExecutorService;

.field private static volatile libraryLinks:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile unsupportedRoms:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 8
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->WORKER:Ljava/util/concurrent/ExecutorService;

    .line 9
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->VERIFIED:Ljava/util/Map;

    .line 11
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->VERIFIED:Ljava/util/Map;

    const/16 v1, 0x7d3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "swords_and_serpents_nes"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->VERIFIED:Ljava/util/Map;

    const/16 v1, 0x5f3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "pool_of_radiance_nes"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 12
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->VERIFIED:Ljava/util/Map;

    const/16 v1, 0x821

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "wizardry_proving_grounds_nes"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->VERIFIED:Ljava/util/Map;

    const/16 v1, 0x617

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "bards_tale_nes"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->VERIFIED:Ljava/util/Map;

    const/16 v1, 0x72c

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "might_and_magic_nes"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 13
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->VERIFIED:Ljava/util/Map;

    const/16 v1, 0x15b1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "final_fantasy_iii_nes"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->VERIFIED:Ljava/util/Map;

    const/16 v1, 0x2fb

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "final_fantasy_iv_advance"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->VERIFIED:Ljava/util/Map;

    const/16 v1, 0x2fc

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "final_fantasy_v_advance"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 14
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->VERIFIED:Ljava/util/Map;

    const/16 v1, 0x2fd

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "final_fantasy_vi_advance"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->VERIFIED:Ljava/util/Map;

    const/16 v1, 0x16a8

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "dragon_quest_v_ps2"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 24
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->unsupportedRoms:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/content/Context;I)I
    .locals 0

    .line 7
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->dp(Landroid/content/Context;I)I

    move-result p0

    return p0
.end method

.method static synthetic access$100(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;
    .locals 0

    .line 7
    invoke-static {p0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->text(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Landroid/content/Context;)Ljava/io/File;
    .locals 0

    .line 7
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->folder(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method private static account(Landroid/content/Context;)Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 20
    :try_start_0
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsWeb;->user(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "UTF-8"

    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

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
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    new-instance p0, Ljava/io/IOException;

    const-string v0, "Account unavailable."

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :catch_1
    move-exception p0

    throw p0
.end method

.method private static cached(Landroid/content/Context;Ljava/lang/String;I)Lorg/json/JSONObject;
    .locals 3

    .line 59
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/io/File;

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->folder(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, "-"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ".json"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->readJson(Ljava/io/File;)Ljava/lang/Object;

    move-result-object p0

    instance-of p1, p0, Lorg/json/JSONObject;

    if-eqz p1, :cond_0

    move-object p1, p0

    check-cast p1, Lorg/json/JSONObject;

    const-string p2, "format"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    const/4 p2, 0x3

    if-ne p1, p2, :cond_0

    check-cast p0, Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, p0

    :cond_0
    return-object v0

    :catch_0
    move-exception p0

    return-object v0
.end method

.method private static cartridgeHash(Landroid/content/Context;Ljava/lang/Object;)Ljava/lang/String;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 30
    const-string v0, "getSystemId"

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->property(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->shortSystem(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    const-string v2, "com.chimeragaming.pixelnavigator.library.GameRomStore"

    invoke-virtual {v1, v2}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "INSTANCE"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    const-string v3, "path"

    const-class v4, Landroid/content/Context;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    filled-new-array {v4, v5}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    const-string v1, "getRomPath"

    invoke-static {p1, v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->property(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 31
    :goto_0
    const-string p1, "gbc"

    const-string v2, "gba"

    const-string v3, "gb"

    filled-new-array {v3, p1, v2}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_a

    if-eqz v1, :cond_a

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_a

    sget-object p1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, p1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string v0, ".zip"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto/16 :goto_6

    .line 32
    :cond_0
    :try_start_1
    const-string p1, "content:"

    invoke-virtual {v1, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p0

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/io/FileInputStream;

    const-string p1, "file:"

    invoke-virtual {v1, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v1

    :cond_2
    invoke-direct {p0, v1}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 33
    :goto_1
    if-eqz p0, :cond_8

    :try_start_2
    const-string p1, "MD5"

    invoke-static {p1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object p1

    const/high16 v0, 0x10000

    new-array v0, v0, [B

    const-wide/16 v1, 0x0

    move-wide v3, v1

    .line 34
    :goto_2
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v5

    const/4 v6, -0x1

    const/4 v7, 0x0

    if-eq v5, v6, :cond_4

    int-to-long v8, v5

    add-long/2addr v3, v8

    const-wide/32 v8, 0x4000000

    cmp-long v6, v3, v8

    if-gtz v6, :cond_3

    invoke-virtual {p1, v0, v7, v5}, Ljava/security/MessageDigest;->update([BII)V

    goto :goto_2

    :cond_3
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Unsupported cartridge size"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 35
    :cond_4
    cmp-long v0, v3, v1

    if-eqz v0, :cond_7

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p1

    array-length v1, p1

    :goto_3
    if-ge v7, v1, :cond_5

    aget-byte v2, p1, v7

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v4, "%02x"

    and-int/lit16 v2, v2, 0xff

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v3, v4, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    :cond_5
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 36
    if-eqz p0, :cond_6

    :try_start_3
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    .line 35
    :cond_6
    return-object p1

    :cond_7
    :try_start_4
    new-instance p1, Ljava/io/IOException;

    const-string v0, "ROM is empty"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 32
    :catchall_0
    move-exception p1

    goto :goto_4

    .line 33
    :cond_8
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Select the game\'s ROM first."

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 32
    :goto_4
    if-eqz p0, :cond_9

    :try_start_5
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_5

    :catchall_1
    move-exception p0

    :try_start_6
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_9
    :goto_5
    throw p1
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_2
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1

    .line 36
    :catch_1
    move-exception p0

    new-instance p0, Ljava/io/IOException;

    const-string p1, "The selected ROM could not be read."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :catch_2
    move-exception p0

    throw p0

    .line 31
    :cond_a
    :goto_6
    const-string p0, ""

    return-object p0
.end method

.method private static catalog(Landroid/content/Context;IZ)Lorg/json/JSONArray;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 42
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->folder(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "web-games-"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    if-eqz p2, :cond_0

    const-string v3, "-hashes"

    goto :goto_0

    :cond_0
    const-string v3, ""

    :goto_0
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".json"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :try_start_0
    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->readJson(Ljava/io/File;)Ljava/lang/Object;

    move-result-object v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v1

    const/4 v1, 0x0

    .line 43
    :goto_1
    instance-of v2, v1, Lorg/json/JSONArray;

    if-eqz v2, :cond_1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v0}, Ljava/io/File;->lastModified()J

    move-result-wide v5

    sub-long/2addr v3, v5

    const-wide/32 v5, 0x240c8400

    cmp-long v3, v3, v5

    if-gez v3, :cond_1

    check-cast v1, Lorg/json/JSONArray;

    return-object v1

    .line 44
    :cond_1
    :try_start_1
    const-string v3, "API_GetGameList.php"

    const-string v4, "i"

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    const-string v6, "h"

    if-eqz p2, :cond_2

    const-string p1, "1"

    goto :goto_2

    :cond_2
    const-string p1, "0"

    :goto_2
    move-object v7, p1

    const-string v8, "f"

    const-string v9, "1"

    filled-new-array/range {v4 .. v9}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->params([Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    invoke-static {p0, v3, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsWeb;->request(Landroid/content/Context;Ljava/lang/String;Ljava/util/Map;)Ljava/lang/Object;

    move-result-object p0

    instance-of p1, p0, Lorg/json/JSONArray;

    if-eqz p1, :cond_3

    invoke-static {v0, p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->writeJson(Ljava/io/File;Ljava/lang/Object;)V

    check-cast p0, Lorg/json/JSONArray;

    return-object p0

    :cond_3
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Invalid game list."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    .line 45
    :catch_1
    move-exception p0

    if-eqz v2, :cond_4

    check-cast v1, Lorg/json/JSONArray;

    return-object v1

    :cond_4
    throw p0
.end method

.method private static console(Ljava/lang/String;)I
    .locals 7

    .line 22
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->shortSystem(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x3

    const/4 v3, 0x7

    const/4 v4, 0x6

    const/4 v5, 0x5

    const/4 v6, 0x4

    sparse-switch v0, :sswitch_data_0

    :cond_0
    goto/16 :goto_0

    :sswitch_0
    const-string v0, "snes"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0xa

    goto/16 :goto_1

    :sswitch_1
    const-string v0, "psx"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    move p0, v5

    goto/16 :goto_1

    :sswitch_2
    const-string v0, "ps2"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0x9

    goto :goto_1

    :sswitch_3
    const-string v0, "ps1"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    move p0, v6

    goto :goto_1

    :sswitch_4
    const-string v0, "nes"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    move p0, v2

    goto :goto_1

    :sswitch_5
    const-string v0, "nds"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    move p0, v3

    goto :goto_1

    :sswitch_6
    const-string v0, "gbc"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x2

    goto :goto_1

    :sswitch_7
    const-string v0, "gba"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_1

    :sswitch_8
    const-string v0, "ps"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    move p0, v4

    goto :goto_1

    :sswitch_9
    const-string v0, "gb"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    move p0, v1

    goto :goto_1

    :sswitch_a
    const-string v0, "ds"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0x8

    goto :goto_1

    :goto_0
    const/4 p0, -0x1

    :goto_1
    packed-switch p0, :pswitch_data_0

    return v1

    :pswitch_0
    return v2

    :pswitch_1
    const/16 p0, 0x15

    return p0

    :pswitch_2
    const/16 p0, 0x12

    return p0

    :pswitch_3
    const/16 p0, 0xc

    return p0

    :pswitch_4
    return v3

    :pswitch_5
    return v4

    :pswitch_6
    return v5

    :pswitch_7
    return v6

    nop

    :sswitch_data_0
    .sparse-switch
        0xc8f -> :sswitch_a
        0xcdb -> :sswitch_9
        0xe03 -> :sswitch_8
        0x18ee6 -> :sswitch_7
        0x18ee8 -> :sswitch_6
        0x1a97d -> :sswitch_5
        0x1a99c -> :sswitch_4
        0x1b28e -> :sswitch_3
        0x1b28f -> :sswitch_2
        0x1b2d5 -> :sswitch_1
        0x35f049 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static date(Lorg/json/JSONObject;Ljava/lang/String;)Z
    .locals 1

    .line 60
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "0000-"

    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static dp(Landroid/content/Context;I)I
    .locals 0

    .line 119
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

.method private static folder(Landroid/content/Context;)Ljava/io/File;
    .locals 2

    .line 38
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "achievement_views"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    return-object v0
.end method

.method public static invalidateProgress(Landroid/content/Context;)V
    .locals 1

    .line 28
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "summary.time"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method static synthetic lambda$sanitizeWeb$0(Lorg/json/JSONObject;Lorg/json/JSONObject;)I
    .locals 2

    .line 66
    const-string v0, "DisplayOrder"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Integer;->compare(II)I

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "ID"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p0

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    invoke-static {p0, p1}, Ljava/lang/Integer;->compare(II)I

    move-result v0

    :goto_0
    return v0
.end method

.method static synthetic lambda$show$1(Landroid/app/Dialog;Landroid/view/View;)V
    .locals 0

    .line 78
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method

.method static synthetic lambda$show$10(Landroid/app/Activity;Ljava/util/concurrent/atomic/AtomicBoolean;Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 1

    .line 91
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->show(Landroid/app/Activity;)Landroid/app/Dialog;

    move-result-object p3

    invoke-virtual {p3}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p3

    invoke-virtual {p3}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p3

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$1;

    invoke-direct {v0, p1, p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$1;-><init>(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/app/Activity;Ljava/lang/Runnable;)V

    invoke-virtual {p3, v0}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    return-void
.end method

.method static synthetic lambda$show$11(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/content/DialogInterface;)V
    .locals 0

    .line 92
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method

.method static synthetic lambda$show$2(Ljava/util/concurrent/atomic/AtomicInteger;Landroid/app/Activity;Landroid/view/View;)V
    .locals 3

    .line 79
    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result p0

    if-lez p0, :cond_0

    :try_start_0
    new-instance p2, Landroid/content/Intent;

    const-string v0, "android.intent.action.VIEW"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "https://retroachievements.org/game/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    invoke-direct {p2, v0, p0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p1, p2}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    :cond_0
    :goto_0
    return-void
.end method

.method static synthetic lambda$show$3(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/app/Activity;Lorg/json/JSONObject;Landroid/widget/ListView;Landroid/widget/TextView;)V
    .locals 0

    .line 86
    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p0

    if-nez p0, :cond_0

    const-string p0, "Saved progress; refreshing..."

    invoke-static {p1, p2, p3, p4, p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->render(Landroid/app/Activity;Lorg/json/JSONObject;Landroid/widget/ListView;Landroid/widget/TextView;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method static synthetic lambda$show$4(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/widget/TextView;Lorg/json/JSONObject;Landroid/widget/TextView;Landroid/app/Activity;Landroid/widget/ListView;Landroid/widget/TextView;)V
    .locals 0

    .line 89
    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p0

    if-nez p0, :cond_0

    const-string p0, "title"

    invoke-virtual {p2, p0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p0, 0x1

    invoke-virtual {p3, p0}, Landroid/widget/TextView;->setEnabled(Z)V

    const-string p0, ""

    invoke-static {p4, p2, p5, p6, p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->render(Landroid/app/Activity;Lorg/json/JSONObject;Landroid/widget/ListView;Landroid/widget/TextView;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method static synthetic lambda$show$5(Ljava/util/concurrent/atomic/AtomicBoolean;Lorg/json/JSONObject;Landroid/app/Activity;Landroid/widget/ListView;Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 0

    .line 90
    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p0

    if-eqz p0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_1

    const-string p0, "Offline. Showing saved progress."

    invoke-static {p2, p1, p3, p4, p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->render(Landroid/app/Activity;Lorg/json/JSONObject;Landroid/widget/ListView;Landroid/widget/TextView;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    invoke-virtual {p4, p5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_0
    return-void
.end method

.method static synthetic lambda$show$6(Landroid/widget/TextView;)V
    .locals 1

    .line 90
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setEnabled(Z)V

    return-void
.end method

.method static synthetic lambda$show$7(Ljava/util/concurrent/atomic/AtomicInteger;Landroid/app/Activity;Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/widget/ListView;Landroid/widget/TextView;Ljava/lang/Object;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 12

    .line 84
    move-object v9, p1

    move-object/from16 v10, p8

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    .line 85
    const/4 v1, 0x0

    :try_start_0
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsWeb;->linked(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->account(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v7

    .line 86
    if-lez v0, :cond_1

    invoke-static {p1, v7, v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->cached(Landroid/content/Context;Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v8
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v8, :cond_0

    :try_start_1
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$$ExternalSyntheticLambda3;

    move-object v1, v0

    move-object v2, p2

    move-object v3, p1

    move-object v4, v8

    move-object v5, p3

    move-object/from16 v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$$ExternalSyntheticLambda3;-><init>(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/app/Activity;Lorg/json/JSONObject;Landroid/widget/ListView;Landroid/widget/TextView;)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 90
    :catch_0
    move-exception v0

    move-object v3, v8

    goto/16 :goto_3

    .line 87
    :cond_0
    :goto_0
    move-object v11, v8

    goto :goto_1

    .line 86
    :cond_1
    move-object v11, v1

    .line 87
    :goto_1
    move-object/from16 v0, p5

    :try_start_2
    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->resolve(Landroid/content/Context;Ljava/lang/Object;)I

    move-result v0

    const-string v1, "API_GetGameInfoAndUserProgress.php"

    const-string v2, "g"

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "u"

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsWeb;->user(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    filled-new-array {v2, v3, v4, v5}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->params([Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-static {p1, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsWeb;->request(Landroid/content/Context;Ljava/lang/String;Ljava/util/Map;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/json/JSONObject;

    .line 88
    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->sanitizeWeb(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v4

    const-string v1, "gameId"

    invoke-virtual {v4, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v1

    if-ne v1, v0, :cond_3

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->account(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    new-instance v1, Ljava/io/File;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->folder(Landroid/content/Context;)Ljava/io/File;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, "-"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, ".json"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v1, v4}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->writeJson(Ljava/io/File;Ljava/lang/Object;)V

    move-object v1, p0

    invoke-virtual {p0, v0}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 89
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$$ExternalSyntheticLambda4;

    move-object v1, v0

    move-object v2, p2

    move-object/from16 v3, p6

    move-object/from16 v5, p7

    move-object v6, p1

    move-object v7, p3

    move-object/from16 v8, p4

    invoke-direct/range {v1 .. v8}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$$ExternalSyntheticLambda4;-><init>(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/widget/TextView;Lorg/json/JSONObject;Landroid/widget/TextView;Landroid/app/Activity;Landroid/widget/ListView;Landroid/widget/TextView;)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 90
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$$ExternalSyntheticLambda5;

    invoke-direct {v0, v10}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$$ExternalSyntheticLambda5;-><init>(Landroid/widget/TextView;)V

    goto :goto_5

    .line 88
    :cond_2
    :try_start_3
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Account changed. Refresh to load its progress."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    :goto_2
    throw v0

    :cond_3
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Unexpected achievement set."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_2

    .line 90
    :catch_1
    move-exception v0

    move-object v3, v11

    goto :goto_3

    .line 85
    :cond_4
    :try_start_4
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Link your Web API key below to load the site\'s achievements and your progress."

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 90
    :catchall_0
    move-exception v0

    goto :goto_6

    :catch_2
    move-exception v0

    move-object v3, v1

    :goto_3
    :try_start_5
    instance-of v1, v0, Ljava/io/IOException;

    if-eqz v1, :cond_5

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    goto :goto_4

    :cond_5
    const-string v0, "Achievements could not be loaded. Try again."

    :goto_4
    move-object v7, v0

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$$ExternalSyntheticLambda6;

    move-object v1, v0

    move-object v2, p2

    move-object v4, p1

    move-object v5, p3

    move-object/from16 v6, p4

    invoke-direct/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$$ExternalSyntheticLambda6;-><init>(Ljava/util/concurrent/atomic/AtomicBoolean;Lorg/json/JSONObject;Landroid/app/Activity;Landroid/widget/ListView;Landroid/widget/TextView;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$$ExternalSyntheticLambda5;

    invoke-direct {v0, v10}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$$ExternalSyntheticLambda5;-><init>(Landroid/widget/TextView;)V

    :goto_5
    invoke-virtual {p1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    :goto_6
    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$$ExternalSyntheticLambda5;

    invoke-direct {v1, v10}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$$ExternalSyntheticLambda5;-><init>(Landroid/widget/TextView;)V

    invoke-virtual {p1, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    throw v0
.end method

.method static synthetic lambda$show$8(Landroid/widget/TextView;Landroid/widget/TextView;Ljava/util/concurrent/atomic/AtomicInteger;Landroid/app/Activity;Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/widget/ListView;Ljava/lang/Object;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 12

    .line 84
    const/4 v0, 0x0

    move-object v10, p0

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setEnabled(Z)V

    const-string v0, "Loading achievements..."

    move-object v6, p1

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->WORKER:Ljava/util/concurrent/ExecutorService;

    new-instance v11, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$$ExternalSyntheticLambda8;

    move-object v1, v11

    move-object v2, p2

    move-object v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    invoke-direct/range {v1 .. v10}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$$ExternalSyntheticLambda8;-><init>(Ljava/util/concurrent/atomic/AtomicInteger;Landroid/app/Activity;Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/widget/ListView;Landroid/widget/TextView;Ljava/lang/Object;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V

    invoke-interface {v0, v11}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 90
    return-void
.end method

.method static synthetic lambda$show$9(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 91
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$summary$12(Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 0

    .line 112
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic lambda$summary$13(Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 0

    .line 115
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic lambda$summary$14(Landroid/widget/TextView;)V
    .locals 1

    .line 116
    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "Achievements offline"

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method static synthetic lambda$summary$15(Landroid/app/Activity;Landroid/widget/TextView;)V
    .locals 13

    .line 112
    const-string v0, "summary.account"

    const-string v1, "summary.label"

    const-string v2, ""

    :try_start_0
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->account(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/util/TreeSet;

    invoke-direct {v4}, Ljava/util/TreeSet;-><init>()V

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->libraryLinks(Landroid/content/Context;)Ljava/util/Map;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_0
    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    if-lez v6, :cond_0

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v4, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_0

    :cond_1
    const/4 v5, 0x0

    :try_start_1
    invoke-virtual {p0}, Landroid/app/Activity;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v6

    const-string v7, "com.chimeragaming.pixelnavigator.GameRegistry"

    invoke-virtual {v6, v7}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    const-string v7, "INSTANCE"

    invoke-virtual {v6, v7}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v7

    const/4 v8, 0x0

    invoke-virtual {v7, v8}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    const-string v8, "getGames"

    new-array v9, v5, [Ljava/lang/Class;

    invoke-virtual {v6, v8, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    new-array v8, v5, [Ljava/lang/Object;

    invoke-virtual {v6, v7, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_2
    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    const-string v8, "getId"

    invoke-static {v7, v8}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->property(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {p0, v7}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->mapped(Landroid/content/Context;Ljava/lang/String;)I

    move-result v7

    if-lez v7, :cond_2

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v4, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception v6

    :cond_3
    :try_start_2
    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v7

    invoke-interface {v7, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v8

    invoke-interface {v8, v0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    const-string v9, "summary.time"

    const-string v10, "summary.library"

    if-eqz v8, :cond_4

    :try_start_3
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v8

    invoke-interface {v8, v10, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_4

    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$$ExternalSyntheticLambda0;

    invoke-direct {v2, p1, v7}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$$ExternalSyntheticLambda0;-><init>(Landroid/widget/TextView;Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    const-wide/16 v11, 0x0

    invoke-interface {v2, v9, v11, v12}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v11

    sub-long/2addr v7, v11

    const-wide/32 v11, 0xea60

    cmp-long v2, v7, v11

    if-gez v2, :cond_4

    return-void

    .line 113
    :cond_4
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_6

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v8

    if-lez v8, :cond_5

    const/16 v8, 0x2c

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_5
    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    goto :goto_2

    :cond_6
    const-string v4, "API_GetUserProgress.php"

    const-string v7, "u"

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsWeb;->user(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v8

    const-string v11, "i"

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v7, v8, v11, v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->params([Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-static {p0, v4, v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsWeb;->request(Landroid/content/Context;Ljava/lang/String;Ljava/util/Map;)Ljava/lang/Object;

    move-result-object v2

    .line 114
    instance-of v4, v2, Lorg/json/JSONObject;

    if-eqz v4, :cond_8

    move-object v4, v2

    check-cast v4, Lorg/json/JSONObject;

    invoke-virtual {v4}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v4

    :cond_7
    :goto_3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_9

    move-object v7, v2

    check-cast v7, Lorg/json/JSONObject;

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    if-eqz v7, :cond_7

    const-string v8, "NumAchieved"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v8

    const-string v11, "NumAchievedHardcore"

    invoke-virtual {v7, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v7

    invoke-static {v8, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    add-int/2addr v5, v7

    goto :goto_3

    .line 115
    :cond_8
    instance-of v4, v2, Lorg/json/JSONArray;

    if-eqz v4, :cond_b

    check-cast v2, Lorg/json/JSONArray;

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-nez v2, :cond_b

    :cond_9
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " unlocked\nLinked library games"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->account(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_a

    return-void

    :cond_a
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v4

    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-interface {v4, v0, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v10, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-interface {v0, v9, v3, v4}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$$ExternalSyntheticLambda1;

    invoke-direct {v0, p1, v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$$ExternalSyntheticLambda1;-><init>(Landroid/widget/TextView;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 116
    goto :goto_4

    .line 115
    :cond_b
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid progress response."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    .line 116
    :catch_1
    move-exception v0

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$$ExternalSyntheticLambda2;

    invoke-direct {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$$ExternalSyntheticLambda2;-><init>(Landroid/widget/TextView;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :goto_4
    return-void
.end method

.method private static libraryLinks(Landroid/content/Context;)Ljava/util/Map;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 25
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->libraryLinks:Ljava/util/Map;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    const-class v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->libraryLinks:Ljava/util/Map;

    if-eqz v1, :cond_1

    sget-object p0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->libraryLinks:Ljava/util/Map;

    monitor-exit v0

    return-object p0

    :cond_1
    new-instance v1, Ljava/util/LinkedHashMap;

    sget-object v2, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->VERIFIED:Ljava/util/Map;

    invoke-direct {v1, v2}, Ljava/util/LinkedHashMap;-><init>(Ljava/util/Map;)V

    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    const-string v3, "retroachievements_games.json"

    invoke-virtual {p0, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    :try_start_2
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    const/16 v4, 0x2000

    :try_start_3
    new-array v4, v4, [B

    :goto_0
    invoke-virtual {p0, v4}, Ljava/io/InputStream;->read([B)I

    move-result v5

    const/4 v6, -0x1

    const/4 v7, 0x0

    if-eq v5, v6, :cond_3

    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v6

    add-int/2addr v6, v5

    const/high16 v8, 0x40000

    if-gt v6, v8, :cond_2

    invoke-virtual {v3, v4, v7, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    :cond_2
    new-instance v4, Ljava/io/IOException;

    const-string v5, "Game index too large"

    invoke-direct {v4, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v4

    :cond_3
    new-instance v4, Lorg/json/JSONObject;

    const-string v5, "UTF-8"

    invoke-virtual {v3, v5}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v5, "retired"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    if-eqz v5, :cond_4

    move v6, v7

    :goto_1
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v6, v8, :cond_4

    invoke-virtual {v5, v6}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v1, v8, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_4
    const-string v5, "games"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    invoke-virtual {v4}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v5

    :cond_5
    :goto_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_6

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    const-string v8, "gameId"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v1, v6, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v8, "suppliedRomSupported"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_5

    const-string v8, "suppliedRomSupported"

    const/4 v9, 0x1

    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v8

    if-nez v8, :cond_5

    const-string v8, "unsupportedReason"

    const-string v9, "RetroAchievements is not supported for this ROM."

    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v2, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_2

    :cond_6
    :try_start_4
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    if-eqz p0, :cond_8

    :try_start_5
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    goto :goto_5

    :catchall_0
    move-exception v4

    :try_start_6
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v3

    :try_start_7
    invoke-virtual {v4, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw v4
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :catchall_2
    move-exception v3

    if-eqz p0, :cond_7

    :try_start_8
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    goto :goto_4

    :catchall_3
    move-exception p0

    :try_start_9
    invoke-virtual {v3, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_7
    :goto_4
    throw v3
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_0
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    :catch_0
    move-exception p0

    :cond_8
    :goto_5
    :try_start_a
    invoke-static {v2}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p0

    sput-object p0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->unsupportedRoms:Ljava/util/Map;

    invoke-static {v1}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p0

    sput-object p0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->libraryLinks:Ljava/util/Map;

    sget-object p0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->libraryLinks:Ljava/util/Map;

    monitor-exit v0

    return-object p0

    :catchall_4
    move-exception p0

    monitor-exit v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    throw p0
.end method

.method static mapped(Landroid/content/Context;Ljava/lang/String;)I
    .locals 2

    .line 26
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->libraryLinks(Landroid/content/Context;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    goto :goto_0

    :cond_0
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "game."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    :goto_0
    return p0
.end method

.method private static normal(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 47
    sget-object v0, Ljava/text/Normalizer$Form;->NFD:Ljava/text/Normalizer$Form;

    invoke-static {p0, v0}, Ljava/text/Normalizer;->normalize(Ljava/lang/CharSequence;Ljava/text/Normalizer$Form;)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "[^a-z0-9]"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static varargs params([Ljava/lang/String;)Ljava/util/Map;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 19
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    const/4 v1, 0x0

    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_0

    aget-object v2, p0, v1

    add-int/lit8 v3, v1, 0x1

    aget-object v3, p0, v3

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x2

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 17
    const-string v0, "pixelnavigator_achievement_views"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method private static property(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 18
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {v0, p1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    new-array v0, v1, [Ljava/lang/Object;

    invoke-virtual {p1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    const-string p0, ""

    return-object p0
.end method

.method private static readJson(Ljava/io/File;)Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 39
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/32 v2, 0x1000000

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    goto :goto_3

    :cond_0
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    new-instance p0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p0}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    const/16 v1, 0x4000

    :try_start_2
    new-array v1, v1, [B

    :goto_0
    invoke-virtual {v0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_1

    const/4 v3, 0x0

    invoke-virtual {p0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    :cond_1
    new-instance v1, Lorg/json/JSONTokener;

    const-string v2, "UTF-8"

    invoke-virtual {p0, v2}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/json/JSONTokener;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Lorg/json/JSONTokener;->nextValue()Ljava/lang/Object;

    move-result-object v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :try_start_4
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    return-object v1

    :catchall_0
    move-exception v1

    :try_start_5
    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    :try_start_6
    invoke-virtual {v1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception p0

    :try_start_7
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception v0

    :try_start_8
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p0
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0

    :cond_2
    :goto_3
    const/4 p0, 0x0

    return-object p0

    :catch_0
    move-exception p0

    new-instance p0, Ljava/io/IOException;

    const-string v0, "Saved achievements unavailable."

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static render(Landroid/app/Activity;Lorg/json/JSONObject;Landroid/widget/ListView;Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 4

    .line 95
    const-string v0, "rows"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    if-nez v0, :cond_0

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "unlocked"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " / "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " unlocked    "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "earned"

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "points"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " points"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p4}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string p4, ""

    goto :goto_0

    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    :goto_0
    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 96
    new-instance p1, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$2;

    invoke-direct {p1, v0, p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$2;-><init>(Lorg/json/JSONArray;Landroid/app/Activity;)V

    invoke-virtual {p2, p1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 102
    return-void
.end method

.method private static resolve(Landroid/content/Context;Ljava/lang/Object;)I
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 49
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "getId"

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->property(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->libraryLinks(Landroid/content/Context;)Ljava/util/Map;

    sget-object v3, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->unsupportedRoms:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_9

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->mapped(Landroid/content/Context;Ljava/lang/String;)I

    move-result v3

    const-string v4, "getSystemId"

    invoke-static {v1, v4}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->property(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->console(Ljava/lang/String;)I

    move-result v4

    .line 50
    if-nez v3, :cond_7

    if-lez v4, :cond_7

    invoke-static/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->cartridgeHash(Landroid/content/Context;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    const/4 v7, 0x1

    xor-int/2addr v6, v7

    invoke-static {v0, v4, v6}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->catalog(Landroid/content/Context;IZ)Lorg/json/JSONArray;

    move-result-object v6

    .line 51
    const/4 v8, 0x0

    move v9, v8

    move v10, v9

    :goto_0
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v11

    if-ge v9, v11, :cond_6

    invoke-virtual {v6, v9}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v11

    if-nez v11, :cond_0

    goto :goto_3

    .line 52
    :cond_0
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    const-string v13, "Title"

    if-nez v12, :cond_3

    const-string v12, "Hashes"

    invoke-virtual {v11, v12}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v12

    if-eqz v12, :cond_2

    move v14, v8

    move v15, v14

    :goto_1
    invoke-virtual {v12}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v14, v7, :cond_4

    invoke-virtual {v12, v14}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_1

    const/4 v15, 0x1

    :cond_1
    add-int/lit8 v14, v14, 0x1

    const/4 v7, 0x1

    goto :goto_1

    :cond_2
    move v15, v8

    goto :goto_2

    .line 53
    :cond_3
    invoke-virtual {v11, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->normal(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v12, "getDisplayName"

    invoke-static {v1, v12}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->property(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->normal(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v7, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    .line 54
    :cond_4
    :goto_2
    if-eqz v15, :cond_5

    invoke-virtual {v11, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v12, "[Subset"

    invoke-virtual {v7, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_5

    const-string v3, "ID"

    invoke-virtual {v11, v3, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    add-int/lit8 v10, v10, 0x1

    .line 51
    :cond_5
    :goto_3
    add-int/lit8 v9, v9, 0x1

    const/4 v7, 0x1

    goto :goto_0

    .line 55
    :cond_6
    const/4 v1, 0x1

    if-eq v10, v1, :cond_7

    move v3, v8

    .line 57
    :cond_7
    if-lez v3, :cond_8

    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "game."

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "console."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return v3

    :cond_8
    new-instance v0, Ljava/io/IOException;

    const-string v1, "No published achievement set was found for this game."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 49
    :cond_9
    new-instance v0, Ljava/io/IOException;

    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->unsupportedRoms:Ljava/util/Map;

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static sanitizeWeb(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 62
    move-object/from16 v0, p0

    const-string v1, "Achievements"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 63
    instance-of v3, v1, Lorg/json/JSONObject;

    if-eqz v3, :cond_1

    check-cast v1, Lorg/json/JSONObject;

    invoke-virtual {v1}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v3

    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    if-eqz v5, :cond_0

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 64
    :cond_1
    instance-of v3, v1, Lorg/json/JSONArray;

    if-eqz v3, :cond_b

    const/4 v3, 0x0

    :goto_1
    move-object v5, v1

    check-cast v5, Lorg/json/JSONArray;

    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v3, v6, :cond_3

    invoke-virtual {v5, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    if-eqz v5, :cond_2

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 66
    :cond_3
    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$$ExternalSyntheticLambda7;

    invoke-direct {v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$$ExternalSyntheticLambda7;-><init>()V

    invoke-static {v2, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 67
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    .line 68
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    const-string v9, "points"

    const-string v10, "unlocked"

    const-string v11, "Title"

    const-string v12, "title"

    const-string v13, "ID"

    const/4 v14, 0x3

    if-eqz v8, :cond_a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lorg/json/JSONObject;

    invoke-virtual {v8, v13}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v13

    if-lez v13, :cond_9

    const v15, 0x6052341

    if-ge v13, v15, :cond_9

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-interface {v1, v15}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_9

    const-string v15, "Flags"

    invoke-virtual {v8, v15, v14}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v15

    if-eq v15, v14, :cond_4

    move-object/from16 v16, v1

    move-object/from16 v17, v2

    goto/16 :goto_6

    :cond_4
    const-string v14, "DateEarnedHardcore"

    invoke-static {v8, v14}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->date(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v14

    if-nez v14, :cond_6

    const-string v15, "DateEarned"

    invoke-static {v8, v15}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->date(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_5

    goto :goto_3

    :cond_5
    const/4 v15, 0x0

    goto :goto_4

    :cond_6
    :goto_3
    const/4 v15, 0x1

    :goto_4
    const-string v4, "Points"

    invoke-virtual {v8, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    if-eqz v15, :cond_7

    add-int/lit8 v5, v5, 0x1

    add-int/2addr v7, v4

    :cond_7
    add-int/2addr v6, v4

    .line 69
    move-object/from16 v16, v1

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    move-object/from16 v17, v2

    const-string v2, "id"

    invoke-virtual {v1, v2, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v8, v11}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v12, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "Description"

    const-string v11, ""

    invoke-virtual {v8, v2, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v12, "description"

    invoke-virtual {v1, v12, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v1, v9, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "TrueRatio"

    invoke-virtual {v8, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_8

    invoke-virtual {v8, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    goto :goto_5

    :cond_8
    const/4 v2, -0x1

    :goto_5
    const-string v4, "retroPoints"

    invoke-virtual {v1, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "BadgeName"

    invoke-virtual {v8, v2, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v4, "badge"

    invoke-virtual {v1, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "NumAwarded"

    invoke-virtual {v8, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    const-string v4, "awarded"

    invoke-virtual {v1, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "NumAwardedHardcore"

    invoke-virtual {v8, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    const-string v4, "awardedHardcore"

    invoke-virtual {v1, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "NumDistinctPlayers"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    const-string v4, "players"

    invoke-virtual {v1, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v1, v10, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "hardcore"

    invoke-virtual {v1, v2, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v3, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 70
    move-object/from16 v1, v16

    move-object/from16 v2, v17

    goto/16 :goto_2

    .line 68
    :cond_9
    move-object/from16 v16, v1

    move-object/from16 v17, v2

    :goto_6
    move-object/from16 v1, v16

    move-object/from16 v2, v17

    goto/16 :goto_2

    .line 71
    :cond_a
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "format"

    invoke-virtual {v1, v2, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "gameId"

    invoke-virtual {v0, v13}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v1, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v11}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v12, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "rows"

    invoke-virtual {v0, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0, v10, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0, v9, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "earned"

    invoke-virtual {v0, v1, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "fetched"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0

    .line 65
    :cond_b
    new-instance v0, Lorg/json/JSONException;

    const-string v1, "Achievement list missing"

    invoke-direct {v0, v1}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static shortSystem(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 21
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    :cond_0
    goto :goto_0

    :sswitch_0
    const-string v0, "game_boy_advance"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_1

    :sswitch_1
    const-string v0, "playstation"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    goto :goto_1

    :sswitch_2
    const-string v0, "playstation_2"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x3

    goto :goto_1

    :sswitch_3
    const-string v0, "game_boy"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_1

    :goto_0
    const/4 v0, -0x1

    :goto_1
    packed-switch v0, :pswitch_data_0

    return-object p0

    :pswitch_0
    const-string p0, "ps2"

    return-object p0

    :pswitch_1
    const-string p0, "ps1"

    return-object p0

    :pswitch_2
    const-string p0, "gbc"

    return-object p0

    :pswitch_3
    const-string p0, "gba"

    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x696e5001 -> :sswitch_3
        -0x26ca0cd -> :sswitch_2
        0x9523380 -> :sswitch_1
        0x36ba9042 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static show(Landroid/app/Activity;Ljava/lang/Object;)Landroid/app/Dialog;
    .locals 1

    .line 73
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->show(Landroid/app/Activity;Ljava/lang/Object;Z)Landroid/app/Dialog;

    move-result-object p0

    return-object p0
.end method

.method private static show(Landroid/app/Activity;Ljava/lang/Object;Z)Landroid/app/Dialog;
    .locals 18

    .line 76
    move-object/from16 v10, p0

    move-object/from16 v7, p1

    new-instance v11, Landroid/app/Dialog;

    invoke-direct {v11, v10}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    invoke-virtual {v11, v0}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    new-instance v12, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v12}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    new-instance v3, Ljava/util/concurrent/atomic/AtomicInteger;

    const-string v1, "getId"

    invoke-static {v7, v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->property(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v10, v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->mapped(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    invoke-direct {v3, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    .line 77
    new-instance v13, Landroid/widget/LinearLayout;

    invoke-direct {v13, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const-string v1, "achievement_view"

    invoke-virtual {v13, v1}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0x12

    invoke-static {v10, v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->dp(Landroid/content/Context;I)I

    move-result v2

    const/16 v4, 0xe

    invoke-static {v10, v4}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-static {v10, v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->dp(Landroid/content/Context;I)I

    move-result v5

    const/16 v6, 0xc

    invoke-static {v10, v6}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->dp(Landroid/content/Context;I)I

    move-result v8

    invoke-virtual {v13, v2, v4, v5, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/16 v2, 0x18

    invoke-static {v2, v2, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    invoke-virtual {v13, v4}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 78
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v5, 0x10

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    const-string v5, "getDisplayName"

    invoke-static {v7, v5}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->property(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/16 v8, 0x14

    const/4 v14, -0x1

    invoke-static {v10, v5, v8, v14}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->text(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v8

    const/4 v15, 0x2

    invoke-virtual {v8, v15}, Landroid/widget/TextView;->setMaxLines(I)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, 0x0

    const/4 v0, -0x2

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-direct {v5, v9, v0, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v8, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v0, "CLOSE"

    const/16 v5, 0xd

    invoke-static {v10, v0, v5, v14}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->text(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    invoke-static {v10, v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->dp(Landroid/content/Context;I)I

    move-result v1

    const/16 v2, 0xa

    invoke-static {v10, v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-static {v10, v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v0, v1, v6, v9, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$$ExternalSyntheticLambda10;

    invoke-direct {v1, v11}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$$ExternalSyntheticLambda10;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v13, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 79
    const-string v0, "Visit game page"

    const v1, -0xe56001

    invoke-static {v10, v0, v5, v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->text(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v6

    const-string v0, "achievement_game_page"

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    const/4 v0, 0x6

    invoke-static {v10, v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->dp(Landroid/content/Context;I)I

    move-result v0

    const/4 v1, 0x4

    invoke-static {v10, v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v6, v9, v0, v9, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$$ExternalSyntheticLambda11;

    invoke-direct {v0, v3, v10}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$$ExternalSyntheticLambda11;-><init>(Ljava/util/concurrent/atomic/AtomicInteger;Landroid/app/Activity;)V

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v9

    :goto_0
    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setEnabled(Z)V

    invoke-virtual {v13, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 80
    const-string v0, "Loading achievements..."

    const v1, -0x594b3b

    invoke-static {v10, v0, v5, v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->text(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    const-string v0, "achievement_progress"

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    const/4 v0, 0x5

    invoke-static {v10, v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->dp(Landroid/content/Context;I)I

    move-result v0

    const/16 v4, 0x8

    invoke-static {v10, v4}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-virtual {v2, v9, v0, v9, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v13, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 81
    new-instance v5, Landroid/widget/ListView;

    invoke-direct {v5, v10}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    const-string v0, "achievement_rows"

    invoke-virtual {v5, v0}, Landroid/widget/ListView;->setTag(Ljava/lang/Object;)V

    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    const v1, -0xe7e7e8

    invoke-direct {v0, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v5, v0}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    invoke-static {v10, v4}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->dp(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {v5, v0}, Landroid/widget/ListView;->setDividerHeight(I)V

    invoke-virtual {v5, v1}, Landroid/widget/ListView;->setBackgroundColor(I)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v14, v9, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v13, v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 82
    const-string v0, "Account status comes from RetroAchievements. RetroArch handles earning achievements."

    const/16 v1, 0xb

    const v4, -0x594b3b

    invoke-static {v10, v0, v1, v4}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->text(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    const/4 v15, 0x7

    invoke-static {v10, v15}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v9, v1, v9, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 83
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const-string v1, "REFRESH"

    const v4, -0xef3d13

    const/16 v14, 0xd

    invoke-static {v10, v1, v14, v4}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->text(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    const/16 v15, 0xc

    invoke-static {v10, v15}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->dp(Landroid/content/Context;I)I

    move-result v4

    const/16 v15, 0x18

    invoke-static {v10, v15}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->dp(Landroid/content/Context;I)I

    move-result v15

    invoke-virtual {v1, v9, v4, v15, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v4, "LINK WEB API"

    const v15, -0xef3d13

    invoke-static {v10, v4, v14, v15}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->text(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v14

    const/16 v4, 0xc

    invoke-static {v10, v4}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {v14, v9, v4, v9, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v0, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 84
    new-instance v15, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$$ExternalSyntheticLambda12;

    move-object v0, v15

    move-object v9, v1

    move-object/from16 v4, p0

    move-object/from16 v16, v5

    move-object v5, v12

    move-object/from16 v17, v6

    move-object/from16 v6, v16

    move-object/from16 v7, p1

    move-object/from16 v16, v11

    move-object v11, v9

    move-object/from16 v9, v17

    invoke-direct/range {v0 .. v9}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$$ExternalSyntheticLambda12;-><init>(Landroid/widget/TextView;Landroid/widget/TextView;Ljava/util/concurrent/atomic/AtomicInteger;Landroid/app/Activity;Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/widget/ListView;Ljava/lang/Object;Landroid/widget/TextView;Landroid/widget/TextView;)V

    .line 91
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$$ExternalSyntheticLambda13;

    invoke-direct {v0, v15}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$$ExternalSyntheticLambda13;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v11, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$$ExternalSyntheticLambda14;

    invoke-direct {v0, v10, v12, v15}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$$ExternalSyntheticLambda14;-><init>(Landroid/app/Activity;Ljava/util/concurrent/atomic/AtomicBoolean;Ljava/lang/Runnable;)V

    invoke-virtual {v14, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 92
    move-object/from16 v0, v16

    invoke-virtual {v0, v13}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$$ExternalSyntheticLambda15;

    invoke-direct {v1, v12}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$$ExternalSyntheticLambda15;-><init>(Ljava/util/concurrent/atomic/AtomicBoolean;)V

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/PopupTheme;->show(Landroid/app/Dialog;)V

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    if-eqz p2, :cond_1

    const/16 v2, 0x11

    const/4 v3, 0x7

    const/4 v4, 0x2

    invoke-static {v4, v3, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v5

    invoke-virtual {v13, v5}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    new-instance v5, Landroid/graphics/drawable/ColorDrawable;

    invoke-static {v4, v3, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-direct {v5, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v1, v5}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/Window;->setDimAmount(F)V

    const/16 v2, 0x400

    invoke-virtual {v1, v2}, Landroid/view/Window;->addFlags(I)V

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v2

    const/16 v3, 0x1006

    invoke-virtual {v2, v3}, Landroid/view/View;->setSystemUiVisibility(I)V

    const/4 v2, -0x1

    invoke-virtual {v1, v2, v2}, Landroid/view/Window;->setLayout(II)V

    goto :goto_1

    :cond_1
    const/16 v2, 0x398

    invoke-static {v10, v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->widthPixels:I

    const/16 v4, 0x20

    invoke-static {v10, v4}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->dp(Landroid/content/Context;I)I

    move-result v4

    sub-int/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->heightPixels:I

    const/16 v4, 0x30

    invoke-static {v10, v4}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->dp(Landroid/content/Context;I)I

    move-result v4

    sub-int/2addr v3, v4

    invoke-virtual {v1, v2, v3}, Landroid/view/Window;->setLayout(II)V

    :goto_1
    invoke-interface {v15}, Ljava/lang/Runnable;->run()V

    return-object v0
.end method

.method public static showInGame(Landroid/app/Activity;Ljava/lang/Object;)Landroid/app/Dialog;
    .locals 1

    .line 74
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->show(Landroid/app/Activity;Ljava/lang/Object;Z)Landroid/app/Dialog;

    move-result-object p0

    return-object p0
.end method

.method public static summary(Landroid/app/Activity;Landroid/widget/TextView;)V
    .locals 2

    .line 112
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsWeb;->linked(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string p0, "LINK WEB API"

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_0
    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "Loading..."

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->WORKER:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$$ExternalSyntheticLambda9;-><init>(Landroid/app/Activity;Landroid/widget/TextView;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 117
    return-void
.end method

.method private static text(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;
    .locals 1

    .line 118
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    int-to-float p0, p2

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    return-object v0
.end method

.method static unsupportedRom(Landroid/content/Context;Ljava/lang/Object;)Z
    .locals 1

    .line 27
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->libraryLinks(Landroid/content/Context;)Ljava/util/Map;

    sget-object p0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->unsupportedRoms:Ljava/util/Map;

    const-string v0, "getId"

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->property(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private static writeJson(Ljava/io/File;Ljava/lang/Object;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 40
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".tmp"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v2, "UTF-8"

    invoke-virtual {p1, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/io/FileOutputStream;->write([B)V

    invoke-virtual {v1}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/FileDescriptor;->sync()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    invoke-virtual {v0, p0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p0

    if-eqz p0, :cond_0

    return-void

    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Could not save achievements."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :catchall_0
    move-exception p0

    :try_start_1
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
.end method
