package mod;

import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.util.Calendar;
import java.util.Date;
import java.util.Hashtable;
import java.util.Vector;
import javax.microedition.lcdui.Image;
import javax.microedition.rms.RecordStore;
import x.x5j3;
import x.xab6;
import x.xav5;
import x.xfi1;
import x.xqfu;
import x.xvdb;

public final class AdminMenu {
    private static final String PREFS_NAME = "nro_mod_prefs";
    private static final String PREF_CHEAT_UNLOCKED = "cheat_unlocked";
    private static final String PREF_DHVT_LAST_REG = "dhvt_last_reg_ms";
    private static final long DHVT_COOLDOWN_MS = 3600000L;
    private static boolean cheatUnlockedFallback = false;
    private static long dhvtLastRegFallback = 0L;

    private static final String CHEAT_MENU_TAG = "offline cheat";
    private static final String ADMIN_LABEL = "Admin";
    private static final String BOSS_TITLE = "Boss";
    private static final String MINI_BOSS_TITLE_PREFIX = "Mini Boss";
    private static final int ALL_MINI_BOSS = -2;
    private static final int BOSS_ID_OFFSET = 100000;
    private static final String TIME_START = formatStartTime();

    private static String pad2(int v) {
        return v < 10 ? ("0" + v) : String.valueOf(v);
    }

    private static String formatStartTime() {
        Calendar c = Calendar.getInstance();
        c.setTime(new Date());
        return pad2(c.get(Calendar.HOUR_OF_DAY)) + ":" + pad2(c.get(Calendar.MINUTE)) + ":" + pad2(c.get(Calendar.SECOND))
                + " " + pad2(c.get(Calendar.DAY_OF_MONTH)) + "/" + pad2(c.get(Calendar.MONTH) + 1) + "/" + c.get(Calendar.YEAR);
    }

    private static final String[] MINI_BOSS_NAMES = {
        "Kuku",
        "Mập đầu đinh",
        "Rambo",
        "Ở dơ",
        "Ăn trộm",
        "Sói Héc Quyn",
        "Broly",
        "Virut",
        "Raiti",
        "Pi láp",
        "Mai",
        "Su"
    };

    private static final String[][] MINI_BOSS_MATCH = {
        {"kuku"},
        {"mập đầu đinh", "map dau dinh"},
        {"rambo"},
        {"ở dơ", "o do"},
        {"ăn trộm", "an trom"},
        {"sói hẹc quyn", "sói héc quyn", "soi hec quyn"},
        {"broly"},
        {"virut"},
        {"raiti"},
        {"pi láp", "pilap", "pilaf"},
        {"=mai"},
        {"=su"}
    };
    private static final Hashtable bossTargets = new Hashtable();
    private static final Hashtable botNameMap = new Hashtable();
    private static int botNameTick = 0;
    private static int botNameLogged = 0;
    private static final Vector tnsmCmds = new Vector();
    private static final Vector taskCmds = new Vector();
    private static final Vector bossCheatCmds = new Vector();
    private static final Vector miscCmds = new Vector();

    private static final String[] PET_TYPE_NAMES = {
        "Đệ tử thường",
        "Mabư",
        "Uub",
        "Kid Beer",
        "Kid Jiren"
    };

    // Osin shop (map 154 Hành tinh Bill) - exact items from team2026-10-7.sql shop_id=14 tab_id=39
    private static final int[] OSIN_ITEM_IDS = {880, 881, 882};
    private static final int[] OSIN_ICON_IDS = {8060, 8061, 8062};
    private static final String[] OSIN_ITEM_NAMES = {
        "Cua rang me",
        "Bạch tuộc nướng",
        "Tôm tẩm bột chiên xù"
    };
    private static final String[] OSIN_BUFF_MSGS = {
        "Cua rang me: +5% sức đánh trong 10 phút!",
        "Bạch tuộc nướng: +5% sát thương chí mạng trong 10 phút!",
        "Tôm tẩm bột chiên xù: +5% HP trong 10 phút!"
    };
    private static final boolean[] OSIN_IS_GEM = {true, true, false};
    private static final long[] OSIN_COSTS = {10L, 10L, 500000L};
    private static final int OSIN_BUFF_DURATION_MS = 600000;
    private static int osinBuffTick = 0;

    // NPC Ký gửi (xb73) - add level-2 buffs (1150-1153) + Bánh tét (752) & Bánh chưng (753)
    private static final int[] KYGUI_BUFF_V2_IDS = {1150, 1151, 1152, 1153, 752, 753};
    private static final int[] CAKE_ITEM_IDS = {752, 753};
    private static final int[] CAKE_ICON_IDS = {7079, 7080};
    private static final int[] CAKE_BONUS_PCT = {20, 30};
    private static final int CAKE_DURATION_MS = 2700000; // 45 minutes       // Lx/x7cd;.x4f0:I       // Lx/xyhq;.x4qd:J
    private static int cakeAppliedId = -1;
    private static int cakeExpectedHp = -1;
    private static int cakeExpectedKi = -1;
    private static int cakeExpectedDmg = -1;      // Lx/xb73;.x1oh:[I     // Lx/xb73;.x3u4:[Lx/xns7;          // Lx/xns7;.x3u4:Lx/xe73;            // Lx/xns7;.x3u4:I    // Lx/xb73;.x3u4:(IIIJ)Lx/xns7;   // Lx/x6wb;.x3u4:(I)J
    private static int kyGuiSyncTick = 0;

    // Lý Tiểu Nương (NPC 54, map 5 Đảo Kamê) state
    private static int ltnTick = 0;
    private static long ltnBetGold = 10000000L;
    private static int ltnRepeatCount = 0;
    private static int ltnLastChoice = -1;
    private static final java.util.Random ltnRng = new java.util.Random();

    // Whis & Tori Bot: 1 Thiên Sứ item (1048..1062) unlocks crafting & upgrade stones
    private static int thienSuTick = 0;       // Lx/x7cd;.xyhq:[Lx/xe73; // Lx/x7cd;.x102:I

    // Recalc final myChar stats with Cuồng Nộ / Biến Khỉ / Bổ Huyết / Bổ Khí multipliers // Lx/xzdk;.x5e6:()V

    // Chat quick-teleport m<mapId> (e.g. m5 -> Đảo Kamê, m10 -> Map 10, all maps)       // Lx/x36u;.x3u4:()Lx/x36u;       // Lx/x36u;.x3u4:Z
    private static volatile int pendingTpMapId = -1;

    // Native Focus Boss button directly below Pea (Đậu Thần) button      // Lx/x1at;.x43l:I             // Lx/x1at;.x4j7:I             // Lx/x1at;.x5x9:I     // Lx/x1at;.x43l:Ljavax/microedition/lcdui/Image;      // Lx/x1at;.xhyo:Ljavax/microedition/lcdui/Image;            // Lx/xjcx;.x652:I            // Lx/xjcx;.xaqf:I               // Lx/xjcx;.xvkd:I               // Lx/xjcx;.xyhq:I       // Lx/xjcx;.x652:Z         // Lx/xjcx;.xv4z:Z          // Lx/xjcx;.xmrf:Z        // Lx/xrin;.x3u4:I        // Lx/xyhq;.x3u4:Lx/xyhq;         // Lx/xyhq;.x3u4:Lx/x9io;         // Lx/xyhq;.x3u4:Lx/xkb0;  // Lx/xyhq;.x4j7:Z (static) // Lx/xyhq;.xira:J (instance) // Lx/xyhq;.x3u4:(Ljava/lang/Object;)V         // Lx/xi3g;.x3u4:()J     // Lx/x1at;.x3u4:(IIII)Z     // Lx/xrin;.x3u4:(Ljavax/microedition/lcdui/Image;III)V  // Ljavax/microedition/lcdui/Image;.createRGBImage:([IIIZ)Ljavax/microedition/lcdui/Image;
    private static boolean focusBossPressed = false;
    private static int lastFocusBossIdx = -1;
    private static Object focusBossNativeIconImg;
    private static int focusBossNativeIconZoom = -1;
    private static final int[] focusBossPos = new int[2];

    private static final String[] EXCLUDED_BOSS_CONTAINS = {
        "tàu pảy pảy", "tau pay pay",
        "karin", "yajirô", "yajiro", "mr.pôpô", "mr.popo",
        "thượng đế", "bubbles", "thần vũ trụ", "whis",
        "trung uý", "trung úy", "ninja áo tím", "rôbốt vệ sĩ",
        "tập sự", "tân binh", "chiến binh", "đội trưởng-",
        "nađíc", "cađích", "gôcu", "cađíc",
        "drabura", "bui bui", "ya côn",
        "mabư", "super bư", "bư tênk", "bư han", "kid bư",
        "xinbatô", "cha pa", "pon put", "chan xư", "yamcha",
        "jacky chun", "thiên xin hăng", "liu liu", "pôcôlô",
        "đracula", "dracula", "người vô hình", "bông băng",
        "vua quỷ sa tăng", "thỏ đầu bạc",
        "siêu bọ hung",
        "số 5", "số 6",
        "[test]", "(test)"
    };

    // GameCanvas (x.xjcx)           // Lx/xjcx;.x3u4:Lx/xvdb;          // Lx/xjcx;.x3u4:Lx/x9jw;        // Lx/xjcx;.x3u4:Lx/xqfu;

    // Menu (x.xvdb)      // Lx/xvdb;.x3u4:Lx/xfi1;       // Lx/xvdb;.x3u4:Z          // Lx/xvdb;.xyhq:I       // Lx/xvdb;.x3u4:[I          // Lx/xvdb;.xvkd:I    // Lx/xvdb;.x3u4:(Lx/xfi1;II)V        // Lx/xfi1;.x3u4:Ljava/lang/String;

    // Command (x.xav5)     // Lx/xav5;.x3u4:Ljava/lang/String;  // Lx/xav5;.x3u4:[Ljava/lang/String;    // Lx/xav5;.x3u4:Lx/x5j3;          // Lx/xav5;.x3u4:I         // Lx/xav5;.x3u4:Ljava/lang/Object;

    // Panel (x.x9jw)    // Lx/x9jw;.x1oh:Lx/xfi1;     // Lx/x9jw;.x3u4:Ljava/lang/String;    // Lx/x9jw;.x3u4:Z     // Lx/x9jw;.x3u4:Lx/x004;  // Lx/x9jw;.xvkd:[[Ljava/lang/String;   // Lx/x9jw;.x3u4:[[[Ljava/lang/String;   // Lx/x9jw;.x3u4:(B)V  // Lx/x9jw;.x3u4:(I)V     // Lx/x9jw;.xira:()V     // Lx/x9jw;.x5e6:()V

    // Native Shop (x.xzri, x.xo5j, x.x5x9, x.xuq7)         // Lx/xzri;.xvkd:I    // Lx/xzri;.x004:(I)V        // Lx/xo5j;.x3u4:Lx/xkok;       // Lx/xo5j;.x1oh:I        // Lx/xo5j;.x652:I       // Lx/xo5j;.x3u4:[Lx/x5x9;     // Lx/xyhq;.x3u4:[[Lx/xo5j; // Lx/xyhq;.x3u4:Ljava/util/Vector;    // Lx/x7cd;.x99k:I      // Lx/x7cd;.xira:I     // Lx/x7cd;.x5y7:I    // Lx/xyhq;.x004:I      // Lx/xyhq;.xz82:I     // Lx/xyhq;.xira:I
    private static int osinAppliedMealId = -1;
    private static int osinLastBaseHp = -1;
    private static int osinLastBaseDmg = -1;
    private static int osinLastBaseCrit = -1;
    private static int osinExpectedHp = -1;
    private static int osinExpectedDmg = -1;
    private static int osinExpectedCrit = -1;      // Lx/xkok;.x3u4:S    // Lx/xkok;.xvkd:S  // Lx/x6gh;.x4qd:(Lx/x7cd;II)V        // Lx/x7cd;.x5p9:[I     // Lx/x7cd;.x9xs:[J       // Lx/x7cd;.xmrf:[I  // Lx/xuq7;.x3u4:(I)Lx/xuq7; // Lx/xuq7;.<init>(SI)V     // Lx/x92o;.x3u4:()J

    // ChatPopup (x.x004) + Effect2 (x.xm3y) + Char (x.xyhq) + Npc (x.xkb0)      // Lx/x004;.x3u4:(Ljava/lang/String;ILx/xkb0;)Lx/x004;      // Lx/x004;.x3u4:Lx/x004;    // Lx/x004;.xvkd:Lx/x004;          // Lx/xm3y;.xvkd:Lx/xfi1;          // Lx/xm3y;.x004:Lx/xfi1;      // Lx/xyhq;.x3u4:Lx/x004;// Lx/xkb0;.<init>(IIIIII)V
    private static Object dummyNpc;
    private static Object activeAdminPopup;

    // TopInfo (x.xorn)
    // Verified against xorn.java & x9jw.java:4556,6623,6627,8834-8836:
    //   x3u4:I = head, xvkd:I = headIcon (-1 to draw part), xvkd:S = body, x3u4:S = leg        // x004:I          // xyhq:I        // x3u4:I    // xvkd:I        // xvkd:S         // x3u4:S        // x3u4:Ljava/lang/String;        // xvkd:Ljava/lang/String;       // xyhq:Ljava/lang/String;

    // GameScr parts (x.x1at, x.xzkv)          // Lx/x1at;.x3u4:[Lx/xzkv;         // Lx/xzkv;.x3u4:[Lx/xn01;        // Lx/x1at;.x3u4:Lx/x1at;    // Lx/x1at;.x3u4:()V

    // Player / Save (x.x15f, x.x7cd)       // Lx/x15f;.x3u4:()Lx/x15f;       // Lx/x15f;.xyhq:()V     // Lx/x15f;.x3u4:Lx/x7cd;      // Lx/x7cd;.x004:[Lx/xe73;   // Lx/x7cd;.x5p9:Z   // Lx/x7cd;.x38g:B   // Lx/x7cd;.x9xs:B     // Lx/x7cd;.x3u4:J      // Lx/x7cd;.x4qd:I        // Lx/x7cd;.x3u4:[Lx/xe73;         // Lx/x7cd;.xvkd:[Lx/xe73;     // Lx/xyhq;.x3u4:()Lx/xyhq;        // Lx/xi3g;.x3u4:(I)Ljava/lang/String;     // Lx/xyhq;.x102:J  // Lx/xyhq;.x3u4:Ljava/lang/String;      // Lx/xyhq;.xrzw:I   // Lx/xyhq;.xvkd:Ljava/lang/String;

    // Item creation & bag helpers (x.xe73, x.xkj0, x.x6gh, x.xs7o, x.xkok, x.xzri)    // Lx/xe73;.x3u4:(IIII)Lx/xe73;    // Lx/xe73;.x3u4:()Z    // Lx/xe73;.x3u4:(II)V        // Lx/xe73;.xvkd:I      // Lx/xkj0;.x3u4:([Lx/xe73;Lx/xe73;)I       // Lx/x6gh;.x3u4:(Lx/x7cd;Z)V  // Lx/xs7o;.x3u4:(S)Lx/xkok;    // Lx/xkok;.x3u4:Ljava/lang/String;      // Lx/xzri;.xvkd:(I)Lx/xe73;

    // ClientInput dialog (x.xy1y, x.xj8y)      // Lx/xy1y;.x3u4:()Lx/xy1y;     // Lx/xy1y;.x3u4:(ILjava/lang/String;)V    // Lx/xy1y;.x3u4:[Lx/xj8y;        // Lx/xqfu;.x004:Lx/xav5;    // Lx/xqfu;.xyhq:Lx/xav5;         // Lx/xj8y;.xvkd:Ljava/lang/String;     // Lx/xj8y;.x3u4:()Ljava/lang/String;     // Lx/xj8y;.x3u4:(Ljava/lang/String;)V     // Lx/xj8y;.xvkd:(I)V      // Lx/xj8y;.x3u4:(I)V

    // Pet helper (x.xg8h)     // Lx/xg8h;.xvkd:()V // Lx/xg8h;.x3u4:(Lx/x7cd;BB)V

    // Boss manager (x.xm4j, x.xzs3, x.xyhq)// Lx/xm4j;.xt2k:()V  // Lx/xm4j;.x3u4:(Lx/xzs3;Lx/x7cd;I)Z  // Lx/xm4j;.x4qd:(I)Lx/xyhq;        // Lx/xm4j;.x3u4:[Lx/xzs3;      // Lx/xm4j;.x7p7:I    // Lx/xm4j;.xjjj:J     // Lx/xm4j;.x3u4:[Lx/xv8p;        // Lx/xv8p;.x3u4:I    // Lx/xv8p;.x3u4:Z    // Lx/xv8p;.xvkd:Z // Lx/xv8p;.xvkd:J// Lx/xm4j;.x3u4:(Lx/xv8p;)Z// Lx/x7cd;.xxx5:I
    private static boolean[] wasGroupActive;
    private static long[] groupSpawnAt;
    private static int bossRespawnTick = 0;
    private static final java.util.Random BOSS_RESPAWN_RNG = new java.util.Random();          // Lx/xzs3;.x3u4:I         // Lx/xzs3;.x004:I          // Lx/xzs3;.x3u4:Ljava/lang/String;          // Lx/xzs3;.x1oh:I          // Lx/xzs3;.xv4z:I           // Lx/xzs3;.x652:I         // Lx/xzs3;.xz82:I        // Lx/xzs3;.x102:I         // Lx/xzs3;.x9oi:I         // Lx/xzs3;.xkmf:I         // Lx/xzs3;.x3u4:J           // Lx/xzs3;.xaqf:I

    // Boss Baby (Map 179 - Phòng thí nghiệm Myuu, 3 forms: 200M / 300M / 500M HP, +30% drops)   // Lx/xm4j;.xa7i:(Lx/xzs3;)V      // Lx/xm4j;.x004:(II)V   // Lx/x4jp;.x3u4:(IIII)I    // Lx/x4jp;.x3u4:(II[I[III)I        // Lx/xyhq;.x3u4:(Ljava/lang/String;)V
    private static long babyNextChatAt = 0L;
    private static final String[] BABY_CHAT_F1 = {
        "Hôm nay sẽ là ngày đáng nhớ đây!",
        "Ta sẽ kí sinh vào người Vegeta để đạt dạng hoàn hảo!",
        "Đến lúc ta hấp thu ngươi rồi!",
        "Ngươi không thể thắng nổi ta! Từ bỏ đi!!",
        "Hê hê hê, ngươi sẽ trở thành một phần của ta thôi!"
    };
    private static final String[] BABY_CHAT_F2 = {
        "Các ngươi nghĩ có thể chạy được sao!?",
        "Ta cũng ngạc nhiên với tốc độ của mình sau khi kí sinh Vegeta!",
        "Sức mạnh này đã tăng lên gấp bội!",
        "Đã đến lúc ta đạt đến trạng thái hoàn hảo!"
    };
    private static final String[] BABY_CHAT_F3 = {
        "Baby đã đạt đến dạng hoàn hảo rồi!",
        "Ngươi có thể giúp ta làm nóng cơ thể lên không!?",
        "Thì ta đã bảo đây chỉ là làm nóng cơ thể mà!!",
        "Giờ ngươi chỉ là rác rưởi mà thôi!"
    };
    private static final String[] CHILLED_CHAT = {
        "Trận địa pháo mini",
        "Trận địa pháo mini!",
        "Ta là Chilled, tổ tiên của dòng họ Fide!",
        "Các ngươi định cản đường ta sao?",
        "Làng Plant này sẽ thuộc về ta!",
        "Nhãi ranh, chuẩn bị đón nhận cơn thịnh nộ đi!",
        "Sức mạnh này chỉ mới là khởi đầu thôi!"
    };
    private static volatile boolean chilledAlive = true;
    private static int chilledForm = 1;
    private static int chilledSlot = -1;
    private static Object chilledXzs3 = null;
    private static boolean chilledSpawnedOnMap = false;
    private static long chilledRespawnAt = 0L;
    private static boolean chilledWasSeenAlive = false;
    private static int chilledTick = 0;
    private static long chilledNextChatAt = 0L;
    private static boolean chilledPendingTransformChat = false;
    private static long chilledCurrentHp = 0L;
    private static int chilledCurrentX = 804;

    // Silent PvP duel pending queue (3-7s random accept delay, no output/notification)
    private static int pendingDuelBotId = -1;
    private static int pendingDuelMapId = -1;
    private static long pendingDuelAcceptAt = 0L;

    // Black-flag bot up quai post-death delay queue (3-10s, 50% revive / 50% capsule)
    private static final int MAX_BF_QUEUE = 24;
    private static final int[] bfBotIds = new int[MAX_BF_QUEUE];
    private static final int[] bfMapIds = new int[MAX_BF_QUEUE];
    private static final long[] bfReadyAt = new long[MAX_BF_QUEUE];
    private static final boolean[] bfRevive = new boolean[MAX_BF_QUEUE];
    private static int bfLastMapId = -1;

    private static boolean bfLastReadyRevive = false;
    private static volatile boolean babyAlive = true;
    private static int babyForm = 1;
    private static int babySlot = -1;
    private static Object babyXzs3 = null;
    private static boolean babySpawnedOnMap = false;
    private static long babyRespawnAt = 0L;      // Lx/xzs3;.xe1a:Z    // Lx/xzs3;.x8mt:J
    private static boolean babyWasSeenAlive = false;
    private static int babyTick = 0;
    private static long babyCurrentHp = 0L;
    private static int babyCurrentX = 840;

    // Per-family boolean flags & HP fields on x.xzs3 (verified against xm4j.java:31441-31469) // Fide // Android // Black Goku (static xm4j.xjjj) // Xen // Cumber // Cooler / Frost

    // Live Char fields (x.xyhq)         // Lx/xyhq;.xyhq:J      // Lx/xyhq;.x004:J     // Lx/xyhq;.x1oh:I     // Lx/xyhq;.x4qd:Z          // Lx/xyhq;.xvkd:I          // Lx/xyhq;.xyhq:I         // Lx/xyhq;.x652:I       // Lx/xyhq;.x004:Ljava/lang/String;

    // Bot manager (x.xle6, x.x6we) & map chars (x.x1at)         // Lx/xle6;.x3u4:[Lx/x6we;       // Lx/xle6;.x3u4:I          // Lx/x6we;.x3u4:I        // Lx/x6we;.x3u4:Ljava/lang/String;       // Lx/x1at;.x004:Lx/xfi1;        // Lx/x1at;.x9xs:Lx/xfi1;    // Lx/x2qg;.xz82:I      // Lx/xkb0;.x3u4:Lx/x5p9;       // Lx/x5p9;.x3u4:I

    // Map name (x.xk3w) & Teleport (x.x6uu)       // Lx/xk3w;.x3u4:(I)[Ljava/lang/String;      // Lx/x6uu;.x3u4:(III)Z

    private static final class BossState {
        final int slot;
        final int mapId;
        final int x;
        final int y;
        final long hp;
        final long maxHp;
        final boolean alive;
        final boolean canSpawn;
        final boolean hasLiveChar;

        BossState(int slot, int mapId, int x, int y, long hp, long maxHp, boolean alive, boolean canSpawn, boolean hasLiveChar) {
            this.slot = slot;
            this.mapId = mapId;
            this.x = x;
            this.y = y;
            this.hp = hp;
            this.maxHp = maxHp;
            this.alive = alive;
            this.canSpawn = canSpawn;
            this.hasLiveChar = hasLiveChar;
        }
    }

    private static final class BossTarget {
        final Object bossObj;
        final String name;
        final String mapName;
        final int mapId;
        final int x;
        final int y;
        final long hp;
        final long maxHp;
        final boolean alive;

        BossTarget(Object bossObj, String name, String mapName, int mapId, int x, int y, long hp, long maxHp, boolean alive) {
            this.bossObj = bossObj;
            this.name = name;
            this.mapName = mapName;
            this.mapId = mapId;
            this.x = x;
            this.y = y;
            this.hp = hp;
            this.maxHp = maxHp;
            this.alive = alive;
        }
    }

    private static String lastBossTitle = BOSS_TITLE;
    private static int lastBossMiniIdx = -1;

    private static final x5j3 ADMIN_LISTENER = new x5j3() {
                public void x3u4(int id, Object p) {
            try {
                ModLog.log("AdminMenu click id=" + id);
                closeAdminPopup();
                if (id == 50) {
                    openAdminMenu();
                } else if (id == 1) {
                    giveDragonBalls();
                } else if (id == 2) {
                    openPetSelectMenu();
                } else if (id == 3) {
                    openBossListPanel(BOSS_TITLE, -1);
                } else if (id == 4) {
                    openBossListPanel(MINI_BOSS_TITLE_PREFIX, ALL_MINI_BOSS);
                } else if (id == 5) {
                    openBossListPanel(lastBossTitle, lastBossMiniIdx);
                } else if (id == 6) {
                    openGetItemForm();
                } else if (id == 7) {
                    openGroupedMenu("admin_tnsm", tnsmCmds, "Chưa có mục TNSM");
                } else if (id == 8) {
                    openGroupedMenu("admin_task", taskCmds, "Chưa có mục Nhiệm vụ");
                } else if (id == 9) {
                    openBossCheatMenu();
                } else if (id == 10) {
                    openMiscCheatMenu();
                } else if (id == 11) {
                    openGameSpeedForm();
                } else if (id == 99) {
                    clearPanelPopup();
                } else if (id >= 100 && id < 100 + MINI_BOSS_NAMES.length) {
                    int idx = id - 100;
                    openBossListPanel(MINI_BOSS_TITLE_PREFIX + ": " + MINI_BOSS_NAMES[idx], idx);
                } else if (id >= 200 && id < 200 + PET_TYPE_NAMES.length) {
                    givePetByType(id - 200);
                } else if (id == 300) {
                    openOsinNativeShop();
                } else if (id >= 301 && id < 301 + OSIN_ITEM_IDS.length) {
                    buyOsinItem(id - 301);
                } else if (id == 400) {
                    openLyTieuNuongMenu();
                } else if (id == 401) {
                    openLtnKbbBetMenu();
                } else if (id == 402) {
                    openLtnLuckyNumForm();
                } else if (id == 403) {
                    openLtnChonAiDayMenu();
                } else if (id >= 410 && id <= 412) {
                    long[] bets = {10000000L, 50000000L, 100000000L};
                    ltnBetGold = bets[id - 410];
                    openLtnKbbPlayMenu("Mức vàng cược: " + formatGold(ltnBetGold) + "\nHãy chọn Kéo, Búa hoặc Bao!");
                } else if (id >= 420 && id <= 422) {
                    playLtnKbb(id - 420);
                } else if (id == 430) {
                    xab6.x3u4("Chọn ai đây: chọn 1 lượt Vàng (10Tr) hoặc Ngọc (10) để quay thưởng ngẫu nhiên 50/50!");
                } else if (id == 431) {
                    playLtnChonAiDay(false);
                } else if (id == 432) {
                    playLtnChonAiDay(true);
                } else if (id == 450) {
                    closeDialogSafe();
                    setCheatUnlocked(false);
                    xab6.x3u4("Đã tắt menu cheat đầy đủ");
                } else if (id == 451) {
                    closeDialogSafe();
                }
            } catch (Throwable t) {
                ModLog.logError("AdminMenu.action(" + id + ")", t);
                xab6.x3u4("Lỗi Admin Menu: " + t.getMessage());
            }
        }
    };

    private static final x5j3 BOSS_TP_LISTENER = new x5j3() {
                public void x3u4(int id, Object p) {
            clearPanelPopup();
            teleportToBoss(id);
        }
    };

    private static final x5j3 OSIN_BUY_LISTENER = new x5j3() {
                public void x3u4(int id, Object p) {
            try {
                buyOsinItem(id - 1);
            } catch (Throwable t) {
                ModLog.logError("AdminMenu.osinBuy(" + id + ")", t);
                xab6.x3u4("Lỗi mua hàng: " + t.getMessage());
            }
        }
    };

    private static int cakeItemIndex(int itemId) {
        for (int i = 0; i < CAKE_ITEM_IDS.length; i++) {
            if (CAKE_ITEM_IDS[i] == itemId) return i;
        }
        return -1;
    }

    private static final x5j3 OSIN_USE_LISTENER = new x5j3() {
                public void x3u4(int id, Object p) {
            try {
                if (id >= 101) {
                    useCakeItem(id - 101);
                } else {
                    useOsinMealItem(id - 1);
                }
            } catch (Throwable t) {
                ModLog.logError("AdminMenu.osinUse(" + id + ")", t);
                xab6.x3u4("Lỗi dùng vật phẩm: " + t.getMessage());
            }
        }
    };

    private static final x5j3 LTN_NUM_LISTENER = new x5j3() {
                public void x3u4(int id, Object p) {
            try {
                if (id == 1) {
                    returnToGameScr();
                } else if (id == 2) {
                    handleLtnLuckyNumSubmit();
                }
            } catch (Throwable t) {
                ModLog.logError("AdminMenu.ltnNum(" + id + ")", t);
                xab6.x3u4("Lỗi Con số may mắn: " + t.getMessage());
                returnToGameScr();
            }
        }
    };

    private static final x5j3 GET_ITEM_LISTENER = new x5j3() {
                public void x3u4(int id, Object p) {
            try {
                if (id == 1) {
                    returnToGameScr();
                } else if (id == 2) {
                    handleGetItemSubmit();
                }
            } catch (Throwable t) {
                ModLog.logError("AdminMenu.getItem(" + id + ")", t);
                xab6.x3u4("Lỗi Lấy item: " + t.getMessage());
                returnToGameScr();
            }
        }
    };

    private static final x5j3 GAME_SPEED_LISTENER = new x5j3() {
                public void x3u4(int id, Object p) {
            try {
                if (id == 1) {
                    returnToGameScr();
                } else if (id == 2) {
                    handleGameSpeedSubmit();
                }
            } catch (Throwable t) {
                ModLog.logError("AdminMenu.gameSpeed(" + id + ")", t);
                xab6.x3u4("Lỗi Tốc độ game: " + t.getMessage());
                returnToGameScr();
            }
        }
    };

    private static void closeAdminPopup() {
        try {
            Object pop = activeAdminPopup;
            if (pop == null) return;
            activeAdminPopup = null;
            if (true) {
                Vector v = (Vector) XAccess.getEff2V();
                if (v != null) v.removeElement(pop);
            }
            if (true) {
                Vector v = (Vector) XAccess.getEff2A();
                if (v != null) v.removeElement(pop);
            }
            if (XAccess.getCurrPopup() == pop) XAccess.setCurrPopup(null);
            if (XAccess.getServerPopup() == pop) XAccess.setServerPopup(null);
            if (XAccess.getCharPopup() == pop) XAccess.setCharPopup(null);
        } catch (Throwable ignored) {}
    }

    private static void clearPanelPopup() {
        try {
            if (true) {
                Object panel = XAccess.getPanel();
                if (panel != null) XAccess.setPanelPopup(panel, null);
            }
        } catch (Throwable ignored) {}
    }

    private static void showAdminStatsPopup() {
        try {
            closeAdminPopup();
            if (false) return;
            if (dummyNpc == null) {
                dummyNpc = XAccess.newNpc(
                        -1, 0, 0,
                        0, 0, 0);
            }
            Runtime rt = Runtime.getRuntime();
            long usedMb = (rt.totalMemory() - rt.freeMemory()) / (1024L * 1024L);
            long maxMb = rt.totalMemory() / (1024L * 1024L);
            long ramPct = maxMb > 0 ? (usedMb * 100L) / maxMb : 0L;

            int botAlive = 0;
            int botMax = 0;
            try {
                if (true) {
                    Object[] barr = (Object[]) XAccess.getBotArr();
                    if (barr != null) {
                        botMax = barr.length;
                        int lim = true ? Math.min(XAccess.getBotCount(), barr.length) : barr.length;
                        for (int i = 0; i < lim; i++) {
                            if (barr[i] != null) botAlive++;
                        }
                    }
                }
            } catch (Throwable ignored) {}

            String info = "|0|Time start: " + TIME_START
                    + "\nClients: 1"
                    + "\nSessions: 1"
                    + "\nThreads: " + Thread.activeCount() + " luồng"
                    + "\nRAM: " + usedMb + "/" + maxMb + " MB (" + ramPct + "%)"
                    + "\nBot player: " + botAlive + "/" + botMax;

            activeAdminPopup = XAccess.callAddPopup(info, 100000, dummyNpc);
        } catch (Throwable t) {
            ModLog.logError("AdminMenu.showStats", t);
        }
    }

    public static void onTick() {
        try {
            
            if (false || false || false) return;
            if (true) {
                Object cur = XAccess.getCurrScr();
                if (cur == null || !"x.x1at".equals(cur.getClass().getName())) return;
            }
            syncBotNames();
            syncBossRespawnTimers();
            syncKyGuiBuffItems();
            syncOsinMealBuff();
            syncLyTieuNuongNpc();
            syncThienSuUnlock();
            syncBabyBoss();
            syncChilledBoss();
            processPendingMapTeleport();
            xvdb menu = XAccess.getMenu();
            if (menu == null) return;

            boolean isMenuOpen = XAccess.getMenuShow(menu);
            if (!isMenuOpen) {
                if (activeAdminPopup != null) {
                    closeAdminPopup();
                }
                return;
            }

            xfi1 items = (xfi1) XAccess.getMenuItems(menu);
            if (items == null || items.isEmpty()) return;

            // 1. Inject "Admin", "Menu TNSM", and "Nhiệm vụ" inside "offline cheat" menu
            String vecTag = true ? (String) XAccess.getVecName(items) : null;
            if (CHEAT_MENU_TAG.equals(vecTag)) {
                Object first = items.elementAt(0);
                if (first instanceof xav5) {
                    String cap = (String) XAccess.getCmdCaption(first);
                    if (ADMIN_LABEL.equals(cap) || "Tốc độ game".equals(cap)) return;
                }
                if (!isCheatUnlocked()) {
                    xfi1 restricted = new xfi1(CHEAT_MENU_TAG);
                    restricted.addElement(new xav5("Tốc độ game", ADMIN_LISTENER, 11, null));
                    restricted.addElement(new xav5("Boss", ADMIN_LISTENER, 3, null));
                    restricted.addElement(new xav5("Mini Boss", ADMIN_LISTENER, 4, null));
                    XAccess.setMenuShow(menu, false);
                    menu.x3u4(restricted);
                    return;
                }
                tnsmCmds.removeAllElements();
                taskCmds.removeAllElements();
                bossCheatCmds.removeAllElements();
                miscCmds.removeAllElements();
                xfi1 rebuilt = new xfi1(CHEAT_MENU_TAG);
                rebuilt.addElement(new xav5(ADMIN_LABEL, ADMIN_LISTENER, 50, null));
                boolean addedTnsm = false;
                boolean addedTask = false;
                boolean addedBoss = false;
                boolean addedMisc = false;
                boolean addedSpeed = false;
                for (int i = 0; i < items.size(); i++) {
                    Object el = items.elementAt(i);
                    if (el instanceof xav5) {
                        xav5 cmd = (xav5) el;
                        String cap = (String) XAccess.getCmdCaption(cmd);
                        if (isTnsmCommand(cap)) {
                            tnsmCmds.addElement(cmd);
                            if (!addedTnsm) {
                                rebuilt.addElement(new xav5("Menu TNSM", ADMIN_LISTENER, 7, null));
                                addedTnsm = true;
                            }
                            continue;
                        }
                        if (isTaskCommand(cap)) {
                            taskCmds.addElement(cmd);
                            if (!addedTask) {
                                rebuilt.addElement(new xav5("Nhiệm vụ", ADMIN_LISTENER, 8, null));
                                addedTask = true;
                            }
                            continue;
                        }
                        if (isBossCheatCommand(cap)) {
                            // Replace "Xem lịch world boss" with Admin's Boss list panel inside grouped Boss menu
                            if (!isWorldBossScheduleCommand(cap)) {
                                bossCheatCmds.addElement(cmd);
                            }
                            if (!addedBoss) {
                                rebuilt.addElement(new xav5("Boss", ADMIN_LISTENER, 9, null));
                                addedBoss = true;
                            }
                            continue;
                        }
                        if (isMiscCheatCommand(cap)) {
                            // Replace "Nhận đệ tử" with Admin's 5-pet selector + warning popup
                            if (isReceivePetCommand(cap)) {
                                miscCmds.addElement(new xav5("Nhận đệ tử", ADMIN_LISTENER, 2, null));
                            } else {
                                miscCmds.addElement(cmd);
                            }
                            if (!addedMisc) {
                                rebuilt.addElement(new xav5("Linh tinh", ADMIN_LISTENER, 10, null));
                                addedMisc = true;
                                if (!addedSpeed) {
                                    rebuilt.addElement(new xav5("Tốc độ game", ADMIN_LISTENER, 11, null));
                                    addedSpeed = true;
                                }
                            }
                            continue;
                        }
                        if (isFreeShopCommand(cap) && !addedSpeed) {
                            rebuilt.addElement(new xav5("Tốc độ game", ADMIN_LISTENER, 11, null));
                            addedSpeed = true;
                        }
                    }
                    rebuilt.addElement(el);
                }
                if (!addedSpeed) {
                    rebuilt.addElement(new xav5("Tốc độ game", ADMIN_LISTENER, 11, null));
                }
                XAccess.setMenuShow(menu, false);
                menu.x3u4(rebuilt);
                return;
            }

            // 1.5 Replace "Về thánh địa" with "Cửa hàng" IN PLACE inside NPC Ôsin menu at map 154 (Hành tinh Bill)
            //     Mutating xav5 in place preserves the NPC's ChatPopup speech bubble without flashing/closing it!
            if (items.size() == 3 && !CHEAT_MENU_TAG.equals(vecTag)) {
                Object e0 = items.elementAt(0);
                Object e1 = items.elementAt(1);
                if (e0 instanceof xav5 && e1 instanceof xav5) {
                    String c0 = (String) XAccess.getCmdCaption(e0);
                    String c1 = (String) XAccess.getCmdCaption(e1);
                    if (c0 != null && c1 != null) {
                        String l0 = c0.toLowerCase();
                        String l1 = c1.toLowerCase();
                        if (l0.indexOf("thánh địa") >= 0 && l1.indexOf("ngục tù") >= 0) {
                            XAccess.setCmdCaption(e0, "Cửa hàng");
                            if (true) {
                                XAccess.setCmdSubCaption(e0, new String[]{"Cửa", "hàng"});
                            }
                            XAccess.setCmdListener(e0, ADMIN_LISTENER);
                            XAccess.setCmdId(e0, 300);
                            return;
                        }
                    }
                }
            }

            // 1.6 Intercept native shop "Mua" button for OSIN shop items (880, 881, 882)
            //     and native bag "Sử dụng" button for OSIN meal buffs (880, 881, 882)
            if (true) {
                int shopId = -1;
                try {
                    if (true) shopId = XAccess.getShopId();
                } catch (Throwable ignored) {}
                for (int i = 0; i < items.size(); i++) {
                    Object el = items.elementAt(i);
                    if (!(el instanceof xav5)) continue;
                    Object obj = XAccess.getCmdObj(el);
                    if (obj == null || !(obj instanceof x.xo5j)) continue;
                    Object tpl = XAccess.getXo5jTpl(obj);
                    if (tpl == null) continue;
                    int tid = XAccess.getItemTplId(tpl);
                    int osinIdx = osinItemIndex(tid);
                    int cakeIdx = cakeItemIndex(tid);
                    if (osinIdx < 0 && cakeIdx < 0) continue;
                    String cap = (String) XAccess.getCmdCaption(el);
                    if (cap == null) continue;
                    String low = cap.toLowerCase();
                    if (osinIdx >= 0 && shopId == 14 && (low.indexOf("mua") >= 0 || low.indexOf("ngọc") >= 0 || low.indexOf("vàng") >= 0)) {
                        Object curLis = XAccess.getCmdListener(el);
                        if (curLis != OSIN_BUY_LISTENER) {
                            XAccess.setCmdListener(el, OSIN_BUY_LISTENER);
                            XAccess.setCmdId(el, osinIdx + 1);
                        }
                    } else if (low.indexOf("sử dụng") >= 0 || low.indexOf("dùng") >= 0 || low.indexOf("use") >= 0) {
                        Object curLis = XAccess.getCmdListener(el);
                        if (curLis != OSIN_USE_LISTENER) {
                            XAccess.setCmdListener(el, OSIN_USE_LISTENER);
                            XAccess.setCmdId(el, osinIdx >= 0 ? (osinIdx + 1) : (101 + cakeIdx));
                        }
                    }
                }
            }

            // 2. Intercept click on a Boss row in Panel (x9jw):
            //    Keep the 100% NATIVE Panel, white popup (head/body/leg), and native "Thách đấu" button!
            //    Only swap the listener/id (exact parity with src-25-06 Controller case 3).
            if (items.size() == 1) {
                Object panel = XAccess.getPanel();
                if (panel == null) return;
                String title = (String) XAccess.getPanelTitle(panel);
                if (title == null || !(title.equals(BOSS_TITLE) || title.startsWith(MINI_BOSS_TITLE_PREFIX))) {
                    return;
                }
                Object btn = items.elementAt(0);
                if (!(btn instanceof xav5)) return;
                int btnId = XAccess.getCmdId(btn);
                if (btnId != 9999) return;
                Object pObj = XAccess.getCmdObj(btn);
                if (pObj == null || !(pObj instanceof x.xorn)) return;
                int topId = XAccess.getTopId(pObj);
                BossTarget bt = (BossTarget) bossTargets.get(new Integer(topId));
                if (bt == null) return;

                XAccess.setCmdListener(btn, BOSS_TP_LISTENER);
                XAccess.setCmdId(btn, topId);
                ModLog.log("Hooked native Thách đấu btn: " + bt.name + " map=" + bt.mapId + " topId=" + topId);
            }
        } catch (Throwable t) {
            ModLog.logError("AdminMenu.onTick", t);
        }
    }

    private static void syncBotNames() {
        botNameTick++;
        if (botNameTick % 10 != 0) return;
        if (false || false || false || false
                || false || false || false) {
            return;
        }
        try {
            Object[] bots = (Object[]) XAccess.getBotArr();
            int count = XAccess.getBotCount();
            if (bots != null && count > 0) {
                int lim = Math.min(count, bots.length);
                for (int i = 0; i < lim; i++) {
                    Object b = bots[i];
                    if (b == null) continue;
                    int id = XAccess.getBotId(b);
                    String cur = (String) XAccess.getBotName(b);
                    Integer key = new Integer(id);
                    String target = (String) botNameMap.get(key);
                    if (target == null) {
                        if (botNameMap.size() >= 512) {
                            botNameMap.clear();
                        }
                        target = BotNameGen.pickName(id, cur);
                        if (target != null) {
                            botNameMap.put(key, target);
                        }
                    }
                    if (target != null && !target.equals(cur)) {
                        XAccess.setBotName(b, target);
                        if (botNameLogged < 15) {
                            botNameLogged++;
                            ModLog.log("BotName: " + cur + " -> " + target + " (id=" + id + ")");
                        }
                    }
                }
            }
            if (!botNameMap.isEmpty()) {
                xfi1 chars = XAccess.getMapChars();
                if (chars != null) {
                    int n = chars.size();
                    for (int i = 0; i < n; i++) {
                        Object c = chars.elementAt(i);
                        if (c == null) continue;
                        int cid = XAccess.getCharId(c);
                        String target = (String) botNameMap.get(new Integer(cid));
                        if (target == null) continue;
                        String curName = (String) XAccess.getCharName(c);
                        if (!target.equals(curName)) {
                            XAccess.setCharName(c, target);
                        }
                    }
                }
            }
        } catch (Throwable ignored) {}
    }

    private static boolean isTnsmCommand(String cap) {
        if (cap == null) return false;
        String lower = cap.toLowerCase();
        return lower.indexOf("tnsm") >= 0
                || lower.indexOf("sức mạnh") >= 0
                || lower.indexOf("mở 1 bậc") >= 0;
    }

    private static boolean isTaskCommand(String cap) {
        if (cap == null) return false;
        String lower = cap.toLowerCase();
        return lower.indexOf("chọn nhiệm vụ") >= 0
                || lower.indexOf("skip bước") >= 0
                || lower.indexOf("tìm boss") >= 0;
    }

    private static boolean isWorldBossScheduleCommand(String cap) {
        if (cap == null) return false;
        String lower = cap.toLowerCase();
        return lower.indexOf("xem lịch") >= 0 && lower.indexOf("world boss") >= 0;
    }

    private static boolean isBossCheatCommand(String cap) {
        if (cap == null) return false;
        String lower = cap.toLowerCase();
        return isWorldBossScheduleCommand(cap)
                || (lower.indexOf("spawn") >= 0 && lower.indexOf("boss") >= 0)
                || lower.indexOf("one hit") >= 0;
    }

    private static void openBossCheatMenu() throws Exception {
        xvdb menu = XAccess.getMenu();
        if (menu == null) return;
        xfi1 items = new xfi1("admin_boss_group");
        items.addElement(new xav5("Danh sách Boss", ADMIN_LISTENER, 3, null));
        for (int i = 0; i < bossCheatCmds.size(); i++) {
            items.addElement(bossCheatCmds.elementAt(i));
        }
        items.addElement(new xav5("Đóng", ADMIN_LISTENER, 99, null));
        XAccess.setMenuShow(menu, false);
        menu.x3u4(items);
    }

    private static boolean isReceivePetCommand(String cap) {
        if (cap == null) return false;
        return cap.toLowerCase().indexOf("nhận đệ tử") >= 0;
    }

    private static boolean isFreeShopCommand(String cap) {
        if (cap == null) return false;
        return cap.toLowerCase().indexOf("cửa hàng") >= 0;
    }

    private static boolean isMiscCheatCommand(String cap) {
        if (cap == null) return false;
        if (isFreeShopCommand(cap)) return false;
        String lower = cap.toLowerCase();
        return lower.indexOf("dungeon key") >= 0
                || lower.indexOf("rồng thần") >= 0
                || lower.indexOf("bất tử") >= 0
                || lower.indexOf("thêm vàng") >= 0
                || lower.indexOf("thêm ngọc") >= 0
                || lower.indexOf("nhận đệ tử") >= 0
                || lower.indexOf("đầy bình") >= 0
                || lower.indexOf("học tuyệt kỹ") >= 0
                || lower.indexOf("thêm bot") >= 0
                || lower.indexOf("hồi hp") >= 0;
    }

    private static int osinItemIndex(int itemId) {
        for (int i = 0; i < OSIN_ITEM_IDS.length; i++) {
            if (OSIN_ITEM_IDS[i] == itemId) return i;
        }
        return -1;
    }

    private static void openOsinNativeShop() throws Exception {
        if (false || false || false || false
                || false || false || false
                || false || false) {
            xab6.x3u4("Không mở được cửa hàng Ôsin gốc");
            return;
        }
        Object myChar = XAccess.callGetMyChar();
        Object panel = XAccess.getPanel();
        if (myChar == null || panel == null) return;

        // Build exact native xo5j[1][3] shop array (mirrors xzri.java:2116-2225)
        Object shopArr = XAccess.newXo5jGrid(1, OSIN_ITEM_IDS.length);
        Object emptyOpts = XAccess.newX5x9Array(0);
        for (int i = 0; i < OSIN_ITEM_IDS.length; i++) {
            Object tpl = XAccess.callItemTemplate((short) OSIN_ITEM_IDS[i]);
            if (tpl == null) continue;
            Object shopItem = XAccess.newXo5j();
            XAccess.setXo5jTpl(shopItem, tpl);
            if (OSIN_IS_GEM[i]) {
                XAccess.setXo5jGold(shopItem, 0);
                XAccess.setXo5jGem(shopItem, (int) OSIN_COSTS[i]);
            } else {
                XAccess.setXo5jGold(shopItem, (int) OSIN_COSTS[i]);
                XAccess.setXo5jGem(shopItem, 0);
            }
            XAccess.setXo5jOpts(shopItem, emptyOpts);
            XAccess.setXo5jGrid(shopArr, 0, i, shopItem);
        }

        XAccess.setMyCharShop(myChar, shopArr);
        if (true) XAccess.setShopId(14);
        String[][] tabs = new String[][]{new String[]{"Cửa", "hàng"}};
        XAccess.setPanelTabNames(panel, tabs);
        if (true) {
            try { XAccess.callOpenShopBg(0); } catch (Throwable ignored) {}
        }
        String[][][] allTabs = XAccess.getPanelAllTabs(panel);
        if (allTabs != null && allTabs.length > 1) {
            allTabs[1] = tabs;
        }
        XAccess.callPanelSetType(panel, 0);
        XAccess.callPanelShow(panel);
        ModLog.log("Opened native OSIN shop panel (shop_id=14, 3 items)");
    }

    private static long getGameNow() {
        try {
            if (true) {
                return XAccess.callGameClock();
            }
        } catch (Throwable ignored) {}
        return System.currentTimeMillis();
    }

    private static void syncKyGuiBuffItems() {
        kyGuiSyncTick++;
        if (kyGuiSyncTick % 45 != 0) return;
        if (false || false || false
                || false || false) {
            return;
        }
        try {
            Object[] cur = (Object[]) XAccess.getKyGuiListings();
            if (cur == null) return;
            int maxId = -1;
            boolean[] present = new boolean[KYGUI_BUFF_V2_IDS.length];
            for (int i = 0; i < cur.length; i++) {
                Object l = cur[i];
                if (l == null) continue;
                int lid = XAccess.getXns7Id(l);
                if (lid > maxId) maxId = lid;
                Object it = XAccess.getXns7Item(l);
                if (it == null) continue;
                int tid = XAccess.getItemId(it);
                for (int k = 0; k < KYGUI_BUFF_V2_IDS.length; k++) {
                    if (tid == KYGUI_BUFF_V2_IDS[k]) present[k] = true;
                }
            }
            int missing = 0;
            for (int k = 0; k < present.length; k++) {
                if (!present[k]) missing++;
            }
            if (missing == 0) return;
            Object[] next = XAccess.newXns7Array(cur.length + missing);
            System.arraycopy(cur, 0, next, 0, cur.length);
            int pos = cur.length;
            int nextId = Math.max(maxId + 1, cur.length);
            for (int k = 0; k < KYGUI_BUFF_V2_IDS.length; k++) {
                if (present[k]) continue;
                int itemId = KYGUI_BUFF_V2_IDS[k];
                long price = XAccess.callKyGuiBuffPrice(itemId);
                if (price <= 0L) {
                    price = (itemId == 753) ? 2000000L : 1000000L;
                }
                int qty = (itemId == 752 || itemId == 753) ? 20 : 50;
                Object listing = XAccess.callMakeKyGuiBuff(nextId++, itemId, qty, price);
                if (listing != null) {
                    next[pos++] = listing;
                }
            }
            if (pos < next.length) {
                Object[] trimmed = XAccess.newXns7Array(pos);
                System.arraycopy(next, 0, trimmed, 0, pos);
                next = trimmed;
            }
            XAccess.setKyGuiListings(next);
            ModLog.log("Added " + missing + " level-2 buff items (1150-1153) to NPC Ky Gui");
        } catch (Throwable ignored) {}
    }

    private static void syncBossRespawnTimers() {
        bossRespawnTick++;
        if (bossRespawnTick % 30 != 0) return;
        if (false || false || false) return;
        try {
            if (true) XAccess.callBossEnsureInit();
            Object[] groups = (Object[]) XAccess.getBossGroups();
            if (groups == null || groups.length == 0) return;
            long now = getGameNow();
            if (wasGroupActive == null || wasGroupActive.length != groups.length) {
                wasGroupActive = new boolean[groups.length];
                groupSpawnAt = new long[groups.length];
                for (int i = 0; i < groups.length; i++) {
                    Object g = groups[i];
                    if (g == null) continue;
                    boolean active = XAccess.getGroupActive(g);
                    wasGroupActive[i] = active;
                    if (!active) {
                        // Initial wave: schedule all world boss groups randomly within 1-5 minutes
                        groupSpawnAt[i] = now + 60000L + BOSS_RESPAWN_RNG.nextInt(240001);
                    }
                }
                return;
            }
            Object save = true ? XAccess.callGetSave() : null;
            Object player = (save != null) ? XAccess.getSavePlayer(save) : null;
            for (int i = 0; i < groups.length; i++) {
                Object g = groups[i];
                if (g == null) continue;
                boolean active = XAccess.getGroupActive(g);
                if (!active && wasGroupActive[i]) {
                    // Boss group just died -> respawn in fixed 10 minutes & clear daily kill bit
                    groupSpawnAt[i] = now + 600000L;
                    if (player != null) {
                        int mask = XAccess.getPlayerDailyBoss(player);
                        XAccess.setPlayerDailyBoss(player, mask & ~(1 << i));
                    }
                }
                if (!active && groupSpawnAt[i] > 0L && now >= groupSpawnAt[i]) {
                    boolean spawned = XAccess.callSpawnBossGroup(g);
                    if (spawned) {
                        XAccess.setGroupActive(g, true);
                        if (true) XAccess.setGroupIsTest(g, false);
                        if (true) XAccess.setGroupDespawnTs(g, 0L);
                        groupSpawnAt[i] = 0L;
                        active = true;
                        int gid = true ? XAccess.getGroupId(g) : i;
                        ModLog.log("Auto-spawned world boss group id=" + gid);
                    } else {
                        // Retry in 15s if map was busy
                        groupSpawnAt[i] = now + 15000L;
                    }
                }
                wasGroupActive[i] = active;
            }
        } catch (Throwable t) {
            ModLog.logError("AdminMenu.syncBossRespawn", t);
        }
    }

    private static void syncOsinMealBuff() {
        osinBuffTick++;
        if (osinBuffTick % 10 != 0) return;
        syncOsinMealBuffNow();
    }

    private static void syncOsinMealBuffNow() {
        if (false || false || false
                || false || false || false) {
            return;
        }
        try {
            Object save = true ? XAccess.callGetSave() : null;
            Object player = (save != null) ? XAccess.getSavePlayer(save) : null;
            if (player == null) return;
            Vector vTime = (Vector) XAccess.getMyCharItemTime();
            if (vTime == null) return;

            int[] ids = (int[]) XAccess.getBuffIds(player);
            long[] starts = (long[]) XAccess.getBuffStarts(player);
            int[] durs = (int[]) XAccess.getBuffDurs(player);
            if (ids == null || starts == null || durs == null) return;

            long now = getGameNow();
            int activeMealId = -1;
            for (int m = 0; m < OSIN_ITEM_IDS.length; m++) {
                int itemId = OSIN_ITEM_IDS[m];
                short iconId = (short) OSIN_ICON_IDS[m];
                int remSec = 0;
                for (int i = 0; i < ids.length; i++) {
                    if (ids[i] == itemId) {
                        long left = (starts[i] + (long) durs[i]) - now;
                        if (left > 0L) {
                            remSec = (int) ((left + 999L) / 1000L);
                        } else {
                            ids[i] = -1;
                            starts[i] = 0L;
                            durs[i] = 0;
                        }
                        break;
                    }
                }
                if (remSec > 0 && activeMealId < 0) {
                    activeMealId = itemId;
                }
                Object existingIcon = XAccess.callFindItemTime(iconId);
                if (remSec <= 0) {
                    if (existingIcon != null) {
                        vTime.removeElement(existingIcon);
                    }
                } else if (existingIcon == null) {
                    Object newIcon = XAccess.newItemTime(iconId, remSec);
                    vTime.addElement(newIcon);
                }
            }

            // Apply / refresh / clear real +5% stats on player + myChar
            if (activeMealId != osinAppliedMealId) {
                if (osinAppliedMealId > 0) {
                    // Previous meal expired or switched -> recalc clean base stats first
                    if (true) XAccess.callSyncBag(player, false);
                    osinAppliedMealId = -1;
                    osinExpectedHp = -1;
                    osinExpectedDmg = -1;
                    osinExpectedCrit = -1;
                }
                if (activeMealId > 0) {
                    applyOsinMealBonus(player, activeMealId);
                }
            } else if (activeMealId > 0) {
                // Re-apply if game's x6gh.x3u4 recalculated stats back to base
                boolean needsReapply = false;
                if (activeMealId == 880 && osinExpectedDmg > 0) {
                    int cur = XAccess.getPlayerDmg(player);
                    if (cur != osinExpectedDmg) needsReapply = true;
                } else if (activeMealId == 881 && osinExpectedCrit > 0) {
                    int cur = XAccess.getPlayerCrit(player);
                    if (cur != osinExpectedCrit) needsReapply = true;
                } else if (activeMealId == 882 && osinExpectedHp > 0) {
                    int cur = XAccess.getPlayerMaxHp(player);
                    if (cur != osinExpectedHp) needsReapply = true;
                }
                if (needsReapply) {
                    applyOsinMealBonus(player, activeMealId);
                }
            }
            // Sync Bánh tét (752: +20%) & Bánh chưng (753: +30%) icons & stats (45 min)
            int activeCakeIdx = -1;
            for (int c = 0; c < CAKE_ITEM_IDS.length; c++) {
                int itemId = CAKE_ITEM_IDS[c];
                short iconId = (short) CAKE_ICON_IDS[c];
                int remSec = 0;
                for (int i = 0; i < ids.length; i++) {
                    if (ids[i] == itemId) {
                        long left = (starts[i] + (long) durs[i]) - now;
                        if (left > 0L) {
                            remSec = (int) ((left + 999L) / 1000L);
                        } else {
                            ids[i] = -1;
                            starts[i] = 0L;
                            durs[i] = 0;
                        }
                        break;
                    }
                }
                if (remSec > 0 && activeCakeIdx < 0) activeCakeIdx = c;
                Object existingIcon = XAccess.callFindItemTime(iconId);
                if (remSec <= 0) {
                    if (existingIcon != null) vTime.removeElement(existingIcon);
                } else if (existingIcon == null) {
                    vTime.addElement(XAccess.newItemTime(iconId, remSec));
                }
            }
            int activeCakeId = activeCakeIdx >= 0 ? CAKE_ITEM_IDS[activeCakeIdx] : -1;
            if (activeCakeId != cakeAppliedId) {
                if (cakeAppliedId > 0) {
                    if (true) XAccess.callSyncBag(player, false);
                    cakeAppliedId = -1;
                    cakeExpectedHp = -1;
                    cakeExpectedKi = -1;
                    cakeExpectedDmg = -1;
                    if (activeMealId > 0) applyOsinMealBonus(player, activeMealId);
                }
                if (activeCakeIdx >= 0) {
                    applyCakeBonus(player, activeCakeIdx);
                }
            } else if (activeCakeIdx >= 0) {
                boolean needsCakeReapply = false;
                if (cakeExpectedHp > 0 && XAccess.getPlayerMaxHp(player) != cakeExpectedHp) needsCakeReapply = true;
                if (cakeExpectedKi > 0 && XAccess.getPlayerMaxKi(player) != cakeExpectedKi) needsCakeReapply = true;
                if (cakeExpectedDmg > 0 && XAccess.getPlayerDmg(player) != cakeExpectedDmg) needsCakeReapply = true;
                if (needsCakeReapply) {
                    applyCakeBonus(player, activeCakeIdx);
                }
            }
        } catch (Throwable ignored) {}
    }

    private static void applyCakeBonus(Object player, int cakeIdx) {
        try {
            int pct = CAKE_BONUS_PCT[cakeIdx];
            cakeAppliedId = CAKE_ITEM_IDS[cakeIdx];
            if (true) {
                int base = XAccess.getPlayerMaxHp(player);
                int boosted = base + Math.max(1, (int) (((long) base * (long) pct) / 100L));
                cakeExpectedHp = boosted;
                XAccess.setPlayerMaxHp(player, boosted);
            }
            if (true) {
                int base = XAccess.getPlayerMaxKi(player);
                int boosted = base + Math.max(1, (int) (((long) base * (long) pct) / 100L));
                cakeExpectedKi = boosted;
                XAccess.setPlayerMaxKi(player, boosted);
            }
            if (true) {
                int base = XAccess.getPlayerDmg(player);
                int boosted = base + Math.max(1, (int) (((long) base * (long) pct) / 100L));
                cakeExpectedDmg = boosted;
                XAccess.setPlayerDmg(player, boosted);
            }
            if (true) {
                XAccess.callSyncMyCharStats();
            }
        } catch (Throwable ignored) {}
    }

    private static void useCakeItem(int idx) throws Exception {
        if (idx < 0 || idx >= CAKE_ITEM_IDS.length) return;
        Object save = true ? XAccess.callGetSave() : null;
        Object player = (save != null) ? XAccess.getSavePlayer(save) : null;
        if (player == null) return;
        if (true) {
            int[] ids = (int[]) XAccess.getBuffIds(player);
            long[] starts = (long[]) XAccess.getBuffStarts(player);
            int[] durs = (int[]) XAccess.getBuffDurs(player);
            long now = getGameNow();
            if (ids != null && starts != null && durs != null) {
                for (int i = 0; i < ids.length; i++) {
                    if (cakeItemIndex(ids[i]) >= 0) {
                        long left = (starts[i] + (long) durs[i]) - now;
                        if (left > 0L) {
                            xab6.x3u4("Chỉ được dùng 1 bánh cùng lúc");
                            return;
                        }
                    }
                }
            }
        }
        Object[] bag = true ? (Object[]) XAccess.getPlayerBag(player) : null;
        if (bag == null) return;
        int itemId = CAKE_ITEM_IDS[idx];
        int foundSlot = -1;
        for (int i = 0; i < bag.length; i++) {
            Object it = bag[i];
            if (it == null) continue;
            if (XAccess.getItemId(it) == itemId) {
                boolean empty = XAccess.callItemIsNull(it);
                if (!empty) {
                    foundSlot = i;
                    break;
                }
            }
        }
        if (foundSlot < 0) return;
        Object bagItem = bag[foundSlot];
        if (true) {
            int q = XAccess.getItemQty(bagItem) - 1;
            if (q <= 0) {
                XAccess.setItemQty(bagItem, 0);
                XAccess.setItemId(bagItem, -1);
            } else {
                XAccess.setItemQty(bagItem, q);
            }
        }
        if (true) {
            XAccess.callSetBuffTimer(player, itemId, CAKE_DURATION_MS);
        }
        if (true) XAccess.callSyncBag(player, true);
        if (true) XAccess.callSaveNow(save);
        syncOsinMealBuffNow();
        ModLog.log("Used Cake id=" + itemId + " (+" + CAKE_BONUS_PCT[idx] + "% stats, 45m)");
    }

    private static void applyOsinMealBonus(Object player, int mealId) {
        try {
            osinAppliedMealId = mealId;
            if (mealId == 880) {
                int base = XAccess.getPlayerDmg(player);
                int boosted = base + Math.max(1, (int) (((long) base * 5L) / 100L));
                osinLastBaseDmg = base;
                osinExpectedDmg = boosted;
                XAccess.setPlayerDmg(player, boosted);
            } else if (mealId == 881) {
                int base = XAccess.getPlayerCrit(player);
                int boosted = base + 5;
                osinLastBaseCrit = base;
                osinExpectedCrit = boosted;
                XAccess.setPlayerCrit(player, boosted);
            } else if (mealId == 882) {
                int base = XAccess.getPlayerMaxHp(player);
                int boosted = base + Math.max(1, (int) (((long) base * 5L) / 100L));
                osinLastBaseHp = base;
                osinExpectedHp = boosted;
                XAccess.setPlayerMaxHp(player, boosted);
            }
            if (true) {
                XAccess.callSyncMyCharStats();
            }
        } catch (Throwable ignored) {}
    }

    private static void useOsinMealItem(int idx) throws Exception {
        if (idx < 0 || idx >= OSIN_ITEM_IDS.length) return;
        Object save = true ? XAccess.callGetSave() : null;
        Object player = (save != null) ? XAccess.getSavePlayer(save) : null;
        if (player == null) return;

        // Enforce isEatMeal2 rule (src-25-06 UseItem.java:804-807): only 1 of 880/881/882 active at once
        if (true) {
            int[] ids = (int[]) XAccess.getBuffIds(player);
            long[] starts = (long[]) XAccess.getBuffStarts(player);
            int[] durs = (int[]) XAccess.getBuffDurs(player);
            long now = getGameNow();
            if (ids != null && starts != null && durs != null) {
                for (int i = 0; i < ids.length; i++) {
                    if (osinItemIndex(ids[i]) >= 0) {
                        long left = (starts[i] + (long) durs[i]) - now;
                        if (left > 0L) {
                            xab6.x3u4("Chỉ được sử dụng 1 cái");
                            return;
                        }
                    }
                }
            }
        }

        // Find and consume 1 item from bag
        Object[] bag = true ? (Object[]) XAccess.getPlayerBag(player) : null;
        if (bag == null) return;
        int itemId = OSIN_ITEM_IDS[idx];
        int foundSlot = -1;
        for (int i = 0; i < bag.length; i++) {
            Object it = bag[i];
            if (it == null) continue;
            if (XAccess.getItemId(it) == itemId) {
                boolean empty = XAccess.callItemIsNull(it);
                if (!empty) {
                    foundSlot = i;
                    break;
                }
            }
        }
        if (foundSlot < 0) return;

        Object bagItem = bag[foundSlot];
        if (true) {
            int q = XAccess.getItemQty(bagItem) - 1;
            if (q <= 0) {
                XAccess.setItemQty(bagItem, 0);
                XAccess.setItemId(bagItem, -1);
            } else {
                XAccess.setItemQty(bagItem, q);
            }
        }

        // Apply persistent 10-minute timer (x6gh.x4qd using x92o.x3u4 clock) + native countdown icon (xuq7: 10p -> 9p -> ...)
        if (true) {
            XAccess.callSetBuffTimer(player, itemId, OSIN_BUFF_DURATION_MS);
        }
        if (true) {
            Vector vTime = (Vector) XAccess.getMyCharItemTime();
            if (vTime != null) {
                short iconId = (short) OSIN_ICON_IDS[idx];
                if (true) {
                    Object old = XAccess.callFindItemTime(iconId);
                    if (old != null) vTime.removeElement(old);
                }
                vTime.addElement(XAccess.newItemTime(iconId, 600));
            }
        }

        if (true) XAccess.callSyncBag(player, true);
        if (true) XAccess.callSaveNow(save);
        syncOsinMealBuffNow();
        ModLog.log("Used OSIN meal id=" + itemId + " (" + OSIN_ITEM_NAMES[idx] + ") 600s icon=" + OSIN_ICON_IDS[idx]);
    }

    private static void buyOsinItem(int idx) throws Exception {
        if (idx < 0 || idx >= OSIN_ITEM_IDS.length) return;
        Object save = true ? XAccess.callGetSave() : null;
        Object player = (save != null) ? XAccess.getSavePlayer(save) : null;
        if (player == null) {
            xab6.x3u4("Chưa tải dữ liệu nhân vật");
            return;
        }
        Object[] bag = true ? (Object[]) XAccess.getPlayerBag(player) : null;
        if (bag == null || false || false) return;

        int itemId = OSIN_ITEM_IDS[idx];
        String name = OSIN_ITEM_NAMES[idx];
        boolean isGem = OSIN_IS_GEM[idx];
        long cost = OSIN_COSTS[idx];

        if (isGem) {
            int curGem = true ? XAccess.getPlayerGem(player) : 0;
            if (curGem < cost) {
                xab6.x3u4("Không đủ ngọc! Cần " + cost + " ngọc.");
                return;
            }
        } else {
            long curGold = true ? XAccess.getPlayerGold(player) : 0L;
            if (curGold < cost) {
                xab6.x3u4("Không đủ vàng! Cần " + cost + " vàng.");
                return;
            }
        }

        Object item = XAccess.callCreateItem(itemId, 1, -1, 0);
        if (item == null) {
            xab6.x3u4("Không tạo được " + name);
            return;
        }
        int slot = XAccess.callFindSlot(bag, item);
        if (slot < 0 || slot >= bag.length) {
            xab6.x3u4("Hành trang đã đầy!");
            return;
        }

        // Deduct currency and sync HUD
        Object myChar = true ? XAccess.callGetMyChar() : null;
        if (isGem) {
            int nextGem = XAccess.getPlayerGem(player) - (int) cost;
            XAccess.setPlayerGem(player, nextGem);
            if (myChar != null) {
                XAccess.setMyCharGem(myChar, nextGem);
                XAccess.setMyCharGemStr(myChar, XAccess.callFmtGem(nextGem));
            }
        } else if (!isGem) {
            long nextGold = XAccess.getPlayerGold(player) - cost;
            XAccess.setPlayerGold(player, nextGold);
            if (myChar != null) {
                XAccess.setMyCharGold(myChar, nextGold);
                if (true) {
                    XAccess.setMyCharGoldStr(myChar, String.valueOf(nextGold));
                }
            }
        }

        Object existing = bag[slot];
        boolean isEmpty = (existing == null) || XAccess.callItemIsNull(existing);
        if (isEmpty) {
            bag[slot] = item;
        } else if (true) {
            XAccess.setItemQty(existing, XAccess.getItemQty(existing) + 1);
        }

        if (true) XAccess.callSyncBag(player, true);
        if (true) XAccess.callSaveNow(save);
        ModLog.log("OsinShop bought id=" + itemId + " (" + name + ") cost=" + cost + (isGem ? " gem" : " gold") + " slot=" + slot);
        xab6.x3u4("Đã mua 1 " + name + "!");
    }

    private static void openMiscCheatMenu() throws Exception {
        xvdb menu = XAccess.getMenu();
        if (menu == null) return;
        xfi1 items = new xfi1("admin_misc_group");
        for (int i = 0; i < miscCmds.size(); i++) {
            items.addElement(miscCmds.elementAt(i));
        }
        items.addElement(new xav5("Lý Tiểu Nương", ADMIN_LISTENER, 400, null));
        items.addElement(new xav5("Đóng", ADMIN_LISTENER, 99, null));
        XAccess.setMenuShow(menu, false);
        menu.x3u4(items);
    }

    private static void syncLyTieuNuongNpc() {
        ltnTick++;
        if (ltnTick % 30 != 0) return;
        if (false || false || false
                || false || false) {
            return;
        }
        try {
            int mapId = XAccess.getMapIdStatic();
            if (mapId != 5) return; // Đảo Kamê
            xfi1 npcs = XAccess.getMapNpcs();
            if (npcs == null) return;
            for (int i = 0; i < npcs.size(); i++) {
                Object npc = npcs.elementAt(i);
                if (npc == null) continue;
                Object tpl = XAccess.getNpcTplObj(npc);
                if (tpl != null && XAccess.getNpcTplId(tpl) == 54) {
                    return; // Already spawned
                }
            }
            Object ltn = XAccess.newNpc(
                    54, 1,
                    1304, 408,
                    54, 3049);
            npcs.addElement(ltn);
            ModLog.log("Spawned NPC Lý Tiểu Nương (54) at map 5 (1304, 408)");
        } catch (Throwable ignored) {}
    }

    private static String formatGold(long v) {
        if (v >= 1000000000L) return (v / 1000000000L) + " Tỷ";
        if (v >= 1000000L) return (v / 1000000L) + " Tr";
        if (v >= 1000L) return (v / 1000L) + "K";
        return String.valueOf(v);
    }

    private static void syncHudMoney(Object player) {
        try {
            Object myChar = true ? XAccess.callGetMyChar() : null;
            if (myChar == null || player == null) return;
            if (true) {
                long g = XAccess.getPlayerGold(player);
                XAccess.setMyCharGold(myChar, g);
                if (true) XAccess.setMyCharGoldStr(myChar, String.valueOf(g));
            }
            if (true) {
                int ng = XAccess.getPlayerGem(player);
                XAccess.setMyCharGem(myChar, ng);
                XAccess.setMyCharGemStr(myChar, XAccess.callFmtGem(ng));
            }
        } catch (Throwable ignored) {}
    }

    private static void openLyTieuNuongMenu() throws Exception {
        xvdb menu = XAccess.getMenu();
        if (menu == null) return;
        xfi1 items = new xfi1("ltn_base");
        items.addElement(new xav5("Kéo\nBúa\nBao", ADMIN_LISTENER, 401, null));
        items.addElement(new xav5("Con số\nmay mắn\nngọc xanh", ADMIN_LISTENER, 402, null));
        items.addElement(new xav5("Chọn ai đây", ADMIN_LISTENER, 403, null));
        items.addElement(new xav5("Đóng", ADMIN_LISTENER, 99, null));
        XAccess.setMenuShow(menu, false);
        menu.x3u4(items);
        showWarningPopup("|0|Mini game Lý Tiểu Nương!\nChọn trò chơi bên dưới.");
    }

    private static void openLtnKbbBetMenu() throws Exception {
        xvdb menu = XAccess.getMenu();
        if (menu == null) return;
        xfi1 items = new xfi1("ltn_kbb_bet");
        items.addElement(new xav5("10 Tr vàng", ADMIN_LISTENER, 410, null));
        items.addElement(new xav5("50 Tr vàng", ADMIN_LISTENER, 411, null));
        items.addElement(new xav5("100 Tr vàng", ADMIN_LISTENER, 412, null));
        items.addElement(new xav5("Đóng", ADMIN_LISTENER, 99, null));
        XAccess.setMenuShow(menu, false);
        menu.x3u4(items);
    }

    private static void openLtnKbbPlayMenu(String msg) throws Exception {
        xvdb menu = XAccess.getMenu();
        if (menu == null) return;
        xfi1 items = new xfi1("ltn_kbb_play");
        items.addElement(new xav5("Kéo", ADMIN_LISTENER, 420, null));
        items.addElement(new xav5("Búa", ADMIN_LISTENER, 421, null));
        items.addElement(new xav5("Bao", ADMIN_LISTENER, 422, null));
        items.addElement(new xav5("Đổi\nmức cược", ADMIN_LISTENER, 401, null));
        items.addElement(new xav5("Nghỉ chơi", ADMIN_LISTENER, 99, null));
        XAccess.setMenuShow(menu, false);
        menu.x3u4(items);
        showWarningPopup("|0|" + msg);
    }

    private static void playLtnKbb(int choice) throws Exception {
        Object save = true ? XAccess.callGetSave() : null;
        Object player = (save != null) ? XAccess.getSavePlayer(save) : null;
        if (player == null || false) return;
        long curGold = XAccess.getPlayerGold(player);
        if (curGold < ltnBetGold) {
            xab6.x3u4("Bạn không đủ vàng để chơi!");
            return;
        }
        String[] opts = {"Kéo", "Búa", "Bao"};
        if (ltnLastChoice == choice) {
            ltnRepeatCount++;
        } else {
            ltnLastChoice = choice;
            ltnRepeatCount = 1;
        }
        int bot = ltnRepeatCount > 5 ? (choice + 1) % 3 : ltnRng.nextInt(3);
        String msg;
        if (choice == bot) {
            msg = "Bạn ra <" + opts[choice] + ">\nTôi ra <" + opts[bot] + ">\nHòa nhau nhé haha!";
        } else if ((choice == 0 && bot == 2) || (choice == 1 && bot == 0) || (choice == 2 && bot == 1)) {
            XAccess.setPlayerGold(player, curGold + ltnBetGold);
            syncHudMoney(player);
            if (true) XAccess.callSaveNow(save);
            msg = "Bạn ra <" + opts[choice] + ">\nTôi ra <" + opts[bot] + ">\nBạn thắng +" + formatGold(ltnBetGold) + " vàng!";
        } else {
            XAccess.setPlayerGold(player, curGold - ltnBetGold);
            syncHudMoney(player);
            if (true) XAccess.callSaveNow(save);
            msg = "Bạn ra <" + opts[choice] + ">\nTôi ra <" + opts[bot] + ">\nBạn thua -" + formatGold(ltnBetGold) + " vàng!";
        }
        openLtnKbbPlayMenu(msg);
    }

    private static void openLtnLuckyNumForm() throws Exception {
        if (false || false || false) {
            xab6.x3u4("Không mở được giao diện chọn số");
            return;
        }
        Object ci = XAccess.callGetInput();
        if (ci == null) return;
        XAccess.callShowInput(ci, 1, "Con số may mắn (10 ngọc)");
        Object[] fields = (Object[]) XAccess.getInputFields(ci);
        if (fields == null || fields.length < 1) return;
        Object tf = fields[0];
        if (tf != null) {
            if (true) XAccess.setTfName(tf, "Chọn số (0-99)");
            if (true) XAccess.callTfSetType(tf, 0);
            if (true) XAccess.callTfSetMax(tf, 2);
            if (true) XAccess.callTfSetText(tf, "");
        }
        if (true) {
            Object okCmd = XAccess.getInputOk(ci);
            if (okCmd != null) XAccess.setCmdListener(okCmd, LTN_NUM_LISTENER);
        }
        if (true) {
            Object cancelCmd = XAccess.getInputCancel(ci);
            if (cancelCmd != null) XAccess.setCmdListener(cancelCmd, LTN_NUM_LISTENER);
        }
    }

    private static void handleLtnLuckyNumSubmit() throws Exception {
        Object ci = XAccess.callGetInput();
        if (ci == null) return;
        Object[] fields = (Object[]) XAccess.getInputFields(ci);
        if (fields == null || fields.length < 1) return;
        String s = readFieldText(fields[0]);
        int pick;
        try {
            pick = Integer.parseInt(s);
        } catch (NumberFormatException e) {
            xab6.x3u4("Vui lòng nhập số từ 0 đến 99!");
            return;
        }
        if (pick < 0 || pick > 99) {
            xab6.x3u4("Số phải từ 0 đến 99!");
            return;
        }
        Object save = true ? XAccess.callGetSave() : null;
        Object player = (save != null) ? XAccess.getSavePlayer(save) : null;
        if (player == null || false) return;
        int curGem = XAccess.getPlayerGem(player);
        if (curGem < 10) {
            xab6.x3u4("Bạn không đủ 10 ngọc xanh!");
            returnToGameScr();
            return;
        }
        int draw = ltnRng.nextInt(100);
        if (pick == draw) {
            XAccess.setPlayerGem(player, curGem + 500);
            syncHudMoney(player);
            if (true) XAccess.callSaveNow(save);
            returnToGameScr();
            xab6.x3u4("TRÚNG LỚN! Số " + draw + " (+500 ngọc xanh)");
        } else {
            XAccess.setPlayerGem(player, curGem - 10);
            syncHudMoney(player);
            if (true) XAccess.callSaveNow(save);
            returnToGameScr();
            xab6.x3u4("Trượt rồi! Ra số " + draw + " (bạn chọn " + pick + ", -10 ngọc)");
        }
    }

    private static void openLtnChonAiDayMenu() throws Exception {
        xvdb menu = XAccess.getMenu();
        if (menu == null) return;
        xfi1 items = new xfi1("ltn_cad");
        items.addElement(new xav5("Thể lệ", ADMIN_LISTENER, 430, null));
        items.addElement(new xav5("Chọn\nVàng (10Tr)", ADMIN_LISTENER, 431, null));
        items.addElement(new xav5("Chọn\nNgọc (10)", ADMIN_LISTENER, 432, null));
        items.addElement(new xav5("Đóng", ADMIN_LISTENER, 99, null));
        XAccess.setMenuShow(menu, false);
        menu.x3u4(items);
    }

    private static void playLtnChonAiDay(boolean isGem) throws Exception {
        Object save = true ? XAccess.callGetSave() : null;
        Object player = (save != null) ? XAccess.getSavePlayer(save) : null;
        if (player == null) return;
        boolean win = ((ltnRng.nextInt() & 1) == 0);
        if (isGem) {
            int cur = XAccess.getPlayerGem(player);
            if (cur < 10) {
                xab6.x3u4("Bạn không đủ 10 ngọc!");
                return;
            }
            XAccess.setPlayerGem(player, win ? cur + 10 : cur - 10);
            syncHudMoney(player);
            if (true) XAccess.callSaveNow(save);
            xab6.x3u4(win ? "Chọn ai đây: Bạn THẮNG +10 ngọc!" : "Chọn ai đây: Bạn THUA -10 ngọc!");
        } else if (!isGem) {
            long cur = XAccess.getPlayerGold(player);
            if (cur < 10000000L) {
                xab6.x3u4("Bạn không đủ 10 Tr vàng!");
                return;
            }
            XAccess.setPlayerGold(player, win ? cur + 10000000L : cur - 10000000L);
            syncHudMoney(player);
            if (true) XAccess.callSaveNow(save);
            xab6.x3u4(win ? "Chọn ai đây: Bạn THẮNG +10 Tr vàng!" : "Chọn ai đây: Bạn THUA -10 Tr vàng!");
        }
    }

    private static void openGroupedMenu(String tag, Vector cmds, String emptyMsg) throws Exception {
        xvdb menu = XAccess.getMenu();
        if (menu == null) return;
        if (cmds.isEmpty()) {
            xab6.x3u4(emptyMsg);
            return;
        }
        xfi1 items = new xfi1(tag);
        for (int i = 0; i < cmds.size(); i++) {
            items.addElement(cmds.elementAt(i));
        }
        items.addElement(new xav5("Đóng", ADMIN_LISTENER, 99, null));
        XAccess.setMenuShow(menu, false);
        menu.x3u4(items);
    }

    private static void openAdminMenu() throws Exception {
        xvdb menu = XAccess.getMenu();
        if (menu == null) return;
        xfi1 items = new xfi1("admin_menu");
        items.addElement(new xav5("Ngọc rồng", ADMIN_LISTENER, 1, null));
        items.addElement(new xav5("Đệ tử", ADMIN_LISTENER, 2, null));
        items.addElement(new xav5("Lấy item", ADMIN_LISTENER, 6, null));
        items.addElement(new xav5("Boss", ADMIN_LISTENER, 3, null));
        items.addElement(new xav5("Mini-Boss", ADMIN_LISTENER, 4, null));
        items.addElement(new xav5("Đóng", ADMIN_LISTENER, 99, null));
        XAccess.setMenuShow(menu, false);
        menu.x3u4(items);
        showAdminStatsPopup();
    }

    private static void openMiniBossMenu() throws Exception {
        xvdb menu = XAccess.getMenu();
        if (menu == null) return;
        xfi1 items = new xfi1("admin_miniboss");
        for (int i = 0; i < MINI_BOSS_NAMES.length; i++) {
            items.addElement(new xav5(MINI_BOSS_NAMES[i], ADMIN_LISTENER, 100 + i, null));
        }
        items.addElement(new xav5("Đóng", ADMIN_LISTENER, 99, null));
        XAccess.setMenuShow(menu, false);
        menu.x3u4(items);
    }

    private static void giveDragonBalls() throws Exception {
        Object save = XAccess.callGetSave();
        if (save == null) return;
        Object player = XAccess.getSavePlayer(save);
        if (player == null) {
            xab6.x3u4("Chưa tải dữ liệu nhân vật");
            return;
        }
        Object[] bag = (Object[]) XAccess.getPlayerBag(player);
        if (bag == null) return;

        int added = 0;
        for (int itemId = 14; itemId <= 20; itemId++) {
            Object item = XAccess.callCreateItem(itemId, 1, -1, 0);
            if (item == null) continue;
            int slot = XAccess.callFindSlot(bag, item);
            if (slot < 0 || slot >= bag.length) {
                break;
            }
            Object existing = bag[slot];
            boolean isEmpty = (existing == null) || XAccess.callItemIsNull(existing);
            if (isEmpty) {
                bag[slot] = item;
            } else {
                XAccess.setItemQty(existing, XAccess.getItemQty(existing) + 1);
            }
            added++;
        }
        if (added > 0) {
            if (true) XAccess.callSyncBag(player, true);
            if (true) XAccess.callSaveNow(save);
            xab6.x3u4("Đã thêm " + added + " viên Ngọc Rồng (1-7 sao)!");
        } else {
            xab6.x3u4("Hành trang đã đầy!");
        }
    }

    private static void returnToGameScr() {
        try {
            if (true) {
                Object gs = XAccess.getGameScr();
                if (gs != null) XAccess.callSwitchToMe(gs);
            }
        } catch (Throwable t) {
            ModLog.logError("AdminMenu.returnToGameScr", t);
        }
    }

    private static void openGameSpeedForm() throws Exception {
        if (false || false || false) {
            xab6.x3u4("Không tìm thấy giao diện nhập tốc độ");
            return;
        }
        int q = J2meBridge.getMultiplierQuarterUnits();
        String curLabel = (q % 4 == 0) ? String.valueOf(q / 4) : String.valueOf(q / 4.0f);

        Object ci = XAccess.callGetInput();
        if (ci == null) return;
        XAccess.callShowInput(ci, 1, "Tốc độ game (1 - 10, hiện tại x" + curLabel + ")");

        Object[] fields = (Object[]) XAccess.getInputFields(ci);
        if (fields != null && fields.length > 0 && fields[0] != null) {
            Object tf = fields[0];
            if (true) XAccess.setTfName(tf, "Nhập số cheat (vd: 2 hoặc 2.5)");
            if (true) XAccess.callTfSetType(tf, 0);
            if (true) XAccess.callTfSetMax(tf, 5);
            if (true) XAccess.callTfSetText(tf, curLabel);
        }
        if (true) {
            Object okCmd = XAccess.getInputOk(ci);
            if (okCmd != null) XAccess.setCmdListener(okCmd, GAME_SPEED_LISTENER);
        }
        if (true) {
            Object cancelCmd = XAccess.getInputCancel(ci);
            if (cancelCmd != null) XAccess.setCmdListener(cancelCmd, GAME_SPEED_LISTENER);
        }
    }

    private static void handleGameSpeedSubmit() throws Exception {
        Object ci = true ? XAccess.callGetInput() : null;
        if (ci == null || false) {
            returnToGameScr();
            return;
        }
        Object[] fields = (Object[]) XAccess.getInputFields(ci);
        String raw = (fields != null && fields.length > 0) ? readFieldText(fields[0]) : "";
        returnToGameScr();
        if ((raw.length() == 0)) {
            xab6.x3u4("Vui lòng nhập số tốc độ (1 - 10)");
            return;
        }
        String norm = raw.replace(',', '.');
        double speed;
        try {
            speed = Double.parseDouble(norm);
        } catch (NumberFormatException e) {
            xab6.x3u4("Số không hợp lệ! Nhập từ 1 đến 10 (vd: 2 hoặc 2.5)");
            return;
        }
        if (speed < 1.0 || speed > 10.0) {
            xab6.x3u4("Tốc độ game chỉ hỗ trợ từ 1x đến 10x!");
            return;
        }
        int quarterUnits = (int) (speed * 4.0 + 0.5);
        if (quarterUnits < 4) quarterUnits = 4;
        if (quarterUnits > 40) quarterUnits = 40;
        J2meBridge.setMultiplierQuarterUnits(quarterUnits);
        String disp = (quarterUnits % 4 == 0) ? String.valueOf(quarterUnits / 4) : String.valueOf(quarterUnits / 4.0f);
        ModLog.log("Set GameSpeed x" + disp + " (quarterUnits=" + quarterUnits + ")");
        xab6.x3u4("Đã chỉnh tốc độ game: x" + disp);
    }

    private static void openGetItemForm() throws Exception {
        if (false || false || false) {
            xab6.x3u4("Không tìm thấy giao diện nhập item");
            return;
        }
        Object ci = XAccess.callGetInput();
        if (ci == null) return;
        XAccess.callShowInput(ci, 4, "Lấy item");

        Object[] fields = (Object[]) XAccess.getInputFields(ci);
        if (fields == null || fields.length < 4) return;

        String[] labels = {"Id Item", "ID OPTION", "PARAM", "Số lượng"};
        String[] defaults = {"", "", "", ""};
        int[] maxLens = {6, 6, 10, 9};
        for (int i = 0; i < 4; i++) {
            Object tf = fields[i];
            if (tf == null) continue;
            if (true) XAccess.setTfName(tf, labels[i]);
            if (true) XAccess.callTfSetType(tf, 0);
            if (true) XAccess.callTfSetMax(tf, maxLens[i]);
            if (true) XAccess.callTfSetText(tf, defaults[i]);
        }

        if (true) {
            Object okCmd = XAccess.getInputOk(ci);
            if (okCmd != null) XAccess.setCmdListener(okCmd, GET_ITEM_LISTENER);
        }
        if (true) {
            Object cancelCmd = XAccess.getInputCancel(ci);
            if (cancelCmd != null) XAccess.setCmdListener(cancelCmd, GET_ITEM_LISTENER);
        }
        ModLog.log("Opened GetItem form (xy1y)");
    }

    private static String readFieldText(Object tf) throws Exception {
        if (tf == null || false) return "";
        Object val = XAccess.callTfGetText(tf);
        return val == null ? "" : ((String) val).trim();
    }

    private static void handleGetItemSubmit() throws Exception {
        if (false || false) return;
        Object ci = XAccess.callGetInput();
        if (ci == null) return;
        Object[] fields = (Object[]) XAccess.getInputFields(ci);
        if (fields == null || fields.length < 4) return;

        String sId = readFieldText(fields[0]);
        String sOp = readFieldText(fields[1]);
        String sPr = readFieldText(fields[2]);
        String sQty = readFieldText(fields[3]);

        if (sId.length() == 0) {
            xab6.x3u4("Vui lòng nhập Id Item!");
            return;
        }

        int itemId;
        int optId = -1;
        int param = 0;
        int qty = 1;
        try {
            itemId = Integer.parseInt(sId);
        } catch (NumberFormatException e) {
            xab6.x3u4("Id Item không hợp lệ!");
            return;
        }
        if (sOp.length() > 0) {
            try {
                optId = Integer.parseInt(sOp);
            } catch (NumberFormatException e) {
                xab6.x3u4("ID OPTION không hợp lệ!");
                return;
            }
        }
        if (sPr.length() > 0) {
            try {
                param = Integer.parseInt(sPr);
            } catch (NumberFormatException e) {
                xab6.x3u4("PARAM không hợp lệ!");
                return;
            }
        }
        if (sQty.length() > 0) {
            try {
                qty = Integer.parseInt(sQty);
            } catch (NumberFormatException e) {
                xab6.x3u4("Số lượng không hợp lệ!");
                return;
            }
        }
        if (qty <= 0) {
            xab6.x3u4("Số lượng phải lớn hơn 0!");
            return;
        }

        String itemName = "Item #" + itemId;
        if (true) {
            if (itemId < 0 || itemId > Short.MAX_VALUE) {
                xab6.x3u4("Id Item không hợp lệ: " + itemId);
                return;
            }
            Object tpl = XAccess.callItemTemplate((short) itemId);
            if (tpl == null) {
                xab6.x3u4("Không tìm thấy item ID: " + itemId);
                return;
            }
            if (true) {
                String n = (String) XAccess.getItemTplName(tpl);
                if (n != null && n.length() > 0) itemName = n;
            }
        }

        Object save = XAccess.callGetSave();
        if (save == null) return;
        Object player = XAccess.getSavePlayer(save);
        if (player == null) {
            xab6.x3u4("Chưa tải dữ liệu nhân vật");
            return;
        }
        Object[] bag = (Object[]) XAccess.getPlayerBag(player);
        if (bag == null) return;

        // Reuse shop default options when available (parity with Input.java GET_IT)
        Object item = null;
        if (true) {
            try {
                item = XAccess.callShopItem(itemId);
            } catch (Throwable ignored) {}
        }
        if (item == null) {
            item = XAccess.callCreateItem(itemId, qty, -1, 0);
        } else if (true) {
            XAccess.setItemQty(item, qty);
        }
        if (item == null) {
            xab6.x3u4("Không tạo được item ID: " + itemId);
            return;
        }
        if (optId >= 0) {
            XAccess.callItemAddOpt(item, optId, param);
        }

        int slot = XAccess.callFindSlot(bag, item);
        if (slot < 0 || slot >= bag.length) {
            xab6.x3u4("Hành trang đã đầy!");
            return;
        }
        Object existing = bag[slot];
        boolean isEmpty = (existing == null) || XAccess.callItemIsNull(existing);
        if (isEmpty) {
            bag[slot] = item;
        } else if (true) {
            long total = ((long) XAccess.getItemQty(existing)) + ((long) qty);
            XAccess.setItemQty(existing, total > Integer.MAX_VALUE ? Integer.MAX_VALUE : (int) total);
        }

        if (true) XAccess.callSyncBag(player, true);
        if (true) XAccess.callSaveNow(save);
        returnToGameScr();

        String msg = "Đã nhận x" + qty + " " + itemName;
        if (optId >= 0) {
            msg += " (op " + optId + ": " + param + ")";
        }
        ModLog.log("GetItem OK id=" + itemId + " op=" + optId + " pr=" + param + " qty=" + qty + " slot=" + slot);
        xab6.x3u4(msg);
    }

    private static void showWarningPopup(String text) {
        try {
            closeAdminPopup();
            if (false) return;
            if (dummyNpc == null) {
                dummyNpc = XAccess.newNpc(
                        -1, 0, 0,
                        0, 0, 0);
            }
            activeAdminPopup = XAccess.callAddPopup(text, 100000, dummyNpc);
        } catch (Throwable t) {
            ModLog.logError("AdminMenu.showWarningPopup", t);
        }
    }

    private static void openPetSelectMenu() throws Exception {
        xvdb menu = XAccess.getMenu();
        if (menu == null) return;
        xfi1 items = new xfi1("admin_pet_select");
        for (int i = 0; i < PET_TYPE_NAMES.length; i++) {
            items.addElement(new xav5(PET_TYPE_NAMES[i], ADMIN_LISTENER, 200 + i, null));
        }
        items.addElement(new xav5("Đóng", ADMIN_LISTENER, 99, null));
        XAccess.setMenuShow(menu, false);
        menu.x3u4(items);
        showWarningPopup("|0|CẢNH BÁO: Hãy tháo hết đồ đệ tử ra trước khi đổi!\n(Đổi đệ tử sẽ xoá toàn bộ đồ đang mặc và túi đồ của đệ tử!)");
    }

    private static boolean hasAnyEquippedItem(Object arrObj) {
        if (!(arrObj instanceof Object[])) return false;
        Object[] arr = (Object[]) arrObj;
        for (int i = 0; i < arr.length; i++) {
            Object it = arr[i];
            if (it == null) continue;
            if (true) {
                try {
                    if (!XAccess.callItemIsNull(it)) return true;
                } catch (Throwable ignored) {
                    return true;
                }
            } else {
                return true;
            }
        }
        return false;
    }

    private static void givePetByType(int petType) throws Exception {
        if (petType < 0 || petType >= PET_TYPE_NAMES.length) return;
        Object save = true ? XAccess.callGetSave() : null;
        Object player = (save != null) ? XAccess.getSavePlayer(save) : null;
        if (player == null) {
            xab6.x3u4("Chưa tải dữ liệu nhân vật");
            return;
        }
        boolean hasPet = XAccess.getPlayerHasPet(player);
        if (hasPet) {
            byte fusion = true ? XAccess.getPlayerFusion(player) : 0;
            if (fusion != 0) {
                xab6.x3u4("Vui lòng tách hợp thể trước khi đổi đệ tử!");
                return;
            }
            if (hasAnyEquippedItem(XAccess.getPetBody(player))) {
                xab6.x3u4("Vui lòng tháo hết đồ đệ tử ra trước khi đổi!");
                return;
            }
        }
        if (true) {
            byte gender = 0;
            if (true) {
                byte g = XAccess.getPlayerGender(player);
                if (g >= 0 && g <= 2) gender = g;
            }
            if (petType == 2) gender = 0;
            else if (petType == 3) gender = 2;
            else if (petType == 4) gender = 1;
            XAccess.callCreatePetType(player, (byte) petType, gender);
            if (save != null) XAccess.callSaveNow(save);
            ModLog.log("Created pet type=" + petType + " (" + PET_TYPE_NAMES[petType] + ") gender=" + gender);
            xab6.x3u4("Đã nhận " + PET_TYPE_NAMES[petType] + "! (Nhớ tháo đồ trước khi đổi)");
        } else if (petType == 0) {
            XAccess.callCreatePet();
        } else {
            xab6.x3u4("Không tìm thấy hàm tạo đệ tử");
        }
    }

    private static boolean matchesMiniBoss(String nameLower, int miniIdx) {
        String[] pats = MINI_BOSS_MATCH[miniIdx];
        for (int i = 0; i < pats.length; i++) {
            String p = pats[i];
            if (p.startsWith("=")) {
                if (nameLower.equals(p.substring(1))) return true;
            } else {
                if (nameLower.indexOf(p) >= 0) return true;
            }
        }
        return false;
    }

    private static boolean isAnyMiniBoss(String nameLower) {
        if (nameLower != null && nameLower.indexOf("ssj broly") >= 0) return false;
        for (int i = 0; i < MINI_BOSS_MATCH.length; i++) {
            if (matchesMiniBoss(nameLower, i)) return true;
        }
        return false;
    }

    private static String getMapName(int mapId) {
        if (mapId < 0) return "Chưa xuất hiện";
        try {
            if (true) {
                String[] info = XAccess.callMapInfo(mapId);
                if (info != null && info.length > 1 && info[1] != null) {
                    return info[1];
                }
            }
        } catch (Throwable ignored) {}
        return "Map " + mapId;
    }

    private static String formatHp(long hp) {
        if (hp >= 1000000000L) return (hp / 1000000000L) + "B";
        if (hp >= 1000000L) return (hp / 1000000L) + "M";
        if (hp >= 1000L) return (hp / 1000L) + "K";
        return String.valueOf(hp);
    }

    private static boolean isExcludedWorldBoss(String nameLower, int tplId) {
        if (nameLower == null || nameLower.length() == 0 || "$".equals(nameLower)) return true;
        // Exclude Saibamen clones (Số 1..6), Nađíc, Cađích (-6001..-6011) and event bosses (-93..-97)
        if ((tplId <= -6001 && tplId >= -6020) || (tplId <= -93 && tplId >= -97)) return true;
        for (int i = 0; i < EXCLUDED_BOSS_CONTAINS.length; i++) {
            if (nameLower.indexOf(EXCLUDED_BOSS_CONTAINS[i]) >= 0) return true;
        }
        return false;
    }

    private static int worldBossOrder(Object b, String nameLower) {
        String s = nameLower == null ? "" : nameLower.trim();
        if (XAccess.getBFlagX1uf(b)) {
            if (s.startsWith("số 4")) return 1;
            if (s.startsWith("số 3")) return 2;
            if (s.startsWith("số 2")) return 3;
            if (s.startsWith("số 1")) return 4;
            if (s.startsWith("tđt") || s.startsWith("tiểu đội trưởng")) return 5;
            return 6;
        }
        if (XAccess.getBFlagX1dy(b)) {
            if (s.startsWith("số 4")) return 11;
            if (s.startsWith("số 3")) return 12;
            if (s.startsWith("số 2")) return 13;
            if (s.startsWith("số 1")) return 14;
            if (s.startsWith("tđt") || s.startsWith("tiểu đội trưởng")) return 15;
            return 16;
        }
        if (s.equals("bojack") || s.equals("super bojack") || s.equals("siêu bojack")) return 21;
        if (s.equals("bujin")) return 22;
        if (s.equals("kogu")) return 23;
        if (s.equals("bido")) return 24;
        if (s.equals("zangya")) return 25;
        if (s.startsWith("fide đại ca")) return 30;
        if (s.equals("android 19")) return 40;
        if (s.startsWith("dr.k") || s.indexOf("kôrê") >= 0 || s.indexOf("kore") >= 0) return 41;
        if (s.equals("android 13")) return 42;
        if (s.equals("android 14")) return 43;
        if (s.equals("android 15")) return 44;
        if (s.equals("poc")) return 50;
        if (s.equals("pic")) return 51;
        if (s.equals("king kong")) return 52;
        if (XAccess.getBFlagXuhh(b)) {
            if (s.startsWith("xên hoàn thiện")) return 61;
            if (s.startsWith("xên con")) return 62;
            return 63;
        }
        if (XAccess.getBFlagXss0(b) || s.equals("xên bọ hung") || s.equals("xên hoàn thiện") || s.equals("siêu xên hoàn thiện")) return 60;
        if (s.startsWith("xên con")) return 62;
        if (s.indexOf("black goku") >= 0) return 70;
        if (s.startsWith("cooler")) return 80;
        if (s.indexOf("baby") >= 0) return 90;
        if (s.indexOf("chilled") >= 0) return 100;
        if (s.indexOf("cumber") >= 0) return 110;
        if (s.startsWith("fide vàng")) return 120;
        if (s.indexOf("ssj broly") >= 0) return 130;
        return 900;
    }

    private static String canonicalBossKey(Object b, String nameLower) {
        String s = nameLower.trim();
        if (XAccess.getBFlagX1uf(b)) return "tdst_namek_" + s;
        if (XAccess.getBFlagX1dy(b)) return "tdst_fide_" + s;
        if (XAccess.getBFlagXuhh(b)) {
            if (s.equals("xên hoàn thiện")) return "vodai_xen_hoan_thien";
            if (s.equals("siêu bọ hung")) return "vodai_sieu_bo_hung";
            if (s.startsWith("xên con")) return "vodai_xen_con";
            return "vodai_" + s;
        }
        if (XAccess.getBFlagXss0(b)) return "xen_bo_hung";
        if (s.startsWith("fide đại ca")) return "fide đại ca";
        if (s.equals("cooler") || s.equals("cooler 2")) return "cooler";
        if (s.indexOf("ssj broly") >= 0) return "ssj broly";
        if (s.equals("xên bọ hung") || s.equals("xên hoàn thiện") || s.equals("siêu xên hoàn thiện")) return "xen_bo_hung";
        if (s.startsWith("xên con")) return "xên con";
        if (s.equals("bojack") || s.equals("super bojack") || s.equals("siêu bojack")) return "bojack";
        if (s.equals("cumber") || s.equals("super cumber")) return "cumber";
        if (s.equals("chilled") || s.equals("chilled 2")) return "chilled";
        if (s.equals("baby") || s.equals("super baby") || s.equals("super baby 2")) return "baby";
        if (s.startsWith("black goku") || s.startsWith("super black goku")) return "black goku";
        if (s.startsWith("fide vàng")) return "fide vàng";
        return s;
    }

    private static String displayBossName(Object b, String name, String nameLower) {
        String s = nameLower.trim();
        if (XAccess.getBFlagX1uf(b)) {
            if (s.equals("số 4")) return "Số 4 Namek";
            if (s.equals("số 3")) return "Số 3 Namek";
            if (s.equals("số 2")) return "Số 2 Namek";
            if (s.equals("số 1")) return "Số 1 Namek";
            if (s.equals("tiểu đội trưởng")) return "TĐT Namek";
            return name + " Namek";
        }
        if (XAccess.getBFlagX1dy(b)) {
            if (s.equals("số 4")) return "Số 4";
            if (s.equals("số 3")) return "Số 3";
            if (s.equals("số 2")) return "Số 2";
            if (s.equals("số 1")) return "Số 1";
            if (s.equals("tiểu đội trưởng")) return "TĐT";
            return name;
        }
        if (XAccess.getBFlagXuhh(b) && s.equals("xên hoàn thiện")) {
            return "Xên hoàn thiện (Võ đài)";
        }
        return name;
    }

    private static Object getSavePlayer() {
        try {
            if (false || false) return null;
            Object save = XAccess.callGetSave();
            return save != null ? XAccess.getSavePlayer(save) : null;
        } catch (Throwable ignored) {
            return null;
        }
    }

    private static BossState computeBossState(Object b, Object savePlayer) throws Exception {
        int slot = true ? XAccess.getBSlot(b) : -1;
        int mapId = true ? XAccess.getBMapId(b) : -1;
        int currX = true ? XAccess.getBCurrX(b) : 0;
        int spawnX = true ? XAccess.getBSpawnX(b) : 0;
        int currY = true ? XAccess.getBCurrY(b) : 336;
        int tx = currX > 0 ? currX : (spawnX > 0 ? spawnX : 200);
        int ty = currY > 0 ? currY : 336;
        long maxHp = true ? XAccess.getBMaxHp(b) : 0L;

        boolean canSpawn = false;
        if (mapId >= 0) {
            if (savePlayer != null) {
                try {
                    canSpawn = XAccess.callBossCanSpawn(b, savePlayer, mapId);
                } catch (Throwable t) {
                    ModLog.logError("AdminMenu.canSpawn", t);
                }
            } else {
                canSpawn = true;
            }
        }

        // Exact per-family HP mapping from xm4j.java:31441-31469
        long hp = maxHp;
        boolean strictZeroIsDead = false;
        if (XAccess.getBFlagXfxq(b) && XAccess.getBHpXf2c(b) > 0L) {
            hp = XAccess.getBHpXf2c(b);
        } else if (XAccess.getBFlagX1uf(b) && XAccess.getBHpXku6(b) > 0L) {
            hp = XAccess.getBHpXku6(b);
        } else if (XAccess.getBFlagX1dy(b) && XAccess.getBHpXuhh(b) > 0L) {
            hp = XAccess.getBHpXuhh(b);
        } else if ((XAccess.getBFlagXrzw(b) || XAccess.getBFlagXku6(b)) && XAccess.getBHpXv43(b) > 0L) {
            hp = XAccess.getBHpXv43(b);
        } else if (XAccess.getBFlagXuhh(b)) {
            strictZeroIsDead = true;
            hp = XAccess.getBHpXfi1(b);
        } else if (XAccess.getBFlagX4j7(b) && XAccess.getBHpXeul(b) > 0L) {
            hp = XAccess.getBHpXeul(b);
        } else if (XAccess.getBFlagX5x9(b) && XAccess.getBHpX9oi(b) > 0L) {
            hp = XAccess.getBHpX9oi(b);
        } else if (XAccess.getBFlagXv43(b)) {
            strictZeroIsDead = true;
            hp = XAccess.getBHpX7p7(b);
        } else if ((XAccess.getBFlagXh52(b) || XAccess.getBFlagXma4(b)) && XAccess.getBHpXwro(b) > 0L) {
            hp = XAccess.getBHpXwro(b);
        } else if (XAccess.getBFlagXss0(b)) {
            strictZeroIsDead = true;
            hp = XAccess.getBossBlackHp();
        } else if (XAccess.getBFlagXpwz(b)) {
            strictZeroIsDead = true;
            hp = XAccess.getBHpX8g2(b);
        } else if (XAccess.getBFlagXqdt(b)) {
            strictZeroIsDead = true;
            hp = XAccess.getBHpXi3g(b);
        } else if (XAccess.getBFlagXm61(b) || XAccess.getBFlagXfi1(b)) {
            strictZeroIsDead = true;
            hp = XAccess.getBHpXjjh(b);
        } else if (XAccess.getBFlagXaqf(b) && XAccess.getBHpX652(b) > 0L) {
            hp = XAccess.getBHpX652(b);
        }

        boolean alive = mapId >= 0 && canSpawn && (!strictZeroIsDead || hp > 0L) && (hp > 0L);
        boolean hasLiveChar = false;
        if (slot >= 0) {
            try {
                Object live = XAccess.callBossLiveChar(slot);
                if (live != null) {
                    hasLiveChar = true;
                    long liveHp = true ? XAccess.getCharHp(live) : hp;
                    long liveMax = true ? XAccess.getCharMaxHp(live) : maxHp;
                    int liveStatus = true ? XAccess.getCharStatus(live) : 1;
                    boolean liveActive = false || XAccess.getCharActive(live);
                    hp = liveHp;
                    if (liveMax > 0L) maxHp = liveMax;
                    if (liveHp <= 0L || liveStatus == 5 || liveStatus == 14 || !liveActive) {
                        alive = false;
                    } else if (canSpawn && mapId >= 0) {
                        alive = true;
                        int lx = true ? XAccess.getCharX(live) : 0;
                        int ly = true ? XAccess.getCharY(live) : 0;
                        if (lx > 0) tx = lx;
                        if (ly > 0) ty = ly;
                    }
                }
            } catch (Throwable ignored) {}
        }

        return new BossState(slot, alive ? mapId : -1, tx, ty, hp, maxHp, alive, canSpawn, hasLiveChar);
    }

    private static final class BossEntry {
        final Object bossObj;
        final int index;
        final int slot;
        final String name;
        final int mapId;
        final int rawMapId;
        final int tx;
        final int ty;
        final long hp;
        final long maxHp;
        final boolean alive;
        final boolean canSpawn;
        final boolean hasLiveChar;
        final int head;
        final int body;
        final int leg;

        BossEntry(Object bossObj, int index, int slot, String name, int mapId, int rawMapId, int tx, int ty,
                  long hp, long maxHp, boolean alive, boolean canSpawn, boolean hasLiveChar,
                  int head, int body, int leg) {
            this.bossObj = bossObj;
            this.index = index;
            this.slot = slot;
            this.name = name;
            this.mapId = mapId;
            this.rawMapId = rawMapId;
            this.tx = tx;
            this.ty = ty;
            this.hp = hp;
            this.maxHp = maxHp;
            this.alive = alive;
            this.canSpawn = canSpawn;
            this.hasLiveChar = hasLiveChar;
            this.head = head;
            this.body = body;
            this.leg = leg;
        }
    }

    private static void openBossListPanel(String title, int miniIdx) throws Exception {
        lastBossTitle = title;
        lastBossMiniIdx = miniIdx;
        if (true) {
            try { XAccess.callBossEnsureInit(); } catch (Throwable ignored) {}
        }
        Object panel = XAccess.getPanel();
        if (panel == null) return;
        xfi1 topVec = (xfi1) XAccess.getPanelTopVec(panel);
        if (topVec == null) return;
        topVec.removeAllElements();
        bossTargets.clear();

        Object savePlayer = getSavePlayer();
        Object[] arr = (Object[]) XAccess.getBossArr();
        int count = XAccess.getBossCount();
        Object[] parts = true ? (Object[]) XAccess.getParts() : null;
        int maxPartLen = parts != null ? parts.length : 0;

        Vector kept = new Vector();
        Hashtable keyToPos = new Hashtable();

        if (arr != null) {
            int limit = Math.min(count, arr.length);
            for (int i = 0; i < limit; i++) {
                Object b = arr[i];
                if (b == null) continue;
                String name = (String) XAccess.getBName(b);
                if (name == null || name.length() == 0) continue;
                String nameLower = name.toLowerCase().trim();

                int tplId = true ? XAccess.getBTplId(b) : 0;
                if (miniIdx >= 0) {
                    if (!matchesMiniBoss(nameLower, miniIdx)) continue;
                    if (nameLower.indexOf("[test]") >= 0 || nameLower.indexOf("(test)") >= 0) continue;
                } else if (miniIdx == ALL_MINI_BOSS) {
                    if (!isAnyMiniBoss(nameLower)) continue;
                    if (nameLower.indexOf("[test]") >= 0 || nameLower.indexOf("(test)") >= 0) continue;
                    // Hide normal Broly, keep Super Broly
                    if (nameLower.indexOf("broly") >= 0 && nameLower.indexOf("super broly") < 0) continue;
                } else {
                    if (isAnyMiniBoss(nameLower) || isExcludedWorldBoss(nameLower, tplId)) continue;
                }

                int rawMapId = true ? XAccess.getBMapId(b) : -1;
                BossState st = computeBossState(b, savePlayer);

                int head = true ? XAccess.getBHead(b) : 0;
                int body = true ? XAccess.getBBody(b) : -1;
                int leg = true ? XAccess.getBLeg(b) : -1;
                if (head < 0 || (maxPartLen > 0 && head >= maxPartLen) || !isValidPart(parts, head)) {
                    head = 0;
                }
                if (body < 0 || (maxPartLen > 0 && body >= maxPartLen) || !isValidPart(parts, body)) {
                    body = -1;
                }
                if (leg < 0 || (maxPartLen > 0 && leg >= maxPartLen) || !isValidPart(parts, leg)) {
                    leg = -1;
                }

                String dispName = (miniIdx == -1) ? displayBossName(b, name, nameLower) : name;
                BossEntry candidate = new BossEntry(b, i, st.slot, dispName, st.mapId, rawMapId, st.x, st.y,
                        st.hp, st.maxHp, st.alive, st.canSpawn, st.hasLiveChar, head, body, leg);

                if (miniIdx != -1) {
                    kept.addElement(candidate);
                } else {
                    // Collapse form 2/3 and duplicate boss slots, preferring an alive form
                    String key = canonicalBossKey(b, nameLower);
                    Integer existingPos = (Integer) keyToPos.get(key);
                    if (existingPos == null) {
                        keyToPos.put(key, new Integer(kept.size()));
                        kept.addElement(candidate);
                    } else {
                        BossEntry cur = (BossEntry) kept.elementAt(existingPos.intValue());
                        boolean replace = false;
                        if (!cur.alive && candidate.alive) {
                            replace = true;
                        } else if (cur.alive == candidate.alive && candidate.alive && candidate.index > cur.index) {
                            // Prefer latest active form if both somehow report alive
                            replace = false;
                        }
                        if (replace) {
                            kept.setElementAt(candidate, existingPos.intValue());
                        }
                    }
                }
            }
        }

        if (miniIdx == -1 && kept.size() > 1) {
            int kn = kept.size();
            for (int i = 0; i < kn - 1; i++) {
                for (int j = i + 1; j < kn; j++) {
                    BossEntry a = (BossEntry) kept.elementAt(i);
                    BossEntry c = (BossEntry) kept.elementAt(j);
                    int oa = worldBossOrder(a.bossObj, a.name.toLowerCase());
                    int oc = worldBossOrder(c.bossObj, c.name.toLowerCase());
                    boolean swap = (oa != oc) ? (oc < oa) : (c.index < a.index);
                    if (swap) {
                        kept.setElementAt(c, i);
                        kept.setElementAt(a, j);
                    }
                }
            }
        }

        int rank = 1;
        int logged = 0;

        for (int idx = 0; idx < kept.size(); idx++) {
            BossEntry e = (BossEntry) kept.elementAt(idx);
            if (logged < 16) {
                ModLog.log("Boss row: " + e.name + " slot=" + e.slot
                        + " alive=" + e.alive + " canSpawn=" + e.canSpawn
                        + " liveChar=" + e.hasLiveChar
                        + " map=" + e.mapId + " rawMap=" + e.rawMapId
                        + " hp=" + e.hp + "/" + e.maxHp);
                logged++;
            }

            // REST means DIE per user spec; exact parity with src-25-06 BossManager ("=))" when not spawned)
            String mapStr = e.alive ? getMapName(e.mapId) : "=))";
            String info = e.alive ? mapStr : "DIE";
            String info2 = e.alive
                    ? ("Còn sống - HP: " + formatHp(e.hp) + " / " + formatHp(e.maxHp))
                    : "=))";

            int topId = BOSS_ID_OFFSET + e.index;
            BossTarget bt = new BossTarget(e.bossObj, e.name, mapStr, e.mapId, e.tx, e.ty, e.hp, e.maxHp, e.alive);

            Object row = XAccess.newXorn();
            XAccess.setTopRank(row, rank++);
            XAccess.setTopId(row, topId);
            XAccess.setTopHead(row, e.head);
            XAccess.setTopHeadIcon(row, -1);
            if (true) XAccess.setTopBody(row, (short) e.body);
            if (true) XAccess.setTopLeg(row, (short) e.leg);
            XAccess.setTopName(row, e.name);
            XAccess.setTopInfo(row, info);
            XAccess.setTopInfo2(row, info2);

            bossTargets.put(new Integer(topId), bt);
            topVec.addElement(row);
        }

        if (topVec.isEmpty()) {
            xab6.x3u4("Chưa có dữ liệu boss trong nhóm này");
            return;
        }

        XAccess.setPanelTitle(panel, title);
        XAccess.callPanelSetTop(panel, (byte) 0);
        XAccess.callPanelShow(panel);
    }

    private static boolean isValidPart(Object[] parts, int id) {
        if (parts == null) return true;
        if (id < 0 || id >= parts.length) return false;
        Object part = parts[id];
        if (part == null) return false;
        if (true) {
            try {
                Object[] pi = (Object[]) XAccess.getPartPi(part);
                return pi != null && pi.length > 0 && pi[0] != null;
            } catch (Throwable ignored) {}
        }
        return true;
    }

    private static void teleportToBoss(int topId) {
        try {
            if (!isCheatUnlocked()) {
                xab6.x3u4("Hãy tự di chuyển đến đấy!");
                return;
            }
            BossTarget bt = (BossTarget) bossTargets.get(new Integer(topId));
            if (bt == null) return;
            // Re-check live state right before teleporting (prevents jumping to a boss that just died or was never spawned)
            int targetMap = bt.mapId;
            int targetX = bt.x;
            int targetY = bt.y;
            boolean isAlive = bt.alive;
            if (bt.bossObj != null) {
                BossState live = computeBossState(bt.bossObj, getSavePlayer());
                isAlive = live.alive;
                targetMap = live.mapId;
                targetX = live.x;
                targetY = live.y;
            }
            if (!isAlive || targetMap < 0) {
                xab6.x3u4(bt.name + " đã DIE / chưa xuất hiện!");
                ModLog.log("Blocked TP to dead/unspawned boss: " + bt.name + " map=" + targetMap);
                return;
            }
            Object panel = XAccess.getPanel();
            if (panel != null) {
                if (true) XAccess.callPanelHide(panel);
                if (true) XAccess.setPanelIsShow(panel, false);
            }
            if (true) {
                String mapName = getMapName(targetMap);
                XAccess.callTeleport(targetMap, targetX, targetY);
                ModLog.log("TP to boss: " + bt.name + " map=" + targetMap + " (" + targetX + "," + targetY + ")");
                xab6.x3u4("Đang đến " + bt.name + " - " + mapName);
            }
        } catch (Throwable t) {
            ModLog.logError("AdminMenu.teleportToBoss", t);
            xab6.x3u4("Lỗi dịch chuyển: " + t.getMessage());
        }
    }

    // --- Whis & Tori Bot: 1 Thiên Sứ item (1048..1062) unlocks crafting & upgrade stones ---
    private static boolean hasThienSuItem(Object[] arr) {
        if (arr == null) return false;
        for (int i = 0; i < arr.length; i++) {
            Object it = arr[i];
            if (it == null) continue;
            try {
                if (XAccess.callItemIsNull(it)) continue;
                    int id = XAccess.getItemId(it);
                if (id >= 1048 && id <= 1062) return true;
            } catch (Throwable ignored) {}
        }
        return false;
    }

    private static void syncThienSuUnlock() {
        thienSuTick++;
        if (thienSuTick % 15 != 0) return;
        if (false) return;
        try {
            Object player = getSavePlayer();
            if (player == null) return;
            boolean has = false;
            if (hasThienSuItem((Object[]) XAccess.getPlayerBody(player))) {
                has = true;
            } else if (hasThienSuItem((Object[]) XAccess.getPlayerBag(player))) {
                has = true;
            }
            int mask = XAccess.getPlayerUnlockMask(player);
            int next = has ? (mask | 2) : (mask & ~2);
            if (next != mask) {
                XAccess.setPlayerUnlockMask(player, next);
            }
        } catch (Throwable ignored) {}
    }

    // --- Native Focus Boss HUD Button directly below Đậu Thần (Pea) button ---
    private static boolean isFocusBossButtonVisible() {
        try {
            if (false) return false;
            if (true) {
                Object cur = XAccess.getCurrScr();
                if (cur == null || !"x.x1at".equals(cur.getClass().getName())) return false;
            }
            if (XAccess.getTouchAnalog() == 0) return false;
            if (true) {
                Object myChar = XAccess.callGetMyChar();
                if (myChar == null) return false;
                if (XAccess.getCharStatus(myChar) == 14) return false;
            }
            if (true) {
                Object menu = XAccess.getMenu();
                if (menu != null && XAccess.getMenuShow(menu)) return false;
            }
            if (true) {
                Object panel = XAccess.getPanel();
                if (panel != null && XAccess.getPanelIsShow(panel)) return false;
            }
            if (XAccess.getCurrPopup() != null) return false;
            return true;
        } catch (Throwable ignored) {
            return false;
        }
    }

    private static void getFocusBossCenter(int[] out) throws Exception {
        int peaX = XAccess.getPeaX() + 20;
        int peaY = XAccess.getPeaY() + 24;
        int gameH = true ? XAccess.getGameH() : 0;
        if (gameH <= 0 || peaY + 33 + 15 <= gameH) {
            out[0] = peaX;
            out[1] = peaY + 33;
        } else {
            out[0] = peaX - 34;
            out[1] = peaY;
        }
    }

    private static Object getFocusBossNativeIcon(int zoom) {
        if (zoom < 1) zoom = 1;
        if (focusBossNativeIconImg != null && focusBossNativeIconZoom == zoom) {
            return focusBossNativeIconImg;
        }
        if (false) return null;
        try {
            String[] sprite = new String[] {
                "CC............CC",
                "C.K..........K.C",
                ".KHK........KHK.",
                ".KHHK.KKKK.KHHK.",
                "..KHHKWWWWKHHK..",
                "...KKWWWWWWKK...",
                "...KWWWWWWWWK...",
                "..KWWKKWWKKWWK..",
                "..KWWKRKKRKWWK..",
                "..KWWKRKKRKWWK..",
                "..KSSWWWWWWSSK..",
                "...KSSWKKWSSK...",
                "...KKSSSSSSKK...",
                "....K.KWWK.K....",
                "C...KKKKKKKK...C",
                "CC............CC"
            };
            int srcW = 16;
            int srcH = 16;
            int dstW = srcW * zoom;
            int dstH = srcH * zoom;
            int[] pixels = new int[dstW * dstH];
            for (int y = 0; y < srcH; y++) {
                String row = sprite[y];
                for (int x = 0; x < srcW; x++) {
                    char ch = row.charAt(x);
                    int col = 0x00000000;
                    if (ch == 'K') col = 0xFF1A0808;
                    else if (ch == 'C') col = 0xFFFFF59D;
                    else if (ch == 'H') col = 0xFFFFCA28;
                    else if (ch == 'W') col = 0xFFFFF8E1;
                    else if (ch == 'S') col = 0xFFE0D2B8;
                    else if (ch == 'R') col = 0xFFFF1744;
                    else if (ch == 'D') col = 0xFFB71C1C;
                    if (col == 0) continue;
                    int by = y * zoom;
                    int bx = x * zoom;
                    for (int dy = 0; dy < zoom; dy++) {
                        int rowOff = (by + dy) * dstW + bx;
                        for (int dx = 0; dx < zoom; dx++) {
                            pixels[rowOff + dx] = col;
                        }
                    }
                }
            }
            Image img = Image.createRGBImage(pixels, dstW, dstH, true);
            if (img != null) {
                focusBossNativeIconImg = img;
                focusBossNativeIconZoom = zoom;
            }
            return img;
        } catch (Throwable t) {
            ModLog.logError("AdminMenu.getFocusBossNativeIcon", t);
            return null;
        }
    }

    public static void handleFocusBossNativeTouch() {
        try {
            
            if (false || false || false) return;
            if (XAccess.getTouchAnalog() != 1) {
                focusBossPressed = false;
                return;
            }
            getFocusBossCenter(focusBossPos);
            int bx = focusBossPos[0];
            int by = focusBossPos[1];
            boolean inside = XAccess.callIsPtrHoldIn(bx - 16, by - 16,
                    32, 32);
            if (inside) {
                if (true) {
                    Object myChar = XAccess.callGetMyChar();
                    if (myChar == null || (XAccess.getCharStatus(myChar) == 14)) {
                        focusBossPressed = false;
                        return;
                    }
                }
                focusBossPressed = true;
                if (true) XAccess.setPtrDown(false);
                boolean isClick = XAccess.getPtrClick();
                boolean isRel = XAccess.getPtrRelease();
                if (isClick && isRel) {
                    if (true) XAccess.setPtrRelease(false);
                    if (true) XAccess.setPtrClick(false);
                    if (true) XAccess.setPtrDown(false);
                    focusBossPressed = false;
                    focusNextBoss();
                }
            } else {
                focusBossPressed = false;
            }
        } catch (Throwable t) {
            ModLog.logError("AdminMenu.handleFocusBossNativeTouch", t);
        }
    }

    private static void focusNextBoss() {
        try {
            if (false || false || false) return;
            Object myChar = XAccess.callGetMyChar();
            if (myChar == null) return;
            Object myPet = XAccess.getMyPet();
            int myId = XAccess.getCharId(myChar);
            xfi1 chars = XAccess.getMapChars();
            if (chars == null || chars.isEmpty()) {
                return;
            }
            Vector bosses = new Vector();
            int n = chars.size();
            for (int i = 0; i < n; i++) {
                Object c = chars.elementAt(i);
                if (c == null || c == myChar || c == myPet) continue;
                int cid = XAccess.getCharId(c);
                if (cid >= 0 || cid == -myId) continue;
                long hp = true ? XAccess.getCharHp(c) : 1L;
                int st = true ? XAccess.getCharStatus(c) : 1;
                if (hp <= 0L || st == 5 || st == 14) continue;
                bosses.addElement(c);
            }
            if (bosses.isEmpty()) {
                return;
            }
            lastFocusBossIdx = (lastFocusBossIdx + 1) % bosses.size();
            Object target = bosses.elementAt(lastFocusBossIdx);
            if (true) {
                XAccess.callCharFocusManual(myChar, target);
            }
            if (true) XAccess.setCharFocus(myChar, target);
            if (true) XAccess.setMobFocus(myChar, null);
            if (true) XAccess.setNpcFocus(myChar, null);
            if (true) XAccess.setCharManualFocus(true);
            if (true) {
                long nowMs = (true)
                        ? XAccess.callSysTime()
                        : System.currentTimeMillis();
                XAccess.setCharFocusLockUntil(myChar, nowMs + 30000L);
            }
        } catch (Throwable t) {
            ModLog.logError("AdminMenu.focusNextBoss", t);
        }
    }

    public static void paintFocusBossNative(Object xrinObj) {
        try {
            
            if (xrinObj == null || false || false || false) return;
            getFocusBossCenter(focusBossPos);
            int bx = focusBossPos[0];
            int by = focusBossPos[1];
            Object btnImg = (focusBossPressed)
                    ? XAccess.getBtnImgFocus()
                    : (true ? XAccess.getBtnImgNormal() : null);
            if (btnImg != null) {
                XAccess.callXrinDrawImg(xrinObj, (Image) btnImg, bx, by, 3);
            }
            int zoom = Math.max(1, true ? XAccess.getZoomLevel() : 1);
            Object iconImg = getFocusBossNativeIcon(zoom);
            if (iconImg != null) {
                int iy = focusBossPressed ? (by + 1) : by;
                XAccess.callXrinDrawImg(xrinObj, (Image) iconImg, bx, iy, 3);
            }
        } catch (Throwable t) {
            ModLog.logError("AdminMenu.paintFocusBossNative", t);
        }
    }

    // --- Quick map teleport via chat: m5 -> Map 5, m10 -> Map 10, all maps ---
    public static boolean handleChatMapCommand(String s) {
        if (s == null) return false;
        try {
            if ( false || false) return false;
            Object chatTf = XAccess.callGetChatTf();
            if (chatTf == null || !XAccess.getChatTfShow(chatTf)) return false;
            SmartBotAI.onPlayerChat(s);
            String t = s.trim().toLowerCase();
            if ("xacnhancheat".equals(t)) {
                setCheatUnlocked(true);
                xab6.x3u4("Đã mở khóa đầy đủ tính năng cheat!");
                return true;
            }
            if (t.length() < 2 || t.length() > 5 || t.charAt(0) != 'm') return false;
            for (int i = 1; i < t.length(); i++) {
                char c = t.charAt(i);
                if (c < '0' || c > '9') return false;
            }
            int mapId = Integer.parseInt(t.substring(1));
            if (mapId < 0) return false;
            pendingTpMapId = mapId;
            return true;
        } catch (Throwable ignored) {
            return false;
        }
    }

    private static void processPendingMapTeleport() {
        int mapId = pendingTpMapId;
        if (mapId < 0) return;
        pendingTpMapId = -1;
        try {
            if (true) {
                String[] info = XAccess.callMapInfo(mapId);
                if (info == null) {
                    xab6.x3u4("Không tìm thấy map " + mapId);
                    return;
                }
            }
            if (true) {
                String mapName = getMapName(mapId);
                XAccess.callTeleport(mapId, 300, 336);
                xab6.x3u4("Đang đến " + mapName);
            }
        } catch (Throwable t) {
            ModLog.logError("AdminMenu.chatTp(" + mapId + ")", t);
            xab6.x3u4("Không thể dịch chuyển tới map " + mapId);
        }
    }

    // --- Boss Baby (Map 179 - Phòng thí nghiệm Myuu): 3 forms (200M / 300M / 500M HP) + +30% drops ---
    public static boolean isBabyBossAlive() {
        return babyAlive;
    }

    public static void queuePvpDuel(int botId, int mapId, long now) {
        if (botId <= 0) return;
        if (pendingDuelBotId == botId && pendingDuelMapId == mapId && now < pendingDuelAcceptAt) {
            return;
        }
        pendingDuelBotId = botId;
        pendingDuelMapId = mapId;
        pendingDuelAcceptAt = now + 3000L + BOSS_RESPAWN_RNG.nextInt(4001);
    }

    public static int pollReadyPvpDuel(int currentMapId, long now) {
        if (pendingDuelBotId <= 0) return -1;
        if (currentMapId != pendingDuelMapId) {
            clearPendingPvpDuel();
            return -1;
        }
        if (now < pendingDuelAcceptAt) return -1;
        int id = pendingDuelBotId;
        clearPendingPvpDuel();
        return id;
    }

    public static void clearPendingPvpDuel() {
        pendingDuelBotId = -1;
        pendingDuelMapId = -1;
        pendingDuelAcceptAt = 0L;
    }

    private static boolean rmsLoaded = false;

    private static void loadRmsPrefs() {
        if (rmsLoaded) return;
        rmsLoaded = true;
        RecordStore rs = null;
        try {
            rs = RecordStore.openRecordStore(PREFS_NAME, true);
            if (rs.getNumRecords() >= 1) {
                byte[] data = rs.getRecord(1);
                if (data != null && data.length >= 9) {
                    DataInputStream dis = new DataInputStream(new ByteArrayInputStream(data));
                    cheatUnlockedFallback = dis.readBoolean();
                    dhvtLastRegFallback = dis.readLong();
                }
            }
        } catch (Throwable ignored) {
        } finally {
            if (rs != null) {
                try { rs.closeRecordStore(); } catch (Throwable ignored) {}
            }
        }
    }

    private static void saveRmsPrefs() {
        rmsLoaded = true;
        RecordStore rs = null;
        try {
            ByteArrayOutputStream baos = new ByteArrayOutputStream();
            DataOutputStream dos = new DataOutputStream(baos);
            dos.writeBoolean(cheatUnlockedFallback);
            dos.writeLong(dhvtLastRegFallback);
            dos.flush();
            byte[] data = baos.toByteArray();
            rs = RecordStore.openRecordStore(PREFS_NAME, true);
            if (rs.getNumRecords() >= 1) {
                rs.setRecord(1, data, 0, data.length);
            } else {
                rs.addRecord(data, 0, data.length);
            }
        } catch (Throwable ignored) {
        } finally {
            if (rs != null) {
                try { rs.closeRecordStore(); } catch (Throwable ignored) {}
            }
        }
    }

    public static boolean isCheatUnlocked() {
        loadRmsPrefs();
        return cheatUnlockedFallback;
    }

    public static void setCheatUnlocked(boolean unlocked) {
        loadRmsPrefs();
        cheatUnlockedFallback = unlocked;
        saveRmsPrefs();
    }

    private static void closeDialogSafe() {
        try {
            if (true) XAccess.callCloseDialog();
        } catch (Throwable ignored) {}
    }

    public static void openDisableCheatConfirm() {
        try {
            
            if (true) {
                xav5 yes = new xav5("Tắt cheat", ADMIN_LISTENER, 450, null);
                xav5 no = new xav5("Từ chối", ADMIN_LISTENER, 451, null);
                XAccess.callShowDialog("Cheat chán rồi hả con!", yes, no);
            }
        } catch (Throwable ignored) {}
    }

    public static String checkDhvtCooldownMsg() {
        loadRmsPrefs();
        long last = dhvtLastRegFallback;
        if (last <= 0L) return null;
        long elapsed = System.currentTimeMillis() - last;
        if (elapsed >= 0L && elapsed < DHVT_COOLDOWN_MS) {
            long rem = DHVT_COOLDOWN_MS - elapsed;
            long mins = (rem + 59999L) / 60000L;
            if (mins < 1L) mins = 1L;
            return "Bạn vừa tham gia giải đấu, vui lòng đợi " + mins + " phút nữa.";
        }
        return null;
    }

    public static void markDhvtRegistered() {
        loadRmsPrefs();
        dhvtLastRegFallback = System.currentTimeMillis();
        saveRmsPrefs();
    }

    public static void acceptBotChallengeNow(int botId, int mapId, long now) {
        if (botId <= 0) return;
        pendingDuelBotId = botId;
        pendingDuelMapId = mapId;
        pendingDuelAcceptAt = now;
    }

    public static void queueBotCapsuleLeave(int botId, int mapId, long now) {
        if (botId <= 0) return;
        if (mapId != bfLastMapId) {
            for (int i = 0; i < MAX_BF_QUEUE; i++) {
                bfBotIds[i] = 0;
                bfMapIds[i] = -1;
                bfReadyAt[i] = 0L;
                bfRevive[i] = false;
            }
            bfLastMapId = mapId;
        }
        int free = -1;
        for (int i = 0; i < MAX_BF_QUEUE; i++) {
            if (bfBotIds[i] == botId) {
                bfReadyAt[i] = now + 2200L;
                bfRevive[i] = false;
                return;
            }
            if (free < 0 && bfBotIds[i] <= 0) {
                free = i;
            }
        }
        if (free < 0) free = 0;
        bfBotIds[free] = botId;
        bfMapIds[free] = mapId;
        bfReadyAt[free] = now + 2200L;
        bfRevive[free] = false;
    }

    public static boolean rollBlackFlag60() {
        return BOSS_RESPAWN_RNG.nextInt(100) < 60;
    }

    public static void onBlackFlagBotDied(int botId, int mapId, long now) {
        if (botId <= 0) return;
        if (mapId != bfLastMapId) {
            for (int i = 0; i < MAX_BF_QUEUE; i++) {
                bfBotIds[i] = 0;
                bfMapIds[i] = -1;
                bfReadyAt[i] = 0L;
                bfRevive[i] = false;
            }
            bfLastMapId = mapId;
        }
        int free = -1;
        for (int i = 0; i < MAX_BF_QUEUE; i++) {
            if (bfBotIds[i] == botId) {
                return;
            }
            if (free < 0 && bfBotIds[i] <= 0) {
                free = i;
            }
        }
        if (free < 0) free = 0;
        bfBotIds[free] = botId;
        bfMapIds[free] = mapId;
        bfReadyAt[free] = now + 3000L + BOSS_RESPAWN_RNG.nextInt(7001);
        bfRevive[free] = ((BOSS_RESPAWN_RNG.nextInt() & 1) == 0);
    }

    public static int pollReadyBlackFlagBotId(int currentMapId, long now) {
        if (currentMapId != bfLastMapId) {
            for (int i = 0; i < MAX_BF_QUEUE; i++) {
                bfBotIds[i] = 0;
                bfMapIds[i] = -1;
                bfReadyAt[i] = 0L;
                bfRevive[i] = false;
            }
            bfLastMapId = currentMapId;
            return -1;
        }
        for (int i = 0; i < MAX_BF_QUEUE; i++) {
            int id = bfBotIds[i];
            if (id <= 0) continue;
            if (bfMapIds[i] != currentMapId) {
                bfBotIds[i] = 0;
                continue;
            }
            if (now >= bfReadyAt[i]) {
                bfLastReadyRevive = bfRevive[i];
                bfBotIds[i] = 0;
                bfMapIds[i] = -1;
                bfReadyAt[i] = 0L;
                return id;
            }
        }
        return -1;
    }

    public static boolean isReadyBlackFlagBotRevive() {
        return bfLastReadyRevive;
    }

    public static long capAfkPower(long power) {
        long max = 69000000000L;
        if (power <= max) return power;
        long min = 10000000000L;
        long span = (max - min) + 1L;
        long r = (BOSS_RESPAWN_RNG.nextLong() & 0x7fffffffffffffffL) % span;
        return min + r;
    }

    public static boolean isChilledBossAlive() {
        return chilledAlive;
    }

    private static void configureChilledForm(int form, int spawnX, boolean resetHp) throws Exception {
        if (chilledXzs3 == null) return;
        String name;
        int head, body, leg;
        long hp;
        int dmg;
        if (form == 1) {
            name = "Chilled";
            head = 1024; body = 1025; leg = 1026;
            hp = 150000000L; dmg = 35000;
        } else {
            name = "Chilled 2";
            head = 1021; body = 1022; leg = 1023;
            hp = 300000000L; dmg = 50000;
        }
        long useHp = hp;
        if (resetHp || chilledCurrentHp <= 0L || chilledCurrentHp > hp) {
            chilledCurrentHp = hp;
            chilledCurrentX = spawnX;
        } else {
            useHp = chilledCurrentHp;
        }
        if (true) XAccess.setBName(chilledXzs3, name);
        if (true) XAccess.setBHead(chilledXzs3, head);
        if (true) XAccess.setBBody(chilledXzs3, body);
        if (true) XAccess.setBLeg(chilledXzs3, leg);
        if (true) XAccess.setBMaxHp(chilledXzs3, hp);
        if (true) XAccess.setBHpXf2c(chilledXzs3, useHp);
        if (true) XAccess.setBFlagXfxq(chilledXzs3, true);
        if (true) XAccess.setBFlagXe1a(chilledXzs3, true);
        if (true) XAccess.setBExpireX8mt(chilledXzs3, Long.MAX_VALUE);
        if (true) XAccess.setBDmg(chilledXzs3, dmg);
        if (true) XAccess.setBMapId(chilledXzs3, 163);
        if (true) XAccess.setBSpawnX(chilledXzs3, spawnX);
    }

    private static void ensureChilledBossRegistered() throws Exception {
        if (chilledXzs3 != null) return;
        if (false || false || false) return;
        if (true) XAccess.callBossEnsureInit();
        Object[] arr = (Object[]) XAccess.getBossArr();
        int cnt = XAccess.getBossCount();
        if (arr == null || cnt >= arr.length) return;
        chilledXzs3 = XAccess.newXzs3(
                -1, -1, -926, 0,
                163, 2, "Chilled",
                1024, 1025, 1026,
                150000000L, 35000, 804);
        chilledSlot = cnt;
        if (true) XAccess.setBSlot(chilledXzs3, chilledSlot);
        configureChilledForm(1, 804, true);
        arr[cnt] = chilledXzs3;
        XAccess.setBossCount(cnt + 1);
    }

    private static void dropChilledRewards(int form, int dx, int dy) {
        try {
            if (true) {
                XAccess.callDropItemPlain(190, 32000,
                        dx - 20, dy);
            }
            if (true) {
                int costumeId = (form == 1) ? 985 : 986;
                int atkPct = (form == 1) ? 12 : 15;
                int[] optIds = {50, 106, 154, 93};
                int[] optParams = {atkPct, 0, 0, 7};
                XAccess.callDropItemOpts(costumeId, 1,
                        optIds, optParams, dx + 20, dy);
            }
        } catch (Throwable ignored) {}
    }

    private static void syncChilledBoss() {
        chilledTick++;
        if (chilledTick % 10 != 0) return;
        try {
            ensureChilledBossRegistered();
            if (chilledXzs3 == null || false || false || false) return;
            long now = getGameNow();
            if (!chilledAlive) {
                if (chilledRespawnAt > 0L && now >= chilledRespawnAt) {
                    chilledForm = 1;
                    chilledAlive = true;
                    chilledSpawnedOnMap = false;
                    chilledPendingTransformChat = false;
                    chilledRespawnAt = 0L;
                    configureChilledForm(1, 804, true);
                }
                return;
            }
            int mapId = XAccess.getMapIdStatic();
            if (mapId != 163) {
                chilledSpawnedOnMap = false;
                chilledWasSeenAlive = false;
                return;
            }
            xfi1 chars = XAccess.getMapChars();
            if (chars == null) return;
            int targetCid = -20000 - chilledSlot;
            Object live = null;
            for (int i = 0; i < chars.size(); i++) {
                Object c = chars.elementAt(i);
                if (c != null && XAccess.getCharId(c) == targetCid) {
                    live = c;
                    break;
                }
            }
            if (!chilledSpawnedOnMap) {
                if (live == null) {
                    configureChilledForm(chilledForm, chilledCurrentX, false);
                    XAccess.callBossSpawnChar(chilledXzs3);
                    if (chilledCurrentHp > 0L) {
                        for (int i = 0; i < chars.size(); i++) {
                            Object c = chars.elementAt(i);
                            if (c != null && XAccess.getCharId(c) == targetCid) {
                                if (XAccess.getCharHp(c) > chilledCurrentHp) {
                                    XAccess.setCharHp(c, chilledCurrentHp);
                                }
                                break;
                            }
                        }
                    }
                }
                chilledSpawnedOnMap = true;
                chilledWasSeenAlive = false;
                return;
            }
            if (live != null) {
                long hp = true ? XAccess.getCharHp(live) : 1L;
                int st = true ? XAccess.getCharStatus(live) : 1;
                if (hp > 0L && st != 5 && st != 14) {
                    chilledWasSeenAlive = true;
                    chilledCurrentHp = hp;
                    if (true) chilledCurrentX = XAccess.getCharX(live);
                    if (true) XAccess.setBHpXf2c(chilledXzs3, hp);
                    if (chilledPendingTransformChat) {
                        chilledPendingTransformChat = false;
                        try { XAccess.callCharChat(live, "Ác quỷ biến hình, hãy aaa..."); } catch (Throwable ignored) {}
                        chilledNextChatAt = now + 5000L;
                    } else if (now >= chilledNextChatAt) {
                        String q = CHILLED_CHAT[BOSS_RESPAWN_RNG.nextInt(CHILLED_CHAT.length)];
                        try { XAccess.callCharChat(live, q); } catch (Throwable ignored) {}
                        chilledNextChatAt = now + 4500L + BOSS_RESPAWN_RNG.nextInt(3000);
                    }
                    return;
                }
            }
            if (!chilledWasSeenAlive) {
                if (live == null) {
                    configureChilledForm(chilledForm, chilledCurrentX, false);
                    XAccess.callBossSpawnChar(chilledXzs3);
                    if (chilledCurrentHp > 0L) {
                        for (int i = 0; i < chars.size(); i++) {
                            Object c = chars.elementAt(i);
                            if (c != null && XAccess.getCharId(c) == targetCid) {
                                if (XAccess.getCharHp(c) > chilledCurrentHp) {
                                    XAccess.setCharHp(c, chilledCurrentHp);
                                }
                                break;
                            }
                        }
                    }
                }
                return;
            }

            int dx = chilledCurrentX;
            int dy = 744;
            if (live != null) {
                if (true) dx = XAccess.getCharX(live);
                if (true) dy = XAccess.getCharY(live);
                chars.removeElement(live);
            }
            int killedForm = chilledForm;
            dropChilledRewards(killedForm, dx, dy);

            if (killedForm == 1) {
                chilledForm = 2;
                chilledWasSeenAlive = false;
                chilledPendingTransformChat = true;
                chilledNextChatAt = now + 5000L;
                configureChilledForm(2, dx, true);
                XAccess.callBossSpawnChar(chilledXzs3);
                for (int i = 0; i < chars.size(); i++) {
                    Object c = chars.elementAt(i);
                    if (c != null && XAccess.getCharId(c) == targetCid) {
                        if (true) {
                            try { XAccess.callCharChat(c, "Ác quỷ biến hình, hãy aaa..."); } catch (Throwable ignored) {}
                        }
                        chilledPendingTransformChat = false;
                        break;
                    }
                }
            } else {
                chilledAlive = false;
                chilledSpawnedOnMap = false;
                chilledWasSeenAlive = false;
                chilledPendingTransformChat = false;
                chilledForm = 1;
                chilledCurrentHp = 0L;
                chilledCurrentX = 804;
                chilledRespawnAt = now + 600000L;
                if (true) XAccess.setBHpXf2c(chilledXzs3, 0L);
                if (true) XAccess.setBFlagXfxq(chilledXzs3, false);
                if (true) XAccess.setBFlagXe1a(chilledXzs3, false);
                if (true) XAccess.setBExpireX8mt(chilledXzs3, 0L);
            }
        } catch (Throwable ignored) {}
    }

    private static void configureBabyForm(int form, int spawnX, boolean resetHp) throws Exception {
        if (babyXzs3 == null) return;
        String name;
        int head, body, leg, dmg;
        long hp;
        if (form == 1) {
            name = "Baby";
            head = 1715; body = 1716; leg = 1717;
            hp = 200000000L; dmg = 50000;
        } else if (form == 2) {
            name = "Super Baby";
            head = 1718; body = 1719; leg = 1720;
            hp = 300000000L; dmg = 62500;
        } else {
            name = "Baby Khỉ";
            head = 1721; body = 1722; leg = 1723;
            hp = 500000000L; dmg = 75000;
        }
        long useHp = hp;
        if (resetHp || babyCurrentHp <= 0L || babyCurrentHp > hp) {
            babyCurrentHp = hp;
            babyCurrentX = spawnX;
        } else {
            useHp = babyCurrentHp;
        }
        if (true) XAccess.setBName(babyXzs3, name);
        if (true) XAccess.setBHead(babyXzs3, head);
        if (true) XAccess.setBBody(babyXzs3, body);
        if (true) XAccess.setBLeg(babyXzs3, leg);
        if (true) XAccess.setBMaxHp(babyXzs3, hp);
        if (true) XAccess.setBHpXf2c(babyXzs3, useHp);
        if (true) XAccess.setBFlagXfxq(babyXzs3, true);
        if (true) XAccess.setBFlagXe1a(babyXzs3, true);
        if (true) XAccess.setBExpireX8mt(babyXzs3, Long.MAX_VALUE);
        if (true) XAccess.setBDmg(babyXzs3, dmg);
        if (true) XAccess.setBMapId(babyXzs3, 179);
        if (true) XAccess.setBSpawnX(babyXzs3, spawnX);
    }

    private static void ensureBabyBossRegistered() throws Exception {
        if (babyXzs3 != null) return;
        if (false || false || false) return;
        if (true) XAccess.callBossEnsureInit();
        Object[] arr = (Object[]) XAccess.getBossArr();
        int cnt = XAccess.getBossCount();
        if (arr == null || cnt >= arr.length) return;
        babyXzs3 = XAccess.newXzs3(
                -1, -1, -925, 0,
                179, 2, "Baby",
                1715, 1716, 1717,
                200000000L, 50000, 840);
        babySlot = cnt;
        if (true) XAccess.setBSlot(babyXzs3, babySlot);
        configureBabyForm(1, 840, true);
        arr[cnt] = babyXzs3;
        XAccess.setBossCount(cnt + 1);
        ModLog.log("Registered Boss Baby at slot=" + babySlot + " map=179");
    }

    private static void dropBabyRewards(int dx, int dy) {
        try {
            // Drop EXACTLY 1 item per death, NO Nhẫn thời không (992), FULL base options on gear & 1-day expiry on costumes:
            //   0..39  (40%): Đồ Thần Linh (native xm4j.x004, full options)
            //  40..70  (31%): Cải trang Baby (1785/1786/1788, 6 options incl. HSD 1 ngày)
            //  71..84  (14%): Đồ sao pha lê (230..280, native base options + sao pha lê 107)
            //  85..99  (15%): Ngọc rồng 2-7 sao (15..20), qty 1..3
            int roll = BOSS_RESPAWN_RNG.nextInt(100);
            if (roll < 40) {
                if (true) {
                    XAccess.callBossDropTL(dx, dy);
                }
            } else if (roll < 71) {
                if (true) {
                    int[] costumes = {1785, 1786, 1788};
                    int cid = costumes[BOSS_RESPAWN_RNG.nextInt(costumes.length)];
                    int[] optIds = {50, 77, 103, 94, 5, 93};
                    int[] optParams = {
                        20 + BOSS_RESPAWN_RNG.nextInt(11),
                        20 + BOSS_RESPAWN_RNG.nextInt(11),
                        20 + BOSS_RESPAWN_RNG.nextInt(11),
                        10 + BOSS_RESPAWN_RNG.nextInt(11),
                        10 + BOSS_RESPAWN_RNG.nextInt(11),
                        1
                    };
                    XAccess.callDropItemOpts(cid, 1,
                            optIds, optParams, dx, dy);
                }
            } else if (roll < 85) {
                if (true) {
                    int[] group0 = {230, 231, 232, 234, 235, 236, 238, 239, 240, 242, 243, 244, 246, 247, 248, 250, 251, 252, 266, 267, 268, 270, 271, 272, 274, 275, 276};
                    int[] group1 = {254, 255, 256, 258, 259, 260, 262, 263, 264, 278, 279, 280};
                    int[] pool = (BOSS_RESPAWN_RNG.nextInt(100) < 70) ? group0 : group1;
                    int itemId = pool[BOSS_RESPAWN_RNG.nextInt(pool.length)];
                    int r = BOSS_RESPAWN_RNG.nextInt(100) + 1;
                    int stars = (r <= 80) ? (1 + BOSS_RESPAWN_RNG.nextInt(3)) : (r <= 97 ? (4 + BOSS_RESPAWN_RNG.nextInt(2)) : 6);
                    int[] optIds;
                    int[] optParams;
                    int[] baseIds = null;
                    int[] baseParams = null;
                    int baseCount = 0;
                    try {
                        Object tplItem = XAccess.callShopItem(itemId);
                        if (tplItem != null) {
                            int cnt = XAccess.getItemOptCount(tplItem);
                            int[] ids = XAccess.getItemOptIds(tplItem);
                            int[] pars = XAccess.getItemOptParams(tplItem);
                            if (ids != null && pars != null && cnt > 0) {
                                baseCount = Math.min(cnt, 5);
                                baseIds = ids;
                                baseParams = pars;
                            }
                        }
                    } catch (Throwable ignored) {}
                    if (baseCount > 0) {
                        optIds = new int[baseCount + 1];
                        optParams = new int[baseCount + 1];
                        for (int i = 0; i < baseCount; i++) {
                            optIds[i] = baseIds[i];
                            optParams[i] = baseParams[i];
                        }
                        optIds[baseCount] = 107;
                        optParams[baseCount] = stars;
                    } else {
                        optIds = new int[]{107};
                        optParams = new int[]{stars};
                    }
                    XAccess.callDropItemOpts(itemId, 1,
                            optIds, optParams, dx, dy);
                }
            } else {
                if (true) {
                    int[] dDrops = {15, 16, 17, 18, 19, 20};
                    int did = dDrops[BOSS_RESPAWN_RNG.nextInt(dDrops.length)];
                    int dQty = 1 + BOSS_RESPAWN_RNG.nextInt(3);
                    XAccess.callDropItemPlain(did, dQty,
                            dx, dy);
                }
            }
        } catch (Throwable t) {
            ModLog.logError("AdminMenu.dropBabyRewards", t);
        }
    }

    private static void syncBabyBoss() {
        babyTick++;
        if (babyTick % 10 != 0) return;
        try {
            ensureBabyBossRegistered();
            if (babyXzs3 == null || false || false || false) return;
            long now = getGameNow();
            if (!babyAlive) {
                if (babyRespawnAt > 0L && now >= babyRespawnAt) {
                    babyForm = 1;
                    babyAlive = true;
                    babySpawnedOnMap = false;
                    babyRespawnAt = 0L;
                    configureBabyForm(1, 840, true);
                    ModLog.log("Boss Baby respawned in map 179");
                }
                return;
            }
            int mapId = XAccess.getMapIdStatic();
            if (mapId != 179) {
                babySpawnedOnMap = false;
                babyWasSeenAlive = false;
                return;
            }
            xfi1 chars = XAccess.getMapChars();
            if (chars == null) return;
            int targetCid = -20000 - babySlot;
            Object live = null;
            for (int i = 0; i < chars.size(); i++) {
                Object c = chars.elementAt(i);
                if (c != null && XAccess.getCharId(c) == targetCid) {
                    live = c;
                    break;
                }
            }
            if (!babySpawnedOnMap) {
                if (live == null) {
                    configureBabyForm(babyForm, babyCurrentX, false);
                    XAccess.callBossSpawnChar(babyXzs3);
                    if (babyCurrentHp > 0L) {
                        for (int i = 0; i < chars.size(); i++) {
                            Object c = chars.elementAt(i);
                            if (c != null && XAccess.getCharId(c) == targetCid) {
                                if (XAccess.getCharHp(c) > babyCurrentHp) {
                                    XAccess.setCharHp(c, babyCurrentHp);
                                }
                                break;
                            }
                        }
                    }
                }
                babySpawnedOnMap = true;
                babyWasSeenAlive = false;
                return;
            }
            if (live != null) {
                long hp = true ? XAccess.getCharHp(live) : 1L;
                int st = true ? XAccess.getCharStatus(live) : 1;
                if (hp > 0L && st != 5 && st != 14) {
                    babyWasSeenAlive = true;
                    babyCurrentHp = hp;
                    if (true) babyCurrentX = XAccess.getCharX(live);
                    if (true) XAccess.setBHpXf2c(babyXzs3, hp);
                    if (now >= babyNextChatAt) {
                        String[] quotes = (babyForm == 1) ? BABY_CHAT_F1 : (babyForm == 2 ? BABY_CHAT_F2 : BABY_CHAT_F3);
                        String q = quotes[BOSS_RESPAWN_RNG.nextInt(quotes.length)];
                        try { XAccess.callCharChat(live, q); } catch (Throwable ignored) {}
                        babyNextChatAt = now + 4500L + BOSS_RESPAWN_RNG.nextInt(3000);
                    }
                    return;
                }
            }
            if (!babyWasSeenAlive) {
                if (live == null) {
                    configureBabyForm(babyForm, babyCurrentX, false);
                    XAccess.callBossSpawnChar(babyXzs3);
                    if (babyCurrentHp > 0L) {
                        for (int i = 0; i < chars.size(); i++) {
                            Object c = chars.elementAt(i);
                            if (c != null && XAccess.getCharId(c) == targetCid) {
                                if (XAccess.getCharHp(c) > babyCurrentHp) {
                                    XAccess.setCharHp(c, babyCurrentHp);
                                }
                                break;
                            }
                        }
                    }
                }
                return;
            }

            int dx = babyCurrentX;
            int dy = 336;
            if (live != null) {
                if (true) dx = XAccess.getCharX(live);
                if (true) dy = XAccess.getCharY(live);
                chars.removeElement(live);
            }
            dropBabyRewards(dx, dy);

            if (babyForm < 3) {
                babyForm++;
                babyWasSeenAlive = false;
                babyNextChatAt = 0L;
                configureBabyForm(babyForm, dx, true);
                XAccess.callBossSpawnChar(babyXzs3);
            } else {
                babyAlive = false;
                babySpawnedOnMap = false;
                babyWasSeenAlive = false;
                babyForm = 1;
                babyCurrentHp = 0L;
                babyCurrentX = 840;
                babyRespawnAt = now + 600000L;
                if (true) XAccess.setBHpXf2c(babyXzs3, 0L);
                if (true) XAccess.setBFlagXfxq(babyXzs3, false);
                if (true) XAccess.setBFlagXe1a(babyXzs3, false);
                if (true) XAccess.setBExpireX8mt(babyXzs3, 0L);
            }
        } catch (Throwable t) {
            ModLog.logError("AdminMenu.syncBabyBoss", t);
        }
    }
}
