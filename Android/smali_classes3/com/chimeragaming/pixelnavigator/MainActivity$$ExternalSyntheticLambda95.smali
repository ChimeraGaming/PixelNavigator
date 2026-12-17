.class public final synthetic Lcom/chimeragaming/pixelnavigator/MainActivity$$ExternalSyntheticLambda95;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Lcom/chimeragaming/pixelnavigator/MainActivity;

.field public final synthetic f$1:Landroid/widget/ProgressBar;

.field public final synthetic f$2:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/MainActivity;Landroid/widget/ProgressBar;Landroid/widget/TextView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$$ExternalSyntheticLambda95;->f$0:Lcom/chimeragaming/pixelnavigator/MainActivity;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$$ExternalSyntheticLambda95;->f$1:Landroid/widget/ProgressBar;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$$ExternalSyntheticLambda95;->f$2:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$$ExternalSyntheticLambda95;->f$0:Lcom/chimeragaming/pixelnavigator/MainActivity;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$$ExternalSyntheticLambda95;->f$1:Landroid/widget/ProgressBar;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$$ExternalSyntheticLambda95;->f$2:Landroid/widget/TextView;

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    check-cast p2, Ljava/lang/Long;

    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    invoke-static/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/MainActivity;->$r8$lambda$uJd-TtbQFSvHtqPz5pDgZPsnoA4(Lcom/chimeragaming/pixelnavigator/MainActivity;Landroid/widget/ProgressBar;Landroid/widget/TextView;JJ)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
