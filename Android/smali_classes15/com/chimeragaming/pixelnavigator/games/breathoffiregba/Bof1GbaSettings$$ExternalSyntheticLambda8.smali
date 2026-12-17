.class public final synthetic Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaSettings$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:Landroid/widget/LinearLayout;

.field public final synthetic f$2:Landroid/widget/TextView;

.field public final synthetic f$3:Landroid/widget/Switch;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/Switch;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaSettings$$ExternalSyntheticLambda8;->f$0:Landroid/content/Context;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaSettings$$ExternalSyntheticLambda8;->f$1:Landroid/widget/LinearLayout;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaSettings$$ExternalSyntheticLambda8;->f$2:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaSettings$$ExternalSyntheticLambda8;->f$3:Landroid/widget/Switch;

    return-void
.end method


# virtual methods
.method public final onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaSettings$$ExternalSyntheticLambda8;->f$0:Landroid/content/Context;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaSettings$$ExternalSyntheticLambda8;->f$1:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaSettings$$ExternalSyntheticLambda8;->f$2:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaSettings$$ExternalSyntheticLambda8;->f$3:Landroid/widget/Switch;

    move-object v4, p1

    move v5, p2

    invoke-static/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaSettings;->lambda$attach$3(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/Switch;Landroid/widget/CompoundButton;Z)V

    return-void
.end method
