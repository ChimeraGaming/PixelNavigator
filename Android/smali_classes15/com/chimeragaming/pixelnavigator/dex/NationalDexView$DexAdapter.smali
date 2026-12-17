.class final Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$DexAdapter;
.super Landroid/widget/BaseAdapter;
.source "NationalDexView.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "DexAdapter"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nNationalDexView.kt\nKotlin\n*S Kotlin\n*F\n+ 1 NationalDexView.kt\ncom/chimeragaming/pixelnavigator/dex/NationalDexView$DexAdapter\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,483:1\n1#2:484\n1863#3,2:485\n*S KotlinDebug\n*F\n+ 1 NationalDexView.kt\ncom/chimeragaming/pixelnavigator/dex/NationalDexView$DexAdapter\n*L\n363#1:485,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000<\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\u0008\u0082\u0004\u0018\u00002\u00020\u0001B)\u0012\u000c\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003\u0012\u0012\u0010\u0005\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00070\u0006\u00a2\u0006\u0004\u0008\u0008\u0010\tJ\u0014\u0010\n\u001a\u00020\u00072\u000c\u0010\u000b\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003J\u0008\u0010\u000c\u001a\u00020\rH\u0016J\u0010\u0010\u000e\u001a\u00020\u00042\u0006\u0010\u000f\u001a\u00020\rH\u0016J\u0010\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u000f\u001a\u00020\rH\u0016J$\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u000f\u001a\u00020\r2\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u00132\u0008\u0010\u0015\u001a\u0004\u0018\u00010\u0016H\u0016R\u0014\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0005\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00070\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0017"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$DexAdapter;",
        "Landroid/widget/BaseAdapter;",
        "values",
        "",
        "Lcom/chimeragaming/pixelnavigator/dex/NationalDexEntry;",
        "selected",
        "Lkotlin/Function1;",
        "",
        "<init>",
        "(Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;Ljava/util/List;Lkotlin/jvm/functions/Function1;)V",
        "replace",
        "next",
        "getCount",
        "",
        "getItem",
        "position",
        "getItemId",
        "",
        "getView",
        "Landroid/view/View;",
        "recycled",
        "parent",
        "Landroid/view/ViewGroup;",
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
.field private final selected:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Lcom/chimeragaming/pixelnavigator/dex/NationalDexEntry;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;

.field private values:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/dex/NationalDexEntry;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$8bDpUPIO94e8sQEJKVv8uO-8S6U(Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$DexAdapter;Lcom/chimeragaming/pixelnavigator/dex/NationalDexEntry;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$DexAdapter;->getView$lambda$4(Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$DexAdapter;Lcom/chimeragaming/pixelnavigator/dex/NationalDexEntry;Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;Ljava/util/List;Lkotlin/jvm/functions/Function1;)V
    .locals 1
    .param p1, "this$0"    # Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;
    .param p2, "values"    # Ljava/util/List;
    .param p3, "selected"    # Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/dex/NationalDexEntry;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/chimeragaming/pixelnavigator/dex/NationalDexEntry;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "values"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "selected"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 341
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$DexAdapter;->this$0:Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;

    .line 344
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 342
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$DexAdapter;->values:Ljava/util/List;

    .line 343
    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$DexAdapter;->selected:Lkotlin/jvm/functions/Function1;

    .line 341
    return-void
.end method

.method private static final getView$lambda$4(Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$DexAdapter;Lcom/chimeragaming/pixelnavigator/dex/NationalDexEntry;Landroid/view/View;)V
    .locals 1
    .param p0, "this$0"    # Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$DexAdapter;
    .param p1, "$entry"    # Lcom/chimeragaming/pixelnavigator/dex/NationalDexEntry;
    .param p2, "it"    # Landroid/view/View;

    .line 378
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$DexAdapter;->selected:Lkotlin/jvm/functions/Function1;

    invoke-interface {v0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 349
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$DexAdapter;->values:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Lcom/chimeragaming/pixelnavigator/dex/NationalDexEntry;
    .locals 1
    .param p1, "position"    # I

    .line 350
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$DexAdapter;->values:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexEntry;

    return-object v0
.end method

.method public bridge synthetic getItem(I)Ljava/lang/Object;
    .locals 1
    .param p1, "p0"    # I

    .line 341
    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$DexAdapter;->getItem(I)Lcom/chimeragaming/pixelnavigator/dex/NationalDexEntry;

    move-result-object v0

    return-object v0
.end method

.method public getItemId(I)J
    .locals 2
    .param p1, "position"    # I

    .line 351
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$DexAdapter;->values:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexEntry;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexEntry;->getNumber()I

    move-result v0

    int-to-long v0, v0

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 24
    .param p1, "position"    # I
    .param p2, "recycled"    # Landroid/view/View;
    .param p3, "parent"    # Landroid/view/ViewGroup;

    .line 353
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    instance-of v2, v1, Landroid/widget/FrameLayout;

    if-eqz v2, :cond_0

    move-object v2, v1

    check-cast v2, Landroid/widget/FrameLayout;

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    if-nez v2, :cond_1

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$DexAdapter;->this$0:Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;->access$dexCard(Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;)Landroid/widget/FrameLayout;

    move-result-object v2

    .line 354
    .local v2, "holder":Landroid/widget/FrameLayout;
    :cond_1
    invoke-virtual/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$DexAdapter;->getItem(I)Lcom/chimeragaming/pixelnavigator/dex/NationalDexEntry;

    move-result-object v4

    .line 355
    .local v4, "entry":Lcom/chimeragaming/pixelnavigator/dex/NationalDexEntry;
    const/4 v5, 0x0

    invoke-virtual {v2, v5}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    const-string v7, "null cannot be cast to non-null type android.widget.LinearLayout"

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v6, Landroid/widget/LinearLayout;

    .line 356
    .local v6, "row":Landroid/widget/LinearLayout;
    invoke-virtual {v6, v5}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    const-string v9, "null cannot be cast to non-null type com.chimeragaming.pixelnavigator.dex.NationalDexView.CaughtBadgeView"

    invoke-static {v8, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v8, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$CaughtBadgeView;

    .line 357
    .local v8, "caughtBadge":Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$CaughtBadgeView;
    const/4 v9, 0x1

    invoke-virtual {v6, v9}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v10

    const-string v11, "null cannot be cast to non-null type android.widget.ImageView"

    invoke-static {v10, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v10, Landroid/widget/ImageView;

    .line 358
    .local v10, "image":Landroid/widget/ImageView;
    const/4 v11, 0x2

    invoke-virtual {v6, v11}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v12

    invoke-static {v12, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v12, Landroid/widget/LinearLayout;

    .line 359
    .local v12, "labels":Landroid/widget/LinearLayout;
    invoke-virtual {v12, v5}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v13

    const-string v14, "null cannot be cast to non-null type android.widget.TextView"

    invoke-static {v13, v14}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v13, Landroid/widget/TextView;

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexEntry;->getNumber()I

    move-result v15

    invoke-static {v15}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v15

    const/4 v3, 0x3

    const/16 v5, 0x30

    invoke-static {v15, v3, v5}, Lkotlin/text/StringsKt;->padStart(Ljava/lang/String;IC)Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "#"

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v13, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 360
    invoke-virtual {v12, v9}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-static {v3, v14}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Landroid/widget/TextView;

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexEntry;->getName()Ljava/lang/String;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 361
    invoke-virtual {v12, v11}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-static {v3, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Landroid/widget/LinearLayout;

    .line 362
    .local v3, "types":Landroid/widget/LinearLayout;
    invoke-virtual {v3}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 363
    new-array v5, v11, [Ljava/lang/Integer;

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexEntry;->getType1()Ljava/lang/Integer;

    move-result-object v7

    const/4 v13, 0x0

    aput-object v7, v5, v13

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexEntry;->getType2()Ljava/lang/Integer;

    move-result-object v7

    if-eqz v7, :cond_4

    move-object v13, v7

    check-cast v13, Ljava/lang/Number;

    invoke-virtual {v13}, Ljava/lang/Number;->intValue()I

    move-result v13

    .line 484
    nop

    .local v13, "it":I
    const/4 v14, 0x0

    .line 363
    .local v14, "$i$a$-takeIf-NationalDexView$DexAdapter$getView$1":I
    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexEntry;->getType1()Ljava/lang/Integer;

    move-result-object v15

    if-nez v15, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {v15}, Ljava/lang/Integer;->intValue()I

    move-result v15

    if-eq v13, v15, :cond_3

    :goto_1
    move v13, v9

    goto :goto_2

    :cond_3
    const/4 v13, 0x0

    .end local v13    # "it":I
    .end local v14    # "$i$a$-takeIf-NationalDexView$DexAdapter$getView$1":I
    :goto_2
    if-eqz v13, :cond_4

    goto :goto_3

    :cond_4
    const/4 v7, 0x0

    :goto_3
    aput-object v7, v5, v9

    invoke-static {v5}, Lkotlin/collections/CollectionsKt;->listOfNotNull([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$forEach$iv":Ljava/lang/Iterable;
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$DexAdapter;->this$0:Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;

    const/4 v13, 0x0

    .line 485
    .local v13, "$i$f$forEach":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_4
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_6

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    .local v15, "element$iv":Ljava/lang/Object;
    move-object/from16 v16, v15

    check-cast v16, Ljava/lang/Number;

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Number;->intValue()I

    move-result v11

    .local v11, "type":I
    const/16 v16, 0x0

    .line 364
    .local v16, "$i$a$-forEach-NationalDexView$DexAdapter$getView$2":I
    sget-object v17, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog;->Companion:Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$Companion;

    invoke-virtual/range {v17 .. v17}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$Companion;->getTypeNames()Ljava/util/List;

    move-result-object v9

    invoke-static {v9, v11}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    if-nez v9, :cond_5

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "TYPE "

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    :cond_5
    invoke-static {v7, v11, v9}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;->access$typeName(Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v9

    move-object v1, v9

    .line 365
    .local v1, "name":Ljava/lang/String;
    const/high16 v9, 0x41100000    # 9.0f

    move-object/from16 v17, v5

    .end local v5    # "$this$forEach$iv":Ljava/lang/Iterable;
    .local v17, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v5, -0x1

    move-object/from16 v19, v6

    const/4 v6, 0x1

    .end local v6    # "row":Landroid/widget/LinearLayout;
    .local v19, "row":Landroid/widget/LinearLayout;
    invoke-static {v7, v1, v9, v5, v6}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;->access$text(Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    move-object v9, v5

    .local v9, "$this$getView_u24lambda_u243_u24lambda_u241":Landroid/widget/TextView;
    const/16 v18, 0x0

    .line 366
    .local v18, "$i$a$-apply-NationalDexView$DexAdapter$getView$2$1":I
    const/16 v6, 0x11

    invoke-virtual {v9, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 367
    const/4 v6, 0x5

    move-object/from16 v20, v1

    .end local v1    # "name":Ljava/lang/String;
    .local v20, "name":Ljava/lang/String;
    invoke-static {v7, v6}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;->access$dp(Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;I)I

    move-result v1

    move-object/from16 v21, v12

    move/from16 v22, v13

    const/4 v12, 0x2

    .end local v12    # "labels":Landroid/widget/LinearLayout;
    .end local v13    # "$i$f$forEach":I
    .local v21, "labels":Landroid/widget/LinearLayout;
    .local v22, "$i$f$forEach":I
    invoke-static {v7, v12}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;->access$dp(Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;I)I

    move-result v13

    invoke-static {v7, v6}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;->access$dp(Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;I)I

    move-result v6

    move-object/from16 v23, v14

    invoke-static {v7, v12}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;->access$dp(Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;I)I

    move-result v14

    invoke-virtual {v9, v1, v13, v6, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 368
    invoke-static {v7, v11}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;->access$typeColor(Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;I)I

    move-result v1

    const/16 v6, 0xa0

    const/16 v12, 0xff

    invoke-static {v6, v12, v12, v12}, Landroid/graphics/Color;->argb(IIII)I

    move-result v6

    const/16 v12, 0x8

    invoke-static {v7, v1, v6, v12}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;->access$outlined(Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    check-cast v1, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v9, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 369
    nop

    .line 365
    .end local v9    # "$this$getView_u24lambda_u243_u24lambda_u241":Landroid/widget/TextView;
    .end local v18    # "$i$a$-apply-NationalDexView$DexAdapter$getView$2$1":I
    check-cast v5, Landroid/view/View;

    .line 369
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v1, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 484
    move-object v6, v1

    .local v6, "$this$getView_u24lambda_u243_u24lambda_u242":Landroid/widget/LinearLayout$LayoutParams;
    const/4 v9, 0x0

    .line 369
    .local v9, "$i$a$-apply-NationalDexView$DexAdapter$getView$2$2":I
    const/4 v12, 0x4

    invoke-static {v7, v12}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;->access$dp(Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;I)I

    move-result v13

    invoke-static {v7, v12}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;->access$dp(Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;I)I

    move-result v12

    const/4 v14, 0x0

    invoke-virtual {v6, v14, v13, v12, v14}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .end local v6    # "$this$getView_u24lambda_u243_u24lambda_u242":Landroid/widget/LinearLayout$LayoutParams;
    .end local v9    # "$i$a$-apply-NationalDexView$DexAdapter$getView$2$2":I
    sget-object v6, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    check-cast v1, Landroid/view/ViewGroup$LayoutParams;

    .line 365
    invoke-virtual {v3, v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 370
    nop

    .line 485
    .end local v11    # "type":I
    .end local v16    # "$i$a$-forEach-NationalDexView$DexAdapter$getView$2":I
    .end local v20    # "name":Ljava/lang/String;
    move-object/from16 v1, p2

    move-object/from16 v5, v17

    move-object/from16 v6, v19

    move-object/from16 v12, v21

    move/from16 v13, v22

    move-object/from16 v14, v23

    const/4 v9, 0x1

    const/4 v11, 0x2

    .end local v15    # "element$iv":Ljava/lang/Object;
    goto/16 :goto_4

    .line 486
    .end local v17    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v19    # "row":Landroid/widget/LinearLayout;
    .end local v21    # "labels":Landroid/widget/LinearLayout;
    .end local v22    # "$i$f$forEach":I
    .restart local v5    # "$this$forEach$iv":Ljava/lang/Iterable;
    .local v6, "row":Landroid/widget/LinearLayout;
    .restart local v12    # "labels":Landroid/widget/LinearLayout;
    .restart local v13    # "$i$f$forEach":I
    :cond_6
    move-object/from16 v17, v5

    move-object/from16 v19, v6

    move-object/from16 v21, v12

    move/from16 v22, v13

    const/4 v12, 0x4

    .line 371
    .end local v5    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v6    # "row":Landroid/widget/LinearLayout;
    .end local v12    # "labels":Landroid/widget/LinearLayout;
    .end local v13    # "$i$f$forEach":I
    .restart local v19    # "row":Landroid/widget/LinearLayout;
    .restart local v21    # "labels":Landroid/widget/LinearLayout;
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$DexAdapter;->this$0:Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;->access$getCatalog$p(Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;)Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog;

    move-result-object v1

    const/4 v5, 0x0

    const/4 v6, 0x2

    const/4 v7, 0x0

    invoke-static {v1, v4, v7, v6, v5}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog;->sprite$default(Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog;Lcom/chimeragaming/pixelnavigator/dex/NationalDexEntry;ZILjava/lang/Object;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 372
    .local v1, "portrait":Landroid/graphics/Bitmap;
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$DexAdapter;->this$0:Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;

    invoke-static {v5, v10, v1}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;->access$setPixelBitmap(Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V

    .line 376
    if-nez v1, :cond_7

    move v5, v12

    goto :goto_5

    :cond_7
    move v5, v7

    :goto_5
    invoke-virtual {v10, v5}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 377
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$DexAdapter;->this$0:Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;

    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;->access$getCaught$p(Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;)Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;

    move-result-object v5

    invoke-virtual {v5, v4}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;->contains(Lcom/chimeragaming/pixelnavigator/dex/NationalDexEntry;)Z

    move-result v5

    invoke-virtual {v8, v5}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$CaughtBadgeView;->setCaught(Z)V

    .line 378
    new-instance v5, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$DexAdapter$$ExternalSyntheticLambda0;

    invoke-direct {v5, v0, v4}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$DexAdapter$$ExternalSyntheticLambda0;-><init>(Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$DexAdapter;Lcom/chimeragaming/pixelnavigator/dex/NationalDexEntry;)V

    invoke-virtual {v2, v5}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 379
    move-object v5, v2

    check-cast v5, Landroid/view/View;

    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/ui/PokemonDexLayout;->card(Landroid/view/View;)V

    return-object v5
.end method

.method public final replace(Ljava/util/List;)V
    .locals 1
    .param p1, "next"    # Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/dex/NationalDexEntry;",
            ">;)V"
        }
    .end annotation

    const-string v0, "next"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 346
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$DexAdapter;->values:Ljava/util/List;

    .line 347
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$DexAdapter;->notifyDataSetChanged()V

    .line 348
    return-void
.end method
