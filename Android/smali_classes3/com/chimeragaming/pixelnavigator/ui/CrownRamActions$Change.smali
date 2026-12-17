.class final Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Change;
.super Ljava/lang/Object;
.source "CrownRamActions.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Change"
.end annotation


# instance fields
.field final after:[B

.field final at:J

.field final before:[B


# direct methods
.method constructor <init>(J[B)V
    .locals 0

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Change;->at:J

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Change;->before:[B

    invoke-virtual {p3}, [B->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Change;->after:[B

    return-void
.end method
