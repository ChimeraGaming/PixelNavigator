.class public final synthetic Lcom/chimeragaming/pixelnavigator/ui/DarkDropdown$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/chimeragaming/pixelnavigator/ui/DarkDropdown$OnSelect;


# instance fields
.field public final synthetic f$0:Landroid/widget/PopupMenu$OnMenuItemClickListener;

.field public final synthetic f$1:[Landroid/view/MenuItem;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/PopupMenu$OnMenuItemClickListener;[Landroid/view/MenuItem;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/DarkDropdown$$ExternalSyntheticLambda1;->f$0:Landroid/widget/PopupMenu$OnMenuItemClickListener;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/DarkDropdown$$ExternalSyntheticLambda1;->f$1:[Landroid/view/MenuItem;

    return-void
.end method


# virtual methods
.method public final select(I)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/DarkDropdown$$ExternalSyntheticLambda1;->f$0:Landroid/widget/PopupMenu$OnMenuItemClickListener;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/DarkDropdown$$ExternalSyntheticLambda1;->f$1:[Landroid/view/MenuItem;

    invoke-static {v0, v1, p1}, Lcom/chimeragaming/pixelnavigator/ui/DarkDropdown;->lambda$showMapView$1(Landroid/widget/PopupMenu$OnMenuItemClickListener;[Landroid/view/MenuItem;I)V

    return-void
.end method
