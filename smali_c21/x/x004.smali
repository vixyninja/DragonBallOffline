.class public final Lx/x004;
.super Lx/xm3y;

# interfaces
.implements Lx/x5j3;


# static fields
.field public static x1oh:I

.field private static x3u4:J

.field private static x3u4:Ljava/lang/String;

.field public static x3u4:Lx/x004;

.field public static x3u4:Lx/xhyo;

.field public static x652:I

.field private static x9io:I

.field private static xvkd:J

.field public static xvkd:Lx/x004;

.field private static xvkd:Lx/xkb0;

.field private static xvkd:Z


# instance fields
.field public x004:I

.field private x102:I

.field private x38g:I

.field public x3u4:B

.field public x3u4:I

.field private x3u4:Ljavax/microedition/lcdui/Image;

.field public x3u4:Lx/xav5;

.field public x3u4:Lx/xkb0;

.field public x3u4:Z

.field public x3u4:[Ljava/lang/String;

.field public x3u4:[Z

.field public x4qd:I

.field private x5p9:I

.field public x9xs:I

.field private xa7i:I

.field private xaqf:I

.field private xjjj:I

.field private xmrf:I

.field private xt2k:I

.field public xv4z:I

.field public xvkd:B

.field public xvkd:I

.field public xvkd:Lx/xav5;

.field private xvkd:[Ljava/lang/String;

.field public xyhq:I

.field public xyhq:Lx/xav5;

.field public xz82:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x7

    sput v0, Lx/x004;->x1oh:I

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Lx/xm3y;-><init>()V

    const/16 v0, 0x64

    iput v0, p0, Lx/x004;->x3u4:I

    const/4 v0, 0x0

    iput-byte v0, p0, Lx/x004;->x3u4:B

    iput-byte v0, p0, Lx/x004;->xvkd:B

    const/16 v1, 0x14

    new-array v1, v1, [Z

    iput-object v1, p0, Lx/x004;->x3u4:[Z

    iput v0, p0, Lx/x004;->x5p9:I

    iput v0, p0, Lx/x004;->xjjj:I

    iput v0, p0, Lx/x004;->xmrf:I

    iput-boolean v0, p0, Lx/x004;->x3u4:Z

    iput v0, p0, Lx/x004;->xt2k:I

    iput v0, p0, Lx/x004;->x38g:I

    return-void
.end method

.method public static x3u4(Ljava/lang/String;ILx/xkb0;)Lx/x004;
    .registers 8

    const-string v0, "ADD POP"

    invoke-static {v0}, Lx/x7ug;->xvkd(Ljava/lang/String;)V

    invoke-static {}, Lx/xyhq;->x3u4()Lx/xyhq;

    move-result-object v0

    iget-object v0, v0, Lx/xyhq;->x3u4:Lx/xkb0;

    if-eqz v0, :cond_10

    const-string v0, "!null"

    goto :goto_12

    :cond_10
    const-string v0, "null"

    :goto_12
    invoke-static {v0}, Lx/x7ug;->xvkd(Ljava/lang/String;)V

    const/16 v0, 0xa

    sput v0, Lx/x004;->x9io:I

    new-instance v1, Lx/x004;

    invoke-direct {v1}, Lx/x004;-><init>()V

    sget v2, Lx/xjcx;->x652:I

    add-int/lit8 v2, v2, -0x1e

    sget-object v3, Lx/xjcx;->x3u4:Lx/xvdb;

    iget-boolean v3, v3, Lx/xvdb;->x3u4:Z

    const/4 v4, 0x0

    if-eqz v3, :cond_2e

    sget-object v3, Lx/xjcx;->x3u4:Lx/xvdb;

    iget v3, v3, Lx/xvdb;->xvkd:I

    goto :goto_2f

    :cond_2e
    const/4 v3, 0x0

    :goto_2f
    sub-int/2addr v2, v3

    iput v2, v1, Lx/x004;->x3u4:I

    iget v2, v1, Lx/x004;->x3u4:I

    const/16 v3, 0x140

    if-le v2, v3, :cond_3a

    iput v3, v1, Lx/x004;->x3u4:I

    :cond_3a
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v2, v0, :cond_44

    const/16 v2, 0x40

    iput v2, v1, Lx/x004;->x3u4:I

    :cond_44
    sget v2, Lx/xjcx;->x652:I

    const/16 v3, 0x80

    if-ne v2, v3, :cond_4c

    iput v3, v1, Lx/x004;->x3u4:I

    :cond_4c
    sget-object v2, Lx/xfp4;->xjjj:Lx/xfp4;

    iget v3, v1, Lx/x004;->x3u4:I

    sub-int/2addr v3, v0

    invoke-virtual {v2, p0, v3}, Lx/xfp4;->x3u4(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p0

    iput-object p0, v1, Lx/x004;->x3u4:[Ljava/lang/String;

    iput p1, v1, Lx/x004;->xvkd:I

    iput-object p2, v1, Lx/x004;->x3u4:Lx/xkb0;

    sput-object v1, Lx/xyhq;->x3u4:Lx/x004;

    iget p0, v1, Lx/x004;->xyhq:I

    rsub-int/lit8 p0, p0, 0xf

    iget-object p1, v1, Lx/x004;->x3u4:[Ljava/lang/String;

    array-length p1, p1

    mul-int/lit8 p1, p1, 0xc

    add-int/2addr p0, p1

    add-int/2addr p0, v0

    iput p0, v1, Lx/x004;->xz82:I

    iget p0, v1, Lx/x004;->xz82:I

    sget p1, Lx/xjcx;->xaqf:I

    add-int/lit8 p1, p1, -0x50

    if-le p0, p1, :cond_78

    sget p0, Lx/xjcx;->xaqf:I

    add-int/lit8 p0, p0, -0x50

    iput p0, v1, Lx/x004;->xz82:I

    :cond_78
    sget-object p0, Lx/xm3y;->xvkd:Lx/xfi1;

    invoke-virtual {p0, v1}, Lx/xfi1;->x3u4(Ljava/lang/Object;)V

    sput-boolean v4, Lx/x004;->xvkd:Z

    if-eqz p2, :cond_90

    iget p0, p2, Lx/xkb0;->x652:I

    const/4 p1, 0x5

    if-ne p0, p1, :cond_90

    const/4 p0, 0x1

    sput-boolean p0, Lx/x004;->xvkd:Z

    sget-object p1, Lx/x1at;->x3u4:Lx/xeul;

    const-string p2, ""

    invoke-virtual {p1, p2, p0}, Lx/xeul;->x3u4(Ljava/lang/String;I)V

    :cond_90
    invoke-static {}, Lx/xi3g;->x3u4()J

    move-result-wide p0

    sput-wide p0, Lx/x004;->xvkd:J

    sput-wide p0, Lx/x004;->x3u4:J

    return-object v1
.end method

.method public static x3u4(Ljava/lang/String;ILx/xkb0;I)Lx/x004;
    .registers 7

    const-string p1, "ADD POP"

    invoke-static {p1}, Lx/x7ug;->xvkd(Ljava/lang/String;)V

    invoke-static {}, Lx/xyhq;->x3u4()Lx/xyhq;

    move-result-object p1

    iget-object p1, p1, Lx/xyhq;->x3u4:Lx/xkb0;

    if-eqz p1, :cond_10

    const-string p1, "!null"

    goto :goto_12

    :cond_10
    const-string p1, "null"

    :goto_12
    invoke-static {p1}, Lx/x7ug;->xvkd(Ljava/lang/String;)V

    const/16 p1, 0xa

    sput p1, Lx/x004;->x9io:I

    new-instance p3, Lx/x004;

    invoke-direct {p3}, Lx/x004;-><init>()V

    sget v0, Lx/xjcx;->x652:I

    add-int/lit8 v0, v0, -0x1e

    sget-object v1, Lx/xjcx;->x3u4:Lx/xvdb;

    iget-boolean v1, v1, Lx/xvdb;->x3u4:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_2e

    sget-object v1, Lx/xjcx;->x3u4:Lx/xvdb;

    iget v1, v1, Lx/xvdb;->xvkd:I

    goto :goto_2f

    :cond_2e
    const/4 v1, 0x0

    :goto_2f
    sub-int/2addr v0, v1

    iput v0, p3, Lx/x004;->x3u4:I

    iget v0, p3, Lx/x004;->x3u4:I

    const/16 v1, 0x140

    if-le v0, v1, :cond_3a

    iput v1, p3, Lx/x004;->x3u4:I

    :cond_3a
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-ge v0, p1, :cond_44

    const/16 v0, 0x40

    iput v0, p3, Lx/x004;->x3u4:I

    :cond_44
    sget v0, Lx/xjcx;->x652:I

    const/16 v1, 0x80

    if-ne v0, v1, :cond_4c

    iput v1, p3, Lx/x004;->x3u4:I

    :cond_4c
    sget-object v0, Lx/xfp4;->xjjj:Lx/xfp4;

    iget v1, p3, Lx/x004;->x3u4:I

    sub-int/2addr v1, p1

    invoke-virtual {v0, p0, v1}, Lx/xfp4;->x3u4(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p0

    iput-object p0, p3, Lx/x004;->x3u4:[Ljava/lang/String;

    const p0, 0x186a0

    iput p0, p3, Lx/x004;->xvkd:I

    iput-object p2, p3, Lx/x004;->x3u4:Lx/xkb0;

    const/16 p0, 0x16bc

    iput p0, p3, Lx/x004;->x102:I

    sput-object p3, Lx/xyhq;->x3u4:Lx/x004;

    iget p0, p3, Lx/x004;->xyhq:I

    rsub-int/lit8 p0, p0, 0xf

    iget-object v0, p3, Lx/x004;->x3u4:[Ljava/lang/String;

    array-length v0, v0

    mul-int/lit8 v0, v0, 0xc

    add-int/2addr p0, v0

    add-int/2addr p0, p1

    iput p0, p3, Lx/x004;->xz82:I

    iget p0, p3, Lx/x004;->xz82:I

    sget p1, Lx/xjcx;->xaqf:I

    add-int/lit8 p1, p1, -0x50

    if-le p0, p1, :cond_7f

    sget p0, Lx/xjcx;->xaqf:I

    add-int/lit8 p0, p0, -0x50

    iput p0, p3, Lx/x004;->xz82:I

    :cond_7f
    sget-object p0, Lx/xm3y;->xvkd:Lx/xfi1;

    invoke-virtual {p0, p3}, Lx/xfi1;->x3u4(Ljava/lang/Object;)V

    sput-boolean v2, Lx/x004;->xvkd:Z

    if-eqz p2, :cond_97

    iget p0, p2, Lx/xkb0;->x652:I

    const/4 p1, 0x5

    if-ne p0, p1, :cond_97

    const/4 p0, 0x1

    sput-boolean p0, Lx/x004;->xvkd:Z

    sget-object p1, Lx/x1at;->x3u4:Lx/xeul;

    const-string p2, ""

    invoke-virtual {p1, p2, p0}, Lx/xeul;->x3u4(Ljava/lang/String;I)V

    :cond_97
    iget p0, p3, Lx/x004;->xz82:I

    add-int/lit8 p0, p0, 0xf

    iput p0, p3, Lx/x004;->xz82:I

    invoke-static {}, Lx/xi3g;->x3u4()J

    move-result-wide p0

    sput-wide p0, Lx/x004;->xvkd:J

    sput-wide p0, Lx/x004;->x3u4:J

    return-object p3
.end method

.method private x3u4(I)V
    .registers 3

    sget v0, Lx/x004;->x652:I

    mul-int/lit8 p1, p1, 0xc

    add-int/2addr v0, p1

    sput v0, Lx/x004;->x652:I

    if-gez v0, :cond_c

    const/4 p1, 0x0

    sput p1, Lx/x004;->x652:I

    :cond_c
    sget p1, Lx/x004;->x652:I

    iget v0, p0, Lx/x004;->x9xs:I

    if-le p1, v0, :cond_16

    iget p1, p0, Lx/x004;->x9xs:I

    sput p1, Lx/x004;->x652:I

    :cond_16
    return-void
.end method

.method public static x3u4(Ljava/lang/String;ILx/xkb0;)V
    .registers 12

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    iget p1, p2, Lx/xkb0;->x652:I

    const/4 v0, 0x0

    const/4 v1, 0x5

    if-eq p1, v1, :cond_14

    sget-object p1, Lx/x1at;->x3u4:Lx/xeul;

    iget-boolean p1, p1, Lx/xeul;->x3u4:Z

    if-eqz p1, :cond_14

    sget-object p1, Lx/x1at;->x3u4:Lx/xeul;

    iput-boolean v0, p1, Lx/xeul;->xvkd:Z

    :cond_14
    const/4 p1, 0x1

    sput-boolean p1, Lx/xyhq;->x43l:Z

    aget-object v2, p0, v0

    const v3, 0x186a0

    invoke-static {v2, v3, p2}, Lx/x004;->x3u4(Ljava/lang/String;ILx/xkb0;)Lx/x004;

    move-result-object p2

    sput-object p2, Lx/x004;->xvkd:Lx/x004;

    iput v1, p2, Lx/x004;->xv4z:I

    sget-object p2, Lx/x004;->xvkd:Lx/x004;

    sget v1, Lx/xjcx;->x652:I

    div-int/lit8 v1, v1, 0x2

    sget-object v2, Lx/x004;->xvkd:Lx/x004;

    iget v2, v2, Lx/x004;->x3u4:I

    div-int/lit8 v2, v2, 0x2

    sub-int/2addr v1, v2

    sub-int/2addr v1, p1

    iput v1, p2, Lx/x004;->x004:I

    sget-object p1, Lx/x004;->xvkd:Lx/x004;

    sget p2, Lx/xjcx;->xaqf:I

    add-int/lit8 p2, p2, -0x14

    sget-object v1, Lx/x004;->xvkd:Lx/x004;

    iget v1, v1, Lx/x004;->xz82:I

    sub-int/2addr p2, v1

    iput p2, p1, Lx/x004;->x4qd:I

    sget-object p1, Lx/x004;->xvkd:Lx/x004;

    iput v0, p1, Lx/x004;->xaqf:I

    sget-object p1, Lx/x004;->xvkd:Lx/x004;

    iput-object p0, p1, Lx/x004;->xvkd:[Ljava/lang/String;

    new-instance p0, Lx/xhyo;

    invoke-direct {p0}, Lx/xhyo;-><init>()V

    sput-object p0, Lx/x004;->x3u4:Lx/xhyo;

    sget-object p0, Lx/x004;->xvkd:Lx/x004;

    iget-object p0, p0, Lx/x004;->x3u4:[Ljava/lang/String;

    array-length v1, p0

    sget-object v0, Lx/x004;->x3u4:Lx/xhyo;

    sget-object p0, Lx/x004;->xvkd:Lx/x004;

    iget v3, p0, Lx/x004;->x004:I

    sget-object p0, Lx/x004;->xvkd:Lx/x004;

    iget p0, p0, Lx/x004;->x4qd:I

    sget-object p1, Lx/x004;->xvkd:Lx/x004;

    iget p1, p1, Lx/x004;->xv4z:I

    sub-int/2addr p0, p1

    add-int/lit8 v4, p0, 0xc

    sget-object p0, Lx/x004;->xvkd:Lx/x004;

    iget p0, p0, Lx/x004;->x3u4:I

    add-int/lit8 v5, p0, 0x2

    sget-object p0, Lx/x004;->xvkd:Lx/x004;

    iget p0, p0, Lx/x004;->xz82:I

    add-int/lit8 v6, p0, -0x19

    const/4 v7, 0x1

    const/4 v8, 0x1

    const/16 v2, 0xc

    invoke-virtual/range {v0 .. v8}, Lx/xhyo;->x3u4(IIIIIIZI)V

    invoke-static {}, Lx/xukx;->x3u4()Lx/xukx;

    move-result-object p0

    invoke-virtual {p0}, Lx/xukx;->xhyo()V

    return-void
.end method

.method public static x3u4(Ljava/lang/String;Lx/xkb0;)V
    .registers 3

    sput-object p0, Lx/x004;->x3u4:Ljava/lang/String;

    sput-object p1, Lx/x004;->xvkd:Lx/xkb0;

    sget-object p0, Lx/x004;->x3u4:Lx/x004;

    if-nez p0, :cond_17

    sget-object p0, Lx/x004;->x3u4:Ljava/lang/String;

    const p1, 0x186a0

    sget-object v0, Lx/x004;->xvkd:Lx/xkb0;

    invoke-static {p0, p1, v0}, Lx/x004;->xvkd(Ljava/lang/String;ILx/xkb0;)V

    const/4 p0, 0x0

    sput-object p0, Lx/x004;->x3u4:Ljava/lang/String;

    sput-object p0, Lx/x004;->xvkd:Lx/xkb0;

    :cond_17
    return-void
.end method

.method public static xvkd(Ljava/lang/String;ILx/xkb0;)V
    .registers 6

    new-instance p1, Ljava/lang/StringBuffer;

    const-string v0, "chat= "

    invoke-direct {p1, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lx/x7ug;->xvkd(Ljava/lang/String;)V

    const-string p1, "\n"

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lx/x7ug;->x3u4(Ljava/lang/String;Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x1

    sput-boolean p1, Lx/xyhq;->x43l:Z

    aget-object v1, p0, v0

    const v2, 0x186a0

    invoke-static {v1, v2, p2}, Lx/x004;->x3u4(Ljava/lang/String;ILx/xkb0;)Lx/x004;

    move-result-object p2

    sput-object p2, Lx/x004;->x3u4:Lx/x004;

    iput v0, p2, Lx/x004;->xaqf:I

    sget-object p2, Lx/x004;->x3u4:Lx/x004;

    iput-object p0, p2, Lx/x004;->xvkd:[Ljava/lang/String;

    sget-object p2, Lx/x37m;->xukx:Ljava/lang/String;

    array-length p0, p0

    if-ne p0, p1, :cond_34

    sget-object p2, Lx/x37m;->xh1g:Ljava/lang/String;

    :cond_34
    sget-object p0, Lx/x004;->x3u4:Lx/x004;

    new-instance p1, Lx/xav5;

    sget-object v0, Lx/x004;->x3u4:Lx/x004;

    const/16 v1, 0x1f40

    const/4 v2, 0x0

    invoke-direct {p1, p2, v0, v1, v2}, Lx/xav5;-><init>(Ljava/lang/String;Lx/x5j3;ILjava/lang/Object;)V

    iput-object p1, p0, Lx/x004;->x3u4:Lx/xav5;

    sget-object p0, Lx/x004;->x3u4:Lx/x004;

    iget-object p0, p0, Lx/x004;->x3u4:Lx/xav5;

    sget p1, Lx/xjcx;->x652:I

    div-int/lit8 p1, p1, 0x2

    add-int/lit8 p1, p1, -0x23

    iput p1, p0, Lx/xav5;->xvkd:I

    sget-object p0, Lx/x004;->x3u4:Lx/x004;

    iget-object p0, p0, Lx/x004;->x3u4:Lx/xav5;

    sget p1, Lx/xjcx;->xaqf:I

    add-int/lit8 p1, p1, -0x23

    iput p1, p0, Lx/xav5;->xyhq:I

    invoke-static {}, Lx/xukx;->x3u4()Lx/xukx;

    move-result-object p0

    invoke-virtual {p0}, Lx/xukx;->xhyo()V

    return-void
.end method


# virtual methods
.method public final x3u4()V
    .registers 6

    sget-object v0, Lx/x004;->x3u4:Lx/xhyo;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_10

    sget-object v0, Lx/x1at;->x3u4:Lx/xeul;

    iput-boolean v1, v0, Lx/xeul;->xvkd:Z

    sget-object v0, Lx/x004;->x3u4:Lx/xhyo;

    invoke-virtual {v0}, Lx/xhyo;->xvkd()V

    goto :goto_14

    :cond_10
    sget-object v0, Lx/x1at;->x3u4:Lx/xeul;

    iput-boolean v2, v0, Lx/xeul;->xvkd:Z

    :goto_14
    sget-object v0, Lx/xjcx;->x3u4:Lx/xvdb;

    iget-boolean v0, v0, Lx/xvdb;->x3u4:Z

    iput v1, p0, Lx/x004;->xv4z:I

    if-eqz v0, :cond_32

    sget v0, Lx/xjcx;->x652:I

    div-int/lit8 v0, v0, 0x2

    iget v3, p0, Lx/x004;->x3u4:I

    div-int/lit8 v3, v3, 0x2

    sub-int/2addr v0, v3

    sub-int/2addr v0, v2

    iput v0, p0, Lx/x004;->x004:I

    sget-object v0, Lx/xjcx;->x3u4:Lx/xvdb;

    iget v0, v0, Lx/xvdb;->xyhq:I

    :goto_2c
    iget v3, p0, Lx/x004;->xz82:I

    sub-int/2addr v0, v3

    iput v0, p0, Lx/x004;->x4qd:I

    goto :goto_76

    :cond_32
    invoke-static {}, Lx/x1at;->x3u4()Lx/x1at;

    move-result-object v0

    iget-object v0, v0, Lx/x1at;->x4qd:Lx/xav5;

    const/4 v3, 0x5

    if-nez v0, :cond_63

    invoke-static {}, Lx/x1at;->x3u4()Lx/x1at;

    move-result-object v0

    iget-object v0, v0, Lx/x1at;->xyhq:Lx/xav5;

    if-nez v0, :cond_63

    invoke-static {}, Lx/x1at;->x3u4()Lx/x1at;

    move-result-object v0

    iget-object v0, v0, Lx/x1at;->x004:Lx/xav5;

    if-nez v0, :cond_63

    iget-object v0, p0, Lx/x004;->x3u4:Lx/xav5;

    if-nez v0, :cond_63

    iget-object v0, p0, Lx/x004;->xvkd:Lx/xav5;

    if-nez v0, :cond_63

    sget v0, Lx/xjcx;->x652:I

    div-int/lit8 v0, v0, 0x2

    iget v4, p0, Lx/x004;->x3u4:I

    div-int/lit8 v4, v4, 0x2

    sub-int/2addr v0, v4

    sub-int/2addr v0, v2

    iput v0, p0, Lx/x004;->x004:I

    sget v0, Lx/xjcx;->xaqf:I

    sub-int/2addr v0, v3

    goto :goto_2c

    :cond_63
    iput v3, p0, Lx/x004;->xv4z:I

    sget v0, Lx/xjcx;->x652:I

    div-int/lit8 v0, v0, 0x2

    iget v3, p0, Lx/x004;->x3u4:I

    div-int/lit8 v3, v3, 0x2

    sub-int/2addr v0, v3

    sub-int/2addr v0, v2

    iput v0, p0, Lx/x004;->x004:I

    sget v0, Lx/xjcx;->xaqf:I

    add-int/lit8 v0, v0, -0x14

    goto :goto_2c

    :goto_76
    iget v0, p0, Lx/x004;->xvkd:I

    if-lez v0, :cond_7f

    iget v0, p0, Lx/x004;->xvkd:I

    sub-int/2addr v0, v2

    iput v0, p0, Lx/x004;->xvkd:I

    :cond_7f
    sget v0, Lx/x004;->x9io:I

    if-lez v0, :cond_89

    sget v0, Lx/x004;->x9io:I

    sub-int/2addr v0, v2

    sput v0, Lx/x004;->x9io:I

    goto :goto_9b

    :cond_89
    sget-object v0, Lx/x1at;->x3u4:Lx/xeul;

    iget-object v0, v0, Lx/xeul;->x3u4:Lx/xpwz;

    iput v1, v0, Lx/xpwz;->xvkd:I

    :goto_8f
    sget-object v0, Lx/x1at;->x3u4:Lx/xeul;

    iget-object v0, v0, Lx/xeul;->x3u4:Lx/xpwz;

    iget-object v0, v0, Lx/xpwz;->x3u4:Lx/xfi1;

    invoke-virtual {v0}, Lx/xfi1;->size()I

    move-result v0

    if-lt v1, v0, :cond_c7

    :goto_9b
    iget v0, p0, Lx/x004;->xyhq:I

    if-le v0, v2, :cond_a4

    iget v0, p0, Lx/x004;->xyhq:I

    sub-int/2addr v0, v2

    iput v0, p0, Lx/x004;->xyhq:I

    :cond_a4
    iget-object v0, p0, Lx/x004;->x3u4:Lx/xkb0;

    if-eqz v0, :cond_b0

    sget-object v0, Lx/xyhq;->x3u4:Lx/x004;

    if-eqz v0, :cond_b0

    sget-object v0, Lx/xyhq;->x3u4:Lx/x004;

    if-ne v0, p0, :cond_bc

    :cond_b0
    iget-object v0, p0, Lx/x004;->x3u4:Lx/xkb0;

    if-eqz v0, :cond_b8

    sget-object v0, Lx/xyhq;->x3u4:Lx/x004;

    if-eqz v0, :cond_bc

    :cond_b8
    iget v0, p0, Lx/x004;->xvkd:I

    if-gtz v0, :cond_c6

    :cond_bc
    sget-object v0, Lx/xm3y;->x004:Lx/xfi1;

    invoke-virtual {v0, p0}, Lx/xfi1;->x3u4(Ljava/lang/Object;)Z

    sget-object v0, Lx/xm3y;->xvkd:Lx/xfi1;

    invoke-virtual {v0, p0}, Lx/xfi1;->x3u4(Ljava/lang/Object;)Z

    :cond_c6
    return-void

    :cond_c7
    sget-object v0, Lx/x1at;->x3u4:Lx/xeul;

    iget-object v0, v0, Lx/xeul;->x3u4:Lx/xpwz;

    iget-object v0, v0, Lx/xpwz;->x3u4:Lx/xfi1;

    invoke-virtual {v0, v1}, Lx/xfi1;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lx/xxx5;

    iget v0, v0, Lx/xxx5;->x3u4:I

    const/16 v3, 0x46

    if-eq v0, v3, :cond_e9

    sget-object v0, Lx/x1at;->x3u4:Lx/xeul;

    iget-object v0, v0, Lx/xeul;->x3u4:Lx/xpwz;

    iget-object v0, v0, Lx/xpwz;->x3u4:Lx/xfi1;

    invoke-virtual {v0, v1}, Lx/xfi1;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lx/xxx5;

    const/16 v3, 0xa

    iput v3, v0, Lx/xxx5;->x3u4:I

    :cond_e9
    add-int/lit8 v1, v1, 0x1

    goto :goto_8f
.end method

.method public final x3u4(ILjava/lang/Object;)V
    .registers 7

    const/16 v0, 0x3e8

    if-ne p1, v0, :cond_15

    :try_start_4
    sget-object v0, Lmain/GameMidlet;->x3u4:Lmain/GameMidlet;

    check-cast p2, Ljava/lang/String;

    invoke-virtual {v0, p2}, Lmain/GameMidlet;->platformRequest(Ljava/lang/String;)Z
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_b} :catch_c

    goto :goto_d

    :catch_c
    move-exception p2

    :goto_d
    sget-object p2, Lmain/GameMidlet;->x3u4:Lmain/GameMidlet;

    invoke-virtual {p2}, Lmain/GameMidlet;->notifyDestroyed()V

    invoke-static {}, Lx/xjcx;->x9xs()V

    :cond_15
    const/16 p2, 0x3e9

    const/16 v0, 0xa

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-ne p1, p2, :cond_3c

    sput-object v3, Lx/x004;->x3u4:Lx/xhyo;

    sput-object v3, Lx/xyhq;->x3u4:Lx/x004;

    sput-object v3, Lx/x004;->xvkd:Lx/x004;

    sget-object p2, Lx/x1at;->x3u4:Lx/xeul;

    iput-boolean v1, p2, Lx/xeul;->xvkd:Z

    sput-boolean v2, Lx/xyhq;->x43l:Z

    sget-boolean p2, Lx/x004;->xvkd:Z

    if-eqz p2, :cond_3c

    sget-object p2, Lx/x1at;->x3u4:Lx/xeul;

    iget-object p2, p2, Lx/xeul;->x3u4:Lx/xpwz;

    iput v2, p2, Lx/xpwz;->xvkd:I

    sget-object p2, Lx/x1at;->x3u4:Lx/xeul;

    iget-object p2, p2, Lx/xeul;->x3u4:Lx/xpwz;

    iget-object p2, p2, Lx/xpwz;->x3u4:Lx/xxx5;

    iput v0, p2, Lx/xxx5;->x3u4:I

    :cond_3c
    const/16 p2, 0x1f40

    if-ne p1, p2, :cond_e8

    sget p1, Lx/x004;->x9io:I

    if-lez p1, :cond_45

    return-void

    :cond_45
    sget-object p1, Lx/x004;->x3u4:Lx/x004;

    iget p1, p1, Lx/x004;->xaqf:I

    add-int/2addr p1, v1

    sget-object p2, Lx/x004;->x3u4:Lx/x004;

    iget-object p2, p2, Lx/x004;->xvkd:[Ljava/lang/String;

    array-length p2, p2

    if-lt p1, p2, :cond_b8

    sget-object p1, Lx/xm3y;->xvkd:Lx/xfi1;

    sget-object p2, Lx/x004;->x3u4:Lx/x004;

    invoke-virtual {p1, p2}, Lx/xfi1;->x3u4(Ljava/lang/Object;)Z

    sget-object p1, Lx/xm3y;->x004:Lx/xfi1;

    sget-object p2, Lx/x004;->x3u4:Lx/x004;

    invoke-virtual {p1, p2}, Lx/xfi1;->x3u4(Ljava/lang/Object;)Z

    sput-object v3, Lx/xyhq;->x3u4:Lx/x004;

    sput-object v3, Lx/x004;->x3u4:Lx/x004;

    sget-object p1, Lx/x1at;->x3u4:Lx/xeul;

    iput-boolean v1, p1, Lx/xeul;->xvkd:Z

    sput-boolean v2, Lx/xyhq;->x43l:Z

    sget-object p1, Lx/x004;->x3u4:Ljava/lang/String;

    if-eqz p1, :cond_7c

    sget-object p1, Lx/x004;->x3u4:Ljava/lang/String;

    const p2, 0x186a0

    sget-object v0, Lx/x004;->xvkd:Lx/xkb0;

    invoke-static {p1, p2, v0}, Lx/x004;->xvkd(Ljava/lang/String;ILx/xkb0;)V

    sput-object v3, Lx/x004;->x3u4:Ljava/lang/String;

    sput-object v3, Lx/x004;->xvkd:Lx/xkb0;

    return-void

    :cond_7c
    sget-boolean p1, Lx/x004;->xvkd:Z

    if-eqz p1, :cond_b7

    sget-object p1, Lx/x1at;->x3u4:Lx/xeul;

    iget-object p1, p1, Lx/xeul;->x3u4:Lx/xpwz;

    iput v2, p1, Lx/xpwz;->xvkd:I

    :goto_86
    sget-object p1, Lx/x1at;->x3u4:Lx/xeul;

    iget-object p1, p1, Lx/xeul;->x3u4:Lx/xpwz;

    iget-object p1, p1, Lx/xpwz;->x3u4:Lx/xfi1;

    invoke-virtual {p1}, Lx/xfi1;->size()I

    move-result p1

    if-lt v2, p1, :cond_93

    goto :goto_b7

    :cond_93
    sget-object p1, Lx/x1at;->x3u4:Lx/xeul;

    iget-object p1, p1, Lx/xeul;->x3u4:Lx/xpwz;

    iget-object p1, p1, Lx/xpwz;->x3u4:Lx/xfi1;

    invoke-virtual {p1, v2}, Lx/xfi1;->elementAt(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lx/xxx5;

    iget p1, p1, Lx/xxx5;->x3u4:I

    const p2, 0x989680

    if-ne p1, p2, :cond_b4

    sget-object p1, Lx/x1at;->x3u4:Lx/xeul;

    iget-object p1, p1, Lx/xeul;->x3u4:Lx/xpwz;

    iget-object p1, p1, Lx/xpwz;->x3u4:Lx/xfi1;

    invoke-virtual {p1, v2}, Lx/xfi1;->elementAt(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lx/xxx5;

    iput v0, p1, Lx/xxx5;->x3u4:I

    :cond_b4
    add-int/lit8 v2, v2, 0x1

    goto :goto_86

    :cond_b7
    :goto_b7
    return-void

    :cond_b8
    sget-object p2, Lx/xm3y;->xvkd:Lx/xfi1;

    sget-object v0, Lx/x004;->x3u4:Lx/x004;

    invoke-virtual {p2, v0}, Lx/xfi1;->x3u4(Ljava/lang/Object;)Z

    sget-object p2, Lx/xm3y;->x004:Lx/xfi1;

    sget-object v0, Lx/x004;->x3u4:Lx/x004;

    invoke-virtual {p2, v0}, Lx/xfi1;->x3u4(Ljava/lang/Object;)Z

    sget-object p2, Lx/x004;->x3u4:Lx/x004;

    iget-object p2, p2, Lx/x004;->xvkd:[Ljava/lang/String;

    aget-object p2, p2, p1

    sget-object v0, Lx/x004;->x3u4:Lx/x004;

    iget v0, v0, Lx/x004;->xvkd:I

    sget-object v1, Lx/x004;->x3u4:Lx/x004;

    iget-object v1, v1, Lx/x004;->x3u4:Lx/xkb0;

    invoke-static {p2, v0, v1}, Lx/x004;->x3u4(Ljava/lang/String;ILx/xkb0;)Lx/x004;

    move-result-object p2

    iput p1, p2, Lx/x004;->xaqf:I

    sget-object p1, Lx/x004;->x3u4:Lx/x004;

    iget-object p1, p1, Lx/x004;->xvkd:[Ljava/lang/String;

    iput-object p1, p2, Lx/x004;->xvkd:[Ljava/lang/String;

    sget-object p1, Lx/x004;->x3u4:Lx/x004;

    iget-object p1, p1, Lx/x004;->x3u4:Lx/xav5;

    iput-object p1, p2, Lx/x004;->x3u4:Lx/xav5;

    sput-object p2, Lx/x004;->x3u4:Lx/x004;

    :cond_e8
    return-void
.end method

.method public final x3u4(Lx/xrin;)V
    .registers 25

    move-object/from16 v0, p0

    invoke-static {}, Lx/x1at;->x3u4()Lx/x1at;

    move-result-object v1

    iget-boolean v1, v1, Lx/x1at;->x9io:Z

    if-eqz v1, :cond_12

    invoke-static {}, Lx/x1at;->x3u4()Lx/x1at;

    move-result-object v1

    iget-boolean v1, v1, Lx/x1at;->x652:Z

    if-nez v1, :cond_3ea

    :cond_12
    invoke-static/range {p1 .. p1}, Lx/xjcx;->x3u4(Lx/xrin;)V

    iget v7, v0, Lx/x004;->x004:I

    iget v8, v0, Lx/x004;->x4qd:I

    iget v1, v0, Lx/x004;->x3u4:I

    const/4 v9, 0x2

    add-int/lit8 v10, v1, 0x2

    iget v11, v0, Lx/x004;->xz82:I

    if-lez v7, :cond_24

    if-gtz v8, :cond_2a

    :cond_24
    sget-object v1, Lx/xjcx;->x3u4:Lx/x9jw;

    iget-boolean v1, v1, Lx/x9jw;->x3u4:Z

    if-eqz v1, :cond_3ea

    :cond_2a
    invoke-static {v0}, Lx/xm93;->x3u4(Lx/x004;)V

    iget-object v1, v0, Lx/x004;->x3u4:Lx/xkb0;

    const/4 v12, 0x0

    const/4 v13, 0x1

    if-eqz v1, :cond_4f

    sget v1, Lx/xjcx;->x1oh:I

    rem-int/lit8 v1, v1, 0xa

    if-le v1, v9, :cond_3b

    const/4 v1, 0x0

    goto :goto_3c

    :cond_3b
    const/4 v1, 0x1

    :goto_3c
    iget-object v2, v0, Lx/x004;->x3u4:Lx/xkb0;

    iget v2, v2, Lx/xkb0;->xuhh:I

    iget v3, v0, Lx/x004;->x004:I

    add-int/lit8 v3, v3, 0xe

    iget v4, v0, Lx/x004;->x4qd:I

    add-int/2addr v4, v1

    const/4 v5, 0x0

    sget v6, Lx/x1q3;->x004:I

    move-object/from16 v1, p1

    invoke-static/range {v1 .. v6}, Lx/xbci;->xvkd(Lx/xrin;IIIII)V

    :cond_4f
    iget v1, v0, Lx/x004;->x102:I

    if-eqz v1, :cond_73

    sget v1, Lx/xjcx;->x1oh:I

    rem-int/lit8 v1, v1, 0xa

    if-le v1, v9, :cond_5b

    const/4 v1, 0x0

    goto :goto_5c

    :cond_5b
    const/4 v1, 0x1

    :goto_5c
    iget v2, v0, Lx/x004;->x102:I

    iget v3, v0, Lx/x004;->x004:I

    div-int/lit8 v4, v10, 0x2

    add-int/2addr v3, v4

    iget v4, v0, Lx/x004;->x4qd:I

    iget v5, v0, Lx/x004;->xz82:I

    add-int/2addr v4, v5

    add-int/lit8 v4, v4, -0xf

    add-int/2addr v4, v1

    const/4 v5, 0x0

    sget v6, Lx/x1q3;->xz82:I

    move-object/from16 v1, p1

    invoke-static/range {v1 .. v6}, Lx/xbci;->xvkd(Lx/xrin;IIIII)V

    :cond_73
    const v6, 0xffffff

    move v2, v7

    const/4 v7, 0x0

    move-object/from16 v1, p1

    move v3, v8

    move v4, v10

    move v5, v11

    invoke-static/range {v1 .. v7}, Lx/x6tq;->x3u4(Lx/xrin;IIIIIZ)V

    move v7, v2

    sget-object v2, Lx/x004;->x3u4:Lx/xhyo;

    if-eqz v2, :cond_92

    add-int/lit8 v2, v11, -0x10

    invoke-virtual {v1, v7, v8, v10, v2}, Lx/xrin;->x4qd(IIII)V

    sget-object v2, Lx/x004;->x3u4:Lx/xhyo;

    iget v2, v2, Lx/xhyo;->x004:I

    neg-int v2, v2

    invoke-virtual {v1, v12, v2}, Lx/xrin;->x3u4(II)V

    :cond_92
    iget-boolean v2, v0, Lx/x004;->x3u4:Z

    if-eqz v2, :cond_ae

    invoke-virtual {v1}, Lx/xrin;->x3u4()I

    move-result v2

    invoke-virtual {v1}, Lx/xrin;->xvkd()I

    move-result v3

    add-int/lit8 v4, v8, 0x1

    add-int/lit8 v5, v11, -0x11

    invoke-virtual {v1, v7, v4, v10, v5}, Lx/xrin;->x4qd(IIII)V

    sget v4, Lx/x004;->x652:I

    neg-int v4, v4

    invoke-virtual {v1, v12, v4}, Lx/xrin;->x3u4(II)V

    move v14, v2

    move v15, v3

    goto :goto_b0

    :cond_ae
    const/4 v14, 0x0

    const/4 v15, 0x0

    :goto_b0
    const/4 v2, -0x1

    const/4 v3, 0x0

    :goto_b2
    iget-object v4, v0, Lx/x004;->x3u4:[Ljava/lang/String;

    array-length v4, v4

    const/4 v5, 0x4

    const/4 v6, 0x3

    if-lt v3, v4, :cond_29c

    iget-boolean v2, v0, Lx/x004;->x3u4:Z

    if-eqz v2, :cond_c3

    invoke-static {v1}, Lx/xjcx;->x3u4(Lx/xrin;)V

    invoke-virtual {v1, v14, v15}, Lx/xrin;->x3u4(II)V

    :cond_c3
    iget-byte v2, v0, Lx/x004;->xvkd:B

    if-le v2, v5, :cond_220

    iget-byte v2, v0, Lx/x004;->xvkd:B

    add-int/2addr v2, v13

    div-int/2addr v2, v9

    iput v2, v0, Lx/x004;->xjjj:I

    iget-byte v2, v0, Lx/x004;->xvkd:B

    iget v3, v0, Lx/x004;->xjjj:I

    sub-int/2addr v2, v3

    iput v2, v0, Lx/x004;->x5p9:I

    iget-byte v2, v0, Lx/x004;->xvkd:B

    new-array v2, v2, [I

    iget-byte v3, v0, Lx/x004;->xvkd:B

    new-array v3, v3, [I

    const/4 v4, 0x0

    :goto_dd
    iget v5, v0, Lx/x004;->xjjj:I

    if-lt v4, v5, :cond_1e8

    const/4 v4, 0x0

    :goto_e2
    iget v5, v0, Lx/x004;->x5p9:I

    if-lt v4, v5, :cond_1aa

    new-instance v4, Ljava/lang/StringBuffer;

    iget-byte v5, v0, Lx/x004;->xvkd:B

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    const-string v5, "maxStarSlot"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lx/x7ug;->x3u4(Ljava/lang/String;)V

    iget-byte v4, v0, Lx/x004;->xvkd:B

    const/4 v5, 0x7

    if-lt v4, v5, :cond_11a

    :goto_103
    iget-byte v4, v0, Lx/x004;->xvkd:B

    if-lt v5, v4, :cond_108

    goto :goto_11a

    :cond_108
    iget-object v4, v0, Lx/x004;->x3u4:[Z

    aget-boolean v4, v4, v5

    if-eqz v4, :cond_117

    sget-object v4, Lx/x9jw;->x4qd:Ljavax/microedition/lcdui/Image;

    aget v13, v2, v5

    aget v14, v3, v5

    invoke-virtual {v1, v4, v13, v14, v6}, Lx/xrin;->x3u4(Ljavax/microedition/lcdui/Image;III)V

    :cond_117
    add-int/lit8 v5, v5, 0x1

    goto :goto_103

    :cond_11a
    :goto_11a
    iget-byte v2, v0, Lx/x004;->x3u4:B

    if-lez v2, :cond_251

    sget-object v2, Lx/x9jw;->xvkd:Ljavax/microedition/lcdui/Image;

    iput-object v2, v0, Lx/x004;->x3u4:Ljavax/microedition/lcdui/Image;

    iget-byte v2, v0, Lx/x004;->x3u4:B

    iget v3, v0, Lx/x004;->xjjj:I

    if-lt v2, v3, :cond_184

    iget-byte v2, v0, Lx/x004;->x3u4:B

    iget v3, v0, Lx/x004;->xjjj:I

    sub-int/2addr v2, v3

    iput v2, v0, Lx/x004;->xmrf:I

    const/4 v2, 0x0

    :goto_130
    iget v3, v0, Lx/x004;->xjjj:I

    if-lt v2, v3, :cond_165

    const/4 v2, 0x0

    :goto_135
    iget v3, v0, Lx/x004;->xmrf:I

    if-lt v2, v3, :cond_13b

    goto/16 :goto_251

    :cond_13b
    iget v3, v0, Lx/x004;->xjjj:I

    add-int/2addr v3, v2

    sget v4, Lx/x004;->x1oh:I

    if-lt v3, v4, :cond_146

    sget-object v3, Lx/x9jw;->x004:Ljavax/microedition/lcdui/Image;

    iput-object v3, v0, Lx/x004;->x3u4:Ljavax/microedition/lcdui/Image;

    :cond_146
    iget-object v3, v0, Lx/x004;->x3u4:Ljavax/microedition/lcdui/Image;

    div-int/lit8 v4, v10, 0x2

    add-int/2addr v4, v7

    iget v5, v0, Lx/x004;->x5p9:I

    mul-int/lit8 v5, v5, 0x14

    div-int/2addr v5, v9

    sub-int/2addr v4, v5

    mul-int/lit8 v5, v2, 0x14

    add-int/2addr v4, v5

    iget-object v5, v0, Lx/x004;->x3u4:Ljavax/microedition/lcdui/Image;

    invoke-static {v5}, Lx/xrin;->x3u4(Ljavax/microedition/lcdui/Image;)I

    move-result v5

    add-int/2addr v4, v5

    add-int v5, v8, v11

    add-int/lit8 v5, v5, -0x8

    invoke-virtual {v1, v3, v4, v5, v6}, Lx/xrin;->x3u4(Ljavax/microedition/lcdui/Image;III)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_135

    :cond_165
    iget-object v3, v0, Lx/x004;->x3u4:Ljavax/microedition/lcdui/Image;

    div-int/lit8 v4, v10, 0x2

    add-int/2addr v4, v7

    iget v5, v0, Lx/x004;->xjjj:I

    mul-int/lit8 v5, v5, 0x14

    div-int/2addr v5, v9

    sub-int/2addr v4, v5

    mul-int/lit8 v5, v2, 0x14

    add-int/2addr v4, v5

    iget-object v5, v0, Lx/x004;->x3u4:Ljavax/microedition/lcdui/Image;

    invoke-static {v5}, Lx/xrin;->x3u4(Ljavax/microedition/lcdui/Image;)I

    move-result v5

    add-int/2addr v4, v5

    add-int v5, v8, v11

    add-int/lit8 v5, v5, -0x11

    invoke-virtual {v1, v3, v4, v5, v6}, Lx/xrin;->x3u4(Ljavax/microedition/lcdui/Image;III)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_130

    :cond_184
    const/4 v2, 0x0

    :goto_185
    iget-byte v3, v0, Lx/x004;->x3u4:B

    if-lt v2, v3, :cond_18b

    goto/16 :goto_251

    :cond_18b
    iget-object v3, v0, Lx/x004;->x3u4:Ljavax/microedition/lcdui/Image;

    div-int/lit8 v4, v10, 0x2

    add-int/2addr v4, v7

    iget v5, v0, Lx/x004;->xjjj:I

    mul-int/lit8 v5, v5, 0x14

    div-int/2addr v5, v9

    sub-int/2addr v4, v5

    mul-int/lit8 v5, v2, 0x14

    add-int/2addr v4, v5

    iget-object v5, v0, Lx/x004;->x3u4:Ljavax/microedition/lcdui/Image;

    invoke-static {v5}, Lx/xrin;->x3u4(Ljavax/microedition/lcdui/Image;)I

    move-result v5

    add-int/2addr v4, v5

    add-int v5, v8, v11

    add-int/lit8 v5, v5, -0x11

    invoke-virtual {v1, v3, v4, v5, v6}, Lx/xrin;->x3u4(Ljavax/microedition/lcdui/Image;III)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_185

    :cond_1aa
    sget-object v5, Lx/x9jw;->xyhq:Ljavax/microedition/lcdui/Image;

    div-int/lit8 v13, v10, 0x2

    add-int/2addr v13, v7

    iget v14, v0, Lx/x004;->x5p9:I

    mul-int/lit8 v14, v14, 0x14

    div-int/2addr v14, v9

    sub-int v14, v13, v14

    mul-int/lit8 v15, v4, 0x14

    add-int/2addr v14, v15

    sget-object v16, Lx/x9jw;->xyhq:Ljavax/microedition/lcdui/Image;

    invoke-static/range {v16 .. v16}, Lx/xrin;->x3u4(Ljavax/microedition/lcdui/Image;)I

    move-result v16

    add-int v14, v14, v16

    add-int v16, v8, v11

    const/16 v17, 0x2

    add-int/lit8 v9, v16, -0x8

    invoke-virtual {v1, v5, v14, v9, v6}, Lx/xrin;->x3u4(Ljavax/microedition/lcdui/Image;III)V

    iget v5, v0, Lx/x004;->xjjj:I

    add-int/2addr v5, v4

    iget v14, v0, Lx/x004;->x5p9:I

    mul-int/lit8 v14, v14, 0x14

    div-int/lit8 v14, v14, 0x2

    sub-int/2addr v13, v14

    add-int/2addr v13, v15

    sget-object v14, Lx/x9jw;->xyhq:Ljavax/microedition/lcdui/Image;

    invoke-static {v14}, Lx/xrin;->x3u4(Ljavax/microedition/lcdui/Image;)I

    move-result v14

    add-int/2addr v13, v14

    aput v13, v2, v5

    iget v5, v0, Lx/x004;->xjjj:I

    add-int/2addr v5, v4

    aput v9, v3, v5

    add-int/lit8 v4, v4, 0x1

    const/4 v9, 0x2

    goto/16 :goto_e2

    :cond_1e8
    const/16 v17, 0x2

    sget-object v5, Lx/x9jw;->xyhq:Ljavax/microedition/lcdui/Image;

    div-int/lit8 v9, v10, 0x2

    add-int/2addr v9, v7

    iget v13, v0, Lx/x004;->xjjj:I

    mul-int/lit8 v13, v13, 0x14

    div-int/lit8 v13, v13, 0x2

    sub-int v13, v9, v13

    mul-int/lit8 v14, v4, 0x14

    add-int/2addr v13, v14

    sget-object v15, Lx/x9jw;->xyhq:Ljavax/microedition/lcdui/Image;

    invoke-static {v15}, Lx/xrin;->x3u4(Ljavax/microedition/lcdui/Image;)I

    move-result v15

    add-int/2addr v13, v15

    add-int v15, v8, v11

    add-int/lit8 v15, v15, -0x11

    invoke-virtual {v1, v5, v13, v15, v6}, Lx/xrin;->x3u4(Ljavax/microedition/lcdui/Image;III)V

    iget v5, v0, Lx/x004;->xjjj:I

    mul-int/lit8 v5, v5, 0x14

    div-int/lit8 v5, v5, 0x2

    sub-int/2addr v9, v5

    add-int/2addr v9, v14

    sget-object v5, Lx/x9jw;->xyhq:Ljavax/microedition/lcdui/Image;

    invoke-static {v5}, Lx/xrin;->x3u4(Ljavax/microedition/lcdui/Image;)I

    move-result v5

    add-int/2addr v9, v5

    aput v9, v2, v4

    aput v15, v3, v4

    add-int/lit8 v4, v4, 0x1

    const/4 v9, 0x2

    goto/16 :goto_dd

    :cond_220
    const/16 v17, 0x2

    const/4 v2, 0x0

    :goto_223
    iget-byte v3, v0, Lx/x004;->xvkd:B

    if-lt v2, v3, :cond_27c

    iget-byte v2, v0, Lx/x004;->x3u4:B

    if-lez v2, :cond_251

    const/4 v2, 0x0

    :goto_22c
    iget-byte v3, v0, Lx/x004;->x3u4:B

    if-lt v2, v3, :cond_231

    goto :goto_251

    :cond_231
    sget-object v3, Lx/x9jw;->xvkd:Ljavax/microedition/lcdui/Image;

    div-int/lit8 v4, v10, 0x2

    add-int/2addr v4, v7

    iget-byte v5, v0, Lx/x004;->xvkd:B

    mul-int/lit8 v5, v5, 0x14

    div-int/lit8 v5, v5, 0x2

    sub-int/2addr v4, v5

    mul-int/lit8 v5, v2, 0x14

    add-int/2addr v4, v5

    sget-object v5, Lx/x9jw;->xvkd:Ljavax/microedition/lcdui/Image;

    invoke-static {v5}, Lx/xrin;->x3u4(Ljavax/microedition/lcdui/Image;)I

    move-result v5

    add-int/2addr v4, v5

    add-int v5, v8, v11

    add-int/lit8 v5, v5, -0xd

    invoke-virtual {v1, v3, v4, v5, v6}, Lx/xrin;->x3u4(Ljavax/microedition/lcdui/Image;III)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_22c

    :cond_251
    :goto_251
    invoke-virtual {v1}, Lx/xrin;->x3u4()I

    move-result v2

    neg-int v2, v2

    invoke-virtual {v1}, Lx/xrin;->xvkd()I

    move-result v3

    neg-int v3, v3

    invoke-virtual {v1, v2, v3}, Lx/xrin;->x3u4(II)V

    sget v2, Lx/xjcx;->x652:I

    sget v3, Lx/xjcx;->xaqf:I

    invoke-virtual {v1, v12, v12, v2, v3}, Lx/xrin;->x4qd(IIII)V

    iget-object v2, v0, Lx/x004;->x3u4:Lx/xav5;

    const/4 v3, 0x0

    if-eqz v2, :cond_26f

    iget-object v2, v0, Lx/x004;->x3u4:Lx/xav5;

    invoke-static {v1, v3, v2, v3}, Lx/x9fj;->x3u4(Lx/xrin;Lx/xav5;Lx/xav5;Lx/xav5;)V

    :cond_26f
    iget-object v2, v0, Lx/x004;->xvkd:Lx/xav5;

    if-eqz v2, :cond_3ea

    iget-object v2, v0, Lx/x004;->xvkd:Lx/xav5;

    iget-object v4, v0, Lx/x004;->xyhq:Lx/xav5;

    invoke-static {v1, v2, v3, v4}, Lx/x9fj;->x3u4(Lx/xrin;Lx/xav5;Lx/xav5;Lx/xav5;)V

    goto/16 :goto_3ea

    :cond_27c
    sget-object v3, Lx/x9jw;->xyhq:Ljavax/microedition/lcdui/Image;

    div-int/lit8 v4, v10, 0x2

    add-int/2addr v4, v7

    iget-byte v5, v0, Lx/x004;->xvkd:B

    mul-int/lit8 v5, v5, 0x14

    div-int/lit8 v5, v5, 0x2

    sub-int/2addr v4, v5

    mul-int/lit8 v5, v2, 0x14

    add-int/2addr v4, v5

    sget-object v5, Lx/x9jw;->xyhq:Ljavax/microedition/lcdui/Image;

    invoke-static {v5}, Lx/xrin;->x3u4(Ljavax/microedition/lcdui/Image;)I

    move-result v5

    add-int/2addr v4, v5

    add-int v5, v8, v11

    add-int/lit8 v5, v5, -0xd

    invoke-virtual {v1, v3, v4, v5, v6}, Lx/xrin;->x3u4(Ljavax/microedition/lcdui/Image;III)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_223

    :cond_29c
    const/16 v17, 0x2

    iget-object v4, v0, Lx/x004;->x3u4:[Ljava/lang/String;

    aget-object v4, v4, v3

    const-string v9, "--"

    invoke-virtual {v4, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2c4

    invoke-virtual {v1, v12}, Lx/xrin;->x3u4(I)V

    add-int/lit8 v4, v7, 0xa

    iget v5, v0, Lx/x004;->x4qd:I

    iget v6, v0, Lx/x004;->xyhq:I

    add-int/2addr v5, v6

    mul-int/lit8 v6, v3, 0xc

    add-int/2addr v5, v6

    add-int/lit8 v5, v5, 0x6

    add-int/lit8 v6, v10, -0x14

    invoke-virtual {v1, v4, v5, v6, v13}, Lx/xrin;->x004(IIII)V

    move v12, v3

    const/4 v13, 0x2

    const/16 v16, 0x1

    goto/16 :goto_3e1

    :cond_2c4
    sget-object v4, Lx/xfp4;->xaqf:Lx/xfp4;

    iget-object v9, v0, Lx/x004;->x3u4:[Ljava/lang/String;

    aget-object v9, v9, v3

    const/16 v16, 0x1

    iget-object v13, v0, Lx/x004;->x3u4:[Ljava/lang/String;

    aget-object v13, v13, v3

    const-string v5, "|"

    invoke-virtual {v13, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_301

    iget-object v2, v0, Lx/x004;->x3u4:[Ljava/lang/String;

    aget-object v2, v2, v3

    invoke-static {v2, v5, v12}, Lx/x7ug;->x3u4(Ljava/lang/String;Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v2

    array-length v5, v2

    if-ne v5, v6, :cond_2e5

    aget-object v9, v2, v17

    :cond_2e5
    array-length v5, v2

    const/4 v13, 0x4

    if-ne v5, v13, :cond_2f3

    aget-object v5, v2, v6

    aget-object v6, v2, v17

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    move-object v9, v5

    goto :goto_2f4

    :cond_2f3
    const/4 v6, 0x2

    :goto_2f4
    aget-object v2, v2, v16

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    move-object/from16 v22, v9

    move v9, v2

    move v2, v3

    move-object/from16 v3, v22

    goto :goto_306

    :cond_301
    move-object v6, v9

    move v9, v2

    move v2, v3

    move-object v3, v6

    const/4 v6, 0x2

    :goto_306
    packed-switch v9, :pswitch_data_3ec

    :pswitch_309
    goto :goto_324

    :pswitch_30a
    sget-object v4, Lx/xfp4;->x004:Lx/xfp4;

    goto :goto_324

    :pswitch_30d
    sget-object v4, Lx/xfp4;->x3u4:Lx/xfp4;

    goto :goto_324

    :pswitch_310
    sget-object v4, Lx/xfp4;->xmrf:Lx/xfp4;

    goto :goto_324

    :pswitch_313
    sget-object v4, Lx/xfp4;->xt2k:Lx/xfp4;

    goto :goto_324

    :pswitch_316
    sget-object v4, Lx/xfp4;->xjjj:Lx/xfp4;

    goto :goto_324

    :pswitch_319
    sget-object v4, Lx/xfp4;->xvkd:Lx/xfp4;

    goto :goto_324

    :pswitch_31c
    sget-object v4, Lx/xfp4;->x1oh:Lx/xfp4;

    goto :goto_324

    :pswitch_31f
    sget-object v4, Lx/xfp4;->xz82:Lx/xfp4;

    goto :goto_324

    :pswitch_322
    sget-object v4, Lx/xfp4;->xaqf:Lx/xfp4;

    :goto_324
    iget-object v5, v0, Lx/x004;->x3u4:[Ljava/lang/String;

    aget-object v5, v5, v2

    const-string v13, "<"

    invoke-virtual {v5, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_3a2

    iget-object v3, v0, Lx/x004;->x3u4:[Ljava/lang/String;

    aget-object v3, v3, v2

    invoke-static {v3, v13, v12}, Lx/x7ug;->x3u4(Ljava/lang/String;Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v3

    aget-object v3, v3, v16

    const-string v5, ">"

    const/4 v13, 0x1

    invoke-static {v3, v5, v13}, Lx/x7ug;->x3u4(Ljava/lang/String;Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v3

    iget v5, v0, Lx/x004;->xa7i:I

    if-nez v5, :cond_34e

    aget-object v5, v3, v13

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    :goto_34b
    iput v5, v0, Lx/x004;->xa7i:I

    goto :goto_369

    :cond_34e
    invoke-static {}, Lx/xi3g;->x3u4()J

    move-result-wide v18

    sput-wide v18, Lx/x004;->x3u4:J

    sget-wide v20, Lx/x004;->xvkd:J

    sub-long v18, v18, v20

    const-wide/16 v20, 0x3e8

    cmp-long v5, v18, v20

    if-ltz v5, :cond_369

    sget-wide v18, Lx/x004;->x3u4:J

    sput-wide v18, Lx/x004;->xvkd:J

    iget v5, v0, Lx/x004;->xa7i:I

    const/16 v16, 0x1

    add-int/lit8 v5, v5, -0x1

    goto :goto_34b

    :cond_369
    :goto_369
    new-instance v5, Ljava/lang/StringBuffer;

    iget v13, v0, Lx/x004;->xa7i:I

    invoke-static {v13}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v13

    invoke-direct {v5, v13}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    const-string v13, " "

    invoke-virtual {v5, v13}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    aget-object v3, v3, v17

    invoke-virtual {v5, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    iget v5, v0, Lx/x004;->x004:I

    iget v13, v0, Lx/x004;->x3u4:I

    div-int/lit8 v13, v13, 0x2

    add-int/2addr v5, v13

    iget v13, v0, Lx/x004;->x4qd:I

    iget v12, v0, Lx/x004;->xyhq:I

    add-int/2addr v13, v12

    mul-int/lit8 v12, v2, 0xc

    add-int/2addr v13, v12

    iget v12, v0, Lx/x004;->xv4z:I

    sub-int/2addr v13, v12

    add-int/lit8 v13, v13, 0xc

    move v12, v2

    move-object v2, v1

    move-object v1, v4

    move v4, v5

    move v5, v13

    invoke-virtual/range {v1 .. v6}, Lx/xfp4;->x3u4(Lx/xrin;Ljava/lang/String;III)V

    const/4 v13, 0x2

    goto :goto_3de

    :cond_3a2
    move v12, v2

    move-object v1, v4

    const/4 v13, 0x2

    if-ne v6, v13, :cond_3bf

    iget v2, v0, Lx/x004;->x004:I

    iget v4, v0, Lx/x004;->x3u4:I

    div-int/2addr v4, v13

    add-int/2addr v4, v2

    iget v2, v0, Lx/x004;->x4qd:I

    iget v5, v0, Lx/x004;->xyhq:I

    add-int/2addr v2, v5

    mul-int/lit8 v5, v12, 0xc

    add-int/2addr v2, v5

    iget v5, v0, Lx/x004;->xv4z:I

    sub-int/2addr v2, v5

    add-int/lit8 v5, v2, 0xc

    move-object/from16 v2, p1

    invoke-virtual/range {v1 .. v6}, Lx/xfp4;->x3u4(Lx/xrin;Ljava/lang/String;III)V

    :cond_3bf
    const/4 v2, 0x1

    if-ne v6, v2, :cond_3de

    iget v4, v0, Lx/x004;->x004:I

    iget v5, v0, Lx/x004;->x3u4:I

    add-int/2addr v4, v5

    add-int/lit8 v4, v4, -0x5

    iget v5, v0, Lx/x004;->x4qd:I

    iget v2, v0, Lx/x004;->xyhq:I

    add-int/2addr v5, v2

    mul-int/lit8 v2, v12, 0xc

    add-int/2addr v5, v2

    iget v2, v0, Lx/x004;->xv4z:I

    sub-int/2addr v5, v2

    add-int/lit8 v5, v5, 0xc

    move-object/from16 v2, p1

    const/16 v16, 0x1

    invoke-virtual/range {v1 .. v6}, Lx/xfp4;->x3u4(Lx/xrin;Ljava/lang/String;III)V

    goto :goto_3e0

    :cond_3de
    :goto_3de
    const/16 v16, 0x1

    :goto_3e0
    move v2, v9

    :goto_3e1
    add-int/lit8 v3, v12, 0x1

    move-object/from16 v1, p1

    const/4 v9, 0x2

    const/4 v12, 0x0

    const/4 v13, 0x1

    goto/16 :goto_b2

    :cond_3ea
    :goto_3ea
    return-void

    nop

    :pswitch_data_3ec
    .packed-switch -0x1
        :pswitch_322
        :pswitch_31f
        :pswitch_31c
        :pswitch_319
        :pswitch_316
        :pswitch_313
        :pswitch_310
        :pswitch_309
        :pswitch_30d
        :pswitch_30a
        :pswitch_30a
    .end packed-switch
.end method

.method public final x3u4(Lx/xrin;I)V
    .registers 22

    move-object/from16 v0, p0

    move-object/from16 v2, p1

    iget v7, v0, Lx/x004;->x004:I

    iget v1, v0, Lx/x004;->x4qd:I

    iget v8, v0, Lx/x004;->x3u4:I

    invoke-virtual {v2}, Lx/xrin;->x3u4()I

    move-result v9

    invoke-virtual {v2}, Lx/xrin;->xvkd()I

    move-result v10

    move/from16 v3, p2

    neg-int v3, v3

    const/4 v11, 0x0

    invoke-virtual {v2, v11, v3}, Lx/xrin;->x3u4(II)V

    if-lez v7, :cond_1d

    if-gtz v1, :cond_23

    :cond_1d
    sget-object v1, Lx/xjcx;->x3u4:Lx/x9jw;

    iget-boolean v1, v1, Lx/x9jw;->x3u4:Z

    if-eqz v1, :cond_14e

    :cond_23
    const/4 v1, -0x1

    const/4 v12, 0x0

    :goto_25
    iget-object v3, v0, Lx/x004;->x3u4:[Ljava/lang/String;

    array-length v3, v3

    if-lt v12, v3, :cond_32

    invoke-static {v2}, Lx/xjcx;->x3u4(Lx/xrin;)V

    invoke-virtual {v2, v9, v10}, Lx/xrin;->x3u4(II)V

    goto/16 :goto_14e

    :cond_32
    iget-object v3, v0, Lx/x004;->x3u4:[Ljava/lang/String;

    aget-object v3, v3, v12

    const-string v4, "--"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    const/4 v13, 0x1

    if-eqz v3, :cond_58

    const v3, 0xffffff

    invoke-virtual {v2, v3}, Lx/xrin;->x3u4(I)V

    add-int/lit8 v3, v7, 0xa

    iget v4, v0, Lx/x004;->x4qd:I

    iget v5, v0, Lx/x004;->xyhq:I

    add-int/2addr v4, v5

    mul-int/lit8 v5, v12, 0xc

    add-int/2addr v4, v5

    add-int/lit8 v4, v4, -0x6

    add-int/lit8 v5, v8, -0x14

    invoke-virtual {v2, v3, v4, v5, v13}, Lx/xrin;->x004(IIII)V

    goto/16 :goto_148

    :cond_58
    sget-object v3, Lx/xfp4;->x38g:Lx/xfp4;

    iget-object v4, v0, Lx/x004;->x3u4:[Ljava/lang/String;

    aget-object v4, v4, v12

    iget-object v5, v0, Lx/x004;->x3u4:[Ljava/lang/String;

    aget-object v5, v5, v12

    const-string v6, "|"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    const/4 v14, 0x2

    if-eqz v5, :cond_8f

    iget-object v1, v0, Lx/x004;->x3u4:[Ljava/lang/String;

    aget-object v1, v1, v12

    invoke-static {v1, v6, v11}, Lx/x7ug;->x3u4(Ljava/lang/String;Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v1

    array-length v5, v1

    const/4 v6, 0x3

    if-ne v5, v6, :cond_79

    aget-object v4, v1, v14

    :cond_79
    array-length v5, v1

    const/4 v15, 0x4

    if-ne v5, v15, :cond_86

    aget-object v4, v1, v6

    aget-object v5, v1, v14

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    goto :goto_87

    :cond_86
    const/4 v5, 0x2

    :goto_87
    aget-object v1, v1, v13

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    move v6, v5

    goto :goto_90

    :cond_8f
    const/4 v6, 0x2

    :goto_90
    move v15, v1

    packed-switch v15, :pswitch_data_150

    :goto_94
    move-object v1, v3

    goto :goto_a2

    :pswitch_96
    sget-object v3, Lx/xfp4;->x3u4:Lx/xfp4;

    goto :goto_94

    :pswitch_99
    sget-object v3, Lx/xfp4;->x1oh:Lx/xfp4;

    goto :goto_94

    :pswitch_9c
    sget-object v3, Lx/xfp4;->xyhq:Lx/xfp4;

    goto :goto_94

    :pswitch_9f
    sget-object v3, Lx/xfp4;->x38g:Lx/xfp4;

    goto :goto_94

    :goto_a2
    iget-object v3, v0, Lx/x004;->x3u4:[Ljava/lang/String;

    aget-object v3, v3, v12

    const-string v5, "<"

    invoke-virtual {v3, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_110

    iget-object v3, v0, Lx/x004;->x3u4:[Ljava/lang/String;

    aget-object v3, v3, v12

    invoke-static {v3, v5, v11}, Lx/x7ug;->x3u4(Ljava/lang/String;Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v3

    aget-object v3, v3, v13

    const-string v4, ">"

    invoke-static {v3, v4, v13}, Lx/x7ug;->x3u4(Ljava/lang/String;Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v3

    iget v4, v0, Lx/x004;->xa7i:I

    if-nez v4, :cond_cb

    aget-object v4, v3, v13

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    :goto_c8
    iput v4, v0, Lx/x004;->xa7i:I

    goto :goto_e3

    :cond_cb
    invoke-static {}, Lx/xi3g;->x3u4()J

    move-result-wide v4

    sput-wide v4, Lx/x004;->x3u4:J

    sget-wide v16, Lx/x004;->xvkd:J

    sub-long v4, v4, v16

    const-wide/16 v16, 0x3e8

    cmp-long v18, v4, v16

    if-ltz v18, :cond_e3

    sget-wide v4, Lx/x004;->x3u4:J

    sput-wide v4, Lx/x004;->xvkd:J

    iget v4, v0, Lx/x004;->xa7i:I

    sub-int/2addr v4, v13

    goto :goto_c8

    :cond_e3
    :goto_e3
    new-instance v4, Ljava/lang/StringBuffer;

    iget v5, v0, Lx/x004;->xa7i:I

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    const-string v5, " "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    aget-object v3, v3, v14

    invoke-virtual {v4, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    iget v4, v0, Lx/x004;->x004:I

    iget v5, v0, Lx/x004;->x3u4:I

    div-int/2addr v5, v14

    add-int/2addr v4, v5

    iget v5, v0, Lx/x004;->x4qd:I

    iget v13, v0, Lx/x004;->xyhq:I

    add-int/2addr v5, v13

    mul-int/lit8 v13, v12, 0xc

    add-int/2addr v5, v13

    iget v13, v0, Lx/x004;->xv4z:I

    sub-int/2addr v5, v13

    goto :goto_144

    :cond_110
    if-ne v6, v14, :cond_12c

    iget v2, v0, Lx/x004;->x004:I

    iget v3, v0, Lx/x004;->x3u4:I

    div-int/2addr v3, v14

    add-int/2addr v2, v3

    iget v3, v0, Lx/x004;->x4qd:I

    iget v5, v0, Lx/x004;->xyhq:I

    add-int/2addr v3, v5

    mul-int/lit8 v5, v12, 0xc

    add-int/2addr v3, v5

    iget v5, v0, Lx/x004;->xv4z:I

    sub-int v5, v3, v5

    move-object v3, v4

    move v4, v2

    move-object/from16 v2, p1

    invoke-virtual/range {v1 .. v6}, Lx/xfp4;->x3u4(Lx/xrin;Ljava/lang/String;III)V

    goto :goto_12d

    :cond_12c
    move-object v3, v4

    :goto_12d
    if-ne v6, v13, :cond_147

    iget v2, v0, Lx/x004;->x004:I

    iget v4, v0, Lx/x004;->x3u4:I

    add-int/2addr v2, v4

    add-int/lit8 v4, v2, -0x5

    iget v2, v0, Lx/x004;->x4qd:I

    iget v5, v0, Lx/x004;->xyhq:I

    add-int/2addr v2, v5

    mul-int/lit8 v5, v12, 0xc

    add-int/2addr v2, v5

    iget v5, v0, Lx/x004;->xv4z:I

    sub-int v5, v2, v5

    move-object/from16 v2, p1

    :goto_144
    invoke-virtual/range {v1 .. v6}, Lx/xfp4;->x3u4(Lx/xrin;Ljava/lang/String;III)V

    :cond_147
    move v1, v15

    :goto_148
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v2, p1

    goto/16 :goto_25

    :cond_14e
    :goto_14e
    return-void

    nop

    :pswitch_data_150
    .packed-switch -0x1
        :pswitch_9f
        :pswitch_9c
        :pswitch_99
        :pswitch_96
    .end packed-switch
.end method

.method public final xvkd()V
    .registers 8

    invoke-static {p0}, Lx/xm93;->x3u4(Lx/x004;)Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    :cond_7
    iget-boolean v0, p0, Lx/x004;->x3u4:Z

    const/4 v1, -0x1

    const/4 v2, 0x2

    const/16 v3, 0x8

    const/4 v4, 0x0

    if-eqz v0, :cond_6f

    sget-object v0, Lx/xjcx;->x3u4:[Z

    aget-boolean v0, v0, v3

    if-eqz v0, :cond_1e

    sget-object v0, Lx/xjcx;->x3u4:[Z

    aput-boolean v4, v0, v3

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lx/x004;->x3u4(I)V

    :cond_1e
    sget-object v0, Lx/xjcx;->x3u4:[Z

    aget-boolean v0, v0, v2

    if-eqz v0, :cond_2b

    sget-object v0, Lx/xjcx;->x3u4:[Z

    aput-boolean v4, v0, v2

    invoke-direct {p0, v1}, Lx/x004;->x3u4(I)V

    :cond_2b
    iget v0, p0, Lx/x004;->x004:I

    iget v5, p0, Lx/x004;->x3u4:I

    add-int/2addr v5, v2

    iget v6, p0, Lx/x004;->xz82:I

    invoke-static {v0, v4, v5, v6}, Lx/xjcx;->x3u4(IIII)Z

    move-result v0

    if-eqz v0, :cond_6f

    sget-boolean v0, Lx/xjcx;->xaqf:Z

    if-eqz v0, :cond_6b

    iget v0, p0, Lx/x004;->x38g:I

    if-nez v0, :cond_44

    sget v0, Lx/xjcx;->xyhq:I

    iput v0, p0, Lx/x004;->x38g:I

    :cond_44
    iget v0, p0, Lx/x004;->x38g:I

    sget v5, Lx/xjcx;->xyhq:I

    sub-int/2addr v0, v5

    iput v0, p0, Lx/x004;->xt2k:I

    iget v0, p0, Lx/x004;->xt2k:I

    if-eqz v0, :cond_5a

    sget v0, Lx/x004;->x652:I

    iget v5, p0, Lx/x004;->xt2k:I

    add-int/2addr v0, v5

    sput v0, Lx/x004;->x652:I

    sget v0, Lx/xjcx;->xyhq:I

    iput v0, p0, Lx/x004;->x38g:I

    :cond_5a
    sget v0, Lx/x004;->x652:I

    if-gez v0, :cond_60

    sput v4, Lx/x004;->x652:I

    :cond_60
    sget v0, Lx/x004;->x652:I

    iget v5, p0, Lx/x004;->x9xs:I

    if-le v0, v5, :cond_6f

    iget v0, p0, Lx/x004;->x9xs:I

    sput v0, Lx/x004;->x652:I

    goto :goto_6f

    :cond_6b
    iput v4, p0, Lx/x004;->x38g:I

    iput v4, p0, Lx/x004;->x38g:I

    :cond_6f
    :goto_6f
    sget-object v0, Lx/x004;->x3u4:Lx/xhyo;

    const/16 v5, 0xc

    if-eqz v0, :cond_b8

    sget-boolean v0, Lx/xjcx;->x004:Z

    if-eqz v0, :cond_7e

    sget-object v0, Lx/x004;->x3u4:Lx/xhyo;

    invoke-virtual {v0}, Lx/xhyo;->x3u4()Lx/x7pr;

    :cond_7e
    sget-object v0, Lx/xjcx;->xvkd:[Z

    aget-boolean v0, v0, v2

    if-eqz v0, :cond_95

    sget-object v0, Lx/x004;->x3u4:Lx/xhyo;

    iget v2, v0, Lx/xhyo;->xvkd:I

    sub-int/2addr v2, v5

    iput v2, v0, Lx/xhyo;->xvkd:I

    sget-object v0, Lx/x004;->x3u4:Lx/xhyo;

    iget v0, v0, Lx/xhyo;->xvkd:I

    if-gez v0, :cond_95

    sget-object v0, Lx/x004;->x3u4:Lx/xhyo;

    iput v4, v0, Lx/xhyo;->xvkd:I

    :cond_95
    sget-object v0, Lx/xjcx;->xvkd:[Z

    aget-boolean v0, v0, v3

    if-eqz v0, :cond_b8

    sget-object v0, Lx/xjcx;->x3u4:[Z

    aput-boolean v4, v0, v3

    sget-object v0, Lx/x004;->x3u4:Lx/xhyo;

    iget v2, v0, Lx/xhyo;->xvkd:I

    add-int/2addr v2, v5

    iput v2, v0, Lx/xhyo;->xvkd:I

    sget-object v0, Lx/x004;->x3u4:Lx/xhyo;

    iget v0, v0, Lx/xhyo;->xvkd:I

    sget-object v2, Lx/x004;->x3u4:Lx/xhyo;

    iget v2, v2, Lx/xhyo;->x102:I

    if-le v0, v2, :cond_b8

    sget-object v0, Lx/x004;->x3u4:Lx/xhyo;

    sget-object v2, Lx/x004;->x3u4:Lx/xhyo;

    iget v2, v2, Lx/xhyo;->x102:I

    iput v2, v0, Lx/xhyo;->xvkd:I

    :cond_b8
    sget-object v0, Lx/xjcx;->x3u4:[Z

    const/4 v2, 0x5

    aget-boolean v0, v0, v2

    if-nez v0, :cond_c9

    iget-object v0, p0, Lx/x004;->x3u4:Lx/xav5;

    invoke-static {v0}, Lx/xqfu;->x3u4(Lx/xav5;)Z

    move-result v0

    if-eqz v0, :cond_e7

    :cond_c9
    sget-object v0, Lx/xjcx;->x3u4:[Z

    aput-boolean v4, v0, v2

    sput-boolean v4, Lx/xjcx;->xv4z:Z

    sput-boolean v4, Lx/xjcx;->x652:Z

    sput v1, Lx/xqfu;->x7p7:I

    iget-object v0, p0, Lx/x004;->x3u4:Lx/xav5;

    if-eqz v0, :cond_d9

    iget-object v0, p0, Lx/x004;->x3u4:Lx/xav5;

    :goto_d5
    invoke-virtual {v0}, Lx/xav5;->x3u4()V

    goto :goto_e7

    :cond_d9
    iget-object v0, p0, Lx/x004;->xvkd:Lx/xav5;

    if-eqz v0, :cond_e0

    iget-object v0, p0, Lx/x004;->xvkd:Lx/xav5;

    goto :goto_d5

    :cond_e0
    iget-object v0, p0, Lx/x004;->xyhq:Lx/xav5;

    if-eqz v0, :cond_e7

    iget-object v0, p0, Lx/x004;->xyhq:Lx/xav5;

    goto :goto_d5

    :cond_e7
    :goto_e7
    sget-object v0, Lx/x004;->x3u4:Lx/xhyo;

    if-eqz v0, :cond_f1

    sget-object v0, Lx/x004;->x3u4:Lx/xhyo;

    iget-boolean v0, v0, Lx/xhyo;->x3u4:Z

    if-nez v0, :cond_13f

    :cond_f1
    iget-object v0, p0, Lx/x004;->xvkd:Lx/xav5;

    if-eqz v0, :cond_11c

    sget-object v0, Lx/xjcx;->x3u4:[Z

    aget-boolean v0, v0, v5

    if-nez v0, :cond_109

    sget-object v0, Lx/xjcx;->x3u4:[Z

    aget-boolean v0, v0, v2

    if-nez v0, :cond_109

    iget-object v0, p0, Lx/x004;->xvkd:Lx/xav5;

    invoke-static {v0}, Lx/xqfu;->x3u4(Lx/xav5;)Z

    move-result v0

    if-eqz v0, :cond_11c

    :cond_109
    sget-object v0, Lx/xjcx;->x3u4:[Z

    aput-boolean v4, v0, v5

    sget-object v0, Lx/xjcx;->x3u4:[Z

    aput-boolean v4, v0, v2

    sput-boolean v4, Lx/xjcx;->xv4z:Z

    sput-boolean v4, Lx/xjcx;->x652:Z

    iget-object v0, p0, Lx/x004;->xvkd:Lx/xav5;

    invoke-virtual {v0}, Lx/xav5;->x3u4()V

    sput v1, Lx/xqfu;->x7p7:I

    :cond_11c
    iget-object v0, p0, Lx/x004;->xyhq:Lx/xav5;

    if-eqz v0, :cond_13f

    sget-object v0, Lx/xjcx;->x3u4:[Z

    const/16 v2, 0xd

    aget-boolean v0, v0, v2

    if-nez v0, :cond_130

    iget-object v0, p0, Lx/x004;->xyhq:Lx/xav5;

    invoke-static {v0}, Lx/xqfu;->x3u4(Lx/xav5;)Z

    move-result v0

    if-eqz v0, :cond_13f

    :cond_130
    sget-object v0, Lx/xjcx;->x3u4:[Z

    aput-boolean v4, v0, v2

    sput-boolean v4, Lx/xjcx;->xv4z:Z

    sput-boolean v4, Lx/xjcx;->x652:Z

    iget-object v0, p0, Lx/x004;->xyhq:Lx/xav5;

    invoke-virtual {v0}, Lx/xav5;->x3u4()V

    sput v1, Lx/xqfu;->x7p7:I

    :cond_13f
    return-void
.end method
