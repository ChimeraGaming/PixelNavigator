.class Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$2;
.super Ljava/lang/Object;
.source "PlaytimeLeaderboard.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard;->topPreview(Landroid/app/Activity;Ljava/util/List;Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$Entry;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$recent:Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$Entry;


# direct methods
.method constructor <init>(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$Entry;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 219
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$2;->val$activity:Landroid/app/Activity;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$2;->val$recent:Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$Entry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 222
    :try_start_0
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$2;->val$activity:Landroid/app/Activity;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-string v0, "launchGame"

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$2;->val$recent:Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$Entry;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$Entry;->profile:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 223
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 224
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$2;->val$activity:Landroid/app/Activity;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$2;->val$recent:Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$Entry;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$Entry;->profile:Ljava/lang/Object;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_0

    .line 227
    goto :goto_0

    .line 225
    :catch_0
    move-exception p1

    .line 226
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$2;->val$activity:Landroid/app/Activity;

    const-string v1, "Could not open this game"

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, v1, p1}, Lcom/chimeragaming/pixelnavigator/ui/ErrorExplainer;->show(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    .line 228
    :goto_0
    return-void
.end method
