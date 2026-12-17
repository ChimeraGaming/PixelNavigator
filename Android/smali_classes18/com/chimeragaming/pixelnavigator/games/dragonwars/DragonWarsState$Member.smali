.class public final Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Member;
.super Ljava/lang/Object;
.source "DragonWarsState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Member"
.end annotation


# instance fields
.field public final gold:I

.field public final hp:I

.field public final kind:I

.field public final maxHp:I

.field public final maxMp:I

.field public final mp:I

.field public final name:Ljava/lang/String;

.field public final slot:I

.field public final status:I


# direct methods
.method constructor <init>([BI)V
    .locals 4

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Member;->slot:I

    mul-int/lit8 p2, p2, 0x60

    add-int/lit16 p2, p2, 0x100

    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->u([BI)I

    move-result v0

    and-int/lit8 v0, v0, 0x7

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Member;->kind:I

    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->u([BI)I

    move-result v0

    and-int/lit16 v0, v0, 0xf8

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Member;->status:I

    add-int/lit8 v0, p2, 0x1

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->word([BI)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Member;->hp:I

    add-int/lit8 v0, p2, 0x10

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->word([BI)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Member;->maxHp:I

    add-int/lit8 v0, p2, 0x5

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->word([BI)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Member;->mp:I

    add-int/lit8 v0, p2, 0xf

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->u([BI)I

    move-result v0

    mul-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Member;->maxMp:I

    add-int/lit8 v0, p2, 0x7

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->word([BI)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Member;->gold:I

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x8

    if-ge v1, v2, :cond_1

    add-int/lit8 v2, p2, 0x58

    add-int/2addr v2, v1

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->u([BI)I

    move-result v2

    const/16 v3, 0xff

    if-ne v2, v3, :cond_0

    goto :goto_1

    :cond_0
    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeText;->glyph(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Member;->name:Ljava/lang/String;

    return-void
.end method
