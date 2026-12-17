.class final Lcom/chimeragaming/pixelnavigator/ui/RomVersions$Version;
.super Ljava/lang/Object;
.source "RomVersions.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/RomVersions;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Version"
.end annotation


# instance fields
.field final fileName:Ljava/lang/String;

.field final id:Ljava/lang/String;

.field final label:Ljava/lang/String;

.field final url:Ljava/lang/String;


# direct methods
.method constructor <init>(Lorg/json/JSONObject;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    const-string v0, "id"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/RomVersions$Version;->id:Ljava/lang/String;

    .line 36
    const-string v0, "label"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/RomVersions$Version;->label:Ljava/lang/String;

    .line 37
    const-string v0, "url"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/RomVersions$Version;->url:Ljava/lang/String;

    .line 38
    const-string v0, "fileName"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/RomVersions$Version;->fileName:Ljava/lang/String;

    .line 39
    return-void
.end method
