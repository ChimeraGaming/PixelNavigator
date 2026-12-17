.class public final Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestStateReader;
.super Ljava/lang/Object;
.source "BreathOfFireIIIChestStateReader.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nBreathOfFireIIIChestStateReader.kt\nKotlin\n*S Kotlin\n*F\n+ 1 BreathOfFireIIIChestStateReader.kt\ncom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestStateReader\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 Maps.kt\nkotlin/collections/MapsKt__MapsKt\n+ 4 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,36:1\n1485#2:37\n1510#2,3:38\n1513#2,3:48\n1611#2,9:51\n1863#2:60\n2632#2,3:62\n1864#2:66\n1620#2:67\n381#3,7:41\n1#4:61\n1#4:65\n*S KotlinDebug\n*F\n+ 1 BreathOfFireIIIChestStateReader.kt\ncom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestStateReader\n*L\n21#1:37\n21#1:38,3\n21#1:48,3\n23#1:51,9\n23#1:60\n25#1:62,3\n23#1:66\n23#1:67\n21#1:41,7\n23#1:65\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0012\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0003\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J$\u0010\u0007\u001a\u0008\u0012\u0004\u0012\u00020\t0\u00082\u000c\u0010\n\u001a\u0008\u0012\u0004\u0012\u00020\t0\u00082\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u000cJ\u001d\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u00052\u0006\u0010\u000b\u001a\u00020\u000cH\u0000\u00a2\u0006\u0002\u0008\u0010R\u000e\u0010\u0004\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0011"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestStateReader;",
        "",
        "<init>",
        "()V",
        "FLAG_COUNT",
        "",
        "STATE_SIZE",
        "unclaimed",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;",
        "chests",
        "state",
        "",
        "isClaimed",
        "",
        "flagIndex",
        "isClaimed$app_debug",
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
.field public static final FLAG_COUNT:I = 0x2c40

.field public static final INSTANCE:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestStateReader;

.field public static final STATE_SIZE:I = 0x588


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestStateReader;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestStateReader;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestStateReader;->INSTANCE:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestStateReader;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final isClaimed$app_debug(I[B)Z
    .locals 1
    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Items;->claimed(I[B)Z
    move-result v0
    return v0
.end method

.method public final unclaimed(Ljava/util/List;[B)Ljava/util/List;
    .locals 1
    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Items;->unclaimed(Ljava/util/List;[B)Ljava/util/List;
    move-result-object v0
    return-object v0
.end method
