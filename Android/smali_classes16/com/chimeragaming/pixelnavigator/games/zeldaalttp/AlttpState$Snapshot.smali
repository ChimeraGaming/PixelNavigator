.class public final Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;
.super Ljava/lang/Object;
.source "AlttpState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Snapshot"
.end annotation


# instance fields
.field public final actors:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Actor;",
            ">;"
        }
    .end annotation
.end field

.field public final area:I

.field public final cameraX:I

.field public final cameraY:I

.field public chestFlags:I

.field public final chestLocations:[I

.field public final indoors:Z

.field public final map:I

.field public final module:I

.field public final phase:I

.field public final riddle:I

.field public final room:I

.field public theme:I

.field public final x:I

.field public final y:I


# direct methods
.method constructor <init>(IZIIIIIIIIILjava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IZIIIIIIIII",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Actor;",
            ">;)V"
        }
    .end annotation

    .line 139
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 134
    const/4 v0, -0x1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;->theme:I

    .line 136
    const/4 v0, 0x6

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;->chestLocations:[I

    .line 140
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;->module:I

    iput-boolean p2, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;->indoors:Z

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;->room:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;->area:I

    .line 141
    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;->map:I

    iput p6, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;->x:I

    iput p7, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;->y:I

    iput p8, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;->cameraX:I

    iput p9, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;->cameraY:I

    .line 142
    iput p10, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;->phase:I

    iput p11, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;->riddle:I

    invoke-static {p12}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;->actors:Ljava/util/List;

    .line 143
    return-void
.end method


# virtual methods
.method public displayKey()Ljava/lang/String;
    .locals 2

    .line 145
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;->indoors:Z

    if-nez v0, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;->map:I

    const/16 v1, 0x80

    if-ge v0, v1, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "atlas:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;->map:I

    div-int/lit8 v1, v1, 0x40

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;->key()Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method public key()Ljava/lang/String;
    .locals 2

    .line 144
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;->indoors:Z

    if-eqz v1, :cond_0

    const-string v1, "room:"

    goto :goto_0

    :cond_0
    const-string v1, "world:"

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;->indoors:Z

    if-eqz v1, :cond_1

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;->room:I

    goto :goto_1

    :cond_1
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;->map:I

    :goto_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
