.class final Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Change;
.super Ljava/lang/Object;
.source "TreJohtoRamActions.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;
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

    .line 115
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Change;->at:J

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Change;->before:[B

    invoke-virtual {p3}, [B->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Change;->after:[B

    return-void
.end method


# virtual methods
.method changed()Z
    .locals 2

    .line 116
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Change;->before:[B

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Change;->after:[B

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method
