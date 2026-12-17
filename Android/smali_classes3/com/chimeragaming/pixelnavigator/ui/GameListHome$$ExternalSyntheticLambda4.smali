.class public final synthetic Lcom/chimeragaming/pixelnavigator/ui/GameListHome$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Memory;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Landroid/widget/ListView;

.field public final synthetic f$3:I

.field public final synthetic f$4:Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Games;

.field public final synthetic f$5:I


# direct methods
.method public synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Memory;Ljava/lang/String;Landroid/widget/ListView;ILcom/chimeragaming/pixelnavigator/ui/GameListHome$Games;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$$ExternalSyntheticLambda4;->f$0:Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Memory;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$$ExternalSyntheticLambda4;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$$ExternalSyntheticLambda4;->f$2:Landroid/widget/ListView;

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$$ExternalSyntheticLambda4;->f$3:I

    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$$ExternalSyntheticLambda4;->f$4:Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Games;

    iput p6, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$$ExternalSyntheticLambda4;->f$5:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$$ExternalSyntheticLambda4;->f$0:Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Memory;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$$ExternalSyntheticLambda4;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$$ExternalSyntheticLambda4;->f$2:Landroid/widget/ListView;

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$$ExternalSyntheticLambda4;->f$3:I

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$$ExternalSyntheticLambda4;->f$4:Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Games;

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$$ExternalSyntheticLambda4;->f$5:I

    invoke-static/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->lambda$create$4(Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Memory;Ljava/lang/String;Landroid/widget/ListView;ILcom/chimeragaming/pixelnavigator/ui/GameListHome$Games;I)V

    return-void
.end method
