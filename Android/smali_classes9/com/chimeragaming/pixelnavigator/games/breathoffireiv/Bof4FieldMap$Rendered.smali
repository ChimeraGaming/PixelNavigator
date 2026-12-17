.class public final Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;
.super Ljava/lang/Object;
.source "Bof4FieldMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Rendered"
.end annotation


# instance fields
.field public asset:Ljava/lang/Object;

.field public containerKinds:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final containers:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Picture;",
            ">;"
        }
    .end annotation
.end field

.field public field:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Picture;

.field public matrix:[F

.field private mesh:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;

.field public props:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Picture;",
            ">;"
        }
    .end annotation
.end field

.field private final queued:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private volatile target:Landroid/view/View;


# direct methods
.method public constructor <init>()V
    .locals 4

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;->props:Ljava/util/Map;

    .line 49
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;->containerKinds:Ljava/util/Map;

    .line 51
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered$1;

    const/high16 v1, 0x3f400000    # 0.75f

    const/4 v2, 0x1

    const/16 v3, 0x20

    invoke-direct {v0, p0, v3, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;IFZ)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;->containers:Ljava/util/Map;

    .line 54
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;->queued:Ljava/util/Set;

    return-void
.end method

.method static synthetic access$000(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;)Landroid/view/View;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;->target:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$002(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;Landroid/view/View;)Landroid/view/View;
    .locals 0

    .line 47
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;->target:Landroid/view/View;

    return-object p1
.end method

.method static synthetic access$200(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;)Ljava/util/Map;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;->containers:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$300(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;)Ljava/util/Set;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;->queued:Ljava/util/Set;

    return-object p0
.end method

.method static synthetic access$700(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;->mesh:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;

    return-object p0
.end method

.method static synthetic access$702(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;
    .locals 0

    .line 47
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;->mesh:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Mesh;

    return-object p1
.end method
