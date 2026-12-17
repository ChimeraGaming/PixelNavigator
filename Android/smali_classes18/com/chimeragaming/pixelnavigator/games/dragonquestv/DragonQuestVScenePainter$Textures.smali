.class public interface abstract Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Textures;
.super Ljava/lang/Object;
.source "DragonQuestVScenePainter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Textures"
.end annotation


# virtual methods
.method public abstract load(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public palette(Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPaletteIndices;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 12
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Native palette pixels unavailable"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
