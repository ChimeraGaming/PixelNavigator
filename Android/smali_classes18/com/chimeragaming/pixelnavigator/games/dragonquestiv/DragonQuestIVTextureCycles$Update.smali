.class final Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Update;
.super Ljava/lang/Object;
.source "DragonQuestIVTextureCycles.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Update"
.end annotation


# instance fields
.field final height:I

.field final rgba:Ljava/nio/ByteBuffer;

.field final target:Ljava/lang/String;

.field final width:I

.field final x:I

.field final y:I


# direct methods
.method constructor <init>(Ljava/lang/String;IIIILjava/nio/ByteBuffer;)V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Update;->target:Ljava/lang/String;

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Update;->x:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Update;->y:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Update;->width:I

    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Update;->height:I

    iput-object p6, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Update;->rgba:Ljava/nio/ByteBuffer;

    return-void
.end method
