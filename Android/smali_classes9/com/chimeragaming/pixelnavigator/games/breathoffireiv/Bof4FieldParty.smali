.class public final Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldParty;
.super Ljava/lang/Object;
.source "Bof4FieldParty.java"


# static fields
.field private static loaded:Z

.field private static final names:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile palette:Ljava/lang/String;

.field private static final sprites:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 12
    const-string v0, ""

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldParty;->palette:Ljava/lang/String;

    .line 13
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldParty;->names:Ljava/util/Map;

    .line 14
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldParty;->sprites:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static hex([B)Ljava/lang/String;
    .locals 6

    .line 17
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-byte v3, p0, v2

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    and-int/lit16 v3, v3, 0xff

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v5, "%02x"

    invoke-static {v4, v5, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static declared-synchronized sprite(Landroid/content/Context;I)Landroid/graphics/Bitmap;
    .locals 7

    const-class v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldParty;

    monitor-enter v0

    .line 36
    :try_start_0
    sget-boolean v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldParty;->loaded:Z

    if-nez v1, :cond_3

    .line 37
    const/4 v1, 0x1

    sput-boolean v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldParty;->loaded:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 38
    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    const-string v2, "games/breath_of_fire_iv/actors/party-palettes.json"

    invoke-virtual {v1, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    .line 39
    :try_start_2
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v3, 0x800

    new-array v3, v3, [B

    .line 40
    :goto_0
    invoke-virtual {v1, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-lez v4, :cond_0

    const/4 v5, 0x0

    invoke-virtual {v2, v3, v5, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 41
    :cond_0
    new-instance v3, Lorg/json/JSONObject;

    const-string v4, "UTF-8"

    invoke-virtual {v2, v4}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v2

    .line 42
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    sget-object v5, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldParty;->names:Ljava/util/Map;

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5, v6, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    .line 43
    :cond_1
    if-eqz v1, :cond_3

    :try_start_3
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    goto :goto_3

    .line 38
    :catchall_0
    move-exception v2

    if-eqz v1, :cond_2

    :try_start_4
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v1

    :try_start_5
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_2
    throw v2
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    .line 43
    :catch_0
    move-exception v1

    .line 45
    :cond_3
    :goto_3
    :try_start_6
    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldParty;->names:Ljava/util/Map;

    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldParty;->palette:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    const/4 v2, 0x0

    if-nez v1, :cond_4

    monitor-exit v0

    return-object v2

    .line 46
    :cond_4
    :try_start_7
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "player_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "_"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    and-int/lit8 p1, p1, 0x7

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ".png"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 47
    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldParty;->sprites:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    if-nez v1, :cond_6

    :try_start_8
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "games/breath_of_fire_iv/actors/"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_1
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    :try_start_9
    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldParty;->sprites:Ljava/util/Map;

    invoke-static {p0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v3

    invoke-interface {v1, p1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    if-eqz p0, :cond_6

    :try_start_a
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_1
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    goto :goto_5

    :catchall_2
    move-exception v1

    if-eqz p0, :cond_5

    :try_start_b
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_3

    goto :goto_4

    :catchall_3
    move-exception p0

    :try_start_c
    invoke-virtual {v1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5
    :goto_4
    throw v1
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_1
    .catchall {:try_start_c .. :try_end_c} :catchall_4

    :catch_1
    move-exception p0

    :try_start_d
    sget-object p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldParty;->sprites:Ljava/util/Map;

    invoke-interface {p0, p1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 48
    :cond_6
    :goto_5
    sget-object p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldParty;->sprites:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/graphics/Bitmap;
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_4

    monitor-exit v0

    return-object p0

    .line 35
    :catchall_4
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static update(Ljava/lang/Object;)V
    .locals 11

    .line 20
    const/4 v0, 0x2

    :try_start_0
    new-array v0, v0, [J

    fill-array-data v0, :array_0

    const/4 v1, 0x1

    const/16 v2, 0xc

    filled-new-array {v2, v1}, [I

    move-result-object v2

    invoke-static {p0, v0, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattleSupport;->batch(Ljava/lang/Object;[J[I)Ljava/util/Map;

    move-result-object v0

    .line 21
    const-wide/32 v2, 0x83800

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    const-wide/32 v5, 0x1172af

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    .line 22
    if-eqz v4, :cond_8

    if-nez v0, :cond_0

    goto/16 :goto_3

    .line 23
    :cond_0
    const/4 v5, 0x0

    aget-byte v0, v0, v5

    and-int/lit16 v0, v0, 0xff

    invoke-static {v4, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldParty;->word([BI)J

    move-result-wide v6

    long-to-int v6, v6

    const/4 v7, 0x4

    div-int/2addr v6, v7
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 24
    const-string v8, ""

    if-ge v0, v6, :cond_7

    const/4 v6, 0x3

    if-lt v0, v6, :cond_1

    goto :goto_2

    .line 25
    :cond_1
    mul-int/2addr v0, v7

    :try_start_1
    invoke-static {v4, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldParty;->word([BI)J

    move-result-wide v9

    add-long/2addr v9, v2

    .line 26
    cmp-long v0, v9, v2

    if-ltz v0, :cond_6

    const-wide/32 v2, 0xf8000

    cmp-long v0, v9, v2

    if-lez v0, :cond_2

    goto :goto_1

    .line 27
    :cond_2
    new-array v0, v1, [J

    aput-wide v9, v0, v5

    const/16 v2, 0x10

    filled-new-array {v2}, [I

    move-result-object v2

    invoke-static {p0, v0, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattleSupport;->batch(Ljava/lang/Object;[J[I)Ljava/util/Map;

    move-result-object v0

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    .line 28
    if-nez v0, :cond_3

    return-void

    .line 29
    :cond_3
    invoke-static {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldParty;->word([BI)J

    move-result-wide v2

    add-long/2addr v2, v9

    const-wide/16 v6, 0x4

    add-long/2addr v2, v6

    .line 30
    cmp-long v0, v2, v9

    if-ltz v0, :cond_5

    const-wide/32 v6, 0x100000

    cmp-long v0, v2, v6

    if-lez v0, :cond_4

    goto :goto_0

    .line 31
    :cond_4
    new-array v0, v1, [J

    aput-wide v2, v0, v5

    const/16 v1, 0x20

    filled-new-array {v1}, [I

    move-result-object v1

    invoke-static {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattleSupport;->batch(Ljava/lang/Object;[J[I)Ljava/util/Map;

    move-result-object p0

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    .line 32
    if-eqz p0, :cond_9

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldParty;->hex([B)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldParty;->palette:Ljava/lang/String;

    goto :goto_4

    .line 30
    :cond_5
    :goto_0
    sput-object v8, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldParty;->palette:Ljava/lang/String;

    return-void

    .line 26
    :cond_6
    :goto_1
    sput-object v8, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldParty;->palette:Ljava/lang/String;

    return-void

    .line 24
    :cond_7
    :goto_2
    sput-object v8, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldParty;->palette:Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-void

    .line 22
    :cond_8
    :goto_3
    return-void

    .line 33
    :catch_0
    move-exception p0

    :cond_9
    :goto_4
    nop

    .line 34
    return-void

    :array_0
    .array-data 8
        0x83800
        0x1172af
    .end array-data
.end method

.method private static word([BI)J
    .locals 7

    .line 16
    aget-byte v0, p0, p1

    int-to-long v0, v0

    const-wide/16 v2, 0xff

    and-long/2addr v0, v2

    add-int/lit8 v4, p1, 0x1

    aget-byte v4, p0, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x8

    shl-long/2addr v4, v6

    or-long/2addr v0, v4

    add-int/lit8 v4, p1, 0x2

    aget-byte v4, p0, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x10

    shl-long/2addr v4, v6

    or-long/2addr v0, v4

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    int-to-long p0, p0

    and-long/2addr p0, v2

    const/16 v2, 0x18

    shl-long/2addr p0, v2

    or-long/2addr p0, v0

    return-wide p0
.end method
