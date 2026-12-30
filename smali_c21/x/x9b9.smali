.class public final Lx/x9b9;
.super Ljava/lang/Object;


# static fields
.field private static x3u4:Ljava/lang/String;


# direct methods
.method public static x3u4()V
    .registers 2

    sget-object v0, Lx/x9b9;->x3u4:Ljava/lang/String;

    if-nez v0, :cond_5

    return-void

    :cond_5
    sget-object v0, Lx/xjcx;->x3u4:Lx/x9jw;

    if-eqz v0, :cond_15

    sget-object v0, Lx/xjcx;->x3u4:Lx/x9jw;

    iget-boolean v0, v0, Lx/x9jw;->x3u4:Z

    if-eqz v0, :cond_15

    sget-object v0, Lx/xjcx;->x3u4:Lx/x9jw;

    invoke-virtual {v0}, Lx/x9jw;->x1dy()V

    return-void

    :cond_15
    sget-object v0, Lx/xjcx;->x3u4:Lx/xvdb;

    if-eqz v0, :cond_20

    sget-object v0, Lx/xjcx;->x3u4:Lx/xvdb;

    iget-boolean v0, v0, Lx/xvdb;->x3u4:Z

    if-eqz v0, :cond_20

    return-void

    :cond_20
    sget-object v0, Lx/x9b9;->x3u4:Ljava/lang/String;

    const/4 v1, 0x0

    sput-object v1, Lx/x9b9;->x3u4:Ljava/lang/String;

    invoke-static {v0, v1}, Lx/x9b9;->x3u4(Ljava/lang/String;Lx/xkb0;)V

    return-void
.end method

.method public static x3u4(ILjava/lang/String;)V
    .registers 12

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    const/4 v2, 0x0

    :try_start_3
    sget-object v3, Lx/x1at;->x9xs:Lx/xfi1;

    invoke-virtual {v3}, Lx/xfi1;->size()I

    move-result v3

    if-lt v1, v3, :cond_c

    goto :goto_21

    :cond_c
    sget-object v3, Lx/x1at;->x9xs:Lx/xfi1;

    invoke-virtual {v3, v1}, Lx/xfi1;->elementAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lx/xkb0;

    if-eqz v3, :cond_55

    iget-object v4, v3, Lx/xkb0;->x3u4:Lx/x5p9;

    if-eqz v4, :cond_55

    iget-object v4, v3, Lx/xkb0;->x3u4:Lx/x5p9;

    iget v2, v4, Lx/x5p9;->x3u4:I

    if-ne v2, p0, :cond_55

    move-object v2, v3

    :goto_21
    if-nez v2, :cond_5a

    sget-object v1, Lx/xkb0;->x3u4:[Lx/x5p9;

    if-eqz v1, :cond_5a

    if-ltz p0, :cond_5a

    sget-object v1, Lx/xkb0;->x3u4:[Lx/x5p9;

    array-length v1, v1

    if-ge p0, v1, :cond_5a

    sget-object v1, Lx/x9l5;->x3u4:[[Ljava/lang/String;

    invoke-static {v1, p0}, Lx/x17r;->x3u4([[Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_44

    array-length v3, v1

    const/4 v4, 0x6

    if-ge v3, v4, :cond_3b

    goto :goto_44

    :cond_3b
    const/4 v3, 0x5

    aget-object v1, v1, v3

    invoke-static {v1, v0}, Lx/x17r;->x3u4(Ljava/lang/String;I)I

    move-result v0

    move v9, v0

    goto :goto_45

    :cond_44
    :goto_44
    const/4 v9, 0x0

    :goto_45
    new-instance v3, Lx/xkb0;

    const/16 v6, -0x64

    const/16 v7, 0x64

    const/4 v5, 0x0

    move v8, p0

    move v4, p0

    invoke-direct/range {v3 .. v9}, Lx/xkb0;-><init>(IIIIII)V
    :try_end_51
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_51} :catch_53

    move-object v2, v3

    goto :goto_5a

    :catch_53
    move-exception v0

    goto :goto_5a

    :cond_55
    move v4, p0

    add-int/lit8 v1, v1, 0x1

    move p0, v4

    goto :goto_2

    :cond_5a
    :goto_5a
    invoke-static {p1, v2}, Lx/x9b9;->x3u4(Ljava/lang/String;Lx/xkb0;)V

    return-void
.end method

.method public static x3u4(Ljava/lang/String;)V
    .registers 2

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lx/x9b9;->x3u4(Ljava/lang/String;Lx/xkb0;)V

    return-void
.end method

.method private static x3u4(Ljava/lang/String;Lx/xkb0;)V
    .registers 4

    :try_start_0
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    sget-object v0, Lx/xjcx;->x3u4:Lx/x9jw;

    if-eqz v0, :cond_panel_ok

    iget-boolean v1, v0, Lx/x9jw;->x3u4:Z

    if-eqz v1, :cond_panel_ok

    invoke-virtual {v0}, Lx/x9jw;->x1dy()V

    :cond_panel_ok
    if-nez p0, :cond_6

    const-string p0, ""

    :cond_6
    invoke-static {p0, p1}, Lx/x004;->x3u4(Ljava/lang/String;Lx/xkb0;)V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_9} :catch_a

    goto :goto_d

    :catch_a
    move-exception p0

    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    :goto_d
    return-void
.end method

.method public static xvkd(Ljava/lang/String;)V
    .registers 10

    :try_start_0
    invoke-static {}, Lx/xab6;->x3u4()V

    invoke-static {}, Lx/xyhq;->x3u4()Lx/xyhq;

    move-result-object v0

    iget v0, v0, Lx/xyhq;->x5p9:I

    if-ltz v0, :cond_12

    sget-object v1, Lx/x1at;->x3u4:Lx/xeul;

    iget-object v1, v1, Lx/xeul;->x3u4:[[I

    array-length v1, v1

    if-lt v0, v1, :cond_13

    :cond_12
    const/4 v0, 0x0

    :cond_13
    new-instance v1, Lx/xkb0;

    sget-object v2, Lx/x1at;->x3u4:Lx/xeul;

    iget-object v2, v2, Lx/xeul;->x3u4:[[I

    aget-object v2, v2, v0

    const/4 v8, 0x2

    aget v7, v2, v8

    const/4 v2, 0x5

    const/4 v3, 0x0

    const/16 v4, -0x64

    const/16 v5, -0x64

    const/4 v6, 0x5

    invoke-direct/range {v1 .. v7}, Lx/xkb0;-><init>(IIIIII)V
    :try_end_28
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_28} :catch_38

    const/4 v2, 0x5

    :try_start_29
    iput v2, v1, Lx/xkb0;->x652:I

    sget-object v2, Lx/x1at;->x3u4:Lx/xeul;

    iget-object v2, v2, Lx/xeul;->x3u4:[[I

    aget-object v0, v2, v0

    aget v0, v0, v8

    iput v0, v1, Lx/xkb0;->xuhh:I
    :try_end_35
    .catch Ljava/lang/Exception; {:try_start_29 .. :try_end_35} :catch_36

    goto :goto_3a

    :catch_36
    move-exception v0

    goto :goto_3a

    :catch_38
    move-exception v0

    const/4 v1, 0x0

    :goto_3a
    invoke-static {p0, v1}, Lx/x9b9;->x3u4(Ljava/lang/String;Lx/xkb0;)V

    return-void
.end method
