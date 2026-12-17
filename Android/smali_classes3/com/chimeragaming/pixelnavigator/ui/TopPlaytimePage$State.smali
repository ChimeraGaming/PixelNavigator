.class final Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;
.super Ljava/lang/Object;
.source "TopPlaytimePage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;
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

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    const-string v0, ""

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;->query:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$1;)V
    .locals 0

    .line 46
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$State;-><init>()V

    return-void
.end method
