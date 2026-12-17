.class final Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;
.super Ljava/lang/Object;
.source "UnboundRamActions.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Change"
.end annotation


# instance fields
.field final after:[B

.field final at:J

.field final before:[B

.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;JI)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 35
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->this$0:Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p2, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->at:J

    invoke-static {p1, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->access$000(Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;JI)[B

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->before:[B

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->before:[B

    invoke-virtual {p1}, [B->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->after:[B

    return-void
.end method


# virtual methods
.method changed()Z
    .locals 2

    .line 36
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->before:[B

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->after:[B

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method
