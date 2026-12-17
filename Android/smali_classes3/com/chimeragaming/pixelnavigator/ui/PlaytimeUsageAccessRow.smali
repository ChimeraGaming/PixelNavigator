.class public final Lcom/chimeragaming/pixelnavigator/ui/PlaytimeUsageAccessRow;
.super Ljava/lang/Object;
.source "PlaytimeUsageAccessRow.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/view/View$OnAttachStateChangeListener;
.implements Landroid/view/ViewTreeObserver$OnWindowFocusChangeListener;


# instance fields
.field private final activity:Landroid/app/Activity;

.field private observer:Landroid/view/ViewTreeObserver;

.field private final row:Landroid/widget/LinearLayout;

.field private final status:Landroid/widget/TextView;


# direct methods
.method private constructor <init>(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .locals 1

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeUsageAccessRow;->activity:Landroid/app/Activity;

    .line 22
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeUsageAccessRow;->row:Landroid/widget/LinearLayout;

    .line 23
    const/4 p1, 0x1

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeUsageAccessRow;->status:Landroid/widget/TextView;

    .line 24
    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 25
    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 26
    invoke-virtual {p2, p0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 27
    invoke-virtual {p2, p0}, Landroid/widget/LinearLayout;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 28
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeUsageAccessRow;->refresh()V

    .line 29
    return-void
.end method

.method public static attach(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .locals 1

    .line 32
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeUsageAccessRow;

    invoke-direct {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeUsageAccessRow;-><init>(Landroid/app/Activity;Landroid/widget/LinearLayout;)V

    .line 33
    return-void
.end method

.method private refresh()V
    .locals 2

    .line 40
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeUsageAccessRow;->status:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeUsageAccessRow;->activity:Landroid/app/Activity;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeUsageAccessRow;->status(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 41
    return-void
.end method

.method public static status(Landroid/app/Activity;)Ljava/lang/String;
    .locals 0

    .line 36
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/GamePlaytime;->usageAccess(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_0

    const-string p0, "Enabled"

    goto :goto_0

    :cond_0
    const-string p0, "Enable"

    :goto_0
    return-object p0
.end method


# virtual methods
.method synthetic lambda$onClick$0$com-chimeragaming-pixelnavigator-ui-PlaytimeUsageAccessRow(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 53
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeUsageAccessRow;->activity:Landroid/app/Activity;

    new-instance p2, Landroid/content/Intent;

    const-string v0, "android.settings.USAGE_ACCESS_SETTINGS"

    invoke-direct {p2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 44
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeUsageAccessRow;->activity:Landroid/app/Activity;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/GamePlaytime;->usageAccess(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 45
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeUsageAccessRow;->refresh()V

    .line 46
    return-void

    .line 48
    :cond_0
    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeUsageAccessRow;->activity:Landroid/app/Activity;

    invoke-direct {p1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 49
    const-string v0, "Enable playtime tracking"

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 50
    const-string v0, "PixelNavigator needs Usage Access to measure real time spent in RetroArch after launching a game. On the next screen, select PixelNavigator and allow usage access."

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 51
    const-string v0, "Cancel"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeUsageAccessRow$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeUsageAccessRow$$ExternalSyntheticLambda0;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PlaytimeUsageAccessRow;)V

    .line 52
    const-string v1, "Open Settings"

    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 54
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object p1

    .line 48
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/PopupTheme;->apply(Landroid/app/Dialog;)V

    .line 55
    return-void
.end method

.method public onViewAttachedToWindow(Landroid/view/View;)V
    .locals 0

    .line 58
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeUsageAccessRow;->row:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeUsageAccessRow;->observer:Landroid/view/ViewTreeObserver;

    .line 59
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeUsageAccessRow;->observer:Landroid/view/ViewTreeObserver;

    invoke-virtual {p1, p0}, Landroid/view/ViewTreeObserver;->addOnWindowFocusChangeListener(Landroid/view/ViewTreeObserver$OnWindowFocusChangeListener;)V

    .line 60
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeUsageAccessRow;->refresh()V

    .line 61
    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .locals 0

    .line 64
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeUsageAccessRow;->observer:Landroid/view/ViewTreeObserver;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeUsageAccessRow;->observer:Landroid/view/ViewTreeObserver;

    invoke-virtual {p1}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeUsageAccessRow;->observer:Landroid/view/ViewTreeObserver;

    invoke-virtual {p1, p0}, Landroid/view/ViewTreeObserver;->removeOnWindowFocusChangeListener(Landroid/view/ViewTreeObserver$OnWindowFocusChangeListener;)V

    .line 65
    :cond_0
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeUsageAccessRow;->observer:Landroid/view/ViewTreeObserver;

    .line 66
    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 0

    .line 69
    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeUsageAccessRow;->refresh()V

    .line 70
    :cond_0
    return-void
.end method
