.class public final synthetic Lcom/chimeragaming/pixelnavigator/ui/DarkDropdown$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/widget/PopupWindow;

.field public final synthetic f$1:Lcom/chimeragaming/pixelnavigator/ui/DarkDropdown$OnSelect;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Landroid/widget/PopupWindow;Lcom/chimeragaming/pixelnavigator/ui/DarkDropdown$OnSelect;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/DarkDropdown$$ExternalSyntheticLambda0;->f$0:Landroid/widget/PopupWindow;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/DarkDropdown$$ExternalSyntheticLambda0;->f$1:Lcom/chimeragaming/pixelnavigator/ui/DarkDropdown$OnSelect;

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/ui/DarkDropdown$$ExternalSyntheticLambda0;->f$2:I

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/DarkDropdown$$ExternalSyntheticLambda0;->f$0:Landroid/widget/PopupWindow;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/DarkDropdown$$ExternalSyntheticLambda0;->f$1:Lcom/chimeragaming/pixelnavigator/ui/DarkDropdown$OnSelect;

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/DarkDropdown$$ExternalSyntheticLambda0;->f$2:I

    invoke-static {v0, v1, v2, p1}, Lcom/chimeragaming/pixelnavigator/ui/DarkDropdown;->lambda$show$0(Landroid/widget/PopupWindow;Lcom/chimeragaming/pixelnavigator/ui/DarkDropdown$OnSelect;ILandroid/view/View;)V

    return-void
.end method
