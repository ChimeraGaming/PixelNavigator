.class Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$3;
.super Ljava/lang/Object;
.source "PlaytimeLeaderboard.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard;->attach(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$body:Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 255
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$3;->val$activity:Landroid/app/Activity;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$3;->val$body:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 256
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$3;->val$activity:Landroid/app/Activity;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$3;->val$body:Landroid/widget/LinearLayout;

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard;->access$100(Landroid/app/Activity;Landroid/widget/LinearLayout;)V

    return-void
.end method
