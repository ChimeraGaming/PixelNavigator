.class Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterMapStyle$2;
.super Ljava/lang/Object;
.source "DragonQuarterMapStyle.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterMapStyle;->attach(Ljava/lang/Object;Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$hud:Ljava/lang/Object;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 71
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterMapStyle$2;->val$context:Landroid/content/Context;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterMapStyle$2;->val$hud:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 73
    const-string p1, "topdown"

    const/4 p2, 0x1

    if-nez p3, :cond_0

    const-string p3, "rendering"

    goto :goto_0

    :cond_0
    if-ne p3, p2, :cond_1

    move-object p3, p1

    goto :goto_0

    :cond_1
    const-string p3, "collision"

    .line 74
    :goto_0
    iget-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterMapStyle$2;->val$context:Landroid/content/Context;

    invoke-static {p4}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterMapStyle;->access$000(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p4

    const-string p5, "game.breath_of_fire_dragon_quarter.map_style"

    invoke-interface {p4, p5, p1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    return-void

    .line 75
    :cond_2
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterMapStyle$2;->val$context:Landroid/content/Context;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterMapStyle;->access$000(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, p5, p3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 77
    :try_start_0
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterMapStyle$2;->val$hud:Ljava/lang/Object;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-string p3, "telemetrySource"

    invoke-virtual {p1, p3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 78
    invoke-virtual {p1, p2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 79
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterMapStyle$2;->val$hud:Ljava/lang/Object;

    invoke-virtual {p1, p2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 80
    if-eqz p1, :cond_3

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    const-string p3, "onCompanionSettingsChanged"

    const/4 p4, 0x0

    new-array p5, p4, [Ljava/lang/Class;

    invoke-virtual {p2, p3, p5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    new-array p3, p4, [Ljava/lang/Object;

    invoke-virtual {p2, p1, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 81
    :catch_0
    move-exception p1

    :cond_3
    :goto_1
    nop

    .line 82
    return-void
.end method

.method public onNothingSelected(Landroid/widget/AdapterView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;)V"
        }
    .end annotation

    .line 83
    return-void
.end method
