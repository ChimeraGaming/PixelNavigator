.class public final synthetic Lcom/chimeragaming/pixelnavigator/MainActivity$$ExternalSyntheticLambda110;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/PopupMenu$OnMenuItemClickListener;


# instance fields
.field public final synthetic f$0:Lcom/chimeragaming/pixelnavigator/MainActivity;

.field public final synthetic f$1:Lcom/chimeragaming/pixelnavigator/GameProfile;


# direct methods
.method public synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/MainActivity;Lcom/chimeragaming/pixelnavigator/GameProfile;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$$ExternalSyntheticLambda110;->f$0:Lcom/chimeragaming/pixelnavigator/MainActivity;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$$ExternalSyntheticLambda110;->f$1:Lcom/chimeragaming/pixelnavigator/GameProfile;

    return-void
.end method


# virtual methods
.method public final onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$$ExternalSyntheticLambda110;->f$0:Lcom/chimeragaming/pixelnavigator/MainActivity;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$$ExternalSyntheticLambda110;->f$1:Lcom/chimeragaming/pixelnavigator/GameProfile;

    invoke-static {v0, v1, p1}, Lcom/chimeragaming/pixelnavigator/MainActivity;->$r8$lambda$2eM5mHfNzyoX_o8m0xn6NVuhwXw(Lcom/chimeragaming/pixelnavigator/MainActivity;Lcom/chimeragaming/pixelnavigator/GameProfile;Landroid/view/MenuItem;)Z

    move-result p1

    return p1
.end method
