.class public final Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Member;
.super Ljava/lang/Object;
.source "CrownRamActions.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Member"
.end annotation


# instance fields
.field public final held:I

.field public final hp:I

.field public final level:I

.field public final maxHp:I

.field public final name:Ljava/lang/String;

.field public final slot:I

.field public final species:I


# direct methods
.method constructor <init>(IIIIIILjava/lang/String;)V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Member;->slot:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Member;->species:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Member;->level:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Member;->hp:I

    iput p5, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Member;->maxHp:I

    iput p6, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Member;->held:I

    iput-object p7, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Member;->name:Ljava/lang/String;

    return-void
.end method
