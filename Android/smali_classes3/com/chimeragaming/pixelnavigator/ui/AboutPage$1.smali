.class Lcom/chimeragaming/pixelnavigator/ui/AboutPage$1;
.super Landroid/widget/ImageView;
.source "AboutPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/ui/AboutPage;-><init>(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View;Landroid/view/View;Landroid/view/View$OnClickListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/ui/AboutPage;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/ui/AboutPage;Landroid/content/Context;)V
    .locals 0

    .line 63
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage$1;->this$0:Lcom/chimeragaming/pixelnavigator/ui/AboutPage;

    invoke-direct {p0, p2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 6

    .line 66
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage$1;->this$0:Lcom/chimeragaming/pixelnavigator/ui/AboutPage;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->access$000(Lcom/chimeragaming/pixelnavigator/ui/AboutPage;)I

    move-result v0

    if-nez v0, :cond_0

    .line 67
    invoke-super {p0, p1}, Landroid/widget/ImageView;->onDraw(Landroid/graphics/Canvas;)V

    .line 68
    return-void

    .line 70
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage$1;->this$0:Lcom/chimeragaming/pixelnavigator/ui/AboutPage;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->access$100(Lcom/chimeragaming/pixelnavigator/ui/AboutPage;)F

    move-result v0

    const/high16 v1, 0x42d20000    # 105.0f

    mul-float/2addr v0, v1

    .line 71
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage$1;->this$0:Lcom/chimeragaming/pixelnavigator/ui/AboutPage;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->access$200(Lcom/chimeragaming/pixelnavigator/ui/AboutPage;)I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage$1;->this$0:Lcom/chimeragaming/pixelnavigator/ui/AboutPage;

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->access$100(Lcom/chimeragaming/pixelnavigator/ui/AboutPage;)F

    move-result v2

    mul-float/2addr v1, v2

    .line 72
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v2

    .line 73
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage$1;->getWidth()I

    move-result v3

    int-to-float v3, v3

    const/4 v4, 0x0

    invoke-virtual {p1, v4, v4, v3, v0}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 74
    invoke-super {p0, p1}, Landroid/widget/ImageView;->onDraw(Landroid/graphics/Canvas;)V

    .line 75
    invoke-virtual {p1, v2}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 76
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v2

    .line 77
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage$1;->this$0:Lcom/chimeragaming/pixelnavigator/ui/AboutPage;

    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->access$000(Lcom/chimeragaming/pixelnavigator/ui/AboutPage;)I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v3, v1

    .line 78
    add-float/2addr v0, v3

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage$1;->getWidth()I

    move-result v1

    int-to-float v1, v1

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage$1;->this$0:Lcom/chimeragaming/pixelnavigator/ui/AboutPage;

    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->access$000(Lcom/chimeragaming/pixelnavigator/ui/AboutPage;)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {p1, v4, v0, v1, v5}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 79
    invoke-virtual {p1, v4, v3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 80
    invoke-super {p0, p1}, Landroid/widget/ImageView;->onDraw(Landroid/graphics/Canvas;)V

    .line 81
    invoke-virtual {p1, v2}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 82
    return-void
.end method
