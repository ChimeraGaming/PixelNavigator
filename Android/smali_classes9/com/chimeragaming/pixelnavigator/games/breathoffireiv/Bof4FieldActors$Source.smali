.class final Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Source;
.super Ljava/lang/Object;
.source "Bof4FieldActors.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Source"
.end annotation


# instance fields
.field animations:[B

.field metadata:[B

.field palette:[B

.field props:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Prop;",
            ">;"
        }
    .end annotation
.end field

.field vram:[S


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, 0x80000

    new-array v0, v0, [S

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Source;->vram:[S

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Source;->props:Ljava/util/Map;

    return-void
.end method

.method synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$1;)V
    .locals 0

    .line 28
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Source;-><init>()V

    return-void
.end method
