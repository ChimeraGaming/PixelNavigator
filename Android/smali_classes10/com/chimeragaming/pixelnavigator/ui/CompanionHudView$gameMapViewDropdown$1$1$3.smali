.class public final Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$gameMapViewDropdown$1$1$3;
.super Ljava/lang/Object;
.source "CompanionHudView.kt"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->gameMapViewDropdown()Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000+\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J0\u0010\u0002\u001a\u00020\u00032\u000c\u0010\u0004\u001a\u0008\u0012\u0002\u0008\u0003\u0018\u00010\u00052\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u00072\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000bH\u0016J\u0016\u0010\u000c\u001a\u00020\u00032\u000c\u0010\u0004\u001a\u0008\u0012\u0002\u0008\u0003\u0018\u00010\u0005H\u0016\u00a8\u0006\r"
    }
    d2 = {
        "com/chimeragaming/pixelnavigator/ui/CompanionHudView$gameMapViewDropdown$1$1$3",
        "Landroid/widget/AdapterView$OnItemSelectedListener;",
        "onItemSelected",
        "",
        "parent",
        "Landroid/widget/AdapterView;",
        "view",
        "Landroid/view/View;",
        "position",
        "",
        "id",
        "",
        "onNothingSelected",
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
.field final synthetic $choices:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lkotlin/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $this_apply:Landroid/widget/Spinner;

.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;


# direct methods
.method constructor <init>(Landroid/widget/Spinner;Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;Ljava/util/List;)V
    .locals 0
    .param p1, "$receiver"    # Landroid/widget/Spinner;
    .param p2, "$receiver"    # Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;
    .param p3, "$choices"    # Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/Spinner;",
            "Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;",
            "Ljava/util/List<",
            "Lkotlin/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$gameMapViewDropdown$1$1$3;->$this_apply:Landroid/widget/Spinner;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$gameMapViewDropdown$1$1$3;->this$0:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$gameMapViewDropdown$1$1$3;->$choices:Ljava/util/List;

    .line 635
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 5
    .param p1, "parent"    # Landroid/widget/AdapterView;
    .param p2, "view"    # Landroid/view/View;
    .param p3, "position"    # I
    .param p4, "id"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 637
    sget-object v0, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$gameMapViewDropdown$1$1$3;->$this_apply:Landroid/widget/Spinner;

    invoke-virtual {v1}, Landroid/widget/Spinner;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "getContext(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$gameMapViewDropdown$1$1$3;->this$0:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->access$getGame$p(Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;)Lcom/chimeragaming/pixelnavigator/GameProfile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getId()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$gameMapViewDropdown$1$1$3;->$choices:Ljava/util/List;

    invoke-interface {v3, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lkotlin/Pair;

    invoke-virtual {v3}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-string v4, "map_view_mode"

    invoke-virtual {v0, v1, v2, v4, v3}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->setGameText(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 638
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$gameMapViewDropdown$1$1$3;->this$0:Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;->access$getTelemetrySource$p(Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;)Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;->onCompanionSettingsChanged()V

    .line 639
    :cond_0
    return-void
.end method

.method public onNothingSelected(Landroid/widget/AdapterView;)V
    .locals 0
    .param p1, "parent"    # Landroid/widget/AdapterView;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;)V"
        }
    .end annotation

    .line 640
    return-void
.end method
