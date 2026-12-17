.class public final synthetic Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/widget/Spinner;

.field public final synthetic f$1:Landroid/widget/CheckBox;

.field public final synthetic f$2:Landroid/widget/EditText;

.field public final synthetic f$3:Landroid/widget/EditText;

.field public final synthetic f$4:Landroid/content/Context;

.field public final synthetic f$5:Landroid/app/AlertDialog;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/Spinner;Landroid/widget/CheckBox;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/Context;Landroid/app/AlertDialog;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp$$ExternalSyntheticLambda7;->f$0:Landroid/widget/Spinner;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp$$ExternalSyntheticLambda7;->f$1:Landroid/widget/CheckBox;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp$$ExternalSyntheticLambda7;->f$2:Landroid/widget/EditText;

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp$$ExternalSyntheticLambda7;->f$3:Landroid/widget/EditText;

    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp$$ExternalSyntheticLambda7;->f$4:Landroid/content/Context;

    iput-object p6, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp$$ExternalSyntheticLambda7;->f$5:Landroid/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 7

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp$$ExternalSyntheticLambda7;->f$0:Landroid/widget/Spinner;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp$$ExternalSyntheticLambda7;->f$1:Landroid/widget/CheckBox;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp$$ExternalSyntheticLambda7;->f$2:Landroid/widget/EditText;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp$$ExternalSyntheticLambda7;->f$3:Landroid/widget/EditText;

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp$$ExternalSyntheticLambda7;->f$4:Landroid/content/Context;

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp$$ExternalSyntheticLambda7;->f$5:Landroid/app/AlertDialog;

    move-object v6, p1

    invoke-static/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->lambda$showPicker$5(Landroid/widget/Spinner;Landroid/widget/CheckBox;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/Context;Landroid/app/AlertDialog;Landroid/view/View;)V

    return-void
.end method
