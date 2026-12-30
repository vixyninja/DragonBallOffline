.class public final Lx/xlrn;
.super Ljava/lang/Object;


# static fields
.field private static x004:I

.field private static x004:Z

.field private static x1oh:Z

.field private static x3u4:I

.field private static x3u4:J

.field private static x3u4:Lx/x004;

.field private static final x3u4:Lx/x5j3;

.field private static x3u4:Lx/x7cd;

.field private static x3u4:Lx/xav5;

.field private static x3u4:Lx/xkb0;

.field private static x3u4:Lx/xqfu;

.field private static x3u4:Z

.field private static final x3u4:[Ljava/lang/String;

.field private static x4qd:I

.field private static x4qd:Z

.field private static x9xs:Z

.field private static xvkd:I

.field private static xvkd:Lx/x004;

.field private static final xvkd:Lx/x5j3;

.field private static xvkd:Z

.field private static xyhq:I

.field private static xyhq:Z

.field private static xz82:I

.field private static xz82:Z

.field private static buaMenu:Z


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const-string v0, "N\u1ebfu kh\u00f4ng c\u00f3 anh v\u00e0 %2 gi\u00fap th\u00ec em \u0111\u00e3 kh\u00f4ng \u0111\u01b0\u1ee3c nh\u01b0 n\u00e0y h\u00f4m nay."

    const-string v1, "Anh c\u00f3 mu\u1ed1n thu nh\u1eadn em l\u00e0m \u0111\u1ec7 t\u1eed kh\u00f4ng?"

    const-string v2, "Anh nh\u1edb em kh\u00f4ng? em l\u00e0 \u0111\u1ee9a b\u00e9 r\u01a1i t\u1eeb phi thuy\u1ec1n n\u0103m \u0111\u00f3."

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lx/xlrn;->x3u4:[Ljava/lang/String;

    const/4 v0, -0x1

    sput v0, Lx/xlrn;->x3u4:I

    new-instance v1, Lx/xw8h;

    invoke-direct {v1}, Lx/xw8h;-><init>()V

    sput-object v1, Lx/xlrn;->x3u4:Lx/x5j3;

    sput v0, Lx/xlrn;->xyhq:I

    sput v0, Lx/xlrn;->x004:I

    sput v0, Lx/xlrn;->xz82:I

    new-instance v0, Lx/xxta;

    invoke-direct {v0}, Lx/xxta;-><init>()V

    sput-object v0, Lx/xlrn;->xvkd:Lx/x5j3;

    return-void
.end method

.method public static x004()V
    .registers 3

    :try_start_0
    invoke-static {}, Lx/xa0e;->x004()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    invoke-static {}, Lx/xa0e;->xvkd()I

    move-result v0

    const/16 v1, 0x9

    if-ne v0, v1, :cond_12

    const/16 v0, 0x2c

    goto :goto_14

    :cond_12
    const/16 v0, 0x2e

    :goto_14
    invoke-static {v0}, Lx/xlrn;->x3u4(I)Lx/xkb0;

    move-result-object v1

    if-nez v1, :cond_1b

    return-void

    :cond_1b
    sput v0, Lx/xlrn;->xyhq:I

    const/4 v0, 0x1

    sput-boolean v0, Lx/xlrn;->xvkd:Z

    const-string v0, "OK"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Lx/x1at;->x3u4([Ljava/lang/String;Lx/xkb0;)V

    const-string v0, "Mau \u0111i v\u1edbi ta xu\u1ed1ng t\u1ea7ng ti\u1ebfp theo"

    const v2, 0x186a0

    invoke-static {v0, v2, v1}, Lx/x004;->x3u4(Ljava/lang/String;ILx/xkb0;)Lx/x004;
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_31} :catch_32

    goto :goto_33

    :catch_32
    move-exception v0

    :goto_33
    return-void
.end method

.method private static x004()Z
    .registers 6

    invoke-static {}, Lx/xlrn;->x3u4()V

    const/16 v0, 0x70

    invoke-static {v0}, Lx/xlrn;->x3u4(I)Lx/xkb0;

    move-result-object v1

    invoke-static {v1}, Lx/xlrn;->xvkd(Lx/xkb0;)Z

    move-result v2

    const/4 v3, 0x1

    if-nez v2, :cond_11

    return v3

    :cond_11
    invoke-static {}, Lx/xlrn;->xyhq()V

    sget-boolean v2, Lx/xlrn;->x3u4:Z

    const/4 v4, 0x2

    if-eqz v2, :cond_1b

    const/4 v2, 0x2

    goto :goto_1c

    :cond_1b
    const/4 v2, 0x1

    :goto_1c
    sput v2, Lx/xlrn;->xvkd:I

    sput-object v1, Lx/xlrn;->x3u4:Lx/xkb0;

    sget-boolean v1, Lx/xlrn;->x3u4:Z

    if-eqz v1, :cond_29

    sget-object v1, Lx/xlrn;->x3u4:[Ljava/lang/String;

    aget-object v1, v1, v4

    goto :goto_2b

    :cond_29
    const-string v1, "Ch\u00e0o anh, l\u00e2u r\u1ed3i kh\u00f4ng g\u1eb7p."

    :goto_2b
    sget-boolean v2, Lx/xlrn;->x3u4:Z

    const/4 v5, 0x0

    if-eqz v2, :cond_3b

    new-array v2, v4, [Ljava/lang/String;

    const-string v4, "OK"

    aput-object v4, v2, v5

    const-string v4, "T\u1eeb ch\u1ed1i"

    aput-object v4, v2, v3

    goto :goto_45

    :cond_3b
    new-array v2, v4, [Ljava/lang/String;

    const-string v4, "N\u00f3i chuy\u1ec7n"

    aput-object v4, v2, v5

    const-string v4, "\u0110\u00f3ng"

    aput-object v4, v2, v3

    :goto_45
    invoke-static {v0, v1, v2}, Lx/xlrn;->x3u4(ILjava/lang/String;[Ljava/lang/String;)Z

    sget-object v0, Lx/xyhq;->x3u4:Lx/x004;

    sput-object v0, Lx/xlrn;->x3u4:Lx/x004;

    return v3
.end method

.method private static x1oh()V
    .registers 2

    const/4 v0, 0x0

    sput-boolean v0, Lx/xlrn;->xvkd:Z

    const/4 v0, -0x1

    sput v0, Lx/xlrn;->xyhq:I

    :try_start_6
    invoke-static {}, Lx/xyhq;->x3u4()Lx/xyhq;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_13

    invoke-static {}, Lx/xyhq;->x3u4()Lx/xyhq;

    move-result-object v0

    iput-object v1, v0, Lx/xyhq;->x3u4:Lx/xav5;

    :cond_13
    sput-object v1, Lx/x004;->x3u4:Lx/x004;

    sput-object v1, Lx/x004;->xvkd:Lx/x004;

    sput-object v1, Lx/xyhq;->x3u4:Lx/x004;
    :try_end_19
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_19} :catch_1a

    goto :goto_1b

    :catch_1a
    move-exception v0

    :goto_1b
    return-void
.end method

.method static x3u4()I
    .registers 1

    sget v0, Lx/xlrn;->x3u4:I

    return v0
.end method

.method static x3u4()Lx/x004;
    .registers 1

    sget-object v0, Lx/xlrn;->x3u4:Lx/x004;

    return-object v0
.end method

.method private static x3u4(Lx/x7cd;)Lx/xe73;
    .registers 6

    const/4 v0, 0x0

    if-eqz p0, :cond_2d

    iget-object v1, p0, Lx/x7cd;->x004:[Lx/xe73;

    if-nez v1, :cond_8

    goto :goto_2d

    :cond_8
    const/4 v1, 0x0

    :goto_9
    iget-object v2, p0, Lx/x7cd;->x004:[Lx/xe73;

    array-length v2, v2

    if-lt v1, v2, :cond_f

    return-object v0

    :cond_f
    iget-object v2, p0, Lx/x7cd;->x004:[Lx/xe73;

    aget-object v2, v2, v1

    if-eqz v2, :cond_2a

    invoke-virtual {v2}, Lx/xe73;->x3u4()Z

    move-result v3

    if-nez v3, :cond_2a

    iget v3, v2, Lx/xe73;->x3u4:I

    const/16 v4, 0x24e

    if-ne v3, v4, :cond_2a

    const/16 v3, 0x1f

    invoke-virtual {v2, v3}, Lx/xe73;->x3u4(I)I

    move-result v3

    if-lez v3, :cond_2a

    return-object v2

    :cond_2a
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    :cond_2d
    :goto_2d
    return-object v0
.end method

.method static x3u4(I)Lx/xkb0;
    .registers 9

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    sget-object v2, Lx/x1at;->x9xs:Lx/xfi1;

    invoke-virtual {v2}, Lx/xfi1;->size()I

    move-result v2

    if-lt v1, v2, :cond_2e

    sget-object v1, Lx/x9l5;->x3u4:[[Ljava/lang/String;

    invoke-static {v1, p0}, Lx/x17r;->x3u4([[Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_20

    array-length v2, v1

    const/4 v3, 0x6

    if-ge v2, v3, :cond_17

    goto :goto_20

    :cond_17
    const/4 v2, 0x5

    aget-object v1, v1, v2

    invoke-static {v1, v0}, Lx/x17r;->x3u4(Ljava/lang/String;I)I

    move-result v0

    move v7, v0

    goto :goto_21

    :cond_20
    :goto_20
    const/4 v7, 0x0

    :goto_21
    new-instance v1, Lx/xkb0;

    const/16 v4, -0x64

    const/16 v5, 0x64

    const/4 v3, 0x0

    move v6, p0

    move v2, p0

    invoke-direct/range {v1 .. v7}, Lx/xkb0;-><init>(IIIIII)V

    return-object v1

    :cond_2e
    move v2, p0

    sget-object p0, Lx/x1at;->x9xs:Lx/xfi1;

    invoke-virtual {p0, v1}, Lx/xfi1;->elementAt(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lx/xkb0;

    if-eqz p0, :cond_44

    iget-object v3, p0, Lx/xkb0;->x3u4:Lx/x5p9;

    if-eqz v3, :cond_44

    iget-object v3, p0, Lx/xkb0;->x3u4:Lx/x5p9;

    iget v3, v3, Lx/x5p9;->x3u4:I

    if-ne v3, v2, :cond_44

    return-object p0

    :cond_44
    add-int/lit8 v1, v1, 0x1

    move p0, v2

    goto :goto_2
.end method

.method static x3u4()V
    .registers 2

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v0

    iget-object v0, v0, Lx/x15f;->x3u4:Lx/x7cd;

    sget-object v1, Lx/xlrn;->x3u4:Lx/x7cd;

    if-eq v1, v0, :cond_f

    invoke-static {}, Lx/xlrn;->xvkd()V

    sput-object v0, Lx/xlrn;->x3u4:Lx/x7cd;

    :cond_f
    invoke-static {}, Lx/x6uu;->xvkd()Z

    move-result v0

    if-eqz v0, :cond_16

    return-void

    :cond_16
    invoke-static {}, Lx/xlrn;->xyhq()Z

    move-result v0

    if-nez v0, :cond_1f

    invoke-static {}, Lx/xlrn;->xyhq()V

    :cond_1f
    invoke-static {v0}, Lx/x6uu;->x3u4(Z)Lx/xkb0;

    return-void
.end method

.method private static x3u4(I)V
    .registers 3

    const/4 v1, 0x5

    const/16 v0, 0xb3

    if-ne p0, v0, :cond_not_179

    const/16 v0, 0xdc

    invoke-static {p0, v0, v1}, Lx/xvcy;->x3u4(III)V

    return-void

    :cond_not_179
    const/16 v0, 0x14

    if-ne p0, v0, :cond_not_20

    const/16 v0, 0x2f8

    invoke-static {p0, v0, v1}, Lx/xvcy;->x3u4(III)V

    return-void

    :cond_not_20
    const/16 v0, 0x83

    if-eq p0, v0, :cond_4a

    const/16 v0, 0x50

    if-ne p0, v0, :cond_a

    goto :goto_4a

    :cond_a
    const/16 v0, 0x44

    if-ne p0, v0, :cond_11

    const/16 v0, 0x5a

    goto :goto_4c

    :cond_11
    const/16 v0, 0x6d

    if-ne p0, v0, :cond_18

    const/16 v0, 0x127

    goto :goto_4c

    :cond_18
    const/16 v0, 0x13

    if-ne p0, v0, :cond_1f

    const/16 v0, 0x44c

    goto :goto_4c

    :cond_1f
    const/16 v0, 0x8b

    if-ne p0, v0, :cond_2c

    const/16 v0, 0x8d

    invoke-static {v0}, Lx/x4jp;->x3u4(I)I

    move-result v0

    add-int/lit8 v0, v0, 0x3c

    goto :goto_4c

    :cond_2c
    const/16 v0, 0x18

    if-eq p0, v0, :cond_45

    const/16 v0, 0x19

    if-eq p0, v0, :cond_45

    const/16 v0, 0x1a

    if-eq p0, v0, :cond_45

    const/16 v0, 0x54

    if-ne p0, v0, :cond_3d

    goto :goto_45

    :cond_3d
    const/16 v0, 0xc8

    const/16 v1, 0x150

    invoke-static {p0, v0, v1}, Lx/x6uu;->x3u4(III)Z

    goto :goto_4f

    :cond_45
    :goto_45
    invoke-static {p0}, Lx/xkn6;->x3u4(I)I

    move-result v0

    goto :goto_4c

    :cond_4a
    :goto_4a
    const/16 v0, 0x366

    :goto_4c
    invoke-static {p0, v0, v1}, Lx/xvcy;->x3u4(III)V

    :goto_4f
    return-void
.end method

.method private static x3u4(J)V
    .registers 6

    sget-wide v0, Lx/xlrn;->x3u4:J

    sub-long/2addr p0, v0

    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-gez v2, :cond_a

    move-wide p0, v0

    :cond_a
    const-wide/32 v0, 0xea60

    cmp-long v2, p0, v0

    if-ltz v2, :cond_15

    invoke-static {}, Lx/xlrn;->x3u4()Z

    return-void

    :cond_15
    invoke-static {}, Lx/x9x6;->x3u4()Lx/x9x6;

    move-result-object v0

    const-wide/16 v1, 0x3e8

    div-long/2addr p0, v1

    long-to-int p1, p0

    int-to-short p0, p1

    iput-short p0, v0, Lx/x9x6;->x3u4:S

    const/16 p0, 0x3c

    iput-short p0, v0, Lx/x9x6;->xvkd:S

    invoke-static {}, Lx/x92o;->x004()J

    move-result-wide p0

    iput-wide p0, v0, Lx/x9x6;->xvkd:J

    iput-wide p0, v0, Lx/x9x6;->x3u4:J

    const/4 p0, 0x0

    iput-byte p0, v0, Lx/x9x6;->x3u4:B

    invoke-virtual {v0}, Lx/x9x6;->x3u4()V

    new-instance p0, Lx/xav5;

    sget-object p1, Lx/xlrn;->xvkd:Lx/x5j3;

    const/4 v1, 0x1

    const/4 v2, 0x0

    const-string v3, "T\u0103ng t\u1ed1c"

    invoke-direct {p0, v3, p1, v1, v2}, Lx/xav5;-><init>(Ljava/lang/String;Lx/x5j3;ILjava/lang/Object;)V

    iput-object p0, v0, Lx/x9x6;->x004:Lx/xav5;

    return-void
.end method

.method private static x3u4(Lx/x7cd;)V
    .registers 10

    invoke-static {p0}, Lx/xlrn;->x3u4(Lx/x7cd;)Lx/xe73;

    move-result-object v0

    const/4 v1, 0x0

    const/16 v2, 0x1f

    if-nez v0, :cond_b

    const/4 v3, 0x0

    goto :goto_f

    :cond_b
    invoke-virtual {v0, v2}, Lx/xe73;->x3u4(I)I

    move-result v3

    :goto_f
    const/16 v4, 0x270f

    if-ge v3, v4, :cond_19

    const-string p0, "B\u1ea1n kh\u00f4ng \u0111\u1ee7 b\u00ed ki\u1ebfp!"

    :goto_15
    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return-void

    :cond_19
    const/4 v3, 0x0

    :goto_1a
    iget-object v5, p0, Lx/x7cd;->x004:[Lx/xe73;

    array-length v5, v5

    const/4 v6, -0x1

    if-lt v3, v5, :cond_22

    const/4 v3, -0x1

    goto :goto_36

    :cond_22
    iget-object v5, p0, Lx/x7cd;->x004:[Lx/xe73;

    aget-object v5, v5, v3

    if-eqz v5, :cond_36

    iget-object v5, p0, Lx/x7cd;->x004:[Lx/xe73;

    aget-object v5, v5, v3

    invoke-virtual {v5}, Lx/xe73;->x3u4()Z

    move-result v5

    if-eqz v5, :cond_33

    goto :goto_36

    :cond_33
    add-int/lit8 v3, v3, 0x1

    goto :goto_1a

    :cond_36
    :goto_36
    if-gez v3, :cond_3b

    const-string p0, "H\u00e0nh trang \u0111\u00e3 \u0111\u1ea7y"

    goto :goto_15

    :cond_3b
    iget-byte v5, p0, Lx/x7cd;->x3u4:B

    add-int/lit16 v5, v5, 0x250

    const/4 v7, 0x1

    invoke-static {v5, v7, v6, v1}, Lx/xe73;->x3u4(IIII)Lx/xe73;

    move-result-object v1

    const/16 v5, 0x2f

    const/16 v6, 0x190

    invoke-virtual {v1, v5, v6}, Lx/xe73;->x3u4(II)V

    const/16 v5, 0x61

    const/16 v6, 0xa

    invoke-virtual {v1, v5, v6}, Lx/xe73;->x3u4(II)V

    const/16 v5, 0xe

    const/16 v8, 0xf

    invoke-virtual {v1, v5, v8}, Lx/xe73;->x3u4(II)V

    const/16 v5, 0x93

    const/16 v8, 0x1e

    invoke-virtual {v1, v5, v8}, Lx/xe73;->x3u4(II)V

    const/16 v5, 0x6c

    invoke-virtual {v1, v5, v6}, Lx/xe73;->x3u4(II)V

    iget-object v5, p0, Lx/x7cd;->x004:[Lx/xe73;

    aput-object v1, v5, v3

    invoke-static {v0, v2, v4}, Lx/xlrn;->x3u4(Lx/xe73;II)V

    invoke-virtual {v0, v2}, Lx/xe73;->x3u4(I)I

    move-result v1

    if-gtz v1, :cond_75

    invoke-virtual {v0}, Lx/xe73;->x3u4()V

    :cond_75
    invoke-static {p0, v7}, Lx/x6gh;->x3u4(Lx/x7cd;Z)V

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object p0

    invoke-virtual {p0}, Lx/x15f;->xyhq()V

    const-string p0, "B\u1ea1n nh\u1eadn \u0111\u01b0\u1ee3c v\u00f5 ph\u1ee5c c\u1ee7a ng\u01b0\u1eddi Yardrat"

    goto :goto_15
.end method

.method private static x3u4(Lx/x7cd;I)V
    .registers 4

    if-eqz p0, :cond_5e

    invoke-static {p1}, Lx/x0lg;->x3u4(I)Z

    move-result p1

    if-nez p1, :cond_9

    goto :goto_5e

    :cond_9
    invoke-static {}, Lx/x92o;->x3u4()J

    move-result-wide v0

    invoke-static {v0, v1}, Lx/x92o;->x4qd(J)I

    move-result p1

    iget v0, p0, Lx/x7cd;->xukx:I

    if-ne v0, p1, :cond_1b

    const-string p0, "H\u00f4m nay b\u1ea1n \u0111\u00e3 nh\u1eadn b\u00f9a mi\u1ec5n ph\u00ed r\u1ed3i!!!"

    :goto_17
    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return-void

    :cond_1b
    const/4 v0, 0x7

    invoke-static {v0}, Lx/x4jp;->x3u4(I)I

    move-result v0

    add-int/lit16 v0, v0, 0xd5

    invoke-static {p0, p1, v0}, Lx/xlrn;->x3u4(Lx/x7cd;II)Z

    move-result p1

    if-nez p1, :cond_29

    return-void

    :cond_29
    invoke-static {p0}, Lx/x6gh;->x9io(Lx/x7cd;)V

    const/4 p1, 0x1

    invoke-static {p0, p1}, Lx/x6gh;->x3u4(Lx/x7cd;Z)V

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object p0

    invoke-virtual {p0}, Lx/x15f;->xyhq()V

    int-to-short p0, v0

    invoke-static {p0}, Lx/xs7o;->x3u4(S)Lx/xkok;

    move-result-object p0

    if-eqz p0, :cond_46

    iget-object p1, p0, Lx/xkok;->x3u4:Ljava/lang/String;

    if-nez p1, :cond_43

    goto :goto_46

    :cond_43
    iget-object p0, p0, Lx/xkok;->x3u4:Ljava/lang/String;

    goto :goto_48

    :cond_46
    :goto_46
    const-string p0, "B\u00f9a"

    :goto_48
    new-instance p1, Ljava/lang/StringBuffer;

    const-string v0, "B\u1ea1n v\u1eeba nh\u1eadn th\u01b0\u1edfng "

    invoke-direct {p1, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    const-string p1, " (8 gi\u1edd)"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_17

    :cond_5e
    :goto_5e
    return-void
.end method

.method private static x3u4(Lx/xe73;II)V
    .registers 7

    if-eqz p0, :cond_33

    if-gtz p2, :cond_5

    goto :goto_33

    :cond_5
    invoke-virtual {p0}, Lx/xe73;->xvkd()V

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_a
    iget v2, p0, Lx/xe73;->x4qd:I

    if-lt v1, v2, :cond_f

    return-void

    :cond_f
    iget-object v2, p0, Lx/xe73;->x3u4:[I

    aget v2, v2, v1

    if-eq v2, p1, :cond_18

    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    :cond_18
    iget-object v2, p0, Lx/xe73;->xvkd:[I

    aget v3, v2, v1

    sub-int/2addr v3, p2

    aput v3, v2, v1

    iget-object p2, p0, Lx/xe73;->xvkd:[I

    aget p2, p2, v1

    if-gez p2, :cond_29

    iget-object p2, p0, Lx/xe73;->xvkd:[I

    aput v0, p2, v1

    :cond_29
    if-nez v1, :cond_33

    iput p1, p0, Lx/xe73;->xyhq:I

    iget-object p1, p0, Lx/xe73;->xvkd:[I

    aget p1, p1, v1

    iput p1, p0, Lx/xe73;->x004:I

    :cond_33
    :goto_33
    return-void
.end method

.method static x3u4(Lx/xkb0;)V
    .registers 3

    if-nez p0, :cond_3

    return-void

    :cond_3
    const/4 v0, 0x1

    sput-boolean v0, Lx/xlrn;->xz82:Z

    const-string v0, "OK"

    const-string v1, "T\u1eeb ch\u1ed1i"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p0}, Lx/x1at;->x3u4([Ljava/lang/String;Lx/xkb0;)V

    const-string v0, "Cadic \u0111\u00e3 b\u1ecb ph\u00f9 th\u1ee7y Babidi th\u00f4i mi\u00ean\nh\u00e3y mang b\u00ecnh h\u00fat n\u0103ng l\u01b0\u1ee3ng \u0111\u1ebfn \u0111\u00e2y\nh\u00fat c\u1ea1n n\u0103ng l\u01b0\u1ee3ng t\u00e0 \u00e1c trong c\u1eadu \u1ea5y"

    const v1, 0x186a0

    invoke-static {v0, v1, p0}, Lx/x004;->x3u4(Ljava/lang/String;ILx/xkb0;)Lx/x004;

    return-void
.end method

.method static x3u4(Lx/xkb0;I)V
    .registers 2

    invoke-static {p0, p1}, Lx/xlrn;->xvkd(Lx/xkb0;I)V

    return-void
.end method

.method static x3u4(Z)V
    .registers 1

    sput-boolean p0, Lx/xlrn;->x3u4:Z

    return-void
.end method

.method public static x3u4()Z
    .registers 5

    sget-boolean v0, Lx/xlrn;->x1oh:Z

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    :cond_6
    sget v0, Lx/x2qg;->xz82:I

    sget v2, Lx/xlrn;->xz82:I

    if-eq v0, v2, :cond_10

    invoke-static {}, Lx/xlrn;->x652()V

    return v1

    :cond_10
    invoke-static {}, Lx/x6uu;->xvkd()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_18

    return v1

    :cond_18
    invoke-static {}, Lx/xlrn;->x652()V

    new-instance v0, Lx/x6na;

    invoke-direct {v0}, Lx/x6na;-><init>()V

    const/16 v2, 0x66

    const/16 v3, 0xc8

    const/16 v4, 0x150

    invoke-static {v2, v3, v4, v0}, Lx/x6uu;->x3u4(IIILx/x0in;)Z

    move-result v0

    if-nez v0, :cond_38

    invoke-static {}, Lx/x1at;->x3u4()Lx/x1at;

    move-result-object v0

    invoke-virtual {v0}, Lx/x1at;->x3u4()V

    const-string v0, "Kh\u00f4ng th\u1ec3 \u0111\u1ebfn T\u01b0\u01a1ng lai"

    invoke-static {v0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    :cond_38
    return v1
.end method

.method private static x3u4(I)Z
    .registers 5

    sget v0, Lx/xlrn;->xvkd:I

    sget-object v1, Lx/xlrn;->x3u4:Lx/xkb0;

    invoke-static {v1}, Lx/xlrn;->xvkd(Lx/xkb0;)Z

    move-result v2

    invoke-static {}, Lx/xlrn;->xyhq()V

    const/4 v3, 0x1

    if-nez p0, :cond_30

    if-nez v2, :cond_11

    goto :goto_30

    :cond_11
    if-ne v0, v3, :cond_18

    const/4 p0, 0x0

    invoke-static {v1, p0}, Lx/xlrn;->xvkd(Lx/xkb0;I)V

    goto :goto_30

    :cond_18
    const/4 p0, 0x2

    if-ne v0, p0, :cond_30

    sget-boolean p0, Lx/xlrn;->x3u4:Z

    if-eqz p0, :cond_30

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object p0

    iget-object p0, p0, Lx/x15f;->x3u4:Lx/x7cd;

    iget-byte p0, p0, Lx/x7cd;->x3u4:B

    invoke-static {p0}, Lx/xg8h;->x3u4(B)Z

    move-result p0

    if-eqz p0, :cond_30

    invoke-static {}, Lx/xlrn;->x3u4()V

    :cond_30
    :goto_30
    return v3
.end method

.method private static x3u4(II)Z
    .registers 4

    const/4 v0, 0x1

    if-nez p0, :cond_7

    const/16 v1, 0x15

    if-eq p1, v1, :cond_15

    :cond_7
    const/4 v1, 0x2

    if-ne p0, v1, :cond_e

    const/16 v1, 0x16

    if-eq p1, v1, :cond_15

    :cond_e
    if-ne p0, v0, :cond_16

    const/16 p0, 0x17

    if-eq p1, p0, :cond_15

    goto :goto_16

    :cond_15
    return v0

    :cond_16
    :goto_16
    const/4 p0, 0x0

    return p0
.end method

.method static x3u4(ILjava/lang/String;[Ljava/lang/String;)Z
    .registers 4

    invoke-static {p0}, Lx/xlrn;->x3u4(I)Lx/xkb0;

    move-result-object v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return p0

    :cond_8
    sput p0, Lx/xlrn;->xyhq:I

    invoke-static {p2, v0}, Lx/x1at;->x3u4([Ljava/lang/String;Lx/xkb0;)V

    if-nez p1, :cond_11

    const-string p1, ""

    :cond_11
    const p0, 0x186a0

    invoke-static {p1, p0, v0}, Lx/x004;->x3u4(Ljava/lang/String;ILx/xkb0;)Lx/x004;

    const/4 p0, 0x1

    return p0
.end method

.method private static x3u4(ILx/xkb0;)Z
    .registers 6

    sget v0, Lx/x2qg;->xz82:I

    const/16 v1, 0x9a

    const/4 v2, 0x0

    if-eq v0, v1, :cond_8

    return v2

    :cond_8
    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v0

    iget-object v0, v0, Lx/x15f;->x3u4:Lx/x7cd;

    if-nez v0, :cond_11

    return v2

    :cond_11
    sget-boolean v1, Lx/xlrn;->x004:Z

    const/4 v3, 0x1

    if-eqz v1, :cond_2c

    sput-boolean v2, Lx/xlrn;->x004:Z

    if-nez p0, :cond_2b

    invoke-static {v0}, Lx/x6gh;->xaqf(Lx/x7cd;)Z

    move-result p0

    if-nez p0, :cond_26

    const-string p0, "Ng\u01b0\u01a1i h\u00e3y trang b\u1ecb \u0111\u1ee7 5 m\u00f3n trang b\u1ecb H\u1ee7y Di\u1ec7t r\u1ed3i ta n\u00f3i chuy\u1ec7n ti\u1ebfp."

    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    goto :goto_2b

    :cond_26
    const/16 p0, 0x203

    invoke-static {p0}, Lx/xv9c;->x3u4(I)V

    :cond_2b
    :goto_2b
    return v3

    :cond_2c
    if-eqz p0, :cond_2f

    return v2

    :cond_2f
    sput-boolean v3, Lx/xlrn;->x004:Z

    const/16 p0, 0x38

    sput p0, Lx/xlrn;->xyhq:I

    const-string p0, "Ch\u1ebf t\u1ea1o"

    const-string v0, "T\u1eeb ch\u1ed1i"

    filled-new-array {p0, v0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1}, Lx/x1at;->x3u4([Ljava/lang/String;Lx/xkb0;)V

    const-string p0, "Ta s\u1ebd gi\u00fap ng\u01b0\u01a1i ch\u1ebf t\u1ea1o trang b\u1ecb thi\u00ean s\u1ee9"

    const v0, 0x186a0

    invoke-static {p0, v0, p1}, Lx/x004;->x3u4(Ljava/lang/String;ILx/xkb0;)Lx/x004;

    return v3
.end method

.method private static x3u4(Lx/x7cd;I)Z
    .registers 7

    if-eqz p0, :cond_2e

    iget-byte v0, p0, Lx/x7cd;->x3u4:B

    if-ltz v0, :cond_2e

    iget-byte v0, p0, Lx/x7cd;->x3u4:B

    const/4 v1, 0x2

    if-gt v0, v1, :cond_2e

    iget v0, p0, Lx/x7cd;->xi3g:I

    const/4 v1, 0x3

    if-le v0, v1, :cond_2e

    iget-boolean v0, p0, Lx/x7cd;->x5p9:Z

    if-nez v0, :cond_2e

    iget-wide v0, p0, Lx/x7cd;->x4qd:J

    const-wide/32 v2, 0x7a120

    cmp-long v4, v0, v2

    if-ltz v4, :cond_2e

    iget-wide v0, p0, Lx/x7cd;->x4qd:J

    const-wide/32 v2, 0xf4240

    cmp-long v4, v0, v2

    if-gtz v4, :cond_2e

    iget-byte p0, p0, Lx/x7cd;->x3u4:B

    add-int/lit8 p0, p0, 0x2a

    if-ne p1, p0, :cond_2e

    const/4 p0, 0x1

    return p0

    :cond_2e
    const/4 p0, 0x0

    return p0
.end method

.method static x3u4(Lx/x7cd;II)Z
    .registers 4

    if-eqz p0, :cond_1a

    if-lez p1, :cond_1a

    const/16 v0, 0xd5

    if-lt p2, v0, :cond_1a

    const/16 v0, 0xdb

    if-gt p2, v0, :cond_1a

    iget v0, p0, Lx/x7cd;->xukx:I

    if-ne v0, p1, :cond_11

    goto :goto_1a

    :cond_11
    const/16 v0, 0x1e0

    invoke-virtual {p0, p2, v0}, Lx/x7cd;->x3u4(II)V

    iput p1, p0, Lx/x7cd;->xukx:I

    const/4 p0, 0x1

    return p0

    :cond_1a
    :goto_1a
    const/4 p0, 0x0

    return p0
.end method

.method static x3u4(Lx/xkb0;)Z
    .registers 1

    invoke-static {p0}, Lx/xlrn;->xvkd(Lx/xkb0;)Z

    move-result p0

    and-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public static x3u4([B)Z
    .registers 2

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lx/xlrn;->x3u4([BZ)Z

    move-result p0

    and-int/lit8 p0, p0, 0x1

    return p0
.end method

.method private static x3u4([BZ)Z
    .registers 7

    const/4 v0, 0x0

    :try_start_1
    new-instance v1, Ljava/io/DataInputStream;

    new-instance v2, Ljava/io/ByteArrayInputStream;

    invoke-direct {v2, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {v1, v2}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result p0

    const/16 v1, 0x70

    const/4 v2, 0x1

    if-ne p0, v1, :cond_1a

    invoke-static {}, Lx/xlrn;->x004()Z

    move-result p0

    and-int/2addr p0, v2

    return p0

    :cond_1a
    invoke-static {}, Lx/xlrn;->xyhq()V

    const/4 v1, -0x1

    sput v1, Lx/xlrn;->x004:I

    const/4 v1, 0x0

    sput-object v1, Lx/xlrn;->xvkd:Lx/x004;

    sput-boolean v0, Lx/xlrn;->xvkd:Z

    sput-boolean v0, Lx/xlrn;->xyhq:Z

    sput-boolean v0, Lx/xlrn;->xz82:Z

    sput-boolean v0, Lx/xlrn;->x9xs:Z

    const/16 v1, 0x6f

    if-ne p0, v1, :cond_3c

    sput p0, Lx/xlrn;->xyhq:I

    invoke-static {p0}, Lx/xlrn;->x3u4(I)Lx/xkb0;

    move-result-object p0

    invoke-static {p0}, Lx/xcvi;->x3u4(Lx/xkb0;)Z

    move-result p0

    sput-boolean p0, Lx/xlrn;->xyhq:Z

    return v2

    :cond_3c
    invoke-static {}, Lx/xzdk;->x3u4()V

    invoke-static {}, Lx/xzdk;->xvkd()V

    sget v1, Lx/x2qg;->xz82:I

    if-nez p1, :cond_66

    invoke-static {}, Lx/xc6c;->x4qd()Z

    move-result p1

    goto :goto_66

    nop

    invoke-static {p0, v1}, Lx/xlrn;->x3u4(II)Z

    move-result p1

    if-eqz p1, :cond_66

    const-string p1, "Con mu\u1ed1n h\u1ecfi g\u00ec n\u00e0o?"

    const-string v3, "N\u00f3i chuy\u1ec7n"

    const-string v4, "Con b\u1ecb b\u1eaft n\u1ea1t"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, p1, v3}, Lx/xlrn;->x3u4(ILjava/lang/String;[Ljava/lang/String;)Z

    sput v1, Lx/xlrn;->x004:I

    sget-object p0, Lx/xyhq;->x3u4:Lx/x004;

    sput-object p0, Lx/xlrn;->xvkd:Lx/x004;

    return v2

    :cond_66
    :goto_66
    const/16 p1, 0x37

    if-eq p0, p1, :cond_6c

    sput v0, Lx/xlrn;->x4qd:I

    :cond_6c
    const/16 p1, 0x38

    if-eq p0, p1, :cond_72

    sput-boolean v0, Lx/xlrn;->x004:Z

    :cond_72
    const/4 p1, 0x3

    if-ne p0, p1, :cond_79

    invoke-static {}, Lx/xkj0;->x3u4()V

    return v2

    :cond_79
    const/4 p1, 0x4

    if-ne p0, p1, :cond_80

    invoke-static {}, Lx/xbmw;->x3u4()V

    return v2

    :cond_80
    const/16 p1, 0x32

    if-ne p0, p1, :cond_93

    sput p1, Lx/xlrn;->xyhq:I

    invoke-static {}, Lx/x6uu;->xz82()V

    invoke-static {p1}, Lx/xlrn;->x3u4(I)Lx/xkb0;

    move-result-object p0

    invoke-static {p0}, Lx/xnuw;->x3u4(Lx/xkb0;)Z

    move-result p0

    and-int/2addr p0, v2

    return p0

    :cond_93
    const/16 p1, 0x35

    if-ne p0, p1, :cond_a4

    invoke-static {p1}, Lx/xlrn;->x3u4(I)Lx/xkb0;

    move-result-object v1

    invoke-static {v1}, Lx/xnka;->x3u4(Lx/xkb0;)Z

    move-result v1

    if-eqz v1, :cond_a4

    sput p1, Lx/xlrn;->xyhq:I

    return v2

    :cond_a4
    const/16 p1, 0x1a

    if-ne p0, p1, :cond_b5

    invoke-static {p1}, Lx/xlrn;->x3u4(I)Lx/xkb0;

    move-result-object p0

    invoke-static {p0}, Lx/xb5m;->x3u4(Lx/xkb0;)Z

    move-result p0

    if-eqz p0, :cond_b4

    sput p1, Lx/xlrn;->xyhq:I

    :cond_b4
    return v2

    :cond_b5
    const/16 p1, 0x27

    if-ne p0, p1, :cond_c2

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object p1

    iget-object p1, p1, Lx/x15f;->x3u4:Lx/x7cd;

    invoke-static {p1, v2}, Lx/x6gh;->x3u4(Lx/x7cd;Z)Z

    :cond_c2
    invoke-static {p0}, Lx/xeor;->x3u4(I)Z

    move-result p1

    if-eqz p1, :cond_c9

    return v2

    :cond_c9
    const/16 p1, 0x2c

    if-ne p0, p1, :cond_dc

    sget v1, Lx/x2qg;->xz82:I

    invoke-static {p0}, Lx/xlrn;->x3u4(I)Lx/xkb0;

    move-result-object v3

    invoke-static {p0, v1, v3}, Lx/xo9l;->x3u4(IILx/xkb0;)Z

    move-result v1

    if-eqz v1, :cond_dc

    sput p0, Lx/xlrn;->xyhq:I

    return v2

    :cond_dc
    if-eq p0, p1, :cond_e2

    const/16 p1, 0x2e

    if-ne p0, p1, :cond_f1

    :cond_e2
    sget p1, Lx/x2qg;->xz82:I

    invoke-static {p0}, Lx/xlrn;->x3u4(I)Lx/xkb0;

    move-result-object v1

    invoke-static {p0, p1, v1}, Lx/xa0e;->x3u4(IILx/xkb0;)Z

    move-result p1

    if-eqz p1, :cond_f1

    sput p0, Lx/xlrn;->xyhq:I

    return v2

    :cond_f1
    const/16 p1, 0x11

    if-ne p0, p1, :cond_102

    invoke-static {p1}, Lx/xlrn;->x3u4(I)Lx/xkb0;

    move-result-object v1

    invoke-static {v1}, Lx/xptz;->x3u4(Lx/xkb0;)Z

    move-result v1

    if-eqz v1, :cond_102

    sput p1, Lx/xlrn;->xyhq:I

    return v2

    :cond_102
    invoke-static {p0}, Lx/xlrn;->x3u4(I)Lx/xkb0;

    move-result-object p1

    sget v1, Lx/x2qg;->xz82:I

    invoke-static {p0, v1, p1}, Lx/xba6;->x3u4(IILx/xkb0;)Z

    move-result v1

    if-eqz v1, :cond_111

    sput p0, Lx/xlrn;->xyhq:I

    return v2

    :cond_111
    sget v1, Lx/x2qg;->xz82:I

    invoke-static {p0, v1, p1}, Lx/xm1x;->x3u4(IILx/xkb0;)Z

    move-result v1

    if-eqz v1, :cond_11c

    sput p0, Lx/xlrn;->xyhq:I

    return v2

    :cond_11c
    const/16 v1, 0x17

    if-ne p0, v1, :cond_129

    invoke-static {p1}, Lx/x296;->x3u4(Lx/xkb0;)Z

    move-result v3

    if-eqz v3, :cond_129

    sput p0, Lx/xlrn;->xyhq:I

    return v2

    :cond_129
    if-ne p0, v1, :cond_134

    invoke-static {p1}, Lx/xwjq;->x3u4(Lx/xkb0;)Z

    move-result v1

    if-eqz v1, :cond_134

    sput p0, Lx/xlrn;->xyhq:I

    return v2

    :cond_134
    const/16 v1, 0x16

    if-ne p0, v1, :cond_141

    invoke-static {p1}, Lx/x5fp;->x3u4(Lx/xkb0;)Z

    move-result v1

    if-eqz v1, :cond_141

    sput p0, Lx/xlrn;->xyhq:I

    return v2

    :cond_141
    const/16 v1, 0x2a

    if-ne p0, v1, :cond_14e

    invoke-static {v1, p1}, Lx/xvzj;->x3u4(ILx/xkb0;)Z

    move-result v1

    if-eqz v1, :cond_14e

    sput p0, Lx/xlrn;->xyhq:I

    return v2

    :cond_14e
    const/16 v1, 0x15

    if-ne p0, v1, :cond_15b

    invoke-static {p1}, Lx/xth6;->x3u4(Lx/xkb0;)Z

    move-result v1

    if-eqz v1, :cond_15b

    sput p0, Lx/xlrn;->xyhq:I

    return v2

    :cond_15b
    const/16 v1, 0x3e

    if-ne p0, v1, :cond_168

    invoke-static {p1}, Lx/xzgq;->x3u4(Lx/xkb0;)Z

    move-result p1

    if-eqz p1, :cond_168

    sput p0, Lx/xlrn;->xyhq:I

    return v2

    :cond_168
    const/16 p1, 0x10

    if-ne p0, p1, :cond_17c

    invoke-static {p1}, Lx/x0lg;->x3u4(I)I

    move-result p0

    if-ltz p0, :cond_176

    invoke-static {p0}, Lx/xzri;->xvkd(I)V

    goto :goto_17b

    :cond_176
    const-string p0, "Hi\u1ec7n ch\u01b0a c\u00f3 m\u1eb7t h\u00e0ng offline."

    invoke-static {p1, p0}, Lx/x9b9;->x3u4(ILjava/lang/String;)V

    :goto_17b
    return v2

    :cond_17c
    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object p1

    iget-object p1, p1, Lx/x15f;->x3u4:Lx/x7cd;

    const/16 v1, 0x8

    if-ne p0, v1, :cond_199

    invoke-static {}, Lx/xcvi;->x9xs()Z

    move-result v3

    if-eqz v3, :cond_199

    sput v1, Lx/xlrn;->xyhq:I

    invoke-static {v1}, Lx/xlrn;->x3u4(I)Lx/xkb0;

    move-result-object p0

    invoke-static {p0}, Lx/xcvi;->xvkd(Lx/xkb0;)Z

    move-result p0

    sput-boolean p0, Lx/xlrn;->xyhq:Z

    return v2

    :cond_199
    sput-boolean v0, Lx/xlrn;->buaMenu:Z

    sget v1, Lx/x2qg;->xz82:I

    invoke-static {p0, v1, p1}, Lx/x0lg;->x3u4(IILx/x7cd;)Lx/x4kj;

    move-result-object p1

    if-nez p1, :cond_1a2

    return v2

    :cond_1a2
    iget-object v1, p1, Lx/x4kj;->x3u4:[Ljava/lang/String;

    if-nez v1, :cond_1ac

    iget-object p1, p1, Lx/x4kj;->x3u4:Ljava/lang/String;

    invoke-static {p0, p1}, Lx/x9b9;->x3u4(ILjava/lang/String;)V

    return v2

    :cond_1ac
    invoke-static {p0}, Lx/xlrn;->x3u4(I)Lx/xkb0;

    move-result-object v1

    if-nez v1, :cond_1b8

    iget-object p1, p1, Lx/x4kj;->x3u4:Ljava/lang/String;

    invoke-static {p0, p1}, Lx/x9b9;->x3u4(ILjava/lang/String;)V

    return v2

    :cond_1b8
    sput p0, Lx/xlrn;->xyhq:I

    iget-object p0, p1, Lx/x4kj;->x3u4:[Ljava/lang/String;

    invoke-static {p0, v1}, Lx/x1at;->x3u4([Ljava/lang/String;Lx/xkb0;)V

    iget-object p0, p1, Lx/x4kj;->x3u4:Ljava/lang/String;

    const p1, 0x186a0

    invoke-static {p0, p1, v1}, Lx/x004;->x3u4(Ljava/lang/String;ILx/xkb0;)Lx/x004;
    :try_end_1c7
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1c7} :catch_1c8

    return v2

    :catch_1c8
    move-exception p0

    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    return v0
.end method

.method static x3u4()[Ljava/lang/String;
    .registers 1

    sget-object v0, Lx/xlrn;->x3u4:[Ljava/lang/String;

    return-object v0
.end method

.method public static x4qd()V
    .registers 1

    sget-boolean v0, Lx/xlrn;->xvkd:Z

    if-nez v0, :cond_5

    return-void

    :cond_5
    invoke-static {}, Lx/xlrn;->x1oh()V

    return-void
.end method

.method private static x652()V
    .registers 2

    const/4 v0, 0x0

    sput-boolean v0, Lx/xlrn;->x1oh:Z

    const-wide/16 v0, 0x0

    sput-wide v0, Lx/xlrn;->x3u4:J

    const/4 v0, -0x1

    sput v0, Lx/xlrn;->xz82:I

    return-void
.end method

.method static x9xs()V
    .registers 3

    sget v0, Lx/xlrn;->x004:I

    if-gez v0, :cond_5

    return-void

    :cond_5
    const/4 v0, -0x1

    sput v0, Lx/xlrn;->x004:I

    sput v0, Lx/xlrn;->xyhq:I

    sget-object v0, Lx/xlrn;->xvkd:Lx/x004;

    const/4 v1, 0x0

    if-eqz v0, :cond_38

    sget-object v0, Lx/xyhq;->x3u4:Lx/x004;

    sget-object v2, Lx/xlrn;->xvkd:Lx/x004;

    if-ne v0, v2, :cond_38

    sget-object v0, Lx/x004;->x3u4:Lx/x004;

    sget-object v2, Lx/xlrn;->xvkd:Lx/x004;

    if-ne v0, v2, :cond_1d

    sput-object v1, Lx/x004;->x3u4:Lx/x004;

    :cond_1d
    sget-object v0, Lx/x004;->xvkd:Lx/x004;

    sget-object v2, Lx/xlrn;->xvkd:Lx/x004;

    if-ne v0, v2, :cond_25

    sput-object v1, Lx/x004;->xvkd:Lx/x004;

    :cond_25
    sput-object v1, Lx/xyhq;->x3u4:Lx/x004;

    sget-object v0, Lx/xjcx;->x3u4:Lx/xvdb;

    const/4 v2, 0x0

    iput-boolean v2, v0, Lx/xvdb;->x3u4:Z

    invoke-static {}, Lx/xyhq;->x3u4()Lx/xyhq;

    move-result-object v0

    if-eqz v0, :cond_38

    invoke-static {}, Lx/xyhq;->x3u4()Lx/xyhq;

    move-result-object v0

    iput-object v1, v0, Lx/xyhq;->x3u4:Lx/xav5;

    :cond_38
    sput-object v1, Lx/xlrn;->xvkd:Lx/x004;

    return-void
.end method

.method private static xaqf()V
    .registers 4

    const/4 v0, 0x1

    sput-boolean v0, Lx/xlrn;->x4qd:Z

    invoke-static {}, Lx/x9x6;->x3u4()Lx/x9x6;

    move-result-object v0

    const/4 v1, 0x0

    iput-short v1, v0, Lx/x9x6;->x3u4:S

    const/4 v1, 0x5

    iput-short v1, v0, Lx/x9x6;->xvkd:S

    invoke-static {}, Lx/x92o;->x004()J

    move-result-wide v2

    iput-wide v2, v0, Lx/x9x6;->xvkd:J

    iput-wide v2, v0, Lx/x9x6;->x3u4:J

    iput-byte v1, v0, Lx/x9x6;->x3u4:B

    invoke-virtual {v0}, Lx/x9x6;->x3u4()V

    return-void
.end method

.method private static xv4z()V
    .registers 4

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v0

    iget-object v0, v0, Lx/x15f;->x3u4:Lx/x7cd;

    if-eqz v0, :cond_37

    invoke-static {}, Lx/x6uu;->xvkd()Z

    move-result v1

    if-eqz v1, :cond_f

    goto :goto_37

    :cond_f
    const/16 v1, 0x66

    invoke-static {v0, v1}, Lx/xeor;->x3u4(Lx/x7cd;I)Z

    move-result v0

    if-nez v0, :cond_18

    return-void

    :cond_18
    invoke-static {}, Lx/x92o;->x3u4()J

    move-result-wide v0

    sget v2, Lx/x2qg;->xz82:I

    sget-boolean v3, Lx/xlrn;->x1oh:Z

    if-eqz v3, :cond_29

    sget v3, Lx/xlrn;->xz82:I

    if-eq v3, v2, :cond_29

    invoke-static {}, Lx/xlrn;->x652()V

    :cond_29
    sget-boolean v3, Lx/xlrn;->x1oh:Z

    if-nez v3, :cond_34

    const/4 v3, 0x1

    sput-boolean v3, Lx/xlrn;->x1oh:Z

    sput-wide v0, Lx/xlrn;->x3u4:J

    sput v2, Lx/xlrn;->xz82:I

    :cond_34
    invoke-static {v0, v1}, Lx/xlrn;->x3u4(J)V

    :cond_37
    :goto_37
    return-void
.end method

.method static xvkd()V
    .registers 1

    invoke-static {}, Lx/xlrn;->xyhq()V

    const/4 v0, 0x0

    sput-object v0, Lx/xlrn;->x3u4:Lx/x7cd;

    const/4 v0, 0x0

    sput-boolean v0, Lx/xlrn;->x3u4:Z

    invoke-static {v0}, Lx/x6uu;->x3u4(Z)Lx/xkb0;

    return-void
.end method

.method private static xvkd(Lx/xkb0;)V
    .registers 3

    if-nez p0, :cond_3

    return-void

    :cond_3
    const/4 v0, 0x1

    sput-boolean v0, Lx/xlrn;->x9xs:Z

    const-string v0, "\u0110\u1ed3ng \u00fd\n5 ng\u1ecdc"

    const-string v1, "T\u1eeb ch\u1ed1i"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p0}, Lx/x1at;->x3u4([Ljava/lang/String;Lx/xkb0;)V

    const-string v0, "Ta c\u00f3 th\u1ec3 l\u00e0m ph\u00e9p gi\u00fap ng\u01b0\u01a1i\nh\u00fat nhanh h\u01a1n g\u1ea5p \u0111\u00f4i n\u0103ng l\u01b0\u1ee3ng t\u00e0 \u00e1c\ntrong 10 ph\u00fat, t\u1ed1i \u0111a 60 ph\u00fat"

    const v1, 0x186a0

    invoke-static {v0, v1, p0}, Lx/x004;->x3u4(Ljava/lang/String;ILx/xkb0;)Lx/x004;

    return-void
.end method

.method private static xvkd(Lx/xkb0;I)V
    .registers 6

    sput p1, Lx/xlrn;->x3u4:I

    const/4 v0, 0x1

    sput-boolean v0, Lx/xyhq;->x43l:Z

    sget-object v1, Lx/xlrn;->x3u4:Lx/x7cd;

    sget-object v2, Lx/xlrn;->x3u4:[Ljava/lang/String;

    aget-object v2, v2, p1

    invoke-static {v1, v2}, Lx/xeor;->x3u4(Lx/x7cd;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const v2, 0x186a0

    invoke-static {v1, v2, p0}, Lx/x004;->x3u4(Ljava/lang/String;ILx/xkb0;)Lx/x004;

    move-result-object p0

    sput-object p0, Lx/xlrn;->x3u4:Lx/x004;

    sget-object p0, Lx/xlrn;->x3u4:Lx/x004;

    sput-object p0, Lx/x004;->x3u4:Lx/x004;

    sget-object p0, Lx/xlrn;->x3u4:Lx/x004;

    new-instance v1, Lx/xav5;

    sget-object v2, Lx/xlrn;->x3u4:[Ljava/lang/String;

    array-length v2, v2

    sub-int/2addr v2, v0

    if-ne p1, v2, :cond_29

    const-string p1, "\u0110\u00f3ng"

    goto :goto_2b

    :cond_29
    const-string p1, "Ti\u1ebfp"

    :goto_2b
    sget-object v2, Lx/xlrn;->x3u4:Lx/x5j3;

    sget-object v3, Lx/xlrn;->x3u4:Lx/x004;

    invoke-direct {v1, p1, v2, v0, v3}, Lx/xav5;-><init>(Ljava/lang/String;Lx/x5j3;ILjava/lang/Object;)V

    iput-object v1, p0, Lx/x004;->x3u4:Lx/xav5;

    sget-object p0, Lx/xlrn;->x3u4:Lx/x004;

    iget-object p0, p0, Lx/x004;->x3u4:Lx/xav5;

    sget p1, Lx/xjcx;->x652:I

    div-int/lit8 p1, p1, 0x2

    add-int/lit8 p1, p1, -0x23

    iput p1, p0, Lx/xav5;->xvkd:I

    sget-object p0, Lx/xlrn;->x3u4:Lx/x004;

    iget-object p0, p0, Lx/x004;->x3u4:Lx/xav5;

    sget p1, Lx/xjcx;->xaqf:I

    add-int/lit8 p1, p1, -0x23

    iput p1, p0, Lx/xav5;->xyhq:I

    sget-object p0, Lx/xjcx;->x3u4:Lx/xqfu;

    sput-object p0, Lx/xlrn;->x3u4:Lx/xqfu;

    sget-object p0, Lx/xlrn;->x3u4:Lx/xqfu;

    if-eqz p0, :cond_60

    sget-object p0, Lx/xlrn;->x3u4:Lx/xqfu;

    iget-object p0, p0, Lx/xqfu;->x004:Lx/xav5;

    sput-object p0, Lx/xlrn;->x3u4:Lx/xav5;

    sget-object p0, Lx/xlrn;->x3u4:Lx/xqfu;

    sget-object p1, Lx/xlrn;->x3u4:Lx/x004;

    iget-object p1, p1, Lx/x004;->x3u4:Lx/xav5;

    iput-object p1, p0, Lx/xqfu;->x004:Lx/xav5;

    :cond_60
    return-void
.end method

.method public static xvkd()Z
    .registers 3

    sget-boolean v0, Lx/xlrn;->x4qd:Z

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    :cond_6
    sput-boolean v1, Lx/xlrn;->x4qd:Z

    const/16 v0, 0x15

    invoke-static {v0}, Lx/x4jp;->x3u4(I)I

    move-result v0

    add-int/lit8 v0, v0, 0x5a

    const/16 v1, 0x150

    const/16 v2, 0x9c

    invoke-static {v2, v0, v1}, Lx/x6uu;->x3u4(III)Z

    move-result v0

    if-nez v0, :cond_26

    invoke-static {}, Lx/x1at;->x3u4()Lx/x1at;

    move-result-object v0

    invoke-virtual {v0}, Lx/x1at;->x3u4()V

    const-string v0, "Kh\u00f4ng th\u1ec3 \u0111\u1ebfn khu v\u1ef1c t\u00ecm B\u00f4ng tai Porata"

    invoke-static {v0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    :cond_26
    const/4 v0, 0x1

    return v0
.end method

.method private static xvkd(Lx/x7cd;II)Z
    .registers 12

    const/16 v0, 0x138

    const/16 v1, 0xc8

    const/4 v2, 0x2

    const/16 v3, 0x9a

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/16 v6, 0x32

    if-ne p1, v6, :cond_23

    if-nez p2, :cond_19

    const/16 p0, 0x162

    const/16 p1, 0xf0

    const/16 p2, 0x30

    invoke-static {p2, p0, p1}, Lx/x6uu;->x3u4(III)Z

    return v5

    :cond_19
    if-ne p2, v5, :cond_1f

    invoke-static {v3, v1, v0}, Lx/x6uu;->x3u4(III)Z

    return v5

    :cond_1f
    if-ne p2, v2, :cond_22

    return v5

    :cond_22
    return v4

    :cond_23
    const/16 v7, 0x150

    const/16 v8, 0x9b

    if-ne p1, v3, :cond_50

    if-nez p2, :cond_31

    const/16 p0, 0x13e

    invoke-static {v6, p0, v7}, Lx/x6uu;->x3u4(III)Z

    return v5

    :cond_31
    if-ne p2, v5, :cond_4c

    iget-wide p0, p0, Lx/x7cd;->x4qd:J

    const-wide v0, 0xdf8475800L

    cmp-long p2, p0, v0

    if-gez p2, :cond_44

    const-string p0, "Y\u00eau c\u1ea7u t\u1ed1i thi\u1ec3u 60 t\u1ef7 s\u1ee9c m\u1ea1nh"

    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return v5

    :cond_44
    const/16 p0, 0x6f

    const/16 p1, 0x318

    invoke-static {v8, p0, p1}, Lx/x6uu;->x3u4(III)Z

    return v5

    :cond_4c
    if-ne p2, v2, :cond_4f

    return v5

    :cond_4f
    return v4

    :cond_50
    if-ne p1, v8, :cond_5c

    if-nez p2, :cond_58

    invoke-static {v3, v1, v0}, Lx/x6uu;->x3u4(III)Z

    return v5

    :cond_58
    if-ne p2, v5, :cond_5b

    return v5

    :cond_5b
    return v4

    :cond_5c
    const/16 p0, 0xa5

    if-ne p1, p0, :cond_7f

    if-nez p2, :cond_70

    const/16 p0, 0xc9

    invoke-static {p0}, Lx/x4jp;->x3u4(I)I

    move-result p0

    add-int/lit8 p0, p0, 0x64

    const/16 p1, 0x34

    invoke-static {p1, p0, v7}, Lx/x6uu;->x3u4(III)Z

    return v5

    :cond_70
    if-ne p2, v5, :cond_7c

    const/16 p0, 0x2c

    invoke-static {p0}, Lx/xlrn;->x3u4(I)Lx/xkb0;

    move-result-object p0

    invoke-static {p0}, Lx/xlrn;->xvkd(Lx/xkb0;)V

    return v5

    :cond_7c
    if-ne p2, v2, :cond_7f

    return v5

    :cond_7f
    return v4
.end method

.method private static xvkd(Lx/xkb0;)Z
    .registers 4

    const/4 v0, 0x0

    if-eqz p0, :cond_3e

    sget-object v1, Lx/xlrn;->x3u4:Lx/x7cd;

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v2

    iget-object v2, v2, Lx/x15f;->x3u4:Lx/x7cd;

    if-ne v1, v2, :cond_3e

    invoke-static {}, Lx/x6uu;->xvkd()Z

    move-result v1

    if-nez v1, :cond_3e

    invoke-static {}, Lx/xlrn;->xyhq()Z

    move-result v1

    if-nez v1, :cond_1a

    goto :goto_3e

    :cond_1a
    const/4 v1, 0x0

    :goto_1b
    sget-object v2, Lx/x1at;->x9xs:Lx/xfi1;

    invoke-virtual {v2}, Lx/xfi1;->size()I

    move-result v2

    if-lt v1, v2, :cond_24

    return v0

    :cond_24
    sget-object v2, Lx/x1at;->x9xs:Lx/xfi1;

    invoke-virtual {v2, v1}, Lx/xfi1;->elementAt(I)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, p0, :cond_3b

    iget-object v1, p0, Lx/xkb0;->x3u4:Lx/x5p9;

    if-eqz v1, :cond_3a

    iget-object p0, p0, Lx/xkb0;->x3u4:Lx/x5p9;

    iget p0, p0, Lx/x5p9;->x3u4:I

    const/16 v1, 0x70

    if-ne p0, v1, :cond_3a

    const/4 p0, 0x1

    return p0

    :cond_3a
    return v0

    :cond_3b
    add-int/lit8 v1, v1, 0x1

    goto :goto_1b

    :cond_3e
    :goto_3e
    return v0
.end method

.method public static xvkd([B)Z
    .registers 10

    const/4 v0, 0x0

    :try_start_1
    new-instance v1, Ljava/io/DataInputStream;

    new-instance v2, Ljava/io/ByteArrayInputStream;

    invoke-direct {v2, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {v1, v2}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result p0

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v1

    sget v2, Lx/xlrn;->xyhq:I

    if-eq p0, v2, :cond_18

    return v0

    :cond_18
    const/16 v2, 0x70

    const/4 v3, 0x1

    if-ne p0, v2, :cond_23

    invoke-static {v1}, Lx/xlrn;->x3u4(I)Z

    move-result p0

    and-int/2addr p0, v3

    return p0

    :cond_23
    sget v2, Lx/xlrn;->x004:I

    const/4 v4, 0x2

    if-ltz v2, :cond_56

    sget v2, Lx/xlrn;->x004:I

    invoke-static {}, Lx/xlrn;->x9xs()V

    sget v5, Lx/x2qg;->xz82:I

    if-ne v2, v5, :cond_55

    invoke-static {p0, v2}, Lx/xlrn;->x3u4(II)Z

    move-result v2

    if-eqz v2, :cond_55

    invoke-static {}, Lx/xc6c;->x4qd()Z

    move-result v2

    if-nez v2, :cond_3e

    goto :goto_55

    :cond_3e
    if-nez v1, :cond_50

    shr-int/lit8 v1, p0, 0x8

    int-to-byte v1, v1

    int-to-byte p0, p0

    new-array v2, v4, [B

    aput-byte v1, v2, v0

    aput-byte p0, v2, v3

    invoke-static {v2, v3}, Lx/xlrn;->x3u4([BZ)Z

    move-result p0

    and-int/2addr p0, v3

    return p0

    :cond_50
    if-ne v1, v3, :cond_55

    invoke-static {}, Lx/xc6c;->x3u4()V

    :cond_55
    :goto_55
    return v3

    :cond_56
    const/16 v2, 0x6f

    if-ne p0, v2, :cond_62

    sput-boolean v0, Lx/xlrn;->xyhq:Z

    invoke-static {v1}, Lx/xcvi;->xvkd(I)Z

    move-result p0

    and-int/2addr p0, v3

    return p0

    :cond_62
    const/16 v2, 0x8

    if-ne p0, v2, :cond_78

    sget-boolean v5, Lx/xlrn;->xyhq:Z

    if-eqz v5, :cond_78

    invoke-static {v2}, Lx/xlrn;->x3u4(I)Lx/xkb0;

    move-result-object p0

    invoke-static {v1, p0}, Lx/xcvi;->x3u4(ILx/xkb0;)Z

    invoke-static {}, Lx/xcvi;->x1oh()Z

    move-result p0

    sput-boolean p0, Lx/xlrn;->xyhq:Z

    return v3

    :cond_78
    sget-boolean v2, Lx/xlrn;->xvkd:Z

    const/16 v5, 0x2e

    const/16 v6, 0x2c

    if-eqz v2, :cond_95

    if-eq p0, v6, :cond_84

    if-ne p0, v5, :cond_88

    :cond_84
    if-nez v1, :cond_88

    const/4 p0, 0x1

    goto :goto_89

    :cond_88
    const/4 p0, 0x0

    :goto_89
    invoke-static {}, Lx/xlrn;->x1oh()V

    if-eqz p0, :cond_94

    invoke-static {}, Lx/xa0e;->x4qd()Z

    move-result p0

    and-int/2addr p0, v3

    return p0

    :cond_94
    return v3

    :cond_95
    const/16 v2, 0x32

    if-ne p0, v2, :cond_a3

    invoke-static {v2}, Lx/xlrn;->x3u4(I)Lx/xkb0;

    move-result-object p0

    invoke-static {v1, p0}, Lx/xnuw;->x3u4(ILx/xkb0;)Z

    move-result p0

    and-int/2addr p0, v3

    return p0

    :cond_a3
    const/16 v2, 0x11

    if-ne p0, v2, :cond_b1

    invoke-static {v2}, Lx/xlrn;->x3u4(I)Lx/xkb0;

    move-result-object p0

    invoke-static {v1, p0}, Lx/xptz;->x3u4(ILx/xkb0;)Z

    move-result p0

    and-int/2addr p0, v3

    return p0

    :cond_b1
    const/16 v2, 0x35

    if-ne p0, v2, :cond_bf

    invoke-static {v2}, Lx/xlrn;->x3u4(I)Lx/xkb0;

    move-result-object p0

    invoke-static {v1, p0}, Lx/xnka;->x3u4(ILx/xkb0;)Z

    move-result p0

    and-int/2addr p0, v3

    return p0

    :cond_bf
    const/16 v2, 0x1a

    if-ne p0, v2, :cond_cc

    if-nez v1, :cond_cb

    invoke-static {}, Lx/xb5m;->xz82()Z

    move-result p0

    and-int/2addr p0, v3

    return p0

    :cond_cb
    return v3

    :cond_cc
    const/16 v2, 0x17

    if-ne p0, v2, :cond_db

    invoke-static {v2}, Lx/xlrn;->x3u4(I)Lx/xkb0;

    move-result-object v7

    invoke-static {v1, v7}, Lx/x296;->x3u4(ILx/xkb0;)Z

    move-result v7

    if-eqz v7, :cond_db

    return v3

    :cond_db
    if-ne p0, v2, :cond_e8

    invoke-static {v2}, Lx/xlrn;->x3u4(I)Lx/xkb0;

    move-result-object v2

    invoke-static {v1, v2}, Lx/xwjq;->x3u4(ILx/xkb0;)Z

    move-result v2

    if-eqz v2, :cond_e8

    return v3

    :cond_e8
    const/16 v2, 0x16

    if-ne p0, v2, :cond_f7

    invoke-static {v2}, Lx/xlrn;->x3u4(I)Lx/xkb0;

    move-result-object v2

    invoke-static {v1, v2}, Lx/x5fp;->x3u4(ILx/xkb0;)Z

    move-result v2

    if-eqz v2, :cond_f7

    return v3

    :cond_f7
    const/16 v2, 0x2a

    if-eq p0, v2, :cond_ff

    const/16 v2, 0x2b

    if-ne p0, v2, :cond_10a

    :cond_ff
    invoke-static {p0}, Lx/xlrn;->x3u4(I)Lx/xkb0;

    move-result-object v2

    invoke-static {p0, v1, v2}, Lx/xvzj;->x3u4(IILx/xkb0;)Z

    move-result v2

    if-eqz v2, :cond_10a

    return v3

    :cond_10a
    const/16 v2, 0x15

    if-ne p0, v2, :cond_bua_skip

    sget-boolean v2, Lx/xlrn;->buaMenu:Z

    if-eqz v2, :cond_bua_skip

    sput-boolean v0, Lx/xlrn;->buaMenu:Z

    if-nez v1, :cond_bua_1

    const/4 p0, 0x6

    invoke-static {p0}, Lx/xzri;->xvkd(I)V

    return v3

    :cond_bua_1
    if-ne v1, v3, :cond_bua_2

    const/4 p0, 0x7

    invoke-static {p0}, Lx/xzri;->xvkd(I)V

    return v3

    :cond_bua_2
    const/4 v2, 0x2

    if-ne v1, v2, :cond_bua_end

    const/16 p0, 0x8

    invoke-static {p0}, Lx/xzri;->xvkd(I)V

    :cond_bua_end
    return v3

    :cond_bua_skip
    const/16 v2, 0x15

    if-ne p0, v2, :cond_119

    invoke-static {v2}, Lx/xlrn;->x3u4(I)Lx/xkb0;

    move-result-object v2

    invoke-static {v1, v2}, Lx/xth6;->x3u4(ILx/xkb0;)Z

    move-result v2

    if-eqz v2, :cond_119

    return v3

    :cond_119
    const/16 v2, 0x3e

    if-ne p0, v2, :cond_128

    invoke-static {v2}, Lx/xlrn;->x3u4(I)Lx/xkb0;

    move-result-object v2

    invoke-static {v1, v2}, Lx/xzgq;->x3u4(ILx/xkb0;)Z

    move-result v2

    if-eqz v2, :cond_128

    return v3

    :cond_128
    const/16 v2, 0xd

    if-eq p0, v2, :cond_134

    const/16 v2, 0xe

    if-eq p0, v2, :cond_134

    const/16 v2, 0xf

    if-ne p0, v2, :cond_13f

    :cond_134
    invoke-static {p0}, Lx/xlrn;->x3u4(I)Lx/xkb0;

    move-result-object v2

    invoke-static {p0, v1, v2}, Lx/xzdk;->x3u4(IILx/xkb0;)Z

    move-result v2

    if-eqz v2, :cond_13f

    return v3

    :cond_13f
    const/16 v2, 0x38

    if-ne p0, v2, :cond_14e

    invoke-static {v2}, Lx/xlrn;->x3u4(I)Lx/xkb0;

    move-result-object v7

    invoke-static {v1, v7}, Lx/xzdk;->x3u4(ILx/xkb0;)Z

    move-result v7

    if-eqz v7, :cond_14e

    return v3

    :cond_14e
    if-ne p0, v2, :cond_15b

    invoke-static {v2}, Lx/xlrn;->x3u4(I)Lx/xkb0;

    move-result-object v2

    invoke-static {v1, v2}, Lx/xlrn;->x3u4(ILx/xkb0;)Z

    move-result v2

    if-eqz v2, :cond_15b

    return v3

    :cond_15b
    const/16 v2, 0x13

    if-ne p0, v2, :cond_16a

    invoke-static {p0}, Lx/xlrn;->x3u4(I)Lx/xkb0;

    move-result-object v2

    invoke-static {p0, v1, v2}, Lx/xu4v;->x3u4(IILx/xkb0;)Z

    move-result v2

    if-eqz v2, :cond_16a

    return v3

    :cond_16a
    invoke-static {p0}, Lx/xlrn;->x3u4(I)Lx/xkb0;

    move-result-object v2

    invoke-static {p0, v1, v2}, Lx/xm1x;->xvkd(IILx/xkb0;)Z

    move-result v2

    if-eqz v2, :cond_175

    return v3

    :cond_175
    if-ne p0, v6, :cond_18f

    sget-boolean v2, Lx/xlrn;->xz82:Z

    if-eqz v2, :cond_18f

    sput-boolean v0, Lx/xlrn;->xz82:Z

    if-nez v1, :cond_18e

    const/16 p0, 0x191

    invoke-static {p0}, Lx/x4jp;->x3u4(I)I

    move-result p0

    add-int/lit8 p0, p0, 0x64

    const/16 v1, 0x138

    const/16 v2, 0xa5

    invoke-static {v2, p0, v1}, Lx/x6uu;->x3u4(III)Z

    :cond_18e
    return v3

    :cond_18f
    if-ne p0, v6, :cond_19d

    sget-boolean v2, Lx/xlrn;->x9xs:Z

    if-eqz v2, :cond_19d

    sput-boolean v0, Lx/xlrn;->x9xs:Z

    if-nez v1, :cond_19c

    invoke-static {}, Lx/xg8h;->xz82()Z

    :cond_19c
    return v3

    :cond_19d
    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v2

    iget-object v2, v2, Lx/x15f;->x3u4:Lx/x7cd;

    if-nez v2, :cond_1a6

    return v0

    :cond_1a6
    sget v7, Lx/x2qg;->xz82:I

    if-ne p0, v6, :cond_1b5

    invoke-static {p0}, Lx/xlrn;->x3u4(I)Lx/xkb0;

    move-result-object v8

    invoke-static {p0, v7, v1, v8}, Lx/xo9l;->x3u4(IIILx/xkb0;)Z

    move-result v8

    if-eqz v8, :cond_1b5

    return v3

    :cond_1b5
    if-eq p0, v6, :cond_1b9

    if-ne p0, v5, :cond_1c4

    :cond_1b9
    invoke-static {p0}, Lx/xlrn;->x3u4(I)Lx/xkb0;

    move-result-object v5

    invoke-static {p0, v7, v1, v5}, Lx/xa0e;->x3u4(IIILx/xkb0;)Z

    move-result v5

    if-eqz v5, :cond_1c4

    return v3

    :cond_1c4
    if-ne p0, v6, :cond_1cd

    invoke-static {v2, v7, v1}, Lx/xlrn;->xvkd(Lx/x7cd;II)Z

    move-result v5

    if-eqz v5, :cond_1cd

    return v3

    :cond_1cd
    const/16 v5, 0x37

    if-ne p0, v5, :cond_1d8

    invoke-static {v2, v7, v1}, Lx/xlrn;->xyhq(Lx/x7cd;II)Z

    move-result v5

    if-eqz v5, :cond_1d8

    return v3

    :cond_1d8
    const/16 v5, 0x3d

    if-ne p0, v5, :cond_1e2

    if-nez v1, :cond_1e1

    invoke-static {v2}, Lx/xlrn;->x3u4(Lx/x7cd;)V

    :cond_1e1
    return v3

    :cond_1e2
    const/16 v5, 0x1c

    if-ne p0, v5, :cond_1f2

    if-nez v1, :cond_1ec

    invoke-static {}, Lx/xb73;->xyhq()V

    goto :goto_1f1

    :cond_1ec
    if-ne v1, v3, :cond_1f1

    invoke-static {}, Lx/xb73;->x004()V

    :cond_1f1
    :goto_1f1
    return v3

    :cond_1f2
    sget v5, Lx/x2qg;->xz82:I

    invoke-static {p0, v5, v2}, Lx/x0lg;->x3u4(IILx/x7cd;)Lx/x4kj;

    move-result-object v5

    if-eqz v5, :cond_2f3

    iget-object v6, v5, Lx/x4kj;->x3u4:[Ljava/lang/String;

    if-eqz v6, :cond_2f3

    iget-object v6, v5, Lx/x4kj;->x3u4:[Ljava/lang/String;

    array-length v6, v6

    if-lt v1, v6, :cond_205

    goto/16 :goto_2f3

    :cond_205
    iget-object v6, v5, Lx/x4kj;->x3u4:[I

    aget v6, v6, v1
    :try_end_209
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_209} :catch_2f4

    const/16 v8, 0x2f7

    if-ne v6, v8, :cond_not_disable_cheat

    invoke-static {}, Lmod/menu/AdminMenu;->openDisableCheatConfirm()V

    goto/16 :goto_2f2

    :cond_not_disable_cheat
    const/16 v8, 0x2f8

    if-ne v6, v8, :cond_not_home_talk

    iget-object v8, v5, Lx/x4kj;->x3u4:Ljava/lang/String;

    invoke-static {p0, v8}, Lx/x9b9;->x3u4(ILjava/lang/String;)V

    goto/16 :goto_2f2

    :cond_not_home_talk
    const-string v8, "Ch\u1ee9c n\u0103ng n\u00e0y ch\u01b0a c\u00f3 trong b\u1ea3n offline"

    packed-switch v6, :pswitch_data_2f6

    goto/16 :goto_2f2

    :pswitch_210
    :try_start_210
    invoke-static {p0}, Lx/xlrn;->x3u4(I)Lx/xkb0;

    move-result-object p0

    invoke-static {p0}, Lx/xth6;->xvkd(Lx/xkb0;)Z

    goto/16 :goto_2f2

    :pswitch_219
    invoke-static {}, Lx/xcvi;->x9xs()Z

    move-result v1

    if-eqz v1, :cond_22b

    invoke-static {p0}, Lx/xlrn;->x3u4(I)Lx/xkb0;

    move-result-object p0

    invoke-static {p0}, Lx/xcvi;->xvkd(Lx/xkb0;)Z

    move-result p0

    sput-boolean p0, Lx/xlrn;->xyhq:Z

    goto/16 :goto_2f2

    :cond_22b
    const-string v1, "Anh c\u1ea7n trang b\u1ecb g\u00ec c\u1ee9 \u0111\u1ebfn ch\u1ed7 em nh\u00e9"

    :goto_22d
    invoke-static {p0, v1}, Lx/x9b9;->x3u4(ILjava/lang/String;)V

    goto/16 :goto_2f2

    :pswitch_232
    invoke-static {v2, v7}, Lx/xlrn;->x3u4(Lx/x7cd;I)V

    goto/16 :goto_2f2

    :pswitch_237
    invoke-static {}, Lx/xm1x;->x3u4()Z

    goto/16 :goto_2f2

    :pswitch_23c
    iget-wide v1, v2, Lx/x7cd;->x4qd:J

    const-wide v4, 0x12a05f2000L

    cmp-long p0, v1, v4

    if-gez p0, :cond_24e

    const-string p0, "Y\u00eau c\u1ea7u t\u1ed1i thi\u1ec3u 80 t\u1ef7 s\u1ee9c m\u1ea1nh"

    :goto_249
    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    goto/16 :goto_2f2

    :cond_24e
    invoke-static {}, Lx/xlrn;->xaqf()V

    goto/16 :goto_2f2

    :pswitch_253
    invoke-static {p0}, Lx/xlrn;->x3u4(I)Lx/xkb0;

    move-result-object p0

    invoke-static {p0}, Lx/xzdk;->x3u4(Lx/xkb0;)V

    goto/16 :goto_2f2

    :pswitch_25c
    invoke-static {}, Lx/xth6;->x3u4()Z

    goto/16 :goto_2f2

    :pswitch_261
    const-string v1, "1) Tr\u1ea1i \u0111\u1ed9c nh\u00e3n l\u00e0 n\u01a1i c\u00e1c ng\u01b0\u01a1i kh\u00f4ng n\u00ean v\u00e0o v\u00ec nh\u1eefng t\u01b0\u1edbng t\u00e1 r\u1ea5t m\u1ea1nh. Hahaha\u00082) Trong tr\u1ea1i \u0111\u1ed9c nh\u00e3n, m\u1ed7i v\u1ecb t\u01b0\u1edbng \u0111\u1ec1u gi\u1eef ng\u1ecdc r\u1ed3ng t\u1eeb 4 sao \u0111\u1ebfn 6 sao, t\u00f9y l\u00fac\n3) N\u1ebfu ng\u01b0\u01a1i th\u00edch ch\u1ebft th\u00ec c\u1ee9 vi\u1ec7c v\u00e0o. Nh\u01b0ng ta ch\u1ec9 cho v\u00e0o m\u1ed7i ng\u00e0y m\u1ed9t l\u1ea7n th\u00f4i, \u0111\u1ec3 ng\u01b0\u01a1i kh\u1ecfi ph\u1ea3i ch\u1ebft nhi\u1ec1u, hahaha.\u00084) C\u00e1c v\u1ecb t\u01b0\u1edbng trong tr\u1ea1i r\u1ea5t m\u1ea1nh nh\u00e9, c\u00e1c ng\u01b0\u01a1i kh\u00f4ng \u0111\u01a1n gi\u1ea3n c\u00f3 th\u1ec3 \u0111\u00e1nh b\u1ea1i h\u1ecd b\u1eb1ng c\u00e1ch b\u00ecnh th\u01b0\u1eddng nh\u01b0 \u0111\u00e1nh qu\u00e1i \u0111\u01b0\u1ee3c \u0111\u00e2u\n5) Mu\u1ed1n v\u00e0o, ng\u01b0\u01a1i ph\u1ea3i \u0111i c\u00f9ng m\u1ed9t ng\u01b0\u1eddi \u0111\u1ed3ng \u0111\u1ed9i c\u00f9ng bang (ph\u1ea3i \u0111\u1ee9ng g\u1ea7n ng\u01b0\u01a1i). Nh\u01b0ng ta khuy\u00ean l\u00e0 n\u00ean \u0111i 3-4 ng\u01b0\u1eddi c\u00f9ng.\u00086) M\u1ed7i l\u1ea7n v\u00e0o, ng\u01b0\u01a1i ch\u1ec9 c\u00f3 30 ph\u00fat \u0111\u1ec3 \u0111\u00e1nh. Sau 30 ph\u00fat m\u00e0 ng\u01b0\u01a1i v\u1eabn kh\u00f4ng th\u1eafng, ta s\u1ebd cho m\u00e1y bay ch\u1edf ng\u01b0\u01a1i v\u1ec1 nh\u00e0."

    goto :goto_22d

    :pswitch_264
    invoke-static {v2}, Lx/x6gh;->xyhq(Lx/x7cd;)V

    goto/16 :goto_2f2

    :pswitch_269
    invoke-static {}, Lx/xb5m;->xvkd()V

    goto/16 :goto_2f2

    :pswitch_26e
    iget-object p0, v5, Lx/x4kj;->xvkd:[I

    aget p0, p0, v1

    const/16 v1, 0x777

    if-ne p0, v1, :cond_bua_def

    const/16 p0, 0x15

    invoke-static {p0}, Lx/xlrn;->x3u4(I)Lx/xkb0;

    move-result-object v1

    if-eqz v1, :cond_bua_ret

    sput-boolean v3, Lx/xlrn;->buaMenu:Z

    sput p0, Lx/xlrn;->xyhq:I

    const/4 p0, 0x3

    new-array p0, p0, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v4, "B\u00f9a\n1 gi\u1edd"

    aput-object v4, p0, v2

    const/4 v2, 0x1

    const-string v4, "B\u00f9a\n8 gi\u1edd"

    aput-object v4, p0, v2

    const/4 v2, 0x2

    const-string v4, "B\u00f9a\n1 th\u00e1ng"

    aput-object v4, p0, v2

    invoke-static {p0, v1}, Lx/x1at;->x3u4([Ljava/lang/String;Lx/xkb0;)V

    const-string p0, "Ng\u01b0\u01a1i mu\u1ed1n mua lo\u1ea1i b\u00f9a n\u00e0o?"

    const v2, 0x186a0

    invoke-static {p0, v2, v1}, Lx/x004;->x3u4(Ljava/lang/String;ILx/xkb0;)Lx/x004;

    :cond_bua_ret
    goto/16 :goto_2f2

    :cond_bua_def
    invoke-static {p0}, Lx/xv9c;->x3u4(I)V

    goto/16 :goto_2f2

    :pswitch_277
    iget-object p0, v5, Lx/x4kj;->xvkd:[I

    aget p0, p0, v1

    if-nez p0, :cond_286

    invoke-static {v2}, Lx/xeor;->x3u4(Lx/x7cd;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lx/x9b9;->x3u4(Ljava/lang/String;)V

    goto/16 :goto_2f2

    :cond_286
    iget-object p0, v5, Lx/x4kj;->xvkd:[I

    aget p0, p0, v1

    if-ne p0, v3, :cond_290

    :pswitch_28c
    invoke-static {}, Lx/xzdk;->x004()V

    goto :goto_2f2

    :cond_290
    iget-object p0, v5, Lx/x4kj;->xvkd:[I

    aget p0, p0, v1

    if-ne p0, v4, :cond_2f2

    invoke-static {}, Lx/x9rn;->x3u4()V

    goto :goto_2f2

    :pswitch_29a
    const-string v1, "T\u1ea1i khu v\u1ef1c n\u00e0y, ta \u0111\u00e3 d\u00f9ng ma ph\u00e1p phong \u1ea5n\nd\u00f9 c\u00e1c ng\u01b0\u01a1i c\u00f3 m\u1ea1nh \u0111\u1ebfn \u0111\u00e2u c\u0169ng s\u1ebd tr\u1edf th\u00e0nh y\u1ebfu \u0111u\u1ed1i nh\u01b0 nhau.\nKhi \u0111\u1ee7 \u0111i\u1ec3m t\u00edch l\u0169y b\u1eb1ng c\u00e1ch h\u1ea1 l\u1eabn nhau ho\u1eb7c h\u1ea1 boss\nta s\u1ebd \u0111\u01b0a ng\u01b0\u01a1i xu\u1ed1ng t\u1ea7ng ti\u1ebfp theo."

    goto :goto_22d

    :pswitch_29d
    const-string v1, "20 n\u0103m tr\u01b0\u1edbc b\u1ecdn Android s\u00e1t th\u1ee7 \u0111\u00e3 \u0111\u00e1nh b\u1ea1i nh\u00f3m b\u1ea3o v\u1ec7 tr\u00e1i \u0111\u1ea5t c\u1ee7a S\u00f4ngoku v\u00e0 Ca\u0111\u00edc, P\u00f4c\u00f4l\u00f4 ...\nRi\u00eang S\u00f4ngoku v\u00ec b\u1ec7nh tim n\u00ean \u0111\u00e3 ch\u1ebft tr\u01b0\u1edbc \u0111\u00f3 n\u00ean kh\u00f4ng th\u1ec3 tham gia tr\u1eadn \u0111\u00e1nh...\nT\u1eeb \u0111\u00f3 \u0111\u1ebfn nay b\u1ecdn ch\u00fang t\u00e0n ph\u00e1 Tr\u00e1i \u0110\u1ea5t kh\u00f4ng h\u1ec1 th\u01b0\u01a1ng ti\u1ebfc\nCh\u00e1u v\u00e0 m\u1eb9 may m\u1eafn s\u1ed1ng s\u00f3t nh\u1edd l\u1ea9n tr\u1ed1n t\u1ea1i t\u1ea7ng h\u1ea7m c\u1ee7a c\u00f4ng ty Capsule...\nCh\u00e1u tuy c\u0169ng l\u00e0 si\u00eau xayda nh\u01b0ng c\u0169ng kh\u00f4ng th\u1ec3 l\u00e0m g\u00ec \u0111\u01b0\u1ee3c b\u1ecdn Android s\u00e1t th\u1ee7...\nCh\u1ec9 c\u00f3 S\u00f4ngoku m\u1edbi c\u00f3 th\u1ec3 \u0111\u00e1nh b\u1ea1i b\u1ecdn ch\u00fang\nm\u1eb9 ch\u00e1u \u0111\u00e3 ch\u1ebf t\u1ea1o th\u00e0nh c\u00f4ng c\u1ed7 m\u00e1y th\u1eddi gian\nv\u00e0 ch\u00e1u quay v\u1ec1 qu\u00e1 kh\u1ee9 \u0111\u1ec3 c\u1ee9u S\u00f4ngoku...\nB\u1ec7nh c\u1ee7a G\u00f4ku \u1edf qu\u00e1 kh\u1ee9 l\u00e0 nan y, nh\u01b0ng v\u1edbi tr\u00ecnh \u0111\u1ed9 y h\u1ecdc t\u01b0\u01a1ng lai ch\u1ec9 c\u1ea7n u\u1ed1ng thu\u1ed1c l\u00e0 kh\u1ecfi...\nH\u00e3y \u0111i theo ch\u00e1u \u0111\u1ebfn t\u01b0\u01a1ng lai gi\u00fap nh\u00f3m c\u1ee7a G\u00f4ku \u0111\u00e1nh b\u1ea1i b\u1ecdn Android s\u00e1t th\u1ee7\nKhi n\u00e0o ch\u00fa c\u1ea7n s\u1ef1 gi\u00fap \u0111\u1ee1 c\u1ee7a ch\u00e1u h\u00e3y \u0111\u1ebfn \u0111\u00e2y nh\u00e9"

    goto :goto_22d

    :pswitch_2a0
    iget-object p0, v5, Lx/x4kj;->xvkd:[I

    aget p0, p0, v1

    invoke-static {p0}, Lx/xm4j;->x004(I)Z

    goto :goto_2f2

    :cond_2a8
    :pswitch_2a8
    invoke-static {v8}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    goto :goto_2f2

    :pswitch_2ac
    iget-object v4, v5, Lx/x4kj;->xvkd:[I

    aget v4, v4, v1

    const/16 v6, 0x99

    if-ne v4, v6, :cond_2bd

    invoke-virtual {v2}, Lx/x7cd;->x3u4()Z

    move-result v2

    if-nez v2, :cond_2bd

    const-string p0, "H\u00e3y v\u00e0o bang h\u1ed9i tr\u01b0\u1edbc"

    goto :goto_249

    :cond_2bd
    const/16 v2, 0x26

    if-ne p0, v2, :cond_2cd

    iget-object p0, v5, Lx/x4kj;->xvkd:[I

    aget p0, p0, v1

    const/16 v2, 0x66

    if-ne p0, v2, :cond_2cd

    invoke-static {}, Lx/xlrn;->xv4z()V

    goto :goto_2f2

    :cond_2cd
    iget-object p0, v5, Lx/x4kj;->xvkd:[I

    aget p0, p0, v1

    const/16 v1, 0xc8

    const/16 v2, 0x150

    invoke-static {p0, v1, v2}, Lx/x6uu;->x3u4(III)Z

    goto :goto_2f2

    :pswitch_2d9
    iget-object p0, v5, Lx/x4kj;->xvkd:[I

    aget p0, p0, v1

    invoke-static {p0}, Lx/xlrn;->x3u4(I)V

    goto :goto_2f2

    :pswitch_2e1
    invoke-static {}, Lx/xzri;->xz82()V

    goto :goto_2f2

    :pswitch_2e5
    iget-object p0, v5, Lx/x4kj;->xvkd:[I

    aget p0, p0, v1

    if-ltz p0, :cond_2a8

    iget-object p0, v5, Lx/x4kj;->xvkd:[I

    aget p0, p0, v1

    invoke-static {p0}, Lx/xzri;->xvkd(I)V
    :try_end_2f2
    .catch Ljava/lang/Exception; {:try_start_210 .. :try_end_2f2} :catch_2f4

    :cond_2f2
    :goto_2f2
    return v3

    :cond_2f3
    :goto_2f3
    return v0

    :catch_2f4
    move-exception p0

    return v0

    :pswitch_data_2f6
    .packed-switch 0x1
        :pswitch_2e5
        :pswitch_2e1
        :pswitch_2d9
        :pswitch_2ac
        :pswitch_2a8
        :pswitch_2a0
        :pswitch_29d
        :pswitch_29a
        :pswitch_28c
        :pswitch_277
        :pswitch_26e
        :pswitch_269
        :pswitch_264
        :pswitch_261
        :pswitch_25c
        :pswitch_253
        :pswitch_23c
        :pswitch_237
        :pswitch_232
        :pswitch_219
        :pswitch_210
    .end packed-switch
.end method

.method static xyhq()V
    .registers 6

    sget-object v0, Lx/xlrn;->x3u4:Lx/x004;

    const/4 v1, 0x0

    sput-object v1, Lx/xlrn;->x3u4:Lx/x004;

    const/4 v2, -0x1

    sput v2, Lx/xlrn;->x3u4:I

    sput-object v1, Lx/xlrn;->x3u4:Lx/xkb0;

    sget-object v3, Lx/xlrn;->x3u4:Lx/xqfu;

    if-eqz v3, :cond_1e

    if-eqz v0, :cond_1e

    sget-object v3, Lx/xlrn;->x3u4:Lx/xqfu;

    iget-object v3, v3, Lx/xqfu;->x004:Lx/xav5;

    iget-object v4, v0, Lx/x004;->x3u4:Lx/xav5;

    if-ne v3, v4, :cond_1e

    sget-object v3, Lx/xlrn;->x3u4:Lx/xqfu;

    sget-object v4, Lx/xlrn;->x3u4:Lx/xav5;

    iput-object v4, v3, Lx/xqfu;->x004:Lx/xav5;

    :cond_1e
    sput-object v1, Lx/xlrn;->x3u4:Lx/xqfu;

    sput-object v1, Lx/xlrn;->x3u4:Lx/xav5;

    sget v3, Lx/xlrn;->xvkd:I

    const/16 v4, 0x70

    const/4 v5, 0x0

    if-eqz v3, :cond_31

    sget v3, Lx/xlrn;->xyhq:I

    if-ne v3, v4, :cond_31

    sget-object v3, Lx/xjcx;->x3u4:Lx/xvdb;

    iput-boolean v5, v3, Lx/xvdb;->x3u4:Z

    :cond_31
    sput v5, Lx/xlrn;->xvkd:I

    sget v3, Lx/xlrn;->xyhq:I

    if-ne v3, v4, :cond_39

    sput v2, Lx/xlrn;->xyhq:I

    :cond_39
    if-nez v0, :cond_3c

    return-void

    :cond_3c
    sget-object v2, Lx/xm3y;->xvkd:Lx/xfi1;

    invoke-virtual {v2, v0}, Lx/xfi1;->x3u4(Ljava/lang/Object;)Z

    sget-object v2, Lx/xm3y;->x004:Lx/xfi1;

    invoke-virtual {v2, v0}, Lx/xfi1;->x3u4(Ljava/lang/Object;)Z

    sget-object v2, Lx/x004;->x3u4:Lx/x004;

    if-ne v2, v0, :cond_4e

    sput-object v1, Lx/x004;->x3u4:Lx/x004;

    sput-boolean v5, Lx/xyhq;->x43l:Z

    :cond_4e
    sget-object v2, Lx/xyhq;->x3u4:Lx/x004;

    if-ne v2, v0, :cond_54

    sput-object v1, Lx/xyhq;->x3u4:Lx/x004;

    :cond_54
    return-void
.end method

.method private static xyhq()Z
    .registers 3

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v0

    iget-object v0, v0, Lx/x15f;->x3u4:Lx/x7cd;

    sget v1, Lx/x2qg;->xz82:I

    if-eqz v0, :cond_20

    iget v2, v0, Lx/x7cd;->xvkd:I

    if-ne v2, v1, :cond_20

    invoke-static {v0, v1}, Lx/xlrn;->x3u4(Lx/x7cd;I)Z

    move-result v0

    if-eqz v0, :cond_20

    const/16 v0, 0x2b

    if-ne v1, v0, :cond_1e

    invoke-static {}, Lx/xcvi;->x4qd()Z

    move-result v0

    if-nez v0, :cond_20

    :cond_1e
    const/4 v0, 0x1

    return v0

    :cond_20
    const/4 v0, 0x0

    return v0
.end method

.method private static xyhq(Lx/x7cd;II)Z
    .registers 9

    const/16 v0, 0x9a

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne p1, v0, :cond_16

    if-nez p2, :cond_12

    const/16 p0, 0x13e

    const/16 p1, 0x150

    const/16 p2, 0x32

    invoke-static {p2, p0, p1}, Lx/x6uu;->x3u4(III)Z

    return v2

    :cond_12
    if-ne p2, v2, :cond_15

    return v2

    :cond_15
    return v1

    :cond_16
    const/16 v0, 0x30

    if-eq p1, v0, :cond_1b

    return v1

    :cond_1b
    sget p1, Lx/xlrn;->x4qd:I

    const/16 v0, 0x63

    const/16 v3, 0x64

    if-ne p1, v3, :cond_3f

    sput v1, Lx/xlrn;->x4qd:I

    if-nez p2, :cond_3e

    invoke-static {p0}, Lx/x6gh;->x9io(Lx/x7cd;)Z

    move-result p1

    if-eqz p1, :cond_39

    invoke-static {p0, v0}, Lx/x6gh;->xvkd(Lx/x7cd;I)Z

    move-result p0

    if-eqz p0, :cond_39

    const/16 p0, 0xb

    invoke-static {p0}, Lx/xzri;->xvkd(I)V

    goto :goto_3e

    :cond_39
    const-string p0, "C\u1ea7n \u0111\u1ee7 b\u1ed9 5 m\u00f3n Th\u1ea7n v\u00e0 99 ph\u1ea7n th\u1ee9c \u0103n"

    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    :cond_3e
    :goto_3e
    return v2

    :cond_3f
    sget p1, Lx/xlrn;->x4qd:I

    const/16 v4, 0x65

    if-ne p1, v4, :cond_48

    sput v1, Lx/xlrn;->x4qd:I

    return v2

    :cond_48
    const/16 p1, 0x37

    packed-switch p2, :pswitch_data_8a

    return v1

    :pswitch_4e
    return v2

    :pswitch_4f
    const-string p0, "\u0110\u1ea1i h\u1ed9i v\u00f5 thu\u1eadt li\u00ean v\u0169 tr\u1ee5\u0008l\u00e0 n\u01a1i quy t\u1ee5 c\u00e1c cao th\u1ee7 t\u1eeb kh\u1eafp c\u00e1c V\u0169 Tr\u1ee5\u0008\u0110\u01b0\u1ee3c t\u1ed5 ch\u1ee9c h\u00e0ng ng\u00e0y t\u1ea1i c\u00e1c th\u1eddi \u0111i\u1ec3m nh\u01b0 sau:\nTh\u1ee9 2: 6h, Th\u1ee9 3: 13h, Th\u1ee9 4: 15h\u0008Th\u1ee9 5: 17h, Th\u1ee9 6: 18h, Th\u1ee9 7: 12h, Ch\u1ee7 Nh\u1eadt 10h\u0008V\u1edbi c\u00e1c ph\u1ea7n th\u01b0\u1edfng v\u00f4 c\u00f9ng h\u1ea5p d\u1eabn nh\u01b0 sau\nTop 10: 1 phi\u1ebfu gi\u1ea3m gi\u00e1, 1 capsule V\u00e0ng\u0008Top 1: t\u1eb7ng th\u00eam 1 Ra\u0111a c\u1ea5p 13\u0008Ph\u1ea7n th\u01b0\u1edfng \u0111\u01b0\u1ee3c trao t\u1ea1i v\u0169 tr\u1ee5 c\u1ee7a chi\u1ebfn binh\u0008\u0110\u1ebfn g\u1eb7p Whis t\u1ea1i v\u0169 tr\u1ee5 c\u1ee7a ng\u01b0\u01a1i \u0111\u1ec3 nh\u1eadn th\u01b0\u1edfng"

    invoke-static {p1, p0}, Lx/x9b9;->x3u4(ILjava/lang/String;)V

    return v2

    :pswitch_55
    invoke-static {p1}, Lx/xlrn;->x3u4(I)Lx/xkb0;

    move-result-object p2

    sput p1, Lx/xlrn;->xyhq:I

    invoke-static {p0}, Lx/x6gh;->x9io(Lx/x7cd;)Z

    move-result p1

    const v1, 0x186a0

    const-string v5, "OK"

    if-eqz p1, :cond_7a

    invoke-static {p0, v0}, Lx/x6gh;->xvkd(Lx/x7cd;I)Z

    move-result p0

    if-eqz p0, :cond_7a

    sput v3, Lx/xlrn;->x4qd:I

    const-string p0, "T\u1eeb ch\u1ed1i"

    filled-new-array {v5, p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p2}, Lx/x1at;->x3u4([Ljava/lang/String;Lx/xkb0;)V

    const-string p0, "\u0110\u00f3i b\u1ee5ng qu\u00e1... ng\u01b0\u01a1i mang cho ta 99 ph\u1ea7n \u0111\u1ed3 \u0103n\nta s\u1ebd cho m\u1ed9t m\u00f3n \u0111\u1ed3 H\u1ee7y Di\u1ec7t.\nN\u1ebfu t\u00e2m tr\u1ea1ng ta vui ng\u01b0\u01a1i c\u00f3 th\u1ec3 nh\u1eadn trang b\u1ecb t\u0103ng \u0111\u1ebfn 15%"

    goto :goto_85

    :cond_7a
    sput v4, Lx/xlrn;->x4qd:I

    filled-new-array {v5}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p2}, Lx/x1at;->x3u4([Ljava/lang/String;Lx/xkb0;)V

    const-string p0, "Ng\u01b0\u01a1i trang b\u1ecb \u0111\u1ee7 b\u1ed9 5 m\u00f3n trang b\u1ecb Th\u1ea7n\nv\u00e0 mang 99 ph\u1ea7n \u0111\u1ed3 \u0103n t\u1edbi \u0111\u00e2y...\nr\u1ed3i ta n\u00f3i chuy\u1ec7n ti\u1ebfp."

    :goto_85
    invoke-static {p0, v1, p2}, Lx/x004;->x3u4(Ljava/lang/String;ILx/xkb0;)Lx/x004;

    return v2

    nop

    :pswitch_data_8a
    .packed-switch 0x0
        :pswitch_55
        :pswitch_4f
        :pswitch_4e
    .end packed-switch
.end method

.method public static xz82()V
    .registers 0

    invoke-static {}, Lx/xlrn;->x652()V

    return-void
.end method
