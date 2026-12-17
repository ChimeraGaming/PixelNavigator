.class public final Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemoryStore$Actor;
.super Ljava/lang/Object;
.source "TreJohtoActorMemoryStore.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemoryStore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Actor"
.end annotation


# instance fields
.field public final flag:I

.field public final graphicsId:I

.field public final localId:I

.field public final png:[B

.field public final x:I

.field public final y:I


# direct methods
.method public constructor <init>(IIIII[B)V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemoryStore$Actor;->localId:I

    .line 35
    iput p2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemoryStore$Actor;->graphicsId:I

    .line 36
    iput p3, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemoryStore$Actor;->x:I

    .line 37
    iput p4, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemoryStore$Actor;->y:I

    .line 38
    iput p5, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemoryStore$Actor;->flag:I

    .line 39
    iput-object p6, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemoryStore$Actor;->png:[B

    .line 40
    return-void
.end method
