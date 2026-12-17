.class public final Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ItemTarget;
.super Ljava/lang/Object;
.source "TreJohtoMapAtlas.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ItemTarget"
.end annotation


# instance fields
.field private final itemId:I

.field private final kind:Ljava/lang/String;

.field private final name:Ljava/lang/String;

.field private final x:I

.field private final y:I


# direct methods
.method constructor <init>(IIILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 141
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 142
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ItemTarget;->x:I

    .line 143
    iput p2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ItemTarget;->y:I

    .line 144
    iput p3, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ItemTarget;->itemId:I

    .line 145
    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ItemTarget;->name:Ljava/lang/String;

    .line 146
    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ItemTarget;->kind:Ljava/lang/String;

    .line 147
    return-void
.end method


# virtual methods
.method public getItemId()I
    .locals 1

    .line 150
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ItemTarget;->itemId:I

    return v0
.end method

.method public getKind()Ljava/lang/String;
    .locals 1

    .line 148
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ItemTarget;->kind:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 149
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ItemTarget;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getX()I
    .locals 1

    .line 151
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ItemTarget;->x:I

    return v0
.end method

.method public getY()I
    .locals 1

    .line 152
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ItemTarget;->y:I

    return v0
.end method
