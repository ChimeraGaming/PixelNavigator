.class public final Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Member;
.super Ljava/lang/Object;
.source "Bof3NativeBattle.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Member"
.end annotation


# instance fields
.field public final level:I

.field public final name:Ljava/lang/String;

.field public final slot:I


# direct methods
.method constructor <init>(ILjava/lang/String;I)V
    .locals 0

    .line 191
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Member;->slot:I

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Member;->name:Ljava/lang/String;

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Member;->level:I

    return-void
.end method
