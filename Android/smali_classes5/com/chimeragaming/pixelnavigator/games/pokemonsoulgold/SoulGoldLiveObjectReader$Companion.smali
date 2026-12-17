.class final Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$Companion;
.super Ljava/lang/Object;
.source "SoulGoldLiveObjectReader.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\"\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\u0007\n\u0002\u0008\u0003\u0008\u0082\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003R\u0017\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008R\u000e\u0010\t\u001a\u00020\nX\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0006X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\u0006X\u0086T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\r"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$Companion;",
        "",
        "<init>",
        "()V",
        "SUPPORTED_ACTOR_WIDTHS",
        "",
        "",
        "getSUPPORTED_ACTOR_WIDTHS",
        "()Ljava/util/Set;",
        "MAX_ACTOR_MATCH_ERROR",
        "",
        "SCREEN_WIDTH",
        "SCREEN_HEIGHT",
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

    .line 293
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final getSUPPORTED_ACTOR_WIDTHS()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 294
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;->access$getSUPPORTED_ACTOR_WIDTHS$cp()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method
