.class final Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldPartySprites$Sprite;
.super Ljava/lang/Object;
.source "Bof3FieldPartySprites.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldPartySprites;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Sprite"
.end annotation


# instance fields
.field final file:Ljava/lang/String;

.field final flip:Z

.field final originX:F

.field final originY:F


# direct methods
.method constructor <init>(Lorg/json/JSONObject;Z)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "file"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldPartySprites$Sprite;->file:Ljava/lang/String;

    const-string v0, "originX"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v0

    double-to-float v0, v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldPartySprites$Sprite;->originX:F

    const-string v0, "originY"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v0

    double-to-float p1, v0

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldPartySprites$Sprite;->originY:F

    iput-boolean p2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldPartySprites$Sprite;->flip:Z

    return-void
.end method
