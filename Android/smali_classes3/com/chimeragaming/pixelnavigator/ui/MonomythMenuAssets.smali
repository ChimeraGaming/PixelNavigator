.class public final Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;
.super Ljava/lang/Object;
.source "MonomythMenuAssets.java"


# static fields
.field public static final INK:I = -0x1000000

.field public static final ROOT:Ljava/lang/String; = "games/pokemon_monomyth/hud/native/"

.field public static final SHADOW:I = -0x2a2d33


# instance fields
.field private final characters:Lorg/json/JSONObject;

.field private final context:Landroid/content/Context;

.field private final fonts:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "[B>;"
        }
    .end annotation
.end field

.field private final glyphs:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private final paint:Landroid/graphics/Paint;

.field private final pictures:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private final widths:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "[B>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->paint:Landroid/graphics/Paint;

    .line 22
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->fonts:Ljava/util/Map;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->widths:Ljava/util/Map;

    .line 23
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->pictures:Ljava/util/Map;

    .line 24
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets$1;

    const/16 v1, 0x80

    const/high16 v2, 0x3f400000    # 0.75f

    const/4 v3, 0x1

    invoke-direct {v0, p0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets$1;-><init>(Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;IFZ)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->glyphs:Ljava/util/LinkedHashMap;

    .line 26
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->context:Landroid/content/Context;

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->paint:Landroid/graphics/Paint;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 27
    const/4 p1, 0x2

    const/4 v1, 0x7

    filled-new-array {v0, v3, p1, v1}, [I

    move-result-object p1

    :goto_0
    const/4 v1, 0x4

    if-ge v0, v1, :cond_1

    aget v1, p1, v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "fonts/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ".bin"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const v4, 0x8000

    invoke-direct {p0, v2, v4}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->bytes(Ljava/lang/String;I)[B

    move-result-object v2

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, ".widths"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/16 v5, 0x200

    invoke-direct {p0, v3, v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->bytes(Ljava/lang/String;I)[B

    move-result-object v3

    array-length v6, v2

    if-ne v6, v4, :cond_0

    array-length v4, v3

    if-ne v4, v5, :cond_0

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->fonts:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->widths:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v2, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Native menu font unavailable"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 28
    :cond_1
    new-instance p1, Lorg/json/JSONObject;

    new-instance v0, Ljava/lang/String;

    const-string v1, "fonts/characters.json"

    const/high16 v2, 0x10000

    invoke-direct {p0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->bytes(Ljava/lang/String;I)[B

    move-result-object v1

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, v1, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {p1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->characters:Lorg/json/JSONObject;

    .line 29
    return-void
.end method

.method private bytes(Ljava/lang/String;I)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 31
    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    const-string v0, ".."

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 32
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "games/pokemon_monomyth/hud/native/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetOpener;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    :try_start_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/16 v1, 0x2000

    :try_start_1
    new-array v1, v1, [B

    :goto_0
    invoke-virtual {p1, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_1

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v3

    add-int/2addr v3, v2

    if-gt v3, p2, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    :cond_0
    new-instance p2, Ljava/lang/IllegalStateException;

    const-string v1, "Native menu asset exceeds bound"

    invoke-direct {p2, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_1
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    :cond_2
    return-object p2

    :catchall_0
    move-exception p2

    :try_start_3
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {p2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception p2

    if-eqz p1, :cond_3

    :try_start_5
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p1

    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_2
    throw p2

    .line 31
    :cond_4
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Invalid native menu asset path"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private code(Ljava/lang/String;I)I
    .locals 3

    .line 39
    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const v1, 0xe000

    if-lt v0, v1, :cond_0

    const v2, 0xe200

    if-ge v0, v2, :cond_0

    sub-int/2addr v0, v1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->characters:Lorg/json/JSONObject;

    add-int/lit8 v1, p2, 0x1

    invoke-virtual {p1, p2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    const/16 p2, 0xac

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    :goto_0
    return v0
.end method

.method private static font(I)I
    .locals 1

    .line 38
    const/4 v0, 0x3

    if-ne p0, v0, :cond_0

    const/4 p0, 0x2

    goto :goto_0

    :cond_0
    const/16 v0, 0x8

    if-ne p0, v0, :cond_1

    const/4 p0, 0x0

    :cond_1
    :goto_0
    return p0
.end method


# virtual methods
.method public advance(II)I
    .locals 1

    .line 40
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->widths:Ljava/util/Map;

    invoke-static {p2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->font(I)I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [B

    if-eqz p2, :cond_0

    if-ltz p1, :cond_0

    array-length v0, p2

    if-ge p1, v0, :cond_0

    aget-byte p1, p2, p1

    and-int/lit16 p1, p1, 0xff

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public glyph(IIII)Landroid/graphics/Bitmap;
    .locals 10

    .line 44
    invoke-static {p2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->font(I)I

    move-result p2

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->fonts:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    if-eqz v0, :cond_6

    if-ltz p1, :cond_6

    const/16 v1, 0x200

    if-lt p1, v1, :cond_0

    goto/16 :goto_3

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, ":"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->glyphs:Ljava/util/LinkedHashMap;

    invoke-virtual {v1, p2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    if-eqz v1, :cond_1

    return-object v1

    .line 45
    :cond_1
    const/16 v1, 0x100

    new-array v1, v1, [I

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/16 v4, 0x10

    if-ge v3, v4, :cond_5

    move v5, v2

    :goto_1
    if-ge v5, v4, :cond_4

    mul-int/lit8 v6, p1, 0x40

    ushr-int/lit8 v7, v3, 0x3

    const/4 v8, 0x2

    mul-int/2addr v7, v8

    ushr-int/lit8 v9, v5, 0x3

    add-int/2addr v7, v9

    mul-int/2addr v7, v4

    add-int/2addr v6, v7

    and-int/lit8 v7, v3, 0x7

    mul-int/2addr v7, v8

    add-int/2addr v6, v7

    aget-byte v7, v0, v6

    and-int/lit16 v7, v7, 0xff

    const/4 v9, 0x1

    add-int/2addr v6, v9

    aget-byte v6, v0, v6

    and-int/lit16 v6, v6, 0xff

    shl-int/lit8 v6, v6, 0x8

    or-int/2addr v6, v7

    and-int/lit8 v7, v5, 0x7

    rsub-int/lit8 v7, v7, 0x7

    mul-int/2addr v7, v8

    ushr-int/2addr v6, v7

    and-int/lit8 v6, v6, 0x3

    mul-int/lit8 v7, v3, 0x10

    add-int/2addr v7, v5

    if-ne v6, v9, :cond_2

    move v6, p3

    goto :goto_2

    :cond_2
    if-ne v6, v8, :cond_3

    move v6, p4

    goto :goto_2

    :cond_3
    move v6, v2

    :goto_2
    aput v6, v1, v7

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 46
    :cond_5
    sget-object p1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v4, v4, p1}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/graphics/Bitmap;->setDensity(I)V

    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->glyphs:Ljava/util/LinkedHashMap;

    invoke-virtual {p3, p2, p1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1

    .line 44
    :cond_6
    :goto_3
    const/4 p1, 0x0

    return-object p1
.end method

.method public height(I)I
    .locals 1

    .line 41
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->font(I)I

    move-result p1

    if-nez p1, :cond_0

    const/16 p1, 0xd

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    const/16 p1, 0xe

    goto :goto_0

    :cond_1
    const/16 p1, 0xf

    :goto_0
    return p1
.end method

.method public json(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 34
    new-instance v0, Lorg/json/JSONObject;

    new-instance v1, Ljava/lang/String;

    const/high16 v2, 0x100000

    invoke-direct {p0, p1, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->bytes(Ljava/lang/String;I)[B

    move-result-object p1

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, p1, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public picture(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 36
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->pictures:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    const/high16 v0, 0x200000

    invoke-direct {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->bytes(Ljava/lang/String;I)[B

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0, v2}, Landroid/graphics/Bitmap;->setDensity(I)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->pictures:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Native menu image unavailable"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public right(Landroid/graphics/Canvas;Ljava/lang/String;IIIII)V
    .locals 9

    .line 52
    move-object v8, p0

    move-object v2, p2

    move v5, p5

    invoke-virtual {p0, p2, p5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->width(Ljava/lang/String;I)I

    move-result v0

    sub-int v3, p3, v0

    move-object v0, p0

    move-object v1, p1

    move v4, p4

    move v6, p6

    move/from16 v7, p7

    invoke-virtual/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIII)V

    return-void
.end method

.method public text(Landroid/graphics/Canvas;Ljava/lang/String;III)V
    .locals 8

    .line 51
    const/high16 v6, -0x1000000

    const v7, -0x2a2d33

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIII)V

    return-void
.end method

.method public text(Landroid/graphics/Canvas;Ljava/lang/String;IIIII)V
    .locals 7

    .line 49
    if-nez p2, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    move v1, p3

    :goto_0
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v0, v2, :cond_3

    invoke-virtual {p2, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0xa

    if-ne v2, v3, :cond_1

    invoke-virtual {p0, p5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->height(I)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    add-int/2addr p4, v1

    move v1, p3

    goto :goto_1

    :cond_1
    invoke-direct {p0, p2, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->code(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {p0, v2, p5, p6, p7}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->glyph(IIII)Landroid/graphics/Bitmap;

    move-result-object v3

    if-eqz v3, :cond_2

    int-to-float v4, v1

    int-to-float v5, p4

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v4, v5, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    :cond_2
    invoke-virtual {p0, v2, p5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->advance(II)I

    move-result v2

    add-int/2addr v1, v2

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 50
    :cond_3
    return-void
.end method

.method public width(Ljava/lang/String;I)I
    .locals 6

    .line 42
    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    move v1, v0

    move v2, v1

    move v3, v2

    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v1, v4, :cond_2

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0xa

    if-ne v4, v5, :cond_1

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    move v3, v0

    goto :goto_1

    :cond_1
    invoke-direct {p0, p1, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->code(Ljava/lang/String;I)I

    move-result v4

    invoke-virtual {p0, v4, p2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->advance(II)I

    move-result v4

    add-int/2addr v3, v4

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result p1

    return p1
.end method

.method public wrap(Ljava/lang/String;II)Ljava/lang/String;
    .locals 16

    .line 53
    move-object/from16 v0, p1

    const-string v1, ""

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\\n"

    const/4 v4, -0x1

    invoke-virtual {v0, v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    array-length v3, v0

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v3, :cond_6

    aget-object v6, v0, v5

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v7

    const/16 v8, 0xa

    if-lez v7, :cond_1

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_1
    const-string v7, " +"

    invoke-virtual {v6, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    array-length v7, v6

    move-object v10, v1

    const/4 v9, 0x0

    :goto_1
    if-ge v9, v7, :cond_5

    aget-object v11, v6, v9

    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-eqz v12, :cond_2

    move-object v12, v11

    goto :goto_2

    :cond_2
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, " "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    :goto_2
    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-nez v13, :cond_3

    move-object/from16 v13, p0

    move/from16 v14, p3

    invoke-virtual {v13, v12, v14}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->width(Ljava/lang/String;I)I

    move-result v15

    move/from16 v4, p2

    if-le v15, v4, :cond_4

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-object v10, v11

    goto :goto_3

    :cond_3
    move-object/from16 v13, p0

    move/from16 v4, p2

    move/from16 v14, p3

    :cond_4
    move-object v10, v12

    :goto_3
    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    :cond_5
    move-object/from16 v13, p0

    move/from16 v4, p2

    move/from16 v14, p3

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_6
    move-object/from16 v13, p0

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
