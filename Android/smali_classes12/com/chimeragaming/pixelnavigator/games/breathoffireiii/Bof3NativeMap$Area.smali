.class final Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;
.super Ljava/lang/Object;
.source "Bof3NativeMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Area"
.end annotation


# instance fields
.field cols:I

.field grid:[B

.field id:I

.field mainRoom:I

.field mesh:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;

.field rooms:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation
.end field

.field rows:I

.field sprites:Lorg/json/JSONObject;


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;->rooms:Ljava/util/Map;

    return-void
.end method

.method synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$1;)V
    .locals 0

    .line 29
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;-><init>()V

    return-void
.end method
