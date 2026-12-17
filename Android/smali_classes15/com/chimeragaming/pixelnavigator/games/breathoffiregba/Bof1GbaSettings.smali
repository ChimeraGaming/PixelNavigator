.class public final Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaSettings;
.super Ljava/lang/Object;
.source "Bof1GbaSettings.java"


# static fields
.field private static final WORKER:Ljava/util/concurrent/ExecutorService;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 18
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaSettings;->WORKER:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static attach(Ljava/lang/Object;Landroid/widget/LinearLayout;)V
    .locals 16

    .line 22
    move-object/from16 v0, p0

    move-object/from16 v9, p1

    :try_start_0
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "game"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 23
    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 24
    const-string v3, "breath_of_fire_gba"

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "getId"

    const/4 v6, 0x0

    new-array v7, v6, [Ljava/lang/Class;

    invoke-virtual {v4, v5, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    new-array v5, v6, [Ljava/lang/Object;

    invoke-virtual {v4, v1, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    .line 25
    :cond_0
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v3, "gameSettingSwitch"

    const-class v4, Ljava/lang/String;

    const-class v5, Ljava/lang/String;

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v4, v5, v7}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 26
    invoke-virtual {v1, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 27
    const-string v3, "Entrance / exit labels (E)"

    const-string v4, "show_entrances"

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    filled-new-array {v3, v4, v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/Switch;

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 28
    invoke-virtual/range {p1 .. p1}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v10

    .line 29
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, v10}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v1, "Create DrWarp ROM copy"

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 30
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaSettings$$ExternalSyntheticLambda7;

    invoke-direct {v1, v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaSettings$$ExternalSyntheticLambda7;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 31
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const v1, -0x333334

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 32
    const-string v1, "Experimental exploration. Create a patched copy, then select it for this game. GBA destinations differ from SNES DrWarp codes."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 33
    new-instance v0, Landroid/widget/Switch;

    invoke-direct {v0, v10}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    const-string v1, "DrWarp"

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setText(Ljava/lang/CharSequence;)V

    const v1, -0x111112

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setTextColor(I)V

    .line 34
    const-string v2, "pixelnavigator_settings"

    invoke-virtual {v10, v2, v6}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "game.breath_of_fire_gba.drwarp"

    invoke-interface {v2, v3, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/Switch;->setChecked(Z)V

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 35
    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const v2, -0x663334

    invoke-virtual {v11, v2}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 36
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaSettings$$ExternalSyntheticLambda8;

    invoke-direct {v2, v10, v9, v11, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaSettings$$ExternalSyntheticLambda8;-><init>(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/Switch;)V

    invoke-virtual {v0, v2}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 39
    new-instance v2, Landroid/widget/EditText;

    invoke-direct {v2, v10}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const-string v0, "GBA destination (0-495)"

    invoke-virtual {v2, v0}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    const-string v0, "390"

    invoke-virtual {v2, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const/4 v0, 0x2

    invoke-virtual {v2, v0}, Landroid/widget/EditText;->setInputType(I)V

    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setTextColor(I)V

    invoke-virtual {v9, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 40
    new-instance v3, Landroid/widget/Button;

    invoke-direct {v3, v10}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v4, "Choose destination"

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v9, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 41
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaSettings$$ExternalSyntheticLambda9;

    invoke-direct {v4, v10, v2, v11}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaSettings$$ExternalSyntheticLambda9;-><init>(Landroid/content/Context;Landroid/widget/EditText;Landroid/widget/TextView;)V

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 58
    new-instance v3, Landroid/widget/CheckBox;

    invoke-direct {v3, v10}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    const-string v4, "Custom position"

    invoke-virtual {v3, v4}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v3, v1}, Landroid/widget/CheckBox;->setTextColor(I)V

    invoke-virtual {v9, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 59
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 60
    new-instance v5, Landroid/widget/EditText;

    invoke-direct {v5, v10}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    new-instance v7, Landroid/widget/EditText;

    invoke-direct {v7, v10}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const-string v8, "X (0-8191)"

    invoke-virtual {v5, v8}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    const-string v8, "Y (0-65535)"

    invoke-virtual {v7, v8}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 61
    filled-new-array {v5, v7}, [Landroid/widget/EditText;

    move-result-object v8

    move v12, v6

    :goto_0
    const/high16 v13, 0x3f800000    # 1.0f

    const/4 v14, -0x2

    if-ge v12, v0, :cond_1

    aget-object v15, v8, v12

    invoke-virtual {v15, v0}, Landroid/widget/EditText;->setInputType(I)V

    invoke-virtual {v15, v1}, Landroid/widget/EditText;->setTextColor(I)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v6, v14, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v15, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v12, v12, 0x1

    const/4 v0, 0x2

    goto :goto_0

    .line 62
    :cond_1
    const/16 v0, 0x8

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    invoke-virtual {v9, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaSettings$$ExternalSyntheticLambda10;

    invoke-direct {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaSettings$$ExternalSyntheticLambda10;-><init>(Landroid/widget/LinearLayout;)V

    invoke-virtual {v3, v0}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 63
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    new-instance v12, Landroid/widget/Button;

    invoke-direct {v12, v10}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    new-instance v15, Landroid/widget/Button;

    invoke-direct {v15, v10}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v1, "Warp"

    invoke-virtual {v12, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const-string v1, "Return"

    invoke-virtual {v15, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v6, v14, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v12, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v6, v14, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v15, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 64
    new-instance v13, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaSettings$$ExternalSyntheticLambda11;

    move-object v0, v13

    move-object v1, v2

    move-object v2, v3

    move-object v3, v5

    move-object v4, v7

    move-object v5, v10

    move-object v6, v12

    move-object/from16 v7, p1

    move-object v8, v11

    invoke-direct/range {v0 .. v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaSettings$$ExternalSyntheticLambda11;-><init>(Landroid/widget/EditText;Landroid/widget/CheckBox;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/Context;Landroid/widget/Button;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    invoke-virtual {v12, v13}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 69
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaSettings$$ExternalSyntheticLambda12;

    invoke-direct {v0, v10, v9, v11}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaSettings$$ExternalSyntheticLambda12;-><init>(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    invoke-virtual {v15, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_0

    .line 70
    nop

    .line 71
    return-void

    .line 70
    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "BOF1 map settings could not be created"

    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method static synthetic lambda$attach$0(Landroid/content/Context;Landroid/view/View;)V
    .locals 1

    .line 30
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarpPatchActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method static synthetic lambda$attach$1(Landroid/widget/TextView;Ljava/lang/String;Landroid/content/Context;Landroid/widget/Switch;)V
    .locals 0

    .line 37
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string p0, "pixelnavigator_settings"

    const/4 p1, 0x0

    invoke-virtual {p2, p0, p1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string p2, "game.breath_of_fire_gba.drwarp"

    invoke-interface {p0, p2, p1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    invoke-virtual {p3}, Landroid/widget/Switch;->isChecked()Z

    move-result p1

    if-eq p1, p0, :cond_0

    invoke-virtual {p3, p0}, Landroid/widget/Switch;->setChecked(Z)V

    :cond_0
    return-void
.end method

.method static synthetic lambda$attach$10(Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 0

    .line 69
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic lambda$attach$11(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V
    .locals 1

    .line 69
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->restore(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaSettings$$ExternalSyntheticLambda4;

    invoke-direct {v0, p2, p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaSettings$$ExternalSyntheticLambda4;-><init>(Landroid/widget/TextView;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method static synthetic lambda$attach$12(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/view/View;)V
    .locals 1

    .line 69
    sget-object p3, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaSettings;->WORKER:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaSettings$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaSettings$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    invoke-interface {p3, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic lambda$attach$2(Landroid/content/Context;ZLandroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/Switch;)V
    .locals 1

    .line 37
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->setEnabled(Landroid/content/Context;Z)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaSettings$$ExternalSyntheticLambda1;

    invoke-direct {v0, p3, p1, p0, p4}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaSettings$$ExternalSyntheticLambda1;-><init>(Landroid/widget/TextView;Ljava/lang/String;Landroid/content/Context;Landroid/widget/Switch;)V

    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->post(Ljava/lang/Runnable;)Z

    .line 38
    return-void
.end method

.method static synthetic lambda$attach$3(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/Switch;Landroid/widget/CompoundButton;Z)V
    .locals 7

    .line 36
    sget-object p4, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaSettings;->WORKER:Ljava/util/concurrent/ExecutorService;

    new-instance v6, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaSettings$$ExternalSyntheticLambda3;

    move-object v0, v6

    move-object v1, p0

    move v2, p5

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaSettings$$ExternalSyntheticLambda3;-><init>(Landroid/content/Context;ZLandroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/Switch;)V

    invoke-interface {p4, v6}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic lambda$attach$4(Landroid/widget/EditText;Landroid/widget/ArrayAdapter;Landroid/widget/TextView;Landroid/app/AlertDialog;Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    .line 55
    invoke-virtual {p1, p6}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/lang/String;

    const/4 p5, 0x0

    const/4 p7, 0x3

    invoke-virtual {p4, p5, p7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p0, p4}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p6}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " selected. Tap Warp to travel."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p3}, Landroid/app/AlertDialog;->dismiss()V

    return-void
.end method

.method static synthetic lambda$attach$5(Landroid/content/Context;Landroid/widget/EditText;Landroid/widget/TextView;Landroid/view/View;)V
    .locals 6

    .line 42
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    .line 43
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 44
    const/16 v1, 0x186

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->label(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 45
    const/4 v2, 0x0

    :goto_0
    const/16 v3, 0x1f0

    if-ge v2, v3, :cond_1

    .line 46
    if-ne v2, v1, :cond_0

    goto :goto_1

    .line 47
    :cond_0
    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->label(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p3, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 45
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 49
    :cond_1
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 50
    new-instance v1, Landroid/widget/EditText;

    invoke-direct {v1, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const-string v2, "Search location or map number"

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 51
    new-instance v2, Landroid/widget/ListView;

    invoke-direct {v2, p0}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v4, v4

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float/2addr v4, v5

    float-to-int v4, v4

    const/4 v5, -0x1

    invoke-direct {v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 52
    new-instance v3, Landroid/widget/ArrayAdapter;

    const v4, 0x1090003

    invoke-direct {v3, p0, v4, p3}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    invoke-virtual {v2, v3}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 53
    new-instance p3, Landroid/app/AlertDialog$Builder;

    invoke-direct {p3, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string p0, "GBA teleport destination"

    invoke-virtual {p3, p0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string p3, "Cancel"

    const/4 v0, 0x0

    invoke-virtual {p0, p3, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    .line 54
    new-instance p3, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaSettings$1;

    invoke-direct {p3, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaSettings$1;-><init>(Landroid/widget/ArrayAdapter;)V

    invoke-virtual {v1, p3}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 55
    new-instance p3, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaSettings$$ExternalSyntheticLambda6;

    invoke-direct {p3, p1, v3, p2, p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaSettings$$ExternalSyntheticLambda6;-><init>(Landroid/widget/EditText;Landroid/widget/ArrayAdapter;Landroid/widget/TextView;Landroid/app/AlertDialog;)V

    invoke-virtual {v2, p3}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    invoke-virtual {p0}, Landroid/app/AlertDialog;->show()V

    .line 56
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/PopupTheme;->apply(Landroid/app/Dialog;)V

    .line 57
    return-void
.end method

.method static synthetic lambda$attach$6(Landroid/widget/LinearLayout;Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 62
    if-eqz p2, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    :goto_0
    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method

.method static synthetic lambda$attach$7(Landroid/widget/TextView;Ljava/lang/String;Landroid/widget/Button;)V
    .locals 0

    .line 66
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p0, 0x1

    invoke-virtual {p2, p0}, Landroid/widget/Button;->setEnabled(Z)V

    return-void
.end method

.method static synthetic lambda$attach$8(Landroid/content/Context;I[ILandroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/Button;)V
    .locals 2

    .line 66
    const/4 v0, 0x0

    aget v0, p2, v0

    const/4 v1, 0x1

    aget p2, p2, v1

    invoke-static {p0, p1, v0, p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->warp(Landroid/content/Context;III)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaSettings$$ExternalSyntheticLambda5;

    invoke-direct {p1, p4, p0, p5}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaSettings$$ExternalSyntheticLambda5;-><init>(Landroid/widget/TextView;Ljava/lang/String;Landroid/widget/Button;)V

    invoke-virtual {p3, p1}, Landroid/widget/LinearLayout;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method static synthetic lambda$attach$9(Landroid/widget/EditText;Landroid/widget/CheckBox;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/Context;Landroid/widget/Button;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/view/View;)V
    .locals 7

    .line 65
    :try_start_0
    invoke-virtual {p0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    invoke-virtual {p3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    filled-new-array {p0, p1}, [I

    move-result-object p0

    goto :goto_0

    :cond_0
    invoke-static {p4, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->entry(Landroid/content/Context;I)[I

    move-result-object p0

    :goto_0
    move-object v3, p0

    .line 66
    const/4 p0, 0x0

    invoke-virtual {p5, p0}, Landroid/widget/Button;->setEnabled(Z)V

    sget-object p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaSettings;->WORKER:Ljava/util/concurrent/ExecutorService;

    new-instance p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaSettings$$ExternalSyntheticLambda2;

    move-object v0, p1

    move-object v1, p4

    move-object v4, p6

    move-object v5, p7

    move-object v6, p5

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaSettings$$ExternalSyntheticLambda2;-><init>(Landroid/content/Context;I[ILandroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/Button;)V

    invoke-interface {p0, p1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 67
    goto :goto_2

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_1

    const-string p0, "Choose a valid destination"

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    :goto_1
    invoke-virtual {p7, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 68
    :goto_2
    return-void
.end method
