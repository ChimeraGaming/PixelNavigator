.class public final Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;
.super Ljava/lang/Object;
.source "GameAssetPackManager.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Companion;,
        Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$HostedPackMismatchException;,
        Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$HostedRange;,
        Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallCancelledException;,
        Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;,
        Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;,
        Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nGameAssetPackManager.kt\nKotlin\n*S Kotlin\n*F\n+ 1 GameAssetPackManager.kt\ncom/chimeragaming/pixelnavigator/assets/GameAssetPackManager\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 4 _Sequences.kt\nkotlin/sequences/SequencesKt___SequencesKt\n+ 5 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n*L\n1#1,543:1\n1#2:544\n1557#3:545\n1628#3,3:546\n1557#3:549\n1628#3,3:550\n1557#3:553\n1628#3,3:554\n1863#3,2:557\n1863#3,2:559\n1863#3,2:561\n1863#3,2:563\n1755#3,3:565\n1782#3,4:568\n1317#4,2:572\n1272#4,3:574\n1272#4,3:577\n13409#5,2:580\n*S KotlinDebug\n*F\n+ 1 GameAssetPackManager.kt\ncom/chimeragaming/pixelnavigator/assets/GameAssetPackManager\n*L\n153#1:545\n153#1:546,3\n157#1:549\n157#1:550,3\n179#1:553\n179#1:554,3\n186#1:557,2\n191#1:559,2\n204#1:561,2\n370#1:563,2\n417#1:565,3\n456#1:568,4\n477#1:572,2\n491#1:574,3\n494#1:577,3\n501#1:580,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0088\u0001\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0010\t\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0018\n\u0002\u0018\u0002\n\u0002\u0008\u0008\u0018\u0000 M2\u00020\u0001:\u0007HIJKLMNB\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0016\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000fJ\u0016\u0010\u0010\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000fJ \u0010\u0011\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0012\u001a\u00020\u0013H\u0002J \u0010\u0014\u001a\u00020\u00152\u0006\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0016\u001a\u00020\u000bH\u0002JD\u0010\u0017\u001a\u00020\u00182\u0006\u0010\u000c\u001a\u00020\r2\u0006\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\u001b\u001a\u00020\u00182\u0012\u0010\u001c\u001a\u000e\u0012\u0004\u0012\u00020\u001e\u0012\u0004\u0012\u00020\u001f0\u001d2\u0006\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0016\u001a\u00020\u000bH\u0002J\u0018\u0010 \u001a\u00020\u001e2\u0006\u0010\u0019\u001a\u00020\u001a2\u0006\u0010!\u001a\u00020\"H\u0002J$\u0010#\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\u000b2\u0012\u0010$\u001a\u000e\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00180&0%H\u0002J\u0012\u0010\'\u001a\u0004\u0018\u00010(2\u0006\u0010)\u001a\u00020*H\u0002J\u0018\u0010+\u001a\u00020\u001f2\u0006\u0010)\u001a\u00020*2\u0006\u0010,\u001a\u00020\"H\u0002J \u0010-\u001a\u00020.2\u0006\u0010\u000c\u001a\u00020\r2\u0006\u0010\u0019\u001a\u00020\u001a2\u0006\u0010/\u001a\u00020\u001fH\u0002J\u0018\u00100\u001a\u00020\u00132\u0006\u00101\u001a\u00020\u00182\u0006\u0010\u0019\u001a\u00020\u001aH\u0002J\u0018\u00102\u001a\u00020\u00152\u0006\u00101\u001a\u00020\u00182\u0006\u0010\u0019\u001a\u00020\u001aH\u0002J \u00103\u001a\u00020\u00152\u0006\u00104\u001a\u00020\u00182\u0006\u00105\u001a\u00020\u00182\u0006\u0010\u0019\u001a\u00020\u001aH\u0002J\u0010\u00106\u001a\u00020\u00152\u0006\u00104\u001a\u00020\u0018H\u0002J<\u00107\u001a\u00020\u00152\u0006\u0010\u000c\u001a\u00020\r2\u0006\u0010\u0019\u001a\u00020\u001a2\u0006\u00108\u001a\u00020\u001f2\u0012\u0010\u001c\u001a\u000e\u0012\u0004\u0012\u00020\u001e\u0012\u0004\u0012\u00020\u001f0\u001d2\u0006\u0010\u000e\u001a\u00020\u000fH\u0002J \u00109\u001a\u00020\u00152\u0006\u0010\u0019\u001a\u00020\u001a2\u0006\u0010:\u001a\u00020\u00182\u0006\u0010;\u001a\u00020\u0018H\u0002J\u001e\u0010<\u001a\u00020\u00152\u0006\u0010;\u001a\u00020\u00182\u000c\u0010=\u001a\u0008\u0012\u0004\u0012\u00020\u00180%H\u0002J\u0010\u0010>\u001a\u00020\u00152\u0006\u0010?\u001a\u00020\u0018H\u0002J\u0010\u0010@\u001a\u00020\u001e2\u0006\u00101\u001a\u00020\u0018H\u0002J(\u0010A\u001a\u00020\u00152\u0006\u0010\u000e\u001a\u00020\u000f2\u0006\u0010B\u001a\u00020\u001f2\u0006\u0010C\u001a\u00020\u001f2\u0006\u0010D\u001a\u00020\u001eH\u0002J\u0018\u0010E\u001a\u00020\u00152\u0006\u0010\u000e\u001a\u00020\u000f2\u0006\u0010F\u001a\u00020GH\u0002R\u0018\u0010\u0002\u001a\n \u0006*\u0004\u0018\u00010\u00030\u0003X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u0007R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006O"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;",
        "",
        "context",
        "Landroid/content/Context;",
        "<init>",
        "(Landroid/content/Context;)V",
        "kotlin.jvm.PlatformType",
        "Landroid/content/Context;",
        "mainHandler",
        "Landroid/os/Handler;",
        "install",
        "Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;",
        "pack",
        "Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;",
        "listener",
        "Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;",
        "repair",
        "startInstall",
        "forceDownload",
        "",
        "installLocked",
        "",
        "task",
        "downloadShard",
        "Ljava/io/File;",
        "shard",
        "Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;",
        "cache",
        "shardProgress",
        "Ljava/util/concurrent/ConcurrentHashMap;",
        "",
        "",
        "downloadUrl",
        "attempt",
        "",
        "stopShardTasks",
        "futures",
        "",
        "Ljava/util/concurrent/Future;",
        "hostedRange",
        "Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$HostedRange;",
        "connection",
        "Ljava/net/HttpURLConnection;",
        "hostedTotalBytes",
        "responseCode",
        "hostedPackMismatch",
        "Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$HostedPackMismatchException;",
        "hostedBytes",
        "verifyShard",
        "file",
        "verifyHostedRepack",
        "finishPartial",
        "partial",
        "completed",
        "resetPartial",
        "updateProgress",
        "shardBytes",
        "extractAsset",
        "archive",
        "destination",
        "verifyInstalledFiles",
        "archives",
        "pruneSupersededVersions",
        "active",
        "sha256",
        "postProgress",
        "downloaded",
        "total",
        "message",
        "postStage",
        "stage",
        "Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;",
        "Stage",
        "Listener",
        "InstallTask",
        "InstallCancelledException",
        "HostedPackMismatchException",
        "Companion",
        "HostedRange",
        "app_debug"
    }
    k = 0x1
    mv = {
        0x2,
        0x0,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field private static final CONTENT_RANGE:Lkotlin/text/Regex;

.field private static final Companion:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Companion;

.field public static final DOWNLOAD_ATTEMPTS:I = 0x6
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final EXTRACTION_TASK_TIMEOUT_MINUTES:J = 0x4L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MIN_HOSTED_REPACK_DRIFT_BYTES:J = 0x100000L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final SHARD_TASK_TIMEOUT_MINUTES:J = 0x8L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final WORKER_STOP_TIMEOUT_SECONDS:J = 0x5L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final installLocks:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/util/concurrent/locks/ReentrantLock;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final context:Landroid/content/Context;

.field private final mainHandler:Landroid/os/Handler;


# direct methods
.method public static synthetic $r8$lambda$3mqN-F0URFTWrwKVsho92jqldx4(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;Ljava/io/File;Ljava/io/File;)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->installLocked$lambda$12$lambda$11(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;Ljava/io/File;Ljava/io/File;)V

    return-void
.end method

.method public static synthetic $r8$lambda$9OoDZNnsdMMmCYqLKPSomaRS4Rs(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->postStage$lambda$40(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;)V

    return-void
.end method

.method public static synthetic $r8$lambda$GWASqzpASqDlDJXF_e3XbrTkuGk(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;)V
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->startInstall$lambda$5$lambda$2(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;)V

    return-void
.end method

.method public static synthetic $r8$lambda$MA5VNo26HSTXGOL9hfrbHSY-xA4(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;Z)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->startInstall$lambda$5(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$TXeoz31vHzPHxhMzJG3JKeu5O44(Lkotlin/jvm/functions/Function1;Ljava/lang/Object;)Ljava/util/concurrent/locks/ReentrantLock;
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->startInstall$lambda$5$lambda$1(Lkotlin/jvm/functions/Function1;Ljava/lang/Object;)Ljava/util/concurrent/locks/ReentrantLock;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$VLsHSzOhjiX7eHWqsUUKQ7TZTiQ(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;Ljava/io/File;Ljava/util/concurrent/ConcurrentHashMap;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;)Ljava/io/File;
    .locals 0

    invoke-static/range {p0 .. p6}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->installLocked$lambda$9$lambda$8(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;Ljava/io/File;Ljava/util/concurrent/ConcurrentHashMap;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;)Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$VWvLBtWEnBeZc1uEUTBmcbLO3Fw(Ljava/util/zip/ZipEntry;)Z
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->verifyHostedRepack$lambda$24$lambda$23$lambda$22(Ljava/util/zip/ZipEntry;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$lcjPoObZgobKr8RqrFgcJTR2G2g(Ljava/lang/Throwable;)Ljava/lang/Throwable;
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->startInstall$lambda$5$lambda$3(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$qZhQBpbs-9zqDdDEX_CfywnG-MY(B)Ljava/lang/CharSequence;
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->sha256$lambda$38(B)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$t3qOYL3WQo8O0VAf5XT9nH08Q4o(Ljava/lang/String;)Ljava/util/concurrent/locks/ReentrantLock;
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->startInstall$lambda$5$lambda$0(Ljava/lang/String;)Ljava/util/concurrent/locks/ReentrantLock;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$toV2AFROyEllCZhcZ6LkaibPOLM(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;JJLjava/lang/String;)V
    .locals 0

    invoke-static/range {p0 .. p5}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->postProgress$lambda$39(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;JJLjava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$x7hlK04W_dzaeY_cyWguvguqrAg(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->startInstall$lambda$5$lambda$4(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;Ljava/lang/String;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->Companion:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Companion;

    .line 533
    new-instance v0, Lkotlin/text/Regex;

    const-string v1, "bytes\\s+(\\d+)-(\\d+)/(\\d+)"

    sget-object v2, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v0, v1, v2}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->CONTENT_RANGE:Lkotlin/text/Regex;

    .line 534
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->installLocks:Ljava/util/concurrent/ConcurrentHashMap;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 83
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->context:Landroid/content/Context;

    .line 84
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->mainHandler:Landroid/os/Handler;

    .line 20
    return-void
.end method

.method public static final synthetic access$getCONTENT_RANGE$cp()Lkotlin/text/Regex;
    .locals 1

    .line 20
    sget-object v0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->CONTENT_RANGE:Lkotlin/text/Regex;

    return-object v0
.end method

.method public static final synthetic access$getInstallLocks$cp()Ljava/util/concurrent/ConcurrentHashMap;
    .locals 1

    .line 20
    sget-object v0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->installLocks:Ljava/util/concurrent/ConcurrentHashMap;

    return-object v0
.end method

.method private final downloadShard(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;Ljava/io/File;Ljava/util/concurrent/ConcurrentHashMap;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;)Ljava/io/File;
    .locals 42
    .param p1, "pack"    # Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;
    .param p2, "shard"    # Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;
    .param p3, "cache"    # Ljava/io/File;
    .param p4, "shardProgress"    # Ljava/util/concurrent/ConcurrentHashMap;
    .param p5, "listener"    # Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;
    .param p6, "task"    # Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;",
            "Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;",
            "Ljava/io/File;",
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;",
            "Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;",
            "Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;",
            ")",
            "Ljava/io/File;"
        }
    .end annotation

    .line 218
    move-object/from16 v13, p0

    move-object/from16 v14, p2

    move-object/from16 v15, p3

    move-object/from16 v12, p6

    const-string v11, "no-cache"

    new-instance v0, Ljava/io/File;

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v15, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v9, v0

    .line 219
    .local v9, "completed":Ljava/io/File;
    invoke-virtual {v9}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 220
    :cond_0
    move-object v0, v13
    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->context:Landroid/content/Context;
    move-object/from16 v1, p1
    move-object/from16 v2, p2
    invoke-static {v0, v1, v2, v9}, Lcom/chimeragaming/pixelnavigator/ui/LocalGameAssetShard;->stage(Landroid/content/Context;Ljava/lang/Object;Ljava/lang/Object;Ljava/io/File;)Z

    invoke-direct {v13, v9, v14}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->verifyShard(Ljava/io/File;Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 221
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;->getBytes()J

    move-result-wide v4

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v6, p4

    move-object/from16 v7, p5

    invoke-direct/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->updateProgress(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;JLjava/util/concurrent/ConcurrentHashMap;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;)V

    .line 222
    return-object v9

    .line 224
    :cond_1
    invoke-virtual {v9}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-direct {v13, v9}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->resetPartial(Ljava/io/File;)V

    .line 225
    :cond_2
    new-instance v0, Ljava/io/File;

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;->getName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".partial"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v15, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v10, v0

    .line 226
    .local v10, "partial":Ljava/io/File;
    const/4 v0, 0x0

    .line 227
    .local v0, "lastError":Ljava/lang/Object;
    move-object/from16 v16, v0

    const/4 v7, 0x0

    .end local v0    # "lastError":Ljava/lang/Object;
    .local v16, "lastError":Ljava/lang/Object;
    :goto_0
    const/4 v0, 0x6

    if-ge v7, v0, :cond_1e

    move v6, v7

    .local v6, "attempt":I
    const/16 v17, 0x0

    .line 228
    .local v17, "$i$a$-repeat-GameAssetPackManager$downloadShard$1":I
    invoke-virtual/range {p6 .. p6}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;->ensureActive$app_debug()V

    .line 229
    nop

    .line 230
    const-wide/16 v0, 0x0

    .local v0, "expectedBytes":J
    const/4 v4, 0x1

    :try_start_0
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;->getBytes()J

    move-result-wide v2

    move-wide/from16 v18, v2

    .line 231
    .end local v0    # "expectedBytes":J
    .local v18, "expectedBytes":J
    const/16 v20, 0x0

    .line 232
    .local v20, "hostedRepack":Z
    nop

    .line 233
    invoke-virtual {v10}, Ljava/io/File;->length()J

    move-result-wide v0

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;->getBytes()J

    move-result-wide v2
    :try_end_0
    .catch Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallCancelledException; {:try_start_0 .. :try_end_0} :catch_1d
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1c
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1b

    cmp-long v0, v0, v2

    if-nez v0, :cond_3

    :try_start_1
    invoke-direct {v13, v10, v14}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->verifyShard(Ljava/io/File;Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 234
    invoke-direct {v13, v10, v9, v14}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->finishPartial(Ljava/io/File;Ljava/io/File;Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;)V

    .line 235
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;->getBytes()J

    move-result-wide v21
    :try_end_1
    .catch Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallCancelledException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move v8, v4

    move-wide/from16 v4, v21

    move v8, v6

    .end local v6    # "attempt":I
    .local v8, "attempt":I
    move-object/from16 v6, p4

    move/from16 v22, v7

    move-object/from16 v7, p5

    :try_start_2
    invoke-direct/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->updateProgress(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;JLjava/util/concurrent/ConcurrentHashMap;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;)V
    :try_end_2
    .catch Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallCancelledException; {:try_start_2 .. :try_end_2} :catch_5
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_4
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_3

    .line 236
    return-object v9

    .line 338
    .end local v8    # "attempt":I
    .end local v18    # "expectedBytes":J
    .end local v20    # "hostedRepack":Z
    .restart local v6    # "attempt":I
    :catch_0
    move-exception v0

    move v8, v6

    move/from16 v22, v7

    move-object/from16 v40, v11

    const/16 v23, 0x1

    const/16 v29, 0x0

    move v11, v8

    move-object v8, v10

    move-object v10, v12

    .end local v6    # "attempt":I
    .restart local v8    # "attempt":I
    goto/16 :goto_15

    .line 335
    .end local v8    # "attempt":I
    .restart local v6    # "attempt":I
    :catch_1
    move-exception v0

    move v8, v6

    move v11, v8

    move-object v8, v10

    move-object v10, v12

    .end local v6    # "attempt":I
    .restart local v8    # "attempt":I
    goto/16 :goto_17

    .line 333
    .end local v8    # "attempt":I
    .restart local v6    # "attempt":I
    :catch_2
    move-exception v0

    move v8, v6

    move v11, v8

    move-object v8, v10

    move-object v10, v12

    .end local v6    # "attempt":I
    .restart local v8    # "attempt":I
    goto/16 :goto_18

    .line 233
    .end local v8    # "attempt":I
    .restart local v6    # "attempt":I
    .restart local v18    # "expectedBytes":J
    .restart local v20    # "hostedRepack":Z
    :cond_3
    move v8, v6

    move/from16 v22, v7

    .line 238
    .end local v6    # "attempt":I
    .restart local v8    # "attempt":I
    :try_start_3
    invoke-virtual {v10}, Ljava/io/File;->length()J

    move-result-wide v0

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;->getBytes()J

    move-result-wide v2
    :try_end_3
    .catch Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallCancelledException; {:try_start_3 .. :try_end_3} :catch_1a
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_19
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_18

    cmp-long v0, v0, v2

    if-ltz v0, :cond_4

    :try_start_4
    invoke-direct {v13, v10}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->resetPartial(Ljava/io/File;)V
    :try_end_4
    .catch Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallCancelledException; {:try_start_4 .. :try_end_4} :catch_5
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_4} :catch_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_3

    goto :goto_1

    .line 338
    .end local v18    # "expectedBytes":J
    .end local v20    # "hostedRepack":Z
    :catch_3
    move-exception v0

    move-object/from16 v40, v11

    const/16 v23, 0x1

    const/16 v29, 0x0

    move v11, v8

    move-object v8, v10

    move-object v10, v12

    goto/16 :goto_15

    .line 335
    :catch_4
    move-exception v0

    move v11, v8

    move-object v8, v10

    move-object v10, v12

    goto/16 :goto_17

    .line 333
    :catch_5
    move-exception v0

    move v11, v8

    move-object v8, v10

    move-object v10, v12

    goto/16 :goto_18

    .line 241
    .restart local v18    # "expectedBytes":J
    .restart local v20    # "hostedRepack":Z
    :cond_4
    :goto_1
    :try_start_5
    invoke-virtual {v10}, Ljava/io/File;->length()J

    move-result-wide v0
    :try_end_5
    .catch Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallCancelledException; {:try_start_5 .. :try_end_5} :catch_1a
    .catch Ljava/lang/InterruptedException; {:try_start_5 .. :try_end_5} :catch_19
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_18

    move-wide v6, v0

    .line 242
    .local v6, "existing":J
    const/4 v1, 0x0

    .line 243
    .local v1, "connection":Ljava/net/HttpURLConnection;
    nop

    .line 244
    :try_start_6
    new-instance v0, Ljava/net/URL;

    invoke-direct {v13, v14, v8}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->downloadUrl(Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    const-string v2, "null cannot be cast to non-null type java.net.HttpURLConnection"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/net/HttpURLConnection;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_16

    move-object v2, v0

    .local v2, "$this$downloadShard_u24lambda_u2418_u24lambda_u2415":Ljava/net/HttpURLConnection;
    const/4 v3, 0x0

    .line 245
    .local v3, "$i$a$-apply-GameAssetPackManager$downloadShard$1$1":I
    const/4 v4, 0x1

    :try_start_7
    invoke-virtual {v2, v4}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_15

    .line 246
    const/4 v5, 0x0

    :try_start_8
    invoke-virtual {v2, v5}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_14

    .line 247
    const/16 v5, 0x3a98

    :try_start_9
    invoke-virtual {v2, v5}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 248
    const v5, 0xafc8

    invoke-virtual {v2, v5}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 249
    const-string v5, "User-Agent"
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_15

    :try_start_a
    const-string v4, "PixelNavigator-Android"

    invoke-virtual {v2, v5, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 250
    const-string v4, "Accept"

    const-string v5, "application/octet-stream"

    invoke-virtual {v2, v4, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 251
    const-string v4, "Accept-Encoding"

    const-string v5, "identity"

    invoke-virtual {v2, v4, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_16

    .line 252
    if-lez v8, :cond_5

    .line 256
    :try_start_b
    const-string v4, "Cache-Control"

    invoke-virtual {v2, v4, v11}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 257
    const-string v4, "Pragma"

    invoke-virtual {v2, v4, v11}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    goto :goto_2

    .line 309
    .end local v2    # "$this$downloadShard_u24lambda_u2418_u24lambda_u2415":Ljava/net/HttpURLConnection;
    .end local v3    # "$i$a$-apply-GameAssetPackManager$downloadShard$1$1":I
    :catchall_0
    move-exception v0

    move-wide/from16 v32, v6

    move-object/from16 v40, v11

    const/16 v23, 0x1

    const/16 v29, 0x0

    move v11, v8

    move-object v8, v10

    move-object v10, v12

    goto/16 :goto_13

    .line 259
    .restart local v2    # "$this$downloadShard_u24lambda_u2418_u24lambda_u2415":Ljava/net/HttpURLConnection;
    .restart local v3    # "$i$a$-apply-GameAssetPackManager$downloadShard$1$1":I
    :cond_5
    :goto_2
    const-wide/16 v4, 0x0

    cmp-long v24, v6, v4

    if-lez v24, :cond_6

    :try_start_c
    const-string v4, "Range"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_2

    move-object/from16 v26, v1

    .end local v1    # "connection":Ljava/net/HttpURLConnection;
    .local v26, "connection":Ljava/net/HttpURLConnection;
    :try_start_d
    const-string v1, "bytes="

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, "-"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v4, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_1

    goto :goto_3

    .line 309
    .end local v2    # "$this$downloadShard_u24lambda_u2418_u24lambda_u2415":Ljava/net/HttpURLConnection;
    .end local v3    # "$i$a$-apply-GameAssetPackManager$downloadShard$1$1":I
    :catchall_1
    move-exception v0

    move-wide/from16 v32, v6

    move-object/from16 v40, v11

    move-object/from16 v1, v26

    const/16 v23, 0x1

    const/16 v29, 0x0

    move v11, v8

    move-object v8, v10

    move-object v10, v12

    goto/16 :goto_13

    .end local v26    # "connection":Ljava/net/HttpURLConnection;
    .restart local v1    # "connection":Ljava/net/HttpURLConnection;
    :catchall_2
    move-exception v0

    move-object/from16 v26, v1

    move-wide/from16 v32, v6

    move-object/from16 v40, v11

    const/16 v23, 0x1

    const/16 v29, 0x0

    move v11, v8

    move-object v8, v10

    move-object v10, v12

    .end local v1    # "connection":Ljava/net/HttpURLConnection;
    .restart local v26    # "connection":Ljava/net/HttpURLConnection;
    goto/16 :goto_13

    .line 259
    .end local v26    # "connection":Ljava/net/HttpURLConnection;
    .restart local v1    # "connection":Ljava/net/HttpURLConnection;
    .restart local v2    # "$this$downloadShard_u24lambda_u2418_u24lambda_u2415":Ljava/net/HttpURLConnection;
    .restart local v3    # "$i$a$-apply-GameAssetPackManager$downloadShard$1$1":I
    :cond_6
    move-object/from16 v26, v1

    .line 260
    .end local v1    # "connection":Ljava/net/HttpURLConnection;
    .restart local v26    # "connection":Ljava/net/HttpURLConnection;
    :goto_3
    nop

    .line 244
    .end local v2    # "$this$downloadShard_u24lambda_u2418_u24lambda_u2415":Ljava/net/HttpURLConnection;
    .end local v3    # "$i$a$-apply-GameAssetPackManager$downloadShard$1$1":I
    move-object v3, v0

    .line 261
    .end local v26    # "connection":Ljava/net/HttpURLConnection;
    .local v3, "connection":Ljava/net/HttpURLConnection;
    :try_start_e
    invoke-virtual {v12, v3}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;->registerConnection$app_debug(Ljava/net/HttpURLConnection;)V

    .line 262
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->connect()V

    .line 263
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_13

    move v2, v0

    .line 264
    .local v2, "responseCode":I
    const/16 v0, 0x1a0

    if-ne v2, v0, :cond_8

    const-wide/16 v0, 0x0

    cmp-long v4, v6, v0

    if-lez v4, :cond_8

    .line 265
    :try_start_f
    invoke-direct {v13, v10}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->resetPartial(Ljava/io/File;)V

    .line 266
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;->getName()Ljava/lang/String;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "The server rejected a stale resume point for "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_3

    move-object/from16 v16, v0

    .line 267
    nop

    .line 309
    .end local v2    # "responseCode":I
    if-eqz v3, :cond_7

    move-object v0, v3

    .line 544
    .local v0, "p0":Ljava/net/HttpURLConnection;
    const/4 v1, 0x0

    .local v1, "$i$a$-let-GameAssetPackManager$downloadShard$1$3":I
    const/4 v4, 0x0

    .line 309
    .local v4, "$i$f$downloadShard$lambda$18$stub_for_inlining":I
    :try_start_10
    invoke-virtual {v12, v0}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;->releaseConnection$app_debug(Ljava/net/HttpURLConnection;)V
    :try_end_10
    .catch Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallCancelledException; {:try_start_10 .. :try_end_10} :catch_5
    .catch Ljava/lang/InterruptedException; {:try_start_10 .. :try_end_10} :catch_4
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_3

    .end local v0    # "p0":Ljava/net/HttpURLConnection;
    .end local v1    # "$i$a$-let-GameAssetPackManager$downloadShard$1$3":I
    .end local v4    # "$i$f$downloadShard$lambda$18$stub_for_inlining":I
    :cond_7
    move v0, v2

    .line 267
    .local v0, "responseCode":I
    move-object v8, v10

    move-object/from16 v40, v11

    move-object v10, v12

    const/16 v29, 0x0

    goto/16 :goto_16

    .line 309
    .end local v0    # "responseCode":I
    :catchall_3
    move-exception v0

    move-object v1, v3

    move-wide/from16 v32, v6

    move-object/from16 v40, v11

    const/16 v23, 0x1

    const/16 v29, 0x0

    move v11, v8

    move-object v8, v10

    move-object v10, v12

    goto/16 :goto_13

    .line 269
    .restart local v2    # "responseCode":I
    :cond_8
    const/16 v0, 0xc8

    if-gt v0, v2, :cond_9

    const/16 v0, 0x12c

    if-ge v2, v0, :cond_9

    const/4 v4, 0x1

    goto :goto_4

    :cond_9
    const/4 v4, 0x0

    :goto_4
    if-eqz v4, :cond_1b

    .line 272
    :try_start_11
    invoke-direct {v13, v3}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->hostedRange(Ljava/net/HttpURLConnection;)Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$HostedRange;

    move-result-object v0
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_13

    move-object/from16 v26, v0

    .line 273
    .local v26, "hostedRange":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$HostedRange;
    if-eqz v26, :cond_a

    :try_start_12
    invoke-virtual/range {v26 .. v26}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$HostedRange;->getTotal()J

    move-result-wide v0
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_3

    goto :goto_5

    :cond_a
    :try_start_13
    invoke-direct {v13, v3, v2}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->hostedTotalBytes(Ljava/net/HttpURLConnection;I)J

    move-result-wide v0
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_13

    :goto_5
    move-wide v4, v0

    .line 274
    .local v4, "hostedBytes":J
    const-wide/16 v0, 0x0

    cmp-long v27, v4, v0

    if-lez v27, :cond_c

    :try_start_14
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;->getBytes()J

    move-result-wide v0

    cmp-long v0, v4, v0

    if-eqz v0, :cond_c

    .line 275
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;->getBytes()J

    move-result-wide v0
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_5

    move-object/from16 v27, v3

    .end local v3    # "connection":Ljava/net/HttpURLConnection;
    .local v27, "connection":Ljava/net/HttpURLConnection;
    const/16 v3, 0xa

    move/from16 v29, v8

    move-object/from16 v28, v9

    .end local v8    # "attempt":I
    .end local v9    # "completed":Ljava/io/File;
    .local v28, "completed":Ljava/io/File;
    .local v29, "attempt":I
    int-to-long v8, v3

    :try_start_15
    div-long/2addr v0, v8

    const-wide/32 v8, 0x100000

    invoke-static {v8, v9, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    .line 276
    .local v0, "allowedDrift":J
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;->getBytes()J

    move-result-wide v8

    sub-long v8, v4, v8

    invoke-static {v8, v9}, Ljava/lang/Math;->abs(J)J

    move-result-wide v8
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_4

    cmp-long v3, v8, v0

    if-gtz v3, :cond_b

    .line 279
    move-wide/from16 v18, v4

    .line 280
    const/16 v20, 0x1

    move-object/from16 v9, p1

    goto :goto_6

    .line 277
    :cond_b
    move-object/from16 v9, p1

    :try_start_16
    invoke-direct {v13, v9, v14, v4, v5}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->hostedPackMismatch(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;J)Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$HostedPackMismatchException;

    move-result-object v3

    .end local v6    # "existing":J
    .end local v10    # "partial":Ljava/io/File;
    .end local v16    # "lastError":Ljava/lang/Object;
    .end local v17    # "$i$a$-repeat-GameAssetPackManager$downloadShard$1":I
    .end local v18    # "expectedBytes":J
    .end local v20    # "hostedRepack":Z
    .end local v27    # "connection":Ljava/net/HttpURLConnection;
    .end local v28    # "completed":Ljava/io/File;
    .end local v29    # "attempt":I
    .end local p1    # "pack":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;
    .end local p2    # "shard":Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;
    .end local p3    # "cache":Ljava/io/File;
    .end local p4    # "shardProgress":Ljava/util/concurrent/ConcurrentHashMap;
    .end local p5    # "listener":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;
    .end local p6    # "task":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;
    throw v3

    .line 309
    .end local v0    # "allowedDrift":J
    .end local v2    # "responseCode":I
    .end local v4    # "hostedBytes":J
    .end local v26    # "hostedRange":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$HostedRange;
    .restart local v6    # "existing":J
    .restart local v10    # "partial":Ljava/io/File;
    .restart local v16    # "lastError":Ljava/lang/Object;
    .restart local v17    # "$i$a$-repeat-GameAssetPackManager$downloadShard$1":I
    .restart local v18    # "expectedBytes":J
    .restart local v20    # "hostedRepack":Z
    .restart local v27    # "connection":Ljava/net/HttpURLConnection;
    .restart local v28    # "completed":Ljava/io/File;
    .restart local v29    # "attempt":I
    .restart local p1    # "pack":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;
    .restart local p2    # "shard":Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;
    .restart local p3    # "cache":Ljava/io/File;
    .restart local p4    # "shardProgress":Ljava/util/concurrent/ConcurrentHashMap;
    .restart local p5    # "listener":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;
    .restart local p6    # "task":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;
    :catchall_4
    move-exception v0

    move-object/from16 v9, p1

    goto :goto_7

    .end local v27    # "connection":Ljava/net/HttpURLConnection;
    .end local v28    # "completed":Ljava/io/File;
    .end local v29    # "attempt":I
    .restart local v3    # "connection":Ljava/net/HttpURLConnection;
    .restart local v8    # "attempt":I
    .restart local v9    # "completed":Ljava/io/File;
    :catchall_5
    move-exception v0

    move-object/from16 v27, v3

    move/from16 v29, v8

    move-object/from16 v28, v9

    move-object/from16 v9, p1

    move-wide/from16 v32, v6

    move-object v8, v10

    move-object/from16 v40, v11

    move-object v10, v12

    move-object/from16 v1, v27

    move-object/from16 v9, v28

    move/from16 v11, v29

    const/16 v23, 0x1

    const/16 v29, 0x0

    .end local v3    # "connection":Ljava/net/HttpURLConnection;
    .end local v8    # "attempt":I
    .end local v9    # "completed":Ljava/io/File;
    .restart local v27    # "connection":Ljava/net/HttpURLConnection;
    .restart local v28    # "completed":Ljava/io/File;
    .restart local v29    # "attempt":I
    goto/16 :goto_13

    .line 274
    .end local v27    # "connection":Ljava/net/HttpURLConnection;
    .end local v28    # "completed":Ljava/io/File;
    .end local v29    # "attempt":I
    .restart local v2    # "responseCode":I
    .restart local v3    # "connection":Ljava/net/HttpURLConnection;
    .restart local v4    # "hostedBytes":J
    .restart local v8    # "attempt":I
    .restart local v9    # "completed":Ljava/io/File;
    .restart local v26    # "hostedRange":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$HostedRange;
    :cond_c
    move-object/from16 v27, v3

    move/from16 v29, v8

    move-object/from16 v28, v9

    move-object/from16 v9, p1

    .line 282
    .end local v3    # "connection":Ljava/net/HttpURLConnection;
    .end local v8    # "attempt":I
    .end local v9    # "completed":Ljava/io/File;
    .restart local v27    # "connection":Ljava/net/HttpURLConnection;
    .restart local v28    # "completed":Ljava/io/File;
    .restart local v29    # "attempt":I
    :goto_6
    const/16 v0, 0xce

    if-ne v2, v0, :cond_e

    .line 283
    if-eqz v26, :cond_d

    invoke-virtual/range {v26 .. v26}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$HostedRange;->getStart()J

    move-result-wide v30

    cmp-long v1, v30, v6

    if-nez v1, :cond_d

    goto :goto_8

    .line 284
    :cond_d
    invoke-direct {v13, v10}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->resetPartial(Ljava/io/File;)V

    .line 285
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;->getName()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "The server returned an invalid resume range for "

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v6    # "existing":J
    .end local v10    # "partial":Ljava/io/File;
    .end local v16    # "lastError":Ljava/lang/Object;
    .end local v17    # "$i$a$-repeat-GameAssetPackManager$downloadShard$1":I
    .end local v18    # "expectedBytes":J
    .end local v20    # "hostedRepack":Z
    .end local v27    # "connection":Ljava/net/HttpURLConnection;
    .end local v28    # "completed":Ljava/io/File;
    .end local v29    # "attempt":I
    .end local p1    # "pack":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;
    .end local p2    # "shard":Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;
    .end local p3    # "cache":Ljava/io/File;
    .end local p4    # "shardProgress":Ljava/util/concurrent/ConcurrentHashMap;
    .end local p5    # "listener":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;
    .end local p6    # "task":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;
    throw v0
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_6

    .line 309
    .end local v2    # "responseCode":I
    .end local v4    # "hostedBytes":J
    .end local v26    # "hostedRange":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$HostedRange;
    .restart local v6    # "existing":J
    .restart local v10    # "partial":Ljava/io/File;
    .restart local v16    # "lastError":Ljava/lang/Object;
    .restart local v17    # "$i$a$-repeat-GameAssetPackManager$downloadShard$1":I
    .restart local v18    # "expectedBytes":J
    .restart local v20    # "hostedRepack":Z
    .restart local v27    # "connection":Ljava/net/HttpURLConnection;
    .restart local v28    # "completed":Ljava/io/File;
    .restart local v29    # "attempt":I
    .restart local p1    # "pack":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;
    .restart local p2    # "shard":Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;
    .restart local p3    # "cache":Ljava/io/File;
    .restart local p4    # "shardProgress":Ljava/util/concurrent/ConcurrentHashMap;
    .restart local p5    # "listener":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;
    .restart local p6    # "task":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;
    :catchall_6
    move-exception v0

    :goto_7
    move-wide/from16 v32, v6

    move-object v8, v10

    move-object/from16 v40, v11

    move-object v10, v12

    move-object/from16 v1, v27

    move-object/from16 v9, v28

    move/from16 v11, v29

    const/16 v23, 0x1

    const/16 v29, 0x0

    goto/16 :goto_13

    .line 288
    .restart local v2    # "responseCode":I
    .restart local v4    # "hostedBytes":J
    .restart local v26    # "hostedRange":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$HostedRange;
    :cond_e
    :goto_8
    const-wide/16 v24, 0x0

    cmp-long v1, v6, v24

    if-lez v1, :cond_f

    if-ne v2, v0, :cond_f

    const/4 v0, 0x1

    goto :goto_9

    :cond_f
    const/4 v0, 0x0

    :goto_9
    move v8, v0

    .line 289
    .local v8, "append":Z
    if-eqz v8, :cond_10

    move-wide/from16 v24, v6

    :cond_10
    move-wide/from16 v30, v4

    const/16 v21, 0x1

    .end local v4    # "hostedBytes":J
    .local v30, "hostedBytes":J
    move-wide/from16 v4, v24

    .line 290
    .local v4, "initial":J
    move-object/from16 v1, p0

    move v3, v2

    .end local v2    # "responseCode":I
    .local v3, "responseCode":I
    move-object/from16 v2, p1

    move v15, v3

    move-object/from16 v24, v27

    .end local v3    # "responseCode":I
    .end local v27    # "connection":Ljava/net/HttpURLConnection;
    .local v15, "responseCode":I
    .local v24, "connection":Ljava/net/HttpURLConnection;
    move-object/from16 v3, p2

    move-wide/from16 v32, v6

    .end local v6    # "existing":J
    .local v32, "existing":J
    move-object/from16 v6, p4

    move-object/from16 v7, p5

    :try_start_17
    invoke-direct/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->updateProgress(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;JLjava/util/concurrent/ConcurrentHashMap;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;)V

    .line 291
    new-instance v0, Ljava/io/BufferedInputStream;

    invoke-virtual/range {v24 .. v24}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    move-object v1, v0

    check-cast v1, Ljava/io/Closeable;
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_11

    :try_start_18
    move-object v0, v1

    check-cast v0, Ljava/io/BufferedInputStream;

    move-object v2, v0

    .local v2, "input":Ljava/io/BufferedInputStream;
    const/4 v3, 0x0

    .line 292
    .local v3, "$i$a$-use-GameAssetPackManager$downloadShard$1$2":I
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v10, v8}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    move-object v7, v0

    check-cast v7, Ljava/io/Closeable;
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_f

    :try_start_19
    move-object v0, v7

    check-cast v0, Ljava/io/FileOutputStream;

    .local v0, "output":Ljava/io/FileOutputStream;
    const/16 v25, 0x0

    .line 293
    .local v25, "$i$a$-use-GameAssetPackManager$downloadShard$1$2$1":I
    const/high16 v6, 0x20000

    new-array v6, v6, [B

    .line 294
    .local v6, "buffer":[B
    move-wide/from16 v34, v4

    .line 295
    .local v34, "shardBytes":J
    :goto_a
    nop

    .line 296
    invoke-virtual/range {p6 .. p6}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;->ensureActive$app_debug()V

    .line 297
    invoke-virtual {v2, v6}, Ljava/io/BufferedInputStream;->read([B)I

    move-result v27
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_c

    move/from16 v36, v27

    .line 298
    .local v36, "count":I
    move-object/from16 v27, v2

    move/from16 v2, v36

    .end local v36    # "count":I
    .local v2, "count":I
    .local v27, "input":Ljava/io/BufferedInputStream;
    if-ltz v2, :cond_12

    .line 299
    move/from16 v36, v3

    const/4 v3, 0x0

    .end local v3    # "$i$a$-use-GameAssetPackManager$downloadShard$1$2":I
    .local v36, "$i$a$-use-GameAssetPackManager$downloadShard$1$2":I
    :try_start_1a
    invoke-virtual {v0, v6, v3, v2}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_8

    .line 300
    move-wide/from16 v37, v4

    .end local v4    # "initial":J
    .local v37, "initial":J
    int-to-long v3, v2

    add-long v34, v34, v3

    .line 301
    cmp-long v3, v34, v18

    if-gtz v3, :cond_11

    .line 304
    move-object v3, v6

    .end local v6    # "buffer":[B
    .local v3, "buffer":[B
    move-object/from16 v6, p0

    move-object v4, v7

    move-object/from16 v7, p1

    move/from16 v23, v21

    move/from16 v5, v29

    const/16 v29, 0x0

    move/from16 v21, v8

    .end local v8    # "append":Z
    .end local v29    # "attempt":I
    .local v5, "attempt":I
    .local v21, "append":Z
    move-object/from16 v8, p2

    move-object/from16 v39, v10

    .end local v10    # "partial":Ljava/io/File;
    .local v39, "partial":Ljava/io/File;
    move-wide/from16 v9, v34

    move-object/from16 v40, v11

    move-object/from16 v11, p4

    move/from16 v41, v5

    move-object v5, v12

    .end local v5    # "attempt":I
    .local v41, "attempt":I
    move-object/from16 v12, p5

    :try_start_1b
    invoke-direct/range {v6 .. v12}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->updateProgress(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;JLjava/util/concurrent/ConcurrentHashMap;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;)V

    move-object/from16 v9, p1

    move-object v6, v3

    move-object v7, v4

    move-object v12, v5

    move/from16 v8, v21

    move/from16 v21, v23

    move-object/from16 v2, v27

    move/from16 v3, v36

    move-wide/from16 v4, v37

    move-object/from16 v10, v39

    move-object/from16 v11, v40

    move/from16 v29, v41

    .end local v2    # "count":I
    goto :goto_a

    .line 292
    .end local v0    # "output":Ljava/io/FileOutputStream;
    .end local v3    # "buffer":[B
    .end local v25    # "$i$a$-use-GameAssetPackManager$downloadShard$1$2$1":I
    .end local v34    # "shardBytes":J
    :catchall_7
    move-exception v0

    move-object v2, v0

    move-object v10, v5

    move-object/from16 v9, v28

    move-object/from16 v8, v39

    move/from16 v11, v41

    goto/16 :goto_f

    .line 302
    .end local v21    # "append":Z
    .end local v39    # "partial":Ljava/io/File;
    .end local v41    # "attempt":I
    .restart local v0    # "output":Ljava/io/FileOutputStream;
    .restart local v2    # "count":I
    .restart local v6    # "buffer":[B
    .restart local v8    # "append":Z
    .restart local v10    # "partial":Ljava/io/File;
    .restart local v25    # "$i$a$-use-GameAssetPackManager$downloadShard$1$2$1":I
    .restart local v29    # "attempt":I
    .restart local v34    # "shardBytes":J
    :cond_11
    move-object v3, v6

    move-object v4, v7

    move-object/from16 v39, v10

    move-object/from16 v40, v11

    move-object v5, v12

    move/from16 v23, v21

    move/from16 v41, v29

    const/16 v29, 0x0

    move/from16 v21, v8

    .end local v6    # "buffer":[B
    .end local v8    # "append":Z
    .end local v10    # "partial":Ljava/io/File;
    .end local v29    # "attempt":I
    .restart local v3    # "buffer":[B
    .restart local v21    # "append":Z
    .restart local v39    # "partial":Ljava/io/File;
    .restart local v41    # "attempt":I
    new-instance v6, Ljava/lang/IllegalStateException;

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;->getName()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Server sent too much data for "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v15    # "responseCode":I
    .end local v16    # "lastError":Ljava/lang/Object;
    .end local v17    # "$i$a$-repeat-GameAssetPackManager$downloadShard$1":I
    .end local v18    # "expectedBytes":J
    .end local v20    # "hostedRepack":Z
    .end local v21    # "append":Z
    .end local v24    # "connection":Ljava/net/HttpURLConnection;
    .end local v26    # "hostedRange":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$HostedRange;
    .end local v27    # "input":Ljava/io/BufferedInputStream;
    .end local v28    # "completed":Ljava/io/File;
    .end local v30    # "hostedBytes":J
    .end local v32    # "existing":J
    .end local v36    # "$i$a$-use-GameAssetPackManager$downloadShard$1$2":I
    .end local v37    # "initial":J
    .end local v39    # "partial":Ljava/io/File;
    .end local v41    # "attempt":I
    .end local p1    # "pack":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;
    .end local p2    # "shard":Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;
    .end local p3    # "cache":Ljava/io/File;
    .end local p4    # "shardProgress":Ljava/util/concurrent/ConcurrentHashMap;
    .end local p5    # "listener":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;
    .end local p6    # "task":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;
    throw v6
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_7

    .line 292
    .end local v0    # "output":Ljava/io/FileOutputStream;
    .end local v2    # "count":I
    .end local v3    # "buffer":[B
    .end local v25    # "$i$a$-use-GameAssetPackManager$downloadShard$1$2$1":I
    .end local v34    # "shardBytes":J
    .restart local v4    # "initial":J
    .restart local v8    # "append":Z
    .restart local v10    # "partial":Ljava/io/File;
    .restart local v15    # "responseCode":I
    .restart local v16    # "lastError":Ljava/lang/Object;
    .restart local v17    # "$i$a$-repeat-GameAssetPackManager$downloadShard$1":I
    .restart local v18    # "expectedBytes":J
    .restart local v20    # "hostedRepack":Z
    .restart local v24    # "connection":Ljava/net/HttpURLConnection;
    .restart local v26    # "hostedRange":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$HostedRange;
    .restart local v27    # "input":Ljava/io/BufferedInputStream;
    .restart local v28    # "completed":Ljava/io/File;
    .restart local v29    # "attempt":I
    .restart local v30    # "hostedBytes":J
    .restart local v32    # "existing":J
    .restart local v36    # "$i$a$-use-GameAssetPackManager$downloadShard$1$2":I
    .restart local p1    # "pack":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;
    .restart local p2    # "shard":Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;
    .restart local p3    # "cache":Ljava/io/File;
    .restart local p4    # "shardProgress":Ljava/util/concurrent/ConcurrentHashMap;
    .restart local p5    # "listener":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;
    .restart local p6    # "task":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;
    :catchall_8
    move-exception v0

    move-wide/from16 v37, v4

    move-object v4, v7

    move-object/from16 v39, v10

    move-object/from16 v40, v11

    move-object v5, v12

    move/from16 v23, v21

    move/from16 v41, v29

    move/from16 v29, v3

    move/from16 v21, v8

    move-object v2, v0

    move-object v10, v5

    move-object/from16 v9, v28

    move-object/from16 v8, v39

    move/from16 v11, v41

    .end local v4    # "initial":J
    .end local v8    # "append":Z
    .end local v10    # "partial":Ljava/io/File;
    .end local v29    # "attempt":I
    .restart local v21    # "append":Z
    .restart local v37    # "initial":J
    .restart local v39    # "partial":Ljava/io/File;
    .restart local v41    # "attempt":I
    goto/16 :goto_f

    .line 298
    .end local v21    # "append":Z
    .end local v36    # "$i$a$-use-GameAssetPackManager$downloadShard$1$2":I
    .end local v37    # "initial":J
    .end local v39    # "partial":Ljava/io/File;
    .end local v41    # "attempt":I
    .restart local v0    # "output":Ljava/io/FileOutputStream;
    .restart local v2    # "count":I
    .local v3, "$i$a$-use-GameAssetPackManager$downloadShard$1$2":I
    .restart local v4    # "initial":J
    .restart local v6    # "buffer":[B
    .restart local v8    # "append":Z
    .restart local v10    # "partial":Ljava/io/File;
    .restart local v25    # "$i$a$-use-GameAssetPackManager$downloadShard$1$2$1":I
    .restart local v29    # "attempt":I
    .restart local v34    # "shardBytes":J
    :cond_12
    move/from16 v36, v3

    move-wide/from16 v37, v4

    move-object v3, v6

    move-object v4, v7

    move-object/from16 v39, v10

    move-object/from16 v40, v11

    move-object v5, v12

    move/from16 v23, v21

    move/from16 v41, v29

    const/16 v29, 0x0

    move/from16 v21, v8

    .line 306
    .end local v2    # "count":I
    .end local v4    # "initial":J
    .end local v6    # "buffer":[B
    .end local v8    # "append":Z
    .end local v10    # "partial":Ljava/io/File;
    .end local v29    # "attempt":I
    .local v3, "buffer":[B
    .restart local v21    # "append":Z
    .restart local v36    # "$i$a$-use-GameAssetPackManager$downloadShard$1$2":I
    .restart local v37    # "initial":J
    .restart local v39    # "partial":Ljava/io/File;
    .restart local v41    # "attempt":I
    nop

    .end local v0    # "output":Ljava/io/FileOutputStream;
    .end local v3    # "buffer":[B
    .end local v25    # "$i$a$-use-GameAssetPackManager$downloadShard$1$2$1":I
    .end local v34    # "shardBytes":J
    :try_start_1c
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1c
    .catchall {:try_start_1c .. :try_end_1c} :catchall_b

    .line 292
    const/4 v0, 0x0

    :try_start_1d
    invoke-static {v4, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 307
    nop

    .end local v27    # "input":Ljava/io/BufferedInputStream;
    .end local v36    # "$i$a$-use-GameAssetPackManager$downloadShard$1$2":I
    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1d
    .catchall {:try_start_1d .. :try_end_1d} :catchall_a

    .line 291
    :try_start_1e
    invoke-static {v1, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_1e
    .catchall {:try_start_1e .. :try_end_1e} :catchall_9

    .line 309
    .end local v15    # "responseCode":I
    .end local v21    # "append":Z
    .end local v26    # "hostedRange":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$HostedRange;
    .end local v30    # "hostedBytes":J
    .end local v37    # "initial":J
    if-eqz v24, :cond_13

    move-object/from16 v0, v24

    .line 544
    .local v0, "p0":Ljava/net/HttpURLConnection;
    const/4 v1, 0x0

    .restart local v1    # "$i$a$-let-GameAssetPackManager$downloadShard$1$3":I
    const/4 v2, 0x0

    .line 309
    .local v2, "$i$f$downloadShard$lambda$18$stub_for_inlining":I
    :try_start_1f
    invoke-virtual {v5, v0}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;->releaseConnection$app_debug(Ljava/net/HttpURLConnection;)V
    :try_end_1f
    .catch Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallCancelledException; {:try_start_1f .. :try_end_1f} :catch_8
    .catch Ljava/lang/InterruptedException; {:try_start_1f .. :try_end_1f} :catch_7
    .catch Ljava/lang/Exception; {:try_start_1f .. :try_end_1f} :catch_6

    .end local v0    # "p0":Ljava/net/HttpURLConnection;
    .end local v1    # "$i$a$-let-GameAssetPackManager$downloadShard$1$3":I
    .end local v2    # "$i$f$downloadShard$lambda$18$stub_for_inlining":I
    goto :goto_b

    .line 338
    .end local v18    # "expectedBytes":J
    .end local v20    # "hostedRepack":Z
    .end local v24    # "connection":Ljava/net/HttpURLConnection;
    .end local v32    # "existing":J
    :catch_6
    move-exception v0

    move-object v10, v5

    move-object/from16 v9, v28

    move-object/from16 v8, v39

    move/from16 v11, v41

    goto/16 :goto_15

    .line 335
    :catch_7
    move-exception v0

    move-object v10, v5

    move-object/from16 v9, v28

    move-object/from16 v8, v39

    move/from16 v11, v41

    goto/16 :goto_17

    .line 333
    :catch_8
    move-exception v0

    move-object v10, v5

    move-object/from16 v9, v28

    move-object/from16 v8, v39

    move/from16 v11, v41

    goto/16 :goto_18

    .line 310
    .restart local v18    # "expectedBytes":J
    .restart local v20    # "hostedRepack":Z
    .restart local v24    # "connection":Ljava/net/HttpURLConnection;
    .restart local v32    # "existing":J
    :cond_13
    :goto_b
    nop

    .line 311
    :try_start_20
    invoke-virtual/range {v39 .. v39}, Ljava/io/File;->length()J

    move-result-wide v0
    :try_end_20
    .catch Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallCancelledException; {:try_start_20 .. :try_end_20} :catch_14
    .catch Ljava/lang/InterruptedException; {:try_start_20 .. :try_end_20} :catch_13
    .catch Ljava/lang/Exception; {:try_start_20 .. :try_end_20} :catch_12

    cmp-long v0, v0, v18

    if-nez v0, :cond_1a

    .line 314
    if-nez v20, :cond_15

    move-object/from16 v8, v39

    .end local v39    # "partial":Ljava/io/File;
    .local v8, "partial":Ljava/io/File;
    :try_start_21
    invoke-direct {v13, v8, v14}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->verifyShard(Ljava/io/File;Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;)Z

    move-result v0

    if-eqz v0, :cond_14

    goto :goto_c

    .line 317
    :cond_14
    invoke-direct {v13, v8}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->resetPartial(Ljava/io/File;)V

    .line 318
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;->getName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Verification failed for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v8    # "partial":Ljava/io/File;
    .end local v16    # "lastError":Ljava/lang/Object;
    .end local v17    # "$i$a$-repeat-GameAssetPackManager$downloadShard$1":I
    .end local v28    # "completed":Ljava/io/File;
    .end local v41    # "attempt":I
    .end local p1    # "pack":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;
    .end local p2    # "shard":Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;
    .end local p3    # "cache":Ljava/io/File;
    .end local p4    # "shardProgress":Ljava/util/concurrent/ConcurrentHashMap;
    .end local p5    # "listener":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;
    .end local p6    # "task":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;
    throw v0
    :try_end_21
    .catch Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallCancelledException; {:try_start_21 .. :try_end_21} :catch_b
    .catch Ljava/lang/InterruptedException; {:try_start_21 .. :try_end_21} :catch_a
    .catch Ljava/lang/Exception; {:try_start_21 .. :try_end_21} :catch_9

    .line 338
    .end local v18    # "expectedBytes":J
    .end local v20    # "hostedRepack":Z
    .end local v24    # "connection":Ljava/net/HttpURLConnection;
    .end local v32    # "existing":J
    .restart local v8    # "partial":Ljava/io/File;
    .restart local v16    # "lastError":Ljava/lang/Object;
    .restart local v17    # "$i$a$-repeat-GameAssetPackManager$downloadShard$1":I
    .restart local v28    # "completed":Ljava/io/File;
    .restart local v41    # "attempt":I
    .restart local p1    # "pack":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;
    .restart local p2    # "shard":Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;
    .restart local p3    # "cache":Ljava/io/File;
    .restart local p4    # "shardProgress":Ljava/util/concurrent/ConcurrentHashMap;
    .restart local p5    # "listener":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;
    .restart local p6    # "task":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;
    :catch_9
    move-exception v0

    move-object v10, v5

    move-object/from16 v9, v28

    move/from16 v11, v41

    goto/16 :goto_15

    .line 335
    :catch_a
    move-exception v0

    move-object v10, v5

    move-object/from16 v9, v28

    move/from16 v11, v41

    goto/16 :goto_17

    .line 333
    :catch_b
    move-exception v0

    move-object v10, v5

    move-object/from16 v9, v28

    move/from16 v11, v41

    goto/16 :goto_18

    .line 314
    .end local v8    # "partial":Ljava/io/File;
    .restart local v18    # "expectedBytes":J
    .restart local v20    # "hostedRepack":Z
    .restart local v24    # "connection":Ljava/net/HttpURLConnection;
    .restart local v32    # "existing":J
    .restart local v39    # "partial":Ljava/io/File;
    :cond_15
    move-object/from16 v8, v39

    .line 320
    .end local v39    # "partial":Ljava/io/File;
    .restart local v8    # "partial":Ljava/io/File;
    :goto_c
    if-eqz v20, :cond_19

    .line 321
    :try_start_22
    invoke-direct {v13, v8, v14}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->verifyHostedRepack(Ljava/io/File;Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;)V

    .line 322
    invoke-virtual/range {v28 .. v28}, Ljava/io/File;->exists()Z

    move-result v0
    :try_end_22
    .catch Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallCancelledException; {:try_start_22 .. :try_end_22} :catch_11
    .catch Ljava/lang/InterruptedException; {:try_start_22 .. :try_end_22} :catch_10
    .catch Ljava/lang/Exception; {:try_start_22 .. :try_end_22} :catch_f

    if-eqz v0, :cond_17

    :try_start_23
    invoke-virtual/range {v28 .. v28}, Ljava/io/File;->delete()Z

    move-result v0

    if-eqz v0, :cond_16

    goto :goto_d

    .line 323
    :cond_16
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;->getName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Could not replace "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v8    # "partial":Ljava/io/File;
    .end local v16    # "lastError":Ljava/lang/Object;
    .end local v17    # "$i$a$-repeat-GameAssetPackManager$downloadShard$1":I
    .end local v28    # "completed":Ljava/io/File;
    .end local v41    # "attempt":I
    .end local p1    # "pack":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;
    .end local p2    # "shard":Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;
    .end local p3    # "cache":Ljava/io/File;
    .end local p4    # "shardProgress":Ljava/util/concurrent/ConcurrentHashMap;
    .end local p5    # "listener":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;
    .end local p6    # "task":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;
    throw v0
    :try_end_23
    .catch Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallCancelledException; {:try_start_23 .. :try_end_23} :catch_b
    .catch Ljava/lang/InterruptedException; {:try_start_23 .. :try_end_23} :catch_a
    .catch Ljava/lang/Exception; {:try_start_23 .. :try_end_23} :catch_9

    .line 325
    .restart local v8    # "partial":Ljava/io/File;
    .restart local v16    # "lastError":Ljava/lang/Object;
    .restart local v17    # "$i$a$-repeat-GameAssetPackManager$downloadShard$1":I
    .restart local v28    # "completed":Ljava/io/File;
    .restart local v41    # "attempt":I
    .restart local p1    # "pack":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;
    .restart local p2    # "shard":Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;
    .restart local p3    # "cache":Ljava/io/File;
    .restart local p4    # "shardProgress":Ljava/util/concurrent/ConcurrentHashMap;
    .restart local p5    # "listener":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;
    .restart local p6    # "task":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;
    :cond_17
    :goto_d
    move-object/from16 v9, v28

    .end local v28    # "completed":Ljava/io/File;
    .restart local v9    # "completed":Ljava/io/File;
    :try_start_24
    invoke-virtual {v8, v9}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0
    :try_end_24
    .catch Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallCancelledException; {:try_start_24 .. :try_end_24} :catch_e
    .catch Ljava/lang/InterruptedException; {:try_start_24 .. :try_end_24} :catch_d
    .catch Ljava/lang/Exception; {:try_start_24 .. :try_end_24} :catch_c

    if-nez v0, :cond_18

    .line 326
    const/4 v6, 0x4

    const/4 v7, 0x0

    const/4 v4, 0x1

    const/4 v0, 0x0

    move-object v2, v8

    move-object v3, v9

    move-object v10, v5

    move/from16 v11, v41

    .end local v41    # "attempt":I
    .local v11, "attempt":I
    move v5, v0

    :try_start_25
    invoke-static/range {v2 .. v7}, Lkotlin/io/FilesKt;->copyTo$default(Ljava/io/File;Ljava/io/File;ZIILjava/lang/Object;)Ljava/io/File;

    .line 327
    invoke-virtual {v8}, Ljava/io/File;->delete()Z

    goto :goto_e

    .line 325
    .end local v11    # "attempt":I
    .restart local v41    # "attempt":I
    :cond_18
    move-object v10, v5

    move/from16 v11, v41

    .end local v41    # "attempt":I
    .restart local v11    # "attempt":I
    goto :goto_e

    .line 338
    .end local v11    # "attempt":I
    .end local v18    # "expectedBytes":J
    .end local v20    # "hostedRepack":Z
    .end local v24    # "connection":Ljava/net/HttpURLConnection;
    .end local v32    # "existing":J
    .restart local v41    # "attempt":I
    :catch_c
    move-exception v0

    move-object v10, v5

    move/from16 v11, v41

    .end local v41    # "attempt":I
    .restart local v11    # "attempt":I
    goto/16 :goto_15

    .line 335
    .end local v11    # "attempt":I
    .restart local v41    # "attempt":I
    :catch_d
    move-exception v0

    move-object v10, v5

    move/from16 v11, v41

    .end local v41    # "attempt":I
    .restart local v11    # "attempt":I
    goto/16 :goto_17

    .line 333
    .end local v11    # "attempt":I
    .restart local v41    # "attempt":I
    :catch_e
    move-exception v0

    move-object v10, v5

    move/from16 v11, v41

    .end local v41    # "attempt":I
    .restart local v11    # "attempt":I
    goto/16 :goto_18

    .line 338
    .end local v9    # "completed":Ljava/io/File;
    .end local v11    # "attempt":I
    .restart local v28    # "completed":Ljava/io/File;
    .restart local v41    # "attempt":I
    :catch_f
    move-exception v0

    move-object v10, v5

    move-object/from16 v9, v28

    move/from16 v11, v41

    .end local v28    # "completed":Ljava/io/File;
    .end local v41    # "attempt":I
    .restart local v9    # "completed":Ljava/io/File;
    .restart local v11    # "attempt":I
    goto/16 :goto_15

    .line 335
    .end local v9    # "completed":Ljava/io/File;
    .end local v11    # "attempt":I
    .restart local v28    # "completed":Ljava/io/File;
    .restart local v41    # "attempt":I
    :catch_10
    move-exception v0

    move-object v10, v5

    move-object/from16 v9, v28

    move/from16 v11, v41

    .end local v28    # "completed":Ljava/io/File;
    .end local v41    # "attempt":I
    .restart local v9    # "completed":Ljava/io/File;
    .restart local v11    # "attempt":I
    goto/16 :goto_17

    .line 333
    .end local v9    # "completed":Ljava/io/File;
    .end local v11    # "attempt":I
    .restart local v28    # "completed":Ljava/io/File;
    .restart local v41    # "attempt":I
    :catch_11
    move-exception v0

    move-object v10, v5

    move-object/from16 v9, v28

    move/from16 v11, v41

    .end local v28    # "completed":Ljava/io/File;
    .end local v41    # "attempt":I
    .restart local v9    # "completed":Ljava/io/File;
    .restart local v11    # "attempt":I
    goto/16 :goto_18

    .line 330
    .end local v9    # "completed":Ljava/io/File;
    .end local v11    # "attempt":I
    .restart local v18    # "expectedBytes":J
    .restart local v20    # "hostedRepack":Z
    .restart local v24    # "connection":Ljava/net/HttpURLConnection;
    .restart local v28    # "completed":Ljava/io/File;
    .restart local v32    # "existing":J
    .restart local v41    # "attempt":I
    :cond_19
    move-object v10, v5

    move-object/from16 v9, v28

    move/from16 v11, v41

    .end local v28    # "completed":Ljava/io/File;
    .end local v41    # "attempt":I
    .restart local v9    # "completed":Ljava/io/File;
    .restart local v11    # "attempt":I
    invoke-direct {v13, v8, v9, v14}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->finishPartial(Ljava/io/File;Ljava/io/File;Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;)V

    .line 332
    :goto_e
    return-object v9

    .line 312
    .end local v8    # "partial":Ljava/io/File;
    .end local v9    # "completed":Ljava/io/File;
    .end local v11    # "attempt":I
    .restart local v28    # "completed":Ljava/io/File;
    .restart local v39    # "partial":Ljava/io/File;
    .restart local v41    # "attempt":I
    :cond_1a
    move-object v10, v5

    move-object/from16 v9, v28

    move-object/from16 v8, v39

    move/from16 v11, v41

    .end local v28    # "completed":Ljava/io/File;
    .end local v39    # "partial":Ljava/io/File;
    .end local v41    # "attempt":I
    .restart local v8    # "partial":Ljava/io/File;
    .restart local v9    # "completed":Ljava/io/File;
    .restart local v11    # "attempt":I
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;->getName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Incomplete download for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v8    # "partial":Ljava/io/File;
    .end local v9    # "completed":Ljava/io/File;
    .end local v11    # "attempt":I
    .end local v16    # "lastError":Ljava/lang/Object;
    .end local v17    # "$i$a$-repeat-GameAssetPackManager$downloadShard$1":I
    .end local p1    # "pack":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;
    .end local p2    # "shard":Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;
    .end local p3    # "cache":Ljava/io/File;
    .end local p4    # "shardProgress":Ljava/util/concurrent/ConcurrentHashMap;
    .end local p5    # "listener":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;
    .end local p6    # "task":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;
    throw v0
    :try_end_25
    .catch Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallCancelledException; {:try_start_25 .. :try_end_25} :catch_17
    .catch Ljava/lang/InterruptedException; {:try_start_25 .. :try_end_25} :catch_16
    .catch Ljava/lang/Exception; {:try_start_25 .. :try_end_25} :catch_15

    .line 338
    .end local v18    # "expectedBytes":J
    .end local v20    # "hostedRepack":Z
    .end local v24    # "connection":Ljava/net/HttpURLConnection;
    .end local v32    # "existing":J
    .restart local v16    # "lastError":Ljava/lang/Object;
    .restart local v17    # "$i$a$-repeat-GameAssetPackManager$downloadShard$1":I
    .restart local v28    # "completed":Ljava/io/File;
    .restart local v39    # "partial":Ljava/io/File;
    .restart local v41    # "attempt":I
    .restart local p1    # "pack":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;
    .restart local p2    # "shard":Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;
    .restart local p3    # "cache":Ljava/io/File;
    .restart local p4    # "shardProgress":Ljava/util/concurrent/ConcurrentHashMap;
    .restart local p5    # "listener":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;
    .restart local p6    # "task":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;
    :catch_12
    move-exception v0

    move-object v10, v5

    move-object/from16 v9, v28

    move-object/from16 v8, v39

    move/from16 v11, v41

    .end local v28    # "completed":Ljava/io/File;
    .end local v39    # "partial":Ljava/io/File;
    .end local v41    # "attempt":I
    .restart local v8    # "partial":Ljava/io/File;
    .restart local v9    # "completed":Ljava/io/File;
    .restart local v11    # "attempt":I
    goto/16 :goto_15

    .line 335
    .end local v8    # "partial":Ljava/io/File;
    .end local v9    # "completed":Ljava/io/File;
    .end local v11    # "attempt":I
    .restart local v28    # "completed":Ljava/io/File;
    .restart local v39    # "partial":Ljava/io/File;
    .restart local v41    # "attempt":I
    :catch_13
    move-exception v0

    move-object v10, v5

    move-object/from16 v9, v28

    move-object/from16 v8, v39

    move/from16 v11, v41

    .end local v28    # "completed":Ljava/io/File;
    .end local v39    # "partial":Ljava/io/File;
    .end local v41    # "attempt":I
    .restart local v8    # "partial":Ljava/io/File;
    .restart local v9    # "completed":Ljava/io/File;
    .restart local v11    # "attempt":I
    goto/16 :goto_17

    .line 333
    .end local v8    # "partial":Ljava/io/File;
    .end local v9    # "completed":Ljava/io/File;
    .end local v11    # "attempt":I
    .restart local v28    # "completed":Ljava/io/File;
    .restart local v39    # "partial":Ljava/io/File;
    .restart local v41    # "attempt":I
    :catch_14
    move-exception v0

    move-object v10, v5

    move-object/from16 v9, v28

    move-object/from16 v8, v39

    move/from16 v11, v41

    .end local v28    # "completed":Ljava/io/File;
    .end local v39    # "partial":Ljava/io/File;
    .end local v41    # "attempt":I
    .restart local v8    # "partial":Ljava/io/File;
    .restart local v9    # "completed":Ljava/io/File;
    .restart local v11    # "attempt":I
    goto/16 :goto_18

    .line 309
    .end local v8    # "partial":Ljava/io/File;
    .end local v9    # "completed":Ljava/io/File;
    .end local v11    # "attempt":I
    .restart local v18    # "expectedBytes":J
    .restart local v20    # "hostedRepack":Z
    .restart local v24    # "connection":Ljava/net/HttpURLConnection;
    .restart local v28    # "completed":Ljava/io/File;
    .restart local v32    # "existing":J
    .restart local v39    # "partial":Ljava/io/File;
    .restart local v41    # "attempt":I
    :catchall_9
    move-exception v0

    move-object v10, v5

    move-object/from16 v9, v28

    move-object/from16 v8, v39

    move/from16 v11, v41

    move-object/from16 v1, v24

    .end local v28    # "completed":Ljava/io/File;
    .end local v39    # "partial":Ljava/io/File;
    .end local v41    # "attempt":I
    .restart local v8    # "partial":Ljava/io/File;
    .restart local v9    # "completed":Ljava/io/File;
    .restart local v11    # "attempt":I
    goto/16 :goto_13

    .line 291
    .end local v8    # "partial":Ljava/io/File;
    .end local v9    # "completed":Ljava/io/File;
    .end local v11    # "attempt":I
    .restart local v15    # "responseCode":I
    .restart local v21    # "append":Z
    .restart local v26    # "hostedRange":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$HostedRange;
    .restart local v28    # "completed":Ljava/io/File;
    .restart local v30    # "hostedBytes":J
    .restart local v37    # "initial":J
    .restart local v39    # "partial":Ljava/io/File;
    .restart local v41    # "attempt":I
    :catchall_a
    move-exception v0

    move-object v10, v5

    move-object/from16 v9, v28

    move-object/from16 v8, v39

    move/from16 v11, v41

    move-object v2, v0

    .end local v28    # "completed":Ljava/io/File;
    .end local v39    # "partial":Ljava/io/File;
    .end local v41    # "attempt":I
    .restart local v8    # "partial":Ljava/io/File;
    .restart local v9    # "completed":Ljava/io/File;
    .restart local v11    # "attempt":I
    goto :goto_10

    .line 292
    .end local v8    # "partial":Ljava/io/File;
    .end local v9    # "completed":Ljava/io/File;
    .end local v11    # "attempt":I
    .restart local v27    # "input":Ljava/io/BufferedInputStream;
    .restart local v28    # "completed":Ljava/io/File;
    .restart local v36    # "$i$a$-use-GameAssetPackManager$downloadShard$1$2":I
    .restart local v39    # "partial":Ljava/io/File;
    .restart local v41    # "attempt":I
    :catchall_b
    move-exception v0

    move-object v10, v5

    move-object/from16 v9, v28

    move-object/from16 v8, v39

    move/from16 v11, v41

    move-object v2, v0

    .end local v28    # "completed":Ljava/io/File;
    .end local v39    # "partial":Ljava/io/File;
    .end local v41    # "attempt":I
    .restart local v8    # "partial":Ljava/io/File;
    .restart local v9    # "completed":Ljava/io/File;
    .restart local v11    # "attempt":I
    goto :goto_f

    .end local v9    # "completed":Ljava/io/File;
    .end local v11    # "attempt":I
    .end local v21    # "append":Z
    .end local v27    # "input":Ljava/io/BufferedInputStream;
    .end local v36    # "$i$a$-use-GameAssetPackManager$downloadShard$1$2":I
    .end local v37    # "initial":J
    .local v2, "input":Ljava/io/BufferedInputStream;
    .local v3, "$i$a$-use-GameAssetPackManager$downloadShard$1$2":I
    .restart local v4    # "initial":J
    .local v8, "append":Z
    .restart local v10    # "partial":Ljava/io/File;
    .restart local v28    # "completed":Ljava/io/File;
    .restart local v29    # "attempt":I
    :catchall_c
    move-exception v0

    move-object/from16 v27, v2

    move/from16 v36, v3

    move-wide/from16 v37, v4

    move-object v4, v7

    move-object/from16 v40, v11

    move/from16 v23, v21

    move-object/from16 v9, v28

    move/from16 v11, v29

    const/16 v29, 0x0

    move/from16 v21, v8

    move-object v8, v10

    move-object v10, v12

    move-object v2, v0

    .end local v2    # "input":Ljava/io/BufferedInputStream;
    .end local v3    # "$i$a$-use-GameAssetPackManager$downloadShard$1$2":I
    .end local v4    # "initial":J
    .end local v8    # "append":Z
    .end local v10    # "partial":Ljava/io/File;
    .end local v15    # "responseCode":I
    .end local v16    # "lastError":Ljava/lang/Object;
    .end local v17    # "$i$a$-repeat-GameAssetPackManager$downloadShard$1":I
    .end local v18    # "expectedBytes":J
    .end local v20    # "hostedRepack":Z
    .end local v24    # "connection":Ljava/net/HttpURLConnection;
    .end local v26    # "hostedRange":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$HostedRange;
    .end local v28    # "completed":Ljava/io/File;
    .end local v29    # "attempt":I
    .end local v30    # "hostedBytes":J
    .end local v32    # "existing":J
    .end local p1    # "pack":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;
    .end local p2    # "shard":Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;
    .end local p3    # "cache":Ljava/io/File;
    .end local p4    # "shardProgress":Ljava/util/concurrent/ConcurrentHashMap;
    .end local p5    # "listener":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;
    .end local p6    # "task":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;
    :goto_f
    :try_start_26
    throw v2
    :try_end_26
    .catchall {:try_start_26 .. :try_end_26} :catchall_d

    .local v8, "partial":Ljava/io/File;
    .restart local v9    # "completed":Ljava/io/File;
    .restart local v11    # "attempt":I
    .restart local v15    # "responseCode":I
    .restart local v16    # "lastError":Ljava/lang/Object;
    .restart local v17    # "$i$a$-repeat-GameAssetPackManager$downloadShard$1":I
    .restart local v18    # "expectedBytes":J
    .restart local v20    # "hostedRepack":Z
    .restart local v21    # "append":Z
    .restart local v24    # "connection":Ljava/net/HttpURLConnection;
    .restart local v26    # "hostedRange":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$HostedRange;
    .restart local v27    # "input":Ljava/io/BufferedInputStream;
    .restart local v30    # "hostedBytes":J
    .restart local v32    # "existing":J
    .restart local v36    # "$i$a$-use-GameAssetPackManager$downloadShard$1$2":I
    .restart local v37    # "initial":J
    .restart local p1    # "pack":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;
    .restart local p2    # "shard":Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;
    .restart local p3    # "cache":Ljava/io/File;
    .restart local p4    # "shardProgress":Ljava/util/concurrent/ConcurrentHashMap;
    .restart local p5    # "listener":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;
    .restart local p6    # "task":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;
    :catchall_d
    move-exception v0

    move-object v3, v0

    :try_start_27
    invoke-static {v4, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v8    # "partial":Ljava/io/File;
    .end local v9    # "completed":Ljava/io/File;
    .end local v11    # "attempt":I
    .end local v15    # "responseCode":I
    .end local v16    # "lastError":Ljava/lang/Object;
    .end local v17    # "$i$a$-repeat-GameAssetPackManager$downloadShard$1":I
    .end local v18    # "expectedBytes":J
    .end local v20    # "hostedRepack":Z
    .end local v21    # "append":Z
    .end local v24    # "connection":Ljava/net/HttpURLConnection;
    .end local v26    # "hostedRange":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$HostedRange;
    .end local v30    # "hostedBytes":J
    .end local v32    # "existing":J
    .end local v37    # "initial":J
    .end local p1    # "pack":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;
    .end local p2    # "shard":Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;
    .end local p3    # "cache":Ljava/io/File;
    .end local p4    # "shardProgress":Ljava/util/concurrent/ConcurrentHashMap;
    .end local p5    # "listener":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;
    .end local p6    # "task":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;
    throw v3
    :try_end_27
    .catchall {:try_start_27 .. :try_end_27} :catchall_e

    .line 291
    .end local v27    # "input":Ljava/io/BufferedInputStream;
    .end local v36    # "$i$a$-use-GameAssetPackManager$downloadShard$1$2":I
    .restart local v8    # "partial":Ljava/io/File;
    .restart local v9    # "completed":Ljava/io/File;
    .restart local v11    # "attempt":I
    .restart local v15    # "responseCode":I
    .restart local v16    # "lastError":Ljava/lang/Object;
    .restart local v17    # "$i$a$-repeat-GameAssetPackManager$downloadShard$1":I
    .restart local v18    # "expectedBytes":J
    .restart local v20    # "hostedRepack":Z
    .restart local v21    # "append":Z
    .restart local v24    # "connection":Ljava/net/HttpURLConnection;
    .restart local v26    # "hostedRange":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$HostedRange;
    .restart local v30    # "hostedBytes":J
    .restart local v32    # "existing":J
    .restart local v37    # "initial":J
    .restart local p1    # "pack":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;
    .restart local p2    # "shard":Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;
    .restart local p3    # "cache":Ljava/io/File;
    .restart local p4    # "shardProgress":Ljava/util/concurrent/ConcurrentHashMap;
    .restart local p5    # "listener":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;
    .restart local p6    # "task":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;
    :catchall_e
    move-exception v0

    move-object v2, v0

    goto :goto_10

    .end local v9    # "completed":Ljava/io/File;
    .end local v11    # "attempt":I
    .end local v21    # "append":Z
    .end local v37    # "initial":J
    .restart local v4    # "initial":J
    .local v8, "append":Z
    .restart local v10    # "partial":Ljava/io/File;
    .restart local v28    # "completed":Ljava/io/File;
    .restart local v29    # "attempt":I
    :catchall_f
    move-exception v0

    move-wide/from16 v37, v4

    move-object/from16 v40, v11

    move/from16 v23, v21

    move-object/from16 v9, v28

    move/from16 v11, v29

    const/16 v29, 0x0

    move/from16 v21, v8

    move-object v8, v10

    move-object v10, v12

    move-object v2, v0

    .end local v4    # "initial":J
    .end local v8    # "append":Z
    .end local v10    # "partial":Ljava/io/File;
    .end local v15    # "responseCode":I
    .end local v16    # "lastError":Ljava/lang/Object;
    .end local v17    # "$i$a$-repeat-GameAssetPackManager$downloadShard$1":I
    .end local v18    # "expectedBytes":J
    .end local v20    # "hostedRepack":Z
    .end local v24    # "connection":Ljava/net/HttpURLConnection;
    .end local v26    # "hostedRange":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$HostedRange;
    .end local v28    # "completed":Ljava/io/File;
    .end local v29    # "attempt":I
    .end local v30    # "hostedBytes":J
    .end local v32    # "existing":J
    .end local p1    # "pack":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;
    .end local p2    # "shard":Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;
    .end local p3    # "cache":Ljava/io/File;
    .end local p4    # "shardProgress":Ljava/util/concurrent/ConcurrentHashMap;
    .end local p5    # "listener":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;
    .end local p6    # "task":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;
    :goto_10
    :try_start_28
    throw v2
    :try_end_28
    .catchall {:try_start_28 .. :try_end_28} :catchall_10

    .local v8, "partial":Ljava/io/File;
    .restart local v9    # "completed":Ljava/io/File;
    .restart local v11    # "attempt":I
    .restart local v15    # "responseCode":I
    .restart local v16    # "lastError":Ljava/lang/Object;
    .restart local v17    # "$i$a$-repeat-GameAssetPackManager$downloadShard$1":I
    .restart local v18    # "expectedBytes":J
    .restart local v20    # "hostedRepack":Z
    .restart local v21    # "append":Z
    .restart local v24    # "connection":Ljava/net/HttpURLConnection;
    .restart local v26    # "hostedRange":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$HostedRange;
    .restart local v30    # "hostedBytes":J
    .restart local v32    # "existing":J
    .restart local v37    # "initial":J
    .restart local p1    # "pack":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;
    .restart local p2    # "shard":Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;
    .restart local p3    # "cache":Ljava/io/File;
    .restart local p4    # "shardProgress":Ljava/util/concurrent/ConcurrentHashMap;
    .restart local p5    # "listener":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;
    .restart local p6    # "task":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;
    :catchall_10
    move-exception v0

    move-object v3, v0

    :try_start_29
    invoke-static {v1, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v8    # "partial":Ljava/io/File;
    .end local v9    # "completed":Ljava/io/File;
    .end local v11    # "attempt":I
    .end local v16    # "lastError":Ljava/lang/Object;
    .end local v17    # "$i$a$-repeat-GameAssetPackManager$downloadShard$1":I
    .end local v18    # "expectedBytes":J
    .end local v20    # "hostedRepack":Z
    .end local v24    # "connection":Ljava/net/HttpURLConnection;
    .end local v32    # "existing":J
    .end local p1    # "pack":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;
    .end local p2    # "shard":Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;
    .end local p3    # "cache":Ljava/io/File;
    .end local p4    # "shardProgress":Ljava/util/concurrent/ConcurrentHashMap;
    .end local p5    # "listener":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;
    .end local p6    # "task":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;
    throw v3

    .line 309
    .end local v15    # "responseCode":I
    .end local v21    # "append":Z
    .end local v26    # "hostedRange":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$HostedRange;
    .end local v30    # "hostedBytes":J
    .end local v37    # "initial":J
    .restart local v10    # "partial":Ljava/io/File;
    .restart local v16    # "lastError":Ljava/lang/Object;
    .restart local v17    # "$i$a$-repeat-GameAssetPackManager$downloadShard$1":I
    .restart local v18    # "expectedBytes":J
    .restart local v20    # "hostedRepack":Z
    .restart local v24    # "connection":Ljava/net/HttpURLConnection;
    .restart local v28    # "completed":Ljava/io/File;
    .restart local v29    # "attempt":I
    .restart local v32    # "existing":J
    .restart local p1    # "pack":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;
    .restart local p2    # "shard":Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;
    .restart local p3    # "cache":Ljava/io/File;
    .restart local p4    # "shardProgress":Ljava/util/concurrent/ConcurrentHashMap;
    .restart local p5    # "listener":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;
    .restart local p6    # "task":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;
    :catchall_11
    move-exception v0

    move-object v8, v10

    move-object/from16 v40, v11

    move-object v10, v12

    move/from16 v23, v21

    move-object/from16 v9, v28

    move/from16 v11, v29

    const/16 v29, 0x0

    move-object/from16 v1, v24

    .end local v10    # "partial":Ljava/io/File;
    .end local v28    # "completed":Ljava/io/File;
    .end local v29    # "attempt":I
    .restart local v8    # "partial":Ljava/io/File;
    .restart local v9    # "completed":Ljava/io/File;
    .restart local v11    # "attempt":I
    goto/16 :goto_13

    .line 270
    .end local v11    # "attempt":I
    .end local v24    # "connection":Ljava/net/HttpURLConnection;
    .end local v32    # "existing":J
    .local v2, "responseCode":I
    .local v3, "connection":Ljava/net/HttpURLConnection;
    .local v6, "existing":J
    .local v8, "attempt":I
    .restart local v10    # "partial":Ljava/io/File;
    :cond_1b
    move v15, v2

    move-object/from16 v24, v3

    move-wide/from16 v32, v6

    move-object/from16 v40, v11

    const/16 v23, 0x1

    const/16 v29, 0x0

    move v11, v8

    move-object v8, v10

    move-object v10, v12

    .end local v2    # "responseCode":I
    .end local v3    # "connection":Ljava/net/HttpURLConnection;
    .end local v6    # "existing":J
    .end local v10    # "partial":Ljava/io/File;
    .local v8, "partial":Ljava/io/File;
    .restart local v11    # "attempt":I
    .restart local v15    # "responseCode":I
    .restart local v24    # "connection":Ljava/net/HttpURLConnection;
    .restart local v32    # "existing":J
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;->getName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "HTTP "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v8    # "partial":Ljava/io/File;
    .end local v9    # "completed":Ljava/io/File;
    .end local v11    # "attempt":I
    .end local v16    # "lastError":Ljava/lang/Object;
    .end local v17    # "$i$a$-repeat-GameAssetPackManager$downloadShard$1":I
    .end local v18    # "expectedBytes":J
    .end local v20    # "hostedRepack":Z
    .end local v24    # "connection":Ljava/net/HttpURLConnection;
    .end local v32    # "existing":J
    .end local p1    # "pack":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;
    .end local p2    # "shard":Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;
    .end local p3    # "cache":Ljava/io/File;
    .end local p4    # "shardProgress":Ljava/util/concurrent/ConcurrentHashMap;
    .end local p5    # "listener":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;
    .end local p6    # "task":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;
    throw v0
    :try_end_29
    .catchall {:try_start_29 .. :try_end_29} :catchall_12

    .line 309
    .end local v15    # "responseCode":I
    .restart local v8    # "partial":Ljava/io/File;
    .restart local v9    # "completed":Ljava/io/File;
    .restart local v11    # "attempt":I
    .restart local v16    # "lastError":Ljava/lang/Object;
    .restart local v17    # "$i$a$-repeat-GameAssetPackManager$downloadShard$1":I
    .restart local v18    # "expectedBytes":J
    .restart local v20    # "hostedRepack":Z
    .restart local v24    # "connection":Ljava/net/HttpURLConnection;
    .restart local v32    # "existing":J
    .restart local p1    # "pack":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;
    .restart local p2    # "shard":Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;
    .restart local p3    # "cache":Ljava/io/File;
    .restart local p4    # "shardProgress":Ljava/util/concurrent/ConcurrentHashMap;
    .restart local p5    # "listener":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;
    .restart local p6    # "task":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;
    :catchall_12
    move-exception v0

    move-object/from16 v1, v24

    goto :goto_13

    .end local v11    # "attempt":I
    .end local v24    # "connection":Ljava/net/HttpURLConnection;
    .end local v32    # "existing":J
    .restart local v3    # "connection":Ljava/net/HttpURLConnection;
    .restart local v6    # "existing":J
    .local v8, "attempt":I
    .restart local v10    # "partial":Ljava/io/File;
    :catchall_13
    move-exception v0

    move-object/from16 v24, v3

    move-wide/from16 v32, v6

    move-object/from16 v40, v11

    const/16 v23, 0x1

    const/16 v29, 0x0

    move v11, v8

    move-object v8, v10

    move-object v10, v12

    move-object/from16 v1, v24

    .end local v3    # "connection":Ljava/net/HttpURLConnection;
    .end local v6    # "existing":J
    .end local v10    # "partial":Ljava/io/File;
    .local v8, "partial":Ljava/io/File;
    .restart local v11    # "attempt":I
    .restart local v24    # "connection":Ljava/net/HttpURLConnection;
    .restart local v32    # "existing":J
    goto :goto_13

    .end local v11    # "attempt":I
    .end local v24    # "connection":Ljava/net/HttpURLConnection;
    .end local v32    # "existing":J
    .local v1, "connection":Ljava/net/HttpURLConnection;
    .restart local v6    # "existing":J
    .local v8, "attempt":I
    .restart local v10    # "partial":Ljava/io/File;
    :catchall_14
    move-exception v0

    move-object/from16 v26, v1

    move/from16 v23, v4

    move/from16 v29, v5

    move-wide/from16 v32, v6

    move-object/from16 v40, v11

    goto :goto_12

    :catchall_15
    move-exception v0

    move-object/from16 v26, v1

    move/from16 v23, v4

    move-wide/from16 v32, v6

    move-object/from16 v40, v11

    goto :goto_11

    :catchall_16
    move-exception v0

    move-object/from16 v26, v1

    move-wide/from16 v32, v6

    move-object/from16 v40, v11

    const/16 v23, 0x1

    :goto_11
    const/16 v29, 0x0

    :goto_12
    move v11, v8

    move-object v8, v10

    move-object v10, v12

    .end local v6    # "existing":J
    .end local v10    # "partial":Ljava/io/File;
    .local v8, "partial":Ljava/io/File;
    .restart local v11    # "attempt":I
    .restart local v32    # "existing":J
    :goto_13
    if-eqz v1, :cond_1c

    move-object v2, v1

    .line 544
    .local v2, "p0":Ljava/net/HttpURLConnection;
    const/4 v3, 0x0

    .local v3, "$i$a$-let-GameAssetPackManager$downloadShard$1$3":I
    const/4 v4, 0x0

    .line 309
    .local v4, "$i$f$downloadShard$lambda$18$stub_for_inlining":I
    :try_start_2a
    invoke-virtual {v10, v2}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;->releaseConnection$app_debug(Ljava/net/HttpURLConnection;)V

    .end local v2    # "p0":Ljava/net/HttpURLConnection;
    .end local v3    # "$i$a$-let-GameAssetPackManager$downloadShard$1$3":I
    .end local v4    # "$i$f$downloadShard$lambda$18$stub_for_inlining":I
    goto :goto_14

    .line 338
    .end local v1    # "connection":Ljava/net/HttpURLConnection;
    .end local v18    # "expectedBytes":J
    .end local v20    # "hostedRepack":Z
    .end local v32    # "existing":J
    :catch_15
    move-exception v0

    goto :goto_15

    .line 335
    :catch_16
    move-exception v0

    goto/16 :goto_17

    .line 333
    :catch_17
    move-exception v0

    goto/16 :goto_18

    .line 309
    .end local v8    # "partial":Ljava/io/File;
    .end local v9    # "completed":Ljava/io/File;
    .end local v11    # "attempt":I
    .end local v16    # "lastError":Ljava/lang/Object;
    .end local v17    # "$i$a$-repeat-GameAssetPackManager$downloadShard$1":I
    .end local p1    # "pack":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;
    .end local p2    # "shard":Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;
    .end local p3    # "cache":Ljava/io/File;
    .end local p4    # "shardProgress":Ljava/util/concurrent/ConcurrentHashMap;
    .end local p5    # "listener":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;
    .end local p6    # "task":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;
    .restart local v1    # "connection":Ljava/net/HttpURLConnection;
    .restart local v18    # "expectedBytes":J
    .restart local v20    # "hostedRepack":Z
    .restart local v32    # "existing":J
    :cond_1c
    :goto_14
    throw v0
    :try_end_2a
    .catch Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallCancelledException; {:try_start_2a .. :try_end_2a} :catch_17
    .catch Ljava/lang/InterruptedException; {:try_start_2a .. :try_end_2a} :catch_16
    .catch Ljava/lang/Exception; {:try_start_2a .. :try_end_2a} :catch_15

    .line 338
    .end local v1    # "connection":Ljava/net/HttpURLConnection;
    .end local v18    # "expectedBytes":J
    .end local v20    # "hostedRepack":Z
    .end local v32    # "existing":J
    .local v8, "attempt":I
    .restart local v9    # "completed":Ljava/io/File;
    .restart local v10    # "partial":Ljava/io/File;
    .restart local v16    # "lastError":Ljava/lang/Object;
    .restart local v17    # "$i$a$-repeat-GameAssetPackManager$downloadShard$1":I
    .restart local p1    # "pack":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;
    .restart local p2    # "shard":Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;
    .restart local p3    # "cache":Ljava/io/File;
    .restart local p4    # "shardProgress":Ljava/util/concurrent/ConcurrentHashMap;
    .restart local p5    # "listener":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;
    .restart local p6    # "task":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;
    :catch_18
    move-exception v0

    move-object/from16 v40, v11

    const/16 v23, 0x1

    const/16 v29, 0x0

    move v11, v8

    move-object v8, v10

    move-object v10, v12

    .end local v10    # "partial":Ljava/io/File;
    .local v8, "partial":Ljava/io/File;
    .restart local v11    # "attempt":I
    goto :goto_15

    .line 335
    .end local v11    # "attempt":I
    .local v8, "attempt":I
    .restart local v10    # "partial":Ljava/io/File;
    :catch_19
    move-exception v0

    move v11, v8

    move-object v8, v10

    move-object v10, v12

    .end local v10    # "partial":Ljava/io/File;
    .local v8, "partial":Ljava/io/File;
    .restart local v11    # "attempt":I
    goto/16 :goto_17

    .line 333
    .end local v11    # "attempt":I
    .local v8, "attempt":I
    .restart local v10    # "partial":Ljava/io/File;
    :catch_1a
    move-exception v0

    move v11, v8

    move-object v8, v10

    move-object v10, v12

    .end local v10    # "partial":Ljava/io/File;
    .local v8, "partial":Ljava/io/File;
    .restart local v11    # "attempt":I
    goto/16 :goto_18

    .line 338
    .end local v8    # "partial":Ljava/io/File;
    .end local v11    # "attempt":I
    .local v6, "attempt":I
    .restart local v10    # "partial":Ljava/io/File;
    :catch_1b
    move-exception v0

    move/from16 v23, v4

    move/from16 v22, v7

    move-object v8, v10

    move-object/from16 v40, v11

    move-object v10, v12

    const/16 v29, 0x0

    move v11, v6

    .line 339
    .end local v6    # "attempt":I
    .end local v10    # "partial":Ljava/io/File;
    .local v0, "error":Ljava/lang/Exception;
    .restart local v8    # "partial":Ljava/io/File;
    .restart local v11    # "attempt":I
    :goto_15
    move-object v12, v0

    .line 340
    .end local v16    # "lastError":Ljava/lang/Object;
    .local v12, "lastError":Ljava/lang/Object;
    const/4 v1, 0x5

    if-ge v11, v1, :cond_1d

    .line 341
    nop

    .line 342
    nop

    .line 343
    invoke-virtual/range {p4 .. p4}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    move-result-object v1

    const-string v2, "<get-values>(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Iterable;

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->sumOfLong(Ljava/lang/Iterable;)J

    move-result-wide v1

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;->getDownloadBytes()J

    move-result-wide v3

    invoke-static {v1, v2, v3, v4}, Lkotlin/ranges/RangesKt;->coerceAtMost(JJ)J

    move-result-wide v3

    .line 344
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;->getDownloadBytes()J

    move-result-wide v5

    .line 345
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;->getShards()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v14}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    add-int/lit8 v2, v11, 0x2

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "Part "

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v7, " paused; resuming ("

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/6)\u2026"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 341
    move-object/from16 v1, p0

    move-object/from16 v2, p5

    invoke-direct/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->postProgress(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;JJLjava/lang/String;)V

    .line 347
    add-int/lit8 v6, v11, 0x1

    int-to-long v1, v6

    const-wide/16 v3, 0x2ee

    mul-long/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V

    .line 350
    .end local v0    # "error":Ljava/lang/Exception;
    :cond_1d
    move-object/from16 v16, v12

    .line 227
    .end local v11    # "attempt":I
    .end local v12    # "lastError":Ljava/lang/Object;
    .end local v17    # "$i$a$-repeat-GameAssetPackManager$downloadShard$1":I
    .restart local v16    # "lastError":Ljava/lang/Object;
    :goto_16
    add-int/lit8 v7, v22, 0x1

    move-object/from16 v15, p3

    move-object v12, v10

    move-object/from16 v11, v40

    move-object v10, v8

    goto/16 :goto_0

    .line 335
    .end local v8    # "partial":Ljava/io/File;
    .restart local v6    # "attempt":I
    .restart local v10    # "partial":Ljava/io/File;
    .restart local v17    # "$i$a$-repeat-GameAssetPackManager$downloadShard$1":I
    :catch_1c
    move-exception v0

    move v11, v6

    move-object v8, v10

    move-object v10, v12

    .line 336
    .end local v6    # "attempt":I
    .end local v10    # "partial":Ljava/io/File;
    .local v0, "error":Ljava/lang/InterruptedException;
    .restart local v8    # "partial":Ljava/io/File;
    .restart local v11    # "attempt":I
    :goto_17
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    .line 337
    throw v0

    .line 333
    .end local v0    # "error":Ljava/lang/InterruptedException;
    .end local v8    # "partial":Ljava/io/File;
    .end local v11    # "attempt":I
    .restart local v6    # "attempt":I
    .restart local v10    # "partial":Ljava/io/File;
    :catch_1d
    move-exception v0

    move v11, v6

    move-object v8, v10

    move-object v10, v12

    .line 334
    .end local v6    # "attempt":I
    .end local v10    # "partial":Ljava/io/File;
    .local v0, "error":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallCancelledException;
    .restart local v8    # "partial":Ljava/io/File;
    .restart local v11    # "attempt":I
    :goto_18
    throw v0

    .line 351
    .end local v0    # "error":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallCancelledException;
    .end local v8    # "partial":Ljava/io/File;
    .end local v11    # "attempt":I
    .end local v17    # "$i$a$-repeat-GameAssetPackManager$downloadShard$1":I
    .restart local v10    # "partial":Ljava/io/File;
    :cond_1e
    move-object v8, v10

    move-object v10, v12

    .end local v10    # "partial":Ljava/io/File;
    .restart local v8    # "partial":Ljava/io/File;
    move-object/from16 v0, v16

    check-cast v0, Ljava/lang/Exception;

    if-eqz v0, :cond_1f

    goto :goto_19

    :cond_1f
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;->getName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Could not download "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    :goto_19
    check-cast v0, Ljava/lang/Throwable;

    throw v0
.end method

.method private final downloadUrl(Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;I)Ljava/lang/String;
    .locals 6
    .param p1, "shard"    # Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;
    .param p2, "attempt"    # I

    .line 360
    if-nez p2, :cond_0

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;->getUrl()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 361
    :cond_0
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;->getUrl()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/16 v3, 0x3f

    const/4 v4, 0x0

    invoke-static {v0, v3, v4, v1, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;CZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v3, 0x26

    :cond_1
    move v0, v3

    .line 362
    .local v0, "separator":C
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;->getUrl()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;->getSha256()Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x10

    invoke-static {v2, v3}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    .line 363
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, "pixelnavigator_sha="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "&request="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "-"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 362
    return-object v1
.end method

.method private final extractAsset(Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;Ljava/io/File;Ljava/io/File;)V
    .locals 23
    .param p1, "shard"    # Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;
    .param p2, "archive"    # Ljava/io/File;
    .param p3, "destination"    # Ljava/io/File;

    .line 467
    move-object/from16 v1, p3

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v2, ".zip"

    const/4 v3, 0x1

    invoke-static {v0, v2, v3}, Lkotlin/text/StringsKt;->endsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    const-string v2, "Unsafe map-pack entry"

    const-string v3, "getCanonicalPath(...)"

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/4 v6, 0x0

    if-nez v0, :cond_2

    .line 468
    new-instance v8, Ljava/io/File;

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v8, v1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 469
    .local v8, "output":Ljava/io/File;
    invoke-virtual/range {p3 .. p3}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v0

    sget-object v7, Ljava/io/File;->separator:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 470
    .local v0, "root":Ljava/lang/String;
    invoke-virtual {v8}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v7, v0, v5, v4, v6}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 471
    invoke-virtual {v8}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    .line 472
    :cond_0
    const/4 v11, 0x4

    const/4 v12, 0x0

    const/4 v9, 0x1

    const/4 v10, 0x0

    move-object/from16 v7, p2

    invoke-static/range {v7 .. v12}, Lkotlin/io/FilesKt;->copyTo$default(Ljava/io/File;Ljava/io/File;ZIILjava/lang/Object;)Ljava/io/File;

    .line 473
    return-void

    .line 470
    :cond_1
    new-instance v3, Ljava/lang/SecurityException;

    invoke-direct {v3, v2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 475
    .end local v0    # "root":Ljava/lang/String;
    .end local v8    # "output":Ljava/io/File;
    :cond_2
    invoke-virtual/range {p3 .. p3}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v0

    sget-object v7, Ljava/io/File;->separator:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 476
    .local v7, "root":Ljava/lang/String;
    new-instance v0, Ljava/util/zip/ZipFile;

    move-object/from16 v8, p2

    invoke-direct {v0, v8}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    move-object v9, v0

    check-cast v9, Ljava/io/Closeable;

    :try_start_0
    move-object v0, v9

    check-cast v0, Ljava/util/zip/ZipFile;

    move-object v10, v0

    .local v10, "zip":Ljava/util/zip/ZipFile;
    const/4 v11, 0x0

    .line 477
    .local v11, "$i$a$-use-GameAssetPackManager$extractAsset$1":I
    invoke-virtual {v10}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v0

    const-string v12, "entries(...)"

    invoke-static {v0, v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->iterator(Ljava/util/Enumeration;)Ljava/util/Iterator;

    move-result-object v0

    invoke-static {v0}, Lkotlin/sequences/SequencesKt;->asSequence(Ljava/util/Iterator;)Lkotlin/sequences/Sequence;

    move-result-object v0

    move-object v12, v0

    .local v12, "$this$forEach$iv":Lkotlin/sequences/Sequence;
    const/4 v13, 0x0

    .line 572
    .local v13, "$i$f$forEach":I
    invoke-interface {v12}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    .local v14, "element$iv":Ljava/lang/Object;
    move-object v15, v14

    check-cast v15, Ljava/util/zip/ZipEntry;

    .local v15, "entry":Ljava/util/zip/ZipEntry;
    const/16 v16, 0x0

    .line 478
    .local v16, "$i$a$-forEach-GameAssetPackManager$extractAsset$1$1":I
    new-instance v4, Ljava/io/File;

    invoke-virtual {v15}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v1, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 479
    .local v4, "output":Ljava/io/File;
    invoke-virtual {v4}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v19, v0

    const/4 v0, 0x2

    const/4 v1, 0x0

    invoke-static {v5, v7, v1, v0, v6}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5

    .line 480
    invoke-virtual {v15}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_8

    if-eqz v0, :cond_3

    :try_start_1
    invoke-virtual {v4}, Ljava/io/File;->mkdirs()Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object/from16 v22, v3

    move-object/from16 v17, v4

    move-object/from16 v18, v7

    const/4 v3, 0x2

    const/4 v4, 0x0

    goto :goto_1

    .line 476
    .end local v4    # "output":Ljava/io/File;
    .end local v10    # "zip":Ljava/util/zip/ZipFile;
    .end local v11    # "$i$a$-use-GameAssetPackManager$extractAsset$1":I
    .end local v12    # "$this$forEach$iv":Lkotlin/sequences/Sequence;
    .end local v13    # "$i$f$forEach":I
    .end local v14    # "element$iv":Ljava/lang/Object;
    .end local v15    # "entry":Ljava/util/zip/ZipEntry;
    .end local v16    # "$i$a$-forEach-GameAssetPackManager$extractAsset$1$1":I
    :catchall_0
    move-exception v0

    move-object v1, v0

    move-object/from16 v18, v7

    goto/16 :goto_4

    .line 481
    .restart local v4    # "output":Ljava/io/File;
    .restart local v10    # "zip":Ljava/util/zip/ZipFile;
    .restart local v11    # "$i$a$-use-GameAssetPackManager$extractAsset$1":I
    .restart local v12    # "$this$forEach$iv":Lkotlin/sequences/Sequence;
    .restart local v13    # "$i$f$forEach":I
    .restart local v14    # "element$iv":Ljava/lang/Object;
    .restart local v15    # "entry":Ljava/util/zip/ZipEntry;
    .restart local v16    # "$i$a$-forEach-GameAssetPackManager$extractAsset$1$1":I
    :cond_3
    :try_start_2
    invoke-virtual {v4}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_8

    if-eqz v0, :cond_4

    :try_start_3
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 482
    :cond_4
    :try_start_4
    invoke-virtual {v10, v15}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/io/Closeable;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_8

    :try_start_5
    move-object v0, v1

    check-cast v0, Ljava/io/InputStream;

    move-object v5, v0

    .line 544
    .local v5, "input":Ljava/io/InputStream;
    const/16 v20, 0x0

    .local v20, "$i$a$-use-GameAssetPackManager$extractAsset$1$1$1":I
    new-instance v0, Ljava/io/FileOutputStream;

    .line 482
    invoke-direct {v0, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    move-object v6, v0

    check-cast v6, Ljava/io/Closeable;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    :try_start_6
    move-object v0, v6

    check-cast v0, Ljava/io/OutputStream;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 544
    .local v0, "p0":Ljava/io/OutputStream;
    const/16 v21, 0x0

    .line 482
    .local v21, "$i$a$-use-GameAssetPackManager$extractAsset$1$1$1$1":I
    move-object/from16 v22, v3

    move-object/from16 v17, v4

    move-object/from16 v18, v7

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/4 v7, 0x0

    .end local v4    # "output":Ljava/io/File;
    .end local v7    # "root":Ljava/lang/String;
    .local v17, "output":Ljava/io/File;
    .local v18, "root":Ljava/lang/String;
    :try_start_7
    invoke-static {v5, v0, v4, v3, v7}, Lkotlin/io/ByteStreamsKt;->copyTo$default(Ljava/io/InputStream;Ljava/io/OutputStream;IILjava/lang/Object;)J
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .end local v0    # "p0":Ljava/io/OutputStream;
    .end local v21    # "$i$a$-use-GameAssetPackManager$extractAsset$1$1$1$1":I
    :try_start_8
    invoke-static {v6, v7}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v5    # "input":Ljava/io/InputStream;
    .end local v20    # "$i$a$-use-GameAssetPackManager$extractAsset$1$1$1":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    :try_start_9
    invoke-static {v1, v7}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_7

    .line 484
    :goto_1
    nop

    .line 572
    .end local v15    # "entry":Ljava/util/zip/ZipEntry;
    .end local v16    # "$i$a$-forEach-GameAssetPackManager$extractAsset$1$1":I
    .end local v17    # "output":Ljava/io/File;
    move-object/from16 v1, p3

    move v5, v4

    move-object/from16 v7, v18

    move-object/from16 v0, v19

    const/4 v6, 0x0

    move v4, v3

    move-object/from16 v3, v22

    .end local v14    # "element$iv":Ljava/lang/Object;
    goto/16 :goto_0

    .line 482
    .restart local v14    # "element$iv":Ljava/lang/Object;
    .restart local v15    # "entry":Ljava/util/zip/ZipEntry;
    .restart local v16    # "$i$a$-forEach-GameAssetPackManager$extractAsset$1$1":I
    .restart local v17    # "output":Ljava/io/File;
    :catchall_1
    move-exception v0

    move-object v2, v0

    goto :goto_3

    .restart local v5    # "input":Ljava/io/InputStream;
    .restart local v20    # "$i$a$-use-GameAssetPackManager$extractAsset$1$1$1":I
    :catchall_2
    move-exception v0

    move-object v2, v0

    goto :goto_2

    .end local v17    # "output":Ljava/io/File;
    .end local v18    # "root":Ljava/lang/String;
    .restart local v4    # "output":Ljava/io/File;
    .restart local v7    # "root":Ljava/lang/String;
    :catchall_3
    move-exception v0

    move-object/from16 v17, v4

    move-object/from16 v18, v7

    move-object v2, v0

    .end local v4    # "output":Ljava/io/File;
    .end local v5    # "input":Ljava/io/InputStream;
    .end local v7    # "root":Ljava/lang/String;
    .end local v10    # "zip":Ljava/util/zip/ZipFile;
    .end local v11    # "$i$a$-use-GameAssetPackManager$extractAsset$1":I
    .end local v12    # "$this$forEach$iv":Lkotlin/sequences/Sequence;
    .end local v13    # "$i$f$forEach":I
    .end local v14    # "element$iv":Ljava/lang/Object;
    .end local v15    # "entry":Ljava/util/zip/ZipEntry;
    .end local v16    # "$i$a$-forEach-GameAssetPackManager$extractAsset$1$1":I
    .end local v20    # "$i$a$-use-GameAssetPackManager$extractAsset$1$1$1":I
    .end local p1    # "shard":Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;
    .end local p2    # "archive":Ljava/io/File;
    .end local p3    # "destination":Ljava/io/File;
    :goto_2
    :try_start_a
    throw v2
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    .restart local v5    # "input":Ljava/io/InputStream;
    .restart local v10    # "zip":Ljava/util/zip/ZipFile;
    .restart local v11    # "$i$a$-use-GameAssetPackManager$extractAsset$1":I
    .restart local v12    # "$this$forEach$iv":Lkotlin/sequences/Sequence;
    .restart local v13    # "$i$f$forEach":I
    .restart local v14    # "element$iv":Ljava/lang/Object;
    .restart local v15    # "entry":Ljava/util/zip/ZipEntry;
    .restart local v16    # "$i$a$-forEach-GameAssetPackManager$extractAsset$1$1":I
    .restart local v17    # "output":Ljava/io/File;
    .restart local v18    # "root":Ljava/lang/String;
    .restart local v20    # "$i$a$-use-GameAssetPackManager$extractAsset$1$1$1":I
    .restart local p1    # "shard":Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;
    .restart local p2    # "archive":Ljava/io/File;
    .restart local p3    # "destination":Ljava/io/File;
    :catchall_4
    move-exception v0

    move-object v3, v0

    :try_start_b
    invoke-static {v6, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v10    # "zip":Ljava/util/zip/ZipFile;
    .end local v11    # "$i$a$-use-GameAssetPackManager$extractAsset$1":I
    .end local v12    # "$this$forEach$iv":Lkotlin/sequences/Sequence;
    .end local v13    # "$i$f$forEach":I
    .end local v14    # "element$iv":Ljava/lang/Object;
    .end local v15    # "entry":Ljava/util/zip/ZipEntry;
    .end local v16    # "$i$a$-forEach-GameAssetPackManager$extractAsset$1$1":I
    .end local v17    # "output":Ljava/io/File;
    .end local v18    # "root":Ljava/lang/String;
    .end local p1    # "shard":Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;
    .end local p2    # "archive":Ljava/io/File;
    .end local p3    # "destination":Ljava/io/File;
    throw v3
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_1

    .end local v5    # "input":Ljava/io/InputStream;
    .end local v20    # "$i$a$-use-GameAssetPackManager$extractAsset$1$1$1":I
    .restart local v4    # "output":Ljava/io/File;
    .restart local v7    # "root":Ljava/lang/String;
    .restart local v10    # "zip":Ljava/util/zip/ZipFile;
    .restart local v11    # "$i$a$-use-GameAssetPackManager$extractAsset$1":I
    .restart local v12    # "$this$forEach$iv":Lkotlin/sequences/Sequence;
    .restart local v13    # "$i$f$forEach":I
    .restart local v14    # "element$iv":Ljava/lang/Object;
    .restart local v15    # "entry":Ljava/util/zip/ZipEntry;
    .restart local v16    # "$i$a$-forEach-GameAssetPackManager$extractAsset$1$1":I
    .restart local p1    # "shard":Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;
    .restart local p2    # "archive":Ljava/io/File;
    .restart local p3    # "destination":Ljava/io/File;
    :catchall_5
    move-exception v0

    move-object/from16 v17, v4

    move-object/from16 v18, v7

    move-object v2, v0

    .end local v4    # "output":Ljava/io/File;
    .end local v7    # "root":Ljava/lang/String;
    .end local v10    # "zip":Ljava/util/zip/ZipFile;
    .end local v11    # "$i$a$-use-GameAssetPackManager$extractAsset$1":I
    .end local v12    # "$this$forEach$iv":Lkotlin/sequences/Sequence;
    .end local v13    # "$i$f$forEach":I
    .end local v14    # "element$iv":Ljava/lang/Object;
    .end local v15    # "entry":Ljava/util/zip/ZipEntry;
    .end local v16    # "$i$a$-forEach-GameAssetPackManager$extractAsset$1$1":I
    .end local p1    # "shard":Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;
    .end local p2    # "archive":Ljava/io/File;
    .end local p3    # "destination":Ljava/io/File;
    :goto_3
    :try_start_c
    throw v2
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    .restart local v10    # "zip":Ljava/util/zip/ZipFile;
    .restart local v11    # "$i$a$-use-GameAssetPackManager$extractAsset$1":I
    .restart local v12    # "$this$forEach$iv":Lkotlin/sequences/Sequence;
    .restart local v13    # "$i$f$forEach":I
    .restart local v14    # "element$iv":Ljava/lang/Object;
    .restart local v15    # "entry":Ljava/util/zip/ZipEntry;
    .restart local v16    # "$i$a$-forEach-GameAssetPackManager$extractAsset$1$1":I
    .restart local v17    # "output":Ljava/io/File;
    .restart local v18    # "root":Ljava/lang/String;
    .restart local p1    # "shard":Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;
    .restart local p2    # "archive":Ljava/io/File;
    .restart local p3    # "destination":Ljava/io/File;
    :catchall_6
    move-exception v0

    move-object v3, v0

    :try_start_d
    invoke-static {v1, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v18    # "root":Ljava/lang/String;
    .end local p1    # "shard":Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;
    .end local p2    # "archive":Ljava/io/File;
    .end local p3    # "destination":Ljava/io/File;
    throw v3

    .line 479
    .end local v17    # "output":Ljava/io/File;
    .restart local v4    # "output":Ljava/io/File;
    .restart local v7    # "root":Ljava/lang/String;
    .restart local p1    # "shard":Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;
    .restart local p2    # "archive":Ljava/io/File;
    .restart local p3    # "destination":Ljava/io/File;
    :cond_5
    move-object/from16 v17, v4

    move-object/from16 v18, v7

    .end local v4    # "output":Ljava/io/File;
    .end local v7    # "root":Ljava/lang/String;
    .restart local v17    # "output":Ljava/io/File;
    .restart local v18    # "root":Ljava/lang/String;
    new-instance v0, Ljava/lang/SecurityException;

    invoke-direct {v0, v2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .end local v18    # "root":Ljava/lang/String;
    .end local p1    # "shard":Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;
    .end local p2    # "archive":Ljava/io/File;
    .end local p3    # "destination":Ljava/io/File;
    throw v0

    .line 573
    .end local v14    # "element$iv":Ljava/lang/Object;
    .end local v15    # "entry":Ljava/util/zip/ZipEntry;
    .end local v16    # "$i$a$-forEach-GameAssetPackManager$extractAsset$1$1":I
    .end local v17    # "output":Ljava/io/File;
    .restart local v7    # "root":Ljava/lang/String;
    .restart local p1    # "shard":Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;
    .restart local p2    # "archive":Ljava/io/File;
    .restart local p3    # "destination":Ljava/io/File;
    :cond_6
    move-object/from16 v18, v7

    .line 485
    .end local v7    # "root":Ljava/lang/String;
    .end local v12    # "$this$forEach$iv":Lkotlin/sequences/Sequence;
    .end local v13    # "$i$f$forEach":I
    .restart local v18    # "root":Ljava/lang/String;
    nop

    .end local v10    # "zip":Ljava/util/zip/ZipFile;
    .end local v11    # "$i$a$-use-GameAssetPackManager$extractAsset$1":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_7

    .line 476
    const/4 v0, 0x0

    invoke-static {v9, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 486
    return-void

    .line 476
    :catchall_7
    move-exception v0

    move-object v1, v0

    goto :goto_4

    .end local v18    # "root":Ljava/lang/String;
    .restart local v7    # "root":Ljava/lang/String;
    :catchall_8
    move-exception v0

    move-object/from16 v18, v7

    move-object v1, v0

    .end local v7    # "root":Ljava/lang/String;
    .end local p1    # "shard":Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;
    .end local p2    # "archive":Ljava/io/File;
    .end local p3    # "destination":Ljava/io/File;
    :goto_4
    :try_start_e
    throw v1
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_9

    .restart local v18    # "root":Ljava/lang/String;
    .restart local p1    # "shard":Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;
    .restart local p2    # "archive":Ljava/io/File;
    .restart local p3    # "destination":Ljava/io/File;
    :catchall_9
    move-exception v0

    move-object v2, v0

    invoke-static {v9, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v2
.end method

.method private final finishPartial(Ljava/io/File;Ljava/io/File;Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;)V
    .locals 8
    .param p1, "partial"    # Ljava/io/File;
    .param p2, "completed"    # Ljava/io/File;
    .param p3, "shard"    # Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;

    .line 423
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p2}, Ljava/io/File;->delete()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 424
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual {p3}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;->getName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Could not replace "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 426
    :cond_1
    :goto_0
    invoke-virtual {p1, p2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    const-string v1, "Could not finish "

    if-nez v0, :cond_3

    .line 427
    const/4 v6, 0x4

    const/4 v7, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x0

    move-object v2, p1

    move-object v3, p2

    invoke-static/range {v2 .. v7}, Lkotlin/io/FilesKt;->copyTo$default(Ljava/io/File;Ljava/io/File;ZIILjava/lang/Object;)Ljava/io/File;

    .line 428
    invoke-direct {p0, p2, p3}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->verifyShard(Ljava/io/File;Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 432
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    goto :goto_1

    .line 429
    :cond_2
    invoke-virtual {p2}, Ljava/io/File;->delete()Z

    .line 430
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual {p3}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;->getName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 434
    :cond_3
    :goto_1
    invoke-direct {p0, p2, p3}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->verifyShard(Ljava/io/File;Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 438
    return-void

    .line 435
    :cond_4
    invoke-virtual {p2}, Ljava/io/File;->delete()Z

    .line 436
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual {p3}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;->getName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private final hostedPackMismatch(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;J)Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$HostedPackMismatchException;
    .locals 7
    .param p1, "pack"    # Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;
    .param p2, "shard"    # Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;
    .param p3, "hostedBytes"    # J

    .line 397
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;

    .line 544
    .local v0, "$this$hostedPackMismatch_u24lambda_u2421":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;
    const/4 v1, 0x0

    .line 397
    .local v1, "$i$a$-runCatching-GameAssetPackManager$hostedPackMismatch$uploadPath$1":I
    new-instance v2, Ljava/net/URL;

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;->getUrl()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/net/URL;->getPath()Ljava/lang/String;

    move-result-object v2

    const-string v3, "getPath(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "/main/"

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static {v2, v3, v5, v4, v5}, Lkotlin/text/StringsKt;->substringAfter$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .end local v0    # "$this$hostedPackMismatch_u24lambda_u2421":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;
    .end local v1    # "$i$a$-runCatching-GameAssetPackManager$hostedPackMismatch$uploadPath$1":I
    invoke-static {v2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_0
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    move-object v0, v1

    :cond_0
    check-cast v0, Ljava/lang/String;

    .line 398
    .local v0, "uploadPath":Ljava/lang/String;
    new-instance v1, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$HostedPackMismatchException;

    .line 399
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;->getDisplayName()Ljava/lang/String;

    move-result-object v2

    .line 400
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;->getBytes()J

    move-result-wide v3

    .line 401
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "The hosted "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " map pack does not match this PixelNavigator build ("

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " bytes online; "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " required). Install the latest APK. If this is already the latest build, republish "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " and tap Retry."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 398
    invoke-direct {v1, v2}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$HostedPackMismatchException;-><init>(Ljava/lang/String;)V

    return-object v1
.end method

.method private final hostedRange(Ljava/net/HttpURLConnection;)Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$HostedRange;
    .locals 17
    .param p1, "connection"    # Ljava/net/HttpURLConnection;

    .line 376
    const-string v0, "Content-Range"

    move-object/from16 v1, p1

    invoke-virtual {v1, v0}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    if-nez v0, :cond_0

    return-object v2

    .line 377
    .local v0, "value":Ljava/lang/String;
    :cond_0
    sget-object v3, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->CONTENT_RANGE:Lkotlin/text/Regex;

    move-object v4, v0

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v3, v4}, Lkotlin/text/Regex;->matchEntire(Ljava/lang/CharSequence;)Lkotlin/text/MatchResult;

    move-result-object v3

    if-nez v3, :cond_1

    return-object v2

    .line 378
    .local v3, "match":Lkotlin/text/MatchResult;
    :cond_1
    invoke-interface {v3}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v4

    const/4 v5, 0x1

    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {v4}, Lkotlin/text/StringsKt;->toLongOrNull(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v4

    if-eqz v4, :cond_6

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    .line 379
    .local v4, "start":J
    invoke-interface {v3}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v6

    const/4 v7, 0x2

    invoke-interface {v6, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-static {v6}, Lkotlin/text/StringsKt;->toLongOrNull(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v6

    if-eqz v6, :cond_5

    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    move-wide v13, v6

    .line 380
    .local v13, "end":J
    invoke-interface {v3}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v6

    const/4 v7, 0x3

    invoke-interface {v6, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-static {v6}, Lkotlin/text/StringsKt;->toLongOrNull(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v6

    if-eqz v6, :cond_4

    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    move-wide v15, v6

    .line 381
    .local v15, "total":J
    const-wide/16 v6, 0x0

    cmp-long v6, v4, v6

    if-ltz v6, :cond_3

    cmp-long v6, v13, v4

    if-ltz v6, :cond_3

    cmp-long v6, v15, v13

    if-gtz v6, :cond_2

    goto :goto_0

    .line 382
    :cond_2
    new-instance v2, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$HostedRange;

    move-object v6, v2

    move-wide v7, v4

    move-wide v9, v13

    move-wide v11, v15

    invoke-direct/range {v6 .. v12}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$HostedRange;-><init>(JJJ)V

    return-object v2

    .line 381
    :cond_3
    :goto_0
    return-object v2

    .line 380
    .end local v15    # "total":J
    :cond_4
    return-object v2

    .line 379
    .end local v13    # "end":J
    :cond_5
    return-object v2

    .line 378
    .end local v4    # "start":J
    :cond_6
    return-object v2
.end method

.method private final hostedTotalBytes(Ljava/net/HttpURLConnection;I)J
    .locals 4
    .param p1, "connection"    # Ljava/net/HttpURLConnection;
    .param p2, "responseCode"    # I

    .line 386
    const-string v0, "Content-Range"

    invoke-virtual {p1, v0}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 387
    .local v0, "contentRange":Ljava/lang/String;
    if-eqz v0, :cond_0

    const/16 v1, 0x2f

    const-string v2, ""

    invoke-static {v0, v1, v2}, Lkotlin/text/StringsKt;->substringAfterLast(Ljava/lang/String;CLjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-static {v1}, Lkotlin/text/StringsKt;->toLongOrNull(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 388
    .local v1, "rangedTotal":Ljava/lang/Long;
    :goto_0
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    return-wide v2

    .line 389
    :cond_1
    const/16 v2, 0xc8

    if-ne p2, v2, :cond_2

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getContentLengthLong()J

    move-result-wide v2

    goto :goto_1

    :cond_2
    const-wide/16 v2, -0x1

    :goto_1
    return-wide v2
.end method

.method private final installLocked(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;)V
    .locals 28
    .param p1, "pack"    # Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;
    .param p2, "listener"    # Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;
    .param p3, "task"    # Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;

    .line 148
    move-object/from16 v14, p0

    move-object/from16 v15, p1

    move-object/from16 v13, p2

    move-object/from16 v11, p3

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;->getShards()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x3

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v12

    .line 149
    .local v12, "pool":Ljava/util/concurrent/ExecutorService;
    invoke-virtual {v11, v12}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;->setPool$app_debug(Ljava/util/concurrent/ExecutorService;)V

    .line 150
    new-instance v5, Ljava/io/File;

    iget-object v0, v14, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v0

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;->getGameId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;->getInstallVersion()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "game_asset_packs/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "/"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v5, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v0, v5

    .line 544
    .local v0, "$this$installLocked_u24lambda_u247":Ljava/io/File;
    const/4 v1, 0x0

    .line 150
    .local v1, "$i$a$-apply-GameAssetPackManager$installLocked$cache$1":I
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 151
    .end local v0    # "$this$installLocked_u24lambda_u247":Ljava/io/File;
    .end local v1    # "$i$a$-apply-GameAssetPackManager$installLocked$cache$1":I
    .local v5, "cache":Ljava/io/File;
    new-instance v6, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v6}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    .line 152
    .local v6, "shardProgress":Ljava/util/concurrent/ConcurrentHashMap;
    sget-object v0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;->DOWNLOADING:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;

    invoke-direct {v14, v13, v0, v15}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->postStage(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;)V

    .line 153
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;->getShards()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 545
    .local v9, "$i$f$map":I
    new-instance v1, Ljava/util/ArrayList;

    const/16 v10, 0xa

    invoke-static {v0, v10}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    move-object v8, v1

    check-cast v8, Ljava/util/Collection;

    .local v8, "destination$iv$iv":Ljava/util/Collection;
    move-object/from16 v16, v0

    .local v16, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/16 v17, 0x0

    .line 546
    .local v17, "$i$f$mapTo":I
    invoke-interface/range {v16 .. v16}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v18

    :goto_0
    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v19

    .line 547
    .local v19, "item$iv$iv":Ljava/lang/Object;
    move-object/from16 v20, v19

    check-cast v20, Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;

    .local v20, "shard":Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;
    const/16 v21, 0x0

    .line 154
    .local v21, "$i$a$-map-GameAssetPackManager$installLocked$futures$1":I
    new-instance v7, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$$ExternalSyntheticLambda0;

    move-object v1, v7

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v4, v20

    move-object v10, v7

    move-object/from16 v7, p2

    move-object/from16 v23, v0

    move-object v0, v8

    .end local v8    # "destination$iv$iv":Ljava/util/Collection;
    .local v0, "destination$iv$iv":Ljava/util/Collection;
    .local v23, "$this$map$iv":Ljava/lang/Iterable;
    move-object/from16 v8, p3

    invoke-direct/range {v1 .. v8}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$$ExternalSyntheticLambda0;-><init>(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;Ljava/io/File;Ljava/util/concurrent/ConcurrentHashMap;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;)V

    invoke-interface {v12, v10}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object v1

    .line 547
    .end local v20    # "shard":Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;
    .end local v21    # "$i$a$-map-GameAssetPackManager$installLocked$futures$1":I
    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object v8, v0

    move-object/from16 v0, v23

    const/16 v10, 0xa

    goto :goto_0

    .line 548
    .end local v19    # "item$iv$iv":Ljava/lang/Object;
    .end local v23    # "$this$map$iv":Ljava/lang/Iterable;
    .local v0, "$this$map$iv":Ljava/lang/Iterable;
    .restart local v8    # "destination$iv$iv":Ljava/util/Collection;
    :cond_0
    move-object/from16 v23, v0

    move-object v0, v8

    .end local v0    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v8    # "destination$iv$iv":Ljava/util/Collection;
    .end local v16    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v17    # "$i$f$mapTo":I
    .restart local v23    # "$this$map$iv":Ljava/lang/Iterable;
    check-cast v0, Ljava/util/List;

    .line 545
    nop

    .line 153
    .end local v9    # "$i$f$map":I
    .end local v23    # "$this$map$iv":Ljava/lang/Iterable;
    move-object v1, v0

    .line 156
    .local v1, "futures":Ljava/util/List;
    nop

    .line 157
    :try_start_0
    move-object v0, v1

    check-cast v0, Ljava/lang/Iterable;
    :try_end_0
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_0 .. :try_end_0} :catch_b
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_a

    .restart local v0    # "$this$map$iv":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 549
    .local v2, "$i$f$map":I
    :try_start_1
    new-instance v3, Ljava/util/ArrayList;

    const/16 v4, 0xa

    invoke-static {v0, v4}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v7

    invoke-direct {v3, v7}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v3, Ljava/util/Collection;

    .local v3, "destination$iv$iv":Ljava/util/Collection;
    move-object v7, v0

    .local v7, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 550
    .local v8, "$i$f$mapTo":I
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_1
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10
    :try_end_1
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_1 .. :try_end_1} :catch_9
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_a

    if-eqz v10, :cond_1

    :try_start_2
    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .line 551
    .local v10, "item$iv$iv":Ljava/lang/Object;
    move-object/from16 v16, v10

    check-cast v16, Ljava/util/concurrent/Future;

    move-object/from16 v17, v16

    .local v17, "future":Ljava/util/concurrent/Future;
    const/16 v16, 0x0

    .line 158
    .local v16, "$i$a$-map-GameAssetPackManager$installLocked$archives$1":I
    invoke-virtual/range {p3 .. p3}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;->ensureActive$app_debug()V

    .line 159
    sget-object v4, Ljava/util/concurrent/TimeUnit;->MINUTES:Ljava/util/concurrent/TimeUnit;
    :try_end_2
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_2 .. :try_end_2} :catch_3
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    move-object/from16 v18, v6

    move-object/from16 v19, v7

    .end local v6    # "shardProgress":Ljava/util/concurrent/ConcurrentHashMap;
    .end local v7    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .local v18, "shardProgress":Ljava/util/concurrent/ConcurrentHashMap;
    .local v19, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const-wide/16 v6, 0x8

    move-object/from16 v20, v0

    move-object/from16 v0, v17

    .end local v17    # "future":Ljava/util/concurrent/Future;
    .local v0, "future":Ljava/util/concurrent/Future;
    .local v20, "$this$map$iv":Ljava/lang/Iterable;
    :try_start_3
    invoke-interface {v0, v6, v7, v4}, Ljava/util/concurrent/Future;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/io/File;

    .line 551
    .end local v0    # "future":Ljava/util/concurrent/Future;
    .end local v16    # "$i$a$-map-GameAssetPackManager$installLocked$archives$1":I
    invoke-interface {v3, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
    :try_end_3
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    move-object/from16 v6, v18

    move-object/from16 v7, v19

    move-object/from16 v0, v20

    const/16 v4, 0xa

    goto :goto_1

    .line 164
    .end local v2    # "$i$f$map":I
    .end local v3    # "destination$iv$iv":Ljava/util/Collection;
    .end local v8    # "$i$f$mapTo":I
    .end local v10    # "item$iv$iv":Ljava/lang/Object;
    .end local v19    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v20    # "$this$map$iv":Ljava/lang/Iterable;
    :catch_0
    move-exception v0

    move-object/from16 v24, v12

    move-object v3, v13

    goto/16 :goto_7

    .line 161
    :catch_1
    move-exception v0

    move-object v2, v11

    move-object/from16 v24, v12

    move-object v3, v13

    goto/16 :goto_8

    .line 164
    .end local v18    # "shardProgress":Ljava/util/concurrent/ConcurrentHashMap;
    .restart local v6    # "shardProgress":Ljava/util/concurrent/ConcurrentHashMap;
    :catch_2
    move-exception v0

    move-object/from16 v18, v6

    move-object/from16 v24, v12

    move-object v3, v13

    .end local v6    # "shardProgress":Ljava/util/concurrent/ConcurrentHashMap;
    .restart local v18    # "shardProgress":Ljava/util/concurrent/ConcurrentHashMap;
    goto/16 :goto_7

    .line 161
    .end local v18    # "shardProgress":Ljava/util/concurrent/ConcurrentHashMap;
    .restart local v6    # "shardProgress":Ljava/util/concurrent/ConcurrentHashMap;
    :catch_3
    move-exception v0

    move-object/from16 v18, v6

    move-object v2, v11

    move-object/from16 v24, v12

    move-object v3, v13

    .end local v6    # "shardProgress":Ljava/util/concurrent/ConcurrentHashMap;
    .restart local v18    # "shardProgress":Ljava/util/concurrent/ConcurrentHashMap;
    goto/16 :goto_8

    .line 552
    .end local v18    # "shardProgress":Ljava/util/concurrent/ConcurrentHashMap;
    .local v0, "$this$map$iv":Ljava/lang/Iterable;
    .restart local v2    # "$i$f$map":I
    .restart local v3    # "destination$iv$iv":Ljava/util/Collection;
    .restart local v6    # "shardProgress":Ljava/util/concurrent/ConcurrentHashMap;
    .restart local v7    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .restart local v8    # "$i$f$mapTo":I
    :cond_1
    move-object/from16 v20, v0

    move-object/from16 v18, v6

    move-object/from16 v19, v7

    .end local v0    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v3    # "destination$iv$iv":Ljava/util/Collection;
    .end local v6    # "shardProgress":Ljava/util/concurrent/ConcurrentHashMap;
    .end local v7    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v8    # "$i$f$mapTo":I
    .restart local v18    # "shardProgress":Ljava/util/concurrent/ConcurrentHashMap;
    .restart local v20    # "$this$map$iv":Ljava/lang/Iterable;
    :try_start_4
    move-object v0, v3

    check-cast v0, Ljava/util/List;
    :try_end_4
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_4 .. :try_end_4} :catch_8
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_7

    .line 549
    nop

    .line 156
    .end local v2    # "$i$f$map":I
    .end local v20    # "$this$map$iv":Ljava/lang/Iterable;
    move-object v2, v0

    .line 170
    .local v2, "archives":Ljava/util/List;
    invoke-virtual/range {p3 .. p3}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;->ensureActive$app_debug()V

    .line 171
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;->getDownloadBytes()J

    move-result-wide v9

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;->getDownloadBytes()J

    move-result-wide v3

    const-string v0, "Download complete"

    move-object/from16 v7, p0

    move-object/from16 v8, p2

    const/16 v6, 0xa

    move-object/from16 v24, v12

    .end local v12    # "pool":Ljava/util/concurrent/ExecutorService;
    .local v24, "pool":Ljava/util/concurrent/ExecutorService;
    move-wide v11, v3

    move-object v3, v13

    move-object v13, v0

    invoke-direct/range {v7 .. v13}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->postProgress(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;JJLjava/lang/String;)V

    .line 173
    sget-object v0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;->EXTRACTING:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;

    invoke-direct {v14, v3, v0, v15}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->postStage(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;)V

    .line 174
    sget-object v0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->INSTANCE:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;

    iget-object v4, v14, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->context:Landroid/content/Context;

    const-string v13, "context"

    invoke-static {v4, v13}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v4, v15}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->installDirectory(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v4, v0

    .line 175
    .local v4, "parent":Ljava/io/File;
    invoke-virtual {v4}, Ljava/io/File;->mkdirs()Z

    .line 176
    new-instance v0, Ljava/io/File;

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;->getInstallVersion()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, ".installing-"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v0, v4, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v12, v0

    .line 177
    .local v12, "staging":Ljava/io/File;
    invoke-virtual {v12}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {v12}, Lkotlin/io/FilesKt;->deleteRecursively(Ljava/io/File;)Z

    .line 178
    :cond_2
    invoke-virtual {v12}, Ljava/io/File;->mkdirs()Z

    .line 179
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;->getShards()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    move-object v7, v2

    check-cast v7, Ljava/lang/Iterable;

    invoke-static {v0, v7}, Lkotlin/collections/CollectionsKt;->zip(Ljava/lang/Iterable;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .restart local v0    # "$this$map$iv":Ljava/lang/Iterable;
    const/16 v16, 0x0

    .line 553
    .local v16, "$i$f$map":I
    new-instance v7, Ljava/util/ArrayList;

    invoke-static {v0, v6}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v6

    invoke-direct {v7, v6}, Ljava/util/ArrayList;-><init>(I)V

    move-object v6, v7

    check-cast v6, Ljava/util/Collection;

    .local v6, "destination$iv$iv":Ljava/util/Collection;
    move-object/from16 v17, v0

    .local v17, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/16 v19, 0x0

    .line 554
    .local v19, "$i$f$mapTo":I
    invoke-interface/range {v17 .. v17}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v20

    :goto_2
    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v21

    .line 555
    .local v21, "item$iv$iv":Ljava/lang/Object;
    move-object/from16 v7, v21

    check-cast v7, Lkotlin/Pair;

    const/16 v22, 0x0

    .line 179
    .local v22, "$i$a$-map-GameAssetPackManager$installLocked$extraction$1":I
    invoke-virtual {v7}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v8

    move-object/from16 v23, v8

    check-cast v23, Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;

    .local v23, "shard":Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;
    invoke-virtual {v7}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v7

    move-object/from16 v25, v7

    check-cast v25, Ljava/io/File;

    .line 180
    .local v25, "archive":Ljava/io/File;
    new-instance v11, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$$ExternalSyntheticLambda4;

    move-object v7, v11

    move-object/from16 v8, p3

    move-object/from16 v9, p0

    move-object/from16 v10, v23

    move-object/from16 v26, v0

    move-object v0, v11

    .end local v0    # "$this$map$iv":Ljava/lang/Iterable;
    .local v26, "$this$map$iv":Ljava/lang/Iterable;
    move-object/from16 v11, v25

    move-object/from16 v27, v12

    .end local v12    # "staging":Ljava/io/File;
    .local v27, "staging":Ljava/io/File;
    invoke-direct/range {v7 .. v12}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$$ExternalSyntheticLambda4;-><init>(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;Ljava/io/File;Ljava/io/File;)V

    move-object/from16 v7, v24

    .end local v24    # "pool":Ljava/util/concurrent/ExecutorService;
    .local v7, "pool":Ljava/util/concurrent/ExecutorService;
    invoke-interface {v7, v0}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    move-result-object v0

    .line 183
    nop

    .line 555
    .end local v22    # "$i$a$-map-GameAssetPackManager$installLocked$extraction$1":I
    .end local v23    # "shard":Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;
    .end local v25    # "archive":Ljava/io/File;
    invoke-interface {v6, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v0, v26

    goto :goto_2

    .line 556
    .end local v7    # "pool":Ljava/util/concurrent/ExecutorService;
    .end local v21    # "item$iv$iv":Ljava/lang/Object;
    .end local v26    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v27    # "staging":Ljava/io/File;
    .restart local v0    # "$this$map$iv":Ljava/lang/Iterable;
    .restart local v12    # "staging":Ljava/io/File;
    .restart local v24    # "pool":Ljava/util/concurrent/ExecutorService;
    :cond_3
    move-object/from16 v26, v0

    move-object/from16 v27, v12

    move-object/from16 v7, v24

    .end local v0    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v6    # "destination$iv$iv":Ljava/util/Collection;
    .end local v12    # "staging":Ljava/io/File;
    .end local v17    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v19    # "$i$f$mapTo":I
    .end local v24    # "pool":Ljava/util/concurrent/ExecutorService;
    .restart local v7    # "pool":Ljava/util/concurrent/ExecutorService;
    .restart local v26    # "$this$map$iv":Ljava/lang/Iterable;
    .restart local v27    # "staging":Ljava/io/File;
    move-object v0, v6

    check-cast v0, Ljava/util/List;

    .line 553
    nop

    .line 179
    .end local v16    # "$i$f$map":I
    .end local v26    # "$this$map$iv":Ljava/lang/Iterable;
    move-object v6, v0

    .line 185
    .local v6, "extraction":Ljava/util/List;
    nop

    .line 186
    :try_start_5
    move-object v0, v6

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 557
    .local v8, "$i$f$forEach":I
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_3
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10
    :try_end_5
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_5 .. :try_end_5} :catch_6

    if-eqz v10, :cond_4

    :try_start_6
    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .local v10, "element$iv":Ljava/lang/Object;
    move-object v11, v10

    check-cast v11, Ljava/util/concurrent/Future;

    .local v11, "future":Ljava/util/concurrent/Future;
    const/4 v12, 0x0

    .line 187
    .local v12, "$i$a$-forEach-GameAssetPackManager$installLocked$1":I
    invoke-virtual/range {p3 .. p3}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;->ensureActive$app_debug()V

    .line 188
    move-object/from16 v16, v0

    .end local v0    # "$this$forEach$iv":Ljava/lang/Iterable;
    .local v16, "$this$forEach$iv":Ljava/lang/Iterable;
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MINUTES:Ljava/util/concurrent/TimeUnit;
    :try_end_6
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_6 .. :try_end_6} :catch_5

    move-object/from16 v24, v7

    move/from16 v17, v8

    .end local v7    # "pool":Ljava/util/concurrent/ExecutorService;
    .end local v8    # "$i$f$forEach":I
    .local v17, "$i$f$forEach":I
    .restart local v24    # "pool":Ljava/util/concurrent/ExecutorService;
    const-wide/16 v7, 0x4

    :try_start_7
    invoke-interface {v11, v7, v8, v0}, Ljava/util/concurrent/Future;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;
    :try_end_7
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_7 .. :try_end_7} :catch_4

    .line 189
    nop

    .line 557
    .end local v11    # "future":Ljava/util/concurrent/Future;
    .end local v12    # "$i$a$-forEach-GameAssetPackManager$installLocked$1":I
    move-object/from16 v0, v16

    move/from16 v8, v17

    move-object/from16 v7, v24

    .end local v10    # "element$iv":Ljava/lang/Object;
    goto :goto_3

    .line 190
    .end local v16    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v17    # "$i$f$forEach":I
    :catch_4
    move-exception v0

    move-object/from16 v7, v27

    goto/16 :goto_5

    .end local v24    # "pool":Ljava/util/concurrent/ExecutorService;
    .restart local v7    # "pool":Ljava/util/concurrent/ExecutorService;
    :catch_5
    move-exception v0

    move-object/from16 v24, v7

    move-object/from16 v7, v27

    .end local v7    # "pool":Ljava/util/concurrent/ExecutorService;
    .restart local v24    # "pool":Ljava/util/concurrent/ExecutorService;
    goto/16 :goto_5

    .line 558
    .end local v24    # "pool":Ljava/util/concurrent/ExecutorService;
    .restart local v0    # "$this$forEach$iv":Ljava/lang/Iterable;
    .restart local v7    # "pool":Ljava/util/concurrent/ExecutorService;
    .restart local v8    # "$i$f$forEach":I
    :cond_4
    move-object/from16 v16, v0

    move-object/from16 v24, v7

    move/from16 v17, v8

    .line 195
    .end local v0    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v7    # "pool":Ljava/util/concurrent/ExecutorService;
    .end local v8    # "$i$f$forEach":I
    .restart local v24    # "pool":Ljava/util/concurrent/ExecutorService;
    invoke-virtual/range {p3 .. p3}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;->ensureActive$app_debug()V

    .line 196
    sget-object v0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;->VERIFYING:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;

    invoke-direct {v14, v3, v0, v15}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->postStage(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;)V

    .line 197
    move-object/from16 v7, v27

    .end local v27    # "staging":Ljava/io/File;
    .local v7, "staging":Ljava/io/File;
    invoke-direct {v14, v7, v2}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->verifyInstalledFiles(Ljava/io/File;Ljava/util/List;)V

    .line 198
    new-instance v0, Ljava/io/File;

    const-string v8, ".complete"

    invoke-direct {v0, v7, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;->getInstallVersion()Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x0

    const/4 v10, 0x2

    invoke-static {v0, v8, v9, v10, v9}, Lkotlin/io/FilesKt;->writeText$default(Ljava/io/File;Ljava/lang/String;Ljava/nio/charset/Charset;ILjava/lang/Object;)V

    .line 199
    new-instance v0, Ljava/io/File;

    const-string v8, ".welcome_pending"

    invoke-direct {v0, v7, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;->getInstallVersion()Ljava/lang/String;

    move-result-object v8

    invoke-static {v0, v8, v9, v10, v9}, Lkotlin/io/FilesKt;->writeText$default(Ljava/io/File;Ljava/lang/String;Ljava/nio/charset/Charset;ILjava/lang/Object;)V

    .line 201
    sget-object v0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->INSTANCE:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;

    iget-object v8, v14, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->context:Landroid/content/Context;

    invoke-static {v8, v13}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v8, v15}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->installDirectory(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;)Ljava/io/File;

    move-result-object v0

    .line 202
    .local v0, "destination":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v8

    if-eqz v8, :cond_5

    invoke-static {v0}, Lkotlin/io/FilesKt;->deleteRecursively(Ljava/io/File;)Z

    .line 203
    :cond_5
    invoke-virtual {v7, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v8

    if-eqz v8, :cond_8

    .line 204
    move-object v8, v2

    check-cast v8, Ljava/lang/Iterable;

    .local v8, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 561
    .local v9, "$i$f$forEach":I
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_4
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_6

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .local v11, "element$iv":Ljava/lang/Object;
    move-object v12, v11

    check-cast v12, Ljava/io/File;

    .local v12, "p0":Ljava/io/File;
    const/4 v13, 0x0

    .line 204
    .local v13, "$i$a$-forEach-GameAssetPackManager$installLocked$3":I
    invoke-virtual {v12}, Ljava/io/File;->delete()Z

    .line 561
    .end local v12    # "p0":Ljava/io/File;
    .end local v13    # "$i$a$-forEach-GameAssetPackManager$installLocked$3":I
    nop

    .end local v11    # "element$iv":Ljava/lang/Object;
    goto :goto_4

    .line 562
    :cond_6
    nop

    .line 205
    .end local v8    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v9    # "$i$f$forEach":I
    invoke-direct {v14, v0}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->pruneSupersededVersions(Ljava/io/File;)V

    .line 206
    invoke-virtual {v5}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v8

    if-eqz v8, :cond_7

    invoke-static {v8}, Lkotlin/io/FilesKt;->deleteRecursively(Ljava/io/File;)Z

    .line 207
    :cond_7
    iget-object v8, v14, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->mainHandler:Landroid/os/Handler;

    new-instance v9, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$$ExternalSyntheticLambda5;

    invoke-direct {v9, v3}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$$ExternalSyntheticLambda5;-><init>(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;)V

    invoke-virtual {v8, v9}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 208
    return-void

    .line 203
    :cond_8
    new-instance v8, Ljava/lang/IllegalStateException;

    const-string v9, "Could not activate the downloaded map pack"

    invoke-direct {v8, v9}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v8

    .line 190
    .end local v0    # "destination":Ljava/io/File;
    .end local v24    # "pool":Ljava/util/concurrent/ExecutorService;
    .local v7, "pool":Ljava/util/concurrent/ExecutorService;
    .restart local v27    # "staging":Ljava/io/File;
    :catch_6
    move-exception v0

    move-object/from16 v24, v7

    move-object/from16 v7, v27

    .line 191
    .end local v27    # "staging":Ljava/io/File;
    .local v0, "error":Ljava/util/concurrent/TimeoutException;
    .local v7, "staging":Ljava/io/File;
    .restart local v24    # "pool":Ljava/util/concurrent/ExecutorService;
    :goto_5
    move-object v8, v6

    check-cast v8, Ljava/lang/Iterable;

    .restart local v8    # "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 559
    .restart local v9    # "$i$f$forEach":I
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_6
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_9

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .restart local v11    # "element$iv":Ljava/lang/Object;
    move-object v12, v11

    check-cast v12, Ljava/util/concurrent/Future;

    .local v12, "it":Ljava/util/concurrent/Future;
    const/4 v13, 0x0

    .line 191
    .local v13, "$i$a$-forEach-GameAssetPackManager$installLocked$2":I
    move-object/from16 v16, v2

    .end local v2    # "archives":Ljava/util/List;
    .local v16, "archives":Ljava/util/List;
    const/4 v2, 0x1

    invoke-interface {v12, v2}, Ljava/util/concurrent/Future;->cancel(Z)Z

    .line 559
    .end local v12    # "it":Ljava/util/concurrent/Future;
    .end local v13    # "$i$a$-forEach-GameAssetPackManager$installLocked$2":I
    move-object/from16 v2, v16

    .end local v11    # "element$iv":Ljava/lang/Object;
    goto :goto_6

    .line 560
    .end local v16    # "archives":Ljava/util/List;
    .restart local v2    # "archives":Ljava/util/List;
    :cond_9
    move-object/from16 v16, v2

    .line 192
    .end local v2    # "archives":Ljava/util/List;
    .end local v8    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v9    # "$i$f$forEach":I
    .restart local v16    # "archives":Ljava/util/List;
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v8, "Map extraction stopped responding. Tap Retry to resume setup."

    move-object v9, v0

    check-cast v9, Ljava/lang/Throwable;

    invoke-direct {v2, v8, v9}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    .line 164
    .end local v0    # "error":Ljava/util/concurrent/TimeoutException;
    .end local v4    # "parent":Ljava/io/File;
    .end local v6    # "extraction":Ljava/util/List;
    .end local v7    # "staging":Ljava/io/File;
    .end local v16    # "archives":Ljava/util/List;
    .end local v24    # "pool":Ljava/util/concurrent/ExecutorService;
    .local v12, "pool":Ljava/util/concurrent/ExecutorService;
    :catch_7
    move-exception v0

    move-object/from16 v24, v12

    move-object v3, v13

    .end local v12    # "pool":Ljava/util/concurrent/ExecutorService;
    .restart local v24    # "pool":Ljava/util/concurrent/ExecutorService;
    goto :goto_7

    .line 161
    .end local v24    # "pool":Ljava/util/concurrent/ExecutorService;
    .restart local v12    # "pool":Ljava/util/concurrent/ExecutorService;
    :catch_8
    move-exception v0

    move-object/from16 v24, v12

    move-object v3, v13

    move-object/from16 v2, p3

    .end local v12    # "pool":Ljava/util/concurrent/ExecutorService;
    .restart local v24    # "pool":Ljava/util/concurrent/ExecutorService;
    goto :goto_8

    .end local v18    # "shardProgress":Ljava/util/concurrent/ConcurrentHashMap;
    .end local v24    # "pool":Ljava/util/concurrent/ExecutorService;
    .local v6, "shardProgress":Ljava/util/concurrent/ConcurrentHashMap;
    .restart local v12    # "pool":Ljava/util/concurrent/ExecutorService;
    :catch_9
    move-exception v0

    move-object/from16 v18, v6

    move-object/from16 v24, v12

    move-object v3, v13

    move-object/from16 v2, p3

    goto :goto_8

    .line 164
    :catch_a
    move-exception v0

    move-object/from16 v18, v6

    move-object/from16 v24, v12

    move-object v3, v13

    .line 167
    .end local v6    # "shardProgress":Ljava/util/concurrent/ConcurrentHashMap;
    .end local v12    # "pool":Ljava/util/concurrent/ExecutorService;
    .local v0, "error":Ljava/lang/Exception;
    .restart local v18    # "shardProgress":Ljava/util/concurrent/ConcurrentHashMap;
    .restart local v24    # "pool":Ljava/util/concurrent/ExecutorService;
    :goto_7
    move-object/from16 v2, p3

    invoke-direct {v14, v2, v1}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->stopShardTasks(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;Ljava/util/List;)V

    .line 168
    throw v0

    .line 161
    .end local v0    # "error":Ljava/lang/Exception;
    .end local v18    # "shardProgress":Ljava/util/concurrent/ConcurrentHashMap;
    .end local v24    # "pool":Ljava/util/concurrent/ExecutorService;
    .restart local v6    # "shardProgress":Ljava/util/concurrent/ConcurrentHashMap;
    .restart local v12    # "pool":Ljava/util/concurrent/ExecutorService;
    :catch_b
    move-exception v0

    move-object/from16 v18, v6

    move-object v2, v11

    move-object/from16 v24, v12

    move-object v3, v13

    .line 162
    .end local v6    # "shardProgress":Ljava/util/concurrent/ConcurrentHashMap;
    .end local v12    # "pool":Ljava/util/concurrent/ExecutorService;
    .local v0, "error":Ljava/util/concurrent/TimeoutException;
    .restart local v18    # "shardProgress":Ljava/util/concurrent/ConcurrentHashMap;
    .restart local v24    # "pool":Ljava/util/concurrent/ExecutorService;
    :goto_8
    invoke-direct {v14, v2, v1}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->stopShardTasks(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;Ljava/util/List;)V

    .line 163
    new-instance v4, Ljava/lang/IllegalStateException;

    const-string v6, "A map-pack part stopped responding. Tap Retry to resume it."

    move-object v7, v0

    check-cast v7, Ljava/lang/Throwable;

    invoke-direct {v4, v6, v7}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v4
.end method

.method private static final installLocked$lambda$12$lambda$11(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;Ljava/io/File;Ljava/io/File;)V
    .locals 0
    .param p0, "$task"    # Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;
    .param p1, "this$0"    # Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;
    .param p2, "$shard"    # Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;
    .param p3, "$archive"    # Ljava/io/File;
    .param p4, "$staging"    # Ljava/io/File;

    .line 181
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;->ensureActive$app_debug()V

    .line 182
    invoke-static {p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {p1, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->extractAsset(Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;Ljava/io/File;Ljava/io/File;)V

    .line 183
    return-void
.end method

.method private static final installLocked$lambda$9$lambda$8(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;Ljava/io/File;Ljava/util/concurrent/ConcurrentHashMap;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;)Ljava/io/File;
    .locals 1
    .param p0, "this$0"    # Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;
    .param p1, "$pack"    # Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;
    .param p2, "$shard"    # Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;
    .param p3, "$cache"    # Ljava/io/File;
    .param p4, "$shardProgress"    # Ljava/util/concurrent/ConcurrentHashMap;
    .param p5, "$listener"    # Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;
    .param p6, "$task"    # Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;

    .line 154
    invoke-direct/range {p0 .. p6}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->downloadShard(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;Ljava/io/File;Ljava/util/concurrent/ConcurrentHashMap;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;)Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method private final postProgress(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;JJLjava/lang/String;)V
    .locals 9
    .param p1, "listener"    # Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;
    .param p2, "downloaded"    # J
    .param p4, "total"    # J
    .param p6, "message"    # Ljava/lang/String;

    .line 520
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->mainHandler:Landroid/os/Handler;

    new-instance v8, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$$ExternalSyntheticLambda1;

    move-object v1, v8

    move-object v2, p1

    move-wide v3, p2

    move-wide v5, p4

    move-object v7, p6

    invoke-direct/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$$ExternalSyntheticLambda1;-><init>(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;JJLjava/lang/String;)V

    invoke-virtual {v0, v8}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 521
    return-void
.end method

.method private static final postProgress$lambda$39(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;JJLjava/lang/String;)V
    .locals 0
    .param p0, "$listener"    # Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;
    .param p1, "$downloaded"    # J
    .param p3, "$total"    # J
    .param p5, "$message"    # Ljava/lang/String;

    .line 520
    invoke-interface/range {p0 .. p5}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;->onProgress(JJLjava/lang/String;)V

    return-void
.end method

.method private final postStage(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;)V
    .locals 2
    .param p1, "listener"    # Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;
    .param p2, "stage"    # Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;

    .param p3, "pack"    # Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

    invoke-virtual {p2}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Map pack stage "

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;->getGameId()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->gameEvent(Ljava/lang/String;Ljava/lang/String;)V

    .line 524
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$$ExternalSyntheticLambda3;

    invoke-direct {v1, p1, p2}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$$ExternalSyntheticLambda3;-><init>(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 525
    return-void
.end method

.method private static final postStage$lambda$40(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;)V
    .locals 0
    .param p0, "$listener"    # Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;
    .param p1, "$stage"    # Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;

    .line 524
    invoke-interface {p0, p1}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;->onStage(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;)V

    return-void
.end method

.method private final pruneSupersededVersions(Ljava/io/File;)V
    .locals 9
    .param p1, "active"    # Ljava/io/File;

    .line 500
    invoke-virtual {p1}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v0

    .line 501
    .local v0, "activePath":Ljava/lang/String;
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_2

    .local v1, "$this$forEach$iv":[Ljava/lang/Object;
    const/4 v2, 0x0

    .line 580
    .local v2, "$i$f$forEach":I
    array-length v3, v1

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_1

    aget-object v5, v1, v4

    .local v5, "element$iv":Ljava/lang/Object;
    move-object v6, v5

    .local v6, "candidate":Ljava/io/File;
    const/4 v7, 0x0

    .line 502
    .local v7, "$i$a$-forEach-GameAssetPackManager$pruneSupersededVersions$1":I
    invoke-virtual {v6}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_0

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v6}, Lkotlin/io/FilesKt;->deleteRecursively(Ljava/io/File;)Z

    .line 503
    :cond_0
    nop

    .line 580
    .end local v6    # "candidate":Ljava/io/File;
    .end local v7    # "$i$a$-forEach-GameAssetPackManager$pruneSupersededVersions$1":I
    nop

    .end local v5    # "element$iv":Ljava/lang/Object;
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 581
    :cond_1
    nop

    .line 504
    .end local v1    # "$this$forEach$iv":[Ljava/lang/Object;
    .end local v2    # "$i$f$forEach":I
    :cond_2
    return-void
.end method

.method private final resetPartial(Ljava/io/File;)V
    .locals 3
    .param p1, "partial"    # Ljava/io/File;

    .line 441
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 442
    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    move-result v0

    if-nez v0, :cond_1

    .line 443
    new-instance v0, Ljava/io/FileOutputStream;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    check-cast v0, Ljava/io/Closeable;

    :try_start_0
    move-object v1, v0

    check-cast v1, Ljava/io/FileOutputStream;

    .line 544
    .local v1, "it":Ljava/io/FileOutputStream;
    const/4 v2, 0x0

    .line 443
    .local v2, "$i$a$-use-GameAssetPackManager$resetPartial$1":I
    nop

    .end local v1    # "it":Ljava/io/FileOutputStream;
    .end local v2    # "$i$a$-use-GameAssetPackManager$resetPartial$1":I
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    goto :goto_0

    :catchall_0
    move-exception v1

    .end local p1    # "partial":Ljava/io/File;
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .restart local p1    # "partial":Ljava/io/File;
    :catchall_1
    move-exception v2

    invoke-static {v0, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v2

    .line 445
    :cond_1
    :goto_0
    return-void
.end method

.method private final sha256(Ljava/io/File;)Ljava/lang/String;
    .locals 12
    .param p1, "file"    # Ljava/io/File;

    .line 507
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .local v0, "digest":Ljava/security/MessageDigest;
    new-instance v1, Ljava/io/FileInputStream;

    .line 508
    invoke-direct {v1, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    check-cast v1, Ljava/io/InputStream;

    instance-of v2, v1, Ljava/io/BufferedInputStream;

    if-eqz v2, :cond_0

    check-cast v1, Ljava/io/BufferedInputStream;

    goto :goto_0

    :cond_0
    new-instance v2, Ljava/io/BufferedInputStream;

    const/16 v3, 0x2000

    invoke-direct {v2, v1, v3}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    move-object v1, v2

    :goto_0
    check-cast v1, Ljava/io/Closeable;

    :try_start_0
    move-object v2, v1

    check-cast v2, Ljava/io/BufferedInputStream;

    .local v2, "input":Ljava/io/BufferedInputStream;
    const/4 v3, 0x0

    .line 509
    .local v3, "$i$a$-use-GameAssetPackManager$sha256$1":I
    const/high16 v4, 0x20000

    new-array v4, v4, [B

    .line 510
    .local v4, "buffer":[B
    :goto_1
    nop

    .line 511
    invoke-virtual {v2, v4}, Ljava/io/BufferedInputStream;->read([B)I

    move-result v5

    .line 512
    .local v5, "count":I
    if-ltz v5, :cond_1

    .line 513
    const/4 v6, 0x0

    invoke-virtual {v0, v4, v6, v5}, Ljava/security/MessageDigest;->update([BII)V

    .end local v5    # "count":I
    goto :goto_1

    .line 515
    :cond_1
    nop

    .end local v2    # "input":Ljava/io/BufferedInputStream;
    .end local v3    # "$i$a$-use-GameAssetPackManager$sha256$1":I
    .end local v4    # "buffer":[B
    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 508
    const/4 v2, 0x0

    invoke-static {v1, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 516
    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v3

    const-string v1, "digest(...)"

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, ""

    move-object v4, v1

    check-cast v4, Ljava/lang/CharSequence;

    new-instance v9, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$$ExternalSyntheticLambda2;

    invoke-direct {v9}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$$ExternalSyntheticLambda2;-><init>()V

    const/16 v10, 0x1e

    const/4 v11, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v3 .. v11}, Lkotlin/collections/ArraysKt;->joinToString$default([BLjava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 508
    :catchall_0
    move-exception v2

    .end local v0    # "digest":Ljava/security/MessageDigest;
    .end local p1    # "file":Ljava/io/File;
    :try_start_1
    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .restart local v0    # "digest":Ljava/security/MessageDigest;
    .restart local p1    # "file":Ljava/io/File;
    :catchall_1
    move-exception v3

    invoke-static {v1, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v3
.end method

.method private static final sha256$lambda$38(B)Ljava/lang/CharSequence;
    .locals 2
    .param p0, "it"    # B

    .line 516
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    const-string v1, "%02x"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "format(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/CharSequence;

    return-object v0
.end method

.method private final startInstall(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;Z)Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;
    .locals 9
    .param p1, "pack"    # Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;
    .param p2, "listener"    # Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;
    .param p3, "forceDownload"    # Z

    const-string v0, "Map pack setup requested"

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;->getGameId()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->gameEvent(Ljava/lang/String;Ljava/lang/String;)V

    .line 97
    new-instance v0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;-><init>()V

    .line 98
    .local v0, "task":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;
    new-instance v7, Ljava/lang/Thread;

    .line 138
    new-instance v8, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$$ExternalSyntheticLambda6;

    move-object v1, v8

    move-object v2, p1

    move-object v3, p0

    move-object v4, p2

    move-object v5, v0

    move v6, p3

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$$ExternalSyntheticLambda6;-><init>(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;Z)V

    .line 98
    invoke-direct {v7, v8}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 138
    move-object v1, v7

    .line 544
    .local v1, "$this$startInstall_u24lambda_u246":Ljava/lang/Thread;
    const/4 v2, 0x0

    .line 138
    .local v2, "$i$a$-apply-GameAssetPackManager$startInstall$worker$2":I
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;->getGameId()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "-map-installer"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 98
    .end local v1    # "$this$startInstall_u24lambda_u246":Ljava/lang/Thread;
    .end local v2    # "$i$a$-apply-GameAssetPackManager$startInstall$worker$2":I
    nop

    .line 139
    .local v1, "worker":Ljava/lang/Thread;
    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;->setWorker$app_debug(Ljava/lang/Thread;)V

    .line 140
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 141
    return-object v0
.end method

.method private static final startInstall$lambda$5(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;Z)V
    .locals 11
    .param p0, "$pack"    # Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;
    .param p1, "this$0"    # Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;
    .param p2, "$listener"    # Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;
    .param p3, "$task"    # Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;
    .param p4, "$forceDownload"    # Z

    .line 99
    sget-object v0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->installLocks:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;->getGameId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;->getInstallVersion()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "/"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$$ExternalSyntheticLambda7;

    invoke-direct {v2}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$$ExternalSyntheticLambda7;-><init>()V

    new-instance v4, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$$ExternalSyntheticLambda8;

    invoke-direct {v4, v2}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$$ExternalSyntheticLambda8;-><init>(Lkotlin/jvm/functions/Function1;)V

    invoke-virtual {v0, v1, v4}, Ljava/util/concurrent/ConcurrentHashMap;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "computeIfAbsent(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/util/concurrent/locks/ReentrantLock;

    .line 100
    .local v0, "installLock":Ljava/util/concurrent/locks/ReentrantLock;
    nop

    .line 101
    const/4 v1, 0x0

    :try_start_0
    sget-object v2, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;->PREPARING:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;

    invoke-direct {p1, p2, v2, p0}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->postStage(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;)V

    .line 102
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->tryLock()Z

    move-result v2

    if-nez v2, :cond_0

    .line 103
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;->getDownloadBytes()J

    move-result-wide v8

    const-string v10, "Finishing the previous setup attempt\u2026"

    const-wide/16 v6, 0x0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v4 .. v10}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->postProgress(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;JJLjava/lang/String;)V

    .line 104
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lockInterruptibly()V
    :try_end_0
    .catch Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallCancelledException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 106
    :cond_0
    nop

    .line 107
    :try_start_1
    invoke-virtual {p3}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;->ensureActive$app_debug()V

    .line 108
    if-eqz p4, :cond_1

    .line 112
    new-instance v2, Ljava/io/File;

    iget-object v4, p1, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->context:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v4

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;->getGameId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;->getInstallVersion()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "game_asset_packs/"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v4, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 113
    invoke-static {v2}, Lkotlin/io/FilesKt;->deleteRecursively(Ljava/io/File;)Z

    .line 114
    invoke-direct {p1, p0, p2, p3}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->installLocked(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;)V

    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_0

    .line 115
    :cond_1
    sget-object v2, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->INSTANCE:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;

    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->context:Landroid/content/Context;

    const-string v4, "context"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2, v3, p0}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->isInstalled(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 116
    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->mainHandler:Landroid/os/Handler;

    new-instance v3, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$$ExternalSyntheticLambda5;

    invoke-direct {v3, p2}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$$ExternalSyntheticLambda5;-><init>(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    goto :goto_0

    .line 118
    :cond_2
    invoke-direct {p1, p0, p2, p3}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->installLocked(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;)V

    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_0
    nop

    .line 121
    :try_start_2
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    const-string v3, "Map pack setup completed"

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;->getGameId()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->gameEvent(Ljava/lang/String;Ljava/lang/String;)V

    .line 122
    goto :goto_2

    .line 121
    :catchall_0
    move-exception v2

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .end local v0    # "installLock":Ljava/util/concurrent/locks/ReentrantLock;
    .end local p0    # "$pack":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;
    .end local p1    # "this$0":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;
    .end local p2    # "$listener":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;
    .end local p3    # "$task":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;
    .end local p4    # "$forceDownload":Z
    throw v2
    :try_end_2
    .catch Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallCancelledException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 135
    .restart local v0    # "installLock":Ljava/util/concurrent/locks/ReentrantLock;
    .restart local p0    # "$pack":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;
    .restart local p1    # "this$0":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;
    .restart local p2    # "$listener":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;
    .restart local p3    # "$task":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;
    .restart local p4    # "$forceDownload":Z
    :catchall_1
    move-exception v2

    goto :goto_1

    .line 128
    :catch_0
    move-exception v2

    .line 129
    .local v2, "error":Ljava/lang/Exception;
    :try_start_3
    invoke-virtual {p3}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;->isCancelled$app_debug()Z

    move-result v3

    if-nez v3, :debug_map_cancelled

    const-string v3, "Map pack setup failed"

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;->getGameId()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->gameEvent(Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "Map pack installation"

    invoke-static {v3, v2}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->failure(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 130
    new-instance v3, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$$ExternalSyntheticLambda10;

    invoke-direct {v3}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$$ExternalSyntheticLambda10;-><init>()V

    invoke-static {v2, v3}, Lkotlin/sequences/SequencesKt;->generateSequence(Ljava/lang/Object;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v3

    invoke-static {v3}, Lkotlin/sequences/SequencesKt;->last(Lkotlin/sequences/Sequence;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Throwable;

    invoke-virtual {v3}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_3

    .line 131
    const-string v3, "Map pack installation failed"

    .line 130
    :cond_3
    nop

    .line 132
    .local v3, "message":Ljava/lang/String;
    iget-object v4, p1, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->mainHandler:Landroid/os/Handler;

    new-instance v5, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$$ExternalSyntheticLambda11;

    invoke-direct {v5, p2, v3}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$$ExternalSyntheticLambda11;-><init>(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;Ljava/lang/String;)V

    invoke-virtual {v4, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .end local v3    # "message":Ljava/lang/String;
    goto :goto_2

    .line 125
    .end local v2    # "error":Ljava/lang/Exception;
    :catch_1
    move-exception v2

    .line 126
    .local v2, "<unused var>":Ljava/lang/InterruptedException;
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Thread;->interrupt()V

    .line 127
    invoke-virtual {p3}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;->isCancelled$app_debug()Z

    move-result v3

    if-nez v3, :debug_map_cancelled

    const-string v3, "Map pack setup interrupted"

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;->getGameId()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->gameEvent(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->mainHandler:Landroid/os/Handler;

    new-instance v4, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$$ExternalSyntheticLambda9;

    invoke-direct {v4, p2}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$$ExternalSyntheticLambda9;-><init>(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_2

    .line 135
    .end local v2    # "<unused var>":Ljava/lang/InterruptedException;
    :goto_1
    invoke-virtual {p3}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;->stopNetworkWork$app_debug()V

    .line 136
    invoke-virtual {p3, v1}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;->setPool$app_debug(Ljava/util/concurrent/ExecutorService;)V

    throw v2

    .line 123
    :catch_2
    move-exception v2

    :debug_map_cancelled
    const-string v3, "Map pack setup cancelled"

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;->getGameId()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->gameEvent(Ljava/lang/String;Ljava/lang/String;)V

    .line 135
    :goto_2
    invoke-virtual {p3}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;->stopNetworkWork$app_debug()V

    .line 136
    invoke-virtual {p3, v1}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;->setPool$app_debug(Ljava/util/concurrent/ExecutorService;)V

    .line 137
    nop

    .line 138
    return-void
.end method

.method private static final startInstall$lambda$5$lambda$0(Ljava/lang/String;)Ljava/util/concurrent/locks/ReentrantLock;
    .locals 1
    .param p0, "it"    # Ljava/lang/String;

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 99
    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    return-object v0
.end method

.method private static final startInstall$lambda$5$lambda$1(Lkotlin/jvm/functions/Function1;Ljava/lang/Object;)Ljava/util/concurrent/locks/ReentrantLock;
    .locals 1
    .param p0, "$tmp0"    # Lkotlin/jvm/functions/Function1;
    .param p1, "p0"    # Ljava/lang/Object;

    .line 99
    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/locks/ReentrantLock;

    return-object v0
.end method

.method private static final startInstall$lambda$5$lambda$2(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;)V
    .locals 1
    .param p0, "$listener"    # Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;

    .line 127
    const-string v0, "Map setup was interrupted"

    invoke-interface {p0, v0}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;->onError(Ljava/lang/String;)V

    return-void
.end method

.method private static final startInstall$lambda$5$lambda$3(Ljava/lang/Throwable;)Ljava/lang/Throwable;
    .locals 1
    .param p0, "it"    # Ljava/lang/Throwable;

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 130
    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    return-object v0
.end method

.method private static final startInstall$lambda$5$lambda$4(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;Ljava/lang/String;)V
    .locals 0
    .param p0, "$listener"    # Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;
    .param p1, "$message"    # Ljava/lang/String;

    .line 132
    invoke-interface {p0, p1}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;->onError(Ljava/lang/String;)V

    return-void
.end method

.method private final stopShardTasks(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;Ljava/util/List;)V
    .locals 7
    .param p1, "task"    # Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;
    .param p2, "futures"    # Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;",
            "Ljava/util/List<",
            "+",
            "Ljava/util/concurrent/Future<",
            "Ljava/io/File;",
            ">;>;)V"
        }
    .end annotation

    .line 370
    move-object v0, p2

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 563
    .local v1, "$i$f$forEach":I
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .local v3, "element$iv":Ljava/lang/Object;
    move-object v4, v3

    check-cast v4, Ljava/util/concurrent/Future;

    .local v4, "it":Ljava/util/concurrent/Future;
    const/4 v5, 0x0

    .line 370
    .local v5, "$i$a$-forEach-GameAssetPackManager$stopShardTasks$1":I
    const/4 v6, 0x1

    invoke-interface {v4, v6}, Ljava/util/concurrent/Future;->cancel(Z)Z

    .line 563
    .end local v4    # "it":Ljava/util/concurrent/Future;
    .end local v5    # "$i$a$-forEach-GameAssetPackManager$stopShardTasks$1":I
    nop

    .end local v3    # "element$iv":Ljava/lang/Object;
    goto :goto_0

    .line 564
    :cond_0
    nop

    .line 371
    .end local v0    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$forEach":I
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;->stopNetworkWork$app_debug()V

    .line 372
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;

    .line 544
    .local v0, "$this$stopShardTasks_u24lambda_u2420":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;
    const/4 v1, 0x0

    .line 372
    .local v1, "$i$a$-runCatching-GameAssetPackManager$stopShardTasks$2":I
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;->getPool$app_debug()Ljava/util/concurrent/ExecutorService;

    move-result-object v2

    if-eqz v2, :cond_1

    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v4, 0x5

    invoke-interface {v2, v4, v5, v3}, Ljava/util/concurrent/ExecutorService;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    .end local v0    # "$this$stopShardTasks_u24lambda_u2420":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;
    .end local v1    # "$i$a$-runCatching-GameAssetPackManager$stopShardTasks$2":I
    :goto_1
    invoke-static {v2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 373
    :goto_2
    return-void
.end method

.method private final updateProgress(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;JLjava/util/concurrent/ConcurrentHashMap;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;)V
    .locals 17
    .param p1, "pack"    # Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;
    .param p2, "shard"    # Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;
    .param p3, "shardBytes"    # J
    .param p5, "shardProgress"    # Ljava/util/concurrent/ConcurrentHashMap;
    .param p6, "listener"    # Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;",
            "Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;",
            "J",
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;",
            "Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;",
            ")V"
        }
    .end annotation

    .line 454
    move-object/from16 v0, p5

    move-object v1, v0

    check-cast v1, Ljava/util/Map;

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;->getName()Ljava/lang/String;

    move-result-object v2

    const-wide/16 v5, 0x0

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;->getBytes()J

    move-result-wide v7

    move-wide/from16 v3, p3

    invoke-static/range {v3 .. v8}, Lkotlin/ranges/RangesKt;->coerceIn(JJJ)J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 455
    invoke-virtual/range {p5 .. p5}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    move-result-object v1

    const-string v2, "<get-values>(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Iterable;

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->sumOfLong(Ljava/lang/Iterable;)J

    move-result-wide v1

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;->getDownloadBytes()J

    move-result-wide v3

    invoke-static {v1, v2, v3, v4}, Lkotlin/ranges/RangesKt;->coerceAtMost(JJ)J

    move-result-wide v1

    .line 456
    .local v1, "downloaded":J
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;->getShards()Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$count$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 568
    .local v4, "$i$f$count":I
    instance-of v5, v3, Ljava/util/Collection;

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-eqz v5, :cond_0

    move-object v5, v3

    check-cast v5, Ljava/util/Collection;

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_0

    goto :goto_3

    .line 569
    :cond_0
    const/4 v5, 0x0

    .line 570
    .local v5, "count$iv":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_1
    :goto_0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_4

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .local v9, "element$iv":Ljava/lang/Object;
    move-object v10, v9

    check-cast v10, Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;

    .local v10, "item":Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;
    const/4 v11, 0x0

    .line 456
    .local v11, "$i$a$-count-GameAssetPackManager$updateProgress$finished$1":I
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;->getName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v0, v12}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Long;

    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;->getBytes()J

    move-result-wide v13

    if-nez v12, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {v12}, Ljava/lang/Long;->longValue()J

    move-result-wide v15

    cmp-long v12, v15, v13

    if-nez v12, :cond_3

    move v10, v7

    goto :goto_2

    :cond_3
    :goto_1
    move v10, v6

    .line 570
    .end local v10    # "item":Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;
    .end local v11    # "$i$a$-count-GameAssetPackManager$updateProgress$finished$1":I
    :goto_2
    if-eqz v10, :cond_1

    add-int/lit8 v5, v5, 0x1

    if-gez v5, :cond_1

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwCountOverflow()V

    goto :goto_0

    .line 571
    .end local v9    # "element$iv":Ljava/lang/Object;
    :cond_4
    move v6, v5

    .line 456
    .end local v3    # "$this$count$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$count":I
    .end local v5    # "count$iv":I
    :goto_3
    move v3, v6

    .line 457
    .local v3, "finished":I
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;->getShards()Ljava/util/List;

    move-result-object v4

    move-object/from16 v12, p2

    invoke-interface {v4, v12}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v4

    add-int/2addr v4, v7

    .line 458
    .local v4, "part":I
    nop

    .line 459
    nop

    .line 460
    nop

    .line 461
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;->getDownloadBytes()J

    move-result-wide v9

    .line 462
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;->getShards()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Downloading part "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " of "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " \u2022 "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " complete"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 458
    move-object/from16 v5, p0

    move-object/from16 v6, p6

    move-wide v7, v1

    invoke-direct/range {v5 .. v11}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->postProgress(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;JJLjava/lang/String;)V

    .line 464
    return-void
.end method

.method private final verifyHostedRepack(Ljava/io/File;Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;)V
    .locals 21
    .param p1, "file"    # Ljava/io/File;
    .param p2, "shard"    # Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;

    .line 409
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->isFile()Z

    move-result v0

    const-string v1, "Hosted replacement for "

    if-eqz v0, :cond_7

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v2, ".zip"

    const/4 v3, 0x1

    invoke-static {v0, v2, v3}, Lkotlin/text/StringsKt;->endsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 412
    const/4 v2, 0x0

    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v0, p0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;

    move-object v4, v0

    .local v4, "$this$verifyHostedRepack_u24lambda_u2424":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;
    const/4 v5, 0x0

    .line 413
    .local v5, "$i$a$-runCatching-GameAssetPackManager$verifyHostedRepack$entries$1":I
    new-instance v0, Ljava/util/zip/ZipFile;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    move-object/from16 v6, p1

    :try_start_1
    invoke-direct {v0, v6}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    move-object v7, v0

    check-cast v7, Ljava/io/Closeable;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    :try_start_2
    move-object v0, v7

    check-cast v0, Ljava/util/zip/ZipFile;

    .local v0, "zip":Ljava/util/zip/ZipFile;
    const/4 v8, 0x0

    .line 414
    .local v8, "$i$a$-use-GameAssetPackManager$verifyHostedRepack$entries$1$1":I
    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v9

    const-string v10, "entries(...)"

    invoke-static {v9, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v9}, Lkotlin/collections/CollectionsKt;->iterator(Ljava/util/Enumeration;)Ljava/util/Iterator;

    move-result-object v9

    invoke-static {v9}, Lkotlin/sequences/SequencesKt;->asSequence(Ljava/util/Iterator;)Lkotlin/sequences/Sequence;

    move-result-object v9

    new-instance v10, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$$ExternalSyntheticLambda12;

    invoke-direct {v10}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$$ExternalSyntheticLambda12;-><init>()V

    invoke-static {v9, v10}, Lkotlin/sequences/SequencesKt;->filterNot(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v9

    invoke-static {v9}, Lkotlin/sequences/SequencesKt;->toList(Lkotlin/sequences/Sequence;)Ljava/util/List;

    move-result-object v9
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 413
    .end local v0    # "zip":Ljava/util/zip/ZipFile;
    .end local v8    # "$i$a$-use-GameAssetPackManager$verifyHostedRepack$entries$1$1":I
    :try_start_3
    invoke-static {v7, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 415
    nop

    .line 412
    .end local v4    # "$this$verifyHostedRepack_u24lambda_u2424":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;
    .end local v5    # "$i$a$-runCatching-GameAssetPackManager$verifyHostedRepack$entries$1":I
    invoke-static {v9}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_1

    .line 413
    .restart local v4    # "$this$verifyHostedRepack_u24lambda_u2424":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;
    .restart local v5    # "$i$a$-runCatching-GameAssetPackManager$verifyHostedRepack$entries$1":I
    :catchall_0
    move-exception v0

    move-object v8, v0

    .end local v4    # "$this$verifyHostedRepack_u24lambda_u2424":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;
    .end local v5    # "$i$a$-runCatching-GameAssetPackManager$verifyHostedRepack$entries$1":I
    .end local p1    # "file":Ljava/io/File;
    .end local p2    # "shard":Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;
    :try_start_4
    throw v8
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .restart local v4    # "$this$verifyHostedRepack_u24lambda_u2424":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;
    .restart local v5    # "$i$a$-runCatching-GameAssetPackManager$verifyHostedRepack$entries$1":I
    .restart local p1    # "file":Ljava/io/File;
    .restart local p2    # "shard":Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;
    :catchall_1
    move-exception v0

    move-object v9, v0

    :try_start_5
    invoke-static {v7, v8}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local p1    # "file":Ljava/io/File;
    .end local p2    # "shard":Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;
    throw v9
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 412
    .end local v4    # "$this$verifyHostedRepack_u24lambda_u2424":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;
    .end local v5    # "$i$a$-runCatching-GameAssetPackManager$verifyHostedRepack$entries$1":I
    .restart local p1    # "file":Ljava/io/File;
    .restart local p2    # "shard":Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;
    :catchall_2
    move-exception v0

    goto :goto_0

    :catchall_3
    move-exception v0

    move-object/from16 v6, p1

    :goto_0
    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 416
    :goto_1
    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v4

    if-nez v4, :cond_6

    check-cast v0, Ljava/util/List;

    .line 412
    nop

    .line 417
    .local v0, "entries":Ljava/util/List;
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_5

    move-object v1, v0

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$any$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 565
    .local v4, "$i$f$any":I
    instance-of v5, v1, Ljava/util/Collection;

    const/4 v7, 0x0

    if-eqz v5, :cond_0

    move-object v5, v1

    check-cast v5, Ljava/util/Collection;

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_0

    move v3, v7

    goto :goto_4

    .line 566
    :cond_0
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_4

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .local v8, "element$iv":Ljava/lang/Object;
    move-object v9, v8

    check-cast v9, Ljava/util/zip/ZipEntry;

    .local v9, "it":Ljava/util/zip/ZipEntry;
    const/4 v10, 0x0

    .line 417
    .local v10, "$i$a$-any-GameAssetPackManager$verifyHostedRepack$1":I
    invoke-virtual {v9}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v11

    const-string v12, "getName(...)"

    invoke-static {v11, v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v11, Ljava/lang/CharSequence;

    const/16 v13, 0x2f

    const/4 v14, 0x2

    invoke-static {v11, v13, v7, v14, v2}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/CharSequence;CZILjava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_3

    invoke-virtual {v9}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11, v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v15, v11

    check-cast v15, Ljava/lang/CharSequence;

    new-array v11, v14, [C

    fill-array-data v11, :array_0

    const/16 v19, 0x6

    const/16 v20, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    move-object/from16 v16, v11

    invoke-static/range {v15 .. v20}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[CZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v11

    const-string v12, ".."

    invoke-interface {v11, v12}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_2

    goto :goto_2

    :cond_2
    move v9, v7

    goto :goto_3

    :cond_3
    :goto_2
    move v9, v3

    .line 566
    .end local v9    # "it":Ljava/util/zip/ZipEntry;
    .end local v10    # "$i$a$-any-GameAssetPackManager$verifyHostedRepack$1":I
    :goto_3
    if-eqz v9, :cond_1

    goto :goto_4

    .line 567
    .end local v8    # "element$iv":Ljava/lang/Object;
    :cond_4
    move v3, v7

    .line 417
    .end local v1    # "$this$any$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$any":I
    :goto_4
    if-nez v3, :cond_5

    .line 420
    return-void

    .line 418
    :cond_5
    new-instance v1, Ljava/lang/SecurityException;

    const-string v2, "Unsafe hosted map-pack replacement"

    invoke-direct {v1, v2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 416
    .end local v0    # "entries":Ljava/util/List;
    :cond_6
    move-object v0, v4

    .line 544
    .local v0, "it":Ljava/lang/Throwable;
    const/4 v2, 0x0

    .line 416
    .local v2, "$i$a$-getOrElse-GameAssetPackManager$verifyHostedRepack$entries$2":I
    new-instance v3, Ljava/lang/IllegalStateException;

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;->getName()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " is not a readable ZIP"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v3

    .line 409
    .end local v0    # "it":Ljava/lang/Throwable;
    .end local v2    # "$i$a$-getOrElse-GameAssetPackManager$verifyHostedRepack$entries$2":I
    :cond_7
    move-object/from16 v6, p1

    .line 410
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;->getName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " is not a map archive"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :array_0
    .array-data 2
        0x2fs
        0x5cs
    .end array-data
.end method

.method private static final verifyHostedRepack$lambda$24$lambda$23$lambda$22(Ljava/util/zip/ZipEntry;)Z
    .locals 1
    .param p0, "it"    # Ljava/util/zip/ZipEntry;

    .line 414
    invoke-virtual {p0}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v0

    return v0
.end method

.method private final verifyInstalledFiles(Ljava/io/File;Ljava/util/List;)V
    .locals 15
    .param p1, "destination"    # Ljava/io/File;
    .param p2, "archives"    # Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/List<",
            "+",
            "Ljava/io/File;",
            ">;)V"
        }
    .end annotation

    .line 489
    move-object/from16 v0, p2

    check-cast v0, Ljava/lang/Iterable;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    .local v2, "archive":Ljava/io/File;
    const/4 v3, 0x0

    .line 490
    .local v3, "$i$a$-sumOfInt-GameAssetPackManager$verifyInstalledFiles$expected$1":I
    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "getName(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v5, ".zip"

    const/4 v6, 0x1

    invoke-static {v4, v5, v6}, Lkotlin/text/StringsKt;->endsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 491
    new-instance v4, Ljava/util/zip/ZipFile;

    invoke-direct {v4, v2}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    check-cast v4, Ljava/io/Closeable;

    :try_start_0
    move-object v5, v4

    check-cast v5, Ljava/util/zip/ZipFile;

    .line 544
    .local v5, "zip":Ljava/util/zip/ZipFile;
    const/4 v6, 0x0

    .line 491
    .local v6, "$i$a$-use-GameAssetPackManager$verifyInstalledFiles$expected$1$1":I
    invoke-virtual {v5}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v7

    const-string v8, "entries(...)"

    invoke-static {v7, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v7}, Lkotlin/collections/CollectionsKt;->iterator(Ljava/util/Enumeration;)Ljava/util/Iterator;

    move-result-object v7

    invoke-static {v7}, Lkotlin/sequences/SequencesKt;->asSequence(Ljava/util/Iterator;)Lkotlin/sequences/Sequence;

    move-result-object v7

    .local v7, "$this$count$iv":Lkotlin/sequences/Sequence;
    const/4 v8, 0x0

    .line 574
    .local v8, "$i$f$count":I
    const/4 v9, 0x0

    .line 575
    .local v9, "count$iv":I
    invoke-interface {v7}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_0
    :goto_1
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_1

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .local v11, "element$iv":Ljava/lang/Object;
    move-object v12, v11

    check-cast v12, Ljava/util/zip/ZipEntry;

    .local v12, "it":Ljava/util/zip/ZipEntry;
    const/4 v13, 0x0

    .line 491
    .local v13, "$i$a$-count-GameAssetPackManager$verifyInstalledFiles$expected$1$1$1":I
    invoke-virtual {v12}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v14

    .line 575
    .end local v12    # "it":Ljava/util/zip/ZipEntry;
    .end local v13    # "$i$a$-count-GameAssetPackManager$verifyInstalledFiles$expected$1$1$1":I
    if-nez v14, :cond_0

    add-int/lit8 v9, v9, 0x1

    if-gez v9, :cond_0

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwCountOverflow()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 576
    .end local v11    # "element$iv":Ljava/lang/Object;
    :cond_1
    nop

    .line 491
    .end local v7    # "$this$count$iv":Lkotlin/sequences/Sequence;
    .end local v8    # "$i$f$count":I
    .end local v9    # "count$iv":I
    nop

    .end local v5    # "zip":Ljava/util/zip/ZipFile;
    .end local v6    # "$i$a$-use-GameAssetPackManager$verifyInstalledFiles$expected$1$1":I
    const/4 v5, 0x0

    invoke-static {v4, v5}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    move v6, v9

    goto :goto_2

    :catchall_0
    move-exception v0

    move-object v1, v0

    .end local v2    # "archive":Ljava/io/File;
    .end local v3    # "$i$a$-sumOfInt-GameAssetPackManager$verifyInstalledFiles$expected$1":I
    .end local p1    # "destination":Ljava/io/File;
    .end local p2    # "archives":Ljava/util/List;
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .restart local v2    # "archive":Ljava/io/File;
    .restart local v3    # "$i$a$-sumOfInt-GameAssetPackManager$verifyInstalledFiles$expected$1":I
    .restart local p1    # "destination":Ljava/io/File;
    .restart local p2    # "archives":Ljava/util/List;
    :catchall_1
    move-exception v0

    move-object v5, v0

    invoke-static {v4, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v5

    .line 492
    :cond_2
    nop

    .line 489
    .end local v2    # "archive":Ljava/io/File;
    .end local v3    # "$i$a$-sumOfInt-GameAssetPackManager$verifyInstalledFiles$expected$1":I
    :goto_2
    add-int/2addr v1, v6

    goto :goto_0

    :cond_3
    move v0, v1

    .line 494
    .local v0, "expected":I
    invoke-static/range {p1 .. p1}, Lkotlin/io/FilesKt;->walkTopDown(Ljava/io/File;)Lkotlin/io/FileTreeWalk;

    move-result-object v1

    check-cast v1, Lkotlin/sequences/Sequence;

    .local v1, "$this$count$iv":Lkotlin/sequences/Sequence;
    const/4 v2, 0x0

    .line 577
    .local v2, "$i$f$count":I
    const/4 v3, 0x0

    .line 578
    .local v3, "count$iv":I
    invoke-interface {v1}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_4
    :goto_3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .local v5, "element$iv":Ljava/lang/Object;
    move-object v6, v5

    check-cast v6, Ljava/io/File;

    .local v6, "it":Ljava/io/File;
    const/4 v7, 0x0

    .line 494
    .local v7, "$i$a$-count-GameAssetPackManager$verifyInstalledFiles$installed$1":I
    invoke-virtual {v6}, Ljava/io/File;->isFile()Z

    move-result v6

    .line 578
    .end local v6    # "it":Ljava/io/File;
    .end local v7    # "$i$a$-count-GameAssetPackManager$verifyInstalledFiles$installed$1":I
    if-eqz v6, :cond_4

    add-int/lit8 v3, v3, 0x1

    if-gez v3, :cond_4

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwCountOverflow()V

    goto :goto_3

    .line 579
    .end local v5    # "element$iv":Ljava/lang/Object;
    :cond_5
    nop

    .line 494
    .end local v1    # "$this$count$iv":Lkotlin/sequences/Sequence;
    .end local v2    # "$i$f$count":I
    .end local v3    # "count$iv":I
    move v1, v3

    .line 495
    .local v1, "installed":I
    if-ne v1, v0, :cond_6

    .line 496
    return-void

    .line 495
    :cond_6
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "Installed map count did not match the verified package"

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method private final verifyShard(Ljava/io/File;Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;)Z
    .locals 4
    .param p1, "file"    # Ljava/io/File;
    .param p2, "shard"    # Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;

    .line 406
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v0

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;->getBytes()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->sha256(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;->getSha256()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    return v2
.end method


# virtual methods
.method public final install(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;)Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;
    .locals 1
    .param p1, "pack"    # Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;
    .param p2, "listener"    # Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;

    const-string v0, "pack"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "listener"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 87
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->startInstall(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;Z)Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;

    move-result-object v0

    return-object v0
.end method

.method public final repair(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;)Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;
    .locals 1
    .param p1, "pack"    # Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;
    .param p2, "listener"    # Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;

    const-string v0, "pack"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "listener"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 90
    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, v0}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->startInstall(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;Z)Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;

    move-result-object v0

    return-object v0
.end method
