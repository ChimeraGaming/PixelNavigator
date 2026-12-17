.class public final Lcom/chimeragaming/pixelnavigator/ui/TrackerWelcomeText;
.super Ljava/lang/Object;
.source "TrackerWelcomeText.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static actors(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 12
    const-string v0, "dragon_warrior_iii"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 13
    const-string p0, "Your player and NPCs use their original sprites and positions. Characters do not pulse."

    goto :goto_0

    .line 14
    :cond_0
    const-string p0, "ROMs reuse some NPCs as story triggers. A few may duplicate or appear in odd positions; hiding every trigger can also remove real NPCs."

    .line 12
    :goto_0
    return-object p0
.end method

.method public static items(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 7
    const-string v0, "dragon_warrior_iii"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 8
    const-string p0, "Unopened chests pulse. Other searchable containers use static markers. Collected treasures update as you play."

    goto :goto_0

    .line 9
    :cond_0
    const-string p0, "Field and hidden items use pulsing rings so useful pickups are easy to find."

    .line 7
    :goto_0
    return-object p0
.end method
