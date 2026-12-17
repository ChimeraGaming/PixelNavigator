.class public final synthetic Lcom/chimeragaming/pixelnavigator/ui/GameMapShell$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# instance fields
.field public final synthetic f$0:Landroid/view/View;

.field public final synthetic f$1:Landroid/content/Context;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;

.field public final synthetic f$4:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;

.field public final synthetic f$5:Landroid/widget/FrameLayout;

.field public final synthetic f$6:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;Landroid/widget/FrameLayout;Landroid/widget/TextView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell$$ExternalSyntheticLambda1;->f$0:Landroid/view/View;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell$$ExternalSyntheticLambda1;->f$1:Landroid/content/Context;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell$$ExternalSyntheticLambda1;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell$$ExternalSyntheticLambda1;->f$3:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;

    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell$$ExternalSyntheticLambda1;->f$4:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;

    iput-object p6, p0, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell$$ExternalSyntheticLambda1;->f$5:Landroid/widget/FrameLayout;

    iput-object p7, p0, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell$$ExternalSyntheticLambda1;->f$6:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 9

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell$$ExternalSyntheticLambda1;->f$0:Landroid/view/View;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell$$ExternalSyntheticLambda1;->f$1:Landroid/content/Context;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell$$ExternalSyntheticLambda1;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell$$ExternalSyntheticLambda1;->f$3:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell$$ExternalSyntheticLambda1;->f$4:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell$$ExternalSyntheticLambda1;->f$5:Landroid/widget/FrameLayout;

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell$$ExternalSyntheticLambda1;->f$6:Landroid/widget/TextView;

    move-object v7, p1

    move v8, p2

    invoke-static/range {v0 .. v8}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->lambda$install$1(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;Landroid/widget/FrameLayout;Landroid/widget/TextView;Landroid/widget/CompoundButton;Z)V

    return-void
.end method
