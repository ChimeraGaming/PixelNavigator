.class public final Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;
.super Ljava/lang/Object;
.source "DragonScript.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Node"
.end annotation


# instance fields
.field public final address:I

.field public final args:[I

.field public final branches:[I

.field public final next:I

.field public final opcode:I


# direct methods
.method constructor <init>(III[I[I)V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;->address:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;->opcode:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;->next:I

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;->args:[I

    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;->branches:[I

    return-void
.end method
