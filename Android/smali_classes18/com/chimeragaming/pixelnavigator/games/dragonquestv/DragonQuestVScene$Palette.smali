.class public final Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Palette;
.super Ljava/lang/Object;
.source "DragonQuestVScene.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Palette"
.end annotation


# instance fields
.field public final colors:I

.field public final height:I

.field public final index:Ljava/lang/String;

.field public final texture:Ljava/lang/String;

.field public final width:I


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;III)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 106
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "[0-9a-f]{64}"

    invoke-virtual {p1, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p2, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    if-lt p3, v0, :cond_1

    if-lt p4, v0, :cond_1

    const/16 v0, 0x1000

    if-gt p3, v0, :cond_1

    if-gt p4, v0, :cond_1

    const/16 v0, 0x10

    if-eq p5, v0, :cond_0

    const/16 v0, 0x100

    if-ne p5, v0, :cond_1

    :cond_0
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Palette;->texture:Ljava/lang/String;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Palette;->index:Ljava/lang/String;

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Palette;->width:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Palette;->height:I

    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Palette;->colors:I

    return-void

    :cond_1
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Native indexed palette binding"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
