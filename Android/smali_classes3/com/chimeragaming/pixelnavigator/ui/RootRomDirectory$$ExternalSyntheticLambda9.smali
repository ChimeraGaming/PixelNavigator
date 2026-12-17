.class public final synthetic Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;

.field public final synthetic f$1:Landroid/net/Uri;

.field public final synthetic f$2:Landroid/widget/TextView;

.field public final synthetic f$3:Landroid/widget/Button;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Landroid/net/Uri;Landroid/widget/TextView;Landroid/widget/Button;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory$$ExternalSyntheticLambda9;->f$0:Landroid/app/Activity;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory$$ExternalSyntheticLambda9;->f$1:Landroid/net/Uri;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory$$ExternalSyntheticLambda9;->f$2:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory$$ExternalSyntheticLambda9;->f$3:Landroid/widget/Button;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory$$ExternalSyntheticLambda9;->f$0:Landroid/app/Activity;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory$$ExternalSyntheticLambda9;->f$1:Landroid/net/Uri;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory$$ExternalSyntheticLambda9;->f$2:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory$$ExternalSyntheticLambda9;->f$3:Landroid/widget/Button;

    invoke-static {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->lambda$addRow$2(Landroid/app/Activity;Landroid/net/Uri;Landroid/widget/TextView;Landroid/widget/Button;)V

    return-void
.end method
