.class public final Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;
.super Ljava/lang/Object;
.source "CrystalNativeInput.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput$Frame;
    }
.end annotation


# static fields
.field public static final BAG:I = 0x2

.field public static final DIALOG:I = 0x5

.field public static final FIELD:I = 0x0

.field public static final PARTY:I = 0x3

.field public static final START:I = 0x1

.field public static final STATS:I = 0x4

.field public static final UNKNOWN:I = -0x1


# instance fields
.field private final banked:Ljava/lang/Object;

.field private final client:Ljava/lang/Object;

.field private final close:Ljava/lang/reflect/Method;

.field private final header:[B

.field private final layout:Lorg/json/JSONObject;

.field private final read:Ljava/lang/reflect/Method;

.field private final write:Ljava/lang/reflect/Method;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    const-string v0, "com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 24
    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v2

    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->client:Ljava/lang/Object;

    sget-object v2, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v2, v3}, [Ljava/lang/Class;

    move-result-object v2

    const-string v3, "read"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    iput-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->read:Ljava/lang/reflect/Method;

    sget-object v2, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const-class v3, [B

    filled-new-array {v2, v3}, [Ljava/lang/Class;

    move-result-object v2

    const-string v3, "write"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    iput-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->write:Ljava/lang/reflect/Method;

    const-string v2, "close"

    new-array v1, v1, [Ljava/lang/Class;

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->close:Ljava/lang/reflect/Method;

    .line 25
    const-string v1, "com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryAddressSpace"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 26
    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v2, v1}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    const v2, 0xd83b

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "ACHIEVEMENT_RAM"

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    filled-new-array {v2, v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->banked:Ljava/lang/Object;

    .line 27
    new-instance v0, Lorg/json/JSONObject;

    new-instance v1, Ljava/lang/String;

    const-string v2, "menus/native.json"

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->asset(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object v2

    const-string v3, "UTF-8"

    invoke-direct {v1, v2, v3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v1, "nativeInput"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->layout:Lorg/json/JSONObject;

    .line 28
    const-string v0, "maps/header.bin"

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->asset(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->header:[B

    .line 29
    return-void
.end method

.method private static asset(Landroid/content/Context;Ljava/lang/String;)[B
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 30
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

.method private bankBytes(JI)[B
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 32
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->read:Ljava/lang/reflect/Method;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->banked:Ljava/lang/Object;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    if-eqz p1, :cond_0

    array-length p2, p1

    if-ne p2, p3, :cond_0

    return-object p1

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Incomplete banked menu frame"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private bytes(JI)[B
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 31
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->read:Ljava/lang/reflect/Method;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->client:Ljava/lang/Object;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    if-eqz p1, :cond_0

    array-length p2, p1

    if-ne p2, p3, :cond_0

    return-object p1

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Incomplete native menu frame"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static kind([B)I
    .locals 6

    .line 38
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->stats([B)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x4

    return p0

    :cond_0
    const-string v0, "STATS"

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->row([BLjava/lang/String;)I

    move-result v0

    if-gez v0, :cond_8

    const-string v0, "GIVE"

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->row([BLjava/lang/String;)I

    move-result v0

    if-gez v0, :cond_8

    const-string v0, "USE"

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->row([BLjava/lang/String;)I

    move-result v0

    if-gez v0, :cond_8

    const-string v0, "TOSS"

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->row([BLjava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_1

    goto :goto_2

    :cond_1
    const/4 v0, 0x0

    const/4 v1, 0x1

    move v2, v0

    move v3, v1

    :goto_0
    const/16 v4, 0x14

    if-ge v2, v4, :cond_3

    aget-byte v4, p0, v2

    and-int/lit16 v4, v4, 0xff

    add-int/lit8 v5, v2, 0x28

    if-eq v4, v5, :cond_2

    move v3, v0

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    const/4 v0, 0x2

    if-eqz v3, :cond_4

    return v0

    :cond_4
    const-string v2, "PACK"

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->row([BLjava/lang/String;)I

    move-result v2

    if-ltz v2, :cond_5

    const-string v2, "EXIT"

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->row([BLjava/lang/String;)I

    move-result v2

    if-ltz v2, :cond_5

    return v1

    :cond_5
    const-string v1, "CANCEL"

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->row([BLjava/lang/String;)I

    move-result v1

    if-ltz v1, :cond_7

    :goto_1
    const/16 v1, 0xe

    if-ge v0, v1, :cond_7

    mul-int/lit8 v1, v0, 0x14

    add-int/lit8 v1, v1, 0xb

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    const/16 v2, 0x60

    if-ne v1, v2, :cond_6

    const/4 p0, 0x3

    return p0

    :cond_6
    add-int/lit8 v0, v0, 0x2

    goto :goto_1

    :cond_7
    const/4 p0, -0x1

    return p0

    :cond_8
    :goto_2
    const/4 p0, 0x5

    return p0
.end method

.method private put(J[B)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 33
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->write:Ljava/lang/reflect/Method;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->client:Ljava/lang/Object;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    filled-new-array {p1, p3}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v1, v2, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Game input was not accepted"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static row([BLjava/lang/String;)I
    .locals 9

    .line 37
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    new-array v1, v0, [I

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/16 v4, 0xff

    if-ge v3, v0, :cond_5

    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const/16 v6, 0x20

    if-ne v5, v6, :cond_0

    const/16 v4, 0x7f

    goto :goto_1

    :cond_0
    const/16 v6, 0x41

    if-lt v5, v6, :cond_1

    const/16 v7, 0x5a

    if-gt v5, v7, :cond_1

    add-int/lit16 v5, v5, 0x80

    add-int/lit8 v4, v5, -0x41

    goto :goto_1

    :cond_1
    const/16 v6, 0x61

    if-lt v5, v6, :cond_2

    const/16 v7, 0x7a

    if-gt v5, v7, :cond_2

    add-int/lit16 v5, v5, 0xa0

    add-int/lit8 v4, v5, -0x61

    goto :goto_1

    :cond_2
    const/16 v6, 0x2e

    if-ne v5, v6, :cond_3

    const/16 v4, 0xe8

    goto :goto_1

    :cond_3
    const/16 v6, 0xe9

    if-ne v5, v6, :cond_4

    const/16 v4, 0xba

    :cond_4
    :goto_1
    aput v4, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_5
    move p1, v2

    :goto_2
    const/16 v3, 0x12

    if-ge p1, v3, :cond_a

    move v3, v2

    :goto_3
    add-int v5, v3, v0

    const/16 v6, 0x14

    if-gt v5, v6, :cond_9

    const/4 v5, 0x1

    move v6, v2

    :goto_4
    if-ge v6, v0, :cond_7

    mul-int/lit8 v7, p1, 0x14

    add-int/2addr v7, v3

    add-int/2addr v7, v6

    aget-byte v7, p0, v7

    and-int/2addr v7, v4

    aget v8, v1, v6

    if-eq v7, v8, :cond_6

    move v5, v2

    :cond_6
    add-int/lit8 v6, v6, 0x1

    goto :goto_4

    :cond_7
    if-eqz v5, :cond_8

    return p1

    :cond_8
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    :cond_9
    add-int/lit8 p1, p1, 0x1

    goto :goto_2

    :cond_a
    const/4 p0, -0x1

    return p0
.end method

.method public static stats([B)Z
    .locals 4

    .line 36
    const/4 v0, 0x0

    if-eqz p0, :cond_3

    array-length v1, p0

    const/16 v2, 0x168

    if-ne v1, v2, :cond_3

    const/16 v1, 0x8

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    const/16 v2, 0x74

    if-ne v1, v2, :cond_3

    const/16 v1, 0xe

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    const/16 v2, 0x6e

    if-eq v1, v2, :cond_0

    goto :goto_1

    :cond_0
    move v1, v0

    :goto_0
    const/16 v2, 0x14

    if-ge v1, v2, :cond_2

    add-int/lit16 v2, v1, 0x8c

    aget-byte v2, p0, v2

    and-int/lit16 v2, v2, 0xff

    const/16 v3, 0x62

    if-eq v2, v3, :cond_1

    return v0

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x1

    return p0

    :cond_3
    :goto_1
    return v0
.end method


# virtual methods
.method public declared-synchronized close()V
    .locals 4

    monitor-enter p0

    .line 76
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->close:Ljava/lang/reflect/Method;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->client:Ljava/lang/Object;

    new-array v3, v0, [Ljava/lang/Object;

    invoke-virtual {v1, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 76
    :catchall_0
    move-exception v0

    goto :goto_1

    .line 76
    :catch_0
    move-exception v1

    :goto_0
    :try_start_1
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->close:Ljava/lang/reflect/Method;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->banked:Ljava/lang/Object;

    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {v1, v2, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    .line 76
    :goto_1
    monitor-exit p0

    throw v0

    .line 76
    :catch_1
    move-exception v0

    :goto_2
    monitor-exit p0

    return-void
.end method

.method public declared-synchronized currentKind()I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    monitor-enter p0

    .line 39
    :try_start_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->header:[B

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->header:[B

    array-length v1, v1

    const-wide/16 v2, 0x100

    invoke-direct {p0, v2, v3, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->bytes(JI)[B

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_3

    const-wide/32 v0, 0xd000

    const/16 v2, 0x1000

    invoke-direct {p0, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->bytes(JI)[B

    move-result-object v0

    const/16 v1, 0x22d

    aget-byte v1, v0, v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    and-int/lit16 v1, v1, 0xff

    const/4 v2, -0x1

    if-eqz v1, :cond_1

    :cond_0
    :goto_0
    monitor-exit p0

    return v2

    :cond_1
    :try_start_1
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->tilemap()[B

    move-result-object v1

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->kind([B)I

    move-result v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eq v1, v2, :cond_2

    monitor-exit p0

    return v1

    :cond_2
    const/16 v1, 0xed

    :try_start_2
    aget-byte v0, v0, v1

    and-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_0

    const/4 v2, 0x0

    goto :goto_0

    :cond_3
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Cartridge changed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 39
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized frame()Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput$Frame;
    .locals 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v1, p0

    monitor-enter p0

    .line 41
    :try_start_0
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->header:[B

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->header:[B

    array-length v2, v2

    const-wide/16 v3, 0x100

    invoke-direct {v1, v3, v4, v2}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->bytes(JI)[B

    move-result-object v2

    invoke-static {v0, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x0

    if-nez v0, :cond_0

    monitor-exit p0

    return-object v2

    .line 42
    :cond_0
    const-wide/32 v5, 0xd000

    const/16 v0, 0x1000

    :try_start_1
    invoke-direct {v1, v5, v6, v0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->bytes(JI)[B

    move-result-object v5

    const/16 v6, 0x22d

    aget-byte v6, v5, v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    and-int/lit16 v6, v6, 0xff

    if-eqz v6, :cond_1

    monitor-exit p0

    return-object v2

    .line 43
    :cond_1
    :try_start_2
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->tilemap()[B

    move-result-object v8

    array-length v6, v8

    const/4 v7, 0x0

    move v9, v7

    move v10, v9

    :goto_0
    if-ge v9, v6, :cond_3

    aget-byte v11, v8, v9

    and-int/lit16 v11, v11, 0xff

    const/16 v12, 0x7f

    if-eq v11, v12, :cond_2

    add-int/lit8 v10, v10, 0x1

    :cond_2
    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    :cond_3
    const/4 v6, 0x2

    if-lt v10, v6, :cond_c

    const/16 v6, 0xed

    aget-byte v5, v5, v6

    const/4 v6, 0x1

    and-int/2addr v5, v6

    if-eqz v5, :cond_4

    invoke-static {v8}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->kind([B)I

    move-result v5

    const/4 v9, -0x1

    if-ne v5, v9, :cond_4

    goto/16 :goto_5

    :cond_4
    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->layout:Lorg/json/JSONObject;

    const-string v9, "attributeMap"

    invoke-virtual {v5, v9}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v5

    int-to-long v9, v5

    const/16 v5, 0x168

    invoke-direct {v1, v9, v10, v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->bytes(JI)[B

    move-result-object v9

    const/16 v10, 0x2000

    new-array v11, v10, [B

    .line 44
    move v12, v7

    :goto_1
    const/16 v13, 0x800

    if-ge v12, v10, :cond_5

    const v14, 0x8000

    add-int/2addr v14, v12

    int-to-long v14, v14

    invoke-direct {v1, v14, v15, v13}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->bytes(JI)[B

    move-result-object v14

    invoke-static {v14, v7, v11, v12, v13}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit16 v12, v12, 0x800

    goto :goto_1

    .line 45
    :cond_5
    const-wide/32 v14, 0xfe00

    const/16 v12, 0xa0

    invoke-direct {v1, v14, v15, v12}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->bytes(JI)[B

    move-result-object v12

    iget-object v14, v1, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->layout:Lorg/json/JSONObject;

    const-string v15, "palettes"

    invoke-virtual {v14, v15}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v14

    int-to-long v14, v14

    const/16 v2, 0x80

    invoke-direct {v1, v14, v15, v2}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->bankBytes(JI)[B

    move-result-object v14

    new-array v15, v10, [B

    .line 46
    invoke-static {v8}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->kind([B)I

    move-result v17

    .line 47
    array-length v10, v9

    move v3, v7

    move v4, v3

    :goto_2
    if-ge v3, v10, :cond_7

    aget-byte v18, v9, v3

    and-int/lit8 v18, v18, 0x8

    if-eqz v18, :cond_6

    move v4, v6

    :cond_6
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 48
    :cond_7
    if-eqz v4, :cond_9

    .line 49
    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->layout:Lorg/json/JSONObject;

    const-string v4, "paddedFront"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    int-to-long v3, v3

    const/16 v10, 0x310

    invoke-direct {v1, v3, v4, v10}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->bytes(JI)[B

    move-result-object v3

    invoke-static {v3, v7, v15, v0, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 50
    const/16 v0, 0xce0

    new-array v3, v0, [B

    move v4, v7

    :goto_3
    if-ge v4, v0, :cond_8

    rsub-int v10, v4, 0xce0

    invoke-static {v13, v10}, Ljava/lang/Math;->min(II)I

    move-result v10

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->layout:Lorg/json/JSONObject;

    const-string v2, "animationTiles"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    add-int/2addr v0, v4

    int-to-long v5, v0

    invoke-direct {v1, v5, v6, v10}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->bankBytes(JI)[B

    move-result-object v0

    invoke-static {v0, v7, v3, v4, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit16 v4, v4, 0x800

    const/16 v0, 0xce0

    const/16 v2, 0x80

    const/16 v5, 0x168

    const/4 v6, 0x1

    goto :goto_3

    .line 51
    :cond_8
    const/16 v0, 0x1310

    const/16 v4, 0x4e0

    invoke-static {v3, v7, v15, v0, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-static {v3, v4, v15, v13, v13}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 53
    :cond_9
    const-wide/32 v3, 0xff40

    const/4 v0, 0x1

    invoke-direct {v1, v3, v4, v0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->bytes(JI)[B

    move-result-object v3

    aget-byte v0, v3, v7

    and-int/lit16 v0, v0, 0xff

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->layout:Lorg/json/JSONObject;

    const-string v4, "pocket"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    int-to-long v3, v3

    const/4 v2, 0x1

    invoke-direct {v1, v3, v4, v2}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->bytes(JI)[B

    move-result-object v2

    aget-byte v2, v2, v7

    and-int/lit16 v2, v2, 0xff

    .line 54
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->tilemap()[B

    move-result-object v3

    invoke-static {v8, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v3

    if-eqz v3, :cond_b

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->layout:Lorg/json/JSONObject;

    const-string v4, "attributeMap"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    int-to-long v3, v3

    const/16 v5, 0x168

    invoke-direct {v1, v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->bytes(JI)[B

    move-result-object v3

    invoke-static {v9, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v3

    if-eqz v3, :cond_b

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->layout:Lorg/json/JSONObject;

    const-string v4, "palettes"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    int-to-long v3, v3

    const/16 v5, 0x80

    invoke-direct {v1, v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->bankBytes(JI)[B

    move-result-object v3

    invoke-static {v14, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v3

    if-eqz v3, :cond_b

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->header:[B

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->header:[B

    array-length v4, v4

    const-wide/16 v5, 0x100

    invoke-direct {v1, v5, v6, v4}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->bytes(JI)[B

    move-result-object v4

    invoke-static {v3, v4}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v3

    if-nez v3, :cond_a

    goto :goto_4

    .line 55
    :cond_a
    new-instance v3, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput$Frame;

    move-object v7, v3

    move-object v10, v11

    move-object v11, v12

    move-object v12, v14

    move-object v13, v15

    move/from16 v14, v17

    move v15, v2

    move/from16 v16, v0

    invoke-direct/range {v7 .. v16}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput$Frame;-><init>([B[B[B[B[B[BIII)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-object v3

    .line 54
    :cond_b
    :goto_4
    monitor-exit p0

    const/4 v0, 0x0

    return-object v0

    .line 43
    :cond_c
    :goto_5
    monitor-exit p0

    const/4 v0, 0x0

    return-object v0

    .line 40
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized partyCount()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    monitor-enter p0

    .line 35
    const-wide/32 v0, 0xdcd9

    const/4 v2, 0x1

    :try_start_0
    invoke-direct {p0, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->bytes(JI)[B

    move-result-object v0

    const/4 v1, 0x0

    aget-byte v0, v0, v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    and-int/lit16 v0, v0, 0xff

    monitor-exit p0

    return v0

    .line 35
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized press(I)V
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v1, p0

    monitor-enter p0

    .line 58
    :try_start_0
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->layout:Lorg/json/JSONObject;

    const-string v2, "streams"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 59
    if-eqz v0, :cond_b

    .line 60
    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->header:[B

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->header:[B

    array-length v3, v3

    const-wide/16 v4, 0x100

    invoke-direct {v1, v4, v5, v3}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->bytes(JI)[B

    move-result-object v3

    invoke-static {v2, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v2

    if-eqz v2, :cond_a

    .line 61
    const-wide/32 v2, 0xd000

    const/16 v4, 0x1000

    invoke-direct {v1, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->bytes(JI)[B

    move-result-object v2

    .line 62
    const/16 v3, 0x22d

    aget-byte v3, v2, v3

    const/16 v4, 0xff

    and-int/2addr v3, v4

    if-nez v3, :cond_9

    .line 63
    const/16 v3, 0xed

    aget-byte v2, v2, v3

    const/4 v3, 0x1

    and-int/2addr v2, v3

    const/4 v5, -0x1

    const/16 v6, 0x8

    if-eqz v2, :cond_1

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->tilemap()[B

    move-result-object v2

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->kind([B)I

    move-result v2

    if-ne v2, v5, :cond_1

    move/from16 v2, p1

    if-ne v2, v6, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Open a game menu before using its controls"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 64
    :cond_1
    :goto_0
    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->layout:Lorg/json/JSONObject;

    const-string v7, "disable"

    invoke-virtual {v2, v7}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v2

    int-to-long v7, v2

    invoke-direct {v1, v7, v8, v3}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->bytes(JI)[B

    move-result-object v2

    const/4 v7, 0x0

    aget-byte v2, v2, v7

    and-int/lit8 v2, v2, 0x19

    if-nez v2, :cond_8

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->layout:Lorg/json/JSONObject;

    const-string v8, "paused"

    invoke-virtual {v2, v8}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v2

    int-to-long v8, v2

    invoke-direct {v1, v8, v9, v3}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->bytes(JI)[B

    move-result-object v2

    aget-byte v2, v2, v7

    if-nez v2, :cond_8

    .line 65
    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->layout:Lorg/json/JSONObject;

    const-string v8, "type"

    invoke-virtual {v2, v8}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v2

    iget-object v8, v1, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->layout:Lorg/json/JSONObject;

    const-string v9, "address"

    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v8

    .line 66
    int-to-long v9, v2

    invoke-direct {v1, v9, v10, v3}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->bytes(JI)[B

    move-result-object v2

    aget-byte v2, v2, v7

    if-nez v2, :cond_7

    .line 67
    const-string v2, "address"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v2

    const-string v11, "bank"

    invoke-virtual {v0, v11}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    .line 68
    int-to-long v11, v8

    int-to-byte v8, v2

    shr-int/lit8 v13, v2, 0x8

    int-to-byte v13, v13

    int-to-byte v14, v0

    const/4 v15, 0x4

    new-array v6, v15, [B

    aput-byte v8, v6, v7

    aput-byte v13, v6, v3

    const/4 v8, 0x2

    aput-byte v14, v6, v8

    const/4 v13, 0x3

    aput-byte v7, v6, v13

    invoke-direct {v1, v11, v12, v6}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->put(J[B)V

    .line 69
    new-array v6, v3, [B

    aput-byte v5, v6, v7

    invoke-direct {v1, v9, v10, v6}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->put(J[B)V

    .line 70
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v5

    const-wide/32 v11, 0x77359400

    add-long/2addr v5, v11

    .line 71
    :goto_1
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v11

    cmp-long v11, v11, v5

    const/4 v12, 0x5

    if-gez v11, :cond_4

    invoke-direct {v1, v9, v10, v12}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->bytes(JI)[B

    move-result-object v11

    aget-byte v12, v11, v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v12, :cond_2

    :goto_2
    monitor-exit p0

    return-void

    :cond_2
    :try_start_1
    aget-byte v12, v11, v3

    and-int/2addr v12, v4

    aget-byte v14, v11, v8

    and-int/2addr v14, v4

    const/16 v16, 0x8

    shl-int/lit8 v14, v14, 0x8

    or-int/2addr v12, v14

    aget-byte v14, v11, v7

    and-int/2addr v14, v4

    if-ne v14, v4, :cond_3

    aget-byte v14, v11, v13

    and-int/2addr v14, v4

    if-ne v14, v0, :cond_3

    add-int/lit8 v14, v2, 0x2

    if-ne v12, v14, :cond_3

    aget-byte v11, v11, v15

    if-nez v11, :cond_3

    new-array v0, v3, [B

    aput-byte v7, v0, v7

    invoke-direct {v1, v9, v10, v0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->put(J[B)V

    goto :goto_2

    :cond_3
    const-wide/16 v11, 0x8

    invoke-static {v11, v12}, Ljava/lang/Thread;->sleep(J)V

    goto :goto_1

    .line 72
    :cond_4
    invoke-direct {v1, v9, v10, v12}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->bytes(JI)[B

    move-result-object v5

    aget-byte v6, v5, v3

    and-int/2addr v6, v4

    aget-byte v11, v5, v8

    and-int/2addr v11, v4

    const/16 v12, 0x8

    shl-int/2addr v11, v12

    or-int/2addr v6, v11

    .line 73
    aget-byte v11, v5, v7

    and-int/2addr v11, v4

    if-ne v11, v4, :cond_6

    aget-byte v5, v5, v13

    and-int/2addr v4, v5

    if-ne v4, v0, :cond_6

    if-eq v6, v2, :cond_5

    add-int/2addr v2, v8

    if-ne v6, v2, :cond_6

    :cond_5
    new-array v0, v3, [B

    aput-byte v7, v0, v7

    invoke-direct {v1, v9, v10, v0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->put(J[B)V

    .line 74
    :cond_6
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Game did not finish the menu input"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 66
    :cond_7
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Game already has scripted input"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 64
    :cond_8
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Game is busy"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 62
    :cond_9
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Native field menus are required"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 60
    :cond_a
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Cartridge changed"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 59
    :cond_b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "One native button is required"

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 57
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized tilemap()[B
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    monitor-enter p0

    .line 34
    const-wide/32 v0, 0xc4a0

    const/16 v2, 0x168

    :try_start_0
    invoke-direct {p0, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->bytes(JI)[B

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .line 34
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
