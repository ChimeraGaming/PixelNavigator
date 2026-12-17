.class final Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$BaseMap;
.super Ljava/lang/Object;
.source "FinalFantasyIVAtlas.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "BaseMap"
.end annotation


# instance fields
.field final chests:Lorg/json/JSONArray;

.field final foreground:Landroid/graphics/Bitmap;

.field final id:I

.field final layerCount:I

.field final layout:[B

.field final metadata:Lorg/json/JSONObject;

.field final terrain:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(ILorg/json/JSONObject;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;[BILorg/json/JSONArray;)V
    .locals 0

    .line 232
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$BaseMap;->id:I

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$BaseMap;->metadata:Lorg/json/JSONObject;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$BaseMap;->terrain:Landroid/graphics/Bitmap;

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$BaseMap;->foreground:Landroid/graphics/Bitmap;

    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$BaseMap;->layout:[B

    iput p6, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$BaseMap;->layerCount:I

    iput-object p7, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$BaseMap;->chests:Lorg/json/JSONArray;

    return-void
.end method
