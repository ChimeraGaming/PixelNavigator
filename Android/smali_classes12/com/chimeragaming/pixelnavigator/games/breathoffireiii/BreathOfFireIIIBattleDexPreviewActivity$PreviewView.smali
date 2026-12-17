.class final Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexPreviewActivity$PreviewView;
.super Landroid/view/View;
.source "BreathOfFireIIIBattleDexPreviewActivity.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexPreviewActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "PreviewView"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nBreathOfFireIIIBattleDexPreviewActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 BreathOfFireIIIBattleDexPreviewActivity.kt\ncom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexPreviewActivity$PreviewView\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,50:1\n1#2:51\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0082\u0004\u0018\u00002\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0010\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\rH\u0014R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000e"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexPreviewActivity$PreviewView;",
        "Landroid/view/View;",
        "<init>",
        "(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexPreviewActivity;)V",
        "panel",
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexPanel;",
        "paint",
        "Landroid/graphics/Paint;",
        "eyeGoo",
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexEntry;",
        "onDraw",
        "",
        "canvas",
        "Landroid/graphics/Canvas;",
        "app_debug"
    }
    k = 0x1
    mv = {
        0x2,
        0x0,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private final eyeGoo:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexEntry;

.field private final paint:Landroid/graphics/Paint;

.field private final panel:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexPanel;

.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexPreviewActivity;


# direct methods
.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexPreviewActivity;)V
    .locals 21
    .param p1, "this$0"    # Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexPreviewActivity;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 24
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexPreviewActivity$PreviewView;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexPreviewActivity;

    move-object v0, v2

    check-cast v0, Landroid/content/Context;

    invoke-direct {v1, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 25
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexPanel;

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexPreviewActivity$PreviewView;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexPreviewActivity;

    check-cast v3, Landroid/content/Context;

    invoke-direct {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexPanel;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexPreviewActivity$PreviewView;->panel:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexPanel;

    .line 26
    new-instance v0, Landroid/graphics/Paint;

    const/4 v3, 0x1

    invoke-direct {v0, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexPreviewActivity$PreviewView;->paint:Landroid/graphics/Paint;

    .line 27
    nop

    .line 28
    nop

    .line 29
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexPreviewActivity$PreviewView;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexPreviewActivity;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexPreviewActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v3, "games/breath_of_fire_iii/battle_dex/enemies/eye_goo.png"

    invoke-virtual {v0, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Ljava/io/Closeable;

    .line 30
    :try_start_0
    move-object v0, v3

    check-cast v0, Ljava/io/InputStream;

    .line 51
    .local v0, "p0":Ljava/io/InputStream;
    const/4 v4, 0x0

    .local v4, "$i$f$eyeGoo$stub_for_inlining":I
    const/4 v5, 0x0

    .line 30
    .local v5, "$i$a$-use-BreathOfFireIIIBattleDexPreviewActivity$PreviewView$eyeGoo$1":I
    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .end local v0    # "p0":Ljava/io/InputStream;
    .end local v4    # "$i$f$eyeGoo$stub_for_inlining":I
    .end local v5    # "$i$a$-use-BreathOfFireIIIBattleDexPreviewActivity$PreviewView$eyeGoo$1":I
    const/4 v0, 0x0

    invoke-static {v3, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 31
    nop

    .line 32
    nop

    .line 33
    nop

    .line 34
    nop

    .line 35
    nop

    .line 36
    nop

    .line 37
    nop

    .line 38
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIDrop;

    const-string v3, "Vitamin"

    const/high16 v4, 0x3fc80000    # 1.5625f

    invoke-direct {v0, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIDrop;-><init>(Ljava/lang/String;F)V

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v16

    .line 39
    nop

    .line 40
    nop

    .line 41
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIDrop;

    const-string v3, "Healing Herb"

    const/high16 v4, 0x41480000    # 12.5f

    invoke-direct {v0, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIDrop;-><init>(Ljava/lang/String;F)V

    .line 42
    const-string v3, "Snooze"

    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v20

    .line 27
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexEntry;

    const-string v7, "Eye Goo"

    const/4 v9, 0x4

    const/16 v10, 0xc

    const/16 v11, 0xc

    const/16 v12, 0xe

    const/4 v13, 0x7

    const/4 v14, 0x4

    const/4 v15, 0x1

    const/16 v17, 0x2

    const/16 v18, 0x2

    move-object v6, v3

    move-object/from16 v19, v0

    invoke-direct/range {v6 .. v20}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexEntry;-><init>(Ljava/lang/String;Landroid/graphics/Bitmap;IIIIIIILjava/util/List;IILcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIDrop;Ljava/util/List;)V

    iput-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexPreviewActivity$PreviewView;->eyeGoo:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexEntry;

    .line 24
    return-void

    .line 30
    :catchall_0
    move-exception v0

    move-object v4, v0

    .end local p1    # "this$0":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexPreviewActivity;
    :try_start_1
    throw v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .restart local p1    # "this$0":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexPreviewActivity;
    :catchall_1
    move-exception v0

    move-object v5, v0

    invoke-static {v3, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v5
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 11
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    const-string v0, "canvas"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 46
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexPreviewActivity$PreviewView;->panel:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexPanel;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexPreviewActivity$PreviewView;->paint:Landroid/graphics/Paint;

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexPreviewActivity$PreviewView;->eyeGoo:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexEntry;

    const/16 v9, 0x78

    const/4 v10, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v2, p1

    invoke-static/range {v1 .. v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexPanel;->draw$default(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexPanel;Landroid/graphics/Canvas;Landroid/graphics/Paint;Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexEntry;Ljava/util/List;Ljava/util/List;IIILjava/lang/Object;)V

    .line 47
    return-void
.end method
