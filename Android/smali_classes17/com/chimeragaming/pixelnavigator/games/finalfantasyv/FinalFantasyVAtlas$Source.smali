.class final Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Source;
.super Ljava/lang/Object;
.source "FinalFantasyVAtlas.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Source"
.end annotation


# instance fields
.field final graphics:[B

.field final priority:[[B

.field final tiles:[[I


# direct methods
.method constructor <init>([B)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 170
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 169
    const/4 v0, 0x2

    new-array v1, v0, [I

    const/4 v2, 0x1

    const/16 v3, 0x400

    aput v3, v1, v2

    const/4 v4, 0x0

    const/4 v5, 0x3

    aput v5, v1, v4

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v6, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[I

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Source;->tiles:[[I

    new-array v1, v0, [I

    aput v3, v1, v2

    aput v5, v1, v4

    sget-object v6, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    invoke-static {v6, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[B

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Source;->priority:[[B

    .line 171
    array-length v1, p1

    const v6, 0x12604

    if-ne v1, v6, :cond_3

    aget-byte v1, p1, v4

    const/16 v6, 0x46

    if-ne v1, v6, :cond_3

    aget-byte v1, p1, v2

    const/16 v2, 0x56

    if-ne v1, v2, :cond_3

    aget-byte v0, p1, v0

    const/16 v1, 0x42

    if-ne v0, v1, :cond_3

    aget-byte v0, p1, v5

    const/16 v1, 0x47

    if-ne v0, v1, :cond_3

    .line 172
    const/4 v0, 0x4

    const v1, 0x10004

    invoke-static {p1, v0, v1}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Source;->graphics:[B

    .line 173
    const v0, 0x10204

    move v1, v4

    :goto_0
    if-ge v1, v5, :cond_1

    move v2, v4

    :goto_1
    if-ge v2, v3, :cond_0

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Source;->tiles:[[I

    aget-object v6, v6, v1

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result v7

    aput v7, v6, v2

    add-int/lit8 v0, v0, 0x2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 174
    :cond_1
    move v1, v4

    :goto_2
    if-ge v1, v5, :cond_2

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Source;->priority:[[B

    aget-object v2, v2, v1

    invoke-static {p1, v0, v2, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v0, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 175
    :cond_2
    return-void

    .line 171
    :cond_3
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Invalid native background source"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
