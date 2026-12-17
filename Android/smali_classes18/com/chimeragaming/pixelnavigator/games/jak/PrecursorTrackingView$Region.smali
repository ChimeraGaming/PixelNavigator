.class final Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Region;
.super Ljava/lang/Object;
.source "PrecursorTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Region"
.end annotation


# instance fields
.field final cells:[I

.field final flies:I

.field final flyTask:I

.field final name:Ljava/lang/String;

.field final orbs:I


# direct methods
.method constructor <init>(Lorg/json/JSONObject;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2013
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2014
    const-string v0, "name"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Region;->name:Ljava/lang/String;

    .line 2015
    const-string v0, "orbTotal"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Region;->orbs:I

    .line 2016
    const-string v0, "flyTotal"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Region;->flies:I

    .line 2017
    const-string v0, "flyTask"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Region;->flyTask:I

    .line 2018
    const-string v0, "cells"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    .line 2019
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v0

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Region;->cells:[I

    .line 2020
    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Region;->cells:[I

    array-length v1, v1

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Region;->cells:[I

    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->getInt(I)I

    move-result v2

    aput v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 2021
    :cond_0
    return-void
.end method
