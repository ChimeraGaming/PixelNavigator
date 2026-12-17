.class public final Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3DexSupport;
.super Ljava/lang/Object;
.source "Bof3DexSupport.java"


# static fields
.field public static arenaDrawn:Z

.field private static banks:Lorg/json/JSONObject;

.field private static frame:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Snapshot;

.field private static selectedSlot:I


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static experience(I)I
    .locals 1

    .line 40
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3DexSupport;->frame:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Snapshot;

    if-eqz v0, :cond_1

    sget v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3DexSupport;->selectedSlot:I

    if-gez v0, :cond_0

    goto :goto_0

    .line 41
    :cond_0
    sget-object p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3DexSupport;->frame:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Snapshot;

    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Snapshot;->totalExperience:I

    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3DexSupport;->frame:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Snapshot;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Snapshot;->recipients:I

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle;->experienceEach(II)I

    move-result p0

    return p0

    .line 40
    :cond_1
    :goto_0
    return p0
.end method

.method private static get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 19
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "get"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {v0, p1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    new-array v0, v1, [Ljava/lang/Object;

    invoke-virtual {p1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static level(I)I
    .locals 1

    .line 45
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3DexSupport;->frame:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Snapshot;

    if-eqz v0, :cond_1

    sget v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3DexSupport;->selectedSlot:I

    if-gez v0, :cond_0

    goto :goto_0

    .line 46
    :cond_0
    sget-object p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3DexSupport;->frame:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Snapshot;

    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Snapshot;->enemies:[B

    sget v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3DexSupport;->selectedSlot:I

    mul-int/lit16 v0, v0, 0x118

    add-int/lit8 v0, v0, 0x14

    aget-byte p0, p0, v0

    and-int/lit16 p0, p0, 0xff

    return p0

    .line 45
    :cond_1
    :goto_0
    return p0
.end method

.method public static partyPath(Ljava/lang/String;)Ljava/lang/String;
    .locals 11

    .line 49
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 50
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3DexSupport;->frame:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Snapshot;

    const-string v1, "party/"

    if-eqz v0, :cond_4

    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3DexSupport;->banks:Lorg/json/JSONObject;

    if-eqz v0, :cond_4

    const-string v0, "ryu"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "nina"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 51
    :cond_0
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "7"

    goto :goto_0

    :cond_1
    const-string v0, "8"

    .line 52
    :goto_0
    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3DexSupport;->frame:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Snapshot;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Snapshot;->spriteBanks:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    .line 53
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    array-length v5, v3

    const/4 v6, 0x0

    move v7, v6

    :goto_2
    if-ge v7, v5, :cond_2

    aget-byte v8, v3, v7

    sget-object v9, Ljava/util/Locale;->US:Ljava/util/Locale;

    and-int/lit16 v8, v8, 0xff

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v8

    const-string v10, "%02x"

    invoke-static {v9, v10, v8}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    .line 54
    :cond_2
    sget-object v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3DexSupport;->banks:Lorg/json/JSONObject;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    .line 55
    if-eqz v3, :cond_3

    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v4

    const/4 v5, 0x1

    if-ne v4, v5, :cond_3

    invoke-virtual {v3, v6}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "_adult.png"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 56
    :cond_3
    goto :goto_1

    .line 58
    :cond_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ".png"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static prepare(Ljava/lang/Object;Landroid/graphics/Canvas;)V
    .locals 7

    .line 22
    move-object v0, p0

    check-cast v0, Landroid/view/View;

    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle;->snapshot:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Snapshot;

    sput-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3DexSupport;->frame:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Snapshot;

    const/4 v1, 0x0

    sput-boolean v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3DexSupport;->arenaDrawn:Z

    const/4 v2, -0x1

    sput v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3DexSupport;->selectedSlot:I

    .line 23
    sget-object v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3DexSupport;->frame:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Snapshot;

    if-nez v3, :cond_0

    return-void

    .line 25
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "selectedEnemyIndex"

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 26
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    const-string v6, "liveBattle"

    invoke-virtual {v5, v6}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 27
    invoke-virtual {v5, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    const-string v6, "Enemies"

    invoke-static {v5, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3DexSupport;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 28
    invoke-virtual {v3, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result p0

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v3

    sub-int/2addr v3, v4

    invoke-static {p0, v3}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {v1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    .line 29
    invoke-interface {v5, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    const-string v3, "Slot"

    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3DexSupport;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    sput p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3DexSupport;->selectedSlot:I

    .line 30
    sget-object p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3DexSupport;->banks:Lorg/json/JSONObject;

    if-nez p0, :cond_3

    .line 31
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    const-string v3, "games/breath_of_fire_iii/battle_dex/party/banks.json"

    invoke-virtual {p0, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 32
    const/16 v4, 0x2000

    :try_start_2
    new-array v4, v4, [B

    :goto_0
    invoke-virtual {p0, v4}, Ljava/io/InputStream;->read([B)I

    move-result v5

    if-eq v5, v2, :cond_1

    invoke-virtual {v3, v4, v1, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    :cond_1
    new-instance v1, Lorg/json/JSONObject;

    const-string v2, "UTF-8"

    invoke-virtual {v3, v2}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    sput-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3DexSupport;->banks:Lorg/json/JSONObject;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 33
    :try_start_3
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz p0, :cond_3

    :try_start_4
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    goto :goto_3

    .line 31
    :catchall_0
    move-exception p1

    :try_start_5
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :try_start_6
    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception p1

    if-eqz p0, :cond_2

    :try_start_7
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p0

    :try_start_8
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_2
    throw p1

    .line 35
    :cond_3
    :goto_3
    sget-object p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3DexSupport;->frame:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Snapshot;

    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Snapshot;->area:I

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Guide;->arena(I)I

    move-result p0

    .line 36
    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3DexSupport;->frame:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Snapshot;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Snapshot;->area:I

    const/high16 v2, -0x40800000    # -1.0f

    if-ne p0, v1, :cond_4

    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3DexSupport;->frame:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Snapshot;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Snapshot;->x:F

    goto :goto_4

    :cond_4
    move v1, v2

    :goto_4
    sget-object v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3DexSupport;->frame:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Snapshot;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Snapshot;->area:I

    if-ne p0, v3, :cond_5

    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3DexSupport;->frame:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Snapshot;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Snapshot;->y:F

    :cond_5
    invoke-static {v0, p1, p0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->drawArena(Landroid/view/View;Landroid/graphics/Canvas;IFF)Z

    move-result p0

    sput-boolean p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3DexSupport;->arenaDrawn:Z
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0

    .line 37
    goto :goto_5

    :catch_0
    move-exception p0

    const-string p1, "Bof3DexSupport"

    const-string v0, "Battle metadata unavailable"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 38
    :goto_5
    return-void
.end method

.method public static weaknesses(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .locals 8

    .line 61
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3DexSupport;->frame:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Snapshot;

    if-eqz v0, :cond_5

    sget v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3DexSupport;->selectedSlot:I

    if-gez v0, :cond_0

    goto/16 :goto_3

    .line 62
    :cond_0
    const-string v6, "Holy"

    const-string v7, "Psionic"

    const-string v1, "Fire"

    const-string v2, "Ice"

    const-string v3, "Thunder"

    const-string v4, "Earth"

    const-string v5, "Wind"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v0

    .line 63
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 64
    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/4 v4, 0x1

    const/4 v5, 0x7

    if-ge v3, v5, :cond_2

    .line 65
    sget-object v5, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3DexSupport;->frame:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Snapshot;

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Snapshot;->enemies:[B

    sget v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3DexSupport;->selectedSlot:I

    mul-int/lit16 v6, v6, 0x118

    add-int/lit8 v6, v6, 0x3b

    add-int/2addr v6, v3

    aget-byte v5, v5, v6

    and-int/lit16 v5, v5, 0xff

    .line 66
    if-gt v5, v4, :cond_1

    aget-object v4, v0, v3

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 64
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 68
    :cond_2
    invoke-virtual {p0}, Landroid/graphics/Canvas;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Landroid/graphics/Canvas;->getHeight()I

    move-result v3

    int-to-float v3, v3

    const v5, 0x3f2b851f    # 0.67f

    mul-float/2addr v5, v0

    const v6, 0x3f7c28f6    # 0.985f

    mul-float/2addr v0, v6

    .line 69
    sget-object v6, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-static {v6, v4}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {p1, v4}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/4 v4, -0x1

    invoke-virtual {p1, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 70
    sget-object v4, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, v4}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    const v4, 0x3c9374bc    # 0.018f

    mul-float/2addr v4, v3

    invoke-virtual {p1, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 71
    const v6, 0x3f651eb8    # 0.895f

    mul-float/2addr v6, v3

    const-string v7, "WEAKNESSES"

    invoke-virtual {p0, v7, v5, v6, p1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 72
    sget-object v6, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-static {v6, v2}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 73
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_3

    const-string v1, "None"

    goto :goto_1

    :cond_3
    const-string v2, ", "

    invoke-static {v2, v1}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v1

    .line 74
    :goto_1
    invoke-virtual {p1, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 75
    :goto_2
    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v2

    sub-float v6, v0, v5

    cmpl-float v2, v2, v6

    if-lez v2, :cond_4

    const v2, 0x3c343958    # 0.011f

    mul-float/2addr v2, v3

    cmpl-float v2, v4, v2

    if-lez v2, :cond_4

    const v2, 0x3a83126f    # 0.001f

    mul-float/2addr v2, v3

    sub-float/2addr v4, v2

    invoke-virtual {p1, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    goto :goto_2

    .line 76
    :cond_4
    const v0, 0x3f6d4fdf    # 0.927f

    mul-float/2addr v3, v0

    invoke-virtual {p0, v1, v5, v3, p1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 77
    return-void

    .line 61
    :cond_5
    :goto_3
    return-void
.end method

.method public static zenny(I)I
    .locals 1

    .line 43
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3DexSupport;->frame:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Snapshot;

    if-eqz v0, :cond_1

    sget v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3DexSupport;->selectedSlot:I

    if-gez v0, :cond_0

    goto :goto_0

    :cond_0
    sget-object p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3DexSupport;->frame:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Snapshot;

    sget v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3DexSupport;->selectedSlot:I

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Snapshot;->zenny(I)I

    move-result p0

    :cond_1
    :goto_0
    return p0
.end method
