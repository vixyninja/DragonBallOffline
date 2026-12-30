.class public final Lx/xg8h;
.super Ljava/lang/Object;

# interfaces
.implements Lx/x5j3;


# static fields
.field private static x004:I

.field private static x004:J

.field private static x004:Lx/x9io;

.field private static x004:Z

.field private static x102:I

.field private static x102:J

.field private static x1oh:I

.field private static x1oh:J

.field private static x1uf:I

.field private static x38g:I

.field private static x38g:J

.field private static x3u4:B

.field private static x3u4:I

.field private static x3u4:J

.field private static x3u4:Lx/x9io;

.field private static final x3u4:Lx/xg8h;

.field private static x3u4:Lx/xki7;

.field private static x3u4:Lx/xyhq;

.field private static x3u4:Z

.field private static final x3u4:[J

.field private static x3u4:[Lx/x0h7;

.field private static final x3u4:[[Ljava/lang/String;

.field private static x43l:I

.field private static x43l:J

.field private static x4f0:I

.field private static x4f0:J

.field private static x4qd:I

.field private static x4qd:J

.field private static x4qd:Lx/x9io;

.field private static x4qd:Z

.field private static x5e6:I

.field private static x5p9:I

.field private static x5p9:J

.field private static x5y7:I

.field private static x5y7:J

.field private static x652:I

.field private static x652:J

.field private static x7ug:I

.field private static x7ug:J

.field private static x99k:I

.field private static x99k:J

.field private static x9io:I

.field private static x9io:J

.field private static x9xs:I

.field private static x9xs:J

.field private static xa7i:I

.field private static xa7i:J

.field private static xaqf:I

.field private static xaqf:J

.field private static xhyo:I

.field private static xhyo:J

.field private static xira:I

.field private static xira:J

.field private static xjjj:I

.field private static xjjj:J

.field private static xmrf:I

.field private static xmrf:J

.field private static xt2k:I

.field private static xt2k:J

.field private static xv4z:I

.field private static xv4z:J

.field private static xvkd:B

.field private static xvkd:I

.field private static xvkd:J

.field private static xvkd:Lx/x9io;

.field private static xvkd:Lx/xyhq;

.field private static xvkd:Z

.field private static xyhq:B

.field private static xyhq:I

.field private static xyhq:J

.field private static xyhq:Lx/x9io;

.field private static xyhq:Z

.field private static xz82:I

.field private static xz82:J

.field private static xz82:Z


# direct methods
.method static constructor <clinit>()V
    .registers 7

    new-instance v0, Lx/xg8h;

    invoke-direct {v0}, Lx/xg8h;-><init>()V

    sput-object v0, Lx/xg8h;->x3u4:Lx/xg8h;

    const/4 v0, -0x1

    sput v0, Lx/xg8h;->x3u4:I

    invoke-static {}, Lx/x92o;->x3u4()J

    move-result-wide v1

    invoke-static {}, Lx/x92o;->x3u4()J

    move-result-wide v3

    const/16 v5, 0x20

    ushr-long/2addr v3, v5

    xor-long/2addr v1, v3

    long-to-int v2, v1

    sput v2, Lx/xg8h;->xvkd:I

    const/high16 v1, -0x80000000

    sput v1, Lx/xg8h;->xyhq:I

    sput v1, Lx/xg8h;->x004:I

    sput v1, Lx/xg8h;->x4qd:I

    sput v1, Lx/xg8h;->xz82:I

    sput v1, Lx/xg8h;->x9xs:I

    sput v1, Lx/xg8h;->x1oh:I

    sput v1, Lx/xg8h;->xv4z:I

    sput v1, Lx/xg8h;->x652:I

    const v2, 0x7fffffff

    sput v2, Lx/xg8h;->xaqf:I

    sput v1, Lx/xg8h;->x102:I

    sput v1, Lx/xg8h;->x9io:I

    sput v1, Lx/xg8h;->xa7i:I

    sput v0, Lx/xg8h;->xmrf:I

    sput v0, Lx/xg8h;->xira:I

    const/4 v0, 0x1

    sput-byte v0, Lx/xg8h;->xvkd:B

    const/16 v1, 0x13

    new-array v1, v1, [J

    fill-array-data v1, :array_60

    sput-object v1, Lx/xg8h;->x3u4:[J

    const/4 v1, 0x0

    invoke-static {v1}, Lx/xg8h;->x3u4(I)[Ljava/lang/String;

    move-result-object v2

    invoke-static {v0}, Lx/xg8h;->x3u4(I)[Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x2

    invoke-static {v4}, Lx/xg8h;->x3u4(I)[Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x3

    new-array v6, v6, [[Ljava/lang/String;

    aput-object v2, v6, v1

    aput-object v3, v6, v0

    aput-object v5, v6, v4

    sput-object v6, Lx/xg8h;->x3u4:[[Ljava/lang/String;

    return-void

    :array_60
    .array-data 8
        0xbb8
        0x3a98
        0x9c40
        0x15f90
        0x29810
        0x53020
        0xaae60
        0x16e360
        0xe4e1c0
        0x8f0d180
        0x59682f00
        0x12a05f200L
        0x2540be400L
        0x9502f9000L
        0xba4d40a80L
        0xdf8dfee80L
        0x104cebd280L
        0x12a0f7b680L
        0x174876e800L
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static x004(I)I
    .registers 4

    sget v0, Lx/xg8h;->xvkd:I

    const v1, 0x41c64e6d

    mul-int v0, v0, v1

    add-int/lit16 v0, v0, 0x3039

    sput v0, Lx/xg8h;->xvkd:I

    sget v0, Lx/xg8h;->xvkd:I

    const/4 v1, 0x1

    ushr-int/2addr v0, v1

    const v2, 0x7fffffff

    and-int/2addr v0, v2

    if-gt p0, v1, :cond_17

    const/4 p0, 0x0

    goto :goto_19

    :cond_17
    rem-int p0, v0, p0

    :goto_19
    return p0
.end method

.method static x004(Lx/x7cd;)I
    .registers 1

    invoke-static {p0}, Lx/xg8h;->xa7i(Lx/x7cd;)I

    move-result p0

    return p0
.end method

.method private static x004(Lx/x7cd;I)I
    .registers 22

    move-object/from16 v0, p0

    move/from16 v1, p1

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-nez v1, :cond_d

    iget v5, v0, Lx/x7cd;->xymy:I

    :goto_b
    int-to-long v5, v5

    goto :goto_24

    :cond_d
    if-ne v1, v4, :cond_12

    iget v5, v0, Lx/x7cd;->xayl:I

    goto :goto_b

    :cond_12
    if-ne v1, v3, :cond_17

    iget v5, v0, Lx/x7cd;->xj6h:I

    goto :goto_b

    :cond_17
    if-ne v1, v2, :cond_21

    iget v5, v0, Lx/x7cd;->xvyz:I

    int-to-long v5, v5

    const-wide/16 v7, 0x4

    mul-long v5, v5, v7

    goto :goto_24

    :cond_21
    iget v5, v0, Lx/x7cd;->x322:I

    goto :goto_b

    :goto_24
    iget-object v7, v0, Lx/x7cd;->x3u4:[Lx/xe73;

    array-length v7, v7

    mul-int/lit8 v7, v7, 0x10

    new-array v7, v7, [I

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    :goto_2e
    iget-object v12, v0, Lx/x7cd;->x3u4:[Lx/xe73;

    array-length v12, v12

    if-lt v9, v12, :cond_94

    const/4 v8, 0x0

    :goto_34
    const-wide/16 v12, 0x64

    if-lt v8, v10, :cond_8a

    if-ne v1, v3, :cond_49

    invoke-static {v0}, Lx/x6gh;->xvkd(Lx/x7cd;)I

    move-result v2

    if-gez v2, :cond_42

    sub-int/2addr v11, v2

    goto :goto_49

    :cond_42
    if-lez v2, :cond_49

    int-to-long v7, v2

    mul-long v7, v7, v5

    div-long/2addr v7, v12

    add-long/2addr v5, v7

    :cond_49
    :goto_49
    if-nez v1, :cond_5b

    iget-object v2, v0, Lx/x7cd;->x3u4:[Lx/xe73;

    const/16 v7, 0x87

    invoke-static {v2, v7}, Lx/x6gh;->xvkd([Lx/xe73;I)Z

    move-result v2

    if-eqz v2, :cond_5b

    const-wide/16 v7, 0x50

    mul-long v7, v7, v5

    div-long/2addr v7, v12

    add-long/2addr v5, v7

    :cond_5b
    if-nez v1, :cond_6d

    iget-object v0, v0, Lx/x7cd;->x3u4:[Lx/xe73;

    const/16 v2, 0xf1

    invoke-static {v0, v2}, Lx/x6gh;->x3u4([Lx/xe73;I)I

    move-result v0

    if-lt v0, v3, :cond_6d

    const-wide/16 v7, 0x14

    mul-long v7, v7, v5

    div-long/2addr v7, v12

    add-long/2addr v5, v7

    :cond_6d
    if-ne v1, v3, :cond_76

    if-eqz v11, :cond_76

    int-to-long v0, v11

    mul-long v0, v0, v5

    div-long/2addr v0, v12

    sub-long/2addr v5, v0

    :cond_76
    const-wide/16 v0, 0x1

    cmp-long v2, v5, v0

    if-gez v2, :cond_7d

    return v4

    :cond_7d
    const-wide/32 v0, 0x7fffffff

    cmp-long v2, v5, v0

    if-lez v2, :cond_88

    const v0, 0x7fffffff

    return v0

    :cond_88
    long-to-int v0, v5

    return v0

    :cond_8a
    aget v2, v7, v8

    int-to-long v14, v2

    mul-long v14, v14, v5

    div-long/2addr v14, v12

    add-long/2addr v5, v14

    add-int/lit8 v8, v8, 0x1

    goto :goto_34

    :cond_94
    iget-object v12, v0, Lx/x7cd;->x3u4:[Lx/xe73;

    aget-object v12, v12, v9

    if-eqz v12, :cond_a9

    invoke-virtual {v12}, Lx/xe73;->x3u4()Z

    move-result v13

    if-eqz v13, :cond_a1

    goto :goto_a9

    :cond_a1
    invoke-virtual {v12}, Lx/xe73;->xvkd()V

    const/4 v13, 0x0

    :goto_a5
    iget v14, v12, Lx/xe73;->x4qd:I

    if-lt v13, v14, :cond_ad

    :cond_a9
    :goto_a9
    const/4 v2, 0x1

    const/4 v4, 0x3

    goto/16 :goto_13e

    :cond_ad
    iget-object v14, v12, Lx/xe73;->x3u4:[I

    aget v14, v14, v13

    iget-object v15, v12, Lx/xe73;->xvkd:[I

    aget v15, v15, v13

    const/16 v8, 0x30

    if-nez v1, :cond_c6

    const/4 v2, 0x6

    if-eq v14, v2, :cond_be

    if-ne v14, v8, :cond_c6

    :cond_be
    move-wide/from16 v16, v5

    :cond_c0
    :goto_c0
    int-to-long v4, v15

    :goto_c1
    add-long v4, v16, v4

    move-wide v5, v4

    const/4 v4, 0x3

    goto :goto_109

    :cond_c6
    move-wide/from16 v16, v5

    if-nez v1, :cond_db

    if-eq v14, v3, :cond_d5

    const/16 v6, 0x16

    if-ne v14, v6, :cond_d1

    goto :goto_d5

    :cond_d1
    const/4 v2, 0x1

    const-wide/16 v18, 0x3e8

    goto :goto_de

    :cond_d5
    :goto_d5
    const-wide/16 v18, 0x3e8

    :cond_d7
    :goto_d7
    int-to-long v4, v15

    mul-long v4, v4, v18

    goto :goto_c1

    :cond_db
    const-wide/16 v18, 0x3e8

    const/4 v2, 0x1

    :goto_de
    if-ne v1, v2, :cond_e6

    const/4 v4, 0x7

    if-eq v14, v4, :cond_c0

    if-ne v14, v8, :cond_e6

    goto :goto_c0

    :cond_e6
    if-ne v1, v2, :cond_ef

    if-eq v14, v3, :cond_d7

    const/16 v4, 0x17

    if-ne v14, v4, :cond_ef

    goto :goto_d7

    :cond_ef
    if-ne v1, v3, :cond_f4

    if-nez v14, :cond_f4

    goto :goto_c0

    :cond_f4
    const/4 v4, 0x3

    if-ne v1, v4, :cond_ff

    const/16 v5, 0x2f

    if-ne v14, v5, :cond_ff

    :goto_fb
    int-to-long v5, v15

    add-long v5, v16, v5

    goto :goto_109

    :cond_ff
    const/4 v5, 0x4

    if-ne v1, v5, :cond_107

    const/16 v5, 0xe

    if-ne v14, v5, :cond_107

    goto :goto_fb

    :cond_107
    move-wide/from16 v5, v16

    :goto_109
    if-nez v1, :cond_112

    const/16 v8, 0x4d

    if-eq v14, v8, :cond_110

    goto :goto_112

    :cond_110
    const/4 v2, 0x1

    goto :goto_12b

    :cond_112
    :goto_112
    const/4 v2, 0x1

    if-ne v1, v2, :cond_119

    const/16 v8, 0x67

    if-eq v14, v8, :cond_12b

    :cond_119
    if-ne v1, v3, :cond_130

    const/16 v8, 0x31

    if-eq v14, v8, :cond_12b

    const/16 v8, 0x32

    if-eq v14, v8, :cond_12b

    const/16 v8, 0x75

    if-eq v14, v8, :cond_12b

    const/16 v8, 0x93

    if-ne v14, v8, :cond_130

    :cond_12b
    :goto_12b
    add-int/lit8 v8, v10, 0x1

    aput v15, v7, v10

    move v10, v8

    :cond_130
    if-ne v1, v3, :cond_138

    const/16 v8, 0x9c

    if-ne v14, v8, :cond_138

    add-int/lit8 v11, v11, 0x32

    :cond_138
    add-int/lit8 v13, v13, 0x1

    const/4 v2, 0x3

    const/4 v4, 0x1

    goto/16 :goto_a5

    :goto_13e
    add-int/lit8 v9, v9, 0x1

    const/4 v2, 0x3

    const/4 v4, 0x1

    goto/16 :goto_2e
.end method

.method private static x004()V
    .registers 2

    const/4 v0, -0x1

    sput v0, Lx/xg8h;->xira:I

    const/4 v0, 0x0

    sput-object v0, Lx/xg8h;->x3u4:Lx/xki7;

    const-wide/16 v0, 0x0

    sput-wide v0, Lx/xg8h;->xira:J

    sput-wide v0, Lx/xg8h;->x7ug:J

    sput-wide v0, Lx/xg8h;->x5y7:J

    const/4 v0, 0x0

    sput v0, Lx/xg8h;->x5y7:I

    sput v0, Lx/xg8h;->x7ug:I

    sput v0, Lx/xg8h;->xhyo:I

    sput v0, Lx/xg8h;->x43l:I

    const/4 v0, 0x1

    sput-byte v0, Lx/xg8h;->xvkd:B

    return-void
.end method

.method static x004(Lx/x7cd;)V
    .registers 2

    if-eqz p0, :cond_9

    iget-boolean v0, p0, Lx/x7cd;->x5p9:Z

    if-eqz v0, :cond_9

    invoke-static {p0}, Lx/xg8h;->xvkd(Lx/x7cd;)Lx/xyhq;

    :cond_9
    return-void
.end method

.method private static x004(Lx/x7cd;Lx/xyhq;)V
    .registers 12

    sget-wide v0, Lx/xg8h;->xt2k:J

    invoke-static {}, Lx/x92o;->x3u4()J

    move-result-wide v2

    const/4 v4, 0x0

    const/4 v5, 0x1

    cmp-long v6, v0, v2

    if-lez v6, :cond_2f

    sget v0, Lx/xg8h;->xt2k:I

    if-lez v0, :cond_2f

    const/4 p0, 0x7

    new-array v0, p0, [I

    fill-array-data v0, :array_142

    sget v1, Lx/xg8h;->xt2k:I

    sub-int/2addr v1, v5

    if-gez v1, :cond_1c

    goto :goto_1d

    :cond_1c
    move v4, v1

    :goto_1d
    if-lt v4, p0, :cond_20

    const/4 v4, 0x6

    :cond_20
    aget p0, v0, v4

    iput p0, p1, Lx/xyhq;->xkmf:I

    const/16 p0, 0xc1

    iput p0, p1, Lx/xyhq;->x7p7:I

    const/16 p0, 0xc2

    iput p0, p1, Lx/xyhq;->xy1y:I

    iput-byte v5, p1, Lx/xyhq;->xaqf:B

    return-void

    :cond_2f
    iput-byte v4, p1, Lx/xyhq;->xaqf:B

    iget-byte v0, p0, Lx/x7cd;->xjjj:B

    const/4 v1, 0x2

    if-ne v0, v1, :cond_43

    const/16 p0, 0x3b2

    iput p0, p1, Lx/xyhq;->xkmf:I

    const/16 p0, 0x3b3

    iput p0, p1, Lx/xyhq;->x7p7:I

    const/16 p0, 0x3b4

    iput p0, p1, Lx/xyhq;->xy1y:I

    return-void

    :cond_43
    iget-byte v0, p0, Lx/x7cd;->xjjj:B

    const/4 v2, 0x3

    if-ne v0, v2, :cond_55

    const/16 p0, 0x58e

    iput p0, p1, Lx/xyhq;->xkmf:I

    const/16 p0, 0x58f

    iput p0, p1, Lx/xyhq;->x7p7:I

    const/16 p0, 0x590

    iput p0, p1, Lx/xyhq;->xy1y:I

    return-void

    :cond_55
    iget-byte v0, p0, Lx/x7cd;->xjjj:B

    const/4 v2, 0x4

    if-ne v0, v2, :cond_67

    const/16 p0, 0x36c

    iput p0, p1, Lx/xyhq;->xkmf:I

    const/16 p0, 0x36d

    iput p0, p1, Lx/xyhq;->x7p7:I

    const/16 p0, 0x36e

    iput p0, p1, Lx/xyhq;->xy1y:I

    return-void

    :cond_67
    iget-byte v0, p0, Lx/x7cd;->xjjj:B

    const/16 v2, 0x129

    if-ne v0, v5, :cond_7c

    sget-boolean v0, Lx/xg8h;->xz82:Z

    if-nez v0, :cond_7c

    iput v2, p1, Lx/xyhq;->xkmf:I

    const/16 p0, 0x12a

    iput p0, p1, Lx/xyhq;->x7p7:I

    const/16 p0, 0x12b

    iput p0, p1, Lx/xyhq;->xy1y:I

    return-void

    :cond_7c
    iget-wide v6, p0, Lx/x7cd;->xwro:J

    const-wide/32 v8, 0x16e360

    cmp-long v0, v6, v8

    if-ltz v0, :cond_87

    const/4 v0, 0x1

    goto :goto_88

    :cond_87
    const/4 v0, 0x0

    :goto_88
    if-eqz v0, :cond_92

    sget-boolean v3, Lx/xg8h;->x004:Z

    if-nez v3, :cond_92

    sput-boolean v5, Lx/xg8h;->x004:Z

    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    :cond_92
    iget-byte v3, p0, Lx/x7cd;->xjjj:B

    if-ne v3, v5, :cond_97

    goto :goto_a4

    :cond_97
    iget-byte v2, p0, Lx/x7cd;->xmrf:B

    if-eqz v0, :cond_a0

    invoke-static {v2}, Lx/xg8h;->x3u4(B)S

    move-result v2

    goto :goto_a4

    :cond_a0
    invoke-static {v2, v4}, Lx/xg8h;->x3u4(BI)S

    move-result v2

    :goto_a4
    iput v2, p1, Lx/xyhq;->xkmf:I

    iget-byte v2, p0, Lx/x7cd;->xmrf:B

    if-eqz v0, :cond_b3

    if-ne v2, v5, :cond_af

    const/16 v2, 0x3b

    goto :goto_b1

    :cond_af
    const/16 v2, 0x39

    :goto_b1
    int-to-short v2, v2

    goto :goto_b7

    :cond_b3
    invoke-static {v2, v5}, Lx/xg8h;->x3u4(BI)S

    move-result v2

    :goto_b7
    iput v2, p1, Lx/xyhq;->x7p7:I

    if-eqz v0, :cond_c6

    iget-byte v0, p0, Lx/x7cd;->xmrf:B

    if-ne v0, v5, :cond_c2

    const/16 v0, 0x3c

    goto :goto_c4

    :cond_c2
    const/16 v0, 0x3a

    :goto_c4
    int-to-short v0, v0

    goto :goto_cc

    :cond_c6
    iget-byte v0, p0, Lx/x7cd;->xmrf:B

    invoke-static {v0, v1}, Lx/xg8h;->x3u4(BI)S

    move-result v0

    :goto_cc
    iput v0, p1, Lx/xyhq;->xy1y:I

    iget-object v0, p0, Lx/x7cd;->x3u4:[Lx/xe73;

    aget-object v0, v0, v4

    if-eqz v0, :cond_ef

    iget-object v0, p0, Lx/x7cd;->x3u4:[Lx/xe73;

    aget-object v0, v0, v4

    invoke-virtual {v0}, Lx/xe73;->x3u4()Z

    move-result v0

    if-nez v0, :cond_ef

    iget-object v0, p0, Lx/x7cd;->x3u4:[Lx/xe73;

    aget-object v0, v0, v4

    iget v0, v0, Lx/xe73;->x3u4:I

    int-to-short v0, v0

    invoke-static {v0}, Lx/xs7o;->x3u4(S)Lx/xkok;

    move-result-object v0

    if-eqz v0, :cond_ef

    iget-short v0, v0, Lx/xkok;->xyhq:S

    iput v0, p1, Lx/xyhq;->x7p7:I

    :cond_ef
    iget-object v0, p0, Lx/x7cd;->x3u4:[Lx/xe73;

    aget-object v0, v0, v5

    if-eqz v0, :cond_110

    iget-object v0, p0, Lx/x7cd;->x3u4:[Lx/xe73;

    aget-object v0, v0, v5

    invoke-virtual {v0}, Lx/xe73;->x3u4()Z

    move-result v0

    if-nez v0, :cond_110

    iget-object v0, p0, Lx/x7cd;->x3u4:[Lx/xe73;

    aget-object v0, v0, v5

    iget v0, v0, Lx/xe73;->x3u4:I

    int-to-short v0, v0

    invoke-static {v0}, Lx/xs7o;->x3u4(S)Lx/xkok;

    move-result-object v0

    if-eqz v0, :cond_110

    iget-short v0, v0, Lx/xkok;->xyhq:S

    iput v0, p1, Lx/xyhq;->xy1y:I

    :cond_110
    iget-object v0, p0, Lx/x7cd;->x3u4:[Lx/xe73;

    const/4 v1, 0x5

    aget-object v0, v0, v1

    if-eqz v0, :cond_140

    iget-object v0, p0, Lx/x7cd;->x3u4:[Lx/xe73;

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lx/xe73;->x3u4()Z

    move-result v0

    if-nez v0, :cond_140

    iget-object p0, p0, Lx/x7cd;->x3u4:[Lx/xe73;

    aget-object p0, p0, v1

    iget p0, p0, Lx/xe73;->x3u4:I

    invoke-static {p0}, Lx/xlit;->x3u4(I)S

    move-result v0

    invoke-static {p0}, Lx/xlit;->xvkd(I)S

    move-result v1

    invoke-static {p0}, Lx/xlit;->xyhq(I)S

    move-result p0

    const/4 v2, -0x1

    if-eq v0, v2, :cond_138

    iput v0, p1, Lx/xyhq;->xkmf:I

    :cond_138
    if-eq v1, v2, :cond_13c

    iput v1, p1, Lx/xyhq;->x7p7:I

    :cond_13c
    if-eq p0, v2, :cond_140

    iput p0, p1, Lx/xyhq;->xy1y:I

    :cond_140
    return-void

    nop

    :array_142
    .array-data 4
        0xc0
        0xc3
        0xc4
        0xc7
        0xc5
        0xc8
        0xc6
    .end array-data
.end method

.method private static x004(Lx/xyhq;)V
    .registers 4

    invoke-static {}, Lx/xg8h;->xz82()V

    const/4 v0, 0x0

    sput-object v0, Lx/xg8h;->xvkd:Lx/x9io;

    sput-object v0, Lx/xg8h;->x3u4:Lx/xyhq;

    sput-object v0, Lx/xg8h;->xyhq:Lx/x9io;

    sput-object v0, Lx/xg8h;->xvkd:Lx/xyhq;

    sput-object v0, Lx/xg8h;->x004:Lx/x9io;

    const-wide/16 v1, 0x0

    sput-wide v1, Lx/xg8h;->xjjj:J

    const/4 v1, 0x0

    sput v1, Lx/xg8h;->xjjj:I

    sput-boolean v1, Lx/xg8h;->xvkd:Z

    const/4 v2, -0x1

    sput v2, Lx/xg8h;->xmrf:I

    if-eqz p0, :cond_41

    invoke-static {p0}, Lx/xg8h;->xyhq(Lx/xyhq;)V

    iput-object v0, p0, Lx/xyhq;->x3u4:Lx/x9io;

    iput-object v0, p0, Lx/xyhq;->x3u4:Lx/xyhq;

    iput-object v0, p0, Lx/xyhq;->x3u4:[Lx/xyhq;

    :goto_25
    sget-object v0, Lx/x1at;->xz82:Lx/xfi1;

    invoke-virtual {v0}, Lx/xfi1;->size()I

    move-result v0

    if-lt v1, v0, :cond_31

    invoke-static {p0}, Lx/xm4j;->xyhq(Lx/xyhq;)V

    goto :goto_41

    :cond_31
    sget-object v0, Lx/x1at;->xz82:Lx/xfi1;

    invoke-virtual {v0, v1}, Lx/xfi1;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lx/x9io;

    if-eqz v0, :cond_3e

    invoke-virtual {v0, p0}, Lx/x9io;->xvkd(Lx/xyhq;)V

    :cond_3e
    add-int/lit8 v1, v1, 0x1

    goto :goto_25

    :cond_41
    :goto_41
    return-void
.end method

.method public static x004()Z
    .registers 8

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v0

    iget-object v0, v0, Lx/x15f;->x3u4:Lx/x7cd;

    const/4 v1, 0x0

    if-eqz v0, :cond_66

    iget-boolean v2, v0, Lx/x7cd;->x5p9:Z

    if-eqz v2, :cond_66

    iget-byte v2, v0, Lx/x7cd;->xjjj:B

    const/4 v3, 0x1

    if-ne v2, v3, :cond_66

    iget-wide v4, v0, Lx/x7cd;->xwro:J

    const-wide v6, 0x9502f9000L

    cmp-long v2, v4, v6

    if-gez v2, :cond_1e

    goto :goto_66

    :cond_1e
    iget-byte v2, v0, Lx/x7cd;->x004:B

    iget-byte v4, v0, Lx/x7cd;->x38g:B

    if-eqz v4, :cond_27

    invoke-static {v0, v1}, Lx/xg8h;->x3u4(Lx/x7cd;Z)V

    :cond_27
    const/4 v4, 0x3

    invoke-static {v4}, Lx/xg8h;->x004(I)I

    move-result v4

    add-int/lit8 v4, v4, 0x2

    int-to-byte v4, v4

    invoke-static {v0, v4, v1}, Lx/xg8h;->x3u4(Lx/x7cd;BB)V

    iput-byte v2, v0, Lx/x7cd;->x004:B

    iget-byte v1, v0, Lx/x7cd;->x004:B

    invoke-static {v1}, Lx/xvzj;->x3u4(I)J

    move-result-wide v1

    cmp-long v4, v1, v6

    if-gez v4, :cond_54

    iget-byte v1, v0, Lx/x7cd;->x004:B

    :goto_40
    const/16 v2, 0x9

    if-le v1, v2, :cond_45

    goto :goto_54

    :cond_45
    invoke-static {v1}, Lx/xvzj;->x3u4(I)J

    move-result-wide v4

    cmp-long v2, v4, v6

    if-ltz v2, :cond_50

    iput-byte v1, v0, Lx/x7cd;->x004:B

    goto :goto_54

    :cond_50
    add-int/lit8 v1, v1, 0x1

    int-to-byte v1, v1

    goto :goto_40

    :cond_54
    :goto_54
    iput-wide v6, v0, Lx/x7cd;->xwro:J

    invoke-static {v0}, Lx/xg8h;->xaqf(Lx/x7cd;)I

    move-result v1

    iput v1, v0, Lx/x7cd;->x7pr:I

    invoke-static {v0}, Lx/xg8h;->x102(Lx/x7cd;)I

    move-result v1

    iput v1, v0, Lx/x7cd;->xvy0:I

    invoke-static {v0}, Lx/xg8h;->xvkd(Lx/x7cd;)Lx/xyhq;

    return v3

    :cond_66
    :goto_66
    return v1
.end method

.method public static x004(I)Z
    .registers 7

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v0

    iget-object v0, v0, Lx/x15f;->x3u4:Lx/x7cd;

    const/4 v1, 0x0

    if-eqz v0, :cond_48

    iget-boolean v2, v0, Lx/x7cd;->x5p9:Z

    if-eqz v2, :cond_48

    if-ltz p0, :cond_48

    iget-object v2, v0, Lx/x7cd;->xvkd:[Lx/xe73;

    array-length v2, v2

    if-lt p0, v2, :cond_15

    goto :goto_48

    :cond_15
    iget-object v2, v0, Lx/x7cd;->xvkd:[Lx/xe73;

    aget-object p0, v2, p0

    if-eqz p0, :cond_48

    invoke-virtual {p0}, Lx/xe73;->x3u4()Z

    move-result v2

    if-eqz v2, :cond_22

    goto :goto_48

    :cond_22
    iget v2, p0, Lx/xe73;->x3u4:I

    int-to-short v2, v2

    invoke-static {v2}, Lx/xs7o;->x3u4(S)Lx/xkok;

    move-result-object v2

    if-nez v2, :cond_2c

    return v1

    :cond_2c
    iget-byte v3, v2, Lx/xkok;->x3u4:B

    const/4 v4, 0x6

    const/4 v5, 0x1

    if-ne v3, v4, :cond_33

    return v5

    :cond_33
    iget-byte v3, v2, Lx/xkok;->x3u4:B

    invoke-static {v0, v3}, Lx/xg8h;->xz82(Lx/x7cd;I)I

    move-result v3

    if-ltz v3, :cond_41

    invoke-static {v0, p0, v2}, Lx/xg8h;->x3u4(Lx/x7cd;Lx/xe73;Lx/xkok;)Z

    move-result p0

    and-int/2addr p0, v5

    return p0

    :cond_41
    iget p0, p0, Lx/xe73;->x3u4:I

    sparse-switch p0, :sswitch_data_4a

    return v1

    :sswitch_47
    return v5

    :cond_48
    :goto_48
    return v1

    nop

    :sswitch_data_4a
    .sparse-switch
        0x17d -> :sswitch_47
        0x17e -> :sswitch_47
        0x17f -> :sswitch_47
        0x180 -> :sswitch_47
        0x190 -> :sswitch_47
        0x191 -> :sswitch_47
        0x192 -> :sswitch_47
        0x193 -> :sswitch_47
        0x194 -> :sswitch_47
        0x2f7 -> :sswitch_47
        0x47e -> :sswitch_47
        0x47f -> :sswitch_47
        0x480 -> :sswitch_47
        0x481 -> :sswitch_47
        0x65c -> :sswitch_47
        0x6de -> :sswitch_47
        0x6df -> :sswitch_47
        0x6e0 -> :sswitch_47
    .end sparse-switch
.end method

.method private static x004(Lx/x7cd;)Z
    .registers 2

    iget-byte v0, p0, Lx/x7cd;->x38g:B

    if-nez v0, :cond_18

    iget v0, p0, Lx/x7cd;->xvkd:I

    invoke-static {v0}, Lx/xpp4;->x3u4(I)Z

    move-result v0

    if-eqz v0, :cond_18

    iget-object p0, p0, Lx/x7cd;->x3u4:[Lx/xe73;

    const/16 v0, 0x6a

    invoke-static {p0, v0}, Lx/x6gh;->x3u4([Lx/xe73;I)Z

    move-result p0

    if-nez p0, :cond_18

    const/4 p0, 0x1

    return p0

    :cond_18
    const/4 p0, 0x0

    return p0
.end method

.method private static x004(Lx/x7cd;I)Z
    .registers 3

    if-ltz p1, :cond_19

    iget-object v0, p0, Lx/x7cd;->x3u4:[Lx/xe73;

    array-length v0, v0

    if-ge p1, v0, :cond_19

    iget-object v0, p0, Lx/x7cd;->x3u4:[Lx/xe73;

    aget-object v0, v0, p1

    if-eqz v0, :cond_19

    iget-object p0, p0, Lx/x7cd;->x3u4:[Lx/xe73;

    aget-object p0, p0, p1

    invoke-virtual {p0}, Lx/xe73;->x3u4()Z

    move-result p0

    if-nez p0, :cond_19

    const/4 p0, 0x1

    return p0

    :cond_19
    const/4 p0, 0x0

    return p0
.end method

.method private static x004(Lx/xyhq;)Z
    .registers 4

    const/4 v0, 0x1

    if-eqz p0, :cond_25

    iget v1, p0, Lx/xyhq;->xvkd:I

    iget v2, p0, Lx/xyhq;->xyhq:I

    invoke-static {v1, v2}, Lx/xg8h;->xyhq(II)Z

    move-result v1

    if-nez v1, :cond_e

    goto :goto_25

    :cond_e
    iget v1, p0, Lx/xyhq;->xvkd:I

    iget v2, p0, Lx/xyhq;->xyhq:I

    invoke-static {p0, v1, v2}, Lx/xg8h;->xvkd(Lx/xyhq;II)Z

    move-result v1

    if-eqz v1, :cond_23

    iget v1, p0, Lx/xyhq;->xvkd:I

    iget v2, p0, Lx/xyhq;->xyhq:I

    invoke-static {p0, v1, v2}, Lx/xg8h;->x3u4(Lx/xyhq;II)Z

    move-result p0

    if-eqz p0, :cond_23

    return v0

    :cond_23
    const/4 p0, 0x0

    return p0

    :cond_25
    :goto_25
    return v0
.end method

.method public static x004([B)Z
    .registers 1

    const/4 p0, 0x1

    return p0
.end method

.method private static x102(Lx/x7cd;)I
    .registers 2

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lx/xg8h;->x004(Lx/x7cd;I)I

    move-result p0

    return p0
.end method

.method private static x102(Lx/x7cd;)V
    .registers 10

    const-string v0, ""

    :try_start_2
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    new-instance v2, Ljava/io/DataOutputStream;

    invoke-direct {v2, v1}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    invoke-static {p0}, Lx/xg8h;->x3u4(Lx/x7cd;)[Lx/xe73;

    move-result-object v3

    const/4 v4, 0x2

    invoke-virtual {v2, v4}, Ljava/io/DataOutputStream;->writeByte(I)V

    invoke-static {p0}, Lx/xg8h;->x3u4(Lx/x7cd;)S

    move-result v4

    invoke-virtual {v2, v4}, Ljava/io/DataOutputStream;->writeShort(I)V

    array-length v4, v3

    invoke-virtual {v2, v4}, Ljava/io/DataOutputStream;->writeByte(I)V

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_21
    array-length v6, v3

    const/4 v7, -0x1

    if-lt v5, v6, :cond_c8

    iget v0, p0, Lx/x7cd;->x7pr:I

    int-to-long v5, v0

    invoke-virtual {v2, v5, v6}, Ljava/io/DataOutputStream;->writeLong(J)V

    invoke-static {p0}, Lx/xg8h;->xaqf(Lx/x7cd;)I

    move-result v0

    int-to-long v5, v0

    invoke-virtual {v2, v5, v6}, Ljava/io/DataOutputStream;->writeLong(J)V

    iget v0, p0, Lx/x7cd;->xvy0:I

    int-to-long v5, v0

    invoke-virtual {v2, v5, v6}, Ljava/io/DataOutputStream;->writeLong(J)V

    invoke-static {p0}, Lx/xg8h;->x102(Lx/x7cd;)I

    move-result v0

    int-to-long v5, v0

    invoke-virtual {v2, v5, v6}, Ljava/io/DataOutputStream;->writeLong(J)V

    invoke-static {p0}, Lx/xg8h;->x9io(Lx/x7cd;)I

    move-result v0

    int-to-long v5, v0

    invoke-virtual {v2, v5, v6}, Ljava/io/DataOutputStream;->writeLong(J)V

    invoke-static {p0}, Lx/xg8h;->xvkd(Lx/x7cd;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    invoke-static {p0}, Lx/xg8h;->x3u4(Lx/x7cd;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    iget-wide v5, p0, Lx/x7cd;->xwro:J

    invoke-virtual {v2, v5, v6}, Ljava/io/DataOutputStream;->writeLong(J)V

    iget-wide v5, p0, Lx/x7cd;->x9jw:J

    invoke-virtual {v2, v5, v6}, Ljava/io/DataOutputStream;->writeLong(J)V

    iget v0, p0, Lx/x7cd;->x7pr:I

    if-gtz v0, :cond_67

    const/4 v0, 0x3

    goto :goto_69

    :cond_67
    iget-byte v0, p0, Lx/x7cd;->xt2k:B

    :goto_69
    invoke-virtual {v2, v0}, Ljava/io/DataOutputStream;->writeByte(I)V

    iget v0, p0, Lx/x7cd;->x4c3:I

    invoke-virtual {v2, v0}, Ljava/io/DataOutputStream;->writeShort(I)V

    iget v0, p0, Lx/x7cd;->xj8y:I

    invoke-virtual {v2, v0}, Ljava/io/DataOutputStream;->writeShort(I)V

    invoke-static {p0}, Lx/xg8h;->x5p9(Lx/x7cd;)I

    move-result v0

    invoke-virtual {v2, v0}, Ljava/io/DataOutputStream;->writeByte(I)V

    invoke-static {p0}, Lx/xg8h;->xa7i(Lx/x7cd;)I

    move-result v0

    int-to-long v5, v0

    invoke-virtual {v2, v5, v6}, Ljava/io/DataOutputStream;->writeLong(J)V

    const/4 v0, 0x5

    invoke-virtual {v2, v0}, Ljava/io/DataOutputStream;->writeByte(I)V

    const/4 v3, 0x0

    :goto_8a
    if-lt v3, v0, :cond_ad

    iget-byte v0, p0, Lx/x7cd;->xmrf:B

    invoke-virtual {v2, v0}, Ljava/io/DataOutputStream;->writeByte(I)V

    invoke-virtual {v2, v4}, Ljava/io/DataOutputStream;->writeShort(I)V

    invoke-virtual {v2}, Ljava/io/DataOutputStream;->flush()V

    invoke-static {}, Lx/x9xs;->x3u4()Lx/x9xs;

    move-result-object v0

    new-instance v2, Lx/xcor;

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    const/16 v3, -0x6b

    invoke-direct {v2, v3, v1}, Lx/xcor;-><init>(B[B)V

    invoke-virtual {v0, v2}, Lx/x9xs;->x3u4(Lx/xcor;)V

    invoke-static {p0}, Lx/xg8h;->xvkd(Lx/x7cd;)Lx/xyhq;

    goto :goto_10c

    :cond_ad
    iget-object v5, p0, Lx/x7cd;->xt2k:[I

    aget v5, v5, v3

    if-ltz v5, :cond_bb

    iget-object v5, p0, Lx/x7cd;->xt2k:[I

    aget v5, v5, v3

    invoke-virtual {v2, v5}, Ljava/io/DataOutputStream;->writeShort(I)V

    goto :goto_c5

    :cond_bb
    invoke-virtual {v2, v7}, Ljava/io/DataOutputStream;->writeShort(I)V

    invoke-static {p0, v3}, Lx/xg8h;->x3u4(Lx/x7cd;I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    :goto_c5
    add-int/lit8 v3, v3, 0x1

    goto :goto_8a

    :cond_c8
    aget-object v6, v3, v5

    if-eqz v6, :cond_102

    invoke-virtual {v6}, Lx/xe73;->x3u4()Z

    move-result v8

    if-eqz v8, :cond_d3

    goto :goto_102

    :cond_d3
    invoke-virtual {v6}, Lx/xe73;->xvkd()V

    iget v7, v6, Lx/xe73;->x3u4:I

    invoke-virtual {v2, v7}, Ljava/io/DataOutputStream;->writeShort(I)V

    iget v7, v6, Lx/xe73;->xvkd:I

    invoke-virtual {v2, v7}, Ljava/io/DataOutputStream;->writeInt(I)V

    invoke-virtual {v2, v0}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    iget v7, v6, Lx/xe73;->x4qd:I

    invoke-virtual {v2, v7}, Ljava/io/DataOutputStream;->writeByte(I)V

    const/4 v7, 0x0

    :goto_ec
    iget v8, v6, Lx/xe73;->x4qd:I

    if-lt v7, v8, :cond_f1

    goto :goto_105

    :cond_f1
    iget-object v8, v6, Lx/xe73;->x3u4:[I

    aget v8, v8, v7

    invoke-virtual {v2, v8}, Ljava/io/DataOutputStream;->writeByte(I)V

    iget-object v8, v6, Lx/xe73;->xvkd:[I

    aget v8, v8, v7

    invoke-virtual {v2, v8}, Ljava/io/DataOutputStream;->writeShort(I)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_ec

    :cond_102
    :goto_102
    invoke-virtual {v2, v7}, Ljava/io/DataOutputStream;->writeShort(I)V
    :try_end_105
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_105} :catch_109

    :goto_105
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_21

    :catch_109
    move-exception p0

    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    :goto_10c
    return-void
.end method

.method static x1oh(Lx/x7cd;)I
    .registers 7

    const/4 v0, 0x2

    invoke-static {p0, v0}, Lx/xg8h;->x004(Lx/x7cd;I)I

    move-result v0

    invoke-static {p0}, Lx/xg8h;->x4qd(Lx/x7cd;)Z

    move-result v1

    const-wide/16 v2, 0x64

    if-eqz v1, :cond_17

    int-to-long v0, v0

    const-wide/16 v4, 0x78

    mul-long v0, v0, v4

    div-long/2addr v0, v2

    invoke-static {v0, v1}, Lx/xg8h;->x3u4(J)I

    move-result v0

    :cond_17
    invoke-static {p0}, Lx/x6gh;->xa7i(Lx/x7cd;)Z

    move-result p0

    if-eqz p0, :cond_27

    int-to-long v0, v0

    const-wide/16 v4, 0x6e

    mul-long v0, v0, v4

    div-long/2addr v0, v2

    invoke-static {v0, v1}, Lx/xg8h;->x3u4(J)I

    move-result v0

    :cond_27
    return v0
.end method

.method private static x1oh()V
    .registers 2

    const/4 v0, 0x0

    sput-object v0, Lx/xg8h;->x3u4:Lx/x9io;

    const/high16 v0, -0x80000000

    sput v0, Lx/xg8h;->x652:I

    sput v0, Lx/xg8h;->xv4z:I

    const v0, 0x7fffffff

    sput v0, Lx/xg8h;->xaqf:I

    const-wide/16 v0, 0x0

    sput-wide v0, Lx/xg8h;->x9io:J

    const/4 v0, 0x0

    sput-byte v0, Lx/xg8h;->x3u4:B

    return-void
.end method

.method private static x1oh(Lx/x7cd;)V
    .registers 8

    if-eqz p0, :cond_66

    iget-boolean v0, p0, Lx/x7cd;->x5p9:Z

    if-nez v0, :cond_7

    goto :goto_66

    :cond_7
    iget-byte v0, p0, Lx/x7cd;->x3u4:B

    const/4 v1, 0x1

    if-ne v0, v1, :cond_66

    iget-byte v0, p0, Lx/x7cd;->x38g:B

    if-eqz v0, :cond_11

    goto :goto_66

    :cond_11
    invoke-static {}, Lx/xyhq;->xyhq()Lx/xyhq;

    move-result-object v0

    invoke-static {v0}, Lx/xg8h;->x004(Lx/xyhq;)V

    invoke-static {}, Lx/xg8h;->x9xs()V

    invoke-static {}, Lx/xg8h;->x652()V

    const-wide/16 v2, 0x0

    sput-wide v2, Lx/xg8h;->x38g:J

    sput-wide v2, Lx/xg8h;->xt2k:J

    sput-wide v2, Lx/xg8h;->xmrf:J

    const/4 v0, 0x0

    sput v0, Lx/xg8h;->x38g:I

    sput v0, Lx/xg8h;->xt2k:I

    invoke-static {p0}, Lx/xg8h;->x3u4(Lx/x7cd;)J

    move-result-wide v4

    cmp-long v6, v4, v2

    if-gez v6, :cond_34

    return-void

    :cond_34
    sput-boolean v0, Lx/xg8h;->xyhq:Z

    sput-boolean v0, Lx/xg8h;->x004:Z

    sput-boolean v0, Lx/xg8h;->xz82:Z

    sput-boolean v0, Lx/xg8h;->x4qd:Z

    sput-wide v2, Lx/xg8h;->x5p9:J

    sput-wide v2, Lx/xg8h;->x1oh:J

    sput-wide v2, Lx/xg8h;->x9xs:J

    invoke-static {}, Lx/xyhq;->x3u4()Lx/xyhq;

    move-result-object v2

    if-eqz v2, :cond_4a

    iput-boolean v0, v2, Lx/xyhq;->x4f0:Z

    :cond_4a
    const/4 v3, 0x4

    invoke-static {v3}, Lx/xg8h;->x3u4(B)V

    invoke-static {p0, v1}, Lx/x6gh;->x3u4(Lx/x7cd;Z)V

    if-eqz v2, :cond_55

    iput-boolean v0, v2, Lx/xyhq;->x4f0:Z

    :cond_55
    invoke-static {p0}, Lx/xg8h;->xv4z(Lx/x7cd;)V

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object p0

    invoke-virtual {p0}, Lx/x15f;->xyhq()V

    const-string p0, "H\u1ee3p th\u1ec3 v\u0129nh vi\u1ec5n th\u00e0nh c\u00f4ng"

    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    :cond_66
    :goto_66
    return-void
.end method

.method public static x1oh()Z
    .registers 5

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v0

    iget-object v0, v0, Lx/x15f;->x3u4:Lx/x7cd;

    const/4 v1, 0x0

    if-eqz v0, :cond_48

    iget-boolean v2, v0, Lx/x7cd;->x5p9:Z

    if-nez v2, :cond_e

    goto :goto_48

    :cond_e
    iget-object v2, v0, Lx/x7cd;->xt2k:[I

    const/4 v3, 0x1

    aget v2, v2, v3

    if-gez v2, :cond_1b

    const-string v0, "\u00cdt nh\u1ea5t \u0111\u1ec7 t\u1eed ng\u01b0\u01a1i ph\u1ea3i c\u00f3 chi\u00eau 2 ch\u1ee9!"

    :goto_17
    invoke-static {v0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return v1

    :cond_1b
    iget-object v1, v0, Lx/x7cd;->xt2k:[I

    aget v2, v1, v3

    :cond_1f
    invoke-static {v3}, Lx/xg8h;->xyhq(I)I

    move-result v1

    if-eq v1, v2, :cond_1f

    iget-object v2, v0, Lx/x7cd;->xt2k:[I

    aput v1, v2, v3

    iget-object v1, v0, Lx/x7cd;->x38g:[I

    aput v3, v1, v3

    iget-object v1, v0, Lx/x7cd;->xt2k:[I

    const/4 v2, 0x2

    aget v1, v1, v2

    if-ltz v1, :cond_40

    iget-object v1, v0, Lx/x7cd;->xt2k:[I

    invoke-static {v2}, Lx/xg8h;->xyhq(I)I

    move-result v4

    aput v4, v1, v2

    iget-object v1, v0, Lx/x7cd;->x38g:[I

    aput v3, v1, v2

    :cond_40
    invoke-static {}, Lx/xyhq;->xyhq()Lx/xyhq;

    move-result-object v1

    invoke-static {v0, v1}, Lx/xg8h;->xvkd(Lx/x7cd;Lx/xyhq;)V

    return v3

    :cond_48
    :goto_48
    const-string v0, "Ng\u01b0\u01a1i l\u00e0m g\u00ec c\u00f3 \u0111\u1ec7 t\u1eed?"

    goto :goto_17
.end method

.method private static x1oh(I)Z
    .registers 2

    const/16 v0, 0x414

    if-eq p0, v0, :cond_1a

    const/16 v0, 0x4bb

    if-eq p0, v0, :cond_1a

    const/16 v0, 0x4bc

    if-eq p0, v0, :cond_1a

    const/16 v0, 0x4fe

    if-eq p0, v0, :cond_1a

    const/16 v0, 0x4ff

    if-eq p0, v0, :cond_1a

    const/16 v0, 0x500

    if-eq p0, v0, :cond_1a

    const/4 p0, 0x0

    return p0

    :cond_1a
    const/4 p0, 0x1

    return p0
.end method

.method private static x3u4(Lx/x7cd;)B
    .registers 2

    invoke-static {p0}, Lx/xg8h;->xjjj(Lx/x7cd;)I

    move-result p0

    const/16 v0, 0x414

    if-eq p0, v0, :cond_22

    const/16 v0, 0x4bb

    if-eq p0, v0, :cond_22

    const/16 v0, 0x4bc

    if-ne p0, v0, :cond_11

    goto :goto_22

    :cond_11
    const/16 v0, 0x4fe

    if-eq p0, v0, :cond_20

    const/16 v0, 0x4ff

    if-eq p0, v0, :cond_20

    const/16 v0, 0x500

    if-ne p0, v0, :cond_1e

    goto :goto_20

    :cond_1e
    const/4 p0, 0x0

    goto :goto_23

    :cond_20
    :goto_20
    const/4 p0, 0x3

    goto :goto_23

    :cond_22
    :goto_22
    const/4 p0, 0x2

    :goto_23
    int-to-byte p0, p0

    return p0
.end method

.method private static x3u4(B)I
    .registers 2

    if-nez p0, :cond_5

    const/16 p0, 0x9c

    goto :goto_12

    :cond_5
    const/4 v0, 0x1

    if-ne p0, v0, :cond_b

    const/16 p0, 0xa6

    goto :goto_12

    :cond_b
    const/4 v0, 0x2

    if-ne p0, v0, :cond_11

    const/16 p0, 0xb0

    goto :goto_12

    :cond_11
    const/4 p0, -0x1

    :goto_12
    return p0
.end method

.method private static x3u4(I)I
    .registers 1

    sparse-switch p0, :sswitch_data_e

    const/4 p0, -0x1

    return p0

    :sswitch_5
    const/4 p0, 0x3

    return p0

    :sswitch_7
    const/4 p0, 0x1

    return p0

    :sswitch_9
    const/4 p0, 0x0

    return p0

    :sswitch_b
    const/4 p0, 0x2

    return p0

    nop

    :sswitch_data_e
    .sparse-switch
        0x17d -> :sswitch_b
        0x17e -> :sswitch_9
        0x17f -> :sswitch_7
        0x180 -> :sswitch_5
        0x47e -> :sswitch_b
        0x47f -> :sswitch_7
        0x480 -> :sswitch_9
        0x481 -> :sswitch_5
    .end sparse-switch
.end method

.method private static x3u4(II)I
    .registers 3

    invoke-static {p0}, Lx/xg8h;->x3u4(I)I

    move-result v0

    invoke-static {p0}, Lx/xg8h;->xvkd(I)I

    move-result p0

    if-ltz v0, :cond_15

    if-gtz p0, :cond_d

    goto :goto_15

    :cond_d
    if-ne p1, v0, :cond_10

    goto :goto_14

    :cond_10
    rsub-int/lit8 p0, p0, 0x64

    div-int/lit8 p0, p0, 0x4

    :goto_14
    return p0

    :cond_15
    :goto_15
    const/16 p0, 0x14

    return p0
.end method

.method private static x3u4(III)I
    .registers 5

    invoke-static {p0}, Lx/xg8h;->x3u4(I)I

    move-result v0

    invoke-static {p0}, Lx/xg8h;->xvkd(I)I

    move-result p0

    const/4 v1, 0x5

    if-ltz v0, :cond_24

    if-gtz p0, :cond_e

    goto :goto_24

    :cond_e
    if-ge p1, p0, :cond_11

    return v0

    :cond_11
    and-int/lit8 p0, p2, 0x3

    const/4 p1, 0x0

    :goto_14
    if-lt p1, v1, :cond_18

    const/4 p0, 0x4

    return p0

    :cond_18
    if-ne p1, v0, :cond_1b

    goto :goto_21

    :cond_1b
    add-int/lit8 p2, p0, -0x1

    if-nez p0, :cond_20

    return p1

    :cond_20
    move p0, p2

    :goto_21
    add-int/lit8 p1, p1, 0x1

    goto :goto_14

    :cond_24
    :goto_24
    rem-int/2addr p1, v1

    return p1
.end method

.method private static x3u4(IIII)I
    .registers 4

    sub-int/2addr p0, p2

    invoke-static {p0}, Lx/xg8h;->x4qd(I)I

    move-result p0

    sub-int/2addr p1, p3

    invoke-static {p1}, Lx/xg8h;->x4qd(I)I

    move-result p1

    add-int/2addr p0, p1

    return p0
.end method

.method private static x3u4(J)I
    .registers 5

    const-wide/16 v0, 0x1

    cmp-long v2, p0, v0

    if-gez v2, :cond_8

    const/4 p0, 0x1

    goto :goto_14

    :cond_8
    const-wide/32 v0, 0x7fffffff

    cmp-long v2, p0, v0

    if-lez v2, :cond_13

    const p0, 0x7fffffff

    goto :goto_14

    :cond_13
    long-to-int p0, p0

    :goto_14
    return p0
.end method

.method static x3u4(Lx/x7cd;)I
    .registers 1

    invoke-static {p0}, Lx/xg8h;->xaqf(Lx/x7cd;)I

    move-result p0

    return p0
.end method

.method private static x3u4(Lx/x7cd;I)I
    .registers 28

    move-object/from16 v0, p0

    move/from16 v1, p1

    const/4 v2, 0x5

    new-array v3, v2, [J

    const-wide/16 v4, 0x0

    move-wide v8, v4

    const/4 v7, 0x0

    :goto_b
    if-lt v7, v2, :cond_91

    const/4 v7, -0x1

    cmp-long v10, v8, v4

    if-gtz v10, :cond_29

    if-eq v1, v7, :cond_24

    const/16 v0, 0x64

    invoke-static {v0}, Lx/xg8h;->x004(I)I

    move-result v0

    const/4 v2, 0x4

    invoke-static {v2}, Lx/xg8h;->x004(I)I

    move-result v2

    invoke-static {v1, v0, v2}, Lx/xg8h;->x3u4(III)I

    move-result v0

    return v0

    :cond_24
    invoke-static {v2}, Lx/xg8h;->x004(I)I

    move-result v0

    return v0

    :cond_29
    const-wide v10, 0x7fffffffffffffffL

    move-wide v11, v10

    const/4 v10, -0x1

    const/4 v13, 0x0

    :goto_31
    if-lt v13, v2, :cond_34

    return v10

    :cond_34
    invoke-static {v0, v13}, Lx/xg8h;->x3u4(Lx/x7cd;I)Z

    move-result v7

    if-nez v7, :cond_3d

    move-wide/from16 v18, v4

    goto :goto_50

    :cond_3d
    invoke-static {v0, v13}, Lx/xg8h;->xvkd(Lx/x7cd;I)J

    move-result-wide v14

    invoke-static {v8, v9, v14, v15}, Lx/xg8h;->x3u4(JJ)J

    move-result-wide v16

    move-wide/from16 v18, v4

    const/4 v7, 0x0

    :goto_48
    if-lt v7, v2, :cond_55

    cmp-long v7, v4, v11

    if-gez v7, :cond_50

    move-wide v11, v4

    move v10, v13

    :cond_50
    :goto_50
    add-int/lit8 v13, v13, 0x1

    move-wide/from16 v4, v18

    goto :goto_31

    :cond_55
    move-object/from16 v20, v3

    aget-wide v2, v20, v7

    if-ne v7, v13, :cond_5f

    invoke-static {v2, v3, v14, v15}, Lx/xg8h;->x3u4(JJ)J

    move-result-wide v2

    :cond_5f
    cmp-long v21, v16, v18

    if-gtz v21, :cond_67

    move v6, v7

    move-wide/from16 v2, v18

    goto :goto_73

    :cond_67
    move/from16 v22, v7

    const-wide/16 v6, 0x2710

    invoke-static {v2, v3, v6, v7}, Lx/xg8h;->xvkd(JJ)J

    move-result-wide v2

    div-long v2, v2, v16

    move/from16 v6, v22

    :goto_73
    invoke-static {v1, v6}, Lx/xg8h;->x3u4(II)I

    move-result v7

    move-wide/from16 v22, v2

    int-to-long v1, v7

    const-wide/16 v24, 0x64

    mul-long v1, v1, v24

    sub-long v1, v22, v1

    cmp-long v3, v1, v18

    if-gez v3, :cond_85

    neg-long v1, v1

    :cond_85
    invoke-static {v4, v5, v1, v2}, Lx/xg8h;->x3u4(JJ)J

    move-result-wide v4

    add-int/lit8 v7, v6, 0x1

    move/from16 v1, p1

    move-object/from16 v3, v20

    const/4 v2, 0x5

    goto :goto_48

    :cond_91
    move-object/from16 v20, v3

    move-wide/from16 v18, v4

    invoke-static {v0, v7}, Lx/xg8h;->x3u4(Lx/x7cd;I)J

    move-result-wide v1

    aput-wide v1, v20, v7

    aget-wide v1, v20, v7

    invoke-static {v8, v9, v1, v2}, Lx/xg8h;->x3u4(JJ)J

    move-result-wide v8

    add-int/lit8 v7, v7, 0x1

    move/from16 v1, p1

    const/4 v2, 0x5

    goto/16 :goto_b
.end method

.method private static x3u4(Lx/x7cd;Lx/xki7;)I
    .registers 6

    if-eqz p0, :cond_2f

    if-eqz p1, :cond_2f

    iget-object v0, p1, Lx/xki7;->x3u4:Lx/xfxq;

    if-eqz v0, :cond_2f

    iget-object p1, p1, Lx/xki7;->x3u4:Lx/xfxq;

    iget-byte p1, p1, Lx/xfxq;->x3u4:B

    const/16 v0, 0x9

    if-eq p1, v0, :cond_11

    goto :goto_2f

    :cond_11
    iget-object p1, p0, Lx/x7cd;->x3u4:[Lx/xe73;

    invoke-static {p1}, Lx/x6gh;->xyhq([Lx/xe73;)I

    move-result p1

    invoke-static {p0}, Lx/xg8h;->xaqf(Lx/x7cd;)I

    move-result p0

    int-to-long v0, p0

    const-wide/16 v2, 0x64

    div-long/2addr v0, v2

    int-to-long p0, p1

    mul-long v0, v0, p0

    const-wide/32 p0, 0x7fffffff

    cmp-long v2, v0, p0

    if-lez v2, :cond_2d

    const p0, 0x7fffffff

    goto :goto_2e

    :cond_2d
    long-to-int p0, v0

    :goto_2e
    return p0

    :cond_2f
    :goto_2f
    const/4 p0, 0x0

    return p0
.end method

.method private static x3u4(Lx/x7cd;Lx/xyhq;Lx/xki7;)I
    .registers 5

    iget-object v0, p1, Lx/xyhq;->x3u4:[Lx/xki7;

    if-eqz v0, :cond_13

    iget-object v0, p1, Lx/xyhq;->x3u4:[Lx/xki7;

    array-length v0, v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_13

    iget-object p1, p1, Lx/xyhq;->x3u4:[Lx/xki7;

    aget-object p1, p1, v1

    if-ne p2, p1, :cond_13

    const/16 p1, 0x3e8

    goto :goto_1e

    :cond_13
    iget p1, p2, Lx/xki7;->xvkd:I

    const/16 v0, 0x190

    if-ge p1, v0, :cond_1c

    const/16 p1, 0x190

    goto :goto_1e

    :cond_1c
    iget p1, p2, Lx/xki7;->xvkd:I

    :goto_1e
    if-nez p0, :cond_22

    const/4 p0, 0x0

    goto :goto_24

    :cond_22
    iget-object p0, p0, Lx/x7cd;->x3u4:[Lx/xe73;

    :goto_24
    iget-object p2, p2, Lx/xki7;->x3u4:Lx/xfxq;

    iget-byte p2, p2, Lx/xfxq;->x3u4:B

    invoke-static {p0, p2}, Lx/x6gh;->xvkd([Lx/xe73;I)I

    move-result p0

    if-gtz p0, :cond_2f

    goto :goto_35

    :cond_2f
    rsub-int/lit8 p0, p0, 0x64

    mul-int p1, p1, p0

    div-int/lit8 p1, p1, 0x64

    :goto_35
    return p1
.end method

.method private static x3u4(Lx/x7cd;Lx/xyhq;Lx/xki7;B)I
    .registers 13

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_3
    sget-object v3, Lx/x1at;->xz82:Lx/xfi1;

    invoke-virtual {v3}, Lx/xfi1;->size()I

    move-result v3

    const-wide/16 v4, 0x0

    if-lt v1, v3, :cond_68

    invoke-static {}, Lx/xyhq;->x3u4()Lx/xyhq;

    move-result-object v3

    :goto_11
    sget-object v1, Lx/x1at;->x004:Lx/xfi1;

    invoke-virtual {v1}, Lx/xfi1;->size()I

    move-result v1

    if-lt v0, v1, :cond_23

    if-lez v2, :cond_22

    invoke-static {}, Lx/x92o;->x3u4()J

    move-result-wide p1

    invoke-static {p0, p1, p2}, Lx/x6gh;->xyhq(Lx/x7cd;J)V

    :cond_22
    return v2

    :cond_23
    sget-object v1, Lx/x1at;->x004:Lx/xfi1;

    invoke-virtual {v1, v0}, Lx/xfi1;->elementAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lx/xyhq;

    if-eqz v1, :cond_65

    if-eq v1, p1, :cond_65

    if-eq v1, v3, :cond_65

    iget-wide v6, v1, Lx/xyhq;->xyhq:J

    cmp-long v8, v6, v4

    if-lez v8, :cond_65

    invoke-static {v1}, Lx/x296;->x3u4(Lx/xyhq;)Z

    move-result v6

    if-eqz v6, :cond_3e

    goto :goto_65

    :cond_3e
    invoke-static {v1}, Lx/xm4j;->xyhq(Lx/xyhq;)Z

    move-result v6

    iget v7, v1, Lx/xyhq;->x652:I

    invoke-static {v7}, Lx/xle6;->x3u4(I)Z

    move-result v7

    if-eqz v7, :cond_50

    iget v6, v1, Lx/xyhq;->x652:I

    invoke-static {v6}, Lx/xle6;->xvkd(I)Z

    move-result v6

    :cond_50
    if-eqz v6, :cond_65

    iget v6, v1, Lx/xyhq;->xvkd:I

    iget v7, v1, Lx/xyhq;->xyhq:I

    invoke-static {p1, p2, v6, v7, p3}, Lx/xg8h;->x3u4(Lx/xyhq;Lx/xki7;IIB)Z

    move-result v6

    if-nez v6, :cond_5d

    goto :goto_65

    :cond_5d
    invoke-static {p0, v1, p2}, Lx/xg8h;->x3u4(Lx/x7cd;Lx/xyhq;Lx/xki7;)Z

    move-result v1

    if-eqz v1, :cond_65

    add-int/lit8 v2, v2, 0x1

    :cond_65
    :goto_65
    add-int/lit8 v0, v0, 0x1

    goto :goto_11

    :cond_68
    sget-object v3, Lx/x1at;->xz82:Lx/xfi1;

    invoke-virtual {v3, v1}, Lx/xfi1;->elementAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lx/x9io;

    if-eqz v3, :cond_96

    iget-wide v6, v3, Lx/x9io;->xvkd:J

    cmp-long v8, v6, v4

    if-lez v8, :cond_96

    iget-boolean v4, v3, Lx/x9io;->xv4z:Z

    if-nez v4, :cond_96

    invoke-static {v3}, Lx/xm4j;->xvkd(Lx/x9io;)Z

    move-result v4

    if-nez v4, :cond_83

    goto :goto_96

    :cond_83
    iget v4, v3, Lx/x9io;->x1oh:I

    iget v5, v3, Lx/x9io;->xv4z:I

    invoke-static {p1, p2, v4, v5, p3}, Lx/xg8h;->x3u4(Lx/xyhq;Lx/xki7;IIB)Z

    move-result v4

    if-nez v4, :cond_8e

    goto :goto_96

    :cond_8e
    invoke-static {p0, v3, p2}, Lx/xg8h;->x3u4(Lx/x7cd;Lx/x9io;Lx/xki7;)Z

    move-result v3

    if-eqz v3, :cond_96

    add-int/lit8 v2, v2, 0x1

    :cond_96
    :goto_96
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_3
.end method

.method private static x3u4(Lx/xyhq;)I
    .registers 2

    const/4 v0, 0x4

    if-nez p0, :cond_5

    const/4 p0, 0x4

    goto :goto_7

    :cond_5
    iget p0, p0, Lx/xyhq;->x38g:I

    :goto_7
    if-ge p0, v0, :cond_a

    goto :goto_b

    :cond_a
    move v0, p0

    :goto_b
    const/16 p0, 0x8

    if-le v0, p0, :cond_11

    const/16 v0, 0x8

    :cond_11
    return v0
.end method

.method private static x3u4(Lx/xyhq;I)I
    .registers 3

    if-eqz p0, :cond_1e

    iget-byte p0, p0, Lx/xyhq;->xaqf:B

    const/4 v0, 0x1

    if-eq p0, v0, :cond_8

    goto :goto_1e

    :cond_8
    const/16 p0, 0x1c

    if-ltz p1, :cond_f

    const/4 v0, 0x6

    if-le p1, v0, :cond_1d

    :cond_f
    const/16 v0, 0xe

    if-lt p1, v0, :cond_17

    const/16 v0, 0x14

    if-le p1, v0, :cond_1d

    :cond_17
    if-lt p1, p0, :cond_1e

    const/16 v0, 0x22

    if-gt p1, v0, :cond_1e

    :cond_1d
    return p0

    :cond_1e
    :goto_1e
    return p1
.end method

.method private static x3u4([Lx/xe73;I)I
    .registers 7

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    :goto_5
    array-length v2, p0

    if-lt v0, v2, :cond_9

    return v1

    :cond_9
    aget-object v2, p0, v0

    if-eqz v2, :cond_28

    invoke-virtual {v2}, Lx/xe73;->x3u4()Z

    move-result v3

    if-nez v3, :cond_28

    iget v3, v2, Lx/xe73;->x3u4:I

    if-ne v3, p1, :cond_28

    iget v3, v2, Lx/xe73;->xvkd:I

    if-lez v3, :cond_28

    iget v3, v2, Lx/xe73;->xvkd:I

    const v4, 0x7fffffff

    sub-int v3, v4, v3

    if-le v1, v3, :cond_25

    return v4

    :cond_25
    iget v2, v2, Lx/xe73;->xvkd:I

    add-int/2addr v1, v2

    :cond_28
    add-int/lit8 v0, v0, 0x1

    goto :goto_5
.end method

.method static x3u4(II)J
    .registers 9

    if-eqz p0, :cond_3d

    const/4 v0, 0x1

    if-ne p0, v0, :cond_6

    goto :goto_3d

    :cond_6
    const/4 v0, 0x2

    if-ne p0, v0, :cond_f

    int-to-long p0, p1

    const-wide/16 v0, 0x64

    mul-long p0, p0, v0

    return-wide p0

    :cond_f
    const/4 v0, 0x3

    const-wide/16 v1, 0x5

    if-ne p0, v0, :cond_1c

    int-to-long p0, p1

    add-long/2addr p0, v1

    const-wide/32 v0, 0x186a0

    mul-long p0, p0, v0

    return-wide p0

    :cond_1c
    const/4 v0, 0x4

    if-eq p0, v0, :cond_22

    const-wide/16 p0, -0x1

    return-wide p0

    :cond_22
    const-wide/32 v3, 0x2faf080

    const/4 p0, 0x0

    :goto_26
    if-lt p0, p1, :cond_29

    return-wide v3

    :cond_29
    const-wide v5, 0x1999999999999999L    # 2.353437368264535E-185

    cmp-long v0, v3, v5

    if-lez v0, :cond_38

    const-wide p0, 0x7fffffffffffffffL

    return-wide p0

    :cond_38
    mul-long v3, v3, v1

    add-int/lit8 p0, p0, 0x1

    goto :goto_26

    :cond_3d
    :goto_3d
    int-to-long p0, p1

    const-wide/16 v0, 0x3e8

    add-long/2addr p0, v0

    return-wide p0
.end method

.method private static x3u4(JI)J
    .registers 11

    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-lez v2, :cond_35

    if-nez p2, :cond_9

    goto :goto_35

    :cond_9
    const-wide/16 v2, 0x64

    if-gez p2, :cond_1a

    int-to-long v4, p2

    neg-long v4, v4

    mul-long v4, v4, p0

    div-long/2addr v4, v2

    cmp-long p2, v4, p0

    if-ltz p2, :cond_17

    goto :goto_19

    :cond_17
    sub-long v0, p0, v4

    :goto_19
    return-wide v0

    :cond_1a
    int-to-long v0, p2

    const-wide v4, 0x7fffffffffffffffL

    div-long v6, v4, v0

    cmp-long p2, p0, v6

    if-lez p2, :cond_28

    move-wide v0, v4

    goto :goto_2b

    :cond_28
    mul-long v0, v0, p0

    div-long/2addr v0, v2

    :goto_2b
    sub-long v2, v4, v0

    cmp-long p2, p0, v2

    if-lez p2, :cond_32

    goto :goto_34

    :cond_32
    add-long v4, p0, v0

    :goto_34
    return-wide v4

    :cond_35
    :goto_35
    return-wide p0
.end method

.method private static x3u4(JJ)J
    .registers 9

    const-wide v0, 0x7fffffffffffffffL

    const-wide/16 v2, 0x0

    cmp-long v4, p0, v2

    if-ltz v4, :cond_19

    cmp-long v4, p2, v2

    if-gez v4, :cond_10

    goto :goto_19

    :cond_10
    sub-long v2, v0, p2

    cmp-long v4, p0, v2

    if-lez v4, :cond_17

    goto :goto_19

    :cond_17
    add-long v0, p0, p2

    :cond_19
    :goto_19
    return-wide v0
.end method

.method static x3u4(Lx/x7cd;)J
    .registers 6

    if-eqz p0, :cond_24

    iget-boolean v0, p0, Lx/x7cd;->x5p9:Z

    if-eqz v0, :cond_24

    iget-byte v0, p0, Lx/x7cd;->x3u4:B

    const/4 v1, 0x1

    if-ne v0, v1, :cond_24

    iget-byte v0, p0, Lx/x7cd;->x38g:B

    if-eqz v0, :cond_10

    goto :goto_24

    :cond_10
    iget-wide v0, p0, Lx/x7cd;->xwro:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gez v4, :cond_19

    move-wide v0, v2

    :cond_19
    invoke-static {p0, v0, v1}, Lx/xpp4;->xvkd(Lx/x7cd;J)J

    move-result-wide v0

    invoke-static {p0}, Lx/x6gh;->xvkd(Lx/x7cd;)V

    invoke-virtual {p0}, Lx/x7cd;->x004()V

    return-wide v0

    :cond_24
    :goto_24
    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method private static x3u4(Lx/x7cd;I)J
    .registers 12

    const-wide/16 v0, 0x0

    if-eqz p0, :cond_a8

    if-ltz p1, :cond_a8

    const/4 v2, 0x4

    if-le p1, v2, :cond_b

    goto/16 :goto_a8

    :cond_b
    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-nez p1, :cond_13

    iget v5, p0, Lx/x7cd;->xymy:I

    goto :goto_24

    :cond_13
    if-ne p1, v4, :cond_18

    iget v5, p0, Lx/x7cd;->xayl:I

    goto :goto_24

    :cond_18
    if-ne p1, v3, :cond_1d

    iget v5, p0, Lx/x7cd;->xj6h:I

    goto :goto_24

    :cond_1d
    if-ne p1, v2, :cond_22

    iget v5, p0, Lx/x7cd;->xvyz:I

    goto :goto_24

    :cond_22
    iget v5, p0, Lx/x7cd;->x322:I

    :goto_24
    invoke-static {p0, p1}, Lx/xg8h;->xvkd(Lx/x7cd;I)I

    move-result p0

    if-gt v5, p0, :cond_2b

    return-wide v0

    :cond_2b
    const-wide/16 v6, 0x1

    if-eqz p1, :cond_85

    if-ne p1, v4, :cond_32

    goto :goto_85

    :cond_32
    const-wide/16 v8, 0x2

    if-ne p1, v3, :cond_49

    sub-int/2addr v5, p0

    int-to-long v0, v5

    int-to-long p0, p0

    mul-long p0, p0, v8

    add-long/2addr p0, v0

    sub-long/2addr p0, v6

    invoke-static {v0, v1, p0, p1}, Lx/xg8h;->xvkd(JJ)J

    move-result-wide p0

    div-long/2addr p0, v8

    const-wide/16 v0, 0x64

    invoke-static {p0, p1, v0, v1}, Lx/xg8h;->xvkd(JJ)J

    move-result-wide p0

    return-wide p0

    :cond_49
    const-wide/16 v3, 0x5

    if-ne p1, v2, :cond_62

    sub-int/2addr v5, p0

    int-to-long v0, v5

    int-to-long p0, p0

    add-long/2addr p0, v3

    mul-long p0, p0, v8

    add-long/2addr p0, v0

    sub-long/2addr p0, v6

    invoke-static {v0, v1, p0, p1}, Lx/xg8h;->xvkd(JJ)J

    move-result-wide p0

    div-long/2addr p0, v8

    const-wide/32 v0, 0x186a0

    invoke-static {p0, p1, v0, v1}, Lx/xg8h;->xvkd(JJ)J

    move-result-wide p0

    return-wide p0

    :cond_62
    const-wide/32 v6, 0x2faf080

    const/4 p1, 0x0

    :cond_66
    :goto_66
    if-lt p1, v5, :cond_69

    return-wide v0

    :cond_69
    if-lt p1, p0, :cond_6f

    invoke-static {v0, v1, v6, v7}, Lx/xg8h;->x3u4(JJ)J

    move-result-wide v0

    :cond_6f
    add-int/lit8 p1, p1, 0x1

    if-ge p1, v5, :cond_66

    const-wide v8, 0x1999999999999999L    # 2.353437368264535E-185

    cmp-long v2, v6, v8

    if-lez v2, :cond_82

    const-wide v6, 0x7fffffffffffffffL

    goto :goto_66

    :cond_82
    mul-long v6, v6, v3

    goto :goto_66

    :cond_85
    :goto_85
    sub-int/2addr v5, p0

    int-to-long v2, v5

    const-wide/16 v4, 0x14

    div-long/2addr v2, v4

    cmp-long p1, v2, v0

    if-gtz p1, :cond_8f

    return-wide v0

    :cond_8f
    int-to-long p0, p0

    const-wide/16 v0, 0x3e8

    add-long/2addr p0, v0

    invoke-static {v2, v3, p0, p1}, Lx/xg8h;->xvkd(JJ)J

    move-result-wide p0

    sub-long v0, v2, v6

    invoke-static {v2, v3, v0, v1}, Lx/xg8h;->xvkd(JJ)J

    move-result-wide v0

    const-wide/16 v2, 0xa

    invoke-static {v2, v3, v0, v1}, Lx/xg8h;->xvkd(JJ)J

    move-result-wide v0

    invoke-static {p0, p1, v0, v1}, Lx/xg8h;->x3u4(JJ)J

    move-result-wide p0

    return-wide p0

    :cond_a8
    :goto_a8
    return-wide v0
.end method

.method static x3u4(Lx/x7cd;J)J
    .registers 7

    const-wide/16 v0, 0x0

    if-eqz p0, :cond_1b

    iget-byte v2, p0, Lx/x7cd;->x38g:B

    const/4 v3, 0x4

    if-eq v2, v3, :cond_a

    goto :goto_1b

    :cond_a
    iget-wide v2, p0, Lx/x7cd;->xjjh:J

    sub-long/2addr v2, p1

    cmp-long p0, v2, v0

    if-gez p0, :cond_12

    return-wide v0

    :cond_12
    const-wide/32 p0, 0x927c0

    cmp-long p2, v2, p0

    if-lez p2, :cond_1a

    move-wide v2, p0

    :cond_1a
    return-wide v2

    :cond_1b
    :goto_1b
    return-wide v0
.end method

.method private static x3u4(Lx/x7cd;JI)J
    .registers 11

    if-eqz p0, :cond_5d

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-gtz v2, :cond_9

    goto :goto_5d

    :cond_9
    const/16 v0, 0xb

    if-ne p3, v0, :cond_1a

    iget-object v0, p0, Lx/x7cd;->x3u4:[Lx/xe73;

    const/16 v1, 0x82

    invoke-static {v0, v1}, Lx/x6gh;->xvkd([Lx/xe73;I)Z

    move-result v0

    if-eqz v0, :cond_1a

    const/16 v0, 0x64

    goto :goto_1b

    :cond_1a
    const/4 v0, 0x0

    :goto_1b
    const-wide v1, 0x7fffffffffffffffL

    if-lez v0, :cond_39

    int-to-long v3, v0

    div-long v5, v1, v3

    cmp-long v0, p1, v5

    if-lez v0, :cond_2b

    move-wide v3, v1

    goto :goto_30

    :cond_2b
    mul-long v3, v3, p1

    const-wide/16 v5, 0x64

    div-long/2addr v3, v5

    :goto_30
    sub-long v5, v1, v3

    cmp-long v0, p1, v5

    if-lez v0, :cond_38

    move-wide p1, v1

    goto :goto_39

    :cond_38
    add-long/2addr p1, v3

    :cond_39
    :goto_39
    const/16 v0, 0xa

    if-ne p3, v0, :cond_56

    iget-object v0, p0, Lx/x7cd;->x3u4:[Lx/xe73;

    const/16 v3, 0x80

    invoke-static {v0, v3}, Lx/x6gh;->xvkd([Lx/xe73;I)Z

    move-result v0

    if-eqz v0, :cond_56

    const-wide v3, 0x3fffffffffffffffL    # 1.9999999999999998

    cmp-long v0, p1, v3

    if-lez v0, :cond_51

    goto :goto_55

    :cond_51
    const-wide/16 v0, 0x2

    mul-long v1, p1, v0

    :goto_55
    move-wide p1, v1

    :cond_56
    iget-object p0, p0, Lx/x7cd;->x3u4:[Lx/xe73;

    invoke-static {p0, p1, p2, p3}, Lx/x6gh;->xvkd([Lx/xe73;JI)J

    move-result-wide p0

    return-wide p0

    :cond_5d
    :goto_5d
    return-wide p1
.end method

.method static x3u4(Lx/x7cd;JZJJ)J
    .registers 11

    const-wide/16 v0, 0x0

    if-eqz p0, :cond_22

    iget-byte p0, p0, Lx/x7cd;->x38g:B

    const/4 v2, 0x4

    if-eq p0, v2, :cond_a

    goto :goto_22

    :cond_a
    if-eqz p3, :cond_d

    goto :goto_14

    :cond_d
    cmp-long p0, p4, v0

    if-lez p0, :cond_12

    goto :goto_13

    :cond_12
    move-wide p4, p6

    :goto_13
    sub-long/2addr p1, p4

    :goto_14
    cmp-long p0, p1, v0

    if-gez p0, :cond_19

    return-wide v0

    :cond_19
    const-wide/32 p3, 0x927c0

    cmp-long p0, p1, p3

    if-lez p0, :cond_21

    move-wide p1, p3

    :cond_21
    return-wide p1

    :cond_22
    :goto_22
    return-wide v0
.end method

.method private static x3u4(Lx/x7cd;Lx/xyhq;J)J
    .registers 13

    invoke-static {}, Lx/x92o;->x3u4()J

    move-result-wide v0

    sget-wide v2, Lx/xg8h;->xmrf:J

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x1

    cmp-long v8, v0, v2

    if-gez v8, :cond_1d

    invoke-static {p0}, Lx/xg8h;->xaqf(Lx/x7cd;)I

    move-result v0

    int-to-long v0, v0

    cmp-long v2, p2, v0

    if-lez v2, :cond_1c

    sput-wide v4, Lx/xg8h;->xmrf:J

    const/4 p2, 0x0

    iput-boolean p2, p1, Lx/xyhq;->xss0:Z

    :cond_1c
    move-wide p2, v6

    :cond_1d
    const/16 p1, 0x6c

    invoke-static {p0, p1}, Lx/xg8h;->x4qd(Lx/x7cd;I)I

    move-result p1

    const/16 v0, 0x6f

    invoke-static {p0, v0}, Lx/xg8h;->x4qd(Lx/x7cd;I)I

    move-result v0

    add-int/2addr p1, v0

    const/16 v0, 0x5a

    if-le p1, v0, :cond_30

    const/16 p1, 0x5a

    :cond_30
    if-lez p1, :cond_3b

    const/16 v0, 0x64

    invoke-static {v0}, Lx/xg8h;->x004(I)I

    move-result v0

    if-ge v0, p1, :cond_3b

    return-wide v4

    :cond_3b
    const/16 p1, 0x5e

    invoke-static {p0, p1}, Lx/xg8h;->x4qd(Lx/x7cd;I)I

    move-result p1

    const/16 v0, 0x56

    if-le p1, v0, :cond_47

    const/16 p1, 0x56

    :cond_47
    if-lez p1, :cond_51

    const-wide/16 v0, 0x64

    div-long v0, p2, v0

    int-to-long v2, p1

    mul-long v0, v0, v2

    sub-long/2addr p2, v0

    :cond_51
    invoke-static {p0}, Lx/xg8h;->xa7i(Lx/x7cd;)I

    move-result p1

    int-to-long v0, p1

    sub-long/2addr p2, v0

    cmp-long p1, p2, v6

    if-gez p1, :cond_5c

    goto :goto_5d

    :cond_5c
    move-wide v6, p2

    :goto_5d
    iget p1, p0, Lx/x7cd;->x7pr:I

    int-to-long p1, p1

    cmp-long p3, v6, p1

    if-lez p3, :cond_67

    iget p0, p0, Lx/x7cd;->x7pr:I

    int-to-long v6, p0

    :cond_67
    return-wide v6
.end method

.method private static x3u4(J)Ljava/lang/String;
    .registers 11

    const-wide/32 v0, 0xea5f

    add-long/2addr p0, v0

    const-wide/32 v0, 0xea60

    div-long/2addr p0, v0

    const-wide/16 v0, 0x1

    cmp-long v2, p0, v0

    if-gez v2, :cond_f

    move-wide p0, v0

    :cond_f
    const-wide/16 v0, 0x5a0

    div-long v2, p0, v0

    rem-long/2addr p0, v0

    const-wide/16 v0, 0x3c

    div-long v4, p0, v0

    rem-long/2addr p0, v0

    const-wide/16 v0, 0x0

    const-string v6, ""

    cmp-long v7, v2, v0

    if-lez v7, :cond_39

    new-instance v7, Ljava/lang/StringBuffer;

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v2, v3}, Ljava/lang/StringBuffer;->append(J)Ljava/lang/StringBuffer;

    move-result-object v2

    const-string v3, " ng\u00e0y"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_3a

    :cond_39
    move-object v2, v6

    :goto_3a
    const-string v3, " "

    cmp-long v7, v4, v0

    if-lez v7, :cond_64

    new-instance v7, Ljava/lang/StringBuffer;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_51

    move-object v2, v3

    goto :goto_52

    :cond_51
    move-object v2, v6

    :goto_52
    invoke-virtual {v7, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuffer;->append(J)Ljava/lang/StringBuffer;

    move-result-object v2

    const-string v4, " gi\u1edd"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_64
    cmp-long v4, p0, v0

    if-gtz v4, :cond_6e

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_90

    :cond_6e
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_7e

    move-object v6, v3

    :cond_7e
    invoke-virtual {v0, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuffer;->append(J)Ljava/lang/StringBuffer;

    move-result-object p0

    const-string p1, " ph\u00fat"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_90
    return-object v2
.end method

.method static x3u4(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    const-string p0, "\nTo\u00e0n b\u1ed9 trang b\u1ecb \u0111ang m\u1eb7c v\u00e0 v\u1eadt ph\u1ea9m trong h\u00e0nh trang \u0111\u1ec7 t\u1eed hi\u1ec7n t\u1ea1i s\u1ebd b\u1ecb m\u1ea5t."

    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static x3u4(Lx/x7cd;)Ljava/lang/String;
    .registers 8

    iget-wide v0, p0, Lx/x7cd;->xwro:J

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_4
    sget-object v4, Lx/xg8h;->x3u4:[J

    array-length v4, v4

    if-ge v3, v4, :cond_15

    sget-object v4, Lx/xg8h;->x3u4:[J

    aget-wide v5, v4, v3

    cmp-long v4, v0, v5

    if-gez v4, :cond_12

    goto :goto_15

    :cond_12
    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    :cond_15
    :goto_15
    iget-byte p0, p0, Lx/x7cd;->xmrf:B

    if-ltz p0, :cond_20

    sget-object v0, Lx/xg8h;->x3u4:[[Ljava/lang/String;

    array-length v0, v0

    if-lt p0, v0, :cond_1f

    goto :goto_20

    :cond_1f
    move v2, p0

    :cond_20
    :goto_20
    sget-object p0, Lx/xg8h;->x3u4:[[Ljava/lang/String;

    aget-object p0, p0, v2

    aget-object p0, p0, v3

    return-object p0
.end method

.method private static x3u4(Lx/x7cd;I)Ljava/lang/String;
    .registers 3

    const/4 v0, 0x1

    if-ne p1, v0, :cond_6

    const-string p0, "C\u1ea7n \u0111\u1ea1t s\u1ee9c m\u1ea1nh 150tr \u0111\u1ec3 m\u1edf"

    return-object p0

    :cond_6
    const/4 v0, 0x2

    if-ne p1, v0, :cond_c

    const-string p0, "C\u1ea7n \u0111\u1ea1t s\u1ee9c m\u1ea1nh 1t\u1ef75 \u0111\u1ec3 m\u1edf"

    return-object p0

    :cond_c
    const/4 v0, 0x3

    if-ne p1, v0, :cond_12

    const-string p0, "C\u1ea7n \u0111\u1ea1t s\u1ee9c m\u1ea1nh 20t\u1ef7 \u0111\u1ec3 m\u1edf"

    return-object p0

    :cond_12
    const/4 v0, 0x4

    if-ne p1, v0, :cond_21

    if-eqz p0, :cond_1e

    iget-byte p0, p0, Lx/x7cd;->xjjj:B

    if-nez p0, :cond_1e

    const-string p0, "Kh\u00f4ng th\u1ec3 m\u1edf k\u1ef9 n\u0103ng n\u00e0y"

    goto :goto_20

    :cond_1e
    const-string p0, "C\u1ea7n \u0111\u1ea1t s\u1ee9c m\u1ea1nh 40t\u1ef7 \u0111\u1ec3 m\u1edf"

    :goto_20
    return-object p0

    :cond_21
    const-string p0, "C\u1ea7n \u0111\u1ea1t s\u1ee9c m\u1ea1nh 60t\u1ef7 \u0111\u1ec3 m\u1edf"

    return-object p0
.end method

.method public static x3u4(Lx/xo5j;)Ljava/lang/String;
    .registers 7

    const/4 v0, 0x0

    if-eqz p0, :cond_57

    iget-object v1, p0, Lx/xo5j;->x3u4:Lx/xkok;

    if-nez v1, :cond_8

    goto :goto_57

    :cond_8
    invoke-static {}, Lx/xyhq;->x3u4()Lx/xyhq;

    move-result-object v1

    if-nez v1, :cond_10

    move-object v1, v0

    goto :goto_12

    :cond_10
    iget-object v1, v1, Lx/xyhq;->x3u4:[Lx/xo5j;

    :goto_12
    if-eqz v1, :cond_57

    const/4 v2, 0x0

    :goto_15
    array-length v3, v1

    if-lt v2, v3, :cond_19

    goto :goto_57

    :cond_19
    aget-object v3, v1, v2

    if-ne v3, p0, :cond_54

    iget-object p0, p0, Lx/xo5j;->x3u4:Lx/xkok;

    iget-short p0, p0, Lx/xkok;->x3u4:S

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v1

    iget-object v1, v1, Lx/x15f;->x3u4:Lx/x7cd;

    invoke-static {}, Lx/x92o;->x3u4()J

    move-result-wide v2

    if-eqz v1, :cond_53

    iget-boolean v4, v1, Lx/x7cd;->x5p9:Z

    if-eqz v4, :cond_53

    iget v4, v1, Lx/x7cd;->xjn4:I

    if-ne v4, p0, :cond_53

    iget-wide v4, v1, Lx/x7cd;->xiln:J

    cmp-long p0, v4, v2

    if-gtz p0, :cond_3c

    goto :goto_53

    :cond_3c
    new-instance p0, Ljava/lang/StringBuffer;

    const-string v0, "\u0110\u1ec7 t\u1eed: C\u00f2n l\u1ea1i "

    invoke-direct {p0, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-wide v0, v1, Lx/x7cd;->xiln:J

    sub-long/2addr v0, v2

    invoke-static {v0, v1}, Lx/xg8h;->x3u4(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_53
    :goto_53
    return-object v0

    :cond_54
    add-int/lit8 v2, v2, 0x1

    goto :goto_15

    :cond_57
    :goto_57
    return-object v0
.end method

.method private static x3u4(Lx/x7cd;Lx/xyhq;)Lx/x9io;
    .registers 15

    iget-byte v0, p0, Lx/x7cd;->xt2k:B

    const/4 v1, 0x0

    if-nez v0, :cond_8

    sput-object v1, Lx/xg8h;->x004:Lx/x9io;

    return-object v1

    :cond_8
    iget-byte v0, p0, Lx/x7cd;->xt2k:B

    const/4 v2, 0x2

    if-ne v0, v2, :cond_14

    invoke-static {p1}, Lx/xg8h;->xvkd(Lx/xyhq;)Lx/x9io;

    move-result-object v0

    if-eqz v0, :cond_16

    return-object v0

    :cond_14
    sput-object v1, Lx/xg8h;->x004:Lx/x9io;

    :cond_16
    iget-byte v0, p0, Lx/x7cd;->xt2k:B

    const/4 v3, 0x1

    if-ne v0, v3, :cond_33

    sget-object v0, Lx/xg8h;->xvkd:Lx/xyhq;

    invoke-static {v0}, Lx/xg8h;->xvkd(Lx/xyhq;)Z

    move-result v0

    if-eqz v0, :cond_24

    return-object v1

    :cond_24
    sput-object v1, Lx/xg8h;->xvkd:Lx/xyhq;

    sget-object v0, Lx/xg8h;->xyhq:Lx/x9io;

    invoke-static {v0}, Lx/xg8h;->x3u4(Lx/x9io;)Z

    move-result v0

    if-eqz v0, :cond_31

    sget-object p0, Lx/xg8h;->xyhq:Lx/x9io;

    return-object p0

    :cond_31
    sput-object v1, Lx/xg8h;->xyhq:Lx/x9io;

    :cond_33
    iget-object v0, p1, Lx/xyhq;->x3u4:Lx/x9io;

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    const/16 v7, 0x12c

    if-eqz v0, :cond_73

    iget-wide v8, v0, Lx/x9io;->xvkd:J

    cmp-long v10, v8, v4

    if-lez v10, :cond_73

    iget-boolean v8, v0, Lx/x9io;->xv4z:Z

    if-nez v8, :cond_73

    invoke-static {v0}, Lx/xm4j;->xvkd(Lx/x9io;)Z

    move-result v8

    if-eqz v8, :cond_73

    iget-byte v8, p0, Lx/x7cd;->xt2k:B

    if-ne v8, v3, :cond_59

    iget v8, v0, Lx/x9io;->x1oh:I

    iget v9, v0, Lx/x9io;->xv4z:I

    invoke-static {v8, v9, v7}, Lx/xg8h;->x3u4(III)Z

    move-result v8

    goto :goto_6a

    :cond_59
    iget v8, p1, Lx/xyhq;->xvkd:I

    iget v9, p1, Lx/xyhq;->xyhq:I

    iget v10, v0, Lx/x9io;->x1oh:I

    iget v11, v0, Lx/x9io;->xv4z:I

    invoke-static {v8, v9, v10, v11}, Lx/xg8h;->x3u4(IIII)I

    move-result v8

    if-gt v8, v7, :cond_69

    const/4 v8, 0x1

    goto :goto_6a

    :cond_69
    const/4 v8, 0x0

    :goto_6a
    if-eqz v8, :cond_73

    iget-byte p0, p0, Lx/x7cd;->xt2k:B

    if-ne p0, v2, :cond_72

    sput-object v0, Lx/xg8h;->x004:Lx/x9io;

    :cond_72
    return-object v0

    :cond_73
    const v0, 0xf423f

    :goto_76
    sget-object v8, Lx/x1at;->xz82:Lx/xfi1;

    invoke-virtual {v8}, Lx/xfi1;->size()I

    move-result v8

    if-lt v6, v8, :cond_87

    if-eqz v1, :cond_86

    iget-byte p0, p0, Lx/x7cd;->xt2k:B

    if-ne p0, v2, :cond_86

    sput-object v1, Lx/xg8h;->x004:Lx/x9io;

    :cond_86
    return-object v1

    :cond_87
    sget-object v8, Lx/x1at;->xz82:Lx/xfi1;

    invoke-virtual {v8, v6}, Lx/xfi1;->elementAt(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lx/x9io;

    if-eqz v8, :cond_c4

    iget-wide v9, v8, Lx/x9io;->xvkd:J

    cmp-long v11, v9, v4

    if-lez v11, :cond_c4

    iget-boolean v9, v8, Lx/x9io;->xv4z:Z

    if-nez v9, :cond_c4

    invoke-static {v8}, Lx/xm4j;->xvkd(Lx/x9io;)Z

    move-result v9

    if-nez v9, :cond_a2

    goto :goto_c4

    :cond_a2
    iget v9, p1, Lx/xyhq;->xvkd:I

    iget v10, p1, Lx/xyhq;->xyhq:I

    iget v11, v8, Lx/x9io;->x1oh:I

    iget v12, v8, Lx/x9io;->xv4z:I

    invoke-static {v9, v10, v11, v12}, Lx/xg8h;->x3u4(IIII)I

    move-result v9

    iget-byte v10, p0, Lx/x7cd;->xt2k:B

    if-ne v10, v3, :cond_bd

    iget v10, v8, Lx/x9io;->x1oh:I

    iget v11, v8, Lx/x9io;->xv4z:I

    invoke-static {v10, v11, v7}, Lx/xg8h;->x3u4(III)Z

    move-result v10

    if-nez v10, :cond_c0

    goto :goto_c4

    :cond_bd
    if-le v9, v7, :cond_c0

    goto :goto_c4

    :cond_c0
    if-ge v9, v0, :cond_c4

    move-object v1, v8

    move v0, v9

    :cond_c4
    :goto_c4
    add-int/lit8 v6, v6, 0x1

    goto :goto_76
.end method

.method private static x3u4(Lx/xyhq;)Lx/x9io;
    .registers 10

    const/4 v0, 0x0

    const v1, 0x7fffffff

    const/4 v2, 0x0

    :goto_5
    sget-object v3, Lx/x1at;->xz82:Lx/xfi1;

    invoke-virtual {v3}, Lx/xfi1;->size()I

    move-result v3

    if-lt v2, v3, :cond_e

    return-object v0

    :cond_e
    sget-object v3, Lx/x1at;->xz82:Lx/xfi1;

    invoke-virtual {v3, v2}, Lx/xfi1;->elementAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lx/x9io;

    if-eqz v3, :cond_38

    iget-wide v4, v3, Lx/x9io;->xvkd:J

    const-wide/16 v6, 0x0

    cmp-long v8, v4, v6

    if-lez v8, :cond_38

    iget-boolean v4, v3, Lx/x9io;->xv4z:Z

    if-nez v4, :cond_38

    invoke-static {v3}, Lx/xm4j;->xvkd(Lx/x9io;)Z

    move-result v4

    if-nez v4, :cond_2b

    goto :goto_38

    :cond_2b
    iget v4, v3, Lx/x9io;->x1oh:I

    iget v5, p0, Lx/xyhq;->xvkd:I

    sub-int/2addr v4, v5

    invoke-static {v4}, Lx/xg8h;->x4qd(I)I

    move-result v4

    if-ge v4, v1, :cond_38

    move-object v0, v3

    move v1, v4

    :cond_38
    :goto_38
    add-int/lit8 v2, v2, 0x1

    goto :goto_5
.end method

.method private static x3u4(Lx/x7cd;)Lx/xe73;
    .registers 6

    const/4 v0, 0x0

    if-eqz p0, :cond_25

    iget-object v1, p0, Lx/x7cd;->x004:[Lx/xe73;

    if-nez v1, :cond_8

    goto :goto_25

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

    if-eqz v2, :cond_22

    invoke-virtual {v2}, Lx/xe73;->x3u4()Z

    move-result v3

    if-nez v3, :cond_22

    iget v3, v2, Lx/xe73;->x3u4:I

    const/16 v4, 0x703

    if-ne v3, v4, :cond_22

    return-object v2

    :cond_22
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    :cond_25
    :goto_25
    return-object v0
.end method

.method private static x3u4(Lx/xki7;)Lx/xki7;
    .registers 4

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    new-instance v0, Lx/xki7;

    invoke-direct {v0}, Lx/xki7;-><init>()V

    iget-object v1, p0, Lx/xki7;->x3u4:Lx/xfxq;

    iput-object v1, v0, Lx/xki7;->x3u4:Lx/xfxq;

    iget-short v1, p0, Lx/xki7;->x3u4:S

    iput-short v1, v0, Lx/xki7;->x3u4:S

    iget v1, p0, Lx/xki7;->x3u4:I

    iput v1, v0, Lx/xki7;->x3u4:I

    iget-wide v1, p0, Lx/xki7;->x3u4:J

    iput-wide v1, v0, Lx/xki7;->x3u4:J

    iget v1, p0, Lx/xki7;->xvkd:I

    iput v1, v0, Lx/xki7;->xvkd:I

    iget v1, p0, Lx/xki7;->xyhq:I

    iput v1, v0, Lx/xki7;->xyhq:I

    iget v1, p0, Lx/xki7;->x004:I

    iput v1, v0, Lx/xki7;->x004:I

    iget v1, p0, Lx/xki7;->x4qd:I

    iput v1, v0, Lx/xki7;->x4qd:I

    iget-short v1, p0, Lx/xki7;->xvkd:S

    iput-short v1, v0, Lx/xki7;->xvkd:S

    iget-object p0, p0, Lx/xki7;->x3u4:Ljava/lang/String;

    iput-object p0, v0, Lx/xki7;->x3u4:Ljava/lang/String;

    return-object v0
.end method

.method private static x3u4(Lx/xyhq;IJ)Lx/xki7;
    .registers 9

    iget-object v0, p0, Lx/xyhq;->x3u4:[Lx/xki7;

    const/4 v1, 0x0

    if-eqz v0, :cond_4f

    iget-object v0, p0, Lx/xyhq;->x3u4:[Lx/xki7;

    array-length v0, v0

    if-nez v0, :cond_b

    goto :goto_4f

    :cond_b
    iget-object v0, p0, Lx/xyhq;->x3u4:[Lx/xki7;

    array-length v0, v0

    const/4 v2, 0x2

    if-le v0, v2, :cond_2e

    iget-object v0, p0, Lx/xyhq;->x3u4:[Lx/xki7;

    aget-object v0, v0, v2

    if-eqz v0, :cond_2e

    iget-object v2, v0, Lx/xki7;->x3u4:Lx/xfxq;

    if-eqz v2, :cond_2e

    iget-object v2, v0, Lx/xki7;->x3u4:Lx/xfxq;

    iget-byte v2, v2, Lx/xfxq;->x3u4:B

    const/16 v3, 0x9

    if-ne v2, v3, :cond_2e

    iget-wide v2, v0, Lx/xki7;->xvkd:J

    sub-long/2addr p2, v2

    iget v2, v0, Lx/xki7;->xvkd:I

    int-to-long v2, v2

    cmp-long v4, p2, v2

    if-ltz v4, :cond_2e

    return-object v0

    :cond_2e
    const/16 p2, 0x32

    if-le p1, p2, :cond_43

    iget-object p1, p0, Lx/xyhq;->x3u4:[Lx/xki7;

    array-length p1, p1

    const/4 p2, 0x1

    if-le p1, p2, :cond_43

    iget-object p1, p0, Lx/xyhq;->x3u4:[Lx/xki7;

    aget-object p1, p1, p2

    if-eqz p1, :cond_43

    iget-object p2, p1, Lx/xki7;->x3u4:Lx/xfxq;

    if-eqz p2, :cond_43

    return-object p1

    :cond_43
    iget-object p0, p0, Lx/xyhq;->x3u4:[Lx/xki7;

    const/4 p1, 0x0

    aget-object p0, p0, p1

    if-eqz p0, :cond_4f

    iget-object p1, p0, Lx/xki7;->x3u4:Lx/xfxq;

    if-eqz p1, :cond_4f

    move-object v1, p0

    :cond_4f
    :goto_4f
    return-object v1
.end method

.method public static x3u4()Lx/xyhq;
    .registers 4

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v0

    iget-object v0, v0, Lx/x15f;->x3u4:Lx/x7cd;

    const/4 v1, 0x0

    if-eqz v0, :cond_3a

    iget-boolean v2, v0, Lx/x7cd;->x5p9:Z

    if-eqz v2, :cond_3a

    iget v2, v0, Lx/x7cd;->x7pr:I

    if-lez v2, :cond_3a

    iget-byte v2, v0, Lx/x7cd;->xt2k:B

    const/4 v3, 0x3

    if-eq v2, v3, :cond_3a

    iget-byte v2, v0, Lx/x7cd;->xt2k:B

    const/4 v3, 0x4

    if-eq v2, v3, :cond_3a

    iget-byte v0, v0, Lx/x7cd;->x38g:B

    if-eqz v0, :cond_20

    goto :goto_3a

    :cond_20
    invoke-static {}, Lx/xyhq;->xyhq()Lx/xyhq;

    move-result-object v0

    const/4 v2, 0x0

    :goto_25
    sget-object v3, Lx/x1at;->x004:Lx/xfi1;

    invoke-virtual {v3}, Lx/xfi1;->size()I

    move-result v3

    if-lt v2, v3, :cond_2e

    return-object v1

    :cond_2e
    sget-object v3, Lx/x1at;->x004:Lx/xfi1;

    invoke-virtual {v3, v2}, Lx/xfi1;->elementAt(I)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v0, :cond_37

    return-object v0

    :cond_37
    add-int/lit8 v2, v2, 0x1

    goto :goto_25

    :cond_3a
    :goto_3a
    return-object v1
.end method

.method private static x3u4(Lx/x7cd;)Lx/xyhq;
    .registers 5

    invoke-static {}, Lx/xyhq;->xyhq()Lx/xyhq;

    move-result-object v0

    sget v1, Lx/x2qg;->xz82:I

    invoke-static {v1}, Lx/xg8h;->x9xs(I)Z

    move-result v1

    if-eqz v1, :cond_10

    invoke-static {}, Lx/xg8h;->x652()V

    return-object v0

    :cond_10
    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_12
    sget-object v3, Lx/x1at;->x004:Lx/xfi1;

    invoke-virtual {v3}, Lx/xfi1;->size()I

    move-result v3

    if-lt v2, v3, :cond_54

    invoke-static {p0}, Lx/xg8h;->xvkd(Lx/x7cd;)Lx/xyhq;

    invoke-static {}, Lx/xyhq;->x3u4()Lx/xyhq;

    move-result-object p0

    iget v2, p0, Lx/xyhq;->xvkd:I

    iput v2, v0, Lx/xyhq;->xvkd:I

    iget p0, p0, Lx/xyhq;->xyhq:I

    iput p0, v0, Lx/xyhq;->xyhq:I

    iget p0, v0, Lx/xyhq;->xvkd:I

    iput p0, v0, Lx/xyhq;->x9jw:I

    iget p0, v0, Lx/xyhq;->xyhq:I

    iput p0, v0, Lx/xyhq;->xo5j:I

    const/4 p0, 0x0

    iput-object p0, v0, Lx/xyhq;->x3u4:Lx/xuxs;

    iget-object p0, v0, Lx/xyhq;->xz82:Lx/xfi1;

    invoke-virtual {p0}, Lx/xfi1;->x3u4()V

    iput v1, v0, Lx/xyhq;->x4qd:I

    iput v1, v0, Lx/xyhq;->x004:I

    iget p0, v0, Lx/xyhq;->xvkd:I

    iget v1, v0, Lx/xyhq;->xyhq:I

    const/4 v2, 0x2

    invoke-static {p0, v1, v2}, Lx/x2qg;->x3u4(III)Z

    move-result p0

    if-eqz p0, :cond_4a

    const/4 p0, 0x1

    goto :goto_4b

    :cond_4a
    const/4 p0, 0x4

    :goto_4b
    int-to-byte p0, p0

    iput p0, v0, Lx/xyhq;->x1oh:I

    sget-object p0, Lx/x1at;->x004:Lx/xfi1;

    invoke-virtual {p0, v0}, Lx/xfi1;->x3u4(Ljava/lang/Object;)V

    goto :goto_5c

    :cond_54
    sget-object v3, Lx/x1at;->x004:Lx/xfi1;

    invoke-virtual {v3, v2}, Lx/xfi1;->elementAt(I)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v0, :cond_5d

    :goto_5c
    return-object v0

    :cond_5d
    add-int/lit8 v2, v2, 0x1

    goto :goto_12
.end method

.method private static x3u4(Lx/x7cd;Lx/xyhq;)Lx/xyhq;
    .registers 9

    iget-byte v0, p0, Lx/x7cd;->xt2k:B

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return-object v1

    :cond_6
    iget-byte v0, p0, Lx/x7cd;->xt2k:B

    const/4 v2, 0x2

    if-ne v0, v2, :cond_3f

    invoke-static {p1}, Lx/xg8h;->xvkd(Lx/xyhq;)Lx/x9io;

    move-result-object v0

    if-eqz v0, :cond_12

    return-object v1

    :cond_12
    if-nez p1, :cond_16

    move-object v0, v1

    goto :goto_18

    :cond_16
    iget-object v0, p1, Lx/xyhq;->x3u4:Lx/x9io;

    :goto_18
    if-eqz v0, :cond_3f

    iget-wide v2, v0, Lx/x9io;->xvkd:J

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-lez v6, :cond_3f

    iget-boolean v2, v0, Lx/x9io;->xv4z:Z

    if-nez v2, :cond_3f

    invoke-static {v0}, Lx/xm4j;->xvkd(Lx/x9io;)Z

    move-result v2

    if-eqz v2, :cond_3f

    iget v2, p1, Lx/xyhq;->xvkd:I

    iget v3, p1, Lx/xyhq;->xyhq:I

    iget v4, v0, Lx/x9io;->x1oh:I

    iget v5, v0, Lx/x9io;->xv4z:I

    invoke-static {v2, v3, v4, v5}, Lx/xg8h;->x3u4(IIII)I

    move-result v2

    const/16 v3, 0x12c

    if-gt v2, v3, :cond_3f

    sput-object v0, Lx/xg8h;->x004:Lx/x9io;

    return-object v1

    :cond_3f
    iget-byte p0, p0, Lx/x7cd;->xt2k:B

    const/4 v0, 0x1

    if-ne p0, v0, :cond_61

    sget-object p0, Lx/xg8h;->xyhq:Lx/x9io;

    invoke-static {p0}, Lx/xg8h;->x3u4(Lx/x9io;)Z

    move-result p0

    if-eqz p0, :cond_4d

    return-object v1

    :cond_4d
    sput-object v1, Lx/xg8h;->xyhq:Lx/x9io;

    sget-object p0, Lx/xg8h;->xvkd:Lx/xyhq;

    invoke-static {p0}, Lx/xg8h;->xvkd(Lx/xyhq;)Z

    move-result p0

    if-eqz p0, :cond_5a

    sget-object p0, Lx/xg8h;->xvkd:Lx/xyhq;

    return-object p0

    :cond_5a
    sput-object v1, Lx/xg8h;->xvkd:Lx/xyhq;

    invoke-static {p1}, Lx/xg8h;->xvkd(Lx/xyhq;)Lx/xyhq;

    move-result-object p0

    return-object p0

    :cond_61
    iget p0, p1, Lx/xyhq;->xvkd:I

    iget p1, p1, Lx/xyhq;->xyhq:I

    const/16 v0, 0xc8

    invoke-static {p0, p1, v0}, Lx/xm4j;->x3u4(III)Lx/xyhq;

    move-result-object p0

    return-object p0
.end method

.method private static x3u4(Lx/xyhq;)Lx/xyhq;
    .registers 11

    invoke-static {}, Lx/xyhq;->x3u4()Lx/xyhq;

    move-result-object v0

    const/4 v1, 0x0

    const v2, 0x7fffffff

    const/4 v3, 0x0

    :goto_9
    sget-object v4, Lx/x1at;->x004:Lx/xfi1;

    invoke-virtual {v4}, Lx/xfi1;->size()I

    move-result v4

    if-lt v3, v4, :cond_12

    return-object v1

    :cond_12
    sget-object v4, Lx/x1at;->x004:Lx/xfi1;

    invoke-virtual {v4, v3}, Lx/xfi1;->elementAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lx/xyhq;

    if-eqz v4, :cond_51

    if-eq v4, p0, :cond_51

    if-eq v4, v0, :cond_51

    iget-wide v5, v4, Lx/xyhq;->xyhq:J

    const-wide/16 v7, 0x0

    cmp-long v9, v5, v7

    if-lez v9, :cond_51

    invoke-static {v4}, Lx/x296;->x3u4(Lx/xyhq;)Z

    move-result v5

    if-eqz v5, :cond_2f

    goto :goto_51

    :cond_2f
    invoke-static {v4}, Lx/xm4j;->xyhq(Lx/xyhq;)Z

    move-result v5

    iget v6, v4, Lx/xyhq;->x652:I

    invoke-static {v6}, Lx/xle6;->x3u4(I)Z

    move-result v6

    if-eqz v6, :cond_41

    iget v5, v4, Lx/xyhq;->x652:I

    invoke-static {v5}, Lx/xle6;->xvkd(I)Z

    move-result v5

    :cond_41
    if-nez v5, :cond_44

    goto :goto_51

    :cond_44
    iget v5, v4, Lx/xyhq;->xvkd:I

    iget v6, p0, Lx/xyhq;->xvkd:I

    sub-int/2addr v5, v6

    invoke-static {v5}, Lx/xg8h;->x4qd(I)I

    move-result v5

    if-ge v5, v2, :cond_51

    move-object v1, v4

    move v2, v5

    :cond_51
    :goto_51
    add-int/lit8 v3, v3, 0x1

    goto :goto_9
.end method

.method private static x3u4(B)S
    .registers 2

    if-nez p0, :cond_5

    const/16 p0, 0x130

    goto :goto_d

    :cond_5
    const/4 v0, 0x1

    if-ne p0, v0, :cond_b

    const/16 p0, 0x131

    goto :goto_d

    :cond_b
    const/16 p0, 0x12f

    :goto_d
    int-to-short p0, p0

    return p0
.end method

.method static x3u4(BI)S
    .registers 7

    const/4 v0, 0x3

    new-array v1, v0, [S

    fill-array-data v1, :array_26

    new-array v2, v0, [S

    fill-array-data v2, :array_2e

    new-array v3, v0, [S

    fill-array-data v3, :array_36

    new-array v0, v0, [[S

    const/4 v4, 0x0

    aput-object v1, v0, v4

    const/4 v1, 0x1

    aput-object v2, v0, v1

    const/4 v1, 0x2

    aput-object v3, v0, v1

    if-ltz p0, :cond_1f

    if-le p0, v1, :cond_20

    :cond_1f
    const/4 p0, 0x0

    :cond_20
    aget-object p0, v0, p0

    aget-short p0, p0, p1

    return p0

    nop

    :array_26
    .array-data 2
        0x11ds
        0x11es
        0x11fs
    .end array-data

    nop

    :array_2e
    .array-data 2
        0x120s
        0x121s
        0x122s
    .end array-data

    nop

    :array_36
    .array-data 2
        0x11as
        0x11bs
        0x11cs
    .end array-data
.end method

.method private static x3u4(Lx/x7cd;)S
    .registers 3

    iget-byte v0, p0, Lx/x7cd;->xjjj:B

    const/4 v1, 0x1

    if-ne v0, v1, :cond_8

    const/16 p0, 0x129

    return p0

    :cond_8
    iget-byte v0, p0, Lx/x7cd;->xjjj:B

    const/4 v1, 0x2

    if-ne v0, v1, :cond_10

    const/16 p0, 0x3b2

    return p0

    :cond_10
    iget-byte v0, p0, Lx/x7cd;->xjjj:B

    const/4 v1, 0x3

    if-ne v0, v1, :cond_18

    const/16 p0, 0x58e

    return p0

    :cond_18
    iget-byte v0, p0, Lx/x7cd;->xjjj:B

    const/4 v1, 0x4

    if-ne v0, v1, :cond_20

    const/16 p0, 0x36c

    return p0

    :cond_20
    iget-byte p0, p0, Lx/x7cd;->xmrf:B

    invoke-static {p0}, Lx/xg8h;->x3u4(B)S

    move-result p0

    return p0
.end method

.method static x3u4()V
    .registers 5

    invoke-static {}, Lx/xc6c;->x4qd()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v0

    iget-object v0, v0, Lx/x15f;->x3u4:Lx/x7cd;

    invoke-static {v0}, Lx/xg8h;->x3u4(Lx/x7cd;)Lx/xe73;

    move-result-object v1

    if-nez v1, :cond_19

    const-string v0, "B\u1ea1n ch\u01b0a c\u00f3 b\u00ecnh h\u00fat n\u0103ng l\u01b0\u1ee3ng trong h\u00e0nh trang"

    invoke-static {v0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return-void

    :cond_19
    const/16 v2, 0xfa

    invoke-virtual {v1, v2}, Lx/xe73;->x3u4(I)I

    move-result v2

    const-string v3, "B\u00ecnh h\u00fat n\u0103ng l\u01b0\u1ee3ng \u0111\u00e3 \u0111\u1ea7y 3000 Kilis"

    const/16 v4, 0xbb8

    if-ne v2, v4, :cond_29

    invoke-static {v3}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return-void

    :cond_29
    invoke-static {v1, v4}, Lx/xg8h;->x3u4(Lx/xe73;I)V

    invoke-static {v0}, Lx/xe91;->x3u4(Lx/x7cd;)V

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v0

    invoke-virtual {v0}, Lx/x15f;->xyhq()V

    invoke-static {v3}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return-void
.end method

.method private static x3u4(B)V
    .registers 4

    :try_start_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    new-instance v1, Ljava/io/DataOutputStream;

    invoke-direct {v1, v0}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    invoke-virtual {v1, p0}, Ljava/io/DataOutputStream;->writeByte(I)V

    invoke-static {}, Lx/xyhq;->x3u4()Lx/xyhq;

    move-result-object p0

    iget p0, p0, Lx/xyhq;->x652:I

    invoke-virtual {v1, p0}, Ljava/io/DataOutputStream;->writeInt(I)V

    invoke-virtual {v1}, Ljava/io/DataOutputStream;->flush()V

    invoke-static {}, Lx/x9xs;->x3u4()Lx/x9xs;

    move-result-object p0

    new-instance v1, Lx/xcor;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    const/16 v2, 0x7d

    invoke-direct {v1, v2, v0}, Lx/xcor;-><init>(B[B)V

    invoke-virtual {p0, v1}, Lx/x9xs;->x3u4(Lx/xcor;)V
    :try_end_2b
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_2b} :catch_2c

    goto :goto_2f

    :catch_2c
    move-exception p0

    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    :goto_2f
    return-void
.end method

.method public static x3u4(I)V
    .registers 2

    const/4 v0, 0x0

    invoke-static {v0, p0}, Lx/xg8h;->xyhq(II)V

    return-void
.end method

.method public static x3u4(II)V
    .registers 12

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v0

    iget-object v0, v0, Lx/x15f;->x3u4:Lx/x7cd;

    if-eqz v0, :cond_127

    iget-boolean v1, v0, Lx/x7cd;->x5p9:Z

    if-eqz v1, :cond_127

    if-ltz p1, :cond_127

    iget-object v1, v0, Lx/x7cd;->xvkd:[Lx/xe73;

    array-length v1, v1

    if-lt p1, v1, :cond_15

    goto/16 :goto_127

    :cond_15
    iget-object v1, v0, Lx/x7cd;->xvkd:[Lx/xe73;

    aget-object v1, v1, p1

    if-eqz v1, :cond_127

    invoke-virtual {v1}, Lx/xe73;->x3u4()Z

    move-result v2

    if-eqz v2, :cond_23

    goto/16 :goto_127

    :cond_23
    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez p0, :cond_c0

    iget p0, v1, Lx/xe73;->x3u4:I

    invoke-static {p0}, Lx/xg8h;->xyhq(I)Z

    move-result p0

    if-eqz p0, :cond_33

    invoke-static {v3, p1}, Lx/xg8h;->xyhq(II)V

    return-void

    :cond_33
    iget p0, v1, Lx/xe73;->x3u4:I

    int-to-short p0, p0

    invoke-static {p0}, Lx/xs7o;->x3u4(S)Lx/xkok;

    move-result-object p0

    if-nez p0, :cond_3e

    const/4 v4, -0x1

    goto :goto_44

    :cond_3e
    iget-byte v4, p0, Lx/xkok;->x3u4:B

    invoke-static {v0, v4}, Lx/xg8h;->xz82(Lx/x7cd;I)I

    move-result v4

    :goto_44
    if-ltz v4, :cond_4f

    iget-object p0, v0, Lx/x7cd;->xvkd:[Lx/xe73;

    invoke-static {v0, p0, p1}, Lx/xg8h;->x3u4(Lx/x7cd;[Lx/xe73;I)Z

    move-result v2

    move p0, v2

    goto/16 :goto_117

    :cond_4f
    if-eqz p0, :cond_a9

    iget-byte p0, p0, Lx/xkok;->x3u4:B

    const/4 v4, 0x6

    if-ne p0, v4, :cond_a9

    invoke-static {v1}, Lx/xbmw;->x3u4(Lx/xe73;)I

    move-result p0

    iget p1, v1, Lx/xe73;->x3u4:I

    invoke-static {p1}, Lx/xbmw;->x3u4(I)I

    move-result p1

    add-int/2addr p1, v3

    if-ge p1, v3, :cond_64

    const/4 p1, 0x1

    :cond_64
    invoke-static {v0}, Lx/xg8h;->xaqf(Lx/x7cd;)I

    move-result v4

    int-to-long v4, v4

    iget v6, v0, Lx/x7cd;->x7pr:I

    int-to-long v6, v6

    int-to-long v8, p0

    add-long/2addr v6, v8

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    long-to-int p0, v4

    iput p0, v0, Lx/x7cd;->x7pr:I

    invoke-static {v0}, Lx/xg8h;->x102(Lx/x7cd;)I

    move-result p0

    int-to-long v4, p0

    iget p0, v0, Lx/x7cd;->xvy0:I

    int-to-long v6, p0

    add-long/2addr v6, v8

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    long-to-int p0, v4

    iput p0, v0, Lx/x7cd;->xvy0:I

    iget p0, v0, Lx/x7cd;->x4c3:I

    mul-int/lit8 p1, p1, 0x64

    add-int/2addr p0, p1

    iget p1, v0, Lx/x7cd;->xj8y:I

    invoke-static {p0, v2, p1}, Lx/xg8h;->xvkd(III)I

    move-result p0

    iput p0, v0, Lx/x7cd;->x4c3:I

    iget p0, v1, Lx/xe73;->xvkd:I

    sub-int/2addr p0, v3

    iput p0, v1, Lx/xe73;->xvkd:I

    iget p0, v1, Lx/xe73;->xvkd:I

    if-gtz p0, :cond_9e

    invoke-virtual {v1}, Lx/xe73;->x3u4()V

    :cond_9e
    invoke-static {}, Lx/xyhq;->xyhq()Lx/xyhq;

    move-result-object p0

    invoke-static {v0, p0}, Lx/xg8h;->xyhq(Lx/x7cd;Lx/xyhq;)V

    invoke-static {p0}, Lx/xg8h;->x4qd(Lx/xyhq;)V

    goto :goto_113

    :cond_a9
    iget p0, v1, Lx/xe73;->x3u4:I

    const/16 v4, 0x191

    if-ne p0, v4, :cond_b3

    invoke-static {p1}, Lx/xg8h;->xyhq(I)V

    return-void

    :cond_b3
    invoke-static {v0, v1}, Lx/xg8h;->x3u4(Lx/x7cd;Lx/xe73;)Z

    move-result p0

    if-eqz p0, :cond_ba

    goto :goto_113

    :cond_ba
    const-string p0, "\u0110\u1ec7 t\u1eed kh\u00f4ng th\u1ec3 s\u1eed d\u1ee5ng v\u1eadt ph\u1ea9m n\u00e0y"

    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    goto :goto_116

    :cond_c0
    if-ne p0, v3, :cond_103

    iget-object p0, v0, Lx/x7cd;->x004:[Lx/xe73;

    invoke-static {p0, v1}, Lx/xkj0;->x3u4([Lx/xe73;Lx/xe73;)I

    move-result p0

    if-gez p0, :cond_d0

    const-string p0, "H\u00e0nh trang \u0111\u00e3 \u0111\u1ea7y"

    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return-void

    :cond_d0
    iget-object v4, v0, Lx/x7cd;->x004:[Lx/xe73;

    aget-object v4, v4, p0

    if-eqz v4, :cond_f6

    iget-object v4, v0, Lx/x7cd;->x004:[Lx/xe73;

    aget-object v4, v4, p0

    invoke-virtual {v4}, Lx/xe73;->x3u4()Z

    move-result v4

    if-nez v4, :cond_f6

    iget-object v4, v0, Lx/x7cd;->x004:[Lx/xe73;

    aget-object v4, v4, p0

    invoke-static {v4, v1}, Lx/x6gh;->x3u4(Lx/xe73;Lx/xe73;)Z

    move-result v4

    if-nez v4, :cond_fa

    iget-object v4, v0, Lx/x7cd;->x004:[Lx/xe73;

    aget-object p0, v4, p0

    iget v4, p0, Lx/xe73;->xvkd:I

    iget v1, v1, Lx/xe73;->xvkd:I

    add-int/2addr v4, v1

    iput v4, p0, Lx/xe73;->xvkd:I

    goto :goto_fa

    :cond_f6
    iget-object v4, v0, Lx/x7cd;->x004:[Lx/xe73;

    aput-object v1, v4, p0

    :cond_fa
    :goto_fa
    iget-object p0, v0, Lx/x7cd;->xvkd:[Lx/xe73;

    invoke-static {}, Lx/xe73;->x3u4()Lx/xe73;

    move-result-object v1

    aput-object v1, p0, p1

    goto :goto_113

    :cond_103
    const/4 v1, 0x2

    if-ne p0, v1, :cond_116

    iget-object p0, v0, Lx/x7cd;->xvkd:[Lx/xe73;

    invoke-static {}, Lx/xe73;->x3u4()Lx/xe73;

    move-result-object v1

    aput-object v1, p0, p1

    const-string p0, "\u0110\u00e3 b\u1ecf v\u1eadt ph\u1ea9m"

    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    :goto_113
    const/4 p0, 0x0

    const/4 v2, 0x1

    goto :goto_117

    :cond_116
    :goto_116
    const/4 p0, 0x0

    :goto_117
    if-nez v2, :cond_11a

    return-void

    :cond_11a
    invoke-static {v0, p0}, Lx/x6gh;->x3u4(Lx/x7cd;Z)V

    invoke-static {v0}, Lx/xpp4;->x3u4(Lx/x7cd;)V

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object p0

    invoke-virtual {p0}, Lx/x15f;->xyhq()V

    :cond_127
    :goto_127
    return-void
.end method

.method public static x3u4(IZ)V
    .registers 10

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v0

    iget-object v0, v0, Lx/x15f;->x3u4:Lx/x7cd;

    if-eqz v0, :cond_ec

    iget-boolean v1, v0, Lx/x7cd;->x5p9:Z

    if-nez v1, :cond_e

    goto/16 :goto_ec

    :cond_e
    const/4 v1, 0x1

    if-ge p0, v1, :cond_12

    const/4 p0, 0x1

    :cond_12
    int-to-long v1, p0

    invoke-static {v0, v1, v2}, Lx/xg8h;->xvkd(Lx/x7cd;J)J

    move-result-wide v1

    invoke-static {}, Lx/xg8h;->x3u4()Lx/xyhq;

    move-result-object p0

    if-eqz p0, :cond_2e

    iget v3, p0, Lx/xyhq;->xvkd:I

    iget p0, p0, Lx/xyhq;->xyhq:I

    const/16 v4, 0x157

    invoke-static {v4, v3, p0}, Lx/x6gh;->x3u4(III)Z

    move-result p0

    if-eqz p0, :cond_2e

    const-wide/16 v3, 0x5

    div-long v3, v1, v3

    add-long/2addr v1, v3

    :cond_2e
    invoke-static {v0, v1, v2}, Lx/x9rn;->x3u4(Lx/x7cd;J)J

    move-result-wide v1

    iget-wide v3, v0, Lx/x7cd;->xwro:J

    invoke-static {v3, v4, v1, v2}, Lx/xvzj;->x3u4(JJ)J

    move-result-wide v1

    iget p0, v0, Lx/x7cd;->xqdt:I

    if-lez p0, :cond_42

    iget p0, v0, Lx/x7cd;->xqdt:I

    invoke-static {v1, v2, p0}, Lx/xg8h;->x3u4(JI)J

    move-result-wide v1

    :cond_42
    invoke-static {v0}, Lx/x6gh;->x5p9(Lx/x7cd;)Z

    move-result p0

    if-eqz p0, :cond_58

    const-wide v3, 0x3fffffffffffffffL    # 1.9999999999999998

    cmp-long p0, v1, v3

    if-gtz p0, :cond_53

    add-long/2addr v1, v1

    goto :goto_58

    :cond_53
    const-wide v1, 0x7fffffffffffffffL

    :cond_58
    :goto_58
    invoke-static {v1, v2}, Lx/x9rn;->x3u4(J)J

    move-result-wide v1

    invoke-static {}, Lx/xg8h;->x3u4()Lx/xyhq;

    move-result-object p0

    if-eqz p0, :cond_65

    iget-byte p0, p0, Lx/xyhq;->x4qd:B

    goto :goto_66

    :cond_65
    const/4 p0, 0x0

    :goto_66
    if-nez p0, :cond_70

    invoke-static {}, Lx/xyhq;->x3u4()Lx/xyhq;

    move-result-object v3

    if-eqz v3, :cond_70

    iget-byte p0, v3, Lx/xyhq;->x4qd:B

    :cond_70
    invoke-static {v1, v2, p0}, Lx/xq8f;->x3u4(JI)J

    move-result-wide v1

    iget-wide v3, v0, Lx/x7cd;->xwro:J

    invoke-static {v3, v4, v1, v2}, Lx/xvzj;->xvkd(JJ)J

    move-result-wide v1

    const-wide/16 v3, 0x1

    cmp-long p0, v1, v3

    if-gez p0, :cond_81

    move-wide v1, v3

    :cond_81
    if-eqz p1, :cond_84

    goto :goto_85

    :cond_84
    move-wide v3, v1

    :goto_85
    invoke-static {v0, v3, v4}, Lx/xc40;->xvkd(Lx/x7cd;J)J

    move-result-wide p0

    invoke-static {v0, p0, p1, p0, p1}, Lx/xpp4;->xvkd(Lx/x7cd;JJ)J

    move-result-wide p0

    const-wide/16 v1, 0x2

    div-long v1, p0, v1

    iget-wide v3, v0, Lx/x7cd;->x4qd:J

    invoke-static {v3, v4, v1, v2}, Lx/xvzj;->xvkd(JJ)J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-lez v5, :cond_bb

    invoke-static {v0, v1, v2, v1, v2}, Lx/xpp4;->x3u4(Lx/x7cd;JJ)J

    move-result-wide v5

    cmp-long v7, v5, v3

    if-lez v7, :cond_a8

    invoke-static {v1, v2}, Lx/x0kf;->x3u4(J)V

    :cond_a8
    if-lez v7, :cond_ad

    invoke-static {v5, v6}, Lx/xle6;->xvkd(J)V

    :cond_ad
    invoke-static {}, Lx/xyhq;->x3u4()Lx/xyhq;

    move-result-object v1

    if-eqz v1, :cond_bb

    iget-wide v5, v0, Lx/x7cd;->x4qd:J

    iput-wide v5, v1, Lx/xyhq;->x3u4:J

    iget-wide v5, v0, Lx/x7cd;->xz82:J

    iput-wide v5, v1, Lx/xyhq;->xv4z:J

    :cond_bb
    invoke-static {v0}, Lx/xg8h;->xaqf(Lx/x7cd;)V

    invoke-static {}, Lx/xyhq;->xyhq()Lx/xyhq;

    move-result-object v1

    iget-wide v5, v0, Lx/x7cd;->x9jw:J

    iput-wide v5, v1, Lx/xyhq;->xv4z:J

    invoke-static {v0, v1}, Lx/xg8h;->x4qd(Lx/x7cd;Lx/xyhq;)V

    cmp-long v0, p0, v3

    if-lez v0, :cond_ec

    if-eqz v1, :cond_ec

    new-instance v0, Ljava/lang/StringBuffer;

    const-string v2, "+"

    invoke-direct {v0, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuffer;->append(J)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    iget v3, v1, Lx/xyhq;->xvkd:I

    iget p0, v1, Lx/xyhq;->xyhq:I

    iget p1, v1, Lx/xyhq;->x4f0:I

    sub-int v4, p0, p1

    const/4 v6, -0x4

    const/4 v7, 0x2

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Lx/x1at;->x3u4(Ljava/lang/String;IIIII)V

    :cond_ec
    :goto_ec
    return-void
.end method

.method static x3u4(J)V
    .registers 7

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v0

    iget-object v0, v0, Lx/x15f;->x3u4:Lx/x7cd;

    if-eqz v0, :cond_58

    iget-boolean v1, v0, Lx/x7cd;->x5p9:Z

    if-eqz v1, :cond_58

    iget v1, v0, Lx/x7cd;->x7pr:I

    if-lez v1, :cond_58

    const-wide/16 v1, 0x0

    cmp-long v3, p0, v1

    if-lez v3, :cond_58

    iget-byte v1, v0, Lx/x7cd;->x38g:B

    if-nez v1, :cond_58

    iget-byte v1, v0, Lx/x7cd;->xt2k:B

    const/4 v2, 0x4

    if-ne v1, v2, :cond_20

    goto :goto_58

    :cond_20
    invoke-static {}, Lx/xyhq;->xyhq()Lx/xyhq;

    move-result-object v1

    if-nez v1, :cond_27

    return-void

    :cond_27
    const/16 v2, 0x6c

    invoke-static {v0, v2}, Lx/xg8h;->x4qd(Lx/x7cd;I)I

    move-result v2

    const/16 v3, 0x6f

    invoke-static {v0, v3}, Lx/xg8h;->x4qd(Lx/x7cd;I)I

    move-result v3

    add-int/2addr v2, v3

    const/16 v3, 0x5a

    if-le v2, v3, :cond_3a

    const/16 v2, 0x5a

    :cond_3a
    if-lez v2, :cond_4a

    const/16 v3, 0x64

    invoke-static {v3}, Lx/xg8h;->x004(I)I

    move-result v3

    if-ge v3, v2, :cond_4a

    const-string p0, "H\u1ee5t"

    invoke-virtual {v1, p0}, Lx/xyhq;->x3u4(Ljava/lang/String;)V

    return-void

    :cond_4a
    iget v2, v0, Lx/x7cd;->x7pr:I

    int-to-long v2, v2

    cmp-long v4, p0, v2

    if-lez v4, :cond_54

    iget p0, v0, Lx/x7cd;->x7pr:I

    int-to-long p0, p0

    :cond_54
    const/4 v2, 0x0

    invoke-static {v0, v1, v2, p0, p1}, Lx/xg8h;->x3u4(Lx/x7cd;Lx/xyhq;Lx/x9io;J)V

    :cond_58
    :goto_58
    return-void
.end method

.method private static x3u4(Ljava/lang/String;)V
    .registers 2

    invoke-static {}, Lx/xyhq;->xyhq()Lx/xyhq;

    move-result-object v0

    if-eqz v0, :cond_9

    invoke-virtual {v0, p0}, Lx/xyhq;->x3u4(Ljava/lang/String;)V

    :cond_9
    return-void
.end method

.method public static x3u4(Lx/x7cd;)V
    .registers 8

    const/16 v0, 0x3bff

    invoke-static {v0}, Lx/xuq7;->x3u4(I)Lx/xuq7;

    move-result-object v1

    invoke-static {}, Lx/x92o;->x3u4()J

    move-result-wide v2

    if-eqz p0, :cond_3e

    iget-wide v4, p0, Lx/x7cd;->xo5j:J

    cmp-long v6, v4, v2

    if-gtz v6, :cond_13

    goto :goto_3e

    :cond_13
    iget-wide v4, p0, Lx/x7cd;->xo5j:J

    sub-long/2addr v4, v2

    const-wide/16 v2, 0x3e7

    add-long/2addr v4, v2

    const-wide/16 v2, 0x3e8

    div-long/2addr v4, v2

    long-to-int p0, v4

    if-nez v1, :cond_2a

    sget-object v1, Lx/xyhq;->x3u4:Ljava/util/Vector;

    new-instance v2, Lx/xuq7;

    invoke-direct {v2, v0, p0}, Lx/xuq7;-><init>(SI)V

    invoke-virtual {v1, v2}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto :goto_3d

    :cond_2a
    iget v0, v1, Lx/xuq7;->xvkd:I

    mul-int/lit8 v0, v0, 0x3c

    iget v2, v1, Lx/xuq7;->x3u4:I

    add-int/2addr v0, v2

    sub-int/2addr v0, p0

    invoke-static {v0}, Lx/xg8h;->x4qd(I)I

    move-result v0

    const/4 v2, 0x2

    if-le v0, v2, :cond_3d

    const/4 v0, 0x0

    invoke-virtual {v1, p0, v0}, Lx/xuq7;->x3u4(IZ)V

    :cond_3d
    :goto_3d
    return-void

    :cond_3e
    :goto_3e
    if-eqz v1, :cond_45

    sget-object p0, Lx/xyhq;->x3u4:Ljava/util/Vector;

    invoke-virtual {p0, v1}, Ljava/util/Vector;->removeElement(Ljava/lang/Object;)Z

    :cond_45
    return-void
.end method

.method private static x3u4(Lx/x7cd;BB)V
    .registers 12

    invoke-static {p0}, Lx/x6gh;->xvkd(Lx/x7cd;)V

    invoke-static {}, Lx/xg8h;->x652()V

    const-wide/16 v0, 0x0

    sput-wide v0, Lx/xg8h;->x5p9:J

    sput-wide v0, Lx/xg8h;->x1oh:J

    sput-wide v0, Lx/xg8h;->x9xs:J

    sput-wide v0, Lx/xg8h;->xv4z:J

    const/4 v2, 0x0

    sput-boolean v2, Lx/xg8h;->xyhq:Z

    sput-boolean v2, Lx/xg8h;->x004:Z

    sput-boolean v2, Lx/xg8h;->xz82:Z

    invoke-virtual {p0}, Lx/x7cd;->x004()V

    const/4 v3, 0x1

    iput-boolean v3, p0, Lx/x7cd;->x5p9:Z

    iput-byte p1, p0, Lx/x7cd;->xjjj:B

    const/4 v4, 0x4

    const/4 v5, 0x3

    const/4 v6, 0x2

    if-ne p1, v6, :cond_2a

    const-string p2, "Uub"

    iput-object p2, p0, Lx/x7cd;->xvkd:Ljava/lang/String;

    const/4 p2, 0x0

    goto :goto_43

    :cond_2a
    if-ne p1, v5, :cond_32

    const-string p2, "Kid Beer"

    iput-object p2, p0, Lx/x7cd;->xvkd:Ljava/lang/String;

    const/4 p2, 0x2

    goto :goto_43

    :cond_32
    if-ne p1, v4, :cond_3a

    const-string p2, "Kid Jiren"

    iput-object p2, p0, Lx/x7cd;->xvkd:Ljava/lang/String;

    const/4 p2, 0x1

    goto :goto_43

    :cond_3a
    if-ne p1, v3, :cond_3f

    const-string v7, "Mab\u01b0"

    goto :goto_41

    :cond_3f
    const-string v7, "\u0110\u1ec7 t\u1eed"

    :goto_41
    iput-object v7, p0, Lx/x7cd;->xvkd:Ljava/lang/String;

    :goto_43
    iput-byte p2, p0, Lx/x7cd;->xmrf:B

    if-lt p1, v6, :cond_4b

    if-gt p1, v4, :cond_4b

    const/4 p2, 0x1

    goto :goto_4c

    :cond_4b
    const/4 p2, 0x0

    :goto_4c
    if-eqz p2, :cond_54

    const-wide v7, 0x9502f9000L

    goto :goto_5c

    :cond_54
    if-ne p1, v3, :cond_5a

    const-wide/32 v7, 0x16e360

    goto :goto_5c

    :cond_5a
    const-wide/16 v7, 0x7d0

    :goto_5c
    iput-wide v7, p0, Lx/x7cd;->xwro:J

    iput-wide v0, p0, Lx/x7cd;->x9jw:J

    if-eqz p2, :cond_6e

    const p1, 0x61a80

    iput p1, p0, Lx/x7cd;->xymy:I

    iput p1, p0, Lx/x7cd;->xayl:I

    const/16 p1, 0x4e20

    iput p1, p0, Lx/x7cd;->xj6h:I

    goto :goto_a6

    :cond_6e
    const/16 v0, 0x4c

    const/16 v1, 0x42

    if-ne p1, v3, :cond_77

    const/16 v4, 0x4c

    goto :goto_79

    :cond_77
    const/16 v4, 0x42

    :goto_79
    invoke-static {v4}, Lx/xg8h;->x004(I)I

    move-result v4

    add-int/lit8 v4, v4, 0x28

    const/16 v7, 0x14

    mul-int/lit8 v4, v4, 0x14

    iput v4, p0, Lx/x7cd;->xymy:I

    if-ne p1, v3, :cond_88

    goto :goto_8a

    :cond_88
    const/16 v0, 0x42

    :goto_8a
    invoke-static {v0}, Lx/xg8h;->x004(I)I

    move-result v0

    add-int/lit8 v0, v0, 0x28

    mul-int/lit8 v0, v0, 0x14

    iput v0, p0, Lx/x7cd;->xayl:I

    if-ne p1, v3, :cond_98

    const/16 v7, 0x46

    :cond_98
    if-ne p1, v3, :cond_9d

    const/16 p1, 0x47

    goto :goto_9f

    :cond_9d
    const/16 p1, 0x1a

    :goto_9f
    invoke-static {p1}, Lx/xg8h;->x004(I)I

    move-result p1

    add-int/2addr v7, p1

    iput v7, p0, Lx/x7cd;->xj6h:I

    :goto_a6
    const/16 p1, 0x2a

    invoke-static {p1}, Lx/xg8h;->x004(I)I

    move-result p1

    add-int/lit8 p1, p1, 0x9

    iput p1, p0, Lx/x7cd;->xvyz:I

    invoke-static {v5}, Lx/xg8h;->x004(I)I

    move-result p1

    iput p1, p0, Lx/x7cd;->x322:I

    iget p1, p0, Lx/x7cd;->xymy:I

    iput p1, p0, Lx/x7cd;->x7pr:I

    iget p1, p0, Lx/x7cd;->xayl:I

    iput p1, p0, Lx/x7cd;->xvy0:I

    const/16 p1, 0x3e8

    iput p1, p0, Lx/x7cd;->xj8y:I

    iput p1, p0, Lx/x7cd;->x4c3:I

    invoke-static {v5}, Lx/xg8h;->x004(I)I

    move-result p1

    iget-object v0, p0, Lx/x7cd;->xt2k:[I

    if-nez p1, :cond_ce

    const/4 p1, 0x0

    goto :goto_d5

    :cond_ce
    if-ne p1, v3, :cond_d3

    const/16 p1, 0xe

    goto :goto_d5

    :cond_d3
    const/16 p1, 0x1c

    :goto_d5
    aput p1, v0, v2

    iget-object p1, p0, Lx/x7cd;->x38g:[I

    aput v3, p1, v2

    if-eqz p2, :cond_104

    iget-object p1, p0, Lx/x7cd;->xt2k:[I

    invoke-static {v3}, Lx/xg8h;->xyhq(I)I

    move-result p2

    aput p2, p1, v3

    iget-object p1, p0, Lx/x7cd;->x38g:[I

    aput v3, p1, v3

    iget-object p1, p0, Lx/x7cd;->xt2k:[I

    invoke-static {v6}, Lx/xg8h;->xyhq(I)I

    move-result p2

    aput p2, p1, v6

    iget-object p1, p0, Lx/x7cd;->x38g:[I

    aput v3, p1, v6

    iget-object p1, p0, Lx/x7cd;->xt2k:[I

    invoke-static {v5}, Lx/xg8h;->xyhq(I)I

    move-result p2

    aput p2, p1, v5

    iget-object p1, p0, Lx/x7cd;->x38g:[I

    aput v3, p1, v5

    invoke-static {p0}, Lx/xg8h;->xz82(Lx/x7cd;)Z

    :cond_104
    sput-boolean v3, Lx/xg8h;->x4qd:Z

    invoke-static {p0}, Lx/xg8h;->xvkd(Lx/x7cd;)Lx/xyhq;

    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    return-void
.end method

.method private static x3u4(Lx/x7cd;I)V
    .registers 6

    if-eqz p0, :cond_72

    iget-boolean v0, p0, Lx/x7cd;->x5p9:Z

    if-nez v0, :cond_8

    goto/16 :goto_72

    :cond_8
    iget-byte v0, p0, Lx/x7cd;->x38g:B

    if-eqz v0, :cond_12

    const-string p0, "Kh\u00f4ng th\u1ec3 th\u1ef1c hi\u1ec7n khi \u0111ang h\u1ee3p th\u1ec3"

    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return-void

    :cond_12
    const/4 v0, 0x4

    if-ne p1, v0, :cond_19

    invoke-static {p0, v0}, Lx/xg8h;->x3u4(Lx/x7cd;B)Z

    return-void

    :cond_19
    const/4 v0, 0x5

    if-ne p1, v0, :cond_20

    invoke-static {p0}, Lx/xg8h;->x9xs(Lx/x7cd;)V

    return-void

    :cond_20
    if-ltz p1, :cond_72

    const/4 v0, 0x3

    if-le p1, v0, :cond_26

    goto :goto_72

    :cond_26
    int-to-byte v1, p1

    iput-byte v1, p0, Lx/x7cd;->xt2k:B

    invoke-static {}, Lx/xyhq;->xyhq()Lx/xyhq;

    move-result-object v2

    invoke-static {v2}, Lx/xg8h;->xyhq(Lx/xyhq;)V

    const/4 v3, 0x0

    sput-object v3, Lx/xg8h;->x004:Lx/x9io;

    sput-object v3, Lx/xg8h;->xyhq:Lx/x9io;

    sput-object v3, Lx/xg8h;->xvkd:Lx/xyhq;

    iget v3, p0, Lx/x7cd;->x7pr:I

    if-gtz v3, :cond_4a

    iput-byte v0, v2, Lx/xyhq;->x3u4:B

    if-ne p1, v0, :cond_42

    invoke-static {}, Lx/xg8h;->x652()V

    :cond_42
    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object p0

    invoke-virtual {p0}, Lx/x15f;->xyhq()V

    return-void

    :cond_4a
    iput-byte v1, v2, Lx/xyhq;->x3u4:B

    if-ne p1, v0, :cond_52

    invoke-static {}, Lx/xg8h;->x652()V

    goto :goto_55

    :cond_52
    invoke-static {p0}, Lx/xg8h;->x3u4(Lx/x7cd;)Lx/xyhq;

    :goto_55
    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object p0

    invoke-virtual {p0}, Lx/x15f;->xyhq()V

    if-nez p1, :cond_61

    const-string p0, "Ok con theo s\u01b0 ph\u1ee5"

    goto :goto_6f

    :cond_61
    const/4 p0, 0x1

    if-ne p1, p0, :cond_67

    const-string p0, "Ok con s\u1ebd b\u1ea3o v\u1ec7 s\u01b0 ph\u1ee5"

    goto :goto_6f

    :cond_67
    const/4 p0, 0x2

    if-ne p1, p0, :cond_6d

    const-string p0, "Ok s\u01b0 ph\u1ee5 \u0111\u1ec3 con lo cho"

    goto :goto_6f

    :cond_6d
    const-string p0, "OK con v\u1ec1, bibi s\u01b0 ph\u1ee5"

    :goto_6f
    invoke-static {p0}, Lx/xg8h;->x3u4(Ljava/lang/String;)V

    :cond_72
    :goto_72
    return-void
.end method

.method static x3u4(Lx/x7cd;J)V
    .registers 11

    if-nez p0, :cond_3

    return-void

    :cond_3
    iget-boolean v0, p0, Lx/x7cd;->x5p9:Z

    const/4 v1, -0x1

    const-wide/16 v2, 0x0

    if-eqz v0, :cond_22

    iget v0, p0, Lx/x7cd;->xjn4:I

    invoke-static {v0}, Lx/xg8h;->xyhq(I)Z

    move-result v0

    if-nez v0, :cond_13

    goto :goto_22

    :cond_13
    iget-wide v4, p0, Lx/x7cd;->x9io:J

    cmp-long v0, v4, p1

    if-lez v0, :cond_2a

    iget-wide v4, p0, Lx/x7cd;->xiln:J

    iget-wide v6, p0, Lx/x7cd;->x9io:J

    sub-long/2addr v4, v6

    cmp-long v0, v4, v2

    if-gtz v0, :cond_27

    :cond_22
    :goto_22
    iput v1, p0, Lx/x7cd;->xjn4:I

    iput-wide v2, p0, Lx/x7cd;->xiln:J

    return-void

    :cond_27
    add-long/2addr v4, p1

    iput-wide v4, p0, Lx/x7cd;->xiln:J

    :cond_2a
    iget-wide v4, p0, Lx/x7cd;->xiln:J

    cmp-long v0, v4, p1

    if-gtz v0, :cond_34

    iput v1, p0, Lx/x7cd;->xjn4:I

    iput-wide v2, p0, Lx/x7cd;->xiln:J

    :cond_34
    return-void
.end method

.method static x3u4(Lx/x7cd;JZJJ)V
    .registers 16

    if-nez p0, :cond_3

    return-void

    :cond_3
    iget-byte v0, p0, Lx/x7cd;->x38g:B

    const/4 v1, 0x4

    if-eq v0, v1, :cond_d

    const-wide/16 p1, 0x0

    iput-wide p1, p0, Lx/x7cd;->xjjh:J

    return-void

    :cond_d
    move-object v0, p0

    move-wide v1, p1

    move v3, p3

    move-wide v4, p4

    move-wide v6, p6

    invoke-static/range {v0 .. v7}, Lx/xg8h;->x3u4(Lx/x7cd;JZJJ)J

    move-result-wide p0

    const-wide p2, 0x7fffffffffffffffL

    sub-long p4, p2, p0

    cmp-long p6, v6, p4

    if-lez p6, :cond_22

    goto :goto_24

    :cond_22
    add-long p2, v6, p0

    :goto_24
    iput-wide p2, v0, Lx/x7cd;->xjjh:J

    return-void
.end method

.method private static x3u4(Lx/x7cd;Ljava/lang/String;)V
    .registers 8

    iget-boolean v0, p0, Lx/x7cd;->x5p9:Z

    if-nez v0, :cond_a

    const-string p0, "B\u1ea1n ch\u01b0a c\u00f3 \u0111\u1ec7 t\u1eed"

    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return-void

    :cond_a
    iget-object v0, p0, Lx/x7cd;->x004:[Lx/xe73;

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_e
    iget-object v3, p0, Lx/x7cd;->x004:[Lx/xe73;

    array-length v3, v3

    const/16 v4, 0x190

    if-lt v2, v3, :cond_17

    const/4 v2, -0x1

    goto :goto_2f

    :cond_17
    iget-object v3, p0, Lx/x7cd;->x004:[Lx/xe73;

    aget-object v3, v3, v2

    if-eqz v3, :cond_e7

    iget-object v3, p0, Lx/x7cd;->x004:[Lx/xe73;

    aget-object v3, v3, v2

    invoke-virtual {v3}, Lx/xe73;->x3u4()Z

    move-result v3

    if-nez v3, :cond_e7

    iget-object v3, p0, Lx/x7cd;->x004:[Lx/xe73;

    aget-object v3, v3, v2

    iget v3, v3, Lx/xe73;->x3u4:I

    if-ne v3, v4, :cond_e7

    :goto_2f
    if-gez v2, :cond_58

    iget-object v3, p0, Lx/x7cd;->xvkd:[Lx/xe73;

    const/4 v0, 0x0

    :goto_34
    iget-object v5, p0, Lx/x7cd;->xvkd:[Lx/xe73;

    array-length v5, v5

    if-lt v0, v5, :cond_3b

    :goto_39
    move-object v0, v3

    goto :goto_58

    :cond_3b
    iget-object v5, p0, Lx/x7cd;->xvkd:[Lx/xe73;

    aget-object v5, v5, v0

    if-eqz v5, :cond_55

    iget-object v5, p0, Lx/x7cd;->xvkd:[Lx/xe73;

    aget-object v5, v5, v0

    invoke-virtual {v5}, Lx/xe73;->x3u4()Z

    move-result v5

    if-nez v5, :cond_55

    iget-object v5, p0, Lx/x7cd;->xvkd:[Lx/xe73;

    aget-object v5, v5, v0

    iget v5, v5, Lx/xe73;->x3u4:I

    if-ne v5, v4, :cond_55

    move v2, v0

    goto :goto_39

    :cond_55
    add-int/lit8 v0, v0, 0x1

    goto :goto_34

    :cond_58
    :goto_58
    if-gez v2, :cond_60

    const-string p0, "B\u1ea1n c\u1ea7n th\u1ebb \u0111\u1eb7t t\u00ean \u0111\u1ec7 t\u1eed, mua t\u1ea1i Santa"

    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return-void

    :cond_60
    if-nez p1, :cond_65

    const-string p1, ""

    goto :goto_69

    :cond_65
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    :goto_69
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_75

    const-string p0, "T\u00ean kh\u00f4ng h\u1ee3p l\u1ec7"

    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return-void

    :cond_75
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v4, 0xa

    if-le v3, v4, :cond_83

    const-string p0, "T\u00ean qu\u00e1 d\u00e0i"

    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return-void

    :cond_83
    const/4 v3, 0x0

    :goto_84
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    if-lt v3, v4, :cond_c1

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lx/x7cd;->xvkd:Ljava/lang/String;

    aget-object v0, v0, v2

    iget v2, v0, Lx/xe73;->xvkd:I

    add-int/lit8 v2, v2, -0x1

    iput v2, v0, Lx/xe73;->xvkd:I

    iget v2, v0, Lx/xe73;->xvkd:I

    if-gtz v2, :cond_9f

    invoke-virtual {v0}, Lx/xe73;->x3u4()V

    :cond_9f
    sput-boolean v1, Lx/xg8h;->xyhq:Z

    invoke-static {p0}, Lx/xg8h;->xvkd(Lx/x7cd;)Lx/xyhq;

    invoke-static {p0}, Lx/xe91;->x3u4(Lx/x7cd;)V

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object p0

    invoke-virtual {p0}, Lx/x15f;->xyhq()V

    new-instance p0, Ljava/lang/StringBuffer;

    const-string v0, "C\u1ea3m \u01a1n s\u01b0 ph\u1ee5 \u0111\u00e3 \u0111\u1eb7t cho con t\u00ean "

    invoke-direct {p0, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lx/xg8h;->x3u4(Ljava/lang/String;)V

    return-void

    :cond_c1
    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x61

    if-lt v4, v5, :cond_cd

    const/16 v5, 0x7a

    if-le v4, v5, :cond_de

    :cond_cd
    const/16 v5, 0x41

    if-lt v4, v5, :cond_d5

    const/16 v5, 0x5a

    if-le v4, v5, :cond_de

    :cond_d5
    const/16 v5, 0x30

    if-lt v4, v5, :cond_e1

    const/16 v5, 0x39

    if-le v4, v5, :cond_de

    goto :goto_e1

    :cond_de
    add-int/lit8 v3, v3, 0x1

    goto :goto_84

    :cond_e1
    :goto_e1
    const-string p0, "T\u00ean kh\u00f4ng \u0111\u01b0\u1ee3c ch\u1ee9a k\u00fd t\u1ef1 \u0111\u1eb7c bi\u1ec7t"

    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return-void

    :cond_e7
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_e
.end method

.method private static x3u4(Lx/x7cd;Lx/x9io;J)V
    .registers 9

    const/16 v0, 0x61

    invoke-static {p0, v0}, Lx/xg8h;->x4qd(Lx/x7cd;I)I

    move-result p0

    if-lez p0, :cond_2a

    const-wide/16 v0, 0x0

    cmp-long v2, p2, v0

    if-lez v2, :cond_2a

    if-eqz p1, :cond_2a

    iget-wide v2, p1, Lx/x9io;->xvkd:J

    cmp-long v4, v2, v0

    if-lez v4, :cond_2a

    int-to-long v2, p0

    mul-long p2, p2, v2

    const-wide/16 v2, 0x64

    div-long/2addr p2, v2

    cmp-long p0, p2, v0

    if-lez p0, :cond_2a

    iget p0, p1, Lx/x9io;->xira:I

    invoke-static {p2, p3}, Lx/xg8h;->x3u4(J)I

    move-result p1

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Lx/x6uu;->x3u4(IIZ)Z

    :cond_2a
    return-void
.end method

.method private static x3u4(Lx/x7cd;Lx/xyhq;)V
    .registers 6

    iget v0, p0, Lx/x7cd;->x7pr:I

    if-lez v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x0

    iput v0, p0, Lx/x7cd;->x7pr:I

    iget-byte v1, p0, Lx/x7cd;->x38g:B

    if-eqz v1, :cond_f

    invoke-static {p0, v0}, Lx/xg8h;->x3u4(Lx/x7cd;Z)V

    :cond_f
    invoke-static {}, Lx/x92o;->x3u4()J

    move-result-wide v0

    const-wide/16 v2, 0x4e20

    add-long/2addr v0, v2

    const-wide/16 v2, 0x2710

    add-long/2addr v0, v2

    sput-wide v0, Lx/xg8h;->x5p9:J

    const/4 p0, 0x3

    iput-byte p0, p1, Lx/xyhq;->x3u4:B

    iget p0, p1, Lx/xyhq;->x1oh:I

    const/4 v0, 0x5

    if-eq p0, v0, :cond_2c

    iget p0, p1, Lx/xyhq;->xvkd:I

    int-to-short p0, p0

    iget v0, p1, Lx/xyhq;->xyhq:I

    int-to-short v0, v0

    invoke-virtual {p1, p0, v0}, Lx/xyhq;->x3u4(SS)V

    :cond_2c
    const-string p0, "S\u01b0 ph\u1ee5 \u01a1i c\u1ee9u con"

    invoke-static {p0}, Lx/xg8h;->x3u4(Ljava/lang/String;)V

    return-void
.end method

.method private static x3u4(Lx/x7cd;Lx/xyhq;J)V
    .registers 18

    sget v2, Lx/xg8h;->xira:I

    if-gez v2, :cond_5

    return-void

    :cond_5
    sget-object v12, Lx/xg8h;->x3u4:Lx/xki7;

    sget v10, Lx/xg8h;->xira:I

    if-eqz p1, :cond_118

    if-eqz v12, :cond_118

    if-eqz p0, :cond_118

    iget v2, p0, Lx/x7cd;->x7pr:I

    if-lez v2, :cond_118

    iget v2, p1, Lx/xyhq;->x1oh:I

    const/4 v3, 0x5

    if-eq v2, v3, :cond_118

    iget-boolean v2, p1, Lx/xyhq;->xrin:Z

    if-nez v2, :cond_118

    iget v2, p1, Lx/xyhq;->x1k0:I

    if-nez v2, :cond_118

    iget-boolean v2, p1, Lx/xyhq;->xfi1:Z

    if-nez v2, :cond_118

    iget-boolean v2, p1, Lx/xyhq;->x5p9:Z

    if-eqz v2, :cond_2a

    goto/16 :goto_118

    :cond_2a
    sget-wide v2, Lx/xg8h;->xira:J

    cmp-long v4, p2, v2

    if-gez v4, :cond_31

    return-void

    :cond_31
    const/16 v2, 0x1a

    const/4 v3, -0x1

    if-ne v10, v2, :cond_97

    invoke-static {p1}, Lx/xg8h;->x3u4(Lx/xyhq;)[Lx/x0h7;

    move-result-object v8

    sget v2, Lx/xg8h;->x7ug:I

    sget-byte v4, Lx/xg8h;->xvkd:B

    if-ne v4, v3, :cond_43

    const/16 v3, -0x4b

    goto :goto_45

    :cond_43
    const/16 v3, 0x4b

    :goto_45
    add-int v10, v2, v3

    sget v11, Lx/xg8h;->x5y7:I

    new-instance v4, Lx/x0h7;

    invoke-direct {v4}, Lx/x0h7;-><init>()V

    iput v10, v4, Lx/x0h7;->x3u4:I

    iput v11, v4, Lx/x0h7;->xvkd:I

    sget v2, Lx/xg8h;->xhyo:I

    int-to-short v6, v2

    invoke-static {p0}, Lx/xg8h;->x3u4(Lx/x7cd;)B

    move-result v7

    invoke-static {p0}, Lx/xg8h;->xvkd(Lx/x7cd;)B

    move-result v9

    const/4 v2, 0x1

    const/16 v3, 0x1a

    const/16 v5, 0x7d0

    move-object v1, p1

    invoke-virtual/range {v1 .. v9}, Lx/xyhq;->x3u4(ISLx/x0h7;SSB[Lx/x0h7;B)V

    move-object v13, v8

    sget v7, Lx/xg8h;->xhyo:I

    invoke-static {p0}, Lx/xg8h;->x3u4(Lx/x7cd;)B

    move-result v8

    invoke-static {p0}, Lx/xg8h;->xvkd(Lx/x7cd;)B

    move-result v9

    move v4, v10

    const/4 v10, 0x0

    move v5, v11

    const/4 v11, 0x0

    const/16 v2, 0x1a

    const/4 v3, 0x3

    const/16 v6, 0x7d0

    invoke-static/range {v1 .. v11}, Lx/xmps;->x3u4(Lx/xyhq;IIIIIIIIII)V

    sput-object v13, Lx/xg8h;->x3u4:[Lx/x0h7;

    iget v1, v12, Lx/xki7;->x3u4:I

    sput v1, Lx/xg8h;->x99k:I

    invoke-static {p0}, Lx/xg8h;->xvkd(Lx/x7cd;)B

    move-result v0

    sput-byte v0, Lx/xg8h;->xyhq:B

    sput v4, Lx/xg8h;->x4f0:I

    sput v5, Lx/xg8h;->x5e6:I

    const-wide/16 v0, 0xfa0

    add-long v0, p2, v0

    sput-wide v0, Lx/xg8h;->x43l:J

    invoke-static {}, Lx/xg8h;->x004()V

    return-void

    :cond_97
    const/16 v1, 0x18

    if-eq v10, v1, :cond_a3

    const/16 v1, 0x19

    if-eq v10, v1, :cond_a3

    invoke-static {}, Lx/xg8h;->x004()V

    return-void

    :cond_a3
    sget-wide v1, Lx/xg8h;->x7ug:J

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0xfa

    cmp-long v8, v1, v4

    if-nez v8, :cond_f5

    const-wide/16 v1, 0x7d0

    add-long v1, p2, v1

    sput-wide v1, Lx/xg8h;->x7ug:J

    add-long v1, p2, v6

    sput-wide v1, Lx/xg8h;->x5y7:J

    new-instance v4, Lx/x0h7;

    invoke-direct {v4}, Lx/x0h7;-><init>()V

    sget v1, Lx/xg8h;->x7ug:I

    sget-byte v2, Lx/xg8h;->xvkd:B

    if-ne v2, v3, :cond_c6

    sget v2, Lx/xg8h;->x43l:I

    neg-int v2, v2

    goto :goto_c8

    :cond_c6
    sget v2, Lx/xg8h;->x43l:I

    :goto_c8
    add-int/2addr v1, v2

    iput v1, v4, Lx/x0h7;->x3u4:I

    sget v1, Lx/xg8h;->x5y7:I

    iput v1, v4, Lx/x0h7;->xvkd:I

    int-to-short v3, v10

    sget v1, Lx/xg8h;->xhyo:I

    int-to-short v6, v1

    invoke-static {p0}, Lx/xg8h;->x3u4(Lx/x7cd;)B

    move-result v7

    const/4 v1, 0x0

    new-array v8, v1, [Lx/x0h7;

    const/4 v9, 0x0

    const/4 v2, 0x1

    const/16 v5, 0x7d0

    move-object v1, p1

    invoke-virtual/range {v1 .. v9}, Lx/xyhq;->x3u4(ISLx/x0h7;SSB[Lx/x0h7;B)V

    iget v3, v4, Lx/x0h7;->x3u4:I

    iget v4, v4, Lx/x0h7;->xvkd:I

    sget v6, Lx/xg8h;->xhyo:I

    invoke-static {p0}, Lx/xg8h;->x3u4(Lx/x7cd;)B

    move-result v7

    move v1, v10

    const/4 v10, 0x0

    const/4 v2, 0x3

    const/4 v8, 0x0

    move-object v0, p1

    invoke-static/range {v0 .. v10}, Lx/xmps;->x3u4(Lx/xyhq;IIIIIIIIII)V

    return-void

    :cond_f5
    sget-wide v2, Lx/xg8h;->x5y7:J

    cmp-long v4, p2, v2

    if-ltz v4, :cond_10e

    sget-wide v2, Lx/xg8h;->x5y7:J

    sget-wide v4, Lx/xg8h;->x7ug:J

    cmp-long v8, v2, v4

    if-gtz v8, :cond_10e

    sget-byte v2, Lx/xg8h;->xvkd:B

    invoke-static {p0, p1, v12, v2}, Lx/xg8h;->x3u4(Lx/x7cd;Lx/xyhq;Lx/xki7;B)I

    sget-wide v0, Lx/xg8h;->x5y7:J

    add-long/2addr v0, v6

    sput-wide v0, Lx/xg8h;->x5y7:J

    return-void

    :cond_10e
    sget-wide v0, Lx/xg8h;->x7ug:J

    cmp-long v2, p2, v0

    if-lez v2, :cond_117

    invoke-static {}, Lx/xg8h;->x004()V

    :cond_117
    return-void

    :cond_118
    :goto_118
    invoke-static {}, Lx/xg8h;->x004()V

    return-void
.end method

.method private static x3u4(Lx/x7cd;Lx/xyhq;Lx/x9io;J)V
    .registers 12

    const/4 v5, 0x0

    const/4 v6, 0x1

    const-wide/16 v3, 0x0

    move-object v0, p1

    move-wide v1, p3

    invoke-virtual/range {v0 .. v6}, Lx/xyhq;->x3u4(JJZZ)V

    iget-wide p3, v0, Lx/xyhq;->xyhq:J

    long-to-int p1, p3

    iput p1, p0, Lx/x7cd;->x7pr:I

    invoke-static {p0, p2, v1, v2}, Lx/xg8h;->x3u4(Lx/x7cd;Lx/x9io;J)V

    iget p1, p0, Lx/x7cd;->x7pr:I

    if-gtz p1, :cond_18

    invoke-static {p0, v0}, Lx/xg8h;->x3u4(Lx/x7cd;Lx/xyhq;)V

    :cond_18
    return-void
.end method

.method private static x3u4(Lx/x7cd;Lx/xyhq;Lx/x9io;Lx/xki7;J)V
    .registers 26

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v12, p2

    move-object/from16 v13, p3

    move-wide/from16 v14, p4

    if-eqz v13, :cond_161

    iget-object v2, v13, Lx/xki7;->x3u4:Lx/xfxq;

    if-nez v2, :cond_12

    goto/16 :goto_161

    :cond_12
    invoke-static {v0, v1, v13}, Lx/xg8h;->x3u4(Lx/x7cd;Lx/xyhq;Lx/xki7;)I

    move-result v2

    sget-wide v3, Lx/xg8h;->x3u4:J

    sub-long v3, v14, v3

    const-wide/16 v5, 0xc8

    cmp-long v7, v3, v5

    if-ltz v7, :cond_161

    iget-wide v3, v13, Lx/xki7;->xvkd:J

    sub-long v3, v14, v3

    int-to-long v5, v2

    cmp-long v2, v3, v5

    if-ltz v2, :cond_161

    iget v2, v0, Lx/x7cd;->x4c3:I

    if-gtz v2, :cond_2f

    goto/16 :goto_161

    :cond_2f
    iget-object v2, v13, Lx/xki7;->x3u4:Lx/xfxq;

    iget v2, v2, Lx/xfxq;->xvkd:I

    const-wide/16 v16, 0x64

    const/4 v3, 0x1

    if-ne v2, v3, :cond_45

    invoke-static {v0}, Lx/xg8h;->x102(Lx/x7cd;)I

    move-result v2

    iget v4, v13, Lx/xki7;->x4qd:I

    mul-int v2, v2, v4

    int-to-long v4, v2

    div-long v4, v4, v16

    long-to-int v2, v4

    goto :goto_47

    :cond_45
    iget v2, v13, Lx/xki7;->x4qd:I

    :goto_47
    const/16 v18, 0x0

    if-gez v2, :cond_4c

    const/4 v2, 0x0

    :cond_4c
    iget v4, v0, Lx/x7cd;->xvy0:I

    if-ge v4, v2, :cond_5a

    invoke-static {v1, v13}, Lx/xg8h;->x3u4(Lx/xyhq;Lx/xki7;)Z

    move-result v2

    if-eqz v2, :cond_59

    invoke-static {v0, v1, v14, v15, v3}, Lx/xg8h;->x3u4(Lx/x7cd;Lx/xyhq;JZ)Z

    :cond_59
    return-void

    :cond_5a
    iget-short v4, v13, Lx/xki7;->x3u4:S

    invoke-static {v1, v4}, Lx/xg8h;->x3u4(Lx/xyhq;I)I

    move-result v4

    sget-object v5, Lx/x1at;->x3u4:[Lx/x430;

    if-eqz v5, :cond_161

    if-ltz v4, :cond_161

    sget-object v5, Lx/x1at;->x3u4:[Lx/x430;

    array-length v5, v5

    if-lt v4, v5, :cond_6d

    goto/16 :goto_161

    :cond_6d
    sget-object v5, Lx/x1at;->x3u4:[Lx/x430;

    aget-object v5, v5, v4

    if-nez v5, :cond_74

    return-void

    :cond_74
    invoke-static {v0, v13}, Lx/xg8h;->x3u4(Lx/x7cd;Lx/xki7;)I

    move-result v6

    iget v7, v0, Lx/x7cd;->x7pr:I

    if-lt v6, v7, :cond_7d

    return-void

    :cond_7d
    iget v7, v12, Lx/x9io;->x1oh:I

    invoke-static {v1, v7}, Lx/xg8h;->x3u4(Lx/xyhq;I)V

    iput-object v13, v1, Lx/xyhq;->x3u4:Lx/xki7;

    iget-object v7, v13, Lx/xki7;->x3u4:Lx/xfxq;

    iget-byte v7, v7, Lx/xfxq;->x3u4:B

    iput v7, v1, Lx/xyhq;->x4j7:I

    iput-object v12, v1, Lx/xyhq;->x3u4:Lx/x9io;

    new-array v7, v3, [Lx/x9io;

    aput-object v12, v7, v18

    iput-object v7, v1, Lx/xyhq;->x3u4:[Lx/x9io;

    iget v7, v12, Lx/x9io;->x1oh:I

    iget v8, v1, Lx/xyhq;->xvkd:I

    if-lt v7, v8, :cond_9a

    const/4 v7, 0x1

    goto :goto_9b

    :cond_9a
    const/4 v7, -0x1

    :goto_9b
    int-to-byte v7, v7

    iput v7, v1, Lx/xyhq;->xv4z:I

    iget v7, v0, Lx/x7cd;->xvy0:I

    sub-int/2addr v7, v2

    iput v7, v0, Lx/x7cd;->xvy0:I

    iget v2, v0, Lx/x7cd;->x7pr:I

    sub-int/2addr v2, v6

    iput v2, v0, Lx/x7cd;->x7pr:I

    iget v2, v0, Lx/x7cd;->x4c3:I

    sub-int/2addr v2, v3

    iput v2, v0, Lx/x7cd;->x4c3:I

    iget v2, v0, Lx/x7cd;->x7pr:I

    int-to-long v6, v2

    iput-wide v6, v1, Lx/xyhq;->xyhq:J

    iget v2, v0, Lx/x7cd;->xvy0:I

    int-to-long v6, v2

    iput-wide v6, v1, Lx/xyhq;->xvkd:J

    iget v2, v0, Lx/x7cd;->x4c3:I

    iput v2, v1, Lx/xyhq;->xma4:I

    iget v2, v1, Lx/xyhq;->xvkd:I

    iget v6, v1, Lx/xyhq;->xyhq:I

    const/4 v7, 0x2

    invoke-static {v2, v6, v7}, Lx/x2qg;->x3u4(III)Z

    move-result v2

    xor-int/2addr v2, v3

    invoke-virtual {v1, v5, v2}, Lx/xyhq;->xvkd(Lx/x430;I)V

    const/4 v10, 0x1

    iget v11, v12, Lx/x9io;->xira:I

    const/4 v2, 0x1

    const/4 v3, 0x1

    move v2, v4

    const/4 v5, 0x1

    const/4 v4, 0x0

    const/4 v6, 0x1

    const/4 v5, 0x0

    const/4 v7, 0x1

    const/4 v6, 0x0

    const/4 v8, 0x1

    const/4 v7, 0x0

    const/4 v9, 0x1

    const/4 v8, 0x0

    const/16 v19, 0x1

    const/4 v9, 0x0

    invoke-static/range {v1 .. v11}, Lx/xmps;->x3u4(Lx/xyhq;IIIIIIIIII)V

    invoke-static {v0}, Lx/xg8h;->x9io(Lx/x7cd;)I

    move-result v1

    iget-short v2, v13, Lx/xki7;->xvkd:S

    const/16 v3, 0x64

    if-gtz v2, :cond_eb

    const/16 v2, 0x64

    goto :goto_ed

    :cond_eb
    iget-short v2, v13, Lx/xki7;->xvkd:S

    :goto_ed
    int-to-long v4, v1

    int-to-long v1, v2

    mul-long v4, v4, v1

    div-long v4, v4, v16

    const/16 v1, 0x13

    invoke-static {v0, v4, v5, v1}, Lx/xg8h;->xvkd(Lx/x7cd;JI)J

    move-result-wide v1

    invoke-static {v3}, Lx/xg8h;->x004(I)I

    move-result v3

    invoke-static {v0}, Lx/xg8h;->x5p9(Lx/x7cd;)I

    move-result v4

    if-ge v3, v4, :cond_105

    const/4 v3, 0x1

    goto :goto_106

    :cond_105
    const/4 v3, 0x0

    :goto_106
    if-eqz v3, :cond_11e

    const-wide/16 v4, 0x2

    mul-long v1, v1, v4

    const/4 v4, 0x5

    invoke-static {v0, v4}, Lx/xg8h;->x4qd(Lx/x7cd;I)I

    move-result v4

    iget-object v5, v0, Lx/x7cd;->x3u4:[Lx/xe73;

    invoke-static {v5}, Lx/x6gh;->x3u4([Lx/xe73;)I

    move-result v5

    add-int/2addr v4, v5

    int-to-long v4, v4

    mul-long v4, v4, v1

    div-long v4, v4, v16

    add-long/2addr v1, v4

    :cond_11e
    iget-object v4, v13, Lx/xki7;->x3u4:Lx/xfxq;

    iget-byte v4, v4, Lx/xfxq;->x3u4:B

    invoke-static {v0, v1, v2, v4}, Lx/xg8h;->x3u4(Lx/x7cd;JI)J

    move-result-wide v1

    const/16 v4, 0x20a

    invoke-static {v0, v4}, Lx/x6gh;->x4qd(Lx/x7cd;I)Z

    move-result v4

    if-eqz v4, :cond_13e

    const-wide v4, 0x3fffffffffffffffL    # 1.9999999999999998

    cmp-long v6, v1, v4

    if-gtz v6, :cond_139

    add-long/2addr v1, v1

    goto :goto_13e

    :cond_139
    const-wide v1, 0x7fffffffffffffffL

    :cond_13e
    :goto_13e
    const/16 v4, 0xb

    invoke-static {v4}, Lx/xg8h;->x004(I)I

    move-result v4

    add-int/lit8 v4, v4, 0x5f

    int-to-long v4, v4

    mul-long v1, v1, v4

    div-long v1, v1, v16

    invoke-static {v1, v2}, Lx/xg8h;->x3u4(J)I

    move-result v1

    sput-wide v14, Lx/xg8h;->x3u4:J

    iput-wide v14, v13, Lx/xki7;->xvkd:J

    sput-object v12, Lx/xg8h;->xvkd:Lx/x9io;

    sput v1, Lx/xg8h;->xjjj:I

    sput-boolean v3, Lx/xg8h;->xvkd:Z

    invoke-static {v0, v14, v15}, Lx/x6gh;->xyhq(Lx/x7cd;J)V

    const-wide/16 v0, 0x12c

    add-long/2addr v0, v14

    sput-wide v0, Lx/xg8h;->xjjj:J

    :cond_161
    :goto_161
    return-void
.end method

.method private static x3u4(Lx/x7cd;Lx/xyhq;Lx/xyhq;Lx/xki7;J)V
    .registers 27

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v12, p2

    move-object/from16 v13, p3

    move-wide/from16 v14, p4

    if-eqz v13, :cond_154

    iget-object v2, v13, Lx/xki7;->x3u4:Lx/xfxq;

    if-eqz v2, :cond_154

    if-nez v12, :cond_14

    goto/16 :goto_154

    :cond_14
    invoke-static {v0, v1, v13}, Lx/xg8h;->x3u4(Lx/x7cd;Lx/xyhq;Lx/xki7;)I

    move-result v2

    sget-wide v3, Lx/xg8h;->x3u4:J

    sub-long v3, v14, v3

    const-wide/16 v5, 0xc8

    cmp-long v7, v3, v5

    if-ltz v7, :cond_154

    iget-wide v3, v13, Lx/xki7;->xvkd:J

    sub-long v3, v14, v3

    int-to-long v5, v2

    cmp-long v2, v3, v5

    if-ltz v2, :cond_154

    iget v2, v0, Lx/x7cd;->x4c3:I

    if-gtz v2, :cond_31

    goto/16 :goto_154

    :cond_31
    iget-object v2, v13, Lx/xki7;->x3u4:Lx/xfxq;

    iget v2, v2, Lx/xfxq;->xvkd:I

    const-wide/16 v16, 0x64

    const/4 v3, 0x1

    if-ne v2, v3, :cond_47

    invoke-static {v0}, Lx/xg8h;->x102(Lx/x7cd;)I

    move-result v2

    iget v4, v13, Lx/xki7;->x4qd:I

    mul-int v2, v2, v4

    int-to-long v4, v2

    div-long v4, v4, v16

    long-to-int v2, v4

    goto :goto_49

    :cond_47
    iget v2, v13, Lx/xki7;->x4qd:I

    :goto_49
    const/16 v18, 0x0

    if-gez v2, :cond_4e

    const/4 v2, 0x0

    :cond_4e
    iget v4, v0, Lx/x7cd;->xvy0:I

    if-ge v4, v2, :cond_5c

    invoke-static {v1, v13}, Lx/xg8h;->x3u4(Lx/xyhq;Lx/xki7;)Z

    move-result v2

    if-eqz v2, :cond_5b

    invoke-static {v0, v1, v14, v15, v3}, Lx/xg8h;->x3u4(Lx/x7cd;Lx/xyhq;JZ)Z

    :cond_5b
    return-void

    :cond_5c
    iget-short v4, v13, Lx/xki7;->x3u4:S

    invoke-static {v1, v4}, Lx/xg8h;->x3u4(Lx/xyhq;I)I

    move-result v4

    sget-object v5, Lx/x1at;->x3u4:[Lx/x430;

    if-eqz v5, :cond_154

    if-ltz v4, :cond_154

    sget-object v5, Lx/x1at;->x3u4:[Lx/x430;

    array-length v5, v5

    if-lt v4, v5, :cond_6f

    goto/16 :goto_154

    :cond_6f
    sget-object v5, Lx/x1at;->x3u4:[Lx/x430;

    aget-object v5, v5, v4

    if-nez v5, :cond_76

    return-void

    :cond_76
    invoke-static {v0, v13}, Lx/xg8h;->x3u4(Lx/x7cd;Lx/xki7;)I

    move-result v6

    iget v7, v0, Lx/x7cd;->x7pr:I

    if-lt v6, v7, :cond_7f

    return-void

    :cond_7f
    iget v7, v12, Lx/xyhq;->xvkd:I

    invoke-static {v1, v7}, Lx/xg8h;->x3u4(Lx/xyhq;I)V

    iput-object v13, v1, Lx/xyhq;->x3u4:Lx/xki7;

    iget-object v7, v13, Lx/xki7;->x3u4:Lx/xfxq;

    iget-byte v7, v7, Lx/xfxq;->x3u4:B

    iput v7, v1, Lx/xyhq;->x4j7:I

    const/4 v7, 0x0

    iput-object v7, v1, Lx/xyhq;->x3u4:Lx/x9io;

    iput-object v12, v1, Lx/xyhq;->x3u4:Lx/xyhq;

    new-array v8, v3, [Lx/xyhq;

    aput-object v12, v8, v18

    iput-object v8, v1, Lx/xyhq;->x3u4:[Lx/xyhq;

    iget v8, v12, Lx/xyhq;->xvkd:I

    iget v9, v1, Lx/xyhq;->xvkd:I

    if-lt v8, v9, :cond_9f

    const/4 v8, 0x1

    goto :goto_a0

    :cond_9f
    const/4 v8, -0x1

    :goto_a0
    int-to-byte v8, v8

    iput v8, v1, Lx/xyhq;->xv4z:I

    iget v8, v0, Lx/x7cd;->xvy0:I

    sub-int/2addr v8, v2

    iput v8, v0, Lx/x7cd;->xvy0:I

    iget v2, v0, Lx/x7cd;->x7pr:I

    sub-int/2addr v2, v6

    iput v2, v0, Lx/x7cd;->x7pr:I

    iget v2, v0, Lx/x7cd;->x4c3:I

    sub-int/2addr v2, v3

    iput v2, v0, Lx/x7cd;->x4c3:I

    iget v2, v0, Lx/x7cd;->x7pr:I

    int-to-long v8, v2

    iput-wide v8, v1, Lx/xyhq;->xyhq:J

    iget v2, v0, Lx/x7cd;->xvy0:I

    int-to-long v8, v2

    iput-wide v8, v1, Lx/xyhq;->xvkd:J

    iget v2, v0, Lx/x7cd;->x4c3:I

    iput v2, v1, Lx/xyhq;->xma4:I

    iget v2, v1, Lx/xyhq;->xvkd:I

    iget v6, v1, Lx/xyhq;->xyhq:I

    const/4 v8, 0x2

    invoke-static {v2, v6, v8}, Lx/x2qg;->x3u4(III)Z

    move-result v2

    xor-int/2addr v2, v3

    invoke-virtual {v1, v5, v2}, Lx/xyhq;->xvkd(Lx/x430;I)V

    const/4 v10, 0x2

    iget v11, v12, Lx/xyhq;->x652:I

    const/4 v2, 0x1

    const/4 v3, 0x1

    move v2, v4

    const/4 v5, 0x1

    const/4 v4, 0x0

    const/4 v6, 0x1

    const/4 v5, 0x0

    const/4 v8, 0x1

    const/4 v6, 0x0

    move-object v9, v7

    const/4 v7, 0x0

    const/16 v19, 0x1

    const/4 v8, 0x0

    move-object/from16 v20, v9

    const/4 v9, 0x0

    invoke-static/range {v1 .. v11}, Lx/xmps;->x3u4(Lx/xyhq;IIIIIIIIII)V

    invoke-static {v0}, Lx/xg8h;->x9io(Lx/x7cd;)I

    move-result v1

    int-to-long v1, v1

    iget-short v3, v13, Lx/xki7;->xvkd:S

    const/16 v4, 0x64

    if-gtz v3, :cond_f2

    const/16 v3, 0x64

    goto :goto_f4

    :cond_f2
    iget-short v3, v13, Lx/xki7;->xvkd:S

    :goto_f4
    int-to-long v5, v3

    mul-long v1, v1, v5

    div-long v1, v1, v16

    invoke-static {v4}, Lx/xg8h;->x004(I)I

    move-result v3

    invoke-static {v0}, Lx/xg8h;->x5p9(Lx/x7cd;)I

    move-result v4

    if-ge v3, v4, :cond_105

    const/4 v3, 0x1

    goto :goto_106

    :cond_105
    const/4 v3, 0x0

    :goto_106
    if-eqz v3, :cond_11e

    const-wide/16 v4, 0x2

    mul-long v1, v1, v4

    const/4 v4, 0x5

    invoke-static {v0, v4}, Lx/xg8h;->x4qd(Lx/x7cd;I)I

    move-result v4

    iget-object v5, v0, Lx/x7cd;->x3u4:[Lx/xe73;

    invoke-static {v5}, Lx/x6gh;->x3u4([Lx/xe73;)I

    move-result v5

    add-int/2addr v4, v5

    int-to-long v4, v4

    mul-long v4, v4, v1

    div-long v4, v4, v16

    add-long/2addr v1, v4

    :cond_11e
    iget-object v4, v13, Lx/xki7;->x3u4:Lx/xfxq;

    iget-byte v4, v4, Lx/xfxq;->x3u4:B

    invoke-static {v0, v1, v2, v4}, Lx/xg8h;->x3u4(Lx/x7cd;JI)J

    move-result-wide v1

    const/16 v4, 0xb

    invoke-static {v4}, Lx/xg8h;->x004(I)I

    move-result v4

    add-int/lit8 v4, v4, 0x5f

    int-to-long v4, v4

    mul-long v1, v1, v4

    div-long v1, v1, v16

    sput-wide v14, Lx/xg8h;->x3u4:J

    iput-wide v14, v13, Lx/xki7;->xvkd:J

    sput-object v12, Lx/xg8h;->x3u4:Lx/xyhq;

    sput-object v20, Lx/xg8h;->xvkd:Lx/x9io;

    invoke-static {v1, v2}, Lx/xg8h;->x3u4(J)I

    move-result v1

    sput v1, Lx/xg8h;->xjjj:I

    invoke-static {v0, v14, v15}, Lx/x6gh;->xyhq(Lx/x7cd;J)V

    sput-boolean v3, Lx/xg8h;->xvkd:Z

    iget-object v0, v13, Lx/xki7;->x3u4:Lx/xfxq;

    iget-byte v0, v0, Lx/xfxq;->x3u4:B

    sput v0, Lx/xg8h;->xmrf:I

    const-wide/16 v0, 0x12c

    add-long/2addr v0, v14

    sput-wide v0, Lx/xg8h;->xjjj:J

    invoke-static {v12}, Lx/xm4j;->xvkd(Lx/xyhq;)V

    :cond_154
    :goto_154
    return-void
.end method

.method private static x3u4(Lx/x7cd;Z)V
    .registers 7

    if-eqz p0, :cond_5b

    iget-byte v0, p0, Lx/x7cd;->x38g:B

    if-nez v0, :cond_7

    goto :goto_5b

    :cond_7
    invoke-static {}, Lx/xyhq;->xyhq()Lx/xyhq;

    move-result-object v0

    if-eqz v0, :cond_23

    iget v1, p0, Lx/x7cd;->x7pr:I

    if-lez v1, :cond_19

    iget v1, v0, Lx/xyhq;->x1oh:I

    const/4 v2, 0x5

    if-ne v1, v2, :cond_19

    invoke-virtual {v0}, Lx/xyhq;->x38g()V

    :cond_19
    iget v1, p0, Lx/x7cd;->x7pr:I

    int-to-long v1, v1

    iput-wide v1, v0, Lx/xyhq;->xyhq:J

    iget v1, p0, Lx/x7cd;->xvy0:I

    int-to-long v1, v1

    iput-wide v1, v0, Lx/xyhq;->xvkd:J

    :cond_23
    const/4 v1, 0x0

    iput-byte v1, p0, Lx/x7cd;->x38g:B

    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lx/x7cd;->xjjh:J

    const/4 v2, 0x1

    iput-byte v2, p0, Lx/x7cd;->xt2k:B

    if-eqz v0, :cond_31

    iput-byte v2, v0, Lx/xyhq;->x3u4:B

    :cond_31
    invoke-static {}, Lx/x92o;->x3u4()J

    move-result-wide v3

    sput-wide v3, Lx/xg8h;->x4f0:J

    invoke-static {p0, v2}, Lx/x6gh;->x3u4(Lx/x7cd;Z)V

    invoke-static {v1}, Lx/xg8h;->x3u4(B)V

    invoke-static {}, Lx/xyhq;->x3u4()Lx/xyhq;

    move-result-object v0

    if-eqz v0, :cond_45

    iput-boolean v1, v0, Lx/xyhq;->x004:Z

    :cond_45
    invoke-static {p0}, Lx/xg8h;->xv4z(Lx/x7cd;)V

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object p0

    invoke-virtual {p0}, Lx/x15f;->xyhq()V

    if-eqz p1, :cond_54

    const-string p0, "\u0110\u00e3 h\u1ebft th\u1eddi gian h\u1ee3p th\u1ec3"

    goto :goto_56

    :cond_54
    const-string p0, "\u0110\u00e3 t\u00e1ch h\u1ee3p th\u1ec3"

    :goto_56
    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    :cond_5b
    :goto_5b
    return-void
.end method

.method public static x3u4(Lx/x9io;)V
    .registers 9

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v0

    iget-object v0, v0, Lx/x15f;->x3u4:Lx/x7cd;

    if-eqz v0, :cond_61

    if-eqz p0, :cond_61

    sget v1, Lx/x2qg;->xz82:I

    const/16 v2, 0xa5

    if-ne v1, v2, :cond_61

    iget p0, p0, Lx/x9io;->x7ug:I

    const/16 v1, 0x5f

    if-eq p0, v1, :cond_17

    goto :goto_61

    :cond_17
    invoke-static {v0}, Lx/xg8h;->x3u4(Lx/x7cd;)Lx/xe73;

    move-result-object p0

    if-nez p0, :cond_1e

    return-void

    :cond_1e
    const/16 v1, 0xfa

    invoke-virtual {p0, v1}, Lx/xe73;->x3u4(I)I

    move-result v1

    const v2, 0x7fffffff

    if-ne v1, v2, :cond_2a

    return-void

    :cond_2a
    invoke-static {}, Lx/x92o;->x3u4()J

    move-result-wide v2

    iget-wide v4, v0, Lx/x7cd;->xo5j:J

    const/4 v6, 0x1

    cmp-long v7, v4, v2

    if-lez v7, :cond_38

    const/16 v4, 0xa

    goto :goto_39

    :cond_38
    const/4 v4, 0x1

    :goto_39
    const/16 v5, 0x14d

    invoke-static {v5}, Lx/xg8h;->x004(I)I

    move-result v5

    if-lt v5, v4, :cond_42

    return-void

    :cond_42
    add-int/2addr v1, v6

    invoke-static {p0, v1}, Lx/xg8h;->x3u4(Lx/xe73;I)V

    invoke-static {v0}, Lx/xe91;->x3u4(Lx/x7cd;)V

    const-string p0, "B\u1ea1n v\u1eeba nh\u1eadn \u0111\u01b0\u1ee3c 1 ch\u1ec9 s\u1ed1 Kilis!"

    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    sget-wide v0, Lx/xg8h;->xv4z:J

    sub-long v0, v2, v0

    const-wide/16 v4, 0x1388

    cmp-long p0, v0, v4

    if-ltz p0, :cond_61

    sput-wide v2, Lx/xg8h;->xv4z:J

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object p0

    invoke-virtual {p0}, Lx/x15f;->xyhq()V

    :cond_61
    :goto_61
    return-void
.end method

.method public static x3u4(Lx/x9io;J)V
    .registers 8

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v0

    iget-object v0, v0, Lx/x15f;->x3u4:Lx/x7cd;

    if-eqz v0, :cond_61

    iget-boolean v1, v0, Lx/x7cd;->x5p9:Z

    if-eqz v1, :cond_61

    iget v1, v0, Lx/x7cd;->x7pr:I

    if-lez v1, :cond_61

    if-eqz p0, :cond_61

    iget-byte v1, v0, Lx/x7cd;->x38g:B

    if-nez v1, :cond_61

    iget-byte v1, v0, Lx/x7cd;->xt2k:B

    const/4 v2, 0x4

    if-ne v1, v2, :cond_1c

    goto :goto_61

    :cond_1c
    invoke-static {}, Lx/xyhq;->xyhq()Lx/xyhq;

    move-result-object v1

    iget v2, v1, Lx/xyhq;->xvkd:I

    iget v3, v1, Lx/xyhq;->xyhq:I

    const/16 v4, 0x158

    invoke-static {v4, v2, v3}, Lx/x6gh;->x3u4(III)Z

    move-result v2

    if-eqz v2, :cond_31

    const-wide/16 v2, 0x5

    div-long v2, p1, v2

    sub-long/2addr p1, v2

    :cond_31
    const/16 v2, 0x20a

    invoke-static {v0, v2}, Lx/x6gh;->x4qd(Lx/x7cd;I)Z

    move-result v2

    if-eqz v2, :cond_42

    invoke-static {p0}, Lx/x4jp;->xyhq(Lx/x9io;)Z

    move-result v2

    if-nez v2, :cond_42

    const-wide/16 v2, 0x2

    div-long/2addr p1, v2

    :cond_42
    invoke-static {v0, v1, p1, p2}, Lx/xg8h;->x3u4(Lx/x7cd;Lx/xyhq;J)J

    move-result-wide p1

    invoke-static {p0, v1}, Lx/xaos;->x3u4(Lx/x9io;Lx/xyhq;)Z

    move-result v2

    if-nez v2, :cond_5e

    iget-boolean v2, p0, Lx/x9io;->xaqf:Z

    if-eqz v2, :cond_51

    goto :goto_5e

    :cond_51
    invoke-static {v0, p0, p1, p2}, Lx/xg8h;->x3u4(Lx/x7cd;Lx/x9io;J)V

    iput-wide p1, p0, Lx/x9io;->x004:J

    const-wide/16 p1, 0x0

    iput-wide p1, p0, Lx/x9io;->x4qd:J

    invoke-virtual {p0, v1}, Lx/x9io;->x3u4(Lx/xyhq;)V

    return-void

    :cond_5e
    :goto_5e
    invoke-static {v0, v1, p0, p1, p2}, Lx/xg8h;->x3u4(Lx/x7cd;Lx/xyhq;Lx/x9io;J)V

    :cond_61
    :goto_61
    return-void
.end method

.method private static x3u4(Lx/xc19;)V
    .registers 12

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v0

    iget-object v0, v0, Lx/x15f;->x3u4:Lx/x7cd;

    if-nez v0, :cond_a

    const/4 v1, 0x0

    goto :goto_10

    :cond_a
    iget v1, p0, Lx/xc19;->x3u4:I

    invoke-static {v0, v1}, Lx/xg8h;->x3u4(Lx/x7cd;I)[Lx/xe73;

    move-result-object v1

    :goto_10
    if-eqz v0, :cond_d1

    iget-boolean v2, v0, Lx/x7cd;->x5p9:Z

    if-eqz v2, :cond_d1

    if-eqz v1, :cond_d1

    iget v2, p0, Lx/xc19;->xvkd:I

    if-ltz v2, :cond_d1

    iget v2, p0, Lx/xc19;->xvkd:I

    array-length v3, v1

    if-ge v2, v3, :cond_d1

    iget v2, p0, Lx/xc19;->xyhq:I

    invoke-static {v2}, Lx/xg8h;->xyhq(I)Z

    move-result v2

    if-eqz v2, :cond_d1

    iget v2, p0, Lx/xc19;->x004:I

    if-gtz v2, :cond_2f

    goto/16 :goto_d1

    :cond_2f
    iget v2, p0, Lx/xc19;->xvkd:I

    aget-object v2, v1, v2

    if-eqz v2, :cond_ce

    invoke-virtual {v2}, Lx/xe73;->x3u4()Z

    move-result v3

    if-nez v3, :cond_ce

    iget v2, v2, Lx/xe73;->x3u4:I

    iget v3, p0, Lx/xc19;->xyhq:I

    if-eq v2, v3, :cond_43

    goto/16 :goto_ce

    :cond_43
    invoke-static {}, Lx/x92o;->x3u4()J

    move-result-wide v2

    invoke-static {v0, v2, v3}, Lx/xg8h;->x3u4(Lx/x7cd;J)V

    iget v4, v0, Lx/x7cd;->xjn4:I

    const/4 v5, -0x1

    if-eq v4, v5, :cond_5b

    iget v4, v0, Lx/x7cd;->xjn4:I

    iget v5, p0, Lx/xc19;->xyhq:I

    if-eq v4, v5, :cond_5b

    const-string p0, "\u0110\u1ec7 t\u1eed \u0111ang s\u1eed d\u1ee5ng v\u1eadt ph\u1ea9m \u0111\u1ecbnh h\u01b0\u1edbng kh\u00e1c"

    :goto_57
    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return-void

    :cond_5b
    iget v4, p0, Lx/xc19;->xyhq:I

    invoke-static {v1, v4}, Lx/xg8h;->x3u4([Lx/xe73;I)I

    move-result v4

    iget v5, p0, Lx/xc19;->x004:I

    if-ge v4, v5, :cond_78

    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "Kh\u00f4ng \u0111\u1ee7 v\u1eadt ph\u1ea9m, c\u00f2n thi\u1ebfu "

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lx/xc19;->x004:I

    sub-int/2addr p0, v4

    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object p0

    :goto_73
    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_57

    :cond_78
    iget v4, p0, Lx/xc19;->x004:I

    int-to-long v4, v4

    const-wide/32 v6, 0x927c0

    mul-long v4, v4, v6

    iget v6, v0, Lx/x7cd;->xjn4:I

    iget v7, p0, Lx/xc19;->xyhq:I

    if-ne v6, v7, :cond_8f

    iget-wide v6, v0, Lx/x7cd;->xiln:J

    cmp-long v8, v6, v2

    if-lez v8, :cond_8f

    iget-wide v6, v0, Lx/x7cd;->xiln:J

    goto :goto_90

    :cond_8f
    move-wide v6, v2

    :goto_90
    const-wide v8, 0x7fffffffffffffffL

    sub-long/2addr v8, v4

    cmp-long v10, v6, v8

    if-lez v10, :cond_9d

    const-string p0, "Th\u1eddi gian s\u1eed d\u1ee5ng \u0111\u00e3 v\u01b0\u1ee3t gi\u1edbi h\u1ea1n"

    goto :goto_57

    :cond_9d
    iget v8, p0, Lx/xc19;->xvkd:I

    iget v9, p0, Lx/xc19;->xyhq:I

    iget v10, p0, Lx/xc19;->x004:I

    invoke-static {v1, v8, v9, v10}, Lx/xg8h;->x3u4([Lx/xe73;III)V

    iget p0, p0, Lx/xc19;->xyhq:I

    iput p0, v0, Lx/x7cd;->xjn4:I

    add-long/2addr v6, v4

    iput-wide v6, v0, Lx/x7cd;->xiln:J

    const/4 p0, 0x0

    invoke-static {v0, p0}, Lx/x6gh;->x3u4(Lx/x7cd;Z)V

    invoke-static {v0}, Lx/xg8h;->xvkd(Lx/x7cd;)Lx/xyhq;

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object p0

    invoke-virtual {p0}, Lx/x15f;->xyhq()V

    new-instance p0, Ljava/lang/StringBuffer;

    const-string v1, "\u0110\u1ec7 t\u1eed: C\u00f2n l\u1ea1i "

    invoke-direct {p0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-wide v0, v0, Lx/x7cd;->xiln:J

    sub-long/2addr v0, v2

    invoke-static {v0, v1}, Lx/xg8h;->x3u4(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    goto :goto_73

    :cond_ce
    :goto_ce
    const-string p0, "V\u1eadt ph\u1ea9m \u0111\u00e3 thay \u0111\u1ed5i"

    goto :goto_57

    :cond_d1
    :goto_d1
    return-void
.end method

.method private static x3u4(Lx/xe73;I)V
    .registers 5

    if-nez p0, :cond_3

    return-void

    :cond_3
    invoke-virtual {p0}, Lx/xe73;->xvkd()V

    const/4 v0, 0x0

    :goto_7
    iget v1, p0, Lx/xe73;->x4qd:I

    const/16 v2, 0xfa

    if-lt v0, v1, :cond_11

    invoke-virtual {p0, v2, p1}, Lx/xe73;->x3u4(II)V

    return-void

    :cond_11
    iget-object v1, p0, Lx/xe73;->x3u4:[I

    aget v1, v1, v0

    if-ne v1, v2, :cond_1c

    iget-object p0, p0, Lx/xe73;->xvkd:[I

    aput p1, p0, v0

    return-void

    :cond_1c
    add-int/lit8 v0, v0, 0x1

    goto :goto_7
.end method

.method public static x3u4(Lx/xyhq;)V
    .registers 3

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v0

    iget-object v0, v0, Lx/x15f;->x3u4:Lx/x7cd;

    if-eqz v0, :cond_22

    if-eqz p0, :cond_22

    iget v1, v0, Lx/x7cd;->x7pr:I

    if-lez v1, :cond_22

    iget-byte v0, v0, Lx/x7cd;->xt2k:B

    const/4 v1, 0x1

    if-eq v0, v1, :cond_14

    goto :goto_22

    :cond_14
    sget-object v0, Lx/xg8h;->xvkd:Lx/xyhq;

    invoke-static {v0}, Lx/xg8h;->xvkd(Lx/xyhq;)Z

    move-result v0

    if-eqz v0, :cond_1d

    return-void

    :cond_1d
    const/4 v0, 0x0

    sput-object v0, Lx/xg8h;->xyhq:Lx/x9io;

    sput-object p0, Lx/xg8h;->xvkd:Lx/xyhq;

    :cond_22
    :goto_22
    return-void
.end method

.method private static x3u4(Lx/xyhq;I)V
    .registers 6

    invoke-static {}, Lx/xg8h;->xv4z()V

    const/4 v0, 0x0

    iput-object v0, p0, Lx/xyhq;->x3u4:Lx/xuxs;

    iget-object v0, p0, Lx/xyhq;->xz82:Lx/xfi1;

    invoke-virtual {v0}, Lx/xfi1;->x3u4()V

    const/4 v0, 0x0

    iput v0, p0, Lx/xyhq;->x4qd:I

    iput v0, p0, Lx/xyhq;->x004:I

    iget v0, p0, Lx/xyhq;->x1oh:I

    const/4 v1, 0x5

    const/4 v2, 0x1

    if-eq v0, v1, :cond_35

    iget v0, p0, Lx/xyhq;->x1oh:I

    const/16 v1, 0xe

    if-eq v0, v1, :cond_35

    iget v0, p0, Lx/xyhq;->xvkd:I

    iget v1, p0, Lx/xyhq;->xyhq:I

    const/4 v3, 0x2

    invoke-static {v0, v1, v3}, Lx/x2qg;->x3u4(III)Z

    move-result v0

    const/4 v1, 0x4

    if-eqz v0, :cond_2a

    const/4 v0, 0x1

    goto :goto_2b

    :cond_2a
    const/4 v0, 0x4

    :goto_2b
    int-to-byte v0, v0

    iput v0, p0, Lx/xyhq;->x1oh:I

    iget v0, p0, Lx/xyhq;->x1oh:I

    if-ne v0, v1, :cond_35

    const/4 v0, 0x7

    iput v0, p0, Lx/xyhq;->x1uf:I

    :cond_35
    iget v0, p0, Lx/xyhq;->xvkd:I

    if-eq p1, v0, :cond_42

    iget v0, p0, Lx/xyhq;->xvkd:I

    if-le p1, v0, :cond_3e

    goto :goto_3f

    :cond_3e
    const/4 v2, -0x1

    :goto_3f
    int-to-byte p1, v2

    iput p1, p0, Lx/xyhq;->xv4z:I

    :cond_42
    return-void
.end method

.method static x3u4(Lx/xyhq;II)V
    .registers 15

    if-eqz p0, :cond_7e

    if-nez p2, :cond_6

    goto/16 :goto_7e

    :cond_6
    const/4 v0, 0x3

    new-array v1, v0, [S

    fill-array-data v1, :array_80

    new-array v2, v0, [S

    fill-array-data v2, :array_88

    new-array v3, v0, [S

    fill-array-data v3, :array_90

    new-array v4, v0, [S

    fill-array-data v4, :array_98

    new-array v5, v0, [S

    fill-array-data v5, :array_a0

    new-array v6, v0, [S

    fill-array-data v6, :array_a8

    new-array v7, v0, [S

    fill-array-data v7, :array_b0

    new-array v8, v0, [S

    fill-array-data v8, :array_b8

    new-array v9, v0, [S

    fill-array-data v9, :array_c0

    const/16 v10, 0x9

    new-array v10, v10, [[S

    const/4 v11, 0x0

    aput-object v1, v10, v11

    const/4 v1, 0x1

    aput-object v2, v10, v1

    const/4 v2, 0x2

    aput-object v3, v10, v2

    aput-object v4, v10, v0

    const/4 v3, 0x4

    aput-object v5, v10, v3

    const/4 v4, 0x5

    aput-object v6, v10, v4

    const/4 v4, 0x6

    aput-object v7, v10, v4

    const/4 v5, 0x7

    aput-object v8, v10, v5

    const/16 v5, 0x8

    aput-object v9, v10, v5

    if-ltz p1, :cond_57

    if-le p1, v2, :cond_58

    :cond_57
    const/4 p1, 0x0

    :cond_58
    if-ne p2, v3, :cond_60

    if-ne p1, v1, :cond_5e

    :goto_5c
    const/4 p1, 0x2

    goto :goto_6c

    :cond_5e
    const/4 p1, 0x0

    goto :goto_6c

    :cond_60
    if-ne p2, v4, :cond_67

    if-ne p1, v1, :cond_65

    goto :goto_5c

    :cond_65
    const/4 p1, 0x1

    goto :goto_6c

    :cond_67
    if-ne p2, v5, :cond_6b

    add-int/2addr p1, v0

    goto :goto_6c

    :cond_6b
    add-int/2addr p1, v4

    :goto_6c
    aget-object p2, v10, p1

    aget-short p2, p2, v11

    iput p2, p0, Lx/xyhq;->xkmf:I

    aget-object p2, v10, p1

    aget-short p2, p2, v1

    iput p2, p0, Lx/xyhq;->x7p7:I

    aget-object p1, v10, p1

    aget-short p1, p1, v2

    iput p1, p0, Lx/xyhq;->xy1y:I

    :cond_7e
    :goto_7e
    return-void

    nop

    :array_80
    .array-data 2
        0x17cs
        0x17ds
        0x17es
    .end array-data

    nop

    :array_88
    .array-data 2
        0x17fs
        0x180s
        0x181s
    .end array-data

    nop

    :array_90
    .array-data 2
        0x187s
        0x188s
        0x189s
    .end array-data

    nop

    :array_98
    .array-data 2
        0x366s
        0x367s
        0x368s
    .end array-data

    nop

    :array_a0
    .array-data 2
        0x369s
        0x36as
        0x36bs
    .end array-data

    nop

    :array_a8
    .array-data 2
        0x363s
        0x364s
        0x365s
    .end array-data

    nop

    :array_b0
    .array-data 2
        0x833s
        0x834s
        0x835s
    .end array-data

    nop

    :array_b8
    .array-data 2
        0x745s
        0x748s
        0x749s
    .end array-data

    nop

    :array_c0
    .array-data 2
        0x740s
        0x743s
        0x744s
    .end array-data
.end method

.method private static x3u4(Lx/xyhq;IJ)V
    .registers 35

    move-object/from16 v0, p0

    const/4 v1, 0x1

    move/from16 v2, p1

    if-ge v2, v1, :cond_8

    const/4 v2, 0x1

    :cond_8
    const/4 v3, 0x7

    if-le v2, v3, :cond_c

    const/4 v2, 0x7

    :cond_c
    new-array v4, v3, [I

    fill-array-data v4, :array_aa

    new-array v3, v3, [I

    fill-array-data v3, :array_bc

    iget-wide v5, v0, Lx/xyhq;->x004:J

    add-int/lit8 v7, v2, -0x1

    aget v8, v3, v7

    int-to-long v8, v8

    mul-long v5, v5, v8

    const-wide/16 v8, 0x64

    div-long/2addr v5, v8

    const-wide/16 v10, 0x1

    cmp-long v12, v5, v10

    if-gez v12, :cond_2b

    move-wide/from16 v22, v10

    goto :goto_2d

    :cond_2b
    move-wide/from16 v22, v5

    :goto_2d
    new-instance v13, Lx/x9io;

    iget v14, v0, Lx/xyhq;->x652:I

    aget v20, v4, v7

    iget v4, v0, Lx/xyhq;->xvkd:I

    iget v5, v0, Lx/xyhq;->xv4z:I

    if-ne v5, v1, :cond_3c

    const/16 v5, 0x28

    goto :goto_3e

    :cond_3c
    const/16 v5, -0x28

    :goto_3e
    add-int/2addr v4, v5

    int-to-short v4, v4

    iget v5, v0, Lx/xyhq;->xyhq:I

    int-to-short v5, v5

    const/16 v29, 0x4

    const/16 v30, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v21, 0x1

    const/16 v24, 0x0

    move-wide/from16 v25, v22

    move/from16 v27, v4

    move/from16 v28, v5

    invoke-direct/range {v13 .. v30}, Lx/x9io;-><init>(IZZZZZIIJBJSSBB)V

    sput-object v13, Lx/xg8h;->x4qd:Lx/x9io;

    sget-object v4, Lx/xg8h;->x4qd:Lx/x9io;

    iput-boolean v1, v4, Lx/x9io;->xv4z:Z

    sget-object v1, Lx/xg8h;->x4qd:Lx/x9io;

    iput-object v1, v0, Lx/xyhq;->xvkd:Lx/x9io;

    const/16 v1, 0x1e

    iput v1, v0, Lx/xyhq;->x5x9:I

    sget-object v1, Lx/x1at;->xz82:Lx/xfi1;

    sget-object v4, Lx/xg8h;->x4qd:Lx/x9io;

    invoke-virtual {v1, v4}, Lx/xfi1;->x3u4(Ljava/lang/Object;)V

    iget-wide v0, v0, Lx/xyhq;->xz82:J

    aget v3, v3, v7

    int-to-long v3, v3

    mul-long v0, v0, v3

    div-long/2addr v0, v8

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v3

    iget-object v3, v3, Lx/x15f;->x3u4:Lx/x7cd;

    if-eqz v3, :cond_90

    iget-object v3, v3, Lx/x7cd;->x3u4:[Lx/xe73;

    const/16 v4, 0x84

    invoke-static {v3, v4}, Lx/x6gh;->xvkd([Lx/xe73;I)Z

    move-result v3

    if-eqz v3, :cond_90

    const-wide/16 v3, 0x2

    mul-long v0, v0, v3

    :cond_90
    const-wide/32 v3, 0x7fffffff

    invoke-static {v3, v4, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int v1, v0

    sput v1, Lx/xg8h;->x1uf:I

    add-int/lit8 v2, v2, 0x5

    int-to-long v0, v2

    const-wide/16 v2, 0x4e20

    mul-long v0, v0, v2

    add-long v0, p2, v0

    sput-wide v0, Lx/xg8h;->xhyo:J

    const-wide/16 v0, 0x0

    sput-wide v0, Lx/xg8h;->x99k:J

    return-void

    :array_aa
    .array-data 4
        0x8
        0xb
        0x20
        0x19
        0x2b
        0x31
        0x32
    .end array-data

    :array_bc
    .array-data 4
        0x1e
        0x28
        0x32
        0x3c
        0x46
        0x50
        0x5a
    .end array-data
.end method

.method private static x3u4(Lx/xyhq;J)V
    .registers 12

    sget-wide v0, Lx/xg8h;->x43l:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_25

    sget-wide v0, Lx/xg8h;->x43l:J

    cmp-long v2, p1, v0

    if-gez v2, :cond_f

    goto :goto_25

    :cond_f
    sget-object v5, Lx/xg8h;->x3u4:[Lx/x0h7;

    sget v4, Lx/xg8h;->x99k:I

    sget-byte v8, Lx/xg8h;->xyhq:B

    sget v6, Lx/xg8h;->x4f0:I

    sget v7, Lx/xg8h;->x5e6:I

    invoke-static {}, Lx/xg8h;->x4qd()V

    if-eqz p0, :cond_25

    if-nez v5, :cond_21

    goto :goto_25

    :cond_21
    move-object v3, p0

    invoke-static/range {v3 .. v8}, Lx/xzdk;->x3u4(Lx/xyhq;I[Lx/x0h7;IIB)V

    :cond_25
    :goto_25
    return-void
.end method

.method static x3u4(Lx/xyhq;Lx/x7cd;)V
    .registers 3

    if-eqz p0, :cond_29

    if-eqz p1, :cond_29

    iget-byte v0, p1, Lx/x7cd;->x38g:B

    if-nez v0, :cond_9

    goto :goto_29

    :cond_9
    invoke-static {p1}, Lx/xg8h;->xv4z(Lx/x7cd;)I

    move-result v0

    if-ltz v0, :cond_22

    invoke-static {v0}, Lx/xlit;->x3u4(I)S

    move-result p1

    iput p1, p0, Lx/xyhq;->xkmf:I

    invoke-static {v0}, Lx/xlit;->xvkd(I)S

    move-result p1

    iput p1, p0, Lx/xyhq;->x7p7:I

    invoke-static {v0}, Lx/xlit;->xyhq(I)S

    move-result p1

    iput p1, p0, Lx/xyhq;->xy1y:I

    return-void

    :cond_22
    iget-byte v0, p1, Lx/x7cd;->x3u4:B

    iget-byte p1, p1, Lx/x7cd;->x38g:B

    invoke-static {p0, v0, p1}, Lx/xg8h;->x3u4(Lx/xyhq;II)V

    :cond_29
    :goto_29
    return-void
.end method

.method private static x3u4(Lx/xyhq;Lx/xyhq;)V
    .registers 5

    iget v0, p0, Lx/xyhq;->xvkd:I

    iget v1, p0, Lx/xyhq;->xyhq:I

    const/16 v2, 0xa

    invoke-virtual {p0, v0, v1, v2}, Lx/xyhq;->x3u4(III)V

    iget v0, p1, Lx/xyhq;->xvkd:I

    iput v0, p0, Lx/xyhq;->xvkd:I

    iget p1, p1, Lx/xyhq;->xyhq:I

    iput p1, p0, Lx/xyhq;->xyhq:I

    iget p1, p0, Lx/xyhq;->xvkd:I

    iput p1, p0, Lx/xyhq;->x9jw:I

    iget p1, p0, Lx/xyhq;->xyhq:I

    iput p1, p0, Lx/xyhq;->xo5j:I

    invoke-static {p0}, Lx/xg8h;->xyhq(Lx/xyhq;)V

    iget p1, p0, Lx/xyhq;->xvkd:I

    sput p1, Lx/xg8h;->x4qd:I

    iget p0, p0, Lx/xyhq;->xyhq:I

    sput p0, Lx/xg8h;->xz82:I

    invoke-static {}, Lx/x92o;->x3u4()J

    move-result-wide p0

    sput-wide p0, Lx/xg8h;->xaqf:J

    return-void
.end method

.method private static x3u4(Lx/xyhq;Lx/xyhq;I)V
    .registers 7

    iget v0, p1, Lx/xyhq;->xvkd:I

    iget v1, p1, Lx/xyhq;->xv4z:I

    mul-int v1, v1, p2

    sub-int/2addr v0, v1

    iget p2, p0, Lx/xyhq;->xvkd:I

    iget v1, p0, Lx/xyhq;->xyhq:I

    iget v2, p1, Lx/xyhq;->xvkd:I

    iget v3, p1, Lx/xyhq;->xyhq:I

    invoke-static {p2, v1, v2, v3}, Lx/xg8h;->x3u4(IIII)I

    move-result p2

    const/16 v1, 0x1f4

    if-lt p2, v1, :cond_1b

    invoke-static {p0, p1}, Lx/xg8h;->x3u4(Lx/xyhq;Lx/xyhq;)V

    return-void

    :cond_1b
    iget p2, p0, Lx/xyhq;->xvkd:I

    iget v1, p0, Lx/xyhq;->xyhq:I

    iget v2, p1, Lx/xyhq;->xyhq:I

    invoke-static {p2, v1, v0, v2}, Lx/xg8h;->x3u4(IIII)I

    move-result p2

    const/16 v1, 0x12

    if-le p2, v1, :cond_2f

    iget p1, p1, Lx/xyhq;->xyhq:I

    invoke-static {p0, v0, p1}, Lx/xg8h;->xvkd(Lx/xyhq;II)V

    goto :goto_41

    :cond_2f
    iget-object p2, p0, Lx/xyhq;->x3u4:Lx/x430;

    if-nez p2, :cond_41

    iget p2, p1, Lx/xyhq;->xvkd:I

    iget p1, p1, Lx/xyhq;->xyhq:I

    const/4 v1, 0x2

    invoke-static {p2, p1, v1}, Lx/x2qg;->x3u4(III)Z

    move-result p1

    if-eqz p1, :cond_41

    invoke-static {p0, v0}, Lx/xg8h;->x3u4(Lx/xyhq;I)V

    :cond_41
    :goto_41
    return-void
.end method

.method private static x3u4(Lx/xyhq;Lx/xyhq;J)V
    .registers 9

    sget v0, Lx/xg8h;->x102:I

    const/high16 v1, -0x80000000

    if-eq v0, v1, :cond_7c

    sget v0, Lx/xg8h;->x9io:I

    if-eq v0, v1, :cond_7c

    sget-wide v0, Lx/xg8h;->xa7i:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_7c

    sget-wide v0, Lx/xg8h;->xa7i:J

    sub-long v0, p2, v0

    const-wide/16 v2, 0x3a98

    cmp-long v4, v0, v2

    if-gtz v4, :cond_7c

    sget v0, Lx/xg8h;->x102:I

    sget v1, Lx/xg8h;->x9io:I

    invoke-static {v0, v1}, Lx/xg8h;->xyhq(II)Z

    move-result v0

    if-eqz v0, :cond_7c

    sget v0, Lx/xg8h;->x102:I

    sget v1, Lx/xg8h;->x9io:I

    const/4 v2, 0x2

    invoke-static {v0, v1, v2}, Lx/x2qg;->x3u4(III)Z

    move-result v0

    if-eqz v0, :cond_7c

    sget v0, Lx/xg8h;->x102:I

    sget v1, Lx/xg8h;->x9io:I

    invoke-static {p0, v0, v1}, Lx/xg8h;->xvkd(Lx/xyhq;II)Z

    move-result v0

    if-eqz v0, :cond_45

    sget v0, Lx/xg8h;->x102:I

    sget v1, Lx/xg8h;->x9io:I

    invoke-static {p0, v0, v1}, Lx/xg8h;->x3u4(Lx/xyhq;II)Z

    move-result v0

    if-nez v0, :cond_7c

    :cond_45
    iget v0, p0, Lx/xyhq;->xvkd:I

    iget v1, p0, Lx/xyhq;->xyhq:I

    sget v2, Lx/xg8h;->x102:I

    sget v3, Lx/xg8h;->x9io:I

    invoke-static {v0, v1, v2, v3}, Lx/xg8h;->x3u4(IIII)I

    move-result v0

    const/16 v1, 0xc

    if-le v0, v1, :cond_7c

    iget p1, p0, Lx/xyhq;->xvkd:I

    iget v0, p0, Lx/xyhq;->xyhq:I

    const/16 v1, 0xa

    invoke-virtual {p0, p1, v0, v1}, Lx/xyhq;->x3u4(III)V

    sget p1, Lx/xg8h;->x102:I

    iput p1, p0, Lx/xyhq;->xvkd:I

    sget p1, Lx/xg8h;->x9io:I

    iput p1, p0, Lx/xyhq;->xyhq:I

    iget p1, p0, Lx/xyhq;->xvkd:I

    iput p1, p0, Lx/xyhq;->x9jw:I

    iget p1, p0, Lx/xyhq;->xyhq:I

    iput p1, p0, Lx/xyhq;->xo5j:I

    invoke-static {p0}, Lx/xg8h;->xyhq(Lx/xyhq;)V

    iget p1, p0, Lx/xyhq;->xvkd:I

    sput p1, Lx/xg8h;->x4qd:I

    iget p0, p0, Lx/xyhq;->xyhq:I

    sput p0, Lx/xg8h;->xz82:I

    sput-wide p2, Lx/xg8h;->xaqf:J

    return-void

    :cond_7c
    invoke-static {p0, p1}, Lx/xg8h;->x3u4(Lx/xyhq;Lx/xyhq;)V

    return-void
.end method

.method static x3u4([B)V
    .registers 3

    :try_start_0
    new-instance v0, Ljava/io/DataInputStream;

    new-instance v1, Ljava/io/ByteArrayInputStream;

    invoke-direct {v1, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {v0, v1}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v0

    iget-object v0, v0, Lx/x15f;->x3u4:Lx/x7cd;

    invoke-static {v0, p0}, Lx/xg8h;->x3u4(Lx/x7cd;Ljava/lang/String;)Z
    :try_end_1b
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_1b} :catch_1c

    goto :goto_1d

    :catch_1c
    move-exception p0

    :goto_1d
    return-void
.end method

.method private static x3u4([Lx/xe73;III)V
    .registers 8

    if-ltz p1, :cond_26

    array-length v0, p0

    if-ge p1, v0, :cond_26

    aget-object v0, p0, p1

    if-eqz v0, :cond_26

    invoke-virtual {v0}, Lx/xe73;->x3u4()Z

    move-result v1

    if-nez v1, :cond_26

    iget v1, v0, Lx/xe73;->x3u4:I

    if-ne v1, p2, :cond_26

    iget v1, v0, Lx/xe73;->xvkd:I

    invoke-static {p3, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    iget v2, v0, Lx/xe73;->xvkd:I

    sub-int/2addr v2, v1

    iput v2, v0, Lx/xe73;->xvkd:I

    sub-int/2addr p3, v1

    iget v1, v0, Lx/xe73;->xvkd:I

    if-gtz v1, :cond_26

    invoke-virtual {v0}, Lx/xe73;->x3u4()V

    :cond_26
    const/4 v0, 0x0

    :goto_27
    array-length v1, p0

    if-ge v0, v1, :cond_55

    if-gtz p3, :cond_2d

    goto :goto_55

    :cond_2d
    if-ne v0, p1, :cond_30

    goto :goto_52

    :cond_30
    aget-object v1, p0, v0

    if-eqz v1, :cond_52

    invoke-virtual {v1}, Lx/xe73;->x3u4()Z

    move-result v2

    if-nez v2, :cond_52

    iget v2, v1, Lx/xe73;->x3u4:I

    if-eq v2, p2, :cond_3f

    goto :goto_52

    :cond_3f
    iget v2, v1, Lx/xe73;->xvkd:I

    invoke-static {p3, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    iget v3, v1, Lx/xe73;->xvkd:I

    sub-int/2addr v3, v2

    iput v3, v1, Lx/xe73;->xvkd:I

    sub-int/2addr p3, v2

    iget v2, v1, Lx/xe73;->xvkd:I

    if-gtz v2, :cond_52

    invoke-virtual {v1}, Lx/xe73;->x3u4()V

    :cond_52
    :goto_52
    add-int/lit8 v0, v0, 0x1

    goto :goto_27

    :cond_55
    :goto_55
    return-void
.end method

.method public static x3u4()Z
    .registers 1

    const/4 v0, -0x1

    invoke-static {v0}, Lx/xg8h;->x3u4(B)Z

    move-result v0

    and-int/lit8 v0, v0, 0x1

    return v0
.end method

.method static x3u4(B)Z
    .registers 4

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v0

    iget-object v0, v0, Lx/x15f;->x3u4:Lx/x7cd;

    const/4 v1, 0x0

    if-eqz v0, :cond_33

    const/4 v2, -0x1

    if-lt p0, v2, :cond_33

    const/4 v2, 0x2

    if-le p0, v2, :cond_10

    goto :goto_33

    :cond_10
    iget-boolean v2, v0, Lx/x7cd;->x5p9:Z

    if-eqz v2, :cond_1a

    const-string p0, "B\u1ea1n \u0111\u00e3 c\u00f3 \u0111\u1ec7 t\u1eed"

    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return v1

    :cond_1a
    if-gez p0, :cond_22

    const/4 p0, 0x3

    invoke-static {p0}, Lx/xg8h;->x004(I)I

    move-result p0

    int-to-byte p0, p0

    :cond_22
    invoke-static {v0, v1, p0}, Lx/xg8h;->x3u4(Lx/x7cd;BB)V

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object p0

    invoke-virtual {p0}, Lx/x15f;->xyhq()V

    const-string p0, "B\u1ea1n \u0111\u00e3 nh\u1eadn \u0111\u1ec7 t\u1eed"

    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0

    :cond_33
    :goto_33
    return v1
.end method

.method public static x3u4(I)Z
    .registers 5

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v0

    iget-object v0, v0, Lx/x15f;->x3u4:Lx/x7cd;

    const/4 v1, 0x0

    if-eqz v0, :cond_2a

    iget-boolean v2, v0, Lx/x7cd;->x5p9:Z

    if-nez v2, :cond_e

    goto :goto_2a

    :cond_e
    if-ltz p0, :cond_29

    const/4 v2, 0x2

    if-le p0, v2, :cond_14

    goto :goto_29

    :cond_14
    iget-byte v2, v0, Lx/x7cd;->x004:B

    iget-byte v3, v0, Lx/x7cd;->x38g:B

    if-eqz v3, :cond_1d

    invoke-static {v0, v1}, Lx/xg8h;->x3u4(Lx/x7cd;Z)V

    :cond_1d
    int-to-byte p0, p0

    const/4 v1, 0x1

    invoke-static {v0, v1, p0}, Lx/xg8h;->x3u4(Lx/x7cd;BB)V

    iput-byte v2, v0, Lx/x7cd;->x004:B

    const-string p0, "B\u1ea1n \u0111\u00e3 nh\u1eadn \u0111\u1ec7 t\u1eed Mab\u01b0"

    :goto_26
    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    :cond_29
    :goto_29
    return v1

    :cond_2a
    :goto_2a
    const-string p0, "Y\u00eau c\u1ea7u ph\u1ea3i c\u00f3 \u0111\u1ec7 t\u1eed"

    goto :goto_26
.end method

.method public static x3u4(II)Z
    .registers 6

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v0

    iget-object v0, v0, Lx/x15f;->x3u4:Lx/x7cd;

    const/4 v1, 0x1

    if-eqz v0, :cond_5e

    iget-boolean v2, v0, Lx/x7cd;->x5p9:Z

    if-nez v2, :cond_e

    goto :goto_5e

    :cond_e
    const/4 v2, 0x6

    if-ne p0, v2, :cond_1a

    iget-object p0, v0, Lx/x7cd;->x004:[Lx/xe73;

    invoke-static {v0, p0, p1}, Lx/xg8h;->x3u4(Lx/x7cd;[Lx/xe73;I)Z

    move-result p0

    if-nez p0, :cond_4e

    return v1

    :cond_1a
    const/4 v2, 0x7

    if-ne p0, v2, :cond_5c

    invoke-static {v0, p1}, Lx/xe91;->x3u4(Lx/x7cd;I)I

    move-result p0

    if-ltz p0, :cond_5b

    iget-object p1, v0, Lx/x7cd;->x3u4:[Lx/xe73;

    array-length p1, p1

    if-lt p0, p1, :cond_29

    goto :goto_5b

    :cond_29
    iget-object p1, v0, Lx/x7cd;->x3u4:[Lx/xe73;

    aget-object p1, p1, p0

    if-eqz p1, :cond_5b

    invoke-virtual {p1}, Lx/xe73;->x3u4()Z

    move-result v2

    if-eqz v2, :cond_36

    goto :goto_5b

    :cond_36
    invoke-static {v0}, Lx/xg8h;->xmrf(Lx/x7cd;)I

    move-result v2

    if-gez v2, :cond_42

    const-string p0, "H\u00e0nh trang \u0111\u00e3 \u0111\u1ea7y"

    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return v1

    :cond_42
    iget-object v3, v0, Lx/x7cd;->x004:[Lx/xe73;

    aput-object p1, v3, v2

    iget-object p1, v0, Lx/x7cd;->x3u4:[Lx/xe73;

    invoke-static {}, Lx/xe73;->x3u4()Lx/xe73;

    move-result-object v2

    aput-object v2, p1, p0

    :cond_4e
    invoke-static {v0, v1}, Lx/x6gh;->x3u4(Lx/x7cd;Z)V

    invoke-static {v0}, Lx/xpp4;->x3u4(Lx/x7cd;)V

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object p0

    invoke-virtual {p0}, Lx/x15f;->xyhq()V

    :cond_5b
    :goto_5b
    return v1

    :cond_5c
    const/4 p0, 0x0

    return p0

    :cond_5e
    :goto_5e
    return v1
.end method

.method private static x3u4(III)Z
    .registers 5

    invoke-static {}, Lx/xyhq;->x3u4()Lx/xyhq;

    move-result-object v0

    if-eqz v0, :cond_12

    iget v1, v0, Lx/xyhq;->xvkd:I

    iget v0, v0, Lx/xyhq;->xyhq:I

    invoke-static {v1, v0, p0, p1}, Lx/xg8h;->x3u4(IIII)I

    move-result p0

    if-gt p0, p2, :cond_12

    const/4 p0, 0x1

    return p0

    :cond_12
    const/4 p0, 0x0

    return p0
.end method

.method static x3u4(ILx/xyhq;Lx/xyhq;I)Z
    .registers 19

    move-object/from16 v0, p1

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v1

    iget-object v1, v1, Lx/x15f;->x3u4:Lx/x7cd;

    const/4 v2, 0x0

    if-eqz v1, :cond_d3

    iget-boolean v3, v1, Lx/x7cd;->x5p9:Z

    if-eqz v3, :cond_d3

    if-eqz v0, :cond_d3

    iget-byte v3, v1, Lx/x7cd;->x38g:B

    if-nez v3, :cond_d3

    iget-byte v3, v1, Lx/x7cd;->xt2k:B

    const/4 v4, 0x3

    if-eq v3, v4, :cond_d3

    iget-byte v3, v1, Lx/x7cd;->xt2k:B

    const/4 v4, 0x4

    if-ne v3, v4, :cond_21

    goto/16 :goto_d3

    :cond_21
    invoke-static {}, Lx/xyhq;->xyhq()Lx/xyhq;

    move-result-object v3

    const/4 v5, 0x0

    :goto_26
    sget-object v6, Lx/x1at;->x004:Lx/xfi1;

    invoke-virtual {v6}, Lx/xfi1;->size()I

    move-result v6

    if-lt v5, v6, :cond_30

    goto/16 :goto_ca

    :cond_30
    sget-object v6, Lx/x1at;->x004:Lx/xfi1;

    invoke-virtual {v6, v5}, Lx/xfi1;->elementAt(I)Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v3, :cond_cb

    invoke-static {v0, v3}, Lx/xzdk;->x3u4(Lx/xyhq;Lx/xyhq;)Z

    move-result v5

    if-eqz v5, :cond_ca

    const/4 v5, 0x2

    move-object/from16 v6, p2

    if-eq v3, v6, :cond_4f

    move/from16 v7, p3

    if-lt v7, v5, :cond_ca

    invoke-static {v0, v3}, Lx/xzdk;->xvkd(Lx/xyhq;Lx/xyhq;)Z

    move-result v0

    if-nez v0, :cond_4f

    goto/16 :goto_ca

    :cond_4f
    if-gez p0, :cond_52

    goto :goto_53

    :cond_52
    move v2, p0

    :goto_53
    invoke-static {v1}, Lx/xg8h;->xaqf(Lx/x7cd;)I

    move-result v0

    invoke-static {v1}, Lx/xg8h;->x102(Lx/x7cd;)I

    move-result v6

    int-to-long v7, v0

    int-to-long v9, v2

    mul-long v11, v7, v9

    const-wide/16 v13, 0x64

    div-long/2addr v11, v13

    long-to-int v2, v11

    int-to-long v11, v6

    mul-long v9, v9, v11

    div-long/2addr v9, v13

    long-to-int v10, v9

    const/4 v9, 0x1

    if-ge v2, v9, :cond_6c

    const/4 v2, 0x1

    :cond_6c
    if-ge v10, v9, :cond_6f

    const/4 v10, 0x1

    :cond_6f
    iget v13, v1, Lx/x7cd;->x7pr:I

    if-gtz v13, :cond_a9

    if-le v2, v0, :cond_76

    goto :goto_77

    :cond_76
    move v0, v2

    :goto_77
    iput v0, v1, Lx/x7cd;->x7pr:I

    if-le v10, v6, :cond_7c

    goto :goto_7d

    :cond_7c
    move v6, v10

    :goto_7d
    iput v6, v1, Lx/x7cd;->xvy0:I

    const-wide/16 v2, 0x0

    sput-wide v2, Lx/xg8h;->x5p9:J

    invoke-static {v1}, Lx/xg8h;->x3u4(Lx/x7cd;)Lx/xyhq;

    move-result-object v0

    invoke-virtual {v0}, Lx/xyhq;->x38g()V

    iget v2, v1, Lx/x7cd;->x7pr:I

    int-to-long v2, v2

    iput-wide v2, v0, Lx/xyhq;->xyhq:J

    iget v1, v1, Lx/x7cd;->xvy0:I

    int-to-long v1, v1

    iput-wide v1, v0, Lx/xyhq;->xvkd:J

    iget v1, v0, Lx/xyhq;->xvkd:I

    iget v2, v0, Lx/xyhq;->xyhq:I

    invoke-static {v1, v2, v5}, Lx/x2qg;->x3u4(III)Z

    move-result v1

    if-eqz v1, :cond_9f

    const/4 v4, 0x1

    :cond_9f
    int-to-byte v1, v4

    iput v1, v0, Lx/xyhq;->x1oh:I

    invoke-static {v0}, Lx/xg8h;->xyhq(Lx/xyhq;)V

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const/4 p0, 0x1

    goto :goto_c9

    :cond_a9
    iget v0, v1, Lx/x7cd;->x7pr:I

    int-to-long v4, v0

    int-to-long v13, v2

    add-long/2addr v4, v13

    iget v0, v1, Lx/x7cd;->xvy0:I

    int-to-long v13, v0

    const/4 p0, 0x1

    int-to-long v9, v10

    add-long/2addr v13, v9

    cmp-long v0, v4, v7

    if-lez v0, :cond_b9

    goto :goto_ba

    :cond_b9
    move-wide v7, v4

    :goto_ba
    long-to-int v0, v7

    iput v0, v1, Lx/x7cd;->x7pr:I

    cmp-long v0, v13, v11

    if-lez v0, :cond_c2

    goto :goto_c3

    :cond_c2
    move-wide v11, v13

    :goto_c3
    long-to-int v0, v11

    iput v0, v1, Lx/x7cd;->xvy0:I

    invoke-static {v1, v3}, Lx/xg8h;->xyhq(Lx/x7cd;Lx/xyhq;)V

    :goto_c9
    return p0

    :cond_ca
    :goto_ca
    return v2

    :cond_cb
    move-object/from16 v6, p2

    move/from16 v7, p3

    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_26

    :cond_d3
    :goto_d3
    return v2
.end method

.method public static x3u4(J)Z
    .registers 6

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v0

    iget-object v0, v0, Lx/x15f;->x3u4:Lx/x7cd;

    if-eqz v0, :cond_1f

    iget-boolean v1, v0, Lx/x7cd;->x5p9:Z

    if-eqz v1, :cond_1f

    const/16 v1, 0x69

    invoke-static {v0, v1}, Lx/xg8h;->xyhq(Lx/x7cd;I)Z

    move-result v0

    if-eqz v0, :cond_1f

    sget-wide v0, Lx/xg8h;->x3u4:J

    const-wide/16 v2, 0x1388

    add-long/2addr v0, v2

    cmp-long v2, p0, v0

    if-ltz v2, :cond_1f

    const/4 p0, 0x1

    return p0

    :cond_1f
    const/4 p0, 0x0

    return p0
.end method

.method static x3u4(Lx/x7cd;)Z
    .registers 5

    const/4 v0, 0x1

    if-eqz p0, :cond_3e

    iget-boolean v1, p0, Lx/x7cd;->x5p9:Z

    if-nez v1, :cond_8

    goto :goto_3e

    :cond_8
    iget-object v1, p0, Lx/x7cd;->xt2k:[I

    const/4 v2, 0x3

    aget v1, v1, v2

    if-gez v1, :cond_17

    const-string v1, "\u00cdt nh\u1ea5t \u0111\u1ec7 t\u1eed ng\u01b0\u01a1i ph\u1ea3i c\u00f3 chi\u00eau 4 ch\u1ee9!"

    :goto_11
    invoke-static {p0, v1}, Lx/xg8h;->xvkd(Lx/x7cd;Ljava/lang/String;)Z

    move-result p0

    and-int/2addr p0, v0

    return p0

    :cond_17
    iget-object v1, p0, Lx/x7cd;->xt2k:[I

    aget v1, v1, v2

    :cond_1b
    invoke-static {v2}, Lx/xg8h;->xyhq(I)I

    move-result v3

    if-eq v3, v1, :cond_1b

    iget-object v1, p0, Lx/x7cd;->xt2k:[I

    aput v3, v1, v2

    iget-object v1, p0, Lx/x7cd;->x38g:[I

    aput v0, v1, v2

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v1

    iget-object v1, v1, Lx/x15f;->x3u4:Lx/x7cd;

    if-ne v1, p0, :cond_3d

    invoke-static {}, Lx/xyhq;->xyhq()Lx/xyhq;

    move-result-object v1

    invoke-static {p0, v1}, Lx/xg8h;->xvkd(Lx/x7cd;Lx/xyhq;)V

    const-string p0, "C\u00e1m \u01a1n s\u01b0 ph\u1ee5"

    invoke-static {p0}, Lx/xg8h;->x3u4(Ljava/lang/String;)V

    :cond_3d
    return v0

    :cond_3e
    :goto_3e
    const-string v1, "Ng\u01b0\u01a1i l\u00e0m g\u00ec c\u00f3 \u0111\u1ec7 t\u1eed?"

    goto :goto_11
.end method

.method private static x3u4(Lx/x7cd;B)Z
    .registers 11

    invoke-static {}, Lx/x92o;->x3u4()J

    move-result-wide v0

    const-string v2, "Y\u00eau c\u1ea7u ph\u1ea3i c\u00f3 \u0111\u1ec7 t\u1eed v\u00e0 \u0111\u1ec7 t\u1eed c\u00f2n s\u1ed1ng"

    const/4 v3, 0x0

    if-eqz p0, :cond_cb

    iget-boolean v4, p0, Lx/x7cd;->x5p9:Z

    if-eqz v4, :cond_cb

    iget v4, p0, Lx/x7cd;->x7pr:I

    if-gtz v4, :cond_13

    goto/16 :goto_cb

    :cond_13
    iget-byte v4, p0, Lx/x7cd;->x38g:B

    if-eqz v4, :cond_1d

    const-string p0, "Kh\u00f4ng th\u1ec3 th\u1ef1c hi\u1ec7n"

    :goto_19
    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return v3

    :cond_1d
    sget-wide v4, Lx/xg8h;->x4f0:J

    sub-long v4, v0, v4

    const-wide/16 v6, 0x1388

    cmp-long v8, v4, v6

    if-gez v8, :cond_48

    sget-wide p0, Lx/xg8h;->x4f0:J

    sub-long/2addr v0, p0

    sub-long/2addr v6, v0

    const-wide/16 p0, 0x3e7

    add-long/2addr v6, p0

    const-wide/16 p0, 0x3e8

    div-long/2addr v6, p0

    long-to-int p0, v6

    new-instance p1, Ljava/lang/StringBuffer;

    const-string v0, "Vui l\u00f2ng \u0111\u1ee3i "

    invoke-direct {p1, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object p0

    const-string p1, " gi\u00e2y n\u1eefa"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_19

    :cond_48
    invoke-static {p0}, Lx/xg8h;->x652(Lx/x7cd;)V

    iget v4, p0, Lx/x7cd;->x7pr:I

    if-gtz v4, :cond_53

    invoke-static {v2}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return v3

    :cond_53
    invoke-static {}, Lx/xyhq;->xyhq()Lx/xyhq;

    move-result-object v2

    invoke-static {v2}, Lx/xg8h;->x004(Lx/xyhq;)V

    iput-byte p1, p0, Lx/x7cd;->x38g:B

    const-wide/16 v4, 0x0

    const/4 v6, 0x4

    if-ne p1, v6, :cond_66

    const-wide/32 v7, 0x927c0

    add-long/2addr v0, v7

    goto :goto_67

    :cond_66
    move-wide v0, v4

    :goto_67
    iput-wide v0, p0, Lx/x7cd;->xjjh:J

    iput-byte v6, p0, Lx/x7cd;->xt2k:B

    iput-byte v6, v2, Lx/xyhq;->x3u4:B

    iput-byte v3, v2, Lx/xyhq;->xaqf:B

    iput-boolean v3, v2, Lx/xyhq;->xss0:Z

    iget v0, p0, Lx/x7cd;->x7pr:I

    int-to-long v0, v0

    iput-wide v0, v2, Lx/xyhq;->xyhq:J

    iget v0, p0, Lx/x7cd;->xvy0:I

    int-to-long v0, v0

    iput-wide v0, v2, Lx/xyhq;->xvkd:J

    sput-wide v4, Lx/xg8h;->x38g:J

    sput-wide v4, Lx/xg8h;->xt2k:J

    sput-wide v4, Lx/xg8h;->xmrf:J

    sput v3, Lx/xg8h;->x38g:I

    sput v3, Lx/xg8h;->xt2k:I

    invoke-static {}, Lx/xg8h;->x9xs()V

    invoke-static {}, Lx/xg8h;->x652()V

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lx/x6gh;->x3u4(Lx/x7cd;Z)V

    invoke-static {}, Lx/xyhq;->x3u4()Lx/xyhq;

    move-result-object v1

    iget-wide v2, v1, Lx/xyhq;->x004:J

    iput-wide v2, v1, Lx/xyhq;->xyhq:J

    iget-wide v2, v1, Lx/xyhq;->x4qd:J

    iput-wide v2, v1, Lx/xyhq;->xvkd:J

    iget-wide v2, v1, Lx/xyhq;->xyhq:J

    long-to-int v3, v2

    iput v3, p0, Lx/x7cd;->x43l:I

    iget-wide v1, v1, Lx/xyhq;->xvkd:J

    long-to-int v2, v1

    iput v2, p0, Lx/x7cd;->xhyo:I

    const/16 v1, 0x8

    if-eq p1, v1, :cond_b0

    const/16 v1, 0x9

    if-ne p1, v1, :cond_ae

    goto :goto_b0

    :cond_ae
    move v1, p1

    goto :goto_b1

    :cond_b0
    :goto_b0
    const/4 v1, 0x6

    :goto_b1
    invoke-static {v1}, Lx/xg8h;->x3u4(B)V

    invoke-static {p0}, Lx/xg8h;->xv4z(Lx/x7cd;)V

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object p0

    invoke-virtual {p0}, Lx/x15f;->xyhq()V

    if-ne p1, v6, :cond_c3

    const-string p0, "L\u01b0\u1ee1ng Long Nh\u1ea5t Th\u1ec3"

    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    :cond_c3
    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    return v0

    :cond_cb
    :goto_cb
    invoke-static {v2}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return v3
.end method

.method private static x3u4(Lx/x7cd;I)Z
    .registers 8

    invoke-static {p0, p1}, Lx/xg8h;->xvkd(Lx/x7cd;I)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    cmp-long v5, v0, v2

    if-ltz v5, :cond_5f

    iget-wide v2, p0, Lx/x7cd;->x9jw:J

    cmp-long v5, v2, v0

    if-gez v5, :cond_12

    goto :goto_5f

    :cond_12
    const/4 v0, 0x1

    if-nez p1, :cond_23

    iget p1, p0, Lx/x7cd;->xymy:I

    add-int/lit8 p1, p1, 0x14

    iget-byte p0, p0, Lx/x7cd;->x004:B

    invoke-static {p0}, Lx/xvzj;->x3u4(I)I

    move-result p0

    if-gt p1, p0, :cond_22

    return v0

    :cond_22
    return v4

    :cond_23
    if-ne p1, v0, :cond_33

    iget p1, p0, Lx/x7cd;->xayl:I

    add-int/lit8 p1, p1, 0x14

    iget-byte p0, p0, Lx/x7cd;->x004:B

    invoke-static {p0}, Lx/xvzj;->x3u4(I)I

    move-result p0

    if-gt p1, p0, :cond_32

    return v0

    :cond_32
    return v4

    :cond_33
    const/4 v1, 0x2

    if-ne p1, v1, :cond_42

    iget p1, p0, Lx/x7cd;->xj6h:I

    iget-byte p0, p0, Lx/x7cd;->x004:B

    invoke-static {p0}, Lx/xvzj;->xvkd(I)I

    move-result p0

    if-ge p1, p0, :cond_41

    return v0

    :cond_41
    return v4

    :cond_42
    const/4 v1, 0x3

    if-ne p1, v1, :cond_51

    iget p1, p0, Lx/x7cd;->xvyz:I

    iget-byte p0, p0, Lx/x7cd;->x004:B

    invoke-static {p0}, Lx/xvzj;->xyhq(I)I

    move-result p0

    if-ge p1, p0, :cond_50

    return v0

    :cond_50
    return v4

    :cond_51
    const/4 v1, 0x4

    if-ne p1, v1, :cond_5f

    iget p1, p0, Lx/x7cd;->x322:I

    iget-byte p0, p0, Lx/x7cd;->x004:B

    invoke-static {p0}, Lx/xvzj;->x004(I)I

    move-result p0

    if-ge p1, p0, :cond_5f

    return v0

    :cond_5f
    :goto_5f
    return v4
.end method

.method private static x3u4(Lx/x7cd;J)Z
    .registers 11

    sget-wide v0, Lx/xg8h;->xyhq:J

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    cmp-long v5, v0, v3

    if-lez v5, :cond_14

    sget-wide v0, Lx/xg8h;->xyhq:J

    sub-long v0, p1, v0

    const-wide/16 v5, 0x3e8

    cmp-long v7, v0, v5

    if-gez v7, :cond_14

    return v2

    :cond_14
    sput-wide p1, Lx/xg8h;->xyhq:J

    invoke-static {p0, p1, p2}, Lx/xg8h;->x3u4(Lx/x7cd;J)V

    iget v0, p0, Lx/x7cd;->xjn4:I

    const/4 v1, -0x1

    const/4 v5, 0x1

    if-eq v0, v1, :cond_27

    iget-wide v6, p0, Lx/x7cd;->xiln:J

    cmp-long v0, v6, p1

    if-lez v0, :cond_27

    const/4 p1, 0x1

    goto :goto_28

    :cond_27
    const/4 p1, 0x0

    :goto_28
    if-eqz p1, :cond_2c

    iget v1, p0, Lx/x7cd;->xjn4:I

    :cond_2c
    const/4 p2, 0x0

    :goto_2d
    const/16 v0, 0x14

    if-lt v2, v0, :cond_34

    and-int/lit8 p0, p2, 0x1

    return p0

    :cond_34
    invoke-static {p0, v1}, Lx/xg8h;->x3u4(Lx/x7cd;I)I

    move-result v0

    if-ltz v0, :cond_42

    invoke-static {p0, v0}, Lx/xg8h;->xvkd(Lx/x7cd;I)Z

    move-result v0

    if-eqz v0, :cond_42

    :goto_40
    const/4 p2, 0x1

    goto :goto_5b

    :cond_42
    if-eqz p1, :cond_5b

    invoke-static {p0}, Lx/xg8h;->xvkd(Lx/x7cd;)J

    move-result-wide v6

    cmp-long v0, v6, v3

    if-gtz v0, :cond_5b

    iget v0, p0, Lx/x7cd;->xjn4:I

    invoke-static {p0, v0}, Lx/xg8h;->xyhq(Lx/x7cd;I)I

    move-result v0

    if-ltz v0, :cond_5b

    invoke-static {p0, v0}, Lx/xg8h;->xvkd(Lx/x7cd;I)Z

    move-result v0

    if-eqz v0, :cond_5b

    goto :goto_40

    :cond_5b
    :goto_5b
    add-int/lit8 v2, v2, 0x1

    goto :goto_2d
.end method

.method private static x3u4(Lx/x7cd;Ljava/lang/String;)Z
    .registers 5

    const/4 v0, 0x0

    if-eqz p0, :cond_7d

    if-nez p1, :cond_7

    goto/16 :goto_7d

    :cond_7
    const-string v1, "bien hinh"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_14

    invoke-static {p0}, Lx/xg8h;->xz82(Lx/x7cd;)V

    return v2

    :cond_14
    const-string v1, "ten con la "

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_26

    const/16 v0, 0xb

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lx/xg8h;->x3u4(Lx/x7cd;Ljava/lang/String;)V

    return v2

    :cond_26
    const-string v1, "di theo"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_79

    const-string v1, "follow"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_37

    goto :goto_79

    :cond_37
    const-string v1, "bao ve"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_75

    const-string v1, "protect"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_48

    goto :goto_75

    :cond_48
    const-string v1, "tan cong"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_70

    const-string v1, "attack"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_59

    goto :goto_70

    :cond_59
    const-string v1, "ve nha"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6b

    const-string v1, "go home"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6a

    goto :goto_6b

    :cond_6a
    return v0

    :cond_6b
    :goto_6b
    const/4 p1, 0x3

    invoke-static {p0, p1}, Lx/xg8h;->x3u4(Lx/x7cd;I)V

    return v2

    :cond_70
    :goto_70
    const/4 p1, 0x2

    invoke-static {p0, p1}, Lx/xg8h;->x3u4(Lx/x7cd;I)V

    return v2

    :cond_75
    :goto_75
    invoke-static {p0, v2}, Lx/xg8h;->x3u4(Lx/x7cd;I)V

    return v2

    :cond_79
    :goto_79
    invoke-static {p0, v0}, Lx/xg8h;->x3u4(Lx/x7cd;I)V

    return v2

    :cond_7d
    :goto_7d
    return v0
.end method

.method private static x3u4(Lx/x7cd;Lx/x9io;Lx/xki7;)Z
    .registers 15

    invoke-static {p0}, Lx/xg8h;->x9io(Lx/x7cd;)I

    move-result v0

    int-to-long v0, v0

    const/16 v2, 0x13

    invoke-static {p0, v0, v1, v2}, Lx/xg8h;->xvkd(Lx/x7cd;JI)J

    move-result-wide v0

    const/16 v2, 0x64

    invoke-static {v2}, Lx/xg8h;->x004(I)I

    move-result v2

    invoke-static {p0}, Lx/xg8h;->x5p9(Lx/x7cd;)I

    move-result v3

    const/4 v4, 0x1

    if-ge v2, v3, :cond_1a

    const/4 v2, 0x1

    goto :goto_1b

    :cond_1a
    const/4 v2, 0x0

    :goto_1b
    const-wide v5, 0x7fffffffffffffffL

    const-wide/16 v7, 0x2

    const-wide v9, 0x3fffffffffffffffL    # 1.9999999999999998

    if-eqz v2, :cond_41

    cmp-long v3, v0, v9

    if-lez v3, :cond_2f

    move-wide v0, v5

    goto :goto_31

    :cond_2f
    mul-long v0, v0, v7

    :goto_31
    const/4 v3, 0x5

    invoke-static {p0, v3}, Lx/xg8h;->x4qd(Lx/x7cd;I)I

    move-result v3

    iget-object v11, p0, Lx/x7cd;->x3u4:[Lx/xe73;

    invoke-static {v11}, Lx/x6gh;->x3u4([Lx/xe73;)I

    move-result v11

    add-int/2addr v3, v11

    invoke-static {v0, v1, v3}, Lx/xg8h;->x3u4(JI)J

    move-result-wide v0

    :cond_41
    iget-object p2, p2, Lx/xki7;->x3u4:Lx/xfxq;

    iget-byte p2, p2, Lx/xfxq;->x3u4:B

    invoke-static {p0, v0, v1, p2}, Lx/xg8h;->x3u4(Lx/x7cd;JI)J

    move-result-wide v0

    const/16 p2, 0x20a

    invoke-static {p0, p2}, Lx/x6gh;->x4qd(Lx/x7cd;I)Z

    move-result p0

    if-eqz p0, :cond_59

    cmp-long p0, v0, v9

    if-lez p0, :cond_56

    goto :goto_58

    :cond_56
    mul-long v5, v0, v7

    :goto_58
    move-wide v0, v5

    :cond_59
    const/16 p0, 0xb

    invoke-static {p0}, Lx/xg8h;->x004(I)I

    move-result p0

    add-int/lit8 p0, p0, 0x5f

    int-to-long v5, p0

    mul-long v0, v0, v5

    const-wide/16 v5, 0x64

    div-long/2addr v0, v5

    iget p0, p1, Lx/x9io;->xira:I

    invoke-static {v0, v1}, Lx/xg8h;->x3u4(J)I

    move-result p1

    invoke-static {p0, p1, v2}, Lx/x6uu;->x3u4(IIZ)Z

    move-result p0

    and-int/2addr p0, v4

    return p0
.end method

.method private static x3u4(Lx/x7cd;Lx/xe73;)Z
    .registers 4

    iget v0, p1, Lx/xe73;->x3u4:I

    const/4 v1, 0x1

    sparse-switch v0, :sswitch_data_30

    const/4 p0, 0x0

    return p0

    :sswitch_8
    iget p0, p1, Lx/xe73;->x3u4:I

    invoke-static {p0}, Lx/xg8h;->xz82(I)Z

    move-result p0

    goto :goto_1a

    :sswitch_f
    invoke-static {p0}, Lx/x6gh;->x652(Lx/x7cd;)V

    const/4 p0, 0x1

    goto :goto_1a

    :sswitch_14
    iget p0, p1, Lx/xe73;->x3u4:I

    invoke-static {p0}, Lx/xg8h;->x4qd(I)Z

    move-result p0

    :goto_1a
    if-eqz p0, :cond_28

    iget v0, p1, Lx/xe73;->xvkd:I

    sub-int/2addr v0, v1

    iput v0, p1, Lx/xe73;->xvkd:I

    iget v0, p1, Lx/xe73;->xvkd:I

    if-gtz v0, :cond_28

    invoke-virtual {p1}, Lx/xe73;->x3u4()V

    :cond_28
    and-int/2addr p0, v1

    return p0

    :sswitch_2a
    const-string p0, "H\u00e3y chat: ten con la [t\u00ean mu\u1ed1n \u0111\u1eb7t]"

    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return v1

    :sswitch_data_30
    .sparse-switch
        0x190 -> :sswitch_2a
        0x192 -> :sswitch_14
        0x193 -> :sswitch_14
        0x194 -> :sswitch_14
        0x2f7 -> :sswitch_14
        0x65c -> :sswitch_f
        0x6de -> :sswitch_8
        0x6df -> :sswitch_8
        0x6e0 -> :sswitch_8
    .end sparse-switch
.end method

.method private static x3u4(Lx/x7cd;Lx/xe73;Lx/xkok;)Z
    .registers 9

    iget-wide v0, p0, Lx/x7cd;->xwro:J

    const-wide/32 v2, 0x16e360

    const/4 v4, 0x0

    cmp-long v5, v0, v2

    if-gez v5, :cond_b

    return v4

    :cond_b
    iget-byte v0, p2, Lx/xkok;->xvkd:B

    const/4 v1, 0x3

    if-ge v0, v1, :cond_17

    iget-byte v0, p2, Lx/xkok;->xvkd:B

    iget-byte v1, p0, Lx/x7cd;->xmrf:B

    if-eq v0, v1, :cond_17

    return v4

    :cond_17
    iget-byte v0, p2, Lx/xkok;->x3u4:B

    const/16 v1, 0x19

    if-ne v0, v1, :cond_26

    iget v0, p1, Lx/xe73;->x3u4:I

    invoke-static {v0}, Lx/xg8h;->x1oh(I)Z

    move-result v0

    if-nez v0, :cond_26

    return v4

    :cond_26
    iget v0, p2, Lx/xkok;->x3u4:I

    int-to-long v0, v0

    invoke-virtual {p1}, Lx/xe73;->xvkd()V

    const/4 v2, 0x0

    :goto_2d
    iget v3, p1, Lx/xe73;->x4qd:I

    if-lt v2, v3, :cond_32

    goto :goto_44

    :cond_32
    iget-object v3, p1, Lx/xe73;->x3u4:[I

    aget v3, v3, v2

    const/16 v5, 0x15

    if-ne v3, v5, :cond_7f

    iget-object v0, p1, Lx/xe73;->xvkd:[I

    aget v0, v0, v2

    int-to-long v0, v0

    const-wide/32 v2, 0x3b9aca00

    mul-long v0, v0, v2

    :goto_44
    iget-wide v2, p0, Lx/x7cd;->xwro:J

    cmp-long v5, v2, v0

    if-gez v5, :cond_4b

    return v4

    :cond_4b
    iget-byte p2, p2, Lx/xkok;->x3u4:B

    invoke-static {p0, p2}, Lx/xg8h;->xz82(Lx/x7cd;I)I

    move-result p2

    if-ltz p2, :cond_7e

    iget-object v0, p0, Lx/x7cd;->x3u4:[Lx/xe73;

    array-length v0, v0

    if-lt p2, v0, :cond_59

    goto :goto_7e

    :cond_59
    iget p2, p1, Lx/xe73;->x3u4:I

    const/16 v0, 0x2b3

    const/4 v1, 0x1

    if-eq p2, v0, :cond_6c

    iget p2, p1, Lx/xe73;->x3u4:I

    const/16 v0, 0x2b4

    if-eq p2, v0, :cond_6c

    iget p1, p1, Lx/xe73;->x3u4:I

    const/16 p2, 0x2b5

    if-ne p1, p2, :cond_7a

    :cond_6c
    invoke-static {p0, v4}, Lx/xg8h;->x004(Lx/x7cd;I)Z

    move-result p1

    if-eqz p1, :cond_7a

    const/4 p1, 0x5

    invoke-static {p0, p1}, Lx/xg8h;->x004(Lx/x7cd;I)Z

    move-result p0

    if-eqz p0, :cond_7a

    goto :goto_7b

    :cond_7a
    const/4 v4, 0x1

    :goto_7b
    and-int/lit8 p0, v4, 0x1

    return p0

    :cond_7e
    :goto_7e
    return v4

    :cond_7f
    add-int/lit8 v2, v2, 0x1

    goto :goto_2d
.end method

.method private static x3u4(Lx/x7cd;Lx/xki7;J)Z
    .registers 9

    const/4 v0, 0x0

    if-eqz p0, :cond_40

    if-eqz p1, :cond_40

    iget-object v1, p1, Lx/xki7;->x3u4:Lx/xfxq;

    if-nez v1, :cond_a

    goto :goto_40

    :cond_a
    iget v1, p1, Lx/xki7;->xvkd:I

    const/16 v2, 0x32

    if-le v1, v2, :cond_17

    iget v1, p1, Lx/xki7;->xvkd:I

    int-to-long v1, v1

    const-wide/16 v3, 0x32

    sub-long/2addr v1, v3

    goto :goto_19

    :cond_17
    const-wide/16 v1, 0x0

    :goto_19
    iget-wide v3, p1, Lx/xki7;->xvkd:J

    sub-long/2addr p2, v3

    cmp-long v3, p2, v1

    if-gez v3, :cond_21

    return v0

    :cond_21
    iget-object p2, p1, Lx/xki7;->x3u4:Lx/xfxq;

    iget p2, p2, Lx/xfxq;->xvkd:I

    const/4 p3, 0x1

    if-ne p2, p3, :cond_36

    invoke-static {p0}, Lx/xg8h;->x102(Lx/x7cd;)I

    move-result p2

    iget p1, p1, Lx/xki7;->x4qd:I

    mul-int p2, p2, p1

    int-to-long p1, p2

    const-wide/16 v1, 0x64

    div-long/2addr p1, v1

    long-to-int p2, p1

    goto :goto_38

    :cond_36
    iget p2, p1, Lx/xki7;->x4qd:I

    :goto_38
    if-gez p2, :cond_3b

    const/4 p2, 0x0

    :cond_3b
    iget p0, p0, Lx/x7cd;->xvy0:I

    if-lt p0, p2, :cond_40

    return p3

    :cond_40
    :goto_40
    return v0
.end method

.method private static x3u4(Lx/x7cd;Lx/xyhq;J)Z
    .registers 22

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-wide/from16 v2, p2

    iget-object v4, v1, Lx/xyhq;->x3u4:[Lx/xki7;

    const/4 v5, 0x0

    if-nez v4, :cond_c

    return v5

    :cond_c
    iget-object v4, v1, Lx/xyhq;->x3u4:[Lx/xki7;

    array-length v4, v4

    const/4 v6, 0x2

    const/4 v7, 0x1

    if-le v4, v6, :cond_bc

    iget-object v4, v1, Lx/xyhq;->x3u4:[Lx/xki7;

    aget-object v4, v4, v6

    if-eqz v4, :cond_bc

    iget-object v8, v4, Lx/xki7;->x3u4:Lx/xfxq;

    if-eqz v8, :cond_bc

    iget-object v8, v4, Lx/xki7;->x3u4:Lx/xfxq;

    iget-byte v8, v8, Lx/xfxq;->x3u4:B

    const/4 v9, 0x6

    if-ne v8, v9, :cond_7a

    invoke-static {v0, v1, v4, v2, v3}, Lx/xg8h;->x3u4(Lx/x7cd;Lx/xyhq;Lx/xki7;J)Z

    move-result v9

    if-eqz v9, :cond_7a

    invoke-static {v0, v1, v4, v2, v3}, Lx/xg8h;->xvkd(Lx/x7cd;Lx/xyhq;Lx/xki7;J)Z

    move-result v2

    if-nez v2, :cond_31

    return v5

    :cond_31
    iget v2, v4, Lx/xki7;->x3u4:I

    mul-int/lit8 v2, v2, 0x1e

    add-int/lit8 v9, v2, 0x78

    iget v2, v4, Lx/xki7;->x3u4:I

    add-int/2addr v2, v6

    iget-object v0, v0, Lx/x7cd;->x3u4:[Lx/xe73;

    const/16 v3, 0x7f

    invoke-static {v0, v3}, Lx/x6gh;->xvkd([Lx/xe73;I)Z

    move-result v0

    if-eqz v0, :cond_46

    mul-int/lit8 v2, v2, 0x2

    :cond_46
    move v10, v2

    :goto_47
    sget-object v0, Lx/x1at;->xz82:Lx/xfi1;

    invoke-virtual {v0}, Lx/xfi1;->size()I

    move-result v0

    if-lt v5, v0, :cond_50

    return v7

    :cond_50
    sget-object v0, Lx/x1at;->xz82:Lx/xfi1;

    invoke-virtual {v0, v5}, Lx/xfi1;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lx/x9io;

    if-eqz v0, :cond_77

    iget-wide v2, v0, Lx/x9io;->xvkd:J

    const-wide/16 v11, 0x0

    cmp-long v4, v2, v11

    if-lez v4, :cond_77

    iget-boolean v2, v0, Lx/x9io;->xv4z:Z

    if-nez v2, :cond_77

    iget v2, v1, Lx/xyhq;->xvkd:I

    iget v3, v1, Lx/xyhq;->xyhq:I

    iget v4, v0, Lx/x9io;->x1oh:I

    iget v6, v0, Lx/x9io;->xv4z:I

    invoke-static {v2, v3, v4, v6}, Lx/xg8h;->x3u4(IIII)I

    move-result v2

    if-gt v2, v9, :cond_77

    invoke-static {v0, v10, v1}, Lx/xzdk;->x3u4(Lx/x9io;ILx/xyhq;)V

    :cond_77
    add-int/lit8 v5, v5, 0x1

    goto :goto_47

    :cond_7a
    iget v9, v0, Lx/x7cd;->x7pr:I

    int-to-long v9, v9

    const-wide/16 v11, 0x64

    mul-long v9, v9, v11

    invoke-static {v0}, Lx/xg8h;->xaqf(Lx/x7cd;)I

    move-result v13

    int-to-long v13, v13

    const-wide/16 v15, 0x14

    mul-long v13, v13, v15

    cmp-long v17, v9, v13

    if-lez v17, :cond_a0

    iget v9, v0, Lx/x7cd;->xvy0:I

    int-to-long v9, v9

    mul-long v9, v9, v11

    invoke-static {v0}, Lx/xg8h;->x102(Lx/x7cd;)I

    move-result v11

    int-to-long v11, v11

    mul-long v11, v11, v15

    cmp-long v13, v9, v11

    if-lez v13, :cond_a0

    const/4 v9, 0x0

    goto :goto_a1

    :cond_a0
    const/4 v9, 0x1

    :goto_a1
    const/16 v10, 0x8

    if-ne v8, v10, :cond_bc

    if-eqz v9, :cond_bc

    invoke-static {v0, v1, v4, v2, v3}, Lx/xg8h;->x3u4(Lx/x7cd;Lx/xyhq;Lx/xki7;J)Z

    move-result v8

    if-eqz v8, :cond_bc

    invoke-static {v0, v1, v4, v2, v3}, Lx/xg8h;->xvkd(Lx/x7cd;Lx/xyhq;Lx/xki7;J)Z

    move-result v0

    if-nez v0, :cond_b4

    return v5

    :cond_b4
    sput v5, Lx/xg8h;->x38g:I

    const-wide/16 v0, 0x3e8

    add-long/2addr v0, v2

    sput-wide v0, Lx/xg8h;->x38g:J

    return v7

    :cond_bc
    iget-object v4, v1, Lx/xyhq;->x3u4:[Lx/xki7;

    array-length v4, v4

    const/4 v8, 0x3

    if-le v4, v8, :cond_163

    iget-object v4, v1, Lx/xyhq;->x3u4:[Lx/xki7;

    aget-object v4, v4, v8

    if-eqz v4, :cond_163

    iget-object v8, v4, Lx/xki7;->x3u4:Lx/xfxq;

    if-eqz v8, :cond_163

    iget-object v8, v4, Lx/xki7;->x3u4:Lx/xfxq;

    iget-byte v8, v8, Lx/xfxq;->x3u4:B

    const/16 v9, 0x13

    if-ne v8, v9, :cond_f5

    sget-wide v9, Lx/xg8h;->xmrf:J

    cmp-long v11, v2, v9

    if-ltz v11, :cond_f5

    invoke-static {v0, v1, v4, v2, v3}, Lx/xg8h;->x3u4(Lx/x7cd;Lx/xyhq;Lx/xki7;J)Z

    move-result v9

    if-eqz v9, :cond_f5

    invoke-static {v0, v1, v4, v2, v3}, Lx/xg8h;->xvkd(Lx/x7cd;Lx/xyhq;Lx/xki7;J)Z

    move-result v0

    if-nez v0, :cond_e7

    return v5

    :cond_e7
    iget v0, v4, Lx/xki7;->x3u4:I

    add-int/2addr v0, v6

    int-to-long v4, v0

    const-wide/16 v8, 0x1388

    mul-long v4, v4, v8

    add-long/2addr v2, v4

    sput-wide v2, Lx/xg8h;->xmrf:J

    iput-boolean v7, v1, Lx/xyhq;->xss0:Z

    return v7

    :cond_f5
    const/16 v9, 0xd

    if-ne v8, v9, :cond_148

    sget-wide v9, Lx/xg8h;->xt2k:J

    cmp-long v11, v2, v9

    if-ltz v11, :cond_148

    invoke-static {v0, v1, v4, v2, v3}, Lx/xg8h;->x3u4(Lx/x7cd;Lx/xyhq;Lx/xki7;J)Z

    move-result v9

    if-eqz v9, :cond_148

    invoke-static {v0, v1, v4, v2, v3}, Lx/xg8h;->xvkd(Lx/x7cd;Lx/xyhq;Lx/xki7;J)Z

    move-result v8

    if-nez v8, :cond_10c

    return v5

    :cond_10c
    iget v4, v4, Lx/xki7;->x3u4:I

    sput v4, Lx/xg8h;->xt2k:I

    sget v4, Lx/xg8h;->xt2k:I

    if-ge v4, v7, :cond_116

    sput v7, Lx/xg8h;->xt2k:I

    :cond_116
    sget v4, Lx/xg8h;->xt2k:I

    const/4 v8, 0x7

    if-le v4, v8, :cond_11d

    sput v8, Lx/xg8h;->xt2k:I

    :cond_11d
    sget v4, Lx/xg8h;->xt2k:I

    add-int/lit8 v4, v4, 0x5

    int-to-long v8, v4

    const-wide/16 v10, 0x2710

    mul-long v8, v8, v10

    iget-object v4, v0, Lx/x7cd;->x3u4:[Lx/xe73;

    const/16 v10, 0x86

    invoke-static {v4, v10}, Lx/x6gh;->xvkd([Lx/xe73;I)Z

    move-result v4

    if-eqz v4, :cond_134

    const-wide/16 v10, 0x5

    mul-long v8, v8, v10

    :cond_134
    add-long/2addr v2, v8

    sput-wide v2, Lx/xg8h;->xt2k:J

    iput-byte v7, v1, Lx/xyhq;->xaqf:B

    iget v1, v0, Lx/x7cd;->x7pr:I

    mul-int/lit8 v1, v1, 0x2

    invoke-static {v0}, Lx/xg8h;->xaqf(Lx/x7cd;)I

    move-result v2

    invoke-static {v1, v5, v2}, Lx/xg8h;->xvkd(III)I

    move-result v1

    iput v1, v0, Lx/x7cd;->x7pr:I

    return v7

    :cond_148
    const/16 v6, 0xc

    if-ne v8, v6, :cond_163

    sget-object v6, Lx/xg8h;->x4qd:Lx/x9io;

    if-nez v6, :cond_163

    invoke-static {v0, v1, v4, v2, v3}, Lx/xg8h;->x3u4(Lx/x7cd;Lx/xyhq;Lx/xki7;J)Z

    move-result v6

    if-eqz v6, :cond_163

    invoke-static {v0, v1, v4, v2, v3}, Lx/xg8h;->xvkd(Lx/x7cd;Lx/xyhq;Lx/xki7;J)Z

    move-result v0

    if-nez v0, :cond_15d

    return v5

    :cond_15d
    iget v0, v4, Lx/xki7;->x3u4:I

    invoke-static {v1, v0, v2, v3}, Lx/xg8h;->x3u4(Lx/xyhq;IJ)V

    return v7

    :cond_163
    return v5
.end method

.method private static x3u4(Lx/x7cd;Lx/xyhq;JZ)Z
    .registers 18

    const/4 v0, 0x0

    if-eqz p0, :cond_9b

    if-eqz p1, :cond_9b

    iget v1, p0, Lx/x7cd;->x7pr:I

    if-gtz v1, :cond_b

    goto/16 :goto_9b

    :cond_b
    if-nez p4, :cond_14

    invoke-static {p0}, Lx/xg8h;->xyhq(Lx/x7cd;)Z

    move-result v1

    if-nez v1, :cond_14

    return v0

    :cond_14
    sget-wide v1, Lx/xg8h;->x9xs:J

    sub-long v1, p2, v1

    const-wide/16 v3, 0xbb8

    cmp-long v5, v1, v3

    if-gez v5, :cond_1f

    return v0

    :cond_1f
    iget-object v2, p0, Lx/x7cd;->xvkd:[Lx/xe73;

    invoke-static {v2}, Lx/xg8h;->x652([Lx/xe73;)I

    move-result v1

    if-gez v1, :cond_29

    iget-object v2, p0, Lx/x7cd;->x004:[Lx/xe73;

    invoke-static {v2}, Lx/xg8h;->x652([Lx/xe73;)I

    move-result v1

    if-gez v1, :cond_29

    invoke-static/range {p1 .. p3}, Lx/xg8h;->xyhq(Lx/xyhq;J)V

    return v0

    :cond_29
    aget-object v1, v2, v1

    iget v2, v1, Lx/xe73;->x3u4:I

    invoke-static {v2}, Lx/xbmw;->x3u4(I)I

    move-result v2

    const/4 v3, 0x1

    add-int/2addr v2, v3

    if-ge v2, v3, :cond_38

    return v0

    :cond_38
    invoke-static {v1}, Lx/xbmw;->x3u4(Lx/xe73;)I

    move-result v4

    invoke-static {p0}, Lx/xg8h;->xaqf(Lx/x7cd;)I

    move-result v5

    invoke-static {p0}, Lx/xg8h;->x102(Lx/x7cd;)I

    move-result v6

    iget v7, p0, Lx/x7cd;->x7pr:I

    int-to-long v7, v7

    int-to-long v9, v4

    add-long/2addr v7, v9

    iget v4, p0, Lx/x7cd;->xvy0:I

    int-to-long v11, v4

    add-long/2addr v11, v9

    int-to-long v4, v5

    cmp-long v9, v7, v4

    if-lez v9, :cond_53

    move-wide v7, v4

    :cond_53
    long-to-int v4, v7

    iput v4, p0, Lx/x7cd;->x7pr:I

    int-to-long v4, v6

    cmp-long v6, v11, v4

    if-lez v6, :cond_5c

    move-wide v11, v4

    :cond_5c
    long-to-int v4, v11

    iput v4, p0, Lx/x7cd;->xvy0:I

    iget v4, p0, Lx/x7cd;->x4c3:I

    mul-int/lit8 v2, v2, 0x64

    add-int/2addr v4, v2

    iget v2, p0, Lx/x7cd;->xj8y:I

    invoke-static {v4, v0, v2}, Lx/xg8h;->xvkd(III)I

    move-result v0

    iput v0, p0, Lx/x7cd;->x4c3:I

    iget v0, v1, Lx/xe73;->xvkd:I

    sub-int/2addr v0, v3

    iput v0, v1, Lx/xe73;->xvkd:I

    iget v0, v1, Lx/xe73;->xvkd:I

    if-gtz v0, :cond_78

    invoke-virtual {v1}, Lx/xe73;->x3u4()V

    :cond_78
    sput-wide p2, Lx/xg8h;->x9xs:J

    iget v0, p0, Lx/x7cd;->x7pr:I

    int-to-long v0, v0

    iput-wide v0, p1, Lx/xyhq;->xyhq:J

    iget v0, p0, Lx/x7cd;->xvy0:I

    int-to-long v0, v0

    iput-wide v0, p1, Lx/xyhq;->xvkd:J

    iget v0, p0, Lx/x7cd;->x4c3:I

    iput v0, p1, Lx/xyhq;->xma4:I

    invoke-static {p0}, Lx/xe91;->xvkd(Lx/x7cd;)V

    iget-object p0, p0, Lx/x7cd;->xvkd:[Lx/xe73;

    invoke-static {p0}, Lx/xe91;->x3u4([Lx/xe73;)[Lx/xo5j;

    move-result-object p0

    iput-object p0, p1, Lx/xyhq;->x3u4:[Lx/xo5j;

    invoke-static {p1}, Lx/xg8h;->x4qd(Lx/xyhq;)V

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object p0

    invoke-virtual {p0}, Lx/x15f;->xyhq()V

    return v3

    :cond_9b
    :goto_9b
    return v0
.end method

.method private static x3u4(Lx/x7cd;Lx/xyhq;Lx/xki7;)Z
    .registers 10

    invoke-static {p0}, Lx/xg8h;->x9io(Lx/x7cd;)I

    move-result v0

    int-to-long v0, v0

    const/16 v2, 0x64

    invoke-static {v2}, Lx/xg8h;->x004(I)I

    move-result v2

    invoke-static {p0}, Lx/xg8h;->x5p9(Lx/x7cd;)I

    move-result v3

    const/4 v4, 0x1

    if-ge v2, v3, :cond_14

    const/4 v2, 0x1

    goto :goto_15

    :cond_14
    const/4 v2, 0x0

    :goto_15
    if-eqz v2, :cond_3a

    const-wide v5, 0x3fffffffffffffffL    # 1.9999999999999998

    cmp-long v3, v0, v5

    if-lez v3, :cond_26

    const-wide v0, 0x7fffffffffffffffL

    goto :goto_2a

    :cond_26
    const-wide/16 v5, 0x2

    mul-long v0, v0, v5

    :goto_2a
    const/4 v3, 0x5

    invoke-static {p0, v3}, Lx/xg8h;->x4qd(Lx/x7cd;I)I

    move-result v3

    iget-object v5, p0, Lx/x7cd;->x3u4:[Lx/xe73;

    invoke-static {v5}, Lx/x6gh;->x3u4([Lx/xe73;)I

    move-result v5

    add-int/2addr v3, v5

    invoke-static {v0, v1, v3}, Lx/xg8h;->x3u4(JI)J

    move-result-wide v0

    :cond_3a
    iget-object v3, p2, Lx/xki7;->x3u4:Lx/xfxq;

    iget-byte v3, v3, Lx/xfxq;->x3u4:B

    invoke-static {p0, v0, v1, v3}, Lx/xg8h;->x3u4(Lx/x7cd;JI)J

    move-result-wide v0

    const/16 p0, 0xb

    invoke-static {p0}, Lx/xg8h;->x004(I)I

    move-result p0

    add-int/lit8 p0, p0, 0x5f

    int-to-long v5, p0

    mul-long v0, v0, v5

    const-wide/16 v5, 0x64

    div-long/2addr v0, v5

    invoke-static {p1}, Lx/xm4j;->xvkd(Lx/xyhq;)V

    iget p0, p1, Lx/xyhq;->x652:I

    invoke-static {v0, v1}, Lx/xg8h;->x3u4(J)I

    move-result p1

    int-to-long v0, p1

    iget-object p1, p2, Lx/xki7;->x3u4:Lx/xfxq;

    iget-byte p1, p1, Lx/xfxq;->x3u4:B

    invoke-static {p0, v0, v1, v2, p1}, Lx/xm4j;->xvkd(IJZI)Z

    move-result p0

    and-int/2addr p0, v4

    return p0
.end method

.method private static x3u4(Lx/x7cd;Lx/xyhq;Lx/xki7;IIJ)Z
    .registers 21

    move-object/from16 v2, p2

    move/from16 v3, p3

    move-wide/from16 v4, p5

    sget v6, Lx/xg8h;->xira:I

    const/4 v7, 0x0

    if-gez v6, :cond_d9

    if-eqz v2, :cond_d9

    iget-object v6, v2, Lx/xki7;->x3u4:Lx/xfxq;

    if-nez v6, :cond_13

    goto/16 :goto_d9

    :cond_13
    iget-object v6, v2, Lx/xki7;->x3u4:Lx/xfxq;

    iget v6, v6, Lx/xfxq;->xvkd:I

    const/4 v11, 0x1

    if-ne v6, v11, :cond_28

    invoke-static {p0}, Lx/xg8h;->x102(Lx/x7cd;)I

    move-result v6

    iget v8, v2, Lx/xki7;->x4qd:I

    mul-int v6, v6, v8

    int-to-long v8, v6

    const-wide/16 v12, 0x64

    div-long/2addr v8, v12

    long-to-int v6, v8

    goto :goto_2a

    :cond_28
    iget v6, v2, Lx/xki7;->x4qd:I

    :goto_2a
    if-gez v6, :cond_2d

    const/4 v6, 0x0

    :cond_2d
    iget v8, p0, Lx/x7cd;->xvy0:I

    if-ge v8, v6, :cond_32

    return v7

    :cond_32
    iget-object v8, v2, Lx/xki7;->x3u4:Lx/xfxq;

    iget-byte v8, v8, Lx/xfxq;->x3u4:B

    iget v9, p1, Lx/xyhq;->xvkd:I

    if-le v9, v3, :cond_3c

    const/4 v9, -0x1

    goto :goto_3d

    :cond_3c
    const/4 v9, 0x1

    :goto_3d
    int-to-byte v9, v9

    sput v8, Lx/xg8h;->xira:I

    sput-object v2, Lx/xg8h;->x3u4:Lx/xki7;

    const-wide/16 v12, 0x7d0

    add-long/2addr v12, v4

    sput-wide v12, Lx/xg8h;->xira:J

    const-wide/16 v12, 0x0

    sput-wide v12, Lx/xg8h;->x7ug:J

    sput-wide v12, Lx/xg8h;->x5y7:J

    iget v10, p1, Lx/xyhq;->xvkd:I

    sput v10, Lx/xg8h;->x7ug:I

    iget v10, p1, Lx/xyhq;->xyhq:I

    sput v10, Lx/xg8h;->x5y7:I

    sput-byte v9, Lx/xg8h;->xvkd:B

    iget v10, p1, Lx/xyhq;->xvkd:I

    sub-int/2addr v3, v10

    iget v10, v2, Lx/xki7;->x3u4:I

    add-int/lit16 v10, v10, 0x190

    mul-int v10, v10, v9

    invoke-static {v10}, Ljava/lang/Math;->abs(I)I

    move-result v12

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v13

    if-lt v12, v13, :cond_72

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v12

    const/16 v13, 0x64

    if-ge v12, v13, :cond_73

    :cond_72
    move v3, v10

    :cond_73
    const/16 v10, 0x1a

    if-ne v8, v10, :cond_7a

    const/16 v3, 0x4b

    goto :goto_7e

    :cond_7a
    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    :goto_7e
    sput v3, Lx/xg8h;->x43l:I

    const/16 v3, 0x19

    if-ne v8, v3, :cond_8b

    iget v10, v2, Lx/xki7;->x004:I

    invoke-static {v7, v10}, Ljava/lang/Math;->max(II)I

    move-result v7

    goto :goto_8f

    :cond_8b
    invoke-static/range {p4 .. p4}, Ljava/lang/Math;->abs(I)I

    move-result v7

    :goto_8f
    sput v7, Lx/xg8h;->xhyo:I

    invoke-static {p1}, Lx/xg8h;->xyhq(Lx/xyhq;)V

    const/4 v7, 0x0

    iput-object v7, p1, Lx/xyhq;->x3u4:Lx/x9io;

    iput-object v7, p1, Lx/xyhq;->x3u4:Lx/xyhq;

    iput-object v7, p1, Lx/xyhq;->x3u4:[Lx/xyhq;

    iput-object v2, p1, Lx/xyhq;->x3u4:Lx/xki7;

    iput v8, p1, Lx/xyhq;->x4j7:I

    iput v9, p1, Lx/xyhq;->xv4z:I

    iget v7, p0, Lx/x7cd;->xvy0:I

    sub-int/2addr v7, v6

    iput v7, p0, Lx/x7cd;->xvy0:I

    iget v6, p0, Lx/x7cd;->xvy0:I

    int-to-long v6, v6

    iput-wide v6, p1, Lx/xyhq;->xvkd:J

    iget v0, p0, Lx/x7cd;->x4c3:I

    iput v0, p1, Lx/xyhq;->xma4:I

    iput-wide v4, v2, Lx/xki7;->xvkd:J

    sput-wide v4, Lx/xg8h;->x3u4:J

    const/16 v0, 0x18

    if-ne v8, v0, :cond_b9

    const/4 v0, 0x1

    goto :goto_be

    :cond_b9
    if-ne v8, v3, :cond_bd

    const/4 v0, 0x2

    goto :goto_be

    :cond_bd
    const/4 v0, 0x3

    :goto_be
    int-to-byte v3, v0

    int-to-short v1, v8

    const/16 v6, 0x7d0

    const/4 v7, 0x0

    const/4 v2, 0x0

    const/4 v4, 0x0

    move-object v0, p1

    move v5, v9

    invoke-virtual/range {v0 .. v7}, Lx/xyhq;->x3u4(SZBBBSB)V

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/16 v5, 0x7d0

    const/4 v6, 0x0

    move v1, v8

    const/4 v8, 0x0

    invoke-static/range {v0 .. v10}, Lx/xmps;->x3u4(Lx/xyhq;IIIIIIIIII)V

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    return v11

    :cond_d9
    :goto_d9
    return v7
.end method

.method private static x3u4(Lx/x7cd;Lx/xyhq;Lx/xki7;J)Z
    .registers 12

    const/4 v0, 0x0

    if-eqz p2, :cond_3a

    iget-object v1, p2, Lx/xki7;->x3u4:Lx/xfxq;

    if-eqz v1, :cond_3a

    iget-wide v1, p2, Lx/xki7;->xvkd:J

    sub-long v1, p3, v1

    iget v3, p2, Lx/xki7;->xvkd:I

    int-to-long v3, v3

    cmp-long v5, v1, v3

    if-ltz v5, :cond_3a

    iget v1, p0, Lx/x7cd;->x4c3:I

    if-gtz v1, :cond_17

    goto :goto_3a

    :cond_17
    iget-object v1, p2, Lx/xki7;->x3u4:Lx/xfxq;

    iget v1, v1, Lx/xfxq;->xvkd:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_2c

    invoke-static {p0}, Lx/xg8h;->x102(Lx/x7cd;)I

    move-result v1

    iget p2, p2, Lx/xki7;->x4qd:I

    mul-int v1, v1, p2

    int-to-long v3, v1

    const-wide/16 v5, 0x64

    div-long/2addr v3, v5

    long-to-int p2, v3

    goto :goto_2e

    :cond_2c
    iget p2, p2, Lx/xki7;->x4qd:I

    :goto_2e
    if-gez p2, :cond_31

    const/4 p2, 0x0

    :cond_31
    iget v1, p0, Lx/x7cd;->xvy0:I

    if-ge v1, p2, :cond_39

    invoke-static {p0, p1, p3, p4, v2}, Lx/xg8h;->x3u4(Lx/x7cd;Lx/xyhq;JZ)Z

    return v0

    :cond_39
    return v2

    :cond_3a
    :goto_3a
    return v0
.end method

.method private static x3u4(Lx/x7cd;Lx/xyhq;Lx/xyhq;)Z
    .registers 11

    iget v0, p2, Lx/xyhq;->xvkd:I

    sget v1, Lx/xg8h;->xyhq:I

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v0, v1, :cond_10

    iget v0, p2, Lx/xyhq;->xyhq:I

    sget v1, Lx/xg8h;->x004:I

    if-ne v0, v1, :cond_10

    const/4 v0, 0x0

    goto :goto_11

    :cond_10
    const/4 v0, 0x1

    :goto_11
    iget v1, p2, Lx/xyhq;->xvkd:I

    sput v1, Lx/xg8h;->xyhq:I

    iget v1, p2, Lx/xyhq;->xyhq:I

    sput v1, Lx/xg8h;->x004:I

    if-nez v0, :cond_1c

    return v3

    :cond_1c
    iget v0, p1, Lx/xyhq;->xvkd:I

    iget v1, p1, Lx/xyhq;->xyhq:I

    iget v4, p2, Lx/xyhq;->xvkd:I

    iget v5, p2, Lx/xyhq;->xyhq:I

    invoke-static {v0, v1, v4, v5}, Lx/xg8h;->x3u4(IIII)I

    move-result v0

    iget-byte v1, p0, Lx/x7cd;->xt2k:B

    const/16 v4, 0x3c

    const/16 v5, 0x1f4

    if-nez v1, :cond_3b

    if-lt v0, v4, :cond_3a

    const/16 p0, 0x32

    invoke-static {p1, p2, p0}, Lx/xg8h;->x3u4(Lx/xyhq;Lx/xyhq;I)V

    if-lt v0, v5, :cond_3a

    return v2

    :cond_3a
    return v3

    :cond_3b
    iget-byte v1, p0, Lx/x7cd;->xt2k:B

    const/4 v6, 0x0

    const/16 v7, 0x28

    if-ne v1, v2, :cond_70

    invoke-static {p1}, Lx/xg8h;->xyhq(Lx/xyhq;)Z

    move-result p0

    iget-object v1, p1, Lx/xyhq;->x3u4:Lx/xyhq;

    if-eqz v1, :cond_54

    iget-object v1, p1, Lx/xyhq;->x3u4:Lx/xyhq;

    invoke-static {v1}, Lx/xm4j;->x004(Lx/xyhq;)Z

    move-result v1

    if-eqz v1, :cond_54

    const/4 v1, 0x1

    goto :goto_55

    :cond_54
    const/4 v1, 0x0

    :goto_55
    if-nez p0, :cond_63

    if-eqz v1, :cond_5a

    goto :goto_63

    :cond_5a
    if-lt v0, v4, :cond_62

    invoke-static {p1, p2, v7}, Lx/xg8h;->x3u4(Lx/xyhq;Lx/xyhq;I)V

    if-lt v0, v5, :cond_62

    return v2

    :cond_62
    return v3

    :cond_63
    :goto_63
    if-le v0, v5, :cond_6f

    iput-object v6, p1, Lx/xyhq;->x3u4:Lx/x9io;

    iput-object v6, p1, Lx/xyhq;->x3u4:Lx/xyhq;

    invoke-static {p1, p2, v7}, Lx/xg8h;->x3u4(Lx/xyhq;Lx/xyhq;I)V

    if-lt v0, v5, :cond_6f

    return v2

    :cond_6f
    return v3

    :cond_70
    iget-byte p0, p0, Lx/x7cd;->xt2k:B

    const/4 v1, 0x2

    if-ne p0, v1, :cond_a3

    invoke-static {p1}, Lx/xg8h;->xyhq(Lx/xyhq;)Z

    move-result p0

    iget-object v1, p1, Lx/xyhq;->x3u4:Lx/xyhq;

    if-eqz v1, :cond_87

    iget-object v1, p1, Lx/xyhq;->x3u4:Lx/xyhq;

    invoke-static {v1}, Lx/xm4j;->xyhq(Lx/xyhq;)Z

    move-result v1

    if-eqz v1, :cond_87

    const/4 v1, 0x1

    goto :goto_88

    :cond_87
    const/4 v1, 0x0

    :goto_88
    if-eqz p0, :cond_97

    const/16 p0, 0x5dc

    if-le v0, p0, :cond_96

    sput-object v6, Lx/xg8h;->x004:Lx/x9io;

    invoke-static {p1, p2, v7}, Lx/xg8h;->x3u4(Lx/xyhq;Lx/xyhq;I)V

    if-lt v0, v5, :cond_96

    return v2

    :cond_96
    return v3

    :cond_97
    if-nez v1, :cond_9b

    if-ge v0, v4, :cond_9d

    :cond_9b
    if-le v0, v5, :cond_a3

    :cond_9d
    invoke-static {p1, p2, v7}, Lx/xg8h;->x3u4(Lx/xyhq;Lx/xyhq;I)V

    if-lt v0, v5, :cond_a3

    return v2

    :cond_a3
    return v3
.end method

.method private static x3u4(Lx/x7cd;[Lx/xe73;I)Z
    .registers 11

    iget-wide v0, p0, Lx/x7cd;->xwro:J

    const-wide/32 v2, 0x16e360

    const/4 v4, 0x0

    cmp-long v5, v0, v2

    if-gez v5, :cond_10

    const-string p0, "\u0110\u1ec7 t\u1eed ph\u1ea3i \u0111\u1ea1t 1tr5 s\u1ee9c m\u1ea1nh m\u1edbi c\u00f3 th\u1ec3 m\u1eb7c"

    :goto_c
    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return v4

    :cond_10
    if-eqz p1, :cond_cc

    if-ltz p2, :cond_cc

    array-length v0, p1

    if-lt p2, v0, :cond_19

    goto/16 :goto_cc

    :cond_19
    aget-object v0, p1, p2

    if-eqz v0, :cond_cc

    invoke-virtual {v0}, Lx/xe73;->x3u4()Z

    move-result v1

    if-eqz v1, :cond_25

    goto/16 :goto_cc

    :cond_25
    iget v1, v0, Lx/xe73;->x3u4:I

    int-to-short v1, v1

    invoke-static {v1}, Lx/xs7o;->x3u4(S)Lx/xkok;

    move-result-object v1

    if-nez v1, :cond_2f

    return v4

    :cond_2f
    iget-byte v2, v1, Lx/xkok;->xvkd:B

    const/4 v3, 0x3

    if-ge v2, v3, :cond_3d

    iget-byte v2, v1, Lx/xkok;->xvkd:B

    iget-byte v3, p0, Lx/x7cd;->xmrf:B

    if-eq v2, v3, :cond_3d

    const-string p0, "Trang b\u1ecb kh\u00f4ng ph\u00f9 h\u1ee3p!"

    goto :goto_c

    :cond_3d
    iget-byte v2, v1, Lx/xkok;->x3u4:B

    const/16 v3, 0x19

    if-ne v2, v3, :cond_4e

    iget v2, v0, Lx/xe73;->x3u4:I

    invoke-static {v2}, Lx/xg8h;->x1oh(I)Z

    move-result v2

    if-nez v2, :cond_4e

    const-string p0, "\u0110\u1ec7 t\u1eed ch\u1ec9 c\u00f3 th\u1ec3 trang b\u1ecb S\u00e1ch tuy\u1ec7t k\u1ef9 \u1edf \u00f4 n\u00e0y"

    goto :goto_c

    :cond_4e
    iget v2, v1, Lx/xkok;->x3u4:I

    int-to-long v2, v2

    invoke-virtual {v0}, Lx/xe73;->xvkd()V

    const/4 v5, 0x0

    :goto_55
    iget v6, v0, Lx/xe73;->x4qd:I

    if-lt v5, v6, :cond_5a

    goto :goto_6c

    :cond_5a
    iget-object v6, v0, Lx/xe73;->x3u4:[I

    aget v6, v6, v5

    const/16 v7, 0x15

    if-ne v6, v7, :cond_c9

    iget-object v2, v0, Lx/xe73;->xvkd:[I

    aget v2, v2, v5

    int-to-long v2, v2

    const-wide/32 v5, 0x3b9aca00

    mul-long v2, v2, v5

    :goto_6c
    iget-wide v5, p0, Lx/x7cd;->xwro:J

    cmp-long v7, v5, v2

    if-gez v7, :cond_75

    const-string p0, "S\u1ee9c m\u1ea1nh kh\u00f4ng \u0111\u1ee7 y\u00eau c\u1ea7u!"

    goto :goto_c

    :cond_75
    iget-byte v1, v1, Lx/xkok;->x3u4:B

    invoke-static {p0, v1}, Lx/xg8h;->xz82(Lx/x7cd;I)I

    move-result v1

    if-ltz v1, :cond_c5

    iget-object v2, p0, Lx/x7cd;->x3u4:[Lx/xe73;

    array-length v2, v2

    if-lt v1, v2, :cond_83

    goto :goto_c5

    :cond_83
    iget v2, v0, Lx/xe73;->x3u4:I

    const/16 v3, 0x2b3

    const/4 v5, 0x5

    if-eq v2, v3, :cond_96

    iget v2, v0, Lx/xe73;->x3u4:I

    const/16 v3, 0x2b4

    if-eq v2, v3, :cond_96

    iget v2, v0, Lx/xe73;->x3u4:I

    const/16 v3, 0x2b5

    if-ne v2, v3, :cond_a6

    :cond_96
    invoke-static {p0, v4}, Lx/xg8h;->x004(Lx/x7cd;I)Z

    move-result v2

    if-eqz v2, :cond_a6

    invoke-static {p0, v5}, Lx/xg8h;->x004(Lx/x7cd;I)Z

    move-result v2

    if-eqz v2, :cond_a6

    const-string p0, "Vui l\u00f2ng c\u1edfi \u00e1o \u0111\u1ec3 c\u00f3 th\u1ec3 s\u1eed d\u1ee5ng!"

    goto/16 :goto_c

    :cond_a6
    iget-object v2, p0, Lx/x7cd;->x3u4:[Lx/xe73;

    aget-object v2, v2, v1

    iget-object v3, p0, Lx/x7cd;->x3u4:[Lx/xe73;

    aput-object v0, v3, v1

    if-nez v2, :cond_b4

    invoke-static {}, Lx/xe73;->x3u4()Lx/xe73;

    move-result-object v2

    :cond_b4
    aput-object v2, p1, p2

    iget-byte p0, p0, Lx/x7cd;->xjjj:B

    const/4 p1, 0x1

    if-ne p0, p1, :cond_c4

    if-ne v1, v5, :cond_c4

    sput-boolean v4, Lx/xg8h;->xz82:Z

    const-string p0, "Chat \'bien hinh\' \u0111\u1ec3 \u0111\u1ec7 t\u1eed mabu thay \u0111\u1ed5i ngo\u1ea1i h\u00ecnh"

    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    :cond_c4
    return p1

    :cond_c5
    :goto_c5
    const-string p0, "\u0110\u1ec7 t\u1eed kh\u00f4ng th\u1ec3 m\u1eb7c v\u1eadt ph\u1ea9m n\u00e0y"

    goto/16 :goto_c

    :cond_c9
    add-int/lit8 v5, v5, 0x1

    goto :goto_55

    :cond_cc
    :goto_cc
    return v4
.end method

.method private static x3u4(Lx/x9io;)Z
    .registers 6

    if-eqz p0, :cond_28

    iget-wide v0, p0, Lx/x9io;->xvkd:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_28

    iget-boolean v0, p0, Lx/x9io;->xv4z:Z

    if-nez v0, :cond_28

    invoke-static {p0}, Lx/xm4j;->xvkd(Lx/x9io;)Z

    move-result v0

    if-eqz v0, :cond_28

    invoke-static {p0}, Lx/xg8h;->xvkd(Lx/x9io;)Z

    move-result v0

    if-eqz v0, :cond_28

    iget v0, p0, Lx/x9io;->x1oh:I

    iget p0, p0, Lx/x9io;->xv4z:I

    const/16 v1, 0x1f4

    invoke-static {v0, p0, v1}, Lx/xg8h;->x3u4(III)Z

    move-result p0

    if-eqz p0, :cond_28

    const/4 p0, 0x1

    return p0

    :cond_28
    const/4 p0, 0x0

    return p0
.end method

.method public static x3u4(Lx/xyhq;)Z
    .registers 2

    if-eqz p0, :cond_10

    invoke-static {}, Lx/xyhq;->xyhq()Lx/xyhq;

    move-result-object v0

    if-ne p0, v0, :cond_10

    invoke-static {}, Lx/xg8h;->x3u4()Lx/xyhq;

    move-result-object v0

    if-ne v0, p0, :cond_10

    const/4 p0, 0x1

    return p0

    :cond_10
    const/4 p0, 0x0

    return p0
.end method

.method private static x3u4(Lx/xyhq;I)Z
    .registers 8

    const/4 v0, 0x0

    const/16 v1, 0xc

    const/16 v2, 0x8

    const/4 v3, 0x1

    if-lez p1, :cond_2e

    iget p1, p0, Lx/xyhq;->xvkd:I

    iget v4, p0, Lx/xyhq;->x5e6:I

    if-lez v4, :cond_10

    iget v2, p0, Lx/xyhq;->x5e6:I

    :cond_10
    add-int/2addr p1, v2

    iget v2, p0, Lx/xyhq;->xyhq:I

    sub-int/2addr v2, v3

    const/4 v4, 0x4

    invoke-static {p1, v2, v4}, Lx/x2qg;->x3u4(III)Z

    move-result v2

    if-nez v2, :cond_2d

    iget v2, p0, Lx/xyhq;->xyhq:I

    iget v5, p0, Lx/xyhq;->x4f0:I

    if-lez v5, :cond_25

    iget p0, p0, Lx/xyhq;->x4f0:I

    div-int/lit8 v1, p0, 0x2

    :cond_25
    sub-int/2addr v2, v1

    invoke-static {p1, v2, v4}, Lx/x2qg;->x3u4(III)Z

    move-result p0

    if-nez p0, :cond_2d

    return v0

    :cond_2d
    return v3

    :cond_2e
    iget p1, p0, Lx/xyhq;->xvkd:I

    iget v4, p0, Lx/xyhq;->x5e6:I

    if-lez v4, :cond_37

    iget v4, p0, Lx/xyhq;->x5e6:I

    goto :goto_39

    :cond_37
    const/16 v4, 0x8

    :goto_39
    sub-int/2addr p1, v4

    sub-int/2addr p1, v3

    iget v4, p0, Lx/xyhq;->xyhq:I

    sub-int/2addr v4, v3

    invoke-static {p1, v4, v2}, Lx/x2qg;->x3u4(III)Z

    move-result v4

    if-nez v4, :cond_56

    iget v4, p0, Lx/xyhq;->xyhq:I

    iget v5, p0, Lx/xyhq;->x4f0:I

    if-lez v5, :cond_4e

    iget p0, p0, Lx/xyhq;->x4f0:I

    div-int/lit8 v1, p0, 0x2

    :cond_4e
    sub-int/2addr v4, v1

    invoke-static {p1, v4, v2}, Lx/x2qg;->x3u4(III)Z

    move-result p0

    if-nez p0, :cond_56

    return v0

    :cond_56
    return v3
.end method

.method private static x3u4(Lx/xyhq;II)Z
    .registers 5

    iget v0, p0, Lx/xyhq;->x5e6:I

    if-lez v0, :cond_7

    iget v0, p0, Lx/xyhq;->x5e6:I

    goto :goto_9

    :cond_7
    const/16 v0, 0x8

    :goto_9
    add-int/2addr p1, v0

    add-int/lit8 v0, p2, -0x1

    const/4 v1, 0x4

    invoke-static {p1, v0, v1}, Lx/x2qg;->x3u4(III)Z

    move-result v0

    if-nez v0, :cond_27

    iget v0, p0, Lx/xyhq;->x4f0:I

    if-lez v0, :cond_1c

    iget p0, p0, Lx/xyhq;->x4f0:I

    div-int/lit8 p0, p0, 0x2

    goto :goto_1e

    :cond_1c
    const/16 p0, 0xc

    :goto_1e
    sub-int/2addr p2, p0

    invoke-static {p1, p2, v1}, Lx/x2qg;->x3u4(III)Z

    move-result p0

    if-nez p0, :cond_27

    const/4 p0, 0x0

    return p0

    :cond_27
    const/4 p0, 0x1

    return p0
.end method

.method private static x3u4(Lx/xyhq;III)Z
    .registers 7

    const/4 v0, 0x0

    if-eqz p0, :cond_24

    const/16 v1, 0x18

    if-gt p3, v1, :cond_8

    goto :goto_24

    :cond_8
    iget p3, p0, Lx/xyhq;->xvkd:I

    const/4 v1, 0x1

    if-gt p3, p1, :cond_f

    const/4 p3, -0x1

    goto :goto_10

    :cond_f
    const/4 p3, 0x1

    :goto_10
    mul-int/lit8 p3, p3, 0x12

    add-int/2addr p1, p3

    iget p3, p0, Lx/xyhq;->xvkd:I

    iget v2, p0, Lx/xyhq;->xyhq:I

    invoke-static {p3, v2, p1, p2}, Lx/xg8h;->x3u4(IIII)I

    move-result p3

    const/16 v2, 0xa

    if-gt p3, v2, :cond_20

    return v0

    :cond_20
    invoke-static {p0, p1, p2}, Lx/xg8h;->xvkd(Lx/xyhq;II)V

    return v1

    :cond_24
    :goto_24
    return v0
.end method

.method private static x3u4(Lx/xyhq;IIII)Z
    .registers 8

    const/4 p2, 0x0

    if-eqz p0, :cond_59

    iget v0, p0, Lx/xyhq;->xvkd:I

    iget v1, p0, Lx/xyhq;->xyhq:I

    const/4 v2, 0x2

    invoke-static {v0, v1, v2}, Lx/x2qg;->x3u4(III)Z

    move-result v0

    if-nez v0, :cond_f

    goto :goto_59

    :cond_f
    sget-byte v0, Lx/x2qg;->x3u4:B

    if-lez v0, :cond_16

    sget-byte v0, Lx/x2qg;->x3u4:B

    goto :goto_18

    :cond_16
    const/16 v0, 0x18

    :goto_18
    invoke-static {p4}, Lx/xg8h;->x4qd(I)I

    move-result p4

    div-int/2addr v0, v2

    if-gt p4, v0, :cond_59

    invoke-static {p3}, Lx/xg8h;->x4qd(I)I

    move-result p4

    const/16 v0, 0x12

    if-gt p4, v0, :cond_28

    goto :goto_59

    :cond_28
    const/4 p4, 0x1

    if-lez p3, :cond_2d

    const/4 p3, 0x1

    goto :goto_2e

    :cond_2d
    const/4 p3, -0x1

    :goto_2e
    invoke-static {p0}, Lx/xg8h;->x3u4(Lx/xyhq;)I

    move-result v0

    invoke-static {p0, p3}, Lx/xg8h;->x3u4(Lx/xyhq;I)Z

    move-result v1

    if-nez v1, :cond_59

    invoke-static {p0, p3, v0}, Lx/xg8h;->xyhq(Lx/xyhq;II)Z

    move-result v1

    if-nez v1, :cond_3f

    goto :goto_59

    :cond_3f
    const/4 v1, 0x0

    iput-object v1, p0, Lx/xyhq;->x3u4:Lx/xuxs;

    iget-object v1, p0, Lx/xyhq;->xz82:Lx/xfi1;

    invoke-virtual {v1}, Lx/xfi1;->x3u4()V

    int-to-byte v1, p3

    iput v1, p0, Lx/xyhq;->xv4z:I

    iput v2, p0, Lx/xyhq;->x1oh:I

    mul-int v0, v0, p3

    iput v0, p0, Lx/xyhq;->x004:I

    iput p2, p0, Lx/xyhq;->x4qd:I

    sput-boolean p4, Lx/xg8h;->x3u4:Z

    sput p1, Lx/xg8h;->xa7i:I

    sput p3, Lx/xg8h;->x5p9:I

    return p4

    :cond_59
    :goto_59
    return p2
.end method

.method private static x3u4(Lx/xyhq;J)Z
    .registers 13

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v0

    iget-object v0, v0, Lx/x15f;->x3u4:Lx/x7cd;

    const/4 v1, 0x0

    if-eqz p0, :cond_6e

    if-eqz v0, :cond_6e

    iget-byte v2, v0, Lx/x7cd;->xt2k:B

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eq v2, v4, :cond_16

    iget-byte v2, v0, Lx/x7cd;->xt2k:B

    if-eq v2, v3, :cond_16

    goto :goto_6e

    :cond_16
    iget-object v2, p0, Lx/xyhq;->x3u4:Lx/x9io;

    if-eqz v2, :cond_6e

    iget-wide v5, v2, Lx/x9io;->xvkd:J

    const-wide/16 v7, 0x0

    cmp-long v9, v5, v7

    if-lez v9, :cond_6e

    iget-boolean v5, v2, Lx/x9io;->xv4z:Z

    if-nez v5, :cond_6e

    invoke-static {v2}, Lx/xm4j;->xvkd(Lx/x9io;)Z

    move-result v5

    if-nez v5, :cond_2d

    goto :goto_6e

    :cond_2d
    iget v5, p0, Lx/xyhq;->xvkd:I

    iget v6, p0, Lx/xyhq;->xyhq:I

    iget v7, v2, Lx/x9io;->x1oh:I

    iget v8, v2, Lx/x9io;->xv4z:I

    invoke-static {v5, v6, v7, v8}, Lx/xg8h;->x3u4(IIII)I

    move-result v5

    sget-object v6, Lx/xg8h;->x004:Lx/x9io;

    if-ne v2, v6, :cond_44

    iget-byte v0, v0, Lx/x7cd;->xt2k:B

    if-ne v0, v3, :cond_44

    const/16 v0, 0x5dc

    goto :goto_4d

    :cond_44
    sget-object v0, Lx/xg8h;->xyhq:Lx/x9io;

    if-ne v2, v0, :cond_4b

    const/16 v0, 0x1f4

    goto :goto_4d

    :cond_4b
    const/16 v0, 0x12c

    :goto_4d
    const/16 v2, 0x18

    if-le v5, v2, :cond_6e

    if-le v5, v0, :cond_54

    goto :goto_6e

    :cond_54
    invoke-static {p0, v5, p1, p2}, Lx/xg8h;->x3u4(Lx/xyhq;IJ)Lx/xki7;

    move-result-object p1

    if-eqz p1, :cond_6a

    iget-object p2, p0, Lx/xyhq;->x3u4:[Lx/xki7;

    if-eqz p2, :cond_6a

    iget-object p2, p0, Lx/xyhq;->x3u4:[Lx/xki7;

    array-length p2, p2

    if-le p2, v4, :cond_6a

    iget-object p0, p0, Lx/xyhq;->x3u4:[Lx/xki7;

    aget-object p0, p0, v4

    if-ne p1, p0, :cond_6a

    const/4 v1, 0x1

    :cond_6a
    xor-int/lit8 p0, v1, 0x1

    and-int/2addr p0, v4

    return p0

    :cond_6e
    :goto_6e
    return v1
.end method

.method private static x3u4(Lx/xyhq;Lx/xki7;)Z
    .registers 5

    const/4 v0, 0x0

    if-eqz p0, :cond_25

    if-eqz p1, :cond_25

    iget-object v1, p0, Lx/xyhq;->x3u4:[Lx/xki7;

    if-nez v1, :cond_a

    goto :goto_25

    :cond_a
    iget-object v1, p0, Lx/xyhq;->x3u4:[Lx/xki7;

    array-length v1, v1

    const/4 v2, 0x2

    if-le v1, v2, :cond_16

    iget-object v1, p0, Lx/xyhq;->x3u4:[Lx/xki7;

    aget-object v1, v1, v2

    if-eq v1, p1, :cond_23

    :cond_16
    iget-object v1, p0, Lx/xyhq;->x3u4:[Lx/xki7;

    array-length v1, v1

    const/4 v2, 0x3

    if-le v1, v2, :cond_25

    iget-object p0, p0, Lx/xyhq;->x3u4:[Lx/xki7;

    aget-object p0, p0, v2

    if-eq p0, p1, :cond_23

    goto :goto_25

    :cond_23
    const/4 p0, 0x1

    return p0

    :cond_25
    :goto_25
    return v0
.end method

.method private static x3u4(Lx/xyhq;Lx/xki7;IIB)Z
    .registers 10

    sget v0, Lx/xg8h;->xira:I

    const/16 v1, 0x19

    const/4 v2, 0x1

    const/4 v3, -0x1

    const/4 v4, 0x0

    if-ne v0, v1, :cond_32

    sget p0, Lx/xg8h;->x7ug:I

    if-ne p4, v3, :cond_11

    sget p4, Lx/xg8h;->x43l:I

    neg-int p4, p4

    goto :goto_13

    :cond_11
    sget p4, Lx/xg8h;->x43l:I

    :goto_13
    add-int/2addr p0, p4

    sget p4, Lx/xg8h;->x5y7:I

    sub-int/2addr p2, p0

    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result p0

    iget p2, p1, Lx/xki7;->xyhq:I

    invoke-static {v4, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    if-gt p0, p2, :cond_31

    sub-int/2addr p3, p4

    invoke-static {p3}, Ljava/lang/Math;->abs(I)I

    move-result p0

    iget p1, p1, Lx/xki7;->x004:I

    invoke-static {v4, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    if-gt p0, p1, :cond_31

    return v2

    :cond_31
    return v4

    :cond_32
    iget p0, p0, Lx/xyhq;->xvkd:I

    if-ne p4, v3, :cond_39

    if-le p0, p2, :cond_52

    goto :goto_3b

    :cond_39
    if-ge p0, p2, :cond_52

    :goto_3b
    sget p0, Lx/xg8h;->x7ug:I

    sub-int/2addr p2, p0

    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result p0

    sget p1, Lx/xg8h;->x43l:I

    if-gt p0, p1, :cond_52

    sget p0, Lx/xg8h;->x5y7:I

    sub-int/2addr p3, p0

    invoke-static {p3}, Ljava/lang/Math;->abs(I)I

    move-result p0

    sget p1, Lx/xg8h;->xhyo:I

    if-gt p0, p1, :cond_52

    return v2

    :cond_52
    return v4
.end method

.method private static x3u4(Lx/xyhq;Lx/xyhq;J)Z
    .registers 14

    iget-object v0, p0, Lx/xyhq;->x3u4:Lx/x430;

    const/4 v1, 0x0

    if-nez v0, :cond_13d

    iget-object v0, p0, Lx/xyhq;->x3u4:Lx/x2u2;

    if-nez v0, :cond_13d

    iget v0, p0, Lx/xyhq;->x1oh:I

    const/4 v2, 0x5

    if-eq v0, v2, :cond_13d

    iget v0, p0, Lx/xyhq;->x1oh:I

    const/16 v2, 0xe

    if-ne v0, v2, :cond_16

    goto/16 :goto_13d

    :cond_16
    invoke-static {p0, p2, p3}, Lx/xg8h;->xvkd(Lx/xyhq;J)V

    invoke-static {p0}, Lx/xg8h;->x004(Lx/xyhq;)Z

    move-result v0

    const/4 v2, 0x1

    const/high16 v3, -0x80000000

    const-wide/16 v4, 0x0

    if-eqz v0, :cond_31

    invoke-static {}, Lx/xg8h;->x1oh()V

    invoke-static {p0, p1, p2, p3}, Lx/xg8h;->x3u4(Lx/xyhq;Lx/xyhq;J)V

    sput-wide v4, Lx/xg8h;->x102:J

    sput v3, Lx/xg8h;->x1oh:I

    sput v3, Lx/xg8h;->x9xs:I

    return v2

    :cond_31
    invoke-static {p0, p2, p3}, Lx/xg8h;->x3u4(Lx/xyhq;J)Z

    move-result v0

    if-eqz v0, :cond_49

    invoke-static {p0, p1, p2, p3}, Lx/xg8h;->xvkd(Lx/xyhq;Lx/xyhq;J)Z

    move-result p1

    if-eqz p1, :cond_3e

    return v2

    :cond_3e
    :goto_3e
    iget p1, p0, Lx/xyhq;->xvkd:I

    sput p1, Lx/xg8h;->x4qd:I

    iget p0, p0, Lx/xyhq;->xyhq:I

    sput p0, Lx/xg8h;->xz82:I

    sput-wide p2, Lx/xg8h;->xaqf:J

    return v1

    :cond_49
    invoke-static {}, Lx/xg8h;->x1oh()V

    iget v0, p0, Lx/xyhq;->x1oh:I

    const/4 v6, 0x3

    if-eq v0, v6, :cond_3e

    iget v0, p0, Lx/xyhq;->x1oh:I

    const/16 v6, 0xa

    if-ne v0, v6, :cond_58

    goto :goto_3e

    :cond_58
    sget-boolean v0, Lx/xg8h;->x3u4:Z

    if-nez v0, :cond_6f

    iget-object v0, p0, Lx/xyhq;->x3u4:Lx/xuxs;

    if-nez v0, :cond_6f

    iget-object v0, p0, Lx/xyhq;->xz82:Lx/xfi1;

    invoke-virtual {v0}, Lx/xfi1;->size()I

    move-result v0

    if-gtz v0, :cond_6f

    invoke-static {p0, p2, p3}, Lx/xg8h;->x3u4(Lx/xyhq;J)Z

    move-result v0

    if-nez v0, :cond_6f

    goto :goto_3e

    :cond_6f
    sget v0, Lx/xg8h;->x4qd:I

    if-eq v0, v3, :cond_10e

    sget v0, Lx/xg8h;->xz82:I

    if-eq v0, v3, :cond_10e

    iget v0, p0, Lx/xyhq;->xvkd:I

    sget v6, Lx/xg8h;->x4qd:I

    sub-int/2addr v0, v6

    invoke-static {v0}, Lx/xg8h;->x4qd(I)I

    move-result v0

    const/4 v6, 0x2

    if-gt v0, v6, :cond_10e

    iget v0, p0, Lx/xyhq;->xyhq:I

    sget v7, Lx/xg8h;->xz82:I

    sub-int/2addr v0, v7

    invoke-static {v0}, Lx/xg8h;->x4qd(I)I

    move-result v0

    if-le v0, v6, :cond_90

    goto/16 :goto_10e

    :cond_90
    sget-wide v6, Lx/xg8h;->xaqf:J

    cmp-long v0, v6, v4

    if-nez v0, :cond_99

    sput-wide p2, Lx/xg8h;->xaqf:J

    return v1

    :cond_99
    sget-wide v6, Lx/xg8h;->xaqf:J

    sub-long v6, p2, v6

    const-wide/16 v8, 0x9c4

    cmp-long v0, v6, v8

    if-gez v0, :cond_a4

    return v1

    :cond_a4
    iget v0, p0, Lx/xyhq;->xvkd:I

    iget v1, p0, Lx/xyhq;->xyhq:I

    iget v6, p1, Lx/xyhq;->xvkd:I

    iget v7, p1, Lx/xyhq;->xyhq:I

    invoke-static {v0, v1, v6, v7}, Lx/xg8h;->x3u4(IIII)I

    move-result v0

    const/16 v1, 0x1f4

    if-lt v0, v1, :cond_be

    invoke-static {p0, p1}, Lx/xg8h;->x3u4(Lx/xyhq;Lx/xyhq;)V

    sput-wide v4, Lx/xg8h;->x102:J

    sput v3, Lx/xg8h;->x1oh:I

    sput v3, Lx/xg8h;->x9xs:I

    return v2

    :cond_be
    sget-wide v0, Lx/xg8h;->x102:J

    cmp-long v6, v0, v4

    if-eqz v6, :cond_f6

    sget-wide v0, Lx/xg8h;->x102:J

    sub-long v0, p2, v0

    const-wide/16 v6, 0x1770

    cmp-long v8, v0, v6

    if-gtz v8, :cond_f6

    iget v0, p0, Lx/xyhq;->xvkd:I

    sget v1, Lx/xg8h;->x9xs:I

    sub-int/2addr v0, v1

    invoke-static {v0}, Lx/xg8h;->x4qd(I)I

    move-result v0

    const/16 v1, 0xc

    if-gt v0, v1, :cond_f6

    iget v0, p0, Lx/xyhq;->xyhq:I

    sget v6, Lx/xg8h;->x1oh:I

    sub-int/2addr v0, v6

    invoke-static {v0}, Lx/xg8h;->x4qd(I)I

    move-result v0

    if-gt v0, v1, :cond_f6

    invoke-static {p0, p2, p3}, Lx/xg8h;->xvkd(Lx/xyhq;J)Z

    move-result v0

    if-nez v0, :cond_ef

    invoke-static {p0, p1, p2, p3}, Lx/xg8h;->x3u4(Lx/xyhq;Lx/xyhq;J)V

    :cond_ef
    sput-wide v4, Lx/xg8h;->x102:J

    sput v3, Lx/xg8h;->x1oh:I

    sput v3, Lx/xg8h;->x9xs:I

    return v2

    :cond_f6
    invoke-static {p0}, Lx/xg8h;->xyhq(Lx/xyhq;)V

    sput-wide p2, Lx/xg8h;->x102:J

    iget p1, p0, Lx/xyhq;->xvkd:I

    sput p1, Lx/xg8h;->x9xs:I

    iget p1, p0, Lx/xyhq;->xyhq:I

    sput p1, Lx/xg8h;->x1oh:I

    iget p1, p0, Lx/xyhq;->xvkd:I

    sput p1, Lx/xg8h;->x4qd:I

    iget p0, p0, Lx/xyhq;->xyhq:I

    sput p0, Lx/xg8h;->xz82:I

    sput-wide p2, Lx/xg8h;->xaqf:J

    return v2

    :cond_10e
    :goto_10e
    iget p1, p0, Lx/xyhq;->xvkd:I

    sput p1, Lx/xg8h;->x4qd:I

    iget p1, p0, Lx/xyhq;->xyhq:I

    sput p1, Lx/xg8h;->xz82:I

    sput-wide p2, Lx/xg8h;->xaqf:J

    sget-wide p1, Lx/xg8h;->x102:J

    cmp-long p3, p1, v4

    if-eqz p3, :cond_13c

    iget p1, p0, Lx/xyhq;->xvkd:I

    sget p2, Lx/xg8h;->x9xs:I

    sub-int/2addr p1, p2

    invoke-static {p1}, Lx/xg8h;->x4qd(I)I

    move-result p1

    const/16 p2, 0x18

    if-gt p1, p2, :cond_136

    iget p0, p0, Lx/xyhq;->xyhq:I

    sget p1, Lx/xg8h;->x1oh:I

    sub-int/2addr p0, p1

    invoke-static {p0}, Lx/xg8h;->x4qd(I)I

    move-result p0

    if-le p0, p2, :cond_13c

    :cond_136
    sput-wide v4, Lx/xg8h;->x102:J

    sput v3, Lx/xg8h;->x1oh:I

    sput v3, Lx/xg8h;->x9xs:I

    :cond_13c
    return v1

    :cond_13d
    :goto_13d
    invoke-static {}, Lx/xg8h;->x1oh()V

    goto/16 :goto_3e
.end method

.method public static x3u4([B)Z
    .registers 4

    const/4 v0, 0x1

    :try_start_1
    new-instance v1, Ljava/io/DataInputStream;

    new-instance v2, Ljava/io/ByteArrayInputStream;

    invoke-direct {v2, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {v1, v2}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v1

    iget-object v1, v1, Lx/x15f;->x3u4:Lx/x7cd;

    if-nez v1, :cond_1c

    return v0

    :cond_1c
    invoke-static {v1, p0}, Lx/xg8h;->x3u4(Lx/x7cd;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2b

    invoke-static {}, Lx/xyhq;->x3u4()Lx/xyhq;

    move-result-object v1

    invoke-virtual {v1, p0}, Lx/xyhq;->x3u4(Ljava/lang/String;)V
    :try_end_29
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_29} :catch_2a

    goto :goto_2b

    :catch_2a
    move-exception p0

    :cond_2b
    :goto_2b
    return v0
.end method

.method private static x3u4(I)[Ljava/lang/String;
    .registers 28

    move/from16 v0, p0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_8

    const-string v1, "Nam\u1ebfc"

    goto :goto_10

    :cond_8
    const/4 v1, 0x2

    if-ne v0, v1, :cond_e

    const-string v1, "Xayda"

    goto :goto_10

    :cond_e
    const-string v1, "Tr\u00e1i \u0110\u1ea5t"

    :goto_10
    if-nez v0, :cond_15

    const-string v0, "nh\u00e2n"

    goto :goto_16

    :cond_15
    move-object v0, v1

    :goto_16
    new-instance v2, Ljava/lang/StringBuffer;

    const-string v3, "Si\u00eau "

    invoke-direct {v2, v3}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    const-string v4, " c\u1ea5p 1"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v14

    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2, v3}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    const-string v5, " c\u1ea5p 2"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v15

    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2, v3}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    const-string v6, " c\u1ea5p 3"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v16

    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2, v3}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v2, " c\u1ea5p 4"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v17

    new-instance v0, Ljava/lang/StringBuffer;

    const-string v2, "Th\u1ea7n "

    invoke-direct {v0, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v18

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v19

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v20

    const-string v25, "Th\u1ea7n h\u1ee7y di\u1ec7t c\u1ea5p 2"

    const-string v26, "Ng\u1ecdc R\u1ed3ng Online Si\u00eau C\u1ea5p"

    const-string v5, "T\u00e2n th\u1ee7"

    const-string v6, "T\u1eadp s\u1ef1 s\u01a1 c\u1ea5p"

    const-string v7, "T\u1eadp s\u1ef1 trung c\u1ea5p"

    const-string v8, "T\u1eadp s\u1ef1 cao c\u1ea5p"

    const-string v9, "T\u00e2n binh"

    const-string v10, "Chi\u1ebfn binh"

    const-string v11, "Chi\u1ebfn binh cao c\u1ea5p"

    const-string v12, "V\u1ec7 binh"

    const-string v13, "V\u1ec7 binh ho\u00e0ng gia"

    const-string v21, "Gi\u1edbi V\u01b0\u01a1ng Th\u1ea7n c\u1ea5p 1"

    const-string v22, "Gi\u1edbi V\u01b0\u01a1ng Th\u1ea7n c\u1ea5p 2"

    const-string v23, "Gi\u1edbi V\u01b0\u01a1ng Th\u1ea7n c\u1ea5p 3"

    const-string v24, "Th\u1ea7n h\u1ee7y di\u1ec7t c\u1ea5p 1"

    filled-new-array/range {v5 .. v26}, [Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static x3u4(Lx/xyhq;)[Lx/x0h7;
    .registers 14

    sget-object v0, Lx/x1at;->xz82:Lx/xfi1;

    invoke-virtual {v0}, Lx/xfi1;->size()I

    move-result v0

    sget-object v1, Lx/x1at;->x004:Lx/xfi1;

    invoke-virtual {v1}, Lx/xfi1;->size()I

    move-result v1

    add-int/2addr v0, v1

    new-array v0, v0, [Lx/x0h7;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_12
    sget-object v4, Lx/x1at;->xz82:Lx/xfi1;

    invoke-virtual {v4}, Lx/xfi1;->size()I

    move-result v4

    const/16 v5, 0x1f4

    const-wide/16 v6, 0x0

    if-lt v2, v4, :cond_83

    invoke-static {}, Lx/xyhq;->x3u4()Lx/xyhq;

    move-result-object v4

    const/4 v2, 0x0

    :goto_23
    sget-object v8, Lx/x1at;->x004:Lx/xfi1;

    invoke-virtual {v8}, Lx/xfi1;->size()I

    move-result v8

    if-lt v2, v8, :cond_31

    new-array p0, v3, [Lx/x0h7;

    invoke-static {v0, v1, p0, v1, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object p0

    :cond_31
    sget-object v8, Lx/x1at;->x004:Lx/xfi1;

    invoke-virtual {v8, v2}, Lx/xfi1;->elementAt(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lx/xyhq;

    if-eqz v8, :cond_80

    if-eq v8, p0, :cond_80

    if-eq v8, v4, :cond_80

    iget-wide v9, v8, Lx/xyhq;->xyhq:J

    cmp-long v11, v9, v6

    if-lez v11, :cond_80

    invoke-static {v8}, Lx/x296;->x3u4(Lx/xyhq;)Z

    move-result v9

    if-nez v9, :cond_80

    iget v9, p0, Lx/xyhq;->xvkd:I

    iget v10, p0, Lx/xyhq;->xyhq:I

    iget v11, v8, Lx/xyhq;->xvkd:I

    iget v12, v8, Lx/xyhq;->xyhq:I

    invoke-static {v9, v10, v11, v12}, Lx/xg8h;->x3u4(IIII)I

    move-result v9

    if-le v9, v5, :cond_5a

    goto :goto_80

    :cond_5a
    invoke-static {v8}, Lx/xm4j;->xyhq(Lx/xyhq;)Z

    move-result v9

    iget v10, v8, Lx/xyhq;->x652:I

    invoke-static {v10}, Lx/xle6;->x3u4(I)Z

    move-result v10

    if-eqz v10, :cond_6c

    iget v9, v8, Lx/xyhq;->x652:I

    invoke-static {v9}, Lx/xle6;->xvkd(I)Z

    move-result v9

    :cond_6c
    if-nez v9, :cond_6f

    goto :goto_80

    :cond_6f
    new-instance v9, Lx/x0h7;

    invoke-direct {v9}, Lx/x0h7;-><init>()V

    const/4 v10, 0x1

    iput-byte v10, v9, Lx/x0h7;->x3u4:B

    iget v8, v8, Lx/xyhq;->x652:I

    iput v8, v9, Lx/x0h7;->xaqf:I

    add-int/lit8 v8, v3, 0x1

    aput-object v9, v0, v3

    move v3, v8

    :cond_80
    :goto_80
    add-int/lit8 v2, v2, 0x1

    goto :goto_23

    :cond_83
    sget-object v4, Lx/x1at;->xz82:Lx/xfi1;

    invoke-virtual {v4, v2}, Lx/xfi1;->elementAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lx/x9io;

    if-eqz v4, :cond_bc

    iget-wide v8, v4, Lx/x9io;->xvkd:J

    cmp-long v10, v8, v6

    if-lez v10, :cond_bc

    iget-boolean v6, v4, Lx/x9io;->xv4z:Z

    if-nez v6, :cond_bc

    invoke-static {v4}, Lx/xm4j;->xvkd(Lx/x9io;)Z

    move-result v6

    if-eqz v6, :cond_bc

    iget v6, p0, Lx/xyhq;->xvkd:I

    iget v7, p0, Lx/xyhq;->xyhq:I

    iget v8, v4, Lx/x9io;->x1oh:I

    iget v9, v4, Lx/x9io;->xv4z:I

    invoke-static {v6, v7, v8, v9}, Lx/xg8h;->x3u4(IIII)I

    move-result v6

    if-le v6, v5, :cond_ac

    goto :goto_bc

    :cond_ac
    new-instance v5, Lx/x0h7;

    invoke-direct {v5}, Lx/x0h7;-><init>()V

    iput-byte v1, v5, Lx/x0h7;->x3u4:B

    iget v4, v4, Lx/x9io;->xira:I

    iput v4, v5, Lx/x0h7;->xaqf:I

    add-int/lit8 v4, v3, 0x1

    aput-object v5, v0, v3

    move v3, v4

    :cond_bc
    :goto_bc
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_12
.end method

.method private static x3u4(Lx/x7cd;)[Lx/xe73;
    .registers 7

    iget-byte v0, p0, Lx/x7cd;->xjjj:B

    invoke-static {v0}, Lx/xg8h;->xvkd(B)Z

    move-result v0

    const/16 v1, 0x8

    const/4 v2, 0x7

    if-eqz v0, :cond_e

    const/16 v0, 0x8

    goto :goto_f

    :cond_e
    const/4 v0, 0x7

    :goto_f
    new-array v3, v0, [Lx/xe73;

    const/4 v4, 0x0

    :goto_12
    if-lt v4, v2, :cond_1f

    if-ne v0, v1, :cond_1e

    iget-object p0, p0, Lx/x7cd;->x3u4:[Lx/xe73;

    const/16 v0, 0xa

    aget-object p0, p0, v0

    aput-object p0, v3, v2

    :cond_1e
    return-object v3

    :cond_1f
    iget-object v5, p0, Lx/x7cd;->x3u4:[Lx/xe73;

    aget-object v5, v5, v4

    aput-object v5, v3, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_12
.end method

.method private static x3u4(Lx/x7cd;I)[Lx/xe73;
    .registers 3

    if-nez p1, :cond_5

    iget-object p0, p0, Lx/x7cd;->x004:[Lx/xe73;

    goto :goto_c

    :cond_5
    const/4 v0, 0x1

    if-ne p1, v0, :cond_b

    iget-object p0, p0, Lx/x7cd;->xvkd:[Lx/xe73;

    goto :goto_c

    :cond_b
    const/4 p0, 0x0

    :goto_c
    return-object p0
.end method

.method private static x3u4(Lx/x7cd;)[Lx/xo5j;
    .registers 1

    invoke-static {p0}, Lx/xe91;->x3u4(Lx/x7cd;)[Lx/xo5j;

    move-result-object p0

    return-object p0
.end method

.method private static x4qd(I)I
    .registers 1

    if-gez p0, :cond_3

    neg-int p0, p0

    :cond_3
    return p0
.end method

.method static x4qd(Lx/x7cd;)I
    .registers 1

    invoke-static {p0}, Lx/xg8h;->x5p9(Lx/x7cd;)I

    move-result p0

    return p0
.end method

.method private static x4qd(Lx/x7cd;I)I
    .registers 8

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_3
    iget-object v3, p0, Lx/x7cd;->x3u4:[Lx/xe73;

    array-length v3, v3

    if-lt v1, v3, :cond_9

    return v2

    :cond_9
    iget-object v3, p0, Lx/x7cd;->x3u4:[Lx/xe73;

    aget-object v3, v3, v1

    if-eqz v3, :cond_2d

    invoke-virtual {v3}, Lx/xe73;->x3u4()Z

    move-result v4

    if-eqz v4, :cond_16

    goto :goto_2d

    :cond_16
    invoke-virtual {v3}, Lx/xe73;->xvkd()V

    const/4 v4, 0x0

    :goto_1a
    iget v5, v3, Lx/xe73;->x4qd:I

    if-lt v4, v5, :cond_1f

    goto :goto_2d

    :cond_1f
    iget-object v5, v3, Lx/xe73;->x3u4:[I

    aget v5, v5, v4

    if-ne v5, p1, :cond_2a

    iget-object v5, v3, Lx/xe73;->xvkd:[I

    aget v5, v5, v4

    add-int/2addr v2, v5

    :cond_2a
    add-int/lit8 v4, v4, 0x1

    goto :goto_1a

    :cond_2d
    :goto_2d
    add-int/lit8 v1, v1, 0x1

    goto :goto_3
.end method

.method private static x4qd()V
    .registers 2

    const-wide/16 v0, 0x0

    sput-wide v0, Lx/xg8h;->x43l:J

    const/4 v0, 0x0

    sput-object v0, Lx/xg8h;->x3u4:[Lx/x0h7;

    const/4 v0, 0x0

    sput v0, Lx/xg8h;->x99k:I

    sput-byte v0, Lx/xg8h;->xyhq:B

    sput v0, Lx/xg8h;->x5e6:I

    sput v0, Lx/xg8h;->x4f0:I

    return-void
.end method

.method public static x4qd(Lx/x7cd;)V
    .registers 2

    if-eqz p0, :cond_9

    iget-boolean v0, p0, Lx/x7cd;->x5p9:Z

    if-eqz v0, :cond_9

    invoke-static {p0}, Lx/xg8h;->xvkd(Lx/x7cd;)Lx/xyhq;

    :cond_9
    return-void
.end method

.method private static x4qd(Lx/x7cd;Lx/xyhq;)V
    .registers 5

    if-eqz p0, :cond_2b

    if-nez p1, :cond_5

    goto :goto_2b

    :cond_5
    iget-byte v0, p0, Lx/x7cd;->xmrf:B

    if-ltz v0, :cond_e

    sget-object v1, Lx/xg8h;->x3u4:[[Ljava/lang/String;

    array-length v1, v1

    if-lt v0, v1, :cond_f

    :cond_e
    const/4 v0, 0x0

    :cond_f
    iget-wide v1, p0, Lx/x7cd;->xwro:J

    iput-wide v1, p1, Lx/xyhq;->x3u4:J

    sget-object v1, Lx/xg8h;->x3u4:[[Ljava/lang/String;

    aget-object v0, v1, v0

    iput-object v0, p1, Lx/xyhq;->x3u4:[Ljava/lang/String;

    sget-object v0, Lx/x1at;->x3u4:[J

    if-eqz v0, :cond_25

    sget-object v0, Lx/x1at;->x3u4:[J

    array-length v0, v0

    if-lez v0, :cond_25

    invoke-virtual {p1}, Lx/xyhq;->x3u4()V

    :cond_25
    invoke-static {p0}, Lx/xg8h;->x3u4(Lx/x7cd;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, p1, Lx/xyhq;->x4qd:Ljava/lang/String;

    :cond_2b
    :goto_2b
    return-void
.end method

.method private static x4qd(Lx/xyhq;)V
    .registers 3

    if-nez p0, :cond_3

    return-void

    :cond_3
    const/16 v0, 0xb

    const/4 v1, 0x5

    invoke-static {v0, p0, v1}, Lx/xiji;->x3u4(ILx/xyhq;I)V

    const/16 v0, 0x68

    const/4 v1, 0x4

    invoke-static {v0, p0, v1}, Lx/xiji;->x3u4(ILx/xyhq;I)V

    return-void
.end method

.method public static x4qd()Z
    .registers 1

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v0

    iget-object v0, v0, Lx/x15f;->x3u4:Lx/x7cd;

    invoke-static {v0}, Lx/xg8h;->x3u4(Lx/x7cd;)Lx/xe73;

    move-result-object v0

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    return v0

    :cond_e
    const/4 v0, 0x0

    return v0
.end method

.method public static x4qd(I)Z
    .registers 9

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v0

    iget-object v0, v0, Lx/x15f;->x3u4:Lx/x7cd;

    const-string v1, "Kh\u00f4ng th\u1ec3 th\u1ef1c hi\u1ec7n"

    const/4 v2, 0x0

    if-eqz v0, :cond_89

    iget-boolean v3, v0, Lx/x7cd;->x5p9:Z

    if-nez v3, :cond_11

    goto/16 :goto_89

    :cond_11
    const/16 v3, 0x192

    const/4 v4, 0x1

    if-ne p0, v3, :cond_18

    const/4 p0, 0x0

    goto :goto_2b

    :cond_18
    const/16 v3, 0x193

    if-ne p0, v3, :cond_1e

    const/4 p0, 0x1

    goto :goto_2b

    :cond_1e
    const/16 v3, 0x194

    if-ne p0, v3, :cond_24

    const/4 p0, 0x2

    goto :goto_2b

    :cond_24
    const/16 v3, 0x2f7

    if-ne p0, v3, :cond_2a

    const/4 p0, 0x3

    goto :goto_2b

    :cond_2a
    const/4 p0, -0x1

    :goto_2b
    if-ltz p0, :cond_85

    iget-object v3, v0, Lx/x7cd;->xt2k:[I

    array-length v3, v3

    if-ge p0, v3, :cond_85

    iget-object v3, v0, Lx/x7cd;->xt2k:[I

    aget v3, v3, p0

    if-gez v3, :cond_39

    goto :goto_85

    :cond_39
    iget-object v3, v0, Lx/x7cd;->xt2k:[I

    aget v3, v3, p0

    int-to-short v3, v3

    invoke-static {v3}, Lx/xoy5;->x3u4(S)Lx/xki7;

    move-result-object v3

    if-eqz v3, :cond_81

    iget-object v5, v3, Lx/xki7;->x3u4:Lx/xfxq;

    if-eqz v5, :cond_81

    iget v5, v3, Lx/xki7;->x3u4:I

    const/4 v6, 0x7

    if-lt v5, v6, :cond_4e

    goto :goto_81

    :cond_4e
    iget-object v5, v3, Lx/xki7;->x3u4:Lx/xfxq;

    iget-object v5, v5, Lx/xfxq;->x3u4:[Lx/xki7;

    if-eqz v5, :cond_7d

    iget v6, v3, Lx/xki7;->x3u4:I

    array-length v7, v5

    if-ge v6, v7, :cond_7d

    iget v6, v3, Lx/xki7;->x3u4:I

    aget-object v6, v5, v6

    if-nez v6, :cond_60

    goto :goto_7d

    :cond_60
    iget v1, v3, Lx/xki7;->x3u4:I

    aget-object v1, v5, v1

    iget-object v2, v0, Lx/x7cd;->xt2k:[I

    iget-short v3, v1, Lx/xki7;->x3u4:S

    aput v3, v2, p0

    iget-object v2, v0, Lx/x7cd;->x38g:[I

    iget v1, v1, Lx/xki7;->x3u4:I

    aput v1, v2, p0

    invoke-static {}, Lx/xyhq;->xyhq()Lx/xyhq;

    move-result-object p0

    invoke-static {v0, p0}, Lx/xg8h;->xvkd(Lx/x7cd;Lx/xyhq;)V

    const-string p0, "C\u00e1m \u01a1n s\u01b0 ph\u1ee5"

    invoke-static {p0}, Lx/xg8h;->x3u4(Ljava/lang/String;)V

    return v4

    :cond_7d
    :goto_7d
    invoke-static {v1}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return v2

    :cond_81
    :goto_81
    invoke-static {v1}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return v2

    :cond_85
    :goto_85
    invoke-static {v1}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return v2

    :cond_89
    :goto_89
    invoke-static {v1}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return v2
.end method

.method private static x4qd(Lx/x7cd;)Z
    .registers 3

    if-eqz p0, :cond_1d

    iget-byte v0, p0, Lx/x7cd;->xjjj:B

    invoke-static {v0}, Lx/xg8h;->xvkd(B)Z

    move-result v0

    if-eqz v0, :cond_1d

    iget-byte v0, p0, Lx/x7cd;->x38g:B

    const/4 v1, 0x6

    if-eq v0, v1, :cond_1b

    iget-byte v0, p0, Lx/x7cd;->x38g:B

    const/16 v1, 0x8

    if-eq v0, v1, :cond_1b

    iget-byte p0, p0, Lx/x7cd;->x38g:B

    const/16 v0, 0x9

    if-ne p0, v0, :cond_1d

    :cond_1b
    const/4 p0, 0x1

    return p0

    :cond_1d
    const/4 p0, 0x0

    return p0
.end method

.method private static x5p9(Lx/x7cd;)I
    .registers 6

    sget v0, Lx/xg8h;->xt2k:I

    if-lez v0, :cond_11

    sget-wide v0, Lx/xg8h;->xt2k:J

    invoke-static {}, Lx/x92o;->x3u4()J

    move-result-wide v2

    cmp-long v4, v0, v2

    if-lez v4, :cond_11

    const/16 p0, 0x6e

    return p0

    :cond_11
    const/4 v0, 0x4

    invoke-static {p0, v0}, Lx/xg8h;->x004(Lx/x7cd;I)I

    move-result v0

    iget-object p0, p0, Lx/x7cd;->x3u4:[Lx/xe73;

    invoke-static {p0}, Lx/x6gh;->xvkd([Lx/xe73;)I

    move-result p0

    add-int/2addr v0, p0

    const/16 p0, 0x64

    if-le v0, p0, :cond_23

    const/16 v0, 0x64

    :cond_23
    return v0
.end method

.method private static x652([Lx/xe73;)I
    .registers 4

    const/4 v0, 0x0

    :goto_1
    array-length v1, p0

    if-lt v0, v1, :cond_6

    const/4 v0, -0x1

    return v0

    :cond_6
    aget-object v1, p0, v0

    if-eqz v1, :cond_18

    invoke-virtual {v1}, Lx/xe73;->x3u4()Z

    move-result v2

    if-nez v2, :cond_18

    iget v1, v1, Lx/xe73;->x3u4:I

    invoke-static {v1}, Lx/xbmw;->x3u4(I)I

    move-result v1

    if-ltz v1, :cond_18

    return v0

    :cond_18
    add-int/lit8 v0, v0, 0x1

    goto :goto_1
.end method

.method private static x652()V
    .registers 3

    invoke-static {}, Lx/xg8h;->xz82()V

    invoke-static {}, Lx/xg8h;->xv4z()V

    const/4 v0, 0x0

    sput-object v0, Lx/xg8h;->x004:Lx/x9io;

    invoke-static {}, Lx/xyhq;->xyhq()Lx/xyhq;

    move-result-object v0

    sget-object v1, Lx/x1at;->x004:Lx/xfi1;

    invoke-virtual {v1}, Lx/xfi1;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_15
    if-gez v1, :cond_18

    return-void

    :cond_18
    sget-object v2, Lx/x1at;->x004:Lx/xfi1;

    invoke-virtual {v2, v1}, Lx/xfi1;->elementAt(I)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v0, :cond_25

    sget-object v2, Lx/x1at;->x004:Lx/xfi1;

    invoke-virtual {v2, v0}, Lx/xfi1;->x3u4(Ljava/lang/Object;)Z

    :cond_25
    add-int/lit8 v1, v1, -0x1

    goto :goto_15
.end method

.method private static x652(Lx/x7cd;)V
    .registers 7

    sget-boolean v0, Lx/xg8h;->xyhq:Z

    if-eqz v0, :cond_2e

    iget v0, p0, Lx/x7cd;->x7pr:I

    if-gtz v0, :cond_9

    goto :goto_2e

    :cond_9
    invoke-static {}, Lx/xyhq;->xyhq()Lx/xyhq;

    move-result-object v0

    if-eqz v0, :cond_2e

    iget-wide v1, v0, Lx/xyhq;->xyhq:J

    iget v3, p0, Lx/x7cd;->x7pr:I

    int-to-long v3, v3

    cmp-long v5, v1, v3

    if-ltz v5, :cond_19

    goto :goto_2e

    :cond_19
    iget-wide v1, v0, Lx/xyhq;->xyhq:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-gez v5, :cond_22

    goto :goto_24

    :cond_22
    iget-wide v3, v0, Lx/xyhq;->xyhq:J

    :goto_24
    long-to-int v1, v3

    iput v1, p0, Lx/x7cd;->x7pr:I

    iget v1, p0, Lx/x7cd;->x7pr:I

    if-gtz v1, :cond_2e

    invoke-static {p0, v0}, Lx/xg8h;->x3u4(Lx/x7cd;Lx/xyhq;)V

    :cond_2e
    :goto_2e
    return-void
.end method

.method private static x9io(Lx/x7cd;)I
    .registers 9

    const/4 v0, 0x2

    invoke-static {p0, v0}, Lx/xg8h;->x004(Lx/x7cd;I)I

    move-result v0

    invoke-static {p0}, Lx/x6gh;->xa7i(Lx/x7cd;)Z

    move-result v1

    const-wide/16 v2, 0x64

    if-eqz v1, :cond_17

    int-to-long v0, v0

    const-wide/16 v4, 0x6e

    mul-long v0, v0, v4

    div-long/2addr v0, v2

    invoke-static {v0, v1}, Lx/xg8h;->x3u4(J)I

    move-result v0

    :cond_17
    sget v1, Lx/xg8h;->xt2k:I

    if-lez v1, :cond_32

    sget-wide v4, Lx/xg8h;->xt2k:J

    invoke-static {}, Lx/x92o;->x3u4()J

    move-result-wide v6

    cmp-long v1, v4, v6

    if-lez v1, :cond_32

    int-to-long v0, v0

    sget v4, Lx/xg8h;->xt2k:I

    add-int/lit8 v4, v4, 0x67

    int-to-long v4, v4

    mul-long v0, v0, v4

    div-long/2addr v0, v2

    invoke-static {v0, v1}, Lx/xg8h;->x3u4(J)I

    move-result v0

    :cond_32
    invoke-static {p0}, Lx/xg8h;->x004(Lx/x7cd;)Z

    move-result p0

    if-eqz p0, :cond_3a

    div-int/lit8 v0, v0, 0x2

    :cond_3a
    const/4 p0, 0x1

    if-ge v0, p0, :cond_3e

    const/4 v0, 0x1

    :cond_3e
    return v0
.end method

.method static x9xs(Lx/x7cd;)I
    .registers 5

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lx/xg8h;->x004(Lx/x7cd;I)I

    move-result v0

    invoke-static {p0}, Lx/xg8h;->x4qd(Lx/x7cd;)Z

    move-result p0

    if-eqz p0, :cond_17

    int-to-long v0, v0

    const-wide/16 v2, 0x78

    mul-long v0, v0, v2

    const-wide/16 v2, 0x64

    div-long/2addr v0, v2

    invoke-static {v0, v1}, Lx/xg8h;->x3u4(J)I

    move-result v0

    :cond_17
    return v0
.end method

.method private static x9xs()V
    .registers 4

    sget-object v0, Lx/xg8h;->x4qd:Lx/x9io;

    if-nez v0, :cond_5

    return-void

    :cond_5
    sget-object v0, Lx/x1at;->xz82:Lx/xfi1;

    invoke-virtual {v0}, Lx/xfi1;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_d
    if-gez v0, :cond_10

    goto :goto_1f

    :cond_10
    sget-object v1, Lx/x1at;->xz82:Lx/xfi1;

    invoke-virtual {v1, v0}, Lx/xfi1;->elementAt(I)Ljava/lang/Object;

    move-result-object v1

    sget-object v2, Lx/xg8h;->x4qd:Lx/x9io;

    if-ne v1, v2, :cond_3a

    sget-object v1, Lx/x1at;->xz82:Lx/xfi1;

    invoke-virtual {v1, v0}, Lx/xfi1;->x3u4(I)V

    :goto_1f
    invoke-static {}, Lx/xyhq;->xyhq()Lx/xyhq;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2e

    iget-object v2, v0, Lx/xyhq;->xvkd:Lx/x9io;

    sget-object v3, Lx/xg8h;->x4qd:Lx/x9io;

    if-ne v2, v3, :cond_2e

    iput-object v1, v0, Lx/xyhq;->xvkd:Lx/x9io;

    :cond_2e
    sput-object v1, Lx/xg8h;->x4qd:Lx/x9io;

    const-wide/16 v0, 0x0

    sput-wide v0, Lx/xg8h;->x99k:J

    sput-wide v0, Lx/xg8h;->xhyo:J

    const/4 v0, 0x0

    sput v0, Lx/xg8h;->x1uf:I

    return-void

    :cond_3a
    add-int/lit8 v0, v0, -0x1

    goto :goto_d
.end method

.method private static x9xs(Lx/x7cd;)V
    .registers 7

    if-eqz p0, :cond_3e

    iget-boolean v0, p0, Lx/x7cd;->x5p9:Z

    if-nez v0, :cond_7

    goto :goto_3e

    :cond_7
    iget-byte v0, p0, Lx/x7cd;->x3u4:B

    const/4 v1, 0x1

    if-eq v0, v1, :cond_12

    const-string p0, "Ch\u1ec9 Nam\u1ebfc m\u1edbi c\u00f3 th\u1ec3 H\u1ee3p th\u1ec3 v\u0129nh vi\u1ec5n"

    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return-void

    :cond_12
    iget-byte p0, p0, Lx/x7cd;->x38g:B

    if-eqz p0, :cond_1c

    const-string p0, "Kh\u00f4ng th\u1ec3 th\u1ef1c hi\u1ec7n khi \u0111ang h\u1ee3p th\u1ec3"

    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return-void

    :cond_1c
    const-string p0, "H\u1ee3p th\u1ec3 v\u0129nh vi\u1ec5n s\u1ebd x\u00f3a \u0111\u1ec7 t\u1eed hi\u1ec7n t\u1ea1i. B\u1ea1n c\u00f3 ch\u1eafc mu\u1ed1n ti\u1ebfp t\u1ee5c?"

    invoke-static {p0}, Lx/xg8h;->x3u4(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Lx/xav5;

    sget-object v1, Lx/x37m;->xymy:Ljava/lang/String;

    sget-object v2, Lx/xg8h;->x3u4:Lx/xg8h;

    const v3, 0x9ca7

    const/4 v4, 0x0

    invoke-direct {v0, v1, v2, v3, v4}, Lx/xav5;-><init>(Ljava/lang/String;Lx/x5j3;ILjava/lang/Object;)V

    new-instance v1, Lx/xav5;

    sget-object v2, Lx/x37m;->xayl:Ljava/lang/String;

    sget-object v3, Lx/xg8h;->x3u4:Lx/xg8h;

    const v5, 0x9ca8

    invoke-direct {v1, v2, v3, v5, v4}, Lx/xav5;-><init>(Ljava/lang/String;Lx/x5j3;ILjava/lang/Object;)V

    invoke-static {p0, v0, v1}, Lx/xjcx;->x3u4(Ljava/lang/String;Lx/xav5;Lx/xav5;)V

    :cond_3e
    :goto_3e
    return-void
.end method

.method public static x9xs()Z
    .registers 3

    invoke-static {}, Lx/xg8h;->x3u4()Lx/xyhq;

    move-result-object v0

    if-eqz v0, :cond_14

    iget v1, v0, Lx/xyhq;->xvkd:I

    iget v0, v0, Lx/xyhq;->xyhq:I

    const/16 v2, 0x158

    invoke-static {v2, v1, v0}, Lx/x6gh;->x3u4(III)Z

    move-result v0

    if-eqz v0, :cond_14

    const/4 v0, 0x1

    return v0

    :cond_14
    const/4 v0, 0x0

    return v0
.end method

.method private static x9xs(I)Z
    .registers 1

    sparse-switch p0, :sswitch_data_8

    const/4 p0, 0x0

    return p0

    :sswitch_5
    const/4 p0, 0x1

    return p0

    nop

    :sswitch_data_8
    .sparse-switch
        0x15 -> :sswitch_5
        0x16 -> :sswitch_5
        0x17 -> :sswitch_5
        0x29 -> :sswitch_5
        0x2d -> :sswitch_5
        0x2e -> :sswitch_5
        0x2f -> :sswitch_5
        0x30 -> :sswitch_5
        0x31 -> :sswitch_5
        0x32 -> :sswitch_5
        0x33 -> :sswitch_5
        0x70 -> :sswitch_5
        0x71 -> :sswitch_5
        0x74 -> :sswitch_5
        0x81 -> :sswitch_5
        0x9a -> :sswitch_5
        0xba -> :sswitch_5
    .end sparse-switch
.end method

.method private static xa7i(Lx/x7cd;)I
    .registers 2

    const/4 v0, 0x3

    invoke-static {p0, v0}, Lx/xg8h;->x004(Lx/x7cd;I)I

    move-result p0

    return p0
.end method

.method private static xaqf(Lx/x7cd;)I
    .registers 7

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lx/xg8h;->x004(Lx/x7cd;I)I

    move-result v0

    sget v1, Lx/xg8h;->xt2k:I

    if-lez v1, :cond_26

    sget-wide v1, Lx/xg8h;->xt2k:J

    invoke-static {}, Lx/x92o;->x3u4()J

    move-result-wide v3

    cmp-long v5, v1, v3

    if-lez v5, :cond_26

    int-to-long v0, v0

    sget v2, Lx/xg8h;->xt2k:I

    add-int/lit8 v2, v2, 0x3

    mul-int/lit8 v2, v2, 0xa

    add-int/lit8 v2, v2, 0x64

    int-to-long v2, v2

    mul-long v0, v0, v2

    const-wide/16 v2, 0x64

    div-long/2addr v0, v2

    invoke-static {v0, v1}, Lx/xg8h;->x3u4(J)I

    move-result v0

    :cond_26
    invoke-static {p0}, Lx/xg8h;->x004(Lx/x7cd;)Z

    move-result p0

    if-eqz p0, :cond_2e

    div-int/lit8 v0, v0, 0x2

    :cond_2e
    const/4 p0, 0x1

    if-ge v0, p0, :cond_32

    const/4 v0, 0x1

    :cond_32
    return v0
.end method

.method private static xaqf(Lx/x7cd;)V
    .registers 8

    iget-wide v0, p0, Lx/x7cd;->xwro:J

    const-wide/32 v2, 0x8f0d180

    const/4 v4, 0x1

    cmp-long v5, v0, v2

    if-ltz v5, :cond_1e

    iget-object v0, p0, Lx/x7cd;->xt2k:[I

    aget v0, v0, v4

    if-gez v0, :cond_1e

    invoke-static {v4}, Lx/xg8h;->xyhq(I)I

    move-result v0

    iget-object v1, p0, Lx/x7cd;->xt2k:[I

    aput v0, v1, v4

    iget-object v0, p0, Lx/x7cd;->x38g:[I

    aput v4, v0, v4

    const/4 v0, 0x1

    goto :goto_1f

    :cond_1e
    const/4 v0, 0x0

    :goto_1f
    iget-wide v1, p0, Lx/x7cd;->xwro:J

    const-wide/32 v5, 0x59682f00

    cmp-long v3, v1, v5

    if-ltz v3, :cond_3c

    iget-object v1, p0, Lx/x7cd;->xt2k:[I

    const/4 v2, 0x2

    aget v1, v1, v2

    if-gez v1, :cond_3c

    invoke-static {v2}, Lx/xg8h;->xyhq(I)I

    move-result v0

    iget-object v1, p0, Lx/x7cd;->xt2k:[I

    aput v0, v1, v2

    iget-object v0, p0, Lx/x7cd;->x38g:[I

    aput v4, v0, v2

    const/4 v0, 0x1

    :cond_3c
    iget-wide v1, p0, Lx/x7cd;->xwro:J

    const-wide v5, 0x4a817c800L

    cmp-long v3, v1, v5

    if-ltz v3, :cond_5b

    iget-object v1, p0, Lx/x7cd;->xt2k:[I

    const/4 v2, 0x3

    aget v1, v1, v2

    if-gez v1, :cond_5b

    invoke-static {v2}, Lx/xg8h;->xyhq(I)I

    move-result v0

    iget-object v1, p0, Lx/x7cd;->xt2k:[I

    aput v0, v1, v2

    iget-object v0, p0, Lx/x7cd;->x38g:[I

    aput v4, v0, v2

    const/4 v0, 0x1

    :cond_5b
    invoke-static {p0}, Lx/xg8h;->xz82(Lx/x7cd;)Z

    move-result v1

    if-eqz v1, :cond_62

    goto :goto_63

    :cond_62
    move v4, v0

    :goto_63
    if-eqz v4, :cond_75

    invoke-static {}, Lx/xyhq;->xyhq()Lx/xyhq;

    move-result-object v0

    invoke-static {p0, v0}, Lx/xg8h;->xvkd(Lx/x7cd;Lx/xyhq;)V

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object p0

    invoke-virtual {p0}, Lx/x15f;->xyhq()V

    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    :cond_75
    return-void
.end method

.method private static xjjj(Lx/x7cd;)I
    .registers 4

    const/4 v0, -0x1

    if-eqz p0, :cond_3f

    iget-byte v1, p0, Lx/x7cd;->xjjj:B

    invoke-static {v1}, Lx/xg8h;->xvkd(B)Z

    move-result v1

    if-eqz v1, :cond_3f

    iget-object v1, p0, Lx/x7cd;->x3u4:[Lx/xe73;

    if-eqz v1, :cond_3f

    iget-object v1, p0, Lx/x7cd;->x3u4:[Lx/xe73;

    array-length v1, v1

    const/16 v2, 0xa

    if-gt v1, v2, :cond_17

    goto :goto_3f

    :cond_17
    iget-object p0, p0, Lx/x7cd;->x3u4:[Lx/xe73;

    aget-object p0, p0, v2

    if-eqz p0, :cond_3f

    invoke-virtual {p0}, Lx/xe73;->x3u4()Z

    move-result v1

    if-eqz v1, :cond_24

    goto :goto_3f

    :cond_24
    iget p0, p0, Lx/xe73;->x3u4:I

    const/16 v1, 0x414

    if-eq p0, v1, :cond_3e

    const/16 v1, 0x4bb

    if-eq p0, v1, :cond_3e

    const/16 v1, 0x4bc

    if-eq p0, v1, :cond_3e

    const/16 v1, 0x4fe

    if-eq p0, v1, :cond_3e

    const/16 v1, 0x4ff

    if-eq p0, v1, :cond_3e

    const/16 v1, 0x500

    if-ne p0, v1, :cond_3f

    :cond_3e
    move v0, p0

    :cond_3f
    :goto_3f
    return v0
.end method

.method private static xmrf(Lx/x7cd;)I
    .registers 3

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

    if-eqz v1, :cond_1c

    iget-object v1, p0, Lx/x7cd;->x004:[Lx/xe73;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lx/xe73;->x3u4()Z

    move-result v1

    if-eqz v1, :cond_19

    goto :goto_1c

    :cond_19
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1c
    :goto_1c
    return v0
.end method

.method static xv4z(Lx/x7cd;)I
    .registers 5

    const/4 v0, -0x1

    if-eqz p0, :cond_5a

    iget-boolean v1, p0, Lx/x7cd;->x5p9:Z

    if-eqz v1, :cond_5a

    iget-byte v1, p0, Lx/x7cd;->x38g:B

    if-eqz v1, :cond_5a

    iget-object v1, p0, Lx/x7cd;->xyhq:[Lx/xe73;

    if-eqz v1, :cond_5a

    iget-object v1, p0, Lx/x7cd;->xyhq:[Lx/xe73;

    array-length v1, v1

    const/4 v2, 0x5

    if-le v1, v2, :cond_5a

    iget-object v1, p0, Lx/x7cd;->x3u4:[Lx/xe73;

    if-eqz v1, :cond_5a

    iget-object v1, p0, Lx/x7cd;->x3u4:[Lx/xe73;

    array-length v1, v1

    if-gt v1, v2, :cond_1f

    goto :goto_5a

    :cond_1f
    iget-object v1, p0, Lx/x7cd;->xyhq:[Lx/xe73;

    aget-object v1, v1, v2

    iget-object p0, p0, Lx/x7cd;->x3u4:[Lx/xe73;

    aget-object p0, p0, v2

    if-eqz v1, :cond_5a

    invoke-virtual {v1}, Lx/xe73;->x3u4()Z

    move-result v2

    if-nez v2, :cond_5a

    if-eqz p0, :cond_5a

    invoke-virtual {p0}, Lx/xe73;->x3u4()Z

    move-result v2

    if-eqz v2, :cond_38

    goto :goto_5a

    :cond_38
    iget v1, v1, Lx/xe73;->x3u4:I

    iget p0, p0, Lx/xe73;->x3u4:I

    const/16 v2, 0x6d2

    const/16 v3, 0x636

    if-ne v1, v3, :cond_44

    if-eq p0, v2, :cond_48

    :cond_44
    if-ne v1, v2, :cond_4b

    if-ne p0, v3, :cond_4b

    :cond_48
    const/16 p0, 0x717

    return p0

    :cond_4b
    const/16 v2, 0x69d

    const/16 v3, 0x611

    if-ne v1, v3, :cond_53

    if-eq p0, v2, :cond_57

    :cond_53
    if-ne v1, v2, :cond_5a

    if-ne p0, v3, :cond_5a

    :cond_57
    const/16 p0, 0x6a1

    return p0

    :cond_5a
    :goto_5a
    return v0
.end method

.method private static xv4z()V
    .registers 2

    const/4 v0, 0x0

    sput-boolean v0, Lx/xg8h;->x3u4:Z

    const/high16 v1, -0x80000000

    sput v1, Lx/xg8h;->xa7i:I

    sput v0, Lx/xg8h;->x5p9:I

    return-void
.end method

.method private static xv4z(Lx/x7cd;)V
    .registers 10

    const/16 v0, 0xece

    invoke-static {v0}, Lx/xuq7;->x3u4(I)Lx/xuq7;

    move-result-object v1

    const/16 v2, 0xf3d

    invoke-static {v2}, Lx/xuq7;->x3u4(I)Lx/xuq7;

    move-result-object v3

    if-eqz p0, :cond_64

    iget-byte v4, p0, Lx/x7cd;->x38g:B

    const/4 v5, 0x4

    if-ne v4, v5, :cond_64

    iget-wide v4, p0, Lx/x7cd;->xjjh:J

    invoke-static {}, Lx/x92o;->x3u4()J

    move-result-wide v6

    cmp-long v8, v4, v6

    if-gtz v8, :cond_1e

    goto :goto_64

    :cond_1e
    iget-byte v4, p0, Lx/x7cd;->x3u4:B

    const/4 v5, 0x1

    if-ne v4, v5, :cond_25

    const/16 v0, 0xf3d

    :cond_25
    if-ne v0, v2, :cond_28

    goto :goto_29

    :cond_28
    move-object v1, v3

    :goto_29
    if-eqz v1, :cond_30

    sget-object v2, Lx/xyhq;->x3u4:Ljava/util/Vector;

    invoke-virtual {v2, v1}, Ljava/util/Vector;->removeElement(Ljava/lang/Object;)Z

    :cond_30
    iget-wide v1, p0, Lx/x7cd;->xjjh:J

    invoke-static {}, Lx/x92o;->x3u4()J

    move-result-wide v3

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x3e7

    add-long/2addr v1, v3

    const-wide/16 v3, 0x3e8

    div-long/2addr v1, v3

    long-to-int p0, v1

    invoke-static {v0}, Lx/xuq7;->x3u4(I)Lx/xuq7;

    move-result-object v1

    if-nez v1, :cond_50

    sget-object v1, Lx/xyhq;->x3u4:Ljava/util/Vector;

    new-instance v2, Lx/xuq7;

    int-to-short v0, v0

    invoke-direct {v2, v0, p0}, Lx/xuq7;-><init>(SI)V

    invoke-virtual {v1, v2}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto :goto_63

    :cond_50
    iget v0, v1, Lx/xuq7;->xvkd:I

    mul-int/lit8 v0, v0, 0x3c

    iget v2, v1, Lx/xuq7;->x3u4:I

    add-int/2addr v0, v2

    sub-int/2addr v0, p0

    invoke-static {v0}, Lx/xg8h;->x4qd(I)I

    move-result v0

    const/4 v2, 0x2

    if-le v0, v2, :cond_63

    const/4 v0, 0x0

    invoke-virtual {v1, p0, v0}, Lx/xuq7;->x3u4(IZ)V

    :cond_63
    :goto_63
    return-void

    :cond_64
    :goto_64
    if-eqz v1, :cond_6b

    sget-object p0, Lx/xyhq;->x3u4:Ljava/util/Vector;

    invoke-virtual {p0, v1}, Ljava/util/Vector;->removeElement(Ljava/lang/Object;)Z

    :cond_6b
    if-eqz v3, :cond_72

    sget-object p0, Lx/xyhq;->x3u4:Ljava/util/Vector;

    invoke-virtual {p0, v3}, Ljava/util/Vector;->removeElement(Ljava/lang/Object;)Z

    :cond_72
    return-void
.end method

.method private static xvkd(Lx/x7cd;)B
    .registers 4

    invoke-static {p0}, Lx/xg8h;->xjjj(Lx/x7cd;)I

    move-result v0

    if-gez v0, :cond_8

    const/4 p0, 0x0

    return p0

    :cond_8
    const/16 v1, 0x4ff

    const/4 v2, 0x1

    if-ne v0, v1, :cond_12

    iget-byte p0, p0, Lx/x7cd;->xmrf:B

    if-ne p0, v2, :cond_12

    const/4 v2, 0x2

    :cond_12
    int-to-byte p0, v2

    return p0
.end method

.method private static xvkd(I)I
    .registers 2

    const/16 v0, 0x17d

    if-lt p0, v0, :cond_b

    const/16 v0, 0x180

    if-gt p0, v0, :cond_b

    const/16 p0, 0x28

    return p0

    :cond_b
    const/16 v0, 0x47e

    if-lt p0, v0, :cond_16

    const/16 v0, 0x481

    if-gt p0, v0, :cond_16

    const/16 p0, 0x3c

    return p0

    :cond_16
    const/4 p0, 0x0

    return p0
.end method

.method private static xvkd(III)I
    .registers 3

    if-ge p0, p1, :cond_4

    move p0, p1

    goto :goto_7

    :cond_4
    if-le p0, p2, :cond_7

    move p0, p2

    :cond_7
    :goto_7
    return p0
.end method

.method static xvkd(Lx/x7cd;)I
    .registers 1

    invoke-static {p0}, Lx/xg8h;->x102(Lx/x7cd;)I

    move-result p0

    return p0
.end method

.method private static xvkd(Lx/x7cd;I)I
    .registers 6

    const/4 v0, 0x0

    if-nez p0, :cond_5

    const/4 p0, 0x0

    goto :goto_7

    :cond_5
    iget-byte p0, p0, Lx/x7cd;->xjjj:B

    :goto_7
    const/4 v1, 0x2

    const/4 v2, 0x1

    if-lt p0, v1, :cond_f

    const/4 v3, 0x4

    if-gt p0, v3, :cond_f

    const/4 v0, 0x1

    :cond_f
    if-eqz p1, :cond_2a

    if-ne p1, v2, :cond_14

    goto :goto_2a

    :cond_14
    if-ne p1, v1, :cond_23

    if-eqz v0, :cond_1b

    const/16 p0, 0x4e20

    goto :goto_22

    :cond_1b
    if-ne p0, v2, :cond_20

    const/16 p0, 0x8c

    goto :goto_22

    :cond_20
    const/16 p0, 0x2d

    :goto_22
    return p0

    :cond_23
    const/4 p0, 0x3

    if-ne p1, p0, :cond_29

    const/16 p0, 0x32

    return p0

    :cond_29
    return v1

    :cond_2a
    :goto_2a
    if-eqz v0, :cond_30

    const p0, 0x61a80

    goto :goto_37

    :cond_30
    if-ne p0, v2, :cond_35

    const/16 p0, 0x8fc

    goto :goto_37

    :cond_35
    const/16 p0, 0x834

    :goto_37
    return p0
.end method

.method private static xvkd(JJ)J
    .registers 9

    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-lez v2, :cond_19

    cmp-long v2, p2, v0

    if-gtz v2, :cond_b

    goto :goto_19

    :cond_b
    const-wide v0, 0x7fffffffffffffffL

    div-long v2, v0, p2

    cmp-long v4, p0, v2

    if-lez v4, :cond_17

    goto :goto_19

    :cond_17
    mul-long v0, p0, p2

    :cond_19
    :goto_19
    return-wide v0
.end method

.method private static xvkd(Lx/x7cd;)J
    .registers 6

    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    :goto_3
    const/4 v3, 0x5

    if-lt v2, v3, :cond_7

    return-wide v0

    :cond_7
    invoke-static {p0, v2}, Lx/xg8h;->x3u4(Lx/x7cd;I)J

    move-result-wide v3

    invoke-static {v0, v1, v3, v4}, Lx/xg8h;->x3u4(JJ)J

    move-result-wide v0

    add-int/lit8 v2, v2, 0x1

    goto :goto_3
.end method

.method private static xvkd(Lx/x7cd;I)J
    .registers 3

    if-nez p1, :cond_5

    iget p0, p0, Lx/x7cd;->xymy:I

    goto :goto_19

    :cond_5
    const/4 v0, 0x1

    if-ne p1, v0, :cond_b

    iget p0, p0, Lx/x7cd;->xayl:I

    goto :goto_19

    :cond_b
    const/4 v0, 0x2

    if-ne p1, v0, :cond_11

    iget p0, p0, Lx/x7cd;->xj6h:I

    goto :goto_19

    :cond_11
    const/4 v0, 0x3

    if-ne p1, v0, :cond_17

    iget p0, p0, Lx/x7cd;->xvyz:I

    goto :goto_19

    :cond_17
    iget p0, p0, Lx/x7cd;->x322:I

    :goto_19
    invoke-static {p1, p0}, Lx/xg8h;->x3u4(II)J

    move-result-wide p0

    return-wide p0
.end method

.method private static xvkd(Lx/x7cd;J)J
    .registers 9

    if-eqz p0, :cond_45

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-gtz v2, :cond_9

    goto :goto_45

    :cond_9
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_b
    iget-object v2, p0, Lx/x7cd;->x3u4:[Lx/xe73;

    array-length v2, v2

    if-lt v1, v2, :cond_11

    return-wide p1

    :cond_11
    iget-object v2, p0, Lx/x7cd;->x3u4:[Lx/xe73;

    aget-object v2, v2, v1

    if-eqz v2, :cond_42

    invoke-virtual {v2}, Lx/xe73;->x3u4()Z

    move-result v3

    if-eqz v3, :cond_1e

    goto :goto_42

    :cond_1e
    invoke-virtual {v2}, Lx/xe73;->xvkd()V

    const/4 v3, 0x0

    :goto_22
    iget v4, v2, Lx/xe73;->x4qd:I

    if-lt v3, v4, :cond_27

    goto :goto_42

    :cond_27
    iget-object v4, v2, Lx/xe73;->x3u4:[I

    aget v4, v4, v3

    const/16 v5, 0x58

    if-eq v4, v5, :cond_37

    const/16 v5, 0x65

    if-eq v4, v5, :cond_37

    const/16 v5, 0x9c

    if-ne v4, v5, :cond_3f

    :cond_37
    iget-object v4, v2, Lx/xe73;->xvkd:[I

    aget v4, v4, v3

    invoke-static {p1, p2, v4}, Lx/xg8h;->x3u4(JI)J

    move-result-wide p1

    :cond_3f
    add-int/lit8 v3, v3, 0x1

    goto :goto_22

    :cond_42
    :goto_42
    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    :cond_45
    :goto_45
    return-wide p1
.end method

.method private static xvkd(Lx/x7cd;JI)J
    .registers 12

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    iget-object v2, p0, Lx/x7cd;->x3u4:[Lx/xe73;

    array-length v2, v2

    if-lt v1, v2, :cond_10

    const-wide/32 v0, 0x7fffffff

    cmp-long p0, p1, v0

    if-lez p0, :cond_f

    move-wide p1, v0

    :cond_f
    return-wide p1

    :cond_10
    iget-object v2, p0, Lx/x7cd;->x3u4:[Lx/xe73;

    aget-object v2, v2, v1

    if-eqz v2, :cond_3a

    invoke-virtual {v2}, Lx/xe73;->x3u4()Z

    move-result v3

    if-eqz v3, :cond_1d

    goto :goto_3a

    :cond_1d
    invoke-virtual {v2}, Lx/xe73;->xvkd()V

    const/4 v3, 0x0

    :goto_21
    iget v4, v2, Lx/xe73;->x4qd:I

    if-lt v3, v4, :cond_26

    goto :goto_3a

    :cond_26
    iget-object v4, v2, Lx/xe73;->x3u4:[I

    aget v4, v4, v3

    if-ne v4, p3, :cond_37

    iget-object v4, v2, Lx/xe73;->xvkd:[I

    aget v4, v4, v3

    int-to-long v4, v4

    mul-long v4, v4, p1

    const-wide/16 v6, 0x64

    div-long/2addr v4, v6

    add-long/2addr p1, v4

    :cond_37
    add-int/lit8 v3, v3, 0x1

    goto :goto_21

    :cond_3a
    :goto_3a
    add-int/lit8 v1, v1, 0x1

    goto :goto_2
.end method

.method private static xvkd(Lx/x7cd;)Ljava/lang/String;
    .registers 3

    iget-object p0, p0, Lx/x7cd;->xvkd:Ljava/lang/String;

    if-eqz p0, :cond_1a

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_b

    goto :goto_1a

    :cond_b
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x24

    if-ne v0, v1, :cond_19

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :cond_19
    return-object p0

    :cond_1a
    :goto_1a
    const-string p0, "\u0110\u1ec7 t\u1eed"

    return-object p0
.end method

.method private static xvkd(Lx/xyhq;)Lx/x9io;
    .registers 7

    sget-object p0, Lx/xg8h;->x004:Lx/x9io;

    const/4 v0, 0x0

    if-nez p0, :cond_6

    return-object v0

    :cond_6
    iget-wide v1, p0, Lx/x9io;->xvkd:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-lez v5, :cond_20

    iget-boolean v1, p0, Lx/x9io;->xv4z:Z

    if-nez v1, :cond_20

    invoke-static {p0}, Lx/xm4j;->xvkd(Lx/x9io;)Z

    move-result v1

    if-eqz v1, :cond_20

    invoke-static {p0}, Lx/xg8h;->xvkd(Lx/x9io;)Z

    move-result v1

    if-nez v1, :cond_1f

    goto :goto_20

    :cond_1f
    return-object p0

    :cond_20
    :goto_20
    sput-object v0, Lx/xg8h;->x004:Lx/x9io;

    return-object v0
.end method

.method private static xvkd(Lx/x7cd;)Lx/xyhq;
    .registers 4

    invoke-static {}, Lx/xyhq;->x3u4()Lx/xyhq;

    move-result-object v0

    iget-boolean v1, p0, Lx/x7cd;->x5p9:Z

    iput-boolean v1, v0, Lx/xyhq;->x4f0:Z

    invoke-static {}, Lx/xyhq;->xyhq()Lx/xyhq;

    move-result-object v1

    iget-byte v2, v0, Lx/xyhq;->x4qd:B

    iput-byte v2, v1, Lx/xyhq;->x4qd:B

    iget-byte v0, v0, Lx/xyhq;->x4qd:B

    invoke-static {v0}, Lx/xq8f;->xvkd(I)I

    move-result v0

    iput v0, v1, Lx/xyhq;->xm61:I

    const/16 v0, -0x2711

    iput v0, v1, Lx/xyhq;->x652:I

    sget-boolean v0, Lx/xg8h;->xyhq:Z

    if-nez v0, :cond_35

    new-instance v0, Ljava/lang/StringBuffer;

    const-string v2, "$"

    invoke-direct {v0, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lx/xg8h;->xvkd(Lx/x7cd;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lx/xyhq;->x004:Ljava/lang/String;

    :cond_35
    iget-byte v0, p0, Lx/x7cd;->xmrf:B

    iput v0, v1, Lx/xyhq;->x5p9:I

    invoke-static {p0}, Lx/xg8h;->x3u4(Lx/x7cd;)S

    move-result v0

    iput v0, v1, Lx/xyhq;->x9oi:I

    const/4 v0, -0x1

    iput v0, v1, Lx/xyhq;->xfxq:I

    invoke-static {p0, v1}, Lx/xg8h;->x004(Lx/x7cd;Lx/xyhq;)V

    invoke-static {p0, v1}, Lx/xg8h;->xyhq(Lx/x7cd;Lx/xyhq;)V

    iget v0, p0, Lx/x7cd;->x7pr:I

    if-gtz v0, :cond_4e

    const/4 v0, 0x3

    goto :goto_50

    :cond_4e
    iget-byte v0, p0, Lx/x7cd;->xt2k:B

    :goto_50
    iput-byte v0, v1, Lx/xyhq;->x3u4:B

    const/4 v0, 0x4

    iput v0, v1, Lx/xyhq;->x38g:I

    const/4 v0, 0x1

    iput-boolean v0, v1, Lx/xyhq;->xa7i:Z

    invoke-static {p0}, Lx/xg8h;->x3u4(Lx/x7cd;)[Lx/xo5j;

    move-result-object v2

    iput-object v2, v1, Lx/xyhq;->xyhq:[Lx/xo5j;

    iget-object v2, p0, Lx/x7cd;->xvkd:[Lx/xe73;

    invoke-static {v2}, Lx/xe91;->x3u4([Lx/xe73;)[Lx/xo5j;

    move-result-object v2

    iput-object v2, v1, Lx/xyhq;->x3u4:[Lx/xo5j;

    invoke-static {p0, v1}, Lx/xg8h;->xvkd(Lx/x7cd;Lx/xyhq;)V

    iget-byte v2, p0, Lx/x7cd;->xmrf:B

    iput v2, v1, Lx/xyhq;->xafd:I

    const/4 v2, 0x0

    iput v2, v1, Lx/xyhq;->xjcx:I

    invoke-static {p0, v1}, Lx/xg8h;->x4qd(Lx/x7cd;Lx/xyhq;)V

    invoke-static {p0}, Lx/xg8h;->x3u4(Lx/x7cd;)V

    sput-boolean v0, Lx/xg8h;->xyhq:Z

    return-object v1
.end method

.method private static xvkd(Lx/xyhq;)Lx/xyhq;
    .registers 12

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    :cond_4
    const-wide v1, 0x7fffffffffffffffL

    const/4 v3, 0x0

    :goto_a
    sget-object v4, Lx/x1at;->x004:Lx/xfi1;

    invoke-virtual {v4}, Lx/xfi1;->size()I

    move-result v4

    if-lt v3, v4, :cond_13

    return-object v0

    :cond_13
    sget-object v4, Lx/x1at;->x004:Lx/xfi1;

    invoke-virtual {v4, v3}, Lx/xfi1;->elementAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lx/xyhq;

    invoke-static {v4}, Lx/xm4j;->x004(Lx/xyhq;)Z

    move-result v5

    if-nez v5, :cond_22

    goto :goto_48

    :cond_22
    iget v5, v4, Lx/xyhq;->xvkd:I

    iget v6, v4, Lx/xyhq;->xyhq:I

    const/16 v7, 0x12c

    invoke-static {v5, v6, v7}, Lx/xg8h;->x3u4(III)Z

    move-result v5

    if-nez v5, :cond_2f

    goto :goto_48

    :cond_2f
    iget v5, v4, Lx/xyhq;->xvkd:I

    int-to-long v5, v5

    iget v7, p0, Lx/xyhq;->xvkd:I

    int-to-long v7, v7

    sub-long/2addr v5, v7

    iget v7, v4, Lx/xyhq;->xyhq:I

    int-to-long v7, v7

    iget v9, p0, Lx/xyhq;->xyhq:I

    int-to-long v9, v9

    sub-long/2addr v7, v9

    mul-long v5, v5, v5

    mul-long v7, v7, v7

    add-long/2addr v5, v7

    cmp-long v7, v5, v1

    if-gez v7, :cond_48

    move-object v0, v4

    move-wide v1, v5

    :cond_48
    :goto_48
    add-int/lit8 v3, v3, 0x1

    goto :goto_a
.end method

.method public static xvkd()V
    .registers 3

    const-wide/16 v0, 0x0

    sput-wide v0, Lx/xg8h;->xjjj:J

    sput-wide v0, Lx/xg8h;->x652:J

    sput-wide v0, Lx/xg8h;->x3u4:J

    sput-wide v0, Lx/xg8h;->xz82:J

    sput-wide v0, Lx/xg8h;->x4qd:J

    sput-wide v0, Lx/xg8h;->x004:J

    sput-wide v0, Lx/xg8h;->xvkd:J

    const/high16 v2, -0x80000000

    sput v2, Lx/xg8h;->xz82:I

    sput v2, Lx/xg8h;->x4qd:I

    sput v2, Lx/xg8h;->x004:I

    sput v2, Lx/xg8h;->xyhq:I

    sput-wide v0, Lx/xg8h;->x102:J

    sput-wide v0, Lx/xg8h;->xaqf:J

    sput v2, Lx/xg8h;->x1oh:I

    sput v2, Lx/xg8h;->x9xs:I

    invoke-static {}, Lx/xg8h;->x1oh()V

    sput v2, Lx/xg8h;->x9io:I

    sput v2, Lx/xg8h;->x102:I

    sput-wide v0, Lx/xg8h;->xa7i:J

    const/4 v2, 0x0

    sput-object v2, Lx/xg8h;->xvkd:Lx/x9io;

    sput-object v2, Lx/xg8h;->x3u4:Lx/xyhq;

    sput-object v2, Lx/xg8h;->xyhq:Lx/x9io;

    sput-object v2, Lx/xg8h;->xvkd:Lx/xyhq;

    sput-object v2, Lx/xg8h;->x004:Lx/x9io;

    const/4 v2, -0x1

    sput v2, Lx/xg8h;->xmrf:I

    sput-wide v0, Lx/xg8h;->x38g:J

    sput-wide v0, Lx/xg8h;->xt2k:J

    sput-wide v0, Lx/xg8h;->xmrf:J

    const/4 v0, 0x0

    sput v0, Lx/xg8h;->x38g:I

    sput v0, Lx/xg8h;->xt2k:I

    invoke-static {}, Lx/xg8h;->x9xs()V

    sput-boolean v0, Lx/xg8h;->xyhq:Z

    sput-boolean v0, Lx/xg8h;->x004:Z

    invoke-static {}, Lx/xg8h;->x652()V

    return-void
.end method

.method public static xvkd(I)V
    .registers 5

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v0

    iget-object v0, v0, Lx/x15f;->x3u4:Lx/x7cd;

    if-eqz v0, :cond_6f

    iget-boolean v1, v0, Lx/x7cd;->x5p9:Z

    if-eqz v1, :cond_6f

    if-ltz p0, :cond_6f

    iget-object v1, v0, Lx/x7cd;->x004:[Lx/xe73;

    array-length v1, v1

    if-lt p0, v1, :cond_14

    goto :goto_6f

    :cond_14
    iget-object v1, v0, Lx/x7cd;->x004:[Lx/xe73;

    aget-object v1, v1, p0

    if-eqz v1, :cond_6f

    invoke-virtual {v1}, Lx/xe73;->x3u4()Z

    move-result v2

    if-eqz v2, :cond_21

    goto :goto_6f

    :cond_21
    iget-object v2, v0, Lx/x7cd;->xvkd:[Lx/xe73;

    invoke-static {v2, v1}, Lx/xkj0;->x3u4([Lx/xe73;Lx/xe73;)I

    move-result v2

    if-gez v2, :cond_2f

    const-string p0, "H\u00e0nh trang \u0111\u1ec7 t\u1eed \u0111\u00e3 \u0111\u1ea7y"

    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return-void

    :cond_2f
    iget-object v3, v0, Lx/x7cd;->xvkd:[Lx/xe73;

    aget-object v3, v3, v2

    if-eqz v3, :cond_55

    iget-object v3, v0, Lx/x7cd;->xvkd:[Lx/xe73;

    aget-object v3, v3, v2

    invoke-virtual {v3}, Lx/xe73;->x3u4()Z

    move-result v3

    if-nez v3, :cond_55

    iget-object v3, v0, Lx/x7cd;->xvkd:[Lx/xe73;

    aget-object v3, v3, v2

    invoke-static {v3, v1}, Lx/x6gh;->x3u4(Lx/xe73;Lx/xe73;)Z

    move-result v3

    if-nez v3, :cond_59

    iget-object v3, v0, Lx/x7cd;->xvkd:[Lx/xe73;

    aget-object v2, v3, v2

    iget v3, v2, Lx/xe73;->xvkd:I

    iget v1, v1, Lx/xe73;->xvkd:I

    add-int/2addr v3, v1

    iput v3, v2, Lx/xe73;->xvkd:I

    goto :goto_59

    :cond_55
    iget-object v3, v0, Lx/x7cd;->xvkd:[Lx/xe73;

    aput-object v1, v3, v2

    :cond_59
    :goto_59
    iget-object v1, v0, Lx/x7cd;->x004:[Lx/xe73;

    invoke-static {}, Lx/xe73;->x3u4()Lx/xe73;

    move-result-object v2

    aput-object v2, v1, p0

    const/4 p0, 0x0

    invoke-static {v0, p0}, Lx/x6gh;->x3u4(Lx/x7cd;Z)V

    invoke-static {v0}, Lx/xg8h;->xvkd(Lx/x7cd;)Lx/xyhq;

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object p0

    invoke-virtual {p0}, Lx/x15f;->xyhq()V

    :cond_6f
    :goto_6f
    return-void
.end method

.method public static xvkd(II)V
    .registers 12

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v0

    iget-object v0, v0, Lx/x15f;->x3u4:Lx/x7cd;

    if-eqz v0, :cond_58

    iget-boolean v1, v0, Lx/x7cd;->x5p9:Z

    if-eqz v1, :cond_58

    iget v1, v0, Lx/x7cd;->x7pr:I

    if-gtz v1, :cond_11

    goto :goto_58

    :cond_11
    invoke-static {}, Lx/xg8h;->x3u4()Lx/xyhq;

    move-result-object v1

    if-nez v1, :cond_18

    return-void

    :cond_18
    iget v2, v0, Lx/x7cd;->x7pr:I

    int-to-long v2, v2

    int-to-long v4, p0

    add-long/2addr v2, v4

    iget p0, v0, Lx/x7cd;->xvy0:I

    int-to-long v6, p0

    add-long/2addr v6, v4

    invoke-static {v0}, Lx/xg8h;->xaqf(Lx/x7cd;)I

    move-result p0

    invoke-static {v0}, Lx/xg8h;->x102(Lx/x7cd;)I

    move-result v4

    int-to-long v8, p0

    cmp-long p0, v2, v8

    if-lez p0, :cond_2f

    move-wide v2, v8

    :cond_2f
    long-to-int p0, v2

    iput p0, v0, Lx/x7cd;->x7pr:I

    int-to-long v2, v4

    cmp-long p0, v6, v2

    if-lez p0, :cond_38

    move-wide v6, v2

    :cond_38
    long-to-int p0, v6

    iput p0, v0, Lx/x7cd;->xvy0:I

    iget p0, v0, Lx/x7cd;->x4c3:I

    const/4 v2, 0x1

    if-ge p1, v2, :cond_41

    const/4 p1, 0x1

    :cond_41
    mul-int/lit8 p1, p1, 0x64

    add-int/2addr p0, p1

    const/4 p1, 0x0

    iget v2, v0, Lx/x7cd;->xj8y:I

    invoke-static {p0, p1, v2}, Lx/xg8h;->xvkd(III)I

    move-result p0

    iput p0, v0, Lx/x7cd;->x4c3:I

    invoke-static {v0, v1}, Lx/xg8h;->xyhq(Lx/x7cd;Lx/xyhq;)V

    invoke-static {v1}, Lx/xg8h;->x4qd(Lx/xyhq;)V

    const-string p0, "C\u00e1m \u01a1n s\u01b0 ph\u1ee5"

    invoke-static {p0}, Lx/xg8h;->x3u4(Ljava/lang/String;)V

    :cond_58
    :goto_58
    return-void
.end method

.method public static xvkd(J)V
    .registers 8

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v0

    iget-object v0, v0, Lx/x15f;->x3u4:Lx/x7cd;

    if-eqz v0, :cond_5c

    iget-boolean v1, v0, Lx/x7cd;->x5p9:Z

    if-nez v1, :cond_d

    goto :goto_5c

    :cond_d
    invoke-static {v0}, Lx/xpp4;->x1oh(Lx/x7cd;)V

    invoke-static {v0, p0, p1, p0, p1}, Lx/xpp4;->xvkd(Lx/x7cd;JJ)J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-gtz v5, :cond_29

    iget-byte p0, v0, Lx/x7cd;->x004:B

    const/16 p1, 0x9

    if-lt p0, p1, :cond_23

    const-string p0, "S\u1ee9c m\u1ea1nh \u0111\u1ec7 t\u1eed \u0111\u00e3 \u0111\u1ea1t t\u1ed1i \u0111a 100 t\u1ef7"

    goto :goto_25

    :cond_23
    const-string p0, "S\u1ee9c m\u1ea1nh \u0111\u1ec7 t\u1eed \u0111\u00e3 \u0111\u1ea1t gi\u1edbi h\u1ea1n b\u1eadc hi\u1ec7n t\u1ea1i"

    :goto_25
    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return-void

    :cond_29
    invoke-static {v0}, Lx/xg8h;->xaqf(Lx/x7cd;)V

    invoke-static {v0}, Lx/xg8h;->xvkd(Lx/x7cd;)Lx/xyhq;

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v0

    invoke-virtual {v0}, Lx/x15f;->xyhq()V

    new-instance v0, Ljava/lang/StringBuffer;

    const-string v3, "\u0110\u00e3 c\u1ed9ng "

    invoke-direct {v0, v3}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuffer;->append(J)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v3, " TNSM cho \u0111\u1ec7 t\u1eed"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    cmp-long v3, v1, p0

    if-gez v3, :cond_4e

    const-string p0, " (\u0111\u1ea1t gi\u1edbi h\u1ea1n s\u1ee9c m\u1ea1nh)"

    goto :goto_50

    :cond_4e
    const-string p0, ""

    :goto_50
    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_58
    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return-void

    :cond_5c
    :goto_5c
    const-string p0, "B\u1ea1n ch\u01b0a c\u00f3 \u0111\u1ec7 t\u1eed"

    goto :goto_58
.end method

.method static xvkd(Lx/x7cd;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    iget v0, p0, Lx/x7cd;->xjn4:I

    const/4 v1, -0x1

    const-wide/16 v2, 0x0

    if-ne v0, v1, :cond_16

    iget-wide v0, p0, Lx/x7cd;->xiln:J

    cmp-long p0, v0, v2

    if-nez p0, :cond_e

    return-void

    :cond_e
    new-instance p0, Ljava/lang/Exception;

    const-string v0, "\u0110\u1ecbnh h\u01b0\u1edbng \u0111\u1ec7 t\u1eed thi\u1ebfu v\u1eadt ph\u1ea9m"

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_16
    iget-boolean v0, p0, Lx/x7cd;->x5p9:Z

    if-eqz v0, :cond_29

    iget v0, p0, Lx/x7cd;->xjn4:I

    invoke-static {v0}, Lx/xg8h;->xyhq(I)Z

    move-result v0

    if-eqz v0, :cond_29

    iget-wide v0, p0, Lx/x7cd;->xiln:J

    cmp-long p0, v0, v2

    if-lez p0, :cond_29

    return-void

    :cond_29
    new-instance p0, Ljava/lang/Exception;

    const-string v0, "\u0110\u1ecbnh h\u01b0\u1edbng \u0111\u1ec7 t\u1eed kh\u00f4ng h\u1ee3p l\u1ec7"

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static xvkd(Lx/x7cd;J)V
    .registers 21

    move-object/from16 v0, p0

    invoke-static {}, Lx/xg8h;->x3u4()Lx/xyhq;

    move-result-object v1

    if-nez v1, :cond_9

    return-void

    :cond_9
    iget v2, v1, Lx/xyhq;->xvkd:I

    iget v3, v1, Lx/xyhq;->xyhq:I

    const/16 v4, 0x156

    invoke-static {v4, v2, v3}, Lx/x6gh;->x3u4(III)Z

    move-result v2

    const-wide/16 v6, 0xa

    const-wide/16 v8, 0xbb8

    const-wide/16 v10, 0x1

    if-eqz v2, :cond_59

    sget-wide v12, Lx/xg8h;->xz82:J

    sub-long v12, p1, v12

    cmp-long v2, v12, v8

    if-ltz v2, :cond_59

    sput-wide p1, Lx/xg8h;->xz82:J

    iget-wide v12, v1, Lx/xyhq;->x4qd:J

    div-long/2addr v12, v6

    cmp-long v2, v12, v10

    if-gez v2, :cond_2d

    move-wide v12, v10

    :cond_2d
    iget-wide v14, v1, Lx/xyhq;->xvkd:J

    const-wide/32 v16, 0x7fffffff

    iget-wide v3, v1, Lx/xyhq;->x4qd:J

    cmp-long v5, v14, v3

    if-gez v5, :cond_5c

    iget-wide v3, v1, Lx/xyhq;->xvkd:J

    add-long/2addr v3, v12

    iput-wide v3, v1, Lx/xyhq;->xvkd:J

    iget-wide v3, v1, Lx/xyhq;->xvkd:J

    iget-wide v12, v1, Lx/xyhq;->x4qd:J

    cmp-long v5, v3, v12

    if-lez v5, :cond_49

    iget-wide v3, v1, Lx/xyhq;->x4qd:J

    iput-wide v3, v1, Lx/xyhq;->xvkd:J

    :cond_49
    iget-wide v3, v1, Lx/xyhq;->xvkd:J

    cmp-long v5, v3, v16

    if-lez v5, :cond_53

    const v4, 0x7fffffff

    goto :goto_56

    :cond_53
    iget-wide v3, v1, Lx/xyhq;->xvkd:J

    long-to-int v4, v3

    :goto_56
    iput v4, v0, Lx/x7cd;->xvy0:I

    goto :goto_5c

    :cond_59
    const-wide/32 v16, 0x7fffffff

    :cond_5c
    :goto_5c
    iget v3, v1, Lx/xyhq;->xvkd:I

    iget v4, v1, Lx/xyhq;->xyhq:I

    const/16 v5, 0x159

    invoke-static {v5, v3, v4}, Lx/x6gh;->x3u4(III)Z

    move-result v3

    if-eqz v3, :cond_a3

    sget-wide v3, Lx/xg8h;->x4qd:J

    sub-long v3, p1, v3

    cmp-long v5, v3, v8

    if-ltz v5, :cond_a3

    sput-wide p1, Lx/xg8h;->x4qd:J

    iget-wide v3, v1, Lx/xyhq;->x004:J

    div-long/2addr v3, v6

    cmp-long v5, v3, v10

    if-gez v5, :cond_7a

    goto :goto_7b

    :cond_7a
    move-wide v10, v3

    :goto_7b
    iget-wide v3, v1, Lx/xyhq;->xyhq:J

    iget-wide v5, v1, Lx/xyhq;->x004:J

    cmp-long v7, v3, v5

    if-gez v7, :cond_a3

    iget-wide v3, v1, Lx/xyhq;->xyhq:J

    add-long/2addr v3, v10

    iput-wide v3, v1, Lx/xyhq;->xyhq:J

    iget-wide v3, v1, Lx/xyhq;->xyhq:J

    iget-wide v5, v1, Lx/xyhq;->x004:J

    cmp-long v7, v3, v5

    if-lez v7, :cond_94

    iget-wide v3, v1, Lx/xyhq;->x004:J

    iput-wide v3, v1, Lx/xyhq;->xyhq:J

    :cond_94
    iget-wide v3, v1, Lx/xyhq;->xyhq:J

    cmp-long v5, v3, v16

    if-lez v5, :cond_9e

    const v3, 0x7fffffff

    goto :goto_a1

    :cond_9e
    iget-wide v1, v1, Lx/xyhq;->xyhq:J

    long-to-int v3, v1

    :goto_a1
    iput v3, v0, Lx/x7cd;->x7pr:I

    :cond_a3
    return-void
.end method

.method private static xvkd(Lx/x7cd;Lx/xyhq;)V
    .registers 8

    iget-object v0, p1, Lx/xyhq;->x3u4:[Lx/xki7;

    const/4 v1, 0x5

    new-array v1, v1, [Lx/xki7;

    iput-object v1, p1, Lx/xyhq;->x3u4:[Lx/xki7;

    const/4 v1, 0x0

    :goto_8
    iget-object v2, p1, Lx/xyhq;->x3u4:[Lx/xki7;

    array-length v2, v2

    if-lt v1, v2, :cond_e

    return-void

    :cond_e
    iget-object v2, p0, Lx/x7cd;->xt2k:[I

    aget v2, v2, v1

    if-ltz v2, :cond_59

    iget-object v2, p0, Lx/x7cd;->xt2k:[I

    aget v2, v2, v1

    int-to-short v2, v2

    invoke-static {v2}, Lx/xoy5;->x3u4(S)Lx/xki7;

    move-result-object v2

    iget-object v3, p0, Lx/x7cd;->x38g:[I

    aget v3, v3, v1

    if-eqz v2, :cond_51

    iget-object v4, v2, Lx/xki7;->x3u4:Lx/xfxq;

    if-eqz v4, :cond_51

    iget-object v4, v2, Lx/xki7;->x3u4:Lx/xfxq;

    iget-object v4, v4, Lx/xfxq;->x3u4:[Lx/xki7;

    if-eqz v4, :cond_51

    if-lez v3, :cond_51

    iget-object v4, v2, Lx/xki7;->x3u4:Lx/xfxq;

    iget-object v4, v4, Lx/xfxq;->x3u4:[Lx/xki7;

    array-length v4, v4

    if-gt v3, v4, :cond_51

    iget-object v4, v2, Lx/xki7;->x3u4:Lx/xfxq;

    iget-object v4, v4, Lx/xfxq;->x3u4:[Lx/xki7;

    add-int/lit8 v5, v3, -0x1

    aget-object v4, v4, v5

    if-eqz v4, :cond_51

    iget-object v4, v2, Lx/xki7;->x3u4:Lx/xfxq;

    iget-object v4, v4, Lx/xfxq;->x3u4:[Lx/xki7;

    aget-object v4, v4, v5

    iget v5, v4, Lx/xki7;->x3u4:I

    if-ne v5, v3, :cond_51

    iget-object v2, p0, Lx/x7cd;->xt2k:[I

    iget-short v3, v4, Lx/xki7;->x3u4:S

    aput v3, v2, v1

    move-object v2, v4

    :cond_51
    iget-object v3, p1, Lx/xyhq;->x3u4:[Lx/xki7;

    invoke-static {v2}, Lx/xg8h;->x3u4(Lx/xki7;)Lx/xki7;

    move-result-object v2

    aput-object v2, v3, v1

    :cond_59
    iget-object v2, p1, Lx/xyhq;->x3u4:[Lx/xki7;

    aget-object v2, v2, v1

    if-nez v2, :cond_72

    iget-object v2, p1, Lx/xyhq;->x3u4:[Lx/xki7;

    new-instance v3, Lx/xki7;

    invoke-direct {v3}, Lx/xki7;-><init>()V

    aput-object v3, v2, v1

    iget-object v2, p1, Lx/xyhq;->x3u4:[Lx/xki7;

    aget-object v2, v2, v1

    invoke-static {p0, v1}, Lx/xg8h;->x3u4(Lx/x7cd;I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lx/xki7;->x3u4:Ljava/lang/String;

    :cond_72
    const/4 v2, 0x1

    if-ne v1, v2, :cond_83

    iget-object v2, p0, Lx/x7cd;->xt2k:[I

    aget v2, v2, v1

    if-ltz v2, :cond_83

    iget-object v2, p1, Lx/xyhq;->x3u4:[Lx/xki7;

    aget-object v2, v2, v1

    const/16 v3, 0x3e8

    iput v3, v2, Lx/xki7;->xvkd:I

    :cond_83
    if-eqz v0, :cond_a8

    array-length v2, v0

    if-ge v1, v2, :cond_a8

    aget-object v2, v0, v1

    if-eqz v2, :cond_a8

    iget-object v2, p1, Lx/xyhq;->x3u4:[Lx/xki7;

    aget-object v2, v2, v1

    if-eqz v2, :cond_a8

    aget-object v2, v0, v1

    iget-short v2, v2, Lx/xki7;->x3u4:S

    iget-object v3, p1, Lx/xyhq;->x3u4:[Lx/xki7;

    aget-object v3, v3, v1

    iget-short v3, v3, Lx/xki7;->x3u4:S

    if-ne v2, v3, :cond_a8

    iget-object v2, p1, Lx/xyhq;->x3u4:[Lx/xki7;

    aget-object v2, v2, v1

    aget-object v3, v0, v1

    iget-wide v3, v3, Lx/xki7;->xvkd:J

    iput-wide v3, v2, Lx/xki7;->xvkd:J

    :cond_a8
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_8
.end method

.method private static xvkd(Lx/x7cd;Lx/xyhq;J)V
    .registers 13

    sget-wide v0, Lx/xg8h;->xmrf:J

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    cmp-long v5, v0, v3

    if-lez v5, :cond_16

    sget-wide v0, Lx/xg8h;->xmrf:J

    cmp-long v5, p2, v0

    if-ltz v5, :cond_16

    sput-wide v3, Lx/xg8h;->xmrf:J

    iput-boolean v2, p1, Lx/xyhq;->xss0:Z

    invoke-virtual {p1}, Lx/xyhq;->x43l()V

    :cond_16
    sget-wide v0, Lx/xg8h;->xt2k:J

    cmp-long v5, v0, v3

    if-lez v5, :cond_28

    sget-wide v0, Lx/xg8h;->xt2k:J

    cmp-long v5, p2, v0

    if-ltz v5, :cond_28

    sput-wide v3, Lx/xg8h;->xt2k:J

    sput v2, Lx/xg8h;->xt2k:I

    iput-byte v2, p1, Lx/xyhq;->xaqf:B

    :cond_28
    sget-wide v0, Lx/xg8h;->x38g:J

    const-wide/16 v5, 0x3e8

    cmp-long v7, v0, v3

    if-lez v7, :cond_90

    sget-wide v0, Lx/xg8h;->x38g:J

    cmp-long v7, p2, v0

    if-ltz v7, :cond_90

    iget-object v0, p1, Lx/xyhq;->x3u4:[Lx/xki7;

    const/4 v1, 0x1

    if-eqz v0, :cond_4e

    iget-object v0, p1, Lx/xyhq;->x3u4:[Lx/xki7;

    array-length v0, v0

    const/4 v7, 0x2

    if-le v0, v7, :cond_4e

    iget-object v0, p1, Lx/xyhq;->x3u4:[Lx/xki7;

    aget-object v0, v0, v7

    if-eqz v0, :cond_4e

    iget-object v0, p1, Lx/xyhq;->x3u4:[Lx/xki7;

    aget-object v0, v0, v7

    iget v0, v0, Lx/xki7;->x3u4:I

    goto :goto_4f

    :cond_4e
    const/4 v0, 0x1

    :goto_4f
    if-ge v0, v1, :cond_53

    const/4 v0, 0x4

    goto :goto_55

    :cond_53
    add-int/lit8 v0, v0, 0x3

    :goto_55
    iget v7, p0, Lx/x7cd;->x7pr:I

    invoke-static {p0}, Lx/xg8h;->xaqf(Lx/x7cd;)I

    move-result v8

    mul-int v8, v8, v0

    div-int/lit8 v8, v8, 0x64

    add-int/2addr v7, v8

    invoke-static {p0}, Lx/xg8h;->xaqf(Lx/x7cd;)I

    move-result v8

    invoke-static {v7, v2, v8}, Lx/xg8h;->xvkd(III)I

    move-result v7

    iput v7, p0, Lx/x7cd;->x7pr:I

    iget v7, p0, Lx/x7cd;->xvy0:I

    invoke-static {p0}, Lx/xg8h;->x102(Lx/x7cd;)I

    move-result v8

    mul-int v8, v8, v0

    div-int/lit8 v8, v8, 0x64

    add-int/2addr v7, v8

    invoke-static {p0}, Lx/xg8h;->x102(Lx/x7cd;)I

    move-result v0

    invoke-static {v7, v2, v0}, Lx/xg8h;->xvkd(III)I

    move-result v0

    iput v0, p0, Lx/x7cd;->xvy0:I

    sget v0, Lx/xg8h;->x38g:I

    add-int/2addr v0, v1

    sput v0, Lx/xg8h;->x38g:I

    sget v0, Lx/xg8h;->x38g:I

    const/16 v1, 0xa

    if-lt v0, v1, :cond_8c

    move-wide v0, v3

    goto :goto_8e

    :cond_8c
    add-long v0, p2, v5

    :goto_8e
    sput-wide v0, Lx/xg8h;->x38g:J

    :cond_90
    sget-object v0, Lx/xg8h;->x4qd:Lx/x9io;

    if-eqz v0, :cond_db

    iget-object v0, p0, Lx/x7cd;->x3u4:[Lx/xe73;

    const/16 v1, 0x84

    invoke-static {v0, v1}, Lx/x6gh;->xvkd([Lx/xe73;I)Z

    move-result v0

    sget-wide v7, Lx/xg8h;->xhyo:J

    cmp-long v1, p2, v7

    if-ltz v1, :cond_a4

    if-eqz v0, :cond_ac

    :cond_a4
    sget-object v0, Lx/xg8h;->x4qd:Lx/x9io;

    iget-wide v0, v0, Lx/x9io;->xvkd:J

    cmp-long v7, v0, v3

    if-gtz v7, :cond_b0

    :cond_ac
    invoke-static {}, Lx/xg8h;->x9xs()V

    goto :goto_db

    :cond_b0
    sget-wide v0, Lx/xg8h;->x99k:J

    sub-long v0, p2, v0

    cmp-long v3, v0, v5

    if-ltz v3, :cond_db

    invoke-static {p0, p1}, Lx/xg8h;->x3u4(Lx/x7cd;Lx/xyhq;)Lx/x9io;

    move-result-object p0

    if-eqz p0, :cond_db

    sget-object p1, Lx/xg8h;->x4qd:Lx/x9io;

    iget p1, p1, Lx/x9io;->x1oh:I

    sget-object v0, Lx/xg8h;->x4qd:Lx/x9io;

    iget v0, v0, Lx/x9io;->xv4z:I

    iget v1, p0, Lx/x9io;->x1oh:I

    iget v3, p0, Lx/x9io;->xv4z:I

    invoke-static {p1, v0, v1, v3}, Lx/xg8h;->x3u4(IIII)I

    move-result p1

    const/16 v0, 0x12c

    if-gt p1, v0, :cond_db

    sput-wide p2, Lx/xg8h;->x99k:J

    iget p0, p0, Lx/x9io;->xira:I

    sget p1, Lx/xg8h;->x1uf:I

    invoke-static {p0, p1, v2}, Lx/x6uu;->x3u4(IIZ)Z

    :cond_db
    :goto_db
    return-void
.end method

.method public static xvkd(Lx/x9io;)V
    .registers 3

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v0

    iget-object v0, v0, Lx/x15f;->x3u4:Lx/x7cd;

    if-eqz v0, :cond_2b

    if-eqz p0, :cond_2b

    iget v1, v0, Lx/x7cd;->x7pr:I

    if-lez v1, :cond_2b

    iget-byte v0, v0, Lx/x7cd;->xt2k:B

    const/4 v1, 0x1

    if-eq v0, v1, :cond_14

    goto :goto_2b

    :cond_14
    sget-object v0, Lx/xg8h;->xvkd:Lx/xyhq;

    invoke-static {v0}, Lx/xg8h;->xvkd(Lx/xyhq;)Z

    move-result v0

    if-eqz v0, :cond_1d

    return-void

    :cond_1d
    sget-object v0, Lx/xg8h;->xyhq:Lx/x9io;

    invoke-static {v0}, Lx/xg8h;->x3u4(Lx/x9io;)Z

    move-result v0

    if-eqz v0, :cond_26

    return-void

    :cond_26
    const/4 v0, 0x0

    sput-object v0, Lx/xg8h;->xvkd:Lx/xyhq;

    sput-object p0, Lx/xg8h;->xyhq:Lx/x9io;

    :cond_2b
    :goto_2b
    return-void
.end method

.method public static xvkd(Lx/x9io;J)V
    .registers 6

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v0

    iget-object v0, v0, Lx/x15f;->x3u4:Lx/x7cd;

    if-eqz v0, :cond_25

    iget-boolean v1, v0, Lx/x7cd;->x5p9:Z

    if-eqz v1, :cond_25

    iget v1, v0, Lx/x7cd;->x7pr:I

    if-lez v1, :cond_25

    iget-byte v1, v0, Lx/x7cd;->x38g:B

    if-nez v1, :cond_25

    iget-byte v1, v0, Lx/x7cd;->xt2k:B

    const/4 v2, 0x4

    if-ne v1, v2, :cond_1a

    goto :goto_25

    :cond_1a
    invoke-static {}, Lx/xyhq;->xyhq()Lx/xyhq;

    move-result-object v1

    invoke-static {v0, v1, p1, p2}, Lx/xg8h;->x3u4(Lx/x7cd;Lx/xyhq;J)J

    move-result-wide p1

    invoke-static {v0, v1, p0, p1, p2}, Lx/xg8h;->x3u4(Lx/x7cd;Lx/xyhq;Lx/x9io;J)V

    :cond_25
    :goto_25
    return-void
.end method

.method private static xvkd(Lx/xyhq;)V
    .registers 6

    sget-boolean v0, Lx/xg8h;->x3u4:Z

    if-eqz v0, :cond_65

    if-nez p0, :cond_7

    goto :goto_65

    :cond_7
    iget v0, p0, Lx/xyhq;->x1oh:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_10

    invoke-static {}, Lx/xg8h;->xv4z()V

    return-void

    :cond_10
    sget v0, Lx/xg8h;->x5p9:I

    if-nez v0, :cond_18

    invoke-static {}, Lx/xg8h;->xv4z()V

    return-void

    :cond_18
    if-lez v0, :cond_22

    iget v2, p0, Lx/xyhq;->xvkd:I

    sget v3, Lx/xg8h;->xa7i:I

    add-int/lit8 v3, v3, -0x8

    if-ge v2, v3, :cond_2c

    :cond_22
    if-gez v0, :cond_32

    iget v2, p0, Lx/xyhq;->xvkd:I

    sget v3, Lx/xg8h;->xa7i:I

    add-int/lit8 v3, v3, 0x8

    if-gt v2, v3, :cond_32

    :cond_2c
    sget v0, Lx/xg8h;->xa7i:I

    invoke-static {p0, v0}, Lx/xg8h;->x3u4(Lx/xyhq;I)V

    return-void

    :cond_32
    invoke-static {p0}, Lx/xg8h;->x3u4(Lx/xyhq;)I

    move-result v2

    iget v3, p0, Lx/xyhq;->xvkd:I

    iget v4, p0, Lx/xyhq;->xyhq:I

    invoke-static {v3, v4, v1}, Lx/x2qg;->x3u4(III)Z

    move-result v3

    if-eqz v3, :cond_62

    invoke-static {p0, v0}, Lx/xg8h;->x3u4(Lx/xyhq;I)Z

    move-result v3

    if-nez v3, :cond_62

    invoke-static {p0, v0, v2}, Lx/xg8h;->xyhq(Lx/xyhq;II)Z

    move-result v3

    if-nez v3, :cond_4d

    goto :goto_62

    :cond_4d
    const/4 v3, 0x0

    iput-object v3, p0, Lx/xyhq;->x3u4:Lx/xuxs;

    iget-object v3, p0, Lx/xyhq;->xz82:Lx/xfi1;

    invoke-virtual {v3}, Lx/xfi1;->x3u4()V

    int-to-byte v3, v0

    iput v3, p0, Lx/xyhq;->xv4z:I

    iput v1, p0, Lx/xyhq;->x1oh:I

    mul-int v2, v2, v0

    iput v2, p0, Lx/xyhq;->x004:I

    const/4 v0, 0x0

    iput v0, p0, Lx/xyhq;->x4qd:I

    return-void

    :cond_62
    :goto_62
    invoke-static {p0}, Lx/xg8h;->xyhq(Lx/xyhq;)V

    :cond_65
    :goto_65
    return-void
.end method

.method private static xvkd(Lx/xyhq;II)V
    .registers 9

    iget-object v0, p0, Lx/xyhq;->x3u4:Lx/x430;

    if-nez v0, :cond_95

    iget-object v0, p0, Lx/xyhq;->x3u4:Lx/x2u2;

    if-eqz v0, :cond_a

    goto/16 :goto_95

    :cond_a
    sget v0, Lx/x2qg;->xyhq:I

    const/16 v1, 0x18

    const/16 v2, 0xc

    if-le v0, v1, :cond_1f

    if-ge p1, v2, :cond_17

    const/16 p1, 0xc

    goto :goto_1f

    :cond_17
    sget v0, Lx/x2qg;->xyhq:I

    sub-int/2addr v0, v2

    if-le p1, v0, :cond_1f

    sget p1, Lx/x2qg;->xyhq:I

    sub-int/2addr p1, v2

    :cond_1f
    :goto_1f
    const/4 v0, 0x0

    if-gez p2, :cond_24

    const/4 p2, 0x0

    goto :goto_31

    :cond_24
    sget v1, Lx/x2qg;->x004:I

    const/4 v3, 0x4

    if-le v1, v3, :cond_31

    sget v1, Lx/x2qg;->x004:I

    sub-int/2addr v1, v3

    if-le p2, v1, :cond_31

    sget p2, Lx/x2qg;->x004:I

    sub-int/2addr p2, v3

    :cond_31
    :goto_31
    iget v1, p0, Lx/xyhq;->xvkd:I

    sub-int v1, p1, v1

    iget v3, p0, Lx/xyhq;->xyhq:I

    sub-int v3, p2, v3

    invoke-static {v1}, Lx/xg8h;->x4qd(I)I

    move-result v4

    const/16 v5, 0x8

    if-gt v4, v5, :cond_4f

    invoke-static {v3}, Lx/xg8h;->x4qd(I)I

    move-result v4

    if-gt v4, v2, :cond_4f

    sget-boolean p2, Lx/xg8h;->x3u4:Z

    if-eqz p2, :cond_4e

    invoke-static {p0, p1}, Lx/xg8h;->x3u4(Lx/xyhq;I)V

    :cond_4e
    return-void

    :cond_4f
    invoke-static {p0, p1, p2, v1, v3}, Lx/xg8h;->x3u4(Lx/xyhq;IIII)Z

    move-result p1

    if-eqz p1, :cond_56

    return-void

    :cond_56
    invoke-static {}, Lx/xg8h;->xv4z()V

    iget-object p1, p0, Lx/xyhq;->x3u4:Lx/xuxs;

    if-nez p1, :cond_95

    iget-object p1, p0, Lx/xyhq;->xz82:Lx/xfi1;

    invoke-virtual {p1}, Lx/xfi1;->size()I

    move-result p1

    if-lez p1, :cond_66

    goto :goto_95

    :cond_66
    iget p1, p0, Lx/xyhq;->x1oh:I

    const/4 p2, 0x3

    if-eq p1, p2, :cond_95

    iget p1, p0, Lx/xyhq;->x1oh:I

    const/16 p2, 0xa

    if-ne p1, p2, :cond_72

    goto :goto_95

    :cond_72
    iget p1, p0, Lx/xyhq;->xvkd:I

    const/16 p2, 0x60

    if-le v1, p2, :cond_7b

    const/16 v1, 0x60

    goto :goto_81

    :cond_7b
    const/16 p2, -0x60

    if-ge v1, p2, :cond_81

    const/16 v1, -0x60

    :cond_81
    :goto_81
    add-int/2addr p1, v1

    iget p2, p0, Lx/xyhq;->xyhq:I

    const/16 v1, 0x120

    if-le v3, v1, :cond_8b

    const/16 v3, 0x120

    goto :goto_91

    :cond_8b
    const/16 v1, -0x120

    if-ge v3, v1, :cond_91

    const/16 v3, -0x120

    :cond_91
    :goto_91
    add-int/2addr p2, v3

    invoke-virtual {p0, p1, p2, v0}, Lx/xyhq;->xvkd(III)V

    :cond_95
    :goto_95
    return-void
.end method

.method private static xvkd(Lx/xyhq;J)V
    .registers 6

    if-eqz p0, :cond_38

    iget v0, p0, Lx/xyhq;->xvkd:I

    iget v1, p0, Lx/xyhq;->xyhq:I

    invoke-static {v0, v1}, Lx/xg8h;->xyhq(II)Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_38

    :cond_d
    iget v0, p0, Lx/xyhq;->xvkd:I

    iget v1, p0, Lx/xyhq;->xyhq:I

    const/4 v2, 0x2

    invoke-static {v0, v1, v2}, Lx/x2qg;->x3u4(III)Z

    move-result v0

    if-nez v0, :cond_19

    return-void

    :cond_19
    iget v0, p0, Lx/xyhq;->xvkd:I

    iget v1, p0, Lx/xyhq;->xyhq:I

    invoke-static {p0, v0, v1}, Lx/xg8h;->xvkd(Lx/xyhq;II)Z

    move-result v0

    if-eqz v0, :cond_2e

    iget v0, p0, Lx/xyhq;->xvkd:I

    iget v1, p0, Lx/xyhq;->xyhq:I

    invoke-static {p0, v0, v1}, Lx/xg8h;->x3u4(Lx/xyhq;II)Z

    move-result v0

    if-eqz v0, :cond_2e

    return-void

    :cond_2e
    iget v0, p0, Lx/xyhq;->xvkd:I

    sput v0, Lx/xg8h;->x102:I

    iget p0, p0, Lx/xyhq;->xyhq:I

    sput p0, Lx/xg8h;->x9io:I

    sput-wide p1, Lx/xg8h;->xa7i:J

    :cond_38
    :goto_38
    return-void
.end method

.method private static xvkd(Lx/xyhq;Lx/xyhq;J)V
    .registers 11

    iget v0, p0, Lx/xyhq;->xvkd:I

    iget v1, p0, Lx/xyhq;->xyhq:I

    iget v2, p1, Lx/xyhq;->xvkd:I

    iget v3, p1, Lx/xyhq;->xyhq:I

    invoke-static {v0, v1, v2, v3}, Lx/xg8h;->x3u4(IIII)I

    move-result v0

    const/16 v1, 0x3c

    const/16 v2, 0x32

    if-lt v0, v1, :cond_16

    invoke-static {p0, p1, v2}, Lx/xg8h;->x3u4(Lx/xyhq;Lx/xyhq;I)V

    return-void

    :cond_16
    sget-wide v0, Lx/xg8h;->x652:J

    sub-long v0, p2, v0

    iget v3, p0, Lx/xyhq;->x652:I

    and-int/lit8 v3, v3, 0x3

    int-to-long v3, v3

    const-wide/16 v5, 0x3e8

    mul-long v3, v3, v5

    const-wide/16 v5, 0x1388

    add-long/2addr v3, v5

    cmp-long v5, v0, v3

    if-gez v5, :cond_2b

    return-void

    :cond_2b
    sput-wide p2, Lx/xg8h;->x652:J

    iget p2, p0, Lx/xyhq;->xvkd:I

    iget p3, p1, Lx/xyhq;->xvkd:I

    if-ge p2, p3, :cond_35

    const/4 p2, 0x1

    goto :goto_36

    :cond_35
    const/4 p2, -0x1

    :goto_36
    iget p3, p1, Lx/xyhq;->xvkd:I

    mul-int/lit8 p2, p2, 0x32

    add-int/2addr p3, p2

    iget p1, p1, Lx/xyhq;->xyhq:I

    invoke-static {p0, p3, p1}, Lx/xg8h;->xvkd(Lx/xyhq;II)V

    return-void
.end method

.method public static xvkd()Z
    .registers 1

    invoke-static {}, Lx/xg8h;->x3u4()Z

    move-result v0

    and-int/lit8 v0, v0, 0x1

    return v0
.end method

.method private static xvkd(B)Z
    .registers 2

    const/4 v0, 0x2

    if-lt p0, v0, :cond_8

    const/4 v0, 0x4

    if-gt p0, v0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public static xvkd(I)Z
    .registers 5

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v0

    iget-object v0, v0, Lx/x15f;->x3u4:Lx/x7cd;

    const/4 v1, 0x0

    if-nez v0, :cond_a

    return v1

    :cond_a
    iget-boolean v2, v0, Lx/x7cd;->x5p9:Z

    const/4 v3, 0x1

    if-nez v2, :cond_15

    const-string p0, "Y\u00eau c\u1ea7u ph\u1ea3i c\u00f3 \u0111\u1ec7 t\u1eed"

    :goto_11
    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return v3

    :cond_15
    iget-byte v2, v0, Lx/x7cd;->x38g:B

    if-eqz v2, :cond_25

    iget-byte p0, v0, Lx/x7cd;->x38g:B

    const/4 v2, 0x4

    if-ne p0, v2, :cond_21

    const-string p0, "Kh\u00f4ng th\u1ec3 th\u1ef1c hi\u1ec7n"

    goto :goto_11

    :cond_21
    sget p0, Lx/x2qg;->xz82:I

    const/16 v2, 0x33

    if-eq p0, v2, :cond_unfuse_block

    const/16 v2, 0x71

    if-eq p0, v2, :cond_unfuse_block

    const/16 v2, 0x81

    if-ne p0, v2, :cond_unfuse_ok

    :cond_unfuse_block
    const-string p0, "Kh\u00f4ng th\u1ec3 t\u00e1ch h\u1ee3p th\u1ec3 trong s\u00e0n \u0111\u1ea5u"

    goto :goto_11

    :cond_unfuse_ok
    invoke-static {v0, v1}, Lx/xg8h;->x3u4(Lx/x7cd;Z)V

    return v3

    :cond_25
    iget v1, v0, Lx/x7cd;->x7pr:I

    if-gtz v1, :cond_2c

    const-string p0, "Y\u00eau c\u1ea7u ph\u1ea3i c\u00f3 \u0111\u1ec7 t\u1eed v\u00e0 \u0111\u1ec7 t\u1eed c\u00f2n s\u1ed1ng"

    goto :goto_11

    :cond_2c
    const/16 v1, 0x399

    if-ne p0, v1, :cond_33

    const/16 p0, 0x8

    goto :goto_3b

    :cond_33
    const/16 v1, 0x71b

    if-ne p0, v1, :cond_3a

    const/16 p0, 0x9

    goto :goto_3b

    :cond_3a
    const/4 p0, 0x6

    :goto_3b
    invoke-static {v0, p0}, Lx/xg8h;->x3u4(Lx/x7cd;B)Z

    return v3
.end method

.method private static xvkd(II)Z
    .registers 4

    sget v0, Lx/xg8h;->xv4z:I

    const/high16 v1, -0x80000000

    if-eq v0, v1, :cond_1a

    sget v0, Lx/xg8h;->xv4z:I

    sub-int/2addr p0, v0

    invoke-static {p0}, Lx/xg8h;->x4qd(I)I

    move-result p0

    const/4 v0, 0x1

    if-gt p0, v0, :cond_1a

    sget p0, Lx/xg8h;->x652:I

    sub-int/2addr p1, p0

    invoke-static {p1}, Lx/xg8h;->x4qd(I)I

    move-result p0

    if-gt p0, v0, :cond_1a

    return v0

    :cond_1a
    const/4 p0, 0x0

    return p0
.end method

.method static xvkd(Lx/x7cd;)Z
    .registers 8

    const/4 v0, 0x1

    if-eqz p0, :cond_5e

    iget-boolean v1, p0, Lx/x7cd;->x5p9:Z

    if-nez v1, :cond_8

    goto :goto_5e

    :cond_8
    iget-byte v1, p0, Lx/x7cd;->xjjj:B

    if-ge v1, v0, :cond_14

    const-string v1, "\u0110\u1ec7 t\u1eed th\u01b0\u1eddng kh\u00f4ng c\u00f3 skill 5"

    :goto_e
    invoke-static {p0, v1}, Lx/xg8h;->xyhq(Lx/x7cd;Ljava/lang/String;)Z

    move-result p0

    and-int/2addr p0, v0

    return p0

    :cond_14
    iget-byte v1, p0, Lx/x7cd;->xmrf:B

    invoke-static {v1}, Lx/xg8h;->x3u4(B)I

    move-result v1

    iget-object v2, p0, Lx/x7cd;->x38g:[I

    const/4 v3, 0x4

    aget v2, v2, v3

    iget-object v4, p0, Lx/x7cd;->xt2k:[I

    aget v4, v4, v3

    if-ltz v1, :cond_5b

    if-gez v4, :cond_28

    goto :goto_5b

    :cond_28
    if-lt v2, v0, :cond_58

    const/4 v5, 0x7

    if-gt v2, v5, :cond_58

    add-int v6, v1, v2

    sub-int/2addr v6, v0

    if-eq v4, v6, :cond_33

    goto :goto_58

    :cond_33
    if-lt v2, v5, :cond_38

    const-string v1, "Skill 5 \u0111\u1ec7 t\u1eed \u0111\u00e3 \u0111\u1ea1t c\u1ea5p t\u1ed1i \u0111a"

    goto :goto_e

    :cond_38
    add-int/2addr v2, v0

    iget-object v4, p0, Lx/x7cd;->x38g:[I

    aput v2, v4, v3

    iget-object v4, p0, Lx/x7cd;->xt2k:[I

    add-int/2addr v1, v2

    sub-int/2addr v1, v0

    aput v1, v4, v3

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v1

    iget-object v1, v1, Lx/x15f;->x3u4:Lx/x7cd;

    if-ne v1, p0, :cond_57

    invoke-static {}, Lx/xyhq;->xyhq()Lx/xyhq;

    move-result-object v1

    invoke-static {p0, v1}, Lx/xg8h;->xvkd(Lx/x7cd;Lx/xyhq;)V

    const-string p0, "C\u00e1m \u01a1n s\u01b0 ph\u1ee5"

    invoke-static {p0}, Lx/xg8h;->x3u4(Ljava/lang/String;)V

    :cond_57
    return v0

    :cond_58
    :goto_58
    const-string v1, "Skill 5 \u0111\u1ec7 t\u1eed kh\u00f4ng h\u1ee3p l\u1ec7"

    goto :goto_e

    :cond_5b
    :goto_5b
    const-string v1, "\u0110\u1ec7 t\u1eed ng\u01b0\u01a1i ch\u01b0a c\u00f3 skill 5"

    goto :goto_e

    :cond_5e
    :goto_5e
    const-string v1, "Ng\u01b0\u01a1i l\u00e0m g\u00ec c\u00f3 \u0111\u1ec7 t\u1eed?"

    goto :goto_e
.end method

.method private static xvkd(Lx/x7cd;I)Z
    .registers 6

    invoke-static {p0, p1}, Lx/xg8h;->x3u4(Lx/x7cd;I)Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return p0

    :cond_8
    invoke-static {p0, p1}, Lx/xg8h;->xvkd(Lx/x7cd;I)J

    move-result-wide v0

    iget-wide v2, p0, Lx/x7cd;->x9jw:J

    sub-long/2addr v2, v0

    iput-wide v2, p0, Lx/x7cd;->x9jw:J

    const/4 v0, 0x1

    if-nez p1, :cond_1b

    iget p1, p0, Lx/x7cd;->xymy:I

    add-int/lit8 p1, p1, 0x14

    iput p1, p0, Lx/x7cd;->xymy:I

    goto :goto_3b

    :cond_1b
    if-ne p1, v0, :cond_24

    iget p1, p0, Lx/x7cd;->xayl:I

    add-int/lit8 p1, p1, 0x14

    iput p1, p0, Lx/x7cd;->xayl:I

    goto :goto_3b

    :cond_24
    const/4 v1, 0x2

    if-ne p1, v1, :cond_2d

    iget p1, p0, Lx/x7cd;->xj6h:I

    add-int/2addr p1, v0

    iput p1, p0, Lx/x7cd;->xj6h:I

    goto :goto_3b

    :cond_2d
    const/4 v1, 0x3

    if-ne p1, v1, :cond_36

    iget p1, p0, Lx/x7cd;->xvyz:I

    add-int/2addr p1, v0

    iput p1, p0, Lx/x7cd;->xvyz:I

    goto :goto_3b

    :cond_36
    iget p1, p0, Lx/x7cd;->x322:I

    add-int/2addr p1, v0

    iput p1, p0, Lx/x7cd;->x322:I

    :goto_3b
    return v0
.end method

.method private static xvkd(Lx/x7cd;Ljava/lang/String;)Z
    .registers 3

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v0

    iget-object v0, v0, Lx/x15f;->x3u4:Lx/x7cd;

    if-ne v0, p0, :cond_b

    invoke-static {p1}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    :cond_b
    const/4 p0, 0x0

    return p0
.end method

.method private static xvkd(Lx/x7cd;Lx/xyhq;J)Z
    .registers 14

    const/4 v0, 0x0

    if-eqz p1, :cond_5c

    iget-object v1, p1, Lx/xyhq;->x3u4:[Lx/xki7;

    if-eqz v1, :cond_5c

    iget-object v1, p1, Lx/xyhq;->x3u4:[Lx/xki7;

    array-length v1, v1

    const/4 v2, 0x4

    if-gt v1, v2, :cond_e

    goto :goto_5c

    :cond_e
    iget-object v1, p1, Lx/xyhq;->x3u4:[Lx/xki7;

    aget-object v5, v1, v2

    if-eqz v5, :cond_5c

    iget-object v1, v5, Lx/xki7;->x3u4:Lx/xfxq;

    if-nez v1, :cond_19

    goto :goto_5c

    :cond_19
    iget-object v1, v5, Lx/xki7;->x3u4:Lx/xfxq;

    iget-byte v1, v1, Lx/xfxq;->x3u4:B

    const/16 v2, 0x18

    if-eq v1, v2, :cond_2a

    const/16 v2, 0x19

    if-eq v1, v2, :cond_2a

    const/16 v2, 0x1a

    if-eq v1, v2, :cond_2a

    return v0

    :cond_2a
    invoke-static {p0, v5, p2, p3}, Lx/xg8h;->x3u4(Lx/x7cd;Lx/xki7;J)Z

    move-result v1

    if-nez v1, :cond_31

    return v0

    :cond_31
    invoke-static {p1}, Lx/xg8h;->x3u4(Lx/xyhq;)Lx/xyhq;

    move-result-object v1

    if-nez v1, :cond_3c

    invoke-static {p1}, Lx/xg8h;->x3u4(Lx/xyhq;)Lx/x9io;

    move-result-object v2

    goto :goto_3d

    :cond_3c
    const/4 v2, 0x0

    :goto_3d
    if-nez v1, :cond_42

    if-nez v2, :cond_42

    return v0

    :cond_42
    if-eqz v1, :cond_47

    iget v0, v1, Lx/xyhq;->xvkd:I

    goto :goto_49

    :cond_47
    iget v0, v2, Lx/x9io;->x1oh:I

    :goto_49
    move v6, v0

    if-eqz v1, :cond_4f

    iget v0, v1, Lx/xyhq;->xyhq:I

    goto :goto_51

    :cond_4f
    iget v0, v2, Lx/x9io;->xv4z:I

    :goto_51
    move-object v3, p0

    move-object v4, p1

    move-wide v8, p2

    move v7, v0

    invoke-static/range {v3 .. v9}, Lx/xg8h;->x3u4(Lx/x7cd;Lx/xyhq;Lx/xki7;IIJ)Z

    move-result p0

    and-int/lit8 p0, p0, 0x1

    return p0

    :cond_5c
    :goto_5c
    return v0
.end method

.method private static xvkd(Lx/x7cd;Lx/xyhq;Lx/xki7;J)Z
    .registers 17

    move-wide v1, p3

    iget-short v3, p2, Lx/xki7;->x3u4:S

    sget-object v4, Lx/x1at;->x3u4:[Lx/x430;

    const/4 v5, 0x0

    if-eqz v4, :cond_7a

    if-ltz v3, :cond_7a

    sget-object v4, Lx/x1at;->x3u4:[Lx/x430;

    array-length v4, v4

    if-ge v3, v4, :cond_7a

    sget-object v4, Lx/x1at;->x3u4:[Lx/x430;

    aget-object v4, v4, v3

    if-nez v4, :cond_16

    goto :goto_7a

    :cond_16
    iget-object v4, p2, Lx/xki7;->x3u4:Lx/xfxq;

    iget v4, v4, Lx/xfxq;->xvkd:I

    const/4 v11, 0x1

    if-ne v4, v11, :cond_2b

    invoke-static {p0}, Lx/xg8h;->x102(Lx/x7cd;)I

    move-result v4

    iget v6, p2, Lx/xki7;->x4qd:I

    mul-int v4, v4, v6

    int-to-long v6, v4

    const-wide/16 v8, 0x64

    div-long/2addr v6, v8

    long-to-int v4, v6

    goto :goto_2d

    :cond_2b
    iget v4, p2, Lx/xki7;->x4qd:I

    :goto_2d
    if-gez v4, :cond_30

    const/4 v4, 0x0

    :cond_30
    iget v6, p0, Lx/x7cd;->xvy0:I

    if-ge v6, v4, :cond_35

    return v5

    :cond_35
    invoke-static {p1}, Lx/xg8h;->xyhq(Lx/xyhq;)V

    const/4 v5, 0x0

    iput-object v5, p1, Lx/xyhq;->x3u4:Lx/x9io;

    iput-object p2, p1, Lx/xyhq;->x3u4:Lx/xki7;

    iget-object v5, p2, Lx/xki7;->x3u4:Lx/xfxq;

    iget-byte v5, v5, Lx/xfxq;->x3u4:B

    iput v5, p1, Lx/xyhq;->x4j7:I

    iget v5, p0, Lx/x7cd;->xvy0:I

    sub-int/2addr v5, v4

    iput v5, p0, Lx/x7cd;->xvy0:I

    iget v4, p0, Lx/x7cd;->x4c3:I

    sub-int/2addr v4, v11

    iput v4, p0, Lx/x7cd;->x4c3:I

    iget v4, p0, Lx/x7cd;->xvy0:I

    int-to-long v4, v4

    iput-wide v4, p1, Lx/xyhq;->xvkd:J

    iget p0, p0, Lx/x7cd;->x4c3:I

    iput p0, p1, Lx/xyhq;->xma4:I

    iput-wide v1, p2, Lx/xki7;->xvkd:J

    sput-wide v1, Lx/xg8h;->x3u4:J

    sget-object p0, Lx/x1at;->x3u4:[Lx/x430;

    aget-object p0, p0, v3

    iget v0, p1, Lx/xyhq;->xvkd:I

    iget v1, p1, Lx/xyhq;->xyhq:I

    const/4 v2, 0x2

    invoke-static {v0, v1, v2}, Lx/x2qg;->x3u4(III)Z

    move-result v0

    xor-int/2addr v0, v11

    invoke-virtual {p1, p0, v0}, Lx/xyhq;->xvkd(Lx/x430;I)V

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v2, 0x1

    move v1, v3

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p1

    invoke-static/range {v0 .. v10}, Lx/xmps;->x3u4(Lx/xyhq;IIIIIIIIII)V

    return v11

    :cond_7a
    :goto_7a
    return v5
.end method

.method private static xvkd(Lx/x9io;)Z
    .registers 4

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    :goto_5
    sget-object v2, Lx/x1at;->xz82:Lx/xfi1;

    invoke-virtual {v2}, Lx/xfi1;->size()I

    move-result v2

    if-lt v1, v2, :cond_e

    return v0

    :cond_e
    sget-object v2, Lx/x1at;->xz82:Lx/xfi1;

    invoke-virtual {v2, v1}, Lx/xfi1;->elementAt(I)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, p0, :cond_18

    const/4 p0, 0x1

    return p0

    :cond_18
    add-int/lit8 v1, v1, 0x1

    goto :goto_5
.end method

.method private static xvkd(Lx/xyhq;)Z
    .registers 3

    if-eqz p0, :cond_16

    invoke-static {p0}, Lx/xm4j;->x004(Lx/xyhq;)Z

    move-result v0

    if-eqz v0, :cond_16

    iget v0, p0, Lx/xyhq;->xvkd:I

    iget p0, p0, Lx/xyhq;->xyhq:I

    const/16 v1, 0x1f4

    invoke-static {v0, p0, v1}, Lx/xg8h;->x3u4(III)Z

    move-result p0

    if-eqz p0, :cond_16

    const/4 p0, 0x1

    return p0

    :cond_16
    const/4 p0, 0x0

    return p0
.end method

.method private static xvkd(Lx/xyhq;II)Z
    .registers 6

    iget v0, p0, Lx/xyhq;->x5e6:I

    const/16 v1, 0x8

    if-lez v0, :cond_9

    iget v0, p0, Lx/xyhq;->x5e6:I

    goto :goto_b

    :cond_9
    const/16 v0, 0x8

    :goto_b
    sub-int/2addr p1, v0

    const/4 v0, 0x1

    sub-int/2addr p1, v0

    add-int/lit8 v2, p2, -0x1

    invoke-static {p1, v2, v1}, Lx/x2qg;->x3u4(III)Z

    move-result v2

    if-nez v2, :cond_2a

    iget v2, p0, Lx/xyhq;->x4f0:I

    if-lez v2, :cond_1f

    iget p0, p0, Lx/xyhq;->x4f0:I

    div-int/lit8 p0, p0, 0x2

    goto :goto_21

    :cond_1f
    const/16 p0, 0xc

    :goto_21
    sub-int/2addr p2, p0

    invoke-static {p1, p2, v1}, Lx/x2qg;->x3u4(III)Z

    move-result p0

    if-nez p0, :cond_2a

    const/4 p0, 0x0

    return p0

    :cond_2a
    return v0
.end method

.method private static xvkd(Lx/xyhq;J)Z
    .registers 17

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    :cond_4
    iget-object v1, p0, Lx/xyhq;->x3u4:Lx/x9io;

    iget-object v2, p0, Lx/xyhq;->x3u4:Lx/xyhq;

    const/4 v3, 0x1

    if-eqz v1, :cond_24

    iget-wide v4, v1, Lx/x9io;->xvkd:J

    const-wide/16 v6, 0x0

    cmp-long v8, v4, v6

    if-lez v8, :cond_24

    iget v4, v1, Lx/x9io;->xaqf:I

    if-eqz v4, :cond_24

    iget v4, v1, Lx/x9io;->xaqf:I

    if-eq v4, v3, :cond_24

    iget-boolean v4, v1, Lx/x9io;->xv4z:Z

    if-nez v4, :cond_24

    iget v2, v1, Lx/x9io;->x1oh:I

    iget v1, v1, Lx/x9io;->xv4z:I

    goto :goto_33

    :cond_24
    if-eqz v2, :cond_e8

    invoke-static {v2}, Lx/xm4j;->xyhq(Lx/xyhq;)Z

    move-result v1

    if-eqz v1, :cond_e8

    iget v1, v2, Lx/xyhq;->xvkd:I

    iget v2, v2, Lx/xyhq;->xyhq:I

    move v13, v2

    move v2, v1

    move v1, v13

    :goto_33
    sget v4, Lx/x2qg;->xyhq:I

    const/16 v5, 0x18

    const/16 v6, 0xc

    if-le v4, v5, :cond_48

    if-ge v2, v6, :cond_40

    const/16 v2, 0xc

    goto :goto_48

    :cond_40
    sget v4, Lx/x2qg;->xyhq:I

    sub-int/2addr v4, v6

    if-le v2, v4, :cond_48

    sget v2, Lx/x2qg;->xyhq:I

    sub-int/2addr v2, v6

    :cond_48
    :goto_48
    if-gez v1, :cond_4c

    const/4 v1, 0x0

    goto :goto_59

    :cond_4c
    sget v4, Lx/x2qg;->x004:I

    const/4 v7, 0x4

    if-le v4, v7, :cond_59

    sget v4, Lx/x2qg;->x004:I

    sub-int/2addr v4, v7

    if-le v1, v4, :cond_59

    sget v1, Lx/x2qg;->x004:I

    sub-int/2addr v1, v7

    :cond_59
    :goto_59
    iget v4, p0, Lx/xyhq;->xvkd:I

    if-gt v4, v2, :cond_5f

    const/4 v4, -0x1

    goto :goto_60

    :cond_5f
    const/4 v4, 0x1

    :goto_60
    const/4 v7, 0x5

    new-array v8, v7, [I

    mul-int/lit8 v9, v4, 0x14

    aput v9, v8, v0

    neg-int v9, v4

    mul-int/lit8 v10, v9, 0x14

    aput v10, v8, v3

    mul-int/lit8 v4, v4, 0x24

    const/4 v10, 0x2

    aput v4, v8, v10

    const/4 v4, 0x3

    mul-int/lit8 v9, v9, 0x24

    aput v9, v8, v4

    invoke-static {v2, v1, v10}, Lx/x2qg;->x3u4(III)Z

    move-result v4

    const/4 v9, 0x0

    :goto_7b
    if-lt v9, v7, :cond_7e

    return v0

    :cond_7e
    aget v11, v8, v9

    add-int/2addr v11, v2

    sget v12, Lx/x2qg;->xyhq:I

    if-le v12, v5, :cond_92

    if-ge v11, v6, :cond_8a

    const/16 v11, 0xc

    goto :goto_92

    :cond_8a
    sget v12, Lx/x2qg;->xyhq:I

    sub-int/2addr v12, v6

    if-le v11, v12, :cond_92

    sget v11, Lx/x2qg;->xyhq:I

    sub-int/2addr v11, v6

    :cond_92
    :goto_92
    invoke-static {v11, v1}, Lx/xg8h;->xyhq(II)Z

    move-result v12

    if-nez v12, :cond_99

    goto :goto_ae

    :cond_99
    if-eqz v4, :cond_a2

    invoke-static {v11, v1, v10}, Lx/x2qg;->x3u4(III)Z

    move-result v12

    if-nez v12, :cond_a2

    goto :goto_ae

    :cond_a2
    invoke-static {p0, v11, v1}, Lx/xg8h;->xvkd(Lx/xyhq;II)Z

    move-result v12

    if-eqz v12, :cond_b1

    invoke-static {p0, v11, v1}, Lx/xg8h;->x3u4(Lx/xyhq;II)Z

    move-result v12

    if-eqz v12, :cond_b1

    :goto_ae
    add-int/lit8 v9, v9, 0x1

    goto :goto_7b

    :cond_b1
    iget v0, p0, Lx/xyhq;->xvkd:I

    iget v2, p0, Lx/xyhq;->xyhq:I

    const/16 v4, 0xa

    invoke-virtual {p0, v0, v2, v4}, Lx/xyhq;->x3u4(III)V

    iput v11, p0, Lx/xyhq;->xvkd:I

    iput v1, p0, Lx/xyhq;->xyhq:I

    iget v0, p0, Lx/xyhq;->xvkd:I

    iput v0, p0, Lx/xyhq;->x9jw:I

    iget v0, p0, Lx/xyhq;->xyhq:I

    iput v0, p0, Lx/xyhq;->xo5j:I

    invoke-static {p0}, Lx/xg8h;->xyhq(Lx/xyhq;)V

    iget v0, p0, Lx/xyhq;->xvkd:I

    sput v0, Lx/xg8h;->x4qd:I

    iget v0, p0, Lx/xyhq;->xyhq:I

    sput v0, Lx/xg8h;->xz82:I

    sput-wide p1, Lx/xg8h;->xaqf:J

    iget v0, p0, Lx/xyhq;->xvkd:I

    iget v1, p0, Lx/xyhq;->xyhq:I

    invoke-static {v0, v1, v10}, Lx/x2qg;->x3u4(III)Z

    move-result v0

    if-eqz v0, :cond_e7

    iget v0, p0, Lx/xyhq;->xvkd:I

    sput v0, Lx/xg8h;->x102:I

    iget p0, p0, Lx/xyhq;->xyhq:I

    sput p0, Lx/xg8h;->x9io:I

    sput-wide p1, Lx/xg8h;->xa7i:J

    :cond_e7
    return v3

    :cond_e8
    return v0
.end method

.method private static xvkd(Lx/xyhq;Lx/xyhq;J)Z
    .registers 15

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    :cond_4
    iget-object v1, p0, Lx/xyhq;->x3u4:Lx/x9io;

    if-eqz v1, :cond_c3

    iget-wide v2, v1, Lx/x9io;->xvkd:J

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-lez v6, :cond_c3

    iget v2, v1, Lx/x9io;->xaqf:I

    if-eqz v2, :cond_c3

    iget v2, v1, Lx/x9io;->xaqf:I

    const/4 v3, 0x1

    if-eq v2, v3, :cond_c3

    iget-boolean v2, v1, Lx/x9io;->xv4z:Z

    if-nez v2, :cond_c3

    invoke-static {v1}, Lx/xm4j;->xvkd(Lx/x9io;)Z

    move-result v2

    if-nez v2, :cond_25

    goto/16 :goto_c3

    :cond_25
    sget-byte v2, Lx/x2qg;->x3u4:B

    if-lez v2, :cond_2c

    sget-byte v2, Lx/x2qg;->x3u4:B

    goto :goto_2e

    :cond_2c
    const/16 v2, 0x18

    :goto_2e
    iget v6, p0, Lx/xyhq;->xvkd:I

    div-int/2addr v6, v2

    iget v7, p0, Lx/xyhq;->xyhq:I

    div-int/2addr v7, v2

    iget v2, p0, Lx/xyhq;->xvkd:I

    iget v8, p0, Lx/xyhq;->xyhq:I

    iget v9, v1, Lx/x9io;->x1oh:I

    iget v10, v1, Lx/x9io;->xv4z:I

    invoke-static {v2, v8, v9, v10}, Lx/xg8h;->x3u4(IIII)I

    move-result v2

    sget-object v8, Lx/xg8h;->x3u4:Lx/x9io;

    if-ne v8, v1, :cond_bc

    invoke-static {v6, v7}, Lx/xg8h;->xvkd(II)Z

    move-result v8

    if-nez v8, :cond_4c

    goto/16 :goto_bc

    :cond_4c
    sget v6, Lx/xg8h;->xaqf:I

    const v7, 0x7fffffff

    if-eq v6, v7, :cond_b5

    add-int/lit8 v6, v2, 0xc

    sget v7, Lx/xg8h;->xaqf:I

    if-ge v6, v7, :cond_5a

    goto :goto_b5

    :cond_5a
    sget-byte v6, Lx/xg8h;->x3u4:B

    if-nez v6, :cond_61

    const-wide/16 v6, 0xbb8

    goto :goto_63

    :cond_61
    const-wide/16 v6, 0x898

    :goto_63
    sget-wide v8, Lx/xg8h;->x9io:J

    cmp-long v10, v8, v4

    if-nez v10, :cond_6c

    sput-wide p2, Lx/xg8h;->x9io:J

    return v0

    :cond_6c
    sget-wide v8, Lx/xg8h;->x9io:J

    sub-long v8, p2, v8

    cmp-long v10, v8, v6

    if-gez v10, :cond_75

    return v0

    :cond_75
    sget-byte v0, Lx/xg8h;->x3u4:B

    if-nez v0, :cond_96

    invoke-static {p0}, Lx/xg8h;->xyhq(Lx/xyhq;)V

    iget p1, p0, Lx/xyhq;->xvkd:I

    iget v0, v1, Lx/x9io;->x1oh:I

    if-gt p1, v0, :cond_84

    const/4 p1, -0x1

    goto :goto_85

    :cond_84
    const/4 p1, 0x1

    :goto_85
    iget v0, v1, Lx/x9io;->x1oh:I

    mul-int/lit8 p1, p1, 0x12

    add-int/2addr v0, p1

    iget p1, v1, Lx/x9io;->xv4z:I

    invoke-static {p0, v0, p1}, Lx/xg8h;->xvkd(Lx/xyhq;II)V

    sput-byte v3, Lx/xg8h;->x3u4:B

    sput-wide p2, Lx/xg8h;->x9io:J

    sput v2, Lx/xg8h;->xaqf:I

    return v3

    :cond_96
    invoke-static {p0, p2, p3}, Lx/xg8h;->xvkd(Lx/xyhq;J)Z

    move-result v0

    const/high16 v1, -0x80000000

    if-eqz v0, :cond_a8

    invoke-static {}, Lx/xg8h;->x1oh()V

    sput-wide v4, Lx/xg8h;->x102:J

    sput v1, Lx/xg8h;->x1oh:I

    sput v1, Lx/xg8h;->x9xs:I

    return v3

    :cond_a8
    invoke-static {p0, p1, p2, p3}, Lx/xg8h;->x3u4(Lx/xyhq;Lx/xyhq;J)V

    invoke-static {}, Lx/xg8h;->x1oh()V

    sput-wide v4, Lx/xg8h;->x102:J

    sput v1, Lx/xg8h;->x1oh:I

    sput v1, Lx/xg8h;->x9xs:I

    return v3

    :cond_b5
    :goto_b5
    sput v2, Lx/xg8h;->xaqf:I

    sput-wide p2, Lx/xg8h;->x9io:J

    sput-byte v0, Lx/xg8h;->x3u4:B

    return v0

    :cond_bc
    :goto_bc
    sput-object v1, Lx/xg8h;->x3u4:Lx/x9io;

    sput v6, Lx/xg8h;->xv4z:I

    sput v7, Lx/xg8h;->x652:I

    goto :goto_b5

    :cond_c3
    :goto_c3
    invoke-static {}, Lx/xg8h;->x1oh()V

    return v0
.end method

.method public static xvkd([B)Z
    .registers 3

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object p0

    iget-object p0, p0, Lx/x15f;->x3u4:Lx/x7cd;

    const/4 v0, 0x1

    if-eqz p0, :cond_18

    iget-boolean v1, p0, Lx/x7cd;->x5p9:Z

    if-nez v1, :cond_e

    goto :goto_18

    :cond_e
    invoke-static {p0}, Lx/xg8h;->xaqf(Lx/x7cd;)V

    invoke-static {p0}, Lx/xg8h;->xvkd(Lx/x7cd;)Lx/xyhq;

    invoke-static {p0}, Lx/xg8h;->x102(Lx/x7cd;)V

    return v0

    :cond_18
    :goto_18
    invoke-static {}, Lx/xyhq;->x3u4()Lx/xyhq;

    move-result-object p0

    const/4 v1, 0x0

    iput-boolean v1, p0, Lx/xyhq;->x4f0:Z

    return v0
.end method

.method private static xyhq(I)I
    .registers 3

    const/16 v0, 0x64

    invoke-static {v0}, Lx/xg8h;->x004(I)I

    move-result v0

    const/4 v1, 0x1

    if-ne p0, v1, :cond_19

    const/16 p0, 0x21

    if-ge v0, p0, :cond_f

    const/4 p0, 0x7

    goto :goto_18

    :cond_f
    const/16 p0, 0x42

    if-ge v0, p0, :cond_16

    const/16 p0, 0x15

    goto :goto_18

    :cond_16
    const/16 p0, 0x23

    :goto_18
    return p0

    :cond_19
    const/4 v1, 0x2

    if-ne p0, v1, :cond_2d

    const/16 p0, 0x1e

    if-ge v0, p0, :cond_23

    const/16 p0, 0x2a

    goto :goto_2c

    :cond_23
    const/16 p0, 0x46

    if-ge v0, p0, :cond_2a

    const/16 p0, 0x38

    goto :goto_2c

    :cond_2a
    const/16 p0, 0x3f

    :goto_2c
    return p0

    :cond_2d
    const/16 p0, 0xa

    if-ge v0, p0, :cond_34

    const/16 p0, 0x5b

    goto :goto_3d

    :cond_34
    const/16 p0, 0x50

    if-ge v0, p0, :cond_3b

    const/16 p0, 0x54

    goto :goto_3d

    :cond_3b
    const/16 p0, 0x79

    :goto_3d
    return p0
.end method

.method static xyhq(Lx/x7cd;)I
    .registers 1

    invoke-static {p0}, Lx/xg8h;->x9io(Lx/x7cd;)I

    move-result p0

    return p0
.end method

.method private static xyhq(Lx/x7cd;I)I
    .registers 6

    invoke-static {p1}, Lx/xg8h;->x3u4(I)I

    move-result p1

    const/4 v0, 0x4

    new-array v0, v0, [I

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_9
    const/4 v3, 0x5

    if-lt v1, v3, :cond_17

    if-nez v2, :cond_10

    const/4 p0, -0x1

    goto :goto_16

    :cond_10
    invoke-static {v2}, Lx/xg8h;->x004(I)I

    move-result p0

    aget p0, v0, p0

    :goto_16
    return p0

    :cond_17
    if-eq v1, p1, :cond_24

    invoke-static {p0, v1}, Lx/xg8h;->x3u4(Lx/x7cd;I)Z

    move-result v3

    if-eqz v3, :cond_24

    add-int/lit8 v3, v2, 0x1

    aput v1, v0, v2

    move v2, v3

    :cond_24
    add-int/lit8 v1, v1, 0x1

    goto :goto_9
.end method

.method public static xyhq()V
    .registers 17

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v0

    iget-object v1, v0, Lx/x15f;->x3u4:Lx/x7cd;

    const/4 v0, 0x0

    if-nez v1, :cond_10

    invoke-static {}, Lx/xyhq;->x3u4()Lx/xyhq;

    move-result-object v1

    iput-boolean v0, v1, Lx/xyhq;->x4f0:Z

    return-void

    :cond_10
    invoke-static {}, Lx/xyhq;->x3u4()Lx/xyhq;

    move-result-object v2

    iget-boolean v3, v1, Lx/x7cd;->x5p9:Z

    iput-boolean v3, v2, Lx/xyhq;->x4f0:Z

    iget-boolean v2, v1, Lx/x7cd;->x5p9:Z

    if-nez v2, :cond_1d

    return-void

    :cond_1d
    invoke-static {v1}, Lx/xg8h;->xaqf(Lx/x7cd;)V

    invoke-static {}, Lx/x92o;->x3u4()J

    move-result-wide v5

    iget-wide v2, v1, Lx/x7cd;->xo5j:J

    const-wide/16 v7, 0x0

    cmp-long v4, v2, v7

    if-lez v4, :cond_3e

    iget-wide v2, v1, Lx/x7cd;->xo5j:J

    cmp-long v4, v2, v5

    if-gtz v4, :cond_3e

    iput-wide v7, v1, Lx/x7cd;->xo5j:J

    invoke-static {v1}, Lx/xg8h;->x3u4(Lx/x7cd;)V

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v2

    invoke-virtual {v2}, Lx/x15f;->xyhq()V

    :cond_3e
    invoke-static {}, Lx/xyhq;->xyhq()Lx/xyhq;

    move-result-object v2

    invoke-static {v2, v5, v6}, Lx/xg8h;->x3u4(Lx/xyhq;J)V

    invoke-static {v1, v5, v6}, Lx/xg8h;->x3u4(Lx/x7cd;J)Z

    move-result v2

    iget-byte v3, v1, Lx/x7cd;->x38g:B

    const/4 v4, 0x1

    if-eqz v3, :cond_8b

    iget-byte v0, v1, Lx/x7cd;->x38g:B

    const/4 v3, 0x4

    if-ne v0, v3, :cond_67

    iget-wide v5, v1, Lx/x7cd;->xjjh:J

    cmp-long v0, v5, v7

    if-lez v0, :cond_67

    invoke-static {}, Lx/x92o;->x3u4()J

    move-result-wide v5

    iget-wide v7, v1, Lx/x7cd;->xjjh:J

    cmp-long v0, v5, v7

    if-ltz v0, :cond_67

    invoke-static {v1, v4}, Lx/xg8h;->x3u4(Lx/x7cd;Z)V

    return-void

    :cond_67
    iput-byte v3, v1, Lx/x7cd;->xt2k:B

    invoke-static {}, Lx/xyhq;->xyhq()Lx/xyhq;

    move-result-object v0

    iput-byte v3, v0, Lx/xyhq;->x3u4:B

    iget v3, v1, Lx/x7cd;->x7pr:I

    int-to-long v5, v3

    iput-wide v5, v0, Lx/xyhq;->xyhq:J

    iget v3, v1, Lx/x7cd;->xvy0:I

    int-to-long v5, v3

    iput-wide v5, v0, Lx/xyhq;->xvkd:J

    invoke-static {}, Lx/xyhq;->x3u4()Lx/xyhq;

    move-result-object v0

    iput-boolean v4, v0, Lx/xyhq;->x004:Z

    invoke-static {}, Lx/xg8h;->x652()V

    invoke-static {v1}, Lx/xg8h;->xv4z(Lx/x7cd;)V

    if-eqz v2, :cond_8a

    invoke-static {v1, v4}, Lx/x6gh;->x3u4(Lx/x7cd;Z)V

    :cond_8a
    return-void

    :cond_8b
    invoke-static {v1}, Lx/xg8h;->xv4z(Lx/x7cd;)V

    invoke-static {v1}, Lx/xg8h;->x652(Lx/x7cd;)V

    invoke-static {}, Lx/x92o;->x3u4()J

    move-result-wide v2

    invoke-static {v1, v2, v3}, Lx/xg8h;->xvkd(Lx/x7cd;J)V

    iget v2, v1, Lx/x7cd;->x7pr:I

    const/4 v3, 0x3

    if-gtz v2, :cond_a3

    invoke-static {}, Lx/xyhq;->xyhq()Lx/xyhq;

    move-result-object v2

    iput-byte v3, v2, Lx/xyhq;->x3u4:B

    :cond_a3
    iget v2, v1, Lx/x7cd;->x7pr:I

    const/4 v9, 0x0

    if-gtz v2, :cond_10f

    invoke-static {}, Lx/x92o;->x3u4()J

    move-result-wide v2

    sget-wide v4, Lx/xg8h;->x5p9:J

    const-wide/16 v10, 0x2710

    cmp-long v6, v4, v7

    if-nez v6, :cond_ba

    const-wide/16 v4, 0x4e20

    add-long/2addr v4, v2

    add-long/2addr v4, v10

    sput-wide v4, Lx/xg8h;->x5p9:J

    :cond_ba
    sget-wide v4, Lx/xg8h;->x5p9:J

    sub-long/2addr v4, v10

    cmp-long v6, v2, v4

    if-gez v6, :cond_c2

    return-void

    :cond_c2
    invoke-static {}, Lx/xg8h;->x652()V

    sget-wide v4, Lx/xg8h;->x5p9:J

    cmp-long v6, v2, v4

    if-gez v6, :cond_cc

    return-void

    :cond_cc
    sput-wide v7, Lx/xg8h;->x5p9:J

    iget v2, v1, Lx/x7cd;->xymy:I

    iput v2, v1, Lx/x7cd;->x7pr:I

    iget v2, v1, Lx/x7cd;->xayl:I

    iput v2, v1, Lx/x7cd;->xvy0:I

    invoke-static {}, Lx/xyhq;->xyhq()Lx/xyhq;

    move-result-object v2

    invoke-static {}, Lx/xyhq;->x3u4()Lx/xyhq;

    move-result-object v3

    iget v4, v3, Lx/xyhq;->xvkd:I

    iput v4, v2, Lx/xyhq;->xvkd:I

    iget v3, v3, Lx/xyhq;->xyhq:I

    iput v3, v2, Lx/xyhq;->xyhq:I

    iget v3, v2, Lx/xyhq;->xvkd:I

    iput v3, v2, Lx/xyhq;->x9jw:I

    iget v3, v2, Lx/xyhq;->xyhq:I

    iput v3, v2, Lx/xyhq;->xo5j:I

    iput-object v9, v2, Lx/xyhq;->x3u4:Lx/xuxs;

    iget-object v3, v2, Lx/xyhq;->xz82:Lx/xfi1;

    invoke-virtual {v3}, Lx/xfi1;->x3u4()V

    iput v0, v2, Lx/xyhq;->x4qd:I

    iput v0, v2, Lx/xyhq;->x004:I

    invoke-static {v1}, Lx/xg8h;->xvkd(Lx/x7cd;)Lx/xyhq;

    invoke-virtual {v2}, Lx/xyhq;->x38g()V

    iget v0, v1, Lx/x7cd;->x7pr:I

    int-to-long v3, v0

    iput-wide v3, v2, Lx/xyhq;->xyhq:J

    iget v0, v1, Lx/x7cd;->xvy0:I

    int-to-long v0, v0

    iput-wide v0, v2, Lx/xyhq;->xvkd:J

    const-string v0, "S\u01b0 ph\u1ee5 \u01a1i, con \u0111\u00e2y n\u00e8!"

    invoke-static {v0}, Lx/xg8h;->x3u4(Ljava/lang/String;)V

    return-void

    :cond_10f
    iget-byte v2, v1, Lx/x7cd;->xt2k:B

    if-ne v2, v3, :cond_117

    invoke-static {}, Lx/xg8h;->x652()V

    return-void

    :cond_117
    sget v2, Lx/x2qg;->xz82:I

    invoke-static {v2}, Lx/xg8h;->x9xs(I)Z

    move-result v2

    if-eqz v2, :cond_123

    invoke-static {}, Lx/xg8h;->x652()V

    return-void

    :cond_123
    invoke-static {v1}, Lx/xg8h;->x3u4(Lx/x7cd;)Lx/xyhq;

    move-result-object v2

    invoke-static {}, Lx/xyhq;->x3u4()Lx/xyhq;

    move-result-object v3

    invoke-static {v1, v2, v5, v6}, Lx/xg8h;->xvkd(Lx/x7cd;Lx/xyhq;J)V

    invoke-static {v1, v5, v6}, Lx/xg8h;->xyhq(Lx/x7cd;J)V

    invoke-static {v1, v2, v5, v6}, Lx/xg8h;->xyhq(Lx/x7cd;Lx/xyhq;J)V

    invoke-static {v1, v2}, Lx/xg8h;->xyhq(Lx/x7cd;Lx/xyhq;)V

    invoke-static {v1, v2}, Lx/xg8h;->x004(Lx/x7cd;Lx/xyhq;)V

    invoke-static {v5, v6}, Lx/xg8h;->xyhq(J)V

    if-eqz v3, :cond_pet_master_alive

    iget-boolean v7, v3, Lx/xyhq;->xh52:Z

    if-nez v7, :cond_pet_master_dead

    iget v7, v3, Lx/xyhq;->x1oh:I

    const/4 v8, 0x5

    if-eq v7, v8, :cond_pet_master_dead

    iget-wide v7, v3, Lx/xyhq;->xyhq:J

    const-wide/16 v10, 0x0

    cmp-long v12, v7, v10

    if-gtz v12, :cond_pet_master_alive

    :cond_pet_master_dead
    const/4 v7, 0x0

    iput-object v7, v2, Lx/xyhq;->x3u4:Lx/x9io;

    iput-object v7, v2, Lx/xyhq;->x3u4:Lx/xyhq;

    return-void

    :cond_pet_master_alive
    invoke-static {v1, v2, v5, v6}, Lx/xg8h;->x3u4(Lx/x7cd;Lx/xyhq;J)V

    sget v7, Lx/xg8h;->xira:I

    if-ltz v7, :cond_145

    return-void

    :cond_145
    iget-boolean v7, v2, Lx/xyhq;->xrin:Z

    if-nez v7, :cond_2bd

    iget v7, v2, Lx/xyhq;->x1k0:I

    if-nez v7, :cond_2bd

    iget-boolean v7, v2, Lx/xyhq;->xfi1:Z

    if-nez v7, :cond_2bd

    iget-boolean v7, v2, Lx/xyhq;->x5p9:Z

    if-eqz v7, :cond_157

    goto/16 :goto_2bd

    :cond_157
    invoke-static {v1, v2, v5, v6, v0}, Lx/xg8h;->x3u4(Lx/x7cd;Lx/xyhq;JZ)Z

    invoke-static {v1, v2, v3}, Lx/xg8h;->x3u4(Lx/x7cd;Lx/xyhq;Lx/xyhq;)Z

    move-result v7

    if-eqz v7, :cond_161

    return-void

    :cond_161
    invoke-static {v2, v3, v5, v6}, Lx/xg8h;->x3u4(Lx/xyhq;Lx/xyhq;J)Z

    move-result v7

    if-eqz v7, :cond_168

    return-void

    :cond_168
    iget-object v7, v2, Lx/xyhq;->x3u4:Lx/x430;

    if-nez v7, :cond_2bc

    iget-object v7, v2, Lx/xyhq;->x3u4:Lx/x2u2;

    if-eqz v7, :cond_172

    goto/16 :goto_2bc

    :cond_172
    invoke-static {v2}, Lx/xg8h;->xvkd(Lx/xyhq;)V

    iget v7, v2, Lx/xyhq;->xvkd:I

    iget v8, v2, Lx/xyhq;->xyhq:I

    iget v10, v3, Lx/xyhq;->xvkd:I

    iget v11, v3, Lx/xyhq;->xyhq:I

    invoke-static {v7, v8, v10, v11}, Lx/xg8h;->x3u4(IIII)I

    move-result v7

    iget-byte v8, v1, Lx/x7cd;->xt2k:B

    const/4 v10, 0x2

    if-ne v8, v10, :cond_18e

    invoke-static {v2}, Lx/xg8h;->xyhq(Lx/xyhq;)Z

    move-result v8

    if-eqz v8, :cond_18e

    const/4 v8, 0x1

    goto :goto_18f

    :cond_18e
    const/4 v8, 0x0

    :goto_18f
    iget-byte v11, v1, Lx/x7cd;->xt2k:B

    const/16 v12, 0x28

    const/16 v13, 0x1f4

    if-ne v11, v4, :cond_199

    if-gt v7, v13, :cond_1a3

    :cond_199
    iget-byte v11, v1, Lx/x7cd;->xt2k:B

    if-ne v11, v10, :cond_1af

    if-eqz v8, :cond_1a1

    const/16 v13, 0x5dc

    :cond_1a1
    if-le v7, v13, :cond_1af

    :cond_1a3
    iput-object v9, v2, Lx/xyhq;->x3u4:Lx/x9io;

    iget-byte v0, v1, Lx/x7cd;->xt2k:B

    if-ne v0, v10, :cond_1ab

    sput-object v9, Lx/xg8h;->x004:Lx/x9io;

    :cond_1ab
    invoke-static {v2, v3, v12}, Lx/xg8h;->x3u4(Lx/xyhq;Lx/xyhq;I)V

    return-void

    :cond_1af
    iget-byte v7, v1, Lx/x7cd;->xt2k:B

    if-eq v7, v4, :cond_1b7

    iget-byte v7, v1, Lx/x7cd;->xt2k:B

    if-ne v7, v10, :cond_1be

    :cond_1b7
    invoke-static {v1, v2, v5, v6}, Lx/xg8h;->x3u4(Lx/x7cd;Lx/xyhq;J)Z

    move-result v7

    if-eqz v7, :cond_1be

    return-void

    :cond_1be
    iget-byte v7, v1, Lx/x7cd;->xt2k:B

    if-eq v7, v4, :cond_1c6

    iget-byte v7, v1, Lx/x7cd;->xt2k:B

    if-ne v7, v10, :cond_1cd

    :cond_1c6
    invoke-static {v1, v2, v5, v6}, Lx/xg8h;->xvkd(Lx/x7cd;Lx/xyhq;J)Z

    move-result v7

    if-eqz v7, :cond_1cd

    return-void

    :cond_1cd
    move-object v7, v3

    invoke-static {v1, v2}, Lx/xg8h;->x3u4(Lx/x7cd;Lx/xyhq;)Lx/xyhq;

    move-result-object v3

    invoke-static {v1, v2}, Lx/xg8h;->x3u4(Lx/x7cd;Lx/xyhq;)Lx/x9io;

    move-result-object v8

    const/16 v11, 0x32

    if-eqz v3, :cond_23c

    if-eqz v8, :cond_1f6

    iget v13, v2, Lx/xyhq;->xvkd:I

    iget v14, v2, Lx/xyhq;->xyhq:I

    iget v15, v3, Lx/xyhq;->xvkd:I

    iget v0, v3, Lx/xyhq;->xyhq:I

    invoke-static {v13, v14, v15, v0}, Lx/xg8h;->x3u4(IIII)I

    move-result v0

    iget v13, v2, Lx/xyhq;->xvkd:I

    iget v14, v2, Lx/xyhq;->xyhq:I

    iget v15, v8, Lx/x9io;->x1oh:I

    iget v12, v8, Lx/x9io;->xv4z:I

    invoke-static {v13, v14, v15, v12}, Lx/xg8h;->x3u4(IIII)I

    move-result v12

    if-gt v0, v12, :cond_23c

    :cond_1f6
    iput-object v9, v2, Lx/xyhq;->x3u4:Lx/x9io;

    iget v0, v2, Lx/xyhq;->xvkd:I

    iget v7, v2, Lx/xyhq;->xyhq:I

    iget v8, v3, Lx/xyhq;->xvkd:I

    iget v9, v3, Lx/xyhq;->xyhq:I

    invoke-static {v0, v7, v8, v9}, Lx/xg8h;->x3u4(IIII)I

    move-result v0

    invoke-static {v2, v0, v5, v6}, Lx/xg8h;->x3u4(Lx/xyhq;IJ)Lx/xki7;

    move-result-object v7

    if-eqz v7, :cond_21c

    iget-object v8, v2, Lx/xyhq;->x3u4:[Lx/xki7;

    if-eqz v8, :cond_21c

    iget-object v8, v2, Lx/xyhq;->x3u4:[Lx/xki7;

    array-length v8, v8

    if-le v8, v4, :cond_21c

    iget-object v8, v2, Lx/xyhq;->x3u4:[Lx/xki7;

    aget-object v8, v8, v4

    if-ne v7, v8, :cond_21c

    const/16 v16, 0x1

    goto :goto_21e

    :cond_21c
    const/16 v16, 0x0

    :goto_21e
    if-le v0, v11, :cond_22a

    if-nez v16, :cond_22a

    iget v0, v3, Lx/xyhq;->xvkd:I

    iget v1, v3, Lx/xyhq;->xyhq:I

    invoke-static {v2, v0, v1}, Lx/xg8h;->xvkd(Lx/xyhq;II)V

    return-void

    :cond_22a
    if-nez v16, :cond_237

    iget v4, v3, Lx/xyhq;->xvkd:I

    iget v8, v3, Lx/xyhq;->xyhq:I

    invoke-static {v2, v4, v8, v0}, Lx/xg8h;->x3u4(Lx/xyhq;III)Z

    move-result v0

    if-eqz v0, :cond_237

    return-void

    :cond_237
    move-object v4, v7

    invoke-static/range {v1 .. v6}, Lx/xg8h;->x3u4(Lx/x7cd;Lx/xyhq;Lx/xyhq;Lx/xki7;J)V

    return-void

    :cond_23c
    if-nez v8, :cond_272

    iput-object v9, v2, Lx/xyhq;->x3u4:Lx/x9io;

    iput-object v9, v2, Lx/xyhq;->x3u4:Lx/xyhq;

    iput-object v9, v2, Lx/xyhq;->x3u4:[Lx/xyhq;

    iget-byte v0, v1, Lx/x7cd;->xt2k:B

    if-eq v0, v4, :cond_250

    iget-byte v0, v1, Lx/x7cd;->xt2k:B

    if-ne v0, v10, :cond_24d

    goto :goto_250

    :cond_24d
    const/16 v12, 0x32

    goto :goto_252

    :cond_250
    :goto_250
    const/16 v12, 0x28

    :goto_252
    iget v0, v2, Lx/xyhq;->xvkd:I

    iget v3, v2, Lx/xyhq;->xyhq:I

    iget v4, v7, Lx/xyhq;->xvkd:I

    iget v8, v7, Lx/xyhq;->xyhq:I

    invoke-static {v0, v3, v4, v8}, Lx/xg8h;->x3u4(IIII)I

    move-result v0

    const/16 v3, 0x3c

    if-lt v0, v3, :cond_266

    invoke-static {v2, v7, v12}, Lx/xg8h;->x3u4(Lx/xyhq;Lx/xyhq;I)V

    goto :goto_271

    :cond_266
    iget-byte v0, v1, Lx/x7cd;->xt2k:B

    if-nez v0, :cond_26e

    invoke-static {v2, v7, v11}, Lx/xg8h;->x3u4(Lx/xyhq;Lx/xyhq;I)V

    goto :goto_271

    :cond_26e
    invoke-static {v2, v7, v5, v6}, Lx/xg8h;->xvkd(Lx/xyhq;Lx/xyhq;J)V

    :goto_271
    return-void

    :cond_272
    iput-object v9, v2, Lx/xyhq;->x3u4:Lx/xyhq;

    iput-object v9, v2, Lx/xyhq;->x3u4:[Lx/xyhq;

    iput-object v8, v2, Lx/xyhq;->x3u4:Lx/x9io;

    iget v0, v2, Lx/xyhq;->xvkd:I

    iget v3, v2, Lx/xyhq;->xyhq:I

    iget v7, v8, Lx/x9io;->x1oh:I

    iget v9, v8, Lx/x9io;->xv4z:I

    invoke-static {v0, v3, v7, v9}, Lx/xg8h;->x3u4(IIII)I

    move-result v0

    invoke-static {v2, v0, v5, v6}, Lx/xg8h;->x3u4(Lx/xyhq;IJ)Lx/xki7;

    move-result-object v3

    if-eqz v3, :cond_29c

    iget-object v7, v2, Lx/xyhq;->x3u4:[Lx/xki7;

    if-eqz v7, :cond_29c

    iget-object v7, v2, Lx/xyhq;->x3u4:[Lx/xki7;

    array-length v7, v7

    if-le v7, v4, :cond_29c

    iget-object v7, v2, Lx/xyhq;->x3u4:[Lx/xki7;

    aget-object v7, v7, v4

    if-ne v3, v7, :cond_29c

    const/16 v16, 0x1

    goto :goto_29e

    :cond_29c
    const/16 v16, 0x0

    :goto_29e
    if-le v0, v11, :cond_2aa

    if-nez v16, :cond_2aa

    iget v0, v8, Lx/x9io;->x1oh:I

    iget v1, v8, Lx/x9io;->xv4z:I

    invoke-static {v2, v0, v1}, Lx/xg8h;->xvkd(Lx/xyhq;II)V

    return-void

    :cond_2aa
    if-nez v16, :cond_2b7

    iget v4, v8, Lx/x9io;->x1oh:I

    iget v7, v8, Lx/x9io;->xv4z:I

    invoke-static {v2, v4, v7, v0}, Lx/xg8h;->x3u4(Lx/xyhq;III)Z

    move-result v0

    if-eqz v0, :cond_2b7

    return-void

    :cond_2b7
    move-object v4, v3

    move-object v3, v8

    invoke-static/range {v1 .. v6}, Lx/xg8h;->x3u4(Lx/x7cd;Lx/xyhq;Lx/x9io;Lx/xki7;J)V

    :cond_2bc
    :goto_2bc
    return-void

    :cond_2bd
    :goto_2bd
    invoke-static {}, Lx/xg8h;->x004()V

    invoke-static {v2}, Lx/xg8h;->xyhq(Lx/xyhq;)V

    iput-object v9, v2, Lx/xyhq;->x3u4:Lx/x9io;

    iput-object v9, v2, Lx/xyhq;->x3u4:Lx/xyhq;

    iput-object v9, v2, Lx/xyhq;->x3u4:[Lx/xyhq;

    return-void
.end method

.method private static xyhq(I)V
    .registers 7

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v0

    iget-object v0, v0, Lx/x15f;->x3u4:Lx/x7cd;

    const-string v1, "Kh\u00f4ng th\u1ec3 th\u1ef1c hi\u1ec7n"

    if-eqz v0, :cond_52

    iget-boolean v2, v0, Lx/x7cd;->x5p9:Z

    if-eqz v2, :cond_52

    if-ltz p0, :cond_52

    iget-object v2, v0, Lx/x7cd;->xvkd:[Lx/xe73;

    array-length v2, v2

    if-lt p0, v2, :cond_16

    goto :goto_52

    :cond_16
    iget-object v0, v0, Lx/x7cd;->xvkd:[Lx/xe73;

    aget-object v0, v0, p0

    if-eqz v0, :cond_4e

    invoke-virtual {v0}, Lx/xe73;->x3u4()Z

    move-result v2

    if-nez v2, :cond_4e

    iget v0, v0, Lx/xe73;->x3u4:I

    const/16 v2, 0x191

    if-eq v0, v2, :cond_29

    goto :goto_4e

    :cond_29
    sput p0, Lx/xg8h;->x3u4:I

    const-string p0, "B\u1ea1n ch\u1eafc ch\u1eafn mu\u1ed1n d\u00f9ng \u0110\u1ed5i \u0111\u1ec7 t\u1eed?"

    invoke-static {p0}, Lx/xg8h;->x3u4(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Lx/xav5;

    sget-object v1, Lx/x37m;->xymy:Ljava/lang/String;

    sget-object v2, Lx/xg8h;->x3u4:Lx/xg8h;

    const v3, 0x9ca5

    const/4 v4, 0x0

    invoke-direct {v0, v1, v2, v3, v4}, Lx/xav5;-><init>(Ljava/lang/String;Lx/x5j3;ILjava/lang/Object;)V

    new-instance v1, Lx/xav5;

    sget-object v2, Lx/x37m;->xayl:Ljava/lang/String;

    sget-object v3, Lx/xg8h;->x3u4:Lx/xg8h;

    const v5, 0x9ca6

    invoke-direct {v1, v2, v3, v5, v4}, Lx/xav5;-><init>(Ljava/lang/String;Lx/x5j3;ILjava/lang/Object;)V

    invoke-static {p0, v0, v1}, Lx/xjcx;->x3u4(Ljava/lang/String;Lx/xav5;Lx/xav5;)V

    return-void

    :cond_4e
    :goto_4e
    invoke-static {v1}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return-void

    :cond_52
    :goto_52
    invoke-static {v1}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return-void
.end method

.method private static xyhq(II)V
    .registers 9

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v0

    iget-object v0, v0, Lx/x15f;->x3u4:Lx/x7cd;

    if-nez v0, :cond_a

    const/4 v1, 0x0

    goto :goto_e

    :cond_a
    invoke-static {v0, p0}, Lx/xg8h;->x3u4(Lx/x7cd;I)[Lx/xe73;

    move-result-object v1

    :goto_e
    if-eqz v0, :cond_b9

    iget-boolean v2, v0, Lx/x7cd;->x5p9:Z

    if-eqz v2, :cond_b9

    if-eqz v1, :cond_b9

    if-ltz p1, :cond_b9

    array-length v2, v1

    if-lt p1, v2, :cond_1d

    goto/16 :goto_b9

    :cond_1d
    aget-object v1, v1, p1

    if-eqz v1, :cond_b4

    invoke-virtual {v1}, Lx/xe73;->x3u4()Z

    move-result v2

    if-nez v2, :cond_b4

    iget v2, v1, Lx/xe73;->x3u4:I

    invoke-static {v2}, Lx/xg8h;->xyhq(I)Z

    move-result v2

    if-nez v2, :cond_31

    goto/16 :goto_b4

    :cond_31
    invoke-static {}, Lx/x92o;->x3u4()J

    move-result-wide v2

    invoke-static {v0, v2, v3}, Lx/xg8h;->x3u4(Lx/x7cd;J)V

    iget v2, v0, Lx/x7cd;->xjn4:I

    const/4 v3, -0x1

    if-eq v2, v3, :cond_49

    iget v0, v0, Lx/x7cd;->xjn4:I

    iget v2, v1, Lx/xe73;->x3u4:I

    if-eq v0, v2, :cond_49

    const-string p0, "\u0110\u1ec7 t\u1eed \u0111ang s\u1eed d\u1ee5ng v\u1eadt ph\u1ea9m \u0111\u1ecbnh h\u01b0\u1edbng kh\u00e1c"

    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return-void

    :cond_49
    new-instance v0, Lx/xfi1;

    const-string v2, ""

    invoke-direct {v0, v2}, Lx/xfi1;-><init>(Ljava/lang/String;)V

    new-instance v2, Lx/xav5;

    sget-object v3, Lx/xg8h;->x3u4:Lx/xg8h;

    new-instance v4, Lx/xc19;

    iget v5, v1, Lx/xe73;->x3u4:I

    const/4 v6, 0x1

    invoke-direct {v4, p0, p1, v5, v6}, Lx/xc19;-><init>(IIII)V

    const-string v5, "S\u1eed d\u1ee5ng"

    const v6, 0x9cae

    invoke-direct {v2, v5, v3, v6, v4}, Lx/xav5;-><init>(Ljava/lang/String;Lx/x5j3;ILjava/lang/Object;)V

    invoke-virtual {v0, v2}, Lx/xfi1;->x3u4(Ljava/lang/Object;)V

    new-instance v2, Lx/xav5;

    sget-object v3, Lx/xg8h;->x3u4:Lx/xg8h;

    new-instance v4, Lx/xc19;

    iget v5, v1, Lx/xe73;->x3u4:I

    const/4 v6, 0x6

    invoke-direct {v4, p0, p1, v5, v6}, Lx/xc19;-><init>(IIII)V

    const-string v5, "1 gi\u1edd"

    const v6, 0x9caf

    invoke-direct {v2, v5, v3, v6, v4}, Lx/xav5;-><init>(Ljava/lang/String;Lx/x5j3;ILjava/lang/Object;)V

    invoke-virtual {v0, v2}, Lx/xfi1;->x3u4(Ljava/lang/Object;)V

    new-instance v2, Lx/xav5;

    sget-object v3, Lx/xg8h;->x3u4:Lx/xg8h;

    new-instance v4, Lx/xc19;

    iget v5, v1, Lx/xe73;->x3u4:I

    const/16 v6, 0x30

    invoke-direct {v4, p0, p1, v5, v6}, Lx/xc19;-><init>(IIII)V

    const-string v5, "8 gi\u1edd"

    const v6, 0x9cb0

    invoke-direct {v2, v5, v3, v6, v4}, Lx/xav5;-><init>(Ljava/lang/String;Lx/x5j3;ILjava/lang/Object;)V

    invoke-virtual {v0, v2}, Lx/xfi1;->x3u4(Ljava/lang/Object;)V

    new-instance v2, Lx/xav5;

    sget-object v3, Lx/xg8h;->x3u4:Lx/xg8h;

    new-instance v4, Lx/xc19;

    iget v1, v1, Lx/xe73;->x3u4:I

    const/16 v5, 0x90

    invoke-direct {v4, p0, p1, v1, v5}, Lx/xc19;-><init>(IIII)V

    const-string p0, "1 ng\u00e0y"

    const p1, 0x9cb1

    invoke-direct {v2, p0, v3, p1, v4}, Lx/xav5;-><init>(Ljava/lang/String;Lx/x5j3;ILjava/lang/Object;)V

    invoke-virtual {v0, v2}, Lx/xfi1;->x3u4(Ljava/lang/Object;)V

    sget-object p0, Lx/xjcx;->x3u4:Lx/xvdb;

    invoke-virtual {p0, v0}, Lx/xvdb;->x3u4(Lx/xfi1;)V

    return-void

    :cond_b4
    :goto_b4
    const-string p0, "\u0110\u1ec7 t\u1eed kh\u00f4ng th\u1ec3 s\u1eed d\u1ee5ng v\u1eadt ph\u1ea9m n\u00e0y"

    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    :cond_b9
    :goto_b9
    return-void
.end method

.method private static xyhq(J)V
    .registers 15

    sget-object v0, Lx/xg8h;->xvkd:Lx/x9io;

    if-nez v0, :cond_9

    sget-object v0, Lx/xg8h;->x3u4:Lx/xyhq;

    if-nez v0, :cond_9

    return-void

    :cond_9
    sget-wide v0, Lx/xg8h;->xjjj:J

    cmp-long v2, p0, v0

    if-gez v2, :cond_10

    return-void

    :cond_10
    sget-object p0, Lx/xg8h;->x3u4:Lx/xyhq;

    const/4 p1, 0x0

    const/4 v0, 0x0

    const-wide/16 v1, 0x0

    if-eqz p0, :cond_38

    sget-object p0, Lx/xg8h;->x3u4:Lx/xyhq;

    sget v3, Lx/xg8h;->xjjj:I

    sget-boolean v4, Lx/xg8h;->xvkd:Z

    sget v5, Lx/xg8h;->xmrf:I

    sput-object p1, Lx/xg8h;->x3u4:Lx/xyhq;

    sput-wide v1, Lx/xg8h;->xjjj:J

    sput v0, Lx/xg8h;->xjjj:I

    sput-boolean v0, Lx/xg8h;->xvkd:Z

    const/4 p1, -0x1

    sput p1, Lx/xg8h;->xmrf:I

    invoke-static {p0}, Lx/xm4j;->x004(Lx/xyhq;)Z

    move-result p1

    if-eqz p1, :cond_37

    iget p0, p0, Lx/xyhq;->x652:I

    int-to-long v0, v3

    invoke-static {p0, v0, v1, v4, v5}, Lx/xm4j;->xvkd(IJZI)Z

    :cond_37
    return-void

    :cond_38
    sget-object p0, Lx/xg8h;->xvkd:Lx/x9io;

    sget v3, Lx/xg8h;->xjjj:I

    sget-boolean v4, Lx/xg8h;->xvkd:Z

    sput-object p1, Lx/xg8h;->xvkd:Lx/x9io;

    sput-wide v1, Lx/xg8h;->xjjj:J

    sput v0, Lx/xg8h;->xjjj:I

    sput-boolean v0, Lx/xg8h;->xvkd:Z

    iget-wide v5, p0, Lx/x9io;->xvkd:J

    cmp-long p1, v5, v1

    if-lez p1, :cond_de

    invoke-static {p0}, Lx/xm4j;->xvkd(Lx/x9io;)Z

    move-result p1

    if-eqz p1, :cond_de

    int-to-long v5, v3

    iget-wide v7, p0, Lx/x9io;->xvkd:J

    cmp-long p1, v5, v7

    if-lez p1, :cond_5b

    iget-wide v5, p0, Lx/x9io;->xvkd:J

    :cond_5b
    iget p1, p0, Lx/x9io;->xira:I

    invoke-static {p1, v3, v4}, Lx/x6uu;->x3u4(IIZ)Z

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object p1

    iget-object p1, p1, Lx/x15f;->x3u4:Lx/x7cd;

    if-eqz p1, :cond_de

    cmp-long v0, v5, v1

    if-lez v0, :cond_de

    const/16 v0, 0x5f

    invoke-static {p1, v0}, Lx/xg8h;->x4qd(Lx/x7cd;I)I

    move-result v0

    const/16 v3, 0x68

    invoke-static {p1, v3}, Lx/xg8h;->x4qd(Lx/x7cd;I)I

    move-result v3

    add-int/2addr v0, v3

    const/16 v3, 0x60

    invoke-static {p1, v3}, Lx/xg8h;->x4qd(Lx/x7cd;I)I

    move-result v3

    int-to-long v7, v0

    mul-long v7, v7, v5

    const-wide/16 v9, 0x64

    div-long/2addr v7, v9

    int-to-long v3, v3

    mul-long v5, v5, v3

    div-long/2addr v5, v9

    cmp-long v0, v7, v1

    if-lez v0, :cond_9e

    iget v3, p1, Lx/x7cd;->x7pr:I

    int-to-long v3, v3

    add-long/2addr v3, v7

    invoke-static {p1}, Lx/xg8h;->xaqf(Lx/x7cd;)I

    move-result v7

    int-to-long v7, v7

    cmp-long v9, v3, v7

    if-lez v9, :cond_9b

    move-wide v3, v7

    :cond_9b
    long-to-int v4, v3

    iput v4, p1, Lx/x7cd;->x7pr:I

    :cond_9e
    cmp-long v3, v5, v1

    if-lez v3, :cond_b3

    iget v1, p1, Lx/x7cd;->xvy0:I

    int-to-long v1, v1

    add-long/2addr v1, v5

    invoke-static {p1}, Lx/xg8h;->x102(Lx/x7cd;)I

    move-result v4

    int-to-long v4, v4

    cmp-long v6, v1, v4

    if-lez v6, :cond_b0

    move-wide v1, v4

    :cond_b0
    long-to-int v2, v1

    iput v2, p1, Lx/x7cd;->xvy0:I

    :cond_b3
    if-gtz v0, :cond_b7

    if-lez v3, :cond_c7

    :cond_b7
    invoke-static {}, Lx/xyhq;->xyhq()Lx/xyhq;

    move-result-object v1

    if-eqz v1, :cond_c7

    iget v2, p1, Lx/x7cd;->x7pr:I

    int-to-long v4, v2

    iput-wide v4, v1, Lx/xyhq;->xyhq:J

    iget p1, p1, Lx/x7cd;->xvy0:I

    int-to-long v4, p1

    iput-wide v4, v1, Lx/xyhq;->xvkd:J

    :cond_c7
    if-gtz v0, :cond_cb

    if-lez v3, :cond_de

    :cond_cb
    :try_start_cb
    new-instance v6, Lx/xrzw;

    iget v8, p0, Lx/x9io;->x1oh:I

    iget v9, p0, Lx/x9io;->xv4z:I

    const/4 v11, 0x1

    const/4 v12, -0x1

    const/16 v7, 0x25

    const/4 v10, 0x3

    invoke-direct/range {v6 .. v12}, Lx/xrzw;-><init>(IIIIII)V

    invoke-static {v6}, Lx/xss0;->x3u4(Lx/xrzw;)V
    :try_end_dc
    .catch Ljava/lang/Exception; {:try_start_cb .. :try_end_dc} :catch_dd

    goto :goto_de

    :catch_dd
    move-exception v0

    :cond_de
    :goto_de
    return-void
.end method

.method static xyhq(Lx/x7cd;)V
    .registers 9

    if-eqz p0, :cond_52

    iget-boolean v0, p0, Lx/x7cd;->x5p9:Z

    if-nez v0, :cond_7

    goto :goto_52

    :cond_7
    invoke-static {}, Lx/xg8h;->x3u4()Lx/xyhq;

    move-result-object v0

    if-eqz v0, :cond_52

    iget-wide v1, v0, Lx/xyhq;->xyhq:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-lez v5, :cond_52

    iget v1, v0, Lx/xyhq;->x1oh:I

    const/4 v2, 0x5

    if-ne v1, v2, :cond_1b

    goto :goto_52

    :cond_1b
    iget v1, v0, Lx/xyhq;->xvkd:I

    iget v2, v0, Lx/xyhq;->xyhq:I

    invoke-static {p0, v1, v2}, Lx/x6gh;->x3u4(Lx/x7cd;II)I

    move-result v1

    if-gtz v1, :cond_26

    return-void

    :cond_26
    invoke-static {p0}, Lx/xg8h;->x102(Lx/x7cd;)I

    move-result v2

    if-lez v2, :cond_52

    iget v3, p0, Lx/x7cd;->xvy0:I

    if-lt v3, v2, :cond_31

    goto :goto_52

    :cond_31
    int-to-long v2, v2

    int-to-long v4, v1

    mul-long v4, v4, v2

    const-wide/16 v6, 0x64

    div-long/2addr v4, v6

    const-wide/16 v6, 0x1

    cmp-long v1, v4, v6

    if-gez v1, :cond_3f

    move-wide v4, v6

    :cond_3f
    iget v1, p0, Lx/x7cd;->xvy0:I

    int-to-long v6, v1

    add-long/2addr v6, v4

    cmp-long v1, v6, v2

    if-lez v1, :cond_48

    move-wide v6, v2

    :cond_48
    long-to-int v1, v6

    iput v1, p0, Lx/x7cd;->xvy0:I

    iget p0, p0, Lx/x7cd;->xvy0:I

    int-to-long v4, p0

    iput-wide v4, v0, Lx/xyhq;->xvkd:J

    iput-wide v2, v0, Lx/xyhq;->x4qd:J

    :cond_52
    :goto_52
    return-void
.end method

.method private static xyhq(Lx/x7cd;J)V
    .registers 14

    sget-wide v0, Lx/xg8h;->xvkd:J

    const-wide/16 v2, 0x7530

    add-long/2addr v0, v2

    cmp-long v2, p1, v0

    if-gez v2, :cond_a

    return-void

    :cond_a
    sput-wide p1, Lx/xg8h;->xvkd:J

    if-eqz p0, :cond_7d

    iget p1, p0, Lx/x7cd;->x7pr:I

    if-gtz p1, :cond_13

    goto :goto_7d

    :cond_13
    invoke-static {p0}, Lx/xg8h;->xaqf(Lx/x7cd;)I

    move-result p1

    invoke-static {p0}, Lx/xg8h;->x102(Lx/x7cd;)I

    move-result p2

    int-to-long v0, p1

    const-wide/16 v2, 0x64

    div-long v4, v0, v2

    const/16 p1, 0x1b

    invoke-static {p0, p1}, Lx/xg8h;->x4qd(Lx/x7cd;I)I

    move-result p1

    int-to-long v6, p1

    add-long/2addr v4, v6

    int-to-long p1, p2

    div-long v6, p1, v2

    const/16 v8, 0x1c

    invoke-static {p0, v8}, Lx/xg8h;->x4qd(Lx/x7cd;I)I

    move-result v8

    int-to-long v8, v8

    add-long/2addr v6, v8

    const/16 v8, 0x50

    invoke-static {p0, v8}, Lx/xg8h;->x4qd(Lx/x7cd;I)I

    move-result v8

    const/16 v9, 0xad

    invoke-static {p0, v9}, Lx/xg8h;->x4qd(Lx/x7cd;I)I

    move-result v10

    add-int/2addr v8, v10

    const/16 v10, 0x51

    invoke-static {p0, v10}, Lx/xg8h;->x4qd(Lx/x7cd;I)I

    move-result v10

    invoke-static {p0, v9}, Lx/xg8h;->x4qd(Lx/x7cd;I)I

    move-result v9

    add-int/2addr v10, v9

    if-eqz v8, :cond_52

    int-to-long v8, v8

    mul-long v8, v8, v0

    div-long/2addr v8, v2

    add-long/2addr v4, v8

    :cond_52
    if-eqz v10, :cond_59

    int-to-long v8, v10

    mul-long v8, v8, p1

    div-long/2addr v8, v2

    add-long/2addr v6, v8

    :cond_59
    const-wide/16 v2, 0x0

    cmp-long v8, v4, v2

    if-lez v8, :cond_6c

    iget v8, p0, Lx/x7cd;->x7pr:I

    int-to-long v8, v8

    add-long/2addr v8, v4

    cmp-long v4, v8, v0

    if-lez v4, :cond_68

    goto :goto_69

    :cond_68
    move-wide v0, v8

    :goto_69
    long-to-int v1, v0

    iput v1, p0, Lx/x7cd;->x7pr:I

    :cond_6c
    cmp-long v0, v6, v2

    if-lez v0, :cond_7d

    iget v0, p0, Lx/x7cd;->xvy0:I

    int-to-long v0, v0

    add-long/2addr v0, v6

    cmp-long v2, v0, p1

    if-lez v2, :cond_79

    goto :goto_7a

    :cond_79
    move-wide p1, v0

    :goto_7a
    long-to-int p2, p1

    iput p2, p0, Lx/x7cd;->xvy0:I

    :cond_7d
    :goto_7d
    return-void
.end method

.method private static xyhq(Lx/x7cd;Lx/xyhq;)V
    .registers 6

    invoke-static {p0}, Lx/xg8h;->xaqf(Lx/x7cd;)I

    move-result v0

    invoke-static {p0}, Lx/xg8h;->x102(Lx/x7cd;)I

    move-result v1

    iget v2, p0, Lx/x7cd;->x7pr:I

    if-le v2, v0, :cond_e

    iput v0, p0, Lx/x7cd;->x7pr:I

    :cond_e
    iget v2, p0, Lx/x7cd;->xvy0:I

    if-le v2, v1, :cond_14

    iput v1, p0, Lx/x7cd;->xvy0:I

    :cond_14
    iget v2, p0, Lx/x7cd;->xymy:I

    iput v2, p1, Lx/xyhq;->x8g2:I

    iget v2, p0, Lx/x7cd;->xayl:I

    iput v2, p1, Lx/xyhq;->xjjh:I

    iget v2, p0, Lx/x7cd;->xj6h:I

    iput v2, p1, Lx/xyhq;->xiln:I

    int-to-long v2, v0

    iput-wide v2, p1, Lx/xyhq;->x004:J

    int-to-long v0, v1

    iput-wide v0, p1, Lx/xyhq;->x4qd:J

    iget v0, p0, Lx/x7cd;->x7pr:I

    int-to-long v0, v0

    iput-wide v0, p1, Lx/xyhq;->xyhq:J

    iget v0, p0, Lx/x7cd;->xvy0:I

    int-to-long v0, v0

    iput-wide v0, p1, Lx/xyhq;->xvkd:J

    invoke-static {p0}, Lx/xg8h;->x9io(Lx/x7cd;)I

    move-result v0

    int-to-long v0, v0

    iput-wide v0, p1, Lx/xyhq;->xz82:J

    invoke-static {p0}, Lx/xg8h;->xa7i(Lx/x7cd;)I

    move-result v0

    int-to-long v0, v0

    iput-wide v0, p1, Lx/xyhq;->x9xs:J

    invoke-static {p0}, Lx/xg8h;->x5p9(Lx/x7cd;)I

    move-result v0

    iput v0, p1, Lx/xyhq;->xira:I

    iget-wide v0, p0, Lx/x7cd;->x9jw:J

    iput-wide v0, p1, Lx/xyhq;->xv4z:J

    iget v0, p0, Lx/x7cd;->x4c3:I

    iput v0, p1, Lx/xyhq;->xma4:I

    iget v0, p0, Lx/x7cd;->xj8y:I

    int-to-short v0, v0

    iput-short v0, p1, Lx/xyhq;->x652:S

    iget v0, p0, Lx/x7cd;->x7pr:I

    if-gtz v0, :cond_57

    const/4 v0, 0x3

    goto :goto_59

    :cond_57
    iget-byte v0, p0, Lx/x7cd;->xt2k:B

    :goto_59
    iput-byte v0, p1, Lx/xyhq;->x3u4:B

    invoke-static {p0, p1}, Lx/xg8h;->x4qd(Lx/x7cd;Lx/xyhq;)V

    return-void
.end method

.method private static xyhq(Lx/x7cd;Lx/xyhq;J)V
    .registers 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/16 v2, 0x8

    invoke-static {v0, v2}, Lx/xg8h;->x4qd(Lx/x7cd;I)I

    move-result v2

    if-lez v2, :cond_97

    if-eqz v1, :cond_97

    iget v3, v0, Lx/x7cd;->x7pr:I

    if-lez v3, :cond_97

    sget-wide v3, Lx/xg8h;->x004:J

    const-wide/16 v5, 0x1388

    add-long/2addr v3, v5

    cmp-long v5, p2, v3

    if-gez v5, :cond_1d

    goto/16 :goto_97

    :cond_1d
    sput-wide p2, Lx/xg8h;->x004:J

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    move-wide v7, v3

    const/4 v6, 0x0

    :goto_24
    sget-object v9, Lx/x1at;->xz82:Lx/xfi1;

    invoke-virtual {v9}, Lx/xfi1;->size()I

    move-result v9

    if-lt v6, v9, :cond_47

    cmp-long v2, v7, v3

    if-lez v2, :cond_46

    invoke-static {v0}, Lx/xg8h;->xaqf(Lx/x7cd;)I

    move-result v2

    iget v3, v0, Lx/x7cd;->x7pr:I

    int-to-long v3, v3

    add-long/2addr v3, v7

    int-to-long v5, v2

    cmp-long v2, v3, v5

    if-lez v2, :cond_3e

    move-wide v3, v5

    :cond_3e
    long-to-int v2, v3

    iput v2, v0, Lx/x7cd;->x7pr:I

    iget v0, v0, Lx/x7cd;->x7pr:I

    int-to-long v2, v0

    iput-wide v2, v1, Lx/xyhq;->xyhq:J

    :cond_46
    return-void

    :cond_47
    sget-object v9, Lx/x1at;->xz82:Lx/xfi1;

    invoke-virtual {v9, v6}, Lx/xfi1;->elementAt(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lx/x9io;

    if-eqz v9, :cond_94

    iget-wide v10, v9, Lx/x9io;->xvkd:J

    const-wide/16 v12, 0x1

    cmp-long v14, v10, v12

    if-lez v14, :cond_94

    iget-boolean v10, v9, Lx/x9io;->xv4z:Z

    if-nez v10, :cond_94

    iget v10, v1, Lx/xyhq;->xvkd:I

    iget v11, v1, Lx/xyhq;->xyhq:I

    iget v14, v9, Lx/x9io;->x1oh:I

    iget v15, v9, Lx/x9io;->xv4z:I

    invoke-static {v10, v11, v14, v15}, Lx/xg8h;->x3u4(IIII)I

    move-result v10

    const/16 v11, 0xc8

    if-le v10, v11, :cond_6e

    goto :goto_94

    :cond_6e
    iget-wide v10, v9, Lx/x9io;->xyhq:J

    int-to-long v14, v2

    mul-long v10, v10, v14

    const-wide/16 v14, 0x64

    div-long/2addr v10, v14

    cmp-long v14, v10, v12

    if-gez v14, :cond_7b

    move-wide v10, v12

    :cond_7b
    iget-wide v14, v9, Lx/x9io;->xvkd:J

    cmp-long v16, v10, v14

    if-ltz v16, :cond_84

    iget-wide v10, v9, Lx/x9io;->xvkd:J

    sub-long/2addr v10, v12

    :cond_84
    invoke-static {v10, v11}, Lx/xg8h;->x3u4(J)I

    move-result v10

    if-lez v10, :cond_94

    iget v9, v9, Lx/x9io;->xira:I

    invoke-static {v9, v10, v5, v5}, Lx/x6uu;->x3u4(IIZZ)Z

    move-result v9

    if-eqz v9, :cond_94

    int-to-long v9, v10

    add-long/2addr v7, v9

    :cond_94
    :goto_94
    add-int/lit8 v6, v6, 0x1

    goto :goto_24

    :cond_97
    :goto_97
    return-void
.end method

.method private static xyhq(Lx/xyhq;)V
    .registers 4

    if-nez p0, :cond_3

    return-void

    :cond_3
    invoke-static {}, Lx/xg8h;->xv4z()V

    const/4 v0, 0x0

    iput-object v0, p0, Lx/xyhq;->x3u4:Lx/xuxs;

    iget-object v0, p0, Lx/xyhq;->xz82:Lx/xfi1;

    invoke-virtual {v0}, Lx/xfi1;->x3u4()V

    const/4 v0, 0x0

    iput v0, p0, Lx/xyhq;->x4qd:I

    iput v0, p0, Lx/xyhq;->x004:I

    iget v0, p0, Lx/xyhq;->x1oh:I

    const/4 v1, 0x5

    if-eq v0, v1, :cond_37

    iget v0, p0, Lx/xyhq;->x1oh:I

    const/16 v1, 0xe

    if-eq v0, v1, :cond_37

    iget v0, p0, Lx/xyhq;->xvkd:I

    iget v1, p0, Lx/xyhq;->xyhq:I

    const/4 v2, 0x2

    invoke-static {v0, v1, v2}, Lx/x2qg;->x3u4(III)Z

    move-result v0

    const/4 v1, 0x4

    if-eqz v0, :cond_2c

    const/4 v0, 0x1

    goto :goto_2d

    :cond_2c
    const/4 v0, 0x4

    :goto_2d
    int-to-byte v0, v0

    iput v0, p0, Lx/xyhq;->x1oh:I

    iget v0, p0, Lx/xyhq;->x1oh:I

    if-ne v0, v1, :cond_37

    const/4 v0, 0x7

    iput v0, p0, Lx/xyhq;->x1uf:I

    :cond_37
    return-void
.end method

.method private static xyhq(Lx/xyhq;J)V
    .registers 7

    if-eqz p0, :cond_14

    sget-wide v0, Lx/xg8h;->x1oh:J

    sub-long v0, p1, v0

    const-wide/16 v2, 0x2710

    cmp-long p0, v0, v2

    if-gez p0, :cond_d

    goto :goto_14

    :cond_d
    sput-wide p1, Lx/xg8h;->x1oh:J

    const-string p0, "S\u01b0 ph\u1ee5 \u01a1i cho con \u0111\u1eadu th\u1ea7n"

    invoke-static {p0}, Lx/xg8h;->x3u4(Ljava/lang/String;)V

    :cond_14
    :goto_14
    return-void
.end method

.method public static xyhq()Z
    .registers 6

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v0

    iget-object v0, v0, Lx/x15f;->x3u4:Lx/x7cd;

    const/4 v1, 0x0

    if-eqz v0, :cond_2b

    iget-boolean v2, v0, Lx/x7cd;->x5p9:Z

    if-nez v2, :cond_e

    goto :goto_2b

    :cond_e
    iget-byte v2, v0, Lx/x7cd;->x004:B

    iget-byte v3, v0, Lx/x7cd;->xmrf:B

    const/4 v4, 0x1

    add-int/2addr v3, v4

    int-to-byte v3, v3

    const/4 v5, 0x2

    if-le v3, v5, :cond_19

    const/4 v3, 0x0

    :cond_19
    iget-byte v5, v0, Lx/x7cd;->x38g:B

    if-eqz v5, :cond_20

    invoke-static {v0, v1}, Lx/xg8h;->x3u4(Lx/x7cd;Z)V

    :cond_20
    invoke-static {v0, v1, v3}, Lx/xg8h;->x3u4(Lx/x7cd;BB)V

    iput-byte v2, v0, Lx/x7cd;->x004:B

    const-string v0, "\u0110\u00e3 \u0111\u1ed5i \u0111\u1ec7 t\u1eed"

    invoke-static {v0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return v4

    :cond_2b
    :goto_2b
    const-string v0, "Kh\u00f4ng th\u1ec3 th\u1ef1c hi\u1ec7n"

    invoke-static {v0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return v1
.end method

.method public static xyhq(I)Z
    .registers 1

    sparse-switch p0, :sswitch_data_8

    const/4 p0, 0x0

    return p0

    :sswitch_5
    const/4 p0, 0x1

    return p0

    nop

    :sswitch_data_8
    .sparse-switch
        0x17d -> :sswitch_5
        0x17e -> :sswitch_5
        0x17f -> :sswitch_5
        0x180 -> :sswitch_5
        0x47e -> :sswitch_5
        0x47f -> :sswitch_5
        0x480 -> :sswitch_5
        0x481 -> :sswitch_5
    .end sparse-switch
.end method

.method private static xyhq(II)Z
    .registers 3

    if-ltz p0, :cond_16

    if-ltz p1, :cond_16

    sget v0, Lx/x2qg;->xyhq:I

    if-lez v0, :cond_c

    sget v0, Lx/x2qg;->xyhq:I

    if-ge p0, v0, :cond_16

    :cond_c
    sget p0, Lx/x2qg;->x004:I

    if-lez p0, :cond_14

    sget p0, Lx/x2qg;->x004:I

    if-ge p1, p0, :cond_16

    :cond_14
    const/4 p0, 0x1

    return p0

    :cond_16
    const/4 p0, 0x0

    return p0
.end method

.method private static xyhq(Lx/x7cd;)Z
    .registers 13

    const/4 v0, 0x0

    if-eqz p0, :cond_48

    iget v1, p0, Lx/x7cd;->x7pr:I

    if-gtz v1, :cond_8

    goto :goto_48

    :cond_8
    invoke-static {p0}, Lx/xg8h;->xaqf(Lx/x7cd;)I

    move-result v1

    invoke-static {p0}, Lx/xg8h;->x102(Lx/x7cd;)I

    move-result v2

    const-wide/16 v3, 0x64

    const/4 v5, 0x1

    if-lez v1, :cond_25

    iget v6, p0, Lx/x7cd;->x7pr:I

    int-to-long v6, v6

    mul-long v6, v6, v3

    int-to-long v8, v1

    const-wide/16 v10, 0x14

    mul-long v8, v8, v10

    cmp-long v1, v6, v8

    if-gtz v1, :cond_25

    const/4 v1, 0x1

    goto :goto_26

    :cond_25
    const/4 v1, 0x0

    :goto_26
    if-lez v2, :cond_38

    iget v6, p0, Lx/x7cd;->xvy0:I

    int-to-long v6, v6

    mul-long v6, v6, v3

    int-to-long v2, v2

    const-wide/16 v8, 0xa

    mul-long v2, v2, v8

    cmp-long v4, v6, v2

    if-gtz v4, :cond_38

    const/4 v2, 0x1

    goto :goto_39

    :cond_38
    const/4 v2, 0x0

    :goto_39
    iget p0, p0, Lx/x7cd;->x4c3:I

    if-gtz p0, :cond_3f

    const/4 p0, 0x1

    goto :goto_40

    :cond_3f
    const/4 p0, 0x0

    :goto_40
    if-nez v1, :cond_47

    if-nez v2, :cond_47

    if-nez p0, :cond_47

    return v0

    :cond_47
    return v5

    :cond_48
    :goto_48
    return v0
.end method

.method private static xyhq(Lx/x7cd;I)Z
    .registers 7

    const/4 v0, 0x0

    if-eqz p0, :cond_33

    iget-object v1, p0, Lx/x7cd;->x3u4:[Lx/xe73;

    if-nez v1, :cond_8

    goto :goto_33

    :cond_8
    const/4 v1, 0x0

    :goto_9
    iget-object v2, p0, Lx/x7cd;->x3u4:[Lx/xe73;

    array-length v2, v2

    if-lt v1, v2, :cond_f

    return v0

    :cond_f
    iget-object v2, p0, Lx/x7cd;->x3u4:[Lx/xe73;

    aget-object v2, v2, v1

    if-eqz v2, :cond_30

    invoke-virtual {v2}, Lx/xe73;->x3u4()Z

    move-result v3

    if-eqz v3, :cond_1c

    goto :goto_30

    :cond_1c
    invoke-virtual {v2}, Lx/xe73;->xvkd()V

    const/4 v3, 0x0

    :goto_20
    iget v4, v2, Lx/xe73;->x4qd:I

    if-lt v3, v4, :cond_25

    goto :goto_30

    :cond_25
    iget-object v4, v2, Lx/xe73;->x3u4:[I

    aget v4, v4, v3

    if-ne v4, p1, :cond_2d

    const/4 p0, 0x1

    return p0

    :cond_2d
    add-int/lit8 v3, v3, 0x1

    goto :goto_20

    :cond_30
    :goto_30
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    :cond_33
    :goto_33
    return v0
.end method

.method private static xyhq(Lx/x7cd;Ljava/lang/String;)Z
    .registers 3

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v0

    iget-object v0, v0, Lx/x15f;->x3u4:Lx/x7cd;

    if-ne v0, p0, :cond_b

    invoke-static {p1}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    :cond_b
    const/4 p0, 0x0

    return p0
.end method

.method private static xyhq(Lx/xyhq;)Z
    .registers 7

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v0

    iget-object v0, v0, Lx/x15f;->x3u4:Lx/x7cd;

    const/4 v1, 0x1

    if-eqz v0, :cond_15

    iget-byte v0, v0, Lx/x7cd;->xt2k:B

    const/4 v2, 0x2

    if-ne v0, v2, :cond_15

    invoke-static {p0}, Lx/xg8h;->xvkd(Lx/xyhq;)Lx/x9io;

    move-result-object v0

    if-eqz v0, :cond_15

    return v1

    :cond_15
    if-nez p0, :cond_19

    const/4 p0, 0x0

    goto :goto_1b

    :cond_19
    iget-object p0, p0, Lx/xyhq;->x3u4:Lx/x9io;

    :goto_1b
    if-eqz p0, :cond_30

    iget-wide v2, p0, Lx/x9io;->xvkd:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-lez v0, :cond_30

    iget-boolean v0, p0, Lx/x9io;->xv4z:Z

    if-nez v0, :cond_30

    invoke-static {p0}, Lx/xm4j;->xvkd(Lx/x9io;)Z

    move-result p0

    if-eqz p0, :cond_30

    return v1

    :cond_30
    const/4 p0, 0x0

    return p0
.end method

.method private static xyhq(Lx/xyhq;II)Z
    .registers 5

    iget v0, p0, Lx/xyhq;->x5e6:I

    if-lez v0, :cond_7

    iget v0, p0, Lx/xyhq;->x5e6:I

    goto :goto_9

    :cond_7
    const/16 v0, 0x8

    :goto_9
    const/4 v1, 0x4

    if-lez p2, :cond_d

    goto :goto_e

    :cond_d
    const/4 p2, 0x4

    :goto_e
    add-int/2addr v0, p2

    add-int/2addr v0, v1

    iget p2, p0, Lx/xyhq;->xvkd:I

    mul-int p1, p1, v0

    add-int/2addr p2, p1

    sget p1, Lx/x2qg;->xyhq:I

    const/16 v0, 0x18

    if-le p1, v0, :cond_2a

    const/16 p1, 0xc

    if-ge p2, p1, :cond_22

    const/16 p2, 0xc

    goto :goto_2a

    :cond_22
    sget v0, Lx/x2qg;->xyhq:I

    sub-int/2addr v0, p1

    if-le p2, v0, :cond_2a

    sget p2, Lx/x2qg;->xyhq:I

    sub-int/2addr p2, p1

    :cond_2a
    :goto_2a
    iget p0, p0, Lx/xyhq;->xyhq:I

    invoke-static {p2, p0}, Lx/x2qg;->xvkd(II)I

    move-result p0

    const/4 p1, 0x2

    and-int/2addr p0, p1

    if-ne p0, p1, :cond_36

    const/4 p0, 0x1

    return p0

    :cond_36
    const/4 p0, 0x0

    return p0
.end method

.method public static xyhq([B)Z
    .registers 5

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v0

    iget-object v0, v0, Lx/x15f;->x3u4:Lx/x7cd;

    const/4 v1, 0x1

    if-eqz v0, :cond_28

    iget-boolean v2, v0, Lx/x7cd;->x5p9:Z

    if-nez v2, :cond_e

    goto :goto_28

    :cond_e
    :try_start_e
    new-instance v2, Ljava/io/DataInputStream;

    new-instance v3, Ljava/io/ByteArrayInputStream;

    invoke-direct {v3, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {v2, v3}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-virtual {v2}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result p0

    if-ltz p0, :cond_26

    const/4 v2, 0x5

    if-le p0, v2, :cond_22

    goto :goto_26

    :cond_22
    invoke-static {v0, p0}, Lx/xg8h;->x3u4(Lx/x7cd;I)V
    :try_end_25
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_25} :catch_27

    goto :goto_28

    :cond_26
    :goto_26
    return v1

    :catch_27
    move-exception p0

    :cond_28
    :goto_28
    return v1
.end method

.method static xz82(Lx/x7cd;)I
    .registers 5

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lx/xg8h;->x004(Lx/x7cd;I)I

    move-result v0

    invoke-static {p0}, Lx/xg8h;->x4qd(Lx/x7cd;)Z

    move-result p0

    if-eqz p0, :cond_17

    int-to-long v0, v0

    const-wide/16 v2, 0x78

    mul-long v0, v0, v2

    const-wide/16 v2, 0x64

    div-long/2addr v0, v2

    invoke-static {v0, v1}, Lx/xg8h;->x3u4(J)I

    move-result v0

    :cond_17
    return v0
.end method

.method private static xz82(Lx/x7cd;I)I
    .registers 3

    if-ltz p1, :cond_6

    const/4 v0, 0x5

    if-gt p1, v0, :cond_6

    return p1

    :cond_6
    const/16 v0, 0x20

    if-ne p1, v0, :cond_c

    const/4 p0, 0x6

    return p0

    :cond_c
    const/16 v0, 0x19

    if-ne p1, v0, :cond_1d

    if-eqz p0, :cond_1d

    iget-byte p0, p0, Lx/x7cd;->xjjj:B

    invoke-static {p0}, Lx/xg8h;->xvkd(B)Z

    move-result p0

    if-eqz p0, :cond_1d

    const/16 p0, 0xa

    goto :goto_1e

    :cond_1d
    const/4 p0, -0x1

    :goto_1e
    return p0
.end method

.method private static xz82()V
    .registers 0

    invoke-static {}, Lx/xg8h;->x004()V

    invoke-static {}, Lx/xg8h;->x4qd()V

    return-void
.end method

.method private static xz82(Lx/x7cd;)V
    .registers 3

    if-eqz p0, :cond_1d

    iget-boolean v0, p0, Lx/x7cd;->x5p9:Z

    if-eqz v0, :cond_1d

    iget-byte v0, p0, Lx/x7cd;->xjjj:B

    const/4 v1, 0x1

    if-eq v0, v1, :cond_c

    goto :goto_1d

    :cond_c
    sget-boolean v0, Lx/xg8h;->xz82:Z

    xor-int/2addr v0, v1

    sput-boolean v0, Lx/xg8h;->xz82:Z

    invoke-static {}, Lx/xyhq;->xyhq()Lx/xyhq;

    move-result-object v0

    invoke-static {p0, v0}, Lx/xg8h;->x004(Lx/x7cd;Lx/xyhq;)V

    const-string p0, "B\u01b0! B\u01b0! B\u01b0!"

    invoke-static {p0}, Lx/xg8h;->x3u4(Ljava/lang/String;)V

    :cond_1d
    :goto_1d
    return-void
.end method

.method public static xz82()Z
    .registers 8

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v0

    iget-object v0, v0, Lx/x15f;->x3u4:Lx/x7cd;

    const/4 v1, 0x0

    if-nez v0, :cond_a

    return v1

    :cond_a
    iget v2, v0, Lx/x7cd;->x4qd:I

    const/4 v3, 0x5

    if-ge v2, v3, :cond_15

    const-string v0, "Kh\u00f4ng \u0111\u1ee7 5 Ng\u1ecdc"

    invoke-static {v0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return v1

    :cond_15
    invoke-static {}, Lx/x92o;->x3u4()J

    move-result-wide v4

    iget-wide v6, v0, Lx/x7cd;->xo5j:J

    cmp-long v2, v6, v4

    if-lez v2, :cond_23

    iget-wide v6, v0, Lx/x7cd;->xo5j:J

    sub-long/2addr v6, v4

    goto :goto_25

    :cond_23
    const-wide/16 v6, 0x0

    :goto_25
    iget v2, v0, Lx/x7cd;->x4qd:I

    sub-int/2addr v2, v3

    iput v2, v0, Lx/x7cd;->x4qd:I

    const-wide/32 v2, 0x927c0

    add-long/2addr v6, v2

    const-wide/32 v2, 0x36ee80

    invoke-static {v2, v3, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    add-long/2addr v4, v2

    iput-wide v4, v0, Lx/x7cd;->xo5j:J

    invoke-static {v0}, Lx/xg8h;->x3u4(Lx/x7cd;)V

    invoke-static {v0, v1}, Lx/x6gh;->x3u4(Lx/x7cd;Z)V

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v0

    invoke-virtual {v0}, Lx/x15f;->xyhq()V

    const-string v0, "B\u00f9a h\u1ed7 tr\u1ee3 h\u00fat Kilis +10 ph\u00fat"

    invoke-static {v0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    const/4 v0, 0x1

    return v0
.end method

.method public static xz82(I)Z
    .registers 5

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object v0

    iget-object v0, v0, Lx/x15f;->x3u4:Lx/x7cd;

    const/4 v1, 0x0

    if-eqz v0, :cond_6c

    iget-boolean v2, v0, Lx/x7cd;->x5p9:Z

    if-nez v2, :cond_e

    goto :goto_6c

    :cond_e
    const/16 v2, 0x6de

    const/4 v3, 0x1

    if-ne p0, v2, :cond_15

    const/4 p0, 0x1

    goto :goto_22

    :cond_15
    const/16 v2, 0x6df

    if-ne p0, v2, :cond_1b

    const/4 p0, 0x2

    goto :goto_22

    :cond_1b
    const/16 v2, 0x6e0

    if-ne p0, v2, :cond_21

    const/4 p0, 0x3

    goto :goto_22

    :cond_21
    const/4 p0, -0x1

    :goto_22
    if-gez p0, :cond_25

    return v1

    :cond_25
    iget-object v1, v0, Lx/x7cd;->xt2k:[I

    aget v1, v1, p0

    if-gez v1, :cond_45

    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "\u00cdt nh\u1ea5t \u0111\u1ec7 t\u1eed ng\u01b0\u01a1i ph\u1ea3i c\u00f3 chi\u00eau "

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    add-int/2addr p0, v3

    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object p0

    const-string v0, " ch\u1ee9!"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return v3

    :cond_45
    iget-object v1, v0, Lx/x7cd;->xt2k:[I

    aget v1, v1, p0

    invoke-static {p0}, Lx/xg8h;->xyhq(I)I

    move-result v2

    if-ne p0, v3, :cond_57

    :goto_4f
    if-eq v2, v1, :cond_52

    goto :goto_57

    :cond_52
    invoke-static {p0}, Lx/xg8h;->xyhq(I)I

    move-result v2

    goto :goto_4f

    :cond_57
    :goto_57
    iget-object v1, v0, Lx/x7cd;->xt2k:[I

    aput v2, v1, p0

    iget-object v1, v0, Lx/x7cd;->x38g:[I

    aput v3, v1, p0

    invoke-static {}, Lx/xyhq;->xyhq()Lx/xyhq;

    move-result-object p0

    invoke-static {v0, p0}, Lx/xg8h;->xvkd(Lx/x7cd;Lx/xyhq;)V

    const-string p0, "C\u00e1m \u01a1n s\u01b0 ph\u1ee5"

    invoke-static {p0}, Lx/xg8h;->x3u4(Ljava/lang/String;)V

    return v3

    :cond_6c
    :goto_6c
    const-string p0, "Ng\u01b0\u01a1i l\u00e0m g\u00ec c\u00f3 \u0111\u1ec7 t\u1eed?"

    invoke-static {p0}, Lx/xab6;->x3u4(Ljava/lang/String;)V

    return v1
.end method

.method private static xz82(Lx/x7cd;)Z
    .registers 8

    const/4 v0, 0x0

    if-eqz p0, :cond_31

    iget-boolean v1, p0, Lx/x7cd;->x5p9:Z

    if-eqz v1, :cond_31

    iget-byte v1, p0, Lx/x7cd;->xjjj:B

    const/4 v2, 0x1

    if-lt v1, v2, :cond_31

    iget-wide v3, p0, Lx/x7cd;->xwro:J

    const-wide v5, 0x9502f9000L

    cmp-long v1, v3, v5

    if-ltz v1, :cond_31

    iget-object v1, p0, Lx/x7cd;->xt2k:[I

    const/4 v3, 0x4

    aget v1, v1, v3

    if-ltz v1, :cond_1f

    goto :goto_31

    :cond_1f
    iget-byte v1, p0, Lx/x7cd;->xmrf:B

    invoke-static {v1}, Lx/xg8h;->x3u4(B)I

    move-result v1

    if-gez v1, :cond_28

    return v0

    :cond_28
    iget-object v0, p0, Lx/x7cd;->xt2k:[I

    aput v1, v0, v3

    iget-object p0, p0, Lx/x7cd;->x38g:[I

    aput v2, p0, v3

    return v2

    :cond_31
    :goto_31
    return v0
.end method


# virtual methods
.method public x3u4(ILjava/lang/Object;)V
    .registers 5

    const v0, 0x9cae

    if-lt p1, v0, :cond_14

    const v0, 0x9cb1

    if-gt p1, v0, :cond_14

    instance-of v0, p2, Lx/xc19;

    if-eqz v0, :cond_14

    check-cast p2, Lx/xc19;

    invoke-static {p2}, Lx/xg8h;->x3u4(Lx/xc19;)V

    return-void

    :cond_14
    const p2, 0x9ca7

    if-eq p1, p2, :cond_6e

    const v0, 0x9ca8

    if-ne p1, v0, :cond_1f

    goto :goto_6e

    :cond_1f
    const p2, 0x9ca5

    const v0, 0x9ca6

    if-eq p1, p2, :cond_2a

    if-eq p1, v0, :cond_2a

    return-void

    :cond_2a
    sget p2, Lx/xg8h;->x3u4:I

    const/4 v1, -0x1

    sput v1, Lx/xg8h;->x3u4:I

    invoke-static {}, Lx/xjcx;->x9xs()V

    if-ne p1, v0, :cond_35

    return-void

    :cond_35
    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object p1

    iget-object p1, p1, Lx/x15f;->x3u4:Lx/x7cd;

    if-eqz p1, :cond_6d

    iget-boolean v0, p1, Lx/x7cd;->x5p9:Z

    if-eqz v0, :cond_6d

    if-ltz p2, :cond_6d

    iget-object v0, p1, Lx/x7cd;->xvkd:[Lx/xe73;

    array-length v0, v0

    if-lt p2, v0, :cond_49

    goto :goto_6d

    :cond_49
    iget-object v0, p1, Lx/x7cd;->xvkd:[Lx/xe73;

    aget-object p2, v0, p2

    if-eqz p2, :cond_6d

    invoke-virtual {p2}, Lx/xe73;->x3u4()Z

    move-result v0

    if-nez v0, :cond_6d

    iget p2, p2, Lx/xe73;->x3u4:I

    const/16 v0, 0x191

    if-eq p2, v0, :cond_5c

    goto :goto_6d

    :cond_5c
    invoke-static {}, Lx/xg8h;->xyhq()Z

    move-result p2

    if-eqz p2, :cond_6d

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lx/x6gh;->x3u4(Lx/x7cd;Z)V

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object p1

    invoke-virtual {p1}, Lx/x15f;->xyhq()V

    :cond_6d
    :goto_6d
    return-void

    :cond_6e
    :goto_6e
    invoke-static {}, Lx/xjcx;->x9xs()V

    if-ne p1, p2, :cond_7c

    invoke-static {}, Lx/x15f;->x3u4()Lx/x15f;

    move-result-object p1

    iget-object p1, p1, Lx/x15f;->x3u4:Lx/x7cd;

    invoke-static {p1}, Lx/xg8h;->x1oh(Lx/x7cd;)V

    :cond_7c
    return-void
.end method
