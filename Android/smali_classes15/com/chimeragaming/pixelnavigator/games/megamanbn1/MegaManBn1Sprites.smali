.class public final Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;
.super Ljava/lang/Object;
.source "MegaManBn1Sprites.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;,
        Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;,
        Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;,
        Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;,
        Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;
    }
.end annotation


# static fields
.field private static final HEIGHT:[[I

.field private static final READERS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Object;",
            "Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;",
            ">;"
        }
    .end annotation
.end field

.field private static final WIDTH:[[I


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 11
    const/16 v0, 0x8

    const/16 v1, 0x10

    const/16 v2, 0x20

    const/16 v3, 0x40

    filled-new-array {v0, v1, v2, v3}, [I

    move-result-object v4

    filled-new-array {v1, v2, v2, v3}, [I

    move-result-object v5

    filled-new-array {v0, v0, v1, v2}, [I

    move-result-object v6

    filled-new-array {v4, v5, v6}, [[I

    move-result-object v4

    sput-object v4, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->WIDTH:[[I

    .line 12
    filled-new-array {v0, v1, v2, v3}, [I

    move-result-object v4

    filled-new-array {v0, v0, v1, v2}, [I

    move-result-object v0

    filled-new-array {v1, v2, v2, v3}, [I

    move-result-object v1

    filled-new-array {v4, v0, v1}, [[I

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->HEIGHT:[[I

    .line 13
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->READERS:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000([BI)Z
    .locals 0

    .line 10
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->valid([BI)Z

    move-result p0

    return p0
.end method

.method static synthetic access$100([BI)J
    .locals 0

    .line 10
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->word([BI)J

    move-result-wide p0

    return-wide p0
.end method

.method static synthetic access$200([BI)I
    .locals 0

    .line 10
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->half([BI)I

    move-result p0

    return p0
.end method

.method static synthetic access$300()[[I
    .locals 1

    .line 10
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->WIDTH:[[I

    return-object v0
.end method

.method static synthetic access$400()[[I
    .locals 1

    .line 10
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->HEIGHT:[[I

    return-object v0
.end method

.method static synthetic access$500(Landroid/graphics/Bitmap;Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;II)V
    .locals 0

    .line 10
    invoke-static {p0, p1, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->draw(Landroid/graphics/Bitmap;Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;II)V

    return-void
.end method

.method private static draw(Landroid/graphics/Bitmap;Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;II)V
    .locals 9

    .line 263
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget v2, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->height:I

    if-ge v1, v2, :cond_6

    move v2, v0

    :goto_1
    iget v3, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->width:I

    if-ge v2, v3, :cond_5

    .line 264
    iget-boolean v3, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->flipX:Z

    if-eqz v3, :cond_0

    iget v3, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->width:I

    add-int/lit8 v3, v3, -0x1

    sub-int/2addr v3, v2

    goto :goto_2

    :cond_0
    move v3, v2

    :goto_2
    iget-boolean v4, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->flipY:Z

    if-eqz v4, :cond_1

    iget v4, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->height:I

    add-int/lit8 v4, v4, -0x1

    sub-int/2addr v4, v1

    goto :goto_3

    :cond_1
    move v4, v1

    .line 265
    :goto_3
    iget v5, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->tile:I

    div-int/lit8 v6, v4, 0x8

    iget v7, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->width:I

    div-int/lit8 v7, v7, 0x8

    mul-int/2addr v6, v7

    add-int/2addr v5, v6

    div-int/lit8 v6, v3, 0x8

    add-int/2addr v5, v6

    mul-int/lit8 v5, v5, 0x20

    rem-int/lit8 v4, v4, 0x8

    mul-int/lit8 v4, v4, 0x4

    add-int/2addr v5, v4

    rem-int/lit8 v4, v3, 0x8

    div-int/lit8 v4, v4, 0x2

    add-int/2addr v5, v4

    iget v4, p2, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->graphicsStart:I

    sub-int/2addr v5, v4

    .line 266
    if-ltz v5, :cond_4

    iget-object v4, p2, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->graphics:[B

    array-length v4, v4

    if-lt v5, v4, :cond_2

    goto :goto_4

    .line 267
    :cond_2
    iget-object v4, p2, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->graphics:[B

    aget-byte v4, v4, v5

    and-int/lit16 v4, v4, 0xff

    rem-int/lit8 v3, v3, 0x2

    mul-int/lit8 v3, v3, 0x4

    shr-int v3, v4, v3

    and-int/lit8 v3, v3, 0xf

    .line 268
    if-nez v3, :cond_3

    goto :goto_4

    .line 269
    :cond_3
    iget-object v4, p2, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->palette:[B

    iget v5, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->palette:I

    mul-int/lit8 v5, v5, 0x10

    add-int/2addr v5, v3

    mul-int/lit8 v5, v5, 0x2

    invoke-static {v4, v5}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->half([BI)I

    move-result v3

    .line 270
    and-int/lit8 v4, v3, 0x1f

    mul-int/lit16 v4, v4, 0xff

    div-int/lit8 v4, v4, 0x1f

    shr-int/lit8 v5, v3, 0x5

    and-int/lit8 v5, v5, 0x1f

    mul-int/lit16 v5, v5, 0xff

    div-int/lit8 v5, v5, 0x1f

    shr-int/lit8 v3, v3, 0xa

    and-int/lit8 v3, v3, 0x1f

    mul-int/lit16 v3, v3, 0xff

    div-int/lit8 v3, v3, 0x1f

    .line 271
    iget v6, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->x:I

    sub-int/2addr v6, p3

    add-int/2addr v6, v2

    iget v7, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->y:I

    sub-int/2addr v7, p4

    add-int/2addr v7, v1

    const/high16 v8, -0x1000000

    shl-int/lit8 v4, v4, 0x10

    or-int/2addr v4, v8

    shl-int/lit8 v5, v5, 0x8

    or-int/2addr v4, v5

    or-int/2addr v3, v4

    invoke-virtual {p0, v6, v7, v3}, Landroid/graphics/Bitmap;->setPixel(III)V

    .line 263
    :cond_4
    :goto_4
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_1

    :cond_5
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    .line 273
    :cond_6
    return-void
.end method

.method private static half([BI)I
    .locals 1

    .line 274
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method static synthetic lambda$readScene$0(Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;)I
    .locals 0

    .line 84
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->y:I

    return p0
.end method

.method static synthetic lambda$readSceneBn2$1(Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;)I
    .locals 0

    .line 115
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->y:I

    return p0
.end method

.method static synthetic lambda$readSceneBn3Blue$2(Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;)I
    .locals 0

    .line 145
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->y:I

    return p0
.end method

.method static synthetic lambda$readSceneBn4RedSun$3(Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;)I
    .locals 0

    .line 183
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->y:I

    return p0
.end method

.method static synthetic lambda$readSceneBn5TeamColonel$4(Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;)I
    .locals 0

    .line 222
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->y:I

    return p0
.end method

.method static synthetic lambda$readSceneBn6CybeastGregar$5(Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;)I
    .locals 0

    .line 258
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->y:I

    return p0
.end method

.method public static readObjects(Ljava/lang/Object;)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 61
    :try_start_0
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->reader(Ljava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;

    move-result-object p0

    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->latest:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;

    .line 62
    if-eqz p0, :cond_3

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->owned:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 63
    :cond_0
    const-string v0, "com.chimeragaming.pixelnavigator.games.megamanbn1.MegaManBn1LiveObject"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const-class v3, Landroid/graphics/Bitmap;

    filled-new-array {v1, v2, v3}, [Ljava/lang/Class;

    move-result-object v1

    .line 64
    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    .line 65
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 66
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->parts:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->owned:Ljava/util/Set;

    iget v5, v3, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->index:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 67
    iget v4, v3, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->width:I

    iget v5, v3, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->height:I

    sget-object v6, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v4, v5, v6}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v4

    .line 68
    iget v5, v3, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->x:I

    iget v6, v3, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->y:I

    invoke-static {v4, v3, p0, v5, v6}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->draw(Landroid/graphics/Bitmap;Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;II)V

    .line 69
    iget v5, v3, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->x:I

    iget v6, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->x:I

    sub-int/2addr v5, v6

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->y:I

    iget v6, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->y:I

    sub-int/2addr v3, v6

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v5, v3, v4}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 71
    :cond_2
    return-object v1

    .line 62
    :cond_3
    :goto_1
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 72
    :catch_0
    move-exception p0

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static readPlayer(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 18

    .line 46
    const/4 v1, 0x0

    :try_start_0
    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->reader(Ljava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;

    move-result-object v0

    move-object/from16 v2, p0

    invoke-virtual {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->capture(Ljava/lang/Object;)V

    .line 47
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->latest:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;

    .line 48
    if-eqz v2, :cond_5

    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->owned:Ljava/util/Set;

    invoke-interface {v3}, Ljava/util/Set;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    goto/16 :goto_3

    .line 49
    :cond_0
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->parts:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_1
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;

    iget-object v6, v2, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->owned:Ljava/util/Set;

    iget v7, v5, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->index:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 50
    :cond_2
    nop

    .line 51
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    const/16 v5, 0x200

    const/16 v6, 0x100

    const/16 v7, -0x200

    const/16 v8, -0x100

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;

    iget v10, v9, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->x:I

    invoke-static {v5, v10}, Ljava/lang/Math;->min(II)I

    move-result v5

    iget v10, v9, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->y:I

    invoke-static {v6, v10}, Ljava/lang/Math;->min(II)I

    move-result v6

    iget v10, v9, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->x:I

    iget v11, v9, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->width:I

    add-int/2addr v10, v11

    invoke-static {v7, v10}, Ljava/lang/Math;->max(II)I

    move-result v7

    iget v10, v9, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->y:I

    iget v9, v9, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->height:I

    add-int/2addr v10, v9

    invoke-static {v8, v10}, Ljava/lang/Math;->max(II)I

    move-result v8

    goto :goto_1

    .line 52
    :cond_3
    sub-int/2addr v7, v5

    sub-int/2addr v8, v6

    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v7, v8, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v4

    .line 53
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v7

    add-int/lit8 v7, v7, -0x1

    :goto_2
    if-ltz v7, :cond_4

    invoke-interface {v3, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;

    invoke-static {v4, v8, v2, v5, v6}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->draw(Landroid/graphics/Bitmap;Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;II)V

    add-int/lit8 v7, v7, -0x1

    goto :goto_2

    .line 54
    :cond_4
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;

    iget v11, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->projectedX:I

    iget v12, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->projectedY:I

    iget v7, v2, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->x:I

    sub-int v13, v5, v7

    iget v7, v2, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->y:I

    sub-int v14, v6, v7

    const/16 v16, 0x1

    const/16 v17, 0x0

    const/4 v10, -0x1

    move-object v9, v3

    move-object v15, v4

    invoke-direct/range {v9 .. v17}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;-><init>(IIIIILandroid/graphics/Bitmap;ZZ)V

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->hero:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;

    .line 55
    const-string v0, "com.chimeragaming.pixelnavigator.games.megamanbn1.MegaManBn1PlayerFrame"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-class v3, Landroid/graphics/Bitmap;

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v3, v7, v8}, [Ljava/lang/Class;

    move-result-object v3

    .line 56
    invoke-virtual {v0, v3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->x:I

    sub-int/2addr v3, v5

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->y:I

    sub-int/2addr v2, v6

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v4, v3, v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 55
    return-object v0

    .line 48
    :cond_5
    :goto_3
    return-object v1

    .line 57
    :catch_0
    move-exception v0

    return-object v1
.end method

.method public static readScene(Ljava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;
    .locals 10

    .line 77
    const/4 v0, 0x0

    :try_start_0
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->readState(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->readPlayer(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 78
    :cond_0
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->reader(Ljava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;

    move-result-object v1

    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 79
    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->npcs:[B

    const/16 v6, 0xc0

    const/4 v7, 0x0

    const/16 v5, 0x10

    move-object v2, v1

    move-object v3, p0

    move-object v8, v9

    invoke-virtual/range {v2 .. v8}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->entities(Ljava/lang/Object;[BIIILjava/util/List;)V

    .line 80
    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->effects:[B

    const/16 v6, 0xb0

    const/16 v7, 0x10

    const/16 v5, 0x20

    move-object v2, v1

    move-object v3, p0

    move-object v8, v9

    invoke-virtual/range {v2 .. v8}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->entities(Ljava/lang/Object;[BIIILjava/util/List;)V

    .line 81
    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->attacks:[B

    const/16 v6, 0xb0

    const/16 v7, 0x30

    const/16 v5, 0x20

    move-object v2, v1

    move-object v3, p0

    move-object v8, v9

    invoke-virtual/range {v2 .. v8}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->entities(Ljava/lang/Object;[BIIILjava/util/List;)V

    .line 82
    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->actors:[B

    const/16 v6, 0xc0

    const/16 v7, 0x50

    const/16 v5, 0x8

    move-object v2, v1

    move-object v3, p0

    move-object v8, v9

    invoke-virtual/range {v2 .. v8}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->entities(Ljava/lang/Object;[BIIILjava/util/List;)V

    .line 83
    iget-object p0, v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->hero:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;

    invoke-interface {v9, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 84
    new-instance p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$$ExternalSyntheticLambda4;

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$$ExternalSyntheticLambda4;-><init>()V

    invoke-static {p0}, Ljava/util/Comparator;->comparingInt(Ljava/util/function/ToIntFunction;)Ljava/util/Comparator;

    move-result-object p0

    invoke-interface {v9, p0}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 85
    new-instance p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->mapId:I

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->projectedX:I

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->projectedY:I

    invoke-direct {p0, v2, v3, v1, v9}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;-><init>(IIILjava/util/List;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 77
    :cond_1
    :goto_0
    return-object v0

    .line 86
    :catch_0
    move-exception p0

    return-object v0
.end method

.method public static readSceneBn2(Ljava/lang/Object;Landroid/content/Context;)Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;
    .locals 26

    .line 91
    move-object/from16 v0, p0

    :try_start_0
    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->reader(Ljava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;

    move-result-object v10

    .line 92
    const/4 v1, 0x5

    new-array v1, v1, [J

    fill-array-data v1, :array_0

    const/16 v2, 0x1600

    const/16 v3, 0xc00

    const/16 v4, 0xb0

    const/16 v5, 0x50

    const/4 v13, 0x4

    filled-new-array {v5, v4, v13, v3, v2}, [I

    move-result-object v2

    invoke-virtual {v10, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->batch(Ljava/lang/Object;[J[I)Ljava/util/Map;

    move-result-object v1

    .line 94
    const-wide/32 v6, 0x2000dc0

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v14, v2

    check-cast v14, [B

    const-wide/32 v6, 0x20087d0

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    const-wide/32 v8, 0x200c1f8

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-interface {v1, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [B

    const-wide/32 v15, 0x2002d80

    invoke-static/range {v15 .. v16}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-interface {v1, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    move-object v11, v9

    check-cast v11, [B

    const-wide/32 v15, 0x20068d0

    invoke-static/range {v15 .. v16}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-interface {v1, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v15, v1

    check-cast v15, [B

    .line 95
    invoke-static {v14, v5}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->valid([BI)Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-static {v2, v4}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->valid([BI)Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-static {v8, v13}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->valid([BI)Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-static {v11, v3}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->valid([BI)Z

    move-result v1

    if-eqz v1, :cond_7

    const/4 v1, 0x0

    aget-byte v3, v14, v1

    const/16 v4, 0x8

    if-ne v3, v4, :cond_7

    .line 96
    const/16 v3, 0x28

    invoke-static {v14, v3}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->word([BI)J

    move-result-wide v4

    cmp-long v4, v4, v6

    if-nez v4, :cond_7

    aget-byte v4, v2, v1

    and-int/lit8 v4, v4, 0x1

    if-eqz v4, :cond_7

    const/4 v4, 0x2

    aget-byte v5, v2, v4

    and-int/lit16 v5, v5, 0xff

    const/16 v6, 0x80

    if-ne v5, v6, :cond_7

    .line 97
    invoke-static {v8, v1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->word([BI)J

    move-result-wide v5

    const-wide/32 v16, 0x8000000

    cmp-long v5, v5, v16

    if-ltz v5, :cond_7

    invoke-static {v8, v1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->word([BI)J

    move-result-wide v5

    const-wide/32 v7, 0x9000000

    cmp-long v1, v5, v7

    if-ltz v1, :cond_0

    goto/16 :goto_4

    .line 98
    :cond_0
    const/16 v1, 0x24

    invoke-static {v2, v1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->word([BI)J

    move-result-wide v5

    long-to-int v1, v5

    shr-int/lit8 v1, v1, 0xf

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->word([BI)J

    move-result-wide v5

    long-to-int v3, v5

    shr-int/lit8 v3, v3, 0xf

    const/16 v5, 0x2c

    invoke-static {v2, v5}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->word([BI)J

    move-result-wide v5

    long-to-int v2, v5

    shr-int/lit8 v2, v2, 0x10

    .line 99
    add-int v5, v1, v3

    shr-int/lit8 v9, v5, 0x1

    sub-int/2addr v3, v1

    shr-int/lit8 v1, v3, 0x2

    sub-int/2addr v1, v2

    add-int/lit8 v8, v1, 0x2

    .line 100
    const-wide/32 v1, 0x2008850

    invoke-virtual {v10, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->capture(Ljava/lang/Object;J)V

    .line 101
    iget-object v1, v10, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->latest:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;

    .line 102
    if-eqz v1, :cond_6

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->owned:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    goto/16 :goto_3

    .line 103
    :cond_1
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->parts:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_2
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;

    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->owned:Ljava/util/Set;

    iget v6, v4, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->index:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 104
    :cond_3
    nop

    .line 105
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/16 v4, 0x200

    const/16 v5, 0x100

    const/16 v6, -0x200

    const/16 v7, -0x100

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v12, v16

    check-cast v12, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;

    iget v13, v12, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->x:I

    invoke-static {v4, v13}, Ljava/lang/Math;->min(II)I

    move-result v4

    iget v13, v12, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->y:I

    invoke-static {v5, v13}, Ljava/lang/Math;->min(II)I

    move-result v5

    iget v13, v12, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->x:I

    iget v0, v12, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->width:I

    add-int/2addr v13, v0

    invoke-static {v6, v13}, Ljava/lang/Math;->max(II)I

    move-result v6

    iget v0, v12, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->y:I

    iget v12, v12, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->height:I

    add-int/2addr v0, v12

    invoke-static {v7, v0}, Ljava/lang/Math;->max(II)I

    move-result v7

    move-object/from16 v0, p0

    const/4 v13, 0x4

    goto :goto_1

    .line 106
    :cond_4
    sub-int/2addr v6, v4

    sub-int/2addr v7, v5

    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v6, v7, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 107
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    :goto_2
    if-ltz v3, :cond_5

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;

    invoke-static {v0, v6, v1, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->draw(Landroid/graphics/Bitmap;Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;II)V

    add-int/lit8 v3, v3, -0x1

    goto :goto_2

    .line 108
    :cond_5
    new-instance v12, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->x:I

    sub-int v20, v4, v2

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->y:I

    sub-int v21, v5, v1

    const/16 v23, 0x1

    const/16 v24, 0x0

    const/16 v17, -0x1

    move-object/from16 v16, v12

    move/from16 v18, v9

    move/from16 v19, v8

    move-object/from16 v22, v0

    invoke-direct/range {v16 .. v24}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;-><init>(IIIIILandroid/graphics/Bitmap;ZZ)V

    .line 109
    const/16 v0, 0x44

    new-array v0, v0, [B

    iput-object v0, v10, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->camera:[B

    .line 110
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 111
    const/4 v13, 0x0

    const/16 v16, 0x1

    const/16 v4, 0x10

    const/16 v5, 0xc0

    const/4 v6, 0x0

    move-object v1, v10

    move-object/from16 v2, p0

    move-object v3, v11

    move-object v7, v0

    move/from16 v25, v8

    move v8, v13

    move v13, v9

    move/from16 v9, v16

    invoke-virtual/range {v1 .. v9}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->entities(Ljava/lang/Object;[BIIILjava/util/List;ZZ)V

    .line 112
    const/16 v3, 0x20

    const/16 v4, 0xb0

    move-object v1, v10

    move-object v2, v15

    move-object v5, v12

    move-object v6, v0

    invoke-virtual/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->screenEffects([BIILcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;Ljava/util/List;)V

    .line 113
    const/16 v7, 0x20

    const/16 v8, 0xb0

    const/16 v4, 0x10

    const/16 v5, 0xc0

    move-object v1, v10

    move-object/from16 v2, p0

    move-object v3, v11

    move-object v6, v15

    move-object v9, v12

    move-object v10, v0

    move-object/from16 v11, p1

    invoke-virtual/range {v1 .. v11}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->screenExtras(Ljava/lang/Object;[BII[BIILcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;Ljava/util/List;Landroid/content/Context;)V

    .line 114
    invoke-interface {v0, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 115
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$$ExternalSyntheticLambda5;

    invoke-direct {v1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$$ExternalSyntheticLambda5;-><init>()V

    invoke-static {v1}, Ljava/util/Comparator;->comparingInt(Ljava/util/function/ToIntFunction;)Ljava/util/Comparator;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 116
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;

    const/4 v2, 0x4

    invoke-static {v14, v2}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->half([BI)I

    move-result v2

    move/from16 v3, v25

    invoke-direct {v1, v2, v13, v3, v0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;-><init>(IIILjava/util/List;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    .line 102
    :cond_6
    :goto_3
    const/4 v1, 0x0

    return-object v1

    .line 97
    :cond_7
    :goto_4
    const/4 v1, 0x0

    return-object v1

    .line 117
    :catch_0
    move-exception v0

    const/4 v1, 0x0

    return-object v1

    :array_0
    .array-data 8
        0x2000dc0
        0x20087d0
        0x200c1f8
        0x2002d80
        0x20068d0
    .end array-data
.end method

.method public static readSceneBn3Blue(Ljava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;
    .locals 24

    .line 122
    move-object/from16 v0, p0

    :try_start_0
    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->reader(Ljava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;

    move-result-object v10

    .line 123
    const/4 v1, 0x5

    new-array v1, v1, [J

    fill-array-data v1, :array_0

    const/16 v2, 0x1680

    const/16 v3, 0xc40

    const/16 v4, 0xc4

    const/16 v5, 0x50

    const/4 v11, 0x4

    filled-new-array {v5, v4, v11, v3, v2}, [I

    move-result-object v2

    invoke-virtual {v10, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->batch(Ljava/lang/Object;[J[I)Ljava/util/Map;

    move-result-object v1

    .line 125
    const-wide/32 v6, 0x2001880

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v12, v2

    check-cast v12, [B

    const-wide/32 v6, 0x2009560

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    const-wide/32 v13, 0x200c708

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-interface {v1, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [B

    const-wide/32 v13, 0x2004560

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    invoke-interface {v1, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, [B

    const-wide/32 v14, 0x200a840

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v14

    invoke-interface {v1, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v14, v1

    check-cast v14, [B

    .line 126
    invoke-static {v12, v5}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->valid([BI)Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-static {v2, v4}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->valid([BI)Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-static {v8, v11}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->valid([BI)Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-static {v13, v3}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->valid([BI)Z

    move-result v1

    if-eqz v1, :cond_7

    const/4 v1, 0x0

    aget-byte v3, v12, v1

    const/16 v4, 0x8

    if-ne v3, v4, :cond_7

    .line 127
    const/16 v3, 0x28

    invoke-static {v12, v3}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->word([BI)J

    move-result-wide v4

    cmp-long v4, v4, v6

    if-nez v4, :cond_7

    aget-byte v4, v2, v1

    and-int/lit8 v4, v4, 0x1

    if-eqz v4, :cond_7

    const/4 v4, 0x2

    aget-byte v5, v2, v4

    and-int/lit16 v5, v5, 0xf0

    const/16 v6, 0x70

    if-ne v5, v6, :cond_7

    .line 128
    invoke-static {v8, v1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->word([BI)J

    move-result-wide v5

    const-wide/32 v15, 0x8000000

    cmp-long v5, v5, v15

    if-ltz v5, :cond_7

    invoke-static {v8, v1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->word([BI)J

    move-result-wide v5

    const-wide/32 v7, 0x8800000

    cmp-long v1, v5, v7

    if-ltz v1, :cond_0

    goto/16 :goto_4

    .line 129
    :cond_0
    const/16 v1, 0x24

    invoke-static {v2, v1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->word([BI)J

    move-result-wide v5

    long-to-int v1, v5

    shr-int/lit8 v1, v1, 0xf

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->word([BI)J

    move-result-wide v5

    long-to-int v3, v5

    shr-int/lit8 v3, v3, 0xf

    const/16 v5, 0x2c

    invoke-static {v2, v5}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->word([BI)J

    move-result-wide v5

    long-to-int v2, v5

    shr-int/lit8 v2, v2, 0x10

    .line 130
    add-int v5, v1, v3

    shr-int/lit8 v8, v5, 0x1

    sub-int/2addr v3, v1

    shr-int/lit8 v1, v3, 0x2

    sub-int/2addr v1, v2

    add-int/lit8 v7, v1, 0x2

    .line 131
    const-wide/32 v1, 0x20095d0

    invoke-virtual {v10, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->capture(Ljava/lang/Object;J)V

    .line 132
    iget-object v1, v10, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->latest:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;

    .line 133
    if-eqz v1, :cond_6

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->owned:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    goto/16 :goto_3

    .line 134
    :cond_1
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->parts:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_2
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;

    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->owned:Ljava/util/Set;

    iget v6, v4, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->index:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 135
    :cond_3
    nop

    .line 136
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/16 v4, 0x200

    const/16 v5, 0x100

    const/16 v6, -0x200

    const/16 v15, -0x100

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v9, v16

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;

    iget v11, v9, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->x:I

    invoke-static {v4, v11}, Ljava/lang/Math;->min(II)I

    move-result v4

    iget v11, v9, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->y:I

    invoke-static {v5, v11}, Ljava/lang/Math;->min(II)I

    move-result v5

    iget v11, v9, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->x:I

    iget v0, v9, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->width:I

    add-int/2addr v11, v0

    invoke-static {v6, v11}, Ljava/lang/Math;->max(II)I

    move-result v6

    iget v0, v9, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->y:I

    iget v9, v9, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->height:I

    add-int/2addr v0, v9

    invoke-static {v15, v0}, Ljava/lang/Math;->max(II)I

    move-result v15

    move-object/from16 v0, p0

    const/4 v11, 0x4

    goto :goto_1

    .line 137
    :cond_4
    sub-int/2addr v6, v4

    sub-int/2addr v15, v5

    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v6, v15, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 138
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    :goto_2
    if-ltz v3, :cond_5

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;

    invoke-static {v0, v6, v1, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->draw(Landroid/graphics/Bitmap;Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;II)V

    add-int/lit8 v3, v3, -0x1

    goto :goto_2

    .line 139
    :cond_5
    new-instance v9, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->x:I

    sub-int v19, v4, v2

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->y:I

    sub-int v20, v5, v1

    const/16 v22, 0x1

    const/16 v23, 0x0

    const/16 v16, -0x1

    move-object v15, v9

    move/from16 v17, v8

    move/from16 v18, v7

    move-object/from16 v21, v0

    invoke-direct/range {v15 .. v23}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;-><init>(IIIIILandroid/graphics/Bitmap;ZZ)V

    .line 140
    const/16 v0, 0x44

    new-array v0, v0, [B

    iput-object v0, v10, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->camera:[B

    .line 141
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 142
    const/4 v6, 0x0

    const/4 v0, 0x1

    const/16 v4, 0x10

    const/16 v5, 0xc4

    move-object v1, v10

    move-object/from16 v2, p0

    move-object v3, v13

    move v13, v7

    move-object v7, v11

    move v15, v8

    move v8, v0

    invoke-virtual/range {v1 .. v8}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->entities(Ljava/lang/Object;[BIIILjava/util/List;Z)V

    .line 143
    const/16 v2, 0x20

    const/16 v3, 0xb4

    move-object v0, v10

    move-object v1, v14

    move-object v4, v9

    move-object v5, v11

    invoke-virtual/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->screenEffects([BIILcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;Ljava/util/List;)V

    .line 144
    invoke-interface {v11, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 145
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0}, Ljava/util/Comparator;->comparingInt(Ljava/util/function/ToIntFunction;)Ljava/util/Comparator;

    move-result-object v0

    invoke-interface {v11, v0}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 146
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;

    const/4 v1, 0x4

    invoke-static {v12, v1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->half([BI)I

    move-result v1

    invoke-direct {v0, v1, v15, v13, v11}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;-><init>(IIILjava/util/List;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 133
    :cond_6
    :goto_3
    const/4 v1, 0x0

    return-object v1

    .line 128
    :cond_7
    :goto_4
    const/4 v1, 0x0

    return-object v1

    .line 147
    :catch_0
    move-exception v0

    const/4 v1, 0x0

    return-object v1

    nop

    :array_0
    .array-data 8
        0x2001880
        0x2009560
        0x200c708
        0x2004560
        0x200a840
    .end array-data
.end method

.method public static readSceneBn4RedSun(Ljava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;
    .locals 26

    .line 152
    move-object/from16 v0, p0

    const/4 v12, 0x0

    :try_start_0
    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->reader(Ljava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;

    move-result-object v11

    .line 153
    const/4 v13, 0x4

    new-array v1, v13, [J

    fill-array-data v1, :array_0

    const/16 v2, 0xb80

    const/16 v3, 0xd80

    const/16 v4, 0xd8

    const/16 v5, 0x400

    filled-new-array {v5, v4, v3, v2}, [I

    move-result-object v2

    invoke-virtual {v11, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->batch(Ljava/lang/Object;[J[I)Ljava/util/Map;

    move-result-object v1

    .line 155
    const-wide/32 v6, 0x2002000

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    const-wide/32 v6, 0x200a610

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-interface {v1, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [B

    const-wide/32 v9, 0x2006140

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-interface {v1, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [B

    const-wide/32 v14, 0x200b820

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    invoke-interface {v1, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v14, v1

    check-cast v14, [B

    .line 156
    invoke-static {v2, v5}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->valid([BI)Z

    move-result v1

    if-eqz v1, :cond_a

    invoke-static {v8, v4}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->valid([BI)Z

    move-result v1

    if-eqz v1, :cond_a

    invoke-static {v9, v3}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->valid([BI)Z

    move-result v1

    if-eqz v1, :cond_a

    const/4 v1, 0x0

    aget-byte v3, v8, v1

    const/4 v4, 0x3

    and-int/2addr v3, v4

    if-ne v3, v4, :cond_a

    const/4 v3, 0x2

    aget-byte v4, v8, v3

    and-int/lit16 v4, v4, 0xf0

    const/16 v5, 0x70

    if-eq v4, v5, :cond_0

    goto/16 :goto_6

    .line 158
    :cond_0
    nop

    .line 159
    nop

    :goto_0
    add-int/lit16 v4, v1, 0x80

    array-length v5, v2

    if-gt v4, v5, :cond_2

    aget-byte v5, v2, v1

    if-ne v5, v13, :cond_1

    add-int/lit8 v5, v1, 0x28

    invoke-static {v2, v5}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->word([BI)J

    move-result-wide v15

    cmp-long v5, v15, v6

    if-nez v5, :cond_1

    .line 160
    invoke-static {v2, v1, v4}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v1

    move-object v15, v1

    goto :goto_1

    .line 159
    :cond_1
    add-int/lit8 v1, v1, 0x4

    goto :goto_0

    :cond_2
    move-object v15, v12

    .line 162
    :goto_1
    if-nez v15, :cond_3

    return-object v12

    .line 163
    :cond_3
    const/16 v1, 0x24

    invoke-static {v8, v1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->word([BI)J

    move-result-wide v1

    long-to-int v1, v1

    shr-int/lit8 v1, v1, 0xf

    const/16 v2, 0x28

    invoke-static {v8, v2}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->word([BI)J

    move-result-wide v4

    long-to-int v2, v4

    shr-int/lit8 v2, v2, 0xf

    const/16 v4, 0x2c

    invoke-static {v8, v4}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->word([BI)J

    move-result-wide v4

    long-to-int v4, v4

    shr-int/lit8 v4, v4, 0x10

    .line 164
    add-int v5, v1, v2

    shr-int/lit8 v10, v5, 0x1

    sub-int/2addr v2, v1

    shr-int/lit8 v1, v2, 0x2

    sub-int/2addr v1, v4

    add-int/lit8 v8, v1, 0x2

    .line 167
    iget-object v1, v11, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->ram:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 168
    iget-object v1, v11, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->ramPages:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->clear()V

    .line 169
    const-wide/32 v1, 0x200a680

    invoke-virtual {v11, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->capture(Ljava/lang/Object;J)V

    .line 170
    iget-object v1, v11, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->latest:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;

    .line 171
    if-eqz v1, :cond_9

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->owned:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_4

    goto/16 :goto_5

    .line 172
    :cond_4
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->parts:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_5
    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;

    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->owned:Ljava/util/Set;

    iget v6, v4, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->index:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 173
    :cond_6
    nop

    .line 174
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/16 v4, 0x200

    const/16 v5, 0x100

    const/16 v6, -0x200

    const/16 v7, -0x100

    :goto_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_7

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v12, v16

    check-cast v12, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;

    iget v13, v12, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->x:I

    invoke-static {v4, v13}, Ljava/lang/Math;->min(II)I

    move-result v4

    iget v13, v12, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->y:I

    invoke-static {v5, v13}, Ljava/lang/Math;->min(II)I

    move-result v5

    iget v13, v12, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->x:I

    iget v0, v12, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->width:I

    add-int/2addr v13, v0

    invoke-static {v6, v13}, Ljava/lang/Math;->max(II)I

    move-result v6

    iget v0, v12, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->y:I

    iget v12, v12, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->height:I

    add-int/2addr v0, v12

    invoke-static {v7, v0}, Ljava/lang/Math;->max(II)I

    move-result v7

    move-object/from16 v0, p0

    const/4 v12, 0x0

    const/4 v13, 0x4

    goto :goto_3

    .line 175
    :cond_7
    sub-int/2addr v6, v4

    sub-int/2addr v7, v5

    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v6, v7, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 176
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    :goto_4
    if-ltz v3, :cond_8

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;

    invoke-static {v0, v6, v1, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->draw(Landroid/graphics/Bitmap;Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;II)V

    add-int/lit8 v3, v3, -0x1

    goto :goto_4

    .line 177
    :cond_8
    new-instance v12, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->x:I

    sub-int v20, v4, v2

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->y:I

    sub-int v21, v5, v1

    const/16 v23, 0x1

    const/16 v24, 0x0

    const/16 v17, -0x1

    move-object/from16 v16, v12

    move/from16 v18, v10

    move/from16 v19, v8

    move-object/from16 v22, v0

    invoke-direct/range {v16 .. v24}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;-><init>(IIIIILandroid/graphics/Bitmap;ZZ)V

    .line 178
    const/16 v0, 0x44

    new-array v0, v0, [B

    iput-object v0, v11, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->camera:[B

    .line 179
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 180
    const/4 v13, 0x1

    const/16 v16, 0x1

    const/16 v4, 0x10

    const/16 v5, 0xd8

    const/4 v6, 0x0

    const/16 v17, 0x0

    move-object v1, v11

    move-object/from16 v2, p0

    move-object v3, v9

    move-object v7, v0

    move v9, v8

    move/from16 v8, v17

    move/from16 v25, v9

    move v9, v13

    move v13, v10

    move/from16 v10, v16

    invoke-virtual/range {v1 .. v10}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->entities(Ljava/lang/Object;[BIIILjava/util/List;ZZZ)V

    .line 181
    const/4 v10, 0x1

    const/16 v16, 0x34

    const/16 v4, 0x10

    const/16 v5, 0xb8

    const/16 v6, 0x10

    const/4 v8, 0x0

    const/4 v9, 0x1

    move-object v1, v11

    move-object/from16 v2, p0

    move-object v3, v14

    move-object v7, v0

    move/from16 v11, v16

    invoke-virtual/range {v1 .. v11}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->entities(Ljava/lang/Object;[BIIILjava/util/List;ZZZI)V

    .line 182
    invoke-interface {v0, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 183
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {v1}, Ljava/util/Comparator;->comparingInt(Ljava/util/function/ToIntFunction;)Ljava/util/Comparator;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 184
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;

    const/4 v2, 0x4

    invoke-static {v15, v2}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->half([BI)I

    move-result v2

    move/from16 v3, v25

    invoke-direct {v1, v2, v13, v3, v0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;-><init>(IIILjava/util/List;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    .line 171
    :cond_9
    :goto_5
    const/4 v1, 0x0

    return-object v1

    .line 157
    :cond_a
    :goto_6
    const/4 v1, 0x0

    return-object v1

    .line 185
    :catch_0
    move-exception v0

    const/4 v1, 0x0

    return-object v1

    nop

    :array_0
    .array-data 8
        0x2002000
        0x200a610
        0x2006140
        0x200b820
    .end array-data
.end method

.method public static readSceneBn5TeamColonel(Ljava/lang/Object;Landroid/content/Context;)Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;
    .locals 29

    .line 189
    move-object/from16 v0, p0

    const/4 v13, 0x0

    :try_start_0
    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->reader(Ljava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;

    move-result-object v14

    .line 190
    const/4 v1, 0x5

    new-array v1, v1, [J

    fill-array-data v1, :array_0

    const/16 v2, 0x1a40

    const/16 v3, 0xd80

    const/16 v4, 0xd8

    const/16 v5, 0x400

    const/16 v6, 0x10

    filled-new-array {v5, v4, v3, v6, v2}, [I

    move-result-object v7

    invoke-virtual {v14, v0, v1, v7}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->batch(Ljava/lang/Object;[J[I)Ljava/util/Map;

    move-result-object v1

    .line 192
    const-wide/32 v7, 0x2002800

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-interface {v1, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [B

    const-wide/32 v8, 0x200ae30

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    invoke-interface {v1, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, [B

    const-wide/32 v11, 0x2006590

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    invoke-interface {v1, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, [B

    .line 193
    const-wide/32 v15, 0x200c8d0

    invoke-static/range {v15 .. v16}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    invoke-interface {v1, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, [B

    const-wide/32 v15, 0x2013960

    invoke-static/range {v15 .. v16}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    invoke-interface {v1, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v15, v1

    check-cast v15, [B

    .line 194
    invoke-static {v7, v5}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->valid([BI)Z

    move-result v1

    if-eqz v1, :cond_c

    invoke-static {v10, v4}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->valid([BI)Z

    move-result v1

    if-eqz v1, :cond_c

    invoke-static {v11, v3}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->valid([BI)Z

    move-result v1

    if-eqz v1, :cond_c

    .line 195
    invoke-static {v12, v6}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->valid([BI)Z

    move-result v1

    if-eqz v1, :cond_c

    invoke-static {v15, v2}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->valid([BI)Z

    move-result v1

    if-eqz v1, :cond_c

    const/4 v1, 0x0

    aget-byte v2, v10, v1

    const/4 v3, 0x3

    and-int/2addr v2, v3

    if-ne v2, v3, :cond_c

    const/4 v2, 0x2

    aget-byte v3, v10, v2

    and-int/lit16 v3, v3, 0xf0

    const/16 v4, 0x80

    if-eq v3, v4, :cond_0

    goto/16 :goto_7

    .line 197
    :cond_0
    const/16 v3, 0x8

    invoke-static {v12, v3}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->word([BI)J

    move-result-wide v3

    long-to-int v12, v3

    .line 198
    const/high16 v3, 0x8000000

    if-lt v12, v3, :cond_b

    const/high16 v3, 0x8800000

    if-lt v12, v3, :cond_1

    goto/16 :goto_6

    .line 199
    :cond_1
    nop

    .line 200
    nop

    :goto_0
    add-int/lit8 v3, v1, 0x40

    array-length v4, v7

    if-gt v3, v4, :cond_3

    aget-byte v4, v7, v1

    const/4 v5, 0x4

    if-ne v4, v5, :cond_2

    add-int/lit8 v4, v1, 0x18

    invoke-static {v7, v4}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->word([BI)J

    move-result-wide v4

    cmp-long v4, v4, v8

    if-nez v4, :cond_2

    .line 201
    invoke-static {v7, v1, v3}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v1

    goto :goto_1

    .line 200
    :cond_2
    add-int/lit8 v1, v1, 0x4

    goto :goto_0

    :cond_3
    move-object v1, v13

    .line 203
    :goto_1
    if-nez v1, :cond_4

    return-object v13

    .line 204
    :cond_4
    const/16 v1, 0x28

    invoke-static {v10, v1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->word([BI)J

    move-result-wide v3

    long-to-int v1, v3

    shr-int/lit8 v1, v1, 0xf

    const/16 v3, 0x2c

    invoke-static {v10, v3}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->word([BI)J

    move-result-wide v3

    long-to-int v3, v3

    shr-int/lit8 v3, v3, 0xf

    const/16 v4, 0x30

    invoke-static {v10, v4}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->word([BI)J

    move-result-wide v4

    long-to-int v4, v4

    shr-int/2addr v4, v6

    .line 205
    add-int v5, v1, v3

    shr-int/lit8 v10, v5, 0x1

    sub-int/2addr v3, v1

    shr-int/lit8 v1, v3, 0x2

    sub-int/2addr v1, v4

    add-int/lit8 v9, v1, 0x2

    .line 206
    iget-object v1, v14, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->ram:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 207
    iget-object v1, v14, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->ramPages:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->clear()V

    .line 208
    const-wide/32 v1, 0x200aeb0

    invoke-virtual {v14, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->capture(Ljava/lang/Object;J)V

    .line 209
    iget-object v1, v14, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->latest:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;

    .line 210
    if-eqz v1, :cond_a

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->owned:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_5

    goto/16 :goto_5

    .line 211
    :cond_5
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->parts:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_6
    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_7

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;

    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->owned:Ljava/util/Set;

    iget v6, v4, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->index:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 212
    :cond_7
    nop

    .line 213
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/16 v4, 0x200

    const/16 v5, 0x100

    const/16 v6, -0x200

    const/16 v7, -0x100

    :goto_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_8

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;

    iget v13, v8, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->x:I

    invoke-static {v4, v13}, Ljava/lang/Math;->min(II)I

    move-result v4

    iget v13, v8, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->y:I

    invoke-static {v5, v13}, Ljava/lang/Math;->min(II)I

    move-result v5

    iget v13, v8, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->x:I

    move-object/from16 v16, v3

    iget v3, v8, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->width:I

    add-int/2addr v13, v3

    invoke-static {v6, v13}, Ljava/lang/Math;->max(II)I

    move-result v6

    iget v3, v8, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->y:I

    iget v8, v8, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->height:I

    add-int/2addr v3, v8

    invoke-static {v7, v3}, Ljava/lang/Math;->max(II)I

    move-result v7

    move-object/from16 v3, v16

    const/4 v13, 0x0

    goto :goto_3

    .line 214
    :cond_8
    sub-int/2addr v6, v4

    sub-int/2addr v7, v5

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v6, v7, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 215
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v6

    add-int/lit8 v6, v6, -0x1

    :goto_4
    if-ltz v6, :cond_9

    invoke-interface {v2, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;

    invoke-static {v3, v7, v1, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->draw(Landroid/graphics/Bitmap;Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;II)V

    add-int/lit8 v6, v6, -0x1

    goto :goto_4

    .line 216
    :cond_9
    new-instance v13, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->x:I

    sub-int v20, v4, v2

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->y:I

    sub-int v21, v5, v1

    const/16 v23, 0x1

    const/16 v24, 0x0

    const/16 v17, -0x1

    move-object/from16 v16, v13

    move/from16 v18, v10

    move/from16 v19, v9

    move-object/from16 v22, v3

    invoke-direct/range {v16 .. v24}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;-><init>(IIIIILandroid/graphics/Bitmap;ZZ)V

    .line 217
    const/16 v1, 0x44

    new-array v1, v1, [B

    iput-object v1, v14, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->camera:[B

    .line 218
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 219
    const/16 v16, 0x24

    const/16 v17, 0x1

    const/16 v4, 0x10

    const/16 v5, 0xd8

    const/4 v6, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x1

    const/16 v20, 0x1

    move-object v1, v14

    move-object/from16 v2, p0

    move-object v3, v11

    move-object v7, v8

    move-object v11, v8

    move/from16 v8, v18

    move/from16 v25, v9

    move/from16 v9, v19

    move/from16 v26, v10

    move/from16 v10, v20

    move-object/from16 v27, v11

    move/from16 v11, v16

    move/from16 v28, v12

    move/from16 v12, v17

    invoke-virtual/range {v1 .. v12}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->entities(Ljava/lang/Object;[BIIILjava/util/List;ZZZIZ)V

    .line 220
    move-object/from16 v1, p1

    move-object/from16 v2, v27

    invoke-virtual {v14, v0, v15, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->roomObjectsBn5(Ljava/lang/Object;[BLandroid/content/Context;Ljava/util/List;)V

    .line 221
    invoke-interface {v2, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 222
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$$ExternalSyntheticLambda2;-><init>()V

    invoke-static {v0}, Ljava/util/Comparator;->comparingInt(Ljava/util/function/ToIntFunction;)Ljava/util/Comparator;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 223
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;

    move/from16 v4, v25

    move/from16 v3, v26

    move/from16 v1, v28

    invoke-direct {v0, v1, v3, v4, v2}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;-><init>(IIILjava/util/List;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 210
    :cond_a
    :goto_5
    const/4 v1, 0x0

    return-object v1

    .line 198
    :cond_b
    :goto_6
    const/4 v1, 0x0

    return-object v1

    .line 196
    :cond_c
    :goto_7
    const/4 v1, 0x0

    return-object v1

    .line 224
    :catch_0
    move-exception v0

    const/4 v1, 0x0

    return-object v1

    nop

    :array_0
    .array-data 8
        0x2002800
        0x200ae30
        0x2006590
        0x200c8d0
        0x2013960
    .end array-data
.end method

.method public static readSceneBn6CybeastGregar(Ljava/lang/Object;Landroid/content/Context;)Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;
    .locals 30

    .line 228
    move-object/from16 v0, p0

    const/4 v13, 0x0

    :try_start_0
    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->reader(Ljava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;

    move-result-object v14

    .line 229
    const/4 v1, 0x5

    new-array v1, v1, [J

    fill-array-data v1, :array_0

    const/16 v2, 0x1a40

    const/16 v3, 0xd80

    const/16 v4, 0xd8

    const/16 v5, 0x400

    const/16 v6, 0x10

    filled-new-array {v5, v4, v3, v6, v2}, [I

    move-result-object v7

    invoke-virtual {v14, v0, v1, v7}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->batch(Ljava/lang/Object;[J[I)Ljava/util/Map;

    move-result-object v1

    .line 231
    const-wide/32 v7, 0x2001800

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-interface {v1, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [B

    const-wide/32 v8, 0x2009f40

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    invoke-interface {v1, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, [B

    const-wide/32 v11, 0x20057b0

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    invoke-interface {v1, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, [B

    .line 232
    const-wide/32 v15, 0x200be70

    invoke-static/range {v15 .. v16}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    invoke-interface {v1, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, [B

    const-wide/32 v15, 0x2011ee0

    invoke-static/range {v15 .. v16}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    invoke-interface {v1, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v15, v1

    check-cast v15, [B

    .line 233
    invoke-static {v7, v5}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->valid([BI)Z

    move-result v1

    if-eqz v1, :cond_c

    invoke-static {v10, v4}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->valid([BI)Z

    move-result v1

    if-eqz v1, :cond_c

    invoke-static {v11, v3}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->valid([BI)Z

    move-result v1

    if-eqz v1, :cond_c

    .line 234
    invoke-static {v12, v6}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->valid([BI)Z

    move-result v1

    if-eqz v1, :cond_c

    invoke-static {v15, v2}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->valid([BI)Z

    move-result v1

    if-eqz v1, :cond_c

    const/4 v1, 0x0

    aget-byte v2, v10, v1

    const/4 v3, 0x3

    and-int/2addr v2, v3

    if-ne v2, v3, :cond_c

    const/4 v2, 0x2

    aget-byte v3, v10, v2

    and-int/lit16 v3, v3, 0xf0

    const/16 v4, 0x90

    if-eq v3, v4, :cond_0

    goto/16 :goto_7

    .line 236
    :cond_0
    const/16 v3, 0x8

    invoke-static {v12, v3}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->word([BI)J

    move-result-wide v3

    long-to-int v12, v3

    .line 237
    const v3, 0x8032a20

    if-lt v12, v3, :cond_b

    const v3, 0x8032f6c

    if-lt v12, v3, :cond_1

    goto/16 :goto_6

    .line 238
    :cond_1
    nop

    .line 239
    move v3, v1

    :goto_0
    add-int/lit8 v4, v3, 0x40

    array-length v5, v7

    const/16 v16, 0x1

    if-gt v4, v5, :cond_3

    aget-byte v4, v7, v3

    const/4 v5, 0x4

    if-ne v4, v5, :cond_2

    add-int/lit8 v4, v3, 0x18

    invoke-static {v7, v4}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->word([BI)J

    move-result-wide v4

    cmp-long v4, v4, v8

    if-nez v4, :cond_2

    move/from16 v1, v16

    goto :goto_1

    :cond_2
    add-int/lit8 v3, v3, 0x4

    goto :goto_0

    .line 240
    :cond_3
    :goto_1
    if-nez v1, :cond_4

    return-object v13

    .line 241
    :cond_4
    const/16 v1, 0x28

    invoke-static {v10, v1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->word([BI)J

    move-result-wide v3

    long-to-int v1, v3

    shr-int/lit8 v1, v1, 0xf

    const/16 v3, 0x2c

    invoke-static {v10, v3}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->word([BI)J

    move-result-wide v3

    long-to-int v3, v3

    shr-int/lit8 v3, v3, 0xf

    const/16 v4, 0x30

    invoke-static {v10, v4}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->word([BI)J

    move-result-wide v4

    long-to-int v4, v4

    shr-int/2addr v4, v6

    .line 242
    add-int v5, v1, v3

    shr-int/lit8 v10, v5, 0x1

    sub-int/2addr v3, v1

    shr-int/lit8 v1, v3, 0x2

    sub-int/2addr v1, v4

    add-int/lit8 v9, v1, 0x2

    .line 243
    iget-object v1, v14, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->ram:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    iget-object v1, v14, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->ramPages:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->clear()V

    .line 244
    const-wide/32 v1, 0x2009fd0

    invoke-virtual {v14, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->capture(Ljava/lang/Object;J)V

    .line 245
    iget-object v1, v14, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->latest:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;

    .line 246
    if-eqz v1, :cond_a

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->owned:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_5

    goto/16 :goto_5

    .line 247
    :cond_5
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->parts:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_6
    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_7

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;

    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->owned:Ljava/util/Set;

    iget v6, v4, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->index:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 248
    :cond_7
    nop

    .line 249
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/16 v4, 0x200

    const/16 v5, 0x100

    const/16 v6, -0x200

    const/16 v7, -0x100

    :goto_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_8

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;

    iget v13, v8, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->x:I

    invoke-static {v4, v13}, Ljava/lang/Math;->min(II)I

    move-result v4

    iget v13, v8, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->y:I

    invoke-static {v5, v13}, Ljava/lang/Math;->min(II)I

    move-result v5

    iget v13, v8, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->x:I

    move-object/from16 v17, v3

    iget v3, v8, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->width:I

    add-int/2addr v13, v3

    invoke-static {v6, v13}, Ljava/lang/Math;->max(II)I

    move-result v6

    iget v3, v8, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->y:I

    iget v8, v8, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->height:I

    add-int/2addr v3, v8

    invoke-static {v7, v3}, Ljava/lang/Math;->max(II)I

    move-result v7

    move-object/from16 v3, v17

    const/4 v13, 0x0

    goto :goto_3

    .line 250
    :cond_8
    sub-int/2addr v6, v4

    sub-int/2addr v7, v5

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v6, v7, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 251
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v6

    add-int/lit8 v6, v6, -0x1

    :goto_4
    if-ltz v6, :cond_9

    invoke-interface {v2, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;

    invoke-static {v3, v7, v1, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->draw(Landroid/graphics/Bitmap;Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;II)V

    add-int/lit8 v6, v6, -0x1

    goto :goto_4

    .line 252
    :cond_9
    new-instance v13, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->x:I

    sub-int v21, v4, v2

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->y:I

    sub-int v22, v5, v1

    const/16 v24, 0x1

    const/16 v25, 0x0

    const/16 v18, -0x1

    move-object/from16 v17, v13

    move/from16 v19, v10

    move/from16 v20, v9

    move-object/from16 v23, v3

    invoke-direct/range {v17 .. v25}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;-><init>(IIIIILandroid/graphics/Bitmap;ZZ)V

    .line 253
    const/16 v1, 0x44

    new-array v1, v1, [B

    iput-object v1, v14, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->camera:[B

    .line 254
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 255
    const/16 v16, 0x24

    const/16 v17, 0x1

    const/16 v4, 0x10

    const/16 v5, 0xd8

    const/4 v6, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x1

    const/16 v20, 0x1

    move-object v1, v14

    move-object/from16 v2, p0

    move-object v3, v11

    move-object v7, v8

    move-object v11, v8

    move/from16 v8, v18

    move/from16 v26, v9

    move/from16 v9, v19

    move/from16 v27, v10

    move/from16 v10, v20

    move-object/from16 v28, v11

    move/from16 v11, v16

    move/from16 v29, v12

    move/from16 v12, v17

    invoke-virtual/range {v1 .. v12}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->entities(Ljava/lang/Object;[BIIILjava/util/List;ZZZIZ)V

    .line 256
    move-object/from16 v1, v28

    invoke-virtual {v14, v0, v15, v1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->roomObjectsBn6(Ljava/lang/Object;[BLjava/util/List;)V

    .line 257
    invoke-interface {v1, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 258
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$$ExternalSyntheticLambda3;-><init>()V

    invoke-static {v0}, Ljava/util/Comparator;->comparingInt(Ljava/util/function/ToIntFunction;)Ljava/util/Comparator;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 259
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;

    move/from16 v4, v26

    move/from16 v3, v27

    move/from16 v2, v29

    invoke-direct {v0, v2, v3, v4, v1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;-><init>(IIILjava/util/List;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 246
    :cond_a
    :goto_5
    const/4 v1, 0x0

    return-object v1

    .line 237
    :cond_b
    :goto_6
    const/4 v1, 0x0

    return-object v1

    .line 235
    :cond_c
    :goto_7
    const/4 v1, 0x0

    return-object v1

    .line 260
    :catch_0
    move-exception v0

    const/4 v1, 0x0

    return-object v1

    :array_0
    .array-data 8
        0x2001800
        0x2009f40
        0x20057b0
        0x200be70
        0x2011ee0
    .end array-data
.end method

.method public static readState(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 19

    .line 21
    const/4 v1, 0x0

    :try_start_0
    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->reader(Ljava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;

    move-result-object v0

    .line 22
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->ramPages:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v2

    const/4 v3, 0x7

    add-int/2addr v2, v3

    new-array v4, v2, [J

    new-array v2, v2, [I

    .line 23
    new-array v5, v3, [J

    fill-array-data v5, :array_0

    new-array v6, v3, [I

    fill-array-data v6, :array_1

    .line 24
    const/4 v7, 0x0

    invoke-static {v5, v7, v4, v7, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-static {v6, v7, v2, v7, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 25
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->ramPages:Ljava/util/Set;

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    const/16 v8, 0x1000

    if-eqz v6, :cond_0

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Long;

    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    aput-wide v9, v4, v3

    add-int/lit8 v6, v3, 0x1

    aput v8, v2, v3

    move v3, v6

    goto :goto_0

    .line 26
    :cond_0
    move-object/from16 v3, p0

    invoke-virtual {v0, v3, v4, v2}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->batch(Ljava/lang/Object;[J[I)Ljava/util/Map;

    move-result-object v2

    .line 27
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->ram:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->clear()V

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->ramPages:Ljava/util/Set;

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Long;

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v2, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [B

    invoke-static {v6, v8}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->valid([BI)Z

    move-result v6

    if-eqz v6, :cond_1

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->ram:Ljava/util/Map;

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    invoke-interface {v6, v9, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 28
    :cond_2
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->ramPages:Ljava/util/Set;

    invoke-interface {v3}, Ljava/util/Set;->clear()V

    .line 29
    const-wide/32 v3, 0x2000210

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    const-wide/32 v4, 0x20063f0

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v2, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [B

    const-wide/32 v8, 0x2004950

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-interface {v2, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [B

    .line 30
    const/16 v9, 0x50

    invoke-static {v3, v9}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->valid([BI)Z

    move-result v10

    if-eqz v10, :cond_4

    const/16 v10, 0xb0

    invoke-static {v6, v10}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->valid([BI)Z

    move-result v10

    if-eqz v10, :cond_4

    const/16 v10, 0x44

    invoke-static {v8, v10}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->valid([BI)Z

    move-result v10

    if-eqz v10, :cond_4

    aget-byte v10, v3, v7

    const/16 v11, 0x8

    if-ne v10, v11, :cond_4

    .line 31
    const/16 v10, 0x28

    invoke-static {v3, v10}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->word([BI)J

    move-result-wide v11

    cmp-long v4, v11, v4

    if-nez v4, :cond_4

    aget-byte v4, v6, v7

    and-int/lit8 v4, v4, 0x1

    if-eqz v4, :cond_4

    const/4 v4, 0x2

    aget-byte v4, v6, v4

    and-int/lit16 v4, v4, 0xff

    const/16 v5, 0x80

    if-eq v4, v5, :cond_3

    goto/16 :goto_2

    .line 32
    :cond_3
    const/16 v4, 0x24

    invoke-static {v6, v4}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->word([BI)J

    move-result-wide v4

    long-to-int v4, v4

    invoke-static {v6, v10}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->word([BI)J

    move-result-wide v10

    long-to-int v5, v10

    const/16 v7, 0x2c

    invoke-static {v6, v7}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->word([BI)J

    move-result-wide v10

    long-to-int v7, v10

    .line 33
    const/4 v10, 0x4

    invoke-static {v8, v10}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->half([BI)I

    move-result v11

    int-to-short v11, v11

    const/16 v12, 0x8c

    invoke-static {v6, v12}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->half([BI)I

    move-result v12

    int-to-short v12, v12

    add-int/2addr v11, v12

    add-int/lit8 v11, v11, -0x78

    .line 34
    const/4 v12, 0x6

    invoke-static {v8, v12}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->half([BI)I

    move-result v12

    int-to-short v12, v12

    const/16 v13, 0x8f

    aget-byte v6, v6, v13

    and-int/lit16 v6, v6, 0xff

    add-int/2addr v12, v6

    sub-int/2addr v12, v9

    .line 35
    invoke-static {v3, v10}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->half([BI)I

    move-result v6

    iput v6, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->mapId:I

    iput v11, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->projectedX:I

    iput v12, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->projectedY:I

    .line 36
    iput-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->camera:[B

    const-wide/32 v8, 0x20013a0

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v2, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [B

    iput-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->npcs:[B

    const-wide/32 v8, 0x2004cd0

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v2, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [B

    iput-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->effects:[B

    .line 37
    const-wide/32 v8, 0x2008410

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v2, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [B

    iput-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->attacks:[B

    .line 38
    const-wide/32 v8, 0x20066b0

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v2, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;->actors:[B

    .line 39
    const-string v0, "com.chimeragaming.pixelnavigator.games.megamanbn1.MegaManBn1LiveState"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    sget-object v13, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v14, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v15, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v16, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v17, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v18, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array/range {v13 .. v18}, [Ljava/lang/Class;

    move-result-object v2

    .line 40
    invoke-virtual {v0, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    .line 41
    invoke-static {v3, v10}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->half([BI)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    filled-new-array/range {v13 .. v18}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 39
    return-object v0

    .line 31
    :cond_4
    :goto_2
    return-object v1

    .line 42
    :catch_0
    move-exception v0

    return-object v1

    nop

    :array_0
    .array-data 8
        0x2000210
        0x20063f0
        0x2004950
        0x20013a0
        0x2004cd0
        0x2008410
        0x20066b0
    .end array-data

    :array_1
    .array-data 4
        0x50
        0xb0
        0x44
        0xc00
        0x1600
        0x1600
        0x600
    .end array-data
.end method

.method private static declared-synchronized reader(Ljava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-class v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;

    monitor-enter v0

    .line 15
    :try_start_0
    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->READERS:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;

    .line 16
    if-nez v1, :cond_0

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;

    invoke-direct {v1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Reader;-><init>()V

    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->READERS:Ljava/util/Map;

    invoke-interface {v2, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 17
    :cond_0
    monitor-exit v0

    return-object v1

    .line 14
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static valid([BI)Z
    .locals 0

    .line 276
    if-eqz p0, :cond_0

    array-length p0, p0

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static word([BI)J
    .locals 3

    .line 275
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->half([BI)I

    move-result v0

    int-to-long v0, v0

    add-int/lit8 p1, p1, 0x2

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->half([BI)I

    move-result p0

    int-to-long p0, p0

    const/16 v2, 0x10

    shl-long/2addr p0, v2

    or-long/2addr p0, v0

    return-wide p0
.end method
