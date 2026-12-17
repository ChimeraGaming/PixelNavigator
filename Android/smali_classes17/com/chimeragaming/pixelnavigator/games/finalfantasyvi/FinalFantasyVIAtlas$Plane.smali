.class final Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Plane;
.super Ljava/lang/Object;
.source "FinalFantasyVIAtlas.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Plane"
.end annotation


# instance fields
.field final glyphs:[Z

.field final graphics:[B

.field final image:Landroid/graphics/Bitmap;

.field final palette:[B

.field final palettes:I

.field final pixels:[I


# direct methods
.method constructor <init>([ILandroid/graphics/Bitmap;[ZI[B[B)V
    .locals 0

    .line 189
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Plane;->pixels:[I

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Plane;->image:Landroid/graphics/Bitmap;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Plane;->glyphs:[Z

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Plane;->palettes:I

    invoke-virtual {p5}, [B->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Plane;->graphics:[B

    const/16 p1, 0x200

    invoke-static {p6, p1}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Plane;->palette:[B

    return-void
.end method


# virtual methods
.method matches([B[B)Z
    .locals 6

    .line 191
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Plane;->glyphs:[Z

    array-length v2, v2

    if-ge v1, v2, :cond_2

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Plane;->glyphs:[Z

    aget-boolean v2, v2, v1

    if-eqz v2, :cond_1

    mul-int/lit8 v2, v1, 0x20

    move v3, v2

    :goto_1
    add-int/lit8 v4, v2, 0x20

    if-ge v3, v4, :cond_1

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Plane;->graphics:[B

    aget-byte v4, v4, v3

    aget-byte v5, p1, v3

    if-eq v4, v5, :cond_0

    return v0

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 192
    :cond_2
    move p1, v0

    :goto_2
    const/16 v1, 0x10

    const/4 v2, 0x1

    if-ge p1, v1, :cond_5

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Plane;->palettes:I

    shl-int/2addr v2, p1

    and-int/2addr v1, v2

    if-eqz v1, :cond_4

    mul-int/lit8 v1, p1, 0x20

    move v2, v1

    :goto_3
    add-int/lit8 v3, v1, 0x20

    if-ge v2, v3, :cond_4

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Plane;->palette:[B

    aget-byte v3, v3, v2

    aget-byte v4, p2, v2

    if-eq v3, v4, :cond_3

    return v0

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_4
    add-int/lit8 p1, p1, 0x1

    goto :goto_2

    :cond_5
    return v2
.end method
