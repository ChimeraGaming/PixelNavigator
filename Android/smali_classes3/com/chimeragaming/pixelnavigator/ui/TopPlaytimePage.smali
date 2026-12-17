.class public final Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;
.super Ljava/lang/Object;
.source "TopPlaytimePage.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;,
        Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;
    }
.end annotation


# static fields
.field private static final BLUE:I

.field private static final LINE:I

.field private static final MUTED:I

.field private static final PAGE_SIZE:I = 0x7

.field private static final SORTS:[Ljava/lang/String;

.field private static final WHITE:I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 31
    const/16 v0, 0xf2

    const/16 v1, 0xfb

    const/16 v2, 0xea

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->WHITE:I

    .line 32
    const/16 v0, 0xb8

    const/16 v1, 0xd0

    const/16 v2, 0x9e

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->MUTED:I

    .line 33
    const/16 v0, 0xb1

    const/16 v1, 0xff

    const/16 v2, 0x3d

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->BLUE:I

    .line 34
    const/16 v0, 0x46

    const/16 v1, 0x62

    const/16 v2, 0x1e

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->LINE:I

    .line 36
    const-string v0, "Last Played"

    const-string v1, "Times Played"

    const-string v2, "Playtime"

    const-string v3, "Title"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->SORTS:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$100(Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;)V
    .locals 0

    .line 30
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->render(Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;)V

    return-void
.end method

.method private static addCell(Landroid/app/Activity;Landroid/widget/LinearLayout;Landroid/view/View;F)V
    .locals 3

    .line 134
    const/4 v0, 0x0

    invoke-static {p0, p2, p3, v0}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->cell(Landroid/app/Activity;Landroid/view/View;FZ)Landroid/widget/LinearLayout;

    move-result-object p2

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v0, v2, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p1, p2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 135
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->line(Landroid/app/Activity;)Landroid/view/View;

    move-result-object p2

    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result p0

    invoke-direct {p3, p0, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 136
    return-void
.end method

.method private static addLastCell(Landroid/app/Activity;Landroid/widget/LinearLayout;Landroid/view/View;F)V
    .locals 2

    .line 139
    const/4 v0, 0x0

    invoke-static {p0, p2, p3, v0}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->cell(Landroid/app/Activity;Landroid/view/View;FZ)Landroid/widget/LinearLayout;

    move-result-object p0

    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {p2, v0, v1, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p1, p0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 140
    return-void
.end method

.method private static box(Landroid/app/Activity;I)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    .line 78
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 79
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 80
    const/4 p1, 0x1

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result p1

    sget v1, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->LINE:I

    invoke-virtual {v0, p1, v1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 81
    const/4 p1, 0x4

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 82
    return-object v0
.end method

.method private static button(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 3

    .line 143
    const/16 v0, 0xc

    sget v1, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->WHITE:I

    invoke-static {p0, p1, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->text(Landroid/app/Activity;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p1

    .line 144
    const/16 v0, 0x11

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 145
    const/16 v0, 0x15

    const/16 v1, 0x24

    const/4 v2, 0x5

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->box(Landroid/app/Activity;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 146
    const/16 v0, 0x8

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v1

    const/4 v2, 0x0

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result p0

    invoke-virtual {p1, v1, v2, p0, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 147
    return-object p1
.end method

.method private static cell(Landroid/app/Activity;Landroid/view/View;FZ)Landroid/widget/LinearLayout;
    .locals 3

    .line 125
    new-instance p2, Landroid/widget/LinearLayout;

    invoke-direct {p2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 126
    const/16 v0, 0x10

    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 127
    const/16 v0, 0x8

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v0

    const/4 v1, 0x7

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p2, v0, v2, v1, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 128
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p2, p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 129
    if-eqz p3, :cond_0

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->box(Landroid/app/Activity;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    invoke-virtual {p2, p0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 130
    :cond_0
    return-object p2
.end method

.method private static dp(Landroid/app/Activity;I)I
    .locals 0

    .line 57
    int-to-float p1, p1

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private static gameRow(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;IZ)Landroid/widget/LinearLayout;
    .locals 4

    .line 189
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 190
    if-eqz p3, :cond_0

    const/16 p3, 0x12

    const/16 v1, 0x1f

    const/4 v2, 0x4

    goto :goto_0

    :cond_0
    const/16 p3, 0xd

    const/16 v1, 0x18

    const/4 v2, 0x2

    :goto_0
    invoke-static {v2, p3, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result p3

    invoke-virtual {v0, p3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 191
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    sget p3, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->WHITE:I

    const/16 v1, 0xb

    invoke-static {p0, p2, v1, p3}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->text(Landroid/app/Activity;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p2

    const p3, 0x3ee66666    # 0.45f

    invoke-static {p0, v0, p2, p3}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->addCell(Landroid/app/Activity;Landroid/widget/LinearLayout;Landroid/view/View;F)V

    .line 192
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->titleCell(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;)Landroid/widget/LinearLayout;

    move-result-object p2

    const p3, 0x404ccccd    # 3.2f

    invoke-static {p0, v0, p2, p3}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->addCell(Landroid/app/Activity;Landroid/widget/LinearLayout;Landroid/view/View;F)V

    .line 193
    iget-object p2, p1, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;->system:Ljava/lang/String;

    invoke-static {p2}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->systemName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    sget p3, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->MUTED:I

    invoke-static {p0, p2, v1, p3}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->text(Landroid/app/Activity;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p2

    const p3, 0x400ccccd    # 2.2f

    invoke-static {p0, v0, p2, p3}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->addCell(Landroid/app/Activity;Landroid/widget/LinearLayout;Landroid/view/View;F)V

    .line 194
    iget-wide v2, p1, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;->time:J

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/GamePlaytime;->compactDuration(J)Ljava/lang/String;

    move-result-object p2

    sget v2, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->WHITE:I

    invoke-static {p0, p2, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->text(Landroid/app/Activity;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p2

    .line 195
    iget-wide v2, p1, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;->time:J

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/GamePlaytime;->readableDuration(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 196
    const v2, 0x3fc66666    # 1.55f

    invoke-static {p0, v0, p2, v2}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->addCell(Landroid/app/Activity;Landroid/widget/LinearLayout;Landroid/view/View;F)V

    .line 197
    iget-wide v2, p1, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;->last:J

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->lastPlayed(J)Ljava/lang/String;

    move-result-object p2

    sget v2, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->MUTED:I

    invoke-static {p0, p2, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->text(Landroid/app/Activity;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p2

    invoke-static {p0, v0, p2, p3}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->addCell(Landroid/app/Activity;Landroid/widget/LinearLayout;Landroid/view/View;F)V

    .line 198
    iget-wide p2, p1, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;->launches:J

    const-wide/16 v2, 0x0

    cmp-long p2, p2, v2

    if-lez p2, :cond_1

    iget-wide p1, p1, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;->launches:J

    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_1
    iget-wide p1, p1, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;->last:J

    cmp-long p1, p1, v2

    if-lez p1, :cond_2

    const-string p1, "-"

    goto :goto_1

    :cond_2
    const-string p1, "0"

    .line 199
    :goto_1
    sget p2, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->WHITE:I

    invoke-static {p0, p1, v1, p2}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->text(Landroid/app/Activity;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p1

    const/high16 p2, 0x3fa00000    # 1.25f

    invoke-static {p0, v0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->addLastCell(Landroid/app/Activity;Landroid/widget/LinearLayout;Landroid/view/View;F)V

    .line 200
    return-object v0
.end method

.method private static header(Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;)Landroid/widget/LinearLayout;
    .locals 5

    .line 162
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;->activity:Landroid/app/Activity;

    .line 163
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 164
    const/16 v2, 0x1f

    const/16 v3, 0x33

    const/16 v4, 0x8

    invoke-static {v4, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 165
    const-string v2, "#"

    const/4 v3, -0x1

    invoke-static {p0, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->headerCell(Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v2

    const v4, 0x3ee66666    # 0.45f

    invoke-static {v0, v1, v2, v4}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->addCell(Landroid/app/Activity;Landroid/widget/LinearLayout;Landroid/view/View;F)V

    .line 166
    const-string v2, "Title"

    const/4 v4, 0x1

    invoke-static {p0, v2, v4}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->headerCell(Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v2

    const v4, 0x404ccccd    # 3.2f

    invoke-static {v0, v1, v2, v4}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->addCell(Landroid/app/Activity;Landroid/widget/LinearLayout;Landroid/view/View;F)V

    .line 167
    const-string v2, "System"

    invoke-static {p0, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->headerCell(Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v2

    const v3, 0x400ccccd    # 2.2f

    invoke-static {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->addCell(Landroid/app/Activity;Landroid/widget/LinearLayout;Landroid/view/View;F)V

    .line 168
    const-string v2, "Playtime"

    const/4 v4, 0x0

    invoke-static {p0, v2, v4}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->headerCell(Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v2

    const v4, 0x3fc66666    # 1.55f

    invoke-static {v0, v1, v2, v4}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->addCell(Landroid/app/Activity;Landroid/widget/LinearLayout;Landroid/view/View;F)V

    .line 169
    const-string v2, "Last Played"

    const/4 v4, 0x2

    invoke-static {p0, v2, v4}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->headerCell(Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v2

    invoke-static {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->addCell(Landroid/app/Activity;Landroid/widget/LinearLayout;Landroid/view/View;F)V

    .line 170
    const-string v2, "Times Played"

    const/4 v3, 0x3

    invoke-static {p0, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->headerCell(Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object p0

    const/high16 v2, 0x3fa00000    # 1.25f

    invoke-static {v0, v1, p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->addLastCell(Landroid/app/Activity;Landroid/widget/LinearLayout;Landroid/view/View;F)V

    .line 171
    return-object v1
.end method

.method private static headerCell(Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;Ljava/lang/String;I)Landroid/widget/TextView;
    .locals 3

    .line 151
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;->activity:Landroid/app/Activity;

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;->sortIndex:I

    if-ne v1, p2, :cond_0

    sget v1, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->BLUE:I

    goto :goto_0

    :cond_0
    sget v1, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->WHITE:I

    :goto_0
    const/16 v2, 0xc

    invoke-static {v0, p1, v2, v1}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->text(Landroid/app/Activity;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p1

    .line 152
    if-ltz p2, :cond_1

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$$ExternalSyntheticLambda7;-><init>(Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;I)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 158
    :cond_1
    return-object p1
.end method

.method static synthetic lambda$headerCell$0(Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;ILandroid/view/View;)V
    .locals 2

    .line 153
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;->sortIndex:I

    .line 154
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;->sortButton:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Sort by "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->SORTS:[Ljava/lang/String;

    aget-object p1, v1, p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " \u25be"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 155
    const/4 p1, 0x0

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;->page:I

    .line 156
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->render(Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;)V

    .line 157
    return-void
.end method

.method static synthetic lambda$show$1(Landroid/app/Activity;Landroid/widget/LinearLayout;Landroid/view/View;)V
    .locals 3

    .line 275
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    const-string v0, "showSystems"

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {p2, v0, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    .line 276
    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 277
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 278
    new-array p1, v1, [Ljava/lang/Object;

    invoke-virtual {p2, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 279
    :catch_0
    move-exception p0

    :goto_0
    nop

    .line 280
    return-void
.end method

.method static synthetic lambda$show$2(Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;I)V
    .locals 3

    .line 313
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;->systemIndex:I

    .line 314
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;->systemButton:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;->systems:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " \u25be"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 315
    const/4 p1, 0x0

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;->page:I

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->render(Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;)V

    .line 316
    return-void
.end method

.method static synthetic lambda$show$3(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;Landroid/view/View;)V
    .locals 3

    .line 311
    iget-object p2, p1, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;->systemButton:Landroid/widget/TextView;

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;->systems:Ljava/util/List;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/String;

    .line 312
    invoke-interface {v0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;->systemIndex:I

    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$$ExternalSyntheticLambda6;

    invoke-direct {v2, p1}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$$ExternalSyntheticLambda6;-><init>(Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;)V

    .line 311
    invoke-static {p0, p2, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/DarkDropdown;->show(Landroid/app/Activity;Landroid/view/View;[Ljava/lang/String;ILcom/chimeragaming/pixelnavigator/ui/DarkDropdown$OnSelect;)V

    return-void
.end method

.method static synthetic lambda$show$4(Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;I)V
    .locals 3

    .line 323
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;->sortIndex:I

    .line 324
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;->sortButton:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Sort by "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->SORTS:[Ljava/lang/String;

    aget-object p1, v2, p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " \u25be"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 325
    const/4 p1, 0x0

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;->page:I

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->render(Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;)V

    .line 326
    return-void
.end method

.method static synthetic lambda$show$5(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;Landroid/view/View;)V
    .locals 3

    .line 321
    iget-object p2, p1, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;->sortButton:Landroid/widget/TextView;

    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->SORTS:[Ljava/lang/String;

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;->sortIndex:I

    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$$ExternalSyntheticLambda0;

    invoke-direct {v2, p1}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$$ExternalSyntheticLambda0;-><init>(Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;)V

    invoke-static {p0, p2, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/DarkDropdown;->show(Landroid/app/Activity;Landroid/view/View;[Ljava/lang/String;ILcom/chimeragaming/pixelnavigator/ui/DarkDropdown$OnSelect;)V

    return-void
.end method

.method static synthetic lambda$show$6(Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;Landroid/view/View;)V
    .locals 0

    .line 362
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;->page:I

    if-lez p1, :cond_0

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;->page:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;->page:I

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->render(Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;)V

    :cond_0
    return-void
.end method

.method static synthetic lambda$show$7(Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;Landroid/view/View;)V
    .locals 0

    .line 363
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;->page:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;->page:I

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->render(Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;)V

    return-void
.end method

.method private static lastPlayed(J)Ljava/lang/String;
    .locals 3

    .line 120
    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-gtz v0, :cond_0

    const-string p0, "-"

    return-object p0

    .line 121
    :cond_0
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "MMM d, yyyy  h:mm a"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1, p0, p1}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static line(Landroid/app/Activity;)Landroid/view/View;
    .locals 1

    .line 72
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 73
    sget p0, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->LINE:I

    invoke-virtual {v0, p0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 74
    return-object v0
.end method

.method static load(Landroid/app/Activity;)Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            ")",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;",
            ">;"
        }
    .end annotation

    .line 86
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 88
    :try_start_0
    const-string v1, "com.chimeragaming.pixelnavigator.GameRegistry"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 89
    const-string v2, "INSTANCE"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 90
    const-string v3, "getGames"

    const/4 v4, 0x0

    new-array v5, v4, [Ljava/lang/Class;

    invoke-virtual {v1, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v3, v4, [Ljava/lang/Object;

    invoke-virtual {v1, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 91
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/GamePlaytime;->sync(Landroid/content/Context;)V

    .line 92
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 93
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    .line 94
    new-instance v5, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;

    invoke-direct {v5}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;-><init>()V

    .line 95
    const-string v6, "getId"

    new-array v7, v4, [Ljava/lang/Class;

    invoke-virtual {v3, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    new-array v7, v4, [Ljava/lang/Object;

    invoke-virtual {v6, v2, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    iput-object v6, v5, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;->id:Ljava/lang/String;

    .line 96
    const-string v6, "getDisplayName"

    new-array v7, v4, [Ljava/lang/Class;

    invoke-virtual {v3, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    new-array v7, v4, [Ljava/lang/Object;

    invoke-virtual {v6, v2, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    iput-object v6, v5, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;->title:Ljava/lang/String;

    .line 97
    const-string v6, "getSystemId"

    new-array v7, v4, [Ljava/lang/Class;

    invoke-virtual {v3, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    new-array v7, v4, [Ljava/lang/Object;

    invoke-virtual {v6, v2, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    iput-object v6, v5, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;->system:Ljava/lang/String;

    .line 98
    const-string v6, "getArtworkRes"

    new-array v7, v4, [Ljava/lang/Class;

    invoke-virtual {v3, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v6, v4, [Ljava/lang/Object;

    invoke-virtual {v3, v2, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    iput v2, v5, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;->art:I

    .line 99
    iget-object v2, v5, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;->id:Ljava/lang/String;

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/GamePlaytime;->total(Landroid/content/Context;Ljava/lang/String;)J

    move-result-wide v2

    iput-wide v2, v5, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;->time:J

    .line 100
    iget-object v2, v5, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;->id:Ljava/lang/String;

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/GamePlaytime;->lastLaunch(Landroid/content/Context;Ljava/lang/String;)J

    move-result-wide v2

    iput-wide v2, v5, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;->last:J

    .line 101
    iget-object v2, v5, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;->id:Ljava/lang/String;

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/GamePlaytime;->launchCount(Landroid/content/Context;Ljava/lang/String;)J

    move-result-wide v2

    iput-wide v2, v5, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;->launches:J

    .line 102
    iget-wide v2, v5, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;->time:J

    const-wide/16 v6, 0x0

    cmp-long v2, v2, v6

    if-lez v2, :cond_0

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 103
    :cond_0
    goto/16 :goto_0

    .line 104
    :catch_0
    move-exception p0

    :cond_1
    nop

    .line 105
    return-object v0
.end method

.method private static render(Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;)V
    .locals 12

    .line 204
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 205
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;->query:Ljava/lang/String;

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 206
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;->games:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;

    .line 207
    iget v4, p0, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;->systemIndex:I

    if-lez v4, :cond_0

    iget-object v4, v3, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;->system:Ljava/lang/String;

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->systemName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;->systems:Ljava/util/List;

    iget v6, p0, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;->systemIndex:I

    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    goto :goto_0

    .line 208
    :cond_0
    iget-object v4, v3, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;->title:Ljava/lang/String;

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_1

    goto :goto_0

    .line 209
    :cond_1
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 210
    goto :goto_0

    .line 211
    :cond_2
    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$1;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$1;-><init>(Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;)V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 223
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x7

    add-int/2addr v1, v2

    const/4 v3, 0x1

    sub-int/2addr v1, v3

    div-int/2addr v1, v2

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 224
    iget v4, p0, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;->page:I

    sub-int/2addr v1, v3

    invoke-static {v4, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;->page:I

    .line 225
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;->rows:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 226
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;->page:I

    mul-int/2addr v1, v2

    .line 227
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    sub-int/2addr v4, v1

    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 228
    const/4 v5, 0x0

    move v6, v5

    :goto_1
    if-ge v6, v4, :cond_4

    .line 229
    add-int v7, v1, v6

    .line 230
    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;->activity:Landroid/app/Activity;

    invoke-interface {v0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;

    add-int/2addr v7, v3

    rem-int/lit8 v10, v6, 0x2

    if-ne v10, v3, :cond_3

    move v10, v3

    goto :goto_2

    :cond_3
    move v10, v5

    :goto_2
    invoke-static {v8, v9, v7, v10}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->gameRow(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;IZ)Landroid/widget/LinearLayout;

    move-result-object v7

    .line 231
    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;->rows:Landroid/widget/LinearLayout;

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v10, p0, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;->activity:Landroid/app/Activity;

    const/16 v11, 0x22

    invoke-static {v10, v11}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v10

    const/4 v11, -0x1

    invoke-direct {v9, v11, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v7, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 232
    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;->rows:Landroid/widget/LinearLayout;

    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;->activity:Landroid/app/Activity;

    invoke-static {v8}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->line(Landroid/app/Activity;)Landroid/view/View;

    move-result-object v8

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v10, p0, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;->activity:Landroid/app/Activity;

    invoke-static {v10, v3}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v10

    invoke-direct {v9, v11, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 228
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 234
    :cond_4
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;->range:Landroid/widget/TextView;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_5

    const-string v0, "Showing 0 games"

    goto :goto_3

    .line 235
    :cond_5
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Showing "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    add-int/lit8 v6, v1, 0x1

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " - "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    add-int/2addr v1, v2

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " of "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " games"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 234
    :goto_3
    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 236
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;->pageNumber:Landroid/widget/TextView;

    iget p0, p0, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;->page:I

    add-int/2addr p0, v3

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 237
    return-void
.end method

.method public static show(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .locals 18

    .line 240
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;-><init>(Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$1;)V

    .line 241
    iput-object v0, v2, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;->activity:Landroid/app/Activity;

    .line 242
    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->load(Landroid/app/Activity;)Ljava/util/List;

    move-result-object v3

    iput-object v3, v2, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;->games:Ljava/util/List;

    .line 243
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v2, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;->systems:Ljava/util/List;

    .line 244
    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;->systems:Ljava/util/List;

    const-string v4, "All Systems"

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 245
    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;->games:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;

    .line 246
    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;->system:Ljava/lang/String;

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->systemName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 247
    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;->systems:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_0

    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;->systems:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 248
    :cond_0
    goto :goto_0

    .line 249
    :cond_1
    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;->systems:Ljava/util/List;

    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;->systems:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    const/4 v5, 0x1

    invoke-interface {v3, v5, v4}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v3

    invoke-static {v3}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 250
    invoke-virtual/range {p1 .. p1}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    .line 251
    instance-of v4, v3, Landroid/widget/ScrollView;

    if-eqz v4, :cond_2

    invoke-interface {v3}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    instance-of v4, v4, Landroid/view/ViewGroup;

    if-eqz v4, :cond_2

    .line 252
    check-cast v3, Landroid/widget/ScrollView;

    .line 253
    invoke-virtual {v3}, Landroid/widget/ScrollView;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    check-cast v4, Landroid/view/ViewGroup;

    .line 254
    invoke-virtual {v4, v3}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v6

    .line 255
    invoke-virtual {v3}, Landroid/widget/ScrollView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v7

    .line 256
    invoke-virtual {v3, v1}, Landroid/widget/ScrollView;->removeView(Landroid/view/View;)V

    .line 257
    invoke-virtual {v4, v3}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 258
    invoke-virtual {v4, v1, v6, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 260
    :cond_2
    invoke-virtual/range {p1 .. p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 261
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 262
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 263
    const/16 v4, 0x18

    invoke-static {v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v6

    const/16 v7, 0xa

    invoke-static {v0, v7}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v8

    invoke-static {v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v4

    const/16 v9, 0xc

    invoke-static {v0, v9}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v10

    invoke-virtual {v3, v6, v8, v4, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 264
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setFocusableInTouchMode(Z)V

    .line 265
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    invoke-direct {v4, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 267
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 268
    const/16 v8, 0x10

    invoke-virtual {v4, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 269
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 270
    invoke-virtual {v10, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 271
    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->listTheme(Landroid/content/Context;)Z

    move-result v11

    if-eqz v11, :cond_3

    const-string v11, "Back to Games"

    goto :goto_1

    :cond_3
    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->familiesTheme(Landroid/content/Context;)Z

    move-result v11

    if-eqz v11, :cond_4

    .line 272
    const-string v11, "Back to Game Families"

    goto :goto_1

    :cond_4
    const-string v11, "Back to Systems"

    :goto_1
    sget v12, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->BLUE:I

    .line 271
    const/16 v13, 0xb

    invoke-static {v0, v11, v13, v12}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->text(Landroid/app/Activity;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v11

    .line 273
    new-instance v12, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$$ExternalSyntheticLambda1;

    invoke-direct {v12, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$$ExternalSyntheticLambda1;-><init>(Landroid/app/Activity;Landroid/widget/LinearLayout;)V

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 281
    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 282
    const/16 v1, 0x16

    sget v11, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->WHITE:I

    const-string v12, "PLAYTIME"

    invoke-static {v0, v12, v1, v11}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->text(Landroid/app/Activity;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    .line 283
    sget-object v11, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v1, v11, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 284
    invoke-virtual {v10, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 285
    const-string v1, "ON THIS DEVICE"

    sget v11, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->MUTED:I

    invoke-static {v0, v1, v7, v11}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->text(Landroid/app/Activity;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v10, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 286
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x40200000    # 2.5f

    const/4 v12, 0x0

    invoke-direct {v1, v12, v6, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v10, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 288
    new-instance v1, Landroid/widget/EditText;

    invoke-direct {v1, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 289
    invoke-virtual {v1, v5}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 290
    const/high16 v10, 0x41400000    # 12.0f

    invoke-virtual {v1, v10}, Landroid/widget/EditText;->setTextSize(F)V

    .line 291
    sget v10, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->WHITE:I

    invoke-virtual {v1, v10}, Landroid/widget/EditText;->setTextColor(I)V

    .line 292
    sget v10, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->MUTED:I

    invoke-virtual {v1, v10}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 293
    const-string v10, "Search games..."

    invoke-virtual {v1, v10}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 294
    const/16 v10, 0x15

    const/16 v11, 0x24

    const/4 v14, 0x5

    invoke-static {v14, v10, v11}, Landroid/graphics/Color;->rgb(III)I

    move-result v10

    invoke-static {v0, v10}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->box(Landroid/app/Activity;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v10

    invoke-virtual {v1, v10}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 295
    invoke-static {v0, v7}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v10

    invoke-static {v0, v7}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v11

    invoke-virtual {v1, v10, v12, v11, v12}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 296
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v11, 0x22

    invoke-static {v0, v11}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v14

    const v15, 0x3fcccccd    # 1.6f

    invoke-direct {v10, v12, v14, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 297
    const/4 v14, 0x6

    invoke-static {v0, v14}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v15

    invoke-static {v0, v14}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v13

    invoke-virtual {v10, v15, v12, v13, v12}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 298
    invoke-virtual {v4, v1, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 299
    new-instance v10, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$2;

    invoke-direct {v10, v2}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$2;-><init>(Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;)V

    invoke-virtual {v1, v10}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 307
    const-string v1, "All Systems \u25be"

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->button(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v2, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;->systemButton:Landroid/widget/TextView;

    .line 308
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v0, v11}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v10

    const v13, 0x3f8ccccd    # 1.1f

    invoke-direct {v1, v12, v10, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 309
    invoke-static {v0, v14}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v10

    invoke-virtual {v1, v12, v12, v10, v12}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 310
    iget-object v10, v2, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;->systemButton:Landroid/widget/TextView;

    invoke-virtual {v4, v10, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 311
    iget-object v1, v2, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;->systemButton:Landroid/widget/TextView;

    new-instance v10, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$$ExternalSyntheticLambda2;

    invoke-direct {v10, v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$$ExternalSyntheticLambda2;-><init>(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;)V

    invoke-virtual {v1, v10}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 317
    const-string v1, "Sort by Playtime \u25be"

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->button(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v2, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;->sortButton:Landroid/widget/TextView;

    .line 318
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v0, v11}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v10

    const v11, 0x3fb33333    # 1.4f

    invoke-direct {v1, v12, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 319
    const/16 v10, 0x8

    invoke-static {v0, v10}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v10

    invoke-virtual {v1, v12, v12, v10, v12}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 320
    iget-object v10, v2, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;->sortButton:Landroid/widget/TextView;

    invoke-virtual {v4, v10, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 321
    iget-object v1, v2, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;->sortButton:Landroid/widget/TextView;

    new-instance v10, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$$ExternalSyntheticLambda3;

    invoke-direct {v10, v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$$ExternalSyntheticLambda3;-><init>(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;)V

    invoke-virtual {v1, v10}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 328
    nop

    .line 329
    nop

    .line 330
    iget-object v1, v2, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;->games:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const-wide/16 v10, 0x0

    move-wide/from16 v16, v10

    move v13, v12

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;

    iget-wide v6, v15, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;->time:J

    add-long v16, v16, v6

    iget-wide v6, v15, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;->time:J

    cmp-long v6, v6, v10

    if-lez v6, :cond_5

    add-int/lit8 v13, v13, 0x1

    :cond_5
    const/4 v6, -0x1

    const/16 v7, 0xa

    goto :goto_2

    .line 331
    :cond_6
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 332
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 333
    invoke-static {v0, v9}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v6

    invoke-virtual {v1, v6, v12, v12, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 334
    const-string v6, "Total Playtime"

    sget v7, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->MUTED:I

    const/16 v9, 0xa

    invoke-static {v0, v6, v9, v7}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->text(Landroid/app/Activity;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 335
    invoke-static/range {v16 .. v17}, Lcom/chimeragaming/pixelnavigator/ui/GamePlaytime;->compactDuration(J)Ljava/lang/String;

    move-result-object v6

    sget v7, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->BLUE:I

    invoke-static {v0, v6, v8, v7}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->text(Landroid/app/Activity;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v6

    .line 336
    invoke-static/range {v16 .. v17}, Lcom/chimeragaming/pixelnavigator/ui/GamePlaytime;->readableDuration(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 337
    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 338
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " Games"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    sget v7, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->MUTED:I

    const/16 v9, 0xa

    invoke-static {v0, v6, v9, v7}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->text(Landroid/app/Activity;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 339
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3fc00000    # 1.5f

    const/4 v9, -0x2

    invoke-direct {v6, v12, v9, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 340
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v6, 0x3c

    invoke-static {v0, v6}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v6

    const/4 v7, -0x1

    invoke-direct {v1, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 342
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 343
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 344
    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->header(Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;)Landroid/widget/LinearLayout;

    move-result-object v4

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v7, 0x1c

    invoke-static {v0, v7}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v10

    const/4 v11, -0x1

    invoke-direct {v6, v11, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 345
    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->line(Landroid/app/Activity;)Landroid/view/View;

    move-result-object v4

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v10

    invoke-direct {v6, v11, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 346
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v4, v2, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;->rows:Landroid/widget/LinearLayout;

    .line 347
    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;->rows:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 348
    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;->rows:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 349
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v4, v5, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 350
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 351
    invoke-virtual {v1, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 352
    const-string v4, ""

    sget v5, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->MUTED:I

    const/16 v6, 0xb

    invoke-static {v0, v4, v6, v5}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->text(Landroid/app/Activity;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v2, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;->range:Landroid/widget/TextView;

    .line 353
    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;->range:Landroid/widget/TextView;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v8, -0x1

    invoke-direct {v5, v12, v8, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 354
    const-string v4, "<"

    invoke-static {v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->button(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v4

    .line 355
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v6, 0x1e

    invoke-static {v0, v6}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v8

    invoke-static {v0, v7}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v9

    invoke-direct {v5, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 356
    const-string v5, "1"

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->button(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, v2, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;->pageNumber:Landroid/widget/TextView;

    .line 357
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v0, v6}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v8

    invoke-static {v0, v7}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v9

    invoke-direct {v5, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 358
    invoke-static {v0, v14}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v8

    invoke-static {v0, v14}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v9

    invoke-virtual {v5, v8, v12, v9, v12}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 359
    iget-object v8, v2, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;->pageNumber:Landroid/widget/TextView;

    invoke-virtual {v1, v8, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 360
    const-string v5, ">"

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->button(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v5

    .line 361
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v0, v6}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v9

    invoke-static {v0, v7}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v7

    invoke-direct {v8, v9, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 362
    new-instance v7, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$$ExternalSyntheticLambda4;

    invoke-direct {v7, v2}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$$ExternalSyntheticLambda4;-><init>(Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;)V

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 363
    new-instance v4, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$$ExternalSyntheticLambda5;

    invoke-direct {v4, v2}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$$ExternalSyntheticLambda5;-><init>(Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;)V

    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 364
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v0, v6}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v5

    const/4 v6, -0x1

    invoke-direct {v4, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 365
    const/4 v5, 0x7

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v0

    invoke-virtual {v4, v12, v0, v12, v12}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 366
    invoke-virtual {v3, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 367
    invoke-virtual {v3}, Landroid/widget/LinearLayout;->requestFocus()Z

    .line 368
    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->render(Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;)V

    .line 369
    return-void
.end method

.method static systemName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 109
    if-nez p0, :cond_0

    const-string p0, "Unknown"

    return-object p0

    .line 110
    :cond_0
    const-string v0, "nes"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_a

    const-string v0, "famicom"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_4

    .line 111
    :cond_1
    const-string v0, "gba"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_9

    const-string v0, "game_boy_advance"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_3

    .line 112
    :cond_2
    const-string v0, "game_boy"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_8

    const-string v0, "game_boy_color"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 113
    const-string v0, "gb"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_8

    const-string v0, "gbc"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_2

    .line 114
    :cond_3
    const-string v0, "ps1"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_7

    const-string v0, "playstation"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_1

    .line 115
    :cond_4
    const-string v0, "ps2"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_6

    const-string v0, "playstation_2"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_0

    .line 116
    :cond_5
    const/16 v0, 0x5f

    const/16 v1, 0x20

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 115
    :cond_6
    :goto_0
    const-string p0, "PlayStation 2"

    return-object p0

    .line 114
    :cond_7
    :goto_1
    const-string p0, "PlayStation"

    return-object p0

    .line 113
    :cond_8
    :goto_2
    const-string p0, "Game Boy / Game Boy Color"

    return-object p0

    .line 111
    :cond_9
    :goto_3
    const-string p0, "Game Boy Advance"

    return-object p0

    .line 110
    :cond_a
    :goto_4
    const-string p0, "Nintendo Entertainment System"

    return-object p0
.end method

.method private static text(Landroid/app/Activity;Ljava/lang/String;II)Landroid/widget/TextView;
    .locals 1

    .line 61
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 62
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 63
    int-to-float p0, p2

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 64
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 65
    const/16 p0, 0x10

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setGravity(I)V

    .line 66
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 67
    sget-object p0, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 68
    return-object v0
.end method

.method private static titleCell(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;)Landroid/widget/LinearLayout;
    .locals 5

    .line 175
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 176
    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 177
    new-instance v1, Landroid/widget/ImageView;

    invoke-direct {v1, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 178
    iget v2, p1, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;->art:I

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 179
    sget-object v2, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 180
    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;->id:Ljava/lang/String;

    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;->title:Ljava/lang/String;

    invoke-static {p0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->wrap(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    .line 181
    const/16 v3, 0x1d

    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v4

    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v3

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 180
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 182
    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;->title:Ljava/lang/String;

    const/16 v1, 0xb

    sget v2, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->WHITE:I

    invoke-static {p0, p1, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->text(Landroid/app/Activity;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p1

    .line 183
    const/16 v1, 0x9

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result p0

    const/4 v1, 0x0

    invoke-virtual {p1, p0, v1, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 184
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {p0, v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p1, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 185
    return-object v0
.end method
