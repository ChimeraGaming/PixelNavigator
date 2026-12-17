.class final Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;
.super Ljava/lang/Object;
.source "Legacy2TrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Art"
.end annotation


# instance fields
.field final file:Ljava/lang/String;

.field final height:I

.field final item:Z

.field visibleTop:I

.field final width:I

.field final x:I

.field final y:I


# direct methods
.method constructor <init>()V
    .locals 2

    .line 267
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 265
    const/4 v0, -0x1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;->visibleTop:I

    .line 267
    const-string v0, ""

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;->file:Ljava/lang/String;

    const/4 v0, 0x0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;->x:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;->y:I

    const/16 v1, 0x20

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;->width:I

    const/16 v1, 0x10

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;->height:I

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;->item:Z

    return-void
.end method

.method constructor <init>(Lorg/json/JSONObject;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 266
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 265
    const/4 v0, -0x1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;->visibleTop:I

    .line 266
    const-string v0, "file"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;->file:Ljava/lang/String;

    const-string v0, "x"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;->x:I

    const-string v0, "y"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;->y:I

    const-string v0, "width"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;->width:I

    const-string v0, "height"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;->height:I

    const-string v0, "kind"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "item"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;->item:Z

    return-void
.end method
