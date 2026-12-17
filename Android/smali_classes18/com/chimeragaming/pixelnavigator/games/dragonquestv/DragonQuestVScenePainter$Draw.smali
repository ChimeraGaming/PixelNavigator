.class final Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;
.super Ljava/lang/Object;
.source "DragonQuestVScenePainter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Draw"
.end annotation


# instance fields
.field additive:Z

.field animated:Ljava/nio/FloatBuffer;

.field dynamicTexture:I

.field frame:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Frame;

.field framebufferOnly:Z

.field height:I

.field indices:I

.field mesh:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;

.field palette:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPaletteIndices;

.field paletteSpec:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Palette;

.field part:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;

.field pixels:Ljava/nio/ByteBuffer;

.field subtractive:Z

.field texture:I

.field vertices:I

.field weights:[F

.field width:I


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$1;)V
    .locals 0

    .line 30
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;-><init>()V

    return-void
.end method
