.class final synthetic Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$sceneReader$3$1;
.super Lkotlin/jvm/internal/FunctionReferenceImpl;
.source "FireRedTrackingView.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;-><init>(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1000
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/FunctionReferenceImpl;",
        "Lkotlin/jvm/functions/Function2<",
        "Ljava/lang/Integer;",
        "Ljava/lang/Boolean;",
        "Landroid/graphics/Bitmap;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x2,
        0x0,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/Object;)V
    .locals 7

    const-class v3, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader;

    const-string v5, "read(IZ)Landroid/graphics/Bitmap;"

    const/4 v6, 0x0

    const/4 v1, 0x2

    const-string v4, "read"

    move-object v0, p0

    move-object v2, p1

    invoke-direct/range {v0 .. v6}, Lkotlin/jvm/internal/FunctionReferenceImpl;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public final invoke(IZ)Landroid/graphics/Bitmap;
    .locals 1
    .param p1, "p0"    # I
    .param p2, "p1"    # Z

    .line 115
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$sceneReader$3$1;->receiver:Ljava/lang/Object;

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader;

    invoke-virtual {v0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader;->read(IZ)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .param p1, "p1"    # Ljava/lang/Object;
    .param p2, "p2"    # Ljava/lang/Object;

    .line 115
    move-object v0, p1

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    move-object v1, p2

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$sceneReader$3$1;->invoke(IZ)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method
