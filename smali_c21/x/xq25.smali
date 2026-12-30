.class public final Lx/xq25;
.super Ljava/lang/Object;


# static fields
.field private static x004:I

.field private static final x004:[Ljava/lang/String;

.field private static x3u4:I

.field private static x3u4:J

.field private static x3u4:Lx/xkb0;

.field private static x3u4:Z

.field private static final x3u4:[Ljava/lang/String;

.field private static x4qd:I

.field private static xvkd:I

.field private static final xvkd:[Ljava/lang/String;

.field private static xyhq:I

.field private static final xyhq:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 8

    const-string v0, "Thay\nChi\u00eau 2-3\n\u0110\u1ec7 t\u1eed"

    const-string v1, "\u0110i\u1ec1u \u01b0\u1edbc\nkh\u00e1c"

    const-string v2, "Gi\u00e0u c\u00f3\n+2 T\u1ef7\nV\u00e0ng"

    const-string v3, "G\u0103ng tay\n\u0111ang mang\nl\u00ean 1 c\u1ea5p"

    const-string v4, "Ch\u00ed m\u1ea1ng\nG\u1ed1c +2%"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lx/xq25;->x3u4:[Ljava/lang/String;

    const-string v6, "N\u00e2ng skill 5\n\u0111\u1ec7 t\u1eed\n+1 c\u1ea5p"

    const-string v7, "\u0110i\u1ec1u \u01b0\u1edbc\nkh\u00e1c"

    const-string v1, "\u0110\u1eb9p trai\nnh\u1ea5t\nV\u0169 tr\u1ee5"

    const-string v2, "Gi\u00e0u c\u00f3\n+15K\nNg\u1ecdc"

    const-string v3, "+1 T\u1ef7\nS\u1ee9c m\u1ea1nh\nv\u00e0 ti\u1ec1m\nn\u0103ng"

    const-string v4, "G\u0103ng tay \u0111\u1ec7\n\u0111ang mang\nl\u00ean 1 c\u1ea5p"

    const-string v5, "Thay\nChi\u00eau 4\n\u0110\u1ec7 t\u1eed"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lx/xq25;->xvkd:[Ljava/lang/String;

    const-string v0, "+20 Tr\nS\u1ee9c m\u1ea1nh\nv\u00e0 ti\u1ec1m n\u0103ng"

    const-string v1, "Gi\u00e0u c\u00f3\n+200 Tr\nV\u00e0ng"

    const-string v2, "Gi\u00e0u c\u00f3\n+2K\nNg\u1ecdc"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lx/xq25;->xyhq:[Ljava/lang/String;

    const-string v0, "+2 Tr\nS\u1ee9c m\u1ea1nh\nv\u00e0 ti\u1ec1m n\u0103ng"

    const-string v1, "Gi\u00e0u c\u00f3\n+20 Tr\nV\u00e0ng"

    const-string v2, "Gi\u00e0u c\u00f3\n+200\nNg\u1ecdc"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lx/xq25;->x004:[Ljava/lang/String;

    invoke-static {}, Lx/x92o;->x3u4()J

    move-result-wide v0

    invoke-static {}, Lx/x92o;->x3u4()J

    move-result-wide v2

    const/16 v4, 0x20

    ushr-long/2addr v2, v4

    xor-long/2addr v0, v2

    long-to-int v1, v0

    sput v1, Lx/xq25;->x4qd:I

    return-void
.end method

.method private static x004()V
    .registers 2

    const/4 v0, 0x1

    sput v0, Lx/xq25;->x3u4:I

    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "G\u1ecdi\nR\u1ed3ng Th\u1ea7n\n"

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    sget v1, Lx/xq25;->xvkd:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, " Sao"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "H\u01b0\u1edbng\nd\u1eabn th\u00eam\n(m\u1edbi)"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "B\u1ea1n mu\u1ed1n g\u1ecdi r\u1ed3ng th\u1ea7n ?"

    invoke-static {v1, v0}, Lx/xq25;->x3u4(Ljava/lang/String;[Ljava/lang/String;)V

    return-void
.end method

.method private static x3u4(I)I
    .registers 3

    sget v0, Lx/xq25;->x4qd:I

    sget v1, Lx/xq25;->x4qd:I

    shl-int/lit8 v1, v1, 0xd

    xor-int/2addr v0, v1

    sput v0, Lx/xq25;->x4qd:I

    sget v0, Lx/xq25;->x4qd:I

    sget v1, Lx/xq25;->x4qd:I

    ushr-int/lit8 v1, v1, 0x11

    xor-int/2addr v0, v1

    sput v0, Lx/xq25;->x4qd:I

    sget v0, Lx/xq25;->x4qd:I

    sget v1, Lx/xq25;->x4qd:I

    shl-int/lit8 v1, v1, 0x5

    xor-int/2addr v0, v1

    sput v0, Lx/xq25;->x4qd:I

    sget v0, Lx/xq25;->x4qd:I

    const v1, 0x7fffffff

    and-int/2addr v0, v1

    const/4 v1, 0x1

    if-gt p0, v1, :cond_26

    const/4 p0, 0x0

    goto :goto_28

    :cond_26
    rem-int p0, v0, p0

    :goto_28
    return p0
.end method

.method private static x3u4(II)I
    .registers 4

    const v0, 0x7fffffff

    sub-int v1, v0, p1

    if-le p0, v1, :cond_8

    goto :goto_a

    :cond_8
    add-int v0, p0, p1

    :goto_a
    return v0
.end method

.method private static x3u4(Lx/x7cd;I)I
    .registers 4

    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lx/x7cd;->x004:[Lx/xe73;

    array-length v1, v1

    if-lt v0, v1, :cond_8

    const/4 p0, -0x1

    return p0

    :cond_8
    iget-object v1, p0, Lx/x7cd;->x004:[Lx/xe73;

    aget-object v1, v1, v0

    if-eqz v1, :cond_21

    iget-object v1, p0, Lx/x7cd;->x004:[Lx/xe73;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lx/xe73;->x3u4()Z

    move-result v1

    if-nez v1, :cond_21

    iget-object v1, p0, Lx/x7cd;->x004:[Lx/xe73;

    aget-object v1, v1, v0

    iget v1, v1, Lx/xe73;->x3u4:I

    if-ne v1, p1, :cond_21

    return v0

    :cond_21
    add-int/lit8 v0, v0, 0x1

    goto :goto_1
.end method

.method private static x3u4(Lx/xe73;I)I
    .registers 4

    invoke-virtual {p0}, Lx/xe73;->xvkd()V

    const/4 v0, 0x0

    :goto_4
    iget v1, p0, Lx/xe73;->x4qd:I

    if-lt v0, v1, :cond_a

    const/4 p0, -0x1

    return p0

    :cond_a
    iget-object v1, p0, Lx/xe73;->x3u4:[I

    aget v1, v1, v0

    if-ne v1, p1, :cond_11

    return v0

    :cond_11
    add-int/lit8 v0, v0, 0x1

    goto :goto_4
.end method

.method private static x3u4(JJ)J
    .registers 9

    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-gez v2, :cond_7

    move-wide p0, v0

    :cond_7
    const-wide v0, 0x7fffffffffffffffL

    sub-long v2, v0, p2

    cmp-long v4, p0, v2

    if-lez v4, :cond_13

    goto :goto_15

    :cond_13
    add-long v0, p0, p2

    :goto_15
    return-wide v0
.end method

.method private static x3u4()Lx/xkb0;
    .registers 8

    sget-object v0, Lx/xq25;->x3u4:Lx/xkb0;

    if-eqz v0, :cond_7

    sget-object v0, Lx/xq25;->x3u4:Lx/xkb0;

    return-object v0

    :cond_7
    :try_start_7
    invoke-static {}, Lx/xyhq;->x3u4()Lx/xyhq;

    move-result-object v0

    iget v0, v0, Lx/xyhq;->x5p9:I

    sget-object v1, Lx/x1at;->x3u4:Lx/xeul;

    iget-object v1, v1, Lx/xeul;->x3u4:[[I

    aget-object v0, v1, v0

    const/4 v1, 0x2

    aget v0, v0, v1
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_16} :catch_18

    move v7, v0

    goto :goto_1b

    :catch_18
    move-exception v0

    const/4 v0, 0x0

    const/4 v7, 0x0

    :goto_1b
    new-instance v1, Lx/xkb0;

    const/16 v5, 0x64

    const/16 v6, 0x18

    const/16 v2, 0x18

    const/4 v3, 0x0

    const/16 v4, -0x64

    invoke-direct/range {v1 .. v7}, Lx/xkb0;-><init>(IIIIII)V

    sput-object v1, Lx/xq25;->x3u4:Lx/xkb0;

    sget-object v0, Lx/xq25;->x3u4:Lx/xkb0;

    const/16 v1, 0x18

    iput v1, v0, Lx/xkb0;->x652:I

    sget-object v0, Lx/xq25;->x3u4:Lx/xkb0;

    iput v7, v0, Lx/xkb0;->xuhh:I

    sget-object v0, Lx/xq25;->x3u4:Lx/xkb0;

    return-object v0
.end method

.method public static x3u4()V
    .registers 5

    sget-boolean v0, Lx/xq25;->x3u4:Z

    if-eqz v0, :cond_12

    invoke-static {}, Lx/x92o;->x3u4()J

    move-result-wide v0

    sget-wide v2, Lx/xq25;->x3u4:J

    cmp-long v4, v0, v2

    if-ltz v4, :cond_12

    const/4 v0, 0x0

    invoke-static {v0}, Lx/xq25;->x3u4(Z)V

    :cond_12
    return-void
.end method

.method private static x3u4(I)V
    .registers 2

    sget-boolean v0, Lx/xq25;->x3u4:Z

    if-nez v0, :cond_5

    return-void

    :cond_5
    sput p0, Lx/xq25;->x3u4:I

    const-string v0, "Ta s\u1ebd ban cho ng\u01b0\u1eddi 1 \u0111i\u1ec1u \u01b0\u1edbc, ng\u01b0\u01a1i c\u00f3 5 ph\u00fat, h\u00e3y suy ngh\u0129 th\u1eadt k\u1ef9 tr\u01b0\u1edbc khi quy\u1ebft \u0111\u1ecbnh"

    invoke-static {p0}, Lx/xq25;->x3u4(I)[Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lx/xq25;->x3u4(Ljava/lang/String;[Ljava/lang/String;)V

    return-void
.end method

.method private static x3u4(Ljava/lang/String;[Ljava/lang/String;)V
    .registers 4

    if-nez p1, :cond_3

    return-void

    :cond_3
    sget-object v0, Lx/xjcx;->x3u4:Lx/x9jw;

    if-eqz v0, :cond_sh_panel_ok

    iget-boolean v1, v0, Lx/x9jw;->x3u4:Z

    if-eqz v1, :cond_sh_panel_ok

    invoke-virtual {v0}, Lx/x9jw;->x1dy()V

    :cond_sh_panel_ok
    invoke-static {}, Lx/xq25;->x3u4()Lx/xkb0;

    move-result-object v0

    invoke-static {p1, v0}, Lx/x1at;->x3u4([Ljava/lang/String;Lx/xkb0;)V

    const p1, 0x186a0

    invoke-static {p0, p1, v0}, Lx/x004;->x3u4(Ljava/lang/String;ILx/xkb0;)Lx/x004;

    return-void
.end method

.method private static x3u4(Lx/x7cd;I)V
    .registers 4

    if-ltz p1, :cond_27

    iget-object v0, p0, Lx/x7cd;->x004:[Lx/xe73;

    array-length v0, v0

    if-ge p1, v0, :cond_27

    iget-object v0, p0, Lx/x7cd;->x004:[Lx/xe73;

    aget-object v0, v0, p1

    if-nez v0, :cond_e

    goto :goto_27

    :cond_e
    iget-object v0, p0, Lx/x7cd;->x004:[Lx/xe73;

    aget-object v0, v0, p1

    iget v1, v0, Lx/xe73;->xvkd:I

    add-int/lit8 v1, v1, -0x1

    iput v1, v0, Lx/xe73;->xvkd:I

    iget-object v0, p0, Lx/x7cd;->x004:[Lx/xe73;

    aget-object v0, v0, p1

    iget v0, v0, Lx/xe73;->xvkd:I

    if-gtz v0, :cond_27

    iget-object p0, p0, Lx/x7cd;->x004:[Lx/xe73;

    aget-object p0, p0, p1

    invoke-virtual {p0}, Lx/xe73;->x3u4()V

    :cond_27
    :goto_27
    return-void
.end method

.method private static x3u4(Lx/x7cd;J)V
    .registers 3

    invoke-static {p0, p1, p2}, Lx/xc40;->xyhq(Lx/x7cd;J)J

    return-void
.end method

.method private static x3u4(Lx/x7cd;JZ)V
    .registers 8

    invoke-static {p0, p1, p2}, Lx/xc40;->xvkd(Lx/x7cd;J)J

    move-result-wide p1

    iget-byte v0, p0, Lx/x7cd;->xyhq:B

    invoke-static {v0}, Lx/xvzj;->x3u4(I)J

    move-result-wide v0

    if-eqz p3, :cond_1d

    iget-wide v2, p0, Lx/x7cd;->x4qd:J

    cmp-long p3, v2, v0

    if-ltz p3, :cond_1d

    iput-wide v0, p0, Lx/x7cd;->x4qd:J

    iget-wide v0, p0, Lx/x7cd;->xz82:J

    invoke-static {v0, v1, p1, p2}, Lx/xq25;->x3u4(JJ)J

    move-result-wide p1

    iput-wide p1, p0, Lx/x7cd;->xz82:J

    return-void

    :cond_1d
    invoke-static {p0, p1, p2, p1, p2}, Lx/xpp4;->x3u4(Lx/x7cd;JJ)J

    return-void
.end method

.method private static x3u4(Lx/xe73;II)V
    .registers 4

    invoke-static {p0, p1}, Lx/xq25;->x3u4(Lx/xe73;I)I

    move-result v0

    if-ltz v0, :cond_b

    iget-object p1, p0, Lx/xe73;->xvkd:[I

    aput p2, p1, v0

    goto :goto_e

    :cond_b
    invoke-virtual {p0, p1, p2}, Lx/xe73;->x3u4(II)V

    :goto_e
    invoke-virtual {p0}, Lx/xe73;->xvkd()V

    return-void
.end method

.method private static x3u4(Z)V
    .registers 3

    sget-object v0, Lx/xjcx;->x3u4:Lx/xvdb;

    const/4 v1, 0x0

    if-eqz v0, :cond_9

    sget-object v0, Lx/xjcx;->x3u4:Lx/xvdb;

    iput-boolean v1, v0, Lx/xvdb;->x3u4:Z

    :cond_9
    invoke-static {v1}, Lx/xq25;->xvkd(Z)V

    sput-boolean v1, Lx/xq25;->x3u4:Z

    sput v1, Lx/xq25;->x3u4:I

    const-wide/16 v0, 0x0

    sput-wide v0, Lx/xq25;->x3u4:J

    if-eqz p0, :cond_19

    const-string p0, "\u0110i\u1ec1u \u01b0\u1edbc c\u1ee7a ng\u01b0\u01a1i \u0111\u00e3 tr\u1edf th\u00e0nh s\u1ef1 th\u1eadt\nH\u1eb9n g\u1eb7p ng\u01b0\u01a1i l\u1ea7n sau, ta \u0111i ng\u1ee7 \u0111\u00e2y, b\u00e1i bai"

    goto :goto_1b

    :cond_19
    const-string p0, "Ta bu\u1ed3n ng\u1ee7 qu\u00e1 r\u1ed3i\nH\u1eb9n g\u1eb7p ng\u01b0\u01a1i l\u1ea7n sau, ta \u0111i \u0111\u00e2y, b\u00e1i bai"

    :goto_1b
    invoke-static {p0}, Lx/x9b9;->xvkd(Ljava/lang/String;)V

    return-void
.end method

.method private static x3u4()Z
    .registers 3

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v0

    iget-object v0, v0, Lx/x15f;->x3u4:Lx/x7cd;

    sget v1, Lx/xq25;->xyhq:I

    sget v2, Lx/xq25;->x004:I

    invoke-static {v0, v1, v2}, Lx/xq25;->x3u4(Lx/x7cd;II)Z

    move-result v0

    and-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public static x3u4(I)Z
    .registers 4

    const/16 v0, 0xe

    if-lt p0, v0, :cond_51

    const/16 v0, 0x14

    if-le p0, v0, :cond_9

    goto :goto_51

    :cond_9
    sget-boolean v0, Lx/xq25;->x3u4:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_14

    const-string p0, "Kh\u00f4ng th\u1ec3 th\u1ef1c hi\u1ec7n"

    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return v1

    :cond_14
    add-int/lit8 p0, p0, -0xd

    sput p0, Lx/xq25;->xvkd:I

    sget p0, Lx/xq25;->xvkd:I

    const/4 v0, 0x3

    const-string v2, "H\u01b0\u1edbng\nd\u1eabn th\u00eam\n(m\u1edbi)"

    if-gt p0, v0, :cond_42

    sput v1, Lx/xq25;->x3u4:I

    new-instance p0, Ljava/lang/StringBuffer;

    const-string v0, "G\u1ecdi\nR\u1ed3ng Th\u1ea7n\n"

    invoke-direct {p0, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    sget v0, Lx/xq25;->xvkd:I

    invoke-virtual {p0, v0}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object p0

    const-string v0, " Sao"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {v2, p0}, [Ljava/lang/String;

    move-result-object p0

    const-string v0, "B\u1ea1n mu\u1ed1n g\u1ecdi r\u1ed3ng th\u1ea7n ?"

    invoke-static {v0, p0}, Lx/xq25;->x3u4(Ljava/lang/String;[Ljava/lang/String;)V

    goto :goto_50

    :cond_42
    const/4 p0, 0x2

    sput p0, Lx/xq25;->x3u4:I

    const-string p0, "OK"

    filled-new-array {v2, p0}, [Ljava/lang/String;

    move-result-object p0

    const-string v0, "B\u1ea1n ch\u1ec9 c\u00f3 th\u1ec3 g\u1ecdi r\u1ed3ng t\u1eeb ng\u1ecdc 3 sao, 2 sao, 1 sao"

    invoke-static {v0, p0}, Lx/xq25;->x3u4(Ljava/lang/String;[Ljava/lang/String;)V

    :goto_50
    return v1

    :cond_51
    :goto_51
    const/4 p0, 0x0

    return p0
.end method

.method private static x3u4(Lx/x7cd;)Z
    .registers 7

    iget-byte v0, p0, Lx/x7cd;->x3u4:B

    const/4 v1, 0x1

    if-nez v0, :cond_8

    const/16 v0, 0xe3

    goto :goto_11

    :cond_8
    iget-byte v0, p0, Lx/x7cd;->x3u4:B

    if-ne v0, v1, :cond_f

    const/16 v0, 0xe4

    goto :goto_11

    :cond_f
    const/16 v0, 0xe5

    :goto_11
    const/4 v2, -0x1

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Lx/xe73;->x3u4(IIII)Lx/xe73;

    move-result-object v0

    const/4 v2, 0x5

    const/16 v4, 0xa

    invoke-static {v2, v4}, Lx/xq25;->xvkd(II)I

    move-result v2

    const/16 v5, 0x61

    invoke-virtual {v0, v5, v2}, Lx/xe73;->x3u4(II)V

    const/16 v2, 0x14

    invoke-static {v4, v2}, Lx/xq25;->xvkd(II)I

    move-result v2

    const/16 v4, 0x4d

    invoke-virtual {v0, v4, v2}, Lx/xe73;->x3u4(II)V

    iget-object v2, p0, Lx/x7cd;->x004:[Lx/xe73;

    invoke-static {v2, v0}, Lx/xkj0;->x3u4([Lx/xe73;Lx/xe73;)I

    move-result v2

    if-gez v2, :cond_3c

    const-string p0, "H\u00e0nh trang \u0111\u00e3 \u0111\u1ea7y"

    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return v3

    :cond_3c
    iget-object p0, p0, Lx/x7cd;->x004:[Lx/xe73;

    aput-object v0, p0, v2

    return v1
.end method

.method private static x3u4(Lx/x7cd;II)Z
    .registers 10

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x3

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-ne p1, v1, :cond_39

    if-nez p2, :cond_12

    const-wide/32 p1, 0x77359400

    invoke-static {p0, p1, p2}, Lx/xq25;->x3u4(Lx/x7cd;J)V

    return v3

    :cond_12
    if-ne p2, v3, :cond_1e

    iget-object p0, p0, Lx/x7cd;->xyhq:[Lx/xe73;

    aget-object p0, p0, v2

    invoke-static {p0, v0}, Lx/xq25;->x3u4(Lx/xe73;Z)Z

    move-result p0

    :goto_1c
    and-int/2addr p0, v3

    return p0

    :cond_1e
    if-ne p2, v2, :cond_32

    iget p1, p0, Lx/x7cd;->xt2k:I

    const/16 p2, 0x9

    if-ge p1, p2, :cond_2c

    iget p1, p0, Lx/x7cd;->xt2k:I

    add-int/2addr p1, v2

    iput p1, p0, Lx/x7cd;->xt2k:I

    return v3

    :cond_2c
    const-string p0, "\u0110i\u1ec1u \u01b0\u1edbc n\u00e0y \u0111\u00e3 qu\u00e1 s\u1ee9c v\u1edbi ta, ta s\u1ebd cho ng\u01b0\u01a1i ch\u1ecdn l\u1ea1i"

    :goto_2e
    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return v0

    :cond_32
    if-ne p2, v1, :cond_cc

    invoke-static {}, Lx/xg8h;->x1oh()Z

    move-result p0

    goto :goto_1c

    :cond_39
    const/4 v4, 0x5

    const/4 v5, 0x4

    if-ne p1, v5, :cond_84

    if-nez p2, :cond_44

    invoke-static {p0}, Lx/xq25;->x3u4(Lx/x7cd;)Z

    move-result p0

    goto :goto_1c

    :cond_44
    if-ne p2, v3, :cond_55

    iget p1, p0, Lx/x7cd;->x4qd:I

    const/16 p2, 0x3a98

    invoke-static {p0, p2}, Lx/xc40;->xvkd(Lx/x7cd;I)I

    move-result p2

    invoke-static {p1, p2}, Lx/xq25;->x3u4(II)I

    move-result p1

    iput p1, p0, Lx/x7cd;->x4qd:I

    return v3

    :cond_55
    if-ne p2, v2, :cond_5e

    const-wide/32 p1, 0x3b9aca00

    invoke-static {p0, p1, p2, v3}, Lx/xq25;->x3u4(Lx/x7cd;JZ)V

    return v3

    :cond_5e
    if-ne p2, v1, :cond_76

    iget-boolean p1, p0, Lx/x7cd;->x5p9:Z

    if-nez p1, :cond_67

    const-string p0, "Ng\u01b0\u01a1i \u0111\u00e2u c\u00f3 \u0111\u1ec7 t\u1eed"

    goto :goto_2e

    :cond_67
    iget-object p1, p0, Lx/x7cd;->x3u4:[Lx/xe73;

    aget-object p1, p1, v2

    invoke-static {p1, v3}, Lx/xq25;->x3u4(Lx/xe73;Z)Z

    move-result p1

    if-nez p1, :cond_72

    return v0

    :cond_72
    invoke-static {p0}, Lx/xg8h;->x004(Lx/x7cd;)V

    return v3

    :cond_76
    if-ne p2, v5, :cond_7d

    invoke-static {p0}, Lx/xg8h;->x3u4(Lx/x7cd;)Z

    move-result p0

    goto :goto_1c

    :cond_7d
    if-ne p2, v4, :cond_cc

    invoke-static {p0}, Lx/xg8h;->xvkd(Lx/x7cd;)Z

    move-result p0

    goto :goto_1c

    :cond_84
    const-wide/32 v5, 0x1312d00

    if-ne p1, v4, :cond_a9

    if-nez p2, :cond_9a

    iget p1, p0, Lx/x7cd;->x4qd:I

    const/16 p2, 0x7d0

    invoke-static {p0, p2}, Lx/xc40;->xvkd(Lx/x7cd;I)I

    move-result p2

    invoke-static {p1, p2}, Lx/xq25;->x3u4(II)I

    move-result p1

    iput p1, p0, Lx/x7cd;->x4qd:I

    return v3

    :cond_9a
    if-ne p2, v3, :cond_a0

    invoke-static {p0, v5, v6, v0}, Lx/xq25;->x3u4(Lx/x7cd;JZ)V

    return v3

    :cond_a0
    if-ne p2, v2, :cond_cc

    const-wide/32 p1, 0xbebc200

    invoke-static {p0, p1, p2}, Lx/xq25;->x3u4(Lx/x7cd;J)V

    return v3

    :cond_a9
    const/4 v1, 0x6

    if-ne p1, v1, :cond_cc

    if-nez p2, :cond_bd

    iget p1, p0, Lx/x7cd;->x4qd:I

    const/16 p2, 0xc8

    invoke-static {p0, p2}, Lx/xc40;->xvkd(Lx/x7cd;I)I

    move-result p2

    invoke-static {p1, p2}, Lx/xq25;->x3u4(II)I

    move-result p1

    iput p1, p0, Lx/x7cd;->x4qd:I

    return v3

    :cond_bd
    if-ne p2, v3, :cond_c6

    const-wide/32 p1, 0x1e8480

    invoke-static {p0, p1, p2, v0}, Lx/xq25;->x3u4(Lx/x7cd;JZ)V

    return v3

    :cond_c6
    if-ne p2, v2, :cond_cc

    invoke-static {p0, v5, v6}, Lx/xq25;->x3u4(Lx/x7cd;J)V

    return v3

    :cond_cc
    return v0
.end method

.method private static x3u4(Lx/xe73;Z)Z
    .registers 6

    const/4 v0, 0x0

    if-eqz p0, :cond_3c

    invoke-virtual {p0}, Lx/xe73;->x3u4()Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_3c

    :cond_a
    const/16 v1, 0x48

    invoke-virtual {p0, v1}, Lx/xe73;->x3u4(I)I

    move-result v2

    const/4 v3, 0x7

    if-lt v2, v3, :cond_1e

    if-eqz p1, :cond_18

    const-string p0, "G\u0103ng tay c\u1ee7a \u0111\u1ec7 ng\u01b0\u01a1i \u0111\u00e3 \u0111\u1ea1t c\u1ea5p t\u1ed1i \u0111a"

    goto :goto_1a

    :cond_18
    const-string p0, "G\u0103ng tay c\u1ee7a ng\u01b0\u01a1i \u0111\u00e3 \u0111\u1ea1t c\u1ea5p t\u1ed1i \u0111a"

    :goto_1a
    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return v0

    :cond_1e
    const/4 p1, 0x1

    add-int/2addr v2, p1

    invoke-static {p0, v1, v2}, Lx/xq25;->x3u4(Lx/xe73;II)V

    invoke-static {p0, v0}, Lx/xq25;->x3u4(Lx/xe73;I)I

    move-result v0

    if-ltz v0, :cond_38

    iget-object v1, p0, Lx/xe73;->xvkd:[I

    aget v2, v1, v0

    iget-object v3, p0, Lx/xe73;->xvkd:[I

    aget v3, v3, v0

    mul-int/lit8 v3, v3, 0xa

    div-int/lit8 v3, v3, 0x64

    add-int/2addr v2, v3

    aput v2, v1, v0

    :cond_38
    invoke-virtual {p0}, Lx/xe73;->xvkd()V

    return p1

    :cond_3c
    :goto_3c
    if-eqz p1, :cond_41

    const-string p0, "\u0110\u1ec7 ng\u01b0\u01a1i hi\u1ec7n t\u1ea1i c\u00f3 \u0111eo g\u0103ng \u0111\u00e2u"

    goto :goto_43

    :cond_41
    const-string p0, "Ng\u01b0\u01a1i hi\u1ec7n t\u1ea1i c\u00f3 \u0111eo g\u0103ng \u0111\u00e2u"

    :goto_43
    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return v0
.end method

.method public static x3u4([B)Z
    .registers 6

    sget v0, Lx/xq25;->x3u4:I

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    :cond_6
    const/4 v0, 0x1

    :try_start_7
    new-instance v2, Ljava/io/DataInputStream;

    new-instance v3, Ljava/io/ByteArrayInputStream;

    invoke-direct {v3, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {v2, v3}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-virtual {v2}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result p0

    invoke-virtual {v2}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v2

    const/16 v3, 0x18

    if-eq p0, v3, :cond_1e

    return v1

    :cond_1e
    sget p0, Lx/xq25;->x3u4:I
    :try_end_20
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_20} :catch_94

    const/4 v3, 0x2

    const-string v4, "C\u00f3 3 c\u00e1ch g\u1ecdi r\u1ed3ng th\u1ea7n. G\u1ecdi t\u1eeb ng\u1ecdc 1 sao, g\u1ecdi t\u1eeb ng\u1ecdc 2 sao, ho\u1eb7c g\u1ecdi t\u1eeb ng\u1ecdc 3 sao\nC\u00e1c ng\u1ecdc 4 sao \u0111\u1ebfn 7 sao kh\u00f4ng th\u1ec3 g\u1ecdi r\u1ed3ng th\u1ea7n \u0111\u01b0\u1ee3c\n\u0110\u1ec3 g\u1ecdi r\u1ed3ng 1 sao c\u1ea7n ng\u1ecdc t\u1eeb 1 sao \u0111\u1ebfn 7 sao\n\u0110\u1ec3 g\u1ecdi r\u1ed3ng 2 sao c\u1ea7n ng\u1ecdc t\u1eeb 2 sao \u0111\u1ebfn 7 sao\n\u0110\u1ec3 g\u1ecdi r\u1ed3ng 3 sao c\u1ea7n ng\u1ecdc t\u1eeb 3 sao \u0111\u1ebfn 7 sao\nR\u1ed3ng 3 sao: +200 Ng\u1ecdc, +2 tri\u1ec7u SM/TN, ho\u1eb7c +20 tri\u1ec7u V\u00e0ng\nR\u1ed3ng 2 sao: +2K Ng\u1ecdc, +20 tri\u1ec7u SM/TN, ho\u1eb7c +200 tri\u1ec7u V\u00e0ng\nR\u1ed3ng 1 sao c\u00f3 c\u00e1c \u0111i\u1ec1u \u01b0\u1edbc n\u00e2ng g\u0103ng, ch\u00ed m\u1ea1ng R\u1ed3ng Th\u1ea7n, \u0111\u1ed5i chi\u00eau \u0111\u1ec7 t\u1eed, n\u00e2ng skill 5 \u0111\u1ec7 t\u1eed, Avatar VIP, Ng\u1ecdc v\u00e0 SM/TN\nNg\u1ecdc r\u1ed3ng s\u1ebd m\u1ea5t ngay khi g\u1ecdi r\u1ed3ng d\u00f9 b\u1ea1n c\u00f3 \u01b0\u1edbc hay kh\u00f4ng\nQu\u00e1 5 ph\u00fat n\u1ebfu kh\u00f4ng \u01b0\u1edbc r\u1ed3ng th\u1ea7n s\u1ebd bay m\u1ea5t"

    if-ne p0, v3, :cond_2d

    :try_start_25
    sput v1, Lx/xq25;->x3u4:I

    if-nez v2, :cond_2c

    invoke-static {v4}, Lx/x9b9;->xvkd(Ljava/lang/String;)V

    :cond_2c
    return v0

    :cond_2d
    sget p0, Lx/xq25;->x3u4:I

    if-ne p0, v0, :cond_3d

    if-nez v2, :cond_39

    sput v1, Lx/xq25;->x3u4:I

    invoke-static {v4}, Lx/x9b9;->xvkd(Ljava/lang/String;)V

    goto :goto_3c

    :cond_39
    invoke-static {}, Lx/xq25;->xyhq()V

    :goto_3c
    return v0

    :cond_3d
    sget p0, Lx/xq25;->x3u4:I

    const/4 v1, 0x4

    const/4 v3, 0x3

    if-ne p0, v3, :cond_4d

    sget-object p0, Lx/xq25;->x3u4:[Ljava/lang/String;

    array-length p0, p0

    sub-int/2addr p0, v0

    if-ne v2, p0, :cond_4d

    invoke-static {v1}, Lx/xq25;->x3u4(I)V

    return v0

    :cond_4d
    sget p0, Lx/xq25;->x3u4:I

    if-ne p0, v1, :cond_5b

    sget-object p0, Lx/xq25;->xvkd:[Ljava/lang/String;

    array-length p0, p0

    sub-int/2addr p0, v0

    if-ne v2, p0, :cond_5b

    invoke-static {v3}, Lx/xq25;->x3u4(I)V

    return v0

    :cond_5b
    sget p0, Lx/xq25;->x3u4:I

    const/4 v1, 0x7

    if-ne p0, v1, :cond_70

    if-nez v2, :cond_6c

    invoke-static {}, Lx/xq25;->x3u4()Z

    move-result p0

    if-eqz p0, :cond_6c

    invoke-static {}, Lx/xq25;->xz82()V

    goto :goto_6f

    :cond_6c
    invoke-static {}, Lx/xq25;->x4qd()V

    :goto_6f
    return v0

    :cond_70
    sget p0, Lx/xq25;->x3u4:I

    invoke-static {p0}, Lx/xq25;->x3u4(I)[Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_93

    if-ltz v2, :cond_93

    array-length v3, p0

    if-lt v2, v3, :cond_7e

    goto :goto_93

    :cond_7e
    sget v3, Lx/xq25;->x3u4:I

    sput v3, Lx/xq25;->xyhq:I

    sput v2, Lx/xq25;->x004:I

    sput v1, Lx/xq25;->x3u4:I

    const-string v1, "Ng\u01b0\u01a1i c\u00f3 ch\u1eafc mu\u1ed1n \u01b0\u1edbc?"

    aget-object p0, p0, v2

    const-string v2, "T\u1eeb ch\u1ed1i"

    filled-new-array {p0, v2}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lx/xq25;->x3u4(Ljava/lang/String;[Ljava/lang/String;)V
    :try_end_93
    .catch Ljava/lang/Exception; {:try_start_25 .. :try_end_93} :catch_94

    :cond_93
    :goto_93
    return v0

    :catch_94
    move-exception p0

    return v0
.end method

.method private static x3u4(I)[Ljava/lang/String;
    .registers 2

    const/4 v0, 0x3

    if-ne p0, v0, :cond_6

    sget-object p0, Lx/xq25;->x3u4:[Ljava/lang/String;

    return-object p0

    :cond_6
    const/4 v0, 0x4

    if-ne p0, v0, :cond_c

    sget-object p0, Lx/xq25;->xvkd:[Ljava/lang/String;

    return-object p0

    :cond_c
    const/4 v0, 0x5

    if-ne p0, v0, :cond_12

    sget-object p0, Lx/xq25;->xyhq:[Ljava/lang/String;

    return-object p0

    :cond_12
    const/4 v0, 0x6

    if-ne p0, v0, :cond_18

    sget-object p0, Lx/xq25;->x004:[Ljava/lang/String;

    return-object p0

    :cond_18
    const/4 p0, 0x0

    return-object p0
.end method

.method private static x4qd()V
    .registers 1

    sget v0, Lx/xq25;->xyhq:I

    invoke-static {v0}, Lx/xq25;->x3u4(I)V

    return-void
.end method

.method private static xvkd(II)I
    .registers 2

    sub-int/2addr p1, p0

    add-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lx/xq25;->x3u4(I)I

    move-result p1

    add-int/2addr p0, p1

    return p0
.end method

.method public static xvkd()V
    .registers 2

    sget-boolean v0, Lx/xq25;->x3u4:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    invoke-static {v1}, Lx/xq25;->xvkd(Z)V

    :cond_8
    sput-boolean v1, Lx/xq25;->x3u4:Z

    sput v1, Lx/xq25;->x3u4:I

    sput v1, Lx/xq25;->xyhq:I

    const/4 v0, -0x1

    sput v0, Lx/xq25;->x004:I

    sput v1, Lx/xq25;->xvkd:I

    const-wide/16 v0, 0x0

    sput-wide v0, Lx/xq25;->x3u4:J

    const/4 v0, 0x0

    sput-object v0, Lx/xq25;->x3u4:Lx/xkb0;

    return-void
.end method

.method private static xvkd(Z)V
    .registers 5

    :try_start_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    new-instance v1, Ljava/io/DataOutputStream;

    invoke-direct {v1, v0}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    const/4 v2, 0x0

    xor-int/lit8 v3, p0, 0x1

    invoke-virtual {v1, v3}, Ljava/io/DataOutputStream;->writeByte(I)V

    if-eqz p0, :cond_3a

    invoke-static {}, Lx/xyhq;->x3u4()Lx/xyhq;

    move-result-object p0

    sget v3, Lx/x2qg;->xz82:I

    invoke-virtual {v1, v3}, Ljava/io/DataOutputStream;->writeShort(I)V

    invoke-virtual {v1, v2}, Ljava/io/DataOutputStream;->writeShort(I)V

    sget v3, Lx/x2qg;->x1oh:I

    invoke-virtual {v1, v3}, Ljava/io/DataOutputStream;->writeByte(I)V

    iget v3, p0, Lx/xyhq;->x652:I

    invoke-virtual {v1, v3}, Ljava/io/DataOutputStream;->writeInt(I)V

    const-string v3, ""

    invoke-virtual {v1, v3}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    iget v3, p0, Lx/xyhq;->xvkd:I

    invoke-virtual {v1, v3}, Ljava/io/DataOutputStream;->writeShort(I)V

    iget p0, p0, Lx/xyhq;->xyhq:I

    invoke-virtual {v1, p0}, Ljava/io/DataOutputStream;->writeShort(I)V

    invoke-virtual {v1, v2}, Ljava/io/DataOutputStream;->writeByte(I)V

    :cond_3a
    invoke-virtual {v1}, Ljava/io/DataOutputStream;->flush()V

    invoke-static {}, Lx/x9xs;->x3u4()Lx/x9xs;

    move-result-object p0

    new-instance v1, Lx/xcor;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    const/16 v2, -0x53

    invoke-direct {v1, v2, v0}, Lx/xcor;-><init>(B[B)V

    invoke-virtual {p0, v1}, Lx/x9xs;->x3u4(Lx/xcor;)V
    :try_end_4f
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_4f} :catch_50

    goto :goto_53

    :catch_50
    move-exception p0

    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    :goto_53
    return-void
.end method

.method private static xyhq()V
    .registers 5

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v0

    iget-object v0, v0, Lx/x15f;->x3u4:Lx/x7cd;

    const/4 v1, 0x0

    if-nez v0, :cond_c

    sput v1, Lx/xq25;->x3u4:I

    return-void

    :cond_c
    sget v2, Lx/x2qg;->xz82:I

    if-eqz v2, :cond_23

    sget v2, Lx/x2qg;->xz82:I

    const/4 v3, 0x7

    if-eq v2, v3, :cond_23

    sget v2, Lx/x2qg;->xz82:I

    const/16 v3, 0xe

    if-eq v2, v3, :cond_23

    sput v1, Lx/xq25;->x3u4:I

    const-string v0, "Ch\u1ec9 \u0111\u01b0\u1ee3c g\u1ecdi r\u1ed3ng th\u1ea7n \u1edf ng\u00f4i l\u00e0ng tr\u01b0\u1edbc nh\u00e0"

    invoke-static {v0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return-void

    :cond_23
    sget v2, Lx/xq25;->xvkd:I

    add-int/lit8 v2, v2, 0xd

    move v3, v2

    :goto_28
    const/16 v4, 0x14

    if-le v3, v4, :cond_68

    :goto_2c
    if-le v2, v4, :cond_5e

    invoke-static {v0, v1}, Lx/x6gh;->x3u4(Lx/x7cd;Z)V

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v0

    invoke-virtual {v0}, Lx/x15f;->xyhq()V

    const/4 v0, 0x1

    sput-boolean v0, Lx/xq25;->x3u4:Z

    invoke-static {}, Lx/x92o;->x3u4()J

    move-result-wide v1

    const-wide/32 v3, 0x493e0

    add-long/2addr v1, v3

    sput-wide v1, Lx/xq25;->x3u4:J

    invoke-static {v0}, Lx/xq25;->xvkd(Z)V

    sget v1, Lx/xq25;->xvkd:I

    if-ne v1, v0, :cond_4e

    const/4 v0, 0x3

    goto :goto_56

    :cond_4e
    sget v0, Lx/xq25;->xvkd:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_55

    const/4 v0, 0x5

    goto :goto_56

    :cond_55
    const/4 v0, 0x6

    :goto_56
    invoke-static {v0}, Lx/xq25;->x3u4(I)V

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    sget v0, Lx/x2qg;->xz82:I

    return-void

    :cond_5e
    invoke-static {v0, v2}, Lx/xq25;->x3u4(Lx/x7cd;I)I

    move-result v3

    invoke-static {v0, v3}, Lx/xq25;->x3u4(Lx/x7cd;I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_2c

    :cond_68
    invoke-static {v0, v3}, Lx/xq25;->x3u4(Lx/x7cd;I)I

    move-result v4

    if-gez v4, :cond_8c

    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "B\u1ea1n c\u00f2n thi\u1ebfu 1 vi\u00ean ng\u1ecdc r\u1ed3ng "

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    add-int/lit8 v3, v3, -0xd

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, " sao"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    invoke-static {}, Lx/xq25;->x004()V

    return-void

    :cond_8c
    add-int/lit8 v3, v3, 0x1

    goto :goto_28
.end method

.method private static xz82()V
    .registers 2

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v0

    iget-object v0, v0, Lx/x15f;->x3u4:Lx/x7cd;

    const/4 v1, 0x1

    if-eqz v0, :cond_13

    invoke-static {v0, v1}, Lx/x6gh;->x3u4(Lx/x7cd;Z)V

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v0

    invoke-virtual {v0}, Lx/x15f;->xyhq()V

    :cond_13
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-static {v1}, Lx/xq25;->x3u4(Z)V

    return-void
.end method
