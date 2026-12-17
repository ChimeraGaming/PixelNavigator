.class final Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Texture;
.super Ljava/lang/Object;
.source "DragonQuestIVScene.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Texture"
.end annotation


# instance fields
.field final height:I

.field final rgba:Ljava/nio/ByteBuffer;

.field final width:I


# direct methods
.method constructor <init>(IILjava/nio/ByteBuffer;)V
    .locals 0

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Texture;->width:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Texture;->height:I

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Texture;->rgba:Ljava/nio/ByteBuffer;

    return-void
.end method
