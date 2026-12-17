.class public final Lcom/chimeragaming/pixelnavigator/ui/GamePlaytime;
.super Ljava/lang/Object;
.source "GamePlaytime.java"


# static fields
.field private static final ACTIVE:Ljava/lang/String; = "retroarch_active"

.field private static final BOOT_WALL:Ljava/lang/String; = "boot_wall_time"

.field private static final CLOCK_SKEW_MILLIS:J = 0x1d4c0L

.field private static final CURRENT:Ljava/lang/String; = "current_game"

.field private static final CURSOR:Ljava/lang/String; = "event_cursor"

.field private static final LAUNCHES:Ljava/lang/String; = "launches."

.field private static final PREFS:Ljava/lang/String; = "game_playtime"

.field private static final RECENT:Ljava/lang/String; = "recent."

.field private static final TOTAL:Ljava/lang/String; = "total."


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static appendCompactUnit(Ljava/lang/StringBuilder;JLjava/lang/String;)V
    .locals 2

    .line 177
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-nez v0, :cond_0

    return-void

    .line 178
    :cond_0
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_1

    const/16 v0, 0x20

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 179
    :cond_1
    invoke-virtual {p0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 180
    return-void
.end method

.method private static appendUnit(Ljava/lang/StringBuilder;JLjava/lang/String;)V
    .locals 2

    .line 183
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-nez v0, :cond_0

    return-void

    .line 184
    :cond_0
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    const/16 v1, 0x20

    if-lez v0, :cond_1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 185
    :cond_1
    invoke-virtual {p0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 186
    const-wide/16 v0, 0x1

    cmp-long p1, p1, v0

    if-eqz p1, :cond_2

    const/16 p1, 0x73

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 187
    :cond_2
    return-void
.end method

.method public static cardSubtitle(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 190
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/GamePlaytime;->usageAccess(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    if-nez p2, :cond_0

    const-string p2, ""

    :cond_0
    return-object p2

    .line 191
    :cond_1
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/GamePlaytime;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "total."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-wide/16 v0, 0x0

    invoke-interface {p0, p1, v0, v1}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide p0

    .line 192
    const-wide/32 v0, 0xea60

    div-long/2addr p0, v0

    .line 193
    const-wide/16 v0, 0x3c

    cmp-long v2, p0, v0

    if-gez v2, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "m"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 194
    :cond_2
    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    div-long v3, p0, v0

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    rem-long/2addr p0, v0

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    filled-new-array {v3, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%dh %02dm"

    invoke-static {v2, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 195
    :goto_0
    if-eqz p2, :cond_4

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_1

    .line 196
    :cond_3
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " played | "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 195
    :cond_4
    :goto_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " played"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static compactDuration(J)Ljava/lang/String;
    .locals 10

    .line 158
    const-wide/32 v0, 0xea60

    div-long/2addr p0, v0

    const-wide/16 v0, 0x0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    .line 159
    const-wide/32 v0, 0x80520

    div-long v2, p0, v0

    .line 160
    rem-long/2addr p0, v0

    .line 161
    const-wide/32 v0, 0xab18

    div-long v4, p0, v0

    .line 162
    rem-long/2addr p0, v0

    .line 163
    const-wide/16 v0, 0x5a0

    div-long v6, p0, v0

    .line 164
    rem-long/2addr p0, v0

    .line 165
    const-wide/16 v0, 0x3c

    div-long v8, p0, v0

    .line 166
    rem-long/2addr p0, v0

    .line 167
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 168
    const-string v1, "y"

    invoke-static {v0, v2, v3, v1}, Lcom/chimeragaming/pixelnavigator/ui/GamePlaytime;->appendCompactUnit(Ljava/lang/StringBuilder;JLjava/lang/String;)V

    .line 169
    const-string v1, "mo"

    invoke-static {v0, v4, v5, v1}, Lcom/chimeragaming/pixelnavigator/ui/GamePlaytime;->appendCompactUnit(Ljava/lang/StringBuilder;JLjava/lang/String;)V

    .line 170
    const-string v1, "d"

    invoke-static {v0, v6, v7, v1}, Lcom/chimeragaming/pixelnavigator/ui/GamePlaytime;->appendCompactUnit(Ljava/lang/StringBuilder;JLjava/lang/String;)V

    .line 171
    const-string v1, "h"

    invoke-static {v0, v8, v9, v1}, Lcom/chimeragaming/pixelnavigator/ui/GamePlaytime;->appendCompactUnit(Ljava/lang/StringBuilder;JLjava/lang/String;)V

    .line 172
    const-string v1, "m"

    invoke-static {v0, p0, p1, v1}, Lcom/chimeragaming/pixelnavigator/ui/GamePlaytime;->appendCompactUnit(Ljava/lang/StringBuilder;JLjava/lang/String;)V

    .line 173
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-nez p0, :cond_0

    const-string p0, "0m"

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method static interruptedSession(JJJJ)Z
    .locals 0

    .line 107
    cmp-long p0, p0, p2

    if-ltz p0, :cond_1

    cmp-long p0, p2, p4

    if-ltz p0, :cond_1

    sub-long/2addr p4, p6

    .line 108
    invoke-static {p4, p5}, Ljava/lang/Math;->abs(J)J

    move-result-wide p0

    const-wide/32 p2, 0x1d4c0

    cmp-long p0, p0, p2

    if-lez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    .line 107
    :goto_1
    return p0
.end method

.method public static lastLaunch(Landroid/content/Context;Ljava/lang/String;)J
    .locals 2

    .line 112
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/GamePlaytime;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "recent."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-wide/16 v0, 0x0

    invoke-interface {p0, p1, v0, v1}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide p0

    return-wide p0
.end method

.method public static launchCount(Landroid/content/Context;Ljava/lang/String;)J
    .locals 2

    .line 116
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/GamePlaytime;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "launches."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-wide/16 v0, 0x0

    invoke-interface {p0, p1, v0, v1}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide p0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    return-wide p0
.end method

.method public static declared-synchronized launched(Landroid/content/Context;Ljava/lang/String;)V
    .locals 11

    const-class v0, Lcom/chimeragaming/pixelnavigator/ui/GamePlaytime;

    monitor-enter v0

    .line 42
    :try_start_0
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/GamePlaytime;->sync(Landroid/content/Context;)V

    .line 43
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 44
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    sub-long v3, v1, v3

    .line 45
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/GamePlaytime;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 46
    const-string v5, "retroarch_active"

    const/4 v6, 0x0

    invoke-interface {p0, v5, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v5

    .line 47
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "launches."

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-wide/16 v7, 0x0

    invoke-interface {p0, v6, v7, v8}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v6

    .line 48
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "recent."

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {p0, v8, v1, v2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "launches."

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const-wide/16 v9, 0x1

    add-long/2addr v6, v9

    .line 49
    invoke-interface {p0, v8, v6, v7}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v6, "current_game"

    .line 50
    invoke-interface {p0, v6, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "event_cursor"

    invoke-interface {p0, p1, v1, v2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "retroarch_active"

    .line 51
    invoke-interface {p0, p1, v5}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "boot_wall_time"

    invoke-interface {p0, p1, v3, v4}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 52
    monitor-exit v0

    return-void

    .line 41
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static longDuration(J)Ljava/lang/String;
    .locals 10

    .line 125
    const-wide/32 v0, 0xea60

    div-long/2addr p0, v0

    const-wide/16 v0, 0x0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    .line 126
    const-wide/32 v0, 0x80520

    div-long v2, p0, v0

    .line 127
    rem-long/2addr p0, v0

    .line 128
    const-wide/32 v0, 0xab18

    div-long v4, p0, v0

    .line 129
    rem-long/2addr p0, v0

    .line 130
    const-wide/16 v0, 0x5a0

    div-long v6, p0, v0

    .line 131
    rem-long/2addr p0, v0

    .line 132
    const-wide/16 v0, 0x3c

    div-long v8, p0, v0

    .line 133
    rem-long/2addr p0, v0

    .line 134
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 135
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    filled-new-array {v1, v2, v3, v4, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 134
    const-string p1, "%04d:%02d:%02d:%02d:%02d"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static menuLabel(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 200
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/GamePlaytime;->usageAccess(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string p0, "Playtime: enable Usage Access"

    return-object p0

    .line 201
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Playtime: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p0, p1, v1}, Lcom/chimeragaming/pixelnavigator/ui/GamePlaytime;->cardSubtitle(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 26
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "game_playtime"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method public static readableDuration(J)Ljava/lang/String;
    .locals 10

    .line 139
    const-wide/32 v0, 0xea60

    div-long/2addr p0, v0

    const-wide/16 v0, 0x0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    .line 140
    const-wide/32 v0, 0x80520

    div-long v2, p0, v0

    .line 141
    rem-long/2addr p0, v0

    .line 142
    const-wide/32 v0, 0xab18

    div-long v4, p0, v0

    .line 143
    rem-long/2addr p0, v0

    .line 144
    const-wide/16 v0, 0x5a0

    div-long v6, p0, v0

    .line 145
    rem-long/2addr p0, v0

    .line 146
    const-wide/16 v0, 0x3c

    div-long v8, p0, v0

    .line 147
    rem-long/2addr p0, v0

    .line 148
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 149
    const-string v1, "Year"

    invoke-static {v0, v2, v3, v1}, Lcom/chimeragaming/pixelnavigator/ui/GamePlaytime;->appendUnit(Ljava/lang/StringBuilder;JLjava/lang/String;)V

    .line 150
    const-string v1, "Month"

    invoke-static {v0, v4, v5, v1}, Lcom/chimeragaming/pixelnavigator/ui/GamePlaytime;->appendUnit(Ljava/lang/StringBuilder;JLjava/lang/String;)V

    .line 151
    const-string v1, "Day"

    invoke-static {v0, v6, v7, v1}, Lcom/chimeragaming/pixelnavigator/ui/GamePlaytime;->appendUnit(Ljava/lang/StringBuilder;JLjava/lang/String;)V

    .line 152
    const-string v1, "Hour"

    invoke-static {v0, v8, v9, v1}, Lcom/chimeragaming/pixelnavigator/ui/GamePlaytime;->appendUnit(Ljava/lang/StringBuilder;JLjava/lang/String;)V

    .line 153
    const-string v1, "Minute"

    invoke-static {v0, p0, p1, v1}, Lcom/chimeragaming/pixelnavigator/ui/GamePlaytime;->appendUnit(Ljava/lang/StringBuilder;JLjava/lang/String;)V

    .line 154
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-nez p0, :cond_0

    const-string p0, "0 Minutes"

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method private static retroArch(Ljava/lang/String;)Z
    .locals 1

    .line 30
    const-string v0, "com.retroarch"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 31
    const-string v0, "com.retroarch.aarch64"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 32
    const-string v0, "com.retroarch.ra32"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    .line 30
    :goto_1
    return p0
.end method

.method public static declared-synchronized sync(Landroid/content/Context;)V
    .locals 21

    const-class v1, Lcom/chimeragaming/pixelnavigator/ui/GamePlaytime;

    monitor-enter v1

    .line 55
    :try_start_0
    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/GamePlaytime;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 56
    const-string v2, "current_game"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 57
    const-string v3, "event_cursor"

    const-wide/16 v4, 0x0

    invoke-interface {v0, v3, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v14

    .line 58
    if-eqz v2, :cond_10

    cmp-long v3, v14, v4

    if-lez v3, :cond_10

    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/GamePlaytime;->usageAccess(Landroid/content/Context;)Z

    move-result v3

    if-nez v3, :cond_0

    goto/16 :goto_4

    .line 60
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    .line 61
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    sub-long v10, v12, v6

    .line 62
    const-string v3, "boot_wall_time"

    invoke-interface {v0, v3, v10, v11}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v16

    .line 63
    move-wide v6, v12

    move-wide v8, v14

    move-wide/from16 v18, v10

    move-wide v4, v12

    move-wide/from16 v12, v16

    invoke-static/range {v6 .. v13}, Lcom/chimeragaming/pixelnavigator/ui/GamePlaytime;->interruptedSession(JJJJ)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 64
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "current_game"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "event_cursor"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "retroarch_active"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "boot_wall_time"

    .line 65
    move-wide/from16 v12, v18

    invoke-interface {v0, v2, v12, v13}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 66
    monitor-exit v1

    return-void

    .line 68
    :cond_1
    move-wide/from16 v12, v18

    :try_start_1
    const-string v3, "usagestats"

    move-object/from16 v6, p0

    invoke-virtual {v6, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/usage/UsageStatsManager;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 69
    if-nez v3, :cond_2

    monitor-exit v1

    return-void

    .line 70
    :cond_2
    const-wide/16 v6, 0x1

    add-long/2addr v6, v4

    :try_start_2
    invoke-virtual {v3, v14, v15, v6, v7}, Landroid/app/usage/UsageStatsManager;->queryEvents(JJ)Landroid/app/usage/UsageEvents;

    move-result-object v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 71
    if-nez v3, :cond_3

    monitor-exit v1

    return-void

    .line 73
    :cond_3
    :try_start_3
    const-string v6, "retroarch_active"

    const/4 v7, 0x0

    invoke-interface {v0, v6, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6

    .line 74
    nop

    .line 75
    nop

    .line 76
    nop

    .line 77
    new-instance v8, Landroid/app/usage/UsageEvents$Event;

    invoke-direct {v8}, Landroid/app/usage/UsageEvents$Event;-><init>()V

    const-wide/16 v9, 0x0

    .line 78
    :goto_0
    invoke-virtual {v3}, Landroid/app/usage/UsageEvents;->hasNextEvent()Z

    move-result v11

    if-eqz v11, :cond_d

    invoke-virtual {v3, v8}, Landroid/app/usage/UsageEvents;->getNextEvent(Landroid/app/usage/UsageEvents$Event;)Z

    move-result v11

    if-eqz v11, :cond_d

    .line 79
    invoke-virtual {v8}, Landroid/app/usage/UsageEvents$Event;->getPackageName()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lcom/chimeragaming/pixelnavigator/ui/GamePlaytime;->retroArch(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_4

    goto :goto_2

    .line 80
    :cond_4
    invoke-virtual {v8}, Landroid/app/usage/UsageEvents$Event;->getEventType()I

    move-result v11

    .line 81
    const/4 v7, 0x1

    if-eq v11, v7, :cond_5

    const/4 v7, 0x2

    if-eq v11, v7, :cond_5

    const/16 v7, 0x17

    if-eq v11, v7, :cond_6

    .line 83
    goto :goto_2

    .line 81
    :cond_5
    const/16 v7, 0x17

    .line 84
    :cond_6
    if-ne v11, v7, :cond_7

    if-eqz v6, :cond_7

    goto :goto_2

    .line 85
    :cond_7
    invoke-virtual {v8}, Landroid/app/usage/UsageEvents$Event;->getTimeStamp()J

    move-result-wide v18

    .line 86
    cmp-long v7, v18, v14

    if-ltz v7, :cond_c

    cmp-long v7, v18, v4

    if-lez v7, :cond_8

    goto :goto_2

    .line 87
    :cond_8
    if-eqz v6, :cond_9

    sub-long v6, v18, v14

    add-long/2addr v9, v6

    .line 88
    :cond_9
    nop

    .line 89
    const/4 v6, 0x1

    if-ne v11, v6, :cond_a

    move v7, v6

    goto :goto_1

    .line 90
    :cond_a
    const/4 v7, 0x0

    .line 91
    :goto_1
    const/16 v14, 0x17

    if-ne v11, v14, :cond_b

    .line 92
    nop

    .line 93
    move-wide/from16 v14, v18

    move/from16 v20, v7

    move v7, v6

    move/from16 v6, v20

    goto :goto_3

    .line 95
    :cond_b
    move v6, v7

    move-wide/from16 v14, v18

    const/4 v7, 0x0

    goto :goto_0

    .line 78
    :cond_c
    :goto_2
    const/4 v7, 0x0

    goto :goto_0

    .line 96
    :cond_d
    const/4 v7, 0x0

    :goto_3
    if-eqz v6, :cond_e

    sub-long v14, v4, v14

    add-long/2addr v9, v14

    .line 97
    :cond_e
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "total."

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "total."

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 98
    const-wide/16 v14, 0x0

    invoke-interface {v0, v2, v14, v15}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v14

    add-long/2addr v14, v9

    invoke-interface {v3, v8, v14, v15}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "event_cursor"

    .line 99
    invoke-interface {v0, v2, v4, v5}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "retroarch_active"

    invoke-interface {v0, v2, v6}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "boot_wall_time"

    .line 100
    invoke-interface {v0, v2, v12, v13}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 101
    if-eqz v7, :cond_f

    const-string v2, "current_game"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "event_cursor"

    invoke-interface {v2, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "retroarch_active"

    invoke-interface {v2, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 102
    :cond_f
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 103
    monitor-exit v1

    return-void

    .line 58
    :cond_10
    :goto_4
    monitor-exit v1

    return-void

    .line 54
    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method public static total(Landroid/content/Context;Ljava/lang/String;)J
    .locals 2

    .line 120
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/GamePlaytime;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "total."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-wide/16 v0, 0x0

    invoke-interface {p0, p1, v0, v1}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide p0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    return-wide p0
.end method

.method static usageAccess(Landroid/content/Context;)Z
    .locals 3

    .line 36
    const-string v0, "appops"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AppOpsManager;

    .line 37
    if-eqz v0, :cond_0

    .line 38
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v1

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    .line 37
    const-string v2, "android:get_usage_stats"

    invoke-virtual {v0, v2, v1, p0}, Landroid/app/AppOpsManager;->checkOpNoThrow(Ljava/lang/String;ILjava/lang/String;)I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
