.class public final Lx/xvdb;
.super Ljava/lang/Object;


# static fields
.field private static x1oh:I

.field private static x3u4:Ljavax/microedition/lcdui/Image;

.field private static x3u4:[I

.field private static x652:I

.field private static x9xs:I

.field private static xv4z:I

.field private static xvkd:Ljavax/microedition/lcdui/Image;


# instance fields
.field public x004:I

.field private x004:Z

.field private x102:I

.field public x3u4:I

.field private x3u4:Lx/xav5;

.field private x3u4:Lx/xfi1;

.field public x3u4:Z

.field private x3u4:[Z

.field private x4qd:I

.field private x4qd:Z

.field private x5p9:I

.field private x9io:I

.field private x9xs:Z

.field private xa7i:I

.field private xaqf:I

.field private xjjj:I

.field private xmrf:I

.field public xvkd:I

.field private xvkd:Lx/xav5;

.field private xvkd:Z

.field private xvkd:[I

.field public xyhq:I

.field private xyhq:Lx/xav5;

.field private xyhq:Z

.field private xz82:I

.field private xz82:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "/mainImage/myTexture2dbtMenu1.png"

    invoke-static {v0}, Lx/xi3g;->xvkd(Ljava/lang/String;)Ljavax/microedition/lcdui/Image;

    move-result-object v0

    sput-object v0, Lx/xvdb;->x3u4:Ljavax/microedition/lcdui/Image;

    const-string v0, "/mainImage/myTexture2dbtMenu2.png"

    invoke-static {v0}, Lx/xi3g;->xvkd(Ljava/lang/String;)Ljavax/microedition/lcdui/Image;

    move-result-object v0

    sput-object v0, Lx/xvdb;->xvkd:Ljavax/microedition/lcdui/Image;

    return-void
.end method

.method public constructor <init>()V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lx/xav5;

    sget-object v1, Lx/x37m;->xjn4:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lx/xav5;-><init>(Ljava/lang/String;I)V

    iput-object v0, p0, Lx/xvdb;->x3u4:Lx/xav5;

    new-instance v0, Lx/xav5;

    sget-object v1, Lx/x37m;->xh1g:Ljava/lang/String;

    sget v3, Lx/xjcx;->x652:I

    add-int/lit8 v3, v3, -0x47

    sget v4, Lx/xjcx;->xaqf:I

    sget v5, Lx/xqfu;->xy1y:I

    sub-int/2addr v4, v5

    add-int/lit8 v4, v4, 0x1

    invoke-direct {v0, v1, v2, v3, v4}, Lx/xav5;-><init>(Ljava/lang/String;III)V

    iput-object v0, p0, Lx/xvdb;->xvkd:Lx/xav5;

    const/4 v0, 0x0

    iput-object v0, p0, Lx/xvdb;->xyhq:Lx/xav5;

    const/4 v0, 0x3

    new-array v0, v0, [I

    iput-object v0, p0, Lx/xvdb;->xvkd:[I

    return-void
.end method

.method private x3u4()Z
    .registers 4

    iget-boolean v0, p0, Lx/xvdb;->x9xs:Z

    const/4 v1, 0x1

    if-nez v0, :cond_11

    sget-object v0, Lx/xvdb;->x3u4:[I

    sget-object v2, Lx/xvdb;->x3u4:[I

    array-length v2, v2

    sub-int/2addr v2, v1

    aget v0, v0, v2

    iget v2, p0, Lx/xvdb;->xyhq:I

    if-gt v0, v2, :cond_22

    :cond_11
    iget-boolean v0, p0, Lx/xvdb;->x9xs:Z

    if-eqz v0, :cond_23

    sget-object v0, Lx/xvdb;->x3u4:[I

    sget-object v2, Lx/xvdb;->x3u4:[I

    array-length v2, v2

    sub-int/2addr v2, v1

    aget v0, v0, v2

    sget v2, Lx/xjcx;->xaqf:I

    if-lt v0, v2, :cond_22

    goto :goto_23

    :cond_22
    return v1

    :cond_23
    :goto_23
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public final x3u4()V
    .registers 12

    invoke-static {}, Lx/x1at;->x3u4()Lx/x1at;

    move-result-object v0

    iget-boolean v0, v0, Lx/x1at;->x9io:Z

    if-eqz v0, :cond_10

    invoke-static {}, Lx/x1at;->x3u4()Lx/x1at;

    move-result-object v0

    iget-boolean v0, v0, Lx/x1at;->x652:Z

    if-nez v0, :cond_2ac

    :cond_10
    iget-boolean v0, p0, Lx/xvdb;->x3u4:Z

    if-eqz v0, :cond_2ac

    invoke-direct {p0}, Lx/xvdb;->x3u4()Z

    move-result v0

    if-nez v0, :cond_2ac

    sget-object v0, Lx/xjcx;->x3u4:[Z

    const/4 v1, 0x2

    aget-boolean v0, v0, v1

    const/4 v2, 0x5

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-nez v0, :cond_ae

    sget-object v0, Lx/xjcx;->x3u4:[Z

    const/4 v5, 0x4

    aget-boolean v0, v0, v5

    if-eqz v0, :cond_2d

    goto/16 :goto_ae

    :cond_2d
    sget-object v0, Lx/xjcx;->x3u4:[Z

    const/16 v5, 0x8

    aget-boolean v0, v0, v5

    if-nez v0, :cond_9b

    sget-object v0, Lx/xjcx;->x3u4:[Z

    const/4 v5, 0x6

    aget-boolean v0, v0, v5

    if-eqz v0, :cond_3d

    goto :goto_9b

    :cond_3d
    sget-object v0, Lx/xjcx;->x3u4:[Z

    aget-boolean v0, v0, v2

    if-eqz v0, :cond_47

    iput v1, p0, Lx/xvdb;->xa7i:I

    goto/16 :goto_f0

    :cond_47
    sget-object v0, Lx/xjcx;->x3u4:[Z

    const/16 v5, 0xc

    aget-boolean v0, v0, v5

    if-eqz v0, :cond_6d

    invoke-static {}, Lx/x1at;->x3u4()Lx/x1at;

    move-result-object v0

    invoke-virtual {v0}, Lx/x1at;->x4qd()Z

    move-result v0

    if-nez v0, :cond_6d

    invoke-direct {p0}, Lx/xvdb;->x3u4()Z

    move-result v0

    if-eqz v0, :cond_60

    return-void

    :cond_60
    iget-object v0, p0, Lx/xvdb;->x3u4:Lx/xav5;

    iget v0, v0, Lx/xav5;->x3u4:I

    if-gtz v0, :cond_68

    iput v1, p0, Lx/xvdb;->xa7i:I

    :cond_68
    :goto_68
    invoke-static {}, Lx/xukx;->x3u4()Lx/xukx;

    goto/16 :goto_f0

    :cond_6d
    invoke-static {}, Lx/x1at;->x3u4()Lx/x1at;

    move-result-object v0

    invoke-virtual {v0}, Lx/x1at;->x4qd()Z

    move-result v0

    if-nez v0, :cond_f0

    iget-boolean v0, p0, Lx/xvdb;->xvkd:Z

    if-nez v0, :cond_f0

    sget-object v0, Lx/xjcx;->x3u4:[Z

    const/16 v5, 0xd

    aget-boolean v0, v0, v5

    if-nez v0, :cond_8b

    iget-object v0, p0, Lx/xvdb;->xvkd:Lx/xav5;

    invoke-static {v0}, Lx/xqfu;->x3u4(Lx/xav5;)Z

    move-result v0

    if-eqz v0, :cond_f0

    :cond_8b
    invoke-direct {p0}, Lx/xvdb;->x3u4()Z

    move-result v0

    if-eqz v0, :cond_92

    return-void

    :cond_92
    iget-boolean v0, p0, Lx/xvdb;->xz82:Z

    if-nez v0, :cond_98

    iput-boolean v3, p0, Lx/xvdb;->xz82:Z

    :cond_98
    iput-boolean v3, p0, Lx/xvdb;->x9xs:Z

    goto :goto_68

    :cond_9b
    :goto_9b
    iget v0, p0, Lx/xvdb;->x3u4:I

    add-int/2addr v0, v3

    iput v0, p0, Lx/xvdb;->x3u4:I

    iget v0, p0, Lx/xvdb;->x3u4:I

    iget-object v5, p0, Lx/xvdb;->x3u4:Lx/xfi1;

    invoke-virtual {v5}, Lx/xfi1;->size()I

    move-result v5

    sub-int/2addr v5, v3

    if-le v0, v5, :cond_c0

    iput v4, p0, Lx/xvdb;->x3u4:I

    goto :goto_c0

    :cond_ae
    :goto_ae
    iget v0, p0, Lx/xvdb;->x3u4:I

    sub-int/2addr v0, v3

    iput v0, p0, Lx/xvdb;->x3u4:I

    iget v0, p0, Lx/xvdb;->x3u4:I

    if-gez v0, :cond_c0

    iget-object v0, p0, Lx/xvdb;->x3u4:Lx/xfi1;

    invoke-virtual {v0}, Lx/xfi1;->size()I

    move-result v0

    sub-int/2addr v0, v3

    iput v0, p0, Lx/xvdb;->x3u4:I

    :cond_c0
    :goto_c0
    iget v0, p0, Lx/xvdb;->x3u4:I

    iget v5, p0, Lx/xvdb;->x4qd:I

    mul-int v0, v0, v5

    iget v5, p0, Lx/xvdb;->x4qd:I

    add-int/2addr v0, v5

    sget v5, Lx/xjcx;->x652:I

    div-int/2addr v5, v1

    sub-int/2addr v0, v5

    sput v0, Lx/xvdb;->x9xs:I

    sget v5, Lx/xvdb;->xv4z:I

    if-le v0, v5, :cond_d7

    sget v0, Lx/xvdb;->xv4z:I

    sput v0, Lx/xvdb;->x9xs:I

    :cond_d7
    sget v0, Lx/xvdb;->x9xs:I

    if-gez v0, :cond_dd

    sput v4, Lx/xvdb;->x9xs:I

    :cond_dd
    iget v0, p0, Lx/xvdb;->x3u4:I

    iget-object v5, p0, Lx/xvdb;->x3u4:Lx/xfi1;

    invoke-virtual {v5}, Lx/xfi1;->size()I

    move-result v5

    sub-int/2addr v5, v3

    if-eq v0, v5, :cond_ec

    iget v0, p0, Lx/xvdb;->x3u4:I

    if-nez v0, :cond_f0

    :cond_ec
    sget v0, Lx/xvdb;->x9xs:I

    sput v0, Lx/xvdb;->x1oh:I

    :cond_f0
    :goto_f0
    sget-object v0, Lx/xjcx;->x3u4:Lx/x9jw;

    iget-object v0, v0, Lx/x9jw;->x3u4:Lx/x004;

    if-eqz v0, :cond_121

    sget-object v0, Lx/xjcx;->x3u4:Lx/x9jw;

    iget-object v0, v0, Lx/x9jw;->x3u4:Lx/x004;

    iget-boolean v0, v0, Lx/x004;->x3u4:Z

    if-eqz v0, :cond_121

    sget-object v0, Lx/xjcx;->x3u4:Lx/x9jw;

    iget-object v0, v0, Lx/x9jw;->x3u4:Lx/x004;

    iget v0, v0, Lx/x004;->x004:I

    sget-object v5, Lx/xjcx;->x3u4:Lx/x9jw;

    iget-object v5, v5, Lx/x9jw;->x3u4:Lx/x004;

    iget v5, v5, Lx/x004;->x3u4:I

    add-int/2addr v5, v1

    sget-object v6, Lx/xjcx;->x3u4:Lx/x9jw;

    iget-object v6, v6, Lx/x9jw;->x3u4:Lx/x004;

    iget v6, v6, Lx/x004;->xz82:I

    invoke-static {v0, v4, v5, v6}, Lx/xjcx;->x3u4(IIII)Z

    move-result v0

    if-nez v0, :cond_118

    goto :goto_121

    :cond_118
    sget-object v0, Lx/xjcx;->x3u4:Lx/x9jw;

    iget-object v0, v0, Lx/x9jw;->x3u4:Lx/x004;

    invoke-virtual {v0}, Lx/x004;->xvkd()V

    const/4 v0, 0x0

    goto :goto_122

    :cond_121
    :goto_121
    const/4 v0, 0x1

    :goto_122
    iget-boolean v5, p0, Lx/xvdb;->xvkd:Z

    if-nez v5, :cond_160

    sget-boolean v5, Lx/xjcx;->x652:Z

    if-eqz v5, :cond_160

    iget v5, p0, Lx/xvdb;->xvkd:I

    iget v6, p0, Lx/xvdb;->xyhq:I

    iget v7, p0, Lx/xvdb;->xaqf:I

    iget v8, p0, Lx/xvdb;->xz82:I

    invoke-static {v5, v6, v7, v8}, Lx/xjcx;->xvkd(IIII)Z

    move-result v5

    if-nez v5, :cond_160

    iget-boolean v5, p0, Lx/xvdb;->xyhq:Z

    if-nez v5, :cond_160

    invoke-static {}, Lx/x1at;->x3u4()Lx/x1at;

    move-result-object v5

    invoke-virtual {v5}, Lx/x1at;->x4qd()Z

    move-result v5

    if-nez v5, :cond_160

    if-lez v0, :cond_160

    invoke-direct {p0}, Lx/xvdb;->x3u4()Z

    move-result v0

    if-nez v0, :cond_2ac

    iput v4, p0, Lx/xvdb;->x9io:I

    iput v4, p0, Lx/xvdb;->x102:I

    iput-boolean v4, p0, Lx/xvdb;->xyhq:Z

    invoke-static {}, Lx/xjcx;->x652()V

    iput-boolean v3, p0, Lx/xvdb;->x9xs:Z

    iput-boolean v3, p0, Lx/xvdb;->xz82:Z

    invoke-static {}, Lx/xukx;->x3u4()Lx/xukx;

    goto/16 :goto_2ac

    :cond_160
    sget-boolean v0, Lx/xjcx;->x1oh:Z

    const/16 v5, -0x3e8

    const/4 v6, -0x1

    if-eqz v0, :cond_20c

    iget-boolean v0, p0, Lx/xvdb;->xyhq:Z

    if-nez v0, :cond_19b

    iget v0, p0, Lx/xvdb;->xvkd:I

    iget v7, p0, Lx/xvdb;->xyhq:I

    iget v8, p0, Lx/xvdb;->xaqf:I

    iget v9, p0, Lx/xvdb;->xz82:I

    invoke-static {v0, v7, v8, v9}, Lx/xjcx;->xvkd(IIII)Z

    move-result v0

    if-eqz v0, :cond_19b

    const/4 v0, 0x0

    :goto_17a
    iget-object v7, p0, Lx/xvdb;->xvkd:[I

    array-length v7, v7

    if-lt v0, v7, :cond_192

    sget v0, Lx/xjcx;->xvkd:I

    iput v0, p0, Lx/xvdb;->x9io:I

    iput-boolean v3, p0, Lx/xvdb;->xyhq:Z

    iget v0, p0, Lx/xvdb;->x5p9:I

    if-eqz v0, :cond_18b

    const/4 v0, 0x1

    goto :goto_18c

    :cond_18b
    const/4 v0, 0x0

    :goto_18c
    iput-boolean v0, p0, Lx/xvdb;->x004:Z

    iput v4, p0, Lx/xvdb;->x5p9:I

    goto/16 :goto_20c

    :cond_192
    iget-object v7, p0, Lx/xvdb;->xvkd:[I

    sget v8, Lx/xjcx;->xvkd:I

    aput v8, v7, v4

    add-int/lit8 v0, v0, 0x1

    goto :goto_17a

    :cond_19b
    iget-boolean v0, p0, Lx/xvdb;->xyhq:Z

    if-eqz v0, :cond_20c

    iget v0, p0, Lx/xvdb;->x102:I

    add-int/2addr v0, v3

    iput v0, p0, Lx/xvdb;->x102:I

    iget v0, p0, Lx/xvdb;->x102:I

    if-le v0, v2, :cond_1c1

    iget v0, p0, Lx/xvdb;->x9io:I

    sget v7, Lx/xjcx;->xvkd:I

    if-ne v0, v7, :cond_1c1

    iget-boolean v0, p0, Lx/xvdb;->x004:Z

    if-nez v0, :cond_1c1

    iput v5, p0, Lx/xvdb;->x9io:I

    sget v0, Lx/xvdb;->x9xs:I

    sget v7, Lx/xjcx;->xvkd:I

    add-int/2addr v0, v7

    iget v7, p0, Lx/xvdb;->xvkd:I

    sub-int/2addr v0, v7

    iget v7, p0, Lx/xvdb;->x4qd:I

    div-int/2addr v0, v7

    iput v0, p0, Lx/xvdb;->x3u4:I

    :cond_1c1
    sget v0, Lx/xjcx;->xvkd:I

    iget-object v7, p0, Lx/xvdb;->xvkd:[I

    aget v7, v7, v4

    sub-int/2addr v0, v7

    if-eqz v0, :cond_1d0

    iget v7, p0, Lx/xvdb;->x3u4:I

    if-eq v7, v6, :cond_1d0

    iput v6, p0, Lx/xvdb;->x3u4:I

    :cond_1d0
    iget-object v7, p0, Lx/xvdb;->xvkd:[I

    array-length v7, v7

    sub-int/2addr v7, v3

    :goto_1d4
    iget-object v8, p0, Lx/xvdb;->xvkd:[I

    if-gtz v7, :cond_201

    sget v7, Lx/xjcx;->xvkd:I

    aput v7, v8, v4

    sget v7, Lx/xvdb;->x9xs:I

    sub-int/2addr v7, v0

    sput v7, Lx/xvdb;->x9xs:I

    if-gez v7, :cond_1e5

    sput v4, Lx/xvdb;->x9xs:I

    :cond_1e5
    sget v7, Lx/xvdb;->x9xs:I

    sget v8, Lx/xvdb;->xv4z:I

    if-le v7, v8, :cond_1ef

    sget v7, Lx/xvdb;->xv4z:I

    sput v7, Lx/xvdb;->x9xs:I

    :cond_1ef
    sget v7, Lx/xvdb;->x1oh:I

    if-ltz v7, :cond_1f9

    sget v7, Lx/xvdb;->x1oh:I

    sget v8, Lx/xvdb;->xv4z:I

    if-le v7, v8, :cond_1fb

    :cond_1f9
    div-int/lit8 v0, v0, 0x2

    :cond_1fb
    sget v7, Lx/xvdb;->x1oh:I

    sub-int/2addr v7, v0

    sput v7, Lx/xvdb;->x1oh:I

    goto :goto_20c

    :cond_201
    iget-object v9, p0, Lx/xvdb;->xvkd:[I

    add-int/lit8 v10, v7, -0x1

    aget v9, v9, v10

    aput v9, v8, v7

    add-int/lit8 v7, v7, -0x1

    goto :goto_1d4

    :cond_20c
    :goto_20c
    sget-boolean v0, Lx/xjcx;->x652:Z

    if-eqz v0, :cond_2a6

    iget-boolean v0, p0, Lx/xvdb;->xyhq:Z

    if-eqz v0, :cond_2a6

    sget v0, Lx/xjcx;->xvkd:I

    iget-object v7, p0, Lx/xvdb;->xvkd:[I

    aget v7, v7, v4

    sub-int/2addr v0, v7

    sput-boolean v4, Lx/xjcx;->x652:Z

    invoke-static {v0}, Lx/x7ug;->x9xs(I)I

    move-result v0

    const/16 v7, 0x14

    const/16 v8, 0xa

    if-ge v0, v7, :cond_250

    sget v0, Lx/xjcx;->xvkd:I

    iget v9, p0, Lx/xvdb;->x9io:I

    sub-int/2addr v0, v9

    invoke-static {v0}, Lx/x7ug;->x9xs(I)I

    move-result v0

    if-ge v0, v7, :cond_250

    iget-boolean v0, p0, Lx/xvdb;->x004:Z

    if-nez v0, :cond_250

    iput v4, p0, Lx/xvdb;->x5p9:I

    sget v0, Lx/xvdb;->x1oh:I

    sput v0, Lx/xvdb;->x9xs:I

    iput v5, p0, Lx/xvdb;->x9io:I

    sget v0, Lx/xvdb;->x9xs:I

    sget v1, Lx/xjcx;->xvkd:I

    add-int/2addr v0, v1

    iget v1, p0, Lx/xvdb;->xvkd:I

    sub-int/2addr v0, v1

    iget v1, p0, Lx/xvdb;->x4qd:I

    div-int/2addr v0, v1

    iput v0, p0, Lx/xvdb;->x3u4:I

    iput v4, p0, Lx/xvdb;->x102:I

    iput v8, p0, Lx/xvdb;->xa7i:I

    goto :goto_2a0

    :cond_250
    iget v0, p0, Lx/xvdb;->x3u4:I

    if-eq v0, v6, :cond_25d

    iget v0, p0, Lx/xvdb;->x102:I

    if-le v0, v2, :cond_25d

    iput v4, p0, Lx/xvdb;->x102:I

    iput v3, p0, Lx/xvdb;->xa7i:I

    goto :goto_2a0

    :cond_25d
    iget v0, p0, Lx/xvdb;->x3u4:I

    if-ne v0, v6, :cond_2a0

    iget-boolean v0, p0, Lx/xvdb;->x004:Z

    if-nez v0, :cond_2a0

    sget v0, Lx/xvdb;->x1oh:I

    if-gez v0, :cond_26c

    sput v4, Lx/xvdb;->x9xs:I

    goto :goto_2a0

    :cond_26c
    sget v0, Lx/xvdb;->x1oh:I

    sget v2, Lx/xvdb;->xv4z:I

    if-le v0, v2, :cond_277

    sget v0, Lx/xvdb;->xv4z:I

    sput v0, Lx/xvdb;->x9xs:I

    goto :goto_2a0

    :cond_277
    sget v0, Lx/xjcx;->xvkd:I

    iget-object v2, p0, Lx/xvdb;->xvkd:[I

    aget v2, v2, v4

    sub-int/2addr v0, v2

    iget-object v2, p0, Lx/xvdb;->xvkd:[I

    aget v2, v2, v4

    iget-object v5, p0, Lx/xvdb;->xvkd:[I

    aget v5, v5, v3

    sub-int/2addr v2, v5

    add-int/2addr v0, v2

    iget-object v2, p0, Lx/xvdb;->xvkd:[I

    aget v2, v2, v3

    iget-object v3, p0, Lx/xvdb;->xvkd:[I

    aget v1, v3, v1

    sub-int/2addr v2, v1

    add-int/2addr v0, v2

    if-le v0, v8, :cond_295

    goto :goto_29b

    :cond_295
    const/16 v8, -0xa

    if-ge v0, v8, :cond_29a

    goto :goto_29b

    :cond_29a
    const/4 v8, 0x0

    :goto_29b
    neg-int v0, v8

    mul-int/lit8 v0, v0, 0x64

    iput v0, p0, Lx/xvdb;->x5p9:I

    :cond_2a0
    :goto_2a0
    iput-boolean v4, p0, Lx/xvdb;->xyhq:Z

    iput v4, p0, Lx/xvdb;->x102:I

    sput-boolean v4, Lx/xjcx;->x652:Z

    :cond_2a6
    invoke-static {}, Lx/xjcx;->x004()V

    invoke-static {}, Lx/xjcx;->x4qd()V

    :cond_2ac
    :goto_2ac
    return-void
.end method

.method public final x3u4(Lx/xfi1;)V
    .registers 9

    iget-boolean v0, p0, Lx/xvdb;->x3u4:Z

    if-nez v0, :cond_11b

    const/4 v0, 0x0

    iput-boolean v0, p0, Lx/xvdb;->x9xs:Z

    iput-boolean v0, p0, Lx/xvdb;->x4qd:Z

    iput-boolean v0, p0, Lx/xvdb;->xz82:Z

    iput v0, p0, Lx/xvdb;->x004:I

    const/4 v0, -0x1

    iput v0, p0, Lx/xvdb;->x3u4:I

    const/4 v0, 0x0

    iput v0, p0, Lx/xvdb;->xa7i:I

    if-nez p1, :cond_vec_ok

    return-void

    :cond_vec_ok
    invoke-virtual {p1}, Lx/xfi1;->size()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_2e

    iput v0, p0, Lx/xvdb;->x3u4:I

    invoke-virtual {p1, v0}, Lx/xfi1;->elementAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lx/xav5;

    if-eqz v1, :cond_2e

    iget-object v3, v1, Lx/xav5;->x3u4:Ljava/lang/String;

    sget-object v4, Lx/x37m;->xj9x:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2e

    invoke-virtual {v1}, Lx/xav5;->x3u4()V

    iput-boolean v0, p0, Lx/xvdb;->x3u4:Z

    return-void

    :cond_2e
    invoke-static {}, Lx/xukx;->x3u4()Lx/xukx;

    move-result-object v1

    invoke-virtual {v1}, Lx/xukx;->x7ug()V

    invoke-virtual {p1}, Lx/xfi1;->size()I

    move-result v1

    new-array v1, v1, [Z

    iput-object v1, p0, Lx/xvdb;->x3u4:[Z

    const/4 v1, 0x0

    :goto_3e
    iget-object v3, p0, Lx/xvdb;->x3u4:[Z

    array-length v3, v3

    if-lt v1, v3, :cond_113

    iput-boolean v0, p0, Lx/xvdb;->xvkd:Z

    const/4 v1, 0x0

    sput-object v1, Lx/x004;->x3u4:Lx/x004;

    sget-object v1, Lx/xm3y;->xvkd:Lx/xfi1;

    invoke-virtual {v1}, Lx/xfi1;->x3u4()V

    sget-object v1, Lx/xm3y;->x004:Lx/xfi1;

    invoke-virtual {v1}, Lx/xfi1;->x3u4()V

    invoke-static {}, Lx/xpw6;->xvkd()V

    invoke-virtual {p1}, Lx/xfi1;->size()I

    move-result v1

    if-eqz v1, :cond_11b

    iput-object p1, p0, Lx/xvdb;->x3u4:Lx/xfi1;

    const/16 v1, 0x3c

    iput v1, p0, Lx/xvdb;->x4qd:I

    iput v1, p0, Lx/xvdb;->xz82:I

    const/4 v1, 0x0

    :goto_64
    invoke-virtual {p1}, Lx/xfi1;->size()I

    move-result v3

    if-lt v1, v3, :cond_f2

    invoke-virtual {p1}, Lx/xfi1;->size()I

    move-result v1

    new-array v1, v1, [I

    sput-object v1, Lx/xvdb;->x3u4:[I

    sget v1, Lx/xjcx;->x652:I

    invoke-virtual {p1}, Lx/xfi1;->size()I

    move-result v3

    iget v4, p0, Lx/xvdb;->x4qd:I

    mul-int v3, v3, v4

    sub-int/2addr v1, v3

    div-int/lit8 v1, v1, 0x2

    iput v1, p0, Lx/xvdb;->xvkd:I

    iget v1, p0, Lx/xvdb;->xvkd:I

    if-gtz v1, :cond_87

    iput v2, p0, Lx/xvdb;->xvkd:I

    :cond_87
    sget v1, Lx/xjcx;->xaqf:I

    iget v3, p0, Lx/xvdb;->xz82:I

    sub-int/2addr v1, v3

    sget v3, Lx/x9fj;->x3u4:I

    add-int/2addr v3, v2

    sub-int/2addr v1, v3

    sub-int/2addr v1, v2

    iput v1, p0, Lx/xvdb;->xyhq:I

    sget-boolean v1, Lx/xjcx;->x004:Z

    if-eqz v1, :cond_9d

    iget v1, p0, Lx/xvdb;->xyhq:I

    add-int/lit8 v1, v1, -0x3

    iput v1, p0, Lx/xvdb;->xyhq:I

    :cond_9d
    iget v1, p0, Lx/xvdb;->xyhq:I

    add-int/lit8 v1, v1, 0x1b

    iput v1, p0, Lx/xvdb;->xyhq:I

    const/4 v1, 0x0

    :goto_a4
    sget-object v3, Lx/xvdb;->x3u4:[I

    array-length v3, v3

    if-lt v1, v3, :cond_e9

    iput-boolean v2, p0, Lx/xvdb;->x3u4:Z

    iput v0, p0, Lx/xvdb;->x3u4:I

    iget-object v1, p0, Lx/xvdb;->x3u4:Lx/xfi1;

    invoke-virtual {v1}, Lx/xfi1;->size()I

    move-result v1

    iget v3, p0, Lx/xvdb;->x4qd:I

    mul-int v1, v1, v3

    sget v3, Lx/xjcx;->x652:I

    sub-int/2addr v1, v3

    sput v1, Lx/xvdb;->xv4z:I

    if-gez v1, :cond_c0

    sput v0, Lx/xvdb;->xv4z:I

    :cond_c0
    sput v0, Lx/xvdb;->x9xs:I

    sput v0, Lx/xvdb;->x1oh:I

    const/16 v0, 0x32

    sput v0, Lx/xvdb;->x652:I

    invoke-virtual {p1}, Lx/xfi1;->size()I

    move-result p1

    iget v0, p0, Lx/xvdb;->x4qd:I

    mul-int p1, p1, v0

    sub-int/2addr p1, v2

    iput p1, p0, Lx/xvdb;->xaqf:I

    iget p1, p0, Lx/xvdb;->xaqf:I

    sget v0, Lx/xjcx;->x652:I

    add-int/lit8 v0, v0, -0x2

    if-le p1, v0, :cond_e1

    sget p1, Lx/xjcx;->x652:I

    add-int/lit8 p1, p1, -0x2

    iput p1, p0, Lx/xvdb;->xaqf:I

    :cond_e1
    sget-boolean p1, Lx/xjcx;->x004:Z

    if-eqz p1, :cond_11b

    const/4 p1, -0x1

    iput p1, p0, Lx/xvdb;->x3u4:I

    goto :goto_11b

    :cond_e9
    sget-object v3, Lx/xvdb;->x3u4:[I

    sget v4, Lx/xjcx;->xaqf:I

    aput v4, v3, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_a4

    :cond_f2
    invoke-virtual {p1, v1}, Lx/xfi1;->elementAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lx/xav5;

    iput-boolean v0, v3, Lx/xav5;->xvkd:Z

    sget-object v4, Lx/xfp4;->xa7i:Lx/xfp4;

    iget-object v5, v3, Lx/xav5;->x3u4:Ljava/lang/String;

    invoke-virtual {v4, v5}, Lx/xfp4;->x3u4(Ljava/lang/String;)I

    sget-object v4, Lx/xfp4;->xa7i:Lx/xfp4;

    iget-object v5, v3, Lx/xav5;->x3u4:Ljava/lang/String;

    iget v6, p0, Lx/xvdb;->x4qd:I

    add-int/lit8 v6, v6, -0xa

    invoke-virtual {v4, v5, v6}, Lx/xfp4;->x3u4(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lx/xav5;->x3u4:[Ljava/lang/String;

    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_64

    :cond_113
    iget-object v3, p0, Lx/xvdb;->x3u4:[Z

    aput-boolean v0, v3, v1

    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_3e

    :cond_11b
    :goto_11b
    return-void
.end method

.method public final x3u4(Lx/xfi1;I)V
    .registers 3

    invoke-virtual {p0, p1}, Lx/xvdb;->x3u4(Lx/xfi1;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lx/xvdb;->xvkd:Z

    return-void
.end method

.method public final x3u4(Lx/xfi1;II)V
    .registers 4

    invoke-virtual {p0, p1}, Lx/xvdb;->x3u4(Lx/xfi1;)V

    iput p2, p0, Lx/xvdb;->xvkd:I

    iput p3, p0, Lx/xvdb;->xyhq:I

    :goto_7
    iget p1, p0, Lx/xvdb;->xyhq:I

    iget p2, p0, Lx/xvdb;->xz82:I

    add-int/2addr p1, p2

    sget p2, Lx/xjcx;->xaqf:I

    if-gt p1, p2, :cond_11

    return-void

    :cond_11
    iget p1, p0, Lx/xvdb;->xyhq:I

    add-int/lit8 p1, p1, -0x2

    iput p1, p0, Lx/xvdb;->xyhq:I

    goto :goto_7
.end method

.method public final x3u4(Lx/xrin;)V
    .registers 14

    invoke-static {}, Lx/x1at;->x3u4()Lx/x1at;

    move-result-object v0

    iget-boolean v0, v0, Lx/x1at;->x9io:Z

    if-eqz v0, :cond_10

    invoke-static {}, Lx/x1at;->x3u4()Lx/x1at;

    move-result-object v0

    iget-boolean v0, v0, Lx/x1at;->x652:Z

    if-nez v0, :cond_3a

    :cond_10
    invoke-virtual {p1}, Lx/xrin;->x3u4()I

    move-result v0

    neg-int v0, v0

    invoke-virtual {p1}, Lx/xrin;->xvkd()I

    move-result v2

    neg-int v2, v2

    invoke-virtual {p1, v0, v2}, Lx/xrin;->x3u4(II)V

    sget v0, Lx/xvdb;->x1oh:I

    neg-int v0, v0

    const/4 v6, 0x0

    invoke-virtual {p1, v0, v6}, Lx/xrin;->x3u4(II)V

    const/4 v7, 0x0

    :goto_25
    iget-object v0, p0, Lx/xvdb;->x3u4:Lx/xfi1;

    invoke-virtual {v0}, Lx/xfi1;->size()I

    move-result v0

    if-lt v7, v0, :cond_3b

    invoke-virtual {p1}, Lx/xrin;->x3u4()I

    move-result v0

    neg-int v0, v0

    invoke-virtual {p1}, Lx/xrin;->xvkd()I

    move-result v2

    neg-int v2, v2

    invoke-virtual {p1, v0, v2}, Lx/xrin;->x3u4(II)V

    :cond_3a
    return-void

    :cond_3b
    iget-object v0, p0, Lx/xvdb;->x3u4:Lx/xfi1;

    if-eqz v0, :cond_skip_paint_item

    invoke-virtual {v0}, Lx/xfi1;->size()I

    move-result v2

    if-ge v7, v2, :cond_skip_paint_item

    sget-object v0, Lx/xvdb;->x3u4:[I

    if-eqz v0, :cond_skip_paint_item

    array-length v0, v0

    if-ge v7, v0, :cond_skip_paint_item

    iget v0, p0, Lx/xvdb;->x3u4:I

    iget v2, p0, Lx/xvdb;->xvkd:I

    const/4 v3, 0x1

    if-ne v7, v0, :cond_4f

    sget-object v0, Lx/xvdb;->xvkd:Ljavax/microedition/lcdui/Image;

    iget v4, p0, Lx/xvdb;->x4qd:I

    mul-int v4, v4, v7

    add-int/2addr v2, v4

    add-int/2addr v2, v3

    sget-object v4, Lx/xvdb;->x3u4:[I

    aget v4, v4, v7

    goto :goto_5b

    :cond_4f
    sget-object v0, Lx/xvdb;->x3u4:Ljavax/microedition/lcdui/Image;

    iget v4, p0, Lx/xvdb;->x4qd:I

    mul-int v4, v4, v7

    add-int/2addr v2, v4

    add-int/2addr v2, v3

    sget-object v4, Lx/xvdb;->x3u4:[I

    aget v4, v4, v7

    :goto_5b
    add-int/2addr v4, v3

    invoke-virtual {p1, v0, v2, v4, v6}, Lx/xrin;->x3u4(Ljavax/microedition/lcdui/Image;III)V

    iget-object v0, p0, Lx/xvdb;->x3u4:Lx/xfi1;

    invoke-virtual {v0, v7}, Lx/xfi1;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Lx/xav5;

    iget-object v0, v8, Lx/xav5;->x3u4:[Ljava/lang/String;

    if-nez v0, :cond_7a

    new-array v0, v3, [Ljava/lang/String;

    iget-object v2, p0, Lx/xvdb;->x3u4:Lx/xfi1;

    invoke-virtual {v2, v7}, Lx/xfi1;->elementAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lx/xav5;

    iget-object v2, v2, Lx/xav5;->x3u4:Ljava/lang/String;

    aput-object v2, v0, v6

    :cond_7a
    move-object v9, v0

    sget-object v0, Lx/xvdb;->x3u4:[I

    aget v0, v0, v7

    iget v2, p0, Lx/xvdb;->xz82:I

    array-length v4, v9

    mul-int/lit8 v4, v4, 0xe

    sub-int/2addr v2, v4

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v0, v2

    add-int/lit8 v10, v0, 0x1

    const/4 v11, 0x0

    :goto_8b
    array-length v0, v9

    if-lt v11, v0, :cond_91

    :cond_skip_paint_item
    add-int/lit8 v7, v7, 0x1

    goto :goto_25

    :cond_91
    iget v0, p0, Lx/xvdb;->x3u4:I

    if-ne v7, v0, :cond_ae

    sget-object v0, Lx/xfp4;->x9xs:Lx/xfp4;

    aget-object v2, v9, v11

    iget v3, p0, Lx/xvdb;->xvkd:I

    iget v4, p0, Lx/xvdb;->x4qd:I

    mul-int v4, v4, v7

    add-int/2addr v3, v4

    iget v4, p0, Lx/xvdb;->x4qd:I

    div-int/lit8 v4, v4, 0x2

    add-int/2addr v3, v4

    mul-int/lit8 v4, v11, 0xe

    add-int/2addr v4, v10

    :goto_a8
    const/4 v5, 0x2

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Lx/xfp4;->x3u4(Lx/xrin;Ljava/lang/String;III)V

    goto :goto_cc

    :cond_ae
    iget-boolean v0, v8, Lx/xav5;->x3u4:Z

    if-eqz v0, :cond_b7

    sget-object v0, Lx/xfp4;->x3u4:Lx/xfp4;

    aget-object v2, v9, v11

    goto :goto_bb

    :cond_b7
    sget-object v0, Lx/xfp4;->xz82:Lx/xfp4;

    aget-object v2, v9, v11

    :goto_bb
    iget v1, p0, Lx/xvdb;->xvkd:I

    iget v3, p0, Lx/xvdb;->x4qd:I

    mul-int v3, v3, v7

    add-int/2addr v1, v3

    iget v3, p0, Lx/xvdb;->x4qd:I

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v3, v1

    mul-int/lit8 v1, v11, 0xe

    add-int v4, v10, v1

    goto :goto_a8

    :goto_cc
    add-int/lit8 v11, v11, 0x1

    goto :goto_8b
.end method

.method public final xvkd()V
    .registers 8

    iget v0, p0, Lx/xvdb;->x5p9:I

    const/4 v1, 0x0

    if-eqz v0, :cond_3b

    iget-boolean v0, p0, Lx/xvdb;->xyhq:Z

    if-nez v0, :cond_3b

    sget v0, Lx/xvdb;->x9xs:I

    iget v2, p0, Lx/xvdb;->x5p9:I

    const/16 v3, 0x64

    div-int/2addr v2, v3

    add-int/2addr v0, v2

    sput v0, Lx/xvdb;->x9xs:I

    if-gez v0, :cond_18

    sput v1, Lx/xvdb;->x9xs:I

    goto :goto_27

    :cond_18
    sget v0, Lx/xvdb;->x9xs:I

    sget v2, Lx/xvdb;->xv4z:I

    if-le v0, v2, :cond_23

    sget v0, Lx/xvdb;->xv4z:I

    sput v0, Lx/xvdb;->x9xs:I

    goto :goto_27

    :cond_23
    sget v0, Lx/xvdb;->x9xs:I

    sput v0, Lx/xvdb;->x1oh:I

    :goto_27
    iget v0, p0, Lx/xvdb;->x5p9:I

    mul-int/lit8 v0, v0, 0x9

    div-int/lit8 v0, v0, 0xa

    iput v0, p0, Lx/xvdb;->x5p9:I

    iget v0, p0, Lx/xvdb;->x5p9:I

    if-ge v0, v3, :cond_3b

    iget v0, p0, Lx/xvdb;->x5p9:I

    const/16 v2, -0x64

    if-le v0, v2, :cond_3b

    iput v1, p0, Lx/xvdb;->x5p9:I

    :cond_3b
    sget v0, Lx/xvdb;->x1oh:I

    sget v2, Lx/xvdb;->x9xs:I

    if-eq v0, v2, :cond_64

    iget-boolean v0, p0, Lx/xvdb;->xyhq:Z

    if-nez v0, :cond_64

    sget v0, Lx/xvdb;->x9xs:I

    sget v2, Lx/xvdb;->x1oh:I

    sub-int/2addr v0, v2

    shl-int/lit8 v0, v0, 0x2

    iput v0, p0, Lx/xvdb;->xjjj:I

    iget v0, p0, Lx/xvdb;->xmrf:I

    iget v2, p0, Lx/xvdb;->xjjj:I

    add-int/2addr v0, v2

    iput v0, p0, Lx/xvdb;->xmrf:I

    sget v0, Lx/xvdb;->x1oh:I

    iget v2, p0, Lx/xvdb;->xmrf:I

    shr-int/lit8 v2, v2, 0x4

    add-int/2addr v0, v2

    sput v0, Lx/xvdb;->x1oh:I

    iget v0, p0, Lx/xvdb;->xmrf:I

    and-int/lit8 v0, v0, 0xf

    iput v0, p0, Lx/xvdb;->xmrf:I

    :cond_64
    iget-boolean v0, p0, Lx/xvdb;->x9xs:Z

    iget v2, p0, Lx/xvdb;->x004:I

    const/4 v3, 0x0

    const/4 v4, 0x1

    add-int/2addr v2, v4

    iput v2, p0, Lx/xvdb;->x004:I

    if-nez v0, :cond_a8

    const/4 v0, 0x0

    :goto_70
    sget-object v2, Lx/xvdb;->x3u4:[I

    array-length v2, v2

    if-lt v0, v2, :cond_85

    sget-object v0, Lx/xvdb;->x3u4:[I

    sget-object v2, Lx/xvdb;->x3u4:[I

    array-length v2, v2

    sub-int/2addr v2, v4

    aget v0, v0, v2

    iget v2, p0, Lx/xvdb;->xyhq:I

    if-gt v0, v2, :cond_108

    iput v1, p0, Lx/xvdb;->x004:I

    goto/16 :goto_108

    :cond_85
    sget-object v2, Lx/xvdb;->x3u4:[I

    aget v2, v2, v0

    iget v5, p0, Lx/xvdb;->xyhq:I

    if-le v2, v5, :cond_a5

    sget-object v2, Lx/xvdb;->x3u4:[I

    aget v2, v2, v0

    iget v5, p0, Lx/xvdb;->xyhq:I

    sub-int/2addr v2, v5

    shr-int/2addr v2, v4

    if-gtz v2, :cond_98

    const/4 v2, 0x1

    :cond_98
    iget v5, p0, Lx/xvdb;->x004:I

    if-le v5, v0, :cond_a5

    sget-object v5, Lx/xvdb;->x3u4:[I

    sget-object v6, Lx/xvdb;->x3u4:[I

    aget v6, v6, v0

    sub-int/2addr v6, v2

    aput v6, v5, v0

    :cond_a5
    add-int/lit8 v0, v0, 0x1

    goto :goto_70

    :cond_a8
    const/4 v0, 0x0

    :goto_a9
    sget-object v2, Lx/xvdb;->x3u4:[I

    array-length v2, v2

    if-lt v0, v2, :cond_154

    sget-object v0, Lx/xvdb;->x3u4:[I

    sget-object v2, Lx/xvdb;->x3u4:[I

    array-length v2, v2

    sub-int/2addr v2, v4

    aget v0, v0, v2

    sget v2, Lx/xjcx;->xaqf:I

    if-lt v0, v2, :cond_108

    iput v1, p0, Lx/xvdb;->x004:I

    iput-boolean v1, p0, Lx/xvdb;->x9xs:Z

    iput-boolean v1, p0, Lx/xvdb;->x3u4:Z

    invoke-static {}, Lx/xpw6;->xvkd()V

    iget-boolean v0, p0, Lx/xvdb;->xz82:Z

    if-eqz v0, :cond_dc

    sget-object v0, Lx/xjcx;->x3u4:Lx/x9jw;

    iput-object v3, v0, Lx/x9jw;->x3u4:Lx/x004;

    sput-object v3, Lx/xyhq;->x3u4:Lx/x004;

    sget-object v0, Lx/xjcx;->xvkd:Lx/x9jw;

    if-eqz v0, :cond_108

    sget-object v0, Lx/xjcx;->xvkd:Lx/x9jw;

    iget-object v0, v0, Lx/x9jw;->x3u4:Lx/x004;

    if-eqz v0, :cond_108

    sget-object v0, Lx/xjcx;->xvkd:Lx/x9jw;

    iput-object v3, v0, Lx/x9jw;->x3u4:Lx/x004;

    goto :goto_108

    :cond_dc
    iget-boolean v0, p0, Lx/xvdb;->x4qd:Z

    if-eqz v0, :cond_108

    sget-object v0, Lx/xjcx;->x3u4:Lx/x9jw;

    iput-object v3, v0, Lx/x9jw;->x3u4:Lx/x004;

    sget-object v0, Lx/xjcx;->xvkd:Lx/x9jw;

    if-eqz v0, :cond_f2

    sget-object v0, Lx/xjcx;->xvkd:Lx/x9jw;

    iget-object v0, v0, Lx/x9jw;->x3u4:Lx/x004;

    if-eqz v0, :cond_f2

    sget-object v0, Lx/xjcx;->xvkd:Lx/x9jw;

    iput-object v3, v0, Lx/x9jw;->x3u4:Lx/x004;

    :cond_f2
    iget-object v0, p0, Lx/xvdb;->x3u4:Lx/xfi1;

    if-eqz v0, :cond_108

    iget v2, p0, Lx/xvdb;->x3u4:I

    if-ltz v2, :cond_108

    invoke-virtual {v0}, Lx/xfi1;->size()I

    move-result v0

    if-ge v2, v0, :cond_108

    iget-object v0, p0, Lx/xvdb;->x3u4:Lx/xfi1;

    iget v2, p0, Lx/xvdb;->x3u4:I

    invoke-virtual {v0, v2}, Lx/xfi1;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lx/xav5;

    if-eqz v0, :cond_108

    invoke-static {}, Lx/xukx;->x3u4()Lx/xukx;

    invoke-virtual {v0}, Lx/xav5;->x3u4()V

    :cond_108
    :goto_108
    sget v0, Lx/xvdb;->x652:I

    if-eqz v0, :cond_115

    sget v0, Lx/xvdb;->x652:I

    shr-int/2addr v0, v4

    sput v0, Lx/xvdb;->x652:I

    if-gez v0, :cond_115

    sput v1, Lx/xvdb;->x652:I

    :cond_115
    invoke-direct {p0}, Lx/xvdb;->x3u4()Z

    move-result v0

    if-nez v0, :cond_153

    iget v0, p0, Lx/xvdb;->xa7i:I

    if-lez v0, :cond_153

    iget v0, p0, Lx/xvdb;->xa7i:I

    sub-int/2addr v0, v4

    iput v0, p0, Lx/xvdb;->xa7i:I

    iget v0, p0, Lx/xvdb;->xa7i:I

    if-nez v0, :cond_153

    iget-object v0, p0, Lx/xvdb;->x3u4:[Z

    if-eqz v0, :cond_13d

    iget v1, p0, Lx/xvdb;->x3u4:I

    if-ltz v1, :cond_13d

    array-length v2, v0

    if-ge v1, v2, :cond_13d

    aget-boolean v0, v0, v1

    if-nez v0, :cond_13d

    iput-boolean v4, p0, Lx/xvdb;->x9xs:Z

    iput-boolean v4, p0, Lx/xvdb;->x4qd:Z

    sget-object v0, Lx/xjcx;->x3u4:Lx/x9jw;

    iput-object v3, v0, Lx/x9jw;->x3u4:Lx/x004;

    return-void

    :cond_13d
    invoke-static {}, Lx/xpw6;->xvkd()V

    iget-object v0, p0, Lx/xvdb;->x3u4:Lx/xfi1;

    if-eqz v0, :cond_153

    iget v1, p0, Lx/xvdb;->x3u4:I

    if-ltz v1, :cond_153

    invoke-virtual {v0}, Lx/xfi1;->size()I

    move-result v2

    if-ge v1, v2, :cond_153

    invoke-virtual {v0, v1}, Lx/xfi1;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lx/xav5;

    if-eqz v0, :cond_153

    invoke-virtual {v0}, Lx/xav5;->x3u4()V

    :cond_153
    return-void

    :cond_154
    sget-object v2, Lx/xvdb;->x3u4:[I

    aget v2, v2, v0

    sget v5, Lx/xjcx;->xaqf:I

    if-ge v2, v5, :cond_176

    sget v2, Lx/xjcx;->xaqf:I

    sget-object v5, Lx/xvdb;->x3u4:[I

    aget v5, v5, v0

    sub-int/2addr v2, v5

    shr-int/2addr v2, v4

    add-int/lit8 v2, v2, 0x2

    if-gtz v2, :cond_169

    const/4 v2, 0x1

    :cond_169
    iget v5, p0, Lx/xvdb;->x004:I

    if-le v5, v0, :cond_176

    sget-object v5, Lx/xvdb;->x3u4:[I

    sget-object v6, Lx/xvdb;->x3u4:[I

    aget v6, v6, v0

    add-int/2addr v6, v2

    aput v6, v5, v0

    :cond_176
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_a9
.end method
