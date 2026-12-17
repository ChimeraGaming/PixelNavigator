.class Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$5;
.super Ljava/lang/Object;
.source "PlaytimeLeaderboard.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard;->showDetails(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 258
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$5;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 260
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$5;->val$activity:Landroid/app/Activity;

    const-class v1, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeBackupActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 261
    const-string v0, "com.chimeragaming.pixelnavigator.playtime.IMPORT"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 262
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$5;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 263
    return-void
.end method
