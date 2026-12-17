.class public final Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;
.super Landroid/widget/FrameLayout;
.source "PokemonGamePages.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$NativeAction;
    }
.end annotation


# instance fields
.field private final achievementsHit:Landroid/view/View;

.field private volatile actionPending:Z

.field private final body:Landroid/widget/LinearLayout;

.field private final castlevania:Z

.field private cloverActions:Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;

.field private final cloverMenu:Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;

.field private final column:Landroid/widget/LinearLayout;

.field private final controllerInput:Lcom/chimeragaming/pixelnavigator/ui/HudContentInput;

.field private controllerRow:I

.field private crownActions:Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;

.field private final crownMenu:Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;

.field private final crownPartyMenu:Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;

.field private final crystalMenu:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;

.field private final game:Ljava/lang/String;

.field private final gameProfile:Ljava/lang/Object;

.field private final hud:Landroid/view/ViewGroup;

.field private final labels:[Ljava/lang/String;

.field private volatile menuRequest:I

.field private volatile mode:Ljava/lang/String;

.field private monomythActions:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;

.field private final monomythAssetsMissing:Z

.field private final monomythMenu:Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;

.field private final nav:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation
.end field

.field private odysseyActions:Lcom/chimeragaming/pixelnavigator/ui/OdysseyRamActions;

.field private final odysseyMenu:Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;

.field private final paint:Landroid/graphics/Paint;

.field private volatile pocket:I

.field private final pocketScroll:Landroid/widget/HorizontalScrollView;

.field private final pockets:Landroid/widget/LinearLayout;

.field private final pokemon:Z

.field private pressed:I

.field private ramActions:Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;

.field private final reader:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;

.field private rendered:Ljava/lang/String;

.field private final scroll:Landroid/widget/ScrollView;

.field private volatile selected:I

.field private final status:Landroid/widget/TextView;

.field private final tabs:[Ljava/lang/Object;

.field private final title:Landroid/widget/TextView;

.field private treActions:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;

.field private treFrameClient:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

.field private final treFramePoll:Ljava/lang/Runnable;

.field private treFrameRequestAt:J

.field private treFrameStream:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream;

.field private treFrameWorker:Ljava/util/concurrent/ExecutorService;

.field private treGameInput:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;

.field private treInputFrameClient:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

.field private final treInputPending:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private treInputWorker:Ljava/util/concurrent/ExecutorService;

.field private treLauncher:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;

.field private final treMenu:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;

.field private unboundActions:Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;

.field private final unboundMenu:Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;

.field private volatile validatedNativeMenuAt:J

.field private volatile validatedNativeMenuReady:Z

.field private worker:Ljava/util/concurrent/ScheduledExecutorService;


# direct methods
.method public static synthetic $r8$lambda$HVTm1SAtF0R7EpiLwNxnNaZjplg(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;)V
    .locals 0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->refresh()V

    return-void
.end method

.method public static synthetic $r8$lambda$dSnR6OLQ1In0RfZHZ-mfWNioKFA(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;)V
    .locals 0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->closeTreMenu()V

    return-void
.end method

.method public static synthetic $r8$lambda$y-W1mwmvQcES3tInkyxYFxujvKs(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;)V
    .locals 0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->pollTreFrame()V

    return-void
.end method

.method private constructor <init>(Landroid/view/ViewGroup;)V
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 99
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    invoke-virtual/range {p1 .. p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {v1, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 41
    new-instance v0, Landroid/graphics/Paint;

    const/4 v3, 0x1

    invoke-direct {v0, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->paint:Landroid/graphics/Paint;

    .line 42
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->nav:Ljava/util/List;

    .line 76
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treInputPending:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 77
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda56;

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda56;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treFramePoll:Ljava/lang/Runnable;

    .line 83
    const-string v0, "Bag"

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->mode:Ljava/lang/String;

    .line 84
    const/4 v4, -0x1

    iput v4, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->selected:I

    .line 85
    const-string v5, ""

    iput-object v5, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->rendered:Ljava/lang/String;

    .line 86
    iput v4, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->pressed:I

    .line 88
    new-instance v5, Lcom/chimeragaming/pixelnavigator/ui/HudContentInput;

    invoke-direct {v5}, Lcom/chimeragaming/pixelnavigator/ui/HudContentInput;-><init>()V

    iput-object v5, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->controllerInput:Lcom/chimeragaming/pixelnavigator/ui/HudContentInput;

    .line 99
    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->hud:Landroid/view/ViewGroup;

    const-string v5, "game"

    invoke-static {v2, v5}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->gameProfile:Ljava/lang/Object;

    const-string v6, "getId"

    invoke-static {v5, v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    iput-object v6, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->game:Ljava/lang/String;

    const-string v6, "getCategoryId"

    invoke-static {v5, v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    const-string v7, "pokemon"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    iput-boolean v6, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->pokemon:Z

    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->game:Ljava/lang/String;

    const-string v7, "castlevania_"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    iput-boolean v6, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->castlevania:Z

    .line 100
    const-string v6, "com.chimeragaming.pixelnavigator.ui.CompanionHudView$Tab"

    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    const-string v7, "QUESTS"

    invoke-virtual {v6, v7}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v7

    const/4 v8, 0x0

    invoke-virtual {v7, v8}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    const-string v9, "MAP"

    invoke-virtual {v6, v9}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    const-string v10, "SETTINGS"

    invoke-virtual {v6, v10}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v10

    invoke-virtual {v10, v8}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    const-string v11, "DEX"

    invoke-virtual {v6, v11}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v6

    invoke-virtual {v6, v8}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    .line 101
    iget-boolean v11, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->pokemon:Z

    const/4 v13, 0x6

    const-string v14, "Achievements"

    const-string v15, "Settings"

    const-string v16, "Map"

    const/4 v8, 0x3

    const/4 v12, 0x2

    const/4 v4, 0x0

    if-eqz v11, :cond_0

    new-array v11, v13, [Ljava/lang/String;

    aput-object v0, v11, v4

    const-string v17, "Party"

    aput-object v17, v11, v3

    aput-object v16, v11, v12

    const-string v16, "Dex"

    aput-object v16, v11, v8

    const/4 v13, 0x4

    aput-object v15, v11, v13

    const/4 v15, 0x5

    aput-object v14, v11, v15

    goto :goto_0

    :cond_0
    const/4 v13, 0x4

    iget-boolean v11, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->castlevania:Z

    if-eqz v11, :cond_1

    new-array v11, v13, [Ljava/lang/String;

    const-string v13, "Hub"

    aput-object v13, v11, v4

    aput-object v16, v11, v3

    aput-object v15, v11, v12

    aput-object v14, v11, v8

    goto :goto_0

    :cond_1
    new-array v11, v8, [Ljava/lang/String;

    aput-object v16, v11, v4

    aput-object v15, v11, v3

    aput-object v14, v11, v12

    :goto_0
    iput-object v11, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->labels:[Ljava/lang/String;

    .line 102
    iget-boolean v11, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->pokemon:Z

    if-eqz v11, :cond_2

    const/4 v11, 0x6

    new-array v11, v11, [Ljava/lang/Object;

    aput-object v7, v11, v4

    aput-object v7, v11, v3

    aput-object v9, v11, v12

    aput-object v6, v11, v8

    const/4 v6, 0x4

    aput-object v10, v11, v6

    const/4 v6, 0x5

    const/4 v13, 0x0

    aput-object v13, v11, v6

    goto :goto_1

    :cond_2
    const/4 v6, 0x4

    const/4 v13, 0x0

    iget-boolean v11, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->castlevania:Z

    if-eqz v11, :cond_3

    new-array v11, v6, [Ljava/lang/Object;

    aput-object v7, v11, v4

    aput-object v9, v11, v3

    aput-object v10, v11, v12

    aput-object v13, v11, v8

    goto :goto_1

    :cond_3
    new-array v11, v8, [Ljava/lang/Object;

    aput-object v9, v11, v4

    aput-object v10, v11, v3

    aput-object v13, v11, v12

    :goto_1
    iput-object v11, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->tabs:[Ljava/lang/Object;

    .line 103
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-static {v6, v5}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsControl;->hit(Landroid/content/Context;Ljava/lang/Object;)Landroid/view/View;

    move-result-object v5

    iput-object v5, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->achievementsHit:Landroid/view/View;

    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->achievementsHit:Landroid/view/View;

    invoke-virtual {v2, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 104
    const/4 v5, 0x7

    const/16 v6, 0x11

    invoke-static {v12, v5, v6}, Landroid/graphics/Color;->rgb(III)I

    move-result v5

    invoke-virtual {v1, v5}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->setBackgroundColor(I)V

    new-instance v5, Landroid/widget/LinearLayout;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v5, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v5, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->column:Landroid/widget/LinearLayout;

    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->column:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v5, 0x41900000    # 18.0f

    invoke-direct {v1, v5}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->dp(F)I

    move-result v5

    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->column:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v5, v5, v5, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->column:Landroid/widget/LinearLayout;

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v7, -0x1

    invoke-direct {v6, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v5, v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 105
    const/16 v5, 0x17

    invoke-direct {v1, v0, v5, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->text(Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->title:Landroid/widget/TextView;

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->column:Landroid/widget/LinearLayout;

    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->title:Landroid/widget/TextView;

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v0, "Reading game RAM..."

    const/16 v5, 0xe

    invoke-direct {v1, v0, v5, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->text(Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->status:Landroid/widget/TextView;

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->status:Landroid/widget/TextView;

    const/16 v5, 0xba

    const/16 v6, 0xc2

    const/16 v7, 0x95

    invoke-static {v7, v5, v6}, Landroid/graphics/Color;->rgb(III)I

    move-result v5

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->column:Landroid/widget/LinearLayout;

    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->status:Landroid/widget/TextView;

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 106
    new-instance v0, Landroid/widget/HorizontalScrollView;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v0, v5}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->pocketScroll:Landroid/widget/HorizontalScrollView;

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->pocketScroll:Landroid/widget/HorizontalScrollView;

    invoke-virtual {v0, v4}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v0, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->pockets:Landroid/widget/LinearLayout;

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->pockets:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->pocketScroll:Landroid/widget/HorizontalScrollView;

    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->pockets:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v5}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->column:Landroid/widget/LinearLayout;

    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->pocketScroll:Landroid/widget/HorizontalScrollView;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x42600000    # 56.0f

    invoke-direct {v1, v7}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->dp(F)I

    move-result v7

    const/4 v8, -0x1

    invoke-direct {v6, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 107
    new-instance v0, Landroid/widget/ScrollView;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v0, v5}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->scroll:Landroid/widget/ScrollView;

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v0, v3}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v0, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->body:Landroid/widget/LinearLayout;

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->scroll:Landroid/widget/ScrollView;

    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v5}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->column:Landroid/widget/LinearLayout;

    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->scroll:Landroid/widget/ScrollView;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, -0x1

    invoke-direct {v6, v8, v4, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 108
    const-string v0, "telemetrySource"

    invoke-static {v2, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    iget-boolean v5, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->pokemon:Z

    if-eqz v5, :cond_4

    new-instance v5, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->getContext()Landroid/content/Context;

    move-result-object v6

    iget-object v7, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->game:Ljava/lang/String;

    invoke-direct {v5, v6, v0, v7}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;-><init>(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)V

    goto :goto_2

    :cond_4
    move-object v5, v13

    :goto_2
    iput-object v5, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->reader:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;

    .line 109
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->game:Ljava/lang/String;

    const-string v5, "pokemon_crystal_awakening"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->getContext()Landroid/content/Context;

    move-result-object v5

    new-instance v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda65;

    invoke-direct {v6, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda65;-><init>(Landroid/view/ViewGroup;)V

    invoke-direct {v0, v5, v6}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;-><init>(Landroid/content/Context;Ljava/lang/Runnable;)V

    goto :goto_3

    :cond_5
    move-object v0, v13

    :goto_3
    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crystalMenu:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;

    .line 110
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->game:Ljava/lang/String;

    const-string v5, "pokemon_unbound"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->getContext()Landroid/content/Context;

    move-result-object v5

    new-instance v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda66;

    invoke-direct {v6, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda66;-><init>(Landroid/view/ViewGroup;)V

    invoke-direct {v0, v5, v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;-><init>(Landroid/content/Context;Ljava/lang/Runnable;)V

    goto :goto_4

    :cond_6
    move-object v0, v13

    :goto_4
    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->unboundMenu:Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;

    .line 111
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->game:Ljava/lang/String;

    const-string v5, "pokemon_clover"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->getContext()Landroid/content/Context;

    move-result-object v5

    new-instance v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda67;

    invoke-direct {v6, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda67;-><init>(Landroid/view/ViewGroup;)V

    invoke-direct {v0, v5, v6}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;-><init>(Landroid/content/Context;Ljava/lang/Runnable;)V

    goto :goto_5

    :cond_7
    move-object v0, v13

    :goto_5
    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->cloverMenu:Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;

    .line 112
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->game:Ljava/lang/String;

    const-string v5, "pokemon_odyssey"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->getContext()Landroid/content/Context;

    move-result-object v5

    new-instance v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda68;

    invoke-direct {v6, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda68;-><init>(Landroid/view/ViewGroup;)V

    invoke-direct {v0, v5, v6}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;-><init>(Landroid/content/Context;Ljava/lang/Runnable;)V

    goto :goto_6

    :cond_8
    move-object v0, v13

    :goto_6
    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->odysseyMenu:Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;

    .line 113
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crystalMenu:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;

    const/16 v5, 0x8

    if-eqz v0, :cond_9

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->column:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crystalMenu:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v7, -0x1

    invoke-direct {v6, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 114
    :cond_9
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->unboundMenu:Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;

    if-eqz v0, :cond_a

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->column:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->unboundMenu:Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v7, -0x1

    invoke-direct {v6, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 115
    :cond_a
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->cloverMenu:Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;

    if-eqz v0, :cond_b

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->column:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->cloverMenu:Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v7, -0x1

    invoke-direct {v6, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 116
    :cond_b
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->odysseyMenu:Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;

    if-eqz v0, :cond_c

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->column:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->odysseyMenu:Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v7, -0x1

    invoke-direct {v6, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 117
    :cond_c
    nop

    .line 118
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->game:Ljava/lang/String;

    const-string v6, "pokemon_monomyth"

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    :try_start_0
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->getContext()Landroid/content/Context;

    move-result-object v7

    new-instance v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda69;

    invoke-direct {v8, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda69;-><init>(Landroid/view/ViewGroup;)V

    invoke-direct {v0, v7, v8}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;-><init>(Landroid/content/Context;Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 119
    goto :goto_7

    :catch_0
    move-exception v0

    const-string v7, "MonomythMenus"

    const-string v8, "Native game assets unavailable"

    invoke-static {v7, v8, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 120
    :cond_d
    move-object v0, v13

    :goto_7
    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->monomythMenu:Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->game:Ljava/lang/String;

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->monomythMenu:Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;

    if-nez v0, :cond_e

    goto :goto_8

    :cond_e
    move v3, v4

    :goto_8
    iput-boolean v3, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->monomythAssetsMissing:Z

    .line 121
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->monomythMenu:Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;

    if-eqz v0, :cond_f

    .line 122
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->column:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->monomythMenu:Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 123
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->monomythMenu:Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;

    new-instance v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda58;

    invoke-direct {v3, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda58;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;)V

    invoke-virtual {v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->onClose(Ljava/lang/Runnable;)V

    .line 124
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->monomythMenu:Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;

    new-instance v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda70;

    invoke-direct {v3, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda70;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;Landroid/view/ViewGroup;)V

    invoke-virtual {v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->operations(Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus$Operations;)V

    .line 138
    :cond_f
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->game:Ljava/lang/String;

    const-string v3, "pokemon_crown"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->getContext()Landroid/content/Context;

    move-result-object v4

    new-instance v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda71;

    invoke-direct {v6, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda71;-><init>(Landroid/view/ViewGroup;)V

    invoke-direct {v0, v4, v6}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;-><init>(Landroid/content/Context;Ljava/lang/Runnable;)V

    goto :goto_9

    :cond_10
    move-object v0, v13

    :goto_9
    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crownMenu:Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;

    .line 139
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->game:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;-><init>(Landroid/content/Context;)V

    goto :goto_a

    :cond_11
    move-object v0, v13

    :goto_a
    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crownPartyMenu:Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;

    .line 140
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crownMenu:Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;

    if-eqz v0, :cond_12

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->column:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crownMenu:Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 141
    :cond_12
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crownPartyMenu:Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;

    if-eqz v0, :cond_13

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crownPartyMenu:Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;

    invoke-virtual {v0, v5}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->setVisibility(I)V

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crownPartyMenu:Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 142
    :cond_13
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crownMenu:Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;

    if-eqz v0, :cond_14

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crownMenu:Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;

    new-instance v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda72;

    invoke-direct {v3, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda72;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;)V

    invoke-virtual {v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->operations(Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus$Operations;)V

    .line 148
    :cond_14
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->game:Ljava/lang/String;

    const-string v3, "pokemon_team_rocket_edition_dragonsden"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    new-instance v8, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda57;

    invoke-direct {v3, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda57;-><init>(Landroid/view/ViewGroup;)V

    invoke-direct {v8, v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;-><init>(Landroid/content/Context;Ljava/lang/Runnable;)V

    goto :goto_b

    :cond_15
    move-object v8, v13

    :goto_b
    iput-object v8, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treMenu:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;

    .line 149
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treMenu:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;

    if-eqz v0, :cond_16

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->column:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treMenu:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 150
    :cond_16
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treMenu:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;

    if-eqz v0, :cond_17

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treMenu:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda58;

    invoke-direct {v2, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda58;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;)V

    invoke-virtual {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->onClose(Ljava/lang/Runnable;)V

    .line 151
    :cond_17
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treMenu:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;

    if-eqz v0, :cond_18

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treMenu:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda59;

    invoke-direct {v2, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda59;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;)V

    invoke-virtual {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->operations(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus$Operations;)V

    .line 166
    :cond_18
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crownPartyMenu:Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;

    if-eqz v0, :cond_19

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crownPartyMenu:Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda60;

    invoke-direct {v2, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda60;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;)V

    invoke-virtual {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->actions(Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty$Actions;)V

    .line 172
    :cond_19
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crystalMenu:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;

    if-eqz v0, :cond_1a

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crystalMenu:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda61;

    invoke-direct {v2, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda61;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;)V

    invoke-virtual {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->operations(Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus$Operations;)V

    .line 178
    :cond_1a
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->unboundMenu:Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;

    if-eqz v0, :cond_1b

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->unboundMenu:Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda62;

    invoke-direct {v2, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda62;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;)V

    invoke-virtual {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->operations(Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus$Operations;)V

    .line 185
    :cond_1b
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->cloverMenu:Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;

    if-eqz v0, :cond_1c

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->cloverMenu:Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda63;

    invoke-direct {v2, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda63;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;)V

    invoke-virtual {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->operations(Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus$Operations;)V

    .line 191
    :cond_1c
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->odysseyMenu:Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;

    if-eqz v0, :cond_1d

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->odysseyMenu:Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda64;

    invoke-direct {v2, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda64;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;)V

    invoke-virtual {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->operations(Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus$Operations;)V

    .line 196
    :cond_1d
    return-void
.end method

.method private art(Landroid/graphics/RectF;)Landroid/graphics/RectF;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 469
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->hud:Landroid/view/ViewGroup;

    const-string v1, "artScale"

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->hud:Landroid/view/ViewGroup;

    const-string v2, "artLeft"

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->hud:Landroid/view/ViewGroup;

    const-string v3, "artTop"

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    new-instance v3, Landroid/graphics/RectF;

    iget v4, p1, Landroid/graphics/RectF;->left:F

    mul-float/2addr v4, v0

    add-float/2addr v4, v1

    iget v5, p1, Landroid/graphics/RectF;->top:F

    mul-float/2addr v5, v0

    add-float/2addr v5, v2

    iget v6, p1, Landroid/graphics/RectF;->right:F

    mul-float/2addr v6, v0

    add-float/2addr v1, v6

    iget p1, p1, Landroid/graphics/RectF;->bottom:F

    mul-float/2addr p1, v0

    add-float/2addr v2, p1

    invoke-direct {v3, v4, v5, v1, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object v3
.end method

.method static call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 440
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {v0, p1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    new-array v0, v1, [Ljava/lang/Object;

    invoke-virtual {p1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private closeTreMenu()V
    .locals 4

    .line 199
    :try_start_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->hud:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "showTab"

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->tabs:[Ljava/lang/Object;

    const/4 v3, 0x2

    aget-object v2, v2, v3

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 200
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->hud:Landroid/view/ViewGroup;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->tabs:[Ljava/lang/Object;

    aget-object v2, v2, v3

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->hud:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->invalidate()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 201
    :catch_0
    move-exception v0

    :goto_0
    nop

    .line 202
    return-void
.end method

.method private closeTreOwned()V
    .locals 2

    .line 204
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treInputWorker:Ljava/util/concurrent/ExecutorService;

    .line 205
    if-nez v0, :cond_0

    return-void

    .line 206
    :cond_0
    :try_start_0
    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda26;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda26;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 209
    :catch_0
    move-exception v0

    :goto_0
    nop

    .line 210
    return-void
.end method

.method private dp(F)I
    .locals 1

    .line 441
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private drawNav(Landroid/graphics/Canvas;)V
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 485
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->nav:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->layoutNavigation()V

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->hud:Landroid/view/ViewGroup;

    const-string v1, "layout"

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "getNav"

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/RectF;

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->art(Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object v3

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/graphics/RectF;

    invoke-direct {p0, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->art(Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/graphics/RectF;->union(Landroid/graphics/RectF;)V

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->nav:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/graphics/RectF;

    invoke-virtual {v3, v4}, Landroid/graphics/RectF;->union(Landroid/graphics/RectF;)V

    goto :goto_1

    :cond_2
    const/high16 v1, 0x40a00000    # 5.0f

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->dp(F)I

    move-result v4

    neg-int v4, v4

    int-to-float v4, v4

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->dp(F)I

    move-result v1

    neg-int v1, v1

    int-to-float v1, v1

    invoke-virtual {v3, v4, v1}, Landroid/graphics/RectF;->inset(FF)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->paint:Landroid/graphics/Paint;

    const/4 v4, 0x7

    const/16 v5, 0x11

    const/4 v6, 0x2

    invoke-static {v6, v4, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 486
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->hud:Landroid/view/ViewGroup;

    const-string v3, "activeTab"

    invoke-static {v1, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    const-string v3, "getWide"

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->hud:Landroid/view/ViewGroup;

    const-string v4, "artScale"

    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Float;

    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v3

    .line 487
    move v4, v2

    :goto_2
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->nav:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_a

    .line 488
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->nav:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/graphics/RectF;

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->tabs:[Ljava/lang/Object;

    aget-object v6, v6, v4

    if-ne v1, v6, :cond_4

    iget-boolean v6, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->pokemon:Z

    const/4 v7, 0x1

    if-eqz v6, :cond_3

    if-gt v4, v7, :cond_3

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->labels:[Ljava/lang/String;

    aget-object v6, v6, v4

    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->mode:Ljava/lang/String;

    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    :cond_3
    goto :goto_3

    :cond_4
    move v7, v2

    .line 489
    :goto_3
    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->paint:Landroid/graphics/Paint;

    const/16 v8, 0x15

    if-eqz v7, :cond_5

    const/16 v9, 0x55

    const/16 v10, 0x9

    invoke-static {v9, v8, v10}, Landroid/graphics/Color;->rgb(III)I

    move-result v9

    goto :goto_4

    :cond_5
    const/16 v9, 0xd

    const/16 v10, 0xf

    invoke-static {v9, v10, v10}, Landroid/graphics/Color;->rgb(III)I

    move-result v9

    :goto_4
    invoke-virtual {v6, v9}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v6, 0x41000000    # 8.0f

    mul-float/2addr v6, v3

    iget-object v9, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v5, v6, v6, v9}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-object v9, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->paint:Landroid/graphics/Paint;

    sget-object v10, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v9, v10}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v9, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->paint:Landroid/graphics/Paint;

    const/high16 v10, 0x3f800000    # 1.0f

    const/high16 v11, 0x40000000    # 2.0f

    mul-float v12, v3, v11

    invoke-static {v10, v12}, Ljava/lang/Math;->max(FF)F

    move-result v10

    invoke-virtual {v9, v10}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v9, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->paint:Landroid/graphics/Paint;

    if-eqz v7, :cond_6

    const/16 v7, 0x44

    const/16 v10, 0x19

    const/16 v12, 0xe7

    goto :goto_5

    :cond_6
    const/16 v7, 0x38

    const/16 v10, 0x24

    const/16 v12, 0x61

    :goto_5
    invoke-static {v12, v7, v10}, Landroid/graphics/Color;->rgb(III)I

    move-result v7

    invoke-virtual {v9, v7}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v5, v6, v6, v7}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->paint:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 490
    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->labels:[Ljava/lang/String;

    aget-object v6, v6, v4

    const-string v7, "Achievements"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    const/16 v7, 0x18

    if-eqz v6, :cond_8

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->getContext()Landroid/content/Context;

    move-result-object v6

    iget-object v9, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->gameProfile:Ljava/lang/Object;

    if-eqz v0, :cond_7

    move v8, v7

    :cond_7
    int-to-float v7, v8

    mul-float/2addr v7, v3

    invoke-static {p1, v6, v9, v5, v7}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsControl;->draw(Landroid/graphics/Canvas;Landroid/content/Context;Ljava/lang/Object;Landroid/graphics/RectF;F)V

    goto :goto_6

    .line 491
    :cond_8
    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->paint:Landroid/graphics/Paint;

    sget-object v9, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v6, v9}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->paint:Landroid/graphics/Paint;

    if-eqz v0, :cond_9

    move v8, v7

    :cond_9
    int-to-float v7, v8

    mul-float/2addr v7, v3

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->paint:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->paint:Landroid/graphics/Paint;

    const/16 v7, 0xdc

    const/16 v8, 0xbf

    const/16 v9, 0xe3

    invoke-static {v9, v7, v8}, Landroid/graphics/Color;->rgb(III)I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {v5}, Landroid/graphics/RectF;->centerY()F

    move-result v6

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7}, Landroid/graphics/Paint;->ascent()F

    move-result v7

    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->paint:Landroid/graphics/Paint;

    invoke-virtual {v8}, Landroid/graphics/Paint;->descent()F

    move-result v8

    add-float/2addr v7, v8

    div-float/2addr v7, v11

    sub-float/2addr v6, v7

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->labels:[Ljava/lang/String;

    aget-object v7, v7, v4

    invoke-virtual {v5}, Landroid/graphics/RectF;->centerX()F

    move-result v5

    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v7, v5, v6, v8}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 487
    :goto_6
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_2

    .line 492
    :cond_a
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->paint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 493
    return-void
.end method

.method public static drawNavigation(Landroid/graphics/Canvas;Landroid/view/View;)V
    .locals 1

    .line 483
    :try_start_0
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->page(Landroid/view/View;)Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-direct {p1, p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->drawNav(Landroid/graphics/Canvas;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-void

    :catch_0
    move-exception p0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Game navigation drawing unavailable"

    invoke-direct {p1, v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1
.end method

.method static field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 439
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static geometry(Landroid/view/View;)V
    .locals 2

    .line 468
    :try_start_0
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->page(Landroid/view/View;)Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->layoutNavigation()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-void

    :catch_0
    move-exception p0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Game navigation geometry unavailable"

    invoke-direct {v0, v1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method private handle(Landroid/view/MotionEvent;)Z
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 519
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, -0x1

    const/4 v3, 0x1

    if-nez v0, :cond_5

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->pressed:I

    move v0, v1

    :goto_0
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->nav:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->nav:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v5

    invoke-virtual {v2, v4, v5}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v2

    if-eqz v2, :cond_0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->pressed:I

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 520
    :cond_1
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->pressed:I

    if-gez v0, :cond_3

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->pokemon:Z

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->hud:Landroid/view/ViewGroup;

    const-string v2, "layout"

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v2, "getParty"

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/RectF;

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->art(Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object v0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->hud:Landroid/view/ViewGroup;

    const-string v4, "artScale"

    invoke-static {v2, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    const/high16 v4, 0x40800000    # 4.0f

    mul-float/2addr v2, v4

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v4

    const/high16 v5, 0x40e00000    # 7.0f

    mul-float/2addr v5, v2

    sub-float/2addr v4, v5

    const/high16 v5, 0x40c00000    # 6.0f

    div-float/2addr v4, v5

    .line 521
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v5

    iget v6, v0, Landroid/graphics/RectF;->top:F

    cmpl-float v5, v5, v6

    if-ltz v5, :cond_3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v5

    iget v6, v0, Landroid/graphics/RectF;->bottom:F

    cmpg-float v5, v5, v6

    if-gtz v5, :cond_3

    move v5, v1

    :goto_1
    const/4 v6, 0x6

    if-ge v5, v6, :cond_3

    iget v6, v0, Landroid/graphics/RectF;->left:F

    add-float/2addr v6, v2

    int-to-float v7, v5

    add-float v8, v4, v2

    mul-float/2addr v7, v8

    add-float/2addr v6, v7

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v7

    cmpl-float v7, v7, v6

    if-ltz v7, :cond_2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v7

    add-float/2addr v6, v4

    cmpg-float v6, v7, v6

    if-gtz v6, :cond_2

    add-int/lit8 v6, v5, 0x64

    iput v6, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->pressed:I

    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 522
    :cond_3
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->pressed:I

    if-ltz p1, :cond_4

    move v1, v3

    :cond_4
    return v1

    .line 524
    :cond_5
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->pressed:I

    if-gez v0, :cond_6

    return v1

    .line 525
    :cond_6
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-ne v0, v3, :cond_f

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->pressed:I

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->pressed:I

    const/16 v1, 0x64

    if-lt v0, v1, :cond_7

    const-string p1, "Party"

    sub-int/2addr v0, v1

    invoke-virtual {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->show(Ljava/lang/String;I)V

    goto/16 :goto_2

    :cond_7
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->nav:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-virtual {v1, v4, p1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-eqz p1, :cond_e

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->labels:[Ljava/lang/String;

    aget-object p1, p1, v0

    const-string v1, "Achievements"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_9

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->achievementsHit:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->isEnabled()Z

    move-result p1

    if-eqz p1, :cond_8

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->achievementsHit:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->performClick()Z

    :cond_8
    return v3

    :cond_9
    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->pokemon:Z

    if-eqz p1, :cond_a

    const/4 p1, 0x2

    if-ge v0, p1, :cond_a

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->labels:[Ljava/lang/String;

    aget-object p1, p1, v0

    invoke-virtual {p0, p1, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->show(Ljava/lang/String;I)V

    goto/16 :goto_2

    :cond_a
    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->castlevania:Z

    if-eqz p1, :cond_b

    if-nez v0, :cond_b

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->hud:Landroid/view/ViewGroup;

    const-string v0, "hubHit"

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->performClick()Z

    goto :goto_2

    :cond_b
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->labels:[Ljava/lang/String;

    aget-object p1, p1, v0

    const-string v1, "Map"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_d

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->hud:Landroid/view/ViewGroup;

    const-string v1, "mapPage"

    invoke-static {p1, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser;->returnToLive(Landroid/view/View;)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->hud:Landroid/view/ViewGroup;

    invoke-static {p1, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser;->returnToLive(Landroid/view/View;)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->game:Ljava/lang/String;

    const-string v2, "pokemon_clover"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_c

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->hud:Landroid/view/ViewGroup;

    invoke-static {p1, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/CloverMapBrowser;->returnToLive(Landroid/view/View;)V

    :cond_c
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->game:Ljava/lang/String;

    const-string v1, "pokemon_crystal_awakening"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_d

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->hud:Landroid/view/ViewGroup;

    const-string v1, "telemetrySource"

    invoke-static {p1, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView;->returnToLive()V

    :cond_d
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->hud:Landroid/view/ViewGroup;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->tabs:[Ljava/lang/Object;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "showTab"

    invoke-virtual {p1, v2, v1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->hud:Landroid/view/ViewGroup;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->tabs:[Ljava/lang/Object;

    aget-object v0, v2, v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v1, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    :cond_e
    :goto_2
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->hud:Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->performClick()Z

    goto :goto_3

    .line 526
    :cond_f
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x3

    if-ne p1, v0, :cond_10

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->pressed:I

    :cond_10
    :goto_3
    return v3
.end method

.method private highlightParty()V
    .locals 6

    .line 517
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->controllerRow:I

    if-ne v1, v3, :cond_0

    const/16 v3, 0x3a

    const/16 v4, 0x46

    const/16 v5, 0x1f

    invoke-static {v5, v3, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    goto :goto_1

    :cond_0
    move v3, v0

    :goto_1
    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundColor(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->controllerRow:I

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_2

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->scroll:Landroid/widget/ScrollView;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->body:Landroid/widget/LinearLayout;

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->controllerRow:I

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getTop()I

    move-result v2

    invoke-virtual {v1, v0, v2}, Landroid/widget/ScrollView;->smoothScrollTo(II)V

    :cond_2
    return-void
.end method

.method public static install(Landroid/view/View;)V
    .locals 9

    .line 91
    const-string v0, "questPage"

    :try_start_0
    move-object v1, p0

    check-cast v1, Landroid/view/ViewGroup;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;

    invoke-direct {v2, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;-><init>(Landroid/view/ViewGroup;)V

    .line 92
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "gamePages"

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {v3, p0, v2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 93
    const-string v3, "questsHit"

    const-string v5, "mapHit"

    const-string v6, "settingsHit"

    const-string v7, "dexHit"

    const-string v8, "hubHit"

    filled-new-array {v3, v5, v6, v7, v8}, [Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x0

    move v6, v5

    :goto_0
    const/4 v7, 0x5

    if-ge v6, v7, :cond_0

    aget-object v7, v3, v6

    invoke-static {p0, v7}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/view/View;

    invoke-virtual {v7, v5}, Landroid/view/View;->setFocusable(Z)V

    invoke-virtual {v7, v5}, Landroid/view/View;->setFocusableInTouchMode(Z)V

    invoke-virtual {v7}, Landroid/view/View;->clearFocus()V

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 94
    :cond_0
    invoke-virtual {v1, v4}, Landroid/view/ViewGroup;->setFocusable(Z)V

    invoke-virtual {v1, v4}, Landroid/view/ViewGroup;->setFocusableInTouchMode(Z)V

    invoke-virtual {v1, v5}, Landroid/view/ViewGroup;->setDefaultFocusHighlightEnabled(Z)V

    .line 95
    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    check-cast v3, Landroid/view/ViewGroup;

    invoke-virtual {v3, v1}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v5

    invoke-virtual {v3, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 96
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance p0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v0, -0x1

    invoke-direct {p0, v0, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v2, v5, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    const/16 p0, 0x8

    invoke-virtual {v2, p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->setVisibility(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 97
    return-void

    :catch_0
    move-exception p0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Shared game navigation unavailable"

    invoke-direct {v0, v1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method public static key(Landroid/view/View;Landroid/view/KeyEvent;)Z
    .locals 3

    .line 495
    const/4 v0, 0x1

    const/4 v1, 0x0

    :try_start_0
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->page(Landroid/view/View;)Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;

    move-result-object p0

    if-eqz p0, :cond_0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->controllerInput:Lcom/chimeragaming/pixelnavigator/ui/HudContentInput;

    invoke-virtual {v2, p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/HudContentInput;->key(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;Landroid/view/KeyEvent;)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    return v0

    :catch_0
    move-exception p0

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/HudContentInput;->button(I)I

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_1

    :cond_1
    move v0, v1

    :goto_1
    return v0
.end method

.method static synthetic lambda$new$0(Landroid/view/ViewGroup;)V
    .locals 0

    .line 109
    invoke-virtual {p0}, Landroid/view/ViewGroup;->invalidate()V

    return-void
.end method

.method static synthetic lambda$new$1(Landroid/view/ViewGroup;)V
    .locals 0

    .line 110
    invoke-virtual {p0}, Landroid/view/ViewGroup;->invalidate()V

    return-void
.end method

.method static synthetic lambda$new$12(Landroid/view/ViewGroup;)V
    .locals 0

    .line 148
    invoke-virtual {p0}, Landroid/view/ViewGroup;->invalidate()V

    return-void
.end method

.method static synthetic lambda$new$2(Landroid/view/ViewGroup;)V
    .locals 0

    .line 111
    invoke-virtual {p0}, Landroid/view/ViewGroup;->invalidate()V

    return-void
.end method

.method static synthetic lambda$new$3(Landroid/view/ViewGroup;)V
    .locals 0

    .line 112
    invoke-virtual {p0}, Landroid/view/ViewGroup;->invalidate()V

    return-void
.end method

.method static synthetic lambda$new$4(Landroid/view/ViewGroup;)V
    .locals 0

    .line 118
    invoke-virtual {p0}, Landroid/view/ViewGroup;->invalidate()V

    return-void
.end method

.method static synthetic lambda$new$8(Landroid/view/ViewGroup;)V
    .locals 0

    .line 138
    invoke-virtual {p0}, Landroid/view/ViewGroup;->invalidate()V

    return-void
.end method

.method static synthetic lambda$onDetachedFromWindow$46(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V
    .locals 4

    .line 591
    if-eqz p0, :cond_0

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "close"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    :cond_0
    :goto_0
    return-void
.end method

.method private layoutNavigation()V
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 471
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->hud:Landroid/view/ViewGroup;

    const-string v1, "layout"

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "getWide"

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    const-string v2, "getNav"

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    new-instance v2, Landroid/graphics/RectF;

    const/4 v3, 0x0

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/graphics/RectF;

    invoke-direct {v2, v4}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/graphics/RectF;

    invoke-virtual {v2, v4}, Landroid/graphics/RectF;->union(Landroid/graphics/RectF;)V

    goto :goto_0

    .line 472
    :cond_0
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->pokemon:Z

    const/high16 v4, 0x41200000    # 10.0f

    if-eqz v0, :cond_1

    if-eqz v1, :cond_1

    const/high16 v0, 0x41700000    # 15.0f

    iput v0, v2, Landroid/graphics/RectF;->top:F

    const/high16 v0, 0x444a0000    # 808.0f

    iput v0, v2, Landroid/graphics/RectF;->bottom:F

    goto :goto_1

    :cond_1
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->pokemon:Z

    if-eqz v0, :cond_2

    const v0, 0x44a6a000    # 1333.0f

    const/high16 v5, 0x42940000    # 74.0f

    const/high16 v6, 0x41100000    # 9.0f

    invoke-virtual {v2, v6, v4, v0, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 473
    :cond_2
    :goto_1
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->castlevania:Z

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->hud:Landroid/view/ViewGroup;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/CastlevaniaHud;->navigationBounds(Landroid/view/View;)Ljava/util/List;

    move-result-object v0

    new-instance v2, Landroid/graphics/RectF;

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/graphics/RectF;

    invoke-direct {v2, v5}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/graphics/RectF;

    invoke-virtual {v2, v5}, Landroid/graphics/RectF;->union(Landroid/graphics/RectF;)V

    goto :goto_2

    .line 474
    :cond_3
    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->art(Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object v0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->hud:Landroid/view/ViewGroup;

    const-string v5, "artScale"

    invoke-static {v2, v5}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    mul-float/2addr v2, v4

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->nav:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->clear()V

    .line 475
    move v4, v3

    :goto_3
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->labels:[Ljava/lang/String;

    array-length v5, v5

    if-ge v4, v5, :cond_5

    if-eqz v1, :cond_4

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v5

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->labels:[Ljava/lang/String;

    array-length v6, v6

    add-int/lit8 v6, v6, -0x1

    int-to-float v6, v6

    mul-float/2addr v6, v2

    sub-float/2addr v5, v6

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->labels:[Ljava/lang/String;

    array-length v6, v6

    int-to-float v6, v6

    div-float/2addr v5, v6

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->nav:Ljava/util/List;

    new-instance v7, Landroid/graphics/RectF;

    iget v8, v0, Landroid/graphics/RectF;->left:F

    iget v9, v0, Landroid/graphics/RectF;->top:F

    int-to-float v10, v4

    add-float v11, v5, v2

    mul-float/2addr v10, v11

    add-float/2addr v9, v10

    iget v11, v0, Landroid/graphics/RectF;->right:F

    iget v12, v0, Landroid/graphics/RectF;->top:F

    add-float/2addr v12, v10

    add-float/2addr v12, v5

    invoke-direct {v7, v8, v9, v11, v12}, Landroid/graphics/RectF;-><init>(FFFF)V

    goto :goto_4

    :cond_4
    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v5

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->labels:[Ljava/lang/String;

    array-length v6, v6

    add-int/lit8 v6, v6, -0x1

    int-to-float v6, v6

    mul-float/2addr v6, v2

    sub-float/2addr v5, v6

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->labels:[Ljava/lang/String;

    array-length v6, v6

    int-to-float v6, v6

    div-float/2addr v5, v6

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->nav:Ljava/util/List;

    new-instance v7, Landroid/graphics/RectF;

    iget v8, v0, Landroid/graphics/RectF;->left:F

    int-to-float v9, v4

    add-float v10, v5, v2

    mul-float/2addr v9, v10

    add-float/2addr v8, v9

    iget v10, v0, Landroid/graphics/RectF;->top:F

    iget v11, v0, Landroid/graphics/RectF;->left:F

    add-float/2addr v11, v9

    add-float/2addr v11, v5

    iget v5, v0, Landroid/graphics/RectF;->bottom:F

    invoke-direct {v7, v8, v10, v11, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    :goto_4
    invoke-interface {v6, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    .line 476
    :cond_5
    const-string v0, "questsRect"

    const-string v1, "mapRect"

    const-string v2, "settingsRect"

    const-string v4, "dexRect"

    filled-new-array {v0, v1, v2, v4}, [Ljava/lang/String;

    move-result-object v5

    move v6, v3

    :goto_5
    const/4 v7, 0x4

    if-ge v6, v7, :cond_6

    aget-object v7, v5, v6

    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->hud:Landroid/view/ViewGroup;

    invoke-static {v8, v7}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/graphics/Rect;

    invoke-virtual {v7}, Landroid/graphics/Rect;->setEmpty()V

    add-int/lit8 v6, v6, 0x1

    goto :goto_5

    .line 477
    :cond_6
    move v5, v3

    :goto_6
    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->labels:[Ljava/lang/String;

    array-length v6, v6

    if-ge v5, v6, :cond_d

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->labels:[Ljava/lang/String;

    aget-object v6, v6, v5

    const-string v7, "Bag"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_b

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->labels:[Ljava/lang/String;

    aget-object v6, v6, v5

    const-string v7, "Hub"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_7

    goto :goto_7

    :cond_7
    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->labels:[Ljava/lang/String;

    aget-object v6, v6, v5

    const-string v7, "Map"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_8

    move-object v6, v1

    goto :goto_8

    :cond_8
    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->labels:[Ljava/lang/String;

    aget-object v6, v6, v5

    const-string v7, "Dex"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_9

    move-object v6, v4

    goto :goto_8

    :cond_9
    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->labels:[Ljava/lang/String;

    aget-object v6, v6, v5

    const-string v7, "Settings"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_a

    move-object v6, v2

    goto :goto_8

    :cond_a
    const/4 v6, 0x0

    goto :goto_8

    :cond_b
    :goto_7
    move-object v6, v0

    :goto_8
    if-eqz v6, :cond_c

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->nav:Ljava/util/List;

    invoke-interface {v7, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/graphics/RectF;

    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->hud:Landroid/view/ViewGroup;

    invoke-static {v8, v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/graphics/Rect;

    invoke-virtual {v7, v6}, Landroid/graphics/RectF;->roundOut(Landroid/graphics/Rect;)V

    :cond_c
    add-int/lit8 v5, v5, 0x1

    goto :goto_6

    .line 478
    :cond_d
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->hud:Landroid/view/ViewGroup;

    const-string v1, "questsHit"

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    iget-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->pokemon:Z

    const/16 v2, 0x8

    if-nez v1, :cond_f

    iget-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->castlevania:Z

    if-eqz v1, :cond_e

    goto :goto_9

    :cond_e
    move v1, v2

    goto :goto_a

    :cond_f
    :goto_9
    move v1, v3

    :goto_a
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 479
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->nav:Ljava/util/List;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->nav:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->achievementsHit:Landroid/view/View;

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->hud:Landroid/view/ViewGroup;

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->isMapOnly(Landroid/view/View;)Z

    move-result v4

    if-eqz v4, :cond_10

    move v3, v2

    :cond_10
    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    .line 480
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->achievementsHit:Landroid/view/View;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v2

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    invoke-static {v2, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v4

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {v4, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v3

    invoke-virtual {v1, v2, v3}, Landroid/view/View;->measure(II)V

    .line 481
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->achievementsHit:Landroid/view/View;

    iget v2, v0, Landroid/graphics/RectF;->left:F

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    iget v3, v0, Landroid/graphics/RectF;->top:F

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    iget v4, v0, Landroid/graphics/RectF;->right:F

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {v1, v2, v3, v4, v0}, Landroid/view/View;->layout(IIII)V

    .line 482
    return-void
.end method

.method public static motion(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 2

    .line 496
    const/4 v0, 0x0

    :try_start_0
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->page(Landroid/view/View;)Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;

    move-result-object p0

    if-eqz p0, :cond_0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->controllerInput:Lcom/chimeragaming/pixelnavigator/ui/HudContentInput;

    invoke-virtual {v1, p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/HudContentInput;->motion(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;Landroid/view/MotionEvent;)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p0, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0

    :catch_0
    move-exception p0

    return v0
.end method

.method private nativeAction(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$NativeAction;)V
    .locals 3

    .line 419
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    if-eqz v0, :cond_1

    iget-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->actionPending:Z

    if-nez v1, :cond_1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->getVisibility()I

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 420
    :cond_0
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->menuRequest:I

    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->actionPending:Z

    .line 421
    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda16;

    invoke-direct {v2, p0, v1, p1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda16;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;ILcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$NativeAction;)V

    invoke-interface {v0, v2}, Ljava/util/concurrent/ScheduledExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 422
    return-void

    .line 419
    :cond_1
    :goto_0
    return-void
.end method

.method public static nativeMenuStatus(Landroid/view/View;Ljava/lang/String;)Ljava/lang/String;
    .locals 9

    .line 456
    :try_start_0
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->page(Landroid/view/View;)Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;

    move-result-object p0

    if-eqz p0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->game:Ljava/lang/String;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->mode:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->getVisibility()I

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->isShown()Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    iget-boolean v3, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->validatedNativeMenuReady:Z

    iget-wide v4, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->validatedNativeMenuAt:J

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    move-object v8, p1

    invoke-static/range {v0 .. v8}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->nativeMenuStatus(Ljava/lang/String;Ljava/lang/String;ZZJJLjava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 457
    :cond_1
    return-object p1
.end method

.method static nativeMenuStatus(Ljava/lang/String;Ljava/lang/String;ZZJJLjava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 460
    sub-long/2addr p6, p4

    .line 461
    const-string p4, "Bag"

    invoke-virtual {p4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-nez p4, :cond_0

    const-string p4, "Party"

    invoke-virtual {p4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    :cond_0
    if-eqz p2, :cond_3

    if-eqz p3, :cond_3

    const-wide/16 p1, 0x0

    cmp-long p1, p6, p1

    if-ltz p1, :cond_3

    const-wide/16 p1, 0x320

    cmp-long p1, p6, p1

    if-gtz p1, :cond_3

    .line 462
    const-string p1, "pokemon_unbound"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const-string p2, "Connected"

    if-eqz p1, :cond_1

    const-string p1, "Start Unbound in RetroArch and enable Network Commands"

    invoke-virtual {p1, p8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    return-object p2

    .line 463
    :cond_1
    const-string p1, "pokemon_odyssey"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    const-string p1, "Waiting for Odyssey gameplay\u2026"

    invoke-virtual {p1, p8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    return-object p2

    .line 464
    :cond_2
    const-string p1, "pokemon_team_rocket_edition_dragonsden"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const-wide/16 p0, 0x15e

    cmp-long p0, p6, p0

    if-gtz p0, :cond_3

    const-string p0, "Transition"

    invoke-virtual {p0, p8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const-string p0, "Live"

    return-object p0

    .line 466
    :cond_3
    return-object p8
.end method

.method private nickname(I)V
    .locals 8

    .line 424
    new-instance v0, Landroid/widget/EditText;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crownPartyMenu:Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;

    invoke-virtual {v2, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->name(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSelectAllOnFocus(Z)V

    .line 425
    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTextColor(I)V

    const v2, -0x705144

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setHintTextColor(I)V

    const-string v2, "Nickname"

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 426
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/high16 v4, 0x41a00000    # 20.0f

    invoke-direct {p0, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->dp(F)I

    move-result v5

    const/high16 v6, 0x41000000    # 8.0f

    invoke-direct {p0, v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->dp(F)I

    move-result v7

    invoke-direct {p0, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->dp(F)I

    move-result v4

    invoke-direct {p0, v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->dp(F)I

    move-result v6

    invoke-virtual {v3, v5, v7, v4, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v4, v1, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 427
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v1, v4}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 428
    const-string v2, "Back"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda76;

    invoke-direct {v2, p0, v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda76;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;Landroid/widget/EditText;I)V

    const-string p1, "Save"

    invoke-virtual {v1, p1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 436
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 437
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/PopupTheme;->show(Landroid/app/Dialog;)V

    .line 438
    return-void
.end method

.method private openTreNativeMenu(Ljava/lang/String;I)V
    .locals 2

    .line 212
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treInputWorker:Ljava/util/concurrent/ExecutorService;

    .line 213
    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treMenu:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;

    if-eqz v1, :cond_1

    const-string v1, "Bag"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "Party"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 214
    :cond_0
    :try_start_0
    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda23;

    invoke-direct {v1, p0, p2, p1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda23;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;ILjava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 238
    :catch_0
    move-exception p1

    :goto_0
    nop

    .line 239
    return-void

    .line 213
    :cond_1
    :goto_1
    return-void
.end method

.method private static page(Landroid/view/View;)Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 454
    const-string v0, "gamePages"

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;

    return-object p0
.end method

.method private partySprite(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)Landroid/graphics/Bitmap;
    .locals 1

    .line 691
    iget-boolean v0, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->egg:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->game:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonEggArtwork;->load(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    goto :goto_0

    :cond_0
    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->sprite:Landroid/graphics/Bitmap;

    :goto_0
    return-object p1
.end method

.method private pollTreFrame()V
    .locals 6

    .line 548
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treMenu:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treFrameStream:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treFrameClient:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    if-eqz v0, :cond_5

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 549
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 550
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treMenu:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->liveKind()Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    move-result-object v2

    sget-object v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->OTHER:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    if-eq v2, v3, :cond_1

    const/4 v2, 0x1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    .line 551
    :goto_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->getVisibility()I

    move-result v3

    if-nez v3, :cond_4

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->isShown()Z

    move-result v3

    if-eqz v3, :cond_4

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->mode:Ljava/lang/String;

    const-string v4, "Bag"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->mode:Ljava/lang/String;

    const-string v4, "Party"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    :cond_2
    if-nez v2, :cond_3

    iget-wide v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treFrameRequestAt:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x78

    cmp-long v2, v2, v4

    if-ltz v2, :cond_4

    .line 553
    :cond_3
    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->menuRequest:I

    .line 554
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treFrameStream:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream;

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treFrameClient:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    new-instance v5, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda15;

    invoke-direct {v5, p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda15;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;I)V

    invoke-virtual {v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream;->requestDetailed(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$DetailedCallback;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 574
    iput-wide v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treFrameRequestAt:J

    .line 576
    :cond_4
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treFramePoll:Ljava/lang/Runnable;

    const-wide/16 v1, 0x10

    invoke-virtual {p0, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 577
    return-void

    .line 548
    :cond_5
    :goto_1
    return-void
.end method

.method private refresh()V
    .locals 14

    .line 606
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->getVisibility()I

    move-result v0

    if-nez v0, :cond_d

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->isShown()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_e

    :cond_0
    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->mode:Ljava/lang/String;

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->selected:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->pocket:I

    .line 607
    iget-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->monomythAssetsMissing:Z

    if-eqz v2, :cond_1

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda34;

    invoke-direct {v0, p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda34;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 608
    :cond_1
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->monomythMenu:Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;

    if-eqz v2, :cond_2

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->menuRequest:I

    .line 609
    :try_start_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->reader:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->party()Ljava/util/List;

    move-result-object v10

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->reader:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bag()Ljava/util/List;

    move-result-object v11

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->reader:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->monomythRegisteredItems()[I

    move-result-object v12

    .line 610
    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda45;

    move-object v7, v1

    move-object v8, p0

    move v9, v0

    invoke-direct/range {v7 .. v12}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda45;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;ILjava/util/List;Ljava/util/List;[I)V

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 611
    goto :goto_0

    :catch_0
    move-exception v1

    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda46;

    invoke-direct {v1, p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda46;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;I)V

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->post(Ljava/lang/Runnable;)Z

    :goto_0
    return-void

    .line 612
    :cond_2
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crystalMenu:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;

    if-eqz v2, :cond_3

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->menuRequest:I

    .line 613
    :try_start_1
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->reader:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->party()Ljava/util/List;

    move-result-object v12

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->reader:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bag()Ljava/util/List;

    move-result-object v13

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->reader:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->isFemale()Z

    move-result v10

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->reader:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->textboxFrame()I

    move-result v11

    .line 614
    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda47;

    move-object v7, v1

    move-object v8, p0

    move v9, v0

    invoke-direct/range {v7 .. v13}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda47;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;IZILjava/util/List;Ljava/util/List;)V

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->post(Ljava/lang/Runnable;)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 615
    goto :goto_1

    :catch_1
    move-exception v1

    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda48;

    invoke-direct {v1, p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda48;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;I)V

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->post(Ljava/lang/Runnable;)Z

    :goto_1
    return-void

    .line 616
    :cond_3
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->unboundMenu:Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;

    const/4 v3, 0x0

    if-eqz v2, :cond_5

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->menuRequest:I

    .line 617
    :try_start_2
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->reader:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->nativeUnboundSupported()Z

    move-result v1

    if-nez v1, :cond_4

    .line 618
    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda49;

    invoke-direct {v1, p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda49;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;I)V

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->post(Ljava/lang/Runnable;)Z
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_4

    .line 619
    return-void

    .line 621
    :cond_4
    nop

    .line 622
    nop

    .line 623
    :try_start_3
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->reader:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->party()Ljava/util/List;

    move-result-object v1
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    move-object v4, v1

    goto :goto_2

    :catch_2
    move-exception v1

    move-object v4, v3

    .line 624
    :goto_2
    :try_start_4
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->reader:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bag()Ljava/util/List;

    move-result-object v1
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_3

    move-object v5, v1

    goto :goto_3

    :catch_3
    move-exception v1

    move-object v5, v3

    .line 625
    :goto_3
    nop

    .line 626
    new-instance v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda51;

    move-object v1, v7

    move-object v2, p0

    move v3, v0

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda51;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;ILjava/util/List;Ljava/util/List;Ljava/lang/String;)V

    invoke-virtual {p0, v7}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->post(Ljava/lang/Runnable;)Z

    .line 632
    return-void

    .line 621
    :catch_4
    move-exception v1

    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda50;

    invoke-direct {v1, p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda50;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;I)V

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 633
    :cond_5
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->cloverMenu:Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;

    if-eqz v2, :cond_6

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->menuRequest:I

    .line 634
    :try_start_5
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->reader:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->party()Ljava/util/List;

    move-result-object v10

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->reader:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bag()Ljava/util/List;

    move-result-object v11

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->reader:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->cloverRegisteredItem()I

    move-result v12

    .line 635
    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda52;

    move-object v7, v1

    move-object v8, p0

    move v9, v0

    invoke-direct/range {v7 .. v12}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda52;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;ILjava/util/List;Ljava/util/List;I)V

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->post(Ljava/lang/Runnable;)Z
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_5

    .line 636
    goto :goto_4

    :catch_5
    move-exception v1

    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda53;

    invoke-direct {v1, p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda53;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;I)V

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->post(Ljava/lang/Runnable;)Z

    :goto_4
    return-void

    .line 637
    :cond_6
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->odysseyMenu:Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;

    if-eqz v2, :cond_7

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->menuRequest:I

    .line 638
    nop

    .line 639
    :try_start_6
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->reader:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->party()Ljava/util/List;

    move-result-object v1
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_6

    move-object v4, v1

    goto :goto_5

    :catch_6
    move-exception v1

    move-object v4, v3

    .line 640
    :goto_5
    :try_start_7
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->reader:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bag()Ljava/util/List;

    move-result-object v1
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_7

    move-object v5, v1

    goto :goto_6

    :catch_7
    move-exception v1

    move-object v5, v3

    .line 641
    :goto_6
    nop

    .line 642
    new-instance v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda35;

    move-object v1, v7

    move-object v2, p0

    move v3, v0

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda35;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;ILjava/util/List;Ljava/util/List;Ljava/lang/String;)V

    invoke-virtual {p0, v7}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->post(Ljava/lang/Runnable;)Z

    .line 648
    return-void

    .line 649
    :cond_7
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treMenu:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;

    if-eqz v2, :cond_8

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->menuRequest:I

    .line 650
    nop

    .line 651
    :try_start_8
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->reader:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->party()Ljava/util/List;

    move-result-object v1
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_8

    move-object v4, v1

    goto :goto_7

    :catch_8
    move-exception v1

    move-object v4, v3

    .line 652
    :goto_7
    :try_start_9
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->reader:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bag()Ljava/util/List;

    move-result-object v1
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_9

    move-object v5, v1

    goto :goto_8

    :catch_9
    move-exception v1

    move-object v5, v3

    .line 653
    :goto_8
    nop

    .line 654
    new-instance v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda36;

    move-object v1, v7

    move-object v2, p0

    move v3, v0

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda36;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;ILjava/util/List;Ljava/util/List;Ljava/lang/String;)V

    invoke-virtual {p0, v7}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->post(Ljava/lang/Runnable;)Z

    .line 663
    return-void

    .line 664
    :cond_8
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crownMenu:Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;

    const-string v3, "Bag"

    if-eqz v2, :cond_a

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->menuRequest:I

    .line 665
    :try_start_a
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->reader:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bag()Ljava/util/List;

    move-result-object v1

    .line 666
    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda37;

    invoke-direct {v2, p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda37;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;ILjava/util/List;)V

    invoke-virtual {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->post(Ljava/lang/Runnable;)Z
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_a

    .line 667
    goto :goto_9

    :catch_a
    move-exception v1

    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda38;

    invoke-direct {v1, p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda38;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;I)V

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->post(Ljava/lang/Runnable;)Z

    .line 668
    :goto_9
    :try_start_b
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crownActions:Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;

    if-nez v1, :cond_9

    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;

    invoke-direct {v1}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;-><init>()V

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crownActions:Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;

    :cond_9
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crownActions:Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->party()Ljava/util/List;

    move-result-object v1

    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda39;

    invoke-direct {v2, p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda39;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;ILjava/util/List;)V

    invoke-virtual {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->post(Ljava/lang/Runnable;)Z
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_b

    goto :goto_a

    :catch_b
    move-exception v0

    .line 669
    :goto_a
    return-void

    .line 670
    :cond_a
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crownPartyMenu:Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;

    if-eqz v2, :cond_b

    const-string v2, "Party"

    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->menuRequest:I

    .line 671
    :try_start_c
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->reader:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->party()Ljava/util/List;

    move-result-object v1

    .line 672
    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda40;

    invoke-direct {v2, p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda40;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;ILjava/util/List;)V

    invoke-virtual {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->post(Ljava/lang/Runnable;)Z
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_c

    .line 673
    goto :goto_b

    :catch_c
    move-exception v1

    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda41;

    invoke-direct {v1, p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda41;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;I)V

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->post(Ljava/lang/Runnable;)Z

    :goto_b
    return-void

    .line 674
    :cond_b
    :try_start_d
    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->reader:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bag()Ljava/util/List;

    move-result-object v0

    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda42;

    invoke-direct {v2, p0, v6, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda42;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;Ljava/lang/String;Ljava/util/List;I)V

    goto :goto_c

    :cond_c
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->reader:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->party()Ljava/util/List;

    move-result-object v1

    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda43;

    invoke-direct {v2, p0, v6, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda43;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;Ljava/lang/String;ILjava/util/List;)V

    :goto_c
    invoke-virtual {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->post(Ljava/lang/Runnable;)Z
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_d

    .line 675
    goto :goto_d

    :catch_d
    move-exception v0

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda44;

    invoke-direct {v0, p0, v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda44;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->post(Ljava/lang/Runnable;)Z

    .line 676
    :goto_d
    return-void

    .line 606
    :cond_d
    :goto_e
    return-void
.end method

.method private renderBag(Ljava/util/List;I)V
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;",
            ">;I)V"
        }
    .end annotation

    .line 677
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crystalMenu:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;

    if-eqz v0, :cond_0

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crystalMenu:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->reader:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->isFemale()Z

    move-result v0

    invoke-virtual {p2, v0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->gender(Z)V

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crystalMenu:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;

    invoke-virtual {p2, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->bag(Ljava/util/List;)V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->status:Landroid/widget/TextView;

    const-string v1, "Live inventory"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    if-lt p2, v0, :cond_1

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->pocket:I

    move p2, v1

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Bag "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;

    iget-object v4, v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;->name:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;->items:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    iget v5, v4, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const/16 v6, 0x3a

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v5

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->quantity:I

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v5, 0x3b

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->rendered:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    return-void

    :cond_4
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->rendered:Ljava/lang/String;

    .line 678
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->pockets:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    move v0, v1

    :goto_1
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, -0x1

    const/16 v4, 0x10

    const/4 v5, -0x2

    const/4 v6, 0x1

    if-ge v0, v2, :cond_7

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;->name:Ljava/lang/String;

    if-ne v0, p2, :cond_5

    goto :goto_2

    :cond_5
    move v6, v1

    :goto_2
    invoke-direct {p0, v2, v4, v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->text(Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v2

    const/high16 v4, 0x41400000    # 12.0f

    invoke-direct {p0, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->dp(F)I

    move-result v6

    const/high16 v7, 0x41000000    # 8.0f

    invoke-direct {p0, v7}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->dp(F)I

    move-result v8

    invoke-direct {p0, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->dp(F)I

    move-result v4

    invoke-direct {p0, v7}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->dp(F)I

    move-result v7

    invoke-virtual {v2, v6, v8, v4, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    if-ne v0, p2, :cond_6

    const/16 v4, 0x8b

    const/16 v6, 0x4a

    const/16 v7, 0xf5

    invoke-static {v7, v4, v6}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    goto :goto_3

    :cond_6
    const v4, -0x333334

    :goto_3
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    new-instance v4, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda8;

    invoke-direct {v4, p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda8;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;I)V

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->pockets:Landroid/widget/LinearLayout;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v5, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 679
    :cond_7
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v0}, Landroid/widget/ScrollView;->getScrollY()I

    move-result v0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->removeAllViews()V

    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;->items:Ljava/util/List;

    .line 680
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p2

    const/16 v2, 0x12

    if-eqz p2, :cond_8

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->body:Landroid/widget/LinearLayout;

    const-string p2, "This pocket is empty."

    invoke-direct {p0, p2, v2, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->text(Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_5

    :cond_8
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_9

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    new-instance v7, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-direct {v7, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v7, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v8, 0x42500000    # 52.0f

    invoke-direct {p0, v8}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->dp(F)I

    move-result v8

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    iget-object v8, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->name:Ljava/lang/String;

    invoke-direct {p0, v8, v2, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->text(Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v8

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v9, v1, v5, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u00d7 "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget p2, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->quantity:I

    invoke-virtual {v8, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2, v2, v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->text(Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {v7, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->body:Landroid/widget/LinearLayout;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p2, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_4

    :cond_9
    :goto_5
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->scroll:Landroid/widget/ScrollView;

    new-instance p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda9;

    invoke-direct {p2, p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda9;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;I)V

    invoke-virtual {p1, p2}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    .line 681
    return-void
.end method

.method private renderParty(Ljava/util/List;I)V
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;",
            ">;I)V"
        }
    .end annotation

    .line 682
    move-object/from16 v0, p0

    move/from16 v1, p2

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crystalMenu:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;

    if-eqz v2, :cond_0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crystalMenu:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->reader:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->isFemale()Z

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->gender(Z)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crystalMenu:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;

    move-object/from16 v2, p1

    invoke-virtual {v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->party(Ljava/util/List;)V

    return-void

    :cond_0
    move-object/from16 v2, p1

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->status:Landroid/widget/TextView;

    const-string v4, "Live party stats"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v3, Ljava/lang/StringBuilder;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Party "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_1
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eqz v5, :cond_4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    iget v8, v5, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-object v9, v5, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->name:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget v9, v5, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->level:I

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const/16 v9, 0x3a

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v8

    iget v10, v5, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const/16 v10, 0x2f

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v8

    iget v10, v5, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v8

    iget v10, v5, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->attack:I

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v8

    iget v10, v5, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->defense:I

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v8

    iget v10, v5, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->speed:I

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v8

    iget v10, v5, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->spAttack:I

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v8

    iget v10, v5, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->spDefense:I

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v8

    iget v10, v5, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->status:I

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-object v10, v5, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->held:Ljava/lang/String;

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-object v10, v5, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->detail:Ljava/lang/String;

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-boolean v10, v5, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->shiny:Z

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-boolean v10, v5, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->egg:Z

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-object v10, v5, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->sprite:Landroid/graphics/Bitmap;

    if-eqz v10, :cond_2

    goto :goto_1

    :cond_2
    move v6, v7

    :goto_1
    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->game:Ljava/lang/String;

    const-string v8, "pokemon_monomyth"

    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    const-string v6, ":native:"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget v8, v5, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->nativeCoat:I

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v6

    iget v8, v5, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->nativeExtra:I

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-wide v10, v5, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->personality:J

    invoke-virtual {v6, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-wide v10, v5, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->otId:J

    invoke-virtual {v6, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v8, v5, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->sprite:Landroid/graphics/Bitmap;

    if-nez v8, :cond_3

    goto :goto_2

    :cond_3
    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->sprite:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getGenerationId()I

    move-result v7

    :goto_2
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    goto/16 :goto_0

    :cond_4
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->rendered:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5

    return-void

    :cond_5
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->rendered:Ljava/lang/String;

    .line 683
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v3}, Landroid/widget/ScrollView;->getScrollY()I

    move-result v3

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v4}, Landroid/widget/LinearLayout;->removeAllViews()V

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v4

    const/16 v5, 0x12

    if-lt v1, v4, :cond_6

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->body:Landroid/widget/LinearLayout;

    const-string v2, "That party slot is empty."

    :goto_3
    invoke-direct {v0, v2, v5, v7}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->text(Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void

    :cond_6
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_7

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->body:Landroid/widget/LinearLayout;

    const-string v2, "Your party is empty."

    goto :goto_3

    .line 684
    :cond_7
    const-string v4, "  \u2605"

    const-string v8, ""

    const-string v9, "Egg"

    const-string v10, " / "

    const/16 v11, 0x10

    if-gez v1, :cond_c

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_13

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    new-instance v12, Landroid/widget/LinearLayout;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->getContext()Landroid/content/Context;

    move-result-object v13

    invoke-direct {v12, v13}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v12, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->partySprite(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)Landroid/graphics/Bitmap;

    move-result-object v13

    if-eqz v13, :cond_8

    new-instance v14, Landroid/widget/ImageView;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->getContext()Landroid/content/Context;

    move-result-object v15

    invoke-direct {v14, v15}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v14, v13}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    sget-object v13, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v14, v13}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v15, 0x42900000    # 72.0f

    invoke-direct {v0, v15}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->dp(F)I

    move-result v11

    invoke-direct {v0, v15}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->dp(F)I

    move-result v15

    invoke-direct {v13, v11, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v12, v14, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_8
    iget v11, v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    const-string v13, "HP "

    if-lez v11, :cond_9

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    iget v13, v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    iget v13, v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    goto :goto_5

    :cond_9
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    iget v13, v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    :goto_5
    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    iget-boolean v13, v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->egg:Z

    if-eqz v13, :cond_a

    move-object v11, v9

    goto :goto_7

    :cond_a
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v14, v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->name:Ljava/lang/String;

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, "  Lv. "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    iget v14, v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->level:I

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, "\n"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    iget-boolean v13, v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->shiny:Z

    if-eqz v13, :cond_b

    move-object v13, v4

    goto :goto_6

    :cond_b
    move-object v13, v8

    :goto_6
    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    :goto_7
    invoke-direct {v0, v11, v5, v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->text(Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v11

    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x3f800000    # 1.0f

    const/4 v15, -0x2

    invoke-direct {v13, v7, v15, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v12, v11, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda4;

    invoke-direct {v11, v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda4;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)V

    invoke-virtual {v12, v11}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->body:Landroid/widget/LinearLayout;

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x1

    invoke-direct {v11, v13, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v12, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v11, 0x10

    goto/16 :goto_4

    .line 685
    :cond_c
    invoke-interface/range {p1 .. p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    const-string v2, "Party"

    const/16 v11, 0x10

    invoke-direct {v0, v2, v11, v7}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->text(Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v2

    new-instance v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda5;

    invoke-direct {v11, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda5;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;)V

    invoke-virtual {v2, v11}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v11, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->partySprite(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)Landroid/graphics/Bitmap;

    move-result-object v2

    if-eqz v2, :cond_d

    new-instance v11, Landroid/widget/ImageView;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->getContext()Landroid/content/Context;

    move-result-object v12

    invoke-direct {v11, v12}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v11, v2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    sget-object v2, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v11, v2}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->body:Landroid/widget/LinearLayout;

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x43000000    # 128.0f

    invoke-direct {v0, v13}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->dp(F)I

    move-result v14

    invoke-direct {v0, v13}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->dp(F)I

    move-result v13

    invoke-direct {v12, v14, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v11, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_d
    iget-boolean v2, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->egg:Z

    const/16 v11, 0x17

    if-eqz v2, :cond_e

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->body:Landroid/widget/LinearLayout;

    invoke-direct {v0, v9, v11, v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->text(Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->scroll:Landroid/widget/ScrollView;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda6;

    invoke-direct {v2, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda6;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;)V

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 686
    :cond_e
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->body:Landroid/widget/LinearLayout;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v12, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->name:Ljava/lang/String;

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v12, "   Lv. "

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget v12, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->level:I

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    iget-boolean v12, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->shiny:Z

    if-eqz v12, :cond_f

    goto :goto_8

    :cond_f
    move-object v4, v8

    :goto_8
    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4, v11, v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->text(Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 687
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->game:Ljava/lang/String;

    const-string v4, "pokemon_crown"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/16 v4, 0x13

    const-string v6, "HP  "

    if-eqz v2, :cond_11

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->body:Landroid/widget/LinearLayout;

    iget v5, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    if-lez v5, :cond_10

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget v6, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget v6, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    goto :goto_9

    :cond_10
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget v6, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    :goto_9
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v0, v5, v4, v7}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->text(Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->detail:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_13

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->body:Landroid/widget/LinearLayout;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->detail:Ljava/lang/String;

    const/16 v4, 0x10

    invoke-direct {v0, v1, v4, v7}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->text(Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto/16 :goto_a

    .line 688
    :cond_11
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->body:Landroid/widget/LinearLayout;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget v8, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget v8, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, "\nAttack  "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget v8, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->attack:I

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, "\nDefense  "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget v8, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->defense:I

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, "\nSpeed  "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget v8, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->speed:I

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, "\nSp. Atk  "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget v8, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->spAttack:I

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, "\nSp. Def  "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget v8, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->spDefense:I

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v0, v6, v4, v7}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->text(Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->body:Landroid/widget/LinearLayout;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Status  "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v6, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->status:I

    invoke-static {v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->statusName(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4, v5, v7}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->text(Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->held:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_12

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->body:Landroid/widget/LinearLayout;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Held item  "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->held:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4, v5, v7}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->text(Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_12
    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->detail:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_13

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->body:Landroid/widget/LinearLayout;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->detail:Ljava/lang/String;

    const/16 v4, 0x10

    invoke-direct {v0, v1, v4, v7}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->text(Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 689
    :cond_13
    :goto_a
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->scroll:Landroid/widget/ScrollView;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda7;

    invoke-direct {v2, v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda7;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;I)V

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    .line 690
    return-void
.end method

.method private static sameTreBagPopup([I[I)Z
    .locals 5

    .line 316
    const/4 v0, 0x0

    if-eqz p0, :cond_7

    if-eqz p1, :cond_7

    array-length v1, p0

    const v2, 0x9600

    if-lt v1, v2, :cond_7

    array-length v1, p1

    if-ge v1, v2, :cond_0

    goto :goto_4

    .line 317
    :cond_0
    const/4 v1, 0x6

    :goto_0
    const/16 v2, 0x13

    if-ge v1, v2, :cond_3

    const/16 v2, 0x19

    :goto_1
    const/16 v3, 0x5b

    if-ge v2, v3, :cond_2

    .line 318
    mul-int/lit16 v3, v1, 0xf0

    add-int/2addr v3, v2

    aget v4, p0, v3

    aget v3, p1, v3

    if-eq v4, v3, :cond_1

    return v0

    .line 317
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 319
    :cond_3
    const/16 v1, 0x65

    :goto_2
    const/16 v2, 0x8f

    if-ge v1, v2, :cond_6

    move v2, v0

    :goto_3
    const/16 v3, 0x69

    if-ge v2, v3, :cond_5

    .line 320
    mul-int/lit16 v3, v1, 0xf0

    add-int/2addr v3, v2

    aget v4, p0, v3

    aget v3, p1, v3

    if-eq v4, v3, :cond_4

    return v0

    .line 319
    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 321
    :cond_6
    const/4 p0, 0x1

    return p0

    .line 316
    :cond_7
    :goto_4
    return v0
.end method

.method private static sameTreBagTarget([I[II)Z
    .locals 5

    .line 307
    const/4 v0, 0x0

    if-eqz p0, :cond_7

    if-eqz p1, :cond_7

    array-length v1, p0

    const v2, 0x9600

    if-lt v1, v2, :cond_7

    array-length v1, p1

    if-ge v1, v2, :cond_0

    goto :goto_4

    .line 308
    :cond_0
    const/4 v1, 0x6

    :goto_0
    const/16 v2, 0x13

    if-ge v1, v2, :cond_3

    const/16 v2, 0x19

    :goto_1
    const/16 v3, 0x5b

    if-ge v2, v3, :cond_2

    .line 309
    mul-int/lit16 v3, v1, 0xf0

    add-int/2addr v3, v2

    aget v4, p0, v3

    aget v3, p1, v3

    if-eq v4, v3, :cond_1

    return v0

    .line 308
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 310
    :cond_3
    mul-int/lit8 p2, p2, 0x10

    add-int/lit8 p2, p2, 0x14

    .line 311
    move v1, p2

    :goto_2
    add-int/lit8 v2, p2, 0xa

    if-ge v1, v2, :cond_6

    const/16 v2, 0x79

    :goto_3
    const/16 v3, 0xca

    if-ge v2, v3, :cond_5

    .line 312
    mul-int/lit16 v3, v1, 0xf0

    add-int/2addr v3, v2

    aget v4, p0, v3

    aget v3, p1, v3

    if-eq v4, v3, :cond_4

    return v0

    .line 311
    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 313
    :cond_6
    const/4 p0, 0x1

    return p0

    .line 307
    :cond_7
    :goto_4
    return v0
.end method

.method private selectTrePopup(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;II[I[II)Z
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 325
    invoke-static {p1, p4, p3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->popupCurrentIndex(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;[II)I

    move-result v0

    .line 326
    const/4 v1, 0x0

    if-gez v0, :cond_0

    return v1

    .line 327
    :cond_0
    invoke-static {p1, p5, p3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->popupCurrentIndex(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;[II)I

    move-result v0

    .line 328
    const/4 v2, 0x1

    if-ltz v0, :cond_11

    sget-object v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->BAG:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    if-ne p1, v3, :cond_1

    .line 329
    invoke-static {p4, p5}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->sameTreBagPopup([I[I)Z

    move-result p4

    if-nez p4, :cond_1

    goto/16 :goto_4

    .line 330
    :cond_1
    iget-object p4, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treGameInput:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;

    if-nez p4, :cond_2

    new-instance p4, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;

    invoke-direct {p4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;-><init>()V

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treGameInput:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;

    .line 331
    :cond_2
    nop

    :goto_0
    const/4 p4, 0x5

    if-ge v1, p4, :cond_10

    .line 332
    iget p4, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->menuRequest:I

    if-ne p6, p4, :cond_f

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->isShown()Z

    move-result p4

    if-nez p4, :cond_3

    goto :goto_3

    .line 333
    :cond_3
    invoke-static {p1, v0, p2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->popupButtonToward(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;II)I

    move-result p4

    .line 334
    if-nez p4, :cond_4

    return v2

    .line 335
    :cond_4
    if-eq p4, v2, :cond_d

    const/4 p5, 0x2

    if-ne p4, p5, :cond_5

    goto :goto_2

    .line 340
    :cond_5
    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treGameInput:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;

    invoke-virtual {p5, p4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->press(I)Z

    move-result p4

    if-eqz p4, :cond_c

    .line 342
    nop

    .line 343
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p4

    const-wide/16 v3, 0x1c2

    add-long/2addr p4, v3

    .line 345
    :cond_6
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treNativePixels(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;)[I

    move-result-object v3

    .line 346
    if-eqz v3, :cond_b

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->menuRequest:I

    if-ne p6, v4, :cond_b

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->isShown()Z

    move-result v4

    if-nez v4, :cond_7

    goto :goto_1

    .line 347
    :cond_7
    invoke-static {p1, v3, p3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->popupCurrentIndex(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;[II)I

    move-result v3

    .line 348
    if-gez v3, :cond_8

    return v2

    .line 349
    :cond_8
    if-ne v3, v0, :cond_9

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    cmp-long v4, v4, p4

    if-ltz v4, :cond_6

    .line 350
    :cond_9
    if-eq v3, v0, :cond_a

    .line 331
    add-int/lit8 v1, v1, 0x1

    move v0, v3

    goto :goto_0

    .line 351
    :cond_a
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "The game popup did not move."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 346
    :cond_b
    :goto_1
    return v2

    .line 341
    :cond_c
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "The game did not accept popup navigation."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 336
    :cond_d
    :goto_2
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treGameInput:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;

    invoke-virtual {p1, p4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->press(I)Z

    move-result p1

    if-eqz p1, :cond_e

    .line 338
    return v2

    .line 337
    :cond_e
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "The game did not accept that menu choice."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 332
    :cond_f
    :goto_3
    return v2

    .line 353
    :cond_10
    return v2

    .line 329
    :cond_11
    :goto_4
    return v2
.end method

.method private selectTreTarget(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;II[I)V
    .locals 10

    .line 356
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treInputWorker:Ljava/util/concurrent/ExecutorService;

    .line 357
    if-eqz v0, :cond_2

    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->BAG:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    if-eq p1, v1, :cond_0

    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->PARTY:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    if-eq p1, v1, :cond_0

    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->SUMMARY:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    if-ne p1, v1, :cond_2

    :cond_0
    if-ltz p2, :cond_2

    const/4 v1, 0x6

    if-gt p2, v1, :cond_2

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treInputPending:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 360
    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_1

    .line 361
    :cond_1
    iget v6, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->menuRequest:I

    .line 362
    :try_start_0
    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda2;

    move-object v3, v1

    move-object v4, p0

    move-object v5, p1

    move v7, p2

    move v8, p3

    move-object v9, p4

    invoke-direct/range {v3 .. v9}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda2;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;III[I)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_0 .. :try_end_0} :catch_0

    .line 415
    goto :goto_0

    :catch_0
    move-exception p1

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treInputPending:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 416
    :goto_0
    return-void

    .line 360
    :cond_2
    :goto_1
    return-void
.end method

.method private sendTreButtons(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;[I)V
    .locals 4

    .line 241
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treInputWorker:Ljava/util/concurrent/ExecutorService;

    .line 242
    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->OTHER:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    if-eq p1, v1, :cond_1

    if-eqz p2, :cond_1

    array-length v1, p2

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treInputPending:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 243
    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 244
    :cond_0
    invoke-virtual {p2}, [I->clone()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [I

    .line 245
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->menuRequest:I

    .line 246
    :try_start_0
    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda21;

    invoke-direct {v2, p0, v1, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda21;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;ILcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;[I)V

    invoke-interface {v0, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_0 .. :try_end_0} :catch_0

    .line 278
    goto :goto_0

    :catch_0
    move-exception p1

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treInputPending:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 279
    :goto_0
    return-void

    .line 243
    :cond_1
    :goto_1
    return-void
.end method

.method private static statusName(I)Ljava/lang/String;
    .locals 1

    .line 692
    and-int/lit8 v0, p0, 0x7

    if-eqz v0, :cond_0

    const-string p0, "Sleep"

    return-object p0

    :cond_0
    and-int/lit16 v0, p0, 0x88

    if-eqz v0, :cond_1

    const-string p0, "Poison"

    return-object p0

    :cond_1
    and-int/lit8 v0, p0, 0x10

    if-eqz v0, :cond_2

    const-string p0, "Burn"

    return-object p0

    :cond_2
    and-int/lit8 v0, p0, 0x20

    if-eqz v0, :cond_3

    const-string p0, "Freeze"

    return-object p0

    :cond_3
    and-int/lit8 p0, p0, 0x40

    if-eqz p0, :cond_4

    const-string p0, "Paralysis"

    return-object p0

    :cond_4
    const-string p0, "OK"

    return-object p0
.end method

.method private text(Ljava/lang/String;IZ)Landroid/widget/TextView;
    .locals 3

    .line 453
    new-instance v0, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 p1, 0xea

    const/16 v1, 0xe1

    const/16 v2, 0xeb

    invoke-static {v2, p1, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    int-to-float p1, p2

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    if-eqz p3, :cond_0

    sget-object p1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 p2, 0x1

    invoke-virtual {v0, p1, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    :cond_0
    const/high16 p1, 0x41000000    # 8.0f

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->dp(F)I

    move-result p2

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->dp(F)I

    move-result p1

    const/4 p3, 0x0

    invoke-virtual {v0, p3, p2, p3, p1}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object v0
.end method

.method public static touch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 1

    .line 494
    const/4 v0, 0x0

    :try_start_0
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->page(Landroid/view/View;)Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->handle(Landroid/view/MotionEvent;)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p0, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0

    :catch_0
    move-exception p0

    return v0
.end method

.method private treNativePixels(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;)[I
    .locals 5

    .line 300
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treInputFrameClient:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame;->capture(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;

    move-result-object v0

    .line 301
    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame;->renderArgb(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;)[I

    move-result-object v1

    .line 302
    const/4 v2, 0x0

    if-nez v1, :cond_0

    return-object v2

    .line 303
    :cond_0
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treInputFrameClient:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector;->callback2(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)J

    move-result-wide v3

    .line 304
    invoke-static {v0, v3, v4, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector;->detect(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;J[I)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    move-result-object v0

    if-ne v0, p1, :cond_1

    goto :goto_0

    :cond_1
    move-object v1, v2

    :goto_0
    return-object v1
.end method

.method private treRootMenuExited(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;J)Z
    .locals 16

    .line 281
    move-object/from16 v0, p0

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    const-wide/16 v3, 0x3e8

    add-long/2addr v1, v3

    .line 282
    nop

    .line 283
    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    move v6, v3

    move-wide v7, v4

    .line 284
    :goto_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v9

    cmp-long v9, v9, v1

    if-gez v9, :cond_6

    .line 285
    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treInputFrameClient:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-static {v9}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector;->callback2(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)J

    move-result-wide v9

    .line 286
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treInputFrameClient:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-static {v11}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame;->capture(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;

    move-result-object v11

    .line 287
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treInputFrameClient:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-static {v12}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector;->callback2(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)J

    move-result-wide v12

    .line 288
    invoke-static {v11}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame;->renderArgb(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;)[I

    move-result-object v14

    .line 289
    cmp-long v15, v9, v4

    if-eqz v15, :cond_5

    cmp-long v9, v9, v12

    if-nez v9, :cond_5

    if-nez v14, :cond_0

    move-object/from16 v10, p1

    goto :goto_3

    .line 290
    :cond_0
    invoke-static {v11, v12, v13, v14}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector;->detect(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;J[I)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    move-result-object v9

    .line 291
    move-object/from16 v10, p1

    if-eq v9, v10, :cond_4

    cmp-long v9, v12, p2

    if-nez v9, :cond_1

    .line 292
    invoke-static {v14}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels;->detect([I)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$State;

    move-result-object v9

    if-nez v9, :cond_1

    goto :goto_2

    .line 293
    :cond_1
    cmp-long v7, v12, v7

    const/4 v8, 0x1

    if-nez v7, :cond_2

    add-int/2addr v6, v8

    goto :goto_1

    :cond_2
    move v6, v8

    .line 294
    :goto_1
    nop

    .line 295
    const/4 v7, 0x2

    if-lt v6, v7, :cond_3

    return v8

    .line 296
    :cond_3
    move-wide v7, v12

    goto :goto_0

    .line 292
    :cond_4
    :goto_2
    move v6, v3

    goto :goto_0

    .line 289
    :cond_5
    move-object/from16 v10, p1

    :goto_3
    move v6, v3

    goto :goto_0

    .line 297
    :cond_6
    return v3
.end method


# virtual methods
.method controllerButton(I)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 498
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->hud:Landroid/view/ViewGroup;

    const-string v1, "activeTab"

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 499
    iget-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->pokemon:Z

    if-eqz v1, :cond_16

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->tabs:[Ljava/lang/Object;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    if-ne v0, v1, :cond_16

    .line 500
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crystalMenu:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crystalMenu:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->button(I)V

    return-void

    .line 501
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->unboundMenu:Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->unboundMenu:Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->button(I)V

    return-void

    .line 502
    :cond_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->cloverMenu:Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->cloverMenu:Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->button(I)V

    return-void

    .line 503
    :cond_2
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->odysseyMenu:Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->odysseyMenu:Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->button(I)V

    return-void

    .line 504
    :cond_3
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treMenu:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treMenu:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->button(I)V

    return-void

    .line 505
    :cond_4
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->monomythMenu:Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->monomythMenu:Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->button(I)V

    return-void

    .line 506
    :cond_5
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crownMenu:Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;

    const-string v1, "Bag"

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->mode:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crownMenu:Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->button(I)V

    return-void

    .line 507
    :cond_6
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crownPartyMenu:Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;

    const-string v3, "Party"

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->mode:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    if-ne p1, v4, :cond_7

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crownPartyMenu:Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->back()Z

    move-result v0

    if-nez v0, :cond_7

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->hud:Landroid/view/ViewGroup;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->tabs:[Ljava/lang/Object;

    aget-object v0, v0, v4

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v0

    const-string v1, "showTab"

    invoke-virtual {p1, v1, v0}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    invoke-virtual {p1, v5}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->hud:Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->tabs:[Ljava/lang/Object;

    aget-object v1, v1, v4

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_7
    if-eq p1, v4, :cond_8

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crownPartyMenu:Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->button(I)V

    :cond_8
    :goto_0
    return-void

    .line 508
    :cond_9
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->mode:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/16 v1, 0x80

    const-string v6, ""

    const/16 v7, 0x40

    if-eqz v0, :cond_f

    .line 509
    const/16 v0, 0x10

    if-eq p1, v0, :cond_d

    const/16 v3, 0x20

    if-ne p1, v3, :cond_a

    goto :goto_2

    .line 510
    :cond_a
    if-eq p1, v7, :cond_b

    if-ne p1, v1, :cond_17

    :cond_b
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->scroll:Landroid/widget/ScrollView;

    const/high16 v1, 0x42500000    # 52.0f

    if-ne p1, v7, :cond_c

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->dp(F)I

    move-result p1

    neg-int p1, p1

    goto :goto_1

    :cond_c
    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->dp(F)I

    move-result p1

    :goto_1
    invoke-virtual {v0, v2, p1}, Landroid/widget/ScrollView;->smoothScrollBy(II)V

    goto/16 :goto_5

    .line 509
    :cond_d
    :goto_2
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->pockets:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    if-lez v1, :cond_17

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->pocket:I

    if-ne p1, v0, :cond_e

    goto :goto_3

    :cond_e
    add-int/lit8 v5, v1, -0x1

    :goto_3
    add-int/2addr v2, v5

    rem-int/2addr v2, v1

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->pocket:I

    iput-object v6, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->rendered:Ljava/lang/String;

    goto :goto_5

    .line 511
    :cond_f
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->selected:I

    const/4 v8, -0x1

    if-ltz v0, :cond_10

    if-ne p1, v4, :cond_17

    iput v8, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->selected:I

    iput-object v6, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->rendered:Ljava/lang/String;

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->title:Landroid/widget/TextView;

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_5

    .line 512
    :cond_10
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    if-nez v0, :cond_11

    return-void

    :cond_11
    sub-int/2addr v0, v5

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->controllerRow:I

    invoke-static {v0, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    iput v3, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->controllerRow:I

    if-eq p1, v7, :cond_12

    if-ne p1, v1, :cond_14

    :cond_12
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->controllerRow:I

    if-ne p1, v7, :cond_13

    goto :goto_4

    :cond_13
    move v8, v5

    :goto_4
    add-int/2addr v1, v8

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->controllerRow:I

    :cond_14
    if-ne p1, v5, :cond_15

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->body:Landroid/widget/LinearLayout;

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->controllerRow:I

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->performClick()Z

    goto :goto_5

    :cond_15
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->highlightParty()V

    goto :goto_5

    .line 513
    :cond_16
    iget-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->pokemon:Z

    if-eqz v1, :cond_17

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->tabs:[Ljava/lang/Object;

    const/4 v2, 0x3

    aget-object v1, v1, v2

    if-ne v0, v1, :cond_17

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->controllerInput:Lcom/chimeragaming/pixelnavigator/ui/HudContentInput;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->hud:Landroid/view/ViewGroup;

    const-string v2, "dexPage"

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v0, v1, p1}, Lcom/chimeragaming/pixelnavigator/ui/HudContentInput;->dex(Landroid/view/ViewGroup;I)V

    .line 514
    :cond_17
    :goto_5
    return-void
.end method

.method synthetic lambda$closeTreOwned$30$com-chimeragaming-pixelnavigator-ui-PokemonGamePages()V
    .locals 1

    .line 207
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treLauncher:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treLauncher:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->isOwned()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 208
    :try_start_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treLauncher:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->closeOwned()Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 209
    :cond_0
    :goto_0
    return-void
.end method

.method synthetic lambda$nativeAction$40$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(Ljava/lang/Exception;)V
    .locals 2

    .line 421
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const-string p1, "Game is busy."

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    :goto_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->monomythMenu:Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->monomythMenu:Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->result(Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crystalMenu:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crystalMenu:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->result(Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->unboundMenu:Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->unboundMenu:Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->result(Ljava/lang/String;)V

    goto :goto_1

    :cond_3
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->cloverMenu:Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->cloverMenu:Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->result(Ljava/lang/String;)V

    goto :goto_1

    :cond_4
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->odysseyMenu:Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->odysseyMenu:Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->result(Ljava/lang/String;)V

    goto :goto_1

    :cond_5
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treMenu:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treMenu:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->result(Ljava/lang/String;)V

    goto :goto_1

    :cond_6
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crownPartyMenu:Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->mode:Ljava/lang/String;

    const-string v1, "Party"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crownPartyMenu:Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->result(Ljava/lang/String;)V

    goto :goto_1

    :cond_7
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crownMenu:Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;

    if-eqz v0, :cond_8

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crownMenu:Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->result(Ljava/lang/String;Z)V

    :cond_8
    :goto_1
    return-void
.end method

.method synthetic lambda$nativeAction$41$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(ILcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$NativeAction;)V
    .locals 2

    .line 421
    const/4 v0, 0x0

    :try_start_0
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->menuRequest:I

    if-ne p1, v1, :cond_0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->isShown()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-interface {p2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$NativeAction;->run()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    :goto_0
    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->actionPending:Z

    goto :goto_1

    :catchall_0
    move-exception p1

    goto :goto_2

    :catch_0
    move-exception p1

    :try_start_1
    new-instance p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda32;

    invoke-direct {p2, p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda32;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;Ljava/lang/Exception;)V

    invoke-virtual {p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->post(Ljava/lang/Runnable;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :goto_1
    return-void

    :goto_2
    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->actionPending:Z

    throw p1
.end method

.method synthetic lambda$new$10$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(Ljava/lang/String;III)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 143
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crownActions:Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;

    if-nez v0, :cond_0

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crownActions:Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;

    .line 144
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crownActions:Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->apply(Ljava/lang/String;III)Ljava/lang/String;

    move-result-object v5

    .line 145
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->reader:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bag()Ljava/util/List;

    move-result-object v3

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crownActions:Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->party()Ljava/util/List;

    move-result-object v4

    .line 146
    new-instance p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda33;

    move-object v1, p2

    move-object v2, p0

    move-object v6, p1

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda33;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;Ljava/util/List;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->post(Ljava/lang/Runnable;)Z

    .line 147
    return-void
.end method

.method synthetic lambda$new$11$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(Ljava/lang/String;III)V
    .locals 7

    .line 142
    new-instance v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda27;

    move-object v0, v6

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda27;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;Ljava/lang/String;III)V

    invoke-direct {p0, v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->nativeAction(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$NativeAction;)V

    return-void
.end method

.method synthetic lambda$new$13$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(Ljava/lang/String;)V
    .locals 1

    .line 157
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treMenu:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->result(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$new$14$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(Ljava/util/List;Ljava/util/List;Ljava/lang/String;)V
    .locals 1

    .line 164
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treMenu:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->party(Ljava/util/List;)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treMenu:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;

    invoke-virtual {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->bag(Ljava/util/List;)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treMenu:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;

    invoke-virtual {p1, p3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->result(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$new$15$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 152
    const-string v0, "fieldMove"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 153
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treInputPending:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 p4, 0x1

    const/4 p5, 0x0

    invoke-virtual {p1, p5, p4}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 156
    :try_start_0
    invoke-static {p2, p3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoFieldMoveAction;->use(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;I)Ljava/lang/String;

    move-result-object p1

    .line 157
    new-instance p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda30;

    invoke-direct {p2, p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda30;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 158
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treInputPending:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, p5}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 159
    return-void

    .line 158
    :catchall_0
    move-exception p1

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treInputPending:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p2, p5}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    throw p1

    .line 154
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Game input is busy. Try again."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 161
    :cond_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treActions:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;

    if-nez v0, :cond_2

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treActions:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;

    .line 162
    :cond_2
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treActions:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;

    move-object v3, p1

    move-object v4, p2

    move v5, p4

    move v6, p3

    move v7, p5

    invoke-virtual/range {v2 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->apply(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)Ljava/lang/String;

    move-result-object p1

    .line 163
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->reader:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->party()Ljava/util/List;

    move-result-object p2

    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->reader:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;

    invoke-virtual {p3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bag()Ljava/util/List;

    move-result-object p3

    .line 164
    new-instance p4, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda31;

    invoke-direct {p4, p0, p2, p3, p1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda31;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;Ljava/util/List;Ljava/util/List;Ljava/lang/String;)V

    invoke-virtual {p0, p4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->post(Ljava/lang/Runnable;)Z

    .line 165
    return-void
.end method

.method synthetic lambda$new$16$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V
    .locals 8

    .line 151
    new-instance v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda14;

    move-object v0, v7

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p4

    move v5, p3

    move v6, p5

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda14;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    invoke-direct {p0, v7}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->nativeAction(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$NativeAction;)V

    return-void
.end method

.method synthetic lambda$new$17$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(Ljava/lang/String;I)V
    .locals 1

    .line 167
    const-string v0, "give"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 168
    :try_start_0
    const-string p1, "Bag"

    const/4 v0, -0x1

    invoke-virtual {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->show(Ljava/lang/String;I)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crownMenu:Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;

    invoke-virtual {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->giveTo(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 169
    goto :goto_0

    :catch_0
    move-exception p1

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crownPartyMenu:Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;

    const-string p2, "Bag unavailable."

    invoke-virtual {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->result(Ljava/lang/String;)V

    goto :goto_0

    .line 170
    :cond_0
    const-string v0, "nickname"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-direct {p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->nickname(I)V

    .line 171
    :cond_1
    :goto_0
    return-void
.end method

.method synthetic lambda$new$18$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(Ljava/util/List;Ljava/util/List;Ljava/lang/String;)V
    .locals 1

    .line 176
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crystalMenu:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->party(Ljava/util/List;)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crystalMenu:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;

    invoke-virtual {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->bag(Ljava/util/List;)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crystalMenu:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;

    invoke-virtual {p1, p3}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->result(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$new$19$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 173
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->ramActions:Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;

    if-nez v0, :cond_0

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->ramActions:Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;

    .line 174
    :cond_0
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->ramActions:Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;

    move-object v3, p1

    move-object v4, p2

    move v5, p3

    move v6, p4

    move v7, p5

    invoke-virtual/range {v2 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->apply(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)Ljava/lang/String;

    move-result-object p1

    .line 175
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->reader:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->party()Ljava/util/List;

    move-result-object p2

    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->reader:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;

    invoke-virtual {p3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bag()Ljava/util/List;

    move-result-object p3

    .line 176
    new-instance p4, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda3;

    invoke-direct {p4, p0, p2, p3, p1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda3;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;Ljava/util/List;Ljava/util/List;Ljava/lang/String;)V

    invoke-virtual {p0, p4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->post(Ljava/lang/Runnable;)Z

    .line 177
    return-void
.end method

.method synthetic lambda$new$20$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V
    .locals 8

    .line 172
    new-instance v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda75;

    move-object v0, v7

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda75;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    invoke-direct {p0, v7}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->nativeAction(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$NativeAction;)V

    return-void
.end method

.method synthetic lambda$new$21$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(Ljava/util/List;Ljava/util/List;Ljava/lang/String;)V
    .locals 1

    .line 183
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->unboundMenu:Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->party(Ljava/util/List;)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->unboundMenu:Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;

    invoke-virtual {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->bag(Ljava/util/List;)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->unboundMenu:Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;

    invoke-virtual {p1, p3}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->result(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$new$22$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 179
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->reader:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->nativeUnboundSupported()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 180
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->unboundActions:Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;

    if-nez v0, :cond_0

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->unboundActions:Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;

    .line 181
    :cond_0
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->unboundActions:Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;

    move-object v3, p1

    move-object v4, p2

    move v5, p3

    move v6, p4

    move v7, p5

    invoke-virtual/range {v2 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->apply(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)Ljava/lang/String;

    move-result-object p1

    .line 182
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->reader:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->party()Ljava/util/List;

    move-result-object p2

    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->reader:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;

    invoke-virtual {p3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bag()Ljava/util/List;

    move-result-object p3

    .line 183
    new-instance p4, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda74;

    invoke-direct {p4, p0, p2, p3, p1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda74;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;Ljava/util/List;Ljava/util/List;Ljava/lang/String;)V

    invoke-virtual {p0, p4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->post(Ljava/lang/Runnable;)Z

    .line 184
    return-void

    .line 179
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "This cartridge layout is unavailable."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method synthetic lambda$new$23$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V
    .locals 8

    .line 178
    new-instance v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda22;

    move-object v0, v7

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda22;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    invoke-direct {p0, v7}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->nativeAction(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$NativeAction;)V

    return-void
.end method

.method synthetic lambda$new$24$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(Ljava/util/List;Ljava/util/List;ILjava/lang/String;)V
    .locals 1

    .line 189
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->cloverMenu:Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->party(Ljava/util/List;)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->cloverMenu:Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;

    invoke-virtual {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->bag(Ljava/util/List;)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->cloverMenu:Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;

    invoke-virtual {p1, p3}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->registeredItem(I)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->cloverMenu:Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;

    invoke-virtual {p1, p4}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->result(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$new$25$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 186
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->cloverActions:Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;

    if-nez v0, :cond_0

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->cloverActions:Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;

    .line 187
    :cond_0
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->cloverActions:Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;

    move-object v3, p1

    move-object v4, p2

    move v5, p3

    move v6, p4

    move v7, p5

    invoke-virtual/range {v2 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->apply(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)Ljava/lang/String;

    move-result-object v8

    .line 188
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->reader:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->party()Ljava/util/List;

    move-result-object v5

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->reader:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bag()Ljava/util/List;

    move-result-object v6

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->reader:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->cloverRegisteredItem()I

    move-result v7

    .line 189
    new-instance p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda25;

    move-object v3, p1

    move-object v4, p0

    invoke-direct/range {v3 .. v8}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda25;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;Ljava/util/List;Ljava/util/List;ILjava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->post(Ljava/lang/Runnable;)Z

    .line 190
    return-void
.end method

.method synthetic lambda$new$26$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V
    .locals 8

    .line 185
    new-instance v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda0;

    move-object v0, v7

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda0;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    invoke-direct {p0, v7}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->nativeAction(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$NativeAction;)V

    return-void
.end method

.method synthetic lambda$new$27$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(Ljava/lang/String;)V
    .locals 1

    .line 194
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->odysseyMenu:Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->result(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$new$28$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 192
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->odysseyActions:Lcom/chimeragaming/pixelnavigator/ui/OdysseyRamActions;

    if-nez v0, :cond_0

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyRamActions;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyRamActions;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->odysseyActions:Lcom/chimeragaming/pixelnavigator/ui/OdysseyRamActions;

    .line 193
    :cond_0
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->odysseyActions:Lcom/chimeragaming/pixelnavigator/ui/OdysseyRamActions;

    move-object v3, p1

    move-object v4, p2

    move v5, p3

    move v6, p4

    move v7, p5

    invoke-virtual/range {v2 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyRamActions;->apply(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)Ljava/lang/String;

    move-result-object p1

    .line 194
    new-instance p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda17;

    invoke-direct {p2, p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda17;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->post(Ljava/lang/Runnable;)Z

    .line 195
    return-void
.end method

.method synthetic lambda$new$29$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V
    .locals 8

    .line 191
    new-instance v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda24;

    move-object v0, v7

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda24;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    invoke-direct {p0, v7}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->nativeAction(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$NativeAction;)V

    return-void
.end method

.method synthetic lambda$new$5$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(ILjava/util/List;Ljava/util/List;[ILjava/lang/String;Landroid/view/ViewGroup;)V
    .locals 1

    .line 132
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->menuRequest:I

    if-ne p1, v0, :cond_3

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->isShown()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 133
    if-eqz p2, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->monomythMenu:Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;

    invoke-virtual {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->party(Ljava/util/List;)V

    :cond_0
    if-eqz p3, :cond_1

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->monomythMenu:Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;

    invoke-virtual {p1, p3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->bag(Ljava/util/List;)V

    :cond_1
    if-eqz p4, :cond_2

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->monomythMenu:Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;

    invoke-virtual {p1, p4}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->registeredItems([I)V

    .line 134
    :cond_2
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->monomythMenu:Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;

    invoke-virtual {p1, p5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->result(Ljava/lang/String;)V

    invoke-virtual {p6}, Landroid/view/ViewGroup;->invalidate()V

    .line 135
    :cond_3
    return-void
.end method

.method synthetic lambda$new$6$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;IIILandroid/view/ViewGroup;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 125
    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->menuRequest:I

    .line 126
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->monomythActions:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;

    if-nez v0, :cond_0

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->monomythActions:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;

    .line 127
    :cond_0
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->monomythActions:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;

    move-object v4, p1

    move-object v5, p2

    move v6, p3

    move v7, p4

    move v8, p5

    invoke-virtual/range {v3 .. v8}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->apply(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)Ljava/lang/String;

    move-result-object v6

    .line 128
    nop

    .line 129
    const/4 p1, 0x0

    :try_start_0
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->reader:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->party()Ljava/util/List;

    move-result-object p2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v3, p2

    goto :goto_0

    :catch_0
    move-exception p2

    move-object v3, p1

    .line 130
    :goto_0
    :try_start_1
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->reader:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->bag()Ljava/util/List;

    move-result-object p2
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    :try_start_2
    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->reader:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;

    invoke-virtual {p3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->monomythRegisteredItems()[I

    move-result-object p1
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_1

    :catch_1
    move-exception p3

    goto :goto_1

    :catch_2
    move-exception p2

    move-object p2, p1

    :goto_1
    move-object v5, p1

    move-object v4, p2

    .line 131
    nop

    .line 132
    new-instance p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda54;

    move-object v0, p1

    move-object v1, p0

    move-object v7, p6

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda54;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;ILjava/util/List;Ljava/util/List;[ILjava/lang/String;Landroid/view/ViewGroup;)V

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->post(Ljava/lang/Runnable;)Z

    .line 136
    return-void
.end method

.method synthetic lambda$new$7$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(Landroid/view/ViewGroup;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V
    .locals 9

    .line 124
    new-instance v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda77;

    move-object v0, v8

    move-object v1, p0

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    move-object v7, p1

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda77;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;IIILandroid/view/ViewGroup;)V

    invoke-direct {p0, v8}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->nativeAction(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$NativeAction;)V

    return-void
.end method

.method synthetic lambda$new$9$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(Ljava/util/List;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 146
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crownMenu:Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->bag(Ljava/util/List;)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crownMenu:Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;

    invoke-virtual {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->party(Ljava/util/List;)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crownMenu:Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;

    const-string p2, "give"

    invoke-virtual {p4, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1

    const-string p2, "use"

    invoke-virtual {p4, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p2, 0x1

    :goto_1
    invoke-virtual {p1, p3, p2}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->result(Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$nickname$42$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(Ljava/util/List;Ljava/lang/String;)V
    .locals 1

    .line 434
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crownPartyMenu:Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->party(Ljava/util/List;)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crownPartyMenu:Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;

    invoke-virtual {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->result(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$nickname$43$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(ILjava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 431
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crownActions:Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;

    if-nez v0, :cond_0

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crownActions:Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;

    .line 432
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crownActions:Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;

    invoke-virtual {v0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->rename(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 433
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->reader:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->party()Ljava/util/List;

    move-result-object p2

    .line 434
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda13;

    invoke-direct {v0, p0, p2, p1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda13;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;Ljava/util/List;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->post(Ljava/lang/Runnable;)Z

    .line 435
    return-void
.end method

.method synthetic lambda$nickname$44$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(Landroid/widget/EditText;ILandroid/content/DialogInterface;I)V
    .locals 0

    .line 429
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 430
    new-instance p3, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda55;

    invoke-direct {p3, p0, p2, p1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda55;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;ILjava/lang/String;)V

    invoke-direct {p0, p3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->nativeAction(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$NativeAction;)V

    .line 436
    return-void
.end method

.method synthetic lambda$onDetachedFromWindow$47$com-chimeragaming-pixelnavigator-ui-PokemonGamePages()V
    .locals 5

    .line 597
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treLauncher:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treLauncher:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->closeOwned()Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treLauncher:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;

    throw v0

    :catch_0
    move-exception v0

    :goto_0
    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treLauncher:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;

    .line 598
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treGameInput:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;

    if-eqz v0, :cond_1

    :try_start_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treGameInput:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->close()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treGameInput:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;

    throw v0

    :catch_1
    move-exception v0

    :goto_1
    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treGameInput:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;

    .line 599
    :cond_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treInputFrameClient:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    if-eqz v0, :cond_2

    :try_start_2
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treInputFrameClient:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v2, "close"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v0, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treInputFrameClient:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception v0

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treInputFrameClient:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    throw v0

    :catch_2
    move-exception v0

    :goto_2
    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treInputFrameClient:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 600
    :cond_2
    return-void
.end method

.method synthetic lambda$onDetachedFromWindow$48$com-chimeragaming-pixelnavigator-ui-PokemonGamePages()V
    .locals 2

    .line 603
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->ramActions:Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->ramActions:Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->close()V

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->ramActions:Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->unboundActions:Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->unboundActions:Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->close()V

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->unboundActions:Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;

    :cond_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->cloverActions:Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->cloverActions:Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->close()V

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->cloverActions:Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;

    :cond_2
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->odysseyActions:Lcom/chimeragaming/pixelnavigator/ui/OdysseyRamActions;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->odysseyActions:Lcom/chimeragaming/pixelnavigator/ui/OdysseyRamActions;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyRamActions;->close()V

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->odysseyActions:Lcom/chimeragaming/pixelnavigator/ui/OdysseyRamActions;

    :cond_3
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treActions:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treActions:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->close()V

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treActions:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;

    :cond_4
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->monomythActions:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->monomythActions:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->close()V

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->monomythActions:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;

    :cond_5
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crownActions:Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crownActions:Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->close()V

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crownActions:Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;

    :cond_6
    return-void
.end method

.method synthetic lambda$openTreNativeMenu$31$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(IZ)V
    .locals 1

    .line 224
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->menuRequest:I

    if-ne p1, v0, :cond_2

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->isShown()Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_1

    .line 225
    :cond_0
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treMenu:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;

    if-eqz p2, :cond_1

    const-string p2, "Reading game menu..."

    goto :goto_0

    :cond_1
    const-string p2, "Open this menu in the game."

    :goto_0
    invoke-virtual {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->nativeHint(Ljava/lang/String;)V

    .line 226
    const-wide/16 p1, 0x0

    iput-wide p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treFrameRequestAt:J

    .line 227
    return-void

    .line 224
    :cond_2
    :goto_1
    return-void
.end method

.method synthetic lambda$openTreNativeMenu$32$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(ILjava/lang/Exception;)V
    .locals 1

    .line 230
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->menuRequest:I

    if-ne p1, v0, :cond_2

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->isShown()Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_1

    .line 231
    :cond_0
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treMenu:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;

    const-string v0, "Game menu unavailable."

    invoke-virtual {p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->nativeHint(Ljava/lang/String;)V

    .line 232
    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v0, "Game menu unavailable"

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 233
    invoke-virtual {p2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    const-string p2, "Could not open the game menu."

    goto :goto_0

    :cond_1
    invoke-virtual {p2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p2

    :goto_0
    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 234
    const-string p2, "Close"

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 235
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/PopupTheme;->show(Landroid/app/Dialog;)V

    .line 236
    return-void

    .line 230
    :cond_2
    :goto_1
    return-void
.end method

.method synthetic lambda$openTreNativeMenu$33$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(ILjava/lang/String;)V
    .locals 4

    .line 215
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->menuRequest:I

    if-ne p1, v0, :cond_5

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->isShown()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_3

    .line 216
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treInputPending:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 218
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treInputFrameClient:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    if-nez v1, :cond_1

    new-instance v1, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-direct {v1}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;-><init>()V

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treInputFrameClient:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 219
    :cond_1
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treGameInput:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;

    if-nez v1, :cond_2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;

    invoke-direct {v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;-><init>()V

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treGameInput:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;

    .line 220
    :cond_2
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treLauncher:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;

    if-nez v1, :cond_3

    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treGameInput:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treInputFrameClient:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-direct {v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;-><init>(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treLauncher:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;

    .line 221
    :cond_3
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treLauncher:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;

    const-string v2, "Bag"

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_4

    .line 222
    sget-object p2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;->BAG:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;

    goto :goto_0

    :cond_4
    sget-object p2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;->PARTY:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;

    .line 221
    :goto_0
    invoke-virtual {v1, p2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->open(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;)Z

    move-result p2

    .line 223
    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda28;

    invoke-direct {v1, p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda28;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;IZ)V

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 237
    :catchall_0
    move-exception p1

    goto :goto_2

    .line 228
    :catch_0
    move-exception p2

    .line 229
    :try_start_1
    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda29;

    invoke-direct {v1, p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda29;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;ILjava/lang/Exception;)V

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->post(Ljava/lang/Runnable;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 237
    :goto_1
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treInputPending:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 238
    return-void

    .line 237
    :goto_2
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treInputPending:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p2, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    throw p1

    .line 215
    :cond_5
    :goto_3
    return-void
.end method

.method synthetic lambda$pollTreFrame$45$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(ILcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;[ILandroid/graphics/Bitmap;J)V
    .locals 2

    .line 555
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->menuRequest:I

    if-ne p1, v0, :cond_9

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->getVisibility()I

    move-result p1

    if-nez p1, :cond_9

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->isShown()Z

    move-result p1

    if-nez p1, :cond_0

    goto/16 :goto_4

    .line 558
    :cond_0
    if-eqz p2, :cond_8

    if-eqz p3, :cond_8

    if-nez p4, :cond_1

    goto :goto_3

    .line 559
    :cond_1
    invoke-static {p2, p5, p6, p3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector;->detect(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;J[I)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    move-result-object p1

    .line 560
    sget-object p2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->OTHER:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    if-ne p1, p2, :cond_2

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treMenu:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;

    .line 561
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->liveKind()Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    move-result-object p2

    sget-object p5, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->OTHER:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    if-eq p2, p5, :cond_2

    .line 562
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p5

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->validatedNativeMenuAt:J

    sub-long/2addr p5, v0

    const-wide/16 v0, 0xfa

    cmp-long p2, p5, v0

    if-gez p2, :cond_2

    .line 563
    invoke-virtual {p4}, Landroid/graphics/Bitmap;->recycle()V

    return-void

    .line 565
    :cond_2
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treMenu:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;

    invoke-virtual {p2, p4, p1, p3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->live(Landroid/graphics/Bitmap;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;[I)V

    .line 566
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->mode:Ljava/lang/String;

    const-string p3, "Bag"

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    const/4 p3, 0x0

    const/4 p4, 0x1

    if-eqz p2, :cond_4

    .line 567
    sget-object p2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->BAG:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    if-ne p1, p2, :cond_3

    move p1, p4

    goto :goto_1

    :cond_3
    move p1, p3

    goto :goto_1

    .line 568
    :cond_4
    sget-object p2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->PARTY:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    if-eq p1, p2, :cond_6

    sget-object p2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->SUMMARY:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    if-ne p1, p2, :cond_5

    goto :goto_0

    :cond_5
    move p1, p3

    goto :goto_1

    :cond_6
    :goto_0
    move p1, p4

    .line 570
    :goto_1
    if-eqz p1, :cond_7

    .line 571
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->validatedNativeMenuAt:J

    .line 572
    iput-boolean p4, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->validatedNativeMenuReady:Z

    goto :goto_2

    .line 573
    :cond_7
    iput-boolean p3, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->validatedNativeMenuReady:Z

    .line 574
    :goto_2
    return-void

    .line 558
    :cond_8
    :goto_3
    return-void

    .line 556
    :cond_9
    :goto_4
    if-eqz p4, :cond_a

    invoke-virtual {p4}, Landroid/graphics/Bitmap;->recycle()V

    :cond_a
    return-void
.end method

.method synthetic lambda$refresh$49$com-chimeragaming-pixelnavigator-ui-PokemonGamePages()V
    .locals 2

    .line 607
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->status:Landroid/widget/TextView;

    const-string v1, "Download this game\'s updated assets to use its native menus."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->pocketScroll:Landroid/widget/HorizontalScrollView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/HorizontalScrollView;->setVisibility(I)V

    return-void
.end method

.method synthetic lambda$refresh$50$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(ILjava/util/List;Ljava/util/List;[I)V
    .locals 1

    .line 610
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->menuRequest:I

    if-ne v0, p1, :cond_0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->isShown()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->monomythMenu:Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;

    invoke-virtual {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->party(Ljava/util/List;)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->monomythMenu:Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;

    invoke-virtual {p1, p3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->bag(Ljava/util/List;)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->monomythMenu:Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;

    invoke-virtual {p1, p4}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->registeredItems([I)V

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->validatedNativeMenuAt:J

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->validatedNativeMenuReady:Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->hud:Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->invalidate()V

    :cond_0
    return-void
.end method

.method synthetic lambda$refresh$51$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(I)V
    .locals 1

    .line 611
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->menuRequest:I

    if-ne v0, p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->monomythMenu:Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->waiting()V

    :cond_0
    return-void
.end method

.method synthetic lambda$refresh$52$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(IZILjava/util/List;Ljava/util/List;)V
    .locals 1

    .line 614
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->menuRequest:I

    if-ne v0, p1, :cond_0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->isShown()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crystalMenu:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;

    invoke-virtual {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->gender(Z)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crystalMenu:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;

    invoke-virtual {p1, p3}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->frameStyle(I)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crystalMenu:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;

    invoke-virtual {p1, p4}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->party(Ljava/util/List;)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crystalMenu:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;

    invoke-virtual {p1, p5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->bag(Ljava/util/List;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$refresh$53$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(I)V
    .locals 1

    .line 615
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->menuRequest:I

    if-ne v0, p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crystalMenu:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->waiting()V

    :cond_0
    return-void
.end method

.method synthetic lambda$refresh$54$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(I)V
    .locals 1

    .line 618
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->menuRequest:I

    if-ne v0, p1, :cond_0

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->validatedNativeMenuReady:Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->unboundMenu:Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->unsupported()V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->hud:Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->invalidate()V

    :cond_0
    return-void
.end method

.method synthetic lambda$refresh$55$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(I)V
    .locals 1

    .line 621
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->menuRequest:I

    if-ne v0, p1, :cond_0

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->validatedNativeMenuReady:Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->unboundMenu:Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->waiting()V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->hud:Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->invalidate()V

    :cond_0
    return-void
.end method

.method synthetic lambda$refresh$56$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(ILjava/util/List;Ljava/util/List;Ljava/lang/String;)V
    .locals 1

    .line 626
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->menuRequest:I

    if-ne v0, p1, :cond_4

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->isShown()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 627
    if-eqz p2, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->unboundMenu:Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;

    invoke-virtual {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->party(Ljava/util/List;)V

    .line 628
    :cond_0
    if-eqz p3, :cond_1

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->unboundMenu:Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;

    invoke-virtual {p1, p3}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->bag(Ljava/util/List;)V

    .line 629
    :cond_1
    const-string p1, "Party"

    invoke-virtual {p4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_0

    :cond_2
    move-object p2, p3

    :goto_0
    if-eqz p2, :cond_3

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->validatedNativeMenuAt:J

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->validatedNativeMenuReady:Z

    goto :goto_1

    .line 630
    :cond_3
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->validatedNativeMenuReady:Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->unboundMenu:Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->waiting()V

    .line 631
    :goto_1
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->hud:Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->invalidate()V

    .line 632
    :cond_4
    return-void
.end method

.method synthetic lambda$refresh$57$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(ILjava/util/List;Ljava/util/List;I)V
    .locals 1

    .line 635
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->menuRequest:I

    if-ne v0, p1, :cond_0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->isShown()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->cloverMenu:Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;

    invoke-virtual {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->party(Ljava/util/List;)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->cloverMenu:Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;

    invoke-virtual {p1, p3}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->bag(Ljava/util/List;)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->cloverMenu:Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;

    invoke-virtual {p1, p4}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->registeredItem(I)V

    :cond_0
    return-void
.end method

.method synthetic lambda$refresh$58$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(I)V
    .locals 1

    .line 636
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->menuRequest:I

    if-ne v0, p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->cloverMenu:Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->waiting()V

    :cond_0
    return-void
.end method

.method synthetic lambda$refresh$59$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(ILjava/util/List;Ljava/util/List;Ljava/lang/String;)V
    .locals 1

    .line 642
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->menuRequest:I

    if-ne v0, p1, :cond_4

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->isShown()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 643
    if-eqz p2, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->odysseyMenu:Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;

    invoke-virtual {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->party(Ljava/util/List;)V

    .line 644
    :cond_0
    if-eqz p3, :cond_1

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->odysseyMenu:Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;

    invoke-virtual {p1, p3}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->bag(Ljava/util/List;)V

    .line 645
    :cond_1
    const-string p1, "Party"

    invoke-virtual {p4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_0

    :cond_2
    move-object p2, p3

    :goto_0
    if-eqz p2, :cond_3

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->validatedNativeMenuAt:J

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->validatedNativeMenuReady:Z

    goto :goto_1

    .line 646
    :cond_3
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->validatedNativeMenuReady:Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->odysseyMenu:Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->waiting()V

    .line 647
    :goto_1
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->hud:Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->invalidate()V

    .line 648
    :cond_4
    return-void
.end method

.method synthetic lambda$refresh$60$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(ILjava/util/List;Ljava/util/List;Ljava/lang/String;)V
    .locals 4

    .line 654
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->menuRequest:I

    if-ne v0, p1, :cond_6

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->isShown()Z

    move-result p1

    if-eqz p1, :cond_6

    .line 655
    if-eqz p2, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treMenu:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;

    invoke-virtual {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->party(Ljava/util/List;)V

    .line 656
    :cond_0
    if-eqz p3, :cond_1

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treMenu:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;

    invoke-virtual {p1, p3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->bag(Ljava/util/List;)V

    .line 657
    :cond_1
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treMenu:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p2, :cond_2

    move v2, v0

    goto :goto_0

    :cond_2
    move v2, v1

    :goto_0
    if-eqz p3, :cond_3

    move v3, v0

    goto :goto_1

    :cond_3
    move v3, v1

    :goto_1
    invoke-virtual {p1, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->availability(ZZ)V

    .line 658
    const-string p1, "Party"

    invoke-virtual {p4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    goto :goto_2

    :cond_4
    move-object p2, p3

    :goto_2
    if-eqz p2, :cond_5

    .line 659
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->validatedNativeMenuAt:J

    .line 660
    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->validatedNativeMenuReady:Z

    goto :goto_3

    .line 661
    :cond_5
    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->validatedNativeMenuReady:Z

    .line 662
    :goto_3
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->hud:Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->invalidate()V

    .line 663
    :cond_6
    return-void
.end method

.method synthetic lambda$refresh$61$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(ILjava/util/List;)V
    .locals 1

    .line 666
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->menuRequest:I

    if-ne v0, p1, :cond_0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->isShown()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crownMenu:Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;

    invoke-virtual {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->bag(Ljava/util/List;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$refresh$62$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(I)V
    .locals 1

    .line 667
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->menuRequest:I

    if-ne v0, p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crownMenu:Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->waiting()V

    :cond_0
    return-void
.end method

.method synthetic lambda$refresh$63$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(ILjava/util/List;)V
    .locals 1

    .line 668
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->menuRequest:I

    if-ne v0, p1, :cond_0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->isShown()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crownMenu:Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;

    invoke-virtual {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->party(Ljava/util/List;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$refresh$64$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(ILjava/util/List;)V
    .locals 1

    .line 672
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->menuRequest:I

    if-ne v0, p1, :cond_0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->isShown()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crownPartyMenu:Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;

    invoke-virtual {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->party(Ljava/util/List;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$refresh$65$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(I)V
    .locals 1

    .line 673
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->menuRequest:I

    if-ne v0, p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crownPartyMenu:Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->waiting()V

    :cond_0
    return-void
.end method

.method synthetic lambda$refresh$66$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(Ljava/lang/String;Ljava/util/List;I)V
    .locals 1

    .line 674
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->mode:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-direct {p0, p2, p3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->renderBag(Ljava/util/List;I)V

    :cond_0
    return-void
.end method

.method synthetic lambda$refresh$67$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(Ljava/lang/String;ILjava/util/List;)V
    .locals 1

    .line 674
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->mode:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->selected:I

    if-ne p1, p2, :cond_0

    invoke-direct {p0, p3, p2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->renderParty(Ljava/util/List;I)V

    :cond_0
    return-void
.end method

.method synthetic lambda$refresh$68$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(Ljava/lang/String;)V
    .locals 1

    .line 675
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->mode:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->status:Landroid/widget/TextView;

    const-string v0, "Waiting for a complete game RAM update..."

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crystalMenu:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crystalMenu:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->waiting()V

    goto :goto_0

    :cond_0
    const-string p1, ""

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->rendered:Ljava/lang/String;

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->body:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    :cond_1
    :goto_0
    return-void
.end method

.method synthetic lambda$renderBag$69$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(ILandroid/view/View;)V
    .locals 0

    .line 678
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->pocket:I

    const-string p1, ""

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->rendered:Ljava/lang/String;

    return-void
.end method

.method synthetic lambda$renderBag$70$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(I)V
    .locals 2

    .line 680
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->scroll:Landroid/widget/ScrollView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Landroid/widget/ScrollView;->scrollTo(II)V

    return-void
.end method

.method synthetic lambda$renderParty$71$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;Landroid/view/View;)V
    .locals 0

    .line 684
    iget p2, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->slot:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->selected:I

    const-string p2, ""

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->rendered:Ljava/lang/String;

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->title:Landroid/widget/TextView;

    iget-boolean p1, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->egg:Z

    if-eqz p1, :cond_0

    const-string p1, "Egg"

    goto :goto_0

    :cond_0
    const-string p1, "Pok\u00e9mon stats"

    :goto_0
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method synthetic lambda$renderParty$72$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(Landroid/view/View;)V
    .locals 1

    .line 685
    const/4 p1, -0x1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->selected:I

    const-string p1, ""

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->rendered:Ljava/lang/String;

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->title:Landroid/widget/TextView;

    const-string v0, "Party"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method synthetic lambda$renderParty$73$com-chimeragaming-pixelnavigator-ui-PokemonGamePages()V
    .locals 2

    .line 685
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->scroll:Landroid/widget/ScrollView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Landroid/widget/ScrollView;->scrollTo(II)V

    return-void
.end method

.method synthetic lambda$renderParty$74$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(I)V
    .locals 2

    .line 689
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->scroll:Landroid/widget/ScrollView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Landroid/widget/ScrollView;->scrollTo(II)V

    return-void
.end method

.method synthetic lambda$selectTreTarget$38$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(Ljava/lang/Exception;)V
    .locals 2

    .line 408
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->isShown()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 409
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    const-string p1, "Game menu selection is unavailable."

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    .line 410
    :goto_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "Game menu selection unavailable"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 411
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "Close"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 412
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/PopupTheme;->show(Landroid/app/Dialog;)V

    .line 413
    return-void
.end method

.method synthetic lambda$selectTreTarget$39$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;III[I)V
    .locals 9

    .line 364
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treInputFrameClient:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    if-nez v1, :cond_0

    new-instance v1, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-direct {v1}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;-><init>()V

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treInputFrameClient:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 365
    :cond_0
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treNativePixels(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;)[I

    move-result-object v8

    .line 366
    if-eqz v8, :cond_1e

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->menuRequest:I

    if-ne p2, v1, :cond_1e

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->isShown()Z

    move-result v1

    if-nez v1, :cond_1

    goto/16 :goto_9

    .line 367
    :cond_1
    move-object v1, p0

    move-object v2, p1

    move v3, p3

    move v4, p4

    move-object v5, p5

    move-object v6, v8

    move v7, p2

    invoke-direct/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->selectTrePopup(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;II[I[II)Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_2

    .line 414
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treInputPending:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 367
    return-void

    .line 368
    :cond_2
    :try_start_1
    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->BAG:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    if-ne p1, v1, :cond_3

    .line 369
    invoke-static {p5, v8, p3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->sameTreBagTarget([I[II)Z

    move-result v1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v1, :cond_3

    .line 414
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treInputPending:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 369
    return-void

    .line 370
    :cond_3
    :try_start_2
    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->SUMMARY:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    if-ne p1, v1, :cond_4

    .line 371
    invoke-static {v8}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->pageCurrentIndex([I)I

    move-result v1

    goto :goto_0

    .line 372
    :cond_4
    invoke-static {p1, v8, p4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->currentIndex(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;[II)I

    move-result v1

    .line 373
    :goto_0
    sget-object v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->SUMMARY:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    if-ne p1, v2, :cond_5

    .line 374
    invoke-static {p5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->pageCurrentIndex([I)I

    move-result p5
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eq v1, p5, :cond_5

    .line 414
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treInputPending:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 374
    return-void

    .line 375
    :cond_5
    if-gez v1, :cond_6

    .line 414
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treInputPending:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 375
    return-void

    .line 376
    :cond_6
    :try_start_3
    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treGameInput:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;

    if-nez p5, :cond_7

    new-instance p5, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;

    invoke-direct {p5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;-><init>()V

    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treGameInput:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;

    .line 377
    :cond_7
    move p5, v0

    :goto_1
    const/16 v2, 0x8

    if-ge p5, v2, :cond_17

    if-eq v1, p3, :cond_17

    .line 378
    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->menuRequest:I

    if-ne p2, v2, :cond_16

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->isShown()Z

    move-result v2

    if-nez v2, :cond_8

    goto/16 :goto_6

    .line 380
    :cond_8
    sget-object v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->PARTY:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    const/16 v3, 0x10

    if-ne p1, v2, :cond_9

    if-nez v1, :cond_9

    .line 381
    goto :goto_3

    .line 382
    :cond_9
    sget-object v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->PARTY:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    const/16 v4, 0x20

    if-ne p1, v2, :cond_a

    if-nez p3, :cond_a

    .line 383
    move v3, v4

    goto :goto_3

    .line 384
    :cond_a
    sget-object v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->SUMMARY:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    if-ne p1, v2, :cond_c

    .line 385
    if-le p3, v1, :cond_b

    goto :goto_3

    :cond_b
    move v3, v4

    goto :goto_3

    .line 386
    :cond_c
    if-le p3, v1, :cond_d

    const/16 v2, 0x80

    goto :goto_2

    :cond_d
    const/16 v2, 0x40

    :goto_2
    move v3, v2

    .line 387
    :goto_3
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treGameInput:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;

    invoke-virtual {v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->press(I)Z

    move-result v2

    if-eqz v2, :cond_15

    .line 388
    nop

    .line 389
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    const-wide/16 v4, 0x1c2

    add-long/2addr v2, v4

    .line 391
    :cond_e
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treNativePixels(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;)[I

    move-result-object v4

    .line 392
    if-eqz v4, :cond_14

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->menuRequest:I

    if-ne p2, v5, :cond_14

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->isShown()Z

    move-result v5

    if-nez v5, :cond_f

    goto :goto_5

    .line 393
    :cond_f
    sget-object v5, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->SUMMARY:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    if-ne p1, v5, :cond_10

    .line 394
    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->pageCurrentIndex([I)I

    move-result v4

    goto :goto_4

    .line 395
    :cond_10
    invoke-static {p1, v4, p4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->currentIndex(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;[II)I

    move-result v4
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 396
    :goto_4
    if-gez v4, :cond_11

    .line 414
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treInputPending:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 396
    return-void

    .line 397
    :cond_11
    if-ne v4, v1, :cond_12

    :try_start_4
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    cmp-long v5, v5, v2

    if-ltz v5, :cond_e

    .line 398
    :cond_12
    if-eq v4, v1, :cond_13

    .line 377
    add-int/lit8 p5, p5, 0x1

    move v1, v4

    goto :goto_1

    .line 398
    :cond_13
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "The game menu did not move."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 414
    :cond_14
    :goto_5
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treInputPending:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 392
    return-void

    .line 387
    :cond_15
    :try_start_5
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "The game did not accept menu navigation."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 414
    :cond_16
    :goto_6
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treInputPending:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 378
    return-void

    .line 400
    :cond_17
    if-ne v1, p3, :cond_1d

    :try_start_6
    iget p5, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->menuRequest:I

    if-ne p2, p5, :cond_1d

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->isShown()Z

    move-result p2

    if-nez p2, :cond_18

    goto :goto_8

    .line 401
    :cond_18
    sget-object p2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->SUMMARY:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    if-ne p1, p2, :cond_19

    .line 414
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treInputPending:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 401
    return-void

    .line 402
    :cond_19
    :try_start_7
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treNativePixels(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;)[I

    move-result-object p2

    .line 403
    if-eqz p2, :cond_1c

    invoke-static {p1, p2, p4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->currentIndex(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;[II)I

    move-result p1

    if-eq p1, p3, :cond_1a

    goto :goto_7

    .line 404
    :cond_1a
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treGameInput:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->press(I)Z

    move-result p1

    if-eqz p1, :cond_1b

    .line 414
    goto :goto_a

    .line 405
    :cond_1b
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "The game did not accept that selection."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_0
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 414
    :cond_1c
    :goto_7
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treInputPending:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 403
    return-void

    .line 414
    :cond_1d
    :goto_8
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treInputPending:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 400
    return-void

    .line 414
    :cond_1e
    :goto_9
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treInputPending:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 366
    return-void

    .line 414
    :catchall_0
    move-exception p1

    goto :goto_b

    .line 406
    :catch_0
    move-exception p1

    .line 407
    :try_start_8
    new-instance p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda73;

    invoke-direct {p2, p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda73;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;Ljava/lang/Exception;)V

    invoke-virtual {p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->post(Ljava/lang/Runnable;)Z
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 414
    :goto_a
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treInputPending:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 415
    return-void

    .line 414
    :goto_b
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treInputPending:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p2, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    throw p1
.end method

.method synthetic lambda$sendTreButtons$34$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(I)V
    .locals 1

    .line 263
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->menuRequest:I

    if-ne p1, v0, :cond_0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->isShown()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->closeTreMenu()V

    :cond_0
    return-void
.end method

.method synthetic lambda$sendTreButtons$35$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(I)V
    .locals 1

    .line 268
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->menuRequest:I

    if-ne p1, v0, :cond_0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->isShown()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->closeTreMenu()V

    :cond_0
    return-void
.end method

.method synthetic lambda$sendTreButtons$36$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(Ljava/lang/Exception;)V
    .locals 2

    .line 271
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->isShown()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 272
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    const-string p1, "Game input is unavailable."

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    .line 273
    :goto_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "Game input unavailable"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 274
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "Close"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 275
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/PopupTheme;->show(Landroid/app/Dialog;)V

    .line 276
    return-void
.end method

.method synthetic lambda$sendTreButtons$37$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(ILcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;[I)V
    .locals 6

    .line 248
    const/4 v0, 0x0

    :try_start_0
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->menuRequest:I

    if-ne p1, v1, :cond_a

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->isShown()Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_2

    .line 249
    :cond_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treInputFrameClient:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    if-nez v1, :cond_1

    new-instance v1, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-direct {v1}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;-><init>()V

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treInputFrameClient:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 250
    :cond_1
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treInputFrameClient:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame;->capture(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;

    move-result-object v1

    .line 251
    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame;->renderArgb(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;)[I

    move-result-object v2

    .line 252
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treInputFrameClient:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector;->callback2(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)J

    move-result-wide v3

    .line 253
    invoke-static {v1, v3, v4, v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector;->detect(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;J[I)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    move-result-object v1

    .line 254
    if-ne v1, p2, :cond_9

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->menuRequest:I

    if-ne p1, v1, :cond_9

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->isShown()Z

    move-result v1

    if-nez v1, :cond_2

    goto/16 :goto_1

    .line 255
    :cond_2
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treGameInput:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;

    if-nez v1, :cond_3

    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;

    invoke-direct {v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;-><init>()V

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treGameInput:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;

    .line 256
    :cond_3
    aget v1, p3, v0

    const/4 v5, 0x2

    if-ne v1, v5, :cond_5

    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->BAG:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    if-eq p2, v1, :cond_4

    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->PARTY:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    if-ne p2, v1, :cond_5

    :cond_4
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treMenu:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;

    .line 259
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->partyCount()I

    move-result v1

    invoke-static {p2, v2, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->currentIndex(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;[II)I

    move-result v1

    if-ltz v1, :cond_5

    const/4 v1, 0x1

    goto :goto_0

    :cond_5
    move v1, v0

    .line 260
    :goto_0
    if-eqz v1, :cond_7

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treLauncher:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;

    if-eqz v2, :cond_7

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treLauncher:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->isOwned()Z

    move-result v2

    if-eqz v2, :cond_7

    .line 261
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treLauncher:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->closeOwned()Z

    move-result p2

    if-eqz p2, :cond_6

    .line 263
    new-instance p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda10;

    invoke-direct {p2, p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda10;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;I)V

    invoke-virtual {p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 277
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treInputPending:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 264
    return-void

    .line 262
    :cond_6
    :try_start_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "The game menu did not close."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 266
    :cond_7
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treGameInput:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;

    invoke-virtual {v2, p3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->pressSequence([I)Z

    move-result p3

    if-eqz p3, :cond_8

    .line 267
    if-eqz v1, :cond_b

    invoke-direct {p0, p2, v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treRootMenuExited(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;J)Z

    move-result p2

    if-eqz p2, :cond_b

    .line 268
    new-instance p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda11;

    invoke-direct {p2, p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda11;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;I)V

    invoke-virtual {p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->post(Ljava/lang/Runnable;)Z

    goto :goto_3

    .line 266
    :cond_8
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "The game did not accept that button press."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 277
    :cond_9
    :goto_1
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treInputPending:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 254
    return-void

    .line 277
    :cond_a
    :goto_2
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treInputPending:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 248
    return-void

    .line 277
    :catchall_0
    move-exception p1

    goto :goto_4

    .line 269
    :catch_0
    move-exception p1

    .line 270
    :try_start_2
    new-instance p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda12;

    invoke-direct {p2, p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda12;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;Ljava/lang/Exception;)V

    invoke-virtual {p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->post(Ljava/lang/Runnable;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 277
    :cond_b
    :goto_3
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treInputPending:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 278
    return-void

    .line 277
    :goto_4
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treInputPending:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p2, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    throw p1
.end method

.method protected onAttachedToWindow()V
    .locals 8

    .line 544
    invoke-super {p0}, Landroid/widget/FrameLayout;->onAttachedToWindow()V

    .line 545
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->reader:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;

    if-eqz v0, :cond_2

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor()Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda1;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crystalMenu:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->monomythMenu:Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const-wide/16 v3, 0xa0

    goto :goto_1

    :cond_1
    :goto_0
    const-wide/16 v3, 0x10

    :goto_1
    move-wide v5, v3

    sget-object v7, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x0

    invoke-interface/range {v1 .. v7}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleWithFixedDelay(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    .line 546
    :cond_2
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 4

    .line 584
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->validatedNativeMenuReady:Z

    .line 585
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treFramePoll:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 586
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treFrameStream:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treFrameStream:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream;->cancelPending()V

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treFrameStream:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream;

    .line 587
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treMenu:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treMenu:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;

    sget-object v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->OTHER:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    invoke-virtual {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->live(Landroid/graphics/Bitmap;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;)V

    .line 588
    :cond_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treFrameWorker:Ljava/util/concurrent/ExecutorService;

    if-eqz v0, :cond_2

    .line 589
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treFrameWorker:Ljava/util/concurrent/ExecutorService;

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treFrameWorker:Ljava/util/concurrent/ExecutorService;

    .line 590
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treFrameClient:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treFrameClient:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 591
    new-instance v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda18;

    invoke-direct {v3, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda18;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V

    invoke-interface {v0, v3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 592
    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 594
    :cond_2
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treInputWorker:Ljava/util/concurrent/ExecutorService;

    if-eqz v0, :cond_3

    .line 595
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treInputWorker:Ljava/util/concurrent/ExecutorService;

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treInputWorker:Ljava/util/concurrent/ExecutorService;

    .line 596
    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda19;

    invoke-direct {v2, p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda19;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;)V

    invoke-interface {v0, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 601
    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 603
    :cond_3
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda20;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda20;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ScheduledExecutorService;->execute(Ljava/lang/Runnable;)V

    invoke-interface {v0}, Ljava/util/concurrent/ScheduledExecutorService;->shutdown()V

    .line 604
    :cond_4
    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V

    .line 605
    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 2

    .line 443
    invoke-super/range {p0 .. p5}, Landroid/widget/FrameLayout;->onLayout(ZIIII)V

    .line 444
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crystalMenu:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->unboundMenu:Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->cloverMenu:Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->odysseyMenu:Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crownMenu:Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treMenu:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->monomythMenu:Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;

    if-eqz p1, :cond_8

    .line 445
    :cond_0
    :try_start_0
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->hud:Landroid/view/ViewGroup;

    const-string p2, "contentRect"

    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Rect;

    .line 446
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->hud:Landroid/view/ViewGroup;

    const-string p3, "layout"

    invoke-static {p2, p3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    const-string p3, "getStatus"

    invoke-static {p2, p3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/graphics/RectF;

    invoke-direct {p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->art(Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object p2

    .line 447
    iget p2, p2, Landroid/graphics/RectF;->bottom:F

    iget p1, p1, Landroid/graphics/Rect;->top:I

    int-to-float p1, p1

    sub-float/2addr p2, p1

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p1

    const/4 p2, 0x0

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    const/high16 p3, 0x40c00000    # 6.0f

    invoke-direct {p0, p3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->dp(F)I

    move-result p4

    add-int/2addr p1, p4

    .line 448
    iget-object p4, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crystalMenu:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;

    if-eqz p4, :cond_1

    iget-object p4, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crystalMenu:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;

    goto :goto_0

    :cond_1
    iget-object p4, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->unboundMenu:Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;

    if-eqz p4, :cond_2

    iget-object p4, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->unboundMenu:Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;

    goto :goto_0

    :cond_2
    iget-object p4, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->cloverMenu:Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;

    if-eqz p4, :cond_3

    iget-object p4, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->cloverMenu:Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;

    goto :goto_0

    :cond_3
    iget-object p4, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->odysseyMenu:Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;

    if-eqz p4, :cond_4

    iget-object p4, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->odysseyMenu:Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;

    goto :goto_0

    :cond_4
    iget-object p4, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crownMenu:Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;

    if-eqz p4, :cond_5

    iget-object p4, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crownMenu:Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;

    goto :goto_0

    :cond_5
    iget-object p4, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treMenu:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;

    if-eqz p4, :cond_6

    iget-object p4, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treMenu:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;

    goto :goto_0

    :cond_6
    iget-object p4, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->monomythMenu:Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;

    .line 449
    :goto_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->getWidth()I

    move-result p5

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->getHeight()I

    move-result v0

    invoke-direct {p0, p3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->dp(F)I

    move-result v1

    sub-int/2addr v0, v1

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {p4, p2, p1, p5, v0}, Landroid/view/View;->layout(IIII)V

    .line 450
    iget-object p4, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crownPartyMenu:Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;

    if-eqz p4, :cond_7

    iget-object p4, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crownPartyMenu:Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->getWidth()I

    move-result p5

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->getHeight()I

    move-result v0

    invoke-direct {p0, p3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->dp(F)I

    move-result p3

    sub-int/2addr v0, p3

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p3

    invoke-virtual {p4, p2, p1, p5, p3}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->layout(IIII)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 451
    :cond_7
    nop

    .line 452
    :cond_8
    return-void

    .line 451
    :catch_0
    move-exception p1

    new-instance p2, Ljava/lang/IllegalStateException;

    const-string p3, "Native menu layout unavailable"

    invoke-direct {p2, p3, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2
.end method

.method protected onVisibilityChanged(Landroid/view/View;I)V
    .locals 1

    .line 579
    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->onVisibilityChanged(Landroid/view/View;I)V

    .line 580
    if-eqz p2, :cond_1

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->validatedNativeMenuReady:Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treFrameStream:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treFrameStream:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream;->cancelPending()V

    :cond_0
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treMenu:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treMenu:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;

    const/4 p2, 0x0

    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->OTHER:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    invoke-virtual {p1, p2, v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->live(Landroid/graphics/Bitmap;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;)V

    goto :goto_0

    .line 581
    :cond_1
    const-wide/16 p1, 0x0

    iput-wide p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treFrameRequestAt:J

    .line 582
    :cond_2
    :goto_0
    return-void
.end method

.method shoulderButtons()Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 516
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->monomythMenu:Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crownMenu:Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->mode:Ljava/lang/String;

    const-string v2, "Bag"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->hud:Landroid/view/ViewGroup;

    const-string v2, "activeTab"

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->tabs:[Ljava/lang/Object;

    aget-object v2, v2, v1

    if-ne v0, v2, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method public show(Ljava/lang/String;I)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 529
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->validatedNativeMenuReady:Z

    .line 530
    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treFrameRequestAt:J

    .line 531
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treFrameStream:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treFrameStream:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream;->cancelPending()V

    .line 532
    :cond_0
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->mode:Ljava/lang/String;

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->selected:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->controllerRow:I

    const-string v1, ""

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->rendered:Ljava/lang/String;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->title:Landroid/widget/TextView;

    const-string v3, "Party"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    if-ltz p2, :cond_1

    const-string v1, "Pok\u00e9mon stats"

    goto :goto_0

    :cond_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->status:Landroid/widget/TextView;

    const-string v2, "Reading game RAM..."

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->pocketScroll:Landroid/widget/HorizontalScrollView;

    const-string v2, "Bag"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/16 v5, 0x8

    if-eqz v4, :cond_2

    move v4, v0

    goto :goto_1

    :cond_2
    move v4, v5

    :goto_1
    invoke-virtual {v1, v4}, Landroid/widget/HorizontalScrollView;->setVisibility(I)V

    .line 533
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crystalMenu:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crystalMenu:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;

    invoke-virtual {v1, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->show(Ljava/lang/String;I)V

    .line 534
    :cond_3
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->unboundMenu:Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;

    if-eqz v1, :cond_4

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->unboundMenu:Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;

    invoke-virtual {v1, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->show(Ljava/lang/String;I)V

    .line 535
    :cond_4
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->cloverMenu:Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;

    if-eqz v1, :cond_5

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->cloverMenu:Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;

    invoke-virtual {v1, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->show(Ljava/lang/String;I)V

    .line 536
    :cond_5
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->odysseyMenu:Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;

    if-eqz v1, :cond_6

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->odysseyMenu:Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;

    invoke-virtual {v1, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->show(Ljava/lang/String;I)V

    .line 537
    :cond_6
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->monomythMenu:Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;

    if-eqz v1, :cond_7

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->monomythMenu:Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;

    invoke-virtual {v1, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->show(Ljava/lang/String;I)V

    .line 538
    :cond_7
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treMenu:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;

    if-eqz v1, :cond_8

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treMenu:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;

    const/4 v4, 0x0

    sget-object v6, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->OTHER:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    invoke-virtual {v1, v4, v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->live(Landroid/graphics/Bitmap;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->treMenu:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;

    invoke-virtual {v1, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->show(Ljava/lang/String;I)V

    .line 539
    :cond_8
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crownMenu:Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;

    if-eqz v1, :cond_e

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crownMenu:Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;

    if-eqz v1, :cond_9

    move v3, v0

    goto :goto_2

    :cond_9
    move v3, v5

    :goto_2
    invoke-virtual {v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->setVisibility(I)V

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crownPartyMenu:Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;

    if-eqz p1, :cond_a

    move v3, v0

    goto :goto_3

    :cond_a
    move v3, v5

    :goto_3
    invoke-virtual {v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->setVisibility(I)V

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->column:Landroid/widget/LinearLayout;

    if-nez v1, :cond_c

    if-eqz p1, :cond_b

    goto :goto_4

    :cond_b
    move v5, v0

    :cond_c
    :goto_4
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setVisibility(I)V

    if-eqz v1, :cond_d

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crownMenu:Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->show()V

    :cond_d
    if-eqz p1, :cond_e

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->crownPartyMenu:Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;

    invoke-virtual {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->show(I)V

    .line 540
    :cond_e
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->menuRequest:I

    const/4 p2, 0x1

    add-int/2addr p1, p2

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->menuRequest:I

    .line 541
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->hud:Landroid/view/ViewGroup;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->tabs:[Ljava/lang/Object;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "showTab"

    invoke-virtual {p1, v2, v1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->hud:Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->tabs:[Ljava/lang/Object;

    aget-object v0, v1, v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->hud:Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->requestFocus()Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->hud:Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->invalidate()V

    .line 542
    return-void
.end method
