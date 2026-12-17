.class public final synthetic Lcom/chimeragaming/pixelnavigator/ui/PrereleaseUpdateCheck$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;

.field public final synthetic f$1:Ljava/lang/Class;

.field public final synthetic f$2:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Ljava/lang/Class;Ljava/lang/Object;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PrereleaseUpdateCheck$$ExternalSyntheticLambda4;->f$0:Landroid/app/Activity;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/PrereleaseUpdateCheck$$ExternalSyntheticLambda4;->f$1:Ljava/lang/Class;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/PrereleaseUpdateCheck$$ExternalSyntheticLambda4;->f$2:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PrereleaseUpdateCheck$$ExternalSyntheticLambda4;->f$0:Landroid/app/Activity;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PrereleaseUpdateCheck$$ExternalSyntheticLambda4;->f$1:Ljava/lang/Class;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PrereleaseUpdateCheck$$ExternalSyntheticLambda4;->f$2:Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/PrereleaseUpdateCheck;->lambda$showRelease$3(Landroid/app/Activity;Ljava/lang/Class;Ljava/lang/Object;)V

    return-void
.end method
