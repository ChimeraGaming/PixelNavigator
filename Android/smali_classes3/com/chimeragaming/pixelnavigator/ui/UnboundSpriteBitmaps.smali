.class public final Lcom/chimeragaming/pixelnavigator/ui/UnboundSpriteBitmaps;
.super Ljava/lang/Object;
.source "UnboundSpriteBitmaps.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/UnboundSpriteBitmaps$Key;
    }
.end annotation


# static fields
.field private static final CACHE:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Ljava/util/LinkedHashMap<",
            "Lcom/chimeragaming/pixelnavigator/ui/UnboundSpriteBitmaps$Key;",
            "Landroid/graphics/Bitmap;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 9
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundSpriteBitmaps$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundSpriteBitmaps$$ExternalSyntheticLambda0;-><init>()V

    .line 10
    invoke-static {v0}, Ljava/lang/ThreadLocal;->withInitial(Ljava/util/function/Supplier;)Ljava/lang/ThreadLocal;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundSpriteBitmaps;->CACHE:Ljava/lang/ThreadLocal;

    .line 9
    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static bitmap([III)Landroid/graphics/Bitmap;
    .locals 4

    .line 32
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundSpriteBitmaps;->CACHE:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/LinkedHashMap;

    .line 33
    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/UnboundSpriteBitmaps$Key;

    const/4 v2, 0x0

    invoke-direct {v1, p0, p1, p2, v2}, Lcom/chimeragaming/pixelnavigator/ui/UnboundSpriteBitmaps$Key;-><init>([IIIZ)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    .line 34
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-nez v2, :cond_0

    return-object v1

    .line 35
    :cond_0
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p0, p1, p2, v1}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 36
    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundSpriteBitmaps$Key;

    const/4 v3, 0x1

    invoke-direct {v2, p0, p1, p2, v3}, Lcom/chimeragaming/pixelnavigator/ui/UnboundSpriteBitmaps$Key;-><init>([IIIZ)V

    invoke-virtual {v0, v2, v1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 37
    :goto_0
    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->size()I

    move-result p0

    const/16 p1, 0x40

    if-le p0, p1, :cond_1

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 38
    :cond_1
    return-object v1
.end method

.method static synthetic lambda$static$0()Ljava/util/LinkedHashMap;
    .locals 4

    .line 10
    new-instance v0, Ljava/util/LinkedHashMap;

    const/high16 v1, 0x3f400000    # 0.75f

    const/4 v2, 0x1

    const/16 v3, 0x40

    invoke-direct {v0, v3, v1, v2}, Ljava/util/LinkedHashMap;-><init>(IFZ)V

    return-object v0
.end method
