.class public final Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;
.super Landroid/view/View;
.source "GameCoverView.java"


# static fields
.field private static sleeve:Landroid/graphics/Bitmap;

.field private static final suppliedArtCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final alreadyBoxed:Z

.field private final artwork:Landroid/graphics/drawable/Drawable;

.field private final blankCover:Z

.field private final bounds:Landroid/graphics/Rect;

.field private final dreamstone:Z

.field private final eclatPourpre:Z

.field private final monomyth:Z

.field private final nativeTitleCover:Z

.field private final paint:Landroid/graphics/Paint;

.field private final suppliedArtwork:Landroid/graphics/Bitmap;

.field private final title:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 30
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->suppliedArtCache:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;Landroid/graphics/drawable/Drawable;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 33
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 21
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->paint:Landroid/graphics/Paint;

    .line 22
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->bounds:Landroid/graphics/Rect;

    .line 34
    if-nez p2, :cond_0

    const/4 p2, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    :goto_0
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->artwork:Landroid/graphics/drawable/Drawable;

    .line 35
    invoke-static {p1, p3}, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->suppliedArtwork(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->suppliedArtwork:Landroid/graphics/Bitmap;

    .line 36
    invoke-static {p4}, Lcom/chimeragaming/pixelnavigator/ui/LibraryOrder;->cardName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->title:Ljava/lang/String;

    .line 37
    const-string p1, "dragon_wars_nes"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->nativeTitleCover:Z

    .line 38
    const-string p1, "pokemon_dreamstone_mysteries"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->dreamstone:Z

    .line 39
    const-string p1, "pokemon_eclat_pourpre"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->eclatPourpre:Z

    .line 40
    const-string p1, "pokemon_monomyth"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->monomyth:Z

    .line 41
    const-string p1, "pokemon_sunset_edition"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 p2, 0x0

    if-nez p1, :cond_2

    const-string p1, "pokemon_water_blue"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 42
    const-string p1, "pokemon_emerald_rogue"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    const-string p1, "pokemon_palimpsest"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    move p1, p2

    goto :goto_2

    :cond_2
    :goto_1
    move p1, v1

    :goto_2
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->blankCover:Z

    .line 43
    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->dreamstone:Z

    if-nez p1, :cond_4

    const-string p1, "mariomon"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 44
    const-string p1, "pokemon_clover"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    const-string p1, "pokemon_crown"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 45
    const-string p1, "pokemon_crystal_awakening"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 46
    const-string p1, "pokemon_elysium_part_a"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    const-string p1, "pokemon_elysium_part_b"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 47
    const-string p1, "pokemon_emerald_seaglass"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    const-string p1, "pokemon_evolved"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 48
    const-string p1, "pokemon_gaia"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    const-string p1, "pokemon_glazed"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 49
    const-string p1, "pokemon_hlw"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    const-string p1, "pokemon_lazarus"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 50
    const-string p1, "pokemon_odyssey"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    const-string p1, "pokemon_radical_red"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 51
    const-string p1, "pokemon_soulgold"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    const-string p1, "pokemon_unbound"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_3

    :cond_3
    move v1, p2

    goto :goto_4

    :cond_4
    :goto_3
    nop

    :goto_4
    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->alreadyBoxed:Z

    .line 52
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " box art"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 53
    return-void
.end method

.method private static decodeArtwork(Ljava/io/InputStream;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 2

    .line 83
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 84
    const/4 v1, 0x0

    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    .line 85
    const-string v1, "bards_tale_nes"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "might_and_magic_nes"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "wizardry_proving_grounds_nes"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    :cond_0
    const/4 p1, 0x2

    iput p1, v0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 86
    :cond_1
    const/4 p1, 0x0

    invoke-static {p0, p1, v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method private fittedBox(II)Landroid/graphics/Rect;
    .locals 3

    .line 100
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    int-to-float p1, p1

    div-float/2addr v0, p1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    int-to-float p2, p2

    div-float/2addr v1, p2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 101
    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    const/4 v1, 0x1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 102
    mul-float/2addr p2, v0

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-static {v1, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 103
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->getWidth()I

    move-result v0

    sub-int/2addr v0, p1

    div-int/lit8 v0, v0, 0x2

    .line 104
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->getHeight()I

    move-result v1

    sub-int/2addr v1, p2

    div-int/lit8 v1, v1, 0x2

    .line 105
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->bounds:Landroid/graphics/Rect;

    add-int/2addr p1, v0

    add-int/2addr p2, v1

    invoke-virtual {v2, v0, v1, p1, p2}, Landroid/graphics/Rect;->set(IIII)V

    .line 106
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->bounds:Landroid/graphics/Rect;

    return-object p1
.end method

.method private static declared-synchronized sleeve(Landroid/content/Context;)Landroid/graphics/Bitmap;
    .locals 2

    const-class v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;

    monitor-enter v0

    .line 56
    :try_start_0
    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->sleeve:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_0

    sget-object p0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->sleeve:Landroid/graphics/Bitmap;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    monitor-exit v0

    return-object p0

    .line 57
    :cond_0
    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    const-string v1, "shared/gba_box_sleeve_reference.png"

    invoke-virtual {p0, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 58
    :try_start_2
    invoke-static {p0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v1

    sput-object v1, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->sleeve:Landroid/graphics/Bitmap;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 59
    if-eqz p0, :cond_1

    :try_start_3
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 61
    :cond_1
    goto :goto_1

    .line 57
    :catchall_0
    move-exception v1

    if-eqz p0, :cond_2

    :try_start_4
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p0

    :try_start_5
    invoke-virtual {v1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_0
    throw v1
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 59
    :catch_0
    move-exception p0

    .line 62
    :goto_1
    :try_start_6
    sget-object p0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->sleeve:Landroid/graphics/Bitmap;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    monitor-exit v0

    return-object p0

    .line 55
    :catchall_2
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static declared-synchronized suppliedArtwork(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 6

    const-class v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;

    monitor-enter v0

    .line 66
    :try_start_0
    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->suppliedArtCache:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object p0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->suppliedArtCache:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/graphics/Bitmap;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    monitor-exit v0

    return-object p0

    .line 67
    :cond_0
    nop

    .line 68
    :try_start_1
    const-string v1, "final_fantasy_iii_nes"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "bards_tale_nes"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "might_and_magic_nes"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "wizardry_"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "swords_and_serpents_nes"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "pool_of_radiance_nes"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "dragon_wars_nes"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    const-string v1, "shared/gba_box_art/"

    goto :goto_1

    :cond_2
    :goto_0
    const-string v1, "shared/nes_box_art/"
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    .line 69
    :goto_1
    const/4 v2, 0x0

    :try_start_2
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ".png"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v3
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    .line 70
    :try_start_3
    invoke-static {v3, p1}, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->decodeArtwork(Ljava/io/InputStream;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 71
    if-eqz v3, :cond_3

    :try_start_4
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 77
    :cond_3
    goto :goto_4

    .line 69
    :catchall_0
    move-exception v4

    if-eqz v3, :cond_4

    :try_start_5
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v3

    :try_start_6
    invoke-virtual {v4, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4
    :goto_2
    throw v4
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    .line 71
    :catch_0
    move-exception v3

    .line 72
    :try_start_7
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ".jpg"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_1
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    .line 73
    :try_start_8
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->decodeArtwork(Ljava/io/InputStream;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    .line 74
    if-eqz p0, :cond_5

    :try_start_9
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_1
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    .line 76
    :cond_5
    goto :goto_4

    .line 72
    :catchall_2
    move-exception v1

    if-eqz p0, :cond_6

    :try_start_a
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception p0

    :try_start_b
    invoke-virtual {v1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_6
    :goto_3
    throw v1
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_1
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    .line 74
    :catch_1
    move-exception p0

    .line 78
    :goto_4
    :try_start_c
    sget-object p0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->suppliedArtCache:Ljava/util/Map;

    invoke-interface {p0, p1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_4

    .line 79
    monitor-exit v0

    return-object v2

    .line 65
    :catchall_4
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static wrap(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;
    .locals 2

    .line 90
    instance-of v0, p1, Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    move-object v1, p1

    check-cast v1, Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 91
    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 92
    :cond_0
    const-string v1, "final_fantasy_iii_nes"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "bards_tale_nes"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "might_and_magic_nes"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "wizardry_"

    invoke-virtual {p2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "swords_and_serpents_nes"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "pool_of_radiance_nes"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "dragon_wars_nes"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    :cond_1
    if-eqz v0, :cond_2

    .line 93
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;

    check-cast p1, Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;-><init>(Landroid/content/Context;Landroid/graphics/drawable/Drawable;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    .line 94
    :cond_2
    const-string v1, "pokemon_"

    invoke-virtual {p2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "mariomon"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "breath_of_fire_ii_gba"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "final_fantasy_i_ii_dawn_of_souls_mob22"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "dragon_warrior_i_ii"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "dragon_warrior_iii"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "final_fantasy_iv_advance"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "final_fantasy_v_advance"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "final_fantasy_vi_advance"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "zelda_a_link_to_the_past_gba"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return-object p1

    .line 95
    :cond_3
    if-nez v0, :cond_4

    return-object p1

    .line 96
    :cond_4
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;

    check-cast p1, Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;-><init>(Landroid/content/Context;Landroid/graphics/drawable/Drawable;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 19

    .line 110
    move-object/from16 v0, p0

    move-object/from16 v7, p1

    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 111
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->getWidth()I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->getHeight()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v8

    .line 112
    if-gtz v8, :cond_0

    return-void

    .line 113
    :cond_0
    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->monomyth:Z

    const/16 v9, 0xf48

    const/16 v10, 0x66c

    const/4 v11, 0x1

    const/4 v12, 0x0

    if-eqz v1, :cond_1

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->suppliedArtwork:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_1

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->suppliedArtwork:Landroid/graphics/Bitmap;

    .line 114
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    if-ne v1, v9, :cond_1

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->suppliedArtwork:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    if-ne v1, v10, :cond_1

    move v1, v11

    goto :goto_0

    :cond_1
    move v1, v12

    .line 115
    :goto_0
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->suppliedArtwork:Landroid/graphics/Bitmap;

    const/16 v13, 0x3c

    if-eqz v2, :cond_5

    if-nez v1, :cond_5

    .line 116
    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->eclatPourpre:Z

    if-eqz v1, :cond_2

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->suppliedArtwork:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    const/16 v2, 0x1e0

    if-ne v1, v2, :cond_2

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->suppliedArtwork:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    const/16 v2, 0x168

    if-ne v1, v2, :cond_2

    .line 117
    new-instance v1, Landroid/graphics/Rect;

    const/16 v3, 0x1a4

    invoke-direct {v1, v13, v12, v3, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    .line 118
    :goto_1
    if-nez v1, :cond_3

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->suppliedArtwork:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    goto :goto_2

    :cond_3
    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v2

    .line 119
    :goto_2
    if-nez v1, :cond_4

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->suppliedArtwork:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    goto :goto_3

    :cond_4
    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v3

    .line 120
    :goto_3
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->paint:Landroid/graphics/Paint;

    iget-boolean v5, v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->nativeTitleCover:Z

    xor-int/2addr v5, v11

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 121
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->paint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 122
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->suppliedArtwork:Landroid/graphics/Bitmap;

    invoke-direct {v0, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->fittedBox(II)Landroid/graphics/Rect;

    move-result-object v2

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v4, v1, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 123
    return-void

    .line 125
    :cond_5
    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->alreadyBoxed:Z

    if-eqz v1, :cond_6

    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->dreamstone:Z

    if-nez v1, :cond_6

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->artwork:Landroid/graphics/drawable/Drawable;

    if-eqz v1, :cond_6

    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->blankCover:Z

    if-nez v1, :cond_6

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->artwork:Landroid/graphics/drawable/Drawable;

    .line 126
    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v1

    if-lez v1, :cond_6

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->artwork:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v1

    if-lez v1, :cond_6

    .line 127
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->artwork:Landroid/graphics/drawable/Drawable;

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->artwork:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v2

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->artwork:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v3

    invoke-direct {v0, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->fittedBox(II)Landroid/graphics/Rect;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    .line 128
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->artwork:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, v7}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 129
    return-void

    .line 131
    :cond_6
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->getWidth()I

    move-result v1

    sub-int/2addr v1, v8

    div-int/lit8 v14, v1, 0x2

    .line 132
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->getHeight()I

    move-result v1

    sub-int/2addr v1, v8

    div-int/lit8 v15, v1, 0x2

    .line 133
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 134
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->paint:Landroid/graphics/Paint;

    const/16 v2, 0x16

    const/16 v3, 0x24

    const/16 v4, 0x9

    invoke-static {v4, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 135
    int-to-float v2, v14

    int-to-float v3, v15

    add-int v6, v14, v8

    int-to-float v4, v6

    add-int v5, v15, v8

    int-to-float v1, v5

    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->paint:Landroid/graphics/Paint;

    move/from16 v16, v1

    move-object/from16 v1, p1

    move/from16 v17, v5

    move/from16 v5, v16

    move/from16 v18, v6

    move-object v6, v13

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 137
    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->monomyth:Z

    const/16 v2, 0x4c

    const v3, 0x3e23d70a    # 0.16f

    const/4 v4, 0x6

    if-eqz v1, :cond_8

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->suppliedArtwork:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_8

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->suppliedArtwork:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    if-ne v1, v9, :cond_8

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->suppliedArtwork:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    if-ne v1, v10, :cond_8

    .line 138
    int-to-float v1, v8

    mul-float/2addr v3, v1

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 139
    sub-int/2addr v8, v3

    .line 140
    const v4, 0x44cd8000    # 1644.0f

    int-to-float v5, v8

    mul-float/2addr v5, v4

    div-float/2addr v5, v1

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v1

    const/16 v4, 0x588

    invoke-static {v4, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 141
    rsub-int v4, v1, 0x588

    div-int/lit8 v4, v4, 0x2

    add-int/lit16 v4, v4, 0x9c0

    .line 142
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v5, v11}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 143
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->suppliedArtwork:Landroid/graphics/Bitmap;

    new-instance v6, Landroid/graphics/Rect;

    add-int/2addr v1, v4

    invoke-direct {v6, v4, v12, v1, v10}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v1, Landroid/graphics/Rect;

    add-int/2addr v3, v14

    move/from16 v10, v17

    move/from16 v9, v18

    invoke-direct {v1, v3, v15, v9, v10}, Landroid/graphics/Rect;-><init>(IIII)V

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v5, v6, v1, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 145
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->sleeve(Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 146
    if-eqz v1, :cond_7

    .line 147
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v4, v12}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 148
    new-instance v4, Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    invoke-direct {v4, v12, v12, v2, v5}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2, v14, v15, v3, v10}, Landroid/graphics/Rect;-><init>(IIII)V

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v4, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 151
    :cond_7
    goto/16 :goto_4

    .line 137
    :cond_8
    move/from16 v10, v17

    move/from16 v9, v18

    .line 151
    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->alreadyBoxed:Z

    if-eqz v1, :cond_a

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->artwork:Landroid/graphics/drawable/Drawable;

    if-eqz v1, :cond_a

    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->blankCover:Z

    if-nez v1, :cond_a

    .line 152
    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->dreamstone:Z

    if-eqz v1, :cond_9

    .line 153
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 154
    invoke-virtual {v7, v14, v15, v9, v10}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    .line 155
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->artwork:Landroid/graphics/drawable/Drawable;

    int-to-float v2, v8

    const v3, 0x3e828f5c    # 0.255f

    mul-float/2addr v3, v2

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    sub-int v3, v14, v3

    const/high16 v4, 0x3e000000    # 0.125f

    mul-float/2addr v4, v2

    .line 156
    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    sub-int v4, v15, v4

    const v5, 0x3fb8f5c3    # 1.445f

    mul-float/2addr v5, v2

    .line 157
    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    add-int/2addr v5, v14

    const v6, 0x3fa5c28f    # 1.295f

    mul-float/2addr v2, v6

    .line 158
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    add-int/2addr v2, v15

    .line 155
    invoke-virtual {v1, v3, v4, v5, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 159
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->artwork:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, v7}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 160
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    goto/16 :goto_4

    .line 162
    :cond_9
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->artwork:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v1

    invoke-static {v11, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 163
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->artwork:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v2

    invoke-static {v11, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 164
    int-to-float v3, v8

    int-to-float v1, v1

    div-float v4, v3, v1

    int-to-float v2, v2

    div-float/2addr v3, v2

    invoke-static {v4, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    .line 165
    mul-float/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 166
    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 167
    sub-int v3, v8, v1

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v3, v14

    .line 168
    sub-int/2addr v8, v2

    div-int/lit8 v8, v8, 0x2

    add-int/2addr v8, v15

    .line 169
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->artwork:Landroid/graphics/drawable/Drawable;

    add-int/2addr v1, v3

    add-int/2addr v2, v8

    invoke-virtual {v4, v3, v8, v1, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 170
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->artwork:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, v7}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 171
    goto/16 :goto_4

    .line 173
    :cond_a
    int-to-float v1, v8

    mul-float/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v4, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 175
    add-int/2addr v1, v14

    const/16 v3, 0x3c

    div-int/2addr v8, v3

    invoke-static {v11, v8}, Ljava/lang/Math;->max(II)I

    move-result v3

    add-int/2addr v3, v1

    .line 176
    invoke-static {v11, v8}, Ljava/lang/Math;->max(II)I

    move-result v4

    add-int/2addr v4, v15

    .line 177
    invoke-static {v11, v8}, Ljava/lang/Math;->max(II)I

    move-result v5

    sub-int v6, v9, v5

    .line 178
    invoke-static {v11, v8}, Ljava/lang/Math;->max(II)I

    move-result v5

    sub-int v5, v10, v5

    .line 179
    iget-boolean v8, v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->blankCover:Z

    if-nez v8, :cond_b

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->artwork:Landroid/graphics/drawable/Drawable;

    if-eqz v8, :cond_b

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->artwork:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v8}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v8

    if-lez v8, :cond_b

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->artwork:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v8}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v8

    if-lez v8, :cond_b

    .line 180
    sub-int/2addr v6, v3

    .line 181
    sub-int/2addr v5, v4

    .line 182
    int-to-float v8, v6

    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->artwork:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v11}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v11

    int-to-float v11, v11

    div-float/2addr v8, v11

    int-to-float v11, v5

    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->artwork:Landroid/graphics/drawable/Drawable;

    .line 183
    invoke-virtual {v13}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v13

    int-to-float v13, v13

    div-float/2addr v11, v13

    .line 182
    invoke-static {v8, v11}, Ljava/lang/Math;->min(FF)F

    move-result v8

    .line 184
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->artwork:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v11}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v11

    int-to-float v11, v11

    mul-float/2addr v11, v8

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v11

    .line 185
    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->artwork:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v13}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v13

    int-to-float v13, v13

    mul-float/2addr v13, v8

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v8

    .line 186
    sub-int/2addr v6, v11

    div-int/lit8 v6, v6, 0x2

    add-int/2addr v3, v6

    .line 187
    sub-int/2addr v5, v8

    div-int/lit8 v5, v5, 0x2

    add-int/2addr v4, v5

    .line 188
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->artwork:Landroid/graphics/drawable/Drawable;

    add-int/2addr v11, v3

    add-int/2addr v8, v4

    invoke-virtual {v5, v3, v4, v11, v8}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 189
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->artwork:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v3, v7}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 191
    :cond_b
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->sleeve(Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 192
    if-eqz v3, :cond_c

    .line 193
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->paint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 194
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->paint:Landroid/graphics/Paint;

    const/4 v5, -0x1

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 195
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v4, v12}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 196
    new-instance v4, Landroid/graphics/Rect;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    invoke-direct {v4, v12, v12, v2, v5}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2, v14, v15, v1, v10}, Landroid/graphics/Rect;-><init>(IIII)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v3, v4, v2, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 200
    :cond_c
    :goto_4
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v1, v14, v15, v9, v10}, Landroid/graphics/Rect;->set(IIII)V

    .line 201
    return-void
.end method
