.class final Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$Session;
.super Ljava/lang/Object;
.source "CrystalAwakeningTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Session"
.end annotation


# instance fields
.field final actorCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field catalog:Lorg/json/JSONObject;

.field catchRow:Ljava/lang/reflect/Constructor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/reflect/Constructor<",
            "*>;"
        }
    .end annotation
.end field

.field catchTouch:Ljava/lang/reflect/Method;

.field catches:Ljava/lang/Object;

.field client:Ljava/lang/Object;

.field drawBattle:Ljava/lang/reflect/Method;

.field drawCatches:Ljava/lang/reflect/Method;

.field encounters:Lorg/json/JSONObject;

.field entry:Ljava/lang/reflect/Constructor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/reflect/Constructor<",
            "*>;"
        }
    .end annotation
.end field

.field header:[B

.field hideCatches:Ljava/lang/reflect/Method;

.field itemNames:Lorg/json/JSONObject;

.field itemPicture:Landroid/graphics/Bitmap;

.field lastBlocks:[B

.field lastField:Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$Frame;

.field lastGfx:[B

.field member:Ljava/lang/reflect/Constructor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/reflect/Constructor<",
            "*>;"
        }
    .end annotation
.end field

.field final monCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field panel:Ljava/lang/Object;

.field final previewWorker:Ljava/util/concurrent/ExecutorService;

.field read:Ljava/lang/reflect/Method;

.field runtime:Lorg/json/JSONObject;

.field final scenes:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$Scene;",
            ">;"
        }
    .end annotation
.end field

.field final species:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation
.end field

.field spriteColors:Lorg/json/JSONArray;

.field sprites:Lorg/json/JSONObject;

.field verifiedAt:J

.field final worker:Ljava/util/concurrent/ScheduledExecutorService;

.field write:Ljava/lang/reflect/Method;


# direct methods
.method constructor <init>()V
    .locals 1

    .line 417
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 418
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor()Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    .line 419
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$Session;->previewWorker:Ljava/util/concurrent/ExecutorService;

    .line 421
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$Session;->species:Ljava/util/Map;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$Session;->scenes:Ljava/util/Map;

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$Session;->actorCache:Ljava/util/Map;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$Session;->monCache:Ljava/util/Map;

    return-void
.end method
