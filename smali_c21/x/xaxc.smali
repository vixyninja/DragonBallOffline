.class final Lx/xaxc;
.super Lx/xryf;


# direct methods
.method constructor <init>()V
    .registers 2

    const-string v0, "afk-resident"

    invoke-direct {p0, v0}, Lx/xryf;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method x3u4(IILjava/lang/String;BILx/x9io;)Lx/x6we;
    .registers 7

    invoke-static {p2, p3, p4, p5}, Lx/xle6;->x3u4(ILjava/lang/String;BI)Lx/x6we;

    move-result-object p1

    invoke-static {}, Lx/xle6;->x4qd()I

    move-result p2

    invoke-static {p2}, Lx/xle6;->xvkd(I)J

    move-result-wide p2

    invoke-static {p2, p3}, Lmod/core/PlayerSave;->capAfkPower(J)J

    move-result-wide p2

    iput-wide p2, p1, Lx/x6we;->x3u4:J

    invoke-static {p1}, Lx/xle6;->x3u4(Lx/x6we;)Lx/x6we;

    sget-object p2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    return-object p1
.end method
