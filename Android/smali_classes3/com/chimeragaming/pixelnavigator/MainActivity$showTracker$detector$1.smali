.class public final Lcom/chimeragaming/pixelnavigator/MainActivity$showTracker$detector$1;
.super Ljava/lang/Object;
.source "MainActivity.kt"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/MainActivity;->showTracker(Lcom/chimeragaming/pixelnavigator/GameProfile;Landroid/view/View;Lkotlin/jvm/functions/Function0;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0011\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016\u00a8\u0006\u0004"
    }
    d2 = {
        "com/chimeragaming/pixelnavigator/MainActivity$showTracker$detector$1",
        "Ljava/lang/Runnable;",
        "run",
        "",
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


# instance fields
.field final synthetic $bypass:Landroid/widget/Button;

.field final synthetic $detected:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $uniformReadiness:Z

.field final synthetic $handler:Landroid/os/Handler;

.field final synthetic $launch:Landroid/widget/Button;

.field final synthetic $readinessMessage:Landroid/widget/TextView;

.field final synthetic $repairRom:Landroid/widget/Button;

.field final synthetic $started:J

.field final synthetic $trackerScreen:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;Lkotlin/jvm/functions/Function0;JLandroid/widget/Button;ZLandroid/widget/Button;Landroid/widget/TextView;Landroid/widget/Button;Landroid/os/Handler;)V
    .locals 0
    .param p1, "$trackerScreen"    # Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;
    .param p2, "$detected"    # Lkotlin/jvm/functions/Function0;
    .param p3, "$started"    # J
    .param p5, "$bypass"    # Landroid/widget/Button;
    .param p6, "$uniformReadiness"    # Z
    .param p7, "$launch"    # Landroid/widget/Button;
    .param p8, "$readinessMessage"    # Landroid/widget/TextView;
    .param p9, "$repairRom"    # Landroid/widget/Button;
    .param p10, "$handler"    # Landroid/os/Handler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;",
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/Boolean;",
            ">;J",
            "Landroid/widget/Button;",
            "Z",
            "Landroid/widget/Button;",
            "Landroid/widget/TextView;",
            "Landroid/widget/Button;",
            "Landroid/os/Handler;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showTracker$detector$1;->$trackerScreen:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showTracker$detector$1;->$detected:Lkotlin/jvm/functions/Function0;

    iput-wide p3, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showTracker$detector$1;->$started:J

    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showTracker$detector$1;->$bypass:Landroid/widget/Button;

    iput-boolean p6, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showTracker$detector$1;->$uniformReadiness:Z

    iput-object p7, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showTracker$detector$1;->$launch:Landroid/widget/Button;

    iput-object p8, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showTracker$detector$1;->$readinessMessage:Landroid/widget/TextView;

    iput-object p9, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showTracker$detector$1;->$repairRom:Landroid/widget/Button;

    iput-object p10, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showTracker$detector$1;->$handler:Landroid/os/Handler;

    .line 639
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .line 641
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showTracker$detector$1;->$trackerScreen:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 642
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showTracker$detector$1;->$trackerScreen:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->isMapVisible()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showTracker$detector$1;->$detected:Lkotlin/jvm/functions/Function0;

    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_1

    .line 643
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showTracker$detector$1;->$started:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x5dc

    cmp-long v0, v2, v4

    if-ltz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    move v0, v1

    .line 642
    :goto_0
    nop

    .line 644
    .local v0, "waiting":Z
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showTracker$detector$1;->$bypass:Landroid/widget/Button;

    iget-boolean v3, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showTracker$detector$1;->$uniformReadiness:Z

    const/16 v4, 0x8

    if-nez v3, :cond_2

    if-eqz v0, :cond_2

    .line 645
    move v3, v1

    goto :goto_1

    .line 646
    :cond_2
    move v3, v4

    .line 644
    :goto_1
    invoke-virtual {v2, v3}, Landroid/widget/Button;->setVisibility(I)V

    .line 647
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showTracker$detector$1;->$launch:Landroid/widget/Button;

    iget-boolean v3, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showTracker$detector$1;->$uniformReadiness:Z

    if-eqz v3, :cond_3

    if-eqz v0, :cond_3

    move v3, v1

    goto :goto_2

    :cond_3
    move v3, v4

    :goto_2
    invoke-virtual {v2, v3}, Landroid/widget/Button;->setVisibility(I)V

    .line 648
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showTracker$detector$1;->$readinessMessage:Landroid/widget/TextView;

    iget-boolean v3, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showTracker$detector$1;->$uniformReadiness:Z

    if-eqz v3, :cond_4

    if-eqz v0, :cond_4

    move v3, v1

    goto :goto_3

    :cond_4
    move v3, v4

    :goto_3
    invoke-virtual {v2}, Landroid/widget/TextView;->getVisibility()I

    move-result v5

    if-eq v3, v5, :debug_readiness_unchanged

    if-nez v3, :debug_readiness_hidden

    const-string v5, "Tracker waiting for gameplay"

    goto :debug_readiness_report

    :debug_readiness_hidden
    const-string v5, "Tracker waiting prompt hidden"

    :debug_readiness_report
    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showTracker$detector$1;->$trackerScreen:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;

    invoke-static {v6}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->access$getGame$p(Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;)Lcom/chimeragaming/pixelnavigator/GameProfile;

    move-result-object v6

    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getId()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->gameEvent(Ljava/lang/String;Ljava/lang/String;)V

    :debug_readiness_unchanged
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 649
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showTracker$detector$1;->$repairRom:Landroid/widget/Button;

    if-eqz v0, :cond_6

    iget-boolean v3, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showTracker$detector$1;->$uniformReadiness:Z

    if-nez v3, :cond_5

    .line 650
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    iget-wide v7, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showTracker$detector$1;->$started:J

    sub-long/2addr v5, v7

    const-wide/16 v7, 0xfa0

    cmp-long v3, v5, v7

    if-ltz v3, :cond_6

    .line 651
    :cond_5
    goto :goto_4

    .line 652
    :cond_6
    move v1, v4

    .line 649
    :goto_4
    invoke-virtual {v2, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 653
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showTracker$detector$1;->$handler:Landroid/os/Handler;

    move-object v2, p0

    check-cast v2, Ljava/lang/Runnable;

    const-wide/16 v3, 0x15e

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 654
    return-void
.end method
