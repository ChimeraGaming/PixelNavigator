.class final Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;
.super Ljava/lang/Object;
.source "BottomPlaytimePage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "State"
.end annotation


# instance fields
.field activity:Landroid/app/Activity;

.field games:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;",
            ">;"
        }
    .end annotation
.end field

.field page:I

.field pageNumber:Landroid/widget/TextView;

.field query:Ljava/lang/String;

.field range:Landroid/widget/TextView;

.field rows:Landroid/widget/LinearLayout;

.field sortButton:Landroid/widget/TextView;

.field sortIndex:I

.field systemButton:Landroid/widget/TextView;

.field systemIndex:I

.field systems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    const-string v0, ""

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->query:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$1;)V
    .locals 0

    .line 40
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;-><init>()V

    return-void
.end method
