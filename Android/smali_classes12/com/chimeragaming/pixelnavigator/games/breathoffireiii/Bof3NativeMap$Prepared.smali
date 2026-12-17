.class final Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Prepared;
.super Ljava/lang/Object;
.source "Bof3NativeMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Prepared"
.end annotation


# instance fields
.field final field:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;

.field final figures:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Figure;",
            ">;"
        }
    .end annotation
.end field

.field final picture:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Figure;",
            ">;)V"
        }
    .end annotation

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Prepared;->picture:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Prepared;->field:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Prepared;->figures:Ljava/util/List;

    .line 38
    return-void
.end method
