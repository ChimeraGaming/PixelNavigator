.class Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$1;
.super Ljava/lang/Object;
.source "MonomythRamActions.java"

# interfaces
.implements Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$BatchMemory;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->clientMemory(Ljava/lang/Object;Z)Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Memory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$batchMethod:Ljava/lang/reflect/Method;

.field final synthetic val$client:Ljava/lang/Object;

.field final synthetic val$close:Ljava/lang/reflect/Method;

.field final synthetic val$owned:Z

.field final synthetic val$read:Ljava/lang/reflect/Method;

.field final synthetic val$write:Ljava/lang/reflect/Method;


# direct methods
.method constructor <init>(Ljava/lang/reflect/Method;Ljava/lang/Object;Ljava/lang/reflect/Method;Ljava/lang/reflect/Method;ZLjava/lang/reflect/Method;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 32
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$1;->val$read:Ljava/lang/reflect/Method;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$1;->val$client:Ljava/lang/Object;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$1;->val$batchMethod:Ljava/lang/reflect/Method;

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$1;->val$write:Ljava/lang/reflect/Method;

    iput-boolean p5, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$1;->val$owned:Z

    iput-object p6, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$1;->val$close:Ljava/lang/reflect/Method;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 3

    .line 34
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$1;->val$owned:Z

    if-eqz v0, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$1;->val$close:Ljava/lang/reflect/Method;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$1;->val$client:Ljava/lang/Object;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    :cond_0
    :goto_0
    return-void
.end method

.method public read(JI)[B
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 32
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$1;->val$read:Ljava/lang/reflect/Method;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$1;->val$client:Ljava/lang/Object;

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

.method public read([J[I)[[B
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 33
    array-length v0, p1

    new-array v1, v0, [[B

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$1;->val$batchMethod:Ljava/lang/reflect/Method;

    const/4 v3, 0x0

    if-nez v2, :cond_1

    :goto_0
    if-ge v3, v0, :cond_0

    aget-wide v4, p1, v3

    aget v2, p2, v3

    invoke-virtual {p0, v4, v5, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$1;->read(JI)[B

    move-result-object v2

    aput-object v2, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    return-object v1

    :cond_1
    const-string v0, "kotlin.Pair"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-class v2, Ljava/lang/Object;

    const-class v4, Ljava/lang/Object;

    filled-new-array {v2, v4}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    move v4, v3

    :goto_1
    array-length v5, p1

    if-ge v4, v5, :cond_2

    aget-wide v5, p1, v4

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    aget v6, p2, v4

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v5, v6}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_2
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$1;->val$batchMethod:Ljava/lang/reflect/Method;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$1;->val$client:Ljava/lang/Object;

    const-wide/16 v4, 0xfa

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    filled-new-array {v2, v4}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p2, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/Map;

    :goto_2
    array-length v0, p1

    if-ge v3, v0, :cond_4

    if-nez p2, :cond_3

    const/4 v0, 0x0

    goto :goto_3

    :cond_3
    aget-wide v4, p1, v3

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    :goto_3
    aput-object v0, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_4
    return-object v1
.end method

.method public write(J[B)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 34
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$1;->val$write:Ljava/lang/reflect/Method;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$1;->val$client:Ljava/lang/Object;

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

    const-string p2, "Game RAM update failed."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
