.class public final Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;
.super Ljava/lang/Object;
.source "BreathOfFireIVMemoryReader.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\t\n\u0002\u0010\u0007\n\u0002\u0008\u000b\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0002\u0008\u0086\u0008\u0018\u0000 \u001e2\u00020\u0001:\u0001\u001eB\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0006\u0010\u0007J\t\u0010\u0014\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0015\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0016\u001a\u00020\u0003H\u00c6\u0003J\'\u0010\u0017\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u0003H\u00c6\u0001J\u0013\u0010\u0018\u001a\u00020\u00192\u0008\u0010\u001a\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001b\u001a\u00020\u0003H\u00d6\u0001J\t\u0010\u001c\u001a\u00020\u001dH\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\tR\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\tR\u0011\u0010\u000c\u001a\u00020\r8F\u00a2\u0006\u0006\u001a\u0004\u0008\u000e\u0010\u000fR\u0011\u0010\u0010\u001a\u00020\r8F\u00a2\u0006\u0006\u001a\u0004\u0008\u0011\u0010\u000fR\u0011\u0010\u0012\u001a\u00020\r8F\u00a2\u0006\u0006\u001a\u0004\u0008\u0013\u0010\u000f\u00a8\u0006\u001f"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;",
        "",
        "xRaw",
        "",
        "yRaw",
        "zRaw",
        "<init>",
        "(III)V",
        "getXRaw",
        "()I",
        "getYRaw",
        "getZRaw",
        "x",
        "",
        "getX",
        "()F",
        "y",
        "getY",
        "z",
        "getZ",
        "component1",
        "component2",
        "component3",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "toString",
        "",
        "Companion",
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


# static fields
.field public static final Companion:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition$Companion;

.field public static final POSITION_FIXED_SCALE:F = 8192.0f


# instance fields
.field private final xRaw:I

.field private final yRaw:I

.field private final zRaw:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;->Companion:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition$Companion;

    return-void
.end method

.method public constructor <init>(III)V
    .locals 0
    .param p1, "xRaw"    # I
    .param p2, "yRaw"    # I
    .param p3, "zRaw"    # I

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;->xRaw:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;->yRaw:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;->zRaw:I

    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;IIIILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;->xRaw:I

    :cond_0
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_1

    iget p2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;->yRaw:I

    :cond_1
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_2

    iget p3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;->zRaw:I

    :cond_2
    invoke-virtual {p0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;->copy(III)Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;->xRaw:I

    return v0
.end method

.method public final component2()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;->yRaw:I

    return v0
.end method

.method public final component3()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;->zRaw:I

    return v0
.end method

.method public final copy(III)Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;
    .locals 1

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;

    invoke-direct {v0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;-><init>(III)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;->xRaw:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;->xRaw:I

    if-eq v3, v4, :cond_2

    return v2

    :cond_2
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;->yRaw:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;->yRaw:I

    if-eq v3, v4, :cond_3

    return v2

    :cond_3
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;->zRaw:I

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;->zRaw:I

    if-eq v3, v1, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getX()F
    .locals 2

    .line 8
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;->xRaw:I

    int-to-float v0, v0

    const/high16 v1, 0x46000000    # 8192.0f

    div-float/2addr v0, v1

    return v0
.end method

.method public final getXRaw()I
    .locals 1

    .line 7
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;->xRaw:I

    return v0
.end method

.method public final getY()F
    .locals 2

    .line 9
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;->yRaw:I

    int-to-float v0, v0

    const/high16 v1, 0x46000000    # 8192.0f

    div-float/2addr v0, v1

    return v0
.end method

.method public final getYRaw()I
    .locals 1

    .line 7
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;->yRaw:I

    return v0
.end method

.method public final getZ()F
    .locals 2

    .line 10
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;->zRaw:I

    int-to-float v0, v0

    const/high16 v1, 0x46000000    # 8192.0f

    div-float/2addr v0, v1

    return v0
.end method

.method public final getZRaw()I
    .locals 1

    .line 7
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;->zRaw:I

    return v0
.end method

.method public hashCode()I
    .locals 3

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;->xRaw:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;->yRaw:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;->zRaw:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;->xRaw:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;->yRaw:I

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;->zRaw:I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "BreathOfFireIVLivePosition(xRaw="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", yRaw="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", zRaw="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
