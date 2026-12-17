.class public final Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchRow;
.super Ljava/lang/Object;
.source "PossibleCatchesPanel.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0011\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0086\u0008\u0018\u00002\u00020\u0001B)\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u0012\u0006\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0004\u0008\t\u0010\nJ\t\u0010\u0012\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0013\u001a\u00020\u0003H\u00c6\u0003J\u000b\u0010\u0014\u001a\u0004\u0018\u00010\u0006H\u00c6\u0003J\t\u0010\u0015\u001a\u00020\u0008H\u00c6\u0003J3\u0010\u0016\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\n\u0008\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u00062\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u0008H\u00c6\u0001J\u0013\u0010\u0017\u001a\u00020\u00082\u0008\u0010\u0018\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0019\u001a\u00020\u001aH\u00d6\u0001J\t\u0010\u001b\u001a\u00020\u0003H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000cR\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000fR\u0011\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011\u00a8\u0006\u001c"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchRow;",
        "",
        "name",
        "",
        "details",
        "sprite",
        "Landroid/graphics/Bitmap;",
        "caught",
        "",
        "<init>",
        "(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;Z)V",
        "getName",
        "()Ljava/lang/String;",
        "getDetails",
        "getSprite",
        "()Landroid/graphics/Bitmap;",
        "getCaught",
        "()Z",
        "component1",
        "component2",
        "component3",
        "component4",
        "copy",
        "equals",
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
.field private final caught:Z

.field private final details:Ljava/lang/String;

.field private final name:Ljava/lang/String;

.field private final sprite:Landroid/graphics/Bitmap;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;Z)V
    .locals 1
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "details"    # Ljava/lang/String;
    .param p3, "sprite"    # Landroid/graphics/Bitmap;
    .param p4, "caught"    # Z

    const-string v0, "name"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "details"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchRow;->name:Ljava/lang/String;

    .line 13
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchRow;->details:Ljava/lang/String;

    .line 14
    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchRow;->sprite:Landroid/graphics/Bitmap;

    .line 15
    iput-boolean p4, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchRow;->caught:Z

    .line 11
    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchRow;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;ZILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchRow;
    .locals 0

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchRow;->name:Ljava/lang/String;

    :cond_0
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_1

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchRow;->details:Ljava/lang/String;

    :cond_1
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_2

    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchRow;->sprite:Landroid/graphics/Bitmap;

    :cond_2
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_3

    iget-boolean p4, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchRow;->caught:Z

    :cond_3
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchRow;->copy(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;Z)Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchRow;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchRow;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchRow;->details:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()Landroid/graphics/Bitmap;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchRow;->sprite:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public final component4()Z
    .locals 1

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchRow;->caught:Z

    return v0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;Z)Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchRow;
    .locals 1

    const-string v0, "name"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "details"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchRow;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchRow;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;Z)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchRow;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchRow;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchRow;->name:Ljava/lang/String;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchRow;->name:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    return v2

    :cond_2
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchRow;->details:Ljava/lang/String;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchRow;->details:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    return v2

    :cond_3
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchRow;->sprite:Landroid/graphics/Bitmap;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchRow;->sprite:Landroid/graphics/Bitmap;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    return v2

    :cond_4
    iget-boolean v3, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchRow;->caught:Z

    iget-boolean v1, v1, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchRow;->caught:Z

    if-eq v3, v1, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final getCaught()Z
    .locals 1

    .line 15
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchRow;->caught:Z

    return v0
.end method

.method public final getDetails()Ljava/lang/String;
    .locals 1

    .line 13
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchRow;->details:Ljava/lang/String;

    return-object v0
.end method

.method public final getName()Ljava/lang/String;
    .locals 1

    .line 12
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchRow;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final getSprite()Landroid/graphics/Bitmap;
    .locals 1

    .line 14
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchRow;->sprite:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchRow;->name:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchRow;->details:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchRow;->sprite:Landroid/graphics/Bitmap;

    if-nez v2, :cond_0

    const/4 v2, 0x0

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchRow;->sprite:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->hashCode()I

    move-result v2

    :goto_0
    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchRow;->caught:Z

    invoke-static {v2}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v2

    add-int/2addr v1, v2

    return v1
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchRow;->name:Ljava/lang/String;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchRow;->details:Ljava/lang/String;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchRow;->sprite:Landroid/graphics/Bitmap;

    iget-boolean v3, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchRow;->caught:Z

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "PossibleCatchRow(name="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ", details="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", sprite="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", caught="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
