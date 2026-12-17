.class public final Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Overlay;
.super Ljava/lang/Object;
.source "DragonWarriorIIIBackgroundGraphics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Overlay"
.end annotation


# instance fields
.field public final bank:I

.field public final data:[B

.field public final destination:I

.field public final known:Z

.field public final length:I


# direct methods
.method constructor <init>(III[B)V
    .locals 0

    .line 129
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Overlay;->bank:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Overlay;->destination:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Overlay;->length:I

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Overlay;->data:[B

    if-eqz p4, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Overlay;->known:Z

    return-void
.end method


# virtual methods
.method public contains(II)Z
    .locals 1

    .line 130
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Overlay;->bank:I

    if-ne v0, p1, :cond_0

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Overlay;->destination:I

    if-lt p2, p1, :cond_0

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Overlay;->destination:I

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Overlay;->length:I

    add-int/2addr p1, v0

    if-ge p2, p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
