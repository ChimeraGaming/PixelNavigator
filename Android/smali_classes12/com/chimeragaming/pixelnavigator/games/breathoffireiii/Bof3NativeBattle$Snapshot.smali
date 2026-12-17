.class public final Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Snapshot;
.super Ljava/lang/Object;
.source "Bof3NativeBattle.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Snapshot"
.end annotation


# instance fields
.field public final area:I

.field public final enemies:[B

.field public final figures:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public final members:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Member;",
            ">;"
        }
    .end annotation
.end field

.field public final recipients:I

.field public final spriteBanks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "[B>;"
        }
    .end annotation
.end field

.field public totalExperience:I

.field public final x:F

.field public final y:F


# direct methods
.method constructor <init>([B[BLjava/util/List;ILjava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Member;",
            ">;I",
            "Ljava/util/List<",
            "[B>;)V"
        }
    .end annotation

    .line 153
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 147
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Snapshot;->figures:Ljava/util/Map;

    .line 154
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Snapshot;->enemies:[B

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Snapshot;->members:Ljava/util/List;

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Snapshot;->area:I

    .line 155
    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Snapshot;->spriteBanks:Ljava/util/List;

    .line 156
    const/16 p2, 0x34

    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle;->access$000([BI)I

    move-result p2

    int-to-float p2, p2

    const/high16 p4, 0x47800000    # 65536.0f

    div-float/2addr p2, p4

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Snapshot;->x:F

    const/16 p2, 0x38

    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle;->access$000([BI)I

    move-result p2

    int-to-float p2, p2

    div-float/2addr p2, p4

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Snapshot;->y:F

    .line 157
    nop

    .line 158
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    const/4 p4, 0x0

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p5

    if-eqz p5, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Member;

    .line 159
    iget p5, p5, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Member;->slot:I

    mul-int/lit16 p5, p5, 0x140

    .line 160
    add-int/lit16 v0, p5, 0x80

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle;->access$100([BI)I

    move-result v0

    and-int/lit16 v0, v0, 0x4000

    if-nez v0, :cond_0

    add-int/lit16 p5, p5, 0x128

    invoke-static {p1, p5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle;->access$000([BI)I

    move-result p5

    and-int/lit16 p5, p5, 0x400

    if-nez p5, :cond_0

    add-int/lit8 p4, p4, 0x1

    .line 161
    :cond_0
    goto :goto_0

    .line 162
    :cond_1
    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Snapshot;->recipients:I

    .line 163
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_1
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_2

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Member;

    iget-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Snapshot;->figures:Ljava/util/Map;

    iget-object p5, p3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Member;->name:Ljava/lang/String;

    iget p3, p3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Member;->slot:I

    mul-int/lit16 p3, p3, 0x140

    add-int/lit8 p3, p3, 0x79

    aget-byte p3, p1, p3

    and-int/lit16 p3, p3, 0xff

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-interface {p4, p5, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 164
    :cond_2
    return-void
.end method


# virtual methods
.method public experience(I)I
    .locals 1

    .line 165
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Snapshot;->enemies:[B

    mul-int/lit16 p1, p1, 0x118

    add-int/lit8 p1, p1, 0x12

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle;->access$100([BI)I

    move-result p1

    return p1
.end method

.method public zenny(I)I
    .locals 1

    .line 166
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Snapshot;->enemies:[B

    mul-int/lit16 p1, p1, 0x118

    add-int/lit8 p1, p1, 0x10

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle;->access$100([BI)I

    move-result p1

    return p1
.end method
