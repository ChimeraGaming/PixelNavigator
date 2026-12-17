.class final Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Group;
.super Ljava/lang/Object;
.source "DragonQuestIVScene.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Group"
.end annotation


# instance fields
.field final billboard:I

.field final blend:I

.field final count:I

.field final rawTexture:Z

.field final texture:I

.field final vertices:Ljava/nio/FloatBuffer;


# direct methods
.method constructor <init>(IIILjava/nio/FloatBuffer;)V
    .locals 7

    .line 43
    const/4 v5, -0x1

    const/4 v6, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move-object v4, p4

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Group;-><init>(IIILjava/nio/FloatBuffer;IZ)V

    return-void
.end method

.method constructor <init>(IIILjava/nio/FloatBuffer;IZ)V
    .locals 0

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Group;->texture:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Group;->billboard:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Group;->count:I

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Group;->vertices:Ljava/nio/FloatBuffer;

    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Group;->blend:I

    iput-boolean p6, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Group;->rawTexture:Z

    return-void
.end method
