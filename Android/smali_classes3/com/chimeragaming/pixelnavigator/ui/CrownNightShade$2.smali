.class Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$2;
.super Ljava/lang/Object;
.source "CrownNightShade.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade;->bitmap(Landroid/view/View;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$current:Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$Snapshot;

.field final synthetic val$next:Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$Prepared;

.field final synthetic val$source:Landroid/graphics/Bitmap;

.field final synthetic val$view:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/graphics/Bitmap;Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$Snapshot;Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$Prepared;Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 177
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$2;->val$source:Landroid/graphics/Bitmap;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$2;->val$current:Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$Snapshot;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$2;->val$next:Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$Prepared;

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$2;->val$view:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 181
    :try_start_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$2;->val$source:Landroid/graphics/Bitmap;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$2;->val$current:Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$Snapshot;

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade;->access$000(Landroid/graphics/Bitmap;Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$Snapshot;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 185
    goto :goto_0

    .line 182
    :catch_0
    move-exception v0

    .line 183
    const-string v1, "CrownNightShade"

    const-string v2, "Could not recolor map"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 184
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$2;->val$source:Landroid/graphics/Bitmap;

    .line 186
    :goto_0
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade;->access$100()Ljava/util/Map;

    move-result-object v1

    monitor-enter v1

    .line 187
    :try_start_1
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade;->access$100()Ljava/util/Map;

    move-result-object v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$2;->val$source:Landroid/graphics/Bitmap;

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$2;->val$next:Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$Prepared;

    if-ne v2, v3, :cond_0

    .line 188
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$2;->val$next:Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$Prepared;

    iput-object v0, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$Prepared;->image:Landroid/graphics/Bitmap;

    .line 189
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$2;->val$next:Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$Prepared;

    const/4 v2, 0x0

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$Prepared;->previous:Landroid/graphics/Bitmap;

    .line 191
    :cond_0
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 192
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$2;->val$view:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->postInvalidate()V

    .line 193
    return-void

    .line 191
    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method
