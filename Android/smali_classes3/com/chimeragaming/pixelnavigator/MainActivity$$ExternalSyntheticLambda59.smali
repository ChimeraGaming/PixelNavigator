.class public final synthetic Lcom/chimeragaming/pixelnavigator/MainActivity$$ExternalSyntheticLambda59;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic f$0:Lcom/chimeragaming/pixelnavigator/MainActivity;

.field public final synthetic f$1:Landroid/widget/LinearLayout;

.field public final synthetic f$2:Lcom/chimeragaming/pixelnavigator/GameProfile;


# direct methods
.method public synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/MainActivity;Landroid/widget/LinearLayout;Lcom/chimeragaming/pixelnavigator/GameProfile;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$$ExternalSyntheticLambda59;->f$0:Lcom/chimeragaming/pixelnavigator/MainActivity;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$$ExternalSyntheticLambda59;->f$1:Landroid/widget/LinearLayout;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$$ExternalSyntheticLambda59;->f$2:Lcom/chimeragaming/pixelnavigator/GameProfile;

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$$ExternalSyntheticLambda59;->f$0:Lcom/chimeragaming/pixelnavigator/MainActivity;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$$ExternalSyntheticLambda59;->f$1:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$$ExternalSyntheticLambda59;->f$2:Lcom/chimeragaming/pixelnavigator/GameProfile;

    invoke-static {v0, v1, v2, p1}, Lcom/chimeragaming/pixelnavigator/MainActivity;->$r8$lambda$uHsHHKcU5IVb0f7I7H9XmgsdO14(Lcom/chimeragaming/pixelnavigator/MainActivity;Landroid/widget/LinearLayout;Lcom/chimeragaming/pixelnavigator/GameProfile;Landroid/view/View;)Z

    move-result p1

    return p1
.end method
