.class public final synthetic Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:I

.field public final synthetic f$2:[I

.field public final synthetic f$3:Landroid/app/AlertDialog;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;I[ILandroid/app/AlertDialog;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp$$ExternalSyntheticLambda1;->f$0:Landroid/content/Context;

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp$$ExternalSyntheticLambda1;->f$1:I

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp$$ExternalSyntheticLambda1;->f$2:[I

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp$$ExternalSyntheticLambda1;->f$3:Landroid/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp$$ExternalSyntheticLambda1;->f$0:Landroid/content/Context;

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp$$ExternalSyntheticLambda1;->f$1:I

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp$$ExternalSyntheticLambda1;->f$2:[I

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp$$ExternalSyntheticLambda1;->f$3:Landroid/app/AlertDialog;

    invoke-static {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->lambda$showPicker$4(Landroid/content/Context;I[ILandroid/app/AlertDialog;)V

    return-void
.end method
