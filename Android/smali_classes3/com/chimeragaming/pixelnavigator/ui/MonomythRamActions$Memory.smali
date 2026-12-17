.class public interface abstract Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Memory;
.super Ljava/lang/Object;
.source "MonomythRamActions.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Memory"
.end annotation


# virtual methods
.method public abstract close()V
.end method

.method public abstract read(JI)[B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method public abstract write(J[B)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method
