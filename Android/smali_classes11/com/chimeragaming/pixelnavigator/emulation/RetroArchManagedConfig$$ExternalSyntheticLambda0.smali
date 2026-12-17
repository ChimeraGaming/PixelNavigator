.class public final synthetic Lcom/chimeragaming/pixelnavigator/emulation/RetroArchManagedConfig$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Ljava/util/LinkedHashMap;

.field public final synthetic f$1:Ljava/util/Set;


# direct methods
.method public synthetic constructor <init>(Ljava/util/LinkedHashMap;Ljava/util/Set;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchManagedConfig$$ExternalSyntheticLambda0;->f$0:Ljava/util/LinkedHashMap;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchManagedConfig$$ExternalSyntheticLambda0;->f$1:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchManagedConfig$$ExternalSyntheticLambda0;->f$0:Ljava/util/LinkedHashMap;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchManagedConfig$$ExternalSyntheticLambda0;->f$1:Ljava/util/Set;

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchManagedConfig;->$r8$lambda$lJOwFB6SDo79B1YPHJ7kW1TJv5A(Ljava/util/LinkedHashMap;Ljava/util/Set;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
