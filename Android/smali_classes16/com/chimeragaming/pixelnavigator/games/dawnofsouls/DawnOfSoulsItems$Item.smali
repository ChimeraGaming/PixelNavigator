.class final Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems$Item;
.super Ljava/lang/Object;
.source "DawnOfSoulsItems.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Item"
.end annotation


# instance fields
.field final contents:J

.field final id:I

.field final kind:Ljava/lang/String;

.field final label:Ljava/lang/String;

.field final mode:I

.field final temporary:Z

.field final x:I

.field final y:I


# direct methods
.method constructor <init>(IIILjava/lang/String;JLjava/lang/String;)V
    .locals 10

    .line 123
    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move-object v4, p4

    move-wide v5, p5

    move-object/from16 v7, p7

    invoke-direct/range {v0 .. v9}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems$Item;-><init>(IIILjava/lang/String;JLjava/lang/String;ZI)V

    .line 124
    return-void
.end method

.method constructor <init>(IIILjava/lang/String;JLjava/lang/String;ZI)V
    .locals 0

    .line 125
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 126
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems$Item;->id:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems$Item;->x:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems$Item;->y:I

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems$Item;->kind:Ljava/lang/String;

    iput-wide p5, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems$Item;->contents:J

    iput-object p7, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems$Item;->label:Ljava/lang/String;

    .line 127
    iput-boolean p8, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems$Item;->temporary:Z

    iput p9, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems$Item;->mode:I

    .line 128
    return-void
.end method
