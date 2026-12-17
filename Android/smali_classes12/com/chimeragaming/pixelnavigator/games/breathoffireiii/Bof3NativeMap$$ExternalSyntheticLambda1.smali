.class public final synthetic Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/ToDoubleFunction;


# instance fields
.field public final synthetic f$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;


# direct methods
.method public synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$$ExternalSyntheticLambda1;->f$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;

    return-void
.end method


# virtual methods
.method public final applyAsDouble(Ljava/lang/Object;)D
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$$ExternalSyntheticLambda1;->f$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;

    check-cast p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Figure;

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->lambda$drain$0(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Figure;)D

    move-result-wide v0

    return-wide v0
.end method
