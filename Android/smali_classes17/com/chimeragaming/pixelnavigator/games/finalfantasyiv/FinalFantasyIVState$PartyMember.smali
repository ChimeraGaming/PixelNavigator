.class public final Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$PartyMember;
.super Ljava/lang/Object;
.source "FinalFantasyIVState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "PartyMember"
.end annotation


# instance fields
.field public final characterId:I

.field public final hp:I

.field public final index:I

.field public final level:I

.field public final maxHp:I

.field public final maxMp:I

.field public final mp:I

.field public final slot:I

.field public final status:I


# direct methods
.method constructor <init>(IIIIIIIII)V
    .locals 0

    .line 277
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$PartyMember;->slot:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$PartyMember;->index:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$PartyMember;->characterId:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$PartyMember;->level:I

    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$PartyMember;->hp:I

    iput p6, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$PartyMember;->maxHp:I

    iput p7, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$PartyMember;->mp:I

    iput p8, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$PartyMember;->maxMp:I

    iput p9, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$PartyMember;->status:I

    return-void
.end method
