.class public final synthetic Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;

.field public final synthetic f$1:Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$$ExternalSyntheticLambda0;->f$0:Landroid/app/Activity;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$$ExternalSyntheticLambda0;->f$1:Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$$ExternalSyntheticLambda0;->f$0:Landroid/app/Activity;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$$ExternalSyntheticLambda0;->f$1:Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;

    invoke-static {v0, v1, p1}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->lambda$historyRow$1(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;Landroid/view/View;)V

    return-void
.end method
