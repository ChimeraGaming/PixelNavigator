.class final Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$Companion;
.super Ljava/lang/Object;
.source "GbaOverworldSceneReader.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\u0008\u0082\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003R\u000e\u0010\u0004\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u001c\u0010\u0006\u001a\u0004\u0018\u00010\u0007X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0008\u0010\t\"\u0004\u0008\n\u0010\u000b\u00a8\u0006\u000c"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$Companion;",
        "",
        "<init>",
        "()V",
        "MAX_FOLLOWER_EVENT_DELTA",
        "",
        "distantMarker",
        "Landroid/graphics/Bitmap;",
        "getDistantMarker",
        "()Landroid/graphics/Bitmap;",
        "setDistantMarker",
        "(Landroid/graphics/Bitmap;)V",
        "app_debug"
    }
    k = 0x1
    mv = {
        0x2,
        0x0,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 1029
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final getDistantMarker()Landroid/graphics/Bitmap;
    .locals 1

    .line 1031
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->access$getDistantMarker$cp()Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method public final setDistantMarker(Landroid/graphics/Bitmap;)V
    .locals 0
    .param p1, "<set-?>"    # Landroid/graphics/Bitmap;

    .line 1031
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->access$setDistantMarker$cp(Landroid/graphics/Bitmap;)V

    return-void
.end method
