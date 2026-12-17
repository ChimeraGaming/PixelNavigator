.class public final Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemoryStore;
.super Ljava/lang/Object;
.source "TreJohtoActorMemoryStore.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemoryStore$Actor;
    }
.end annotation


# static fields
.field private static final JOHTO_ROM_ANCHOR_SHA256:Ljava/lang/String; = "c7aeae7eadba1c4b0f914a199bdb9b25b7e7c0f6710aff59a363d8bfd7e4d47b"

.field private static final MAGIC:I = 0x544a414d

.field private static final MAX_ACTORS:I = 0x80

.field private static final MAX_PNG_BYTES:I = 0x20000

.field private static final VERSION:I = 0x1


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static hex([B)Ljava/lang/String;
    .locals 6

    .line 85
    new-instance v0, Ljava/lang/StringBuilder;

    array-length v1, p0

    mul-int/lit8 v1, v1, 0x2

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 86
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-byte v3, p0, v2

    .line 87
    and-int/lit16 v3, v3, 0xff

    .line 88
    ushr-int/lit8 v4, v3, 0x4

    const/16 v5, 0x10

    invoke-static {v4, v5}, Ljava/lang/Character;->forDigit(II)C

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 89
    and-int/lit8 v3, v3, 0xf

    invoke-static {v3, v5}, Ljava/lang/Character;->forDigit(II)C

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 86
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 91
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$write$0(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemoryStore$Actor;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemoryStore$Actor;)I
    .locals 0

    .line 120
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemoryStore$Actor;->localId:I

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemoryStore$Actor;->localId:I

    invoke-static {p0, p1}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0
.end method

.method public static read(Ljava/io/InputStream;)Ljava/util/List;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/InputStream;",
            ")",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemoryStore$Actor;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 145
    new-instance v0, Ljava/io/DataInputStream;

    invoke-direct {v0, p0}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 146
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result p0

    const v1, 0x544a414d

    if-ne p0, v1, :cond_4

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result p0

    const/4 v1, 0x1

    if-ne p0, v1, :cond_4

    .line 148
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result p0

    .line 149
    if-ltz p0, :cond_3

    const/16 v1, 0x80

    if-gt p0, v1, :cond_3

    .line 150
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, p0}, Ljava/util/ArrayList;-><init>(I)V

    .line 151
    nop

    .line 152
    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v2, p0, :cond_1

    .line 153
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v11

    .line 154
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v6

    .line 155
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v7

    .line 156
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v8

    .line 157
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v9

    .line 158
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v4

    .line 159
    if-le v11, v3, :cond_0

    const/16 v3, 0xff

    if-gt v11, v3, :cond_0

    if-ltz v6, :cond_0

    const v3, 0xffff

    if-gt v6, v3, :cond_0

    if-ltz v9, :cond_0

    if-gt v9, v3, :cond_0

    if-lez v4, :cond_0

    const/high16 v3, 0x20000

    if-gt v4, v3, :cond_0

    .line 162
    new-array v10, v4, [B

    .line 163
    invoke-virtual {v0, v10}, Ljava/io/DataInputStream;->readFully([B)V

    .line 164
    new-instance v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemoryStore$Actor;

    move-object v4, v3

    move v5, v11

    invoke-direct/range {v4 .. v10}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemoryStore$Actor;-><init>(IIIII[B)V

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 165
    nop

    .line 152
    add-int/lit8 v2, v2, 0x1

    move v3, v11

    goto :goto_0

    .line 161
    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Invalid actor record"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 167
    :cond_1
    invoke-virtual {v0}, Ljava/io/DataInputStream;->read()I

    move-result p0

    const/4 v0, -0x1

    if-ne p0, v0, :cond_2

    .line 168
    return-object v1

    .line 167
    :cond_2
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Trailing actor memory bytes"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 149
    :cond_3
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Invalid actor count"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 147
    :cond_4
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Unknown actor memory format"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static saveIdentity([B)Ljava/lang/String;
    .locals 9

    .line 96
    const/4 v0, 0x0

    if-eqz p0, :cond_5

    array-length v1, p0

    const/16 v2, 0xe

    if-lt v1, v2, :cond_5

    .line 97
    const/4 v1, 0x0

    const/16 v3, 0x8

    invoke-static {p0, v1, v3}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonText;->text([BII)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_5

    aget-byte v4, p0, v3

    and-int/lit16 v4, v4, 0xff

    const/4 v5, 0x1

    if-le v4, v5, :cond_0

    goto :goto_3

    .line 99
    :cond_0
    const/16 v4, 0xa

    aget-byte v5, p0, v4

    and-int/lit16 v5, v5, 0xff

    const/16 v6, 0xb

    aget-byte v6, p0, v6

    and-int/lit16 v6, v6, 0xff

    shl-int/2addr v6, v3

    or-int/2addr v5, v6

    const/16 v6, 0xc

    aget-byte v6, p0, v6

    and-int/lit16 v6, v6, 0xff

    const/16 v7, 0x10

    shl-int/2addr v6, v7

    or-int/2addr v5, v6

    const/16 v6, 0xd

    aget-byte v6, p0, v6

    and-int/lit16 v6, v6, 0xff

    const/16 v8, 0x18

    shl-int/2addr v6, v8

    or-int/2addr v5, v6

    .line 101
    if-eqz v5, :cond_4

    const/4 v6, -0x1

    if-ne v5, v6, :cond_1

    goto :goto_2

    .line 102
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v8}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 103
    nop

    :goto_0
    if-ge v1, v3, :cond_2

    .line 104
    aget-byte v5, p0, v1

    and-int/lit16 v5, v5, 0xff

    .line 105
    ushr-int/lit8 v6, v5, 0x4

    invoke-static {v6, v7}, Ljava/lang/Character;->forDigit(II)C

    move-result v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 106
    and-int/lit8 v5, v5, 0xf

    invoke-static {v5, v7}, Ljava/lang/Character;->forDigit(II)C

    move-result v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 103
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 108
    :cond_2
    nop

    :goto_1
    if-ge v4, v2, :cond_3

    .line 109
    aget-byte v1, p0, v4

    and-int/lit16 v1, v1, 0xff

    .line 110
    ushr-int/lit8 v3, v1, 0x4

    invoke-static {v3, v7}, Ljava/lang/Character;->forDigit(II)C

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 111
    and-int/lit8 v1, v1, 0xf

    invoke-static {v1, v7}, Ljava/lang/Character;->forDigit(II)C

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 108
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 113
    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 101
    :cond_4
    :goto_2
    return-object v0

    .line 98
    :cond_5
    :goto_3
    return-object v0
.end method

.method public static scopeKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 66
    const/4 v0, 0x0

    if-eqz p3, :cond_4

    const-string v1, "[0-9a-f]{24}"

    invoke-virtual {p3, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_0

    .line 67
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 68
    if-eqz p1, :cond_1

    const-string v2, "(?i)[0-9a-f]{64}"

    invoke-virtual {p1, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 69
    const-string v2, "sha256:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 70
    :cond_1
    if-eqz p2, :cond_2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_2

    .line 71
    const-string p1, "\npath:"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 72
    :cond_2
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    if-nez p1, :cond_3

    return-object v0

    .line 73
    :cond_3
    const-string p1, "\nsave:"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 75
    :try_start_0
    const-string p1, "SHA-256"

    invoke-static {p1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object p1

    .line 76
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, "\n"

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object p2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 77
    invoke-virtual {p0, p2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    .line 76
    invoke-virtual {p1, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    .line 78
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemoryStore;->hex([B)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 79
    :catch_0
    move-exception p0

    .line 80
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    .line 66
    :cond_4
    :goto_0
    return-object v0
.end method

.method public static verifiedTreRomAnchor([B[B[B)Ljava/lang/String;
    .locals 3

    .line 48
    const/4 v0, 0x0

    if-eqz p0, :cond_2

    array-length v1, p0

    const/16 v2, 0x100

    if-ne v1, v2, :cond_2

    if-eqz p1, :cond_2

    array-length v1, p1

    if-ne v1, v2, :cond_2

    if-eqz p2, :cond_2

    array-length v1, p2

    if-eq v1, v2, :cond_0

    goto :goto_0

    .line 52
    :cond_0
    :try_start_0
    const-string v1, "SHA-256"

    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1

    .line 53
    invoke-virtual {v1, p0}, Ljava/security/MessageDigest;->update([B)V

    .line 54
    invoke-virtual {v1, p1}, Ljava/security/MessageDigest;->update([B)V

    .line 55
    invoke-virtual {v1, p2}, Ljava/security/MessageDigest;->update([B)V

    .line 56
    invoke-virtual {v1}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemoryStore;->hex([B)Ljava/lang/String;

    move-result-object p0

    .line 57
    const-string p1, "c7aeae7eadba1c4b0f914a199bdb9b25b7e7c0f6710aff59a363d8bfd7e4d47b"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p1, :cond_1

    move-object v0, p0

    :cond_1
    return-object v0

    .line 58
    :catch_0
    move-exception p0

    .line 59
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    .line 50
    :cond_2
    :goto_0
    return-object v0
.end method

.method public static write(Ljava/io/OutputStream;Ljava/util/Collection;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/OutputStream;",
            "Ljava/util/Collection<",
            "Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemoryStore$Actor;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 117
    if-eqz p1, :cond_4

    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v0

    const/16 v1, 0x80

    if-gt v0, v1, :cond_4

    .line 118
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const-string v2, "Invalid actor record"

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemoryStore$Actor;

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/io/IOException;

    invoke-direct {p0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 119
    :cond_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 120
    new-instance p1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemoryStore$$ExternalSyntheticLambda0;

    invoke-direct {p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemoryStore$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0, p1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 121
    new-instance p1, Ljava/io/DataOutputStream;

    invoke-direct {p1, p0}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 122
    const p0, 0x544a414d

    invoke-virtual {p1, p0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 123
    const/4 p0, 0x1

    invoke-virtual {p1, p0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 124
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p0

    invoke-virtual {p1, p0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 125
    nop

    .line 126
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemoryStore$Actor;

    .line 127
    if-eqz v1, :cond_2

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemoryStore$Actor;->localId:I

    if-le v3, v0, :cond_2

    iget v0, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemoryStore$Actor;->localId:I

    const/16 v3, 0xff

    if-gt v0, v3, :cond_2

    iget v0, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemoryStore$Actor;->graphicsId:I

    if-ltz v0, :cond_2

    iget v0, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemoryStore$Actor;->graphicsId:I

    const v3, 0xffff

    if-gt v0, v3, :cond_2

    iget v0, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemoryStore$Actor;->flag:I

    if-ltz v0, :cond_2

    iget v0, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemoryStore$Actor;->flag:I

    if-gt v0, v3, :cond_2

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemoryStore$Actor;->png:[B

    if-eqz v0, :cond_2

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemoryStore$Actor;->png:[B

    array-length v0, v0

    if-eqz v0, :cond_2

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemoryStore$Actor;->png:[B

    array-length v0, v0

    const/high16 v3, 0x20000

    if-gt v0, v3, :cond_2

    .line 132
    iget v0, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemoryStore$Actor;->localId:I

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 133
    iget v0, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemoryStore$Actor;->graphicsId:I

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 134
    iget v0, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemoryStore$Actor;->x:I

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 135
    iget v0, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemoryStore$Actor;->y:I

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 136
    iget v0, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemoryStore$Actor;->flag:I

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 137
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemoryStore$Actor;->png:[B

    array-length v0, v0

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 138
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemoryStore$Actor;->png:[B

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->write([B)V

    .line 139
    iget v0, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemoryStore$Actor;->localId:I

    .line 140
    goto :goto_1

    .line 131
    :cond_2
    new-instance p0, Ljava/io/IOException;

    invoke-direct {p0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 141
    :cond_3
    invoke-virtual {p1}, Ljava/io/DataOutputStream;->flush()V

    .line 142
    return-void

    .line 117
    :cond_4
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Invalid actor count"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
