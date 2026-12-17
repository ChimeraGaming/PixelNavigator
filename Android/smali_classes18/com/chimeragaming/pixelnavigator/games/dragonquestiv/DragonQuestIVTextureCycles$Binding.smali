.class final Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Binding;
.super Ljava/lang/Object;
.source "DragonQuestIVTextureCycles.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Binding"
.end annotation


# instance fields
.field final depth:I

.field final height:I

.field final palette:[B

.field final target:Ljava/lang/String;

.field final width:I

.field final x:I


# direct methods
.method constructor <init>(Ljava/lang/String;IIII[B)V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Binding;->target:Ljava/lang/String;

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Binding;->x:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Binding;->depth:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Binding;->width:I

    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Binding;->height:I

    iput-object p6, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Binding;->palette:[B

    return-void
.end method
