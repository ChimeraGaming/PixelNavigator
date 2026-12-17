.class public final synthetic Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lkotlin/jvm/functions/Function1;

.field public final synthetic f$1:Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result;


# direct methods
.method public synthetic constructor <init>(Lkotlin/jvm/functions/Function1;Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$$ExternalSyntheticLambda1;->f$0:Lkotlin/jvm/functions/Function1;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$$ExternalSyntheticLambda1;->f$1:Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$$ExternalSyntheticLambda1;->f$0:Lkotlin/jvm/functions/Function1;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$$ExternalSyntheticLambda1;->f$1:Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result;

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker;->$r8$lambda$zZq87phogxB4Z7pJxwGJJ1fFUOE(Lkotlin/jvm/functions/Function1;Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result;)V

    return-void
.end method
