.class Lcom/chimeragaming/pixelnavigator/ui/UnboundStarterRepair$1;
.super Ljava/lang/Object;
.source "UnboundStarterRepair.java"

# interfaces
.implements Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Memory;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/ui/UnboundStarterRepair;->poll(Ljava/lang/Object;Z)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$client:Ljava/lang/Object;

.field final synthetic val$read:Ljava/lang/reflect/Method;

.field final synthetic val$write:Ljava/lang/reflect/Method;


# direct methods
.method constructor <init>(Ljava/lang/reflect/Method;Ljava/lang/Object;Ljava/lang/reflect/Method;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 26
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundStarterRepair$1;->val$read:Ljava/lang/reflect/Method;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundStarterRepair$1;->val$client:Ljava/lang/Object;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundStarterRepair$1;->val$write:Ljava/lang/reflect/Method;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 0

    .line 29
    return-void
.end method

.method public read(JI)[B
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 27
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundStarterRepair$1;->val$read:Ljava/lang/reflect/Method;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundStarterRepair$1;->val$client:Ljava/lang/Object;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    return-object p1
.end method

.method public write(J[B)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 28
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundStarterRepair$1;->val$write:Ljava/lang/reflect/Method;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundStarterRepair$1;->val$client:Ljava/lang/Object;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    filled-new-array {p1, p3}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v1, v2, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Starter update failed."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
