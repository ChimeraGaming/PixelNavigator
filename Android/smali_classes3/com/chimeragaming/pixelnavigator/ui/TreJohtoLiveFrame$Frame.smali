.class public final Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;
.super Ljava/lang/Object;
.source "TreJohtoLiveFrame.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Frame"
.end annotation


# instance fields
.field public final io:[B

.field public final oam:[B

.field public final palette:[B

.field public final vram:[B


# direct methods
.method public constructor <init>([B[B[B[B)V
    .locals 3

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    if-eqz p1, :cond_0

    array-length v0, p1

    const/16 v1, 0x60

    if-lt v0, v1, :cond_0

    if-eqz p2, :cond_0

    array-length v0, p2

    const/16 v1, 0x400

    if-lt v0, v1, :cond_0

    if-eqz p3, :cond_0

    array-length v0, p3

    const v2, 0x18000

    if-lt v0, v2, :cond_0

    if-eqz p4, :cond_0

    array-length v0, p4

    if-lt v0, v1, :cond_0

    .line 51
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;->io:[B

    .line 52
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;->palette:[B

    .line 53
    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;->vram:[B

    .line 54
    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;->oam:[B

    .line 55
    return-void

    .line 50
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Incomplete GBA display memory"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public displayControl()I
    .locals 2

    .line 57
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;->io:[B

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame;->access$000([BI)I

    move-result v0

    return v0
.end method

.method public isMode0()Z
    .locals 2

    .line 60
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;->displayControl()I

    move-result v0

    .line 61
    and-int/lit8 v1, v0, 0x7

    if-nez v1, :cond_0

    and-int/lit16 v0, v0, 0x80

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
