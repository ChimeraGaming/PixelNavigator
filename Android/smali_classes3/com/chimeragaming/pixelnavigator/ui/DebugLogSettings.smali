.class public final Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings;
.super Ljava/lang/Object;
.source "DebugLogSettings.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings$Controls;
    }
.end annotation


# static fields
.field private static final ATTACHED_CONTROLS:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings$Controls;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final BLUE:I

.field private static final GREEN:I

.field private static final MUTED:I

.field private static final RED:I

.field private static final STATUS:I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 18
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings;->ATTACHED_CONTROLS:Ljava/util/WeakHashMap;

    .line 19
    const/16 v0, 0x51

    const/16 v1, 0xae

    const/16 v2, 0xff

    invoke-static {v0, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings;->BLUE:I

    .line 20
    const/16 v0, 0xb4

    const/16 v1, 0xc5

    const/16 v3, 0xa6

    invoke-static {v3, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings;->MUTED:I

    .line 21
    const/16 v0, 0xcf

    const/16 v1, 0xd8

    const/16 v3, 0xc8

    invoke-static {v3, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings;->STATUS:I

    .line 22
    const/16 v0, 0x2e

    const/16 v1, 0xe6

    const/16 v3, 0x48

    invoke-static {v0, v1, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings;->GREEN:I

    .line 23
    invoke-static {v2, v3, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings;->RED:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()I
    .locals 1

    .line 17
    sget v0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings;->STATUS:I

    return v0
.end method

.method static synthetic access$100(Landroid/app/Activity;I)I
    .locals 0

    .line 17
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings;->dp(Landroid/app/Activity;I)I

    move-result p0

    return p0
.end method

.method static synthetic access$200(Landroid/app/Activity;)Landroid/view/View;
    .locals 0

    .line 17
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings;->separator(Landroid/app/Activity;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300(Landroid/app/Activity;ILjava/lang/String;)Landroid/widget/Button;
    .locals 0

    .line 17
    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings;->button(Landroid/app/Activity;ILjava/lang/String;)Landroid/widget/Button;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$400()I
    .locals 1

    .line 17
    sget v0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings;->RED:I

    return v0
.end method

.method static synthetic access$500()I
    .locals 1

    .line 17
    sget v0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings;->GREEN:I

    return v0
.end method

.method static synthetic access$600()I
    .locals 1

    .line 17
    sget v0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings;->BLUE:I

    return v0
.end method

.method static synthetic access$700()I
    .locals 1

    .line 17
    sget v0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings;->MUTED:I

    return v0
.end method

.method static synthetic access$800()Ljava/util/WeakHashMap;
    .locals 1

    .line 17
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings;->ATTACHED_CONTROLS:Ljava/util/WeakHashMap;

    return-object v0
.end method

.method static synthetic access$900(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;)V
    .locals 0

    .line 17
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings;->confirmSave(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;)V

    return-void
.end method

.method public static attach(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .locals 3

    .line 28
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->initialize(Landroid/app/Activity;)V

    .line 29
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings$Controls;

    invoke-direct {v0, p0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings$Controls;-><init>(Landroid/app/Activity;)V

    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {p0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 30
    return-void
.end method

.method private static button(Landroid/app/Activity;ILjava/lang/String;)Landroid/widget/Button;
    .locals 3

    .line 37
    new-instance v0, Landroid/widget/Button;

    const/4 v1, 0x0

    const v2, 0x101032b

    invoke-direct {v0, p0, v1, v2}, Landroid/widget/Button;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 38
    invoke-virtual {v0, p2}, Landroid/widget/Button;->setTag(Ljava/lang/Object;)V

    .line 39
    const/4 p2, 0x0

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 40
    or-int/lit8 p1, p1, 0x10

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setGravity(I)V

    .line 41
    const/high16 p1, 0x41700000    # 15.0f

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setTextSize(F)V

    .line 42
    const/4 p1, 0x6

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings;->dp(Landroid/app/Activity;I)I

    move-result v1

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings;->dp(Landroid/app/Activity;I)I

    move-result p1

    invoke-virtual {v0, v1, p2, p1, p2}, Landroid/widget/Button;->setPadding(IIII)V

    .line 43
    const/16 p1, 0x30

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings;->dp(Landroid/app/Activity;I)I

    move-result p2

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setMinWidth(I)V

    .line 44
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings;->dp(Landroid/app/Activity;I)I

    move-result p2

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setMinimumWidth(I)V

    .line 45
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings;->dp(Landroid/app/Activity;I)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setMinimumHeight(I)V

    .line 46
    return-object v0
.end method

.method private static confirmSave(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;)V
    .locals 3

    .line 57
    if-nez p1, :cond_0

    return-void

    .line 58
    :cond_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 59
    const-string v1, "Save Latest Debug Log"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 60
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;->fileName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n\nSave this text file to attach to a GitHub issue."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 61
    const-string v1, "Cancel"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings$$ExternalSyntheticLambda0;-><init>(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;)V

    .line 62
    const-string p0, "Save"

    invoke-virtual {v0, p0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 66
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    .line 58
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/PopupTheme;->show(Landroid/app/Dialog;)V

    .line 67
    return-void
.end method

.method private static dp(Landroid/app/Activity;I)I
    .locals 0

    .line 33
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

.method static synthetic lambda$confirmSave$0(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;Landroid/content/DialogInterface;I)V
    .locals 1

    .line 62
    new-instance p2, Landroid/content/Intent;

    const-class p3, Lcom/chimeragaming/pixelnavigator/ui/DebugLogExportActivity;

    invoke-direct {p2, p0, p3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 64
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;->fileName()Ljava/lang/String;

    move-result-object p3

    const-string v0, "name"

    invoke-virtual {p2, v0, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p2

    .line 65
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;->text()Ljava/lang/String;

    move-result-object p1

    const-string p3, "text"

    invoke-virtual {p2, p3, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 62
    invoke-virtual {p0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private static separator(Landroid/app/Activity;)Landroid/view/View;
    .locals 1

    .line 50
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 51
    sget p0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSettings;->STATUS:I

    invoke-virtual {v0, p0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 52
    const/4 p0, 0x2

    invoke-virtual {v0, p0}, Landroid/view/View;->setImportantForAccessibility(I)V

    .line 53
    return-object v0
.end method
