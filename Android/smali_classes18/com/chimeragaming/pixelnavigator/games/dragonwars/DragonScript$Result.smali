.class public final Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;
.super Ljava/lang/Object;
.source "DragonScript.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Result"
.end annotation


# instance fields
.field public final kind:Ljava/lang/String;

.field public final node:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;

.field public final text:Ljava/lang/String;

.field public final values:[I


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;[I)V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;->kind:Ljava/lang/String;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;->text:Ljava/lang/String;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;->node:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;->values:[I

    return-void
.end method
