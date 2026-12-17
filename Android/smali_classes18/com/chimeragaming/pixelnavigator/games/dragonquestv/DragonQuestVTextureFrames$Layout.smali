.class final Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Layout;
.super Ljava/lang/Object;
.source "DragonQuestVTextureFrames.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Layout"
.end annotation


# instance fields
.field buffers:[I

.field count:I

.field last:[Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Frame;

.field final materials:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field owner:I

.field records:I

.field sources:[Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Source;


# direct methods
.method constructor <init>()V
    .locals 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Layout;->materials:Ljava/util/Map;

    return-void
.end method
