.class public final Lx/x0lg;
.super Ljava/lang/Object;


# direct methods
.method private static x004(Ljava/lang/String;)Lx/x8vb;
    .registers 4

    new-instance v0, Lx/x8vb;

    const/4 v1, 0x7

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v2}, Lx/x8vb;-><init>(Ljava/lang/String;II)V

    return-object v0
.end method

.method private static x004(Ljava/lang/String;I)Lx/x8vb;
    .registers 4

    new-instance v0, Lx/x8vb;

    const/4 v1, 0x6

    invoke-direct {v0, p0, v1, p1}, Lx/x8vb;-><init>(Ljava/lang/String;II)V

    return-object v0
.end method

.method private static x102(Ljava/lang/String;)Lx/x8vb;
    .registers 4

    new-instance v0, Lx/x8vb;

    const/16 v1, 0x13

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v2}, Lx/x8vb;-><init>(Ljava/lang/String;II)V

    return-object v0
.end method

.method private static x1oh(Ljava/lang/String;)Lx/x8vb;
    .registers 4

    new-instance v0, Lx/x8vb;

    const/16 v1, 0xe

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v2}, Lx/x8vb;-><init>(Ljava/lang/String;II)V

    return-object v0
.end method

.method public static x3u4(I)I
    .registers 6

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    sget-object v2, Lx/xgna;->x3u4:[[Ljava/lang/String;

    array-length v2, v2

    const/4 v3, -0x1

    if-lt v1, v2, :cond_9

    return v3

    :cond_9
    sget-object v2, Lx/xgna;->x3u4:[[Ljava/lang/String;

    aget-object v2, v2, v1

    const/4 v4, 0x1

    aget-object v4, v2, v4

    invoke-static {v4, v3}, Lx/x17r;->x3u4(Ljava/lang/String;I)I

    move-result v4

    if-ne v4, p0, :cond_1d

    aget-object p0, v2, v0

    invoke-static {p0, v3}, Lx/x17r;->x3u4(Ljava/lang/String;I)I

    move-result p0

    return p0

    :cond_1d
    add-int/lit8 v1, v1, 0x1

    goto :goto_2
.end method

.method private static x3u4(Lx/x7cd;)I
    .registers 2

    const/16 v0, 0x15

    if-nez p0, :cond_5

    goto :goto_8

    :cond_5
    iget-byte p0, p0, Lx/x7cd;->x3u4:B

    add-int/2addr v0, p0

    :goto_8
    return v0
.end method

.method public static x3u4(IILx/x7cd;)Lx/x4kj;
    .registers 26

    move/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p2

    const/16 v3, 0x53

    if-ne v0, v3, :cond_myuu_end

    const/16 v3, 0x14

    if-ne v1, v3, :cond_myuu_179

    const-string v3, "\u0110\u1ed3ng \u00fd"

    const/16 v4, 0xb3

    invoke-static {v3, v4}, Lx/x0lg;->xvkd(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v3

    const-string v4, "T\u1eeb ch\u1ed1i"

    invoke-static {v4}, Lx/x0lg;->xvkd(Ljava/lang/String;)Lx/x8vb;

    move-result-object v4

    const-string v5, "N\u0103m 740, ta t\u00ecm th\u1ea5y c\u00e1c k\u00ed sinh tr\u00f9ng c\u1ee7a King Tuffle,\nsau \u0111\u00f3 ta \u0111\u00e3 nghi\u00ean c\u1ee9u v\u00e0 ch\u1ebf t\u1ea1o ra k\u00ed sinh tr\u00f9ng Baby.\nBaby c\u00f3 kh\u1ea3 n\u0103ng b\u00e1m v\u00e0o c\u01a1 th\u1ec3 ng\u01b0\u1eddi kh\u00e1c,\nki\u1ec3m so\u00e1t s\u1ee9c m\u1ea1nh c\u1ee7a h\u1ecd v\u00e0 l\u00e0m vi\u1ec7c theo \u00fd c\u1ee7a ta.\nTuy nhi\u00ean ta \u0111\u00e3 m\u1ea5t ki\u1ec3m so\u00e1t n\u00f3 ho\u00e0n to\u00e0n...\nNg\u01b0\u01a1i c\u00f3 th\u1ec3 gi\u00fap ta ch\u1ebf ng\u1ef1 n\u00f3 kh\u00f4ng ?"

    invoke-static {v5, v3, v4}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v3

    return-object v3

    :cond_myuu_179
    const/16 v3, 0xb3

    if-ne v1, v3, :cond_myuu_null

    const-string v3, "Quay v\u1ec1"

    const/16 v4, 0x14

    invoke-static {v3, v4}, Lx/x0lg;->xvkd(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v3

    const-string v4, "\u1ede l\u1ea1i"

    invoke-static {v4}, Lx/x0lg;->xvkd(Ljava/lang/String;)Lx/x8vb;

    move-result-object v4

    const-string v5, "Ng\u01b0\u01a1i c\u00f3 th\u1ec3 gi\u00fap ta ch\u1ebf ng\u1ef1 n\u00f3 kh\u00f4ng ?"

    invoke-static {v5, v3, v4}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v3

    return-object v3

    :cond_myuu_null
    const/4 v3, 0x0

    return-object v3

    :cond_myuu_end
    const/16 v3, 0x30

    const/16 v4, 0x19

    const-string v6, "N\u00f3i chuy\u1ec7n"

    const-string v7, "Ta c\u00f3 th\u1ec3 gi\u00fap g\u00ec cho ng\u01b0\u01a1i ?"

    const-string v10, "\u0110\u00f3ng"

    const/16 v11, 0x72

    const/16 v12, 0x34

    const-string v14, "OK"

    const/16 v15, 0x18

    const/4 v13, 0x0

    const/4 v8, 0x5

    const/4 v9, 0x6

    const/4 v5, 0x1

    const-string v20, "H\u01b0\u1edbng\nd\u1eabn\nth\u00eam"

    const-string v21, "T\u1eeb ch\u1ed1i"

    const/16 v22, 0x0

    packed-switch v0, :pswitch_data_b7e

    :pswitch_25
    return-object v22

    :pswitch_26
    const-string v0, "Mua 1 ly\nn\u01b0\u1edbc m\u00eda"

    invoke-static {v0}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v0

    const-string v1, "Mua 10 ly\nn\u01b0\u1edbc m\u00eda"

    invoke-static {v1}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v1

    const-string v2, "C\u1eadu mu\u1ed1n u\u1ed1ng g\u00ec n\u00e0o"

    invoke-static {v2, v0, v1}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :pswitch_39
    return-object v22

    :pswitch_3a
    if-ne v1, v8, :cond_61

    const-string v0, "Top\nH\u1ed9p qu\u00e0\nthi\u1ebfu nhi\n2025"

    invoke-static {v0}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v2

    const-string v0, "Top\nN\u01b0\u1edbc m\u00eda"

    invoke-static {v0}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v3

    const-string v0, "Top\nKem tr\u00e1i c\u00e2y"

    invoke-static {v0}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v4

    const-string v0, "C\u1eeda h\u00e0ng"

    const/16 v1, 0x51

    invoke-static {v0, v1}, Lx/x0lg;->x9xs(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v5

    invoke-static {v10}, Lx/x0lg;->xvkd(Ljava/lang/String;)Lx/x8vb;

    move-result-object v6

    const-string v1, "B\u1ea1n mu\u1ed1n h\u1ecfi chi?"

    invoke-static/range {v1 .. v6}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;Lx/x8vb;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_61
    return-object v22

    :pswitch_62
    if-eqz v2, :cond_7d

    invoke-static {v2}, Lx/x6gh;->xaqf(Lx/x7cd;)Z

    move-result v0

    if-eqz v0, :cond_7d

    const-string v0, "Shop\nThi\u00ean S\u1ee9"

    const/16 v1, 0x4a

    invoke-static {v0, v1}, Lx/x0lg;->x9xs(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v0

    invoke-static {v10}, Lx/x0lg;->xvkd(Ljava/lang/String;)Lx/x8vb;

    move-result-object v1

    const-string v2, "Ng\u01b0\u01a1i t\u00ecm ta c\u00f3 vi\u1ec7c g\u00ec?"

    invoke-static {v2, v0, v1}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_7d
    :pswitch_7d
    return-object v22

    :pswitch_7e
    const-string v0, "ok"

    invoke-static {v0}, Lx/x0lg;->xvkd(Ljava/lang/String;)Lx/x8vb;

    move-result-object v0

    const-string v1, "Ng\u01b0\u1eddi t\u00ecm ta c\u00f3 vi\u1ec7c g\u00ec?"

    invoke-static {v1, v0}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :pswitch_8b
    if-nez v1, :cond_a8

    const-string v0, "Th\u00f4ng tin\nChi ti\u1ebft"

    invoke-static {v0}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v0

    const-string v1, "Top 100\nBang h\u1ed9i"

    invoke-static {v1}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v1

    invoke-static {v14}, Lx/x0lg;->xvkd(Ljava/lang/String;)Lx/x8vb;

    move-result-object v2

    invoke-static/range {v21 .. v21}, Lx/x0lg;->xvkd(Ljava/lang/String;)Lx/x8vb;

    move-result-object v3

    const-string v4, "Th\u01b0\u1ee3ng \u0110\u1ebf v\u1eeba ph\u00e1t hi\u1ec7n ra 1 lo\u1ea1i kh\u00ed \u0111ang \u00e2m th\u1ea7m\nh\u1ee7y di\u1ec7t m\u1ecdi m\u1ea7m s\u1ed1ng tr\u00ean Tr\u00e1i \u0110\u1ea5t,\nn\u00f3 \u0111\u01b0\u1ee3c g\u1ecdi l\u00e0 Destron Gas.\nTa s\u1ebd \u0111\u01b0a c\u00e1c c\u1eadu \u0111\u1ebfn n\u01a1i \u1ea5y, c\u00e1c c\u1eadu \u0111\u00e3 s\u1eb5n s\u00e0ng ch\u01b0a?"

    invoke-static {v4, v0, v1, v2, v3}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_a8
    :pswitch_a8
    return-object v22

    :pswitch_a9
    if-ne v1, v15, :cond_be

    const-string v0, "\u0110\u1ebfn\nPotaufeu"

    const/16 v1, 0x8b

    invoke-static {v0, v1}, Lx/x0lg;->xvkd(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v0

    invoke-static/range {v21 .. v21}, Lx/x0lg;->xvkd(Ljava/lang/String;)Lx/x8vb;

    move-result-object v1

    const-string v2, "G\u00f4 T\u00ean, Cal\u00edch v\u00e0 Monaka \u0111ang g\u1eb7p chuy\u1ec7n \u1edf h\u00e0nh tinh\nPotaufeu\nH\u00e3y \u0111\u1ebfn \u0111\u00f3 ngay"

    invoke-static {v2, v0, v1}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_be
    const/16 v0, 0x8b

    if-ne v1, v0, :cond_e1

    const-string v0, "\u0110\u1ebfn\nTr\u00e1i \u0110\u1ea5t"

    invoke-static {v0, v15}, Lx/x0lg;->xvkd(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v0

    const-string v1, "\u0110\u1ebfn\nNam\u1ebfc"

    invoke-static {v1, v4}, Lx/x0lg;->xvkd(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v1

    const-string v2, "\u0110\u1ebfn\nXayda"

    const/16 v3, 0x1a

    invoke-static {v2, v3}, Lx/x0lg;->xvkd(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v2

    invoke-static/range {v21 .. v21}, Lx/x0lg;->xvkd(Ljava/lang/String;)Lx/x8vb;

    move-result-object v3

    const-string v4, "T\u00e0u V\u0169 Tr\u1ee5 c\u1ee7a ta c\u00f3 th\u1ec3 \u0111\u01b0a c\u1eadu \u0111\u1ebfn h\u00e0nh tinh kh\u00e1c ch\u1ec9 trong 3 gi\u00e2y.\nC\u1eadu mu\u1ed1n \u0111i \u0111\u00e2u?"

    invoke-static {v4, v0, v1, v2, v3}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_e1
    return-object v22

    :pswitch_e2
    const/16 v0, 0x8c

    if-ne v1, v0, :cond_f9

    invoke-static/range {v20 .. v20}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v0

    invoke-static {v14}, Lx/x0lg;->xvkd(Ljava/lang/String;)Lx/x8vb;

    move-result-object v1

    invoke-static/range {v21 .. v21}, Lx/x0lg;->xvkd(Ljava/lang/String;)Lx/x8vb;

    move-result-object v2

    const-string v3, "H\u00e3y gi\u00fap ta \u0111\u00e1nh b\u1ea1i b\u1ea3n sao\nNg\u01b0\u01a1i ch\u1ec9 c\u00f3 5 ph\u00fat \u0111\u1ec3 h\u1ea1 h\u1eafn\nPh\u1ea7n th\u01b0\u1edfng cho ng\u01b0\u01a1i l\u00e0 1 b\u00ecnh Commeson"

    invoke-static {v3, v0, v1, v2}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_f9
    return-object v22

    :pswitch_fa
    const-string v0, "Nh\u1eadn\nth\u01b0\u1edfng"

    invoke-static {v0}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v0

    invoke-static {v14}, Lx/x0lg;->xvkd(Ljava/lang/String;)Lx/x8vb;

    move-result-object v1

    const-string v2, "H\u00e3y c\u1ed1 g\u1eafng luy\u1ec7n t\u1eadp\nThu th\u1eadp 9.999 b\u00ed ki\u1ebfp \u0111\u1ec3 \u0111\u1ed5i trang ph\u1ee5c Yardrat nh\u00e9!"

    invoke-static {v2, v0, v1}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :pswitch_10b
    const/16 v0, 0x50

    if-ne v1, v0, :cond_11e

    const-string v0, "Chu\u1ea9n"

    const/16 v1, 0x83

    invoke-static {v0, v1}, Lx/x0lg;->xvkd(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v0

    const-string v1, "Ta m\u1edbi h\u1ea1 Fide, nh\u01b0ng n\u00f3 \u0111\u00e3 k\u1ecbp \u0111\u00e0o 1 c\u00e1i l\u1ed7\nH\u00e0nh tinh n\u00e0y s\u1eafp n\u1ed5 tung r\u1ed3i\nMau l\u01b0\u1ee3n th\u00f4i"

    invoke-static {v1, v0}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_11e
    const/16 v0, 0x83

    if-ne v1, v0, :cond_137

    const-string v0, "B\u00f3 tay"

    invoke-static {v0}, Lx/x0lg;->xvkd(Ljava/lang/String;)Lx/x8vb;

    move-result-object v0

    const-string v1, "V\u1ec1 ch\u1ed7 c\u0169"

    const/16 v2, 0x50

    invoke-static {v1, v2}, Lx/x0lg;->xvkd(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v1

    const-string v2, "\u0110\u00e2y l\u00e0 \u0111\u00e2u? Xong cmnr"

    invoke-static {v2, v0, v1}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_137
    return-object v22

    :pswitch_138
    const/16 v0, 0x9a

    if-ne v1, v0, :cond_181

    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "[LV:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Lx/xm1x;->xvkd(Lx/x7cd;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x4cd

    invoke-static {v2, v1}, Lx/x0lg;->xvkd(Lx/x7cd;I)Z

    move-result v1

    if-eqz v1, :cond_172

    invoke-static {v6}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v1

    const-string v2, "H\u1ecdc\ntuy\u1ec7t k\u1ef9"

    invoke-static {v2}, Lx/x0lg;->x652(Ljava/lang/String;)Lx/x8vb;

    move-result-object v2

    invoke-static {v0}, Lx/x0lg;->xaqf(Ljava/lang/String;)Lx/x8vb;

    move-result-object v0

    const-string v3, "Th\u1eed \u0111\u00e1nh v\u1edbi ta xem n\u00e0o.\nNg\u01b0\u01a1i c\u00f2n 1 l\u01b0\u1ee3t n\u1eefa c\u01a1 m\u00e0."

    invoke-static {v3, v1, v2, v0}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_172
    invoke-static {v6}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v1

    invoke-static {v0}, Lx/x0lg;->xaqf(Ljava/lang/String;)Lx/x8vb;

    move-result-object v0

    const-string v2, "Th\u1eed \u0111\u00e1nh v\u1edbi ta xem n\u00e0o.\nNg\u01b0\u01a1i c\u00f2n 1 l\u01b0\u1ee3t n\u1eefa c\u01a1 m\u00e0."

    invoke-static {v2, v1, v0}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_181
    return-object v22

    :pswitch_182
    const/16 v0, 0x9a

    if-ne v1, v0, :cond_199

    const-string v0, "V\u1ec1\nth\u00e1nh \u0111\u1ecba\nKaio"

    const/16 v1, 0x32

    invoke-static {v0, v1}, Lx/x0lg;->xyhq(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v0

    invoke-static/range {v21 .. v21}, Lx/x0lg;->xvkd(Ljava/lang/String;)Lx/x8vb;

    move-result-object v1

    const-string v2, "..."

    invoke-static {v2, v0, v1}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_199
    if-ne v1, v3, :cond_1b0

    const-string v0, "N\u00f3i\nchuy\u1ec7n"

    invoke-static {v0}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v0

    invoke-static/range {v20 .. v20}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v1

    invoke-static/range {v21 .. v21}, Lx/x0lg;->xvkd(Ljava/lang/String;)Lx/x8vb;

    move-result-object v2

    const-string v3, "Ch\u01b0a t\u1edbi gi\u1edd thi \u0111\u1ea5u, xem h\u01b0\u1edbng d\u1eabn \u0111\u1ec3 bi\u1ebft th\u00eam chi ti\u1ebft"

    invoke-static {v3, v0, v1, v2}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_1b0
    return-object v22

    :pswitch_1b1
    const/16 v0, 0x13

    if-ne v1, v0, :cond_1c6

    const/16 v0, 0x7e

    invoke-static {v14, v0}, Lx/x0lg;->xyhq(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v0

    invoke-static/range {v21 .. v21}, Lx/x0lg;->xvkd(Ljava/lang/String;)Lx/x8vb;

    move-result-object v1

    const-string v2, "\u00c1c qu\u1ef7 truy\u1ec1n thuy\u1ebft Hirudegarn\n\u0111\u00e3 tho\u00e1t kh\u1ecfi phong \u1ea5n ng\u00e0n n\u0103m\nH\u00e3y gi\u00fap t\u00f4i ch\u1ebf ng\u1ef1 n\u00f3"

    invoke-static {v2, v0, v1}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_1c6
    const/16 v0, 0x7e

    if-ne v1, v0, :cond_1db

    const/16 v0, 0x13

    invoke-static {v14, v0}, Lx/x0lg;->xyhq(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v0

    invoke-static/range {v21 .. v21}, Lx/x0lg;->xvkd(Ljava/lang/String;)Lx/x8vb;

    move-result-object v1

    const-string v2, "T\u00f4i s\u1ebd \u0111\u01b0a b\u1ea1n v\u1ec1"

    invoke-static {v2, v0, v1}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_1db
    return-object v22

    :pswitch_1dc
    const-string v0, "\u0110\u1ed5i\nD\u01b0a h\u1ea5u"

    invoke-static {v0}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v2

    const-string v0, "D\u00e2ng\ns\u00ednh l\u1ec5"

    invoke-static {v0}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v3

    const-string v0, "D\u00e2ng\ns\u00ednh l\u1ec5\nx\u1ecbn"

    invoke-static {v0}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v4

    const-string v0, "D\u00e2ng\nb\u00e1nh d\u1ea7y"

    invoke-static {v0}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v5

    const-string v0, "D\u00e2ng\nb\u00e1nh ch\u01b0ng"

    invoke-static {v0}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v6

    const-string v1, "Ng\u01b0\u01a1i mu\u1ed1n d\u00e2ng s\u00ednh l\u1ec5?"

    invoke-static/range {v1 .. v6}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;Lx/x8vb;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :pswitch_201
    const-string v0, "D\u01b0a h\u1ea5u \u0111ang l\u1edbn.\nC\u00f2n kho\u1ea3ng 00:00:00 n\u1eefa s\u1ebd ch\u00edn."

    invoke-static {v10}, Lx/x0lg;->xvkd(Ljava/lang/String;)Lx/x8vb;

    move-result-object v1

    invoke-static {v0, v1}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :pswitch_20c
    invoke-static {v2}, Lx/x0lg;->x3u4(Lx/x7cd;)I

    move-result v0

    if-ne v1, v0, :cond_229

    const-string v0, "H\u1ee7y b\u1ecf\ntr\u1ee9ng"

    invoke-static {v0}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v0

    const-string v1, "\u1ea4p nhanh\n1.000.000.000 v\u00e0ng"

    invoke-static {v1}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v1

    invoke-static {v10}, Lx/x0lg;->xvkd(Ljava/lang/String;)Lx/x8vb;

    move-result-object v2

    const-string v3, "B\u01b0 b\u01b0 b\u01b0..."

    invoke-static {v3, v0, v1, v2}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_229
    :pswitch_229
    return-object v22

    :pswitch_22a
    const/16 v0, 0x99

    if-ne v1, v0, :cond_258

    const-string v0, "V\u1ec1 \u0110\u1ea3o\nKam\u00ea"

    invoke-static {v0, v8}, Lx/x0lg;->xyhq(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v2

    const-string v0, "Khi\u00eau chi\u1ebfn\nBoss"

    invoke-static {v0}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v3

    const-string v0, "\u0110i\u1ec3m danh\n+1 Capsule\nBang"

    invoke-static {v0}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v4

    new-instance v5, Lx/x8vb;

    const/16 v0, 0x11

    invoke-direct {v5, v14, v0, v13}, Lx/x8vb;-><init>(Ljava/lang/String;II)V

    const-string v0, "C\u1eeda H\u00e0ng\nBang h\u1ed9i"

    invoke-static {v0}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v6

    invoke-static/range {v21 .. v21}, Lx/x0lg;->xvkd(Ljava/lang/String;)Lx/x8vb;

    move-result-object v7

    const-string v1, "Con mu\u1ed1n tr\u1edf v\u1ec1 \u0110\u1ea3o Kam\u00ea hay kh\u00e1m ph\u00e1 khu v\u1ef1c bang h\u1ed9i?"

    invoke-static/range {v1 .. v7}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;Lx/x8vb;Lx/x8vb;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_258
    const-string v0, "Khi\u00eau chi\u1ebfn\nBoss"

    invoke-static {v0}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v2

    const-string v0, "\u0110i\u1ec3m danh\n+1 Capsule\nBang"

    invoke-static {v0}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v3

    new-instance v4, Lx/x8vb;

    const/16 v0, 0x11

    invoke-direct {v4, v14, v0, v13}, Lx/x8vb;-><init>(Ljava/lang/String;II)V

    const-string v0, "C\u1eeda H\u00e0ng\nBang h\u1ed9i"

    invoke-static {v0}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v5

    invoke-static/range {v21 .. v21}, Lx/x0lg;->xvkd(Ljava/lang/String;)Lx/x8vb;

    move-result-object v6

    const-string v1, "Ng\u01b0\u01a1i \u0111ang mu\u1ed1n t\u00ecm m\u1ea3nh v\u1ee1 v\u00e0 m\u1ea3nh h\u1ed3n b\u00f4ng tai Porata trong truy\u1ec1n thuy\u1ebft, ta s\u1ebd \u0111\u01b0a ng\u01b0\u01a1i \u0111\u1ebfn \u0111\u00f3 ?"

    invoke-static/range {v1 .. v6}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;Lx/x8vb;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :pswitch_27c
    if-eq v1, v11, :cond_294

    const/16 v0, 0x73

    if-eq v1, v0, :cond_294

    const/16 v0, 0x75

    if-eq v1, v0, :cond_294

    const/16 v0, 0x76

    if-eq v1, v0, :cond_294

    const/16 v0, 0x77

    if-eq v1, v0, :cond_294

    const/16 v0, 0x78

    if-ne v1, v0, :cond_293

    goto :goto_294

    :cond_293
    return-object v22

    :cond_294
    :goto_294
    invoke-static/range {v20 .. v20}, Lx/x0lg;->x4qd(Ljava/lang/String;)Lx/x8vb;

    move-result-object v0

    const-string v1, "V\u1ec1 nh\u00e0"

    invoke-static {v2}, Lx/x0lg;->x3u4(Lx/x7cd;)I

    move-result v2

    invoke-static {v1, v2}, Lx/x0lg;->xyhq(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v1

    const-string v2, "B\u1ecdn Kai\u00f4 do con nh\u00f3c \u00d4sin c\u1ea7m \u0111\u1ea7u \u0111\u00e3 c\u00f3 m\u1eb7t t\u1ea1i \u0111\u00e2y...H\u00e3y chu\u1ea9n b\u1ecb \'Ti\u1ebfp kh\u00e1ch\' nh\u00e9!"

    invoke-static {v2, v0, v1}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :pswitch_2a9
    const/16 v0, 0x32

    if-ne v1, v0, :cond_2bc

    const-string v0, "\u0110\u1ebfn\nKaio"

    invoke-static {v0, v3}, Lx/x0lg;->xyhq(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v0

    invoke-static/range {v21 .. v21}, Lx/x0lg;->xvkd(Ljava/lang/String;)Lx/x8vb;

    move-result-object v1

    invoke-static {v7, v0, v1}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_2bc
    if-ne v1, v12, :cond_2c7

    invoke-static/range {v21 .. v21}, Lx/x0lg;->xvkd(Ljava/lang/String;)Lx/x8vb;

    move-result-object v0

    invoke-static {v7, v0}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_2c7
    if-ne v1, v11, :cond_2eb

    if-eqz v2, :cond_2e4

    iget v0, v2, Lx/x7cd;->xi3g:I

    const/16 v1, 0x1e

    if-ne v0, v1, :cond_2e4

    const-string v0, "V\u1ec1 nh\u00e0"

    invoke-static {v2}, Lx/x0lg;->x3u4(Lx/x7cd;)I

    move-result v1

    invoke-static {v0, v1}, Lx/x0lg;->xyhq(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v0

    invoke-static/range {v21 .. v21}, Lx/x0lg;->xvkd(Ljava/lang/String;)Lx/x8vb;

    move-result-object v1

    invoke-static {v7, v0, v1}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_2e4
    const-string v0, "Ng\u01b0\u01a1i h\u00e3y v\u1ec1 phe c\u1ee7a m\u00ecnh m\u00e0 th\u1ec3 hi\u1ec7n"

    invoke-static {v0}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_2eb
    return-object v22

    :pswitch_2ec
    const/16 v0, 0x32

    if-ne v1, v0, :cond_307

    const-string v0, "\u0110\u1ebfn\nKaio"

    invoke-static {v0, v3}, Lx/x0lg;->xyhq(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v0

    const-string v1, "\u0110\u1ebfn\nh\u00e0nh tinh\nBill"

    const/16 v2, 0x9a

    invoke-static {v1, v2}, Lx/x0lg;->xyhq(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v1

    invoke-static/range {v21 .. v21}, Lx/x0lg;->xvkd(Ljava/lang/String;)Lx/x8vb;

    move-result-object v2

    invoke-static {v7, v0, v1, v2}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_307
    const/16 v0, 0x9a

    if-ne v1, v0, :cond_324

    const-string v0, "V\u1ec1\nth\u00e1nh \u0111\u1ecba"

    const/16 v1, 0x32

    invoke-static {v0, v1}, Lx/x0lg;->xyhq(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v0

    const-string v1, "\u0110\u1ebfn\nh\u00e0nh tinh\nng\u1ee5c t\u00f9"

    const/16 v2, 0x9b

    invoke-static {v1, v2}, Lx/x0lg;->xyhq(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v1

    invoke-static/range {v21 .. v21}, Lx/x0lg;->xvkd(Ljava/lang/String;)Lx/x8vb;

    move-result-object v2

    invoke-static {v7, v0, v1, v2}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_324
    const/16 v0, 0x9b

    if-ne v1, v0, :cond_339

    const-string v0, "Quay v\u1ec1"

    const/16 v1, 0x9a

    invoke-static {v0, v1}, Lx/x0lg;->xyhq(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v0

    invoke-static/range {v21 .. v21}, Lx/x0lg;->xvkd(Ljava/lang/String;)Lx/x8vb;

    move-result-object v1

    invoke-static {v7, v0, v1}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_339
    const/16 v0, 0xa5

    if-ne v1, v0, :cond_354

    const-string v0, "Quay v\u1ec1"

    invoke-static {v0}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v0

    const-string v1, "B\u00f9a h\u1ed7\ntr\u1ee3"

    invoke-static {v1}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v1

    invoke-static/range {v21 .. v21}, Lx/x0lg;->xvkd(Ljava/lang/String;)Lx/x8vb;

    move-result-object v2

    const-string v3, "Mau h\u00fat n\u0103ng l\u01b0\u1ee3ng t\u00e0 \u00e1c trong ng\u01b0\u1eddi c\u1eadu \u1ea5y (D\u00f9ng t\u1ef1 \u0111\u1ed9ng luy\u1ec7n t\u1eadp)"

    invoke-static {v3, v0, v1, v2}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_354
    if-ne v1, v12, :cond_380

    if-eqz v2, :cond_373

    iget v0, v2, Lx/x7cd;->xi3g:I

    const/16 v1, 0x1e

    if-ne v0, v1, :cond_373

    iget-short v0, v2, Lx/x7cd;->x3u4:S

    if-lt v0, v5, :cond_373

    iget-short v0, v2, Lx/x7cd;->x3u4:S

    if-gt v0, v9, :cond_373

    const-string v0, "\u0110i theo\n\u00d4sin"

    invoke-static {v0, v11}, Lx/x0lg;->xyhq(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v0

    const-string v1, "B\u00e2y gi\u1edd t\u00f4i s\u1ebd b\u00ed m\u1eadt...\n\u0111u\u1ed5i theo 2 t\u00ean \u0111\u1ed3 t\u1ec3...\nQu\u00fd v\u1ecb n\u00e0o mu\u1ed1n \u0111i theo th\u00ec xin m\u1eddi !"

    invoke-static {v1, v0}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_373
    const-string v0, "Ok"

    invoke-static {v0}, Lx/x0lg;->xvkd(Ljava/lang/String;)Lx/x8vb;

    move-result-object v0

    const-string v1, "V\u00e0o l\u00fac 12h t\u00f4i s\u1ebd b\u00ed m\u1eadt...\n\u0111u\u1ed5i theo 2 t\u00ean \u0111\u1ed3 t\u1ec3...\nQu\u00fd v\u1ecb n\u00e0o mu\u1ed1n \u0111i theo th\u00ec xin m\u1eddi !"

    invoke-static {v1, v0}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_380
    const/16 v0, 0x7f

    if-ne v1, v0, :cond_39b

    const-string v0, "Ph\u00f9 h\u1ed9\n10 ng\u1ecdc"

    invoke-static {v0}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v0

    invoke-static/range {v21 .. v21}, Lx/x0lg;->xvkd(Ljava/lang/String;)Lx/x8vb;

    move-result-object v1

    const-string v2, "V\u1ec1\n\u0110\u1ea1i H\u1ed9i\nV\u00f5 Thu\u1eadt"

    invoke-static {v2, v12}, Lx/x0lg;->xyhq(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v2

    const-string v3, "Ta s\u1ebd ph\u00f9 h\u1ed9 ng\u01b0\u01a1i b\u1eb1ng\nngu\u1ed3n s\u1ee9c m\u1ea1nh c\u1ee7a Th\u1ea7n Kai\u00f4\n+1 tri\u1ec7u HP, +1 tri\u1ec7u KI, +10k S\u1ee9c \u0111\u00e1nh\nL\u01b0u \u00fd: s\u1ee9c m\u1ea1nh n\u00e0y s\u1ebd bi\u1ebfn m\u1ea5t khi ng\u01b0\u01a1i r\u1eddi kh\u1ecfi \u0111\u00e2y"

    invoke-static {v3, v0, v1, v2}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_39b
    if-eq v1, v11, :cond_3c4

    const/16 v0, 0x73

    if-eq v1, v0, :cond_3c4

    const/16 v0, 0x75

    if-eq v1, v0, :cond_3c4

    const/16 v0, 0x76

    if-eq v1, v0, :cond_3c4

    const/16 v0, 0x77

    if-ne v1, v0, :cond_3ae

    goto :goto_3c4

    :cond_3ae
    const/16 v0, 0x78

    if-ne v1, v0, :cond_3c3

    invoke-static/range {v20 .. v20}, Lx/x0lg;->x4qd(Ljava/lang/String;)Lx/x8vb;

    move-result-object v0

    const-string v1, "V\u1ec1 \u0110\u1ea1i h\u1ed9i\nv\u00f5 thu\u1eadt"

    invoke-static {v1, v12}, Lx/x0lg;->xyhq(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v1

    const-string v2, "\u0110\u1eebng v\u1ed9i xem th\u01b0\u1eddng Babi\u0111\u00e2y, ngay \u0111\u1ebfn cha h\u1eafn l\u00e0 th\u1ea7n ma \u0111\u1ea1o s\u0129 Bibi\u0111\u00e2y khi c\u00f2n s\u1ed1ng c\u0169ng ph\u1ea3i s\u1ee3 h\u1eafn \u0111\u1ea5y!"

    invoke-static {v2, v0, v1}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_3c3
    return-object v22

    :cond_3c4
    :goto_3c4
    if-eqz v2, :cond_405

    iget v0, v2, Lx/x7cd;->xi3g:I

    const/16 v3, 0x1e

    if-eq v0, v3, :cond_3cd

    goto :goto_405

    :cond_3cd
    if-ne v1, v11, :cond_3d7

    iget-short v0, v2, Lx/x7cd;->x3u4:S

    const/4 v3, 0x2

    if-lt v0, v3, :cond_3d7

    const/16 v0, 0x73

    goto :goto_406

    :cond_3d7
    const/16 v0, 0x73

    if-ne v1, v0, :cond_3e3

    iget-short v0, v2, Lx/x7cd;->x3u4:S

    const/4 v3, 0x3

    if-lt v0, v3, :cond_3e3

    const/16 v0, 0x75

    goto :goto_406

    :cond_3e3
    const/16 v0, 0x75

    if-ne v1, v0, :cond_3ef

    iget-short v0, v2, Lx/x7cd;->x3u4:S

    const/4 v3, 0x4

    if-lt v0, v3, :cond_3ef

    const/16 v0, 0x76

    goto :goto_406

    :cond_3ef
    const/16 v0, 0x76

    if-ne v1, v0, :cond_3fa

    iget-short v0, v2, Lx/x7cd;->x3u4:S

    if-lt v0, v8, :cond_3fa

    const/16 v0, 0x77

    goto :goto_406

    :cond_3fa
    const/16 v0, 0x77

    if-ne v1, v0, :cond_405

    iget-short v0, v2, Lx/x7cd;->x3u4:S

    if-lt v0, v9, :cond_405

    const/16 v0, 0x78

    goto :goto_406

    :cond_405
    :goto_405
    const/4 v0, -0x1

    :goto_406
    const-string v2, "\u0110\u1eebng v\u1ed9i xem th\u01b0\u1eddng Babi\u0111\u00e2y, ngay \u0111\u1ebfn cha h\u1eafn l\u00e0 th\u1ea7n ma \u0111\u1ea1o s\u0129 Bibi\u0111\u00e2y khi c\u00f2n s\u1ed1ng c\u0169ng ph\u1ea3i s\u1ee3 h\u1eafn \u0111\u1ea5y!"

    if-gez v0, :cond_413

    invoke-static/range {v20 .. v20}, Lx/x0lg;->x4qd(Ljava/lang/String;)Lx/x8vb;

    move-result-object v0

    invoke-static {v2, v0}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_413
    if-ne v1, v11, :cond_418

    const-string v1, "Xu\u1ed1ng\nt\u1ea7ng 2"

    goto :goto_42f

    :cond_418
    const/16 v3, 0x73

    if-ne v1, v3, :cond_41f

    const-string v1, "Xu\u1ed1ng\nt\u1ea7ng 3"

    goto :goto_42f

    :cond_41f
    const/16 v3, 0x75

    if-ne v1, v3, :cond_426

    const-string v1, "Xu\u1ed1ng\nt\u1ea7ng 4"

    goto :goto_42f

    :cond_426
    const/16 v3, 0x76

    if-ne v1, v3, :cond_42d

    const-string v1, "Xu\u1ed1ng\nt\u1ea7ng 5"

    goto :goto_42f

    :cond_42d
    const-string v1, "Xu\u1ed1ng\nt\u1ea7ng cu\u1ed1i"

    :goto_42f
    invoke-static/range {v20 .. v20}, Lx/x0lg;->x4qd(Ljava/lang/String;)Lx/x8vb;

    move-result-object v3

    invoke-static {v1, v0}, Lx/x0lg;->xyhq(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v0

    invoke-static {v2, v3, v0}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :pswitch_43c
    const-string v0, "\u0110\u0103ng k\u00fd\nt\u1eadp\nt\u1ef1 \u0111\u1ed9ng"

    invoke-static {v0}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v0

    const-string v1, "\u0110\u1ed3ng \u00fd\nluy\u1ec7n t\u1eadp"

    invoke-static {v1}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v1

    const-string v2, "N\u00e2ng\nGi\u1edbi h\u1ea1n\nS\u1ee9c m\u1ea1nh"

    invoke-static {v2}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v2

    const-string v3, "Kh\u00f4ng\n\u0111\u1ed3ng \u00fd"

    invoke-static {v3}, Lx/x0lg;->xvkd(Ljava/lang/String;)Lx/x8vb;

    move-result-object v3

    const-string v4, "T\u1eadp luy\u1ec7n v\u1edbi T\u1ed5 s\u01b0 Kaio s\u1ebd t\u0103ng s\u1ee9c m\u1ea1nh m\u1ed7i ph\u00fat, c\u00f3 th\u1ec3 t\u0103ng gi\u1ea3m t\u00f9y v\u00e0o kh\u1ea3 n\u0103ng \u0111\u00e1nh qu\u00e1i c\u1ee7a con"

    invoke-static {v4, v0, v1, v2, v3}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :pswitch_45b
    const-string v0, "B\u1ea3n th\u00e2n"

    invoke-static {v0}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v0

    const-string v1, "\u0110\u1ec7 t\u1eed"

    invoke-static {v1}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v1

    invoke-static/range {v21 .. v21}, Lx/x0lg;->xvkd(Ljava/lang/String;)Lx/x8vb;

    move-result-object v2

    const-string v3, "Con mu\u1ed1n n\u00e2ng gi\u1edbi h\u1ea1n s\u1ee9c m\u1ea1nh cho b\u1ea3n th\u00e2n hay \u0111\u1ec7 t\u1eed?"

    invoke-static {v3, v0, v1, v2}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :pswitch_472
    const-string v0, "C\u1eeda h\u00e0ng"

    const/16 v1, 0x9

    invoke-static {v0, v1}, Lx/x0lg;->x3u4(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v0

    const-string v1, "M\u1edf r\u1ed9ng\nH\u00e0nh trang\nR\u01b0\u01a1ng \u0111\u1ed3"

    const/16 v2, 0x16

    invoke-static {v1, v2}, Lx/x0lg;->x3u4(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v1

    const-string v2, "C\u1eeda h\u00e0ng\nH\u1ea1n s\u1eed d\u1ee5ng"

    const/16 v3, 0x17

    invoke-static {v2, v3}, Lx/x0lg;->x3u4(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v2

    const-string v3, "Ti\u1ec7m\nH\u1edbt t\u00f3c"

    invoke-static {v3, v8}, Lx/x0lg;->x3u4(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v3

    const-string v4, "Xin ch\u00e0o, ta c\u00f3 m\u1ed9t s\u1ed1 v\u1eadt ph\u1ea9m \u0111\u1eb7c bi\u1ec7t c\u1eadu c\u00f3 mu\u1ed1n xem kh\u00f4ng?"

    invoke-static {v4, v0, v1, v2, v3}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :pswitch_497
    const/16 v0, 0x66

    if-ne v1, v0, :cond_4b2

    const-string v0, "K\u1ec3\nChuy\u1ec7n"

    invoke-static {v0}, Lx/x0lg;->x004(Ljava/lang/String;)Lx/x8vb;

    move-result-object v0

    const-string v1, "Quay v\u1ec1\nQu\u00e1 kh\u1ee9"

    invoke-static {v2}, Lx/x0lg;->xvkd(Lx/x7cd;)I

    move-result v2

    invoke-static {v1, v2}, Lx/x0lg;->xyhq(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v1

    const-string v2, "Ch\u00e0o ch\u00fa, ch\u00e1u c\u00f3 th\u1ec3 gi\u00fap g\u00ec?"

    invoke-static {v2, v0, v1}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_4b2
    const-string v0, "K\u1ec3\nChuy\u1ec7n"

    invoke-static {v0}, Lx/x0lg;->x004(Ljava/lang/String;)Lx/x8vb;

    move-result-object v0

    const-string v1, "\u0110i \u0111\u1ebfn\nT\u01b0\u01a1ng lai"

    const/16 v2, 0x66

    invoke-static {v1, v2}, Lx/x0lg;->xyhq(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v1

    invoke-static/range {v21 .. v21}, Lx/x0lg;->xvkd(Ljava/lang/String;)Lx/x8vb;

    move-result-object v2

    const-string v3, "Ch\u00e0o ch\u00fa, ch\u00e1u c\u00f3 th\u1ec3 gi\u00fap g\u00ec?"

    invoke-static {v3, v0, v1, v2}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :pswitch_4cb
    const/16 v0, 0x66

    if-ne v1, v0, :cond_4de

    const-string v0, "C\u1eeda h\u00e0ng"

    const/16 v1, 0xa

    invoke-static {v0, v1}, Lx/x0lg;->x3u4(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v0

    const-string v1, "b\u1ea1n mu\u1ed1n g\u00ec \u1edf t\u00f4i?"

    invoke-static {v1, v0}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_4de
    return-object v22

    :pswitch_4df
    const-string v0, "V\u1ec1 nh\u00e0"

    invoke-static {v2}, Lx/x0lg;->x3u4(Lx/x7cd;)I

    move-result v1

    invoke-static {v0, v1}, Lx/x0lg;->xyhq(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v0

    invoke-static/range {v21 .. v21}, Lx/x0lg;->xvkd(Ljava/lang/String;)Lx/x8vb;

    move-result-object v1

    const-string v2, "Ta c\u00f3 th\u1ec3 gi\u00fap g\u00ec cho ng\u01b0\u01a1i?"

    invoke-static {v2, v0, v1}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :pswitch_4f4
    if-eq v1, v15, :cond_4fe

    if-eq v1, v4, :cond_4fe

    const/16 v0, 0x1a

    if-ne v1, v0, :cond_4fd

    goto :goto_4fe

    :cond_4fd
    return-object v22

    :cond_4fe
    :goto_4fe
    invoke-static/range {v20 .. v20}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v0

    invoke-static/range {v21 .. v21}, Lx/x0lg;->xvkd(Ljava/lang/String;)Lx/x8vb;

    move-result-object v1

    const-string v2, "Ta c\u00f3 th\u1ec3 gi\u00fap g\u00ec cho ng\u01b0\u01a1i?"

    invoke-static {v2, v0, v1}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :pswitch_50d
    invoke-static/range {v20 .. v20}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v0

    const-string v1, "Mua b\u00e1n\nK\u00fd g\u1eedi"

    invoke-static {v1}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v1

    invoke-static/range {v21 .. v21}, Lx/x0lg;->xvkd(Ljava/lang/String;)Lx/x8vb;

    move-result-object v2

    const-string v3, "C\u1eeda h\u00e0ng ch\u00fang t\u00f4i chuy\u00ean mua b\u00e1n h\u00e0ng hi\u1ec7u, h\u00e0ng \u0111\u1ed9c, c\u1ea3m \u01a1n b\u1ea1n \u0111\u00e3 gh\u00e9 th\u0103m."

    invoke-static {v3, v0, v1, v2}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :pswitch_522
    return-object v22

    :pswitch_523
    const/16 v0, 0x1b

    if-ne v1, v0, :cond_5e0

    invoke-static {}, Lx/x92o;->xyhq()J

    move-result-wide v0

    invoke-static {v2}, Lx/xb5m;->x3u4(Lx/x7cd;)Lx/x7cd;

    move-result-object v3

    invoke-static {}, Lx/x391;->xyhq()Z

    move-result v4

    if-eqz v4, :cond_54e

    if-ne v3, v2, :cond_54e

    const-string v0, "Tham gia"

    invoke-static {v0}, Lx/x0lg;->x9xs(Ljava/lang/String;)Lx/x8vb;

    move-result-object v0

    const-string v1, "Kh\u00f4ng"

    invoke-static {v1}, Lx/x0lg;->xvkd(Ljava/lang/String;)Lx/x8vb;

    move-result-object v1

    invoke-static/range {v20 .. v20}, Lx/x0lg;->x1oh(Ljava/lang/String;)Lx/x8vb;

    move-result-object v2

    const-string v3, "Doanh tr\u1ea1i trong phi\u00ean LAN do m\u00e1y ch\u1ee7 m\u1edf. H\u00e3y t\u1ea3i phi\u00ean c\u1ee7a m\u00e1y ch\u1ee7."

    invoke-static {v3, v0, v1, v2}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_54e
    invoke-static {v3, v0, v1}, Lx/xb5m;->xvkd(Lx/x7cd;J)Z

    move-result v2

    if-eqz v2, :cond_5ad

    iget-wide v2, v3, Lx/x7cd;->x5p9:J

    sub-long/2addr v2, v0

    const-wide/16 v0, 0x3e7

    add-long/2addr v2, v0

    const-wide/16 v0, 0x3e8

    div-long/2addr v2, v0

    const-wide/16 v0, 0x3c

    cmp-long v4, v2, v0

    new-instance v0, Ljava/lang/StringBuffer;

    if-lez v4, :cond_572

    const-wide/16 v4, 0x3c

    div-long/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    const-string v1, " ph\u00fat"

    goto :goto_57b

    :cond_572
    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    const-string v1, " gi\u00e2y"

    :goto_57b
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuffer;

    const-string v2, "Bang h\u1ed9i c\u1ee7a ng\u01b0\u01a1i \u0111ang \u0111\u00e1nh tr\u1ea1i \u0111\u1ed9c nh\u00e3n\nTh\u1eddi gian c\u00f2n l\u1ea1i l\u00e0 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, ". Ng\u01b0\u01a1i c\u00f3 mu\u1ed1n tham gia kh\u00f4ng?"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Tham gia"

    invoke-static {v1}, Lx/x0lg;->x9xs(Ljava/lang/String;)Lx/x8vb;

    move-result-object v1

    const-string v2, "Kh\u00f4ng"

    invoke-static {v2}, Lx/x0lg;->xvkd(Ljava/lang/String;)Lx/x8vb;

    move-result-object v2

    invoke-static/range {v20 .. v20}, Lx/x0lg;->x1oh(Ljava/lang/String;)Lx/x8vb;

    move-result-object v3

    invoke-static {v0, v1, v2, v3}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_5ad
    invoke-static {}, Lx/x391;->xyhq()Z

    move-result v2

    if-eqz v2, :cond_5ba

    const-string v0, "Bang h\u1ed9i m\u00e1y ch\u1ee7 ch\u01b0a m\u1edf doanh tr\u1ea1i ho\u1eb7c phi\u00ean \u0111\u00e3 k\u1ebft th\u00fac."

    invoke-static {v0}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_5ba
    if-eqz v3, :cond_5c9

    invoke-static {v3, v0, v1}, Lx/xb5m;->x3u4(Lx/x7cd;J)Z

    move-result v0

    if-nez v0, :cond_5c9

    const-string v0, "H\u00f4m nay b\u1ea1n \u0111\u00e3 tham gia doanh tr\u1ea1i r\u1ed3i, h\u1eb9n g\u1eb7p b\u1ea1n v\u00e0o ng\u00e0y mai"

    invoke-static {v0}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_5c9
    const-string v0, "V\u00e0o\n(mi\u1ec5n ph\u00ed)"

    invoke-static {v0}, Lx/x0lg;->x9xs(Ljava/lang/String;)Lx/x8vb;

    move-result-object v0

    const-string v1, "Kh\u00f4ng"

    invoke-static {v1}, Lx/x0lg;->xvkd(Ljava/lang/String;)Lx/x8vb;

    move-result-object v1

    invoke-static/range {v20 .. v20}, Lx/x0lg;->x1oh(Ljava/lang/String;)Lx/x8vb;

    move-result-object v2

    const-string v3, "H\u00f4m nay bang h\u1ed9i c\u1ee7a ng\u01b0\u01a1i ch\u01b0a v\u00e0o tr\u1ea1i l\u1ea7n n\u00e0o. Ng\u01b0\u01a1i c\u00f3 mu\u1ed1n v\u00e0o\nkh\u00f4ng?\n\u0110\u1ec3 v\u00e0o, ta khuy\u00ean ng\u01b0\u01a1i n\u00ean c\u00f3 3-4 ng\u01b0\u1eddi c\u00f9ng bang \u0111i c\u00f9ng."

    invoke-static {v3, v0, v1, v2}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_5e0
    return-object v22

    :pswitch_5e1
    const/16 v0, 0x2a

    if-eq v1, v0, :cond_633

    const/16 v0, 0x2b

    if-eq v1, v0, :cond_633

    const/16 v0, 0x2c

    if-ne v1, v0, :cond_5ee

    goto :goto_633

    :cond_5ee
    if-ne v1, v12, :cond_60d

    const-string v0, "Th\u00f4ng tin\nChi ti\u1ebft"

    invoke-static {v0}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v0

    const-string v1, "Gi\u1ea3i\nSi\u00eau H\u1ea1ng"

    invoke-static {v1}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v1

    const-string v2, "\u0110\u1ea1i H\u1ed9i\nV\u00f5 Thu\u1eadt\nL\u1ea7n th\u1ee9\n23"

    invoke-static {v2}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v2

    invoke-static {v10}, Lx/x0lg;->xvkd(Ljava/lang/String;)Lx/x8vb;

    move-result-object v3

    const-string v4, "\u0110\u00e3 h\u1ebft h\u1ea1n \u0111\u0103ng k\u00fd thi \u0111\u1ea5u, xin vui l\u00f2ng ch\u1edd \u0111\u1ebfn gi\u1ea3i sau"

    invoke-static {v4, v0, v1, v2, v3}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_60d
    const/16 v0, 0x81

    if-ne v1, v0, :cond_632

    invoke-static/range {v20 .. v20}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v2

    const-string v0, "Thi \u0111\u1ea5u\n2 ng\u1ecdc"

    invoke-static {v0}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v3

    const-string v0, "Thi \u0111\u1ea5u\n50.000 v\u00e0ng"

    invoke-static {v0}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v4

    const-string v0, "V\u1ec1\n\u0110\u1ea1i H\u1ed9i\nV\u00f5 Thu\u1eadt"

    invoke-static {v0, v12}, Lx/x0lg;->xyhq(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v5

    invoke-static/range {v21 .. v21}, Lx/x0lg;->xvkd(Ljava/lang/String;)Lx/x8vb;

    move-result-object v6

    const-string v1, "\u0110\u1ea1i h\u1ed9i v\u00f5 thu\u1eadt l\u1ea7n th\u1ee9 23\nDi\u1ec5n ra b\u1ea5t k\u1ec3 ng\u00e0y \u0111\u00eam, ng\u00e0y ngh\u1ec9, ng\u00e0y l\u1ec5\nPh\u1ea7n th\u01b0\u1edfng v\u00f4 c\u00f9ng qu\u00fd gi\u00e1\nNhanh ch\u00f3ng tham gia n\u00e0o"

    invoke-static/range {v1 .. v6}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;Lx/x8vb;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_632
    return-object v22

    :cond_633
    :goto_633
    const-string v0, "Top 100\n Tr\u00e1i \u0111\u1ea5t"

    invoke-static {v0}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v2

    const-string v0, "Top 100\nNamek"

    invoke-static {v0}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v3

    const-string v0, "Top 100\nXayda"

    invoke-static {v0}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v4

    const-string v0, "Xem \u0111i\u1ec3m"

    invoke-static {v0}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v5

    invoke-static {v10}, Lx/x0lg;->xvkd(Ljava/lang/String;)Lx/x8vb;

    move-result-object v6

    const-string v1, "T\u00ednh \u0111i\u1ec3m m\u00e1y \u0111\u1ea5m n\u00e0o c\u00e1c th\u00ed sinh\nM\u00e1y \u0111\u1ea5m \u0111\u1eb1ng kia kh\u00f4ng ph\u1ea3i t\u00f4i."

    invoke-static/range {v1 .. v6}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;Lx/x8vb;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :pswitch_656
    const/16 v0, 0x71

    if-ne v1, v0, :cond_67d

    const-string v0, "Top 100\nCao Th\u1ee7"

    invoke-static {v0}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v2

    invoke-static/range {v20 .. v20}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v3

    const-string v0, "Thi \u0111\u1ea5u"

    invoke-static {v0}, Lx/x0lg;->xvkd(Ljava/lang/String;)Lx/x8vb;

    move-result-object v4

    const-string v0, "\u01afu ti\u00ean\n\u0111\u1ea5u ngay"

    invoke-static {v0}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v5

    const-string v0, "V\u1ec1\n\u0110\u1ea1i H\u1ed9i\nV\u00f5 Thu\u1eadt"

    invoke-static {v0, v12}, Lx/x0lg;->xyhq(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v6

    const-string v1, "\u0110\u1ea1i h\u1ed9i v\u00f5 thu\u1eadt Si\u00eau H\u1ea1ng\ndi\u1ec5n ra 24/7 k\u1ec3 c\u1ea3 ng\u00e0y l\u1ec5 v\u00e0 ch\u1ee7 nh\u1eadt\nH\u00e3y thi \u0111\u1ea5u ngay \u0111\u1ec3 kh\u1eb3ng \u0111\u1ecbnh \u0111\u1eb3ng c\u1ea5p c\u1ee7a m\u00ecnh nh\u00e9"

    invoke-static/range {v1 .. v6}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;Lx/x8vb;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_67d
    return-object v22

    :pswitch_67e
    if-ne v1, v8, :cond_6c9

    new-array v0, v8, [Lx/x8vb;

    const-string v1, "Ch\u1ee9c n\u0103ng\npha l\u00ea"

    const/16 v2, 0x24e

    invoke-static {v1, v2}, Lx/x0lg;->xz82(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v1

    aput-object v1, v0, v13

    const-string v1, "Chuy\u1ec3n h\u00f3a\nTrang b\u1ecb"

    const/16 v2, 0x24f

    invoke-static {v1, v2}, Lx/x0lg;->xz82(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v1

    aput-object v1, v0, v5

    const-string v1, "V\u00f5 \u0111\u00e0i\nSinh t\u1eed"

    invoke-static {v1}, Lx/x0lg;->xv4z(Ljava/lang/String;)Lx/x8vb;

    move-result-object v1

    const/16 v19, 0x2

    aput-object v1, v0, v19

    const-string v1, "Ph\u00e2n r\u00e3\nTrang b\u1ecb\nK\u00edch ho\u1ea1t"

    const/16 v2, 0x3e4

    invoke-static {v1, v2}, Lx/x0lg;->xz82(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v1

    const/16 v18, 0x3

    aput-object v1, v0, v18

    const-string v1, "T\u00e1i t\u1ea1o\nCapsule\nK\u00edch ho\u1ea1t"

    const/16 v2, 0x3e5

    invoke-static {v1, v2}, Lx/x0lg;->xz82(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v1

    const/16 v17, 0x4

    aput-object v1, v0, v17

    const-string v1, "Ng\u01b0\u01a1i t\u00ecm ta c\u00f3 vi\u1ec7c g\u00ec?"

    invoke-static {v1, v0}, Lx/x0lg;->x3u4(Ljava/lang/String;[Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_6c9
    const/16 v0, 0x70

    if-eq v1, v0, :cond_840

    const/16 v0, 0xae

    if-eq v1, v0, :cond_840

    const/16 v0, 0xb5

    if-ne v1, v0, :cond_6d7

    goto/16 :goto_840

    :cond_6d7
    const/16 v0, 0x399

    invoke-static {v2, v0}, Lx/x0lg;->xyhq(Lx/x7cd;I)Z

    move-result v0

    const/16 v3, 0x71b

    invoke-static {v2, v3}, Lx/x0lg;->xyhq(Lx/x7cd;I)Z

    move-result v3

    if-eqz v0, :cond_6ee

    const-string v4, "M\u1edf ch\u1ec9 s\u1ed1\nB\u00f4ng tai\nc\u1ea5p 2"

    const/16 v6, 0x205

    :goto_6e9
    invoke-static {v4, v6}, Lx/x0lg;->xz82(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v4

    goto :goto_6fd

    :cond_6ee
    const/16 v4, 0x1c6

    invoke-static {v2, v4}, Lx/x0lg;->xyhq(Lx/x7cd;I)Z

    move-result v4

    if-eqz v4, :cond_6fb

    const-string v4, "N\u00e2ng c\u1ea5p\nB\u00f4ng tai\nc\u1ea5p 2"

    const/16 v6, 0x1ff

    goto :goto_6e9

    :cond_6fb
    move-object/from16 v4, v22

    :goto_6fd
    if-eqz v3, :cond_708

    const-string v0, "M\u1edf ch\u1ec9 s\u1ed1\nB\u00f4ng tai\nc\u1ea5p 3"

    const/16 v3, 0x1c9

    :goto_703
    invoke-static {v0, v3}, Lx/x0lg;->xz82(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v22

    goto :goto_70f

    :cond_708
    if-eqz v0, :cond_70f

    const-string v0, "N\u00e2ng c\u1ea5p\nB\u00f4ng tai\nc\u1ea5p 3"

    const/16 v3, 0x1c7

    goto :goto_703

    :cond_70f
    :goto_70f
    if-eqz v4, :cond_bhm_no4

    if-eqz v22, :cond_bhm_no4

    const/4 v0, 0x7

    new-array v3, v0, [Lx/x8vb;

    const-string v6, "S\u00e1ch\nTuy\u1ec7t K\u1ef9"

    const/16 v7, 0x250

    invoke-static {v6, v7}, Lx/x0lg;->xz82(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v6

    const/4 v7, 0x0

    aput-object v6, v3, v7

    const-string v6, "C\u1eeda h\u00e0ng\nB\u00f9a"

    const/16 v7, 0x777

    invoke-static {v6, v7}, Lx/x0lg;->xz82(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v6

    const/4 v7, 0x1

    aput-object v6, v3, v7

    const-string v6, "N\u00e2ng c\u1ea5p\nV\u1eadt ph\u1ea9m"

    const/16 v7, 0x1fe

    invoke-static {v6, v7}, Lx/x0lg;->xz82(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v6

    const/4 v7, 0x2

    aput-object v6, v3, v7

    const/4 v7, 0x3

    aput-object v4, v3, v7

    const/4 v7, 0x4

    aput-object v22, v3, v7

    const-string v6, "L\u00e0m ph\u00e9p\nNh\u1eadp \u0111\u00e1"

    const/16 v7, 0x200

    invoke-static {v6, v7}, Lx/x0lg;->xz82(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v6

    const/4 v7, 0x5

    aput-object v6, v3, v7

    const-string v6, "Nh\u1eadp\nNg\u1ecdc R\u1ed3ng"

    const/16 v7, 0x201

    invoke-static {v6, v7}, Lx/x0lg;->xz82(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v6

    const/4 v7, 0x6

    aput-object v6, v3, v7

    goto/16 :goto_829

    :cond_bhm_no4
    if-eqz v4, :cond_bhm_only22

    const/4 v0, 0x6

    new-array v3, v0, [Lx/x8vb;

    const-string v6, "S\u00e1ch\nTuy\u1ec7t K\u1ef9"

    const/16 v7, 0x250

    invoke-static {v6, v7}, Lx/x0lg;->xz82(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v6

    const/4 v7, 0x0

    aput-object v6, v3, v7

    const-string v6, "C\u1eeda h\u00e0ng\nB\u00f9a"

    const/16 v7, 0x777

    invoke-static {v6, v7}, Lx/x0lg;->xz82(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v6

    const/4 v7, 0x1

    aput-object v6, v3, v7

    const-string v6, "N\u00e2ng c\u1ea5p\nV\u1eadt ph\u1ea9m"

    const/16 v7, 0x1fe

    invoke-static {v6, v7}, Lx/x0lg;->xz82(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v6

    const/4 v7, 0x2

    aput-object v6, v3, v7

    const/4 v7, 0x3

    aput-object v4, v3, v7

    const-string v6, "L\u00e0m ph\u00e9p\nNh\u1eadp \u0111\u00e1"

    const/16 v7, 0x200

    invoke-static {v6, v7}, Lx/x0lg;->xz82(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v6

    const/4 v7, 0x4

    aput-object v6, v3, v7

    const-string v6, "Nh\u1eadp\nNg\u1ecdc R\u1ed3ng"

    const/16 v7, 0x201

    invoke-static {v6, v7}, Lx/x0lg;->xz82(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v6

    const/4 v7, 0x5

    aput-object v6, v3, v7

    goto/16 :goto_829

    :cond_bhm_only22
    if-eqz v22, :cond_bhm_base

    const/4 v0, 0x6

    new-array v3, v0, [Lx/x8vb;

    const-string v6, "S\u00e1ch\nTuy\u1ec7t K\u1ef9"

    const/16 v7, 0x250

    invoke-static {v6, v7}, Lx/x0lg;->xz82(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v6

    const/4 v7, 0x0

    aput-object v6, v3, v7

    const-string v6, "C\u1eeda h\u00e0ng\nB\u00f9a"

    const/16 v7, 0x777

    invoke-static {v6, v7}, Lx/x0lg;->xz82(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v6

    const/4 v7, 0x1

    aput-object v6, v3, v7

    const-string v6, "N\u00e2ng c\u1ea5p\nV\u1eadt ph\u1ea9m"

    const/16 v7, 0x1fe

    invoke-static {v6, v7}, Lx/x0lg;->xz82(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v6

    const/4 v7, 0x2

    aput-object v6, v3, v7

    const/4 v7, 0x3

    aput-object v22, v3, v7

    const-string v6, "L\u00e0m ph\u00e9p\nNh\u1eadp \u0111\u00e1"

    const/16 v7, 0x200

    invoke-static {v6, v7}, Lx/x0lg;->xz82(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v6

    const/4 v7, 0x4

    aput-object v6, v3, v7

    const-string v6, "Nh\u1eadp\nNg\u1ecdc R\u1ed3ng"

    const/16 v7, 0x201

    invoke-static {v6, v7}, Lx/x0lg;->xz82(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v6

    const/4 v7, 0x5

    aput-object v6, v3, v7

    goto/16 :goto_829

    :cond_bhm_base
    const/4 v0, 0x5

    new-array v3, v0, [Lx/x8vb;

    const-string v6, "S\u00e1ch\nTuy\u1ec7t K\u1ef9"

    const/16 v7, 0x250

    invoke-static {v6, v7}, Lx/x0lg;->xz82(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v6

    const/4 v7, 0x0

    aput-object v6, v3, v7

    const-string v6, "C\u1eeda h\u00e0ng\nB\u00f9a"

    const/16 v7, 0x777

    invoke-static {v6, v7}, Lx/x0lg;->xz82(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v6

    const/4 v7, 0x1

    aput-object v6, v3, v7

    const-string v6, "N\u00e2ng c\u1ea5p\nV\u1eadt ph\u1ea9m"

    const/16 v7, 0x1fe

    invoke-static {v6, v7}, Lx/x0lg;->xz82(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v6

    const/4 v7, 0x2

    aput-object v6, v3, v7

    const-string v6, "L\u00e0m ph\u00e9p\nNh\u1eadp \u0111\u00e1"

    const/16 v7, 0x200

    invoke-static {v6, v7}, Lx/x0lg;->xz82(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v6

    const/4 v7, 0x3

    aput-object v6, v3, v7

    const-string v6, "Nh\u1eadp\nNg\u1ecdc R\u1ed3ng"

    const/16 v7, 0x201

    invoke-static {v6, v7}, Lx/x0lg;->xz82(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v6

    const/4 v7, 0x4

    aput-object v6, v3, v7

    :goto_829
    invoke-static {v2, v1}, Lx/x0lg;->x3u4(Lx/x7cd;I)Z

    move-result v0

    if-eqz v0, :cond_839

    const-string v0, "Th\u01b0\u1edfng\nB\u00f9a 8h\nng\u1eabu nhi\u00ean"

    invoke-static {v0}, Lx/x0lg;->x102(Ljava/lang/String;)Lx/x8vb;

    move-result-object v0

    invoke-static {v0, v3}, Lx/x0lg;->x3u4(Lx/x8vb;[Lx/x8vb;)[Lx/x8vb;

    move-result-object v3

    :cond_839
    const-string v0, "Ng\u01b0\u01a1i t\u00ecm ta c\u00f3 vi\u1ec7c g\u00ec?"

    invoke-static {v0, v3}, Lx/x0lg;->x3u4(Ljava/lang/String;[Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_840
    :goto_840
    const-string v0, "Quay v\u1ec1"

    invoke-static {v0}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v0

    invoke-static/range {v21 .. v21}, Lx/x0lg;->xvkd(Ljava/lang/String;)Lx/x8vb;

    move-result-object v1

    const-string v2, "Ng\u01b0\u01a1i t\u00ecm ta c\u00f3 vi\u1ec7c g\u00ec?"

    invoke-static {v2, v0, v1}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :pswitch_851
    if-ne v1, v3, :cond_872

    const-string v0, "\u0110\u0103ng k\u00fd\nt\u1eadp\nt\u1ef1 \u0111\u1ed9ng"

    invoke-static {v0}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v0

    const-string v1, "T\u1eadp luy\u1ec7n\nv\u1edbi\nBubbles"

    invoke-static {v1}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v1

    const-string v2, "T\u1eadp luy\u1ec7n\nv\u1edbi\nTh\u1ea7n V\u0169 Tr\u1ee5"

    invoke-static {v2}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v2

    const-string v3, "Di chuy\u1ec3n"

    invoke-static {v3}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v3

    const-string v4, "Con m\u1ea1nh nh\u1ea5t ph\u00eda b\u1eafc v\u0169 tr\u1ee5 n\u00e0y r\u1ed3i \u0111\u1ea5y\nnh\u01b0ng ngo\u00e0i v\u0169 tr\u1ee5 bao la kia v\u1eabn c\u00f3 nh\u1eefng k\u1ebb m\u1ea1nh h\u01a1n nh\u00ecu\ncon c\u1ea7n ph\u1ea3i t\u1eadp luy\u1ec7n \u0111\u1ec3 m\u1ea1nh h\u01a1n n\u1eefa"

    invoke-static {v4, v0, v1, v2, v3}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_872
    return-object v22

    :pswitch_873
    const/16 v0, 0x2d

    if-ne v1, v0, :cond_896

    const-string v0, "\u0110\u0103ng k\u00fd\nt\u1eadp\nt\u1ef1 \u0111\u1ed9ng"

    invoke-static {v0}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v0

    const-string v1, "T\u1eadp luy\u1ec7n\nv\u1edbi\nMr.P\u00f4P\u00f4"

    invoke-static {v1}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v1

    const-string v2, "T\u1eadp luy\u1ec7n\nv\u1edbi\nTh\u01b0\u1ee3ng \u0110\u1ebf"

    invoke-static {v2}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v2

    const-string v4, "\u0110\u1ebfn\nKaio"

    invoke-static {v4, v3}, Lx/x0lg;->xvkd(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v3

    const-string v4, "Con \u0111\u00e3 m\u1ea1nh h\u01a1n ta, ta s\u1ebd ch\u1ec9 \u0111\u01b0\u1eddng cho con \u0111\u1ebfn Kaio\n\u0111\u1ec3 g\u1eb7p th\u1ea7n V\u0169 Tr\u1ee5 Ph\u01b0\u01a1ng B\u1eafc\nNg\u00e0i l\u00e0 th\u1ea7n cai qu\u1ea3n v\u0169 tr\u1ee5 n\u00e0y, h\u00e3y theo ng\u00e0i \u1ea5y h\u1ecdc v\u00f5 c\u00f4ng."

    invoke-static {v4, v0, v1, v2, v3}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_896
    const/16 v0, 0x8d

    if-ne v1, v0, :cond_8a9

    const-string v0, "v\u1ec1\nth\u1ea7n \u0111i\u1ec7n"

    const/16 v1, 0x2d

    invoke-static {v0, v1}, Lx/x0lg;->xvkd(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v0

    const-string v1, "H\u00e3y n\u1eafm l\u1ea5y tay ta mau!"

    invoke-static {v1, v0}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_8a9
    return-object v22

    :pswitch_8aa
    const/16 v0, 0x2e

    if-ne v1, v0, :cond_8cd

    const-string v0, "\u0110\u0103ng k\u00fd\nt\u1eadp\nt\u1ef1 \u0111\u1ed9ng"

    invoke-static {v0}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v0

    const-string v1, "Nhi\u1ec7m v\u1ee5"

    invoke-static {v1}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v1

    const-string v2, "T\u1eadp luy\u1ec7n\nv\u1edbi\nTh\u1ea7n M\u00e8o"

    invoke-static {v2}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v2

    const-string v3, "Th\u00e1ch \u0111\u1ea5u\nTh\u1ea7n M\u00e8o"

    invoke-static {v3}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v3

    const-string v4, "Mu\u1ed1n chi\u1ebfn th\u1eafng T\u00e0u P\u1ea3y P\u1ea3y ph\u1ea3i \u0111\u00e1nh b\u1ea1i \u0111\u01b0\u1ee3c ta \u0111\u00e3"

    invoke-static {v4, v0, v1, v2, v3}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_8cd
    return-object v22

    :pswitch_8ce
    const/16 v0, 0x2f

    if-eq v1, v0, :cond_8d8

    const/16 v0, 0x54

    if-ne v1, v0, :cond_8d7

    goto :goto_8d8

    :cond_8d7
    return-object v22

    :cond_8d8
    :goto_8d8
    const-string v0, "Nhi\u1ec7m v\u1ee5\nh\u00e0ng ng\u00e0y"

    invoke-static {v0}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v2

    const-string v0, "Nhi\u1ec7m v\u1ee5\nth\u00e0nh t\u00edch"

    invoke-static {v0}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v3

    const-string v0, "N\u1ea1p Ng\u1ecdc"

    invoke-static {v0}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v4

    const-string v0, "\u0110i\u1ec3m danh"

    invoke-static {v0}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v5

    invoke-static/range {v21 .. v21}, Lx/x0lg;->xvkd(Ljava/lang/String;)Lx/x8vb;

    move-result-object v6

    const-string v1, "Ng\u01b0\u01a1i mu\u1ed1n c\u00f3 th\u00eam ng\u1ecdc th\u00ec ch\u1ecbu kh\u00f3 l\u00e0m v\u00e0i nhi\u1ec7m v\u1ee5 s\u1ebd \u0111\u01b0\u1ee3c ng\u1ecdc th\u01b0\u1edfng"

    invoke-static/range {v1 .. v6}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;Lx/x8vb;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :pswitch_8fb
    return-object v22

    :pswitch_8fc
    if-eqz v2, :cond_90a

    iget-byte v0, v2, Lx/x7cd;->x3u4:B

    const/4 v3, 0x2

    if-eq v0, v3, :cond_90a

    const-string v0, "Con h\u00e3y v\u1ec1 h\u00e0nh tinh c\u1ee7a m\u00ecnh m\u00e0 th\u1ec3 hi\u1ec7n"

    invoke-static {v0}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_90a
    const-string v0, "Nhi\u1ec7m v\u1ee5"

    invoke-static {v0}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v0

    const-string v1, "H\u1ecdc\nK\u1ef9 n\u0103ng"

    invoke-static {v1}, Lx/x0lg;->xz82(Ljava/lang/String;)Lx/x8vb;

    move-result-object v1

    const-string v2, "Ch\u00e0o con, ta r\u1ea5t vui khi g\u1eb7p \u0111\u01b0\u1ee3c con\nCon mu\u1ed1n l\u00e0m g\u00ec n\u00e0o ?"

    invoke-static {v2, v0, v1}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :pswitch_91d
    if-eqz v2, :cond_92a

    iget-byte v0, v2, Lx/x7cd;->x3u4:B

    if-eq v0, v5, :cond_92a

    const-string v0, "Con h\u00e3y v\u1ec1 h\u00e0nh tinh c\u1ee7a m\u00ecnh m\u00e0 th\u1ec3 hi\u1ec7n"

    invoke-static {v0}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_92a
    const-string v0, "Nhi\u1ec7m v\u1ee5"

    invoke-static {v0}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x8vb;

    move-result-object v0

    const-string v1, "H\u1ecdc\nK\u1ef9 n\u0103ng"

    invoke-static {v1}, Lx/x0lg;->xz82(Ljava/lang/String;)Lx/x8vb;

    move-result-object v1

    const-string v2, "Ch\u00e0o con, ta r\u1ea5t vui khi g\u1eb7p \u0111\u01b0\u1ee3c con\nCon mu\u1ed1n l\u00e0m g\u00ec n\u00e0o ?"

    invoke-static {v2, v0, v1}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :pswitch_93d
    if-eqz v2, :cond_967

    invoke-virtual {v2}, Lx/x7cd;->x3u4()Z

    move-result v0

    if-eqz v0, :cond_967

    const-string v0, "Nhi\u1ec7m v\u1ee5"

    invoke-static {v0, v13}, Lx/x0lg;->x4qd(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v0

    const-string v1, "H\u1ecdc\nK\u1ef9 n\u0103ng"

    invoke-static {v1, v5}, Lx/x0lg;->x4qd(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v1

    const-string v2, "V\u1ec1 khu v\u1ef1c\nbang"

    const/16 v3, 0x99

    invoke-static {v2, v3}, Lx/x0lg;->xyhq(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v2

    const-string v3, "Kho b\u00e1u\nd\u01b0\u1edbi bi\u1ec3n"

    const/4 v4, 0x2

    invoke-static {v3, v4}, Lx/x0lg;->x4qd(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v3

    const-string v4, "Ch\u00e0o con, ta r\u1ea5t vui khi g\u1eb7p con\nCon mu\u1ed1n l\u00e0m g\u00ec n\u00e0o ?"

    invoke-static {v4, v0, v1, v2, v3}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_967
    const/4 v4, 0x2

    const-string v0, "Nhi\u1ec7m v\u1ee5"

    invoke-static {v0, v13}, Lx/x0lg;->x4qd(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v0

    const-string v1, "H\u1ecdc\nK\u1ef9 n\u0103ng"

    invoke-static {v1, v5}, Lx/x0lg;->x4qd(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v1

    const-string v2, "Kho b\u00e1u\nd\u01b0\u1edbi bi\u1ec3n"

    invoke-static {v2, v4}, Lx/x0lg;->x4qd(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v2

    const-string v3, "Ch\u00e0o con, ta r\u1ea5t vui khi g\u1eb7p con\nCon mu\u1ed1n l\u00e0m g\u00ec n\u00e0o ?"

    invoke-static {v3, v0, v1, v2}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :pswitch_981
    const/16 v0, 0x13

    if-ne v1, v0, :cond_a28

    const-string v0, "\u0110\u1ed9i qu\u00e2n c\u1ee7a Fide \u0111ang \u1edf Thung l\u0169ng Nappa, ta s\u1ebd \u0111\u01b0a ng\u01b0\u01a1i \u0111\u1ebfn \u0111\u00f3"

    if-eqz v2, :cond_9b4

    iget v1, v2, Lx/x7cd;->xi3g:I

    const/16 v3, 0x15

    if-ne v1, v3, :cond_9b4

    iget-short v1, v2, Lx/x7cd;->x3u4:S

    if-nez v1, :cond_9b4

    const-string v1, "\u0110\u1ebfn ch\u1ed7\nKuku\n(50m v\u00e0ng)"

    const/16 v2, -0x14

    invoke-static {v1, v2}, Lx/x0lg;->x004(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v1

    const-string v2, "\u0110\u1ebfn Cold"

    const/16 v3, 0x6d

    invoke-static {v2, v3}, Lx/x0lg;->xvkd(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v2

    const-string v3, "\u0110\u1ebfn\nNappa"

    const/16 v4, 0x44

    invoke-static {v3, v4}, Lx/x0lg;->xvkd(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v3

    invoke-static/range {v21 .. v21}, Lx/x0lg;->xvkd(Ljava/lang/String;)Lx/x8vb;

    move-result-object v4

    invoke-static {v0, v1, v2, v3, v4}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_9b4
    if-eqz v2, :cond_9e1

    iget v1, v2, Lx/x7cd;->xi3g:I

    const/16 v3, 0x15

    if-ne v1, v3, :cond_9e1

    iget-short v1, v2, Lx/x7cd;->x3u4:S

    if-ne v1, v5, :cond_9e1

    const-string v1, "\u0110\u1ebfn ch\u1ed7\nM\u1eadp \u0111\u1ea7u \u0111inh\n(50m v\u00e0ng)"

    const/16 v2, -0x15

    invoke-static {v1, v2}, Lx/x0lg;->x004(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v1

    const-string v2, "\u0110\u1ebfn Cold"

    const/16 v3, 0x6d

    invoke-static {v2, v3}, Lx/x0lg;->xvkd(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v2

    const-string v3, "\u0110\u1ebfn\nNappa"

    const/16 v4, 0x44

    invoke-static {v3, v4}, Lx/x0lg;->xvkd(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v3

    invoke-static/range {v21 .. v21}, Lx/x0lg;->xvkd(Ljava/lang/String;)Lx/x8vb;

    move-result-object v4

    invoke-static {v0, v1, v2, v3, v4}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_9e1
    if-eqz v2, :cond_a0f

    iget v1, v2, Lx/x7cd;->xi3g:I

    const/16 v3, 0x15

    if-ne v1, v3, :cond_a0f

    iget-short v1, v2, Lx/x7cd;->x3u4:S

    const/4 v3, 0x2

    if-ne v1, v3, :cond_a0f

    const-string v1, "\u0110\u1ebfn ch\u1ed7\nRambo\n(50m v\u00e0ng)"

    const/16 v2, -0x16

    invoke-static {v1, v2}, Lx/x0lg;->x004(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v1

    const-string v2, "\u0110\u1ebfn Cold"

    const/16 v3, 0x6d

    invoke-static {v2, v3}, Lx/x0lg;->xvkd(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v2

    const-string v3, "\u0110\u1ebfn\nNappa"

    const/16 v4, 0x44

    invoke-static {v3, v4}, Lx/x0lg;->xvkd(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v3

    invoke-static/range {v21 .. v21}, Lx/x0lg;->xvkd(Ljava/lang/String;)Lx/x8vb;

    move-result-object v4

    invoke-static {v0, v1, v2, v3, v4}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_a0f
    const-string v1, "\u0110\u1ebfn Cold"

    const/16 v2, 0x6d

    invoke-static {v1, v2}, Lx/x0lg;->xvkd(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v1

    const-string v2, "\u0110\u1ebfn\nNappa"

    const/16 v3, 0x44

    invoke-static {v2, v3}, Lx/x0lg;->xvkd(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v2

    invoke-static/range {v21 .. v21}, Lx/x0lg;->xvkd(Ljava/lang/String;)Lx/x8vb;

    move-result-object v3

    invoke-static {v0, v1, v2, v3}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_a28
    const/16 v0, 0x44

    if-ne v1, v0, :cond_a3f

    const-string v0, "\u0110\u1ed3ng \u00fd"

    const/16 v1, 0x13

    invoke-static {v0, v1}, Lx/x0lg;->xvkd(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v0

    invoke-static/range {v21 .. v21}, Lx/x0lg;->xvkd(Ljava/lang/String;)Lx/x8vb;

    move-result-object v1

    const-string v2, "Ng\u01b0\u01a1i mu\u1ed1n v\u1ec1 Th\u00e0nh Ph\u1ed1 Vegeta"

    invoke-static {v2, v0, v1}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_a3f
    const/16 v0, 0x1a

    if-ne v1, v0, :cond_a5e

    const-string v0, "\u0110\u1ebfn\nTr\u00e1i \u0110\u1ea5t"

    invoke-static {v0, v15}, Lx/x0lg;->xvkd(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v0

    const-string v1, "\u0110\u1ebfn\nNam\u1ebfc"

    invoke-static {v1, v4}, Lx/x0lg;->xvkd(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v1

    const-string v2, "Si\u00eau th\u1ecb"

    const/16 v3, 0x54

    invoke-static {v2, v3}, Lx/x0lg;->xvkd(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v2

    const-string v3, "T\u00e0u v\u0169 tr\u1ee5 Xayda s\u1eed d\u1ee5ng c\u00f4ng ngh\u1ec7 m\u1edbi nh\u1ea5t, c\u00f3 th\u1ec3 \u0111\u01b0a ng\u01b0\u01a1i \u0111i b\u1ea5t k\u1ef3 \u0111\u00e2u, ch\u1ec9 c\u1ea7n tr\u1ea3 ti\u1ec1n l\u00e0 \u0111\u01b0\u1ee3c."

    invoke-static {v3, v0, v1, v2}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_a5e
    return-object v22

    :pswitch_a5f
    if-ne v1, v4, :cond_a7e

    const-string v0, "\u0110\u1ebfn\nTr\u00e1i \u0110\u1ea5t"

    invoke-static {v0, v15}, Lx/x0lg;->xvkd(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v0

    const-string v1, "\u0110\u1ebfn\nXayda"

    const/16 v2, 0x1a

    invoke-static {v1, v2}, Lx/x0lg;->xvkd(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v1

    const-string v2, "Si\u00eau th\u1ecb"

    const/16 v3, 0x54

    invoke-static {v2, v3}, Lx/x0lg;->xvkd(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v2

    const-string v3, "T\u00e0u V\u0169 Tr\u1ee5 c\u1ee7a ta c\u00f3 th\u1ec3 \u0111\u01b0a c\u1eadu \u0111\u1ebfn h\u00e0nh tinh kh\u00e1c ch\u1ec9 trong 3 gi\u00e2y. C\u1eadu mu\u1ed1n \u0111i \u0111\u00e2u?"

    invoke-static {v3, v0, v1, v2}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_a7e
    return-object v22

    :pswitch_a7f
    const/16 v3, 0x54

    if-ne v1, v3, :cond_aa7

    if-eqz v2, :cond_a94

    iget-byte v0, v2, Lx/x7cd;->x3u4:B

    if-nez v0, :cond_a8a

    goto :goto_a94

    :cond_a8a
    iget-byte v0, v2, Lx/x7cd;->x3u4:B

    if-ne v0, v5, :cond_a91

    const-string v0, "\u0110\u1ebfn\nNam\u1ebfc"

    goto :goto_a96

    :cond_a91
    const-string v0, "\u0110\u1ebfn\nXayda"

    goto :goto_a96

    :cond_a94
    :goto_a94
    const-string v0, "\u0110\u1ebfn\nTr\u00e1i \u0110\u1ea5t"

    :goto_a96
    if-nez v2, :cond_a99

    goto :goto_a9b

    :cond_a99
    iget-byte v13, v2, Lx/x7cd;->x3u4:B

    :goto_a9b
    add-int/2addr v13, v15

    invoke-static {v0, v13}, Lx/x0lg;->xvkd(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v0

    const-string v1, "T\u00e0u V\u0169 Tr\u1ee5 c\u1ee7a ta c\u00f3 th\u1ec3 \u0111\u01b0a c\u1eadu \u0111\u1ebfn h\u00e0nh tinh kh\u00e1c ch\u1ec9 trong 3 gi\u00e2y. C\u1eadu mu\u1ed1n \u0111i \u0111\u00e2u?"

    invoke-static {v1, v0}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_aa7
    if-ne v1, v15, :cond_ac6

    const-string v0, "\u0110\u1ebfn\nNam\u1ebfc"

    invoke-static {v0, v4}, Lx/x0lg;->xvkd(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v0

    const-string v1, "\u0110\u1ebfn\nXayda"

    const/16 v2, 0x1a

    invoke-static {v1, v2}, Lx/x0lg;->xvkd(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v1

    const-string v2, "Si\u00eau th\u1ecb"

    const/16 v3, 0x54

    invoke-static {v2, v3}, Lx/x0lg;->xvkd(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v2

    const-string v3, "T\u00e0u V\u0169 Tr\u1ee5 c\u1ee7a ta c\u00f3 th\u1ec3 \u0111\u01b0a c\u1eadu \u0111\u1ebfn h\u00e0nh tinh kh\u00e1c ch\u1ec9 trong 3 gi\u00e2y. C\u1eadu mu\u1ed1n \u0111i \u0111\u00e2u?"

    invoke-static {v3, v0, v1, v2}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_ac6
    return-object v22

    :pswitch_ac7
    if-eqz v2, :cond_ad8

    iget-byte v0, v2, Lx/x7cd;->x3u4:B

    if-eq v0, v5, :cond_ad8

    const-string v0, "Xin l\u1ed7i anh, em ch\u1ec9 b\u00e1n \u0111\u1ed3 cho d\u00e2n t\u1ed9c Nam\u1ebfc"

    invoke-static {v6}, Lx/x0lg;->x9io(Ljava/lang/String;)Lx/x8vb;

    move-result-object v1

    invoke-static {v0, v1}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_ad8
    const/16 v16, 0x8

    invoke-static/range {v16 .. v16}, Lx/x0lg;->x3u4(I)I

    move-result v0

    const-string v1, "Anh c\u1ea7n trang b\u1ecb g\u00ec c\u1ee9 \u0111\u1ebfn ch\u1ed7 em nh\u00e9"

    if-gez v0, :cond_aeb

    invoke-static {v6}, Lx/x0lg;->x9io(Ljava/lang/String;)Lx/x8vb;

    move-result-object v0

    invoke-static {v1, v0}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_aeb
    invoke-static {v2}, Lx/xzri;->x3u4(Lx/x7cd;)Z

    move-result v2

    if-eqz v2, :cond_b06

    invoke-static {v6}, Lx/x0lg;->x9io(Ljava/lang/String;)Lx/x8vb;

    move-result-object v2

    const-string v3, "C\u1eeda\nh\u00e0ng"

    invoke-static {v3, v0}, Lx/x0lg;->x3u4(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v0

    const-string v3, "Mua l\u1ea1i v\u1eadt ph\u1ea9m \u0111\u00e3 b\u00e1n"

    invoke-static {v3}, Lx/x0lg;->xyhq(Ljava/lang/String;)Lx/x8vb;

    move-result-object v3

    invoke-static {v1, v2, v0, v3}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_b06
    invoke-static {v6}, Lx/x0lg;->x9io(Ljava/lang/String;)Lx/x8vb;

    move-result-object v2

    const-string v3, "C\u1eeda\nh\u00e0ng"

    invoke-static {v3, v0}, Lx/x0lg;->x3u4(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v0

    invoke-static {v1, v2, v0}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :pswitch_b15
    if-eqz v2, :cond_b2a

    iget-byte v1, v2, Lx/x7cd;->x3u4:B

    add-int/lit8 v3, v0, -0x7

    if-eq v1, v3, :cond_b2a

    const/4 v7, 0x7

    if-ne v0, v7, :cond_b23

    const-string v0, "Xin l\u1ed7i c\u01b0ng, ch\u1ecb ch\u1ec9 b\u00e1n \u0111\u1ed3 cho ng\u01b0\u1eddi Tr\u00e1i \u0110\u1ea5t"

    goto :goto_b25

    :cond_b23
    const-string v0, "V\u1ec1 h\u00e0nh tinh h\u1ea1 \u0111\u1eb3ng c\u1ee7a ng\u01b0\u01a1i m\u00e0 mua \u0111\u1ed3 c\u00f9i nh\u00e9. T\u1ea1i \u0111\u00e2y ta ch\u1ec9 b\u00e1n \u0111\u1ed3 cho ng\u01b0\u1eddi Xayda th\u00f4i"

    :goto_b25
    invoke-static {v0}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_b2a
    invoke-static {v0}, Lx/x0lg;->x3u4(I)I

    move-result v1

    if-gez v1, :cond_b37

    const-string v0, "Hi\u1ec7n ch\u01b0a c\u00f3 m\u1eb7t h\u00e0ng offline."

    invoke-static {v0}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_b37
    const/4 v7, 0x7

    if-ne v0, v7, :cond_b3d

    const-string v0, "C\u1eadu c\u1ea7n trang b\u1ecb g\u00ec c\u1ee9 \u0111\u1ebfn ch\u1ed7 t\u00f4i nh\u00e9"

    goto :goto_b46

    :cond_b3d
    const/16 v5, 0x8

    if-ne v0, v5, :cond_b44

    const-string v0, "Anh c\u1ea7n trang b\u1ecb g\u00ec c\u1ee9 \u0111\u1ebfn ch\u1ed7 em nh\u00e9"

    goto :goto_b46

    :cond_b44
    const-string v0, "Ng\u01b0\u01a1i c\u1ea7n trang b\u1ecb g\u00ec c\u1ee9 \u0111\u1ebfn ch\u1ed7 ta nh\u00e9"

    :goto_b46
    invoke-static {v2}, Lx/xzri;->x3u4(Lx/x7cd;)Z

    move-result v2

    if-eqz v2, :cond_b5d

    const-string v2, "C\u1eeda\nh\u00e0ng"

    invoke-static {v2, v1}, Lx/x0lg;->x3u4(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v1

    const-string v2, "Mua l\u1ea1i v\u1eadt ph\u1ea9m \u0111\u00e3 b\u00e1n"

    invoke-static {v2}, Lx/x0lg;->xyhq(Ljava/lang/String;)Lx/x8vb;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_b5d
    const-string v2, "C\u1eeda\nh\u00e0ng"

    invoke-static {v2, v1}, Lx/x0lg;->x3u4(Ljava/lang/String;I)Lx/x8vb;

    move-result-object v1

    invoke-static {v0, v1}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :pswitch_b68
    return-object v22

    :pswitch_b69
    const-string v0, "Con c\u1ed1 g\u1eafng theo Tr\u01b0\u1edfng L\u00e3o Guru h\u1ecdc th\u00e0nh t\u00e0i, \u0111\u1eebng lo l\u1eafng cho ta."

    invoke-static {}, Lmod/core/ModPrefs;->isCheatUnlocked()Z

    move-result v1

    if-eqz v1, :cond_b69_plain

    new-instance v1, Lx/x8vb;

    const-string v2, "N\u00f3i chuy\u1ec7n"

    const/16 v3, 0x2f8

    const/4 v4, 0x0

    invoke-direct {v1, v2, v3, v4}, Lx/x8vb;-><init>(Ljava/lang/String;II)V

    new-instance v2, Lx/x8vb;

    const-string v3, "T\u1eaft cheat"

    const/16 v5, 0x2f7

    invoke-direct {v2, v3, v5, v4}, Lx/x8vb;-><init>(Ljava/lang/String;II)V

    invoke-static {v0, v1, v2}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_b69_plain
    invoke-static {v0}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :pswitch_b70
    const-string v0, "Con c\u1ed1 g\u1eafng theo Vua Vegeta h\u1ecdc th\u00e0nh t\u00e0i, \u0111\u1eebng lo l\u1eafng cho ta."

    invoke-static {}, Lmod/core/ModPrefs;->isCheatUnlocked()Z

    move-result v1

    if-eqz v1, :cond_b70_plain

    new-instance v1, Lx/x8vb;

    const-string v2, "N\u00f3i chuy\u1ec7n"

    const/16 v3, 0x2f8

    const/4 v4, 0x0

    invoke-direct {v1, v2, v3, v4}, Lx/x8vb;-><init>(Ljava/lang/String;II)V

    new-instance v2, Lx/x8vb;

    const-string v3, "T\u1eaft cheat"

    const/16 v5, 0x2f7

    invoke-direct {v2, v3, v5, v4}, Lx/x8vb;-><init>(Ljava/lang/String;II)V

    invoke-static {v0, v1, v2}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_b70_plain
    invoke-static {v0}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :pswitch_b77
    const-string v0, "Con c\u1ed1 g\u1eafng theo Quy L\u00e3o Kame h\u1ecdc th\u00e0nh t\u00e0i, \u0111\u1eebng lo l\u1eafng cho ta."

    invoke-static {}, Lmod/core/ModPrefs;->isCheatUnlocked()Z

    move-result v1

    if-eqz v1, :cond_b77_plain

    new-instance v1, Lx/x8vb;

    const-string v2, "N\u00f3i chuy\u1ec7n"

    const/16 v3, 0x2f8

    const/4 v4, 0x0

    invoke-direct {v1, v2, v3, v4}, Lx/x8vb;-><init>(Ljava/lang/String;II)V

    new-instance v2, Lx/x8vb;

    const-string v3, "T\u1eaft cheat"

    const/16 v5, 0x2f7

    invoke-direct {v2, v3, v5, v4}, Lx/x8vb;-><init>(Ljava/lang/String;II)V

    invoke-static {v0, v1, v2}, Lx/x0lg;->x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :cond_b77_plain
    invoke-static {v0}, Lx/x0lg;->x3u4(Ljava/lang/String;)Lx/x4kj;

    move-result-object v0

    return-object v0

    :pswitch_data_b7e
    .packed-switch 0x0
        :pswitch_b77
        :pswitch_b70
        :pswitch_b69
        :pswitch_b68
        :pswitch_b68
        :pswitch_25
        :pswitch_25
        :pswitch_b15
        :pswitch_ac7
        :pswitch_b15
        :pswitch_a7f
        :pswitch_a5f
        :pswitch_981
        :pswitch_93d
        :pswitch_91d
        :pswitch_8fc
        :pswitch_8fb
        :pswitch_8ce
        :pswitch_8aa
        :pswitch_873
        :pswitch_851
        :pswitch_67e
        :pswitch_656
        :pswitch_5e1
        :pswitch_25
        :pswitch_523
        :pswitch_522
        :pswitch_25
        :pswitch_50d
        :pswitch_4f4
        :pswitch_4df
        :pswitch_4df
        :pswitch_4df
        :pswitch_4df
        :pswitch_4df
        :pswitch_4df
        :pswitch_4df
        :pswitch_4cb
        :pswitch_497
        :pswitch_472
        :pswitch_25
        :pswitch_25
        :pswitch_45b
        :pswitch_43c
        :pswitch_2ec
        :pswitch_2a9
        :pswitch_27c
        :pswitch_22a
        :pswitch_25
        :pswitch_229
        :pswitch_20c
        :pswitch_201
        :pswitch_1dc
        :pswitch_1b1
        :pswitch_25
        :pswitch_182
        :pswitch_138
        :pswitch_25
        :pswitch_25
        :pswitch_25
        :pswitch_10b
        :pswitch_fa
        :pswitch_e2
        :pswitch_a9
        :pswitch_a8
        :pswitch_25
        :pswitch_25
        :pswitch_8b
        :pswitch_25
        :pswitch_25
        :pswitch_7e
        :pswitch_7d
        :pswitch_25
        :pswitch_25
        :pswitch_62
        :pswitch_25
        :pswitch_25
        :pswitch_25
        :pswitch_25
        :pswitch_25
        :pswitch_25
        :pswitch_3a
        :pswitch_39
        :pswitch_25
        :pswitch_26
    .end packed-switch
.end method

.method private static x3u4(Ljava/lang/String;)Lx/x4kj;
    .registers 3

    new-instance v0, Lx/x4kj;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1, v1, v1}, Lx/x4kj;-><init>(Ljava/lang/String;[Ljava/lang/String;[I[I)V

    return-object v0
.end method

.method private static x3u4(Ljava/lang/String;Lx/x8vb;)Lx/x4kj;
    .registers 5

    new-instance v0, Lx/x4kj;

    iget-object v1, p1, Lx/x8vb;->x3u4:Ljava/lang/String;

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    iget v2, p1, Lx/x8vb;->x3u4:I

    filled-new-array {v2}, [I

    move-result-object v2

    iget p1, p1, Lx/x8vb;->xvkd:I

    filled-new-array {p1}, [I

    move-result-object p1

    invoke-direct {v0, p0, v1, v2, p1}, Lx/x4kj;-><init>(Ljava/lang/String;[Ljava/lang/String;[I[I)V

    return-object v0
.end method

.method private static x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;)Lx/x4kj;
    .registers 7

    new-instance v0, Lx/x4kj;

    iget-object v1, p1, Lx/x8vb;->x3u4:Ljava/lang/String;

    iget-object v2, p2, Lx/x8vb;->x3u4:Ljava/lang/String;

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    iget v2, p1, Lx/x8vb;->x3u4:I

    iget v3, p2, Lx/x8vb;->x3u4:I

    filled-new-array {v2, v3}, [I

    move-result-object v2

    iget p1, p1, Lx/x8vb;->xvkd:I

    iget p2, p2, Lx/x8vb;->xvkd:I

    filled-new-array {p1, p2}, [I

    move-result-object p1

    invoke-direct {v0, p0, v1, v2, p1}, Lx/x4kj;-><init>(Ljava/lang/String;[Ljava/lang/String;[I[I)V

    return-object v0
.end method

.method private static x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;Lx/x8vb;)Lx/x4kj;
    .registers 9

    new-instance v0, Lx/x4kj;

    iget-object v1, p1, Lx/x8vb;->x3u4:Ljava/lang/String;

    iget-object v2, p2, Lx/x8vb;->x3u4:Ljava/lang/String;

    iget-object v3, p3, Lx/x8vb;->x3u4:Ljava/lang/String;

    filled-new-array {v1, v2, v3}, [Ljava/lang/String;

    move-result-object v1

    iget v2, p1, Lx/x8vb;->x3u4:I

    iget v3, p2, Lx/x8vb;->x3u4:I

    iget v4, p3, Lx/x8vb;->x3u4:I

    filled-new-array {v2, v3, v4}, [I

    move-result-object v2

    iget p1, p1, Lx/x8vb;->xvkd:I

    iget p2, p2, Lx/x8vb;->xvkd:I

    iget p3, p3, Lx/x8vb;->xvkd:I

    filled-new-array {p1, p2, p3}, [I

    move-result-object p1

    invoke-direct {v0, p0, v1, v2, p1}, Lx/x4kj;-><init>(Ljava/lang/String;[Ljava/lang/String;[I[I)V

    return-object v0
.end method

.method private static x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;Lx/x8vb;Lx/x8vb;)Lx/x4kj;
    .registers 11

    new-instance v0, Lx/x4kj;

    iget-object v1, p1, Lx/x8vb;->x3u4:Ljava/lang/String;

    iget-object v2, p2, Lx/x8vb;->x3u4:Ljava/lang/String;

    iget-object v3, p3, Lx/x8vb;->x3u4:Ljava/lang/String;

    iget-object v4, p4, Lx/x8vb;->x3u4:Ljava/lang/String;

    filled-new-array {v1, v2, v3, v4}, [Ljava/lang/String;

    move-result-object v1

    iget v2, p1, Lx/x8vb;->x3u4:I

    iget v3, p2, Lx/x8vb;->x3u4:I

    iget v4, p3, Lx/x8vb;->x3u4:I

    iget v5, p4, Lx/x8vb;->x3u4:I

    filled-new-array {v2, v3, v4, v5}, [I

    move-result-object v2

    iget p1, p1, Lx/x8vb;->xvkd:I

    iget p2, p2, Lx/x8vb;->xvkd:I

    iget p3, p3, Lx/x8vb;->xvkd:I

    iget p4, p4, Lx/x8vb;->xvkd:I

    filled-new-array {p1, p2, p3, p4}, [I

    move-result-object p1

    invoke-direct {v0, p0, v1, v2, p1}, Lx/x4kj;-><init>(Ljava/lang/String;[Ljava/lang/String;[I[I)V

    return-object v0
.end method

.method private static x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;Lx/x8vb;Lx/x8vb;Lx/x8vb;)Lx/x4kj;
    .registers 13

    new-instance v0, Lx/x4kj;

    iget-object v1, p1, Lx/x8vb;->x3u4:Ljava/lang/String;

    iget-object v2, p2, Lx/x8vb;->x3u4:Ljava/lang/String;

    iget-object v3, p3, Lx/x8vb;->x3u4:Ljava/lang/String;

    iget-object v4, p4, Lx/x8vb;->x3u4:Ljava/lang/String;

    iget-object v5, p5, Lx/x8vb;->x3u4:Ljava/lang/String;

    filled-new-array {v1, v2, v3, v4, v5}, [Ljava/lang/String;

    move-result-object v1

    iget v2, p1, Lx/x8vb;->x3u4:I

    iget v3, p2, Lx/x8vb;->x3u4:I

    iget v4, p3, Lx/x8vb;->x3u4:I

    iget v5, p4, Lx/x8vb;->x3u4:I

    iget v6, p5, Lx/x8vb;->x3u4:I

    filled-new-array {v2, v3, v4, v5, v6}, [I

    move-result-object v2

    iget p1, p1, Lx/x8vb;->xvkd:I

    iget p2, p2, Lx/x8vb;->xvkd:I

    iget p3, p3, Lx/x8vb;->xvkd:I

    iget p4, p4, Lx/x8vb;->xvkd:I

    iget p5, p5, Lx/x8vb;->xvkd:I

    filled-new-array {p1, p2, p3, p4, p5}, [I

    move-result-object p1

    invoke-direct {v0, p0, v1, v2, p1}, Lx/x4kj;-><init>(Ljava/lang/String;[Ljava/lang/String;[I[I)V

    return-object v0
.end method

.method private static x3u4(Ljava/lang/String;Lx/x8vb;Lx/x8vb;Lx/x8vb;Lx/x8vb;Lx/x8vb;Lx/x8vb;)Lx/x4kj;
    .registers 15

    new-instance v0, Lx/x4kj;

    iget-object v1, p1, Lx/x8vb;->x3u4:Ljava/lang/String;

    iget-object v2, p2, Lx/x8vb;->x3u4:Ljava/lang/String;

    iget-object v3, p3, Lx/x8vb;->x3u4:Ljava/lang/String;

    iget-object v4, p4, Lx/x8vb;->x3u4:Ljava/lang/String;

    iget-object v5, p5, Lx/x8vb;->x3u4:Ljava/lang/String;

    iget-object v6, p6, Lx/x8vb;->x3u4:Ljava/lang/String;

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v1

    iget v2, p1, Lx/x8vb;->x3u4:I

    iget v3, p2, Lx/x8vb;->x3u4:I

    iget v4, p3, Lx/x8vb;->x3u4:I

    iget v5, p4, Lx/x8vb;->x3u4:I

    iget v6, p5, Lx/x8vb;->x3u4:I

    iget v7, p6, Lx/x8vb;->x3u4:I

    filled-new-array/range {v2 .. v7}, [I

    move-result-object v2

    iget p1, p1, Lx/x8vb;->xvkd:I

    iget p2, p2, Lx/x8vb;->xvkd:I

    iget p3, p3, Lx/x8vb;->xvkd:I

    iget p4, p4, Lx/x8vb;->xvkd:I

    iget p5, p5, Lx/x8vb;->xvkd:I

    iget p6, p6, Lx/x8vb;->xvkd:I

    filled-new-array/range {p1 .. p6}, [I

    move-result-object p1

    invoke-direct {v0, p0, v1, v2, p1}, Lx/x4kj;-><init>(Ljava/lang/String;[Ljava/lang/String;[I[I)V

    return-object v0
.end method

.method private static x3u4(Ljava/lang/String;[Lx/x8vb;)Lx/x4kj;
    .registers 7

    array-length v0, p1

    new-array v0, v0, [Ljava/lang/String;

    array-length v1, p1

    new-array v1, v1, [I

    array-length v2, p1

    new-array v2, v2, [I

    const/4 v3, 0x0

    :goto_a
    array-length v4, p1

    if-lt v3, v4, :cond_13

    new-instance p1, Lx/x4kj;

    invoke-direct {p1, p0, v0, v1, v2}, Lx/x4kj;-><init>(Ljava/lang/String;[Ljava/lang/String;[I[I)V

    return-object p1

    :cond_13
    aget-object v4, p1, v3

    iget-object v4, v4, Lx/x8vb;->x3u4:Ljava/lang/String;

    aput-object v4, v0, v3

    aget-object v4, p1, v3

    iget v4, v4, Lx/x8vb;->x3u4:I

    aput v4, v1, v3

    aget-object v4, p1, v3

    iget v4, v4, Lx/x8vb;->xvkd:I

    aput v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_a
.end method

.method private static x3u4(Ljava/lang/String;)Lx/x8vb;
    .registers 4

    new-instance v0, Lx/x8vb;

    const/4 v1, 0x5

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v2}, Lx/x8vb;-><init>(Ljava/lang/String;II)V

    return-object v0
.end method

.method private static x3u4(Ljava/lang/String;I)Lx/x8vb;
    .registers 4

    new-instance v0, Lx/x8vb;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1, p1}, Lx/x8vb;-><init>(Ljava/lang/String;II)V

    return-object v0
.end method

.method public static x3u4(I)Z
    .registers 2

    const/16 v0, 0x2a

    if-eq p0, v0, :cond_12

    const/16 v0, 0x2b

    if-eq p0, v0, :cond_12

    const/16 v0, 0x2c

    if-eq p0, v0, :cond_12

    const/16 v0, 0x54

    if-eq p0, v0, :cond_12

    const/4 p0, 0x0

    return p0

    :cond_12
    const/4 p0, 0x1

    return p0
.end method

.method private static x3u4(Lx/x7cd;I)Z
    .registers 4

    if-eqz p0, :cond_16

    invoke-static {p1}, Lx/x0lg;->x3u4(I)Z

    move-result p1

    if-eqz p1, :cond_16

    iget p0, p0, Lx/x7cd;->xukx:I

    invoke-static {}, Lx/x92o;->x3u4()J

    move-result-wide v0

    invoke-static {v0, v1}, Lx/x92o;->x4qd(J)I

    move-result p1

    if-eq p0, p1, :cond_16

    const/4 p0, 0x1

    return p0

    :cond_16
    const/4 p0, 0x0

    return p0
.end method

.method private static x3u4([Lx/xe73;I)Z
    .registers 5

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    :goto_5
    array-length v2, p0

    if-lt v1, v2, :cond_9

    return v0

    :cond_9
    aget-object v2, p0, v1

    if-eqz v2, :cond_1d

    aget-object v2, p0, v1

    invoke-virtual {v2}, Lx/xe73;->x3u4()Z

    move-result v2

    if-nez v2, :cond_1d

    aget-object v2, p0, v1

    iget v2, v2, Lx/xe73;->x3u4:I

    if-ne v2, p1, :cond_1d

    const/4 p0, 0x1

    return p0

    :cond_1d
    add-int/lit8 v1, v1, 0x1

    goto :goto_5
.end method

.method private static x3u4(Lx/x8vb;[Lx/x8vb;)[Lx/x8vb;
    .registers 5

    array-length v0, p1

    const/4 v1, 0x1

    add-int/2addr v0, v1

    new-array v0, v0, [Lx/x8vb;

    const/4 v2, 0x0

    aput-object p0, v0, v2

    array-length p0, p1

    invoke-static {p1, v2, v0, v1, p0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v0
.end method

.method private static x4qd(Ljava/lang/String;)Lx/x8vb;
    .registers 4

    new-instance v0, Lx/x8vb;

    const/16 v1, 0x8

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v2}, Lx/x8vb;-><init>(Ljava/lang/String;II)V

    return-object v0
.end method

.method private static x4qd(Ljava/lang/String;I)Lx/x8vb;
    .registers 4

    new-instance v0, Lx/x8vb;

    const/16 v1, 0xa

    invoke-direct {v0, p0, v1, p1}, Lx/x8vb;-><init>(Ljava/lang/String;II)V

    return-object v0
.end method

.method private static x652(Ljava/lang/String;)Lx/x8vb;
    .registers 4

    new-instance v0, Lx/x8vb;

    const/16 v1, 0x10

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v2}, Lx/x8vb;-><init>(Ljava/lang/String;II)V

    return-object v0
.end method

.method private static x9io(Ljava/lang/String;)Lx/x8vb;
    .registers 4

    new-instance v0, Lx/x8vb;

    const/16 v1, 0x14

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v2}, Lx/x8vb;-><init>(Ljava/lang/String;II)V

    return-object v0
.end method

.method private static x9xs(Ljava/lang/String;)Lx/x8vb;
    .registers 4

    new-instance v0, Lx/x8vb;

    const/16 v1, 0xc

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v2}, Lx/x8vb;-><init>(Ljava/lang/String;II)V

    return-object v0
.end method

.method private static x9xs(Ljava/lang/String;I)Lx/x8vb;
    .registers 4

    invoke-static {p1}, Lx/x0lg;->x3u4(I)I

    move-result p1

    if-gez p1, :cond_e

    new-instance p1, Lx/x8vb;

    const/4 v0, 0x5

    const/4 v1, -0x1

    invoke-direct {p1, p0, v0, v1}, Lx/x8vb;-><init>(Ljava/lang/String;II)V

    goto :goto_15

    :cond_e
    new-instance v0, Lx/x8vb;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1, p1}, Lx/x8vb;-><init>(Ljava/lang/String;II)V

    move-object p1, v0

    :goto_15
    return-object p1
.end method

.method private static xaqf(Ljava/lang/String;)Lx/x8vb;
    .registers 4

    new-instance v0, Lx/x8vb;

    const/16 v1, 0x12

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v2}, Lx/x8vb;-><init>(Ljava/lang/String;II)V

    return-object v0
.end method

.method private static xv4z(Ljava/lang/String;)Lx/x8vb;
    .registers 4

    new-instance v0, Lx/x8vb;

    const/16 v1, 0xf

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v2}, Lx/x8vb;-><init>(Ljava/lang/String;II)V

    return-object v0
.end method

.method private static xvkd(Lx/x7cd;)I
    .registers 1

    const/16 p0, 0x18

    return p0
.end method

.method private static xvkd(Ljava/lang/String;)Lx/x8vb;
    .registers 3

    new-instance v0, Lx/x8vb;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1, v1}, Lx/x8vb;-><init>(Ljava/lang/String;II)V

    return-object v0
.end method

.method private static xvkd(Ljava/lang/String;I)Lx/x8vb;
    .registers 4

    new-instance v0, Lx/x8vb;

    const/4 v1, 0x3

    invoke-direct {v0, p0, v1, p1}, Lx/x8vb;-><init>(Ljava/lang/String;II)V

    return-object v0
.end method

.method private static xvkd(Lx/x7cd;I)Z
    .registers 5

    const/4 v0, 0x0

    if-eqz p0, :cond_34

    iget-object v1, p0, Lx/x7cd;->x004:[Lx/xe73;

    if-nez v1, :cond_8

    goto :goto_34

    :cond_8
    const/4 v1, 0x0

    :goto_9
    iget-object v2, p0, Lx/x7cd;->x004:[Lx/xe73;

    array-length v2, v2

    if-lt v1, v2, :cond_f

    return v0

    :cond_f
    iget-object v2, p0, Lx/x7cd;->x004:[Lx/xe73;

    aget-object v2, v2, v1

    if-eqz v2, :cond_31

    iget-object v2, p0, Lx/x7cd;->x004:[Lx/xe73;

    aget-object v2, v2, v1

    invoke-virtual {v2}, Lx/xe73;->x3u4()Z

    move-result v2

    if-nez v2, :cond_31

    iget-object v2, p0, Lx/x7cd;->x004:[Lx/xe73;

    aget-object v2, v2, v1

    iget v2, v2, Lx/xe73;->x3u4:I

    if-ne v2, p1, :cond_31

    iget-object v2, p0, Lx/x7cd;->x004:[Lx/xe73;

    aget-object v2, v2, v1

    iget v2, v2, Lx/xe73;->xvkd:I

    if-lez v2, :cond_31

    const/4 p0, 0x1

    return p0

    :cond_31
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    :cond_34
    :goto_34
    return v0
.end method

.method private static xyhq(Ljava/lang/String;)Lx/x8vb;
    .registers 4

    new-instance v0, Lx/x8vb;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v2}, Lx/x8vb;-><init>(Ljava/lang/String;II)V

    return-object v0
.end method

.method private static xyhq(Ljava/lang/String;I)Lx/x8vb;
    .registers 4

    new-instance v0, Lx/x8vb;

    const/4 v1, 0x4

    invoke-direct {v0, p0, v1, p1}, Lx/x8vb;-><init>(Ljava/lang/String;II)V

    return-object v0
.end method

.method private static xyhq(Lx/x7cd;I)Z
    .registers 4

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    :cond_4
    iget-object v1, p0, Lx/x7cd;->x004:[Lx/xe73;

    invoke-static {v1, p1}, Lx/x0lg;->x3u4([Lx/xe73;I)Z

    move-result v1

    if-nez v1, :cond_15

    iget-object p0, p0, Lx/x7cd;->x4qd:[Lx/xe73;

    invoke-static {p0, p1}, Lx/x0lg;->x3u4([Lx/xe73;I)Z

    move-result p0

    if-nez p0, :cond_15

    return v0

    :cond_15
    const/4 p0, 0x1

    return p0
.end method

.method private static xz82(Ljava/lang/String;)Lx/x8vb;
    .registers 4

    new-instance v0, Lx/x8vb;

    const/16 v1, 0x9

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v2}, Lx/x8vb;-><init>(Ljava/lang/String;II)V

    return-object v0
.end method

.method private static xz82(Ljava/lang/String;I)Lx/x8vb;
    .registers 4

    new-instance v0, Lx/x8vb;

    const/16 v1, 0xb

    invoke-direct {v0, p0, v1, p1}, Lx/x8vb;-><init>(Ljava/lang/String;II)V

    return-object v0
.end method
