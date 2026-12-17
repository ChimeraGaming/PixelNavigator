.class public final Lcom/chimeragaming/pixelnavigator/ui/RetroArchSettingsStatus;
.super Ljava/lang/Object;
.source "RetroArchSettingsStatus.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/RetroArchSettingsStatus$Binding;
    }
.end annotation


# static fields
.field private static final KEY:Ljava/lang/String; = "retroarch_network_verified"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static attach(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .locals 3

    .line 16
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 17
    instance-of v1, v0, Landroid/widget/TextView;

    if-nez v1, :cond_0

    return-void

    .line 18
    :cond_0
    const-string v1, "pixelnavigator_settings"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 19
    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSettingsStatus$Binding;

    check-cast v0, Landroid/widget/TextView;

    invoke-direct {v1, p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSettingsStatus$Binding;-><init>(Landroid/content/SharedPreferences;Landroid/widget/TextView;)V

    .line 20
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 21
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->isAttachedToWindow()Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-virtual {v1, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSettingsStatus$Binding;->onViewAttachedToWindow(Landroid/view/View;)V

    goto :goto_0

    .line 22
    :cond_1
    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSettingsStatus$Binding;->access$000(Lcom/chimeragaming/pixelnavigator/ui/RetroArchSettingsStatus$Binding;)V

    .line 23
    :goto_0
    return-void
.end method
