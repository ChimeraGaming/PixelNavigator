.class public final synthetic Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/content/SharedPreferences;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:I

.field public final synthetic f$3:Landroid/app/Activity;


# direct methods
.method public synthetic constructor <init>(Landroid/content/SharedPreferences;Ljava/lang/String;ILandroid/app/Activity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory$$ExternalSyntheticLambda4;->f$0:Landroid/content/SharedPreferences;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory$$ExternalSyntheticLambda4;->f$1:Ljava/lang/String;

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory$$ExternalSyntheticLambda4;->f$2:I

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory$$ExternalSyntheticLambda4;->f$3:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory$$ExternalSyntheticLambda4;->f$0:Landroid/content/SharedPreferences;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory$$ExternalSyntheticLambda4;->f$1:Ljava/lang/String;

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory$$ExternalSyntheticLambda4;->f$2:I

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory$$ExternalSyntheticLambda4;->f$3:Landroid/app/Activity;

    invoke-static {v0, v1, v2, v3, p1}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->lambda$addSystemFolders$5(Landroid/content/SharedPreferences;Ljava/lang/String;ILandroid/app/Activity;Landroid/view/View;)V

    return-void
.end method
