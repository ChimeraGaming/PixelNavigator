.class public final Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;
.super Landroid/view/View;
.source "RomLibrarySetup.java"


# instance fields
.field private final activity:Landroid/app/Activity;

.field private final background:Landroid/graphics/Bitmap;

.field private final imagePaint:Landroid/graphics/Paint;

.field private final link:Landroid/graphics/RectF;

.field private missing:Z

.field private final negative:Landroid/graphics/RectF;

.field private final noImage:Landroid/graphics/Bitmap;

.field private final positive:Landroid/graphics/RectF;

.field private final skip:Landroid/graphics/RectF;

.field private final textPaint:Landroid/graphics/Paint;

.field private final yesImage:Landroid/graphics/Bitmap;


# direct methods
.method private constructor <init>(Landroid/app/Activity;Z)V
    .locals 2

    .line 35
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 26
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->imagePaint:Landroid/graphics/Paint;

    .line 27
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->textPaint:Landroid/graphics/Paint;

    .line 28
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->negative:Landroid/graphics/RectF;

    .line 29
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->positive:Landroid/graphics/RectF;

    .line 30
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->link:Landroid/graphics/RectF;

    .line 31
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->skip:Landroid/graphics/RectF;

    .line 36
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->activity:Landroid/app/Activity;

    .line 37
    iput-boolean p2, p0, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->missing:Z

    .line 38
    const-string p1, "retroarch_setup_background"

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->load(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->background:Landroid/graphics/Bitmap;

    .line 39
    const-string p1, "retroarch_setup_no"

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->load(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->noImage:Landroid/graphics/Bitmap;

    .line 40
    const-string p1, "retroarch_setup_yes"

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->load(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->yesImage:Landroid/graphics/Bitmap;

    .line 41
    if-eqz p2, :cond_0

    const-string p1, "ROM Library not found. Link ROM Library or skip."

    goto :goto_0

    .line 42
    :cond_0
    const-string p1, "Set up ROM Library. No or Yes."

    .line 41
    :goto_0
    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 43
    return-void
.end method

.method private drawChoice(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFLandroid/graphics/RectF;)V
    .locals 3

    .line 139
    if-nez p2, :cond_0

    return-void

    .line 140
    :cond_0
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, p5

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    .line 141
    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr v0, v1

    sub-float v2, p3, v0

    mul-float/2addr p5, v1

    sub-float v1, p4, p5

    add-float/2addr p3, v0

    add-float/2addr p4, p5

    invoke-virtual {p6, v2, v1, p3, p4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 142
    const/4 p3, 0x0

    iget-object p4, p0, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->imagePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p6, p4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 143
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->getWidth()I

    move-result p1

    neg-int p1, p1

    int-to-float p1, p1

    const p2, 0x3cf5c28f    # 0.03f

    mul-float/2addr p1, p2

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->getHeight()I

    move-result p2

    neg-int p2, p2

    int-to-float p2, p2

    const p3, 0x3d23d70a    # 0.04f

    mul-float/2addr p2, p3

    invoke-virtual {p6, p1, p2}, Landroid/graphics/RectF;->inset(FF)V

    .line 144
    return-void
.end method

.method private findLibrary()V
    .locals 6

    .line 68
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->activity:Landroid/app/Activity;

    const-string v1, "pixelnavigator_system_rom_folders"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 69
    const-string v1, "root_rom_directory"

    const/4 v3, 0x0

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 70
    if-eqz v0, :cond_0

    .line 71
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->activity:Landroid/app/Activity;

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->pickForSetup(Landroid/app/Activity;Landroid/net/Uri;)V

    .line 72
    return-void

    .line 74
    :cond_0
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    .line 75
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 76
    if-eqz v0, :cond_3

    .line 77
    array-length v1, v0

    :goto_0
    if-ge v2, v1, :cond_3

    aget-object v3, v0, v2

    .line 78
    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    .line 79
    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_2

    const-string v5, "roms"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    const-string v5, "rom"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 80
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "primary:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 81
    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 80
    const-string v1, "com.android.externalstorage.documents"

    invoke-static {v1, v0}, Landroid/provider/DocumentsContract;->buildTreeDocumentUri(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 82
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->activity:Landroid/app/Activity;

    invoke-static {v1, v0}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->pickForSetup(Landroid/app/Activity;Landroid/net/Uri;)V

    .line 83
    return-void

    .line 77
    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 87
    :cond_3
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->showMissing(Landroid/app/Activity;)V

    .line 88
    return-void
.end method

.method private static finish(Landroid/app/Activity;)V
    .locals 0

    .line 64
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->show(Landroid/app/Activity;)V

    .line 65
    return-void
.end method

.method static synthetic lambda$show$0(Landroid/app/Activity;)V
    .locals 0

    .line 51
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->finish(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic lambda$showMissing$1(Landroid/app/Activity;)V
    .locals 0

    .line 55
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->finish(Landroid/app/Activity;)V

    return-void
.end method

.method private load(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 3

    .line 46
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "drawable"

    invoke-virtual {v0, p1, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 47
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-static {v0, p1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method public static selectionFinished(Landroid/app/Activity;Z)V
    .locals 0

    .line 59
    if-eqz p1, :cond_0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/PermissionsSetup;->show(Landroid/app/Activity;)V

    goto :goto_0

    .line 60
    :cond_0
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->showMissing(Landroid/app/Activity;)V

    .line 61
    :goto_0
    return-void
.end method

.method public static show(Landroid/app/Activity;)V
    .locals 2

    .line 51
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;-><init>(Landroid/app/Activity;Z)V

    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup$$ExternalSyntheticLambda0;-><init>(Landroid/app/Activity;)V

    invoke-static {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/SetupPageClose;->show(Landroid/app/Activity;Landroid/view/View;Ljava/lang/Runnable;)V

    .line 52
    return-void
.end method

.method public static showMissing(Landroid/app/Activity;)V
    .locals 2

    .line 55
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;-><init>(Landroid/app/Activity;Z)V

    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup$$ExternalSyntheticLambda1;-><init>(Landroid/app/Activity;)V

    invoke-static {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/SetupPageClose;->show(Landroid/app/Activity;Landroid/view/View;Ljava/lang/Runnable;)V

    .line 56
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 15

    .line 91
    move-object v7, p0

    move-object/from16 v8, p1

    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 92
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->getWidth()I

    move-result v0

    int-to-float v9, v0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->getHeight()I

    move-result v0

    int-to-float v0, v0

    .line 93
    const/4 v1, 0x7

    const/16 v2, 0x11

    const/4 v3, 0x2

    invoke-static {v3, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v8, v1}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 94
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->background:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_0

    .line 96
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->background:Landroid/graphics/Bitmap;

    new-instance v2, Landroid/graphics/Rect;

    iget-object v3, v7, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->background:Landroid/graphics/Bitmap;

    .line 97
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    const/4 v4, 0x5

    sub-int/2addr v3, v4

    iget-object v5, v7, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->background:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    sub-int/2addr v5, v4

    invoke-direct {v2, v4, v4, v3, v5}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v3, Landroid/graphics/RectF;

    const/4 v4, 0x0

    invoke-direct {v3, v4, v4, v9, v0}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v4, v7, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->imagePaint:Landroid/graphics/Paint;

    .line 96
    invoke-virtual {v8, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 100
    :cond_0
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->textPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 v3, 0x0

    invoke-static {v2, v3}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 101
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->textPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 102
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->textPaint:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 103
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->textPaint:Landroid/graphics/Paint;

    const v2, 0x3d408312    # 0.047f

    mul-float/2addr v2, v0

    const v3, 0x3d3020c5    # 0.043f

    mul-float/2addr v3, v9

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 104
    iget-boolean v1, v7, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->missing:Z

    if-eqz v1, :cond_1

    const-string v1, "ROM Library was not found."

    goto :goto_0

    .line 105
    :cond_1
    const-string v1, "Set up your ROM Library now?"

    :goto_0
    const/high16 v2, 0x3f000000    # 0.5f

    mul-float v3, v9, v2

    const v4, 0x3f147ae1    # 0.58f

    mul-float/2addr v4, v0

    iget-object v5, v7, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->textPaint:Landroid/graphics/Paint;

    .line 104
    invoke-virtual {v8, v1, v3, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 106
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->textPaint:Landroid/graphics/Paint;

    const/16 v4, 0xbe

    const/16 v5, 0xc8

    const/16 v6, 0xcf

    invoke-static {v4, v5, v6}, Landroid/graphics/Color;->rgb(III)I

    move-result v10

    invoke-virtual {v1, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 107
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->textPaint:Landroid/graphics/Paint;

    const v10, 0x3ced9168    # 0.029f

    mul-float/2addr v10, v0

    const v11, 0x3ce56042    # 0.028f

    mul-float/2addr v11, v9

    invoke-static {v10, v11}, Ljava/lang/Math;->min(FF)F

    move-result v10

    invoke-virtual {v1, v10}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 108
    iget-boolean v1, v7, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->missing:Z

    if-eqz v1, :cond_2

    const-string v1, "Please link your ROM Library below."

    goto :goto_1

    .line 109
    :cond_2
    const-string v1, "We will find your NES, GB/GBC, GBA, PS1 and PS2 folders."

    :goto_1
    const v10, 0x3f266666    # 0.65f

    mul-float/2addr v10, v0

    iget-object v11, v7, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->textPaint:Landroid/graphics/Paint;

    .line 108
    invoke-virtual {v8, v1, v3, v10, v11}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 111
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->negative:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->setEmpty()V

    .line 112
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->positive:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->setEmpty()V

    .line 113
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->link:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->setEmpty()V

    .line 114
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->skip:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->setEmpty()V

    .line 115
    iget-boolean v1, v7, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->missing:Z

    if-eqz v1, :cond_3

    .line 116
    const v1, 0x3ed70a3d    # 0.42f

    mul-float/2addr v1, v9

    const v10, 0x3f051eb8    # 0.52f

    mul-float/2addr v10, v0

    invoke-static {v1, v10}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 117
    const v10, 0x3dd70a3d    # 0.105f

    mul-float/2addr v10, v0

    .line 118
    iget-object v11, v7, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->link:Landroid/graphics/RectF;

    sub-float v12, v9, v1

    mul-float/2addr v12, v2

    const v13, 0x3f3ae148    # 0.73f

    mul-float/2addr v13, v0

    add-float v14, v9, v1

    mul-float/2addr v14, v2

    add-float/2addr v10, v13

    invoke-virtual {v11, v12, v13, v14, v10}, Landroid/graphics/RectF;->set(FFFF)V

    .line 119
    iget-object v10, v7, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->textPaint:Landroid/graphics/Paint;

    const/16 v11, 0x90

    const/16 v12, 0xd7

    const/16 v13, 0xc

    invoke-static {v13, v11, v12}, Landroid/graphics/Color;->rgb(III)I

    move-result v11

    invoke-virtual {v10, v11}, Landroid/graphics/Paint;->setColor(I)V

    .line 120
    iget-object v10, v7, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->textPaint:Landroid/graphics/Paint;

    sget-object v11, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v10, v11}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 121
    iget-object v10, v7, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->textPaint:Landroid/graphics/Paint;

    const v11, 0x3b03126f    # 0.002f

    mul-float/2addr v11, v0

    const/high16 v12, 0x40000000    # 2.0f

    invoke-static {v12, v11}, Ljava/lang/Math;->max(FF)F

    move-result v11

    invoke-virtual {v10, v11}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 122
    iget-object v10, v7, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->link:Landroid/graphics/RectF;

    const v11, 0x3c75c28f    # 0.015f

    mul-float/2addr v11, v0

    iget-object v12, v7, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {v8, v10, v11, v11, v12}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 123
    iget-object v10, v7, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->textPaint:Landroid/graphics/Paint;

    sget-object v11, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v10, v11}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 124
    iget-object v10, v7, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->textPaint:Landroid/graphics/Paint;

    sget-object v11, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v10, v11}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 125
    iget-object v10, v7, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->textPaint:Landroid/graphics/Paint;

    const v11, 0x3d1ba5e3    # 0.038f

    mul-float/2addr v11, v0

    const v12, 0x3d99999a    # 0.075f

    mul-float/2addr v1, v12

    invoke-static {v11, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 126
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->link:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    iget-object v10, v7, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {v10}, Landroid/graphics/Paint;->ascent()F

    move-result v10

    iget-object v11, v7, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {v11}, Landroid/graphics/Paint;->descent()F

    move-result v11

    add-float/2addr v10, v11

    mul-float/2addr v10, v2

    sub-float/2addr v1, v10

    iget-object v2, v7, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->textPaint:Landroid/graphics/Paint;

    const-string v10, "LINK ROM LIBRARY"

    invoke-virtual {v8, v10, v3, v1, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 127
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->skip:Landroid/graphics/RectF;

    const v2, 0x3ea3d70a    # 0.32f

    mul-float/2addr v2, v9

    const v10, 0x3f5c28f6    # 0.86f

    mul-float/2addr v10, v0

    const v11, 0x3f2e147b    # 0.68f

    mul-float/2addr v9, v11

    const v11, 0x3f7ae148    # 0.98f

    mul-float/2addr v11, v0

    invoke-virtual {v1, v2, v10, v9, v11}, Landroid/graphics/RectF;->set(FFFF)V

    .line 128
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->textPaint:Landroid/graphics/Paint;

    invoke-static {v4, v5, v6}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 129
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->textPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 130
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->textPaint:Landroid/graphics/Paint;

    const v2, 0x3ccccccd    # 0.025f

    mul-float/2addr v2, v0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 131
    const v1, 0x3f6e147b    # 0.93f

    mul-float/2addr v0, v1

    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->textPaint:Landroid/graphics/Paint;

    const-string v2, "SKIP FOR NOW"

    invoke-virtual {v8, v2, v3, v0, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 132
    goto :goto_2

    .line 133
    :cond_3
    iget-object v2, v7, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->noImage:Landroid/graphics/Bitmap;

    const v1, 0x3eae147b    # 0.34f

    mul-float v3, v9, v1

    const v1, 0x3f47ae14    # 0.78f

    mul-float v10, v0, v1

    const v1, 0x3e75c28f    # 0.24f

    mul-float v11, v0, v1

    iget-object v6, v7, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->negative:Landroid/graphics/RectF;

    move-object v0, p0

    move-object/from16 v1, p1

    move v4, v10

    move v5, v11

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->drawChoice(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFLandroid/graphics/RectF;)V

    .line 134
    iget-object v2, v7, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->yesImage:Landroid/graphics/Bitmap;

    const v0, 0x3f28f5c3    # 0.66f

    mul-float v3, v9, v0

    iget-object v6, v7, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->positive:Landroid/graphics/RectF;

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->drawChoice(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFLandroid/graphics/RectF;)V

    .line 136
    :goto_2
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 147
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    return v1

    .line 148
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    .line 149
    iget-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->missing:Z

    if-eqz v2, :cond_2

    .line 150
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->link:Landroid/graphics/RectF;

    invoke-virtual {v2, v0, p1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 151
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->performClick()Z

    .line 152
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->activity:Landroid/app/Activity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->pickForSetup(Landroid/app/Activity;Landroid/net/Uri;)V

    goto :goto_0

    .line 153
    :cond_1
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->skip:Landroid/graphics/RectF;

    invoke-virtual {v2, v0, p1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 154
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->performClick()Z

    .line 155
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->activity:Landroid/app/Activity;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->finish(Landroid/app/Activity;)V

    goto :goto_0

    .line 157
    :cond_2
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->negative:Landroid/graphics/RectF;

    invoke-virtual {v2, v0, p1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 158
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->performClick()Z

    .line 159
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->activity:Landroid/app/Activity;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->finish(Landroid/app/Activity;)V

    goto :goto_0

    .line 160
    :cond_3
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->positive:Landroid/graphics/RectF;

    invoke-virtual {v2, v0, p1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 161
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->performClick()Z

    .line 162
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/RomLibrarySetup;->findLibrary()V

    .line 164
    :cond_4
    :goto_0
    return v1
.end method

.method public performClick()Z
    .locals 1

    .line 168
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    .line 169
    const/4 v0, 0x1

    return v0
.end method
