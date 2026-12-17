.class final Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;
.super Ljava/lang/Object;
.source "GameRomDownloader.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "DownloadSource"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\r\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0082\u0008\u0018\u00002\u00020\u0001B%\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0005\u0012\n\u0008\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0007\u00a2\u0006\u0004\u0008\u0008\u0010\tJ\t\u0010\u0010\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0011\u001a\u00020\u0005H\u00c6\u0003J\u000b\u0010\u0012\u001a\u0004\u0018\u00010\u0007H\u00c6\u0003J)\u0010\u0013\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\n\u0008\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0007H\u00c6\u0001J\u0013\u0010\u0014\u001a\u00020\u00152\u0008\u0010\u0016\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0017\u001a\u00020\u0018H\u00d6\u0001J\t\u0010\u0019\u001a\u00020\u0003H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000f\u00a8\u0006\u001a"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;",
        "",
        "downloadUrl",
        "",
        "size",
        "",
        "cipher",
        "Ljavax/crypto/Cipher;",
        "<init>",
        "(Ljava/lang/String;JLjavax/crypto/Cipher;)V",
        "getDownloadUrl",
        "()Ljava/lang/String;",
        "getSize",
        "()J",
        "getCipher",
        "()Ljavax/crypto/Cipher;",
        "component1",
        "component2",
        "component3",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "",
        "toString",
        "app_debug"
    }
    k = 0x1
    mv = {
        0x2,
        0x0,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private final cipher:Ljavax/crypto/Cipher;

.field private final downloadUrl:Ljava/lang/String;

.field private final size:J


# direct methods
.method public constructor <init>(Ljava/lang/String;JLjavax/crypto/Cipher;)V
    .locals 1
    .param p1, "downloadUrl"    # Ljava/lang/String;
    .param p2, "size"    # J
    .param p4, "cipher"    # Ljavax/crypto/Cipher;

    const-string v0, "downloadUrl"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 118
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 119
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;->downloadUrl:Ljava/lang/String;

    .line 120
    iput-wide p2, p0, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;->size:J

    .line 121
    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;->cipher:Ljavax/crypto/Cipher;

    .line 118
    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;JLjavax/crypto/Cipher;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    .line 118
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_0

    .line 120
    const-wide/16 p2, -0x1

    .line 118
    :cond_0
    and-int/lit8 p5, p5, 0x4

    if-eqz p5, :cond_1

    .line 121
    const/4 p4, 0x0

    .line 118
    :cond_1
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;-><init>(Ljava/lang/String;JLjavax/crypto/Cipher;)V

    .line 122
    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;Ljava/lang/String;JLjavax/crypto/Cipher;ILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;
    .locals 0

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;->downloadUrl:Ljava/lang/String;

    :cond_0
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_1

    iget-wide p2, p0, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;->size:J

    :cond_1
    and-int/lit8 p5, p5, 0x4

    if-eqz p5, :cond_2

    iget-object p4, p0, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;->cipher:Ljavax/crypto/Cipher;

    :cond_2
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;->copy(Ljava/lang/String;JLjavax/crypto/Cipher;)Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;->downloadUrl:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()J
    .locals 2

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;->size:J

    return-wide v0
.end method

.method public final component3()Ljavax/crypto/Cipher;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;->cipher:Ljavax/crypto/Cipher;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;JLjavax/crypto/Cipher;)Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;
    .locals 1

    const-string v0, "downloadUrl"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;-><init>(Ljava/lang/String;JLjavax/crypto/Cipher;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;->downloadUrl:Ljava/lang/String;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;->downloadUrl:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    return v2

    :cond_2
    iget-wide v3, p0, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;->size:J

    iget-wide v5, v1, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;->size:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_3

    return v2

    :cond_3
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;->cipher:Ljavax/crypto/Cipher;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;->cipher:Ljavax/crypto/Cipher;

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getCipher()Ljavax/crypto/Cipher;
    .locals 1

    .line 121
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;->cipher:Ljavax/crypto/Cipher;

    return-object v0
.end method

.method public final getDownloadUrl()Ljava/lang/String;
    .locals 1

    .line 119
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;->downloadUrl:Ljava/lang/String;

    return-object v0
.end method

.method public final getSize()J
    .locals 2

    .line 120
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;->size:J

    return-wide v0
.end method

.method public hashCode()I
    .locals 4

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;->downloadUrl:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-wide v2, p0, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;->size:J

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;->cipher:Ljavax/crypto/Cipher;

    if-nez v2, :cond_0

    const/4 v2, 0x0

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;->cipher:Ljavax/crypto/Cipher;

    invoke-virtual {v2}, Ljavax/crypto/Cipher;->hashCode()I

    move-result v2

    :goto_0
    add-int/2addr v0, v2

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;->downloadUrl:Ljava/lang/String;

    iget-wide v1, p0, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;->size:J

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;->cipher:Ljavax/crypto/Cipher;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "DownloadSource(downloadUrl="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ", size="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", cipher="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
