.class Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput$1;
.super Ljava/lang/Object;
.source "TreJohtoGameInput.java"

# interfaces
.implements Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput$Memory;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;

.field final synthetic val$batch:Ljava/lang/reflect/Method;

.field final synthetic val$client:Ljava/lang/Object;

.field final synthetic val$close:Ljava/lang/reflect/Method;

.field final synthetic val$pair:Ljava/lang/reflect/Constructor;

.field final synthetic val$read:Ljava/lang/reflect/Method;

.field final synthetic val$write:Ljava/lang/reflect/Method;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;Ljava/lang/reflect/Method;Ljava/lang/Object;Ljava/lang/reflect/Method;Ljava/lang/reflect/Constructor;Ljava/lang/reflect/Method;Ljava/lang/reflect/Method;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 65
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput$1;->this$0:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput$1;->val$read:Ljava/lang/reflect/Method;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput$1;->val$client:Ljava/lang/Object;

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput$1;->val$write:Ljava/lang/reflect/Method;

    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput$1;->val$pair:Ljava/lang/reflect/Constructor;

    iput-object p6, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput$1;->val$batch:Ljava/lang/reflect/Method;

    iput-object p7, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput$1;->val$close:Ljava/lang/reflect/Method;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 3

    .line 81
    :try_start_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput$1;->val$close:Ljava/lang/reflect/Method;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput$1;->val$client:Ljava/lang/Object;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 82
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

    .line 67
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput$1;->val$read:Ljava/lang/reflect/Method;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput$1;->val$client:Ljava/lang/Object;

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

.method public readBatch([J[I)Ljava/util/Map;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([J[I)",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "[B>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 75
    new-instance v0, Ljava/util/ArrayList;

    array-length v1, p1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 76
    const/4 v1, 0x0

    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_0

    .line 77
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput$1;->val$pair:Ljava/lang/reflect/Constructor;

    aget-wide v3, p1, v1

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    aget v4, p2, v1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v3, v4}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 76
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 78
    :cond_0
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput$1;->val$batch:Ljava/lang/reflect/Method;

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput$1;->val$client:Ljava/lang/Object;

    const-wide/16 v1, 0xfa

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    return-object p1
.end method

.method public write(J[B)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 70
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput$1;->val$write:Ljava/lang/reflect/Method;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput$1;->val$client:Ljava/lang/Object;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    filled-new-array {p1, p3}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v1, v2, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 72
    return-void

    .line 71
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Game input write failed."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
