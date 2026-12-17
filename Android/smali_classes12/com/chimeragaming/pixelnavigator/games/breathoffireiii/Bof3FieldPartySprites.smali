.class final Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldPartySprites;
.super Ljava/lang/Object;
.source "Bof3FieldPartySprites.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldPartySprites$Sprite;
    }
.end annotation


# static fields
.field private static catalog:Lorg/json/JSONObject;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static declared-synchronized find(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;[BI)Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldPartySprites$Sprite;
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/json/JSONException;
        }
    .end annotation

    const-class v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldPartySprites;

    monitor-enter v0

    .line 17
    const/4 v1, 0x0

    if-eqz p1, :cond_10

    if-eqz p2, :cond_10

    if-ltz p3, :cond_10

    add-int/lit8 v2, p3, 0x60

    :try_start_0
    array-length v3, p2

    if-le v2, v3, :cond_0

    goto/16 :goto_9

    .line 18
    :cond_0
    add-int/lit8 v2, p3, 0x4c

    invoke-static {p2, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState;->word([BI)I

    move-result v2

    int-to-long v2, v2

    const-wide v4, 0xffffffffL

    and-long/2addr v2, v4

    add-int/lit8 v6, p3, 0x54

    invoke-static {p2, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState;->word([BI)I

    move-result v6

    int-to-long v6, v6

    and-long/2addr v6, v4

    add-int/lit8 v8, p3, 0x5a

    invoke-static {p2, v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState;->half([BI)I

    move-result v8

    int-to-long v8, v8

    add-long/2addr v6, v8

    and-long/2addr v4, v6

    .line 19
    const-wide v6, 0x8003b800L

    cmp-long v6, v2, v6

    if-ltz v6, :cond_f

    const-wide v6, 0x800d3800L

    cmp-long v6, v2, v6

    if-gez v6, :cond_f

    cmp-long v6, v4, v2

    if-gez v6, :cond_1

    goto/16 :goto_8

    .line 20
    :cond_1
    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;->bankHeaders:Ljava/util/Map;

    const-wide/32 v6, 0x1fffff

    and-long/2addr v6, v2

    long-to-int v6, v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {p1, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    if-eqz p1, :cond_e

    array-length v6, p1

    const/16 v7, 0x40

    if-eq v6, v7, :cond_2

    goto/16 :goto_7

    .line 21
    :cond_2
    sget-object v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldPartySprites;->catalog:Lorg/json/JSONObject;

    const/4 v7, 0x0

    if-nez v6, :cond_5

    const-string v6, "games/breath_of_fire_iii/maps/rendering/sprites/field-party/catalog.json"

    invoke-static {p0, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3MapPack;->open(Landroid/content/Context;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    :try_start_1
    new-instance v6, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v6}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    const/16 v8, 0x2000

    :try_start_2
    new-array v8, v8, [B

    :goto_0
    invoke-virtual {p0, v8}, Ljava/io/InputStream;->read([B)I

    move-result v9

    const/4 v10, -0x1

    if-eq v9, v10, :cond_3

    invoke-virtual {v6, v8, v7, v9}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    :cond_3
    new-instance v8, Lorg/json/JSONObject;

    new-instance v9, Ljava/lang/String;

    invoke-virtual {v6}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v10

    const-string v11, "UTF-8"

    invoke-direct {v9, v10, v11}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v8, v9}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    sput-object v8, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldPartySprites;->catalog:Lorg/json/JSONObject;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    invoke-virtual {v6}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz p0, :cond_5

    :try_start_4
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    goto :goto_3

    :catchall_0
    move-exception p1

    :try_start_5
    invoke-virtual {v6}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p2

    :try_start_6
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception p1

    if-eqz p0, :cond_4

    :try_start_7
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p0

    :try_start_8
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4
    :goto_2
    throw p1

    .line 22
    :cond_5
    :goto_3
    sget-object p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldPartySprites;->catalog:Lorg/json/JSONObject;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldPartySprites;->key([B)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-eqz p0, :cond_d

    sub-long/2addr v4, v2

    const-string p1, "bytes"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p1

    int-to-long v2, p1

    cmp-long p1, v4, v2

    if-ltz p1, :cond_6

    goto :goto_6

    .line 23
    :cond_6
    const-string p1, "frames"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-static {v4, v5}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    .line 24
    const/4 v2, 0x1

    if-nez p1, :cond_a

    const-string p1, "fallbackFrames"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    move v3, v7

    :goto_4
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v3, v6, :cond_8

    invoke-virtual {p1, v3}, Lorg/json/JSONArray;->getInt(I)I

    move-result v6
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    int-to-long v8, v6

    cmp-long v6, v8, v4

    if-nez v6, :cond_7

    move v7, v2

    goto :goto_5

    :cond_7
    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    :cond_8
    :goto_5
    if-nez v7, :cond_9

    monitor-exit v0

    return-object v1

    :cond_9
    :try_start_9
    const-string p1, "standing"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    add-int/lit8 p3, p3, 0x8

    aget-byte p1, p2, p3

    and-int/lit8 p1, p1, 0x7

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    new-instance p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldPartySprites$Sprite;

    const-string p2, "flip"

    invoke-virtual {p0, p2}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result p2

    invoke-direct {p1, p0, p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldPartySprites$Sprite;-><init>(Lorg/json/JSONObject;Z)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    monitor-exit v0

    return-object p1

    .line 25
    :cond_a
    :try_start_a
    const-string p0, "empty"

    invoke-virtual {p1, p0, v7}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    if-eqz p0, :cond_b

    monitor-exit v0

    return-object v1

    :cond_b
    :try_start_b
    new-instance p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldPartySprites$Sprite;

    add-int/lit8 p3, p3, 0x2a

    aget-byte p2, p2, p3

    if-eqz p2, :cond_c

    move v7, v2

    :cond_c
    invoke-direct {p0, p1, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldPartySprites$Sprite;-><init>(Lorg/json/JSONObject;Z)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    monitor-exit v0

    return-object p0

    .line 22
    :cond_d
    :goto_6
    monitor-exit v0

    return-object v1

    .line 20
    :cond_e
    :goto_7
    monitor-exit v0

    return-object v1

    .line 19
    :cond_f
    :goto_8
    monitor-exit v0

    return-object v1

    .line 16
    :catchall_4
    move-exception p0

    monitor-exit v0

    throw p0

    .line 17
    :cond_10
    :goto_9
    monitor-exit v0

    return-object v1
.end method

.method private static key([B)Ljava/lang/String;
    .locals 6

    .line 15
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x80

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-byte v3, p0, v2

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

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
