.class public final Lx/x92o;
.super Ljava/lang/Object;


# static fields
.field private static x004:J

.field private static x3u4:I

.field private static x3u4:J

.field private static x3u4:Z

.field private static x4qd:J

.field private static xvkd:J

.field private static xvkd:Z

.field private static xyhq:J


# direct methods
.method public static x004(J)I
    .registers 7

    invoke-static {p0, p1}, Lx/x92o;->x004(J)J

    move-result-wide p0

    const-wide/16 v0, 0x4

    add-long/2addr p0, v0

    const-wide/16 v0, 0x7

    rem-long/2addr p0, v0

    const-wide/16 v2, 0x0

    cmp-long v4, p0, v2

    if-gez v4, :cond_11

    add-long/2addr p0, v0

    :cond_11
    long-to-int p1, p0

    add-int/lit8 p1, p1, 0x1

    return p1
.end method

.method public static declared-synchronized x004()J
    .registers 3

    const-class v0, Lx/x92o;

    monitor-enter v0

    :try_start_3
    invoke-static {}, Lx/x92o;->x1oh()J

    move-result-wide v1
    :try_end_7
    .catchall {:try_start_3 .. :try_end_7} :catchall_9

    monitor-exit v0

    return-wide v1

    :catchall_9
    move-exception v1

    :try_start_a
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_a .. :try_end_b} :catchall_9

    throw v1
.end method

.method public static x004(J)J
    .registers 4

    const-wide/32 v0, 0x1808580

    add-long/2addr p0, v0

    const-wide/32 v0, 0x5265c00

    invoke-static {p0, p1, v0, v1}, Lx/x92o;->xvkd(JJ)J

    move-result-wide p0

    return-wide p0
.end method

.method static x004()V
    .registers 18

    const-wide/16 v0, 0x0

    invoke-static {v0, v1}, Lx/x92o;->x3u4(J)I

    move-result v2

    const/4 v3, 0x7

    if-ne v2, v3, :cond_1f

    invoke-static {v0, v1}, Lx/x92o;->xvkd(J)I

    move-result v2

    if-nez v2, :cond_1f

    invoke-static {v0, v1}, Lx/x92o;->x004(J)I

    move-result v2

    const/4 v3, 0x5

    if-ne v2, v3, :cond_1f

    invoke-static {v0, v1}, Lx/x92o;->x4qd(J)I

    move-result v2

    const v3, 0xc0621

    if-eq v2, v3, :cond_24

    :cond_1f
    const-string v2, "epoch"

    invoke-static {v2}, Lx/x92o;->x3u4(Ljava/lang/String;)V

    :cond_24
    const/16 v8, 0x3b

    const/16 v9, 0x3e7

    const/16 v3, 0x7e8

    const/4 v4, 0x2

    const/16 v5, 0x1d

    const/16 v6, 0x17

    const/16 v7, 0x3b

    invoke-static/range {v3 .. v9}, Lx/x92o;->x3u4(IIIIIII)J

    move-result-wide v2

    invoke-static {v2, v3}, Lx/x92o;->x4qd(J)I

    move-result v4

    const v5, 0xc5abc

    if-ne v4, v5, :cond_4e

    invoke-static {v2, v3}, Lx/x92o;->x3u4(J)I

    move-result v4

    const/16 v5, 0x17

    if-ne v4, v5, :cond_4e

    invoke-static {v2, v3}, Lx/x92o;->xvkd(J)I

    move-result v4

    const/16 v5, 0x3b

    if-eq v4, v5, :cond_53

    :cond_4e
    const-string v4, "leap day"

    invoke-static {v4}, Lx/x92o;->x3u4(Ljava/lang/String;)V

    :cond_53
    const-wide/16 v4, 0x1

    add-long v6, v2, v4

    invoke-static {v6, v7}, Lx/x92o;->x4qd(J)I

    move-result v8

    const v9, 0xc5abd

    if-ne v8, v9, :cond_6c

    invoke-static {v6, v7}, Lx/x92o;->x3u4(J)I

    move-result v8

    if-nez v8, :cond_6c

    invoke-static {v2, v3, v6, v7}, Lx/x92o;->xvkd(JJ)Z

    move-result v8

    if-nez v8, :cond_71

    :cond_6c
    const-string v8, "midnight"

    invoke-static {v8}, Lx/x92o;->x3u4(Ljava/lang/String;)V

    :cond_71
    const/16 v14, 0x3b

    const/16 v15, 0x3e7

    const/16 v9, 0x7e9

    const/16 v10, 0xc

    const/16 v11, 0x1f

    const/16 v12, 0x17

    const/16 v13, 0x3b

    invoke-static/range {v9 .. v15}, Lx/x92o;->x3u4(IIIIIII)J

    move-result-wide v8

    invoke-static {v8, v9}, Lx/x92o;->x4qd(J)I

    move-result v10

    const v11, 0xc5d7d

    if-ne v10, v11, :cond_96

    add-long/2addr v8, v4

    invoke-static {v8, v9}, Lx/x92o;->x4qd(J)I

    move-result v4

    const v5, 0xc5da1

    if-eq v4, v5, :cond_9b

    :cond_96
    const-string v4, "year boundary"

    invoke-static {v4}, Lx/x92o;->x3u4(Ljava/lang/String;)V

    :cond_9b
    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v8, 0x7ea

    const/4 v9, 0x1

    const/4 v10, 0x5

    const/16 v11, 0xc

    const/4 v12, 0x0

    invoke-static/range {v8 .. v14}, Lx/x92o;->x3u4(IIIIIII)J

    move-result-wide v4

    invoke-static {v4, v5}, Lx/x92o;->x004(J)I

    move-result v8

    const/4 v9, 0x2

    if-ne v8, v9, :cond_c7

    const/16 v8, 0x1fe

    invoke-static {v4, v5, v8}, Lx/x92o;->x3u4(JI)J

    move-result-wide v4

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v8, 0x7ea

    const/4 v9, 0x1

    const/4 v10, 0x5

    const/16 v11, 0x8

    const/16 v12, 0x1e

    invoke-static/range {v8 .. v14}, Lx/x92o;->x3u4(IIIIIII)J

    move-result-wide v8

    cmp-long v10, v4, v8

    if-eqz v10, :cond_cc

    :cond_c7
    const-string v4, "weekday/slot"

    invoke-static {v4}, Lx/x92o;->x3u4(Ljava/lang/String;)V

    :cond_cc
    invoke-static {v6, v7, v2, v3}, Lx/x92o;->xvkd(JJ)Z

    move-result v2

    if-eqz v2, :cond_d7

    const-string v2, "clock rollback"

    invoke-static {v2}, Lx/x92o;->x3u4(Ljava/lang/String;)V

    :cond_d7
    const/4 v8, 0x0

    const/4 v9, 0x0

    const/16 v3, 0x7ea

    const/16 v4, 0x9

    const/16 v5, 0x19

    const/16 v6, 0x13

    const/4 v7, 0x0

    invoke-static/range {v3 .. v9}, Lx/x92o;->x3u4(IIIIIII)J

    move-result-wide v2

    const-wide/32 v4, 0x493e0

    sub-long v4, v2, v4

    invoke-static {v4, v5, v2, v3}, Lx/x92o;->x3u4(JJ)J

    move-result-wide v4

    cmp-long v6, v4, v2

    if-eqz v6, :cond_f8

    const-string v4, "durable rollback floor"

    invoke-static {v4}, Lx/x92o;->x3u4(Ljava/lang/String;)V

    :cond_f8
    const-wide/32 v4, 0x19bfcc00

    add-long/2addr v4, v2

    invoke-static {v4, v5, v2, v3}, Lx/x92o;->x3u4(JJ)J

    move-result-wide v6

    cmp-long v8, v6, v4

    if-eqz v8, :cond_109

    const-string v4, "forward wall clock"

    invoke-static {v4}, Lx/x92o;->x3u4(Ljava/lang/String;)V

    :cond_109
    invoke-static {v2, v3}, Lx/x92o;->xyhq(J)J

    move-result-wide v4

    cmp-long v6, v4, v2

    if-nez v6, :cond_11b

    const-wide/16 v4, -0x1

    invoke-static {v4, v5}, Lx/x92o;->xyhq(J)J

    move-result-wide v4

    cmp-long v6, v4, v0

    if-eqz v6, :cond_120

    :cond_11b
    const-string v4, "legacy checkpoint migration"

    invoke-static {v4}, Lx/x92o;->x3u4(Ljava/lang/String;)V

    :cond_120
    const/4 v10, 0x0

    const/4 v11, 0x0

    const/16 v5, 0x7ea

    const/16 v6, 0x9

    const/16 v7, 0x19

    const/16 v8, 0x14

    const/4 v9, 0x0

    invoke-static/range {v5 .. v11}, Lx/x92o;->x3u4(IIIIIII)J

    move-result-wide v16

    const-wide/32 v4, 0x240c8400

    add-long v12, v2, v4

    move-wide v14, v12

    invoke-static/range {v12 .. v17}, Lx/x92o;->xyhq(JJJ)J

    move-result-wide v2

    cmp-long v4, v2, v16

    if-eqz v4, :cond_142

    const-string v2, "trusted network re-anchor"

    invoke-static {v2}, Lx/x92o;->x3u4(Ljava/lang/String;)V

    :cond_142
    invoke-static {v0, v1}, Lx/x92o;->xvkd(J)J

    move-result-wide v0

    const-wide v2, 0x1e5ae01dc00L

    cmp-long v4, v0, v2

    if-eqz v4, :cond_154

    const-string v0, "NIST TIME rollover era"

    invoke-static {v0}, Lx/x92o;->x3u4(Ljava/lang/String;)V

    :cond_154
    return-void
.end method

.method private static x102()J
    .registers 7

    invoke-static {}, Lx/x92o;->x1oh()J

    move-result-wide v0

    sget-wide v2, Lx/x92o;->x4qd:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-lez v6, :cond_13

    sget-wide v4, Lx/x92o;->x004:J

    add-long/2addr v4, v2

    sput-wide v4, Lx/x92o;->x004:J

    :cond_13
    sput-wide v0, Lx/x92o;->x4qd:J

    sget-wide v0, Lx/x92o;->x004:J

    return-wide v0
.end method

.method private static x1oh()J
    .registers 5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gez v4, :cond_b

    move-wide v0, v2

    :cond_b
    return-wide v0
.end method

.method public static x3u4(J)I
    .registers 4

    invoke-static {p0, p1}, Lx/x92o;->x9xs(J)J

    move-result-wide p0

    const-wide/32 v0, 0x36ee80

    div-long/2addr p0, v0

    long-to-int p1, p0

    return p1
.end method

.method public static declared-synchronized x3u4()J
    .registers 3

    const-class v0, Lx/x92o;

    monitor-enter v0

    :try_start_3
    sget v1, Lx/x92o;->x3u4:I

    if-lez v1, :cond_a

    sget-wide v1, Lx/x92o;->xyhq:J

    goto :goto_e

    :cond_a
    invoke-static {}, Lx/x92o;->x9io()J

    move-result-wide v1
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_10

    :goto_e
    monitor-exit v0

    return-wide v1

    :catchall_10
    move-exception v1

    :try_start_11
    monitor-exit v0
    :try_end_12
    .catchall {:try_start_11 .. :try_end_12} :catchall_10

    throw v1
.end method

.method private static x3u4(III)J
    .registers 11

    const/4 v0, 0x1

    const/4 v1, 0x2

    if-gt p1, v1, :cond_6

    const/4 v2, 0x1

    goto :goto_7

    :cond_6
    const/4 v2, 0x0

    :goto_7
    sub-int/2addr p0, v2

    int-to-long v2, p0

    const-wide/16 v4, 0x190

    invoke-static {v2, v3, v4, v5}, Lx/x92o;->xvkd(JJ)J

    move-result-wide v6

    mul-long v4, v4, v6

    sub-long/2addr v2, v4

    long-to-int p0, v2

    if-le p1, v1, :cond_17

    const/4 v2, -0x3

    goto :goto_19

    :cond_17
    const/16 v2, 0x9

    :goto_19
    add-int/2addr p1, v2

    mul-int/lit16 p1, p1, 0x99

    add-int/2addr p1, v1

    div-int/lit8 p1, p1, 0x5

    add-int/2addr p1, p2

    sub-int/2addr p1, v0

    mul-int/lit16 p2, p0, 0x16d

    div-int/lit8 v0, p0, 0x4

    add-int/2addr p2, v0

    div-int/lit8 p0, p0, 0x64

    sub-int/2addr p2, p0

    add-int/2addr p2, p1

    const-wide/32 p0, 0x23ab1

    mul-long v6, v6, p0

    int-to-long p0, p2

    add-long/2addr v6, p0

    const-wide/32 p0, 0xafa6c

    sub-long/2addr v6, p0

    return-wide v6
.end method

.method static x3u4(IIIIIII)J
    .registers 9

    invoke-static {p0, p1, p2}, Lx/x92o;->x3u4(III)J

    move-result-wide p0

    const-wide/32 v0, 0x5265c00

    mul-long p0, p0, v0

    const-wide/32 v0, 0x1808580

    sub-long/2addr p0, v0

    int-to-long p2, p3

    const-wide/32 v0, 0x36ee80

    mul-long p2, p2, v0

    add-long/2addr p0, p2

    int-to-long p2, p4

    const-wide/32 v0, 0xea60

    mul-long p2, p2, v0

    add-long/2addr p0, p2

    int-to-long p2, p5

    const-wide/16 p4, 0x3e8

    mul-long p2, p2, p4

    add-long/2addr p0, p2

    int-to-long p2, p6

    add-long/2addr p0, p2

    return-wide p0
.end method

.method public static declared-synchronized x3u4(J)J
    .registers 5

    const-class v0, Lx/x92o;

    monitor-enter v0

    :try_start_3
    sget-boolean v1, Lx/x92o;->xvkd:Z

    if-eqz v1, :cond_c

    invoke-static {}, Lx/x92o;->xaqf()J

    move-result-wide p0

    goto :goto_14

    :cond_c
    invoke-static {}, Lx/x92o;->x1oh()J

    move-result-wide v1

    invoke-static {v1, v2, p0, p1}, Lx/x92o;->x3u4(JJ)J

    move-result-wide p0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_16

    :goto_14
    monitor-exit v0

    return-wide p0

    :catchall_16
    move-exception p0

    :try_start_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_17 .. :try_end_18} :catchall_16

    throw p0
.end method

.method public static x3u4(JI)J
    .registers 7

    invoke-static {p0, p1}, Lx/x92o;->x4qd(J)J

    move-result-wide p0

    int-to-long v0, p2

    const-wide/32 v2, 0xea60

    mul-long v0, v0, v2

    add-long/2addr p0, v0

    return-wide p0
.end method

.method private static x3u4(JJ)J
    .registers 7

    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-gez v2, :cond_7

    move-wide p0, v0

    :cond_7
    cmp-long v2, p2, v0

    if-gez v2, :cond_c

    move-wide p2, v0

    :cond_c
    cmp-long v0, p0, p2

    if-gez v0, :cond_11

    move-wide p0, p2

    :cond_11
    return-wide p0
.end method

.method public static declared-synchronized x3u4(JJJ)J
    .registers 10

    const-class v0, Lx/x92o;

    monitor-enter v0

    const-wide/16 v1, 0x0

    cmp-long v3, p2, v1

    if-lez v3, :cond_1f

    cmp-long v3, p0, p4

    if-gtz v3, :cond_e

    goto :goto_1f

    :cond_e
    sub-long/2addr p0, p4

    cmp-long p4, p0, p2

    if-lez p4, :cond_14

    move-wide p0, p2

    :cond_14
    sub-long/2addr p2, p0

    :try_start_15
    invoke-static {}, Lx/x92o;->x1oh()J

    move-result-wide p0
    :try_end_19
    .catchall {:try_start_15 .. :try_end_19} :catchall_1c

    sub-long/2addr p0, p2

    monitor-exit v0

    return-wide p0

    :catchall_1c
    move-exception p0

    :try_start_1d
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_1d .. :try_end_1e} :catchall_1c

    throw p0

    :cond_1f
    :goto_1f
    monitor-exit v0

    return-wide v1
.end method

.method public static x3u4(J)Ljava/lang/String;
    .registers 6

    const/4 v0, 0x4

    new-array v0, v0, [I

    invoke-static {p0, p1, v0}, Lx/x92o;->x3u4(J[I)V

    new-instance v1, Ljava/lang/StringBuffer;

    const/4 v2, 0x2

    aget v2, v0, v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    const/4 v3, 0x1

    aget v3, v0, v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    const/4 v2, 0x0

    aget v0, v0, v2

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-static {p0, p1}, Lx/x92o;->x3u4(J)I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object p0

    const-string p1, "h"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static declared-synchronized x3u4()V
    .registers 3

    const-class v0, Lx/x92o;

    monitor-enter v0

    :try_start_3
    sget v1, Lx/x92o;->x3u4:I

    if-nez v1, :cond_d

    invoke-static {}, Lx/x92o;->x9io()J

    move-result-wide v1

    sput-wide v1, Lx/x92o;->xyhq:J

    :cond_d
    sget v1, Lx/x92o;->x3u4:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Lx/x92o;->x3u4:I
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_15

    monitor-exit v0

    return-void

    :catchall_15
    move-exception v1

    :try_start_16
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_16 .. :try_end_17} :catchall_15

    throw v1
.end method

.method public static declared-synchronized x3u4(J)V
    .registers 6

    const-class v0, Lx/x92o;

    monitor-enter v0

    const-wide/16 v1, 0x0

    cmp-long v3, p0, v1

    if-gez v3, :cond_b

    monitor-exit v0

    return-void

    :cond_b
    :try_start_b
    sget-boolean v1, Lx/x92o;->xvkd:Z

    if-eqz v1, :cond_12

    :goto_f
    sput-wide p0, Lx/x92o;->x3u4:J

    goto :goto_19

    :cond_12
    sget-wide v1, Lx/x92o;->x3u4:J

    cmp-long v3, p0, v1

    if-lez v3, :cond_19

    goto :goto_f

    :cond_19
    :goto_19
    sget-boolean v1, Lx/x92o;->xvkd:Z

    if-nez v1, :cond_23

    sget-wide v1, Lx/x92o;->xvkd:J

    cmp-long v3, p0, v1

    if-lez v3, :cond_25

    :cond_23
    sput-wide p0, Lx/x92o;->xvkd:J
    :try_end_25
    .catchall {:try_start_b .. :try_end_25} :catchall_27

    :cond_25
    monitor-exit v0

    return-void

    :catchall_27
    move-exception p0

    :try_start_28
    monitor-exit v0
    :try_end_29
    .catchall {:try_start_28 .. :try_end_29} :catchall_27

    throw p0
.end method

.method private static declared-synchronized x3u4(JJ)V
    .registers 8

    const-class v0, Lx/x92o;

    monitor-enter v0

    :try_start_3
    invoke-static {p0, p1}, Lx/x92o;->x3u4(J)Z

    move-result v1
    :try_end_7
    .catchall {:try_start_3 .. :try_end_7} :catchall_25

    if-nez v1, :cond_b

    monitor-exit v0

    return-void

    :cond_b
    const/4 v1, 0x1

    :try_start_c
    sput-boolean v1, Lx/x92o;->xvkd:Z

    sput-wide p0, Lx/x92o;->x004:J

    const-wide/16 v1, 0x0

    cmp-long v3, p2, v1

    if-lez v3, :cond_17

    goto :goto_1b

    :cond_17
    invoke-static {}, Lx/x92o;->x1oh()J

    move-result-wide p2

    :goto_1b
    sput-wide p2, Lx/x92o;->x4qd:J

    sget-boolean p2, Lx/x92o;->x3u4:Z

    if-eqz p2, :cond_23

    sput-wide p0, Lx/x92o;->xvkd:J
    :try_end_23
    .catchall {:try_start_c .. :try_end_23} :catchall_25

    :cond_23
    monitor-exit v0

    return-void

    :catchall_25
    move-exception p0

    :try_start_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_26 .. :try_end_27} :catchall_25

    throw p0
.end method

.method private static x3u4(J[I)V
    .registers 11

    invoke-static {p0, p1}, Lx/x92o;->x004(J)J

    move-result-wide p0

    const-wide/32 v0, 0xafa6c

    add-long/2addr v0, p0

    const-wide/32 v2, 0x23ab1

    invoke-static {v0, v1, v2, v3}, Lx/x92o;->xvkd(JJ)J

    move-result-wide v4

    mul-long v2, v2, v4

    sub-long/2addr v0, v2

    long-to-int v1, v0

    div-int/lit16 v0, v1, 0x5b4

    sub-int v0, v1, v0

    const v2, 0x8eac

    div-int v2, v1, v2

    add-int/2addr v0, v2

    const v2, 0x23ab0

    div-int v2, v1, v2

    sub-int/2addr v0, v2

    div-int/lit16 v0, v0, 0x16d

    int-to-long v2, v0

    const-wide/16 v6, 0x190

    mul-long v4, v4, v6

    add-long/2addr v2, v4

    long-to-int v3, v2

    mul-int/lit16 v2, v0, 0x16d

    div-int/lit8 v4, v0, 0x4

    add-int/2addr v2, v4

    div-int/lit8 v0, v0, 0x64

    sub-int/2addr v2, v0

    sub-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x5

    const/4 v2, 0x2

    add-int/2addr v0, v2

    div-int/lit16 v0, v0, 0x99

    mul-int/lit16 v4, v0, 0x99

    add-int/2addr v4, v2

    div-int/lit8 v4, v4, 0x5

    sub-int/2addr v1, v4

    const/4 v4, 0x1

    add-int/2addr v1, v4

    const/16 v5, 0xa

    const/4 v6, 0x3

    if-ge v0, v5, :cond_4a

    const/4 v5, 0x3

    goto :goto_4c

    :cond_4a
    const/16 v5, -0x9

    :goto_4c
    add-int/2addr v0, v5

    if-gt v0, v2, :cond_51

    add-int/lit8 v3, v3, 0x1

    :cond_51
    const/4 v5, 0x0

    aput v3, p2, v5

    aput v0, p2, v4

    aput v1, p2, v2

    invoke-static {v3, v4, v4}, Lx/x92o;->x3u4(III)J

    move-result-wide v0

    sub-long/2addr p0, v0

    long-to-int p1, p0

    add-int/2addr p1, v4

    aput p1, p2, v6

    return-void
.end method

.method private static x3u4(Ljava/lang/String;)V
    .registers 4

    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuffer;

    const-string v2, "offline time invariant failed: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static declared-synchronized x3u4(Lx/x7cd;)V
    .registers 7

    const-class v0, Lx/x92o;

    monitor-enter v0

    if-nez p0, :cond_a

    :try_start_5
    invoke-static {}, Lx/x92o;->xyhq()V
    :try_end_8
    .catchall {:try_start_5 .. :try_end_8} :catchall_40

    monitor-exit v0

    return-void

    :cond_a
    const/4 v1, 0x0

    :try_start_b
    sput v1, Lx/x92o;->x3u4:I

    const-wide/16 v1, 0x0

    sput-wide v1, Lx/x92o;->xyhq:J

    iget-wide v3, p0, Lx/x7cd;->x9io:J

    cmp-long v5, v3, v1

    if-gez v5, :cond_18

    goto :goto_1a

    :cond_18
    iget-wide v1, p0, Lx/x7cd;->x9io:J

    :goto_1a
    sput-wide v1, Lx/x92o;->x3u4:J

    invoke-static {}, Lx/x92o;->x1oh()J

    move-result-wide v1

    sget-boolean p0, Lx/x92o;->xvkd:Z

    if-eqz p0, :cond_2b

    invoke-static {}, Lx/x92o;->x102()J

    move-result-wide v1

    sput-wide v1, Lx/x92o;->xvkd:J

    goto :goto_3b

    :cond_2b
    sget-wide v3, Lx/x92o;->x3u4:J

    invoke-static {v1, v2, v3, v4}, Lx/x92o;->x3u4(JJ)J

    move-result-wide v3

    sput-wide v3, Lx/x92o;->xvkd:J

    sget-wide v3, Lx/x92o;->x3u4:J

    cmp-long p0, v1, v3

    if-gez p0, :cond_3b

    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    :cond_3b
    :goto_3b
    const/4 p0, 0x1

    sput-boolean p0, Lx/x92o;->x3u4:Z
    :try_end_3e
    .catchall {:try_start_b .. :try_end_3e} :catchall_40

    monitor-exit v0

    return-void

    :catchall_40
    move-exception p0

    :try_start_41
    monitor-exit v0
    :try_end_42
    .catchall {:try_start_41 .. :try_end_42} :catchall_40

    throw p0
.end method

.method public static x3u4()Z
    .registers 1

    invoke-static {}, Lx/x92o;->x4qd()V

    const/4 v0, 0x0

    return v0
.end method

.method private static x3u4(J)Z
    .registers 5

    const-wide v0, 0x16f5e66e800L

    cmp-long v2, p0, v0

    if-ltz v2, :cond_14

    const-wide v0, 0x3bb2cc3d800L

    cmp-long v2, p0, v0

    if-gez v2, :cond_14

    const/4 p0, 0x1

    return p0

    :cond_14
    const/4 p0, 0x0

    return p0
.end method

.method public static x3u4(JJ)Z
    .registers 5

    invoke-static {p0, p1}, Lx/x92o;->x004(J)J

    move-result-wide p0

    invoke-static {p2, p3}, Lx/x92o;->x004(J)J

    move-result-wide p2

    cmp-long v0, p0, p2

    if-eqz v0, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method public static x4qd(J)I
    .registers 3

    const/4 v0, 0x4

    new-array v0, v0, [I

    invoke-static {p0, p1, v0}, Lx/x92o;->x3u4(J[I)V

    const/4 p0, 0x0

    aget p0, v0, p0

    mul-int/lit16 p0, p0, 0x190

    const/4 p1, 0x3

    aget p1, v0, p1

    add-int/2addr p0, p1

    return p0
.end method

.method static x4qd()J
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {}, Lx/x92o;->xv4z()J

    move-result-wide v0

    return-wide v0
.end method

.method public static x4qd(J)J
    .registers 4

    invoke-static {p0, p1}, Lx/x92o;->x004(J)J

    move-result-wide p0

    const-wide/32 v0, 0x5265c00

    mul-long p0, p0, v0

    const-wide/32 v0, 0x1808580

    sub-long/2addr p0, v0

    return-wide p0
.end method

.method private static declared-synchronized x4qd()V
    .registers 3

    const-class v0, Lx/x92o;

    monitor-enter v0

    const/4 v1, 0x0

    :try_start_4
    sput-boolean v1, Lx/x92o;->xvkd:Z

    const-wide/16 v1, 0x0

    sput-wide v1, Lx/x92o;->x004:J

    sput-wide v1, Lx/x92o;->x4qd:J
    :try_end_c
    .catchall {:try_start_4 .. :try_end_c} :catchall_e

    monitor-exit v0

    return-void

    :catchall_e
    move-exception v1

    :try_start_f
    monitor-exit v0
    :try_end_10
    .catchall {:try_start_f .. :try_end_10} :catchall_e

    throw v1
.end method

.method private static x652()J
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    :try_start_1
    const-string v1, "socket://time.nist.gov:37"

    const/4 v2, 0x1

    invoke-static {v1, v2, v2}, Ljavax/microedition/io/Connector;->open(Ljava/lang/String;IZ)Ljavax/microedition/io/Connection;

    move-result-object v1

    check-cast v1, Ljavax/microedition/io/SocketConnection;
    :try_end_a
    .catchall {:try_start_1 .. :try_end_a} :catchall_4c

    :try_start_a
    invoke-interface {v1}, Ljavax/microedition/io/SocketConnection;->openDataInputStream()Ljava/io/DataInputStream;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v2

    int-to-long v2, v2

    const/16 v4, 0x18

    shl-long/2addr v2, v4

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v4

    int-to-long v4, v4

    const/16 v6, 0x10

    shl-long/2addr v4, v6

    or-long/2addr v2, v4

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v4

    int-to-long v4, v4

    const/16 v6, 0x8

    shl-long/2addr v4, v6

    or-long/2addr v2, v4

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v4

    int-to-long v4, v4

    or-long/2addr v2, v4

    invoke-static {v2, v3}, Lx/x92o;->xz82(J)J

    move-result-wide v2

    invoke-static {v2, v3}, Lx/x92o;->x3u4(J)Z

    move-result v4
    :try_end_36
    .catchall {:try_start_a .. :try_end_36} :catchall_4a

    if-eqz v4, :cond_39

    goto :goto_3b

    :cond_39
    const-wide/16 v2, 0x0

    :goto_3b
    if-eqz v0, :cond_42

    :try_start_3d
    invoke-virtual {v0}, Ljava/io/DataInputStream;->close()V
    :try_end_40
    .catch Ljava/lang/Exception; {:try_start_3d .. :try_end_40} :catch_41

    goto :goto_42

    :catch_41
    move-exception v0

    :cond_42
    :goto_42
    if-eqz v1, :cond_49

    :try_start_44
    invoke-interface {v1}, Ljavax/microedition/io/SocketConnection;->close()V
    :try_end_47
    .catch Ljava/lang/Exception; {:try_start_44 .. :try_end_47} :catch_48

    goto :goto_49

    :catch_48
    move-exception v0

    :cond_49
    :goto_49
    return-wide v2

    :catchall_4a
    move-exception v2

    goto :goto_4e

    :catchall_4c
    move-exception v2

    move-object v1, v0

    :goto_4e
    if-eqz v0, :cond_55

    :try_start_50
    invoke-virtual {v0}, Ljava/io/DataInputStream;->close()V
    :try_end_53
    .catch Ljava/lang/Exception; {:try_start_50 .. :try_end_53} :catch_54

    goto :goto_55

    :catch_54
    move-exception v0

    :cond_55
    :goto_55
    if-eqz v1, :cond_5c

    :try_start_57
    invoke-interface {v1}, Ljavax/microedition/io/SocketConnection;->close()V
    :try_end_5a
    .catch Ljava/lang/Exception; {:try_start_57 .. :try_end_5a} :catch_5b

    goto :goto_5c

    :catch_5b
    move-exception v0

    :cond_5c
    :goto_5c
    throw v2
.end method

.method private static x9io()J
    .registers 5

    sget-boolean v0, Lx/x92o;->xvkd:Z

    if-eqz v0, :cond_f

    invoke-static {}, Lx/x92o;->x102()J

    move-result-wide v0

    sget-boolean v2, Lx/x92o;->x3u4:Z

    if-eqz v2, :cond_e

    sput-wide v0, Lx/x92o;->xvkd:J

    :cond_e
    return-wide v0

    :cond_f
    invoke-static {}, Lx/x92o;->x1oh()J

    move-result-wide v0

    sget-boolean v2, Lx/x92o;->x3u4:Z

    if-nez v2, :cond_18

    return-wide v0

    :cond_18
    sget-wide v2, Lx/x92o;->x3u4:J

    invoke-static {v0, v1, v2, v3}, Lx/x92o;->x3u4(JJ)J

    move-result-wide v0

    sget-wide v2, Lx/x92o;->xvkd:J

    cmp-long v4, v0, v2

    if-gez v4, :cond_26

    sget-wide v0, Lx/x92o;->xvkd:J

    :cond_26
    sput-wide v0, Lx/x92o;->xvkd:J

    return-wide v0
.end method

.method static x9xs()J
    .registers 2

    invoke-static {}, Lx/x92o;->x1oh()J

    move-result-wide v0

    return-wide v0
.end method

.method private static x9xs(J)J
    .registers 6

    const-wide/32 v0, 0x1808580

    add-long/2addr p0, v0

    const-wide/32 v0, 0x5265c00

    invoke-static {p0, p1, v0, v1}, Lx/x92o;->xvkd(JJ)J

    move-result-wide v2

    mul-long v2, v2, v0

    sub-long/2addr p0, v2

    return-wide p0
.end method

.method private static xaqf()J
    .registers 5

    invoke-static {}, Lx/x92o;->x1oh()J

    move-result-wide v0

    sget-wide v2, Lx/x92o;->x4qd:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gez v4, :cond_e

    move-wide v0, v2

    :cond_e
    sget-wide v2, Lx/x92o;->x004:J

    add-long/2addr v2, v0

    return-wide v2
.end method

.method private static xv4z()J
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    :try_start_1
    const-string v1, "https://www.time.gov/"

    const/4 v2, 0x1

    invoke-static {v1, v2, v2}, Ljavax/microedition/io/Connector;->open(Ljava/lang/String;IZ)Ljavax/microedition/io/Connection;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljavax/microedition/io/HttpConnection;

    const-string v2, "GET"

    invoke-interface {v1, v2}, Ljavax/microedition/io/HttpConnection;->setRequestMethod(Ljava/lang/String;)V

    const-string v2, "Connection"

    const-string v3, "close"

    invoke-interface {v1, v2, v3}, Ljavax/microedition/io/HttpConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "Cache-Control"

    const-string v3, "no-cache"

    invoke-interface {v1, v2, v3}, Ljavax/microedition/io/HttpConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1}, Ljavax/microedition/io/HttpConnection;->getResponseCode()I

    move-result v2

    const/16 v3, 0xc8

    const-wide/16 v4, 0x0

    if-lt v2, v3, :cond_40

    const/16 v3, 0x190

    if-lt v2, v3, :cond_2d

    goto :goto_40

    :cond_2d
    invoke-interface {v1}, Ljavax/microedition/io/HttpConnection;->getDate()J

    move-result-wide v1

    invoke-static {v1, v2}, Lx/x92o;->x3u4(J)Z

    move-result v3
    :try_end_35
    .catchall {:try_start_1 .. :try_end_35} :catchall_48

    if-eqz v3, :cond_38

    move-wide v4, v1

    :cond_38
    if-eqz v0, :cond_3f

    :try_start_3a
    invoke-interface {v0}, Ljavax/microedition/io/Connection;->close()V
    :try_end_3d
    .catch Ljava/lang/Exception; {:try_start_3a .. :try_end_3d} :catch_3e

    goto :goto_3f

    :catch_3e
    move-exception v0

    :cond_3f
    :goto_3f
    return-wide v4

    :cond_40
    :goto_40
    if-eqz v0, :cond_47

    :try_start_42
    invoke-interface {v0}, Ljavax/microedition/io/Connection;->close()V
    :try_end_45
    .catch Ljava/lang/Exception; {:try_start_42 .. :try_end_45} :catch_46

    goto :goto_47

    :catch_46
    move-exception v0

    :cond_47
    :goto_47
    return-wide v4

    :catchall_48
    move-exception v1

    if-eqz v0, :cond_50

    :try_start_4b
    invoke-interface {v0}, Ljavax/microedition/io/Connection;->close()V
    :try_end_4e
    .catch Ljava/lang/Exception; {:try_start_4b .. :try_end_4e} :catch_4f

    goto :goto_50

    :catch_4f
    move-exception v0

    :cond_50
    :goto_50
    throw v1
.end method

.method public static xvkd(J)I
    .registers 4

    invoke-static {p0, p1}, Lx/x92o;->x9xs(J)J

    move-result-wide p0

    const-wide/32 v0, 0xea60

    div-long/2addr p0, v0

    const-wide/16 v0, 0x3c

    rem-long/2addr p0, v0

    long-to-int p1, p0

    return p1
.end method

.method public static declared-synchronized xvkd()J
    .registers 3

    const-class v0, Lx/x92o;

    monitor-enter v0

    :try_start_3
    sget v1, Lx/x92o;->x3u4:I

    if-lez v1, :cond_a

    sget-wide v1, Lx/x92o;->xyhq:J

    goto :goto_e

    :cond_a
    invoke-static {}, Lx/x92o;->x9io()J

    move-result-wide v1
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_10

    :goto_e
    monitor-exit v0

    return-wide v1

    :catchall_10
    move-exception v1

    :try_start_11
    monitor-exit v0
    :try_end_12
    .catchall {:try_start_11 .. :try_end_12} :catchall_10

    throw v1
.end method

.method static xvkd(J)J
    .registers 2

    invoke-static {p0, p1}, Lx/x92o;->xz82(J)J

    move-result-wide p0

    return-wide p0
.end method

.method private static xvkd(JJ)J
    .registers 7

    div-long v0, p0, p2

    rem-long/2addr p0, p2

    const-wide/16 p2, 0x0

    cmp-long v2, p0, p2

    if-gez v2, :cond_c

    const-wide/16 p0, 0x1

    sub-long/2addr v0, p0

    :cond_c
    return-wide v0
.end method

.method public static declared-synchronized xvkd(JJJ)J
    .registers 11

    const-class v0, Lx/x92o;

    monitor-enter v0

    const-wide/16 v1, 0x0

    cmp-long v3, p0, v1

    if-lez v3, :cond_25

    cmp-long v3, p2, v1

    if-gtz v3, :cond_e

    goto :goto_25

    :cond_e
    :try_start_e
    invoke-static {}, Lx/x92o;->x1oh()J

    move-result-wide v3
    :try_end_12
    .catchall {:try_start_e .. :try_end_12} :catchall_22

    sub-long/2addr v3, p0

    cmp-long p0, v3, v1

    if-gez p0, :cond_18

    move-wide v3, v1

    :cond_18
    cmp-long p0, v3, p2

    if-ltz p0, :cond_1e

    monitor-exit v0

    return-wide v1

    :cond_1e
    sub-long/2addr p2, v3

    add-long/2addr p4, p2

    monitor-exit v0

    return-wide p4

    :catchall_22
    move-exception p0

    :try_start_23
    monitor-exit v0
    :try_end_24
    .catchall {:try_start_23 .. :try_end_24} :catchall_22

    throw p0

    :cond_25
    :goto_25
    monitor-exit v0

    return-wide v1
.end method

.method public static declared-synchronized xvkd()V
    .registers 3

    const-class v0, Lx/x92o;

    monitor-enter v0

    :try_start_3
    sget v1, Lx/x92o;->x3u4:I
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_19

    if-gtz v1, :cond_9

    monitor-exit v0

    return-void

    :cond_9
    :try_start_9
    sget v1, Lx/x92o;->x3u4:I

    add-int/lit8 v1, v1, -0x1

    sput v1, Lx/x92o;->x3u4:I

    sget v1, Lx/x92o;->x3u4:I

    if-nez v1, :cond_17

    const-wide/16 v1, 0x0

    sput-wide v1, Lx/x92o;->xyhq:J
    :try_end_17
    .catchall {:try_start_9 .. :try_end_17} :catchall_19

    :cond_17
    monitor-exit v0

    return-void

    :catchall_19
    move-exception v1

    :try_start_1a
    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_1a .. :try_end_1b} :catchall_19

    throw v1
.end method

.method public static declared-synchronized xvkd(Lx/x7cd;)V
    .registers 8

    const-class v0, Lx/x92o;

    monitor-enter v0

    if-nez p0, :cond_a

    :try_start_5
    invoke-static {}, Lx/x92o;->xyhq()V
    :try_end_8
    .catchall {:try_start_5 .. :try_end_8} :catchall_50

    monitor-exit v0

    return-void

    :cond_a
    :try_start_a
    sget-boolean v1, Lx/x92o;->x3u4:Z

    if-nez v1, :cond_13

    invoke-static {p0}, Lx/x92o;->x3u4(Lx/x7cd;)V
    :try_end_11
    .catchall {:try_start_a .. :try_end_11} :catchall_50

    monitor-exit v0

    return-void

    :cond_13
    const/4 v1, 0x0

    :try_start_14
    sput v1, Lx/x92o;->x3u4:I

    const-wide/16 v1, 0x0

    sput-wide v1, Lx/x92o;->xyhq:J

    iget-wide v1, p0, Lx/x7cd;->x9io:J

    sget-wide v3, Lx/x92o;->x3u4:J

    cmp-long v5, v1, v3

    if-lez v5, :cond_26

    iget-wide v1, p0, Lx/x7cd;->x9io:J

    sput-wide v1, Lx/x92o;->x3u4:J

    :cond_26
    sget-boolean p0, Lx/x92o;->xvkd:Z

    if-eqz p0, :cond_32

    invoke-static {}, Lx/x92o;->x102()J

    move-result-wide v1

    sput-wide v1, Lx/x92o;->xvkd:J
    :try_end_30
    .catchall {:try_start_14 .. :try_end_30} :catchall_50

    monitor-exit v0

    return-void

    :cond_32
    :try_start_32
    invoke-static {}, Lx/x92o;->x1oh()J

    move-result-wide v1

    sget-wide v3, Lx/x92o;->x3u4:J

    invoke-static {v1, v2, v3, v4}, Lx/x92o;->x3u4(JJ)J

    move-result-wide v3

    sget-wide v5, Lx/x92o;->xvkd:J

    cmp-long p0, v3, v5

    if-gez p0, :cond_44

    sget-wide v3, Lx/x92o;->xvkd:J

    :cond_44
    sget-wide v5, Lx/x92o;->xvkd:J

    cmp-long p0, v1, v5

    if-gez p0, :cond_4c

    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    :cond_4c
    sput-wide v3, Lx/x92o;->xvkd:J
    :try_end_4e
    .catchall {:try_start_32 .. :try_end_4e} :catchall_50

    monitor-exit v0

    return-void

    :catchall_50
    move-exception p0

    :try_start_51
    monitor-exit v0
    :try_end_52
    .catchall {:try_start_51 .. :try_end_52} :catchall_50

    throw p0
.end method

.method public static xvkd(JJ)Z
    .registers 5

    cmp-long v0, p2, p0

    if-lez v0, :cond_12

    invoke-static {p2, p3}, Lx/x92o;->x004(J)J

    move-result-wide p2

    invoke-static {p0, p1}, Lx/x92o;->x004(J)J

    move-result-wide p0

    cmp-long v0, p2, p0

    if-lez v0, :cond_12

    const/4 p0, 0x1

    return p0

    :cond_12
    const/4 p0, 0x0

    return p0
.end method

.method public static xyhq(J)I
    .registers 4

    invoke-static {p0, p1}, Lx/x92o;->x9xs(J)J

    move-result-wide p0

    const-wide/32 v0, 0xea60

    div-long/2addr p0, v0

    long-to-int p1, p0

    return p1
.end method

.method public static xyhq()J
    .registers 2

    invoke-static {}, Lx/x391;->xyhq()Z

    move-result v0

    if-eqz v0, :cond_11

    invoke-static {}, Lx/x391;->xaqf()Z

    move-result v0

    if-eqz v0, :cond_11

    invoke-static {}, Lx/x391;->xvkd()J

    move-result-wide v0

    return-wide v0

    :cond_11
    invoke-static {}, Lx/x92o;->xvkd()J

    move-result-wide v0

    return-wide v0
.end method

.method static xyhq(J)J
    .registers 5

    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-lez v2, :cond_7

    goto :goto_8

    :cond_7
    move-wide p0, v0

    :goto_8
    return-wide p0
.end method

.method static xyhq(JJJ)J
    .registers 7

    invoke-static {p4, p5}, Lx/x92o;->x3u4(J)Z

    move-result v0

    if-eqz v0, :cond_7

    goto :goto_b

    :cond_7
    invoke-static {p0, p1, p2, p3}, Lx/x92o;->x3u4(JJ)J

    move-result-wide p4

    :goto_b
    return-wide p4
.end method

.method public static declared-synchronized xyhq()V
    .registers 4

    const-class v0, Lx/x92o;

    monitor-enter v0

    const/4 v1, 0x0

    :try_start_4
    sput-boolean v1, Lx/x92o;->x3u4:Z

    const-wide/16 v2, 0x0

    sput-wide v2, Lx/x92o;->x3u4:J

    sput-wide v2, Lx/x92o;->xvkd:J

    sput v1, Lx/x92o;->x3u4:I

    sput-wide v2, Lx/x92o;->xyhq:J
    :try_end_10
    .catchall {:try_start_4 .. :try_end_10} :catchall_12

    monitor-exit v0

    return-void

    :catchall_12
    move-exception v1

    :try_start_13
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_13 .. :try_end_14} :catchall_12

    throw v1
.end method

.method static xz82()J
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {}, Lx/x92o;->x652()J

    move-result-wide v0

    return-wide v0
.end method

.method private static xz82(J)J
    .registers 6

    const-wide v0, 0xffffffffL

    and-long/2addr p0, v0

    const-wide v0, 0x83aa7e80L

    cmp-long v2, p0, v0

    if-gez v2, :cond_15

    const-wide v2, 0x100000000L

    add-long/2addr p0, v2

    :cond_15
    sub-long/2addr p0, v0

    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-gez v2, :cond_1d

    goto :goto_21

    :cond_1d
    const-wide/16 v0, 0x3e8

    mul-long v0, v0, p0

    :goto_21
    return-wide v0
.end method
