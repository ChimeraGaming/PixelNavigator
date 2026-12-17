.class public final Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas$Enemy;
.super Ljava/lang/Object;
.source "WizardryAtlas.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Enemy"
.end annotation


# instance fields
.field public final art:[Landroid/graphics/Bitmap;

.field public final id:I

.field public final name:Ljava/lang/String;

.field public final plural:Ljava/lang/String;

.field public final unknown:Ljava/lang/String;

.field public final unknownPlural:Ljava/lang/String;


# direct methods
.method constructor <init>(Lorg/json/JSONObject;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x2

    new-array v0, v0, [Landroid/graphics/Bitmap;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas$Enemy;->art:[Landroid/graphics/Bitmap;

    const-string v0, "id"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas$Enemy;->id:I

    const-string v0, "name"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas$Enemy;->name:Ljava/lang/String;

    const-string v0, "plural"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas$Enemy;->plural:Ljava/lang/String;

    const-string v0, "unknown"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas$Enemy;->unknown:Ljava/lang/String;

    const-string v0, "unknownPlural"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas$Enemy;->unknownPlural:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public title(Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle$Group;)Ljava/lang/String;
    .locals 3

    .line 20
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle$Group;->count:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle$Group;->identified:Z

    const/4 v2, 0x1

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle$Group;->count:I

    if-eqz v1, :cond_1

    if-ne p1, v2, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas$Enemy;->name:Ljava/lang/String;

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas$Enemy;->plural:Ljava/lang/String;

    goto :goto_0

    :cond_1
    if-ne p1, v2, :cond_2

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas$Enemy;->unknown:Ljava/lang/String;

    goto :goto_0

    :cond_2
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas$Enemy;->unknownPlural:Ljava/lang/String;

    :goto_0
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
