.class public final Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle$Enemy;
.super Ljava/lang/Object;
.source "MightMagicBattle.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Enemy"
.end annotation


# instance fields
.field public final condition:I

.field public final hp:I

.field public final id:I


# direct methods
.method constructor <init>(III)V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle$Enemy;->id:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle$Enemy;->hp:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle$Enemy;->condition:I

    return-void
.end method


# virtual methods
.method public condition()Ljava/lang/String;
    .locals 9

    .line 10
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle$Enemy;->condition:I

    if-nez v0, :cond_0

    const-string v0, ""

    return-object v0

    :cond_0
    const-string v7, "BL"

    const-string v8, "AF"

    const-string v1, "PA"

    const-string v2, "ST"

    const-string v3, "HE"

    const-string v4, "AS"

    const-string v5, "MI"

    const-string v6, "SI"

    filled-new-array/range {v1 .. v8}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/16 v3, 0x8

    if-ge v1, v3, :cond_2

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle$Enemy;->condition:I

    const/16 v4, 0x80

    shr-int/2addr v4, v1

    and-int/2addr v3, v4

    if-eqz v3, :cond_1

    move v2, v1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Status "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    aget-object v0, v0, v2

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public name()Ljava/lang/String;
    .locals 2

    .line 9
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle;->NAMES:[Ljava/lang/String;

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle$Enemy;->id:I

    aget-object v0, v0, v1

    return-object v0
.end method
