.class Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$1;
.super Ljava/lang/Object;
.source "BottomPlaytimePage.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->render(Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic val$state:Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 133
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$1;->val$state:Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;)I
    .locals 4

    .line 136
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$1;->val$state:Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->sortIndex:I

    packed-switch v0, :pswitch_data_0

    .line 140
    iget-wide v0, p2, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;->time:J

    iget-wide v2, p1, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;->time:J

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Long;->compare(JJ)I

    move-result v0

    goto :goto_0

    .line 139
    :pswitch_0
    iget-wide v0, p2, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;->launches:J

    iget-wide v2, p1, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;->launches:J

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Long;->compare(JJ)I

    move-result v0

    goto :goto_0

    .line 138
    :pswitch_1
    iget-wide v0, p2, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;->last:J

    iget-wide v2, p1, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;->last:J

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Long;->compare(JJ)I

    move-result v0

    goto :goto_0

    .line 137
    :pswitch_2
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;->title:Ljava/lang/String;

    iget-object v1, p2, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;->title:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v0

    .line 142
    :goto_0
    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;->title:Ljava/lang/String;

    iget-object p2, p2, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;->title:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v0

    :goto_1
    return v0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 133
    check-cast p1, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;

    check-cast p2, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;

    invoke-virtual {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$1;->compare(Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;)I

    move-result p1

    return p1
.end method
