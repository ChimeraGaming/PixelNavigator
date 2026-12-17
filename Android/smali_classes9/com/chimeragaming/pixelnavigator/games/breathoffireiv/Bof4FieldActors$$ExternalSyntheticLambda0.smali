.class public final synthetic Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field public final synthetic f$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$State;

.field public final synthetic f$1:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$State;Ljava/lang/Object;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$$ExternalSyntheticLambda0;->f$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$State;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$$ExternalSyntheticLambda0;->f$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$State;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Object;

    check-cast p1, [I

    check-cast p2, [I

    invoke-static {v0, v1, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->lambda$drawOthers$0(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$State;Ljava/lang/Object;[I[I)I

    move-result p1

    return p1
.end method
