package mod;

import android.content.Context;
import android.content.SharedPreferences;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.HashMap;
import java.util.Locale;
import java.util.Vector;
import x.x5j3;
import x.xab6;
import x.xav5;
import x.xfi1;
import x.xvdb;

public final class AdminMenu {
    private static final String PREFS_NAME = "nro_mod_prefs";
    private static final String PREF_CHEAT_UNLOCKED = "cheat_unlocked";
    private static final String PREF_DHVT_LAST_REG = "dhvt_last_reg_ms";
    private static final long DHVT_COOLDOWN_MS = 3600000L;
    private static boolean cheatUnlockedFallback = false;
    private static long dhvtLastRegFallback = 0L;
    private static Method mShowDialog;
    private static Method mCloseDialog;

    private static final String CHEAT_MENU_TAG = "offline cheat";
    private static final String ADMIN_LABEL = "Admin";
    private static final String BOSS_TITLE = "Boss";
    private static final String MINI_BOSS_TITLE_PREFIX = "Mini Boss";
    private static final int ALL_MINI_BOSS = -2;
    private static final int BOSS_ID_OFFSET = 100000;
    private static final String TIME_START = new SimpleDateFormat("HH:mm:ss dd/MM/yyyy", Locale.US).format(new Date());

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

    private static boolean resolved = false;
    private static final HashMap<Integer, BossTarget> bossTargets = new HashMap<Integer, BossTarget>();
    private static final HashMap<Integer, String> botNameMap = new HashMap<Integer, String>();
    private static int botNameTick = 0;
    private static int botNameLogged = 0;
    private static final ArrayList<xav5> tnsmCmds = new ArrayList<xav5>();
    private static final ArrayList<xav5> taskCmds = new ArrayList<xav5>();
    private static final ArrayList<xav5> bossCheatCmds = new ArrayList<xav5>();
    private static final ArrayList<xav5> miscCmds = new ArrayList<xav5>();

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
    private static final int CAKE_DURATION_MS = 2700000; // 45 minutes
    private static Field fPlayerMaxKi;       // Lx/x7cd;.x4f0:I
    private static Field fMyCharMaxKi;       // Lx/xyhq;.x4qd:J
    private static int cakeAppliedId = -1;
    private static int cakeExpectedHp = -1;
    private static int cakeExpectedKi = -1;
    private static int cakeExpectedDmg = -1;
    private static Field fKyGuiBuffArr;      // Lx/xb73;.x1oh:[I
    private static Field fKyGuiListings;     // Lx/xb73;.x3u4:[Lx/xns7;
    private static Class<?> cXns7;
    private static Field fXns7Item;          // Lx/xns7;.x3u4:Lx/xe73;
    private static Field fXns7Id;            // Lx/xns7;.x3u4:I
    private static Method mMakeKyGuiBuff;    // Lx/xb73;.x3u4:(IIIJ)Lx/xns7;
    private static Method mKyGuiBuffPrice;   // Lx/x6wb;.x3u4:(I)J
    private static int kyGuiSyncTick = 0;

    // Lý Tiểu Nương (NPC 54, map 5 Đảo Kamê) state
    private static int ltnTick = 0;
    private static long ltnBetGold = 10000000L;
    private static int ltnRepeatCount = 0;
    private static int ltnLastChoice = -1;
    private static final java.util.Random ltnRng = new java.util.Random();

    // Whis & Tori Bot: 1 Thiên Sứ item (1048..1062) unlocks crafting & upgrade stones
    private static int thienSuTick = 0;
    private static Field fPlayerBody;       // Lx/x7cd;.xyhq:[Lx/xe73;
    private static Field fPlayerUnlockMask; // Lx/x7cd;.x102:I

    // Recalc final myChar stats with Cuồng Nộ / Biến Khỉ / Bổ Huyết / Bổ Khí multipliers
    private static Method mSyncMyCharStats; // Lx/xzdk;.x5e6:()V

    // Chat quick-teleport m<mapId> (e.g. m5 -> Đảo Kamê, m10 -> Map 10, all maps)
    private static Method mGetChatTf;       // Lx/x36u;.x3u4:()Lx/x36u;
    private static Field fChatTfShow;       // Lx/x36u;.x3u4:Z
    private static volatile int pendingTpMapId = -1;

    // Native Focus Boss button directly below Pea (Đậu Thần) button
    private static Field fTouchAnalog;      // Lx/x1at;.x43l:I
    private static Field fPeaX;             // Lx/x1at;.x4j7:I
    private static Field fPeaY;             // Lx/x1at;.x5x9:I
    private static Field fBtnImgNormal;     // Lx/x1at;.x43l:Ljavax/microedition/lcdui/Image;
    private static Field fBtnImgFocus;      // Lx/x1at;.xhyo:Ljavax/microedition/lcdui/Image;
    private static Field fGameW;            // Lx/xjcx;.x652:I
    private static Field fGameH;            // Lx/xjcx;.xaqf:I
    private static Field fPx;               // Lx/xjcx;.xvkd:I
    private static Field fPy;               // Lx/xjcx;.xyhq:I
    private static Field fPtrRelease;       // Lx/xjcx;.x652:Z
    private static Field fPtrClick;         // Lx/xjcx;.xv4z:Z
    private static Field fPtrDown;          // Lx/xjcx;.xmrf:Z
    private static Field fZoomLevel;        // Lx/xrin;.x3u4:I
    private static Field fCharFocus;        // Lx/xyhq;.x3u4:Lx/xyhq;
    private static Field fMobFocus;         // Lx/xyhq;.x3u4:Lx/x9io;
    private static Field fNpcFocus;         // Lx/xyhq;.x3u4:Lx/xkb0;
    private static Field fCharManualFocus;  // Lx/xyhq;.x4j7:Z (static)
    private static Field fCharFocusLockUntil; // Lx/xyhq;.xira:J (instance)
    private static Method mCharFocusManual; // Lx/xyhq;.x3u4:(Ljava/lang/Object;)V
    private static Method mSysTime;         // Lx/xi3g;.x3u4:()J
    private static Method mIsPtrHoldIn;     // Lx/x1at;.x3u4:(IIII)Z
    private static Method mXrinDrawImg;     // Lx/xrin;.x3u4:(Ljavax/microedition/lcdui/Image;III)V
    private static Method mCreateRGBImage;  // Ljavax/microedition/lcdui/Image;.createRGBImage:([IIIZ)Ljavax/microedition/lcdui/Image;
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

    // GameCanvas (x.xjcx)
    private static Field fMenu;           // Lx/xjcx;.x3u4:Lx/xvdb;
    private static Field fPanel;          // Lx/xjcx;.x3u4:Lx/x9jw;
    private static Field fCurrScr;        // Lx/xjcx;.x3u4:Lx/xqfu;

    // Menu (x.xvdb)
    private static Field fMenuItems;      // Lx/xvdb;.x3u4:Lx/xfi1;
    private static Field fMenuShow;       // Lx/xvdb;.x3u4:Z
    private static Field fMenuY;          // Lx/xvdb;.xyhq:I
    private static Field fMenuTemY;       // Lx/xvdb;.x3u4:[I
    private static Field fMenuX;          // Lx/xvdb;.xvkd:I
    private static Method mMenuShowAt;    // Lx/xvdb;.x3u4:(Lx/xfi1;II)V
    private static Field fVecName;        // Lx/xfi1;.x3u4:Ljava/lang/String;

    // Command (x.xav5)
    private static Field fCmdCaption;     // Lx/xav5;.x3u4:Ljava/lang/String;
    private static Field fCmdSubCaption;  // Lx/xav5;.x3u4:[Ljava/lang/String;
    private static Field fCmdListener;    // Lx/xav5;.x3u4:Lx/x5j3;
    private static Field fCmdId;          // Lx/xav5;.x3u4:I
    private static Field fCmdObj;         // Lx/xav5;.x3u4:Ljava/lang/Object;

    // Panel (x.x9jw)
    private static Field fPanelTopVec;    // Lx/x9jw;.x1oh:Lx/xfi1;
    private static Field fPanelTitle;     // Lx/x9jw;.x3u4:Ljava/lang/String;
    private static Field fPanelIsShow;    // Lx/x9jw;.x3u4:Z
    private static Field fPanelPopup;     // Lx/x9jw;.x3u4:Lx/x004;
    private static Field fPanelTabNames;  // Lx/x9jw;.xvkd:[[Ljava/lang/String;
    private static Field fPanelAllTabs;   // Lx/x9jw;.x3u4:[[[Ljava/lang/String;
    private static Method mPanelSetTop;   // Lx/x9jw;.x3u4:(B)V
    private static Method mPanelSetType;  // Lx/x9jw;.x3u4:(I)V
    private static Method mPanelShow;     // Lx/x9jw;.xira:()V
    private static Method mPanelHide;     // Lx/x9jw;.x5e6:()V

    // Native Shop (x.xzri, x.xo5j, x.x5x9, x.xuq7)
    private static Field fShopId;         // Lx/xzri;.xvkd:I
    private static Method mOpenShopBg;    // Lx/xzri;.x004:(I)V
    private static Class<?> cXo5j;
    private static Class<?> cX5x9Arr;
    private static Field fXo5jTpl;        // Lx/xo5j;.x3u4:Lx/xkok;
    private static Field fXo5jGold;       // Lx/xo5j;.x1oh:I
    private static Field fXo5jGem;        // Lx/xo5j;.x652:I
    private static Field fXo5jOpts;       // Lx/xo5j;.x3u4:[Lx/x5x9;
    private static Field fMyCharShop;     // Lx/xyhq;.x3u4:[[Lx/xo5j;
    private static Field fMyCharItemTime; // Lx/xyhq;.x3u4:Ljava/util/Vector;
    private static Field fPlayerMaxHp;    // Lx/x7cd;.x99k:I
    private static Field fPlayerDmg;      // Lx/x7cd;.xira:I
    private static Field fPlayerCrit;     // Lx/x7cd;.x5y7:I
    private static Field fMyCharMaxHp;    // Lx/xyhq;.x004:I
    private static Field fMyCharDmg;      // Lx/xyhq;.xz82:I
    private static Field fMyCharCrit;     // Lx/xyhq;.xira:I
    private static int osinAppliedMealId = -1;
    private static int osinLastBaseHp = -1;
    private static int osinLastBaseDmg = -1;
    private static int osinLastBaseCrit = -1;
    private static int osinExpectedHp = -1;
    private static int osinExpectedDmg = -1;
    private static int osinExpectedCrit = -1;
    private static Field fItemTplId;      // Lx/xkok;.x3u4:S
    private static Field fItemTplIcon;    // Lx/xkok;.xvkd:S
    private static Method mSetBuffTimer;  // Lx/x6gh;.x4qd:(Lx/x7cd;II)V
    private static Field fBuffIds;        // Lx/x7cd;.x5p9:[I
    private static Field fBuffStarts;     // Lx/x7cd;.x9xs:[J
    private static Field fBuffDurs;       // Lx/x7cd;.xmrf:[I
    private static Method mFindItemTime;  // Lx/xuq7;.x3u4:(I)Lx/xuq7;
    private static Constructor<?> ctorItemTime; // Lx/xuq7;.<init>(SI)V
    private static Method mGameClock;     // Lx/x92o;.x3u4:()J

    // ChatPopup (x.x004) + Effect2 (x.xm3y) + Char (x.xyhq) + Npc (x.xkb0)
    private static Method mAddPopup;      // Lx/x004;.x3u4:(Ljava/lang/String;ILx/xkb0;)Lx/x004;
    private static Field fCurrPopup;      // Lx/x004;.x3u4:Lx/x004;
    private static Field fServerPopup;    // Lx/x004;.xvkd:Lx/x004;
    private static Field fEff2V;          // Lx/xm3y;.xvkd:Lx/xfi1;
    private static Field fEff2A;          // Lx/xm3y;.x004:Lx/xfi1;
    private static Field fCharPopup;      // Lx/xyhq;.x3u4:Lx/x004;
    private static Constructor<?> ctorNpc;// Lx/xkb0;.<init>(IIIIII)V
    private static Object dummyNpc;
    private static Object activeAdminPopup;

    // TopInfo (x.xorn)
    // Verified against xorn.java & x9jw.java:4556,6623,6627,8834-8836:
    //   x3u4:I = head, xvkd:I = headIcon (-1 to draw part), xvkd:S = body, x3u4:S = leg
    private static Class<?> cXorn;
    private static Field fTopRank;        // x004:I
    private static Field fTopId;          // xyhq:I
    private static Field fTopHead;        // x3u4:I
    private static Field fTopHeadIcon;    // xvkd:I
    private static Field fTopBody;        // xvkd:S
    private static Field fTopLeg;         // x3u4:S
    private static Field fTopName;        // x3u4:Ljava/lang/String;
    private static Field fTopInfo;        // xvkd:Ljava/lang/String;
    private static Field fTopInfo2;       // xyhq:Ljava/lang/String;

    // GameScr parts (x.x1at, x.xzkv)
    private static Field fParts;          // Lx/x1at;.x3u4:[Lx/xzkv;
    private static Field fPartPi;         // Lx/xzkv;.x3u4:[Lx/xn01;
    private static Field fGameScr;        // Lx/x1at;.x3u4:Lx/x1at;
    private static Method mSwitchToMe;    // Lx/x1at;.x3u4:()V

    // Player / Save (x.x15f, x.x7cd)
    private static Method mGetSave;       // Lx/x15f;.x3u4:()Lx/x15f;
    private static Method mSaveNow;       // Lx/x15f;.xyhq:()V
    private static Field fSavePlayer;     // Lx/x15f;.x3u4:Lx/x7cd;
    private static Field fPlayerBag;      // Lx/x7cd;.x004:[Lx/xe73;
    private static Field fPlayerHasPet;   // Lx/x7cd;.x5p9:Z
    private static Field fPlayerFusion;   // Lx/x7cd;.x38g:B
    private static Field fPlayerGender;   // Lx/x7cd;.x9xs:B
    private static Field fPlayerGold;     // Lx/x7cd;.x3u4:J
    private static Field fPlayerGem;      // Lx/x7cd;.x4qd:I
    private static Field fPetBody;        // Lx/x7cd;.x3u4:[Lx/xe73;
    private static Field fPetBag;         // Lx/x7cd;.xvkd:[Lx/xe73;
    private static Method mGetMyChar;     // Lx/xyhq;.x3u4:()Lx/xyhq;
    private static Field fMyPet;          // Lx/xyhq;.xyhq:Lx/xyhq;
    private static Method mFmtGem;        // Lx/xi3g;.x3u4:(J)Ljava/lang/String;
    private static Field fMyCharGold;     // Lx/xyhq;.x102:J
    private static Field fMyCharGoldStr;  // Lx/xyhq;.x3u4:Ljava/lang/String;
    private static Field fMyCharGem;      // Lx/xyhq;.xrzw:I
    private static Field fMyCharGemStr;   // Lx/xyhq;.xvkd:Ljava/lang/String;

    // Item creation & bag helpers (x.xe73, x.xkj0, x.x6gh, x.xs7o, x.xkok, x.xzri)
    private static Method mCreateItem;    // Lx/xe73;.x3u4:(IIII)Lx/xe73;
    private static Method mItemIsNull;    // Lx/xe73;.x3u4:()Z
    private static Method mItemAddOpt;    // Lx/xe73;.x3u4:(II)V
    private static Field fItemQty;        // Lx/xe73;.xvkd:I
    private static Method mFindSlot;      // Lx/xkj0;.x3u4:([Lx/xe73;Lx/xe73;)I
    private static Method mSyncBag;       // Lx/x6gh;.x3u4:(Lx/x7cd;Z)V
    private static Method mItemTemplate;  // Lx/xs7o;.x3u4:(S)Lx/xkok;
    private static Field fItemTplName;    // Lx/xkok;.x3u4:Ljava/lang/String;
    private static Method mShopItem;      // Lx/xzri;.xvkd:(I)Lx/xe73;

    // ClientInput dialog (x.xy1y, x.xj8y)
    private static Method mGetInput;      // Lx/xy1y;.x3u4:()Lx/xy1y;
    private static Method mShowInput;     // Lx/xy1y;.x3u4:(ILjava/lang/String;)V
    private static Field fInputFields;    // Lx/xy1y;.x3u4:[Lx/xj8y;
    private static Field fInputOk;        // Lx/xqfu;.x004:Lx/xav5;
    private static Field fInputCancel;    // Lx/xqfu;.xyhq:Lx/xav5;
    private static Field fTfName;         // Lx/xj8y;.xvkd:Ljava/lang/String;
    private static Method mTfGetText;     // Lx/xj8y;.x3u4:()Ljava/lang/String;
    private static Method mTfSetText;     // Lx/xj8y;.x3u4:(Ljava/lang/String;)V
    private static Method mTfSetType;     // Lx/xj8y;.xvkd:(I)V
    private static Method mTfSetMax;      // Lx/xj8y;.x3u4:(I)V

    // Pet helper (x.xg8h)
    private static Method mCreatePet;     // Lx/xg8h;.xvkd:()V
    private static Method mCreatePetType; // Lx/xg8h;.x3u4:(Lx/x7cd;BB)V

    // Boss manager (x.xm4j, x.xzs3, x.xyhq)
    private static Method mBossEnsureInit;// Lx/xm4j;.xt2k:()V
    private static Method mBossCanSpawn;  // Lx/xm4j;.x3u4:(Lx/xzs3;Lx/x7cd;I)Z
    private static Method mBossLiveChar;  // Lx/xm4j;.x4qd:(I)Lx/xyhq;
    private static Field fBossArr;        // Lx/xm4j;.x3u4:[Lx/xzs3;
    private static Field fBossCount;      // Lx/xm4j;.x7p7:I
    private static Field fBossBlackHp;    // Lx/xm4j;.xjjj:J
    private static Field fBossGroups;     // Lx/xm4j;.x3u4:[Lx/xv8p;
    private static Field fGroupId;        // Lx/xv8p;.x3u4:I
    private static Field fGroupActive;    // Lx/xv8p;.x3u4:Z
    private static Field fGroupIsTest;    // Lx/xv8p;.xvkd:Z
    private static Field fGroupDespawnTs; // Lx/xv8p;.xvkd:J
    private static Method mSpawnBossGroup;// Lx/xm4j;.x3u4:(Lx/xv8p;)Z
    private static Field fPlayerDailyBoss;// Lx/x7cd;.xxx5:I
    private static boolean[] wasGroupActive;
    private static long[] groupSpawnAt;
    private static int bossRespawnTick = 0;
    private static final java.util.Random BOSS_RESPAWN_RNG = new java.util.Random();

    private static Field fBSlot;          // Lx/xzs3;.x3u4:I
    private static Field fBTplId;         // Lx/xzs3;.x004:I
    private static Field fBName;          // Lx/xzs3;.x3u4:Ljava/lang/String;
    private static Field fBHead;          // Lx/xzs3;.x1oh:I
    private static Field fBBody;          // Lx/xzs3;.xv4z:I
    private static Field fBLeg;           // Lx/xzs3;.x652:I
    private static Field fBMapId;         // Lx/xzs3;.xz82:I
    private static Field fBSpawnX;        // Lx/xzs3;.x102:I
    private static Field fBCurrX;         // Lx/xzs3;.x9oi:I
    private static Field fBCurrY;         // Lx/xzs3;.xkmf:I
    private static Field fBMaxHp;         // Lx/xzs3;.x3u4:J
    private static Field fBDmg;           // Lx/xzs3;.xaqf:I

    // Boss Baby (Map 179 - Phòng thí nghiệm Myuu, 3 forms: 200M / 300M / 500M HP, +30% drops)
    private static Constructor<?> ctorXzs3;
    private static Method mBossSpawnChar;   // Lx/xm4j;.xa7i:(Lx/xzs3;)V
    private static Method mBossDropTL;      // Lx/xm4j;.x004:(II)V
    private static Method mDropItemPlain;   // Lx/x4jp;.x3u4:(IIII)I
    private static Method mDropItemOpts;    // Lx/x4jp;.x3u4:(II[I[III)I
    private static Method mCharChat;        // Lx/xyhq;.x3u4:(Ljava/lang/String;)V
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
    private static long babyRespawnAt = 0L;
    private static Field fBFlagXe1a;      // Lx/xzs3;.xe1a:Z
    private static Field fBExpireX8mt;    // Lx/xzs3;.x8mt:J
    private static boolean babyWasSeenAlive = false;
    private static int babyTick = 0;
    private static long babyCurrentHp = 0L;
    private static int babyCurrentX = 840;

    // Per-family boolean flags & HP fields on x.xzs3 (verified against xm4j.java:31441-31469)
    private static Field fBFlagXfxq, fBHpXf2c;
    private static Field fBFlagX1uf, fBHpXku6;
    private static Field fBFlagX1dy, fBHpXuhh;
    private static Field fBFlagXrzw, fBFlagXku6, fBHpXv43;
    private static Field fBFlagXuhh, fBHpXfi1;
    private static Field fBFlagX4j7, fBHpXeul;
    private static Field fBFlagX5x9, fBHpX9oi;
    private static Field fBFlagXv43, fBHpX7p7; // Fide
    private static Field fBFlagXh52, fBFlagXma4, fBHpXwro; // Android
    private static Field fBFlagXss0; // Black Goku (static xm4j.xjjj)
    private static Field fBFlagXpwz, fBHpX8g2; // Xen
    private static Field fBFlagXqdt, fBHpXi3g; // Cumber
    private static Field fBFlagXm61, fBFlagXfi1, fBHpXjjh; // Cooler / Frost
    private static Field fBFlagXaqf, fBHpX652;

    // Live Char fields (x.xyhq)
    private static Field fCharHp;         // Lx/xyhq;.xyhq:J
    private static Field fCharMaxHp;      // Lx/xyhq;.x004:J
    private static Field fCharStatus;     // Lx/xyhq;.x1oh:I
    private static Field fCharActive;     // Lx/xyhq;.x4qd:Z
    private static Field fCharX;          // Lx/xyhq;.xvkd:I
    private static Field fCharY;          // Lx/xyhq;.xyhq:I
    private static Field fCharId;         // Lx/xyhq;.x652:I
    private static Field fCharName;       // Lx/xyhq;.x004:Ljava/lang/String;

    // Bot manager (x.xle6, x.x6we) & map chars (x.x1at)
    private static Field fBotArr;         // Lx/xle6;.x3u4:[Lx/x6we;
    private static Field fBotCount;       // Lx/xle6;.x3u4:I
    private static Field fBotId;          // Lx/x6we;.x3u4:I
    private static Field fBotName;        // Lx/x6we;.x3u4:Ljava/lang/String;
    private static Field fMapChars;       // Lx/x1at;.x004:Lx/xfi1;
    private static Field fMapNpcs;        // Lx/x1at;.x9xs:Lx/xfi1;
    private static Field fMapIdStatic;    // Lx/x2qg;.xz82:I
    private static Field fNpcTplObj;      // Lx/xkb0;.x3u4:Lx/x5p9;
    private static Field fNpcTplId;       // Lx/x5p9;.x3u4:I

    // Map name (x.xk3w) & Teleport (x.x6uu)
    private static Method mMapInfo;       // Lx/xk3w;.x3u4:(I)[Ljava/lang/String;
    private static Method mTeleport;      // Lx/x6uu;.x3u4:(III)Z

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
        @Override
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
        @Override
        public void x3u4(int id, Object p) {
            clearPanelPopup();
            teleportToBoss(id);
        }
    };

    private static final x5j3 OSIN_BUY_LISTENER = new x5j3() {
        @Override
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
        @Override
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
        @Override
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
        @Override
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
        @Override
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

    private static Field findField(Class<?> cls, String name, Class<?> type, boolean isStatic) {
        for (Field f : cls.getDeclaredFields()) {
            if (name.equals(f.getName()) && f.getType() == type && Modifier.isStatic(f.getModifiers()) == isStatic) {
                f.setAccessible(true);
                return f;
            }
        }
        return null;
    }

    private static Method findMethod(Class<?> cls, String name, Class<?> ret, boolean isStatic, Class<?>... params) {
        for (Method m : cls.getDeclaredMethods()) {
            if (!name.equals(m.getName()) || m.getReturnType() != ret || Modifier.isStatic(m.getModifiers()) != isStatic) {
                continue;
            }
            Class<?>[] pt = m.getParameterTypes();
            if (pt.length != params.length) continue;
            boolean ok = true;
            for (int i = 0; i < pt.length; i++) {
                if (pt[i] != params[i]) {
                    ok = false;
                    break;
                }
            }
            if (ok) {
                m.setAccessible(true);
                return m;
            }
        }
        return null;
    }

    private static void resolve() {
        if (resolved) return;
        resolved = true;
        try {
            ClassLoader cl = AdminMenu.class.getClassLoader();
            Class<?> cXjcx = Class.forName("x.xjcx", false, cl);
            Class<?> cXvdb = Class.forName("x.xvdb", false, cl);
            Class<?> cXav5 = Class.forName("x.xav5", false, cl);
            Class<?> cX9jw = Class.forName("x.x9jw", false, cl);
            Class<?> cXqfu = Class.forName("x.xqfu", false, cl);
            Class<?> cXfi1 = Class.forName("x.xfi1", false, cl);
            Class<?> cX1at = Class.forName("x.x1at", false, cl);
            Class<?> cXzkv = Class.forName("x.xzkv", false, cl);
            Class<?> cXzkvArr = Class.forName("[Lx.xzkv;", false, cl);
            Class<?> cXn01Arr = Class.forName("[Lx.xn01;", false, cl);
            Class<?> cX15f = Class.forName("x.x15f", false, cl);
            Class<?> cX7cd = Class.forName("x.x7cd", false, cl);
            Class<?> cXe73 = Class.forName("x.xe73", false, cl);
            Class<?> cXe73Arr = Class.forName("[Lx.xe73;", false, cl);
            Class<?> cXkj0 = Class.forName("x.xkj0", false, cl);
            Class<?> cX6gh = Class.forName("x.x6gh", false, cl);
            Class<?> cXs7o = Class.forName("x.xs7o", false, cl);
            Class<?> cXkok = Class.forName("x.xkok", false, cl);
            Class<?> cXzri = Class.forName("x.xzri", false, cl);
            Class<?> cXy1y = Class.forName("x.xy1y", false, cl);
            Class<?> cXj8y = Class.forName("x.xj8y", false, cl);
            Class<?> cXj8yArr = Class.forName("[Lx.xj8y;", false, cl);
            Class<?> cXg8h = Class.forName("x.xg8h", false, cl);
            Class<?> cXm4j = Class.forName("x.xm4j", false, cl);
            Class<?> cXzs3 = Class.forName("x.xzs3", false, cl);
            Class<?> cXzs3Arr = Class.forName("[Lx.xzs3;", false, cl);
            Class<?> cXk3w = Class.forName("x.xk3w", false, cl);
            Class<?> cX6uu = Class.forName("x.x6uu", false, cl);
            Class<?> cX004 = Class.forName("x.x004", false, cl);
            Class<?> cXm3y = Class.forName("x.xm3y", false, cl);
            Class<?> cXyhq = Class.forName("x.xyhq", false, cl);
            Class<?> cXkb0 = Class.forName("x.xkb0", false, cl);
            cXorn = Class.forName("x.xorn", false, cl);

            fMenu = findField(cXjcx, "x3u4", cXvdb, true);
            fPanel = findField(cXjcx, "x3u4", cX9jw, true);
            fCurrScr = findField(cXjcx, "x3u4", cXqfu, true);
            mShowDialog = findMethod(cXjcx, "x3u4", void.class, true, String.class, cXav5, cXav5);
            mCloseDialog = findMethod(cXjcx, "x9xs", void.class, true);

            fMenuItems = findField(cXvdb, "x3u4", cXfi1, false);
            fMenuShow = findField(cXvdb, "x3u4", boolean.class, false);
            fMenuY = findField(cXvdb, "xyhq", int.class, false);
            fMenuX = findField(cXvdb, "xvkd", int.class, false);
            fMenuTemY = findField(cXvdb, "x3u4", int[].class, true);
            mMenuShowAt = findMethod(cXvdb, "x3u4", void.class, false, cXfi1, int.class, int.class);
            fVecName = findField(cXfi1, "x3u4", String.class, false);

            fCmdCaption = findField(cXav5, "x3u4", String.class, false);
            fCmdSubCaption = findField(cXav5, "x3u4", String[].class, false);
            fCmdListener = findField(cXav5, "x3u4", x5j3.class, false);
            fCmdId = findField(cXav5, "x3u4", int.class, false);
            fCmdObj = findField(cXav5, "x3u4", Object.class, false);

            fPanelTopVec = findField(cX9jw, "x1oh", cXfi1, false);
            fPanelTitle = findField(cX9jw, "x3u4", String.class, false);
            fPanelIsShow = findField(cX9jw, "x3u4", boolean.class, false);
            fPanelPopup = findField(cX9jw, "x3u4", cX004, false);
            fPanelTabNames = findField(cX9jw, "xvkd", String[][].class, false);
            fPanelAllTabs = findField(cX9jw, "x3u4", String[][][].class, false);
            mPanelSetTop = findMethod(cX9jw, "x3u4", void.class, false, byte.class);
            mPanelSetType = findMethod(cX9jw, "x3u4", void.class, false, int.class);
            mPanelShow = findMethod(cX9jw, "xira", void.class, false);
            mPanelHide = findMethod(cX9jw, "x5e6", void.class, false);

            try {
                cXo5j = Class.forName("x.xo5j", false, cl);
                Class<?> cXo5jArr2 = Class.forName("[[Lx.xo5j;", false, cl);
                cX5x9Arr = Class.forName("[Lx.x5x9;", false, cl);
                Class<?> cXuq7 = Class.forName("x.xuq7", false, cl);
                fShopId = findField(cXzri, "xvkd", int.class, true);
                mOpenShopBg = findMethod(cXzri, "x004", void.class, true, int.class);
                fXo5jTpl = findField(cXo5j, "x3u4", cXkok, false);
                fXo5jGold = findField(cXo5j, "x1oh", int.class, false);
                fXo5jGem = findField(cXo5j, "x652", int.class, false);
                fXo5jOpts = findField(cXo5j, "x3u4", cX5x9Arr, false);
                fMyCharShop = findField(cXyhq, "x3u4", cXo5jArr2, false);
                fMyCharItemTime = findField(cXyhq, "x3u4", Vector.class, true);
                fPlayerMaxHp = findField(cX7cd, "x99k", int.class, false);
                fPlayerMaxKi = findField(cX7cd, "x4f0", int.class, false);
                fPlayerDmg = findField(cX7cd, "xira", int.class, false);
                fPlayerCrit = findField(cX7cd, "x5y7", int.class, false);
                fMyCharMaxHp = findField(cXyhq, "x004", long.class, false);
                fMyCharMaxKi = findField(cXyhq, "x4qd", long.class, false);
                fMyCharDmg = findField(cXyhq, "xz82", long.class, false);
                fMyPet = findField(cXyhq, "xyhq", cXyhq, true);
                fMyCharCrit = findField(cXyhq, "xira", int.class, false);
                fItemTplId = findField(cXkok, "x3u4", short.class, false);
                fItemTplIcon = findField(cXkok, "xvkd", short.class, false);
                mSetBuffTimer = findMethod(cX6gh, "x4qd", void.class, true, cX7cd, int.class, int.class);
                fBuffIds = findField(cX7cd, "x5p9", int[].class, false);
                fBuffStarts = findField(cX7cd, "x9xs", long[].class, false);
                fBuffDurs = findField(cX7cd, "xmrf", int[].class, false);
                mFindItemTime = findMethod(cXuq7, "x3u4", cXuq7, true, int.class);
                ctorItemTime = cXuq7.getDeclaredConstructor(short.class, int.class);
                ctorItemTime.setAccessible(true);
                Class<?> cX92o = Class.forName("x.x92o", false, cl);
                mGameClock = findMethod(cX92o, "x3u4", long.class, true);
            } catch (Throwable t) {
                ModLog.logError("AdminMenu.resolveShop", t);
            }

            mAddPopup = findMethod(cX004, "x3u4", cX004, true, String.class, int.class, cXkb0);
            fCurrPopup = findField(cX004, "x3u4", cX004, true);
            fServerPopup = findField(cX004, "xvkd", cX004, true);
            fEff2V = findField(cXm3y, "xvkd", cXfi1, true);
            fEff2A = findField(cXm3y, "x004", cXfi1, true);
            fCharPopup = findField(cXyhq, "x3u4", cX004, true);
            try {
                ctorNpc = cXkb0.getDeclaredConstructor(int.class, int.class, int.class, int.class, int.class, int.class);
                ctorNpc.setAccessible(true);
            } catch (Throwable ignored) {}

            fTopRank = findField(cXorn, "x004", int.class, false);
            fTopId = findField(cXorn, "xyhq", int.class, false);
            fTopHead = findField(cXorn, "x3u4", int.class, false);
            fTopHeadIcon = findField(cXorn, "xvkd", int.class, false);
            fTopBody = findField(cXorn, "xvkd", short.class, false);
            fTopLeg = findField(cXorn, "x3u4", short.class, false);
            fTopName = findField(cXorn, "x3u4", String.class, false);
            fTopInfo = findField(cXorn, "xvkd", String.class, false);
            fTopInfo2 = findField(cXorn, "xyhq", String.class, false);

            fParts = findField(cX1at, "x3u4", cXzkvArr, true);
            fPartPi = findField(cXzkv, "x3u4", cXn01Arr, false);
            fGameScr = findField(cX1at, "x3u4", cX1at, true);
            mSwitchToMe = findMethod(cX1at, "x3u4", void.class, false);

            mGetSave = findMethod(cX15f, "x3u4", cX15f, true);
            mSaveNow = findMethod(cX15f, "xyhq", void.class, false);
            fSavePlayer = findField(cX15f, "x3u4", cX7cd, false);
            fPlayerBag = findField(cX7cd, "x004", cXe73Arr, false);
            fPlayerHasPet = findField(cX7cd, "x5p9", boolean.class, false);
            fPlayerFusion = findField(cX7cd, "x38g", byte.class, false);
            fPlayerGender = findField(cX7cd, "x9xs", byte.class, false);
            fPlayerGold = findField(cX7cd, "x3u4", long.class, false);
            fPlayerGem = findField(cX7cd, "x4qd", int.class, false);
            fPetBody = findField(cX7cd, "x3u4", cXe73Arr, false);
            fPetBag = findField(cX7cd, "xvkd", cXe73Arr, false);
            try {
                Class<?> cXi3g = Class.forName("x.xi3g", false, cl);
                mGetMyChar = findMethod(cXyhq, "x3u4", cXyhq, true);
                mFmtGem = findMethod(cXi3g, "x3u4", String.class, true, long.class);
                fMyCharGold = findField(cXyhq, "x102", long.class, false);
                fMyCharGoldStr = findField(cXyhq, "x3u4", String.class, false);
                fMyCharGem = findField(cXyhq, "xrzw", int.class, false);
                fMyCharGemStr = findField(cXyhq, "xvkd", String.class, false);
            } catch (Throwable ignored) {}

            mCreateItem = findMethod(cXe73, "x3u4", cXe73, true, int.class, int.class, int.class, int.class);
            mItemIsNull = findMethod(cXe73, "x3u4", boolean.class, false);
            mItemAddOpt = findMethod(cXe73, "x3u4", void.class, false, int.class, int.class);
            fItemQty = findField(cXe73, "xvkd", int.class, false);
            mFindSlot = findMethod(cXkj0, "x3u4", int.class, true, cXe73Arr, cXe73);
            mSyncBag = findMethod(cX6gh, "x3u4", void.class, true, cX7cd, boolean.class);
            mItemTemplate = findMethod(cXs7o, "x3u4", cXkok, true, short.class);
            fItemTplName = findField(cXkok, "x3u4", String.class, false);
            mShopItem = findMethod(cXzri, "xvkd", cXe73, true, int.class);

            mGetInput = findMethod(cXy1y, "x3u4", cXy1y, true);
            mShowInput = findMethod(cXy1y, "x3u4", void.class, false, int.class, String.class);
            fInputFields = findField(cXy1y, "x3u4", cXj8yArr, false);
            fInputOk = findField(cXqfu, "x004", cXav5, false);
            fInputCancel = findField(cXqfu, "xyhq", cXav5, false);
            fTfName = findField(cXj8y, "xvkd", String.class, false);
            mTfGetText = findMethod(cXj8y, "x3u4", String.class, false);
            mTfSetText = findMethod(cXj8y, "x3u4", void.class, false, String.class);
            mTfSetType = findMethod(cXj8y, "xvkd", void.class, false, int.class);
            mTfSetMax = findMethod(cXj8y, "x3u4", void.class, false, int.class);

            mCreatePet = findMethod(cXg8h, "xvkd", void.class, true);
            mCreatePetType = findMethod(cXg8h, "x3u4", void.class, true, cX7cd, byte.class, byte.class);

            mBossEnsureInit = findMethod(cXm4j, "xt2k", void.class, true);
            mBossCanSpawn = findMethod(cXm4j, "x3u4", boolean.class, true, cXzs3, cX7cd, int.class);
            mBossLiveChar = findMethod(cXm4j, "x4qd", cXyhq, true, int.class);
            fBossArr = findField(cXm4j, "x3u4", cXzs3Arr, true);
            fBossCount = findField(cXm4j, "x7p7", int.class, true);
            fBossBlackHp = findField(cXm4j, "xjjj", long.class, true);
            try {
                Class<?> cXv8p = Class.forName("x.xv8p", false, cl);
                Class<?> cXv8pArr = Class.forName("[Lx.xv8p;", false, cl);
                fBossGroups = findField(cXm4j, "x3u4", cXv8pArr, true);
                fGroupId = findField(cXv8p, "x3u4", int.class, false);
                fGroupActive = findField(cXv8p, "x3u4", boolean.class, false);
                fGroupIsTest = findField(cXv8p, "xvkd", boolean.class, false);
                fGroupDespawnTs = findField(cXv8p, "xvkd", long.class, false);
                mSpawnBossGroup = findMethod(cXm4j, "x3u4", boolean.class, true, cXv8p);
                fPlayerDailyBoss = findField(cX7cd, "xxx5", int.class, false);
            } catch (Throwable t) {
                ModLog.logError("AdminMenu.resolveBossGroups", t);
            }
            try {
                Class<?> cXb73 = Class.forName("x.xb73", false, cl);
                cXns7 = Class.forName("x.xns7", false, cl);
                Class<?> cXns7Arr = Class.forName("[Lx.xns7;", false, cl);
                Class<?> cX6wb = Class.forName("x.x6wb", false, cl);
                fKyGuiBuffArr = findField(cXb73, "x1oh", int[].class, true);
                fKyGuiListings = findField(cXb73, "x3u4", cXns7Arr, true);
                fXns7Item = findField(cXns7, "x3u4", cXe73, false);
                fXns7Id = findField(cXns7, "x3u4", int.class, false);
                mMakeKyGuiBuff = findMethod(cXb73, "x3u4", cXns7, true, int.class, int.class, int.class, long.class);
                mKyGuiBuffPrice = findMethod(cX6wb, "x3u4", long.class, true, int.class);
                if (fKyGuiBuffArr != null) {
                    fKyGuiBuffArr.set(null, new int[]{381, 382, 383, 384, 385, 1150, 1151, 1152, 1153});
                }
            } catch (Throwable t) {
                ModLog.logError("AdminMenu.resolveKyGui", t);
            }

            fBSlot = findField(cXzs3, "x3u4", int.class, false);
            fBTplId = findField(cXzs3, "x004", int.class, false);
            fBName = findField(cXzs3, "x3u4", String.class, false);
            fBHead = findField(cXzs3, "x1oh", int.class, false);
            fBBody = findField(cXzs3, "xv4z", int.class, false);
            fBLeg = findField(cXzs3, "x652", int.class, false);
            fBMapId = findField(cXzs3, "xz82", int.class, false);
            fBSpawnX = findField(cXzs3, "x102", int.class, false);
            fBCurrX = findField(cXzs3, "x9oi", int.class, false);
            fBCurrY = findField(cXzs3, "xkmf", int.class, false);
            fBMaxHp = findField(cXzs3, "x3u4", long.class, false);
            fBDmg = findField(cXzs3, "xaqf", int.class, false);
            try {
                ctorXzs3 = cXzs3.getDeclaredConstructor(
                        int.class, int.class, int.class, int.class, int.class, int.class,
                        String.class, int.class, int.class, int.class, long.class, int.class, int.class);
                ctorXzs3.setAccessible(true);
                mBossSpawnChar = findMethod(cXm4j, "xa7i", void.class, true, cXzs3);
                mBossDropTL = findMethod(cXm4j, "x004", void.class, true, int.class, int.class);
                Class<?> cX4jp = Class.forName("x.x4jp", false, cl);
                mDropItemPlain = findMethod(cX4jp, "x3u4", int.class, true, int.class, int.class, int.class, int.class);
                mDropItemOpts = findMethod(cX4jp, "x3u4", int.class, true, int.class, int.class, int[].class, int[].class, int.class, int.class);
                mCharChat = findMethod(cXyhq, "x3u4", void.class, false, String.class);
            } catch (Throwable t) {
                ModLog.logError("AdminMenu.resolveBabyBoss", t);
            }

            fBFlagXfxq = findField(cXzs3, "xfxq", boolean.class, false);
            fBHpXf2c = findField(cXzs3, "xf2c", long.class, false);
            fBFlagXe1a = findField(cXzs3, "xe1a", boolean.class, false);
            fBExpireX8mt = findField(cXzs3, "x8mt", long.class, false);
            fBFlagX1uf = findField(cXzs3, "x1uf", boolean.class, false);
            fBHpXku6 = findField(cXzs3, "xku6", long.class, false);
            fBFlagX1dy = findField(cXzs3, "x1dy", boolean.class, false);
            fBHpXuhh = findField(cXzs3, "xuhh", long.class, false);
            fBFlagXrzw = findField(cXzs3, "xrzw", boolean.class, false);
            fBFlagXku6 = findField(cXzs3, "xku6", boolean.class, false);
            fBHpXv43 = findField(cXzs3, "xv43", long.class, false);
            fBFlagXuhh = findField(cXzs3, "xuhh", boolean.class, false);
            fBHpXfi1 = findField(cXzs3, "xfi1", long.class, false);
            fBFlagX4j7 = findField(cXzs3, "x4j7", boolean.class, false);
            fBHpXeul = findField(cXzs3, "xeul", long.class, false);
            fBFlagX5x9 = findField(cXzs3, "x5x9", boolean.class, false);
            fBHpX9oi = findField(cXzs3, "x9oi", long.class, false);
            fBFlagXv43 = findField(cXzs3, "xv43", boolean.class, false);
            fBHpX7p7 = findField(cXzs3, "x7p7", long.class, false);
            fBFlagXh52 = findField(cXzs3, "xh52", boolean.class, false);
            fBFlagXma4 = findField(cXzs3, "xma4", boolean.class, false);
            fBHpXwro = findField(cXzs3, "xwro", long.class, false);
            fBFlagXss0 = findField(cXzs3, "xss0", boolean.class, false);
            fBFlagXpwz = findField(cXzs3, "xpwz", boolean.class, false);
            fBHpX8g2 = findField(cXzs3, "x8g2", long.class, false);
            fBFlagXqdt = findField(cXzs3, "xqdt", boolean.class, false);
            fBHpXi3g = findField(cXzs3, "xi3g", long.class, false);
            fBFlagXm61 = findField(cXzs3, "xm61", boolean.class, false);
            fBFlagXfi1 = findField(cXzs3, "xfi1", boolean.class, false);
            fBHpXjjh = findField(cXzs3, "xjjh", long.class, false);
            fBFlagXaqf = findField(cXzs3, "xaqf", boolean.class, false);
            fBHpX652 = findField(cXzs3, "x652", long.class, false);

            fCharHp = findField(cXyhq, "xyhq", long.class, false);
            fCharMaxHp = findField(cXyhq, "x004", long.class, false);
            fCharStatus = findField(cXyhq, "x1oh", int.class, false);
            fCharActive = findField(cXyhq, "x4qd", boolean.class, false);
            fCharX = findField(cXyhq, "xvkd", int.class, false);
            fCharY = findField(cXyhq, "xyhq", int.class, false);
            fCharId = findField(cXyhq, "x652", int.class, false);
            fCharName = findField(cXyhq, "x004", String.class, false);

            try {
                Class<?> cXle6 = Class.forName("x.xle6", false, cl);
                Class<?> cX6we = Class.forName("x.x6we", false, cl);
                Class<?> cX6weArr = Class.forName("[Lx.x6we;", false, cl);
                fBotArr = findField(cXle6, "x3u4", cX6weArr, true);
                fBotCount = findField(cXle6, "x3u4", int.class, true);
                fBotId = findField(cX6we, "x3u4", int.class, false);
                fBotName = findField(cX6we, "x3u4", String.class, false);
                fMapChars = findField(cX1at, "x004", cXfi1, true);
                fMapNpcs = findField(cX1at, "x9xs", cXfi1, true);
                Class<?> cX2qg = Class.forName("x.x2qg", false, cl);
                Class<?> cX5p9 = Class.forName("x.x5p9", false, cl);
                fMapIdStatic = findField(cX2qg, "xz82", int.class, true);
                fNpcTplObj = findField(cXkb0, "x3u4", cX5p9, false);
                fNpcTplId = findField(cX5p9, "x3u4", int.class, false);
            } catch (Throwable ignored) {}

            // Resolve Thiên Sứ unlock & native Focus Boss HUD button fields
            try {
                fPlayerBody = findField(cX7cd, "xyhq", cXe73Arr, false);
                fPlayerUnlockMask = findField(cX7cd, "x102", int.class, false);

                Class<?> cImage = Class.forName("javax.microedition.lcdui.Image", false, cl);
                Class<?> cXrin = Class.forName("x.xrin", false, cl);
                Class<?> cX9io = Class.forName("x.x9io", false, cl);

                fTouchAnalog = findField(cX1at, "x43l", int.class, true);
                fPeaX = findField(cX1at, "x4j7", int.class, true);
                fPeaY = findField(cX1at, "x5x9", int.class, true);
                fBtnImgNormal = findField(cX1at, "x43l", cImage, true);
                fBtnImgFocus = findField(cX1at, "xhyo", cImage, true);
                fGameW = findField(cXjcx, "x652", int.class, true);
                fGameH = findField(cXjcx, "xaqf", int.class, true);
                fPx = findField(cXjcx, "xvkd", int.class, true);
                fPy = findField(cXjcx, "xyhq", int.class, true);
                fPtrRelease = findField(cXjcx, "x652", boolean.class, true);
                fPtrClick = findField(cXjcx, "xv4z", boolean.class, true);
                fPtrDown = findField(cXjcx, "xmrf", boolean.class, true);
                fZoomLevel = findField(cXrin, "x3u4", int.class, true);
                fCharFocus = findField(cXyhq, "x3u4", cXyhq, false);
                fMobFocus = findField(cXyhq, "x3u4", cX9io, false);
                fNpcFocus = findField(cXyhq, "x3u4", cXkb0, false);
                fCharManualFocus = findField(cXyhq, "x4j7", boolean.class, true);
                fCharFocusLockUntil = findField(cXyhq, "xira", long.class, false);
                mCharFocusManual = findMethod(cXyhq, "x3u4", void.class, false, Object.class);
                Class<?> cXi3g = Class.forName("x.xi3g", false, cl);
                mSysTime = findMethod(cXi3g, "x3u4", long.class, true);
                mIsPtrHoldIn = findMethod(cX1at, "x3u4", boolean.class, true, int.class, int.class, int.class, int.class);
                mXrinDrawImg = findMethod(cXrin, "x3u4", void.class, false, cImage, int.class, int.class, int.class);
                mCreateRGBImage = findMethod(cImage, "createRGBImage", cImage, true, int[].class, int.class, int.class, boolean.class);

                Class<?> cXzdk = Class.forName("x.xzdk", false, cl);
                mSyncMyCharStats = findMethod(cXzdk, "x5e6", void.class, true);
                Class<?> cX36u = Class.forName("x.x36u", false, cl);
                mGetChatTf = findMethod(cX36u, "x3u4", cX36u, true);
                fChatTfShow = findField(cX36u, "x3u4", boolean.class, false);
            } catch (Throwable t) {
                ModLog.logError("AdminMenu.resolveFocusBoss", t);
            }

            mMapInfo = findMethod(cXk3w, "x3u4", String[].class, true, int.class);
            mTeleport = findMethod(cX6uu, "x3u4", boolean.class, true, int.class, int.class, int.class);

            boolean botNamesOk = (fBotArr != null && fBotCount != null && fBotId != null
                    && fBotName != null && fMapChars != null && fCharId != null && fCharName != null);
            ModLog.log("AdminMenu resolved! bossArr=" + (fBossArr != null)
                    + " canSpawn=" + (mBossCanSpawn != null)
                    + " liveChar=" + (mBossLiveChar != null)
                    + " petType=" + (mCreatePetType != null)
                    + " botNames=" + botNamesOk
                    + " panel=" + (fPanel != null)
                    + " popup=" + (mAddPopup != null)
                    + " tp=" + (mTeleport != null)
                    + " input=" + (mGetInput != null && mShowInput != null && fInputOk != null)
                    + " topFields=" + (fTopHead != null && fTopHeadIcon != null && fTopBody != null && fTopLeg != null)
                    + " tpl=" + (mItemTemplate != null));
        } catch (Throwable t) {
            ModLog.logError("AdminMenu.resolve", t);
        }
    }

    private static void closeAdminPopup() {
        try {
            Object pop = activeAdminPopup;
            if (pop == null) return;
            activeAdminPopup = null;
            if (fEff2V != null) {
                Vector v = (Vector) fEff2V.get(null);
                if (v != null) v.removeElement(pop);
            }
            if (fEff2A != null) {
                Vector v = (Vector) fEff2A.get(null);
                if (v != null) v.removeElement(pop);
            }
            if (fCurrPopup != null && fCurrPopup.get(null) == pop) fCurrPopup.set(null, null);
            if (fServerPopup != null && fServerPopup.get(null) == pop) fServerPopup.set(null, null);
            if (fCharPopup != null && fCharPopup.get(null) == pop) fCharPopup.set(null, null);
        } catch (Throwable ignored) {}
    }

    private static void clearPanelPopup() {
        try {
            if (fPanel != null && fPanelPopup != null) {
                Object panel = fPanel.get(null);
                if (panel != null) fPanelPopup.set(panel, null);
            }
        } catch (Throwable ignored) {}
    }

    private static void showAdminStatsPopup() {
        try {
            closeAdminPopup();
            if (mAddPopup == null) return;
            if (dummyNpc == null && ctorNpc != null) {
                dummyNpc = ctorNpc.newInstance(
                        Integer.valueOf(-1), Integer.valueOf(0), Integer.valueOf(0),
                        Integer.valueOf(0), Integer.valueOf(0), Integer.valueOf(0));
            }
            Runtime rt = Runtime.getRuntime();
            long usedMb = (rt.totalMemory() - rt.freeMemory()) / (1024L * 1024L);
            long maxMb = rt.maxMemory() / (1024L * 1024L);
            long ramPct = maxMb > 0 ? (usedMb * 100L) / maxMb : 0L;

            int botAlive = 0;
            int botMax = 0;
            try {
                if (fBotArr != null) {
                    Object[] barr = (Object[]) fBotArr.get(null);
                    if (barr != null) {
                        botMax = barr.length;
                        int lim = fBotCount != null ? Math.min(fBotCount.getInt(null), barr.length) : barr.length;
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

            activeAdminPopup = mAddPopup.invoke(null, info, Integer.valueOf(100000), dummyNpc);
        } catch (Throwable t) {
            ModLog.logError("AdminMenu.showStats", t);
        }
    }

    public static void onTick() {
        try {
            resolve();
            if (fMenu == null || fMenuItems == null || fMenuShow == null) return;
            if (fCurrScr != null) {
                Object cur = fCurrScr.get(null);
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
            xvdb menu = (xvdb) fMenu.get(null);
            if (menu == null) return;

            boolean isMenuOpen = fMenuShow.getBoolean(menu);
            if (!isMenuOpen) {
                if (activeAdminPopup != null) {
                    closeAdminPopup();
                }
                return;
            }

            xfi1 items = (xfi1) fMenuItems.get(menu);
            if (items == null || items.isEmpty()) return;

            // 1. Inject "Admin", "Menu TNSM", and "Nhiệm vụ" inside "offline cheat" menu
            String vecTag = fVecName != null ? (String) fVecName.get(items) : null;
            if (CHEAT_MENU_TAG.equals(vecTag)) {
                Object first = items.elementAt(0);
                if (first instanceof xav5) {
                    String cap = (String) fCmdCaption.get(first);
                    if (ADMIN_LABEL.equals(cap) || "Tốc độ game".equals(cap)) return;
                }
                if (!isCheatUnlocked()) {
                    xfi1 restricted = new xfi1(CHEAT_MENU_TAG);
                    restricted.addElement(new xav5("Tốc độ game", ADMIN_LISTENER, 11, null));
                    restricted.addElement(new xav5("Boss", ADMIN_LISTENER, 3, null));
                    restricted.addElement(new xav5("Mini Boss", ADMIN_LISTENER, 4, null));
                    fMenuShow.setBoolean(menu, false);
                    menu.x3u4(restricted);
                    return;
                }
                tnsmCmds.clear();
                taskCmds.clear();
                bossCheatCmds.clear();
                miscCmds.clear();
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
                        String cap = (String) fCmdCaption.get(cmd);
                        if (isTnsmCommand(cap)) {
                            tnsmCmds.add(cmd);
                            if (!addedTnsm) {
                                rebuilt.addElement(new xav5("Menu TNSM", ADMIN_LISTENER, 7, null));
                                addedTnsm = true;
                            }
                            continue;
                        }
                        if (isTaskCommand(cap)) {
                            taskCmds.add(cmd);
                            if (!addedTask) {
                                rebuilt.addElement(new xav5("Nhiệm vụ", ADMIN_LISTENER, 8, null));
                                addedTask = true;
                            }
                            continue;
                        }
                        if (isBossCheatCommand(cap)) {
                            // Replace "Xem lịch world boss" with Admin's Boss list panel inside grouped Boss menu
                            if (!isWorldBossScheduleCommand(cap)) {
                                bossCheatCmds.add(cmd);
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
                                miscCmds.add(new xav5("Nhận đệ tử", ADMIN_LISTENER, 2, null));
                            } else {
                                miscCmds.add(cmd);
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
                fMenuShow.setBoolean(menu, false);
                menu.x3u4(rebuilt);
                return;
            }

            // 1.5 Replace "Về thánh địa" with "Cửa hàng" IN PLACE inside NPC Ôsin menu at map 154 (Hành tinh Bill)
            //     Mutating xav5 in place preserves the NPC's ChatPopup speech bubble without flashing/closing it!
            if (items.size() == 3 && !CHEAT_MENU_TAG.equals(vecTag)) {
                Object e0 = items.elementAt(0);
                Object e1 = items.elementAt(1);
                if (e0 instanceof xav5 && e1 instanceof xav5) {
                    String c0 = (String) fCmdCaption.get(e0);
                    String c1 = (String) fCmdCaption.get(e1);
                    if (c0 != null && c1 != null) {
                        String l0 = c0.toLowerCase();
                        String l1 = c1.toLowerCase();
                        if (l0.indexOf("thánh địa") >= 0 && l1.indexOf("ngục tù") >= 0) {
                            fCmdCaption.set(e0, "Cửa hàng");
                            if (fCmdSubCaption != null) {
                                fCmdSubCaption.set(e0, new String[]{"Cửa", "hàng"});
                            }
                            fCmdListener.set(e0, ADMIN_LISTENER);
                            fCmdId.setInt(e0, 300);
                            return;
                        }
                    }
                }
            }

            // 1.6 Intercept native shop "Mua" button for OSIN shop items (880, 881, 882)
            //     and native bag "Sử dụng" button for OSIN meal buffs (880, 881, 882)
            if (cXo5j != null && fXo5jTpl != null && fItemTplId != null && fCmdObj != null && fCmdListener != null) {
                int shopId = -1;
                try {
                    if (fShopId != null) shopId = fShopId.getInt(null);
                } catch (Throwable ignored) {}
                for (int i = 0; i < items.size(); i++) {
                    Object el = items.elementAt(i);
                    if (!(el instanceof xav5)) continue;
                    Object obj = fCmdObj.get(el);
                    if (obj == null || !cXo5j.isInstance(obj)) continue;
                    Object tpl = fXo5jTpl.get(obj);
                    if (tpl == null) continue;
                    int tid = fItemTplId.getShort(tpl);
                    int osinIdx = osinItemIndex(tid);
                    int cakeIdx = cakeItemIndex(tid);
                    if (osinIdx < 0 && cakeIdx < 0) continue;
                    String cap = (String) fCmdCaption.get(el);
                    if (cap == null) continue;
                    String low = cap.toLowerCase();
                    if (osinIdx >= 0 && shopId == 14 && (low.indexOf("mua") >= 0 || low.indexOf("ngọc") >= 0 || low.indexOf("vàng") >= 0)) {
                        Object curLis = fCmdListener.get(el);
                        if (curLis != OSIN_BUY_LISTENER) {
                            fCmdListener.set(el, OSIN_BUY_LISTENER);
                            fCmdId.setInt(el, osinIdx + 1);
                        }
                    } else if (low.indexOf("sử dụng") >= 0 || low.indexOf("dùng") >= 0 || low.indexOf("use") >= 0) {
                        Object curLis = fCmdListener.get(el);
                        if (curLis != OSIN_USE_LISTENER) {
                            fCmdListener.set(el, OSIN_USE_LISTENER);
                            fCmdId.setInt(el, osinIdx >= 0 ? (osinIdx + 1) : (101 + cakeIdx));
                        }
                    }
                }
            }

            // 2. Intercept click on a Boss row in Panel (x9jw):
            //    Keep the 100% NATIVE Panel, white popup (head/body/leg), and native "Thách đấu" button!
            //    Only swap the listener/id (exact parity with src-25-06 Controller case 3).
            if (fPanel != null && fPanelTitle != null && items.size() == 1) {
                Object panel = fPanel.get(null);
                if (panel == null) return;
                String title = (String) fPanelTitle.get(panel);
                if (title == null || !(title.equals(BOSS_TITLE) || title.startsWith(MINI_BOSS_TITLE_PREFIX))) {
                    return;
                }
                Object btn = items.elementAt(0);
                if (!(btn instanceof xav5)) return;
                int btnId = fCmdId.getInt(btn);
                if (btnId != 9999) return;
                Object pObj = fCmdObj.get(btn);
                if (pObj == null || !cXorn.isInstance(pObj)) return;
                int topId = fTopId.getInt(pObj);
                BossTarget bt = bossTargets.get(Integer.valueOf(topId));
                if (bt == null) return;

                fCmdListener.set(btn, BOSS_TP_LISTENER);
                fCmdId.setInt(btn, topId);
                ModLog.log("Hooked native Thách đấu btn: " + bt.name + " map=" + bt.mapId + " topId=" + topId);
            }
        } catch (Throwable t) {
            ModLog.logError("AdminMenu.onTick", t);
        }
    }

    private static void syncBotNames() {
        botNameTick++;
        if (botNameTick % 10 != 0) return;
        if (fBotArr == null || fBotCount == null || fBotId == null || fBotName == null
                || fMapChars == null || fCharId == null || fCharName == null) {
            return;
        }
        try {
            Object[] bots = (Object[]) fBotArr.get(null);
            int count = fBotCount.getInt(null);
            if (bots != null && count > 0) {
                int lim = Math.min(count, bots.length);
                for (int i = 0; i < lim; i++) {
                    Object b = bots[i];
                    if (b == null) continue;
                    int id = fBotId.getInt(b);
                    String cur = (String) fBotName.get(b);
                    Integer key = Integer.valueOf(id);
                    String target = botNameMap.get(key);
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
                        fBotName.set(b, target);
                        if (botNameLogged < 15) {
                            botNameLogged++;
                            ModLog.log("BotName: " + cur + " -> " + target + " (id=" + id + ")");
                        }
                    }
                }
            }
            if (!botNameMap.isEmpty()) {
                xfi1 chars = (xfi1) fMapChars.get(null);
                if (chars != null) {
                    int n = chars.size();
                    for (int i = 0; i < n; i++) {
                        Object c = chars.elementAt(i);
                        if (c == null) continue;
                        int cid = fCharId.getInt(c);
                        String target = botNameMap.get(Integer.valueOf(cid));
                        if (target == null) continue;
                        String curName = (String) fCharName.get(c);
                        if (!target.equals(curName)) {
                            fCharName.set(c, target);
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
        xvdb menu = (xvdb) fMenu.get(null);
        if (menu == null) return;
        xfi1 items = new xfi1("admin_boss_group");
        items.addElement(new xav5("Danh sách Boss", ADMIN_LISTENER, 3, null));
        for (int i = 0; i < bossCheatCmds.size(); i++) {
            items.addElement(bossCheatCmds.get(i));
        }
        items.addElement(new xav5("Đóng", ADMIN_LISTENER, 99, null));
        fMenuShow.setBoolean(menu, false);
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
        if (mGetMyChar == null || fMyCharShop == null || cXo5j == null || mItemTemplate == null
                || fPanel == null || fPanelTabNames == null || fPanelAllTabs == null
                || mPanelSetType == null || mPanelShow == null) {
            xab6.x3u4("Không mở được cửa hàng Ôsin gốc");
            return;
        }
        Object myChar = mGetMyChar.invoke(null);
        Object panel = fPanel.get(null);
        if (myChar == null || panel == null) return;

        // Build exact native xo5j[1][3] shop array (mirrors xzri.java:2116-2225)
        Object shopArr = java.lang.reflect.Array.newInstance(cXo5j, 1, OSIN_ITEM_IDS.length);
        Object tab0 = java.lang.reflect.Array.get(shopArr, 0);
        Object emptyOpts = java.lang.reflect.Array.newInstance(cX5x9Arr.getComponentType(), 0);
        for (int i = 0; i < OSIN_ITEM_IDS.length; i++) {
            Object tpl = mItemTemplate.invoke(null, Short.valueOf((short) OSIN_ITEM_IDS[i]));
            if (tpl == null) continue;
            Object shopItem = cXo5j.getDeclaredConstructor().newInstance();
            fXo5jTpl.set(shopItem, tpl);
            if (OSIN_IS_GEM[i]) {
                fXo5jGold.setInt(shopItem, 0);
                fXo5jGem.setInt(shopItem, (int) OSIN_COSTS[i]);
            } else {
                fXo5jGold.setInt(shopItem, (int) OSIN_COSTS[i]);
                fXo5jGem.setInt(shopItem, 0);
            }
            if (fXo5jOpts != null) fXo5jOpts.set(shopItem, emptyOpts);
            java.lang.reflect.Array.set(tab0, i, shopItem);
        }

        fMyCharShop.set(myChar, shopArr);
        if (fShopId != null) fShopId.setInt(null, 14);
        String[][] tabs = new String[][]{new String[]{"Cửa", "hàng"}};
        fPanelTabNames.set(panel, tabs);
        if (mOpenShopBg != null) {
            try { mOpenShopBg.invoke(null, Integer.valueOf(0)); } catch (Throwable ignored) {}
        }
        String[][][] allTabs = (String[][][]) fPanelAllTabs.get(panel);
        if (allTabs != null && allTabs.length > 1) {
            allTabs[1] = tabs;
        }
        mPanelSetType.invoke(panel, Integer.valueOf(0));
        mPanelShow.invoke(panel);
        ModLog.log("Opened native OSIN shop panel (shop_id=14, 3 items)");
    }

    private static long getGameNow() {
        try {
            if (mGameClock != null) {
                return ((Long) mGameClock.invoke(null)).longValue();
            }
        } catch (Throwable ignored) {}
        return System.currentTimeMillis();
    }

    private static void syncKyGuiBuffItems() {
        kyGuiSyncTick++;
        if (kyGuiSyncTick % 45 != 0) return;
        if (fKyGuiListings == null || cXns7 == null || fXns7Item == null
                || mMakeKyGuiBuff == null || mKyGuiBuffPrice == null) {
            return;
        }
        try {
            Object[] cur = (Object[]) fKyGuiListings.get(null);
            if (cur == null) return;
            Field fItemId = null;
            int maxId = -1;
            boolean[] present = new boolean[KYGUI_BUFF_V2_IDS.length];
            for (int i = 0; i < cur.length; i++) {
                Object l = cur[i];
                if (l == null) continue;
                if (fXns7Id != null) {
                    int lid = fXns7Id.getInt(l);
                    if (lid > maxId) maxId = lid;
                }
                Object it = fXns7Item.get(l);
                if (it == null) continue;
                if (fItemId == null) fItemId = findField(it.getClass(), "x3u4", int.class, false);
                if (fItemId == null) continue;
                int tid = fItemId.getInt(it);
                for (int k = 0; k < KYGUI_BUFF_V2_IDS.length; k++) {
                    if (tid == KYGUI_BUFF_V2_IDS[k]) present[k] = true;
                }
            }
            int missing = 0;
            for (int k = 0; k < present.length; k++) {
                if (!present[k]) missing++;
            }
            if (missing == 0) return;
            Object[] next = (Object[]) java.lang.reflect.Array.newInstance(cXns7, cur.length + missing);
            System.arraycopy(cur, 0, next, 0, cur.length);
            int pos = cur.length;
            int nextId = Math.max(maxId + 1, cur.length);
            for (int k = 0; k < KYGUI_BUFF_V2_IDS.length; k++) {
                if (present[k]) continue;
                int itemId = KYGUI_BUFF_V2_IDS[k];
                long price = ((Long) mKyGuiBuffPrice.invoke(null, Integer.valueOf(itemId))).longValue();
                if (price <= 0L) {
                    price = (itemId == 753) ? 2000000L : 1000000L;
                }
                int qty = (itemId == 752 || itemId == 753) ? 20 : 50;
                Object listing = mMakeKyGuiBuff.invoke(null,
                        Integer.valueOf(nextId++), Integer.valueOf(itemId), Integer.valueOf(qty), Long.valueOf(price));
                if (listing != null) {
                    next[pos++] = listing;
                }
            }
            if (pos < next.length) {
                Object[] trimmed = (Object[]) java.lang.reflect.Array.newInstance(cXns7, pos);
                System.arraycopy(next, 0, trimmed, 0, pos);
                next = trimmed;
            }
            fKyGuiListings.set(null, next);
            ModLog.log("Added " + missing + " level-2 buff items (1150-1153) to NPC Ky Gui");
        } catch (Throwable ignored) {}
    }

    private static void syncBossRespawnTimers() {
        bossRespawnTick++;
        if (bossRespawnTick % 30 != 0) return;
        if (fBossGroups == null || fGroupActive == null || mSpawnBossGroup == null) return;
        try {
            if (mBossEnsureInit != null) mBossEnsureInit.invoke(null);
            Object[] groups = (Object[]) fBossGroups.get(null);
            if (groups == null || groups.length == 0) return;
            long now = getGameNow();
            if (wasGroupActive == null || wasGroupActive.length != groups.length) {
                wasGroupActive = new boolean[groups.length];
                groupSpawnAt = new long[groups.length];
                for (int i = 0; i < groups.length; i++) {
                    Object g = groups[i];
                    if (g == null) continue;
                    boolean active = fGroupActive.getBoolean(g);
                    wasGroupActive[i] = active;
                    if (!active) {
                        // Initial wave: schedule all world boss groups randomly within 1-5 minutes
                        groupSpawnAt[i] = now + 60000L + BOSS_RESPAWN_RNG.nextInt(240001);
                    }
                }
                return;
            }
            Object save = mGetSave != null ? mGetSave.invoke(null) : null;
            Object player = (save != null && fSavePlayer != null) ? fSavePlayer.get(save) : null;
            for (int i = 0; i < groups.length; i++) {
                Object g = groups[i];
                if (g == null) continue;
                boolean active = fGroupActive.getBoolean(g);
                if (!active && wasGroupActive[i]) {
                    // Boss group just died -> respawn in fixed 10 minutes & clear daily kill bit
                    groupSpawnAt[i] = now + 600000L;
                    if (player != null && fPlayerDailyBoss != null) {
                        int mask = fPlayerDailyBoss.getInt(player);
                        fPlayerDailyBoss.setInt(player, mask & ~(1 << i));
                    }
                }
                if (!active && groupSpawnAt[i] > 0L && now >= groupSpawnAt[i]) {
                    boolean spawned = ((Boolean) mSpawnBossGroup.invoke(null, g)).booleanValue();
                    if (spawned) {
                        fGroupActive.setBoolean(g, true);
                        if (fGroupIsTest != null) fGroupIsTest.setBoolean(g, false);
                        if (fGroupDespawnTs != null) fGroupDespawnTs.setLong(g, 0L);
                        groupSpawnAt[i] = 0L;
                        active = true;
                        int gid = fGroupId != null ? fGroupId.getInt(g) : i;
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
        if (fBuffIds == null || fBuffStarts == null || fBuffDurs == null
                || fMyCharItemTime == null || mFindItemTime == null || ctorItemTime == null) {
            return;
        }
        try {
            Object save = mGetSave != null ? mGetSave.invoke(null) : null;
            Object player = (save != null && fSavePlayer != null) ? fSavePlayer.get(save) : null;
            if (player == null) return;
            Vector vTime = (Vector) fMyCharItemTime.get(null);
            if (vTime == null) return;

            int[] ids = (int[]) fBuffIds.get(player);
            long[] starts = (long[]) fBuffStarts.get(player);
            int[] durs = (int[]) fBuffDurs.get(player);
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
                Object existingIcon = mFindItemTime.invoke(null, Integer.valueOf(iconId));
                if (remSec <= 0) {
                    if (existingIcon != null) {
                        vTime.removeElement(existingIcon);
                    }
                } else if (existingIcon == null) {
                    Object newIcon = ctorItemTime.newInstance(Short.valueOf(iconId), Integer.valueOf(remSec));
                    vTime.addElement(newIcon);
                }
            }

            // Apply / refresh / clear real +5% stats on player + myChar
            if (activeMealId != osinAppliedMealId) {
                if (osinAppliedMealId > 0) {
                    // Previous meal expired or switched -> recalc clean base stats first
                    if (mSyncBag != null) mSyncBag.invoke(null, player, Boolean.FALSE);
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
                if (activeMealId == 880 && fPlayerDmg != null && osinExpectedDmg > 0) {
                    int cur = fPlayerDmg.getInt(player);
                    if (cur != osinExpectedDmg) needsReapply = true;
                } else if (activeMealId == 881 && fPlayerCrit != null && osinExpectedCrit > 0) {
                    int cur = fPlayerCrit.getInt(player);
                    if (cur != osinExpectedCrit) needsReapply = true;
                } else if (activeMealId == 882 && fPlayerMaxHp != null && osinExpectedHp > 0) {
                    int cur = fPlayerMaxHp.getInt(player);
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
                Object existingIcon = mFindItemTime.invoke(null, Integer.valueOf(iconId));
                if (remSec <= 0) {
                    if (existingIcon != null) vTime.removeElement(existingIcon);
                } else if (existingIcon == null) {
                    vTime.addElement(ctorItemTime.newInstance(Short.valueOf(iconId), Integer.valueOf(remSec)));
                }
            }
            int activeCakeId = activeCakeIdx >= 0 ? CAKE_ITEM_IDS[activeCakeIdx] : -1;
            if (activeCakeId != cakeAppliedId) {
                if (cakeAppliedId > 0) {
                    if (mSyncBag != null) mSyncBag.invoke(null, player, Boolean.FALSE);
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
                if (fPlayerMaxHp != null && cakeExpectedHp > 0 && fPlayerMaxHp.getInt(player) != cakeExpectedHp) needsCakeReapply = true;
                if (fPlayerMaxKi != null && cakeExpectedKi > 0 && fPlayerMaxKi.getInt(player) != cakeExpectedKi) needsCakeReapply = true;
                if (fPlayerDmg != null && cakeExpectedDmg > 0 && fPlayerDmg.getInt(player) != cakeExpectedDmg) needsCakeReapply = true;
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
            if (fPlayerMaxHp != null) {
                int base = fPlayerMaxHp.getInt(player);
                int boosted = base + Math.max(1, (int) (((long) base * (long) pct) / 100L));
                cakeExpectedHp = boosted;
                fPlayerMaxHp.setInt(player, boosted);
            }
            if (fPlayerMaxKi != null) {
                int base = fPlayerMaxKi.getInt(player);
                int boosted = base + Math.max(1, (int) (((long) base * (long) pct) / 100L));
                cakeExpectedKi = boosted;
                fPlayerMaxKi.setInt(player, boosted);
            }
            if (fPlayerDmg != null) {
                int base = fPlayerDmg.getInt(player);
                int boosted = base + Math.max(1, (int) (((long) base * (long) pct) / 100L));
                cakeExpectedDmg = boosted;
                fPlayerDmg.setInt(player, boosted);
            }
            if (mSyncMyCharStats != null) {
                mSyncMyCharStats.invoke(null);
            }
        } catch (Throwable ignored) {}
    }

    private static void useCakeItem(int idx) throws Exception {
        if (idx < 0 || idx >= CAKE_ITEM_IDS.length) return;
        Object save = mGetSave != null ? mGetSave.invoke(null) : null;
        Object player = (save != null && fSavePlayer != null) ? fSavePlayer.get(save) : null;
        if (player == null) return;
        if (fBuffIds != null && fBuffStarts != null && fBuffDurs != null) {
            int[] ids = (int[]) fBuffIds.get(player);
            long[] starts = (long[]) fBuffStarts.get(player);
            int[] durs = (int[]) fBuffDurs.get(player);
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
        Object[] bag = fPlayerBag != null ? (Object[]) fPlayerBag.get(player) : null;
        if (bag == null) return;
        int itemId = CAKE_ITEM_IDS[idx];
        Field fItemId = null;
        int foundSlot = -1;
        for (int i = 0; i < bag.length; i++) {
            Object it = bag[i];
            if (it == null) continue;
            if (fItemId == null) fItemId = findField(it.getClass(), "x3u4", int.class, false);
            if (fItemId != null && fItemId.getInt(it) == itemId) {
                boolean empty = mItemIsNull != null && ((Boolean) mItemIsNull.invoke(it)).booleanValue();
                if (!empty) {
                    foundSlot = i;
                    break;
                }
            }
        }
        if (foundSlot < 0) return;
        Object bagItem = bag[foundSlot];
        if (fItemQty != null) {
            int q = fItemQty.getInt(bagItem) - 1;
            if (q <= 0) {
                fItemQty.setInt(bagItem, 0);
                if (fItemId != null) fItemId.setInt(bagItem, -1);
            } else {
                fItemQty.setInt(bagItem, q);
            }
        }
        if (mSetBuffTimer != null) {
            mSetBuffTimer.invoke(null, player, Integer.valueOf(itemId), Integer.valueOf(CAKE_DURATION_MS));
        }
        if (mSyncBag != null) mSyncBag.invoke(null, player, Boolean.TRUE);
        if (mSaveNow != null) mSaveNow.invoke(save);
        syncOsinMealBuffNow();
        ModLog.log("Used Cake id=" + itemId + " (+" + CAKE_BONUS_PCT[idx] + "% stats, 45m)");
    }

    private static void applyOsinMealBonus(Object player, int mealId) {
        try {
            osinAppliedMealId = mealId;
            if (mealId == 880 && fPlayerDmg != null) {
                int base = fPlayerDmg.getInt(player);
                int boosted = base + Math.max(1, (int) (((long) base * 5L) / 100L));
                osinLastBaseDmg = base;
                osinExpectedDmg = boosted;
                fPlayerDmg.setInt(player, boosted);
            } else if (mealId == 881 && fPlayerCrit != null) {
                int base = fPlayerCrit.getInt(player);
                int boosted = base + 5;
                osinLastBaseCrit = base;
                osinExpectedCrit = boosted;
                fPlayerCrit.setInt(player, boosted);
            } else if (mealId == 882 && fPlayerMaxHp != null) {
                int base = fPlayerMaxHp.getInt(player);
                int boosted = base + Math.max(1, (int) (((long) base * 5L) / 100L));
                osinLastBaseHp = base;
                osinExpectedHp = boosted;
                fPlayerMaxHp.setInt(player, boosted);
            }
            if (mSyncMyCharStats != null) {
                mSyncMyCharStats.invoke(null);
            }
        } catch (Throwable ignored) {}
    }

    private static void useOsinMealItem(int idx) throws Exception {
        if (idx < 0 || idx >= OSIN_ITEM_IDS.length) return;
        Object save = mGetSave != null ? mGetSave.invoke(null) : null;
        Object player = (save != null && fSavePlayer != null) ? fSavePlayer.get(save) : null;
        if (player == null) return;

        // Enforce isEatMeal2 rule (src-25-06 UseItem.java:804-807): only 1 of 880/881/882 active at once
        if (fBuffIds != null && fBuffStarts != null && fBuffDurs != null) {
            int[] ids = (int[]) fBuffIds.get(player);
            long[] starts = (long[]) fBuffStarts.get(player);
            int[] durs = (int[]) fBuffDurs.get(player);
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
        Object[] bag = fPlayerBag != null ? (Object[]) fPlayerBag.get(player) : null;
        if (bag == null) return;
        int itemId = OSIN_ITEM_IDS[idx];
        Field fItemId = null;
        int foundSlot = -1;
        for (int i = 0; i < bag.length; i++) {
            Object it = bag[i];
            if (it == null) continue;
            if (fItemId == null) fItemId = findField(it.getClass(), "x3u4", int.class, false);
            if (fItemId != null && fItemId.getInt(it) == itemId) {
                boolean empty = mItemIsNull != null && ((Boolean) mItemIsNull.invoke(it)).booleanValue();
                if (!empty) {
                    foundSlot = i;
                    break;
                }
            }
        }
        if (foundSlot < 0) return;

        Object bagItem = bag[foundSlot];
        if (fItemQty != null) {
            int q = fItemQty.getInt(bagItem) - 1;
            if (q <= 0) {
                fItemQty.setInt(bagItem, 0);
                if (fItemId != null) fItemId.setInt(bagItem, -1);
            } else {
                fItemQty.setInt(bagItem, q);
            }
        }

        // Apply persistent 10-minute timer (x6gh.x4qd using x92o.x3u4 clock) + native countdown icon (xuq7: 10p -> 9p -> ...)
        if (mSetBuffTimer != null) {
            mSetBuffTimer.invoke(null, player, Integer.valueOf(itemId), Integer.valueOf(OSIN_BUFF_DURATION_MS));
        }
        if (fMyCharItemTime != null && ctorItemTime != null) {
            Vector vTime = (Vector) fMyCharItemTime.get(null);
            if (vTime != null) {
                short iconId = (short) OSIN_ICON_IDS[idx];
                if (mFindItemTime != null) {
                    Object old = mFindItemTime.invoke(null, Integer.valueOf(iconId));
                    if (old != null) vTime.removeElement(old);
                }
                vTime.addElement(ctorItemTime.newInstance(Short.valueOf(iconId), Integer.valueOf(600)));
            }
        }

        if (mSyncBag != null) mSyncBag.invoke(null, player, Boolean.TRUE);
        if (mSaveNow != null) mSaveNow.invoke(save);
        syncOsinMealBuffNow();
        ModLog.log("Used OSIN meal id=" + itemId + " (" + OSIN_ITEM_NAMES[idx] + ") 600s icon=" + OSIN_ICON_IDS[idx]);
    }

    private static void buyOsinItem(int idx) throws Exception {
        if (idx < 0 || idx >= OSIN_ITEM_IDS.length) return;
        Object save = mGetSave != null ? mGetSave.invoke(null) : null;
        Object player = (save != null && fSavePlayer != null) ? fSavePlayer.get(save) : null;
        if (player == null) {
            xab6.x3u4("Chưa tải dữ liệu nhân vật");
            return;
        }
        Object[] bag = fPlayerBag != null ? (Object[]) fPlayerBag.get(player) : null;
        if (bag == null || mCreateItem == null || mFindSlot == null) return;

        int itemId = OSIN_ITEM_IDS[idx];
        String name = OSIN_ITEM_NAMES[idx];
        boolean isGem = OSIN_IS_GEM[idx];
        long cost = OSIN_COSTS[idx];

        if (isGem) {
            int curGem = fPlayerGem != null ? fPlayerGem.getInt(player) : 0;
            if (curGem < cost) {
                xab6.x3u4("Không đủ ngọc! Cần " + cost + " ngọc.");
                return;
            }
        } else {
            long curGold = fPlayerGold != null ? fPlayerGold.getLong(player) : 0L;
            if (curGold < cost) {
                xab6.x3u4("Không đủ vàng! Cần " + cost + " vàng.");
                return;
            }
        }

        Object item = mCreateItem.invoke(null,
                Integer.valueOf(itemId), Integer.valueOf(1), Integer.valueOf(-1), Integer.valueOf(0));
        if (item == null) {
            xab6.x3u4("Không tạo được " + name);
            return;
        }
        int slot = ((Integer) mFindSlot.invoke(null, bag, item)).intValue();
        if (slot < 0 || slot >= bag.length) {
            xab6.x3u4("Hành trang đã đầy!");
            return;
        }

        // Deduct currency and sync HUD
        Object myChar = mGetMyChar != null ? mGetMyChar.invoke(null) : null;
        if (isGem && fPlayerGem != null) {
            int nextGem = fPlayerGem.getInt(player) - (int) cost;
            fPlayerGem.setInt(player, nextGem);
            if (myChar != null && fMyCharGem != null) {
                fMyCharGem.setInt(myChar, nextGem);
                if (fMyCharGemStr != null && mFmtGem != null) {
                    fMyCharGemStr.set(myChar, mFmtGem.invoke(null, Long.valueOf(nextGem)));
                }
            }
        } else if (!isGem && fPlayerGold != null) {
            long nextGold = fPlayerGold.getLong(player) - cost;
            fPlayerGold.setLong(player, nextGold);
            if (myChar != null && fMyCharGold != null) {
                fMyCharGold.setLong(myChar, nextGold);
                if (fMyCharGoldStr != null) {
                    fMyCharGoldStr.set(myChar, String.valueOf(nextGold));
                }
            }
        }

        Object existing = bag[slot];
        boolean isEmpty = (existing == null) || ((Boolean) mItemIsNull.invoke(existing)).booleanValue();
        if (isEmpty) {
            bag[slot] = item;
        } else if (fItemQty != null) {
            fItemQty.setInt(existing, fItemQty.getInt(existing) + 1);
        }

        if (mSyncBag != null) mSyncBag.invoke(null, player, Boolean.TRUE);
        if (mSaveNow != null) mSaveNow.invoke(save);
        ModLog.log("OsinShop bought id=" + itemId + " (" + name + ") cost=" + cost + (isGem ? " gem" : " gold") + " slot=" + slot);
        xab6.x3u4("Đã mua 1 " + name + "!");
    }

    private static void openMiscCheatMenu() throws Exception {
        xvdb menu = (xvdb) fMenu.get(null);
        if (menu == null) return;
        xfi1 items = new xfi1("admin_misc_group");
        for (int i = 0; i < miscCmds.size(); i++) {
            items.addElement(miscCmds.get(i));
        }
        items.addElement(new xav5("Lý Tiểu Nương", ADMIN_LISTENER, 400, null));
        items.addElement(new xav5("Đóng", ADMIN_LISTENER, 99, null));
        fMenuShow.setBoolean(menu, false);
        menu.x3u4(items);
    }

    private static void syncLyTieuNuongNpc() {
        ltnTick++;
        if (ltnTick % 30 != 0) return;
        if (fMapIdStatic == null || fMapNpcs == null || ctorNpc == null
                || fNpcTplObj == null || fNpcTplId == null) {
            return;
        }
        try {
            int mapId = fMapIdStatic.getInt(null);
            if (mapId != 5) return; // Đảo Kamê
            xfi1 npcs = (xfi1) fMapNpcs.get(null);
            if (npcs == null) return;
            for (int i = 0; i < npcs.size(); i++) {
                Object npc = npcs.elementAt(i);
                if (npc == null) continue;
                Object tpl = fNpcTplObj.get(npc);
                if (tpl != null && fNpcTplId.getInt(tpl) == 54) {
                    return; // Already spawned
                }
            }
            Object ltn = ctorNpc.newInstance(
                    Integer.valueOf(54), Integer.valueOf(1),
                    Integer.valueOf(1304), Integer.valueOf(408),
                    Integer.valueOf(54), Integer.valueOf(3049));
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
            Object myChar = mGetMyChar != null ? mGetMyChar.invoke(null) : null;
            if (myChar == null || player == null) return;
            if (fPlayerGold != null && fMyCharGold != null) {
                long g = fPlayerGold.getLong(player);
                fMyCharGold.setLong(myChar, g);
                if (fMyCharGoldStr != null) fMyCharGoldStr.set(myChar, String.valueOf(g));
            }
            if (fPlayerGem != null && fMyCharGem != null) {
                int ng = fPlayerGem.getInt(player);
                fMyCharGem.setInt(myChar, ng);
                if (fMyCharGemStr != null && mFmtGem != null) {
                    fMyCharGemStr.set(myChar, mFmtGem.invoke(null, Long.valueOf(ng)));
                }
            }
        } catch (Throwable ignored) {}
    }

    private static void openLyTieuNuongMenu() throws Exception {
        xvdb menu = (xvdb) fMenu.get(null);
        if (menu == null) return;
        xfi1 items = new xfi1("ltn_base");
        items.addElement(new xav5("Kéo\nBúa\nBao", ADMIN_LISTENER, 401, null));
        items.addElement(new xav5("Con số\nmay mắn\nngọc xanh", ADMIN_LISTENER, 402, null));
        items.addElement(new xav5("Chọn ai đây", ADMIN_LISTENER, 403, null));
        items.addElement(new xav5("Đóng", ADMIN_LISTENER, 99, null));
        fMenuShow.setBoolean(menu, false);
        menu.x3u4(items);
        showWarningPopup("|0|Mini game Lý Tiểu Nương!\nChọn trò chơi bên dưới.");
    }

    private static void openLtnKbbBetMenu() throws Exception {
        xvdb menu = (xvdb) fMenu.get(null);
        if (menu == null) return;
        xfi1 items = new xfi1("ltn_kbb_bet");
        items.addElement(new xav5("10 Tr vàng", ADMIN_LISTENER, 410, null));
        items.addElement(new xav5("50 Tr vàng", ADMIN_LISTENER, 411, null));
        items.addElement(new xav5("100 Tr vàng", ADMIN_LISTENER, 412, null));
        items.addElement(new xav5("Đóng", ADMIN_LISTENER, 99, null));
        fMenuShow.setBoolean(menu, false);
        menu.x3u4(items);
    }

    private static void openLtnKbbPlayMenu(String msg) throws Exception {
        xvdb menu = (xvdb) fMenu.get(null);
        if (menu == null) return;
        xfi1 items = new xfi1("ltn_kbb_play");
        items.addElement(new xav5("Kéo", ADMIN_LISTENER, 420, null));
        items.addElement(new xav5("Búa", ADMIN_LISTENER, 421, null));
        items.addElement(new xav5("Bao", ADMIN_LISTENER, 422, null));
        items.addElement(new xav5("Đổi\nmức cược", ADMIN_LISTENER, 401, null));
        items.addElement(new xav5("Nghỉ chơi", ADMIN_LISTENER, 99, null));
        fMenuShow.setBoolean(menu, false);
        menu.x3u4(items);
        showWarningPopup("|0|" + msg);
    }

    private static void playLtnKbb(int choice) throws Exception {
        Object save = mGetSave != null ? mGetSave.invoke(null) : null;
        Object player = (save != null && fSavePlayer != null) ? fSavePlayer.get(save) : null;
        if (player == null || fPlayerGold == null) return;
        long curGold = fPlayerGold.getLong(player);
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
            fPlayerGold.setLong(player, curGold + ltnBetGold);
            syncHudMoney(player);
            if (mSaveNow != null) mSaveNow.invoke(save);
            msg = "Bạn ra <" + opts[choice] + ">\nTôi ra <" + opts[bot] + ">\nBạn thắng +" + formatGold(ltnBetGold) + " vàng!";
        } else {
            fPlayerGold.setLong(player, curGold - ltnBetGold);
            syncHudMoney(player);
            if (mSaveNow != null) mSaveNow.invoke(save);
            msg = "Bạn ra <" + opts[choice] + ">\nTôi ra <" + opts[bot] + ">\nBạn thua -" + formatGold(ltnBetGold) + " vàng!";
        }
        openLtnKbbPlayMenu(msg);
    }

    private static void openLtnLuckyNumForm() throws Exception {
        if (mGetInput == null || mShowInput == null || fInputFields == null) {
            xab6.x3u4("Không mở được giao diện chọn số");
            return;
        }
        Object ci = mGetInput.invoke(null);
        if (ci == null) return;
        mShowInput.invoke(ci, Integer.valueOf(1), "Con số may mắn (10 ngọc)");
        Object[] fields = (Object[]) fInputFields.get(ci);
        if (fields == null || fields.length < 1) return;
        Object tf = fields[0];
        if (tf != null) {
            if (fTfName != null) fTfName.set(tf, "Chọn số (0-99)");
            if (mTfSetType != null) mTfSetType.invoke(tf, Integer.valueOf(0));
            if (mTfSetMax != null) mTfSetMax.invoke(tf, Integer.valueOf(2));
            if (mTfSetText != null) mTfSetText.invoke(tf, "");
        }
        if (fInputOk != null && fCmdListener != null) {
            Object okCmd = fInputOk.get(ci);
            if (okCmd != null) fCmdListener.set(okCmd, LTN_NUM_LISTENER);
        }
        if (fInputCancel != null && fCmdListener != null) {
            Object cancelCmd = fInputCancel.get(ci);
            if (cancelCmd != null) fCmdListener.set(cancelCmd, LTN_NUM_LISTENER);
        }
    }

    private static void handleLtnLuckyNumSubmit() throws Exception {
        Object ci = mGetInput.invoke(null);
        if (ci == null) return;
        Object[] fields = (Object[]) fInputFields.get(ci);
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
        Object save = mGetSave != null ? mGetSave.invoke(null) : null;
        Object player = (save != null && fSavePlayer != null) ? fSavePlayer.get(save) : null;
        if (player == null || fPlayerGem == null) return;
        int curGem = fPlayerGem.getInt(player);
        if (curGem < 10) {
            xab6.x3u4("Bạn không đủ 10 ngọc xanh!");
            returnToGameScr();
            return;
        }
        int draw = ltnRng.nextInt(100);
        if (pick == draw) {
            fPlayerGem.setInt(player, curGem + 500);
            syncHudMoney(player);
            if (mSaveNow != null) mSaveNow.invoke(save);
            returnToGameScr();
            xab6.x3u4("TRÚNG LỚN! Số " + draw + " (+500 ngọc xanh)");
        } else {
            fPlayerGem.setInt(player, curGem - 10);
            syncHudMoney(player);
            if (mSaveNow != null) mSaveNow.invoke(save);
            returnToGameScr();
            xab6.x3u4("Trượt rồi! Ra số " + draw + " (bạn chọn " + pick + ", -10 ngọc)");
        }
    }

    private static void openLtnChonAiDayMenu() throws Exception {
        xvdb menu = (xvdb) fMenu.get(null);
        if (menu == null) return;
        xfi1 items = new xfi1("ltn_cad");
        items.addElement(new xav5("Thể lệ", ADMIN_LISTENER, 430, null));
        items.addElement(new xav5("Chọn\nVàng (10Tr)", ADMIN_LISTENER, 431, null));
        items.addElement(new xav5("Chọn\nNgọc (10)", ADMIN_LISTENER, 432, null));
        items.addElement(new xav5("Đóng", ADMIN_LISTENER, 99, null));
        fMenuShow.setBoolean(menu, false);
        menu.x3u4(items);
    }

    private static void playLtnChonAiDay(boolean isGem) throws Exception {
        Object save = mGetSave != null ? mGetSave.invoke(null) : null;
        Object player = (save != null && fSavePlayer != null) ? fSavePlayer.get(save) : null;
        if (player == null) return;
        boolean win = ltnRng.nextBoolean();
        if (isGem && fPlayerGem != null) {
            int cur = fPlayerGem.getInt(player);
            if (cur < 10) {
                xab6.x3u4("Bạn không đủ 10 ngọc!");
                return;
            }
            fPlayerGem.setInt(player, win ? cur + 10 : cur - 10);
            syncHudMoney(player);
            if (mSaveNow != null) mSaveNow.invoke(save);
            xab6.x3u4(win ? "Chọn ai đây: Bạn THẮNG +10 ngọc!" : "Chọn ai đây: Bạn THUA -10 ngọc!");
        } else if (!isGem && fPlayerGold != null) {
            long cur = fPlayerGold.getLong(player);
            if (cur < 10000000L) {
                xab6.x3u4("Bạn không đủ 10 Tr vàng!");
                return;
            }
            fPlayerGold.setLong(player, win ? cur + 10000000L : cur - 10000000L);
            syncHudMoney(player);
            if (mSaveNow != null) mSaveNow.invoke(save);
            xab6.x3u4(win ? "Chọn ai đây: Bạn THẮNG +10 Tr vàng!" : "Chọn ai đây: Bạn THUA -10 Tr vàng!");
        }
    }

    private static void openGroupedMenu(String tag, ArrayList<xav5> cmds, String emptyMsg) throws Exception {
        xvdb menu = (xvdb) fMenu.get(null);
        if (menu == null) return;
        if (cmds.isEmpty()) {
            xab6.x3u4(emptyMsg);
            return;
        }
        xfi1 items = new xfi1(tag);
        for (int i = 0; i < cmds.size(); i++) {
            items.addElement(cmds.get(i));
        }
        items.addElement(new xav5("Đóng", ADMIN_LISTENER, 99, null));
        fMenuShow.setBoolean(menu, false);
        menu.x3u4(items);
    }

    private static void openAdminMenu() throws Exception {
        xvdb menu = (xvdb) fMenu.get(null);
        if (menu == null) return;
        xfi1 items = new xfi1("admin_menu");
        items.addElement(new xav5("Ngọc rồng", ADMIN_LISTENER, 1, null));
        items.addElement(new xav5("Đệ tử", ADMIN_LISTENER, 2, null));
        items.addElement(new xav5("Lấy item", ADMIN_LISTENER, 6, null));
        items.addElement(new xav5("Boss", ADMIN_LISTENER, 3, null));
        items.addElement(new xav5("Mini-Boss", ADMIN_LISTENER, 4, null));
        items.addElement(new xav5("Đóng", ADMIN_LISTENER, 99, null));
        fMenuShow.setBoolean(menu, false);
        menu.x3u4(items);
        showAdminStatsPopup();
    }

    private static void openMiniBossMenu() throws Exception {
        xvdb menu = (xvdb) fMenu.get(null);
        if (menu == null) return;
        xfi1 items = new xfi1("admin_miniboss");
        for (int i = 0; i < MINI_BOSS_NAMES.length; i++) {
            items.addElement(new xav5(MINI_BOSS_NAMES[i], ADMIN_LISTENER, 100 + i, null));
        }
        items.addElement(new xav5("Đóng", ADMIN_LISTENER, 99, null));
        fMenuShow.setBoolean(menu, false);
        menu.x3u4(items);
    }

    private static void giveDragonBalls() throws Exception {
        Object save = mGetSave.invoke(null);
        if (save == null) return;
        Object player = fSavePlayer.get(save);
        if (player == null) {
            xab6.x3u4("Chưa tải dữ liệu nhân vật");
            return;
        }
        Object[] bag = (Object[]) fPlayerBag.get(player);
        if (bag == null) return;

        int added = 0;
        for (int itemId = 14; itemId <= 20; itemId++) {
            Object item = mCreateItem.invoke(null,
                    Integer.valueOf(itemId), Integer.valueOf(1), Integer.valueOf(-1), Integer.valueOf(0));
            if (item == null) continue;
            int slot = ((Integer) mFindSlot.invoke(null, bag, item)).intValue();
            if (slot < 0 || slot >= bag.length) {
                break;
            }
            Object existing = bag[slot];
            boolean isEmpty = (existing == null) || ((Boolean) mItemIsNull.invoke(existing)).booleanValue();
            if (isEmpty) {
                bag[slot] = item;
            } else {
                Field fQty = findField(item.getClass(), "xvkd", int.class, false);
                if (fQty != null) {
                    fQty.setInt(existing, fQty.getInt(existing) + 1);
                }
            }
            added++;
        }
        if (added > 0) {
            if (mSyncBag != null) mSyncBag.invoke(null, player, Boolean.TRUE);
            if (mSaveNow != null) mSaveNow.invoke(save);
            xab6.x3u4("Đã thêm " + added + " viên Ngọc Rồng (1-7 sao)!");
        } else {
            xab6.x3u4("Hành trang đã đầy!");
        }
    }

    private static void returnToGameScr() {
        try {
            if (fGameScr != null && mSwitchToMe != null) {
                Object gs = fGameScr.get(null);
                if (gs != null) mSwitchToMe.invoke(gs);
            }
        } catch (Throwable t) {
            ModLog.logError("AdminMenu.returnToGameScr", t);
        }
    }

    private static void openGameSpeedForm() throws Exception {
        if (mGetInput == null || mShowInput == null || fInputFields == null) {
            xab6.x3u4("Không tìm thấy giao diện nhập tốc độ");
            return;
        }
        String curLabel = "1";
        try {
            Class<?> gs = Class.forName("javax.microedition.shell.GameSpeed");
            int q = ((Integer) gs.getMethod("getMultiplierQuarterUnits").invoke(null)).intValue();
            if (q % 4 == 0) {
                curLabel = String.valueOf(q / 4);
            } else {
                curLabel = String.valueOf(q / 4.0f);
            }
        } catch (Throwable ignored) {}

        Object ci = mGetInput.invoke(null);
        if (ci == null) return;
        mShowInput.invoke(ci, Integer.valueOf(1), "Tốc độ game (1 - 10, hiện tại x" + curLabel + ")");

        Object[] fields = (Object[]) fInputFields.get(ci);
        if (fields != null && fields.length > 0 && fields[0] != null) {
            Object tf = fields[0];
            if (fTfName != null) fTfName.set(tf, "Nhập số cheat (vd: 2 hoặc 2.5)");
            if (mTfSetType != null) mTfSetType.invoke(tf, Integer.valueOf(0));
            if (mTfSetMax != null) mTfSetMax.invoke(tf, Integer.valueOf(5));
            if (mTfSetText != null) mTfSetText.invoke(tf, curLabel);
        }
        if (fInputOk != null && fCmdListener != null) {
            Object okCmd = fInputOk.get(ci);
            if (okCmd != null) fCmdListener.set(okCmd, GAME_SPEED_LISTENER);
        }
        if (fInputCancel != null && fCmdListener != null) {
            Object cancelCmd = fInputCancel.get(ci);
            if (cancelCmd != null) fCmdListener.set(cancelCmd, GAME_SPEED_LISTENER);
        }
    }

    private static void handleGameSpeedSubmit() throws Exception {
        Object ci = mGetInput != null ? mGetInput.invoke(null) : null;
        if (ci == null || fInputFields == null) {
            returnToGameScr();
            return;
        }
        Object[] fields = (Object[]) fInputFields.get(ci);
        String raw = (fields != null && fields.length > 0) ? readFieldText(fields[0]) : "";
        returnToGameScr();
        if (raw.isEmpty()) {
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
        int quarterUnits = (int) Math.round(speed * 4.0);
        if (quarterUnits < 4) quarterUnits = 4;
        if (quarterUnits > 40) quarterUnits = 40;
        Class<?> gs = Class.forName("javax.microedition.shell.GameSpeed");
        gs.getMethod("setMultiplierQuarterUnits", int.class).invoke(null, Integer.valueOf(quarterUnits));
        String disp = (quarterUnits % 4 == 0) ? String.valueOf(quarterUnits / 4) : String.valueOf(quarterUnits / 4.0f);
        ModLog.log("Set GameSpeed x" + disp + " (quarterUnits=" + quarterUnits + ")");
        xab6.x3u4("Đã chỉnh tốc độ game: x" + disp);
    }

    private static void openGetItemForm() throws Exception {
        if (mGetInput == null || mShowInput == null || fInputFields == null) {
            xab6.x3u4("Không tìm thấy giao diện nhập item");
            return;
        }
        Object ci = mGetInput.invoke(null);
        if (ci == null) return;
        mShowInput.invoke(ci, Integer.valueOf(4), "Lấy item");

        Object[] fields = (Object[]) fInputFields.get(ci);
        if (fields == null || fields.length < 4) return;

        String[] labels = {"Id Item", "ID OPTION", "PARAM", "Số lượng"};
        String[] defaults = {"", "", "", ""};
        int[] maxLens = {6, 6, 10, 9};
        for (int i = 0; i < 4; i++) {
            Object tf = fields[i];
            if (tf == null) continue;
            if (fTfName != null) fTfName.set(tf, labels[i]);
            if (mTfSetType != null) mTfSetType.invoke(tf, Integer.valueOf(0));
            if (mTfSetMax != null) mTfSetMax.invoke(tf, Integer.valueOf(maxLens[i]));
            if (mTfSetText != null) mTfSetText.invoke(tf, defaults[i]);
        }

        if (fInputOk != null && fCmdListener != null) {
            Object okCmd = fInputOk.get(ci);
            if (okCmd != null) fCmdListener.set(okCmd, GET_ITEM_LISTENER);
        }
        if (fInputCancel != null && fCmdListener != null) {
            Object cancelCmd = fInputCancel.get(ci);
            if (cancelCmd != null) fCmdListener.set(cancelCmd, GET_ITEM_LISTENER);
        }
        ModLog.log("Opened GetItem form (xy1y)");
    }

    private static String readFieldText(Object tf) throws Exception {
        if (tf == null || mTfGetText == null) return "";
        Object val = mTfGetText.invoke(tf);
        return val == null ? "" : ((String) val).trim();
    }

    private static void handleGetItemSubmit() throws Exception {
        if (mGetInput == null || fInputFields == null) return;
        Object ci = mGetInput.invoke(null);
        if (ci == null) return;
        Object[] fields = (Object[]) fInputFields.get(ci);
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
        if (mItemTemplate != null) {
            if (itemId < 0 || itemId > Short.MAX_VALUE) {
                xab6.x3u4("Id Item không hợp lệ: " + itemId);
                return;
            }
            Object tpl = mItemTemplate.invoke(null, Short.valueOf((short) itemId));
            if (tpl == null) {
                xab6.x3u4("Không tìm thấy item ID: " + itemId);
                return;
            }
            if (fItemTplName != null) {
                String n = (String) fItemTplName.get(tpl);
                if (n != null && n.length() > 0) itemName = n;
            }
        }

        Object save = mGetSave.invoke(null);
        if (save == null) return;
        Object player = fSavePlayer.get(save);
        if (player == null) {
            xab6.x3u4("Chưa tải dữ liệu nhân vật");
            return;
        }
        Object[] bag = (Object[]) fPlayerBag.get(player);
        if (bag == null) return;

        // Reuse shop default options when available (parity with Input.java GET_IT)
        Object item = null;
        if (mShopItem != null) {
            try {
                item = mShopItem.invoke(null, Integer.valueOf(itemId));
            } catch (Throwable ignored) {}
        }
        if (item == null) {
            item = mCreateItem.invoke(null,
                    Integer.valueOf(itemId), Integer.valueOf(qty), Integer.valueOf(-1), Integer.valueOf(0));
        } else if (fItemQty != null) {
            fItemQty.setInt(item, qty);
        }
        if (item == null) {
            xab6.x3u4("Không tạo được item ID: " + itemId);
            return;
        }
        if (optId >= 0 && mItemAddOpt != null) {
            mItemAddOpt.invoke(item, Integer.valueOf(optId), Integer.valueOf(param));
        }

        int slot = ((Integer) mFindSlot.invoke(null, bag, item)).intValue();
        if (slot < 0 || slot >= bag.length) {
            xab6.x3u4("Hành trang đã đầy!");
            return;
        }
        Object existing = bag[slot];
        boolean isEmpty = (existing == null) || ((Boolean) mItemIsNull.invoke(existing)).booleanValue();
        if (isEmpty) {
            bag[slot] = item;
        } else if (fItemQty != null) {
            long total = ((long) fItemQty.getInt(existing)) + ((long) qty);
            fItemQty.setInt(existing, total > Integer.MAX_VALUE ? Integer.MAX_VALUE : (int) total);
        }

        if (mSyncBag != null) mSyncBag.invoke(null, player, Boolean.TRUE);
        if (mSaveNow != null) mSaveNow.invoke(save);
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
            if (mAddPopup == null) return;
            if (dummyNpc == null && ctorNpc != null) {
                dummyNpc = ctorNpc.newInstance(
                        Integer.valueOf(-1), Integer.valueOf(0), Integer.valueOf(0),
                        Integer.valueOf(0), Integer.valueOf(0), Integer.valueOf(0));
            }
            activeAdminPopup = mAddPopup.invoke(null, text, Integer.valueOf(100000), dummyNpc);
        } catch (Throwable t) {
            ModLog.logError("AdminMenu.showWarningPopup", t);
        }
    }

    private static void openPetSelectMenu() throws Exception {
        xvdb menu = (xvdb) fMenu.get(null);
        if (menu == null) return;
        xfi1 items = new xfi1("admin_pet_select");
        for (int i = 0; i < PET_TYPE_NAMES.length; i++) {
            items.addElement(new xav5(PET_TYPE_NAMES[i], ADMIN_LISTENER, 200 + i, null));
        }
        items.addElement(new xav5("Đóng", ADMIN_LISTENER, 99, null));
        fMenuShow.setBoolean(menu, false);
        menu.x3u4(items);
        showWarningPopup("|0|CẢNH BÁO: Hãy tháo hết đồ đệ tử ra trước khi đổi!\n(Đổi đệ tử sẽ xoá toàn bộ đồ đang mặc và túi đồ của đệ tử!)");
    }

    private static boolean hasAnyEquippedItem(Object arrObj) {
        if (!(arrObj instanceof Object[])) return false;
        Object[] arr = (Object[]) arrObj;
        for (int i = 0; i < arr.length; i++) {
            Object it = arr[i];
            if (it == null) continue;
            if (mItemIsNull != null) {
                try {
                    if (!((Boolean) mItemIsNull.invoke(it)).booleanValue()) return true;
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
        Object save = mGetSave != null ? mGetSave.invoke(null) : null;
        Object player = (save != null && fSavePlayer != null) ? fSavePlayer.get(save) : null;
        if (player == null) {
            xab6.x3u4("Chưa tải dữ liệu nhân vật");
            return;
        }
        boolean hasPet = fPlayerHasPet != null && fPlayerHasPet.getBoolean(player);
        if (hasPet) {
            byte fusion = fPlayerFusion != null ? fPlayerFusion.getByte(player) : 0;
            if (fusion != 0) {
                xab6.x3u4("Vui lòng tách hợp thể trước khi đổi đệ tử!");
                return;
            }
            if (fPetBody != null && hasAnyEquippedItem(fPetBody.get(player))) {
                xab6.x3u4("Vui lòng tháo hết đồ đệ tử ra trước khi đổi!");
                return;
            }
        }
        if (mCreatePetType != null) {
            byte gender = 0;
            if (fPlayerGender != null) {
                byte g = fPlayerGender.getByte(player);
                if (g >= 0 && g <= 2) gender = g;
            }
            if (petType == 2) gender = 0;
            else if (petType == 3) gender = 2;
            else if (petType == 4) gender = 1;
            mCreatePetType.invoke(null, player, Byte.valueOf((byte) petType), Byte.valueOf(gender));
            if (mSaveNow != null && save != null) mSaveNow.invoke(save);
            ModLog.log("Created pet type=" + petType + " (" + PET_TYPE_NAMES[petType] + ") gender=" + gender);
            xab6.x3u4("Đã nhận " + PET_TYPE_NAMES[petType] + "! (Nhớ tháo đồ trước khi đổi)");
        } else if (petType == 0 && mCreatePet != null) {
            mCreatePet.invoke(null);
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
            if (mMapInfo != null) {
                String[] info = (String[]) mMapInfo.invoke(null, Integer.valueOf(mapId));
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
        if (getBool(fBFlagX1uf, b)) {
            if (s.startsWith("số 4")) return 1;
            if (s.startsWith("số 3")) return 2;
            if (s.startsWith("số 2")) return 3;
            if (s.startsWith("số 1")) return 4;
            if (s.startsWith("tđt") || s.startsWith("tiểu đội trưởng")) return 5;
            return 6;
        }
        if (getBool(fBFlagX1dy, b)) {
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
        if (getBool(fBFlagXuhh, b)) {
            if (s.startsWith("xên hoàn thiện")) return 61;
            if (s.startsWith("xên con")) return 62;
            return 63;
        }
        if (getBool(fBFlagXss0, b) || s.equals("xên bọ hung") || s.equals("xên hoàn thiện") || s.equals("siêu xên hoàn thiện")) return 60;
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
        if (getBool(fBFlagX1uf, b)) return "tdst_namek_" + s;
        if (getBool(fBFlagX1dy, b)) return "tdst_fide_" + s;
        if (getBool(fBFlagXuhh, b)) {
            if (s.equals("xên hoàn thiện")) return "vodai_xen_hoan_thien";
            if (s.equals("siêu bọ hung")) return "vodai_sieu_bo_hung";
            if (s.startsWith("xên con")) return "vodai_xen_con";
            return "vodai_" + s;
        }
        if (getBool(fBFlagXss0, b)) return "xen_bo_hung";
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
        if (getBool(fBFlagX1uf, b)) {
            if (s.equals("số 4")) return "Số 4 Namek";
            if (s.equals("số 3")) return "Số 3 Namek";
            if (s.equals("số 2")) return "Số 2 Namek";
            if (s.equals("số 1")) return "Số 1 Namek";
            if (s.equals("tiểu đội trưởng")) return "TĐT Namek";
            return name + " Namek";
        }
        if (getBool(fBFlagX1dy, b)) {
            if (s.equals("số 4")) return "Số 4";
            if (s.equals("số 3")) return "Số 3";
            if (s.equals("số 2")) return "Số 2";
            if (s.equals("số 1")) return "Số 1";
            if (s.equals("tiểu đội trưởng")) return "TĐT";
            return name;
        }
        if (getBool(fBFlagXuhh, b) && s.equals("xên hoàn thiện")) {
            return "Xên hoàn thiện (Võ đài)";
        }
        return name;
    }

    private static Object getSavePlayer() {
        try {
            if (mGetSave == null || fSavePlayer == null) return null;
            Object save = mGetSave.invoke(null);
            return save != null ? fSavePlayer.get(save) : null;
        } catch (Throwable ignored) {
            return null;
        }
    }

    private static boolean getBool(Field f, Object o) {
        if (f == null || o == null) return false;
        try {
            return f.getBoolean(o);
        } catch (Throwable ignored) {
            return false;
        }
    }

    private static long getLong(Field f, Object o) {
        if (f == null || o == null) return 0L;
        try {
            return f.getLong(o);
        } catch (Throwable ignored) {
            return 0L;
        }
    }

    private static BossState computeBossState(Object b, Object savePlayer) throws Exception {
        int slot = fBSlot != null ? fBSlot.getInt(b) : -1;
        int mapId = fBMapId != null ? fBMapId.getInt(b) : -1;
        int currX = fBCurrX != null ? fBCurrX.getInt(b) : 0;
        int spawnX = fBSpawnX != null ? fBSpawnX.getInt(b) : 0;
        int currY = fBCurrY != null ? fBCurrY.getInt(b) : 336;
        int tx = currX > 0 ? currX : (spawnX > 0 ? spawnX : 200);
        int ty = currY > 0 ? currY : 336;
        long maxHp = fBMaxHp != null ? fBMaxHp.getLong(b) : 0L;

        boolean canSpawn = false;
        if (mapId >= 0) {
            if (mBossCanSpawn != null && savePlayer != null) {
                try {
                    canSpawn = ((Boolean) mBossCanSpawn.invoke(null, b, savePlayer, Integer.valueOf(mapId))).booleanValue();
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
        if (getBool(fBFlagXfxq, b) && getLong(fBHpXf2c, b) > 0L) {
            hp = getLong(fBHpXf2c, b);
        } else if (getBool(fBFlagX1uf, b) && getLong(fBHpXku6, b) > 0L) {
            hp = getLong(fBHpXku6, b);
        } else if (getBool(fBFlagX1dy, b) && getLong(fBHpXuhh, b) > 0L) {
            hp = getLong(fBHpXuhh, b);
        } else if ((getBool(fBFlagXrzw, b) || getBool(fBFlagXku6, b)) && getLong(fBHpXv43, b) > 0L) {
            hp = getLong(fBHpXv43, b);
        } else if (getBool(fBFlagXuhh, b)) {
            strictZeroIsDead = true;
            hp = getLong(fBHpXfi1, b);
        } else if (getBool(fBFlagX4j7, b) && getLong(fBHpXeul, b) > 0L) {
            hp = getLong(fBHpXeul, b);
        } else if (getBool(fBFlagX5x9, b) && getLong(fBHpX9oi, b) > 0L) {
            hp = getLong(fBHpX9oi, b);
        } else if (getBool(fBFlagXv43, b)) {
            strictZeroIsDead = true;
            hp = getLong(fBHpX7p7, b);
        } else if ((getBool(fBFlagXh52, b) || getBool(fBFlagXma4, b)) && getLong(fBHpXwro, b) > 0L) {
            hp = getLong(fBHpXwro, b);
        } else if (getBool(fBFlagXss0, b)) {
            strictZeroIsDead = true;
            hp = getLong(fBossBlackHp, null);
        } else if (getBool(fBFlagXpwz, b)) {
            strictZeroIsDead = true;
            hp = getLong(fBHpX8g2, b);
        } else if (getBool(fBFlagXqdt, b)) {
            strictZeroIsDead = true;
            hp = getLong(fBHpXi3g, b);
        } else if (getBool(fBFlagXm61, b) || getBool(fBFlagXfi1, b)) {
            strictZeroIsDead = true;
            hp = getLong(fBHpXjjh, b);
        } else if (getBool(fBFlagXaqf, b) && getLong(fBHpX652, b) > 0L) {
            hp = getLong(fBHpX652, b);
        }

        boolean alive = mapId >= 0 && canSpawn && (!strictZeroIsDead || hp > 0L) && (hp > 0L);
        boolean hasLiveChar = false;
        if (mBossLiveChar != null && slot >= 0) {
            try {
                Object live = mBossLiveChar.invoke(null, Integer.valueOf(slot));
                if (live != null) {
                    hasLiveChar = true;
                    long liveHp = fCharHp != null ? fCharHp.getLong(live) : hp;
                    long liveMax = fCharMaxHp != null ? fCharMaxHp.getLong(live) : maxHp;
                    int liveStatus = fCharStatus != null ? fCharStatus.getInt(live) : 1;
                    boolean liveActive = fCharActive == null || fCharActive.getBoolean(live);
                    hp = liveHp;
                    if (liveMax > 0L) maxHp = liveMax;
                    if (liveHp <= 0L || liveStatus == 5 || liveStatus == 14 || !liveActive) {
                        alive = false;
                    } else if (canSpawn && mapId >= 0) {
                        alive = true;
                        int lx = fCharX != null ? fCharX.getInt(live) : 0;
                        int ly = fCharY != null ? fCharY.getInt(live) : 0;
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
        if (mBossEnsureInit != null) {
            try { mBossEnsureInit.invoke(null); } catch (Throwable ignored) {}
        }
        Object panel = fPanel.get(null);
        if (panel == null) return;
        xfi1 topVec = (xfi1) fPanelTopVec.get(panel);
        if (topVec == null) return;
        topVec.removeAllElements();
        bossTargets.clear();

        Object savePlayer = getSavePlayer();
        Object[] arr = (Object[]) fBossArr.get(null);
        int count = fBossCount.getInt(null);
        Object[] parts = fParts != null ? (Object[]) fParts.get(null) : null;
        int maxPartLen = parts != null ? parts.length : 0;

        ArrayList<BossEntry> kept = new ArrayList<BossEntry>();
        HashMap<String, Integer> keyToPos = new HashMap<String, Integer>();

        if (arr != null) {
            int limit = Math.min(count, arr.length);
            for (int i = 0; i < limit; i++) {
                Object b = arr[i];
                if (b == null) continue;
                String name = (String) fBName.get(b);
                if (name == null || name.length() == 0) continue;
                String nameLower = name.toLowerCase().trim();

                int tplId = fBTplId != null ? fBTplId.getInt(b) : 0;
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

                int rawMapId = fBMapId != null ? fBMapId.getInt(b) : -1;
                BossState st = computeBossState(b, savePlayer);

                int head = fBHead != null ? fBHead.getInt(b) : 0;
                int body = fBBody != null ? fBBody.getInt(b) : -1;
                int leg = fBLeg != null ? fBLeg.getInt(b) : -1;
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
                    kept.add(candidate);
                } else {
                    // Collapse form 2/3 and duplicate boss slots, preferring an alive form
                    String key = canonicalBossKey(b, nameLower);
                    Integer existingPos = keyToPos.get(key);
                    if (existingPos == null) {
                        keyToPos.put(key, Integer.valueOf(kept.size()));
                        kept.add(candidate);
                    } else {
                        BossEntry cur = kept.get(existingPos.intValue());
                        boolean replace = false;
                        if (!cur.alive && candidate.alive) {
                            replace = true;
                        } else if (cur.alive == candidate.alive && candidate.alive && candidate.index > cur.index) {
                            // Prefer latest active form if both somehow report alive
                            replace = false;
                        }
                        if (replace) {
                            kept.set(existingPos.intValue(), candidate);
                        }
                    }
                }
            }
        }

        if (miniIdx == -1 && kept.size() > 1) {
            java.util.Collections.sort(kept, new java.util.Comparator<BossEntry>() {
                public int compare(BossEntry a, BossEntry c) {
                    int oa = worldBossOrder(a.bossObj, a.name.toLowerCase());
                    int oc = worldBossOrder(c.bossObj, c.name.toLowerCase());
                    if (oa != oc) return oa < oc ? -1 : 1;
                    return a.index < c.index ? -1 : (a.index > c.index ? 1 : 0);
                }
            });
        }

        int rank = 1;
        int logged = 0;

        for (int idx = 0; idx < kept.size(); idx++) {
            BossEntry e = kept.get(idx);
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

            Object row = cXorn.getDeclaredConstructor().newInstance();
            fTopRank.setInt(row, rank++);
            fTopId.setInt(row, topId);
            fTopHead.setInt(row, e.head);
            fTopHeadIcon.setInt(row, -1);
            if (fTopBody != null) fTopBody.setShort(row, (short) e.body);
            if (fTopLeg != null) fTopLeg.setShort(row, (short) e.leg);
            fTopName.set(row, e.name);
            fTopInfo.set(row, info);
            fTopInfo2.set(row, info2);

            bossTargets.put(Integer.valueOf(topId), bt);
            topVec.addElement(row);
        }

        if (topVec.isEmpty()) {
            xab6.x3u4("Chưa có dữ liệu boss trong nhóm này");
            return;
        }

        fPanelTitle.set(panel, title);
        mPanelSetTop.invoke(panel, Byte.valueOf((byte) 0));
        mPanelShow.invoke(panel);
    }

    private static boolean isValidPart(Object[] parts, int id) {
        if (parts == null) return true;
        if (id < 0 || id >= parts.length) return false;
        Object part = parts[id];
        if (part == null) return false;
        if (fPartPi != null) {
            try {
                Object[] pi = (Object[]) fPartPi.get(part);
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
            BossTarget bt = bossTargets.get(Integer.valueOf(topId));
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
            Object panel = fPanel.get(null);
            if (panel != null) {
                if (mPanelHide != null) mPanelHide.invoke(panel);
                if (fPanelIsShow != null) fPanelIsShow.setBoolean(panel, false);
            }
            if (mTeleport != null) {
                String mapName = getMapName(targetMap);
                mTeleport.invoke(null, Integer.valueOf(targetMap), Integer.valueOf(targetX), Integer.valueOf(targetY));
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
        Field fItemId = null;
        for (int i = 0; i < arr.length; i++) {
            Object it = arr[i];
            if (it == null) continue;
            try {
                if (mItemIsNull != null && ((Boolean) mItemIsNull.invoke(it)).booleanValue()) continue;
                if (fItemId == null) fItemId = findField(it.getClass(), "x3u4", int.class, false);
                if (fItemId == null) continue;
                int id = fItemId.getInt(it);
                if (id >= 1048 && id <= 1062) return true;
            } catch (Throwable ignored) {}
        }
        return false;
    }

    private static void syncThienSuUnlock() {
        thienSuTick++;
        if (thienSuTick % 15 != 0) return;
        if (fPlayerUnlockMask == null) return;
        try {
            Object player = getSavePlayer();
            if (player == null) return;
            boolean has = false;
            if (fPlayerBody != null && hasThienSuItem((Object[]) fPlayerBody.get(player))) {
                has = true;
            } else if (fPlayerBag != null && hasThienSuItem((Object[]) fPlayerBag.get(player))) {
                has = true;
            }
            int mask = fPlayerUnlockMask.getInt(player);
            int next = has ? (mask | 2) : (mask & ~2);
            if (next != mask) {
                fPlayerUnlockMask.setInt(player, next);
            }
        } catch (Throwable ignored) {}
    }

    // --- Native Focus Boss HUD Button directly below Đậu Thần (Pea) button ---
    private static boolean isFocusBossButtonVisible() {
        try {
            if (!resolved) return false;
            if (fCurrScr != null) {
                Object cur = fCurrScr.get(null);
                if (cur == null || !"x.x1at".equals(cur.getClass().getName())) return false;
            }
            if (fTouchAnalog != null && fTouchAnalog.getInt(null) == 0) return false;
            if (mGetMyChar != null) {
                Object myChar = mGetMyChar.invoke(null);
                if (myChar == null) return false;
                if (fCharStatus != null && fCharStatus.getInt(myChar) == 14) return false;
            }
            if (fMenu != null && fMenuShow != null) {
                Object menu = fMenu.get(null);
                if (menu != null && fMenuShow.getBoolean(menu)) return false;
            }
            if (fPanel != null && fPanelIsShow != null) {
                Object panel = fPanel.get(null);
                if (panel != null && fPanelIsShow.getBoolean(panel)) return false;
            }
            if (fCurrPopup != null && fCurrPopup.get(null) != null) return false;
            return fPeaX != null && fPeaY != null;
        } catch (Throwable ignored) {
            return false;
        }
    }

    private static void getFocusBossCenter(int[] out) throws Exception {
        int peaX = fPeaX.getInt(null) + 20;
        int peaY = fPeaY.getInt(null) + 24;
        int gameH = fGameH != null ? fGameH.getInt(null) : 0;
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
        if (mCreateRGBImage == null) return null;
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
            Object img = mCreateRGBImage.invoke(null, pixels, Integer.valueOf(dstW), Integer.valueOf(dstH), Boolean.TRUE);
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
            if (!resolved) resolve();
            if (fPeaX == null || fPeaY == null || mIsPtrHoldIn == null) return;
            if (fTouchAnalog != null && fTouchAnalog.getInt(null) != 1) {
                focusBossPressed = false;
                return;
            }
            getFocusBossCenter(focusBossPos);
            int bx = focusBossPos[0];
            int by = focusBossPos[1];
            boolean inside = ((Boolean) mIsPtrHoldIn.invoke(null,
                    Integer.valueOf(bx - 16), Integer.valueOf(by - 16),
                    Integer.valueOf(32), Integer.valueOf(32))).booleanValue();
            if (inside) {
                if (mGetMyChar != null) {
                    Object myChar = mGetMyChar.invoke(null);
                    if (myChar == null || (fCharStatus != null && fCharStatus.getInt(myChar) == 14)) {
                        focusBossPressed = false;
                        return;
                    }
                }
                focusBossPressed = true;
                if (fPtrDown != null) fPtrDown.setBoolean(null, false);
                boolean isClick = fPtrClick != null && fPtrClick.getBoolean(null);
                boolean isRel = fPtrRelease != null && fPtrRelease.getBoolean(null);
                if (isClick && isRel) {
                    if (fPtrRelease != null) fPtrRelease.setBoolean(null, false);
                    if (fPtrClick != null) fPtrClick.setBoolean(null, false);
                    if (fPtrDown != null) fPtrDown.setBoolean(null, false);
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
            if (mGetMyChar == null || fMapChars == null || fCharId == null) return;
            Object myChar = mGetMyChar.invoke(null);
            if (myChar == null) return;
            Object myPet = fMyPet != null ? fMyPet.get(null) : null;
            int myId = fCharId.getInt(myChar);
            xfi1 chars = (xfi1) fMapChars.get(null);
            if (chars == null || chars.isEmpty()) {
                return;
            }
            ArrayList<Object> bosses = new ArrayList<Object>();
            int n = chars.size();
            for (int i = 0; i < n; i++) {
                Object c = chars.elementAt(i);
                if (c == null || c == myChar || c == myPet) continue;
                int cid = fCharId.getInt(c);
                if (cid >= 0 || cid == -myId) continue;
                long hp = fCharHp != null ? fCharHp.getLong(c) : 1L;
                int st = fCharStatus != null ? fCharStatus.getInt(c) : 1;
                if (hp <= 0L || st == 5 || st == 14) continue;
                bosses.add(c);
            }
            if (bosses.isEmpty()) {
                return;
            }
            lastFocusBossIdx = (lastFocusBossIdx + 1) % bosses.size();
            Object target = bosses.get(lastFocusBossIdx);
            if (mCharFocusManual != null) {
                mCharFocusManual.invoke(myChar, target);
            }
            if (fCharFocus != null) fCharFocus.set(myChar, target);
            if (fMobFocus != null) fMobFocus.set(myChar, null);
            if (fNpcFocus != null) fNpcFocus.set(myChar, null);
            if (fCharManualFocus != null) fCharManualFocus.setBoolean(null, true);
            if (fCharFocusLockUntil != null) {
                long nowMs = (mSysTime != null)
                        ? ((Long) mSysTime.invoke(null)).longValue()
                        : System.currentTimeMillis();
                fCharFocusLockUntil.setLong(myChar, nowMs + 30000L);
            }
        } catch (Throwable t) {
            ModLog.logError("AdminMenu.focusNextBoss", t);
        }
    }

    public static void paintFocusBossNative(Object xrinObj) {
        try {
            if (!resolved) resolve();
            if (xrinObj == null || mXrinDrawImg == null || fPeaX == null || fPeaY == null) return;
            getFocusBossCenter(focusBossPos);
            int bx = focusBossPos[0];
            int by = focusBossPos[1];
            Object btnImg = (focusBossPressed && fBtnImgFocus != null)
                    ? fBtnImgFocus.get(null)
                    : (fBtnImgNormal != null ? fBtnImgNormal.get(null) : null);
            if (btnImg != null) {
                mXrinDrawImg.invoke(xrinObj, btnImg, Integer.valueOf(bx), Integer.valueOf(by), Integer.valueOf(3));
            }
            int zoom = Math.max(1, fZoomLevel != null ? fZoomLevel.getInt(null) : 1);
            Object iconImg = getFocusBossNativeIcon(zoom);
            if (iconImg != null) {
                int iy = focusBossPressed ? (by + 1) : by;
                mXrinDrawImg.invoke(xrinObj, iconImg, Integer.valueOf(bx), Integer.valueOf(iy), Integer.valueOf(3));
            }
        } catch (Throwable t) {
            ModLog.logError("AdminMenu.paintFocusBossNative", t);
        }
    }

    // --- Quick map teleport via chat: m5 -> Map 5, m10 -> Map 10, all maps ---
    public static boolean handleChatMapCommand(String s) {
        if (s == null) return false;
        try {
            if (!resolved || mGetChatTf == null || fChatTfShow == null) return false;
            Object chatTf = mGetChatTf.invoke(null);
            if (chatTf == null || !fChatTfShow.getBoolean(chatTf)) return false;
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
            if (mMapInfo != null) {
                String[] info = (String[]) mMapInfo.invoke(null, Integer.valueOf(mapId));
                if (info == null) {
                    xab6.x3u4("Không tìm thấy map " + mapId);
                    return;
                }
            }
            if (mTeleport != null) {
                String mapName = getMapName(mapId);
                mTeleport.invoke(null, Integer.valueOf(mapId), Integer.valueOf(300), Integer.valueOf(336));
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

    private static SharedPreferences getModPrefs() {
        try {
            Context ctx = javax.microedition.util.ContextHolder.getAppContext();
            if (ctx != null) {
                return ctx.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE);
            }
        } catch (Throwable ignored) {}
        return null;
    }

    public static boolean isCheatUnlocked() {
        try {
            SharedPreferences sp = getModPrefs();
            if (sp != null) return sp.getBoolean(PREF_CHEAT_UNLOCKED, false);
        } catch (Throwable ignored) {}
        return cheatUnlockedFallback;
    }

    public static void setCheatUnlocked(boolean unlocked) {
        cheatUnlockedFallback = unlocked;
        try {
            SharedPreferences sp = getModPrefs();
            if (sp != null) sp.edit().putBoolean(PREF_CHEAT_UNLOCKED, unlocked).apply();
        } catch (Throwable ignored) {}
    }

    private static void closeDialogSafe() {
        try {
            if (mCloseDialog != null) mCloseDialog.invoke(null);
        } catch (Throwable ignored) {}
    }

    public static void openDisableCheatConfirm() {
        try {
            resolve();
            if (mShowDialog != null) {
                xav5 yes = new xav5("Tắt cheat", ADMIN_LISTENER, 450, null);
                xav5 no = new xav5("Từ chối", ADMIN_LISTENER, 451, null);
                mShowDialog.invoke(null, "Cheat chán rồi hả con!", yes, no);
            }
        } catch (Throwable ignored) {}
    }

    public static String checkDhvtCooldownMsg() {
        long last = dhvtLastRegFallback;
        try {
            SharedPreferences sp = getModPrefs();
            if (sp != null) last = sp.getLong(PREF_DHVT_LAST_REG, 0L);
        } catch (Throwable ignored) {}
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
        long now = System.currentTimeMillis();
        dhvtLastRegFallback = now;
        try {
            SharedPreferences sp = getModPrefs();
            if (sp != null) sp.edit().putLong(PREF_DHVT_LAST_REG, now).apply();
        } catch (Throwable ignored) {}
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
        bfRevive[free] = BOSS_RESPAWN_RNG.nextBoolean();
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
        if (fBName != null) fBName.set(chilledXzs3, name);
        if (fBHead != null) fBHead.setInt(chilledXzs3, head);
        if (fBBody != null) fBBody.setInt(chilledXzs3, body);
        if (fBLeg != null) fBLeg.setInt(chilledXzs3, leg);
        if (fBMaxHp != null) fBMaxHp.setLong(chilledXzs3, hp);
        if (fBHpXf2c != null) fBHpXf2c.setLong(chilledXzs3, useHp);
        if (fBFlagXfxq != null) fBFlagXfxq.setBoolean(chilledXzs3, true);
        if (fBFlagXe1a != null) fBFlagXe1a.setBoolean(chilledXzs3, true);
        if (fBExpireX8mt != null) fBExpireX8mt.setLong(chilledXzs3, Long.MAX_VALUE);
        if (fBDmg != null) fBDmg.setInt(chilledXzs3, dmg);
        if (fBMapId != null) fBMapId.setInt(chilledXzs3, 163);
        if (fBSpawnX != null) fBSpawnX.setInt(chilledXzs3, spawnX);
    }

    private static void ensureChilledBossRegistered() throws Exception {
        if (chilledXzs3 != null) return;
        if (ctorXzs3 == null || fBossArr == null || fBossCount == null) return;
        if (mBossEnsureInit != null) mBossEnsureInit.invoke(null);
        Object[] arr = (Object[]) fBossArr.get(null);
        int cnt = fBossCount.getInt(null);
        if (arr == null || cnt >= arr.length) return;
        chilledXzs3 = ctorXzs3.newInstance(
                Integer.valueOf(-1), Integer.valueOf(-1), Integer.valueOf(-926), Integer.valueOf(0),
                Integer.valueOf(163), Integer.valueOf(2), "Chilled",
                Integer.valueOf(1024), Integer.valueOf(1025), Integer.valueOf(1026),
                Long.valueOf(150000000L), Integer.valueOf(35000), Integer.valueOf(804));
        chilledSlot = cnt;
        if (fBSlot != null) fBSlot.setInt(chilledXzs3, chilledSlot);
        configureChilledForm(1, 804, true);
        arr[cnt] = chilledXzs3;
        fBossCount.setInt(null, cnt + 1);
    }

    private static void dropChilledRewards(int form, int dx, int dy) {
        try {
            if (mDropItemPlain != null) {
                mDropItemPlain.invoke(null, Integer.valueOf(190), Integer.valueOf(32000),
                        Integer.valueOf(dx - 20), Integer.valueOf(dy));
            }
            if (mDropItemOpts != null) {
                int costumeId = (form == 1) ? 985 : 986;
                int atkPct = (form == 1) ? 12 : 15;
                int[] optIds = {50, 106, 154, 93};
                int[] optParams = {atkPct, 0, 0, 7};
                mDropItemOpts.invoke(null, Integer.valueOf(costumeId), Integer.valueOf(1),
                        optIds, optParams, Integer.valueOf(dx + 20), Integer.valueOf(dy));
            }
        } catch (Throwable ignored) {}
    }

    private static void syncChilledBoss() {
        chilledTick++;
        if (chilledTick % 10 != 0) return;
        try {
            ensureChilledBossRegistered();
            if (chilledXzs3 == null || mBossSpawnChar == null || fMapIdStatic == null || fMapChars == null) return;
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
            int mapId = fMapIdStatic.getInt(null);
            if (mapId != 163) {
                chilledSpawnedOnMap = false;
                chilledWasSeenAlive = false;
                return;
            }
            xfi1 chars = (xfi1) fMapChars.get(null);
            if (chars == null) return;
            int targetCid = -20000 - chilledSlot;
            Object live = null;
            for (int i = 0; i < chars.size(); i++) {
                Object c = chars.elementAt(i);
                if (c != null && fCharId != null && fCharId.getInt(c) == targetCid) {
                    live = c;
                    break;
                }
            }
            if (!chilledSpawnedOnMap) {
                if (live == null) {
                    configureChilledForm(chilledForm, chilledCurrentX, false);
                    mBossSpawnChar.invoke(null, chilledXzs3);
                    if (chilledCurrentHp > 0L && fCharHp != null) {
                        for (int i = 0; i < chars.size(); i++) {
                            Object c = chars.elementAt(i);
                            if (c != null && fCharId != null && fCharId.getInt(c) == targetCid) {
                                if (fCharHp.getLong(c) > chilledCurrentHp) {
                                    fCharHp.setLong(c, chilledCurrentHp);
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
                long hp = fCharHp != null ? fCharHp.getLong(live) : 1L;
                int st = fCharStatus != null ? fCharStatus.getInt(live) : 1;
                if (hp > 0L && st != 5 && st != 14) {
                    chilledWasSeenAlive = true;
                    chilledCurrentHp = hp;
                    if (fCharX != null) chilledCurrentX = fCharX.getInt(live);
                    if (fBHpXf2c != null) fBHpXf2c.setLong(chilledXzs3, hp);
                    if (chilledPendingTransformChat && mCharChat != null) {
                        chilledPendingTransformChat = false;
                        try { mCharChat.invoke(live, "Ác quỷ biến hình, hãy aaa..."); } catch (Throwable ignored) {}
                        chilledNextChatAt = now + 5000L;
                    } else if (mCharChat != null && now >= chilledNextChatAt) {
                        String q = CHILLED_CHAT[BOSS_RESPAWN_RNG.nextInt(CHILLED_CHAT.length)];
                        try { mCharChat.invoke(live, q); } catch (Throwable ignored) {}
                        chilledNextChatAt = now + 4500L + BOSS_RESPAWN_RNG.nextInt(3000);
                    }
                    return;
                }
            }
            if (!chilledWasSeenAlive) {
                if (live == null) {
                    configureChilledForm(chilledForm, chilledCurrentX, false);
                    mBossSpawnChar.invoke(null, chilledXzs3);
                    if (chilledCurrentHp > 0L && fCharHp != null) {
                        for (int i = 0; i < chars.size(); i++) {
                            Object c = chars.elementAt(i);
                            if (c != null && fCharId != null && fCharId.getInt(c) == targetCid) {
                                if (fCharHp.getLong(c) > chilledCurrentHp) {
                                    fCharHp.setLong(c, chilledCurrentHp);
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
                if (fCharX != null) dx = fCharX.getInt(live);
                if (fCharY != null) dy = fCharY.getInt(live);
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
                mBossSpawnChar.invoke(null, chilledXzs3);
                for (int i = 0; i < chars.size(); i++) {
                    Object c = chars.elementAt(i);
                    if (c != null && fCharId != null && fCharId.getInt(c) == targetCid) {
                        if (mCharChat != null) {
                            try { mCharChat.invoke(c, "Ác quỷ biến hình, hãy aaa..."); } catch (Throwable ignored) {}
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
                if (fBHpXf2c != null) fBHpXf2c.setLong(chilledXzs3, 0L);
                if (fBFlagXfxq != null) fBFlagXfxq.setBoolean(chilledXzs3, false);
                if (fBFlagXe1a != null) fBFlagXe1a.setBoolean(chilledXzs3, false);
                if (fBExpireX8mt != null) fBExpireX8mt.setLong(chilledXzs3, 0L);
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
        if (fBName != null) fBName.set(babyXzs3, name);
        if (fBHead != null) fBHead.setInt(babyXzs3, head);
        if (fBBody != null) fBBody.setInt(babyXzs3, body);
        if (fBLeg != null) fBLeg.setInt(babyXzs3, leg);
        if (fBMaxHp != null) fBMaxHp.setLong(babyXzs3, hp);
        if (fBHpXf2c != null) fBHpXf2c.setLong(babyXzs3, useHp);
        if (fBFlagXfxq != null) fBFlagXfxq.setBoolean(babyXzs3, true);
        if (fBFlagXe1a != null) fBFlagXe1a.setBoolean(babyXzs3, true);
        if (fBExpireX8mt != null) fBExpireX8mt.setLong(babyXzs3, Long.MAX_VALUE);
        if (fBDmg != null) fBDmg.setInt(babyXzs3, dmg);
        if (fBMapId != null) fBMapId.setInt(babyXzs3, 179);
        if (fBSpawnX != null) fBSpawnX.setInt(babyXzs3, spawnX);
    }

    private static void ensureBabyBossRegistered() throws Exception {
        if (babyXzs3 != null) return;
        if (ctorXzs3 == null || fBossArr == null || fBossCount == null) return;
        if (mBossEnsureInit != null) mBossEnsureInit.invoke(null);
        Object[] arr = (Object[]) fBossArr.get(null);
        int cnt = fBossCount.getInt(null);
        if (arr == null || cnt >= arr.length) return;
        babyXzs3 = ctorXzs3.newInstance(
                Integer.valueOf(-1), Integer.valueOf(-1), Integer.valueOf(-925), Integer.valueOf(0),
                Integer.valueOf(179), Integer.valueOf(2), "Baby",
                Integer.valueOf(1715), Integer.valueOf(1716), Integer.valueOf(1717),
                Long.valueOf(200000000L), Integer.valueOf(50000), Integer.valueOf(840));
        babySlot = cnt;
        if (fBSlot != null) fBSlot.setInt(babyXzs3, babySlot);
        configureBabyForm(1, 840, true);
        arr[cnt] = babyXzs3;
        fBossCount.setInt(null, cnt + 1);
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
                if (mBossDropTL != null) {
                    mBossDropTL.invoke(null, Integer.valueOf(dx), Integer.valueOf(dy));
                }
            } else if (roll < 71) {
                if (mDropItemOpts != null) {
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
                    mDropItemOpts.invoke(null, Integer.valueOf(cid), Integer.valueOf(1),
                            optIds, optParams, Integer.valueOf(dx), Integer.valueOf(dy));
                }
            } else if (roll < 85) {
                if (mDropItemOpts != null) {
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
                        ClassLoader cl = AdminMenu.class.getClassLoader();
                        Class<?> cXzri = Class.forName("x.xzri", false, cl);
                        Method mTplItem = findMethod(cXzri, "xvkd", Class.forName("x.xe73", false, cl), true, int.class);
                        Object tplItem = (mTplItem != null) ? mTplItem.invoke(null, Integer.valueOf(itemId)) : null;
                        if (tplItem != null) {
                            Field fCnt = findField(tplItem.getClass(), "x4qd", int.class, false);
                            Field fIds = findField(tplItem.getClass(), "x3u4", int[].class, false);
                            Field fPars = findField(tplItem.getClass(), "xvkd", int[].class, false);
                            if (fCnt != null && fIds != null && fPars != null) {
                                int cnt = fCnt.getInt(tplItem);
                                int[] ids = (int[]) fIds.get(tplItem);
                                int[] pars = (int[]) fPars.get(tplItem);
                                if (ids != null && pars != null && cnt > 0) {
                                    baseCount = Math.min(cnt, 5);
                                    baseIds = ids;
                                    baseParams = pars;
                                }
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
                    mDropItemOpts.invoke(null, Integer.valueOf(itemId), Integer.valueOf(1),
                            optIds, optParams, Integer.valueOf(dx), Integer.valueOf(dy));
                }
            } else {
                if (mDropItemPlain != null) {
                    int[] dDrops = {15, 16, 17, 18, 19, 20};
                    int did = dDrops[BOSS_RESPAWN_RNG.nextInt(dDrops.length)];
                    int dQty = 1 + BOSS_RESPAWN_RNG.nextInt(3);
                    mDropItemPlain.invoke(null, Integer.valueOf(did), Integer.valueOf(dQty),
                            Integer.valueOf(dx), Integer.valueOf(dy));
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
            if (babyXzs3 == null || mBossSpawnChar == null || fMapIdStatic == null || fMapChars == null) return;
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
            int mapId = fMapIdStatic.getInt(null);
            if (mapId != 179) {
                babySpawnedOnMap = false;
                babyWasSeenAlive = false;
                return;
            }
            xfi1 chars = (xfi1) fMapChars.get(null);
            if (chars == null) return;
            int targetCid = -20000 - babySlot;
            Object live = null;
            for (int i = 0; i < chars.size(); i++) {
                Object c = chars.elementAt(i);
                if (c != null && fCharId != null && fCharId.getInt(c) == targetCid) {
                    live = c;
                    break;
                }
            }
            if (!babySpawnedOnMap) {
                if (live == null) {
                    configureBabyForm(babyForm, babyCurrentX, false);
                    mBossSpawnChar.invoke(null, babyXzs3);
                    if (babyCurrentHp > 0L && fCharHp != null) {
                        for (int i = 0; i < chars.size(); i++) {
                            Object c = chars.elementAt(i);
                            if (c != null && fCharId != null && fCharId.getInt(c) == targetCid) {
                                if (fCharHp.getLong(c) > babyCurrentHp) {
                                    fCharHp.setLong(c, babyCurrentHp);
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
                long hp = fCharHp != null ? fCharHp.getLong(live) : 1L;
                int st = fCharStatus != null ? fCharStatus.getInt(live) : 1;
                if (hp > 0L && st != 5 && st != 14) {
                    babyWasSeenAlive = true;
                    babyCurrentHp = hp;
                    if (fCharX != null) babyCurrentX = fCharX.getInt(live);
                    if (fBHpXf2c != null) fBHpXf2c.setLong(babyXzs3, hp);
                    if (mCharChat != null && now >= babyNextChatAt) {
                        String[] quotes = (babyForm == 1) ? BABY_CHAT_F1 : (babyForm == 2 ? BABY_CHAT_F2 : BABY_CHAT_F3);
                        String q = quotes[BOSS_RESPAWN_RNG.nextInt(quotes.length)];
                        try { mCharChat.invoke(live, q); } catch (Throwable ignored) {}
                        babyNextChatAt = now + 4500L + BOSS_RESPAWN_RNG.nextInt(3000);
                    }
                    return;
                }
            }
            if (!babyWasSeenAlive) {
                if (live == null) {
                    configureBabyForm(babyForm, babyCurrentX, false);
                    mBossSpawnChar.invoke(null, babyXzs3);
                    if (babyCurrentHp > 0L && fCharHp != null) {
                        for (int i = 0; i < chars.size(); i++) {
                            Object c = chars.elementAt(i);
                            if (c != null && fCharId != null && fCharId.getInt(c) == targetCid) {
                                if (fCharHp.getLong(c) > babyCurrentHp) {
                                    fCharHp.setLong(c, babyCurrentHp);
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
                if (fCharX != null) dx = fCharX.getInt(live);
                if (fCharY != null) dy = fCharY.getInt(live);
                chars.removeElement(live);
            }
            dropBabyRewards(dx, dy);

            if (babyForm < 3) {
                babyForm++;
                babyWasSeenAlive = false;
                babyNextChatAt = 0L;
                configureBabyForm(babyForm, dx, true);
                mBossSpawnChar.invoke(null, babyXzs3);
            } else {
                babyAlive = false;
                babySpawnedOnMap = false;
                babyWasSeenAlive = false;
                babyForm = 1;
                babyCurrentHp = 0L;
                babyCurrentX = 840;
                babyRespawnAt = now + 600000L;
                if (fBHpXf2c != null) fBHpXf2c.setLong(babyXzs3, 0L);
                if (fBFlagXfxq != null) fBFlagXfxq.setBoolean(babyXzs3, false);
                if (fBFlagXe1a != null) fBFlagXe1a.setBoolean(babyXzs3, false);
                if (fBExpireX8mt != null) fBExpireX8mt.setLong(babyXzs3, 0L);
            }
        } catch (Throwable t) {
            ModLog.logError("AdminMenu.syncBabyBoss", t);
        }
    }
}
