.class Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$2;
.super Ljava/lang/Object;
.source "BottomPlaytimePage.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->show(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$state:Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 240
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$2;->val$state:Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 0

    .line 245
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 241
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 243
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$2;->val$state:Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p2, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->query:Ljava/lang/String;

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$2;->val$state:Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;

    const/4 p2, 0x0

    iput p2, p1, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->page:I

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$2;->val$state:Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->access$100(Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;)V

    .line 244
    return-void
.end method
