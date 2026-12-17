.class public final Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattle$Group;
.super Ljava/lang/Object;
.source "BardsTaleBattle.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattle;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Group"
.end annotation


# instance fields
.field public final hp:[I

.field public final id:I

.field public final index:I


# direct methods
.method constructor <init>(II[I)V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattle$Group;->index:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattle$Group;->id:I

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattle$Group;->hp:[I

    return-void
.end method


# virtual methods
.method public name()Ljava/lang/String;
    .locals 2

    .line 9
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattle;->NAMES:[Ljava/lang/String;

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattle$Group;->id:I

    aget-object v0, v0, v1

    return-object v0
.end method
