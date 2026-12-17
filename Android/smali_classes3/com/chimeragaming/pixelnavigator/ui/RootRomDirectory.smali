.class public final Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;
.super Ljava/lang/Object;
.source "RootRomDirectory.java"


# static fields
.field private static final MAX_FOLDERS:I = 0x5

.field private static final PREFS:Ljava/lang/String; = "pixelnavigator_system_rom_folders"

.field private static final searchTree:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Landroid/net/Uri;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 31
    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->searchTree:Ljava/lang/ThreadLocal;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static action(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 3

    .line 203
    const/16 v0, 0xa0

    const/16 v1, 0xff

    const/16 v2, 0x50

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    const/16 v1, 0xc

    invoke-static {p0, p1, v1, v0}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->label(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p1

    .line 204
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v1, 0x41100000    # 9.0f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 205
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 204
    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 206
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v0, 0x42000000    # 32.0f

    mul-float/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setMinHeight(I)V

    .line 207
    const/16 p0, 0x11

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setGravity(I)V

    .line 208
    return-object p1
.end method

.method public static addRow(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .locals 12

    .line 34
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 35
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 36
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 37
    const/high16 v3, 0x41200000    # 10.0f

    mul-float/2addr v3, v0

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v4

    const/high16 v5, 0x40000000    # 2.0f

    mul-float/2addr v5, v0

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v6

    .line 38
    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    .line 37
    invoke-virtual {v1, v4, v6, v3, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 39
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 40
    const/16 v4, 0x10

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 41
    const/16 v4, 0xe

    const/4 v5, -0x1

    const-string v6, "Root Roms"

    invoke-static {p0, v6, v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->label(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v4

    .line 42
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v5, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 43
    new-instance v4, Landroid/widget/Button;

    invoke-direct {v4, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 44
    const-string v5, "CHANGE"

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 45
    const/16 v5, 0xa0

    const/16 v7, 0xff

    const/16 v8, 0x50

    invoke-static {v8, v5, v7}, Landroid/graphics/Color;->rgb(III)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setTextColor(I)V

    .line 46
    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setBackgroundColor(I)V

    .line 47
    new-instance v7, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory$$ExternalSyntheticLambda8;

    invoke-direct {v7, p0}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory$$ExternalSyntheticLambda8;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v4, v7}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 48
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x42dc0000    # 110.0f

    mul-float/2addr v8, v0

    .line 49
    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    const/high16 v9, 0x42280000    # 42.0f

    mul-float/2addr v9, v0

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    invoke-direct {v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 48
    invoke-virtual {v3, v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 50
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 51
    const-string v7, "pixelnavigator_system_rom_folders"

    invoke-virtual {p0, v7, v5}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v7

    const-string v8, "root_rom_directory"

    const/4 v9, 0x0

    invoke-interface {v7, v8, v9}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 52
    if-nez v7, :cond_0

    const-string v8, "Select a folder to autofill system directories"

    goto :goto_0

    .line 53
    :cond_0
    invoke-static {v7}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v8

    invoke-static {v8}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->displayPath(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v8

    :goto_0
    const/16 v9, 0x9c

    const/16 v10, 0xa6

    const/16 v11, 0x96

    invoke-static {v11, v9, v10}, Landroid/graphics/Color;->rgb(III)I

    move-result v9

    .line 52
    const/16 v10, 0xc

    invoke-static {p0, v8, v10, v9}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->label(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v8

    .line 54
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, " | "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v8}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 55
    invoke-virtual {v8, v2}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 56
    sget-object v9, Landroid/text/TextUtils$TruncateAt;->MIDDLE:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 57
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v9, v5, v6, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v8, v2, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 58
    const/high16 v2, 0x42300000    # 44.0f

    mul-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 59
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 60
    if-nez v7, :cond_1

    .line 61
    const-string p0, "LINK"

    invoke-virtual {v4, p0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 63
    :cond_1
    invoke-static {v7}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 64
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->hasRootGrant(Landroid/app/Activity;Landroid/net/Uri;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 65
    invoke-static {p0, v8, v4}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->showReconnect(Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/Button;)V

    goto :goto_1

    .line 67
    :cond_2
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0, p1, v8, v4}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory$$ExternalSyntheticLambda9;-><init>(Landroid/app/Activity;Landroid/net/Uri;Landroid/widget/TextView;Landroid/widget/Button;)V

    const-string p0, "CheckRootRomDirectory"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 73
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 76
    :goto_1
    return-void
.end method

.method public static addSystemFolders(Landroid/app/Activity;Ljava/lang/Object;Landroid/widget/LinearLayout;)V
    .locals 16

    .line 142
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    :try_start_0
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "getId"

    const/4 v4, 0x0

    new-array v5, v4, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v4, [Ljava/lang/Object;

    move-object/from16 v5, p1

    invoke-virtual {v2, v5, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 143
    nop

    .line 144
    const-string v3, "pixelnavigator_system_rom_folders"

    invoke-virtual {v0, v3, v4}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    .line 145
    const/4 v5, 0x0

    invoke-interface {v3, v2, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 146
    const/4 v7, 0x1

    if-nez v6, :cond_0

    move v8, v4

    goto :goto_0

    :cond_0
    move v8, v7

    .line 147
    :goto_0
    invoke-virtual/range {p2 .. p2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v9

    .line 148
    const-string v10, "game_boy"

    invoke-virtual {v10, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    const/4 v12, -0x2

    const/16 v13, 0x10

    const/16 v14, 0xa6

    const/16 v15, 0x9c

    const/16 v4, 0x96

    const/16 v11, 0xc

    if-eqz v10, :cond_1

    if-eqz v6, :cond_1

    .line 149
    const-string v10, "root_auto_game_boy"

    invoke-interface {v3, v10, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v6, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_1

    .line 150
    const-string v10, "root_gbc_directory"

    invoke-interface {v3, v10, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 151
    if-eqz v10, :cond_1

    invoke-virtual {v10, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1

    .line 152
    add-int/lit8 v8, v8, 0x1

    .line 153
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 154
    invoke-virtual {v6, v13}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 155
    const-string v13, "GBC  |  "

    invoke-static {v4, v15, v14}, Landroid/graphics/Color;->rgb(III)I

    move-result v5

    invoke-static {v0, v13, v11, v5}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->label(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v6, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 156
    invoke-static {v10}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->displayPath(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v5

    .line 157
    invoke-static {v4, v15, v14}, Landroid/graphics/Color;->rgb(III)I

    move-result v10

    .line 156
    invoke-static {v0, v5, v11, v10}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->label(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v5

    .line 158
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 159
    sget-object v10, Landroid/text/TextUtils$TruncateAt;->MIDDLE:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 160
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, 0x0

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-direct {v10, v7, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v5, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 161
    add-int/lit8 v5, v9, 0x1

    invoke-virtual {v1, v6, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V

    move v9, v5

    .line 164
    :cond_1
    const/4 v6, 0x2

    :goto_1
    const/4 v7, 0x5

    if-gt v6, v7, :cond_3

    .line 165
    invoke-static {v2, v6}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->extraKey(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v7

    const/4 v10, 0x0

    invoke-interface {v3, v7, v10}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 166
    if-nez v7, :cond_2

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v10, 0x0

    goto :goto_2

    .line 167
    :cond_2
    add-int/lit8 v8, v8, 0x1

    .line 168
    nop

    .line 169
    new-instance v13, Landroid/widget/LinearLayout;

    invoke-direct {v13, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 170
    const/16 v5, 0x10

    invoke-virtual {v13, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 171
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v10, "  |  "

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v15, v14}, Landroid/graphics/Color;->rgb(III)I

    move-result v10

    invoke-static {v0, v5, v11, v10}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->label(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v5

    .line 172
    invoke-virtual {v13, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 173
    invoke-static {v7}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->displayPath(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v5

    .line 174
    invoke-static {v4, v15, v14}, Landroid/graphics/Color;->rgb(III)I

    move-result v7

    .line 173
    invoke-static {v0, v5, v11, v7}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->label(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v5

    .line 175
    const/4 v10, 0x1

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 176
    sget-object v7, Landroid/text/TextUtils$TruncateAt;->MIDDLE:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 177
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v10, 0x0

    invoke-direct {v7, v10, v12, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v13, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 178
    const-string v5, "CHANGE"

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->action(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v5

    .line 179
    new-instance v7, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory$$ExternalSyntheticLambda3;

    invoke-direct {v7, v0, v2, v6}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory$$ExternalSyntheticLambda3;-><init>(Landroid/app/Activity;Ljava/lang/String;I)V

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 180
    invoke-virtual {v13, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 181
    const-string v5, "REMOVE"

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->action(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v5

    .line 182
    new-instance v7, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory$$ExternalSyntheticLambda4;

    invoke-direct {v7, v3, v2, v6, v0}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory$$ExternalSyntheticLambda4;-><init>(Landroid/content/SharedPreferences;Ljava/lang/String;ILandroid/app/Activity;)V

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 186
    invoke-virtual {v13, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 187
    add-int/lit8 v5, v9, 0x1

    invoke-virtual {v1, v13, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V

    move v9, v5

    .line 164
    :goto_2
    add-int/lit8 v6, v6, 0x1

    const/16 v4, 0x96

    goto/16 :goto_1

    .line 189
    :cond_3
    if-ge v8, v7, :cond_5

    .line 190
    const/4 v5, 0x2

    .line 191
    :goto_3
    if-gt v5, v7, :cond_4

    invoke-static {v2, v5}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->extraKey(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_4

    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    .line 192
    :cond_4
    if-gt v5, v7, :cond_5

    .line 193
    nop

    .line 194
    const-string v3, "+ ADD FOLDER"

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->action(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    .line 195
    const/16 v4, 0x10

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 196
    new-instance v4, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory$$ExternalSyntheticLambda5;

    invoke-direct {v4, v0, v2, v5}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory$$ExternalSyntheticLambda5;-><init>(Landroid/app/Activity;Ljava/lang/String;I)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 197
    invoke-virtual {v1, v3, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V

    .line 200
    :cond_5
    return-void

    .line 143
    :catch_0
    move-exception v0

    return-void
.end method

.method private static append(Ljava/lang/StringBuilder;Ljava/lang/String;)V
    .locals 1

    .line 401
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_0

    const-string v0, ", "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 402
    :cond_0
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 403
    return-void
.end method

.method private static varargs assign(Landroid/content/SharedPreferences$Editor;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/StringBuilder;[Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/SharedPreferences$Editor;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/net/Uri;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/StringBuilder;",
            "[",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 394
    invoke-static {p1, p5}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->choose(Ljava/util/Map;[Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 395
    if-nez p1, :cond_0

    return-void

    .line 396
    :cond_0
    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 397
    invoke-static {p4, p3}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->append(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    .line 398
    return-void
.end method

.method private static varargs choose(Ljava/util/Map;[Ljava/lang/String;)Landroid/net/Uri;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/net/Uri;",
            ">;[",
            "Ljava/lang/String;",
            ")",
            "Landroid/net/Uri;"
        }
    .end annotation

    .line 388
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p1, v1

    invoke-interface {p0, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {p0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/Uri;

    return-object p0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 389
    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static compactRow(Landroid/widget/LinearLayout;)V
    .locals 10

    .line 108
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 109
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    .line 110
    const/4 v3, 0x1

    invoke-virtual {p0, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/LinearLayout;

    .line 111
    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    .line 112
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    .line 113
    invoke-virtual {p0, v4}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    .line 114
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v4

    if-le v4, v3, :cond_0

    invoke-virtual {p0, v3}, Landroid/widget/LinearLayout;->removeViewAt(I)V

    .line 115
    :cond_0
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 116
    const-string v6, "GB + GBC"

    invoke-virtual {v4}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v6

    const-string v7, "GB/C"

    if-eqz v6, :cond_1

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 117
    :cond_1
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x42980000    # 76.0f

    mul-float/2addr v8, v0

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    const/4 v9, -0x2

    invoke-direct {v6, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 118
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "|  "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v5}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 119
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v6, v1, v9, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v5, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 120
    invoke-virtual {v4}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    .line 121
    invoke-virtual {v7, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    const-string v3, "system_game_boy"

    goto :goto_0

    .line 122
    :cond_2
    const-string v4, "GBA"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    const-string v3, "system_gba"

    goto :goto_0

    .line 123
    :cond_3
    const-string v4, "PS1"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    const-string v3, "system_ps1"

    goto :goto_0

    .line 124
    :cond_4
    const-string v4, "NES"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    const-string v3, "system_nes"

    goto :goto_0

    :cond_5
    const-string v3, "system_ps2"

    .line 125
    :goto_0
    new-instance v4, Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 126
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    .line 127
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v6

    .line 126
    const-string v7, "drawable"

    invoke-virtual {v5, v3, v7, v6}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v4, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 128
    sget-object v3, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v4, v3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 129
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42000000    # 32.0f

    mul-float/2addr v5, v0

    .line 130
    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-direct {v3, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 131
    const/high16 v5, 0x41200000    # 10.0f

    mul-float/2addr v5, v0

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    .line 132
    invoke-virtual {v2, v4, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 133
    const/16 v1, 0x10

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 134
    const/high16 v1, 0x42300000    # 44.0f

    mul-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 135
    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 136
    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 135
    invoke-virtual {p0, v1, v2, v3, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 137
    return-void
.end method

.method private static displayPath(Landroid/net/Uri;)Ljava/lang/String;
    .locals 3

    .line 412
    :try_start_0
    invoke-static {p0}, Landroid/provider/DocumentsContract;->getTreeDocumentId(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v0

    .line 413
    const-string v1, "primary:"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "/storage/emulated/0/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-object v0

    .line 414
    :catch_0
    move-exception v0

    invoke-virtual {p0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static documentId(Landroid/net/Uri;)Ljava/lang/String;
    .locals 1

    .line 406
    :try_start_0
    invoke-static {p0}, Landroid/provider/DocumentsContract;->getDocumentId(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 407
    :catch_0
    move-exception v0

    invoke-static {p0}, Landroid/provider/DocumentsContract;->getTreeDocumentId(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static extraKey(Ljava/lang/String;I)Ljava/lang/String;
    .locals 1

    .line 212
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "_extra_"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static find(Ljava/lang/Object;Landroid/content/Context;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    .line 449
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "findSingle"

    const-class v3, Landroid/content/Context;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    filled-new-array {v3, v4}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 450
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "getSystemId"

    const/4 v4, 0x0

    new-array v5, v4, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v4, [Ljava/lang/Object;

    invoke-virtual {v2, p2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 451
    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->searchFolders(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/Uri;

    .line 452
    sget-object v4, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->searchTree:Ljava/lang/ThreadLocal;

    invoke-virtual {v4, v3}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 454
    :try_start_1
    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 455
    if-eqz v3, :cond_0

    .line 462
    sget-object p0, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->searchTree:Ljava/lang/ThreadLocal;

    invoke-virtual {p0}, Ljava/lang/ThreadLocal;->remove()V

    .line 455
    return-object v3

    .line 456
    :catch_0
    move-exception v3

    :cond_0
    nop

    .line 457
    goto :goto_0

    .line 458
    :cond_1
    nop

    .line 462
    sget-object p0, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->searchTree:Ljava/lang/ThreadLocal;

    invoke-virtual {p0}, Ljava/lang/ThreadLocal;->remove()V

    .line 458
    return-object v0

    .line 462
    :catchall_0
    move-exception p0

    sget-object p1, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->searchTree:Ljava/lang/ThreadLocal;

    invoke-virtual {p1}, Ljava/lang/ThreadLocal;->remove()V

    .line 463
    throw p0

    .line 459
    :catch_1
    move-exception p0

    .line 460
    nop

    .line 462
    sget-object p0, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->searchTree:Ljava/lang/ThreadLocal;

    invoke-virtual {p0}, Ljava/lang/ThreadLocal;->remove()V

    .line 460
    return-object v0
.end method

.method public static handleResult(Landroid/app/Activity;Landroid/net/Uri;)Z
    .locals 7

    .line 290
    const-string v0, "pixelnavigator_system_rom_folders"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 291
    const/4 v2, 0x0

    const-string v3, "extra_picker_system"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 292
    const/4 v4, 0x1

    if-eqz v2, :cond_5

    .line 293
    const-string v5, "extra_picker_slot"

    invoke-interface {v0, v5, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 294
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    invoke-interface {v6, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3, v5}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 295
    if-nez p1, :cond_0

    return v4

    .line 297
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    const/4 v5, 0x3

    invoke-virtual {v3, p1, v5}, Landroid/content/ContentResolver;->takePersistableUriPermission(Landroid/net/Uri;I)V

    .line 298
    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->searchFolders(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/net/Uri;

    .line 299
    invoke-virtual {v5, p1}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 300
    const-string p1, "Folder already added."

    invoke-static {p0, p1, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 301
    return v4

    .line 303
    :cond_1
    goto :goto_0

    .line 304
    :cond_2
    const/4 v3, 0x2

    if-lt v1, v3, :cond_4

    const/4 v3, 0x5

    if-le v1, v3, :cond_3

    goto :goto_1

    .line 305
    :cond_3
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-static {v2, v1}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->extraKey(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 306
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->refreshSettings(Landroid/app/Activity;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 309
    goto :goto_2

    .line 304
    :cond_4
    :goto_1
    return v4

    .line 307
    :catch_0
    move-exception p1

    .line 308
    const-string p1, "Could not add this ROM folder."

    invoke-static {p0, p1, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 310
    :goto_2
    return v4

    .line 312
    :cond_5
    const-string v2, "root_picker_pending"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_6

    return v1

    .line 313
    :cond_6
    const-string v3, "rom_setup_picker_pending"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    .line 314
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    invoke-interface {v5, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 315
    if-nez p1, :cond_8

    .line 316
    if-eqz v1, :cond_7

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->showMissing(Landroid/app/Activity;)V

    .line 317
    :cond_7
    return v4

    .line 319
    :cond_8
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory$$ExternalSyntheticLambda6;

    invoke-direct {v3, p0, p1, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory$$ExternalSyntheticLambda6;-><init>(Landroid/app/Activity;Landroid/net/Uri;Landroid/content/SharedPreferences;Z)V

    const-string p0, "RootRomDirectory"

    invoke-direct {v2, v3, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 374
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 375
    return v4
.end method

.method private static hasRootGrant(Landroid/app/Activity;Landroid/net/Uri;)Z
    .locals 2

    .line 79
    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/ContentResolver;->getPersistedUriPermissions()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/UriPermission;

    .line 80
    invoke-virtual {v0}, Landroid/content/UriPermission;->getUri()Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Landroid/content/UriPermission;->isReadPermission()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    .line 81
    :cond_0
    goto :goto_0

    .line 82
    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method private static label(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;
    .locals 1

    .line 232
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 233
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 234
    int-to-float p0, p2

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 235
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 236
    return-object v0
.end method

.method static synthetic lambda$addRow$0(Landroid/app/Activity;Landroid/view/View;)V
    .locals 0

    .line 47
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->pick(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic lambda$addRow$1(Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/Button;)V
    .locals 1

    .line 70
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 71
    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->showReconnect(Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/Button;)V

    .line 72
    :cond_0
    return-void
.end method

.method static synthetic lambda$addRow$2(Landroid/app/Activity;Landroid/net/Uri;Landroid/widget/TextView;Landroid/widget/Button;)V
    .locals 0

    .line 68
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->rootExists(Landroid/app/Activity;Landroid/net/Uri;)Z

    move-result p1

    .line 69
    if-nez p1, :cond_0

    new-instance p1, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0, p2, p3}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory$$ExternalSyntheticLambda0;-><init>(Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/Button;)V

    invoke-virtual {p0, p1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 73
    :cond_0
    return-void
.end method

.method static synthetic lambda$addSystemFolders$4(Landroid/app/Activity;Ljava/lang/String;ILandroid/view/View;)V
    .locals 0

    .line 179
    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->pickExtra(Landroid/app/Activity;Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic lambda$addSystemFolders$5(Landroid/content/SharedPreferences;Ljava/lang/String;ILandroid/app/Activity;Landroid/view/View;)V
    .locals 0

    .line 183
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->extraKey(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 184
    invoke-static {p3}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->refreshSettings(Landroid/app/Activity;)V

    .line 185
    return-void
.end method

.method static synthetic lambda$addSystemFolders$6(Landroid/app/Activity;Ljava/lang/String;ILandroid/view/View;)V
    .locals 0

    .line 196
    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->pickExtra(Landroid/app/Activity;Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic lambda$handleResult$8(Landroid/app/Activity;ZZLjava/lang/String;)V
    .locals 1

    .line 369
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 370
    :cond_0
    if-eqz p1, :cond_1

    invoke-static {p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->selectionFinished(Landroid/app/Activity;Z)V

    goto :goto_0

    .line 371
    :cond_1
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->refreshSettings(Landroid/app/Activity;)V

    .line 372
    :goto_0
    const/4 p1, 0x1

    invoke-static {p0, p3, p1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 373
    return-void

    .line 369
    :cond_2
    :goto_1
    return-void
.end method

.method static synthetic lambda$handleResult$9(Landroid/app/Activity;Landroid/net/Uri;Landroid/content/SharedPreferences;Z)V
    .locals 19

    .line 321
    move-object/from16 v1, p0

    move-object/from16 v0, p1

    const-string v2, "root_gbc_directory"

    .line 323
    const/4 v3, 0x0

    :try_start_0
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    const/4 v5, 0x3

    invoke-virtual {v4, v0, v5}, Landroid/content/ContentResolver;->takePersistableUriPermission(Landroid/net/Uri;I)V

    .line 324
    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4}, Ljava/util/LinkedHashMap;-><init>()V

    .line 325
    invoke-static/range {p1 .. p1}, Landroid/provider/DocumentsContract;->getTreeDocumentId(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v5

    .line 326
    invoke-static {v0, v5}, Landroid/provider/DocumentsContract;->buildChildDocumentsUriUsingTree(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v7

    .line 327
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v6

    const-string v5, "document_id"

    const-string v8, "_display_name"

    const-string v9, "mime_type"

    filled-new-array {v5, v8, v9}, [Ljava/lang/String;

    move-result-object v8

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v9, 0x0

    invoke-virtual/range {v6 .. v11}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v5
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 331
    if-eqz v5, :cond_b

    .line 332
    :goto_0
    :try_start_1
    invoke-interface {v5}, Landroid/database/Cursor;->moveToNext()Z

    move-result v6

    const/4 v12, 0x1

    if-eqz v6, :cond_1

    .line 333
    const-string v6, "vnd.android.document/directory"

    const/4 v7, 0x2

    invoke-interface {v5, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_0

    goto :goto_0

    .line 334
    :cond_0
    invoke-interface {v5, v12}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    sget-object v7, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v6, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "[^a-z0-9]"

    const-string v8, ""

    .line 335
    invoke-virtual {v6, v7, v8}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 336
    invoke-virtual/range {p1 .. p1}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v7

    const-string v8, "document"

    invoke-virtual {v7, v8}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v7

    invoke-interface {v5, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v7

    invoke-virtual {v7}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v7

    .line 337
    invoke-interface {v4, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 338
    goto :goto_0

    .line 339
    :cond_1
    if-eqz v5, :cond_2

    :try_start_2
    invoke-interface {v5}, Landroid/database/Cursor;->close()V

    .line 340
    :cond_2
    invoke-interface/range {p2 .. p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    const-string v6, "root_rom_directory"

    invoke-virtual/range {p1 .. p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v5, v6, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 341
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 342
    const-string v8, "playstation"

    const-string v9, "PS1"

    const-string v6, "ps1"

    const-string v7, "psx"

    const-string v10, "playstation"

    filled-new-array {v6, v7, v10}, [Ljava/lang/String;

    move-result-object v11

    move-object v6, v0

    move-object v7, v4

    move-object v10, v5

    invoke-static/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->assign(Landroid/content/SharedPreferences$Editor;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/StringBuilder;[Ljava/lang/String;)V

    .line 343
    const-string v8, "playstation_2"

    const-string v9, "PS2"

    const-string v6, "ps2"

    const-string v7, "playstation2"

    filled-new-array {v6, v7}, [Ljava/lang/String;

    move-result-object v11

    move-object v6, v0

    move-object v7, v4

    move-object v10, v5

    invoke-static/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->assign(Landroid/content/SharedPreferences$Editor;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/StringBuilder;[Ljava/lang/String;)V

    .line 344
    const-string v8, "nes"

    const-string v9, "NES"

    const-string v13, "nes"

    const-string v14, "famicom"

    const-string v15, "fc"

    const-string v16, "nintendoentertainmentsystem"

    const-string v17, "nintendoentertainmentsystemfamicom"

    const-string v18, "nintendonintendoentertainmentsystem"

    filled-new-array/range {v13 .. v18}, [Ljava/lang/String;

    move-result-object v11

    move-object v6, v0

    move-object v7, v4

    move-object v10, v5

    invoke-static/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->assign(Landroid/content/SharedPreferences$Editor;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/StringBuilder;[Ljava/lang/String;)V

    .line 345
    const-string v6, "gb"

    const-string v7, "gameboy"

    filled-new-array {v6, v7}, [Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->choose(Ljava/util/Map;[Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v6

    .line 346
    const-string v7, "gbc"

    const-string v8, "gameboycolor"

    filled-new-array {v7, v8}, [Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v7}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->choose(Ljava/util/Map;[Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v7

    .line 347
    const-string v8, "gbgbc"

    const-string v9, "gameboygameboycolor"

    filled-new-array {v8, v9}, [Ljava/lang/String;

    move-result-object v8

    invoke-static {v4, v8}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->choose(Ljava/util/Map;[Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v8

    .line 348
    if-eqz v8, :cond_3

    move-object v6, v8

    move-object v7, v6

    .line 349
    :cond_3
    if-nez v6, :cond_4

    if-eqz v7, :cond_8

    .line 350
    :cond_4
    if-eqz v6, :cond_5

    move-object v8, v6

    goto :goto_1

    :cond_5
    move-object v8, v7

    .line 351
    :goto_1
    const-string v9, "game_boy"

    invoke-virtual {v8}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-interface {v0, v9, v10}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 352
    const-string v9, "root_auto_game_boy"

    invoke-virtual {v8}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v0, v9, v8}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 353
    invoke-interface {v0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 354
    if-eqz v7, :cond_6

    invoke-virtual {v7}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v0, v2, v8}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 355
    :cond_6
    if-eqz v6, :cond_7

    const-string v2, "GB"

    invoke-static {v5, v2}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->append(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    .line 356
    :cond_7
    if-eqz v7, :cond_8

    const-string v2, "GBC"

    invoke-static {v5, v2}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->append(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    .line 358
    :cond_8
    const-string v8, "game_boy_advance"

    const-string v9, "GBA"

    const-string v2, "gba"

    const-string v6, "gameboyadvance"

    filled-new-array {v2, v6}, [Ljava/lang/String;

    move-result-object v11

    move-object v6, v0

    move-object v7, v4

    move-object v10, v5

    invoke-static/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->assign(Landroid/content/SharedPreferences$Editor;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/StringBuilder;[Ljava/lang/String;)V

    .line 359
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 360
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_9

    move v3, v12

    .line 361
    :cond_9
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-nez v0, :cond_a

    const-string v0, "No matching system folders found. Existing directories were kept."

    goto :goto_2

    .line 362
    :cond_a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Autofilled: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ". Unmatched system directories were kept."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 365
    :goto_2
    goto :goto_5

    .line 327
    :catchall_0
    move-exception v0

    move-object v2, v0

    goto :goto_3

    .line 331
    :cond_b
    :try_start_3
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Folder unavailable"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 327
    :goto_3
    if-eqz v5, :cond_c

    :try_start_4
    invoke-interface {v5}, Landroid/database/Cursor;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception v0

    move-object v4, v0

    :try_start_5
    invoke-virtual {v2, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_c
    :goto_4
    throw v2
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    .line 363
    :catch_0
    move-exception v0

    .line 364
    const-string v0, "Could not read this ROM folder. Existing directories were kept."

    .line 366
    :goto_5
    nop

    .line 367
    nop

    .line 368
    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory$$ExternalSyntheticLambda7;

    move/from16 v4, p3

    invoke-direct {v2, v1, v4, v3, v0}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory$$ExternalSyntheticLambda7;-><init>(Landroid/app/Activity;ZZLjava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 374
    return-void
.end method

.method static synthetic lambda$orderedSystems$7(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 216
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->systemOrder(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->systemOrder(Ljava/lang/Object;)I

    move-result p1

    invoke-static {p0, p1}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$showReconnect$3(Landroid/app/Activity;Landroid/view/View;)V
    .locals 1

    .line 102
    nop

    .line 103
    const-string p1, "com.android.externalstorage.documents"

    const-string v0, "primary:"

    invoke-static {p1, v0}, Landroid/provider/DocumentsContract;->buildTreeDocumentUri(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 102
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->pick(Landroid/app/Activity;Landroid/net/Uri;Z)V

    return-void
.end method

.method public static orderedSystems(Ljava/util/List;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "*>;)",
            "Ljava/util/List<",
            "*>;"
        }
    .end annotation

    .line 215
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 216
    new-instance p0, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory$$ExternalSyntheticLambda2;

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory$$ExternalSyntheticLambda2;-><init>()V

    invoke-static {v0, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 217
    return-object v0
.end method

.method private static pick(Landroid/app/Activity;)V
    .locals 2

    .line 240
    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->pick(Landroid/app/Activity;Landroid/net/Uri;Z)V

    .line 241
    return-void
.end method

.method private static pick(Landroid/app/Activity;Landroid/net/Uri;Z)V
    .locals 8

    .line 248
    const-string v0, "rom_setup_picker_pending"

    const-string v1, "root_picker_pending"

    const-string v2, "pixelnavigator_system_rom_folders"

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 250
    const/4 v3, 0x1

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "systemFolderPicker"

    invoke-virtual {v4, v5}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    .line 251
    invoke-virtual {v4, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 252
    invoke-virtual {v4, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 253
    const-string v5, "androidx.activity.result.ActivityResultLauncher"

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    .line 254
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    invoke-interface {v6, v1, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    .line 255
    invoke-interface {v6, v0, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    invoke-interface {v6}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 256
    const-string v6, "root_rom_directory"

    const/4 v7, 0x0

    invoke-interface {v2, v6, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 257
    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    if-eqz p2, :cond_1

    .line 258
    const-string p1, "com.android.externalstorage.documents"

    const-string v6, "primary:"

    invoke-static {p1, v6}, Landroid/provider/DocumentsContract;->buildTreeDocumentUri(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    goto :goto_0

    .line 260
    :cond_1
    if-nez v6, :cond_2

    move-object p1, v7

    goto :goto_0

    :cond_2
    invoke-static {v6}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 261
    :goto_0
    const-string v6, "launch"

    const-class v7, Ljava/lang/Object;

    filled-new-array {v7}, [Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v5, v4, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 267
    goto :goto_1

    .line 263
    :catch_0
    move-exception p1

    .line 264
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 265
    const-string p1, "Could not open the folder picker."

    invoke-static {p0, p1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 266
    if-eqz p2, :cond_3

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->showMissing(Landroid/app/Activity;)V

    .line 268
    :cond_3
    :goto_1
    return-void
.end method

.method private static pickExtra(Landroid/app/Activity;Ljava/lang/String;I)V
    .locals 9

    .line 271
    const-string v0, "extra_picker_slot"

    const-string v1, "extra_picker_system"

    const-string v2, "pixelnavigator_system_rom_folders"

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 273
    const/4 v3, 0x1

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "systemFolderPicker"

    invoke-virtual {v4, v5}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    .line 274
    invoke-virtual {v4, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 275
    invoke-virtual {v4, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 276
    const-string v5, "androidx.activity.result.ActivityResultLauncher"

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    .line 277
    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->extraKey(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    invoke-interface {v2, v6, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 278
    if-nez v6, :cond_0

    invoke-interface {v2, p1, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 279
    :cond_0
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v8

    invoke-interface {v8, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 280
    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 281
    const-string p1, "launch"

    const-class p2, Ljava/lang/Object;

    filled-new-array {p2}, [Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {v5, p1, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 282
    if-nez v6, :cond_1

    goto :goto_0

    :cond_1
    invoke-static {v6}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v7

    :goto_0
    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object p2

    .line 281
    invoke-virtual {p1, v4, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 286
    goto :goto_1

    .line 283
    :catch_0
    move-exception p1

    .line 284
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 285
    const-string p1, "Could not open the folder picker."

    invoke-static {p0, p1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 287
    :goto_1
    return-void
.end method

.method public static pickForSetup(Landroid/app/Activity;Landroid/net/Uri;)V
    .locals 1

    .line 244
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->pick(Landroid/app/Activity;Landroid/net/Uri;Z)V

    .line 245
    return-void
.end method

.method private static refreshSettings(Landroid/app/Activity;)V
    .locals 4

    .line 380
    :try_start_0
    const-string v0, "com.chimeragaming.pixelnavigator.MainActivity$Page"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 381
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "showShell"

    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 382
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 383
    const-string v2, "SETTINGS"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 384
    :catch_0
    move-exception p0

    :goto_0
    nop

    .line 385
    return-void
.end method

.method private static rootExists(Landroid/app/Activity;Landroid/net/Uri;)Z
    .locals 8

    .line 87
    nop

    .line 88
    const/4 v0, 0x0

    :try_start_0
    invoke-static {p1}, Landroid/provider/DocumentsContract;->getTreeDocumentId(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v1

    .line 87
    invoke-static {p1, v1}, Landroid/provider/DocumentsContract;->buildDocumentUriUsingTree(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    .line 89
    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string p0, "document_id"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v5, 0x0

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 91
    if-eqz p0, :cond_1

    :try_start_1
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    goto :goto_1

    .line 89
    :catchall_0
    move-exception p1

    if-eqz p0, :cond_0

    :try_start_2
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p0

    :try_start_3
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_0
    :goto_0
    throw p1

    .line 91
    :cond_1
    move p1, v0

    .line 92
    :goto_1
    if-eqz p0, :cond_2

    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    .line 91
    :cond_2
    return p1

    .line 93
    :catch_0
    move-exception p0

    .line 94
    return v0
.end method

.method public static searchFolders(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Landroid/net/Uri;",
            ">;"
        }
    .end annotation

    .line 425
    const-string v0, "pixelnavigator_system_rom_folders"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 426
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 427
    const/4 v1, 0x0

    invoke-interface {p0, p1, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 428
    if-eqz v2, :cond_0

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 429
    :cond_0
    const/4 v3, 0x2

    :goto_0
    const/4 v4, 0x5

    if-gt v3, v4, :cond_2

    .line 430
    invoke-static {p1, v3}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->extraKey(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {p0, v4, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 431
    if-eqz v4, :cond_1

    .line 432
    invoke-static {v4}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    .line 433
    invoke-interface {v0, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 429
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 436
    :cond_2
    const-string v3, "game_boy"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    if-eqz v2, :cond_3

    .line 437
    const-string p1, "root_auto_game_boy"

    invoke-interface {p0, p1, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 438
    const-string p1, "root_gbc_directory"

    invoke-interface {p0, p1, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 439
    if-eqz p0, :cond_3

    .line 440
    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    .line 441
    invoke-interface {v0, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 444
    :cond_3
    return-object v0
.end method

.method public static searchUri(Landroid/content/Context;Ljava/lang/String;)Landroid/net/Uri;
    .locals 2

    .line 418
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->searchTree:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    .line 419
    if-eqz v0, :cond_0

    return-object v0

    .line 420
    :cond_0
    const-string v0, "pixelnavigator_system_rom_folders"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const/4 v0, 0x0

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 421
    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method private static showReconnect(Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/Button;)V
    .locals 3

    .line 99
    const-string v0, " |  ROM Library access lost. Reconnect to restore your folders."

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 100
    const/16 v0, 0xb9

    const/16 v1, 0x69

    const/16 v2, 0xff

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 101
    const-string p1, "RECONNECT"

    invoke-virtual {p2, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 102
    new-instance p1, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory$$ExternalSyntheticLambda1;-><init>(Landroid/app/Activity;)V

    invoke-virtual {p2, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 105
    return-void
.end method

.method private static systemOrder(Ljava/lang/Object;)I
    .locals 4

    .line 222
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getId"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    .line 223
    const-string v0, "game_boy"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return v2

    .line 224
    :cond_0
    const-string v0, "game_boy_advance"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p0, 0x1

    return p0

    .line 225
    :cond_1
    const-string v0, "playstation"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 p0, 0x2

    return p0

    .line 226
    :cond_2
    const-string v0, "playstation_2"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 p0, 0x3

    return p0

    .line 227
    :cond_3
    const-string v0, "nes"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p0, :cond_4

    const/4 p0, 0x4

    return p0

    .line 228
    :catch_0
    move-exception p0

    :cond_4
    nop

    .line 229
    const/4 p0, 0x5

    return p0
.end method
