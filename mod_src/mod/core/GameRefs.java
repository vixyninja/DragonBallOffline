package mod.core;

import java.lang.reflect.AccessibleObject;
import java.lang.reflect.Array;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.HashMap;
import java.util.HashSet;

public final class GameRefs {
    private static final HashMap<String, AccessibleObject> MEMBERS = new HashMap<String, AccessibleObject>();
    private static final HashSet<String> INDEXED = new HashSet<String>();

    public static final Field fMenu = field("Lx/xjcx;->x3u4:Lx/xvdb;");
    public static final Field fPanel = field("Lx/xjcx;->x3u4:Lx/x9jw;");
    public static final Field fCurrScr = field("Lx/xjcx;->x3u4:Lx/xqfu;");
    public static final Method mShowDialog = method("Lx/xjcx;->x3u4(Ljava/lang/String;Lx/xav5;Lx/xav5;)V");
    public static final Method mCloseDialog = method("Lx/xjcx;->x9xs()V");
    public static final Field fGameH = field("Lx/xjcx;->xaqf:I");
    public static final Field fPtrRelease = field("Lx/xjcx;->x652:Z");
    public static final Field fPtrClick = field("Lx/xjcx;->xv4z:Z");
    public static final Field fPtrDown = field("Lx/xjcx;->xmrf:Z");

    public static final Field fMenuItems = field("Lx/xvdb;->x3u4:Lx/xfi1;");
    public static final Field fMenuShow = field("Lx/xvdb;->x3u4:Z");

    public static final Field fVecName = field("Lx/xfi1;->x3u4:Ljava/lang/String;");

    public static final Field fCmdCaption = field("Lx/xav5;->x3u4:Ljava/lang/String;");
    public static final Field fCmdSubCaption = field("Lx/xav5;->x3u4:[Ljava/lang/String;");
    public static final Field fCmdListener = field("Lx/xav5;->x3u4:Lx/x5j3;");
    public static final Field fCmdId = field("Lx/xav5;->x3u4:I");
    public static final Field fCmdObj = field("Lx/xav5;->x3u4:Ljava/lang/Object;");

    public static final Field fPanelTopVec = field("Lx/x9jw;->x1oh:Lx/xfi1;");
    public static final Field fPanelTitle = field("Lx/x9jw;->x3u4:Ljava/lang/String;");
    public static final Field fPanelIsShow = field("Lx/x9jw;->x3u4:Z");
    public static final Field fPanelPopup = field("Lx/x9jw;->x3u4:Lx/x004;");
    public static final Field fPanelTabNames = field("Lx/x9jw;->xvkd:[[Ljava/lang/String;");
    public static final Field fPanelAllTabs = field("Lx/x9jw;->x3u4:[[[Ljava/lang/String;");
    public static final Method mPanelSetTop = method("Lx/x9jw;->x3u4(B)V");
    public static final Method mPanelSetType = method("Lx/x9jw;->x3u4(I)V");
    public static final Method mPanelShow = method("Lx/x9jw;->xira()V");
    public static final Method mPanelHide = method("Lx/x9jw;->x5e6()V");

    public static final Field fShopId = field("Lx/xzri;->xvkd:I");
    public static final Method mOpenShopBg = method("Lx/xzri;->x004(I)V");
    public static final Method mShopItem = method("Lx/xzri;->xvkd(I)Lx/xe73;");

    public static final Field fShopItemTemplate = field("Lx/xo5j;->x3u4:Lx/xkok;");
    public static final Field fShopItemGold = field("Lx/xo5j;->x1oh:I");
    public static final Field fShopItemGem = field("Lx/xo5j;->x652:I");
    public static final Field fShopItemOptions = field("Lx/xo5j;->x3u4:[Lx/x5x9;");
    public static final Class<?> cShopItem = type("x.xo5j");
    public static final Constructor<?> ctorShopItem = constructor("Lx/xo5j;-><init>()V");

    public static final Field fMyCharShop = field("Lx/xyhq;->x3u4:[[Lx/xo5j;");
    public static final Field fMyCharItemTime = field("Lx/xyhq;->x3u4:Ljava/util/Vector;");
    public static final Field fMyPet = field("Lx/xyhq;->xyhq:Lx/xyhq;");
    public static final Field fCharPopup = field("Lx/xyhq;->x3u4:Lx/x004;");
    public static final Method mGetMyChar = method("Lx/xyhq;->x3u4()Lx/xyhq;");
    public static final Field fMyCharGold = field("Lx/xyhq;->x102:J");
    public static final Field fMyCharGoldStr = field("Lx/xyhq;->x3u4:Ljava/lang/String;");
    public static final Field fMyCharGem = field("Lx/xyhq;->xrzw:I");
    public static final Field fMyCharGemStr = field("Lx/xyhq;->xvkd:Ljava/lang/String;");
    public static final Method mCharChat = method("Lx/xyhq;->x3u4(Ljava/lang/String;)V");
    public static final Field fCharHp = field("Lx/xyhq;->xyhq:J");
    public static final Field fCharMaxHp = field("Lx/xyhq;->x004:J");
    public static final Field fCharStatus = field("Lx/xyhq;->x1oh:I");
    public static final Field fCharActive = field("Lx/xyhq;->x4qd:Z");
    public static final Field fCharX = field("Lx/xyhq;->xvkd:I");
    public static final Field fCharY = field("Lx/xyhq;->xyhq:I");
    public static final Field fCharId = field("Lx/xyhq;->x652:I");
    public static final Field fCharName = field("Lx/xyhq;->x004:Ljava/lang/String;");
    public static final Field fCharFocus = field("Lx/xyhq;->x3u4:Lx/xyhq;");
    public static final Field fMobFocus = field("Lx/xyhq;->x3u4:Lx/x9io;");
    public static final Field fNpcFocus = field("Lx/xyhq;->x3u4:Lx/xkb0;");
    public static final Field fCharManualFocus = field("Lx/xyhq;->x4j7:Z");
    public static final Field fCharFocusLockUntil = field("Lx/xyhq;->xira:J");
    public static final Method mFocusChar = method("Lx/xyhq;->x3u4(Ljava/lang/Object;)V");
    public static final Field fCharMp = field("Lx/xyhq;->xvkd:J");
    public static final Field fCharMaxMp = field("Lx/xyhq;->x4qd:J");
    public static final Field fCharFlagRzw = field("Lx/xyhq;->xrzw:Z");
    public static final Field fCharFlag99k = field("Lx/xyhq;->x99k:Z");
    public static final Field fCharBlinded = field("Lx/xyhq;->x5p9:Z");

    public static final Field fPlayerMaxHp = field("Lx/x7cd;->x99k:I");
    public static final Field fPlayerMaxKi = field("Lx/x7cd;->x4f0:I");
    public static final Field fPlayerDmg = field("Lx/x7cd;->xira:I");
    public static final Field fPlayerCrit = field("Lx/x7cd;->x5y7:I");
    public static final Field fBuffIds = field("Lx/x7cd;->x5p9:[I");
    public static final Field fBuffStarts = field("Lx/x7cd;->x9xs:[J");
    public static final Field fBuffDurs = field("Lx/x7cd;->xmrf:[I");
    public static final Field fPlayerBag = field("Lx/x7cd;->x004:[Lx/xe73;");
    public static final Field fPlayerHasPet = field("Lx/x7cd;->x5p9:Z");
    public static final Field fPlayerFusion = field("Lx/x7cd;->x38g:B");
    public static final Field fPlayerGender = field("Lx/x7cd;->x9xs:B");
    public static final Field fPlayerGold = field("Lx/x7cd;->x3u4:J");
    public static final Field fPlayerGem = field("Lx/x7cd;->x4qd:I");
    public static final Field fPetBody = field("Lx/x7cd;->x3u4:[Lx/xe73;");
    public static final Field fPlayerDailyBoss = field("Lx/x7cd;->xxx5:I");
    public static final Field fPlayerBody = field("Lx/x7cd;->xyhq:[Lx/xe73;");
    public static final Field fPlayerUnlockMask = field("Lx/x7cd;->x102:I");

    public static final Field fItemTplId = field("Lx/xkok;->x3u4:S");
    public static final Field fItemTplName = field("Lx/xkok;->x3u4:Ljava/lang/String;");

    public static final Method mSetBuffTimer = method("Lx/x6gh;->x4qd(Lx/x7cd;II)V");
    public static final Method mSyncBag = method("Lx/x6gh;->x3u4(Lx/x7cd;Z)V");

    public static final Method mFindItemTime = method("Lx/xuq7;->x3u4(I)Lx/xuq7;");
    public static final Constructor<?> ctorItemTime = constructor("Lx/xuq7;-><init>(SI)V");

    public static final Method mGameClock = method("Lx/x92o;->x3u4()J");

    public static final Method mAddPopup = method("Lx/x004;->x3u4(Ljava/lang/String;ILx/xkb0;)Lx/x004;");
    public static final Field fCurrPopup = field("Lx/x004;->x3u4:Lx/x004;");
    public static final Field fServerPopup = field("Lx/x004;->xvkd:Lx/x004;");

    public static final Field fEff2V = field("Lx/xm3y;->xvkd:Lx/xfi1;");
    public static final Field fEff2A = field("Lx/xm3y;->x004:Lx/xfi1;");

    public static final Constructor<?> ctorNpc = constructor("Lx/xkb0;-><init>(IIIIII)V");
    public static final Field fNpcTemplate = field("Lx/xkb0;->x3u4:Lx/x5p9;");

    public static final Field fTopRank = field("Lx/xorn;->x004:I");
    public static final Field fTopId = field("Lx/xorn;->xyhq:I");
    public static final Field fTopHead = field("Lx/xorn;->x3u4:I");
    public static final Field fTopHeadIcon = field("Lx/xorn;->xvkd:I");
    public static final Field fTopBody = field("Lx/xorn;->xvkd:S");
    public static final Field fTopLeg = field("Lx/xorn;->x3u4:S");
    public static final Field fTopName = field("Lx/xorn;->x3u4:Ljava/lang/String;");
    public static final Field fTopInfo = field("Lx/xorn;->xvkd:Ljava/lang/String;");
    public static final Field fTopInfo2 = field("Lx/xorn;->xyhq:Ljava/lang/String;");
    public static final Class<?> cTopRow = type("x.xorn");
    public static final Constructor<?> ctorTopRow = constructor("Lx/xorn;-><init>()V");

    public static final Field fParts = field("Lx/x1at;->x3u4:[Lx/xzkv;");
    public static final Field fGameScr = field("Lx/x1at;->x3u4:Lx/x1at;");
    public static final Method mSwitchToMe = method("Lx/x1at;->x3u4()V");
    public static final Field fMapChars = field("Lx/x1at;->x004:Lx/xfi1;");
    public static final Field fMapNpcs = field("Lx/x1at;->x9xs:Lx/xfi1;");
    public static final Field fTouchAnalog = field("Lx/x1at;->x43l:I");
    public static final Field fPeaX = field("Lx/x1at;->x4j7:I");
    public static final Field fPeaY = field("Lx/x1at;->x5x9:I");
    public static final Field fBtnImgNormal = field("Lx/x1at;->x43l:Ljavax/microedition/lcdui/Image;");
    public static final Field fBtnImgFocus = field("Lx/x1at;->xhyo:Ljavax/microedition/lcdui/Image;");
    public static final Method mIsPtrHoldIn = method("Lx/x1at;->x3u4(IIII)Z");
    public static final Field fMapMobs = field("Lx/x1at;->xz82:Lx/xfi1;");

    public static final Field fPartPi = field("Lx/xzkv;->x3u4:[Lx/xn01;");

    public static final Method mGetSave = method("Lx/x15f;->x3u4()Lx/x15f;");
    public static final Method mSaveNow = method("Lx/x15f;->xyhq()V");
    public static final Field fSavePlayer = field("Lx/x15f;->x3u4:Lx/x7cd;");

    public static final Method mFmtGem = method("Lx/xi3g;->x3u4(J)Ljava/lang/String;");
    public static final Method mSysTime = method("Lx/xi3g;->x3u4()J");

    public static final Method mCreateItem = method("Lx/xe73;->x3u4(IIII)Lx/xe73;");
    public static final Method mItemIsNull = method("Lx/xe73;->x3u4()Z");
    public static final Method mItemAddOpt = method("Lx/xe73;->x3u4(II)V");
    public static final Field fItemQty = field("Lx/xe73;->xvkd:I");
    public static final Field fItemId = field("Lx/xe73;->x3u4:I");
    public static final Field fItemOptIds = field("Lx/xe73;->x3u4:[I");
    public static final Field fItemOptParams = field("Lx/xe73;->xvkd:[I");
    public static final Field fItemOptCount = field("Lx/xe73;->x4qd:I");

    public static final Method mFindSlot = method("Lx/xkj0;->x3u4([Lx/xe73;Lx/xe73;)I");

    public static final Method mItemTemplate = method("Lx/xs7o;->x3u4(S)Lx/xkok;");

    public static final Method mGetInput = method("Lx/xy1y;->x3u4()Lx/xy1y;");
    public static final Method mShowInput = method("Lx/xy1y;->x3u4(ILjava/lang/String;)V");
    public static final Field fInputFields = field("Lx/xy1y;->x3u4:[Lx/xj8y;");

    public static final Field fInputOk = field("Lx/xqfu;->x004:Lx/xav5;");
    public static final Field fInputCancel = field("Lx/xqfu;->xyhq:Lx/xav5;");

    public static final Field fTfName = field("Lx/xj8y;->xvkd:Ljava/lang/String;");
    public static final Method mTfGetText = method("Lx/xj8y;->x3u4()Ljava/lang/String;");
    public static final Method mTfSetText = method("Lx/xj8y;->x3u4(Ljava/lang/String;)V");
    public static final Method mTfSetType = method("Lx/xj8y;->xvkd(I)V");
    public static final Method mTfSetMax = method("Lx/xj8y;->x3u4(I)V");

    public static final Method mCreatePetType = method("Lx/xg8h;->x3u4(Lx/x7cd;BB)V");

    public static final Method mBossEnsureInit = method("Lx/xm4j;->xt2k()V");
    public static final Method mBossCanSpawn = method("Lx/xm4j;->x3u4(Lx/xzs3;Lx/x7cd;I)Z");
    public static final Method mBossLiveChar = method("Lx/xm4j;->x4qd(I)Lx/xyhq;");
    public static final Field fBossArr = field("Lx/xm4j;->x3u4:[Lx/xzs3;");
    public static final Field fBossCount = field("Lx/xm4j;->x7p7:I");
    public static final Field fBossBlackHp = field("Lx/xm4j;->xjjj:J");
    public static final Field fBossGroups = field("Lx/xm4j;->x3u4:[Lx/xv8p;");
    public static final Method mSpawnBossGroup = method("Lx/xm4j;->x3u4(Lx/xv8p;)Z");
    public static final Method mBossSpawnChar = method("Lx/xm4j;->xa7i(Lx/xzs3;)V");
    public static final Method mDropGodGear = method("Lx/xm4j;->x004(II)V");

    public static final Field fGroupId = field("Lx/xv8p;->x3u4:I");
    public static final Field fGroupActive = field("Lx/xv8p;->x3u4:Z");
    public static final Field fGroupIsTest = field("Lx/xv8p;->xvkd:Z");
    public static final Field fGroupDespawnTs = field("Lx/xv8p;->xvkd:J");

    public static final Field fListings = field("Lx/xb73;->x3u4:[Lx/xns7;");
    public static final Method mCreateListing = method("Lx/xb73;->x3u4(IIIJ)Lx/xns7;");

    public static final Field fListingItem = field("Lx/xns7;->x3u4:Lx/xe73;");
    public static final Field fListingId = field("Lx/xns7;->x3u4:I");
    public static final Class<?> cListing = type("x.xns7");

    public static final Method mListingPrice = method("Lx/x6wb;->x3u4(I)J");

    public static final Field fBSlot = field("Lx/xzs3;->x3u4:I");
    public static final Field fBTplId = field("Lx/xzs3;->x004:I");
    public static final Field fBName = field("Lx/xzs3;->x3u4:Ljava/lang/String;");
    public static final Field fBHead = field("Lx/xzs3;->x1oh:I");
    public static final Field fBBody = field("Lx/xzs3;->xv4z:I");
    public static final Field fBLeg = field("Lx/xzs3;->x652:I");
    public static final Field fBMapId = field("Lx/xzs3;->xz82:I");
    public static final Field fBSpawnX = field("Lx/xzs3;->x102:I");
    public static final Field fBCurrX = field("Lx/xzs3;->x9oi:I");
    public static final Field fBCurrY = field("Lx/xzs3;->xkmf:I");
    public static final Field fBMaxHp = field("Lx/xzs3;->x3u4:J");
    public static final Field fBDmg = field("Lx/xzs3;->xaqf:I");
    public static final Constructor<?> ctorBoss = constructor("Lx/xzs3;-><init>(IIIIIILjava/lang/String;IIIJII)V");
    public static final Field fBFlagXfxq = field("Lx/xzs3;->xfxq:Z");
    public static final Field fBHpXf2c = field("Lx/xzs3;->xf2c:J");
    public static final Field fBFlagXe1a = field("Lx/xzs3;->xe1a:Z");
    public static final Field fBExpireX8mt = field("Lx/xzs3;->x8mt:J");
    public static final Field fBFlagX1uf = field("Lx/xzs3;->x1uf:Z");
    public static final Field fBHpXku6 = field("Lx/xzs3;->xku6:J");
    public static final Field fBFlagX1dy = field("Lx/xzs3;->x1dy:Z");
    public static final Field fBHpXuhh = field("Lx/xzs3;->xuhh:J");
    public static final Field fBFlagXrzw = field("Lx/xzs3;->xrzw:Z");
    public static final Field fBFlagXku6 = field("Lx/xzs3;->xku6:Z");
    public static final Field fBHpXv43 = field("Lx/xzs3;->xv43:J");
    public static final Field fBFlagXuhh = field("Lx/xzs3;->xuhh:Z");
    public static final Field fBHpXfi1 = field("Lx/xzs3;->xfi1:J");
    public static final Field fBFlagX4j7 = field("Lx/xzs3;->x4j7:Z");
    public static final Field fBHpXeul = field("Lx/xzs3;->xeul:J");
    public static final Field fBFlagX5x9 = field("Lx/xzs3;->x5x9:Z");
    public static final Field fBHpX9oi = field("Lx/xzs3;->x9oi:J");
    public static final Field fBFlagXv43 = field("Lx/xzs3;->xv43:Z");
    public static final Field fBHpX7p7 = field("Lx/xzs3;->x7p7:J");
    public static final Field fBFlagXh52 = field("Lx/xzs3;->xh52:Z");
    public static final Field fBFlagXma4 = field("Lx/xzs3;->xma4:Z");
    public static final Field fBHpXwro = field("Lx/xzs3;->xwro:J");
    public static final Field fBFlagXss0 = field("Lx/xzs3;->xss0:Z");
    public static final Field fBFlagXpwz = field("Lx/xzs3;->xpwz:Z");
    public static final Field fBHpX8g2 = field("Lx/xzs3;->x8g2:J");
    public static final Field fBFlagXqdt = field("Lx/xzs3;->xqdt:Z");
    public static final Field fBHpXi3g = field("Lx/xzs3;->xi3g:J");
    public static final Field fBFlagXm61 = field("Lx/xzs3;->xm61:Z");
    public static final Field fBFlagXfi1 = field("Lx/xzs3;->xfi1:Z");
    public static final Field fBHpXjjh = field("Lx/xzs3;->xjjh:J");
    public static final Field fBFlagXaqf = field("Lx/xzs3;->xaqf:Z");
    public static final Field fBHpX652 = field("Lx/xzs3;->x652:J");

    public static final Method mDropItemPlain = method("Lx/x4jp;->x3u4(IIII)I");
    public static final Method mDropItemOpts = method("Lx/x4jp;->x3u4(II[I[III)I");

    public static final Field fBotArr = field("Lx/xle6;->x3u4:[Lx/x6we;");
    public static final Field fBotCount = field("Lx/xle6;->x3u4:I");

    public static final Field fBotId = field("Lx/x6we;->x3u4:I");
    public static final Field fBotName = field("Lx/x6we;->x3u4:Ljava/lang/String;");

    public static final Field fMapId = field("Lx/x2qg;->xz82:I");

    public static final Field fNpcTemplateId = field("Lx/x5p9;->x3u4:I");

    public static final Field fZoomLevel = field("Lx/xrin;->x3u4:I");
    public static final Method mDrawImage = method("Lx/xrin;->x3u4(Ljavax/microedition/lcdui/Image;III)V");

    public static final Method mCreateRGBImage = method("Ljavax/microedition/lcdui/Image;->createRGBImage([IIIZ)Ljavax/microedition/lcdui/Image;");

    public static final Method mSyncMyCharStats = method("Lx/xzdk;->x5e6()V");

    public static final Method mGetChatTf = method("Lx/x36u;->x3u4()Lx/x36u;");
    public static final Field fChatTfShow = field("Lx/x36u;->x3u4:Z");

    public static final Method mMapInfo = method("Lx/xk3w;->x3u4(I)[Ljava/lang/String;");

    public static final Method mTeleport = method("Lx/x6uu;->x3u4(III)Z");

    public static final Field fMobHp = field("Lx/x9io;->xvkd:J");
    public static final Field fMobStatus = field("Lx/x9io;->xaqf:I");
    public static final Field fMobX = field("Lx/x9io;->x1oh:I");
    public static final Field fMobY = field("Lx/x9io;->xv4z:I");
    public static final Field fMobTargetChar = field("Lx/x9io;->x3u4:Lx/xyhq;");
    public static final Class<?> cShopOption = type("x.x5x9");

    static {
        MEMBERS.clear();
        INDEXED.clear();
    }

    private GameRefs() {}

    public static boolean getBool(Field field, Object target) {
        if (field == null || target == null) return false;
        try {
            return field.getBoolean(target);
        } catch (Throwable ignored) {
            return false;
        }
    }

    public static long getLong(Field field, Object target) {
        if (field == null || target == null) return 0L;
        try {
            return field.getLong(target);
        } catch (Throwable ignored) {
            return 0L;
        }
    }

    private static Class<?> type(String name) {
        try {
            return Class.forName(name, false, GameRefs.class.getClassLoader());
        } catch (Throwable t) {
            ModLog.logError("GameRefs.type(" + name + ")", t);
            return null;
        }
    }

    private static Field field(String descriptor) {
        Class<?> owner = ownerToIndex(descriptor, "fields");
        if (owner != null) {
            for (Field f : owner.getDeclaredFields()) {
                MEMBERS.put(describe(owner) + "->" + f.getName() + ":" + describe(f.getType()), f);
            }
        }
        return (Field) take(descriptor);
    }

    private static Method method(String descriptor) {
        Class<?> owner = ownerToIndex(descriptor, "methods");
        if (owner != null) {
            for (Method m : owner.getDeclaredMethods()) {
                MEMBERS.put(describe(owner) + "->" + m.getName() + describe(m.getParameterTypes())
                        + describe(m.getReturnType()), m);
            }
        }
        return (Method) take(descriptor);
    }

    private static Constructor<?> constructor(String descriptor) {
        Class<?> owner = ownerToIndex(descriptor, "constructors");
        if (owner != null) {
            for (Constructor<?> c : owner.getDeclaredConstructors()) {
                MEMBERS.put(describe(owner) + "-><init>" + describe(c.getParameterTypes()) + "V", c);
            }
        }
        return (Constructor<?>) take(descriptor);
    }

    private static Class<?> ownerToIndex(String descriptor, String kind) {
        String owner = descriptor.substring(1, descriptor.indexOf(";->")).replace('/', '.');
        return INDEXED.add(owner + " " + kind) ? type(owner) : null;
    }

    private static AccessibleObject take(String descriptor) {
        AccessibleObject member = MEMBERS.get(descriptor);
        if (member == null) {
            ModLog.log("[ERR:GameRefs] missing " + descriptor);
            return null;
        }
        member.setAccessible(true);
        return member;
    }

    private static String describe(Class<?>[] types) {
        StringBuilder sb = new StringBuilder("(");
        for (Class<?> type : types) {
            sb.append(describe(type));
        }
        return sb.append(')').toString();
    }

    private static String describe(Class<?> type) {
        if (type == void.class) return "V";
        return Array.newInstance(type, 0).getClass().getName().substring(1).replace('.', '/');
    }
}
