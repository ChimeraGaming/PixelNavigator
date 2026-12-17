.class Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$2;
.super Landroid/widget/BaseAdapter;
.source "RetroAchievementsView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->render(Landroid/app/Activity;Lorg/json/JSONObject;Landroid/widget/ListView;Landroid/widget/TextView;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$items:Lorg/json/JSONArray;


# direct methods
.method constructor <init>(Lorg/json/JSONArray;Landroid/app/Activity;)V
    .locals 0

    .line 96
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$2;->val$items:Lorg/json/JSONArray;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$2;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 96
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$2;->val$items:Lorg/json/JSONArray;

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 96
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$2;->val$items:Lorg/json/JSONArray;

    invoke-virtual {v0, p1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    .line 96
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$2;->val$items:Lorg/json/JSONArray;

    invoke-virtual {v0, p1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "id"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v0

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 17

    .line 97
    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p2

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$2;->val$items:Lorg/json/JSONArray;

    invoke-virtual {v3, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    instance-of v4, v2, Landroid/widget/LinearLayout;

    if-eqz v4, :cond_0

    check-cast v2, Landroid/widget/LinearLayout;

    goto :goto_0

    :cond_0
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$2;->val$activity:Landroid/app/Activity;

    invoke-direct {v2, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    :goto_0
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->removeAllViews()V

    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v5, 0x10

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/4 v5, 0x2

    rem-int/2addr v1, v5

    if-nez v1, :cond_1

    const v1, -0xd9d9da

    goto :goto_1

    :cond_1
    const v1, -0xdfdfe0

    :goto_1
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$2;->val$activity:Landroid/app/Activity;

    const/16 v6, 0x8

    invoke-static {v1, v6}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->access$000(Landroid/content/Context;I)I

    move-result v1

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$2;->val$activity:Landroid/app/Activity;

    invoke-static {v7, v6}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->access$000(Landroid/content/Context;I)I

    move-result v7

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$2;->val$activity:Landroid/app/Activity;

    invoke-static {v8, v6}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->access$000(Landroid/content/Context;I)I

    move-result v8

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$2;->val$activity:Landroid/app/Activity;

    invoke-static {v9, v6}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->access$000(Landroid/content/Context;I)I

    move-result v9

    invoke-virtual {v2, v1, v7, v8, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$2;->val$activity:Landroid/app/Activity;

    const/16 v7, 0x50

    invoke-static {v1, v7}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->access$000(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 98
    new-instance v1, Landroid/widget/ImageView;

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$2;->val$activity:Landroid/app/Activity;

    invoke-direct {v1, v7}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    sget-object v7, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v1, v7}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "title"

    invoke-virtual {v3, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, " badge"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    new-instance v7, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v7}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v9, -0xe8e8e9

    invoke-virtual {v7, v9}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$2;->val$activity:Landroid/app/Activity;

    const/4 v10, 0x1

    invoke-static {v9, v10}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->access$000(Landroid/content/Context;I)I

    move-result v9

    const-string v11, "hardcore"

    invoke-virtual {v3, v11}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v12

    const/16 v13, -0x3400

    if-eqz v12, :cond_2

    move v12, v13

    goto :goto_2

    :cond_2
    const v12, -0x5f5f60

    :goto_2
    invoke-virtual {v7, v9, v12}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v1, v7}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$2;->val$activity:Landroid/app/Activity;

    invoke-static {v7, v5}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->access$000(Landroid/content/Context;I)I

    move-result v7

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$2;->val$activity:Landroid/app/Activity;

    invoke-static {v9, v5}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->access$000(Landroid/content/Context;I)I

    move-result v9

    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$2;->val$activity:Landroid/app/Activity;

    invoke-static {v12, v5}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->access$000(Landroid/content/Context;I)I

    move-result v12

    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$2;->val$activity:Landroid/app/Activity;

    invoke-static {v14, v5}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->access$000(Landroid/content/Context;I)I

    move-result v14

    invoke-virtual {v1, v7, v9, v12, v14}, Landroid/widget/ImageView;->setPadding(IIII)V

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$2;->val$activity:Landroid/app/Activity;

    const/16 v12, 0x38

    invoke-static {v9, v12}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->access$000(Landroid/content/Context;I)I

    move-result v9

    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$2;->val$activity:Landroid/app/Activity;

    invoke-static {v14, v12}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->access$000(Landroid/content/Context;I)I

    move-result v12

    invoke-direct {v7, v9, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$2;->val$activity:Landroid/app/Activity;

    const-string v9, "badge"

    invoke-virtual {v3, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v12, "unlocked"

    invoke-virtual {v3, v12}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v14

    invoke-static {v7, v1, v9, v14}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$Badges;->bind(Landroid/app/Activity;Landroid/widget/ImageView;Ljava/lang/String;Z)V

    .line 99
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$2;->val$activity:Landroid/app/Activity;

    invoke-direct {v1, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$2;->val$activity:Landroid/app/Activity;

    const/16 v9, 0xa

    invoke-static {v7, v9}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->access$000(Landroid/content/Context;I)I

    move-result v7

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$2;->val$activity:Landroid/app/Activity;

    invoke-static {v9, v6}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->access$000(Landroid/content/Context;I)I

    move-result v6

    invoke-virtual {v1, v7, v4, v6, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v9, -0x2

    invoke-direct {v6, v4, v9, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v3, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "  ("

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "points"

    invoke-virtual {v3, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ")"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v14, "retroPoints"

    const/4 v15, -0x1

    invoke-virtual {v3, v14, v15}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v16

    const-string v15, " ("

    const-string v9, ""

    if-ltz v16, :cond_3

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v3, v14}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v14

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    goto :goto_3

    :cond_3
    move-object v8, v9

    :goto_3
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Landroid/text/SpannableString;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v8, v10}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    new-instance v10, Landroid/text/style/ForegroundColorSpan;

    invoke-direct {v10, v13}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v14

    invoke-virtual {v8, v10, v4, v14, v4}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    new-instance v10, Landroid/text/style/ForegroundColorSpan;

    const v14, -0xe56001

    invoke-direct {v10, v14}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v14

    invoke-virtual {v8}, Landroid/text/SpannableString;->length()I

    move-result v13

    invoke-virtual {v8, v10, v14, v13, v4}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    const/16 v10, 0x28

    invoke-virtual {v7, v10}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v13

    if-le v13, v5, :cond_4

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v5

    invoke-virtual {v7, v10}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v6

    add-int/2addr v5, v6

    new-instance v6, Landroid/text/style/ForegroundColorSpan;

    const v7, -0x333334

    invoke-direct {v6, v7}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v8}, Landroid/text/SpannableString;->length()I

    move-result v7

    invoke-virtual {v8, v6, v5, v7, v4}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    :cond_4
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$2;->val$activity:Landroid/app/Activity;

    const/16 v6, 0xe

    const/16 v7, -0x3400

    invoke-static {v5, v9, v6, v7}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->access$100(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$2;->val$activity:Landroid/app/Activity;

    const-string v6, "description"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/16 v7, 0xc

    const v8, -0xe56001

    invoke-static {v5, v6, v7, v8}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->access$100(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v3, v11}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_5

    const-string v5, "Unlocked in Hardcore"

    goto :goto_4

    :cond_5
    invoke-virtual {v3, v12}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_6

    const-string v5, "Unlocked"

    goto :goto_4

    :cond_6
    const-string v5, "Locked"

    :goto_4
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$2;->val$activity:Landroid/app/Activity;

    invoke-virtual {v3, v12}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_7

    const v7, -0xc2236f

    goto :goto_5

    :cond_7
    const v7, -0x555556

    :goto_5
    const/16 v8, 0xb

    invoke-static {v6, v5, v8, v7}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->access$100(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v5

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$2;->val$activity:Landroid/app/Activity;

    const/4 v7, 0x4

    invoke-static {v6, v7}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->access$000(Landroid/content/Context;I)I

    move-result v6

    invoke-virtual {v5, v4, v6, v4, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 100
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$2;->val$activity:Landroid/app/Activity;

    invoke-direct {v1, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x1

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v5, 0x11

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$2;->val$activity:Landroid/app/Activity;

    const/16 v9, 0xe6

    invoke-static {v6, v9}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->access$000(Landroid/content/Context;I)I

    move-result v6

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$2;->val$activity:Landroid/app/Activity;

    invoke-virtual {v9}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    invoke-virtual {v9}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v9

    iget v9, v9, Landroid/util/DisplayMetrics;->widthPixels:I

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$2;->val$activity:Landroid/app/Activity;

    const/16 v11, 0x44

    invoke-static {v10, v11}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->access$000(Landroid/content/Context;I)I

    move-result v10

    sub-int/2addr v9, v10

    int-to-float v9, v9

    const v10, 0x3e8f5c29    # 0.28f

    mul-float/2addr v9, v10

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    invoke-static {v6, v9}, Ljava/lang/Math;->min(II)I

    move-result v6

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x2

    invoke-direct {v9, v6, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v1, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v6, Landroid/widget/ProgressBar;

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$2;->val$activity:Landroid/app/Activity;

    const/4 v10, 0x0

    const v11, 0x1010078

    invoke-direct {v6, v9, v10, v11}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const-string v9, "players"

    invoke-virtual {v3, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v9

    const-string v10, "awarded"

    invoke-virtual {v3, v10}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v10

    const-string v11, "awardedHardcore"

    invoke-virtual {v3, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    const/4 v11, 0x1

    invoke-static {v11, v9}, Ljava/lang/Math;->max(II)I

    move-result v11

    invoke-virtual {v6, v11}, Landroid/widget/ProgressBar;->setMax(I)V

    invoke-virtual {v6, v10}, Landroid/widget/ProgressBar;->setSecondaryProgress(I)V

    invoke-virtual {v6, v3}, Landroid/widget/ProgressBar;->setProgress(I)V

    const/16 v11, -0x4100

    invoke-static {v11}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v11

    invoke-virtual {v6, v11}, Landroid/widget/ProgressBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    const v11, -0x7f7f80

    invoke-static {v11}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v11

    invoke-virtual {v6, v11}, Landroid/widget/ProgressBar;->setSecondaryProgressTintList(Landroid/content/res/ColorStateList;)V

    const v11, -0xf1f1f2

    invoke-static {v11}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v11

    invoke-virtual {v6, v11}, Landroid/widget/ProgressBar;->setProgressBackgroundTintList(Landroid/content/res/ColorStateList;)V

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$2;->val$activity:Landroid/app/Activity;

    invoke-static {v12, v7}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->access$000(Landroid/content/Context;I)I

    move-result v7

    const/4 v12, -0x1

    invoke-direct {v11, v12, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v6, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-lez v9, :cond_8

    const-wide/high16 v6, 0x4059000000000000L    # 100.0

    int-to-double v11, v10

    mul-double/2addr v11, v6

    int-to-double v6, v9

    div-double/2addr v11, v6

    goto :goto_6

    :cond_8
    const-wide/16 v11, 0x0

    :goto_6
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$2;->val$activity:Landroid/app/Activity;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v7, ") of "

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v7, "\n"

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v7

    invoke-static {v11, v12}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v9

    filled-new-array {v9}, [Ljava/lang/Object;

    move-result-object v9

    const-string v10, "%.2f"

    invoke-static {v7, v10, v9}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v7, "% unlock rate"

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const v7, -0xe56001

    invoke-static {v6, v3, v8, v7}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->access$100(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setGravity(I)V

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$2;->val$activity:Landroid/app/Activity;

    const/4 v6, 0x5

    invoke-static {v5, v6}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->access$000(Landroid/content/Context;I)I

    move-result v5

    invoke-virtual {v3, v4, v5, v4, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v2
.end method
