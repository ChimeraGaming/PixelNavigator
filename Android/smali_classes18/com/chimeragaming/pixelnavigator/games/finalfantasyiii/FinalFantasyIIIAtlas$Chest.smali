.class public final Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$Chest;
.super Ljava/lang/Object;
.source "FinalFantasyIIIAtlas.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Chest"
.end annotation


# instance fields
.field public final collected:Z

.field public final id:I

.field public final itemId:I

.field public final label:Ljava/lang/String;

.field public final slot:I

.field public final tileX:I

.field public final tileY:I

.field public final x:I

.field public final y:I


# direct methods
.method constructor <init>(Lorg/json/JSONObject;Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 170
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 171
    const-string v0, "tileX"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$Chest;->tileX:I

    const-string v0, "tileY"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$Chest;->tileY:I

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$Chest;->tileX:I

    mul-int/lit8 v0, v0, 0x10

    add-int/lit8 v0, v0, 0x8

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$Chest;->x:I

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$Chest;->tileY:I

    mul-int/lit8 v0, v0, 0x10

    add-int/lit8 v0, v0, 0x8

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$Chest;->y:I

    const-string v0, "id"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$Chest;->id:I

    const-string v0, "slot"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$Chest;->slot:I

    const-string v0, "itemId"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$Chest;->itemId:I

    const-string v0, "label"

    const-string v1, "Treasure chest"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$Chest;->label:Ljava/lang/String;

    .line 172
    iget p1, p2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->worldId:I

    const/4 v0, 0x0

    if-nez p1, :cond_0

    move p1, v0

    goto :goto_0

    :cond_0
    const/16 p1, 0x20

    :goto_0
    add-int/lit8 p1, p1, 0x40

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$Chest;->id:I

    shr-int/lit8 v1, v1, 0x3

    add-int/2addr p1, v1

    iget-object p2, p2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->sram:[B

    invoke-static {p2, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->u([BI)I

    move-result p1

    iget p2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$Chest;->id:I

    and-int/lit8 p2, p2, 0x7

    const/4 v1, 0x1

    shl-int p2, v1, p2

    and-int/2addr p1, p2

    if-nez p1, :cond_1

    move v0, v1

    :cond_1
    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$Chest;->collected:Z

    .line 173
    return-void
.end method


# virtual methods
.method public pulse()Z
    .locals 1

    .line 174
    const/4 v0, 0x1

    return v0
.end method
