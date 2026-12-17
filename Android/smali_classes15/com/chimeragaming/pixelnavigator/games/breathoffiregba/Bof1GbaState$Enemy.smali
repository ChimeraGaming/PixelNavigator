.class public final Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Enemy;
.super Ljava/lang/Object;
.source "Bof1GbaState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Enemy"
.end annotation


# instance fields
.field public final ap:I

.field public final defense:I

.field public final hp:I

.field public final id:I

.field public final level:I

.field public final maxAp:I

.field public final maxHp:I

.field public final name:Ljava/lang/String;

.field public final power:I

.field public final slot:I

.field public final speed:I


# direct methods
.method constructor <init>(IILjava/lang/String;IIIIIIII)V
    .locals 0

    .line 139
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 140
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Enemy;->id:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Enemy;->slot:I

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Enemy;->name:Ljava/lang/String;

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Enemy;->hp:I

    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Enemy;->maxHp:I

    iput p6, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Enemy;->ap:I

    iput p7, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Enemy;->maxAp:I

    .line 141
    iput p8, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Enemy;->level:I

    iput p9, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Enemy;->power:I

    iput p10, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Enemy;->defense:I

    iput p11, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Enemy;->speed:I

    .line 142
    return-void
.end method
