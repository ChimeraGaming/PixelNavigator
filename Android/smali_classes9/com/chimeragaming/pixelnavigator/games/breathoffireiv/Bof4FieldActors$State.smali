.class final Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$State;
.super Ljava/lang/Object;
.source "Bof4FieldActors.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "State"
.end annotation


# instance fields
.field final area:Ljava/lang/String;

.field final bank:[B

.field final npcs:[B

.field final palette:[B

.field final party:[B

.field final selected:I


# direct methods
.method constructor <init>(Ljava/lang/String;[B[B[B[BI)V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$State;->area:Ljava/lang/String;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$State;->npcs:[B

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$State;->party:[B

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$State;->palette:[B

    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$State;->bank:[B

    iput p6, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$State;->selected:I

    return-void
.end method
