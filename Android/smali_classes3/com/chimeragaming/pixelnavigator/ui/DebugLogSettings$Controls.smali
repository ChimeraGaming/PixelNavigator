.class final Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings$Controls;
.super Landroid/widget/LinearLayout;
.source "DebugLogSettings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Controls"
.end annotation


# instance fields
.field final indicator:Landroid/graphics/drawable/GradientDrawable;

.field final save:Landroid/widget/Button;

.field final startDivider:Landroid/view/View;

.field final status:Landroid/widget/TextView;

.field final toggle:Landroid/widget/Button;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 8

    .line 77
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 78
    const-string v0, "debug_log_controls"

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings$Controls;->setTag(Ljava/lang/Object;)V

    .line 79
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings$Controls;->setOrientation(I)V

    .line 80
    const/16 v1, 0x10

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings$Controls;->setGravity(I)V

    .line 82
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 83
    const-string v3, "Debug Logging"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 84
    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 85
    const/high16 v3, 0x41800000    # 16.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 86
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const v4, 0x3f59999a    # 0.85f

    const/4 v5, -0x2

    invoke-direct {v3, v5, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p0, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings$Controls;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 88
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 89
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 90
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings$Controls;->status:Landroid/widget/TextView;

    .line 91
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings$Controls;->status:Landroid/widget/TextView;

    const-string v3, "debug_log_status"

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 92
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings$Controls;->status:Landroid/widget/TextView;

    const/high16 v3, 0x41700000    # 15.0f

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 93
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings$Controls;->status:Landroid/widget/TextView;

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings;->access$000()I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 94
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings$Controls;->status:Landroid/widget/TextView;

    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setAccessibilityLiveRegion(I)V

    .line 95
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings$Controls;->status:Landroid/widget/TextView;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 97
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings$Controls;->indicator:Landroid/graphics/drawable/GradientDrawable;

    .line 98
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings$Controls;->indicator:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 99
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 100
    const/4 v4, 0x2

    invoke-virtual {v1, v4}, Landroid/view/View;->setImportantForAccessibility(I)V

    .line 101
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings$Controls;->indicator:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v1, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 102
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v6, 0xc

    invoke-static {p1, v6}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings;->access$100(Landroid/app/Activity;I)I

    move-result v7

    invoke-static {p1, v6}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings;->access$100(Landroid/app/Activity;I)I

    move-result v6

    invoke-direct {v4, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 103
    const/4 v6, 0x6

    invoke-static {p1, v6}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings;->access$100(Landroid/app/Activity;I)I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 104
    invoke-virtual {v2, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 105
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f400000    # 0.75f

    invoke-direct {v1, v5, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p0, v2, v1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings$Controls;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 107
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings;->access$200(Landroid/app/Activity;)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings$Controls;->startDivider:Landroid/view/View;

    .line 108
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings$Controls;->startDivider:Landroid/view/View;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {p1, v3}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings;->access$100(Landroid/app/Activity;I)I

    move-result v4

    const/16 v6, 0x12

    invoke-static {p1, v6}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings;->access$100(Landroid/app/Activity;I)I

    move-result v7

    invoke-direct {v2, v4, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings$Controls;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 109
    const/16 v1, 0x11

    const-string v2, "debug_log_toggle"

    invoke-static {p1, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings;->access$300(Landroid/app/Activity;ILjava/lang/String;)Landroid/widget/Button;

    move-result-object v1

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings$Controls;->toggle:Landroid/widget/Button;

    .line 110
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings$Controls;->toggle:Landroid/widget/Button;

    const/high16 v2, 0x41980000    # 19.0f

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setTextSize(F)V

    .line 111
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings$Controls;->toggle:Landroid/widget/Button;

    sget-object v2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2, v3}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 112
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings$Controls;->toggle:Landroid/widget/Button;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v2, v5, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings$Controls;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 113
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings;->access$200(Landroid/app/Activity;)Landroid/view/View;

    move-result-object v1

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {p1, v3}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings;->access$100(Landroid/app/Activity;I)I

    move-result v3

    invoke-static {p1, v6}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings;->access$100(Landroid/app/Activity;I)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings$Controls;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 115
    const v1, 0x800005

    const-string v2, "debug_log_save"

    invoke-static {p1, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings;->access$300(Landroid/app/Activity;ILjava/lang/String;)Landroid/widget/Button;

    move-result-object v1

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings$Controls;->save:Landroid/widget/Button;

    .line 116
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings$Controls;->save:Landroid/widget/Button;

    const-string v2, "Save Latest Debug Log"

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 117
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings$Controls;->save:Landroid/widget/Button;

    const/16 v2, 0xa

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings;->access$100(Landroid/app/Activity;I)I

    move-result v2

    invoke-virtual {v1, v2, v0, v0, v0}, Landroid/widget/Button;->setPadding(IIII)V

    .line 118
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings$Controls;->save:Landroid/widget/Button;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const v2, 0x3ee66666    # 0.45f

    invoke-direct {v1, v5, v5, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings$Controls;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 119
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings$Controls;->toggle:Landroid/widget/Button;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings$Controls$$ExternalSyntheticLambda0;

    invoke-direct {v1, p1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings$Controls$$ExternalSyntheticLambda0;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 126
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings$Controls;->save:Landroid/widget/Button;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings$Controls$$ExternalSyntheticLambda1;

    invoke-direct {v1, p1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings$Controls$$ExternalSyntheticLambda1;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 130
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings$Controls;->refresh()V

    .line 131
    return-void
.end method

.method static synthetic lambda$new$0(Landroid/app/Activity;Landroid/view/View;)V
    .locals 2

    .line 120
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->isLive()Z

    move-result p1

    .line 121
    if-eqz p1, :cond_0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->end(Landroid/app/Activity;)V

    goto :goto_0

    .line 122
    :cond_0
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->start(Landroid/app/Activity;)V

    .line 123
    :goto_0
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings;->access$800()Ljava/util/WeakHashMap;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/WeakHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings$Controls;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings$Controls;->refresh()V

    goto :goto_1

    .line 124
    :cond_1
    if-eqz p1, :cond_2

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->latest()Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings;->access$900(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;)V

    .line 125
    :cond_2
    return-void
.end method

.method static synthetic lambda$new$1(Landroid/app/Activity;Landroid/view/View;)V
    .locals 0

    .line 127
    const-string p1, "Opened Save Latest Debug Log"

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->action(Ljava/lang/String;)V

    .line 128
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->latest()Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings;->access$900(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;)V

    .line 129
    return-void
.end method


# virtual methods
.method protected onAttachedToWindow()V
    .locals 2

    .line 147
    invoke-super {p0}, Landroid/widget/LinearLayout;->onAttachedToWindow()V

    .line 148
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings;->access$800()Ljava/util/WeakHashMap;

    move-result-object v0

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, p0, v1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 149
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings$Controls;->refresh()V

    .line 150
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 153
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings;->access$800()Ljava/util/WeakHashMap;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 154
    invoke-super {p0}, Landroid/widget/LinearLayout;->onDetachedFromWindow()V

    .line 155
    return-void
.end method

.method refresh()V
    .locals 5

    .line 134
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->isLive()Z

    move-result v0

    .line 135
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings$Controls;->toggle:Landroid/widget/Button;

    if-eqz v0, :cond_0

    const-string v2, "End"

    goto :goto_0

    :cond_0
    const-string v2, "Start"

    :goto_0
    invoke-virtual {v1, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 136
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings$Controls;->toggle:Landroid/widget/Button;

    if-eqz v0, :cond_1

    const-string v2, "End Debug Logging"

    goto :goto_1

    :cond_1
    const-string v2, "Start Debug Logging"

    :goto_1
    invoke-virtual {v1, v2}, Landroid/widget/Button;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 137
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings$Controls;->toggle:Landroid/widget/Button;

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings;->access$400()I

    move-result v2

    goto :goto_2

    :cond_2
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings;->access$500()I

    move-result v2

    :goto_2
    invoke-virtual {v1, v2}, Landroid/widget/Button;->setTextColor(I)V

    .line 138
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings$Controls;->status:Landroid/widget/TextView;

    if-eqz v0, :cond_3

    const-string v2, "Running"

    goto :goto_3

    :cond_3
    const-string v2, "Idle"

    :goto_3
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 139
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings$Controls;->indicator:Landroid/graphics/drawable/GradientDrawable;

    if-eqz v0, :cond_4

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings;->access$500()I

    move-result v2

    goto :goto_4

    :cond_4
    const/16 v2, 0xe8

    const/16 v3, 0xec

    const/16 v4, 0xe6

    invoke-static {v4, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    :goto_4
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 140
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings$Controls;->startDivider:Landroid/view/View;

    const/4 v2, 0x0

    if-eqz v0, :cond_5

    const/4 v0, 0x4

    goto :goto_5

    :cond_5
    move v0, v2

    :goto_5
    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 141
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->latest()Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;

    move-result-object v0

    if-eqz v0, :cond_6

    const/4 v2, 0x1

    .line 142
    :cond_6
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings$Controls;->save:Landroid/widget/Button;

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setEnabled(Z)V

    .line 143
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings$Controls;->save:Landroid/widget/Button;

    if-eqz v2, :cond_7

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings;->access$600()I

    move-result v1

    goto :goto_6

    :cond_7
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings;->access$700()I

    move-result v1

    :goto_6
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextColor(I)V

    .line 144
    return-void
.end method
