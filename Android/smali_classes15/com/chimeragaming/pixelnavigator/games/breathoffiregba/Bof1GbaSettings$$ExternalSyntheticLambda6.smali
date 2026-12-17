.class public final synthetic Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaSettings$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# instance fields
.field public final synthetic f$0:Landroid/widget/EditText;

.field public final synthetic f$1:Landroid/widget/ArrayAdapter;

.field public final synthetic f$2:Landroid/widget/TextView;

.field public final synthetic f$3:Landroid/app/AlertDialog;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/EditText;Landroid/widget/ArrayAdapter;Landroid/widget/TextView;Landroid/app/AlertDialog;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaSettings$$ExternalSyntheticLambda6;->f$0:Landroid/widget/EditText;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaSettings$$ExternalSyntheticLambda6;->f$1:Landroid/widget/ArrayAdapter;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaSettings$$ExternalSyntheticLambda6;->f$2:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaSettings$$ExternalSyntheticLambda6;->f$3:Landroid/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public final onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 9

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaSettings$$ExternalSyntheticLambda6;->f$0:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaSettings$$ExternalSyntheticLambda6;->f$1:Landroid/widget/ArrayAdapter;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaSettings$$ExternalSyntheticLambda6;->f$2:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaSettings$$ExternalSyntheticLambda6;->f$3:Landroid/app/AlertDialog;

    move-object v4, p1

    move-object v5, p2

    move v6, p3

    move-wide v7, p4

    invoke-static/range {v0 .. v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaSettings;->lambda$attach$4(Landroid/widget/EditText;Landroid/widget/ArrayAdapter;Landroid/widget/TextView;Landroid/app/AlertDialog;Landroid/widget/AdapterView;Landroid/view/View;IJ)V

    return-void
.end method
