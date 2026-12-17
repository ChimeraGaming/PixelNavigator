.class public final Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Frame;
.super Ljava/lang/Object;
.source "DragonWarriorIIIBackgroundGraphics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Frame"
.end annotation


# instance fields
.field public final known:Z

.field public final overlays:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Overlay;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Overlay;",
            ">;)V"
        }
    .end annotation

    .line 135
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 136
    invoke-static {p1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Frame;->overlays:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Overlay;

    iget-boolean v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Overlay;->known:Z

    and-int/2addr v0, v1

    goto :goto_0

    :cond_0
    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Frame;->known:Z

    .line 137
    return-void
.end method


# virtual methods
.method public knownAt(II)Z
    .locals 3

    .line 139
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Frame;->overlays:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Overlay;

    iget-boolean v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Overlay;->known:Z

    if-nez v2, :cond_0

    invoke-virtual {v1, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Overlay;->contains(II)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 140
    :cond_1
    const/4 p1, 0x1

    return p1
.end method
