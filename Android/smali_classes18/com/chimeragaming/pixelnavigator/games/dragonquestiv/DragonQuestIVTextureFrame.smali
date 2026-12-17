.class public final Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureFrame;
.super Ljava/lang/Object;
.source "DragonQuestIVTextureFrame.java"


# instance fields
.field public final frames:I

.field public final header:J

.field public final index:I

.field public final phase:I

.field public final running:Z


# direct methods
.method constructor <init>(IIIJZ)V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureFrame;->index:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureFrame;->phase:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureFrame;->frames:I

    iput-wide p4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureFrame;->header:J

    iput-boolean p6, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureFrame;->running:Z

    return-void
.end method

.method public static decode([BI)Ljava/util/List;
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BI)",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureFrame;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 9
    move-object/from16 v0, p0

    move/from16 v1, p1

    if-ltz v1, :cond_5

    const/16 v2, 0x1000

    if-gt v1, v2, :cond_5

    array-length v2, v0

    mul-int/lit8 v3, v1, 0x24

    if-ne v2, v3, :cond_5

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 10
    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-ge v5, v1, :cond_4

    mul-int/lit8 v6, v5, 0x24

    add-int/lit8 v7, v6, 0x20

    invoke-static {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->integer([BI)I

    move-result v7

    if-nez v7, :cond_0

    goto :goto_2

    :cond_0
    add-int/lit8 v7, v6, 0x4

    invoke-static {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->word([BI)J

    move-result-wide v12

    add-int/lit8 v7, v6, 0x8

    invoke-static {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->word([BI)J

    move-result-wide v7

    add-int/lit8 v9, v6, 0x14

    invoke-static {v0, v9}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->half([BI)I

    move-result v11

    add-int/lit8 v9, v6, 0x16

    invoke-static {v0, v9}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->half([BI)I

    move-result v10

    add-int/lit8 v6, v6, 0x18

    invoke-static {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->integer([BI)I

    move-result v6

    ushr-int/lit8 v9, v6, 0x10

    and-int/lit16 v9, v9, 0x1fff

    .line 11
    const/high16 v14, 0x20000000

    and-int/2addr v14, v6

    if-eqz v14, :cond_1

    goto :goto_2

    .line 12
    :cond_1
    const/4 v14, 0x1

    if-lt v11, v14, :cond_3

    if-ge v10, v11, :cond_3

    const/16 v15, 0xc

    invoke-static {v12, v13, v15}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->pointer(JI)Z

    move-result v15

    if-eqz v15, :cond_3

    mul-int/lit8 v15, v11, 0x8

    invoke-static {v7, v8, v15}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->pointer(JI)Z

    move-result v15

    if-eqz v15, :cond_3

    const-wide/16 v15, 0xc

    add-long/2addr v15, v12

    cmp-long v7, v7, v15

    if-nez v7, :cond_3

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v3, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 13
    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureFrame;

    const/high16 v8, 0x40000000    # 2.0f

    and-int/2addr v6, v8

    if-eqz v6, :cond_2

    goto :goto_1

    :cond_2
    move v14, v4

    :goto_1
    move-object v8, v7

    invoke-direct/range {v8 .. v14}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureFrame;-><init>(IIIJZ)V

    invoke-interface {v2, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 10
    :goto_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 12
    :cond_3
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Native texture control identity"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 14
    :cond_4
    invoke-static {v2}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 9
    :cond_5
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Native texture control bounds"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
