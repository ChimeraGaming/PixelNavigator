.class public final Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents;
.super Ljava/lang/Object;
.source "BardsTaleEvents.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;
    }
.end annotation


# static fields
.field public static final SOURCE:[Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;


# direct methods
.method static constructor <clinit>()V
    .locals 24

    .line 11
    const/16 v0, 0x9f

    new-array v0, v0, [Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    new-instance v12, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v10, 0x2

    const/4 v11, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/16 v5, 0x15

    const-string v6, "stairs"

    const-string v7, "Stairs down"

    const-string v8, "D"

    const/4 v9, 0x2

    move-object v1, v12

    invoke-direct/range {v1 .. v11}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/4 v1, 0x0

    aput-object v12, v0, v1

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v22, 0x1

    const/16 v23, 0x0

    const/4 v14, 0x0

    const/16 v15, 0xe

    const/16 v16, 0xe

    const/16 v17, 0x12

    const-string v18, "stairs"

    const-string v19, "Stairs up"

    const-string v20, "U"

    const/16 v21, 0x9

    move-object v13, v1

    invoke-direct/range {v13 .. v23}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/4 v2, 0x1

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v12, 0x1

    const/16 v13, 0xe

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x5

    const-string v8, "stairs"

    const-string v9, "Stairs up"

    const-string v10, "U"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/4 v2, 0x2

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v12, -0x1

    const/4 v13, -0x1

    const/4 v5, 0x6

    const/4 v6, 0x5

    const/16 v7, 0x82

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    const/4 v11, -0x1

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/4 v2, 0x3

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v5, 0xe

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/4 v2, 0x4

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v5, 0xa

    const/16 v6, 0x8

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/4 v2, 0x5

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v5, 0x5

    const/16 v6, 0x9

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/4 v2, 0x6

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v5, 0xc

    const/16 v6, 0xb

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/4 v2, 0x7

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v5, 0x2

    const/16 v6, 0xe

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x8

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v5, 0x5

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x9

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v12, 0x0

    const/16 v13, 0xc

    const/4 v5, 0x1

    const/4 v7, 0x5

    const-string v8, "stairs"

    const-string v9, "Stairs down"

    const-string v10, "D"

    const/4 v11, 0x2

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0xa

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v12, -0x1

    const/4 v13, -0x1

    const/4 v4, 0x2

    const/4 v5, 0x4

    const/4 v6, 0x1

    const/16 v7, 0x82

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    const/4 v11, -0x1

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0xb

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v5, 0x2

    const/4 v6, 0x3

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0xc

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v5, 0x7

    const/4 v6, 0x6

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0xd

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v5, 0xd

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0xe

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v5, 0x0

    const/16 v6, 0x9

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0xf

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v5, 0x4

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x10

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v5, 0x2

    const/16 v6, 0xc

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x11

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v5, 0xe

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x12

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v5, 0xb

    const/16 v6, 0xf

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x13

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v12, 0x1

    const/16 v13, 0xd

    const/4 v5, 0x0

    const/16 v6, 0xb

    const/4 v7, 0x5

    const-string v8, "stairs"

    const-string v9, "Stairs up"

    const-string v10, "U"

    const/4 v11, 0x1

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x14

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v12, 0x2

    const/4 v13, 0x1

    const/4 v5, 0x1

    const/4 v6, 0x0

    const-string v8, "stairs"

    const-string v9, "Stairs up"

    const-string v10, "U"

    const/4 v11, 0x0

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x15

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v12, 0x6

    const/16 v13, 0x8

    const/4 v4, 0x3

    const/4 v5, 0x0

    const-string v8, "stairs"

    const-string v9, "Stairs up"

    const-string v10, "U"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x16

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v12, 0x9

    const/16 v13, 0xf

    const/16 v5, 0xa

    const/16 v6, 0xf

    const-string v8, "stairs"

    const-string v9, "Stairs down"

    const-string v10, "D"

    const/4 v11, 0x4

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x17

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v12, -0x1

    const/4 v13, -0x1

    const/16 v5, 0xd

    const/4 v6, 0x0

    const/16 v7, 0x82

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    const/4 v11, -0x1

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x18

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v5, 0x6

    const/4 v6, 0x3

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x19

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v5, 0x5

    const/4 v6, 0x4

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x1a

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v5, 0xc

    const/4 v6, 0x5

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x1b

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v6, 0x8

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x1c

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v5, 0x0

    const/16 v6, 0x9

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x1d

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v5, 0x2

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x1e

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v5, 0x8

    const/16 v6, 0xa

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x1f

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v5, 0x9

    const/16 v6, 0xd

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x20

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v5, 0x2

    const/16 v6, 0xe

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x21

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v5, 0xe

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x22

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v5, 0x4

    const/4 v6, 0x6

    const/16 v7, 0x98

    const-string v8, "encounter"

    const-string v9, "Fixed encounter"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x23

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v5, 0x6

    const-string v8, "encounter"

    const-string v9, "Fixed encounter"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x24

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v5, 0x4

    const/4 v6, 0x7

    const-string v8, "encounter"

    const-string v9, "Fixed encounter"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x25

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v5, 0x5

    const-string v8, "encounter"

    const-string v9, "Fixed encounter"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x26

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v6, 0x8

    const-string v8, "encounter"

    const-string v9, "Fixed encounter"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x27

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v4, 0x4

    const/4 v5, 0x6

    const/4 v6, 0x1

    const/16 v7, 0x82

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x28

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v5, 0xb

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x29

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v5, 0x8

    const/4 v6, 0x3

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x2a

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v5, 0x4

    const/4 v6, 0x5

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x2b

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v5, 0x9

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x2c

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v5, 0x7

    const/4 v6, 0x7

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x2d

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v5, 0x2

    const/16 v6, 0x9

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x2e

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v5, 0x9

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x2f

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v5, 0xc

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x30

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v5, 0x5

    const/16 v6, 0xe

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x31

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v5, 0xc

    const/16 v6, 0xf

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x32

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v12, 0xb

    const/16 v13, 0xf

    const/16 v5, 0xa

    const/4 v7, 0x5

    const-string v8, "stairs"

    const-string v9, "Stairs up"

    const-string v10, "U"

    const/4 v11, 0x3

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x33

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v12, 0x4

    const/16 v13, 0xc

    const/4 v5, 0x5

    const/16 v6, 0xc

    const-string v8, "stairs"

    const-string v9, "Stairs down"

    const-string v10, "D"

    const/4 v11, 0x5

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x34

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v12, 0x6

    const/4 v4, 0x5

    const-string v8, "stairs"

    const-string v9, "Stairs up"

    const-string v10, "U"

    const/4 v11, 0x4

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x35

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v13, 0x8

    const/4 v5, 0x1

    const/4 v6, 0x7

    const-string v8, "stairs"

    const-string v9, "Stairs up"

    const-string v10, "U"

    const/4 v11, 0x0

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x36

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v12, 0xb

    const/4 v13, 0x2

    const/4 v5, 0x0

    const/16 v6, 0xb

    const/4 v7, 0x4

    const-string v8, "teleport"

    const-string v9, "Teleport"

    const-string v10, "TP"

    const/4 v11, 0x5

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x37

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v5, 0x1

    const-string v8, "teleport"

    const-string v9, "Teleport"

    const-string v10, "TP"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x38

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v5, 0x3

    const-string v8, "teleport"

    const-string v9, "Teleport"

    const-string v10, "TP"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x39

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v5, 0x9

    const-string v8, "teleport"

    const-string v9, "Teleport"

    const-string v10, "TP"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x3a

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v6, 0x5

    const-string v8, "teleport"

    const-string v9, "Teleport"

    const-string v10, "TP"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x3b

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v12, 0x4

    const/4 v13, 0x1

    const/4 v5, 0x0

    const/16 v6, 0xd

    const-string v8, "teleport"

    const-string v9, "Teleport"

    const-string v10, "TP"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x3c

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v12, -0x1

    const/4 v13, -0x1

    const/4 v5, 0x4

    const/4 v6, 0x6

    const/16 v7, 0x9b

    const-string v8, "encounter"

    const-string v9, "Fixed encounter"

    const-string v10, "E"

    const/4 v11, -0x1

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x3d

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v4, 0x6

    const/4 v5, 0x0

    const/16 v6, 0x9

    const/16 v7, 0x82

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x3e

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v5, 0x3

    const/4 v6, 0x4

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x3f

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v5, 0x4

    const/4 v6, 0x2

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x40

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v6, 0x5

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x41

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v6, 0x9

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x42

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v5, 0x9

    const/4 v6, 0x3

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x43

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v6, 0x6

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x44

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v6, 0x8

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x45

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v6, 0xb

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x46

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v5, 0xb

    const/4 v6, 0x6

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x47

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v6, 0xd

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x48

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v5, 0xe

    const/16 v6, 0xa

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x49

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v5, 0x5

    const/16 v6, 0xd

    const/16 v7, 0x9c

    const-string v8, "encounter"

    const-string v9, "Fixed encounter"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x4a

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v12, 0xe

    const/4 v13, 0x2

    const/4 v5, 0x0

    const/4 v6, 0x4

    const/4 v7, 0x5

    const-string v8, "stairs"

    const-string v9, "Stairs down"

    const-string v10, "D"

    const/4 v11, 0x0

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x4b

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v12, 0xb

    const/16 v13, 0xc

    const/16 v5, 0xc

    const/16 v6, 0xc

    const-string v8, "stairs"

    const-string v9, "Stairs up"

    const-string v10, "U"

    const/4 v11, 0x7

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x4c

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v12, -0x1

    const/4 v13, -0x1

    const/4 v4, 0x7

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v7, 0x82

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    const/4 v11, -0x1

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x4d

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v6, 0x3

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x4e

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v6, 0xd

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x4f

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v5, 0x1

    const/4 v6, 0x6

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x50

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v5, 0x4

    const/4 v6, 0x0

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x51

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v5, 0x5

    const/4 v6, 0x6

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x52

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v6, 0xf

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x53

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v5, 0x6

    const/16 v6, 0xb

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x54

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v5, 0xb

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x55

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v5, 0xd

    const/4 v6, 0x2

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x56

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v6, 0x8

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x57

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v6, 0xf

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x58

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v5, 0xe

    const/4 v6, 0x6

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x59

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v6, 0xb

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x5a

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v5, 0xf

    const/16 v6, 0xe

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x5b

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v12, 0x2

    const/16 v13, 0xc

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x4

    const-string v8, "teleport"

    const-string v9, "Teleport"

    const-string v10, "TP"

    const/4 v11, 0x7

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x5c

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v5, 0x0

    const/16 v6, 0xf

    const-string v8, "teleport"

    const-string v9, "Teleport"

    const-string v10, "TP"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x5d

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v5, 0x8

    const/4 v6, 0x2

    const-string v8, "teleport"

    const-string v9, "Teleport"

    const-string v10, "TP"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x5e

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v6, 0x6

    const-string v8, "teleport"

    const-string v9, "Teleport"

    const-string v10, "TP"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x5f

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v6, 0xa

    const-string v8, "teleport"

    const-string v9, "Teleport"

    const-string v10, "TP"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x60

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v6, 0xe

    const-string v8, "teleport"

    const-string v9, "Teleport"

    const-string v10, "TP"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x61

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v5, 0xa

    const/4 v6, 0x2

    const-string v8, "teleport"

    const-string v9, "Teleport"

    const-string v10, "TP"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x62

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v6, 0x6

    const-string v8, "teleport"

    const-string v9, "Teleport"

    const-string v10, "TP"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x63

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v6, 0xa

    const-string v8, "teleport"

    const-string v9, "Teleport"

    const-string v10, "TP"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x64

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v6, 0xe

    const-string v8, "teleport"

    const-string v9, "Teleport"

    const-string v10, "TP"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x65

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v5, 0xf

    const/16 v6, 0xb

    const-string v8, "teleport"

    const-string v9, "Teleport"

    const-string v10, "TP"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x66

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v12, -0x1

    const/4 v13, -0x1

    const/4 v6, 0x0

    const/16 v7, 0x9f

    const-string v8, "encounter"

    const-string v9, "Fixed encounter"

    const-string v10, "E"

    const/4 v11, -0x1

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x67

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v12, 0xd

    const/16 v13, 0xc

    const/16 v5, 0xc

    const/16 v6, 0xc

    const/4 v7, 0x5

    const-string v8, "stairs"

    const-string v9, "Stairs down"

    const-string v10, "D"

    const/4 v11, 0x6

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x68

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v12, 0x2

    const/4 v13, 0x4

    const/4 v5, 0x2

    const/4 v6, 0x3

    const-string v8, "stairs"

    const-string v9, "Stairs up"

    const-string v10, "U"

    const/16 v11, 0x8

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x69

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v12, -0x1

    const/4 v13, -0x1

    const/16 v4, 0x8

    const/16 v6, 0xa

    const/16 v7, 0x82

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    const/4 v11, -0x1

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x6a

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v5, 0x4

    const/4 v6, 0x2

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x6b

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v5, 0x6

    const/16 v6, 0xc

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x6c

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v5, 0x8

    const/4 v6, 0x3

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x6d

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v6, 0xb

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x6e

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v5, 0xb

    const/4 v6, 0x2

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x6f

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v5, 0xa

    const/16 v6, 0xd

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x70

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v5, 0xd

    const/4 v6, 0x6

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x71

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v6, 0x9

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x72

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v12, 0x1

    const/4 v13, 0x5

    const/4 v5, 0x4

    const/4 v6, 0x3

    const/4 v7, 0x4

    const-string v8, "teleport"

    const-string v9, "Teleport"

    const-string v10, "TP"

    const/16 v11, 0x8

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x73

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v6, 0x8

    const-string v8, "teleport"

    const-string v9, "Teleport"

    const-string v10, "TP"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x74

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v5, 0x2

    const/16 v6, 0xb

    const-string v8, "teleport"

    const-string v9, "Teleport"

    const-string v10, "TP"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x75

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v5, 0x9

    const/4 v6, 0x6

    const-string v8, "teleport"

    const-string v9, "Teleport"

    const-string v10, "TP"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x76

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v5, 0x8

    const/16 v6, 0xa

    const-string v8, "teleport"

    const-string v9, "Teleport"

    const-string v10, "TP"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x77

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v12, -0x1

    const/4 v13, -0x1

    const/4 v5, 0x5

    const/16 v6, 0x8

    const/16 v7, 0xa1

    const-string v8, "encounter"

    const-string v9, "Fixed encounter"

    const-string v10, "E"

    const/4 v11, -0x1

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x78

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v12, 0x2

    const/4 v13, 0x2

    const/4 v5, 0x2

    const/4 v6, 0x3

    const/4 v7, 0x5

    const-string v8, "stairs"

    const-string v9, "Stairs down"

    const-string v10, "D"

    const/4 v11, 0x7

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x79

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v12, 0xe

    const/4 v5, 0x7

    const/16 v6, 0xc

    const-string v8, "stairs"

    const-string v9, "Stairs down"

    const-string v10, "D"

    const/4 v11, 0x0

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x7a

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v12, -0x1

    const/4 v13, -0x1

    const/16 v4, 0x9

    const/4 v5, 0x4

    const/16 v6, 0x8

    const/16 v7, 0x82

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    const/4 v11, -0x1

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x7b

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v5, 0x6

    const/4 v6, 0x4

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x7c

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v5, 0xe

    const/16 v6, 0x9

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x7d

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v12, 0xe

    const/16 v13, 0xd

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x5

    const-string v8, "stairs"

    const-string v9, "Stairs down"

    const-string v10, "D"

    const/4 v11, 0x0

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x7e

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v12, 0x5

    const/4 v13, 0x1

    const/4 v5, 0x6

    const/4 v6, 0x1

    const-string v8, "stairs"

    const-string v9, "Stairs up"

    const-string v10, "U"

    const/16 v11, 0xa

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x7f

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v12, -0x1

    const/4 v13, -0x1

    const/16 v4, 0xa

    const/4 v5, 0x3

    const/16 v6, 0x8

    const/16 v7, 0x82

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    const/4 v11, -0x1

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x80

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v5, 0x4

    const/4 v6, 0x5

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x81

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v5, 0x9

    const/4 v6, 0x4

    const-string v8, "encounter"

    const-string v9, "Encounter tile"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x82

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v12, 0x7

    const/4 v13, 0x1

    const/4 v5, 0x6

    const/4 v6, 0x1

    const/4 v7, 0x5

    const-string v8, "stairs"

    const-string v9, "Stairs down"

    const-string v10, "D"

    const/16 v11, 0x9

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x83

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v12, 0xe

    const/16 v13, 0xd

    const/16 v5, 0x9

    const/16 v6, 0x9

    const-string v8, "stairs"

    const-string v9, "Stairs down"

    const-string v10, "D"

    const/4 v11, 0x0

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x84

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v12, 0xd

    const/4 v13, 0x3

    const/16 v4, 0xb

    const/4 v5, 0x2

    const/4 v6, 0x3

    const/4 v7, 0x4

    const-string v8, "teleport"

    const-string v9, "Teleport"

    const-string v10, "TP"

    const/16 v11, 0xb

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x85

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v12, 0x0

    const/16 v13, 0xa

    const/16 v5, 0xb

    const/4 v6, 0x0

    const-string v8, "teleport"

    const-string v9, "Teleport"

    const-string v10, "TP"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x86

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v12, 0xd

    const/16 v13, 0xd

    const/4 v5, 0x2

    const/16 v6, 0xd

    const-string v8, "teleport"

    const-string v9, "Teleport"

    const-string v10, "TP"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x87

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v12, 0x4

    const/4 v13, 0x0

    const/4 v5, 0x4

    const/16 v6, 0xa

    const-string v8, "teleport"

    const-string v9, "Teleport"

    const-string v10, "TP"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x88

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v12, 0x0

    const/16 v13, 0x8

    const/16 v5, 0xb

    const-string v8, "teleport"

    const-string v9, "Teleport"

    const-string v10, "TP"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x89

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v12, 0xf

    const/4 v13, 0x7

    const/4 v5, 0x1

    const/4 v6, 0x3

    const-string v8, "teleport"

    const-string v9, "Teleport"

    const-string v10, "TP"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x8a

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v12, 0x0

    const/16 v13, 0xa

    const/4 v5, 0x5

    const/16 v6, 0xf

    const-string v8, "teleport"

    const-string v9, "Teleport"

    const-string v10, "TP"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x8b

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v12, 0x4

    const/4 v13, 0x0

    const/16 v5, 0xf

    const/4 v6, 0x0

    const-string v8, "teleport"

    const-string v9, "Teleport"

    const-string v10, "TP"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x8c

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v12, 0xd

    const/16 v13, 0x9

    const/16 v5, 0xe

    const/16 v6, 0x9

    const/16 v7, 0x23

    const-string v8, "teleport"

    const-string v9, "Teleport"

    const-string v10, "TP"

    const/16 v11, 0xc

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x8d

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v12, 0x2

    const/4 v13, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x5

    const-string v8, "stairs"

    const-string v9, "Stairs down"

    const-string v10, "D"

    const/4 v11, 0x0

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x8e

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v12, 0x1

    const/16 v13, 0x8

    const/16 v4, 0xc

    const/16 v5, 0xb

    const/16 v6, 0xa

    const/16 v7, 0x23

    const-string v8, "teleport"

    const-string v9, "Teleport"

    const-string v10, "TP"

    const/16 v11, 0xb

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x8f

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v12, 0xd

    const/16 v13, 0xc

    const/16 v5, 0xd

    const/16 v6, 0xd

    const-string v8, "teleport"

    const-string v9, "Teleport"

    const-string v10, "TP"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x90

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v12, 0x8

    const/4 v13, 0x7

    const/16 v5, 0x9

    const/4 v6, 0x7

    const/4 v7, 0x5

    const-string v8, "stairs"

    const-string v9, "Stairs up"

    const-string v10, "U"

    const/16 v11, 0xd

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x91

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v12, 0x2

    const/4 v13, 0x4

    const/16 v4, 0xd

    const/4 v5, 0x4

    const/4 v6, 0x3

    const/4 v7, 0x4

    const-string v8, "teleport"

    const-string v9, "Teleport"

    const-string v10, "TP"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x92

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v5, 0x7

    const/16 v6, 0xb

    const-string v8, "teleport"

    const-string v9, "Teleport"

    const-string v10, "TP"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x93

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v5, 0xd

    const-string v8, "teleport"

    const-string v9, "Teleport"

    const-string v10, "TP"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x94

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v5, 0xf

    const/16 v6, 0x8

    const-string v8, "teleport"

    const-string v9, "Teleport"

    const-string v10, "TP"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x95

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v12, 0xa

    const/4 v13, 0x7

    const/16 v5, 0x9

    const/4 v6, 0x7

    const/4 v7, 0x5

    const-string v8, "stairs"

    const-string v9, "Stairs down"

    const-string v10, "D"

    const/16 v11, 0xc

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x96

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v12, 0xc

    const/4 v13, 0x4

    const/16 v5, 0xb

    const/4 v6, 0x4

    const-string v8, "stairs"

    const-string v9, "Stairs up"

    const-string v10, "U"

    const/16 v11, 0xe

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x97

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v12, 0xe

    const/4 v13, 0x2

    const/16 v4, 0xe

    const/16 v5, 0xc

    const/16 v6, 0xe

    const/4 v7, 0x4

    const-string v8, "teleport"

    const-string v9, "Teleport"

    const-string v10, "TP"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x98

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v12, 0xb

    const/16 v13, 0xd

    const/4 v5, 0x3

    const/16 v6, 0x9

    const-string v8, "teleport"

    const-string v9, "Teleport"

    const-string v10, "TP"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x99

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v12, 0xa

    const/4 v13, 0x4

    const/16 v5, 0xb

    const/4 v6, 0x4

    const/4 v7, 0x5

    const-string v8, "stairs"

    const-string v9, "Stairs down"

    const-string v10, "D"

    const/16 v11, 0xd

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x9a

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v12, 0x4

    const/4 v13, 0x0

    const/4 v5, 0x3

    const/4 v6, 0x0

    const-string v8, "stairs"

    const-string v9, "Stairs up"

    const-string v10, "U"

    const/16 v11, 0xf

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x9b

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v12, -0x1

    const/4 v13, -0x1

    const/16 v4, 0xf

    const/4 v5, 0x6

    const/16 v6, 0xc

    const/16 v7, 0xa7

    const-string v8, "encounter"

    const-string v9, "Fixed encounter"

    const-string v10, "E"

    const/4 v11, -0x1

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x9c

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/16 v5, 0xe

    const/16 v7, 0x26

    const-string v8, "encounter"

    const-string v9, "Fixed encounter"

    const-string v10, "E"

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x9d

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    const/4 v12, 0x2

    const/4 v13, 0x0

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v7, 0x5

    const-string v8, "stairs"

    const-string v9, "Stairs down"

    const-string v10, "D"

    const/16 v11, 0xe

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/16 v2, 0x9e

    aput-object v1, v0, v2

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents;->SOURCE:[Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 172
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
