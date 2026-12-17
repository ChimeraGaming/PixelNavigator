.class public final Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionRooms;
.super Ljava/lang/Object;
.source "FusionRooms.java"


# instance fields
.field private final context:Landroid/content/Context;

.field private final forceLive:Ljava/lang/reflect/Field;

.field private final palette:Ljava/lang/reflect/Field;

.field private final render:Ljava/lang/reflect/Method;

.field private final renderer:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionRooms;->context:Landroid/content/Context;

    .line 18
    const-string v0, "com.chimeragaming.pixelnavigator.games.metroidfusion.MetroidFusionRoomRenderer"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 19
    const-class v1, Landroid/content/Context;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionRooms;->renderer:Ljava/lang/Object;

    .line 20
    const-string p1, "com.chimeragaming.pixelnavigator.games.metroidfusion.MetroidFusionState"

    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Class;

    move-result-object p1

    const-string p2, "render"

    invoke-virtual {v0, p2, p1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionRooms;->render:Ljava/lang/reflect/Method;

    .line 21
    const-string p1, "forceLive"

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionRooms;->forceLive:Ljava/lang/reflect/Field;

    const-string p1, "backgroundPalette"

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionRooms;->palette:Ljava/lang/reflect/Field;

    .line 22
    return-void
.end method

.method private static get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 38
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {v0, p1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    new-array v0, v1, [Ljava/lang/Object;

    invoke-virtual {p1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static patch(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Ljava/util/List;)Landroid/graphics/Bitmap;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Bitmap;",
            "Landroid/graphics/Bitmap;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Tank;",
            ">;)",
            "Landroid/graphics/Bitmap;"
        }
    .end annotation

    .line 49
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    if-ne v0, v1, :cond_3

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    if-ne v0, v1, :cond_3

    .line 50
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object p0

    const/16 v0, 0x100

    new-array v0, v0, [I

    .line 51
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_0
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Tank;

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Tank;->x:I

    mul-int/lit8 v9, v2, 0x10

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Tank;->y:I

    mul-int/lit8 v10, v1, 0x10

    .line 52
    if-ltz v9, :cond_0

    if-ltz v10, :cond_0

    add-int/lit8 v1, v9, 0x10

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    if-gt v1, v2, :cond_0

    add-int/lit8 v1, v10, 0x10

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    if-le v1, v2, :cond_1

    goto :goto_0

    .line 53
    :cond_1
    const/16 v7, 0x10

    const/16 v8, 0x10

    const/4 v3, 0x0

    const/16 v4, 0x10

    move-object v1, p1

    move-object v2, v0

    move v5, v9

    move v6, v10

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    const/16 v1, 0x10

    const/4 v4, 0x0

    const/16 v5, 0x10

    move-object v2, p0

    move-object v3, v0

    move v6, v9

    move v7, v10

    move v9, v1

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    goto :goto_0

    .line 54
    :cond_2
    return-object p0

    .line 49
    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Room dimensions changed"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static signature(Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;)Ljava/lang/String;
    .locals 4

    .line 56
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 57
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->collected:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Tank;

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Tank;->x:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0x2c

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Tank;->y:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0x3a

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Tank;->type:I

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0x3b

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static withoutLighting(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 24
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 40
    move-object/from16 v0, p0

    const-string v1, "getBackgroundLayers"

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionRooms;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    .line 41
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    const-string v3, "getIndex"

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionRooms;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v12, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 42
    :cond_1
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    sget-object v13, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v14, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v15, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v16, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v17, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    sget-object v18, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    sget-object v19, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v20, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v21, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v22, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const-class v23, Ljava/util/List;

    filled-new-array/range {v13 .. v23}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    .line 44
    const-string v2, "getArea"

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionRooms;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    const-string v3, "getRoom"

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionRooms;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    const-string v4, "getMapX"

    invoke-static {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionRooms;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    const-string v5, "getMapY"

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionRooms;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    .line 45
    const-string v6, "getPlayerX"

    invoke-static {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionRooms;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    const-string v7, "getPlayerY"

    invoke-static {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionRooms;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    const-string v8, "getPose"

    invoke-static {v0, v8}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionRooms;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    const-string v9, "getDirection"

    invoke-static {v0, v9}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionRooms;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    .line 46
    const-string v10, "getRoomWidth"

    invoke-static {v0, v10}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionRooms;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v10

    const-string v11, "getRoomHeight"

    invoke-static {v0, v11}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionRooms;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v11

    filled-new-array/range {v2 .. v12}, [Ljava/lang/Object;

    move-result-object v0

    .line 43
    invoke-virtual {v1, v0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 42
    return-object v0
.end method


# virtual methods
.method public render(Ljava/lang/Object;Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites;)Landroid/graphics/Bitmap;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 25
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionRooms;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "games/metroid_fusion/rooms/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p2, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->area:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p2, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->room:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".png"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    .line 26
    :try_start_0
    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 27
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 28
    :cond_0
    const/4 v0, 0x0

    if-eqz v1, :cond_5

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    iget v3, p2, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->width:I

    if-ne v2, v3, :cond_5

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    iget v3, p2, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->height:I

    if-eq v2, v3, :cond_1

    goto :goto_0

    .line 29
    :cond_1
    iget-object v2, p2, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->collected:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    return-object v1

    .line 30
    :cond_2
    iget v2, p2, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->area:I

    iget v3, p2, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->room:I

    invoke-virtual {p3, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites;->backgroundPalette(II)[B

    move-result-object p3

    .line 31
    if-nez p3, :cond_3

    return-object v0

    .line 32
    :cond_3
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionRooms;->palette:Ljava/lang/reflect/Field;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionRooms;->renderer:Ljava/lang/Object;

    invoke-virtual {v2, v3, p3}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionRooms;->forceLive:Ljava/lang/reflect/Field;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionRooms;->renderer:Ljava/lang/Object;

    const/4 v3, 0x1

    invoke-virtual {p3, v2, v3}, Ljava/lang/reflect/Field;->setBoolean(Ljava/lang/Object;Z)V

    .line 33
    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionRooms;->render:Ljava/lang/reflect/Method;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionRooms;->renderer:Ljava/lang/Object;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionRooms;->withoutLighting(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p3, v2, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Bitmap;

    .line 34
    if-nez p1, :cond_4

    return-object v0

    .line 35
    :cond_4
    iget-object p2, p2, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->collected:Ljava/util/List;

    invoke-static {v1, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionRooms;->patch(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Ljava/util/List;)Landroid/graphics/Bitmap;

    move-result-object p2

    .line 36
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    return-object p2

    .line 28
    :cond_5
    :goto_0
    return-object v0

    .line 25
    :catchall_0
    move-exception p1

    if-eqz v0, :cond_6

    :try_start_1
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p2

    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_6
    :goto_1
    throw p1
.end method
