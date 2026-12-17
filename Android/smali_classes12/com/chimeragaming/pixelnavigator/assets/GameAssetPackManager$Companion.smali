.class final Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Companion;
.super Ljava/lang/Object;
.source "GameAssetPackManager.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u0082\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003R\u000e\u0010\u0004\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0007X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0007X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0007X\u0086T\u00a2\u0006\u0002\n\u0000R\u0011\u0010\u000b\u001a\u00020\u000c\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u001d\u0010\u000f\u001a\u000e\u0012\u0004\u0012\u00020\u0011\u0012\u0004\u0012\u00020\u00120\u0010\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u0014\u00a8\u0006\u0015"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Companion;",
        "",
        "<init>",
        "()V",
        "DOWNLOAD_ATTEMPTS",
        "",
        "SHARD_TASK_TIMEOUT_MINUTES",
        "",
        "EXTRACTION_TASK_TIMEOUT_MINUTES",
        "WORKER_STOP_TIMEOUT_SECONDS",
        "MIN_HOSTED_REPACK_DRIFT_BYTES",
        "CONTENT_RANGE",
        "Lkotlin/text/Regex;",
        "getCONTENT_RANGE",
        "()Lkotlin/text/Regex;",
        "installLocks",
        "Ljava/util/concurrent/ConcurrentHashMap;",
        "",
        "Ljava/util/concurrent/locks/ReentrantLock;",
        "getInstallLocks",
        "()Ljava/util/concurrent/ConcurrentHashMap;",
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


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 527
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final getCONTENT_RANGE()Lkotlin/text/Regex;
    .locals 1

    .line 533
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->access$getCONTENT_RANGE$cp()Lkotlin/text/Regex;

    move-result-object v0

    return-object v0
.end method

.method public final getInstallLocks()Ljava/util/concurrent/ConcurrentHashMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/util/concurrent/locks/ReentrantLock;",
            ">;"
        }
    .end annotation

    .line 534
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->access$getInstallLocks$cp()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    return-object v0
.end method
