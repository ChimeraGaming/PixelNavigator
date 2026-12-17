.class final Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader$Companion;
.super Ljava/lang/Object;
.source "KingdomHeartsComLiveSpriteReader.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\t\n\u0002\u0008\u0004\n\u0002\u0010\u0008\n\u0002\u0008\u0004\n\u0002\u0010\u0011\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0008\u0082\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003R\u000e\u0010\u0004\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\nX\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\nX\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\nX\u0086T\u00a2\u0006\u0002\n\u0000R+\u0010\u000e\u001a\u001a\u0012\u0016\u0012\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\n0\u00100\u000f0\u000f\u00a2\u0006\n\n\u0002\u0010\u0013\u001a\u0004\u0008\u0011\u0010\u0012\u00a8\u0006\u0014"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader$Companion;",
        "",
        "<init>",
        "()V",
        "IO",
        "",
        "OBJ_PALETTE",
        "OBJ_VRAM",
        "OAM",
        "OBJ_VRAM_SIZE",
        "",
        "VRAM_CHUNK",
        "SCREEN_WIDTH",
        "SCREEN_HEIGHT",
        "DIMENSIONS",
        "",
        "Lkotlin/Pair;",
        "getDIMENSIONS",
        "()[[Lkotlin/Pair;",
        "[[Lkotlin/Pair;",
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

    .line 158
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final getDIMENSIONS()[[Lkotlin/Pair;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()[[",
            "Lkotlin/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 167
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader;->access$getDIMENSIONS$cp()[[Lkotlin/Pair;

    move-result-object v0

    return-object v0
.end method
