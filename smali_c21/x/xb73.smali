.class public final Lx/xb73;
.super Ljava/lang/Object;


# static fields
.field private static final x004:[I

.field private static final x1oh:[I

.field private static x3u4:I

.field private static x3u4:Z

.field private static x3u4:[B

.field private static final x3u4:[I

.field private static x3u4:[Lx/xns7;

.field private static x3u4:[Lx/xtr2;

.field private static final x3u4:[[I

.field private static final x4qd:[I

.field private static final x9xs:[I

.field private static final xv4z:[I

.field private static final xvkd:[I

.field private static final xyhq:[I

.field private static final xz82:[I


# direct methods
.method static constructor <clinit>()V
    .registers 7

    const/16 v0, 0xa

    new-array v1, v0, [I

    fill-array-data v1, :array_88

    sput-object v1, Lx/xb73;->x3u4:[I

    new-array v1, v0, [I

    fill-array-data v1, :array_a0

    sput-object v1, Lx/xb73;->xvkd:[I

    new-array v0, v0, [I

    fill-array-data v0, :array_b8

    sput-object v0, Lx/xb73;->xyhq:[I

    const/4 v0, 0x7

    new-array v1, v0, [I

    fill-array-data v1, :array_d0

    sput-object v1, Lx/xb73;->x004:[I

    new-array v1, v0, [I

    fill-array-data v1, :array_e2

    sput-object v1, Lx/xb73;->x4qd:[I

    new-array v0, v0, [I

    fill-array-data v0, :array_f4

    sput-object v0, Lx/xb73;->xz82:[I

    const/4 v0, 0x6

    new-array v0, v0, [I

    fill-array-data v0, :array_106

    sput-object v0, Lx/xb73;->x9xs:[I

    const/16 v0, 0xb

    new-array v0, v0, [I

    fill-array-data v0, :array_buff_items

    sput-object v0, Lx/xb73;->x1oh:[I

    const/16 v0, 0x9

    new-array v0, v0, [I

    fill-array-data v0, :array_116

    sput-object v0, Lx/xb73;->xv4z:[I

    const/4 v0, 0x3

    new-array v0, v0, [[I

    const/16 v1, 0x22b

    const/16 v2, 0x22c

    const/16 v3, 0x232

    const/16 v4, 0x233

    const/16 v5, 0x231

    filled-new-array {v1, v2, v3, v4, v5}, [I

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const/16 v1, 0x234

    const/16 v3, 0x235

    const/16 v4, 0x22d

    const/16 v6, 0x22e

    filled-new-array {v4, v6, v1, v3, v5}, [I

    move-result-object v1

    const/4 v3, 0x1

    aput-object v1, v0, v3

    const/16 v1, 0x236

    const/16 v3, 0x237

    const/16 v4, 0x22f

    const/16 v6, 0x230

    filled-new-array {v4, v6, v1, v3, v5}, [I

    move-result-object v1

    const/4 v3, 0x2

    aput-object v1, v0, v3

    sput-object v0, Lx/xb73;->x3u4:[[I

    new-array v0, v2, [Lx/xtr2;

    sput-object v0, Lx/xb73;->x3u4:[Lx/xtr2;

    return-void

    nop

    :array_88
    .array-data 4
        0xd
        0x3c
        0x3d
        0x3e
        0x3f
        0x40
        0x41
        0x160
        0x20b
        0x253
    .end array-data

    :array_a0
    .array-data 4
        0x5
        0x7
        0x9
        0xb
        0xd
        0xf
        0x11
        0x13
        0x15
        0x17
    .end array-data

    :array_b8
    .array-data 4
        0x4e20
        0x7530
        0xd6d8
        0xfde8
        0x11170
        0x13880
        0x15f90
        0x19a28
        0x1d4c0
        0x1fbd0
    .end array-data

    :array_d0
    .array-data 4
        0xbebc200
        0x5f5e100
        0x1312d00
        0x1e8480
        0xc3500
        0x493e0
        0x186a0
    .end array-data

    :array_e2
    .array-data 4
        0x1
        0x1
        0x2
        0x3
        0x5
        0x8
        0xf
    .end array-data

    :array_f4
    .array-data 4
        0x1
        0x2
        0x4
        0x6
        0xa
        0x14
        0x1e
    .end array-data

    :array_106
    .array-data 4
        0xdc
        0xdd
        0xde
        0xdf
        0xe0
        0xe1
    .end array-data

    :array_buff_items
    .array-data 4
        0x17d
        0x17e
        0x17f
        0x180
        0x181
        0x47e
        0x47f
        0x480
        0x481
        0x2f0
        0x2f1
    .end array-data

    :array_116
    .array-data 4
        0xc
        0xc
        0xc
        0xc
        0xc
        0xb
        0xa
        0xa
        0x9
    .end array-data
.end method

.method public static x004()V
    .registers 4

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v0

    iget-object v0, v0, Lx/x15f;->x3u4:Lx/x7cd;

    if-nez v0, :cond_9

    return-void

    :cond_9
    invoke-static {}, Lx/xlit;->x3u4()V

    invoke-static {}, Lx/x391;->xyhq()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_2b

    invoke-static {}, Lx/xdoy;->xyhq()V

    const/16 v1, 0x10

    invoke-static {v1}, Lx/xla0;->xvkd(I)V

    sget-object v1, Lx/xb73;->x3u4:[Lx/xns7;

    if-nez v1, :cond_25

    const-string v0, "\u0110ang t\u1ea3i ch\u1ee3 k\u00fd g\u1eedi c\u1ee7a m\u00e1y ch\u1ee7..."

    invoke-static {v0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return-void

    :cond_25
    invoke-static {v0}, Lx/xb73;->x004(Lx/x7cd;)V

    sput-boolean v2, Lx/xb73;->x3u4:Z

    return-void

    :cond_2b
    invoke-static {v0}, Lx/xb73;->x3u4(Lx/x7cd;)Z

    move-result v1

    invoke-static {v0}, Lx/xb73;->xvkd(Lx/x7cd;)Z

    move-result v3

    if-eqz v3, :cond_36

    const/4 v1, 0x1

    :cond_36
    if-eqz v1, :cond_3f

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v1

    invoke-virtual {v1}, Lx/x15f;->xyhq()V

    :cond_3f
    invoke-static {v0}, Lx/xb73;->x004(Lx/x7cd;)V

    sput-boolean v2, Lx/xb73;->x3u4:Z

    return-void
.end method

.method private static x004(Lx/x7cd;)V
    .registers 2

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lx/xb73;->x3u4(Lx/x7cd;Z)V

    return-void
.end method

.method private static x004(Lx/x7cd;I)Z
    .registers 5

    invoke-static {}, Lx/x391;->x9xs()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_18

    const/16 p0, 0xff

    if-eq p1, p0, :cond_17

    invoke-static {p1}, Lx/xb73;->x3u4(I)J

    move-result-wide p0

    invoke-static {p0, p1}, Lx/xbj4;->xvkd(J)Z

    move-result p0

    if-nez p0, :cond_17

    return v2

    :cond_17
    return v1

    :cond_18
    invoke-static {}, Lx/x391;->xyhq()Z

    move-result v0

    if-nez v0, :cond_25

    invoke-static {p0, p1}, Lx/xb73;->x4qd(Lx/x7cd;I)Z

    move-result p0

    if-eqz p0, :cond_25

    return v1

    :cond_25
    return v2
.end method

.method private static x004(Lx/xe73;)Z
    .registers 1

    if-eqz p0, :cond_c

    iget p0, p0, Lx/xe73;->x3u4:I

    invoke-static {p0}, Lx/xb73;->x3u4(I)Z

    move-result p0

    if-eqz p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method private static x3u4(Lx/xe73;)B
    .registers 3

    if-eqz p0, :cond_12

    iget v0, p0, Lx/xe73;->x3u4:I

    const/16 v1, 0x1c9

    if-eq v0, v1, :cond_10

    const/16 v0, 0x57

    invoke-static {p0, v0}, Lx/xb73;->x3u4(Lx/xe73;I)Z

    move-result p0

    if-eqz p0, :cond_12

    :cond_10
    const/4 p0, 0x1

    goto :goto_13

    :cond_12
    const/4 p0, 0x0

    :goto_13
    return p0
.end method

.method private static x3u4(I)I
    .registers 3

    invoke-static {}, Lx/xb73;->xz82()V

    const/4 v0, -0x1

    if-ltz p0, :cond_17

    sget-object v1, Lx/xb73;->x3u4:[B

    array-length v1, v1

    if-lt p0, v1, :cond_c

    goto :goto_17

    :cond_c
    sget-object v1, Lx/xb73;->x3u4:[B

    aget-byte p0, v1, p0

    and-int/lit8 p0, p0, 0x7f

    if-nez p0, :cond_15

    goto :goto_17

    :cond_15
    add-int/lit8 v0, p0, -0x1

    :cond_17
    :goto_17
    return v0
.end method

.method private static x3u4(IB)I
    .registers 2

    if-nez p1, :cond_12

    const/16 p1, 0x2710

    if-ge p0, p1, :cond_9

    const/16 p0, 0x2710

    goto :goto_11

    :cond_9
    const p1, 0xbebc200

    if-le p0, p1, :cond_11

    const p0, 0xbebc200

    :cond_11
    :goto_11
    return p0

    :cond_12
    const/4 p1, 0x2

    if-ge p0, p1, :cond_17

    const/4 p0, 0x2

    goto :goto_1d

    :cond_17
    const/16 p1, 0x7d0

    if-le p0, p1, :cond_1d

    const/16 p0, 0x7d0

    :cond_1d
    :goto_1d
    return p0
.end method

.method private static x3u4(JI)I
    .registers 6

    const/4 v0, 0x1

    if-gt p2, v0, :cond_5

    const/4 p0, 0x0

    return p0

    :cond_5
    const/16 v0, 0x21

    ushr-long v1, p0, v0

    xor-long/2addr p0, v1

    const-wide v1, -0xae502812aa7333L

    mul-long p0, p0, v1

    ushr-long v1, p0, v0

    xor-long/2addr p0, v1

    const-wide v1, -0x3b314601e57a13adL    # -2.902039044684214E23

    mul-long p0, p0, v1

    ushr-long v0, p0, v0

    xor-long/2addr p0, v0

    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-gez v2, :cond_28

    const-wide/16 v0, 0x1

    add-long/2addr p0, v0

    neg-long p0, p0

    :cond_28
    int-to-long v0, p2

    rem-long/2addr p0, v0

    long-to-int p1, p0

    return p1
.end method

.method private static x3u4(Lx/x7cd;)I
    .registers 8

    iget v0, p0, Lx/x7cd;->xbu9:I

    const/16 v1, 0x7d00

    const/16 v2, 0x4e20

    if-lt v0, v2, :cond_a

    if-le v0, v1, :cond_c

    :cond_a
    const/16 v0, 0x4e20

    :cond_c
    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_e
    const/16 v5, 0x2ee0

    if-le v4, v5, :cond_13

    return v2

    :cond_13
    const/4 v5, 0x0

    :goto_14
    iget-object v6, p0, Lx/x7cd;->x3u4:[Lx/xo73;

    array-length v6, v6

    if-lt v5, v6, :cond_21

    if-ne v0, v1, :cond_1c

    goto :goto_1e

    :cond_1c
    add-int/lit8 v2, v0, 0x1

    :goto_1e
    iput v2, p0, Lx/x7cd;->xbu9:I

    return v0

    :cond_21
    iget-object v6, p0, Lx/x7cd;->x3u4:[Lx/xo73;

    aget-object v6, v6, v5

    if-eqz v6, :cond_39

    iget-object v6, p0, Lx/x7cd;->x3u4:[Lx/xo73;

    aget-object v6, v6, v5

    iget v6, v6, Lx/xo73;->x3u4:I

    if-ne v6, v0, :cond_39

    if-ne v0, v1, :cond_34

    const/16 v0, 0x4e20

    goto :goto_36

    :cond_34
    add-int/lit8 v0, v0, 0x1

    :goto_36
    add-int/lit8 v4, v4, 0x1

    goto :goto_e

    :cond_39
    add-int/lit8 v5, v5, 0x1

    goto :goto_14
.end method

.method private static x3u4(Lx/x7cd;I)I
    .registers 4

    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lx/x7cd;->x3u4:[Lx/xo73;

    array-length v1, v1

    if-lt v0, v1, :cond_8

    const/4 p0, -0x1

    return p0

    :cond_8
    iget-object v1, p0, Lx/x7cd;->x3u4:[Lx/xo73;

    aget-object v1, v1, v0

    if-eqz v1, :cond_17

    iget-object v1, p0, Lx/x7cd;->x3u4:[Lx/xo73;

    aget-object v1, v1, v0

    iget v1, v1, Lx/xo73;->x3u4:I

    if-ne v1, p1, :cond_17

    return v0

    :cond_17
    add-int/lit8 v0, v0, 0x1

    goto :goto_1
.end method

.method private static x3u4(Lx/xcn3;)I
    .registers 6

    const/4 v0, 0x7

    new-array v1, v0, [I

    fill-array-data v1, :array_1c

    const/16 v2, 0x64

    invoke-virtual {p0, v2}, Lx/xcn3;->x3u4(I)I

    move-result p0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_e
    if-lt v2, v0, :cond_12

    const/4 p0, 0x6

    return p0

    :cond_12
    aget v4, v1, v2

    add-int/2addr v3, v4

    if-ge p0, v3, :cond_18

    return v2

    :cond_18
    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    nop

    :array_1c
    .array-data 4
        0x1
        0x2
        0x4
        0x8
        0xf
        0x1e
        0x28
    .end array-data
.end method

.method static x3u4(Lx/xe73;)I
    .registers 1

    invoke-static {p0}, Lx/xb73;->xvkd(Lx/xe73;)I

    move-result p0

    return p0
.end method

.method private static x3u4(Lx/xe73;BI)I
    .registers 14

    invoke-static {p0}, Lx/xb73;->x004(Lx/xe73;)Z

    move-result v0

    const v1, 0x7fffffff

    const-wide/32 v2, 0x7fffffff

    const-wide/16 v4, 0x0

    const/4 v6, 0x1

    if-eqz v0, :cond_35

    iget v0, p0, Lx/xe73;->x3u4:I

    invoke-static {v0}, Lx/x6wb;->x3u4(I)J

    move-result-wide v7

    iget v0, p0, Lx/xe73;->xvkd:I

    if-ge v0, v6, :cond_1a

    goto :goto_1c

    :cond_1a
    iget v6, p0, Lx/xe73;->xvkd:I

    :goto_1c
    int-to-long v9, v6

    mul-long v9, v9, v7

    if-nez p1, :cond_30

    cmp-long v0, v7, v4

    if-lez v0, :cond_30

    cmp-long p0, v9, v2

    if-lez p0, :cond_2a

    goto :goto_2b

    :cond_2a
    long-to-int v1, v9

    :goto_2b
    invoke-static {v1, p1}, Lx/xb73;->x3u4(IB)I

    move-result p0

    goto :goto_34

    :cond_30
    invoke-static {p0, p1, p2}, Lx/xb73;->xvkd(Lx/xe73;BI)I

    move-result p0

    :goto_34
    return p0

    :cond_35
    invoke-static {p0}, Lx/xb73;->xvkd(Lx/xe73;)Z

    move-result v0

    if-nez v0, :cond_40

    invoke-static {p0, p1, p2}, Lx/xb73;->xvkd(Lx/xe73;BI)I

    move-result p0

    return p0

    :cond_40
    new-instance v0, Lx/xcn3;

    int-to-long v7, p2

    const/16 v9, 0x20

    shl-long/2addr v7, v9

    iget v9, p0, Lx/xe73;->x3u4:I

    int-to-long v9, v9

    xor-long/2addr v7, v9

    const-wide v9, 0x50524943454cL

    xor-long/2addr v7, v9

    invoke-direct {v0, v7, v8}, Lx/xcn3;-><init>(J)V

    iget v7, p0, Lx/xe73;->x3u4:I

    const/16 v8, 0x22b

    if-lt v7, v8, :cond_6f

    iget v7, p0, Lx/xe73;->x3u4:I

    const/16 v8, 0x237

    if-gt v7, v8, :cond_6f

    const/16 v7, 0x33

    invoke-virtual {v0, v7}, Lx/xcn3;->x3u4(I)I

    move-result v7

    int-to-long v7, v7

    const-wide/16 v9, 0x32

    add-long/2addr v7, v9

    const-wide/32 v9, 0xf4240

    mul-long v7, v7, v9

    goto :goto_75

    :cond_6f
    iget v7, p0, Lx/xe73;->x3u4:I

    invoke-static {v7}, Lx/x6wb;->xvkd(I)J

    move-result-wide v7

    :goto_75
    cmp-long v9, v7, v4

    if-gtz v9, :cond_7e

    invoke-static {p0, p1, p2}, Lx/xb73;->xvkd(Lx/xe73;BI)I

    move-result p0

    return p0

    :cond_7e
    const/16 p2, 0x6b

    invoke-virtual {p0, p2}, Lx/xe73;->x3u4(I)I

    move-result p2

    const/16 v4, 0x66

    invoke-virtual {p0, v4}, Lx/xe73;->x3u4(I)I

    move-result p0

    invoke-static {v7, v8, p2, p0, v0}, Lx/x6wb;->x3u4(JIILx/xcn3;)J

    move-result-wide v4

    invoke-static {v4, v5}, Lx/xbdf;->x3u4(J)J

    move-result-wide v4

    if-ne p1, v6, :cond_9c

    const-wide/32 p0, 0xc350

    add-long/2addr v4, p0

    const-wide/32 p0, 0x186a0

    div-long/2addr v4, p0

    :cond_9c
    cmp-long p0, v4, v2

    if-lez p0, :cond_a1

    goto :goto_a2

    :cond_a1
    long-to-int v1, v4

    :goto_a2
    return v1
.end method

.method private static x3u4(Lx/xo73;I)I
    .registers 8

    iget-object v0, p0, Lx/xo73;->x3u4:Lx/xe73;

    iget v0, v0, Lx/xe73;->x3u4:I

    const/16 v1, 0x1c9

    if-ne v0, v1, :cond_3f

    iget p1, p0, Lx/xo73;->xvkd:I

    const/16 v0, 0x320

    const/16 v1, 0x2710

    if-gt p1, v0, :cond_13

    const/16 p1, 0x2710

    goto :goto_30

    :cond_13
    iget p1, p0, Lx/xo73;->xvkd:I

    const/16 v0, 0x3e8

    if-gt p1, v0, :cond_1c

    const/16 p1, 0x1f4

    goto :goto_30

    :cond_1c
    iget p1, p0, Lx/xo73;->xvkd:I

    const/16 v0, 0x4b0

    if-gt p1, v0, :cond_25

    const/16 p1, 0xc8

    goto :goto_30

    :cond_25
    iget p1, p0, Lx/xo73;->xvkd:I

    const/16 v0, 0x5dc

    if-gt p1, v0, :cond_2e

    const/16 p1, 0x32

    goto :goto_30

    :cond_2e
    const/16 p1, 0xa

    :goto_30
    iget-boolean p0, p0, Lx/xo73;->x3u4:Z

    if-eqz p0, :cond_3a

    if-ge p1, v1, :cond_3a

    mul-int/lit8 p1, p1, 0x3

    div-int/lit8 p1, p1, 0x2

    :cond_3a
    if-le p1, v1, :cond_3d

    goto :goto_3e

    :cond_3d
    move v1, p1

    :goto_3e
    return v1

    :cond_3f
    iget-object v0, p0, Lx/xo73;->x3u4:Lx/xe73;

    iget-byte v1, p0, Lx/xo73;->x3u4:B

    invoke-static {v0, v1, p1}, Lx/xb73;->x3u4(Lx/xe73;BI)I

    move-result p1

    if-gtz p1, :cond_4a

    const/4 p1, 0x1

    :cond_4a
    iget v0, p0, Lx/xo73;->xvkd:I

    int-to-long v0, v0

    const-wide/16 v2, 0x64

    mul-long v0, v0, v2

    int-to-long v4, p1

    div-long/2addr v0, v4

    const-wide/16 v4, 0x50

    cmp-long p1, v0, v4

    if-gtz p1, :cond_5c

    const/16 p1, 0x5a

    goto :goto_7f

    :cond_5c
    cmp-long p1, v0, v2

    if-gtz p1, :cond_63

    const/16 p1, 0x4b

    goto :goto_7f

    :cond_63
    const-wide/16 v2, 0x78

    cmp-long p1, v0, v2

    if-gtz p1, :cond_6c

    const/16 p1, 0x37

    goto :goto_7f

    :cond_6c
    const-wide/16 v2, 0x96

    cmp-long p1, v0, v2

    if-gtz p1, :cond_75

    const/16 p1, 0x1e

    goto :goto_7f

    :cond_75
    const-wide/16 v2, 0xc8

    cmp-long p1, v0, v2

    if-gtz p1, :cond_7e

    const/16 p1, 0xc

    goto :goto_7f

    :cond_7e
    const/4 p1, 0x3

    :goto_7f
    iget-boolean p0, p0, Lx/xo73;->x3u4:Z

    if-eqz p0, :cond_85

    add-int/lit8 p1, p1, 0xf

    :cond_85
    const/16 p0, 0x5f

    if-le p1, p0, :cond_8b

    const/16 p1, 0x5f

    :cond_8b
    mul-int/lit8 p1, p1, 0x64

    return p1
.end method

.method private static x3u4(I)J
    .registers 5

    invoke-static {}, Lx/x391;->xyhq()Z

    move-result v0

    if-eqz v0, :cond_9

    sget v0, Lx/xb73;->x3u4:I

    goto :goto_11

    :cond_9
    invoke-static {}, Lx/x92o;->xyhq()J

    move-result-wide v0

    invoke-static {v0, v1}, Lx/x92o;->x4qd(J)I

    move-result v0

    :goto_11
    int-to-long v0, v0

    const/16 v2, 0x10

    shl-long/2addr v0, v2

    int-to-long v2, p0

    xor-long/2addr v0, v2

    const-wide v2, 0x434f4e5349474eL

    xor-long/2addr v0, v2

    invoke-static {v0, v1}, Lx/xbj4;->x3u4(J)J

    move-result-wide v0

    return-wide v0
.end method

.method static x3u4(J)J
    .registers 7

    const-wide/16 v0, 0x1

    const-wide/16 v2, -0x1

    cmp-long v4, p0, v0

    if-ltz v4, :cond_1a

    const-wide/32 v0, 0xbebc200

    cmp-long v4, p0, v0

    if-lez v4, :cond_10

    goto :goto_1a

    :cond_10
    invoke-static {p0, p1}, Lx/xbdf;->x3u4(J)J

    move-result-wide p0

    cmp-long v4, p0, v0

    if-lez v4, :cond_19

    goto :goto_1a

    :cond_19
    move-wide v2, p0

    :cond_1a
    :goto_1a
    return-wide v2
.end method

.method private static x3u4(Lx/xe73;)J
    .registers 13

    iget v0, p0, Lx/xe73;->x3u4:I

    const-wide/32 v1, 0x186a0

    const-wide/16 v3, 0x0

    const/16 v5, 0xe

    if-lt v0, v5, :cond_17

    const/16 v6, 0x14

    if-gt v0, v6, :cond_17

    sget-object v6, Lx/xb73;->x004:[I

    add-int/lit8 v7, v0, -0xe

    aget v6, v6, v7

    :goto_15
    int-to-long v6, v6

    goto :goto_3b

    :cond_17
    const/16 v6, 0xdc

    if-lt v0, v6, :cond_21

    const/16 v6, 0xe0

    if-gt v0, v6, :cond_21

    move-wide v6, v1

    goto :goto_3b

    :cond_21
    const/16 v6, 0xe1

    if-ne v0, v6, :cond_28

    const-wide/16 v6, 0x3e8

    goto :goto_3b

    :cond_28
    const/4 v6, 0x0

    :goto_29
    sget-object v7, Lx/xb73;->x3u4:[I

    array-length v7, v7

    if-lt v6, v7, :cond_30

    move-wide v6, v3

    goto :goto_3b

    :cond_30
    sget-object v7, Lx/xb73;->x3u4:[I

    aget v7, v7, v6

    if-ne v0, v7, :cond_b6

    sget-object v7, Lx/xb73;->xyhq:[I

    aget v6, v7, v6

    goto :goto_15

    :goto_3b
    const/16 v8, 0x22b

    if-lt v0, v8, :cond_7b

    const/16 v8, 0x237

    if-gt v0, v8, :cond_7b

    invoke-static {v0}, Lx/xlit;->x3u4(I)I

    move-result v6

    int-to-long v6, v6

    const-wide/16 v8, 0x4

    div-long/2addr v6, v8

    const-wide/32 v8, 0x2faf080

    cmp-long v10, v6, v8

    if-gez v10, :cond_53

    move-wide v6, v8

    :cond_53
    const-wide/32 v8, 0x5f5e100

    cmp-long v10, v6, v8

    if-lez v10, :cond_5b

    move-wide v6, v8

    :cond_5b
    const/16 v8, 0xcf

    invoke-virtual {p0, v8}, Lx/xe73;->x3u4(I)I

    move-result v8

    if-lez v8, :cond_6b

    int-to-long v8, v8

    const-wide/16 v10, 0x64

    add-long/2addr v8, v10

    mul-long v6, v6, v8

    div-long/2addr v6, v10

    goto :goto_7b

    :cond_6b
    const/16 v8, 0x231

    if-ne v0, v8, :cond_7b

    invoke-virtual {p0, v5}, Lx/xe73;->x3u4(I)I

    move-result v8

    if-le v8, v5, :cond_7b

    int-to-long v8, v8

    mul-long v6, v6, v8

    const-wide/16 v8, 0xe

    div-long/2addr v6, v8

    :cond_7b
    :goto_7b
    cmp-long v5, v6, v3

    if-gtz v5, :cond_8b

    invoke-static {v0}, Lx/xlit;->x3u4(I)I

    move-result v0

    int-to-long v5, v0

    cmp-long v0, v5, v3

    if-gtz v0, :cond_89

    goto :goto_8c

    :cond_89
    move-wide v1, v5

    goto :goto_8c

    :cond_8b
    move-wide v1, v6

    :goto_8c
    const/16 v0, 0x6b

    invoke-virtual {p0, v0}, Lx/xe73;->x3u4(I)I

    move-result v0

    if-lez v0, :cond_9b

    const-wide/32 v3, 0xaf79e0

    int-to-long v5, v0

    mul-long v5, v5, v3

    add-long/2addr v1, v5

    :cond_9b
    const/16 v0, 0x66

    invoke-virtual {p0, v0}, Lx/xe73;->x3u4(I)I

    move-result v0

    if-lez v0, :cond_aa

    const-wide/32 v3, 0x3567e0

    int-to-long v5, v0

    mul-long v5, v5, v3

    add-long/2addr v1, v5

    :cond_aa
    iget v0, p0, Lx/xe73;->xvkd:I

    const/4 v3, 0x1

    if-ge v0, v3, :cond_b0

    goto :goto_b2

    :cond_b0
    iget v3, p0, Lx/xe73;->xvkd:I

    :goto_b2
    int-to-long v3, v3

    mul-long v1, v1, v3

    return-wide v1

    :cond_b6
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_29
.end method

.method private static x3u4(Lx/xcn3;)Lx/xe73;
    .registers 9

    const/16 v0, 0x64

    invoke-virtual {p0, v0}, Lx/xcn3;->x3u4(I)I

    move-result v1

    const/16 v2, 0x1e

    const/4 v3, 0x2

    const/4 v4, 0x3

    const/4 v5, 0x1

    const/16 v6, 0x32

    const/4 v7, 0x0

    if-ge v1, v2, :cond_12

    const/4 v1, 0x0

    goto :goto_23

    :cond_12
    if-ge v1, v6, :cond_16

    const/4 v1, 0x1

    goto :goto_23

    :cond_16
    const/16 v2, 0x41

    if-ge v1, v2, :cond_1c

    const/4 v1, 0x2

    goto :goto_23

    :cond_1c
    const/16 v2, 0x5a

    if-ge v1, v2, :cond_22

    const/4 v1, 0x3

    goto :goto_23

    :cond_22
    const/4 v1, 0x4

    :goto_23
    invoke-virtual {p0, v4}, Lx/xcn3;->x3u4(I)I

    move-result v2

    sget-object v4, Lx/xb73;->x3u4:[[I

    aget-object v2, v4, v2

    aget v1, v2, v1

    invoke-static {v1, p0}, Lx/x6wb;->x3u4(ILx/xcn3;)Lx/xe73;

    move-result-object v2

    if-nez v2, :cond_38

    const/4 v2, -0x1

    invoke-static {v1, v5, v2, v7}, Lx/xe73;->x3u4(IIII)Lx/xe73;

    move-result-object v2

    :cond_38
    const/16 v1, 0x56

    invoke-static {v2, v1}, Lx/xb73;->x3u4(Lx/xe73;I)Z

    move-result v4

    if-nez v4, :cond_54

    const/16 v4, 0x57

    invoke-static {v2, v4}, Lx/xb73;->x3u4(Lx/xe73;I)Z

    move-result v5

    if-nez v5, :cond_54

    invoke-virtual {p0, v3}, Lx/xcn3;->x3u4(I)I

    move-result v3

    if-nez v3, :cond_4f

    goto :goto_51

    :cond_4f
    const/16 v1, 0x57

    :goto_51
    invoke-virtual {v2, v1, v7}, Lx/xe73;->x3u4(II)V

    :cond_54
    invoke-virtual {p0, v0}, Lx/xcn3;->x3u4(I)I

    move-result v0

    if-lt v0, v6, :cond_98

    invoke-static {p0}, Lx/xb73;->xvkd(Lx/xcn3;)I

    move-result v1

    const/16 v3, 0x6b

    invoke-static {v2, v3, v1}, Lx/x6gh;->x3u4(Lx/xe73;II)V

    const/16 v3, 0x50

    if-lt v0, v3, :cond_98

    const/16 v0, 0x66

    invoke-static {v2, v0, v1}, Lx/x6gh;->x3u4(Lx/xe73;II)V

    const/4 v0, 0x7

    invoke-virtual {p0, v0}, Lx/xcn3;->x3u4(I)I

    move-result p0

    add-int/lit16 p0, p0, 0x1b9

    invoke-static {p0}, Lx/xv9c;->x3u4(I)I

    move-result v3

    invoke-static {p0}, Lx/xv9c;->xvkd(I)I

    move-result p0

    if-le v1, v0, :cond_7e

    goto :goto_7f

    :cond_7e
    move v0, v1

    :goto_7f
    if-ltz v3, :cond_98

    if-lez p0, :cond_98

    if-lez v0, :cond_8a

    mul-int v0, v0, p0

    invoke-static {v2, v3, v0}, Lx/x6gh;->x3u4(Lx/xe73;II)V

    :cond_8a
    const/16 v0, 0x8

    if-lt v1, v0, :cond_91

    invoke-virtual {v2, v3, p0}, Lx/xe73;->x3u4(II)V

    :cond_91
    const/16 v0, 0x9

    if-lt v1, v0, :cond_98

    invoke-virtual {v2, v3, p0}, Lx/xe73;->x3u4(II)V

    :cond_98
    return-object v2
.end method

.method private static x3u4(IIIJ)Lx/xns7;
    .registers 7

    new-instance v0, Lx/xns7;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lx/xns7;-><init>(Lx/xns7;)V

    iput p0, v0, Lx/xns7;->x3u4:I

    add-int/lit16 p0, p0, 0x3e8

    iput p0, v0, Lx/xns7;->xvkd:I

    const/4 p0, -0x1

    const/4 v1, 0x0

    invoke-static {p1, p2, p0, v1}, Lx/xe73;->x3u4(IIII)Lx/xe73;

    move-result-object p0

    iput-object p0, v0, Lx/xns7;->x3u4:Lx/xe73;

    iput-byte v1, v0, Lx/xns7;->x3u4:B

    const/4 p0, 0x2

    iput p0, v0, Lx/xns7;->x004:I

    int-to-long p0, p2

    mul-long p3, p3, p0

    long-to-int p0, p3

    iput p0, v0, Lx/xns7;->xyhq:I

    return-object v0
.end method

.method private static x3u4(ILx/xcn3;)Lx/xns7;
    .registers 19

    move/from16 v0, p0

    move-object/from16 v1, p1

    const/16 v2, 0x64

    invoke-virtual {v1, v2}, Lx/xcn3;->x3u4(I)I

    move-result v3

    const/16 v4, 0x1e

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-ge v3, v4, :cond_12

    const/4 v3, 0x1

    goto :goto_13

    :cond_12
    const/4 v3, 0x0

    :goto_13
    invoke-virtual {v1, v2}, Lx/xcn3;->x3u4(I)I

    move-result v4

    const/16 v7, 0x3c

    const/4 v8, 0x2

    if-ge v4, v7, :cond_1e

    const/4 v4, 0x0

    goto :goto_25

    :cond_1e
    const/16 v7, 0x55

    if-ge v4, v7, :cond_24

    const/4 v4, 0x1

    goto :goto_25

    :cond_24
    const/4 v4, 0x2

    :goto_25
    invoke-virtual {v1, v8}, Lx/xcn3;->x3u4(I)I

    move-result v7

    const/16 v9, 0x57

    if-nez v7, :cond_30

    const/16 v7, 0x56

    goto :goto_32

    :cond_30
    const/16 v7, 0x57

    :goto_32
    if-ne v7, v9, :cond_36

    const/4 v9, 0x1

    goto :goto_37

    :cond_36
    const/4 v9, 0x0

    :goto_37
    const/4 v10, 0x0

    :goto_38
    const/16 v11, 0x40

    if-ge v10, v11, :cond_bf

    const/16 v11, 0x20

    if-lt v10, v11, :cond_42

    const/4 v11, 0x1

    goto :goto_43

    :cond_42
    const/4 v11, 0x0

    :goto_43
    invoke-static {v1, v3, v4, v7, v11}, Lx/x6wb;->x3u4(Lx/xcn3;ZIIZ)Lx/xpnv;

    move-result-object v11

    if-nez v11, :cond_4c

    const-wide/16 v12, -0x1

    goto :goto_52

    :cond_4c
    iget-wide v12, v11, Lx/xpnv;->x3u4:J

    invoke-static {v12, v13}, Lx/xb73;->x3u4(J)J

    move-result-wide v12

    :goto_52
    const-wide/16 v14, 0x0

    cmp-long v16, v12, v14

    if-gez v16, :cond_59

    goto :goto_71

    :cond_59
    if-nez v9, :cond_5c

    goto :goto_64

    :cond_5c
    const-wide/32 v14, 0xc350

    add-long/2addr v12, v14

    const-wide/32 v14, 0x186a0

    div-long/2addr v12, v14

    :goto_64
    if-nez v9, :cond_6a

    const v14, 0xbebc200

    goto :goto_6c

    :cond_6a
    const/16 v14, 0x7d0

    :goto_6c
    int-to-long v14, v14

    cmp-long v16, v12, v14

    if-lez v16, :cond_74

    :goto_71
    add-int/lit8 v10, v10, 0x1

    goto :goto_38

    :cond_74
    invoke-virtual {v1, v2}, Lx/xcn3;->x3u4(I)I

    move-result v3

    if-nez v3, :cond_97

    invoke-virtual {v1, v2}, Lx/xcn3;->x3u4(I)I

    move-result v2

    const/16 v3, 0x50

    const/16 v4, 0xb

    if-ge v2, v3, :cond_8b

    invoke-virtual {v1, v4}, Lx/xcn3;->x3u4(I)I

    move-result v1

    add-int/lit8 v1, v1, 0x14

    goto :goto_91

    :cond_8b
    invoke-virtual {v1, v4}, Lx/xcn3;->x3u4(I)I

    move-result v1

    add-int/lit8 v1, v1, 0xa

    :goto_91
    int-to-long v1, v1

    mul-long v12, v12, v1

    const-wide/16 v1, 0x64

    div-long/2addr v12, v1

    :cond_97
    new-instance v1, Lx/xns7;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lx/xns7;-><init>(Lx/xns7;)V

    iput v0, v1, Lx/xns7;->x3u4:I

    add-int/lit16 v0, v0, 0x3e8

    iput v0, v1, Lx/xns7;->xvkd:I

    iget-object v0, v11, Lx/xpnv;->x3u4:Lx/xe73;

    iput-object v0, v1, Lx/xns7;->x3u4:Lx/xe73;

    iput-byte v9, v1, Lx/xns7;->x3u4:B

    iget-object v0, v1, Lx/xns7;->x3u4:Lx/xe73;

    invoke-static {v0}, Lx/xb73;->xvkd(Lx/xe73;)I

    move-result v0

    iput v0, v1, Lx/xns7;->x004:I

    if-nez v9, :cond_b5

    const/16 v8, 0x2710

    :cond_b5
    int-to-long v2, v8

    cmp-long v0, v12, v2

    if-gez v0, :cond_bb

    move-wide v12, v2

    :cond_bb
    long-to-int v0, v12

    iput v0, v1, Lx/xns7;->xyhq:I

    return-object v1

    :cond_bf
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "No valid consign equipment price"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static x3u4(ILx/xe73;ILx/xcn3;Z)Lx/xns7;
    .registers 7

    new-instance v0, Lx/xns7;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lx/xns7;-><init>(Lx/xns7;)V

    iput p0, v0, Lx/xns7;->x3u4:I

    add-int/lit16 p0, p0, 0x3e8

    iput p0, v0, Lx/xns7;->xvkd:I

    iput-object p1, v0, Lx/xns7;->x3u4:Lx/xe73;

    if-eqz p4, :cond_12

    const/4 p0, 0x1

    goto :goto_16

    :cond_12
    invoke-static {p1}, Lx/xb73;->x3u4(Lx/xe73;)B

    move-result p0

    :goto_16
    iput-byte p0, v0, Lx/xns7;->x3u4:B

    invoke-static {p1}, Lx/xb73;->xvkd(Lx/xe73;)I

    move-result p0

    iput p0, v0, Lx/xns7;->x004:I

    iget-byte p0, v0, Lx/xns7;->x3u4:B

    invoke-static {p1, p0, p2}, Lx/xb73;->xvkd(Lx/xe73;BI)I

    move-result p0

    if-nez p4, :cond_5b

    const/16 p1, 0x64

    invoke-virtual {p3, p1}, Lx/xcn3;->x3u4(I)I

    move-result p2

    if-nez p2, :cond_5b

    invoke-virtual {p3, p1}, Lx/xcn3;->x3u4(I)I

    move-result p1

    const/16 p2, 0x50

    const/16 p4, 0xb

    if-ge p1, p2, :cond_3f

    invoke-virtual {p3, p4}, Lx/xcn3;->x3u4(I)I

    move-result p1

    add-int/lit8 p1, p1, 0x14

    goto :goto_45

    :cond_3f
    invoke-virtual {p3, p4}, Lx/xcn3;->x3u4(I)I

    move-result p1

    add-int/lit8 p1, p1, 0xa

    :goto_45
    int-to-long p2, p0

    int-to-long p0, p1

    mul-long p2, p2, p0

    const-wide/16 p0, 0x64

    div-long/2addr p2, p0

    iget-byte p0, v0, Lx/xns7;->x3u4:B

    if-nez p0, :cond_53

    const/16 p0, 0x2710

    goto :goto_54

    :cond_53
    const/4 p0, 0x2

    :goto_54
    int-to-long p0, p0

    cmp-long p4, p2, p0

    if-gez p4, :cond_5a

    move-wide p2, p0

    :cond_5a
    long-to-int p0, p2

    :cond_5b
    iget-byte p1, v0, Lx/xns7;->x3u4:B

    invoke-static {p0, p1}, Lx/xb73;->x3u4(IB)I

    move-result p0

    iput p0, v0, Lx/xns7;->xyhq:I

    return-object v0
.end method

.method private static x3u4(Lx/xe73;IBIBZLjava/lang/String;)Lx/xo5j;
    .registers 11

    const/4 v0, 0x1

    new-array v1, v0, [Lx/xe73;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    invoke-static {v1}, Lx/xe91;->x3u4([Lx/xe73;)[Lx/xo5j;

    move-result-object v1

    array-length v3, v1

    if-nez v3, :cond_f

    const/4 v1, 0x0

    goto :goto_11

    :cond_f
    aget-object v1, v1, v2

    :goto_11
    if-nez v1, :cond_25

    new-instance v1, Lx/xo5j;

    invoke-direct {v1}, Lx/xo5j;-><init>()V

    iget v2, p0, Lx/xe73;->x3u4:I

    int-to-short v2, v2

    invoke-static {v2}, Lx/xs7o;->x3u4(S)Lx/xkok;

    move-result-object v2

    iput-object v2, v1, Lx/xo5j;->x3u4:Lx/xkok;

    iget v2, p0, Lx/xe73;->xvkd:I

    iput v2, v1, Lx/xo5j;->x004:I

    :cond_25
    iput p1, v1, Lx/xo5j;->x3u4:I

    const/4 p1, -0x1

    if-nez p2, :cond_2c

    move v2, p3

    goto :goto_2d

    :cond_2c
    const/4 v2, -0x1

    :goto_2d
    iput v2, v1, Lx/xo5j;->x1oh:I

    if-ne p2, v0, :cond_32

    goto :goto_33

    :cond_32
    const/4 p3, -0x1

    :goto_33
    iput p3, v1, Lx/xo5j;->x652:I

    iput-byte p4, v1, Lx/xo5j;->x3u4:B

    int-to-byte p1, p5

    iput-byte p1, v1, Lx/xo5j;->xvkd:B

    iget p0, p0, Lx/xe73;->xvkd:I

    iput p0, v1, Lx/xo5j;->x004:I

    if-nez p6, :cond_42

    const-string p6, ""

    :cond_42
    iput-object p6, v1, Lx/xo5j;->xvkd:Ljava/lang/String;

    return-object v1
.end method

.method static x3u4(I)Lx/xo73;
    .registers 3

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v0

    iget-object v0, v0, Lx/x15f;->x3u4:Lx/x7cd;

    const/4 v1, 0x0

    if-nez v0, :cond_a

    return-object v1

    :cond_a
    invoke-static {v0, p0}, Lx/xb73;->x3u4(Lx/x7cd;I)I

    move-result p0

    if-gez p0, :cond_11

    goto :goto_15

    :cond_11
    iget-object v0, v0, Lx/x7cd;->x3u4:[Lx/xo73;

    aget-object v1, v0, p0

    :goto_15
    return-object v1
.end method

.method static x3u4()V
    .registers 2

    invoke-static {}, Lx/xb73;->x3u4()Z

    move-result v0

    if-eqz v0, :cond_18

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v0

    iget-object v0, v0, Lx/x15f;->x3u4:Lx/x7cd;

    if-eqz v0, :cond_18

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v0

    iget-object v0, v0, Lx/x15f;->x3u4:Lx/x7cd;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lx/xb73;->x3u4(Lx/x7cd;Z)V

    :cond_18
    return-void
.end method

.method private static x3u4(ILjava/lang/String;)V
    .registers 4

    sget-object v0, Lx/xjcx;->x3u4:Lx/x9jw;

    iget-object v0, v0, Lx/x9jw;->xvkd:[[Ljava/lang/String;

    aget-object v0, v0, p0

    const/4 v1, 0x0

    aput-object p1, v0, v1

    sget-object p1, Lx/xjcx;->x3u4:Lx/x9jw;

    iget-object p1, p1, Lx/x9jw;->xvkd:[[Ljava/lang/String;

    aget-object p0, p1, p0

    const/4 p1, 0x1

    const-string v0, ""

    aput-object v0, p0, p1

    return-void
.end method

.method private static x3u4(Ljava/io/DataOutputStream;Lx/x7cd;Z)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    if-nez p1, :cond_3

    return-void

    :cond_3
    const/4 v0, 0x0

    :goto_4
    iget-object v1, p1, Lx/x7cd;->x3u4:[Lx/xo73;

    array-length v1, v1

    if-lt v0, v1, :cond_a

    return-void

    :cond_a
    iget-object v1, p1, Lx/x7cd;->x3u4:[Lx/xo73;

    aget-object v1, v1, v0

    invoke-static {v1}, Lx/xb73;->x3u4(Lx/xo73;)Z

    move-result v2

    if-eqz v2, :cond_50

    iget-boolean v2, v1, Lx/xo73;->x3u4:Z

    if-eq v2, p2, :cond_19

    goto :goto_50

    :cond_19
    const/4 v2, 0x1

    invoke-virtual {p0, v2}, Ljava/io/DataOutputStream;->writeByte(I)V

    const/16 v2, 0xff

    invoke-virtual {p0, v2}, Ljava/io/DataOutputStream;->writeByte(I)V

    iget v2, v1, Lx/xo73;->x3u4:I

    invoke-virtual {p0, v2}, Ljava/io/DataOutputStream;->writeInt(I)V

    iget-byte v2, v1, Lx/xo73;->x3u4:B

    invoke-virtual {p0, v2}, Ljava/io/DataOutputStream;->writeByte(I)V

    iget v2, v1, Lx/xo73;->xvkd:I

    invoke-virtual {p0, v2}, Ljava/io/DataOutputStream;->writeInt(I)V

    iget-object v2, v1, Lx/xo73;->x3u4:Lx/xe73;

    invoke-static {v2}, Lx/xb73;->xvkd(Lx/xe73;)I

    move-result v2

    invoke-virtual {p0, v2}, Ljava/io/DataOutputStream;->writeByte(I)V

    iget-boolean v2, v1, Lx/xo73;->x3u4:Z

    invoke-virtual {p0, v2}, Ljava/io/DataOutputStream;->writeBoolean(Z)V

    iget-object v2, p1, Lx/x7cd;->x3u4:Ljava/lang/String;

    if-nez v2, :cond_46

    const-string v2, ""

    goto :goto_48

    :cond_46
    iget-object v2, p1, Lx/x7cd;->x3u4:Ljava/lang/String;

    :goto_48
    invoke-virtual {p0, v2}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    iget-object v1, v1, Lx/xo73;->x3u4:Lx/xe73;

    invoke-static {p0, v1}, Lx/x6cp;->x3u4(Ljava/io/DataOutputStream;Lx/xe73;)V

    :cond_50
    :goto_50
    add-int/lit8 v0, v0, 0x1

    goto :goto_4
.end method

.method static x3u4(Lx/x7cd;)V
    .registers 6

    iget-wide v0, p0, Lx/x7cd;->x9io:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_f

    iget-wide v0, p0, Lx/x7cd;->x9io:J

    invoke-static {v0, v1}, Lx/x92o;->x4qd(J)I

    move-result v0

    goto :goto_10

    :cond_f
    const/4 v0, 0x0

    :goto_10
    iget v1, p0, Lx/x7cd;->xc32:I

    if-le v1, v0, :cond_16

    iget v0, p0, Lx/x7cd;->xc32:I

    :cond_16
    iput v0, p0, Lx/x7cd;->x430:I

    return-void
.end method

.method private static x3u4(Lx/x7cd;I)V
    .registers 7

    iget-object v0, p0, Lx/x7cd;->x3u4:[Lx/xo73;

    array-length v0, v0

    add-int/lit8 v0, v0, -0x1

    new-array v0, v0, [Lx/xo73;

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_9
    iget-object v3, p0, Lx/x7cd;->x3u4:[Lx/xo73;

    array-length v3, v3

    if-lt v1, v3, :cond_11

    iput-object v0, p0, Lx/x7cd;->x3u4:[Lx/xo73;

    return-void

    :cond_11
    if-eq v1, p1, :cond_1c

    add-int/lit8 v3, v2, 0x1

    iget-object v4, p0, Lx/x7cd;->x3u4:[Lx/xo73;

    aget-object v4, v4, v1

    aput-object v4, v0, v2

    move v2, v3

    :cond_1c
    add-int/lit8 v1, v1, 0x1

    goto :goto_9
.end method

.method private static x3u4(Lx/x7cd;Z)V
    .registers 24

    move-object/from16 v0, p0

    invoke-static {v0}, Lx/xb73;->x3u4(Lx/x7cd;)[Lx/xns7;

    move-result-object v1

    invoke-static {}, Lx/x391;->x9xs()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_12

    invoke-static {}, Lx/xdoy;->x3u4()[Lx/xtr2;

    move-result-object v2

    goto :goto_14

    :cond_12
    new-array v2, v3, [Lx/xtr2;

    :goto_14
    sput-object v2, Lx/xb73;->x3u4:[Lx/xtr2;

    const/4 v4, 0x3

    new-array v5, v4, [I

    const/4 v6, 0x0

    :goto_1a
    array-length v7, v1

    const/4 v8, 0x1

    if-lt v6, v7, :cond_181

    const/4 v6, 0x0

    :goto_1f
    array-length v7, v2

    if-lt v6, v7, :cond_172

    new-array v7, v4, [[Lx/xo5j;

    const/4 v6, 0x0

    :goto_25
    if-lt v6, v4, :cond_166

    new-array v9, v4, [I

    const/4 v5, 0x0

    :goto_2a
    array-length v6, v2

    const/4 v10, 0x2

    if-lt v5, v6, :cond_136

    const/4 v5, 0x0

    :goto_2f
    array-length v6, v1

    if-lt v5, v6, :cond_e7

    aget-object v5, v7, v10

    invoke-static {v5, v0, v1, v2}, Lx/xb73;->x3u4([Lx/xo5j;Lx/x7cd;[Lx/xns7;[Lx/xtr2;)V

    invoke-static {v0}, Lx/xb73;->x3u4(Lx/x7cd;)[Lx/xo5j;

    move-result-object v0

    invoke-static {}, Lx/xyhq;->x3u4()Lx/xyhq;

    move-result-object v1

    const/4 v2, 0x5

    new-array v5, v2, [[Lx/xo5j;

    iput-object v5, v1, Lx/xyhq;->x3u4:[[Lx/xo5j;

    iget-object v5, v1, Lx/xyhq;->x3u4:[[Lx/xo5j;

    aget-object v6, v7, v3

    aput-object v6, v5, v3

    iget-object v5, v1, Lx/xyhq;->x3u4:[[Lx/xo5j;

    aget-object v6, v7, v8

    aput-object v6, v5, v8

    iget-object v5, v1, Lx/xyhq;->x3u4:[[Lx/xo5j;

    aget-object v6, v7, v10

    aput-object v6, v5, v10

    iget-object v5, v1, Lx/xyhq;->x3u4:[[Lx/xo5j;

    aput-object v0, v5, v4

    iget-object v1, v1, Lx/xyhq;->x3u4:[[Lx/xo5j;

    const/4 v5, 0x4

    aput-object v0, v1, v5

    sget v0, Lx/xjcx;->x652:I

    sget v1, Lx/x9jw;->x5p9:I

    mul-int/lit8 v1, v1, 0x2

    if-le v0, v1, :cond_69

    const/4 v0, 0x1

    goto :goto_6a

    :cond_69
    const/4 v0, 0x0

    :goto_6a
    sget-object v1, Lx/xjcx;->x3u4:Lx/x9jw;

    if-eqz v0, :cond_6f

    const/4 v5, 0x3

    :cond_6f
    new-array v6, v10, [I

    aput v10, v6, v8

    aput v5, v6, v3

    const-class v5, Ljava/lang/String;

    invoke-static {v5, v6}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [[Ljava/lang/String;

    iput-object v5, v1, Lx/x9jw;->xvkd:[[Ljava/lang/String;

    const-string v1, "\u00c1o Qu\u1ea7n"

    invoke-static {v3, v1}, Lx/xb73;->x3u4(ILjava/lang/String;)V

    const-string v1, "G\u0103ng Tay"

    invoke-static {v8, v1}, Lx/xb73;->x3u4(ILjava/lang/String;)V

    const-string v1, "Linh tinh"

    invoke-static {v10, v1}, Lx/xb73;->x3u4(ILjava/lang/String;)V

    if-nez v0, :cond_98

    sget-object v1, Lx/xjcx;->x3u4:Lx/x9jw;

    iget-object v1, v1, Lx/x9jw;->xvkd:[[Ljava/lang/String;

    sget-object v3, Lx/x37m;->xaqf:[Ljava/lang/String;

    aput-object v3, v1, v4

    :cond_98
    sget-object v1, Lx/xjcx;->x3u4:Lx/x9jw;

    filled-new-array {v8, v8, v8, v8, v8}, [I

    move-result-object v3

    iput-object v3, v1, Lx/x9jw;->x3u4:[I

    sget-object v1, Lx/xjcx;->x3u4:Lx/x9jw;

    new-array v2, v2, [I

    iput-object v2, v1, Lx/x9jw;->xvkd:[I

    if-nez p1, :cond_bf

    sget-object v0, Lx/xjcx;->x3u4:Lx/x9jw;

    invoke-virtual {v0}, Lx/x9jw;->x4f0()V

    sget-object v0, Lx/xjcx;->xvkd:Lx/x9jw;

    if-eqz v0, :cond_be

    sget-object v0, Lx/xjcx;->xvkd:Lx/x9jw;

    iget v0, v0, Lx/x9jw;->xv4z:I

    const/16 v1, 0x11

    if-ne v0, v1, :cond_be

    sget-object v0, Lx/xjcx;->xvkd:Lx/x9jw;

    invoke-virtual {v0}, Lx/x9jw;->xz82()V

    :cond_be
    return-void

    :cond_bf
    if-eqz v0, :cond_cf

    new-instance v0, Lx/x9jw;

    invoke-direct {v0}, Lx/x9jw;-><init>()V

    sput-object v0, Lx/xjcx;->xvkd:Lx/x9jw;

    invoke-virtual {v0}, Lx/x9jw;->x4qd()V

    invoke-virtual {v0}, Lx/x9jw;->xira()V

    goto :goto_d2

    :cond_cf
    const/4 v0, 0x0

    sput-object v0, Lx/xjcx;->xvkd:Lx/x9jw;

    :goto_d2
    sget-object v0, Lx/xjcx;->x3u4:Lx/x9jw;

    iget-object v0, v0, Lx/x9jw;->x3u4:[[[Ljava/lang/String;

    sget-object v1, Lx/xjcx;->x3u4:Lx/x9jw;

    iget-object v1, v1, Lx/x9jw;->xvkd:[[Ljava/lang/String;

    aput-object v1, v0, v8

    sget-object v0, Lx/xjcx;->x3u4:Lx/x9jw;

    invoke-virtual {v0, v10}, Lx/x9jw;->x3u4(I)V

    sget-object v0, Lx/xjcx;->x3u4:Lx/x9jw;

    invoke-virtual {v0}, Lx/x9jw;->xira()V

    return-void

    :cond_e7
    aget-object v6, v1, v5

    if-eqz v6, :cond_130

    iget v11, v6, Lx/xns7;->x004:I

    if-eq v11, v10, :cond_130

    iget v11, v6, Lx/xns7;->x3u4:I

    invoke-static {v0, v11}, Lx/xb73;->x004(Lx/x7cd;I)Z

    move-result v11

    if-eqz v11, :cond_f8

    goto :goto_130

    :cond_f8
    iget v11, v6, Lx/xns7;->x004:I

    aget-object v11, v7, v11

    iget v12, v6, Lx/xns7;->x004:I

    aget v13, v9, v12

    add-int/lit8 v14, v13, 0x1

    aput v14, v9, v12

    iget-object v15, v6, Lx/xns7;->x3u4:Lx/xe73;

    iget v12, v6, Lx/xns7;->xvkd:I

    iget-byte v14, v6, Lx/xns7;->x3u4:B

    iget v3, v6, Lx/xns7;->xyhq:I

    iget-object v4, v6, Lx/xns7;->x3u4:Ljava/lang/String;

    if-eqz v4, :cond_11c

    iget-object v4, v6, Lx/xns7;->x3u4:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_119

    goto :goto_11c

    :cond_119
    iget-object v4, v6, Lx/xns7;->x3u4:Ljava/lang/String;

    goto :goto_11e

    :cond_11c
    :goto_11c
    const-string v4, "K\u00fd g\u1eedi"

    :goto_11e
    move-object/from16 v21, v4

    const/16 v19, 0x0

    const/16 v20, 0x0

    move/from16 v18, v3

    move/from16 v16, v12

    move/from16 v17, v14

    invoke-static/range {v15 .. v21}, Lx/xb73;->x3u4(Lx/xe73;IBIBZLjava/lang/String;)Lx/xo5j;

    move-result-object v3

    aput-object v3, v11, v13

    :cond_130
    :goto_130
    add-int/lit8 v5, v5, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x3

    goto/16 :goto_2f

    :cond_136
    aget-object v3, v2, v5

    iget v4, v3, Lx/xtr2;->x004:I

    if-ne v4, v10, :cond_13d

    goto :goto_160

    :cond_13d
    iget v4, v3, Lx/xtr2;->x004:I

    aget-object v4, v7, v4

    iget v6, v3, Lx/xtr2;->x004:I

    aget v10, v9, v6

    add-int/lit8 v11, v10, 0x1

    aput v11, v9, v6

    iget-object v12, v3, Lx/xtr2;->x3u4:Lx/xe73;

    iget v13, v3, Lx/xtr2;->x4qd:I

    iget v6, v3, Lx/xtr2;->xvkd:I

    int-to-byte v14, v6

    iget v15, v3, Lx/xtr2;->xyhq:I

    const/16 v17, 0x0

    iget-object v3, v3, Lx/xtr2;->x3u4:Ljava/lang/String;

    const/16 v16, 0x0

    move-object/from16 v18, v3

    invoke-static/range {v12 .. v18}, Lx/xb73;->x3u4(Lx/xe73;IBIBZLjava/lang/String;)Lx/xo5j;

    move-result-object v3

    aput-object v3, v4, v10

    :goto_160
    add-int/lit8 v5, v5, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x3

    goto/16 :goto_2a

    :cond_166
    aget v3, v5, v6

    new-array v3, v3, [Lx/xo5j;

    aput-object v3, v7, v6

    add-int/lit8 v6, v6, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x3

    goto/16 :goto_25

    :cond_172
    aget-object v3, v2, v6

    iget v3, v3, Lx/xtr2;->x004:I

    aget v4, v5, v3

    add-int/2addr v4, v8

    aput v4, v5, v3

    add-int/lit8 v6, v6, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x3

    goto/16 :goto_1f

    :cond_181
    aget-object v3, v1, v6

    if-eqz v3, :cond_198

    aget-object v3, v1, v6

    iget v3, v3, Lx/xns7;->x3u4:I

    invoke-static {v0, v3}, Lx/xb73;->x004(Lx/x7cd;I)Z

    move-result v3

    if-nez v3, :cond_198

    aget-object v3, v1, v6

    iget v3, v3, Lx/xns7;->x004:I

    aget v4, v5, v3

    add-int/2addr v4, v8

    aput v4, v5, v3

    :cond_198
    add-int/lit8 v6, v6, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x3

    goto/16 :goto_1a
.end method

.method private static x3u4(Lx/xo5j;II)V
    .registers 7

    iget-object v0, p0, Lx/xo5j;->x3u4:[Lx/x5x9;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    const/4 v0, 0x0

    goto :goto_a

    :cond_7
    iget-object v0, p0, Lx/xo5j;->x3u4:[Lx/x5x9;

    array-length v0, v0

    :goto_a
    add-int/lit8 v2, v0, 0x1

    new-array v2, v2, [Lx/x5x9;

    :goto_e
    if-lt v1, v0, :cond_1a

    new-instance v1, Lx/x5x9;

    invoke-direct {v1, p1, p2}, Lx/x5x9;-><init>(II)V

    aput-object v1, v2, v0

    iput-object v2, p0, Lx/xo5j;->x3u4:[Lx/x5x9;

    return-void

    :cond_1a
    iget-object v3, p0, Lx/xo5j;->x3u4:[Lx/x5x9;

    aget-object v3, v3, v1

    aput-object v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_e
.end method

.method private static x3u4([Lx/xe73;ILx/xe73;)V
    .registers 4

    aget-object v0, p0, p1

    if-eqz v0, :cond_1e

    aget-object v0, p0, p1

    invoke-virtual {v0}, Lx/xe73;->x3u4()Z

    move-result v0

    if-nez v0, :cond_1e

    aget-object v0, p0, p1

    invoke-static {v0, p2}, Lx/x6gh;->x3u4(Lx/xe73;Lx/xe73;)Z

    move-result v0

    if-nez v0, :cond_24

    aget-object p0, p0, p1

    iget p1, p0, Lx/xe73;->xvkd:I

    iget p2, p2, Lx/xe73;->xvkd:I

    add-int/2addr p1, p2

    iput p1, p0, Lx/xe73;->xvkd:I

    goto :goto_24

    :cond_1e
    invoke-virtual {p2}, Lx/xe73;->xvkd()Lx/xe73;

    move-result-object p2

    aput-object p2, p0, p1

    :cond_24
    :goto_24
    return-void
.end method

.method private static x3u4([Lx/xns7;J)V
    .registers 6

    new-instance v0, Lx/xcn3;

    invoke-direct {v0, p1, p2}, Lx/xcn3;-><init>(J)V

    array-length p1, p0

    add-int/lit8 p1, p1, -0x1

    :goto_8
    if-gtz p1, :cond_b

    return-void

    :cond_b
    add-int/lit8 p2, p1, 0x1

    invoke-virtual {v0, p2}, Lx/xcn3;->x3u4(I)I

    move-result p2

    aget-object v1, p0, p1

    aget-object v2, p0, p2

    aput-object v2, p0, p1

    aput-object v1, p0, p2

    add-int/lit8 p1, p1, -0x1

    goto :goto_8
.end method

.method private static x3u4([Lx/xo5j;Lx/x7cd;[Lx/xns7;[Lx/xtr2;)V
    .registers 28

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_9
    array-length v7, v2

    const/4 v8, 0x2

    if-lt v4, v7, :cond_165

    const/4 v4, 0x0

    const/4 v7, 0x0

    const/4 v9, 0x0

    :goto_10
    array-length v10, v1

    const/16 v11, 0x1c9

    if-lt v7, v10, :cond_146

    new-array v10, v6, [Lx/xtr2;

    new-array v12, v5, [Lx/xtr2;

    new-array v13, v9, [Lx/xns7;

    const/4 v7, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    :goto_1e
    array-length v3, v2

    if-lt v7, v3, :cond_127

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_23
    array-length v7, v1

    if-lt v2, v7, :cond_107

    invoke-static {}, Lx/x391;->xyhq()Z

    move-result v0

    if-eqz v0, :cond_33

    sget v0, Lx/xb73;->x3u4:I

    if-lez v0, :cond_33

    sget v0, Lx/xb73;->x3u4:I

    goto :goto_3b

    :cond_33
    invoke-static {}, Lx/x92o;->x3u4()J

    move-result-wide v0

    invoke-static {v0, v1}, Lx/x92o;->x4qd(J)I

    move-result v0

    :goto_3b
    int-to-long v0, v0

    const/16 v2, 0x20

    shl-long/2addr v0, v2

    const-wide v2, 0x544f504d495343L

    xor-long/2addr v2, v0

    invoke-static {v10, v2, v3}, Lx/xb73;->x3u4([Lx/xtr2;J)V

    const-wide v2, 0x504c41594d495343L    # 6.543473233205689E78

    xor-long/2addr v2, v0

    invoke-static {v12, v2, v3}, Lx/xb73;->x3u4([Lx/xtr2;J)V

    const-wide v2, 0x4e50434d495343L

    xor-long/2addr v0, v2

    invoke-static {v13, v0, v1}, Lx/xb73;->x3u4([Lx/xns7;J)V

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_5c
    if-lt v0, v6, :cond_df

    const/4 v0, 0x0

    :goto_5f
    if-lt v0, v5, :cond_b8

    if-eqz v4, :cond_82

    add-int/lit8 v0, v1, 0x1

    iget-object v2, v4, Lx/xns7;->x3u4:Lx/xe73;

    iget v3, v4, Lx/xns7;->xvkd:I

    iget-byte v5, v4, Lx/xns7;->x3u4:B

    iget v4, v4, Lx/xns7;->xyhq:I

    const/16 v22, 0x0

    const-string v23, "K\u00fd g\u1eedi"

    const/16 v21, 0x0

    move-object/from16 v17, v2

    move/from16 v18, v3

    move/from16 v20, v4

    move/from16 v19, v5

    invoke-static/range {v17 .. v23}, Lx/xb73;->x3u4(Lx/xe73;IBIBZLjava/lang/String;)Lx/xo5j;

    move-result-object v2

    aput-object v2, p0, v1

    move v1, v0

    :cond_82
    const/4 v3, 0x0

    :goto_83
    if-lt v3, v9, :cond_86

    return-void

    :cond_86
    aget-object v0, v13, v3

    add-int/lit8 v2, v1, 0x1

    iget-object v14, v0, Lx/xns7;->x3u4:Lx/xe73;

    iget v15, v0, Lx/xns7;->xvkd:I

    iget-byte v4, v0, Lx/xns7;->x3u4:B

    iget v5, v0, Lx/xns7;->xyhq:I

    iget-object v6, v0, Lx/xns7;->x3u4:Ljava/lang/String;

    if-eqz v6, :cond_a2

    iget-object v6, v0, Lx/xns7;->x3u4:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    if-nez v6, :cond_9f

    goto :goto_a2

    :cond_9f
    iget-object v0, v0, Lx/xns7;->x3u4:Ljava/lang/String;

    goto :goto_a4

    :cond_a2
    :goto_a2
    const-string v0, "K\u00fd g\u1eedi"

    :goto_a4
    move-object/from16 v20, v0

    const/16 v18, 0x0

    const/16 v19, 0x0

    move/from16 v16, v4

    move/from16 v17, v5

    invoke-static/range {v14 .. v20}, Lx/xb73;->x3u4(Lx/xe73;IBIBZLjava/lang/String;)Lx/xo5j;

    move-result-object v0

    aput-object v0, p0, v1

    add-int/lit8 v3, v3, 0x1

    move v1, v2

    goto :goto_83

    :cond_b8
    aget-object v2, v12, v0

    add-int/lit8 v3, v1, 0x1

    iget-object v6, v2, Lx/xtr2;->x3u4:Lx/xe73;

    iget v7, v2, Lx/xtr2;->x4qd:I

    iget v8, v2, Lx/xtr2;->xvkd:I

    int-to-byte v8, v8

    iget v10, v2, Lx/xtr2;->xyhq:I

    const/16 v22, 0x0

    iget-object v2, v2, Lx/xtr2;->x3u4:Ljava/lang/String;

    const/16 v21, 0x0

    move-object/from16 v23, v2

    move-object/from16 v17, v6

    move/from16 v18, v7

    move/from16 v19, v8

    move/from16 v20, v10

    invoke-static/range {v17 .. v23}, Lx/xb73;->x3u4(Lx/xe73;IBIBZLjava/lang/String;)Lx/xo5j;

    move-result-object v2

    aput-object v2, p0, v1

    add-int/lit8 v0, v0, 0x1

    move v1, v3

    goto :goto_5f

    :cond_df
    aget-object v2, v10, v0

    add-int/lit8 v3, v1, 0x1

    iget-object v7, v2, Lx/xtr2;->x3u4:Lx/xe73;

    iget v8, v2, Lx/xtr2;->x4qd:I

    iget v11, v2, Lx/xtr2;->xvkd:I

    int-to-byte v11, v11

    iget v14, v2, Lx/xtr2;->xyhq:I

    const/16 v22, 0x0

    iget-object v2, v2, Lx/xtr2;->x3u4:Ljava/lang/String;

    const/16 v21, 0x0

    move-object/from16 v23, v2

    move-object/from16 v17, v7

    move/from16 v18, v8

    move/from16 v19, v11

    move/from16 v20, v14

    invoke-static/range {v17 .. v23}, Lx/xb73;->x3u4(Lx/xe73;IBIBZLjava/lang/String;)Lx/xo5j;

    move-result-object v2

    aput-object v2, p0, v1

    add-int/lit8 v0, v0, 0x1

    move v1, v3

    goto/16 :goto_5c

    :cond_107
    aget-object v7, v1, v2

    if-eqz v7, :cond_123

    iget v14, v7, Lx/xns7;->x004:I

    if-ne v14, v8, :cond_123

    iget-object v14, v7, Lx/xns7;->x3u4:Lx/xe73;

    iget v14, v14, Lx/xe73;->x3u4:I

    if-eq v14, v11, :cond_123

    iget v14, v7, Lx/xns7;->x3u4:I

    invoke-static {v0, v14}, Lx/xb73;->x004(Lx/x7cd;I)Z

    move-result v14

    if-eqz v14, :cond_11e

    goto :goto_123

    :cond_11e
    add-int/lit8 v14, v3, 0x1

    aput-object v7, v13, v3

    move v3, v14

    :cond_123
    :goto_123
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_23

    :cond_127
    aget-object v3, v2, v7

    iget v3, v3, Lx/xtr2;->x004:I

    if-ne v3, v8, :cond_142

    aget-object v3, v2, v7

    iget-boolean v3, v3, Lx/xtr2;->x3u4:Z

    if-eqz v3, :cond_13b

    add-int/lit8 v3, v15, 0x1

    aget-object v17, v2, v7

    aput-object v17, v10, v15

    move v15, v3

    goto :goto_142

    :cond_13b
    add-int/lit8 v3, v14, 0x1

    aget-object v17, v2, v7

    aput-object v17, v12, v14

    move v14, v3

    :cond_142
    :goto_142
    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_1e

    :cond_146
    aget-object v3, v1, v7

    if-eqz v3, :cond_161

    iget v10, v3, Lx/xns7;->x004:I

    if-ne v10, v8, :cond_161

    iget v10, v3, Lx/xns7;->x3u4:I

    invoke-static {v0, v10}, Lx/xb73;->x004(Lx/x7cd;I)Z

    move-result v10

    if-eqz v10, :cond_157

    goto :goto_161

    :cond_157
    iget-object v10, v3, Lx/xns7;->x3u4:Lx/xe73;

    iget v10, v10, Lx/xe73;->x3u4:I

    if-ne v10, v11, :cond_15f

    move-object v4, v3

    goto :goto_161

    :cond_15f
    add-int/lit8 v9, v9, 0x1

    :cond_161
    :goto_161
    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_10

    :cond_165
    aget-object v3, v2, v4

    iget v3, v3, Lx/xtr2;->x004:I

    if-ne v3, v8, :cond_176

    aget-object v3, v2, v4

    iget-boolean v3, v3, Lx/xtr2;->x3u4:Z

    if-eqz v3, :cond_174

    add-int/lit8 v6, v6, 0x1

    goto :goto_176

    :cond_174
    add-int/lit8 v5, v5, 0x1

    :cond_176
    :goto_176
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_9
.end method

.method private static x3u4([Lx/xtr2;J)V
    .registers 6

    new-instance v0, Lx/xcn3;

    invoke-direct {v0, p1, p2}, Lx/xcn3;-><init>(J)V

    array-length p1, p0

    add-int/lit8 p1, p1, -0x1

    :goto_8
    if-gtz p1, :cond_b

    return-void

    :cond_b
    add-int/lit8 p2, p1, 0x1

    invoke-virtual {v0, p2}, Lx/xcn3;->x3u4(I)I

    move-result p2

    aget-object v1, p0, p1

    aget-object v2, p0, p2

    aput-object v2, p0, p1

    aput-object v1, p0, p2

    add-int/lit8 p1, p1, -0x1

    goto :goto_8
.end method

.method public static x3u4()Z
    .registers 1

    sget-boolean v0, Lx/xb73;->x3u4:Z

    if-eqz v0, :cond_12

    sget-object v0, Lx/xjcx;->x3u4:Lx/x9jw;

    if-eqz v0, :cond_12

    sget-object v0, Lx/xjcx;->x3u4:Lx/x9jw;

    invoke-virtual {v0}, Lx/x9jw;->x3u4()Z

    move-result v0

    if-eqz v0, :cond_12

    const/4 v0, 0x1

    return v0

    :cond_12
    const/4 v0, 0x0

    return v0
.end method

.method private static x3u4(I)Z
    .registers 2

    const/16 v0, 0x17d

    if-lt p0, v0, :cond_8

    const/16 v0, 0x181

    if-le p0, v0, :cond_11

    :cond_8
    const/16 v0, 0x47e

    if-lt p0, v0, :cond_13

    const/16 v0, 0x482

    if-le p0, v0, :cond_11

    goto :goto_13

    :cond_11
    const/4 p0, 0x1

    return p0

    :cond_13
    :goto_13
    const/4 p0, 0x0

    return p0
.end method

.method public static x3u4(I[B)Z
    .registers 6

    const/16 v0, -0x64

    if-eq p0, v0, :cond_6

    const/4 p0, 0x0

    return p0

    :cond_6
    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object p0

    iget-object p0, p0, Lx/x15f;->x3u4:Lx/x7cd;

    const/4 v0, 0x1

    if-nez p0, :cond_10

    return v0

    :cond_10
    :try_start_10
    invoke-static {}, Lx/x391;->xyhq()Z

    move-result v1

    if-eqz v1, :cond_25

    invoke-static {}, Lx/x391;->x9xs()Z

    move-result v1

    if-nez v1, :cond_25

    const-string p0, "Ch\u1ee3 k\u00fd g\u1eedi LAN hi\u1ec7n ch\u1ec9 cho ph\u00e9p xem."

    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    invoke-static {}, Lx/xb73;->x004()V

    return v0

    :cond_25
    invoke-static {}, Lx/x92o;->x3u4()J

    move-result-wide v1

    invoke-static {v1, v2}, Lx/x92o;->x4qd(J)I

    move-result v1

    invoke-static {}, Lx/x391;->x9xs()Z

    move-result v2

    if-nez v2, :cond_56

    iget v2, p0, Lx/x7cd;->xc32:I

    if-eq v2, v1, :cond_56

    invoke-static {p0}, Lx/xb73;->x3u4(Lx/x7cd;)Z

    move-result p1

    invoke-static {p0}, Lx/xb73;->xvkd(Lx/x7cd;)Z

    move-result v1

    if-eqz v1, :cond_42

    const/4 p1, 0x1

    :cond_42
    if-eqz p1, :cond_4b

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object p1

    invoke-virtual {p1}, Lx/x15f;->xyhq()V

    :cond_4b
    invoke-static {p0}, Lx/xb73;->x004(Lx/x7cd;)V

    sput-boolean v0, Lx/xb73;->x3u4:Z

    const-string p0, "Ch\u1ee3 k\u00fd g\u1eedi \u0111\u00e3 c\u1eadp nh\u1eadt sang ng\u00e0y m\u1edbi"

    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return v0

    :cond_56
    new-instance v1, Ljava/io/DataInputStream;

    new-instance v2, Ljava/io/ByteArrayInputStream;

    invoke-direct {v2, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {v1, v2}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result p1

    packed-switch p1, :pswitch_data_ba

    return v0

    :pswitch_68
    invoke-virtual {v1}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result p1

    invoke-static {p0, p1}, Lx/xb73;->xyhq(Lx/x7cd;I)Z

    move-result p0

    and-int/2addr p0, v0

    return p0

    :pswitch_72
    invoke-static {}, Lx/xb73;->x004()V

    return v0

    :pswitch_76
    invoke-virtual {v1}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result p1

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readByte()B

    move-result v2

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readInt()I

    move-result v1

    invoke-static {p0, p1, v2, v1}, Lx/xb73;->x3u4(Lx/x7cd;IBI)Z

    move-result p0

    and-int/2addr p0, v0

    return p0

    :pswitch_88
    invoke-virtual {v1}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result p1

    invoke-static {p0, p1}, Lx/xb73;->xvkd(Lx/x7cd;I)Z

    move-result p0

    and-int/2addr p0, v0

    return p0

    :pswitch_92
    invoke-virtual {v1}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result p1

    invoke-static {p0, p1}, Lx/xb73;->x3u4(Lx/x7cd;I)Z

    move-result p0

    and-int/2addr p0, v0

    return p0

    :pswitch_9c
    invoke-virtual {v1}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result p1

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readByte()B

    move-result v2

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readInt()I

    move-result v3

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readInt()I

    move-result v1

    invoke-static {p0, p1, v2, v3, v1}, Lx/xb73;->x3u4(Lx/x7cd;IBII)Z

    move-result p0
    :try_end_b0
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_b0} :catch_b2

    and-int/2addr p0, v0

    return p0

    :catch_b2
    move-exception p0

    const-string p0, "D\u1eef li\u1ec7u k\u00fd g\u1eedi kh\u00f4ng h\u1ee3p l\u1ec7"

    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return v0

    nop

    :pswitch_data_ba
    .packed-switch 0x0
        :pswitch_9c
        :pswitch_92
        :pswitch_88
        :pswitch_76
        :pswitch_72
        :pswitch_68
    .end packed-switch
.end method

.method private static x3u4(Lx/x7cd;)Z
    .registers 3

    invoke-static {}, Lx/x92o;->x3u4()J

    move-result-wide v0

    invoke-static {v0, v1}, Lx/x92o;->x4qd(J)I

    move-result v0

    iget v1, p0, Lx/x7cd;->xc32:I

    if-ne v1, v0, :cond_e

    const/4 p0, 0x0

    return p0

    :cond_e
    iput v0, p0, Lx/x7cd;->xc32:I

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lx/x7cd;->xi3g:J

    const/4 p0, 0x1

    return p0
.end method

.method private static x3u4(Lx/x7cd;I)Z
    .registers 6

    invoke-static {p0, p1}, Lx/xb73;->x3u4(Lx/x7cd;I)I

    move-result p1

    const/4 v0, 0x1

    if-gez p1, :cond_d

    const-string p0, "V\u1eadt ph\u1ea9m k\u00fd g\u1eedi kh\u00f4ng t\u1ed3n t\u1ea1i"

    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return v0

    :cond_d
    iget-object v1, p0, Lx/x7cd;->x3u4:[Lx/xo73;

    aget-object v1, v1, p1

    iget-byte v2, v1, Lx/xo73;->xvkd:B

    if-eq v2, v0, :cond_1b

    const-string p0, "V\u1eadt ph\u1ea9m \u0111\u00e3 \u0111\u01b0\u1ee3c b\u00e1n, h\u00e3y nh\u1eadn ti\u1ec1n"

    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return v0

    :cond_1b
    iget-object v2, p0, Lx/x7cd;->x004:[Lx/xe73;

    iget-object v3, v1, Lx/xo73;->x3u4:Lx/xe73;

    invoke-static {v2, v3}, Lx/xkj0;->x3u4([Lx/xe73;Lx/xe73;)I

    move-result v2

    if-gez v2, :cond_2b

    const-string p0, "H\u00e0nh trang \u0111\u00e3 \u0111\u1ea7y"

    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return v0

    :cond_2b
    iget-object v3, p0, Lx/x7cd;->x004:[Lx/xe73;

    iget-object v1, v1, Lx/xo73;->x3u4:Lx/xe73;

    invoke-static {v3, v2, v1}, Lx/xb73;->x3u4([Lx/xe73;ILx/xe73;)V

    invoke-static {p0, p1}, Lx/xb73;->x3u4(Lx/x7cd;I)V

    invoke-static {p0}, Lx/xb73;->x4qd(Lx/x7cd;)V

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object p0

    invoke-virtual {p0}, Lx/x15f;->xyhq()V

    const-string p0, "\u0110\u00e3 h\u1ee7y k\u00fd g\u1eedi"

    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    invoke-static {}, Lx/xb73;->x004()V

    return v0
.end method

.method private static x3u4(Lx/x7cd;IBI)Z
    .registers 20

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    invoke-static {}, Lx/x391;->x9xs()Z

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v3, :cond_7e

    invoke-static {v1}, Lx/xdoy;->x3u4(I)Lx/xtr2;

    move-result-object v3

    if-eqz v3, :cond_7e

    const/4 v0, 0x0

    :goto_15
    sget-object v6, Lx/xb73;->x3u4:[Lx/xtr2;

    array-length v6, v6

    if-lt v4, v6, :cond_40

    if-eqz v0, :cond_3a

    iget v0, v3, Lx/xtr2;->xvkd:I

    if-ne v2, v0, :cond_3a

    iget v0, v3, Lx/xtr2;->xyhq:I

    move/from16 v6, p3

    if-eq v6, v0, :cond_27

    goto :goto_3a

    :cond_27
    iget-wide v7, v3, Lx/xtr2;->x3u4:J

    iget v9, v3, Lx/xtr2;->x3u4:I

    iget-wide v10, v3, Lx/xtr2;->xvkd:J

    sget v12, Lx/x2qg;->xz82:I

    iget v13, v3, Lx/xtr2;->xvkd:I

    iget v14, v3, Lx/xtr2;->xyhq:I

    iget-object v15, v3, Lx/xtr2;->x3u4:Lx/xe73;

    const/4 v6, 0x1

    invoke-static/range {v6 .. v15}, Lx/xbj4;->x3u4(IJIJIIILx/xe73;)Z

    return v5

    :cond_3a
    :goto_3a
    const-string v0, "Gi\u00e1 k\u00fd g\u1eedi \u0111\u00e3 thay \u0111\u1ed5i; m\u1edf l\u1ea1i danh s\u00e1ch."

    invoke-static {v0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return v5

    :cond_40
    move/from16 v6, p3

    sget-object v7, Lx/xb73;->x3u4:[Lx/xtr2;

    aget-object v7, v7, v4

    iget v8, v7, Lx/xtr2;->x4qd:I

    if-ne v8, v1, :cond_7b

    iget-wide v8, v7, Lx/xtr2;->x3u4:J

    iget-wide v10, v3, Lx/xtr2;->x3u4:J

    cmp-long v12, v8, v10

    if-nez v12, :cond_7b

    iget-wide v8, v7, Lx/xtr2;->xvkd:J

    iget-wide v10, v3, Lx/xtr2;->xvkd:J

    cmp-long v12, v8, v10

    if-nez v12, :cond_7b

    iget v8, v7, Lx/xtr2;->x3u4:I

    iget v9, v3, Lx/xtr2;->x3u4:I

    if-ne v8, v9, :cond_7b

    iget v8, v7, Lx/xtr2;->xyhq:I

    iget v9, v3, Lx/xtr2;->xyhq:I

    if-ne v8, v9, :cond_7b

    iget v8, v7, Lx/xtr2;->xvkd:I

    iget v9, v3, Lx/xtr2;->xvkd:I

    if-ne v8, v9, :cond_7b

    iget-object v7, v7, Lx/xtr2;->x3u4:Lx/xe73;

    invoke-static {v7}, Lx/xbj4;->x3u4(Lx/xe73;)I

    move-result v7

    iget-object v8, v3, Lx/xtr2;->x3u4:Lx/xe73;

    invoke-static {v8}, Lx/xbj4;->x3u4(Lx/xe73;)I

    move-result v8

    if-ne v7, v8, :cond_7b

    const/4 v0, 0x1

    :cond_7b
    add-int/lit8 v4, v4, 0x1

    goto :goto_15

    :cond_7e
    invoke-static/range {p0 .. p1}, Lx/xb73;->x3u4(Lx/x7cd;I)I

    move-result v3

    if-ltz v3, :cond_8a

    const-string v0, "Kh\u00f4ng th\u1ec3 mua v\u1eadt ph\u1ea9m b\u1ea3n th\u00e2n \u0111\u0103ng b\u00e1n"

    invoke-static {v0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return v5

    :cond_8a
    invoke-static {v0}, Lx/xb73;->x3u4(Lx/x7cd;)[Lx/xns7;

    move-result-object v3

    :goto_8e
    array-length v6, v3

    if-lt v4, v6, :cond_93

    const/4 v1, 0x0

    goto :goto_9f

    :cond_93
    aget-object v6, v3, v4

    if-eqz v6, :cond_148

    aget-object v6, v3, v4

    iget v6, v6, Lx/xns7;->xvkd:I

    if-ne v6, v1, :cond_148

    aget-object v1, v3, v4

    :goto_9f
    if-eqz v1, :cond_13f

    iget-boolean v3, v1, Lx/xns7;->x3u4:Z

    if-nez v3, :cond_13f

    iget v3, v1, Lx/xns7;->x3u4:I

    invoke-static {v0, v3}, Lx/xb73;->x004(Lx/x7cd;I)Z

    move-result v3

    if-eqz v3, :cond_af

    goto/16 :goto_13f

    :cond_af
    iget-byte v3, v1, Lx/xns7;->x3u4:B

    if-eq v2, v3, :cond_b9

    const-string v0, "Lo\u1ea1i ti\u1ec1n thanh to\u00e1n kh\u00f4ng h\u1ee3p l\u1ec7"

    invoke-static {v0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return v5

    :cond_b9
    iget-object v2, v0, Lx/x7cd;->x004:[Lx/xe73;

    iget-object v3, v1, Lx/xns7;->x3u4:Lx/xe73;

    invoke-static {v2, v3}, Lx/xkj0;->x3u4([Lx/xe73;Lx/xe73;)I

    move-result v2

    if-gez v2, :cond_c9

    const-string v0, "H\u00e0nh trang \u0111\u00e3 \u0111\u1ea7y"

    invoke-static {v0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return v5

    :cond_c9
    iget-byte v3, v1, Lx/xns7;->x3u4:B

    if-nez v3, :cond_dc

    iget-wide v3, v0, Lx/x7cd;->x3u4:J

    iget v6, v1, Lx/xns7;->xyhq:I

    int-to-long v6, v6

    cmp-long v8, v3, v6

    if-gez v8, :cond_e8

    const-string v0, "B\u1ea1n kh\u00f4ng \u0111\u1ee7 v\u00e0ng"

    invoke-static {v0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return v5

    :cond_dc
    iget v3, v0, Lx/x7cd;->x4qd:I

    iget v4, v1, Lx/xns7;->xyhq:I

    if-ge v3, v4, :cond_e8

    const-string v0, "B\u1ea1n kh\u00f4ng \u0111\u1ee7 ng\u1ecdc"

    invoke-static {v0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return v5

    :cond_e8
    invoke-static {}, Lx/x391;->x9xs()Z

    move-result v3

    if-eqz v3, :cond_fb

    iget v3, v1, Lx/xns7;->x3u4:I

    invoke-static {v3}, Lx/xb73;->x3u4(I)J

    move-result-wide v3

    invoke-static {v3, v4}, Lx/xbj4;->xyhq(J)Z

    move-result v6

    if-nez v6, :cond_fd

    return v5

    :cond_fb
    const-wide/16 v3, 0x0

    :cond_fd
    iget-byte v6, v1, Lx/xns7;->x3u4:B

    if-nez v6, :cond_10a

    iget-wide v6, v0, Lx/x7cd;->x3u4:J

    iget v8, v1, Lx/xns7;->xyhq:I

    int-to-long v8, v8

    sub-long/2addr v6, v8

    iput-wide v6, v0, Lx/x7cd;->x3u4:J

    goto :goto_111

    :cond_10a
    iget v6, v0, Lx/x7cd;->x4qd:I

    iget v7, v1, Lx/xns7;->xyhq:I

    sub-int/2addr v6, v7

    iput v6, v0, Lx/x7cd;->x4qd:I

    :goto_111
    iget-object v6, v0, Lx/x7cd;->x004:[Lx/xe73;

    iget-object v7, v1, Lx/xns7;->x3u4:Lx/xe73;

    invoke-static {v6, v2, v7}, Lx/xb73;->x3u4([Lx/xe73;ILx/xe73;)V

    invoke-static {}, Lx/x391;->x9xs()Z

    move-result v2

    if-eqz v2, :cond_122

    invoke-static {v3, v4}, Lx/xbj4;->x004(J)Z

    goto :goto_12c

    :cond_122
    iget-wide v2, v0, Lx/x7cd;->xi3g:J

    const-wide/16 v6, 0x1

    iget v1, v1, Lx/xns7;->x3u4:I

    shl-long/2addr v6, v1

    or-long/2addr v2, v6

    iput-wide v2, v0, Lx/x7cd;->xi3g:J

    :goto_12c
    invoke-static {v0}, Lx/xb73;->x4qd(Lx/x7cd;)V

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v0

    invoke-virtual {v0}, Lx/x15f;->xyhq()V

    const-string v0, "Mua th\u00e0nh c\u00f4ng"

    invoke-static {v0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    invoke-static {}, Lx/xb73;->x004()V

    return v5

    :cond_13f
    :goto_13f
    const-string v0, "V\u1eadt ph\u1ea9m \u0111\u00e3 \u0111\u01b0\u1ee3c mua ho\u1eb7c kh\u00f4ng c\u00f2n t\u1ed3n t\u1ea1i"

    invoke-static {v0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    invoke-static {}, Lx/xb73;->x004()V

    return v5

    :cond_148
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_8e
.end method

.method private static x3u4(Lx/x7cd;IBII)Z
    .registers 10

    const/4 v0, 0x1

    if-ltz p1, :cond_f3

    iget-object v1, p0, Lx/x7cd;->x004:[Lx/xe73;

    array-length v1, v1

    if-lt p1, v1, :cond_a

    goto/16 :goto_f3

    :cond_a
    iget-object v1, p0, Lx/x7cd;->x004:[Lx/xe73;

    aget-object p1, v1, p1

    invoke-static {p1}, Lx/xb73;->x3u4(Lx/xe73;)Z

    move-result v1

    if-nez v1, :cond_1a

    const-string p0, "V\u1eadt ph\u1ea9m kh\u00f4ng th\u1ec3 k\u00ed g\u1eedi"

    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return v0

    :cond_1a
    invoke-static {p1}, Lx/xb73;->x3u4(Lx/xe73;)B

    move-result v1

    if-eq p2, v1, :cond_26

    const-string p0, "Lo\u1ea1i ti\u1ec1n k\u00fd g\u1eedi kh\u00f4ng h\u1ee3p l\u1ec7"

    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return v0

    :cond_26
    if-lt p4, v0, :cond_ed

    const/16 p2, 0x63

    if-gt p4, p2, :cond_ed

    iget p2, p1, Lx/xe73;->xvkd:I

    if-le p4, p2, :cond_32

    goto/16 :goto_ed

    :cond_32
    iget p2, p1, Lx/xe73;->x3u4:I

    const/16 v2, 0x1c9

    if-ne p2, v2, :cond_40

    if-eq p4, v0, :cond_40

    const-string p0, "Th\u1ecfi v\u00e0ng ch\u1ec9 \u0111\u01b0\u1ee3c k\u00fd g\u1eedi x1"

    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return v0

    :cond_40
    iget p2, p1, Lx/xe73;->x3u4:I

    invoke-static {p2}, Lx/xb73;->xvkd(I)Z

    move-result p2

    if-nez p2, :cond_50

    if-eq p4, v0, :cond_50

    const-string p0, "Trang b\u1ecb ch\u1ec9 \u0111\u01b0\u1ee3c k\u00fd g\u1eedi x1"

    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return v0

    :cond_50
    if-nez v1, :cond_61

    const/16 p2, 0x2710

    if-lt p3, p2, :cond_5b

    const p2, 0xbebc200

    if-le p3, p2, :cond_6a

    :cond_5b
    const-string p0, "Gi\u00e1 k\u00fd g\u1eedi v\u00e0ng t\u1eeb 10.000 \u0111\u1ebfn 200.000.000"

    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return v0

    :cond_61
    const/4 p2, 0x2

    if-lt p3, p2, :cond_e7

    const/16 p2, 0x7d0

    if-le p3, p2, :cond_6a

    goto/16 :goto_e7

    :cond_6a
    iget p2, p0, Lx/x7cd;->x4qd:I

    const/4 v2, 0x5

    if-ge p2, v2, :cond_75

    const-string p0, "B\u1ea1n c\u1ea7n 5 ng\u1ecdc \u0111\u1ec3 \u0111\u0103ng b\u00e1n"

    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return v0

    :cond_75
    iget-object p2, p0, Lx/x7cd;->x3u4:[Lx/xo73;

    array-length p2, p2

    const/16 v3, 0x50

    if-lt p2, v3, :cond_82

    const-string p0, "B\u1ea1n \u0111ang c\u00f3 qu\u00e1 nhi\u1ec1u v\u1eadt ph\u1ea9m k\u00fd g\u1eedi"

    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return v0

    :cond_82
    new-instance p2, Lx/xo73;

    invoke-direct {p2}, Lx/xo73;-><init>()V

    invoke-static {p0}, Lx/xb73;->x3u4(Lx/x7cd;)I

    move-result v3

    iput v3, p2, Lx/xo73;->x3u4:I

    invoke-virtual {p1}, Lx/xe73;->xvkd()Lx/xe73;

    move-result-object v3

    iput-object v3, p2, Lx/xo73;->x3u4:Lx/xe73;

    iget-object v3, p2, Lx/xo73;->x3u4:Lx/xe73;

    iput p4, v3, Lx/xe73;->xvkd:I

    iput-byte v1, p2, Lx/xo73;->x3u4:B

    iput p3, p2, Lx/xo73;->xvkd:I

    iput-byte v0, p2, Lx/xo73;->xvkd:B

    invoke-static {}, Lx/x92o;->x3u4()J

    move-result-wide v3

    invoke-static {v3, v4}, Lx/x92o;->x4qd(J)I

    move-result p3

    iput p3, p2, Lx/xo73;->xyhq:I

    const/4 p3, 0x0

    iput p3, p2, Lx/xo73;->x004:I

    iget-object v1, p0, Lx/x7cd;->x3u4:[Lx/xo73;

    array-length v1, v1

    add-int/2addr v1, v0

    new-array v3, v1, [Lx/xo73;

    :goto_b0
    iget-object v4, p0, Lx/x7cd;->x3u4:[Lx/xo73;

    array-length v4, v4

    if-lt p3, v4, :cond_de

    sub-int/2addr v1, v0

    aput-object p2, v3, v1

    iget p2, p0, Lx/x7cd;->x4qd:I

    sub-int/2addr p2, v2

    iput p2, p0, Lx/x7cd;->x4qd:I

    iget p2, p1, Lx/xe73;->xvkd:I

    sub-int/2addr p2, p4

    iput p2, p1, Lx/xe73;->xvkd:I

    iget p2, p1, Lx/xe73;->xvkd:I

    if-gtz p2, :cond_c9

    invoke-virtual {p1}, Lx/xe73;->x3u4()V

    :cond_c9
    iput-object v3, p0, Lx/x7cd;->x3u4:[Lx/xo73;

    invoke-static {p0}, Lx/xb73;->x4qd(Lx/x7cd;)V

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object p0

    invoke-virtual {p0}, Lx/x15f;->xyhq()V

    const-string p0, "\u0110\u0103ng b\u00e1n th\u00e0nh c\u00f4ng"

    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    invoke-static {}, Lx/xb73;->x004()V

    return v0

    :cond_de
    iget-object v4, p0, Lx/x7cd;->x3u4:[Lx/xo73;

    aget-object v4, v4, p3

    aput-object v4, v3, p3

    add-int/lit8 p3, p3, 0x1

    goto :goto_b0

    :cond_e7
    :goto_e7
    const-string p0, "Gi\u00e1 k\u00fd g\u1eedi ng\u1ecdc t\u1eeb 2 \u0111\u1ebfn 2.000"

    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return v0

    :cond_ed
    :goto_ed
    const-string p0, "K\u00fd g\u1eedi t\u1ed1i \u0111a x99"

    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return v0

    :cond_f3
    :goto_f3
    const-string p0, "V\u1eadt ph\u1ea9m kh\u00f4ng h\u1ee3p l\u1ec7"

    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return v0
.end method

.method static x3u4(Lx/xe73;)Z
    .registers 1

    invoke-static {p0}, Lx/xb73;->xyhq(Lx/xe73;)Z

    move-result p0

    and-int/lit8 p0, p0, 0x1

    return p0
.end method

.method private static x3u4(Lx/xe73;I)Z
    .registers 5

    invoke-virtual {p0}, Lx/xe73;->xvkd()V

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_5
    iget v2, p0, Lx/xe73;->x4qd:I

    if-lt v1, v2, :cond_a

    return v0

    :cond_a
    iget-object v2, p0, Lx/xe73;->x3u4:[I

    aget v2, v2, v1

    if-ne v2, p1, :cond_12

    const/4 p0, 0x1

    return p0

    :cond_12
    add-int/lit8 v1, v1, 0x1

    goto :goto_5
.end method

.method private static x3u4(Lx/xo73;)Z
    .registers 2

    if-eqz p0, :cond_14

    iget-object v0, p0, Lx/xo73;->x3u4:Lx/xe73;

    if-eqz v0, :cond_14

    iget-object v0, p0, Lx/xo73;->x3u4:Lx/xe73;

    invoke-virtual {v0}, Lx/xe73;->x3u4()Z

    move-result v0

    if-nez v0, :cond_14

    iget-byte p0, p0, Lx/xo73;->xvkd:B

    const/4 v0, 0x1

    if-ne p0, v0, :cond_14

    return v0

    :cond_14
    const/4 p0, 0x0

    return p0
.end method

.method static x3u4([B)Z
    .registers 11

    const/4 v0, 0x0

    :try_start_1
    new-instance v1, Ljava/io/DataInputStream;

    new-instance v2, Ljava/io/ByteArrayInputStream;

    invoke-direct {v2, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {v1, v2}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result p0

    const/4 v2, 0x1

    if-eq p0, v2, :cond_13

    return v0

    :cond_13
    invoke-virtual {v1}, Ljava/io/DataInputStream;->readInt()I

    move-result p0

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result v3

    if-ltz p0, :cond_df

    const/16 v4, 0xa0

    if-le v3, v4, :cond_23

    goto/16 :goto_df

    :cond_23
    new-array v4, v3, [Lx/xns7;

    const/4 v5, 0x0

    :goto_26
    if-lt v5, v3, :cond_37

    invoke-virtual {v1}, Ljava/io/DataInputStream;->available()I

    move-result v1

    if-eqz v1, :cond_2f

    return v0

    :cond_2f
    sput p0, Lx/xb73;->x3u4:I

    sput-object v4, Lx/xb73;->x3u4:[Lx/xns7;

    invoke-static {}, Lx/xb73;->x3u4()V

    return v2

    :cond_37
    invoke-virtual {v1}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v6

    new-instance v7, Lx/xns7;

    const/4 v8, 0x0

    invoke-direct {v7, v8}, Lx/xns7;-><init>(Lx/xns7;)V

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v8

    iput v8, v7, Lx/xns7;->x3u4:I

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readInt()I

    move-result v8

    iput v8, v7, Lx/xns7;->xvkd:I

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readByte()B

    move-result v8

    iput-byte v8, v7, Lx/xns7;->x3u4:B

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readInt()I

    move-result v8

    iput v8, v7, Lx/xns7;->xyhq:I

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readByte()B

    move-result v8

    iput v8, v7, Lx/xns7;->x004:I

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readBoolean()Z

    move-result v8

    iput-boolean v8, v7, Lx/xns7;->xvkd:Z

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;

    move-result-object v8

    iput-object v8, v7, Lx/xns7;->x3u4:Ljava/lang/String;

    if-ne v6, v2, :cond_6f

    const/4 v8, 0x1

    goto :goto_70

    :cond_6f
    const/4 v8, 0x0

    :goto_70
    iput-boolean v8, v7, Lx/xns7;->x3u4:Z

    if-eqz v6, :cond_76

    if-ne v6, v2, :cond_df

    :cond_76
    if-nez v6, :cond_8a

    iget v8, v7, Lx/xns7;->x3u4:I

    const/16 v9, 0x3f

    if-ge v8, v9, :cond_df

    iget v8, v7, Lx/xns7;->xvkd:I

    const/16 v9, 0x3e8

    if-lt v8, v9, :cond_df

    iget v8, v7, Lx/xns7;->xvkd:I

    const/16 v9, 0x426

    if-gt v8, v9, :cond_df

    :cond_8a
    if-ne v6, v2, :cond_9e

    iget v6, v7, Lx/xns7;->x3u4:I

    const/16 v8, 0xff

    if-ne v6, v8, :cond_df

    iget v6, v7, Lx/xns7;->xvkd:I

    const/16 v8, 0x4e20

    if-lt v6, v8, :cond_df

    iget v6, v7, Lx/xns7;->xvkd:I

    const/16 v8, 0x7d00

    if-gt v6, v8, :cond_df

    :cond_9e
    iget-byte v6, v7, Lx/xns7;->x3u4:B

    if-eqz v6, :cond_a6

    iget-byte v6, v7, Lx/xns7;->x3u4:B

    if-ne v6, v2, :cond_df

    :cond_a6
    iget v6, v7, Lx/xns7;->xyhq:I

    if-lt v6, v2, :cond_df

    iget-byte v6, v7, Lx/xns7;->x3u4:B

    if-nez v6, :cond_b5

    iget v6, v7, Lx/xns7;->xyhq:I

    const v8, 0xbebc200

    if-gt v6, v8, :cond_df

    :cond_b5
    iget-byte v6, v7, Lx/xns7;->x3u4:B

    if-ne v6, v2, :cond_bf

    iget v6, v7, Lx/xns7;->xyhq:I

    const/16 v8, 0x7d0

    if-gt v6, v8, :cond_df

    :cond_bf
    iget v6, v7, Lx/xns7;->x004:I

    if-ltz v6, :cond_df

    iget v6, v7, Lx/xns7;->x004:I

    const/4 v8, 0x2

    if-gt v6, v8, :cond_df

    iget-object v6, v7, Lx/xns7;->x3u4:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    const/16 v8, 0x28

    if-le v6, v8, :cond_d3

    goto :goto_df

    :cond_d3
    invoke-static {v1}, Lx/x6cp;->x3u4(Ljava/io/DataInputStream;)Lx/xe73;

    move-result-object v6

    iput-object v6, v7, Lx/xns7;->x3u4:Lx/xe73;

    aput-object v7, v4, v5
    :try_end_db
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_db} :catch_e0

    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_26

    :cond_df
    :goto_df
    return v0

    :catch_e0
    move-exception p0

    return v0
.end method

.method static x3u4()[B
    .registers 17

    const/4 v1, 0x0

    :try_start_1
    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v0

    iget-object v0, v0, Lx/x15f;->x3u4:Lx/x7cd;

    invoke-static {}, Lx/x92o;->xyhq()J

    move-result-wide v2

    invoke-static {v2, v3}, Lx/x92o;->x4qd(J)I

    move-result v2

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v3

    invoke-virtual {v3}, Lx/x15f;->x3u4()I

    move-result v3

    invoke-static {v0, v2, v3}, Lx/xb73;->x3u4(Lx/x7cd;II)[Lx/xns7;

    move-result-object v3

    invoke-static {}, Lx/x391;->x9xs()Z

    move-result v4

    const-wide/16 v5, 0x0

    if-nez v4, :cond_2c

    if-eqz v0, :cond_2c

    iget v4, v0, Lx/x7cd;->xc32:I

    if-ne v4, v2, :cond_2c

    iget-wide v7, v0, Lx/x7cd;->xi3g:J

    goto :goto_2d

    :cond_2c
    move-wide v7, v5

    :goto_2d
    const/4 v4, 0x0

    const/4 v9, 0x0

    :goto_2f
    array-length v10, v3

    const-wide/16 v11, 0x1

    const/16 v13, 0x3f

    if-lt v4, v10, :cond_c0

    invoke-static {}, Lx/x391;->x9xs()Z

    move-result v4

    if-nez v4, :cond_54

    if-eqz v0, :cond_54

    const/4 v4, 0x0

    :goto_3f
    iget-object v10, v0, Lx/x7cd;->x3u4:[Lx/xo73;

    array-length v10, v10

    if-lt v4, v10, :cond_45

    goto :goto_54

    :cond_45
    iget-object v10, v0, Lx/x7cd;->x3u4:[Lx/xo73;

    aget-object v10, v10, v4

    invoke-static {v10}, Lx/xb73;->x3u4(Lx/xo73;)Z

    move-result v10

    if-eqz v10, :cond_51

    add-int/lit8 v9, v9, 0x1

    :cond_51
    add-int/lit8 v4, v4, 0x1

    goto :goto_3f

    :cond_54
    :goto_54
    new-instance v4, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v4}, Ljava/io/ByteArrayOutputStream;-><init>()V

    new-instance v10, Ljava/io/DataOutputStream;

    invoke-direct {v10, v4}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    const/4 v14, 0x1

    invoke-virtual {v10, v14}, Ljava/io/DataOutputStream;->writeByte(I)V

    invoke-virtual {v10, v2}, Ljava/io/DataOutputStream;->writeInt(I)V

    invoke-virtual {v10, v9}, Ljava/io/DataOutputStream;->writeShort(I)V

    invoke-static {}, Lx/x391;->x9xs()Z

    move-result v2

    if-nez v2, :cond_71

    invoke-static {v10, v0, v14}, Lx/xb73;->x3u4(Ljava/io/DataOutputStream;Lx/x7cd;Z)V

    :cond_71
    const/4 v2, 0x0

    :goto_72
    array-length v9, v3

    if-lt v2, v9, :cond_86

    invoke-static {}, Lx/x391;->x9xs()Z

    move-result v2

    if-nez v2, :cond_7e

    invoke-static {v10, v0, v1}, Lx/xb73;->x3u4(Ljava/io/DataOutputStream;Lx/x7cd;Z)V

    :cond_7e
    invoke-virtual {v10}, Ljava/io/DataOutputStream;->flush()V

    invoke-virtual {v4}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    return-object v0

    :cond_86
    aget-object v9, v3, v2

    if-eqz v9, :cond_bd

    if-ge v2, v13, :cond_94

    shl-long v14, v11, v2

    and-long/2addr v14, v7

    cmp-long v16, v14, v5

    if-eqz v16, :cond_94

    goto :goto_bd

    :cond_94
    invoke-virtual {v10, v1}, Ljava/io/DataOutputStream;->writeByte(I)V

    iget v14, v9, Lx/xns7;->x3u4:I

    invoke-virtual {v10, v14}, Ljava/io/DataOutputStream;->writeByte(I)V

    iget v14, v9, Lx/xns7;->xvkd:I

    invoke-virtual {v10, v14}, Ljava/io/DataOutputStream;->writeInt(I)V

    iget-byte v14, v9, Lx/xns7;->x3u4:B

    invoke-virtual {v10, v14}, Ljava/io/DataOutputStream;->writeByte(I)V

    iget v14, v9, Lx/xns7;->xyhq:I

    invoke-virtual {v10, v14}, Ljava/io/DataOutputStream;->writeInt(I)V

    iget v14, v9, Lx/xns7;->x004:I

    invoke-virtual {v10, v14}, Ljava/io/DataOutputStream;->writeByte(I)V

    invoke-virtual {v10, v1}, Ljava/io/DataOutputStream;->writeBoolean(Z)V

    const-string v14, ""

    invoke-virtual {v10, v14}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    iget-object v9, v9, Lx/xns7;->x3u4:Lx/xe73;

    invoke-static {v10, v9}, Lx/x6cp;->x3u4(Ljava/io/DataOutputStream;Lx/xe73;)V

    :cond_bd
    :goto_bd
    add-int/lit8 v2, v2, 0x1

    goto :goto_72

    :cond_c0
    aget-object v10, v3, v4
    :try_end_c2
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_c2} :catch_d3

    if-eqz v10, :cond_cf

    if-ge v4, v13, :cond_cd

    shl-long v10, v11, v4

    and-long/2addr v10, v7

    cmp-long v12, v10, v5

    if-nez v12, :cond_cf

    :cond_cd
    add-int/lit8 v9, v9, 0x1

    :cond_cf
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_2f

    :catch_d3
    move-exception v0

    new-array v0, v1, [B

    return-object v0
.end method

.method private static x3u4(Lx/x7cd;)[Lx/xns7;
    .registers 3

    invoke-static {}, Lx/x391;->xyhq()Z

    move-result v0

    if-eqz v0, :cond_d

    sget-object v0, Lx/xb73;->x3u4:[Lx/xns7;

    if-eqz v0, :cond_d

    sget-object p0, Lx/xb73;->x3u4:[Lx/xns7;

    return-object p0

    :cond_d
    invoke-static {}, Lx/x92o;->x3u4()J

    move-result-wide v0

    invoke-static {v0, v1}, Lx/x92o;->x4qd(J)I

    move-result v0

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v1

    invoke-virtual {v1}, Lx/x15f;->x3u4()I

    move-result v1

    invoke-static {p0, v0, v1}, Lx/xb73;->x3u4(Lx/x7cd;II)[Lx/xns7;

    move-result-object p0

    return-object p0
.end method

.method private static x3u4(Lx/x7cd;II)[Lx/xns7;
    .registers 4

    if-eqz p0, :cond_8

    iget v0, p0, Lx/x7cd;->x430:I

    if-gt p1, v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    invoke-static {p0, p1, p2, v0}, Lx/xb73;->x3u4(Lx/x7cd;IIZ)[Lx/xns7;

    move-result-object p0

    return-object p0
.end method

.method private static x3u4(Lx/x7cd;IIZ)[Lx/xns7;
    .registers 21

    move/from16 v0, p1

    new-instance v1, Lx/xcn3;

    int-to-long v2, v0

    const/16 v4, 0x18

    shl-long/2addr v2, v4

    move/from16 v4, p2

    int-to-long v4, v4

    const-wide v6, 0x5deece66dL

    mul-long v4, v4, v6

    xor-long/2addr v2, v4

    const-wide v4, 0x4b594755494cL

    xor-long/2addr v2, v4

    invoke-direct {v1, v2, v3}, Lx/xcn3;-><init>(J)V

    const/4 v2, 0x5

    invoke-virtual {v1, v2}, Lx/xcn3;->x3u4(I)I

    move-result v3

    const/16 v4, 0x18

    add-int/2addr v3, v4

    const/4 v5, 0x3

    invoke-virtual {v1, v5}, Lx/xcn3;->x3u4(I)I

    move-result v6

    const/4 v7, 0x7

    add-int/2addr v6, v7

    invoke-virtual {v1, v5}, Lx/xcn3;->x3u4(I)I

    move-result v5

    const/4 v8, 0x3

    add-int/2addr v5, v8

    const/16 v9, 0x9

    invoke-virtual {v1, v9}, Lx/xcn3;->x3u4(I)I

    move-result v9

    add-int/lit8 v9, v9, 0x2c

    const/4 v10, 0x1

    sub-int/2addr v9, v10

    sub-int/2addr v9, v3

    sub-int/2addr v9, v6

    sub-int/2addr v9, v5

    :goto_3e
    if-ge v9, v7, :cond_48

    if-gt v3, v4, :cond_43

    goto :goto_48

    :cond_43
    add-int/lit8 v3, v3, -0x1

    add-int/lit8 v9, v9, 0x1

    goto :goto_3e

    :cond_48
    :goto_48
    if-ge v9, v7, :cond_52

    if-gt v6, v7, :cond_4d

    goto :goto_52

    :cond_4d
    add-int/lit8 v6, v6, -0x1

    add-int/lit8 v9, v9, 0x1

    goto :goto_48

    :cond_52
    :goto_52
    if-ge v9, v7, :cond_5c

    if-gt v5, v8, :cond_57

    goto :goto_5c

    :cond_57
    add-int/lit8 v5, v5, -0x1

    add-int/lit8 v9, v9, 0x1

    goto :goto_52

    :cond_5c
    :goto_5c
    const/16 v4, 0xf

    if-le v9, v4, :cond_6a

    const/16 v7, 0x1e

    if-lt v3, v7, :cond_65

    goto :goto_6a

    :cond_65
    add-int/lit8 v3, v3, 0x1

    add-int/lit8 v9, v9, -0x1

    goto :goto_5c

    :cond_6a
    :goto_6a
    if-le v9, v4, :cond_76

    const/16 v7, 0xc

    if-lt v6, v7, :cond_71

    goto :goto_76

    :cond_71
    add-int/lit8 v6, v6, 0x1

    add-int/lit8 v9, v9, -0x1

    goto :goto_6a

    :cond_76
    :goto_76
    if-le v9, v4, :cond_81

    const/4 v7, 0x6

    if-lt v5, v7, :cond_7c

    goto :goto_81

    :cond_7c
    add-int/lit8 v5, v5, 0x1

    add-int/lit8 v9, v9, -0x1

    goto :goto_76

    :cond_81
    :goto_81
    const/4 v7, 0x0

    if-eqz p3, :cond_86

    const/4 v8, 0x0

    goto :goto_89

    :cond_86
    sget-object v8, Lx/xb73;->x1oh:[I

    array-length v8, v8

    :goto_89
    add-int v11, v3, v6

    add-int/2addr v11, v5

    add-int/2addr v11, v9

    add-int/2addr v11, v10

    add-int/2addr v11, v8

    new-array v8, v11, [Lx/xns7;

    const/4 v11, 0x0

    const/4 v12, 0x0

    :goto_93
    if-lt v11, v3, :cond_16f

    const/4 v3, 0x0

    :goto_96
    const/4 v11, -0x1

    if-lt v3, v9, :cond_14a

    const/4 v3, 0x0

    :goto_9a
    if-lt v3, v6, :cond_11f

    const/4 v2, 0x0

    :goto_9d
    if-lt v2, v5, :cond_f9

    const/16 v2, 0x1c9

    invoke-static {v2, v10, v11, v7}, Lx/xe73;->x3u4(IIII)Lx/xe73;

    move-result-object v2

    invoke-static {v12, v2, v0, v1, v10}, Lx/xb73;->x3u4(ILx/xe73;ILx/xcn3;Z)Lx/xns7;

    move-result-object v0

    aput-object v0, v8, v12

    add-int/2addr v12, v10

    if-nez p3, :cond_f8

    :goto_ae
    sget-object v0, Lx/xb73;->x1oh:[I

    array-length v0, v0

    if-lt v7, v0, :cond_b4

    goto :goto_f8

    :cond_b4
    sget-object v0, Lx/xb73;->x1oh:[I

    aget v0, v0, v7

    invoke-static {v0}, Lx/x6wb;->x3u4(I)J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-lez v6, :cond_e3

    const-wide/32 v4, 0xbebc200

    cmp-long v6, v2, v4

    if-gtz v6, :cond_e3

    div-long/2addr v4, v2

    long-to-int v5, v4

    const/16 v4, 0x63

    if-le v5, v4, :cond_d1

    const/16 v5, 0x63

    :cond_d1
    if-ge v5, v10, :cond_d4

    const/4 v5, 0x1

    :cond_d4
    invoke-virtual {v1, v5}, Lx/xcn3;->x3u4(I)I

    move-result v4

    add-int/2addr v4, v10

    invoke-static {v12, v0, v4, v2, v3}, Lx/xb73;->x3u4(IIIJ)Lx/xns7;

    move-result-object v0

    aput-object v0, v8, v12

    add-int/2addr v12, v10

    add-int/lit8 v7, v7, 0x1

    goto :goto_ae

    :cond_e3
    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuffer;

    const-string v3, "Missing merchant buff price "

    invoke-direct {v2, v3}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_f8
    :goto_f8
    return-object v8

    :cond_f9
    invoke-static {v1}, Lx/xb73;->x3u4(Lx/xcn3;)I

    move-result v3

    sget-object v4, Lx/xb73;->x4qd:[I

    aget v4, v4, v3

    sget-object v6, Lx/xb73;->xz82:[I

    aget v6, v6, v3

    sub-int/2addr v6, v4

    add-int/2addr v6, v10

    invoke-virtual {v1, v6}, Lx/xcn3;->x3u4(I)I

    move-result v6

    add-int/2addr v4, v6

    add-int/lit8 v6, v12, 0x1

    add-int/lit8 v3, v3, 0xe

    invoke-static {v3, v4, v11, v7}, Lx/xe73;->x3u4(IIII)Lx/xe73;

    move-result-object v3

    invoke-static {v12, v3, v0, v1, v7}, Lx/xb73;->x3u4(ILx/xe73;ILx/xcn3;Z)Lx/xns7;

    move-result-object v3

    aput-object v3, v8, v12

    add-int/lit8 v2, v2, 0x1

    move v12, v6

    goto/16 :goto_9d

    :cond_11f
    sget-object v9, Lx/xb73;->x9xs:[I

    array-length v9, v9

    invoke-virtual {v1, v9}, Lx/xcn3;->x3u4(I)I

    move-result v9

    if-ne v9, v2, :cond_130

    const/16 v13, 0x5a

    invoke-virtual {v1, v13}, Lx/xcn3;->x3u4(I)I

    move-result v13

    add-int/2addr v13, v4

    goto :goto_135

    :cond_130
    invoke-virtual {v1, v4}, Lx/xcn3;->x3u4(I)I

    move-result v13

    add-int/2addr v13, v10

    :goto_135
    add-int/lit8 v14, v12, 0x1

    sget-object v15, Lx/xb73;->x9xs:[I

    aget v9, v15, v9

    invoke-static {v9, v13, v11, v7}, Lx/xe73;->x3u4(IIII)Lx/xe73;

    move-result-object v9

    invoke-static {v12, v9, v0, v1, v7}, Lx/xb73;->x3u4(ILx/xe73;ILx/xcn3;Z)Lx/xns7;

    move-result-object v9

    aput-object v9, v8, v12

    add-int/lit8 v3, v3, 0x1

    move v12, v14

    goto/16 :goto_9a

    :cond_14a
    sget-object v13, Lx/xb73;->x3u4:[I

    array-length v13, v13

    invoke-virtual {v1, v13}, Lx/xcn3;->x3u4(I)I

    move-result v13

    sget-object v14, Lx/xb73;->xvkd:[I

    aget v14, v14, v13

    invoke-virtual {v1, v14}, Lx/xcn3;->x3u4(I)I

    move-result v14

    add-int/2addr v14, v10

    add-int/lit8 v15, v12, 0x1

    sget-object v16, Lx/xb73;->x3u4:[I

    aget v13, v16, v13

    invoke-static {v13, v14, v11, v7}, Lx/xe73;->x3u4(IIII)Lx/xe73;

    move-result-object v11

    invoke-static {v12, v11, v0, v1, v7}, Lx/xb73;->x3u4(ILx/xe73;ILx/xcn3;Z)Lx/xns7;

    move-result-object v11

    aput-object v11, v8, v12

    add-int/lit8 v3, v3, 0x1

    move v12, v15

    goto/16 :goto_96

    :cond_16f
    if-eqz p3, :cond_17a

    invoke-static {v1}, Lx/xb73;->x3u4(Lx/xcn3;)Lx/xe73;

    move-result-object v13

    invoke-static {v12, v13, v0, v1, v7}, Lx/xb73;->x3u4(ILx/xe73;ILx/xcn3;Z)Lx/xns7;

    move-result-object v13

    goto :goto_17e

    :cond_17a
    invoke-static {v12, v1}, Lx/xb73;->x3u4(ILx/xcn3;)Lx/xns7;

    move-result-object v13

    :goto_17e
    aput-object v13, v8, v12

    add-int/lit8 v12, v12, 0x1

    add-int/lit8 v11, v11, 0x1

    goto/16 :goto_93
.end method

.method private static x3u4(Lx/x7cd;)[Lx/xo5j;
    .registers 16

    iget-object v0, p0, Lx/x7cd;->x3u4:[Lx/xo73;

    array-length v0, v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_5
    iget-object v3, p0, Lx/x7cd;->x004:[Lx/xe73;

    array-length v3, v3

    if-lt v2, v3, :cond_93

    new-array v3, v0, [Lx/xo5j;

    const/4 v2, 0x0

    const/4 v4, 0x0

    :goto_e
    const/4 v5, 0x2

    if-lt v4, v5, :cond_57

    const/4 v5, 0x0

    :goto_12
    iget-object v4, p0, Lx/x7cd;->x004:[Lx/xe73;

    array-length v4, v4

    if-lt v5, v4, :cond_26

    if-ne v2, v0, :cond_1a

    return-object v3

    :cond_1a
    new-array v4, v2, [Lx/xo5j;

    :goto_1c
    if-lt v1, v2, :cond_1f

    return-object v4

    :cond_1f
    aget-object p0, v3, v1

    aput-object p0, v4, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1c

    :cond_26
    iget-object v4, p0, Lx/x7cd;->x004:[Lx/xe73;

    aget-object v4, v4, v5

    invoke-static {v4}, Lx/xb73;->x3u4(Lx/xe73;)Z

    move-result v6

    if-nez v6, :cond_31

    goto :goto_54

    :cond_31
    invoke-static {v4}, Lx/xb73;->x3u4(Lx/xe73;)B

    move-result v6

    const/4 v9, 0x1

    iget-object v10, p0, Lx/x7cd;->x3u4:Ljava/lang/String;

    const/4 v7, -0x1

    const/4 v8, 0x0

    invoke-static/range {v4 .. v10}, Lx/xb73;->x3u4(Lx/xe73;IBIBZLjava/lang/String;)Lx/xo5j;

    move-result-object v6

    iget v4, v4, Lx/xe73;->x3u4:I

    const/16 v7, 0x1c9

    if-ne v4, v7, :cond_4f

    const/16 v4, 0x57

    invoke-virtual {v6, v4}, Lx/xo5j;->x3u4(I)Z

    move-result v7

    if-nez v7, :cond_4f

    invoke-static {v6, v4, v1}, Lx/xb73;->x3u4(Lx/xo5j;II)V

    :cond_4f
    add-int/lit8 v4, v2, 0x1

    aput-object v6, v3, v2

    move v2, v4

    :goto_54
    add-int/lit8 v5, v5, 0x1

    goto :goto_12

    :cond_57
    const/4 v5, 0x0

    :goto_58
    iget-object v6, p0, Lx/x7cd;->x3u4:[Lx/xo73;

    array-length v6, v6

    if-lt v5, v6, :cond_60

    add-int/lit8 v4, v4, 0x1

    goto :goto_e

    :cond_60
    iget-object v6, p0, Lx/x7cd;->x3u4:[Lx/xo73;

    aget-object v6, v6, v5

    if-nez v6, :cond_67

    goto :goto_90

    :cond_67
    iget-byte v7, v6, Lx/xo73;->xvkd:B

    const/4 v8, 0x1

    if-ne v7, v8, :cond_72

    iget-boolean v7, v6, Lx/xo73;->x3u4:Z

    if-eqz v7, :cond_72

    const/4 v7, 0x1

    goto :goto_73

    :cond_72
    const/4 v7, 0x0

    :goto_73
    if-nez v4, :cond_76

    goto :goto_77

    :cond_76
    const/4 v8, 0x0

    :goto_77
    if-eq v8, v7, :cond_7a

    goto :goto_90

    :cond_7a
    add-int/lit8 v7, v2, 0x1

    iget-object v8, v6, Lx/xo73;->x3u4:Lx/xe73;

    iget v9, v6, Lx/xo73;->x3u4:I

    iget-byte v10, v6, Lx/xo73;->x3u4:B

    iget v11, v6, Lx/xo73;->xvkd:I

    iget-byte v12, v6, Lx/xo73;->xvkd:B

    const/4 v13, 0x1

    iget-object v14, p0, Lx/x7cd;->x3u4:Ljava/lang/String;

    invoke-static/range {v8 .. v14}, Lx/xb73;->x3u4(Lx/xe73;IBIBZLjava/lang/String;)Lx/xo5j;

    move-result-object v6

    aput-object v6, v3, v2

    move v2, v7

    :goto_90
    add-int/lit8 v5, v5, 0x1

    goto :goto_58

    :cond_93
    iget-object v3, p0, Lx/x7cd;->x004:[Lx/xe73;

    aget-object v3, v3, v2

    invoke-static {v3}, Lx/xb73;->x3u4(Lx/xe73;)Z

    move-result v3

    if-eqz v3, :cond_9f

    add-int/lit8 v0, v0, 0x1

    :cond_9f
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_5
.end method

.method static x4qd()V
    .registers 2

    const/4 v0, 0x0

    sput-object v0, Lx/xb73;->x3u4:[Lx/xns7;

    const/4 v0, 0x0

    sput v0, Lx/xb73;->x3u4:I

    invoke-static {}, Lx/x391;->xyhq()Z

    move-result v1

    if-eqz v1, :cond_e

    sput-boolean v0, Lx/xb73;->x3u4:Z

    :cond_e
    return-void
.end method

.method private static x4qd(Lx/x7cd;)V
    .registers 5

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lx/x6gh;->x3u4(Lx/x7cd;Z)V

    invoke-static {p0}, Lx/xb73;->xz82(Lx/x7cd;)V

    invoke-static {}, Lx/x391;->x9xs()Z

    move-result p0

    if-eqz p0, :cond_1d

    invoke-static {}, Lx/xbj4;->xvkd()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-eqz p0, :cond_1d

    invoke-static {}, Lx/xbj4;->xyhq()Z

    invoke-static {}, Lx/xdoy;->xvkd()V

    :cond_1d
    return-void
.end method

.method private static x4qd(Lx/x7cd;I)Z
    .registers 6

    if-ltz p1, :cond_15

    const/16 v0, 0x3f

    if-ge p1, v0, :cond_15

    iget-wide v0, p0, Lx/x7cd;->xi3g:J

    const-wide/16 v2, 0x1

    shl-long p0, v2, p1

    and-long/2addr p0, v0

    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-eqz v2, :cond_15

    const/4 p0, 0x1

    return p0

    :cond_15
    const/4 p0, 0x0

    return p0
.end method

.method private static xvkd(Lx/xcn3;)I
    .registers 4

    const/16 v0, 0x64

    invoke-virtual {p0, v0}, Lx/xcn3;->x3u4(I)I

    move-result p0

    const/4 v0, 0x0

    const/4 v1, 0x0

    :cond_8
    sget-object v2, Lx/xb73;->xv4z:[I

    array-length v2, v2

    if-lt v0, v2, :cond_10

    const/16 p0, 0x9

    return p0

    :cond_10
    sget-object v2, Lx/xb73;->xv4z:[I

    aget v2, v2, v0

    add-int/2addr v1, v2

    add-int/lit8 v0, v0, 0x1

    if-ge p0, v1, :cond_8

    return v0
.end method

.method private static xvkd(Lx/xe73;)I
    .registers 4

    if-nez p0, :cond_4

    const/4 p0, -0x1

    goto :goto_a

    :cond_4
    iget p0, p0, Lx/xe73;->x3u4:I

    invoke-static {p0}, Lx/xb73;->x3u4(I)I

    move-result p0

    :goto_a
    if-eqz p0, :cond_1c

    const/4 v0, 0x1

    if-eq p0, v0, :cond_1c

    const/4 v1, 0x3

    if-ne p0, v1, :cond_13

    goto :goto_1c

    :cond_13
    const/4 v1, 0x2

    if-eq p0, v1, :cond_1b

    const/4 v2, 0x4

    if-ne p0, v2, :cond_1a

    goto :goto_1b

    :cond_1a
    return v1

    :cond_1b
    :goto_1b
    return v0

    :cond_1c
    :goto_1c
    const/4 p0, 0x0

    return p0
.end method

.method private static xvkd(Lx/xe73;BI)I
    .registers 11

    iget v0, p0, Lx/xe73;->x3u4:I

    const/16 v1, 0x1c9

    if-ne v0, v1, :cond_16

    int-to-long p0, p2

    const/16 p2, 0x10

    shl-long/2addr p0, p2

    const-wide/16 v0, 0x1c9

    xor-long/2addr p0, v0

    const/16 p2, 0xc9

    invoke-static {p0, p1, p2}, Lx/xb73;->x3u4(JI)I

    move-result p0

    add-int/lit16 p0, p0, 0x708

    return p0

    :cond_16
    invoke-static {p0}, Lx/xb73;->x3u4(Lx/xe73;)J

    move-result-wide v0

    int-to-long v2, p2

    const/16 p2, 0x20

    shl-long/2addr v2, p2

    iget p0, p0, Lx/xe73;->x3u4:I

    int-to-long v4, p0

    const-wide v6, 0x9e3779b9L

    mul-long v4, v4, v6

    xor-long/2addr v2, v4

    const/16 p0, 0x15

    invoke-static {v2, v3, p0}, Lx/xb73;->x3u4(JI)I

    move-result p0

    add-int/lit8 p0, p0, 0x5a

    int-to-long v2, p0

    mul-long v0, v0, v2

    const-wide/16 v2, 0x64

    div-long/2addr v0, v2

    const/4 p0, 0x1

    if-ne p1, p0, :cond_42

    const-wide/32 v2, 0xc350

    add-long/2addr v0, v2

    const-wide/32 v2, 0x186a0

    div-long/2addr v0, v2

    :cond_42
    const-wide/32 v2, 0x7fffffff

    cmp-long p0, v0, v2

    if-lez p0, :cond_4d

    const p0, 0x7fffffff

    goto :goto_4e

    :cond_4d
    long-to-int p0, v0

    :goto_4e
    invoke-static {p0, p1}, Lx/xb73;->x3u4(IB)I

    move-result p0

    return p0
.end method

.method public static xvkd()V
    .registers 1

    const/4 v0, 0x0

    sput-boolean v0, Lx/xb73;->x3u4:Z

    return-void
.end method

.method static xvkd(Lx/x7cd;)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    iget-object v0, p0, Lx/x7cd;->x3u4:[Lx/xo73;

    if-eqz v0, :cond_14a

    iget-object v0, p0, Lx/x7cd;->x3u4:[Lx/xo73;

    array-length v0, v0

    const/16 v1, 0x50

    if-gt v0, v1, :cond_14a

    iget v0, p0, Lx/x7cd;->xbu9:I

    const/16 v1, 0x4e20

    if-lt v0, v1, :cond_142

    iget v0, p0, Lx/x7cd;->xbu9:I

    const/16 v2, 0x7d00

    if-gt v0, v2, :cond_142

    iget v0, p0, Lx/x7cd;->xc32:I

    if-ltz v0, :cond_13a

    iget-wide v3, p0, Lx/x7cd;->xi3g:J

    const-wide/16 v5, 0x0

    cmp-long v0, v3, v5

    if-ltz v0, :cond_13a

    iget v0, p0, Lx/x7cd;->x430:I

    if-ltz v0, :cond_13a

    const/4 v0, 0x0

    const/4 v3, 0x0

    :goto_29
    iget-object v4, p0, Lx/x7cd;->x3u4:[Lx/xo73;

    array-length v4, v4

    if-lt v3, v4, :cond_2f

    return-void

    :cond_2f
    iget-object v4, p0, Lx/x7cd;->x3u4:[Lx/xo73;

    aget-object v4, v4, v3

    if-eqz v4, :cond_132

    iget-object v5, v4, Lx/xo73;->x3u4:Lx/xe73;

    if-eqz v5, :cond_132

    iget-object v5, v4, Lx/xo73;->x3u4:Lx/xe73;

    invoke-virtual {v5}, Lx/xe73;->x3u4()Z

    move-result v5

    if-nez v5, :cond_132

    iget v5, v4, Lx/xo73;->x3u4:I

    if-lt v5, v1, :cond_12a

    iget v5, v4, Lx/xo73;->x3u4:I

    if-gt v5, v2, :cond_12a

    const/4 v5, 0x0

    :goto_4a
    if-lt v5, v3, :cond_10d

    iget-byte v5, v4, Lx/xo73;->x3u4:B

    const/4 v6, 0x1

    if-eqz v5, :cond_5e

    iget-byte v5, v4, Lx/xo73;->x3u4:B

    if-ne v5, v6, :cond_56

    goto :goto_5e

    :cond_56
    new-instance p0, Ljava/lang/Exception;

    const-string v0, "Lo\u1ea1i ti\u1ec1n k\u00fd g\u1eedi kh\u00f4ng h\u1ee3p l\u1ec7"

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_5e
    :goto_5e
    iget-byte v5, v4, Lx/xo73;->xvkd:B

    const/4 v7, 0x2

    if-eq v5, v6, :cond_70

    iget-byte v5, v4, Lx/xo73;->xvkd:B

    if-ne v5, v7, :cond_68

    goto :goto_70

    :cond_68
    new-instance p0, Ljava/lang/Exception;

    const-string v0, "Tr\u1ea1ng th\u00e1i k\u00fd g\u1eedi kh\u00f4ng h\u1ee3p l\u1ec7"

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_70
    :goto_70
    iget-object v5, v4, Lx/xo73;->x3u4:Lx/xe73;

    iget v5, v5, Lx/xe73;->xvkd:I

    if-lt v5, v6, :cond_105

    iget-object v5, v4, Lx/xo73;->x3u4:Lx/xe73;

    iget v5, v5, Lx/xe73;->xvkd:I

    const/16 v8, 0x63

    if-gt v5, v8, :cond_105

    iget-object v5, v4, Lx/xo73;->x3u4:Lx/xe73;

    iget v5, v5, Lx/xe73;->x3u4:I

    invoke-static {v5}, Lx/xb73;->xvkd(I)Z

    move-result v5

    if-nez v5, :cond_8e

    iget-object v5, v4, Lx/xo73;->x3u4:Lx/xe73;

    iget v5, v5, Lx/xe73;->xvkd:I

    if-ne v5, v6, :cond_105

    :cond_8e
    iget-object v5, v4, Lx/xo73;->x3u4:Lx/xe73;

    iget v5, v5, Lx/xe73;->x3u4:I

    const/16 v8, 0x1c9

    if-ne v5, v8, :cond_9c

    iget-object v5, v4, Lx/xo73;->x3u4:Lx/xe73;

    iget v5, v5, Lx/xe73;->xvkd:I

    if-ne v5, v6, :cond_105

    :cond_9c
    iget-object v5, v4, Lx/xo73;->x3u4:Lx/xe73;

    invoke-static {v5}, Lx/xb73;->xyhq(Lx/xe73;)Z

    move-result v5

    if-eqz v5, :cond_fd

    iget-object v5, v4, Lx/xo73;->x3u4:Lx/xe73;

    invoke-static {v5}, Lx/xb73;->x3u4(Lx/xe73;)B

    move-result v5

    iget-byte v8, v4, Lx/xo73;->x3u4:B

    if-ne v5, v8, :cond_fd

    iget-byte v5, v4, Lx/xo73;->x3u4:B

    if-nez v5, :cond_c8

    iget v5, v4, Lx/xo73;->xvkd:I

    const/16 v8, 0x2710

    if-lt v5, v8, :cond_c0

    iget v5, v4, Lx/xo73;->xvkd:I

    const v8, 0xbebc200

    if-gt v5, v8, :cond_c0

    goto :goto_c8

    :cond_c0
    new-instance p0, Ljava/lang/Exception;

    const-string v0, "Gi\u00e1 v\u00e0ng k\u00fd g\u1eedi kh\u00f4ng h\u1ee3p l\u1ec7"

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_c8
    :goto_c8
    iget-byte v5, v4, Lx/xo73;->x3u4:B

    if-ne v5, v6, :cond_df

    iget v5, v4, Lx/xo73;->xvkd:I

    if-lt v5, v7, :cond_d7

    iget v5, v4, Lx/xo73;->xvkd:I

    const/16 v6, 0x7d0

    if-gt v5, v6, :cond_d7

    goto :goto_df

    :cond_d7
    new-instance p0, Ljava/lang/Exception;

    const-string v0, "Gi\u00e1 ng\u1ecdc k\u00fd g\u1eedi kh\u00f4ng h\u1ee3p l\u1ec7"

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_df
    :goto_df
    iget v5, v4, Lx/xo73;->xyhq:I

    if-ltz v5, :cond_f5

    iget v5, v4, Lx/xo73;->x004:I

    if-ltz v5, :cond_f5

    iget v5, v4, Lx/xo73;->x004:I

    if-eqz v5, :cond_f1

    iget v5, v4, Lx/xo73;->x004:I

    iget v4, v4, Lx/xo73;->xyhq:I

    if-lt v5, v4, :cond_f5

    :cond_f1
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_29

    :cond_f5
    new-instance p0, Ljava/lang/Exception;

    const-string v0, "Ng\u00e0y k\u00fd g\u1eedi kh\u00f4ng h\u1ee3p l\u1ec7"

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_fd
    new-instance p0, Ljava/lang/Exception;

    const-string v0, "V\u1eadt ph\u1ea9m k\u00fd g\u1eedi kh\u00f4ng h\u1ee3p l\u1ec7"

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_105
    new-instance p0, Ljava/lang/Exception;

    const-string v0, "S\u1ed1 l\u01b0\u1ee3ng k\u00fd g\u1eedi kh\u00f4ng h\u1ee3p l\u1ec7"

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_10d
    iget-object v6, p0, Lx/x7cd;->x3u4:[Lx/xo73;

    aget-object v6, v6, v5

    if-eqz v6, :cond_126

    iget-object v6, p0, Lx/x7cd;->x3u4:[Lx/xo73;

    aget-object v6, v6, v5

    iget v6, v6, Lx/xo73;->x3u4:I

    iget v7, v4, Lx/xo73;->x3u4:I

    if-eq v6, v7, :cond_11e

    goto :goto_126

    :cond_11e
    new-instance p0, Ljava/lang/Exception;

    const-string v0, "Listing k\u00fd g\u1eedi tr\u00f9ng ID"

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_126
    :goto_126
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_4a

    :cond_12a
    new-instance p0, Ljava/lang/Exception;

    const-string v0, "ID listing k\u00fd g\u1eedi kh\u00f4ng h\u1ee3p l\u1ec7"

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_132
    new-instance p0, Ljava/lang/Exception;

    const-string v0, "Listing k\u00fd g\u1eedi b\u1ecb thi\u1ebfu"

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_13a
    new-instance p0, Ljava/lang/Exception;

    const-string v0, "Journal k\u00fd g\u1eedi kh\u00f4ng h\u1ee3p l\u1ec7"

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_142
    new-instance p0, Ljava/lang/Exception;

    const-string v0, "ID k\u00fd g\u1eedi kh\u00f4ng h\u1ee3p l\u1ec7"

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_14a
    new-instance p0, Ljava/lang/Exception;

    const-string v0, "D\u1eef li\u1ec7u k\u00fd g\u1eedi kh\u00f4ng h\u1ee3p l\u1ec7"

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static xvkd(I)Z
    .registers 2

    invoke-static {}, Lx/xb73;->xz82()V

    if-ltz p0, :cond_14

    sget-object v0, Lx/xb73;->x3u4:[B

    array-length v0, v0

    if-ge p0, v0, :cond_14

    sget-object v0, Lx/xb73;->x3u4:[B

    aget-byte p0, v0, p0

    and-int/lit16 p0, p0, 0x80

    if-eqz p0, :cond_14

    const/4 p0, 0x1

    return p0

    :cond_14
    const/4 p0, 0x0

    return p0
.end method

.method private static xvkd(Lx/x7cd;)Z
    .registers 12

    invoke-static {}, Lx/x391;->x9xs()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return v1

    :cond_8
    invoke-static {}, Lx/x92o;->x3u4()J

    move-result-wide v2

    invoke-static {v2, v3}, Lx/x92o;->x4qd(J)I

    move-result v0

    const/4 v2, 0x0

    :goto_11
    iget-object v3, p0, Lx/x7cd;->x3u4:[Lx/xo73;

    array-length v3, v3

    const/4 v4, 0x1

    if-lt v1, v3, :cond_1a

    and-int/lit8 p0, v2, 0x1

    return p0

    :cond_1a
    iget-object v3, p0, Lx/x7cd;->x3u4:[Lx/xo73;

    aget-object v3, v3, v1

    if-eqz v3, :cond_65

    iget-object v5, v3, Lx/xo73;->x3u4:Lx/xe73;

    if-eqz v5, :cond_65

    iget-object v5, v3, Lx/xo73;->x3u4:Lx/xe73;

    invoke-virtual {v5}, Lx/xe73;->x3u4()Z

    move-result v5

    if-nez v5, :cond_65

    iget-byte v5, v3, Lx/xo73;->xvkd:B

    if-eq v5, v4, :cond_31

    goto :goto_65

    :cond_31
    iget v5, v3, Lx/xo73;->xyhq:I

    if-le v0, v5, :cond_65

    iget v5, v3, Lx/xo73;->x004:I

    if-ne v5, v0, :cond_3a

    goto :goto_65

    :cond_3a
    invoke-static {v3, v0}, Lx/xb73;->x3u4(Lx/xo73;I)I

    move-result v2

    iget v5, v3, Lx/xo73;->x3u4:I

    int-to-long v5, v5

    const/16 v7, 0x20

    shl-long/2addr v5, v7

    int-to-long v7, v0

    xor-long/2addr v5, v7

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v7

    invoke-virtual {v7}, Lx/x15f;->x3u4()I

    move-result v7

    int-to-long v7, v7

    const-wide v9, -0x61c8864680b583ebL

    mul-long v7, v7, v9

    xor-long/2addr v5, v7

    const/16 v7, 0x2710

    invoke-static {v5, v6, v7}, Lx/xb73;->x3u4(JI)I

    move-result v5

    iput v0, v3, Lx/xo73;->x004:I

    if-ge v5, v2, :cond_64

    const/4 v2, 0x2

    iput-byte v2, v3, Lx/xo73;->xvkd:B

    :cond_64
    const/4 v2, 0x1

    :cond_65
    :goto_65
    add-int/lit8 v1, v1, 0x1

    goto :goto_11
.end method

.method private static xvkd(Lx/x7cd;I)Z
    .registers 10

    invoke-static {p0, p1}, Lx/xb73;->x3u4(Lx/x7cd;I)I

    move-result p1

    const/4 v0, 0x1

    if-gez p1, :cond_d

    const-string p0, "V\u1eadt ph\u1ea9m k\u00fd g\u1eedi kh\u00f4ng t\u1ed3n t\u1ea1i"

    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return v0

    :cond_d
    iget-object v1, p0, Lx/x7cd;->x3u4:[Lx/xo73;

    aget-object v1, v1, p1

    iget-byte v2, v1, Lx/xo73;->xvkd:B

    const/4 v3, 0x2

    if-eq v2, v3, :cond_1c

    const-string p0, "V\u1eadt ph\u1ea9m ch\u01b0a \u0111\u01b0\u1ee3c b\u00e1n"

    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return v0

    :cond_1c
    iget v2, v1, Lx/xo73;->xvkd:I

    int-to-long v2, v2

    const-wide/16 v4, 0x5a

    mul-long v2, v2, v4

    const-wide/16 v4, 0x64

    div-long/2addr v2, v4

    iget-byte v1, v1, Lx/xo73;->x3u4:B

    if-nez v1, :cond_42

    const-wide v4, 0x2e90edd000L

    iget-wide v6, p0, Lx/x7cd;->x3u4:J

    sub-long/2addr v4, v6

    cmp-long v1, v2, v4

    if-lez v1, :cond_3c

    const-string p0, "S\u1ed1 v\u00e0ng v\u01b0\u1ee3t gi\u1edbi h\u1ea1n"

    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return v0

    :cond_3c
    iget-wide v4, p0, Lx/x7cd;->x3u4:J

    add-long/2addr v4, v2

    iput-wide v4, p0, Lx/x7cd;->x3u4:J

    goto :goto_59

    :cond_42
    const v1, 0x7fffffff

    iget v4, p0, Lx/x7cd;->x4qd:I

    sub-int/2addr v1, v4

    int-to-long v4, v1

    cmp-long v1, v2, v4

    if-lez v1, :cond_53

    const-string p0, "S\u1ed1 ng\u1ecdc v\u01b0\u1ee3t gi\u1edbi h\u1ea1n"

    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return v0

    :cond_53
    iget v1, p0, Lx/x7cd;->x4qd:I

    long-to-int v3, v2

    add-int/2addr v1, v3

    iput v1, p0, Lx/x7cd;->x4qd:I

    :goto_59
    invoke-static {p0, p1}, Lx/xb73;->x3u4(Lx/x7cd;I)V

    invoke-static {p0}, Lx/xb73;->x4qd(Lx/x7cd;)V

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object p0

    invoke-virtual {p0}, Lx/x15f;->xyhq()V

    const-string p0, "B\u1ea1n \u0111\u00e3 b\u00e1n v\u1eadt ph\u1ea9m th\u00e0nh c\u00f4ng"

    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    invoke-static {}, Lx/xb73;->x004()V

    return v0
.end method

.method private static xvkd(Lx/xe73;)Z
    .registers 3

    if-eqz p0, :cond_18

    iget v0, p0, Lx/xe73;->x3u4:I

    const/16 v1, 0x22b

    if-lt v0, v1, :cond_e

    iget v0, p0, Lx/xe73;->x3u4:I

    const/16 v1, 0x237

    if-le v0, v1, :cond_16

    :cond_e
    iget p0, p0, Lx/xe73;->x3u4:I

    invoke-static {p0}, Lx/x6wb;->x3u4(I)Z

    move-result p0

    if-eqz p0, :cond_18

    :cond_16
    const/4 p0, 0x1

    return p0

    :cond_18
    const/4 p0, 0x0

    return p0
.end method

.method public static xyhq()V
    .registers 2

    const/16 v0, 0x1c

    const-string v1, "K\u00fd g\u1eedi v\u1eadt ph\u1ea9m v\u1edbi ph\u00ed 5 ng\u1ecdc.\nGi\u00e1 v\u00e0ng t\u1eeb 10.000 \u0111\u1ebfn 200.000.000, gi\u00e1 ng\u1ecdc t\u1eeb 2 \u0111\u1ebfn 2.000.\nM\u1ed7i l\u1ea7n k\u00fd g\u1eedi t\u1ed1i \u0111a x99, ri\u00eang Th\u1ecfi v\u00e0ng ch\u1ec9 x1 v\u00e0 b\u00e1n b\u1eb1ng ng\u1ecdc.\nKhi b\u00e1n th\u00e0nh c\u00f4ng c\u1eeda h\u00e0ng thu 10% ti\u1ec1n. Up Top t\u1ed1n 5 ng\u1ecdc.\n\u0110\u1ed3 k\u00fd g\u1eedi c\u1ee7a b\u1ea1n \u0111\u01b0\u1ee3c x\u00e9t b\u00e1n m\u1ed9t l\u1ea7n m\u1ed7i ng\u00e0y, b\u1eaft \u0111\u1ea7u t\u1eeb ng\u00e0y k\u1ebf ti\u1ebfp."

    invoke-static {v0, v1}, Lx/x9b9;->x3u4(ILjava/lang/String;)V

    return-void
.end method

.method static xyhq(Lx/x7cd;)V
    .registers 7

    if-nez p0, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lx/x7cd;->x3u4:[Lx/xo73;

    const/4 v1, 0x0

    if-nez v0, :cond_c

    new-array v0, v1, [Lx/xo73;

    iput-object v0, p0, Lx/x7cd;->x3u4:[Lx/xo73;

    :cond_c
    iget v0, p0, Lx/x7cd;->xbu9:I

    const/16 v2, 0x4e20

    if-lt v0, v2, :cond_18

    iget v0, p0, Lx/x7cd;->xbu9:I

    const/16 v3, 0x7d00

    if-le v0, v3, :cond_1a

    :cond_18
    iput v2, p0, Lx/x7cd;->xbu9:I

    :cond_1a
    iget v0, p0, Lx/x7cd;->xc32:I

    if-gez v0, :cond_20

    iput v1, p0, Lx/x7cd;->xc32:I

    :cond_20
    iget-wide v2, p0, Lx/x7cd;->xi3g:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-gez v0, :cond_2a

    iput-wide v4, p0, Lx/x7cd;->xi3g:J

    :cond_2a
    iget v0, p0, Lx/x7cd;->x430:I

    if-gez v0, :cond_30

    iput v1, p0, Lx/x7cd;->x430:I

    :cond_30
    return-void
.end method

.method private static xyhq(Lx/x7cd;I)Z
    .registers 5

    invoke-static {p0, p1}, Lx/xb73;->x3u4(Lx/x7cd;I)I

    move-result p1

    const/4 v0, 0x1

    if-gez p1, :cond_d

    const-string p0, "V\u1eadt ph\u1ea9m k\u00fd g\u1eedi kh\u00f4ng t\u1ed3n t\u1ea1i"

    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return v0

    :cond_d
    iget-object v1, p0, Lx/x7cd;->x3u4:[Lx/xo73;

    aget-object p1, v1, p1

    iget-byte v1, p1, Lx/xo73;->xvkd:B

    if-eq v1, v0, :cond_1b

    const-string p0, "V\u1eadt ph\u1ea9m kh\u00f4ng c\u00f2n \u0111ang b\u00e1n"

    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return v0

    :cond_1b
    iget-boolean v1, p1, Lx/xo73;->x3u4:Z

    if-eqz v1, :cond_25

    const-string p0, "V\u1eadt ph\u1ea9m \u0111\u00e3 \u0111\u01b0\u1ee3c Up Top"

    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return v0

    :cond_25
    iget v1, p0, Lx/x7cd;->x4qd:I

    const/4 v2, 0x5

    if-ge v1, v2, :cond_30

    const-string p0, "B\u1ea1n c\u1ea7n 5 ng\u1ecdc \u0111\u1ec3 Up Top"

    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return v0

    :cond_30
    iget v1, p0, Lx/x7cd;->x4qd:I

    sub-int/2addr v1, v2

    iput v1, p0, Lx/x7cd;->x4qd:I

    iput-boolean v0, p1, Lx/xo73;->x3u4:Z

    invoke-static {p0}, Lx/xb73;->xz82(Lx/x7cd;)V

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object p0

    invoke-virtual {p0}, Lx/x15f;->xyhq()V

    const-string p0, "Up Top th\u00e0nh c\u00f4ng"

    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    invoke-static {}, Lx/xb73;->x004()V

    return v0
.end method

.method private static xyhq(Lx/xe73;)Z
    .registers 5

    const/4 v0, 0x0

    if-eqz p0, :cond_47

    invoke-virtual {p0}, Lx/xe73;->x3u4()Z

    move-result v1

    if-nez v1, :cond_47

    const/16 v1, 0x1e

    invoke-static {p0, v1}, Lx/xb73;->x3u4(Lx/xe73;I)Z

    move-result v1

    if-eqz v1, :cond_12

    goto :goto_47

    :cond_12
    iget v1, p0, Lx/xe73;->x3u4:I

    const/16 v2, 0x1c9

    const/4 v3, 0x1

    if-eq v1, v2, :cond_46

    invoke-static {v1}, Lx/xb73;->x3u4(I)Z

    move-result v2

    if-nez v2, :cond_46

    const/16 v2, 0x56

    invoke-static {p0, v2}, Lx/xb73;->x3u4(Lx/xe73;I)Z

    move-result v2

    if-nez v2, :cond_46

    const/16 v2, 0x57

    invoke-static {p0, v2}, Lx/xb73;->x3u4(Lx/xe73;I)Z

    move-result p0

    if-nez p0, :cond_46

    const/16 p0, 0xe

    if-lt v1, p0, :cond_38

    const/16 v2, 0x14

    if-gt v1, v2, :cond_38

    goto :goto_46

    :cond_38
    invoke-static {v1}, Lx/xb73;->x3u4(I)I

    move-result v1

    const/4 v2, 0x6

    if-eq v1, v2, :cond_46

    if-eq v1, p0, :cond_46

    const/16 p0, 0xf

    if-eq v1, p0, :cond_46

    return v0

    :cond_46
    :goto_46
    return v3

    :cond_47
    :goto_47
    return v0
.end method

.method private static xz82()V
    .registers 13

    sget-object v0, Lx/xb73;->x3u4:[B

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_8
    sget-object v3, Lx/xjin;->x3u4:[[[Ljava/lang/String;

    array-length v3, v3

    const/4 v4, -0x1

    const/16 v5, 0x8

    if-lt v1, v3, :cond_5e

    const/4 v3, 0x1

    add-int/lit8 v6, v2, 0x1

    new-array v7, v6, [B

    const/4 v8, 0x0

    :goto_16
    sget-object v1, Lx/xjin;->x3u4:[[[Ljava/lang/String;

    array-length v1, v1

    if-lt v8, v1, :cond_1e

    sput-object v7, Lx/xb73;->x3u4:[B

    return-void

    :cond_1e
    sget-object v1, Lx/xjin;->x3u4:[[[Ljava/lang/String;

    aget-object v9, v1, v8

    const/4 v1, 0x0

    :goto_23
    array-length v2, v9

    if-lt v1, v2, :cond_29

    add-int/lit8 v8, v8, 0x1

    goto :goto_16

    :cond_29
    aget-object v2, v9, v1

    if-eqz v2, :cond_5b

    array-length v10, v2

    if-gt v10, v5, :cond_31

    goto :goto_5b

    :cond_31
    aget-object v10, v2, v0

    invoke-static {v10, v4}, Lx/x17r;->x3u4(Ljava/lang/String;I)I

    move-result v10

    if-ltz v10, :cond_5b

    if-lt v10, v6, :cond_3c

    goto :goto_5b

    :cond_3c
    aget-object v11, v2, v3

    invoke-static {v11, v4}, Lx/x17r;->x3u4(Ljava/lang/String;I)I

    move-result v11

    if-ltz v11, :cond_5b

    const/16 v12, 0x7e

    if-le v11, v12, :cond_49

    goto :goto_5b

    :cond_49
    add-int/lit8 v11, v11, 0x1

    aget-object v2, v2, v5

    invoke-static {v2}, Lx/x17r;->x3u4(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_56

    const/16 v2, 0x80

    goto :goto_57

    :cond_56
    const/4 v2, 0x0

    :goto_57
    or-int/2addr v2, v11

    int-to-byte v2, v2

    aput-byte v2, v7, v10

    :cond_5b
    :goto_5b
    add-int/lit8 v1, v1, 0x1

    goto :goto_23

    :cond_5e
    sget-object v3, Lx/xjin;->x3u4:[[[Ljava/lang/String;

    aget-object v3, v3, v1

    const/4 v6, 0x0

    :goto_63
    array-length v7, v3

    if-lt v6, v7, :cond_69

    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_69
    aget-object v7, v3, v6

    if-eqz v7, :cond_79

    array-length v8, v7

    if-le v8, v5, :cond_79

    aget-object v7, v7, v0

    invoke-static {v7, v4}, Lx/x17r;->x3u4(Ljava/lang/String;I)I

    move-result v7

    if-le v7, v2, :cond_79

    move v2, v7

    :cond_79
    add-int/lit8 v6, v6, 0x1

    goto :goto_63
.end method

.method private static xz82(Lx/x7cd;)V
    .registers 4

    invoke-static {}, Lx/xyhq;->x3u4()Lx/xyhq;

    move-result-object v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    iget-wide v1, p0, Lx/x7cd;->x3u4:J

    iput-wide v1, v0, Lx/xyhq;->x102:J

    iget-wide v1, p0, Lx/x7cd;->x3u4:J

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lx/xyhq;->x3u4:Ljava/lang/String;

    iget v1, p0, Lx/x7cd;->x4qd:I

    iput v1, v0, Lx/xyhq;->xrzw:I

    iget p0, p0, Lx/x7cd;->x4qd:I

    int-to-long v1, p0

    invoke-static {v1, v2}, Lx/xi3g;->x3u4(J)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lx/xyhq;->xvkd:Ljava/lang/String;

    return-void
.end method
