.class public final Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;
.super Ljava/lang/Object;
.source "CrystalRamActions.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions$Memory;
    }
.end annotation


# instance fields
.field private final header:[B

.field private final itemAttributes:Lorg/json/JSONArray;

.field private final layout:Lorg/json/JSONObject;

.field private final memory:Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions$Memory;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    const-string v0, "com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v2

    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    .line 22
    sget-object v2, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v2, v3}, [Ljava/lang/Class;

    move-result-object v2

    const-string v3, "read"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    sget-object v2, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const-class v3, [B

    filled-new-array {v2, v3}, [Ljava/lang/Class;

    move-result-object v2

    const-string v3, "write"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v8

    const-string v2, "close"

    new-array v1, v1, [Ljava/lang/Class;

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v9

    .line 23
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions$1;

    move-object v4, v0

    move-object v5, p0

    invoke-direct/range {v4 .. v9}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions$1;-><init>(Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;Ljava/lang/reflect/Method;Ljava/lang/Object;Ljava/lang/reflect/Method;Ljava/lang/reflect/Method;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->memory:Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions$Memory;

    .line 24
    const-string v0, "maps/header.bin"

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->asset(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->header:[B

    new-instance v0, Lorg/json/JSONObject;

    new-instance v1, Ljava/lang/String;

    const-string v2, "menus/native.json"

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->asset(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object p1

    const-string v2, "UTF-8"

    invoke-direct {v1, p1, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "nativeActions"

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->layout:Lorg/json/JSONObject;

    const-string p1, "itemAttributes"

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->itemAttributes:Lorg/json/JSONArray;

    .line 25
    return-void
.end method

.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions$Memory;[BLorg/json/JSONObject;)V
    .locals 1

    .line 26
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;-><init>(Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions$Memory;[BLorg/json/JSONObject;Lorg/json/JSONArray;)V

    return-void
.end method

.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions$Memory;[BLorg/json/JSONObject;Lorg/json/JSONArray;)V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->memory:Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions$Memory;

    invoke-virtual {p2}, [B->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->header:[B

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->layout:Lorg/json/JSONObject;

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->itemAttributes:Lorg/json/JSONArray;

    return-void
.end method

.method private static add([BI)V
    .locals 9

    .line 43
    const/16 v0, 0x892

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->u([BI)I

    move-result v1

    const/16 v2, 0x14

    if-gt v1, v2, :cond_4

    mul-int/lit8 v3, v1, 0x2

    add-int/lit16 v4, v3, 0x893

    invoke-static {p0, v4}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->u([BI)I

    move-result v5

    const/16 v6, 0xff

    if-ne v5, v6, :cond_4

    const/4 v5, 0x0

    :goto_0
    const/4 v6, 0x1

    if-ge v5, v1, :cond_2

    mul-int/lit8 v7, v5, 0x2

    add-int/lit16 v7, v7, 0x893

    invoke-static {p0, v7}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->u([BI)I

    move-result v8

    if-ne v8, p1, :cond_1

    add-int/2addr v7, v6

    invoke-static {p0, v7}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->u([BI)I

    move-result p1

    const/16 v0, 0x63

    if-ge p1, v0, :cond_0

    aget-byte p1, p0, v7

    add-int/2addr p1, v6

    int-to-byte p1, p1

    aput-byte p1, p0, v7

    return-void

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "That item stack is full."

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_2
    if-eq v1, v2, :cond_3

    int-to-byte p1, p1

    aput-byte p1, p0, v4

    add-int/lit16 p1, v3, 0x894

    aput-byte v6, p0, p1

    add-int/lit16 v3, v3, 0x895

    const/4 p1, -0x1

    aput-byte p1, p0, v3

    aget-byte p1, p0, v0

    add-int/2addr p1, v6

    int-to-byte p1, p1

    aput-byte p1, p0, v0

    return-void

    :cond_3
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "The bag is full."

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_4
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Bag changed."

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static asset(Landroid/content/Context;Ljava/lang/String;)[B
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 28
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "games/pokemon_crystal_awakening/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    :try_start_0
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v0, 0x1000

    new-array v0, v0, [B

    :goto_0
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    :cond_1
    return-object p1

    :catchall_0
    move-exception p1

    if-eqz p0, :cond_2

    :try_start_1
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_1
    throw p1
.end method

.method private static big([BI)I
    .locals 1

    .line 38
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->u([BI)I

    move-result v0

    mul-int/lit16 v0, v0, 0x100

    add-int/lit8 p1, p1, 0x1

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->u([BI)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method private static big([BII)V
    .locals 1

    .line 39
    shr-int/lit8 v0, p2, 0x8

    int-to-byte v0, v0

    aput-byte v0, p0, p1

    add-int/lit8 p1, p1, 0x1

    int-to-byte p2, p2

    aput-byte p2, p0, p1

    return-void
.end method

.method private guard([B)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 31
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->header:[B

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->header:[B

    array-length v1, v1

    const-wide/16 v2, 0x100

    invoke-direct {p0, v2, v3, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->read(JI)[B

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 32
    const/16 v0, 0x22d

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->u([BI)I

    move-result v0

    if-nez v0, :cond_3

    .line 33
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->layout:Lorg/json/JSONObject;

    const-string v1, "mapStatus"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    const v1, 0xd000

    sub-int/2addr v0, v1

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->u([BI)I

    move-result v0

    const/4 v2, 0x2

    if-ne v0, v2, :cond_2

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->layout:Lorg/json/JSONObject;

    const-string v2, "scriptMode"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    sub-int/2addr v0, v1

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->u([BI)I

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->layout:Lorg/json/JSONObject;

    const-string v2, "scriptRunning"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    sub-int/2addr v0, v1

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->u([BI)I

    move-result v0

    if-nez v0, :cond_2

    const/16 v0, 0xed

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->u([BI)I

    move-result p1

    const/4 v0, 0x1

    and-int/2addr p1, v0

    if-eqz p1, :cond_2

    .line 34
    const-wide/32 v1, 0xc2dc

    invoke-direct {p0, v1, v2, v0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->read(JI)[B

    move-result-object p1

    const/4 v1, 0x0

    aget-byte p1, p1, v1

    if-nez p1, :cond_1

    .line 35
    const-wide/32 v2, 0xcfbe

    invoke-direct {p0, v2, v3, v0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->read(JI)[B

    move-result-object p1

    aget-byte p1, p1, v1

    and-int/lit8 p1, p1, 0x19

    if-nez p1, :cond_0

    const-wide/32 v2, 0xc2cd

    invoke-direct {p0, v2, v3, v0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->read(JI)[B

    move-result-object p1

    aget-byte p1, p1, v1

    if-nez p1, :cond_0

    const-wide/32 v2, 0xc2c7

    invoke-direct {p0, v2, v3, v0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->read(JI)[B

    move-result-object p1

    aget-byte p1, p1, v1

    if-nez p1, :cond_0

    const-wide/32 v0, 0xc4a0

    const/16 p1, 0x168

    invoke-direct {p0, v0, v1, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->read(JI)[B

    move-result-object p1

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->kind([B)I

    move-result p1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    .line 36
    return-void

    .line 35
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Close the game menu."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 34
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Not during a link."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 33
    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Wait for the field."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 32
    :cond_3
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Not during a battle."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 31
    :cond_4
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Cartridge changed"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static item([BI)I
    .locals 4

    .line 41
    const/16 v0, 0x892

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->u([BI)I

    move-result v0

    const/16 v1, 0x14

    if-gt v0, v1, :cond_2

    mul-int/lit8 v1, v0, 0x2

    add-int/lit16 v1, v1, 0x893

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->u([BI)I

    move-result v1

    const/16 v2, 0xff

    if-ne v1, v2, :cond_2

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    mul-int/lit8 v2, v1, 0x2

    add-int/lit16 v2, v2, 0x893

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->u([BI)I

    move-result v3

    if-ne v3, p1, :cond_0

    return v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Item is no longer here."

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Bag changed."

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static mail(I)Z
    .locals 1

    .line 93
    const/16 v0, 0x9e

    if-eq p0, v0, :cond_1

    const/16 v0, 0xb5

    if-lt p0, v0, :cond_0

    const/16 v0, 0xbd

    if-gt p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method private static mon([BLcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)I
    .locals 4

    .line 40
    iget v0, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->slot:I

    const/16 v1, 0xcd9

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->u([BI)I

    move-result v1

    const/4 v2, 0x6

    const-string v3, "Party changed."

    if-gt v1, v2, :cond_1

    if-ltz v0, :cond_1

    if-ge v0, v1, :cond_1

    mul-int/lit8 v0, v0, 0x30

    add-int/lit16 v0, v0, 0xce1

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->u([BI)I

    move-result v1

    iget v2, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    if-ne v1, v2, :cond_0

    add-int/lit8 v1, v0, 0x6

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->big([BI)I

    move-result v1

    iget v2, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->trainerId:I

    if-ne v1, v2, :cond_0

    add-int/lit8 v1, v0, 0x15

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->big([BI)I

    move-result v1

    iget v2, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->dvs:I

    if-ne v1, v2, :cond_0

    add-int/lit8 v1, v0, 0x1f

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->u([BI)I

    move-result p0

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->level:I

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private read(JI)[B
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 29
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->memory:Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions$Memory;

    invoke-interface {v0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions$Memory;->read(JI)[B

    move-result-object p1

    if-eqz p1, :cond_0

    array-length p2, p1

    if-ne p2, p3, :cond_0

    return-object p1

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Waiting for game RAM"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static remove([BI)V
    .locals 5

    .line 42
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->item([BI)I

    move-result p1

    add-int/lit8 v0, p1, 0x1

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->u([BI)I

    move-result v1

    const/4 v2, 0x1

    if-lt v1, v2, :cond_1

    if-le v1, v2, :cond_0

    aget-byte p1, p0, v0

    sub-int/2addr p1, v2

    int-to-byte p1, p1

    aput-byte p1, p0, v0

    return-void

    :cond_0
    const/16 v0, 0x892

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->u([BI)I

    move-result v1

    mul-int/lit8 v1, v1, 0x2

    add-int/lit16 v1, v1, 0x893

    add-int/lit8 v3, p1, 0x2

    sub-int v4, v1, p1

    sub-int/2addr v4, v2

    invoke-static {p0, v3, p0, p1, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 p1, v1, -0x1

    const/4 v3, 0x0

    aput-byte v3, p0, p1

    aput-byte v3, p0, v1

    aget-byte p1, p0, v0

    sub-int/2addr p1, v2

    int-to-byte p1, p1

    aput-byte p1, p0, v0

    return-void

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Bag changed."

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static swap([BII)V
    .locals 2

    .line 91
    aget-byte v0, p0, p1

    aget-byte v1, p0, p2

    aput-byte v1, p0, p1

    aput-byte v0, p0, p2

    return-void
.end method

.method private static swapRange([BIII)V
    .locals 3

    .line 92
    const/4 v0, 0x0

    :goto_0
    if-ge v0, p3, :cond_0

    add-int v1, p1, v0

    add-int v2, p2, v0

    invoke-static {p0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->swap([BII)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private static u([BI)I
    .locals 0

    .line 37
    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    return p0
.end method


# virtual methods
.method public declared-synchronized apply(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)Ljava/lang/String;
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    monitor-enter p0

    .line 45
    const/16 v6, 0x1000

    const-wide/32 v7, 0xd000

    :try_start_0
    invoke-direct {v1, v7, v8, v6}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->read(JI)[B

    move-result-object v9

    invoke-direct {v1, v9}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->guard([B)V

    invoke-virtual {v9}, [B->clone()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, [B

    if-nez v2, :cond_0

    const/4 v12, -0x1

    goto :goto_0

    :cond_0
    invoke-static {v9, v2}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->mon([BLcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)I

    move-result v12

    .line 46
    :goto_0
    if-ltz v12, :cond_2

    iget v13, v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->slot:I

    add-int/lit16 v13, v13, 0xcda

    invoke-static {v9, v13}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->u([BI)I

    move-result v13

    const/16 v14, 0xfd

    if-ne v13, v14, :cond_2

    const-string v13, "switch"

    invoke-virtual {v0, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_1

    goto :goto_1

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "It has no effect on an EGG."

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 47
    :cond_2
    :goto_1
    const-string v13, "move"

    invoke-virtual {v0, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    const/16 v14, 0xcd9

    const/4 v15, 0x3

    const v16, 0xd000

    const/4 v6, 0x1

    if-eqz v13, :cond_5

    .line 48
    if-ltz v4, :cond_4

    if-gt v4, v15, :cond_4

    if-ltz v5, :cond_4

    if-gt v5, v15, :cond_4

    add-int/lit8 v3, v12, 0x2

    add-int v13, v3, v4

    invoke-static {v9, v13}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->u([BI)I

    move-result v15

    if-eqz v15, :cond_4

    add-int v15, v3, v5

    invoke-static {v9, v15}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->u([BI)I

    move-result v17

    if-eqz v17, :cond_4

    .line 49
    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    invoke-static {v9, v3}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->u([BI)I

    move-result v3

    add-int/lit8 v7, v12, 0x3

    invoke-static {v9, v7}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->u([BI)I

    move-result v7

    add-int/lit8 v8, v12, 0x4

    invoke-static {v9, v8}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->u([BI)I

    move-result v8

    add-int/lit8 v11, v12, 0x5

    invoke-static {v9, v11}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->u([BI)I

    move-result v11

    filled-new-array {v3, v7, v8, v11}, [I

    move-result-object v3

    invoke-static {v2, v3}, Ljava/util/Arrays;->equals([I[I)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 50
    invoke-static {v10, v13, v15}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->swap([BII)V

    add-int/lit8 v12, v12, 0x17

    add-int v2, v12, v4

    add-int/2addr v12, v5

    invoke-static {v10, v2, v12}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->swap([BII)V

    goto/16 :goto_13

    .line 49
    :cond_3
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Moves changed."

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 48
    :cond_4
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Choose two moves."

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 51
    :cond_5
    const-string v7, "switch"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    const/16 v8, 0xb

    if-eqz v7, :cond_8

    .line 52
    invoke-static {v9, v14}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->u([BI)I

    move-result v7

    if-ltz v5, :cond_7

    if-ge v5, v7, :cond_7

    mul-int/lit8 v7, v5, 0x30

    add-int/lit16 v7, v7, 0xce1

    .line 53
    invoke-static {v9, v7}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->u([BI)I

    move-result v11

    if-ne v11, v3, :cond_6

    add-int/lit8 v3, v7, 0x6

    invoke-static {v9, v3}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->big([BI)I

    move-result v3

    if-ne v3, v4, :cond_6

    .line 54
    const/16 v3, 0x30

    invoke-static {v10, v12, v7, v3}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->swapRange([BIII)V

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->slot:I

    add-int/lit16 v3, v3, 0xcda

    add-int/lit16 v4, v5, 0xcda

    invoke-static {v10, v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->swap([BII)V

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->slot:I

    mul-int/2addr v3, v8

    add-int/lit16 v3, v3, 0xe01

    mul-int/lit8 v4, v5, 0xb

    add-int/lit16 v5, v4, 0xe01

    invoke-static {v10, v3, v5, v8}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->swapRange([BIII)V

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->slot:I

    mul-int/2addr v2, v8

    add-int/lit16 v2, v2, 0xe43

    add-int/lit16 v4, v4, 0xe43

    invoke-static {v10, v2, v4, v8}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->swapRange([BIII)V

    .line 55
    goto/16 :goto_13

    .line 53
    :cond_6
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Party changed."

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 52
    :cond_7
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Party changed."

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 55
    :cond_8
    const-string v2, "give"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c

    if-ltz v12, :cond_b

    if-lt v3, v6, :cond_b

    const/16 v2, 0xbf

    if-ge v3, v2, :cond_b

    invoke-static/range {p3 .. p3}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->mail(I)Z

    move-result v2

    if-nez v2, :cond_b

    invoke-static {v10, v3}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->remove([BI)V

    add-int/2addr v12, v6

    invoke-static {v9, v12}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->u([BI)I

    move-result v2

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->mail(I)Z

    move-result v4

    if-nez v4, :cond_a

    if-eqz v2, :cond_9

    invoke-static {v10, v2}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->add([BI)V

    :cond_9
    int-to-byte v2, v3

    aput-byte v2, v10, v12

    .line 56
    goto/16 :goto_13

    .line 55
    :cond_a
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Use the game for MAIL."

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    :goto_2
    throw v0

    :cond_b
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Cannot give that item."

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    goto :goto_2

    .line 56
    :cond_c
    const-string v2, "take"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_f

    add-int/2addr v12, v6

    invoke-static {v9, v12}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->u([BI)I

    move-result v2

    if-eqz v2, :cond_e

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->mail(I)Z

    move-result v3

    if-nez v3, :cond_d

    invoke-static {v10, v2}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->add([BI)V

    const/4 v2, 0x0

    aput-byte v2, v10, v12

    .line 57
    goto/16 :goto_13

    .line 56
    :cond_d
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Use the game for MAIL."

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    :goto_3
    throw v0

    :cond_e
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "No held item."

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    goto :goto_3

    .line 57
    :cond_f
    const-string v2, "toss"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/16 v7, 0xff

    const/16 v11, 0xc

    const/16 v13, 0x14

    if-eqz v2, :cond_1e

    .line 58
    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->itemAttributes:Lorg/json/JSONArray;

    if-nez v2, :cond_10

    const/4 v2, 0x0

    goto :goto_4

    :cond_10
    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->itemAttributes:Lorg/json/JSONArray;

    add-int/lit8 v8, v3, -0x1

    invoke-virtual {v2, v8}, Lorg/json/JSONArray;->optJSONArray(I)Lorg/json/JSONArray;

    move-result-object v2

    .line 59
    :goto_4
    if-eqz v2, :cond_1d

    const/4 v8, 0x0

    invoke-virtual {v2, v8}, Lorg/json/JSONArray;->optInt(I)I

    move-result v12

    and-int/lit16 v8, v12, 0x80

    if-nez v8, :cond_1d

    .line 60
    invoke-virtual {v2, v6}, Lorg/json/JSONArray;->optInt(I)I

    move-result v2

    if-ne v2, v6, :cond_11

    const/16 v8, 0x892

    goto :goto_5

    :cond_11
    if-ne v2, v15, :cond_12

    const/16 v8, 0x8d7

    goto :goto_5

    :cond_12
    const/4 v8, -0x1

    :goto_5
    if-ne v2, v6, :cond_13

    move v11, v13

    .line 61
    :cond_13
    if-ltz v8, :cond_1c

    .line 62
    invoke-static {v9, v8}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->u([BI)I

    move-result v2

    .line 63
    if-gt v2, v11, :cond_1b

    add-int/lit8 v11, v8, 0x1

    mul-int/lit8 v12, v2, 0x2

    add-int/2addr v12, v11

    invoke-static {v9, v12}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->u([BI)I

    move-result v13

    if-ne v13, v7, :cond_1b

    .line 64
    const/4 v7, -0x1

    const/4 v13, 0x0

    :goto_6
    if-ge v13, v2, :cond_15

    mul-int/lit8 v15, v13, 0x2

    add-int/2addr v15, v11

    invoke-static {v9, v15}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->u([BI)I

    move-result v14

    if-ne v14, v3, :cond_14

    move v7, v15

    :cond_14
    add-int/lit8 v13, v13, 0x1

    const/16 v14, 0xcd9

    goto :goto_6

    .line 65
    :cond_15
    if-ltz v7, :cond_1a

    .line 66
    if-nez v4, :cond_16

    move v4, v6

    :cond_16
    add-int/lit8 v2, v7, 0x1

    invoke-static {v9, v2}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->u([BI)I

    move-result v3

    .line 67
    if-lt v3, v6, :cond_19

    const/16 v11, 0x63

    if-gt v3, v11, :cond_19

    if-lt v4, v6, :cond_19

    if-gt v4, v3, :cond_19

    if-eqz v5, :cond_17

    if-ne v5, v3, :cond_19

    .line 68
    :cond_17
    if-ge v4, v3, :cond_18

    sub-int/2addr v3, v4

    int-to-byte v3, v3

    aput-byte v3, v10, v2

    goto :goto_7

    .line 69
    :cond_18
    add-int/lit8 v2, v7, 0x2

    sub-int v3, v12, v7

    sub-int/2addr v3, v6

    invoke-static {v10, v2, v10, v7, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v2, v12, -0x1

    const/4 v3, 0x0

    aput-byte v3, v10, v2

    aput-byte v3, v10, v12

    aget-byte v2, v10, v8

    sub-int/2addr v2, v6

    int-to-byte v2, v2

    aput-byte v2, v10, v8

    .line 70
    :goto_7
    goto/16 :goto_13

    .line 67
    :cond_19
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Bag changed."

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 65
    :cond_1a
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Item is no longer here."

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 63
    :cond_1b
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Bag changed."

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 61
    :cond_1c
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Cannot toss that item."

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 59
    :cond_1d
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Cannot toss that item."

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 70
    :cond_1e
    const-string v2, "use"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4a

    .line 71
    invoke-static {v9, v3}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->item([BI)I

    .line 72
    const/16 v4, 0x2a

    if-eq v3, v13, :cond_36

    if-eq v3, v4, :cond_36

    const/16 v5, 0x2b

    if-ne v3, v5, :cond_1f

    goto/16 :goto_10

    .line 73
    :cond_1f
    if-ltz v12, :cond_35

    add-int/lit8 v4, v12, 0x22

    invoke-static {v9, v4}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->big([BI)I

    move-result v5

    add-int/lit8 v14, v12, 0x24

    invoke-static {v9, v14}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->big([BI)I

    move-result v14

    const/16 v15, 0x20

    add-int/2addr v12, v15

    invoke-static {v9, v12}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->u([BI)I

    move-result v2

    if-lt v14, v6, :cond_34

    if-gt v5, v14, :cond_34

    .line 74
    const/16 v7, 0x27

    const/16 v15, 0x28

    if-eq v3, v7, :cond_2f

    if-ne v3, v15, :cond_20

    goto/16 :goto_a

    .line 75
    :cond_20
    if-eqz v5, :cond_2e

    .line 76
    const/16 v7, 0xe

    if-lt v3, v7, :cond_25

    const/16 v7, 0x12

    if-gt v3, v7, :cond_25

    const/16 v7, 0x12

    if-ne v3, v7, :cond_21

    goto :goto_8

    :cond_21
    const/16 v7, 0x11

    if-ne v3, v7, :cond_22

    const/16 v13, 0x32

    goto :goto_8

    :cond_22
    const/16 v7, 0x10

    if-ne v3, v7, :cond_23

    const/16 v13, 0xc8

    goto :goto_8

    :cond_23
    move v13, v14

    :goto_8
    add-int/2addr v13, v5

    invoke-static {v14, v13}, Ljava/lang/Math;->min(II)I

    move-result v7

    const/16 v8, 0xe

    if-ne v3, v8, :cond_24

    const/4 v8, 0x0

    goto :goto_d

    :cond_24
    move v8, v2

    goto :goto_d

    .line 77
    :cond_25
    const/16 v7, 0x9

    if-lt v3, v7, :cond_26

    const/16 v7, 0xd

    if-le v3, v7, :cond_27

    :cond_26
    const/16 v7, 0x26

    if-ne v3, v7, :cond_2d

    :cond_27
    const/16 v7, 0x9

    if-ne v3, v7, :cond_28

    const/16 v7, 0x88

    goto :goto_9

    :cond_28
    const/16 v7, 0xa

    if-ne v3, v7, :cond_29

    const/16 v7, 0x10

    goto :goto_9

    :cond_29
    if-ne v3, v8, :cond_2a

    const/16 v7, 0x20

    goto :goto_9

    :cond_2a
    if-ne v3, v11, :cond_2b

    const/4 v7, 0x7

    goto :goto_9

    :cond_2b
    const/16 v7, 0xd

    if-ne v3, v7, :cond_2c

    const/16 v7, 0x40

    goto :goto_9

    :cond_2c
    const/16 v7, 0xff

    :goto_9
    not-int v7, v7

    and-int/2addr v7, v2

    move v8, v7

    move v7, v5

    goto :goto_d

    .line 78
    :cond_2d
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "This item is not supported yet."

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 75
    :cond_2e
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "It has no effect."

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 74
    :cond_2f
    :goto_a
    if-nez v5, :cond_33

    if-ne v3, v15, :cond_30

    :goto_b
    goto :goto_c

    :cond_30
    div-int/lit8 v14, v14, 0x2

    invoke-static {v6, v14}, Ljava/lang/Math;->max(II)I

    move-result v14

    goto :goto_b

    :goto_c
    move v7, v14

    const/4 v8, 0x0

    .line 79
    :goto_d
    if-ne v7, v5, :cond_32

    if-eq v8, v2, :cond_31

    goto :goto_e

    :cond_31
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "It has no effect."

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_32
    :goto_e
    invoke-static {v10, v4, v7}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->big([BII)V

    int-to-byte v2, v8

    aput-byte v2, v10, v12

    goto :goto_12

    .line 74
    :cond_33
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "It has no effect."

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 73
    :cond_34
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Party changed."

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    :goto_f
    throw v0

    :cond_35
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Choose a POK\u00e9MON."

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    goto :goto_f

    .line 72
    :cond_36
    :goto_10
    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->layout:Lorg/json/JSONObject;

    const-string v5, "repelEffect"

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v2

    sub-int v2, v2, v16

    invoke-static {v9, v2}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->u([BI)I

    move-result v5

    if-nez v5, :cond_49

    if-ne v3, v13, :cond_37

    const/16 v4, 0x64

    goto :goto_11

    :cond_37
    if-ne v3, v4, :cond_38

    const/16 v4, 0xc8

    goto :goto_11

    :cond_38
    const/16 v4, 0xfa

    :goto_11
    int-to-byte v4, v4

    aput-byte v4, v10, v2

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->layout:Lorg/json/JSONObject;

    const-string v4, "repelType"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v2

    sub-int v2, v2, v16

    int-to-byte v4, v3

    aput-byte v4, v10, v2

    .line 73
    nop

    .line 80
    :goto_12
    invoke-static {v10, v3}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->remove([BI)V

    .line 82
    :goto_13
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    const/4 v3, 0x0

    :goto_14
    array-length v4, v10

    if-ge v3, v4, :cond_3b

    aget-byte v4, v9, v3

    aget-byte v5, v10, v3

    if-eq v4, v5, :cond_3a

    move v4, v3

    :goto_15
    add-int/lit8 v5, v4, 0x1

    array-length v7, v10

    if-ge v5, v7, :cond_39

    aget-byte v7, v9, v5

    aget-byte v8, v10, v5

    if-eq v7, v8, :cond_39

    move v4, v5

    goto :goto_15

    :cond_39
    filled-new-array {v3, v5}, [I

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v3, v4

    :cond_3a
    add-int/2addr v3, v6

    goto :goto_14

    .line 83
    :cond_3b
    const/16 v3, 0x1000

    const-wide/32 v4, 0xd000

    invoke-direct {v1, v4, v5, v3}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->read(JI)[B

    move-result-object v3

    invoke-direct {v1, v3}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->guard([B)V

    .line 85
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_16
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3d

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [I

    const/4 v7, 0x0

    aget v8, v5, v7

    aget v11, v5, v6

    invoke-static {v9, v8, v11}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v8

    aget v11, v5, v7

    aget v5, v5, v6

    invoke-static {v3, v11, v5}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v5

    invoke-static {v8, v5}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v5

    if-eqz v5, :cond_3c

    goto :goto_16

    :cond_3c
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Game state changed."

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 86
    :cond_3d
    const/16 v4, 0x8f1

    const/16 v5, 0x859

    invoke-static {v9, v5, v4}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v4

    const/16 v7, 0x8f1

    invoke-static {v3, v5, v7}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v5

    invoke-static {v4, v5}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v4

    if-eqz v4, :cond_48

    const/16 v4, 0xe85

    const/16 v5, 0xcd9

    invoke-static {v9, v5, v4}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v4

    const/16 v7, 0xe85

    invoke-static {v3, v5, v7}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v5

    invoke-static {v4, v5}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v4

    if-eqz v4, :cond_48

    const/16 v4, 0xcb7

    const/16 v5, 0xcbd

    invoke-static {v9, v4, v5}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v4

    const/16 v5, 0xcb7

    const/16 v7, 0xcbd

    invoke-static {v3, v5, v7}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v3

    invoke-static {v4, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v3, :cond_48

    .line 87
    :try_start_1
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v4, 0x0

    :goto_17
    :try_start_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3e

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [I

    iget-object v7, v1, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->memory:Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions$Memory;

    const/4 v8, 0x0

    aget v11, v5, v8

    add-int v11, v11, v16

    int-to-long v11, v11

    aget v13, v5, v8

    aget v5, v5, v6

    invoke-static {v10, v13, v5}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v5

    invoke-interface {v7, v11, v12, v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions$Memory;->write(J[B)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_17

    :cond_3e
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_18
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_40

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [I

    const/4 v7, 0x0

    aget v8, v5, v7

    aget v11, v5, v6

    invoke-static {v10, v8, v11}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v8

    aget v11, v5, v7

    add-int v11, v11, v16

    int-to-long v11, v11

    aget v13, v5, v6

    aget v5, v5, v7

    sub-int/2addr v13, v5

    invoke-direct {v1, v11, v12, v13}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->read(JI)[B

    move-result-object v5

    invoke-static {v8, v5}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v5

    if-eqz v5, :cond_3f

    goto :goto_18

    :cond_3f
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v3, "RAM update changed."

    invoke-direct {v0, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 88
    :cond_40
    nop

    .line 89
    :try_start_3
    const-string v2, "use"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_41

    const-string v0, "Used the item."

    goto :goto_19

    :cond_41
    const-string v2, "move"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_42

    const-string v0, "Moves switched."

    goto :goto_19

    :cond_42
    const-string v2, "switch"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_43

    const-string v0, "Party switched."

    goto :goto_19

    :cond_43
    const-string v2, "give"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_44

    const-string v0, "Item was given."

    goto :goto_19

    :cond_44
    const-string v2, "toss"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_45

    const-string v0, "Tossed the items."

    goto :goto_19

    :cond_45
    const-string v0, "Item was taken."
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :goto_19
    monitor-exit p0

    return-object v0

    .line 88
    :catch_0
    move-exception v0

    goto :goto_1a

    :catch_1
    move-exception v0

    const/4 v4, 0x0

    :goto_1a
    sub-int/2addr v4, v6

    :goto_1b
    if-ltz v4, :cond_47

    :try_start_4
    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [I

    const/4 v5, 0x0

    aget v7, v3, v5

    aget v8, v3, v6

    invoke-static {v10, v7, v8}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v7

    aget v8, v3, v5

    add-int v8, v8, v16

    int-to-long v11, v8

    aget v8, v3, v6

    aget v13, v3, v5

    sub-int/2addr v8, v13

    invoke-direct {v1, v11, v12, v8}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->read(JI)[B

    move-result-object v5

    invoke-static {v7, v5}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v5

    if-eqz v5, :cond_46

    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->memory:Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions$Memory;

    const/4 v7, 0x0

    aget v8, v3, v7

    add-int v8, v8, v16

    int-to-long v11, v8

    aget v8, v3, v7

    aget v3, v3, v6

    invoke-static {v9, v8, v3}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v3

    invoke-interface {v5, v11, v12, v3}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions$Memory;->write(J[B)V

    goto :goto_1c

    :cond_46
    const/4 v7, 0x0

    :goto_1c
    add-int/lit8 v4, v4, -0x1

    goto :goto_1b

    :cond_47
    throw v0

    .line 86
    :cond_48
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Game state changed."

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 72
    :cond_49
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Repel is still active."

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 81
    :cond_4a
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "Unknown party action"

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 44
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public close()V
    .locals 1

    .line 94
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions;->memory:Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions$Memory;

    invoke-interface {v0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalRamActions$Memory;->close()V

    return-void
.end method
