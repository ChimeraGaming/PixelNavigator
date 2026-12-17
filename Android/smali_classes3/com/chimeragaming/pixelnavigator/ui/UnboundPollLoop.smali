.class public final Lcom/chimeragaming/pixelnavigator/ui/UnboundPollLoop;
.super Ljava/lang/Object;
.source "UnboundPollLoop.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private initialized:Z

.field private final poll:Ljava/lang/reflect/Method;

.field private final view:Landroid/view/View;

.field private final worker:Ljava/util/concurrent/ScheduledExecutorService;


# direct methods
.method private constructor <init>(Landroid/view/View;Ljava/util/concurrent/ScheduledExecutorService;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundPollLoop;->view:Landroid/view/View;

    .line 20
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundPollLoop;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    .line 21
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const/4 p2, 0x0

    new-array p2, p2, [Ljava/lang/Class;

    const-string v0, "poll"

    invoke-virtual {p1, v0, p2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundPollLoop;->poll:Ljava/lang/reflect/Method;

    .line 22
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundPollLoop;->poll:Ljava/lang/reflect/Method;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 23
    return-void
.end method

.method public static nextDelay(JJF)J
    .locals 4

    .line 56
    const/4 v0, 0x0

    cmpl-float v0, p4, v0

    const/high16 v1, 0x42700000    # 60.0f

    if-lez v0, :cond_0

    invoke-static {v1, p4}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 57
    :cond_0
    const-wide v2, 0x41cdcd6500000000L    # 1.0E9

    float-to-double v0, v1

    div-double/2addr v2, v0

    double-to-long v0, v2

    .line 58
    const-wide/16 v2, 0x0

    sub-long/2addr p2, p0

    invoke-static {v2, v3, p2, p3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    sub-long/2addr v0, p0

    const-wide/32 p0, 0xf4240

    invoke-static {p0, p1, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    return-wide p0
.end method

.method public static start(Landroid/view/View;Ljava/util/concurrent/ScheduledExecutorService;)V
    .locals 1

    .line 27
    :try_start_0
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundPollLoop;

    invoke-direct {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundPollLoop;-><init>(Landroid/view/View;Ljava/util/concurrent/ScheduledExecutorService;)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ScheduledExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 30
    goto :goto_0

    .line 28
    :catch_0
    move-exception p0

    .line 29
    const-string p1, "UnboundPollLoop"

    const-string v0, "Unable to start tracker"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 31
    :goto_0
    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 34
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundPollLoop;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ScheduledExecutorService;->isShutdown()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 35
    :cond_0
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundPollLoop;->initialized:Z

    if-nez v0, :cond_1

    .line 36
    const/16 v0, 0xa

    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V

    .line 37
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundPollLoop;->initialized:Z

    .line 39
    :cond_1
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    .line 40
    nop

    .line 41
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundPollLoop;->view:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getDisplay()Landroid/view/Display;

    move-result-object v2

    .line 42
    const/high16 v3, 0x42700000    # 60.0f

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Landroid/view/Display;->getRefreshRate()F

    move-result v4

    const/4 v5, 0x0

    cmpl-float v4, v4, v5

    if-lez v4, :cond_2

    .line 43
    invoke-virtual {v2}, Landroid/view/Display;->getRefreshRate()F

    move-result v2

    invoke-static {v3, v2}, Ljava/lang/Math;->min(FF)F

    move-result v3

    .line 44
    :cond_2
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundPollLoop;->view:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->isShown()Z

    move-result v2

    if-eqz v2, :cond_3

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundPollLoop;->view:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getWindowVisibility()I

    move-result v2

    if-nez v2, :cond_3

    .line 46
    :try_start_0
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundPollLoop;->poll:Ljava/lang/reflect/Method;

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundPollLoop;->view:Landroid/view/View;

    const/4 v5, 0x0

    new-array v5, v5, [Ljava/lang/Object;

    invoke-virtual {v2, v4, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 49
    goto :goto_0

    .line 47
    :catch_0
    move-exception v2

    .line 48
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundPollLoop;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {v4}, Ljava/util/concurrent/ScheduledExecutorService;->isShutdown()Z

    move-result v4

    if-nez v4, :cond_3

    const-string v4, "UnboundPollLoop"

    const-string v5, "Tracker update failed"

    invoke-static {v4, v5, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 51
    :cond_3
    :goto_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    invoke-static {v0, v1, v4, v5, v3}, Lcom/chimeragaming/pixelnavigator/ui/UnboundPollLoop;->nextDelay(JJF)J

    move-result-wide v0

    .line 52
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundPollLoop;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {v2}, Ljava/util/concurrent/ScheduledExecutorService;->isShutdown()Z

    move-result v2

    if-nez v2, :cond_4

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundPollLoop;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    sget-object v3, Ljava/util/concurrent/TimeUnit;->NANOSECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v2, p0, v0, v1, v3}, Ljava/util/concurrent/ScheduledExecutorService;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    .line 53
    :cond_4
    return-void
.end method
