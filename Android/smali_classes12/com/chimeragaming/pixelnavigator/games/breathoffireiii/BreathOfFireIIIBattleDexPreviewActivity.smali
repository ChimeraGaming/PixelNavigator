.class public final Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexPreviewActivity;
.super Landroid/app/Activity;
.source "BreathOfFireIIIBattleDexPreviewActivity.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexPreviewActivity$PreviewView;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0018\u00002\u00020\u0001:\u0001\u0008B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0012\u0010\u0004\u001a\u00020\u00052\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007H\u0014\u00a8\u0006\t"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexPreviewActivity;",
        "Landroid/app/Activity;",
        "<init>",
        "()V",
        "onCreate",
        "",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "PreviewView",
        "app_debug"
    }
    k = 0x1
    mv = {
        0x2,
        0x0,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .line 13
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 14
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexPreviewActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    .line 15
    nop

    .line 14
    const/16 v1, 0x1706

    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 21
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexPreviewActivity$PreviewView;

    invoke-direct {v0, p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexPreviewActivity$PreviewView;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexPreviewActivity;)V

    check-cast v0, Landroid/view/View;

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexPreviewActivity;->setContentView(Landroid/view/View;)V

    .line 22
    return-void
.end method
