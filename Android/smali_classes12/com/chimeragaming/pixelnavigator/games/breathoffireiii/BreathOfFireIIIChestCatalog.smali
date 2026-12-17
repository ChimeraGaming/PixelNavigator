.class public final Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestCatalog;
.super Ljava/lang/Object;
.source "BreathOfFireIIIChestCatalog.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestCatalog$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nBreathOfFireIIIChestCatalog.kt\nKotlin\n*S Kotlin\n*F\n+ 1 BreathOfFireIIIChestCatalog.kt\ncom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestCatalog\n+ 2 _Sequences.kt\nkotlin/sequences/SequencesKt___SequencesKt\n*L\n1#1,57:1\n662#2:58\n743#2,4:59\n*S KotlinDebug\n*F\n+ 1 BreathOfFireIIIChestCatalog.kt\ncom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestCatalog\n*L\n21#1:58\n21#1:59,4\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010$\n\u0002\u0010\u0008\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0018\u0000 \r2\u00020\u0001:\u0001\rB\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0014\u0010\u000b\u001a\u0008\u0012\u0004\u0012\u00020\n0\t2\u0006\u0010\u000c\u001a\u00020\u0008R \u0010\u0006\u001a\u0014\u0012\u0004\u0012\u00020\u0008\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\n0\t0\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000e"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestCatalog;",
        "",
        "context",
        "Landroid/content/Context;",
        "<init>",
        "(Landroid/content/Context;)V",
        "chestsByArea",
        "",
        "",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;",
        "chests",
        "areaId",
        "Companion",
        "app_debug"
    }
    k = 0x1
    mv = {
        0x2,
        0x0,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final AREA_COUNT:I = 0xc8
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final CATALOG_PATH:Ljava/lang/String; = "games/breath_of_fire_iii/items/map_items.json"
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final CHEST_FLAG_COUNT:I = 0xab
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final Companion:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestCatalog$Companion;


# instance fields
.field private final chestsByArea:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestCatalog$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestCatalog$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestCatalog;->Companion:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestCatalog$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Items;->load(Landroid/content/Context;)Ljava/util/Map;
    move-result-object v0
    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestCatalog;->chestsByArea:Ljava/util/Map;
    return-void
.end method


# virtual methods
.method public final chests(I)Ljava/util/List;
    .locals 2
    .param p1, "areaId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;",
            ">;"
        }
    .end annotation

    .line 49
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestCatalog;->chestsByArea:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-nez v0, :cond_0

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    :cond_0
    return-object v0
.end method
