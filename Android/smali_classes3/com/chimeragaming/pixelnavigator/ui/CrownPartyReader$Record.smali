.class public final Lcom/chimeragaming/pixelnavigator/ui/CrownPartyReader$Record;
.super Ljava/lang/Object;
.source "CrownPartyReader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/CrownPartyReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Record"
.end annotation


# instance fields
.field public final gender:I

.field public final held:I

.field public final hp:I

.field public final level:I

.field public final name:Ljava/lang/String;

.field public final shiny:Z

.field public final species:I


# direct methods
.method constructor <init>(IIIIILjava/lang/String;Z)V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownPartyReader$Record;->species:I

    .line 16
    iput p2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownPartyReader$Record;->level:I

    .line 17
    iput p3, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownPartyReader$Record;->hp:I

    .line 18
    iput p4, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownPartyReader$Record;->held:I

    .line 19
    iput p5, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownPartyReader$Record;->gender:I

    .line 20
    iput-object p6, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownPartyReader$Record;->name:Ljava/lang/String;

    .line 21
    iput-boolean p7, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownPartyReader$Record;->shiny:Z

    .line 22
    return-void
.end method
