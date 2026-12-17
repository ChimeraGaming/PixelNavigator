.class public final Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicRewards;
.super Ljava/lang/Object;
.source "MightMagicRewards.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicRewards$Reward;
    }
.end annotation


# static fields
.field private static final SOURCE:[Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicRewards$Reward;


# direct methods
.method static constructor <clinit>()V
    .locals 16

    .line 11
    const/4 v0, 0x2

    new-array v0, v0, [Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicRewards$Reward;

    new-instance v8, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicRewards$Reward;

    const-string v6, "VELLUM SCROLL"

    const/4 v7, 0x0

    const/4 v2, 0x6

    const/4 v3, 0x1

    const/4 v4, 0x2

    const/16 v5, 0xe7

    move-object v1, v8

    invoke-direct/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicRewards$Reward;-><init>(IIIILjava/lang/String;Z)V

    const/4 v1, 0x0

    aput-object v8, v0, v1

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicRewards$Reward;

    const-string v14, "MAP OF DESERT"

    const/4 v15, 0x1

    const/16 v10, 0x19

    const/4 v11, 0x6

    const/16 v12, 0xe

    const/16 v13, 0xf2

    move-object v9, v1

    invoke-direct/range {v9 .. v15}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicRewards$Reward;-><init>(IIIILjava/lang/String;Z)V

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicRewards;->SOURCE:[Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicRewards$Reward;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static remaining(Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;)Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicRewards$Reward;
    .locals 5

    .line 12
    if-eqz p0, :cond_1

    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicRewards;->SOURCE:[Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicRewards$Reward;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-virtual {v3, p0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicRewards$Reward;->remaining(Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;)Z

    move-result v4

    if-eqz v4, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method
