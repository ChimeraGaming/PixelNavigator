.class public final Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards;
.super Ljava/lang/Object;
.source "BardsTaleRewards.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards$Reward;
    }
.end annotation


# static fields
.field private static final SOURCE:[Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards$Reward;


# direct methods
.method static constructor <clinit>()V
    .locals 16

    .line 10
    const/4 v0, 0x6

    new-array v0, v0, [Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards$Reward;

    new-instance v8, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards$Reward;

    const/4 v6, 0x0

    const-string v7, "Hereticproof"

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/16 v4, 0x9

    const/16 v5, 0x58

    move-object v1, v8

    invoke-direct/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards$Reward;-><init>(IIIIILjava/lang/String;)V

    const/4 v1, 0x0

    aput-object v8, v0, v1

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards$Reward;

    const/4 v14, 0x0

    const-string v15, "CrystalEye"

    const/4 v10, 0x5

    const/4 v11, 0x4

    const/4 v12, 0x6

    const/16 v13, 0x37

    move-object v9, v1

    invoke-direct/range {v9 .. v15}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards$Reward;-><init>(IIIIILjava/lang/String;)V

    const/4 v2, 0x1

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards$Reward;

    const/4 v8, 0x0

    const-string v9, "Whitemantle"

    const/4 v4, 0x6

    const/4 v5, 0x5

    const/16 v6, 0xd

    const/16 v7, 0x3a

    move-object v3, v1

    invoke-direct/range {v3 .. v9}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards$Reward;-><init>(IIIIILjava/lang/String;)V

    const/4 v2, 0x2

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards$Reward;

    const-string v9, "CrystalFig."

    const/4 v4, 0x7

    const/16 v5, 0xf

    const/4 v6, 0x3

    const/16 v7, 0x39

    move-object v3, v1

    invoke-direct/range {v3 .. v9}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards$Reward;-><init>(IIIIILjava/lang/String;)V

    const/4 v2, 0x3

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards$Reward;

    const/16 v8, 0x37

    const-string v9, "CrystalKey"

    const/16 v4, 0x8

    const/4 v5, 0x7

    const/16 v6, 0x9

    const/16 v7, 0x36

    move-object v3, v1

    invoke-direct/range {v3 .. v9}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards$Reward;-><init>(IIIIILjava/lang/String;)V

    const/4 v2, 0x4

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards$Reward;

    const/4 v8, 0x0

    const-string v9, "Jadekey"

    const/16 v4, 0xa

    const/4 v5, 0x6

    const/4 v6, 0x7

    const/16 v7, 0x38

    move-object v3, v1

    invoke-direct/range {v3 .. v9}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards$Reward;-><init>(IIIIILjava/lang/String;)V

    const/4 v2, 0x5

    aput-object v1, v0, v2

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards;->SOURCE:[Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards$Reward;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static remaining(Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;)Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards$Reward;
    .locals 7

    .line 18
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards;->SOURCE:[Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards$Reward;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v1, v3

    iget v5, v4, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards$Reward;->level:I

    iget v6, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;->level:I

    if-ne v5, v6, :cond_1

    iget v5, v4, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards$Reward;->item:I

    invoke-virtual {p0, v5}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;->owns(I)Z

    move-result v5

    if-nez v5, :cond_1

    return-object v4

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method
