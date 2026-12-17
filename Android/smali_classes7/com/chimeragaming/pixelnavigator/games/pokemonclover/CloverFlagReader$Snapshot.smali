.class public final Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverFlagReader$Snapshot;
.super Ljava/lang/Object;
.source "CloverFlagReader.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverFlagReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Snapshot"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0012\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0008\n\u0000\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u000e\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\tR\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\n"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverFlagReader$Snapshot;",
        "",
        "bytes",
        "",
        "<init>",
        "([B)V",
        "isSet",
        "",
        "flag",
        "",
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
.field private final bytes:[B


# direct methods
.method public constructor <init>([B)V
    .locals 1
    .param p1, "bytes"    # [B

    const-string v0, "bytes"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverFlagReader$Snapshot;->bytes:[B

    return-void
.end method


# virtual methods
.method public final isSet(I)Z
    .locals 5
    .param p1, "flag"    # I

    .line 20
    const/4 v0, 0x0

    if-gtz p1, :cond_0

    return v0

    .line 21
    :cond_0
    div-int/lit8 v1, p1, 0x8

    .line 22
    .local v1, "byteIndex":I
    const/4 v2, 0x1

    if-ltz v1, :cond_1

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverFlagReader$Snapshot;->bytes:[B

    array-length v3, v3

    if-ge v1, v3, :cond_1

    move v3, v2

    goto :goto_0

    :cond_1
    move v3, v0

    :goto_0
    if-eqz v3, :cond_2

    .line 23
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverFlagReader$Snapshot;->bytes:[B

    aget-byte v3, v3, v1

    rem-int/lit8 v4, p1, 0x8

    shl-int v4, v2, v4

    and-int/2addr v3, v4

    if-eqz v3, :cond_2

    move v0, v2

    goto :goto_1

    :cond_2
    nop

    .line 22
    :goto_1
    return v0
.end method
