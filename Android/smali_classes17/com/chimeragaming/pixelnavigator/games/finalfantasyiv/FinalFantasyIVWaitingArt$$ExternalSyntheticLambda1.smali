.class public final synthetic Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVWaitingArt$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;


# instance fields
.field public final synthetic f$0:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Runnable;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVWaitingArt$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final onLayoutChange(Landroid/view/View;IIIIIIII)V
    .locals 11

    .line 0
    move-object v0, p0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVWaitingArt$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Runnable;

    move-object v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move/from16 v10, p9

    invoke-static/range {v1 .. v10}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVWaitingArt;->lambda$configure$1(Ljava/lang/Runnable;Landroid/view/View;IIIIIIII)V

    return-void
.end method
