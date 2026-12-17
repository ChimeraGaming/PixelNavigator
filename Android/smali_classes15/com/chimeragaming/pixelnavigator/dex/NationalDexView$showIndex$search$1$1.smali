.class public final Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$showIndex$search$1$1;
.super Ljava/lang/Object;
.source "NationalDexView.kt"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;->showIndex()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000%\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\r\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J*\u0010\u0002\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\u00072\u0006\u0010\t\u001a\u00020\u0007H\u0016J*\u0010\n\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u000b\u001a\u00020\u00072\u0006\u0010\u000c\u001a\u00020\u0007H\u0016J\u0012\u0010\r\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u000eH\u0016\u00a8\u0006\u000f"
    }
    d2 = {
        "com/chimeragaming/pixelnavigator/dex/NationalDexView$showIndex$search$1$1",
        "Landroid/text/TextWatcher;",
        "beforeTextChanged",
        "",
        "s",
        "",
        "start",
        "",
        "count",
        "after",
        "onTextChanged",
        "before",
        "countValue",
        "afterTextChanged",
        "Landroid/text/Editable;",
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


# instance fields
.field final synthetic $adapter:Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$DexAdapter;

.field final synthetic $count:Landroid/widget/TextView;

.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$DexAdapter;Landroid/widget/TextView;)V
    .locals 0
    .param p1, "$receiver"    # Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;
    .param p2, "$adapter"    # Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$DexAdapter;
    .param p3, "$count"    # Landroid/widget/TextView;

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$showIndex$search$1$1;->this$0:Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$showIndex$search$1$1;->$adapter:Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$DexAdapter;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$showIndex$search$1$1;->$count:Landroid/widget/TextView;

    .line 90
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 0
    .param p1, "s"    # Landroid/text/Editable;

    .line 97
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0
    .param p1, "s"    # Ljava/lang/CharSequence;
    .param p2, "start"    # I
    .param p3, "count"    # I
    .param p4, "after"    # I

    .line 91
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 5
    .param p1, "s"    # Ljava/lang/CharSequence;
    .param p2, "start"    # I
    .param p3, "before"    # I
    .param p4, "countValue"    # I

    .line 93
    sget-object v0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexSearch;->INSTANCE:Lcom/chimeragaming/pixelnavigator/dex/NationalDexSearch;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$showIndex$search$1$1;->this$0:Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;->access$getCatalog$p(Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;)Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog;->getEntries()Ljava/util/List;

    move-result-object v1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    if-nez v2, :cond_1

    const-string v2, ""

    :cond_1
    invoke-virtual {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexSearch;->filter(Ljava/util/List;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 94
    .local v0, "filtered":Ljava/util/List;
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$showIndex$search$1$1;->$adapter:Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$DexAdapter;

    invoke-virtual {v1, v0}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$DexAdapter;->replace(Ljava/util/List;)V

    .line 95
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$showIndex$search$1$1;->$count:Landroid/widget/TextView;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$showIndex$search$1$1;->this$0:Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;

    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;->access$getCatalog$p(Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;)Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog;

    move-result-object v3

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog;->getEntries()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " of "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " Pok\u00e9mon"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 96
    return-void
.end method
