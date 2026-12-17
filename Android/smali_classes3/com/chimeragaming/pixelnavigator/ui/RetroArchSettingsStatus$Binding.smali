.class final Lcom/chimeragaming/pixelnavigator/ui/RetroArchSettingsStatus$Binding;
.super Ljava/lang/Object;
.source "RetroArchSettingsStatus.java"

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/RetroArchSettingsStatus;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Binding"
.end annotation


# instance fields
.field private final settings:Landroid/content/SharedPreferences;

.field private final value:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/content/SharedPreferences;Landroid/widget/TextView;)V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSettingsStatus$Binding;->settings:Landroid/content/SharedPreferences;

    .line 32
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSettingsStatus$Binding;->value:Landroid/widget/TextView;

    .line 33
    return-void
.end method

.method static synthetic access$000(Lcom/chimeragaming/pixelnavigator/ui/RetroArchSettingsStatus$Binding;)V
    .locals 0

    .line 25
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSettingsStatus$Binding;->refresh()V

    return-void
.end method

.method private refresh()V
    .locals 3

    .line 49
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSettingsStatus$Binding;->settings:Landroid/content/SharedPreferences;

    const-string v1, "retroarch_network_verified"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "Verified on port 55355"

    goto :goto_0

    :cond_0
    const-string v0, "Not verified"

    .line 50
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "  \u2022  Configure"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 51
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSettingsStatus$Binding;->value:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSettingsStatus$Binding;->value:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 52
    :cond_1
    return-void
.end method


# virtual methods
.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 0

    .line 45
    if-eqz p2, :cond_0

    const-string p1, "retroarch_network_verified"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    :cond_0
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSettingsStatus$Binding;->refresh()V

    .line 46
    :cond_1
    return-void
.end method

.method public onViewAttachedToWindow(Landroid/view/View;)V
    .locals 0

    .line 36
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSettingsStatus$Binding;->settings:Landroid/content/SharedPreferences;

    invoke-interface {p1, p0}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 37
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSettingsStatus$Binding;->refresh()V

    .line 38
    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .locals 0

    .line 41
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSettingsStatus$Binding;->settings:Landroid/content/SharedPreferences;

    invoke-interface {p1, p0}, Landroid/content/SharedPreferences;->unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 42
    return-void
.end method
