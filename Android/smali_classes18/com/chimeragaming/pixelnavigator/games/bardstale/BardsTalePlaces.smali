.class public final Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTalePlaces;
.super Ljava/lang/Object;
.source "BardsTalePlaces.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTalePlaces$Place;
    }
.end annotation


# static fields
.field public static final SOURCE:[Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTalePlaces$Place;


# direct methods
.method static constructor <clinit>()V
    .locals 16

    .line 10
    const/16 v0, 0x8

    new-array v0, v0, [Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTalePlaces$Place;

    new-instance v8, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTalePlaces$Place;

    const-string v6, "GL"

    const-string v7, "Adventurers\' Guild"

    const/4 v2, 0x0

    const/4 v3, 0x5

    const/16 v4, 0xd

    const/16 v5, 0x8

    move-object v1, v8

    invoke-direct/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTalePlaces$Place;-><init>(IIIILjava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x0

    aput-object v8, v0, v1

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTalePlaces$Place;

    const-string v14, "TV"

    const-string v15, "Scarlet Bard"

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/16 v12, 0xe

    const/16 v13, 0x9

    move-object v9, v1

    invoke-direct/range {v9 .. v15}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTalePlaces$Place;-><init>(IIIILjava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x1

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTalePlaces$Place;

    const-string v8, "TV"

    const-string v9, "Dragonbreath"

    const/4 v4, 0x0

    const/4 v5, 0x4

    const/4 v6, 0x3

    const/16 v7, 0x9

    move-object v3, v1

    invoke-direct/range {v3 .. v9}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTalePlaces$Place;-><init>(IIIILjava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x2

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTalePlaces$Place;

    const-string v8, "TV"

    const-string v9, "Archmage Inn"

    const/16 v5, 0xd

    const/4 v6, 0x5

    move-object v3, v1

    invoke-direct/range {v3 .. v9}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTalePlaces$Place;-><init>(IIIILjava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x3

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTalePlaces$Place;

    const-string v8, "TV"

    const-string v9, "Drawnblade"

    const/4 v5, 0x7

    const/16 v6, 0xd

    move-object v3, v1

    invoke-direct/range {v3 .. v9}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTalePlaces$Place;-><init>(IIIILjava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x4

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTalePlaces$Place;

    const-string v8, "RC"

    const-string v9, "Review Council"

    const/16 v5, 0xa

    const/16 v6, 0xe

    const/16 v7, 0x16

    move-object v3, v1

    invoke-direct/range {v3 .. v9}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTalePlaces$Place;-><init>(IIIILjava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x5

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTalePlaces$Place;

    const-string v8, "EQ"

    const-string v9, "Garth\'s Equipment Shoppe"

    const/4 v5, 0x6

    const/16 v6, 0xf

    const/16 v7, 0xf

    move-object v3, v1

    invoke-direct/range {v3 .. v9}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTalePlaces$Place;-><init>(IIIILjava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x6

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTalePlaces$Place;

    const-string v8, "TM"

    const-string v9, "Temple"

    const/16 v5, 0x8

    const/16 v7, 0xa

    move-object v3, v1

    invoke-direct/range {v3 .. v9}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTalePlaces$Place;-><init>(IIIILjava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x7

    aput-object v1, v0, v2

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTalePlaces;->SOURCE:[Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTalePlaces$Place;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
