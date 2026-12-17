.class Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$1;
.super Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;
.source "CrystalAwakeningTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView;)V
    .locals 0

    .line 59
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView;

    invoke-direct {p0}, Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScale(Landroid/view/ScaleGestureDetector;)Z
    .locals 2

    .line 60
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView;->access$000(Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView;)F

    move-result v1

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getScaleFactor()F

    move-result p1

    mul-float/2addr v1, p1

    const/high16 p1, 0x41800000    # 16.0f

    invoke-static {p1, v1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView;->access$002(Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView;F)F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView;->invalidate()V

    const/4 p1, 0x1

    return p1
.end method
