.class public final synthetic Lcom/chimeragaming/pixelnavigator/ui/PrereleaseUpdateCheck$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;

.field public final synthetic f$1:J

.field public final synthetic f$2:Landroid/app/Activity;

.field public final synthetic f$3:Landroid/app/AlertDialog;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;JLandroid/app/Activity;Landroid/app/AlertDialog;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PrereleaseUpdateCheck$$ExternalSyntheticLambda0;->f$0:Ljava/lang/String;

    iput-wide p2, p0, Lcom/chimeragaming/pixelnavigator/ui/PrereleaseUpdateCheck$$ExternalSyntheticLambda0;->f$1:J

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/ui/PrereleaseUpdateCheck$$ExternalSyntheticLambda0;->f$2:Landroid/app/Activity;

    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/ui/PrereleaseUpdateCheck$$ExternalSyntheticLambda0;->f$3:Landroid/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PrereleaseUpdateCheck$$ExternalSyntheticLambda0;->f$0:Ljava/lang/String;

    iget-wide v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PrereleaseUpdateCheck$$ExternalSyntheticLambda0;->f$1:J

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/PrereleaseUpdateCheck$$ExternalSyntheticLambda0;->f$2:Landroid/app/Activity;

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/PrereleaseUpdateCheck$$ExternalSyntheticLambda0;->f$3:Landroid/app/AlertDialog;

    invoke-static {v0, v1, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/PrereleaseUpdateCheck;->lambda$start$2(Ljava/lang/String;JLandroid/app/Activity;Landroid/app/AlertDialog;)V

    return-void
.end method
