.class public final Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$Frame;
.super Ljava/lang/Object;
.source "TreJohtoMapAtlas.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Frame"
.end annotation


# instance fields
.field private final atlas:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;

.field private final bitmap:Landroid/graphics/Bitmap;

.field private final originX:I

.field private final originY:I


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;Landroid/graphics/Bitmap;II)V
    .locals 0

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 77
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$Frame;->atlas:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;

    .line 78
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$Frame;->bitmap:Landroid/graphics/Bitmap;

    .line 79
    iput p3, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$Frame;->originX:I

    .line 80
    iput p4, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$Frame;->originY:I

    .line 81
    return-void
.end method

.method static synthetic access$000(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$Frame;)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$Frame;->atlas:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;

    return-object p0
.end method

.method static synthetic access$100(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$Frame;)Landroid/graphics/Bitmap;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$Frame;->bitmap:Landroid/graphics/Bitmap;

    return-object p0
.end method


# virtual methods
.method public getBitmap()Landroid/graphics/Bitmap;
    .locals 1

    .line 83
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$Frame;->bitmap:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public getOriginX()I
    .locals 1

    .line 85
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$Frame;->originX:I

    return v0
.end method

.method public getOriginY()I
    .locals 1

    .line 86
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$Frame;->originY:I

    return v0
.end method
