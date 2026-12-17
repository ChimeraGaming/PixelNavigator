.class public final synthetic Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeText$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic$Hook;


# instance fields
.field public final synthetic f$0:Ljava/lang/StringBuilder;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/StringBuilder;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeText$$ExternalSyntheticLambda0;->f$0:Ljava/lang/StringBuilder;

    return-void
.end method


# virtual methods
.method public final before(Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;)Z
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeText$$ExternalSyntheticLambda0;->f$0:Ljava/lang/StringBuilder;

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeText;->lambda$text$0(Ljava/lang/StringBuilder;Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;)Z

    move-result p1

    return p1
.end method
