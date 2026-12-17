.class public final Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput$Frame;
.super Ljava/lang/Object;
.source "CrystalNativeInput.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Frame"
.end annotation


# instance fields
.field public final attributes:[B

.field public final kind:I

.field public final lcdc:I

.field public final objects:[B

.field public final palettes:[B

.field public final pocket:I

.field public final tiles:[B

.field public final vram:[B

.field public final vram1:[B


# direct methods
.method constructor <init>([B[B[B[B[B[BIII)V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput$Frame;->tiles:[B

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput$Frame;->attributes:[B

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput$Frame;->vram:[B

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput$Frame;->objects:[B

    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput$Frame;->palettes:[B

    iput-object p6, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput$Frame;->vram1:[B

    iput p7, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput$Frame;->kind:I

    iput p8, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput$Frame;->pocket:I

    iput p9, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput$Frame;->lcdc:I

    return-void
.end method
