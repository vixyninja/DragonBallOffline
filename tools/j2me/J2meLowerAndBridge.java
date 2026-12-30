import org.objectweb.asm.*;
import java.io.*;
import java.util.*;
import java.util.jar.*;

public class J2meLowerAndBridge {
    private static class FieldSpec {
        final String bridgeName;
        final String owner;
        final String name;
        final String desc;
        final boolean isStatic;
        final boolean allowSet;
        final String javaDesc;

        FieldSpec(String bridgeName, String owner, String name, String desc, boolean isStatic, boolean allowSet, String javaDesc) {
            this.bridgeName = bridgeName;
            this.owner = owner;
            this.name = name;
            this.desc = desc;
            this.isStatic = isStatic;
            this.allowSet = allowSet;
            this.javaDesc = javaDesc;
        }
    }

    private static class MethodSpec {
        final String bridgeName;
        final String owner;
        final String name;
        final String desc;
        final boolean isStatic;
        final String javaDesc;

        MethodSpec(String bridgeName, String owner, String name, String desc, boolean isStatic, String javaDesc) {
            this.bridgeName = bridgeName;
            this.owner = owner;
            this.name = name;
            this.desc = desc;
            this.isStatic = isStatic;
            this.javaDesc = javaDesc;
        }
    }

    private static class CtorSpec {
        final String bridgeName;
        final String owner;
        final String desc;

        CtorSpec(String bridgeName, String owner, String desc) {
            this.bridgeName = bridgeName;
            this.owner = owner;
            this.desc = desc;
        }
    }

    private static final List FIELDS = new ArrayList();
    private static final List METHODS = new ArrayList();
    private static final List CTORS = new ArrayList();

    private static void f(String b, String o, String n, String d, boolean st, boolean set, String jd) {
        FIELDS.add(new FieldSpec(b, o, n, d, st, set, jd));
    }

    private static void m(String b, String o, String n, String d, boolean st, String jd) {
        METHODS.add(new MethodSpec(b, o, n, d, st, jd));
    }

    private static void c(String b, String o, String d) {
        CTORS.add(new CtorSpec(b, o, d));
    }

    static {
        // --- x.xjcx ---
        f("Menu", "x/xjcx", "x3u4", "Lx/xvdb;", true, false, "Lx/xvdb;");
        f("Panel", "x/xjcx", "x3u4", "Lx/x9jw;", true, false, "Ljava/lang/Object;");
        f("CurrScr", "x/xjcx", "x3u4", "Lx/xqfu;", true, false, "Lx/xqfu;");
        f("GameW", "x/xjcx", "x652", "I", true, false, "I");
        f("GameH", "x/xjcx", "xaqf", "I", true, false, "I");
        f("Px", "x/xjcx", "xvkd", "I", true, false, "I");
        f("Py", "x/xjcx", "xyhq", "I", true, false, "I");
        f("PtrRelease", "x/xjcx", "x652", "Z", true, true, "Z");
        f("PtrClick", "x/xjcx", "xv4z", "Z", true, true, "Z");
        f("PtrDown", "x/xjcx", "xmrf", "Z", true, true, "Z");
        m("ShowDialog", "x/xjcx", "x3u4", "(Ljava/lang/String;Lx/xav5;Lx/xav5;)V", true, "(Ljava/lang/String;Lx/xav5;Lx/xav5;)V");
        m("CloseDialog", "x/xjcx", "x9xs", "()V", true, "()V");

        // --- x.xvdb (Menu) ---
        f("MenuItems", "x/xvdb", "x3u4", "Lx/xfi1;", false, false, "Lx/xfi1;");
        f("MenuShow", "x/xvdb", "x3u4", "Z", false, true, "Z");
        f("MenuY", "x/xvdb", "xyhq", "I", false, true, "I");
        f("MenuX", "x/xvdb", "xvkd", "I", false, true, "I");
        f("MenuTemY", "x/xvdb", "x3u4", "[I", true, false, "[I");
        m("MenuShowAt", "x/xvdb", "x3u4", "(Lx/xfi1;II)V", false, "(Ljava/lang/Object;Lx/xfi1;II)V");

        // --- x.xfi1 (MyVector) ---
        f("VecName", "x/xfi1", "x3u4", "Ljava/lang/String;", false, false, "Ljava/lang/String;");

        // --- x.xav5 (Command) ---
        f("CmdCaption", "x/xav5", "x3u4", "Ljava/lang/String;", false, true, "Ljava/lang/String;");
        f("CmdSubCaption", "x/xav5", "x3u4", "[Ljava/lang/String;", false, true, "[Ljava/lang/String;");
        f("CmdListener", "x/xav5", "x3u4", "Lx/x5j3;", false, true, "Lx/x5j3;");
        f("CmdId", "x/xav5", "x3u4", "I", false, true, "I");
        f("CmdObj", "x/xav5", "x3u4", "Ljava/lang/Object;", false, false, "Ljava/lang/Object;");

        // --- x.x9jw (Panel) ---
        f("PanelTopVec", "x/x9jw", "x1oh", "Lx/xfi1;", false, false, "Lx/xfi1;");
        f("PanelTitle", "x/x9jw", "x3u4", "Ljava/lang/String;", false, true, "Ljava/lang/String;");
        f("PanelIsShow", "x/x9jw", "x3u4", "Z", false, true, "Z");
        f("PanelPopup", "x/x9jw", "x3u4", "Lx/x004;", false, true, "Ljava/lang/Object;");
        f("PanelTabNames", "x/x9jw", "xvkd", "[[Ljava/lang/String;", false, true, "[[Ljava/lang/String;");
        f("PanelAllTabs", "x/x9jw", "x3u4", "[[[Ljava/lang/String;", false, false, "[[[Ljava/lang/String;");
        m("PanelSetTop", "x/x9jw", "x3u4", "(B)V", false, "(Ljava/lang/Object;B)V");
        m("PanelSetType", "x/x9jw", "x3u4", "(I)V", false, "(Ljava/lang/Object;I)V");
        m("PanelShow", "x/x9jw", "xira", "()V", false, "(Ljava/lang/Object;)V");
        m("PanelHide", "x/x9jw", "x5e6", "()V", false, "(Ljava/lang/Object;)V");

        // --- Shop / Buff / ItemTime ---
        f("ShopId", "x/xzri", "xvkd", "I", true, true, "I");
        m("OpenShopBg", "x/xzri", "x004", "(I)V", true, "(I)V");
        m("ShopItem", "x/xzri", "xvkd", "(I)Lx/xe73;", true, "(I)Ljava/lang/Object;");
        f("Xo5jTpl", "x/xo5j", "x3u4", "Lx/xkok;", false, true, "Ljava/lang/Object;");
        f("Xo5jGold", "x/xo5j", "x1oh", "I", false, true, "I");
        f("Xo5jGem", "x/xo5j", "x652", "I", false, true, "I");
        f("Xo5jOpts", "x/xo5j", "x3u4", "[Lx/x5x9;", false, true, "Ljava/lang/Object;");
        f("MyCharShop", "x/xyhq", "x3u4", "[[Lx/xo5j;", false, true, "Ljava/lang/Object;");
        f("MyCharItemTime", "x/xyhq", "x3u4", "Ljava/util/Vector;", true, false, "Ljava/util/Vector;");
        f("ItemTplId", "x/xkok", "x3u4", "S", false, false, "S");
        f("ItemTplIcon", "x/xkok", "xvkd", "S", false, false, "S");
        f("ItemTplName", "x/xkok", "x3u4", "Ljava/lang/String;", false, false, "Ljava/lang/String;");
        m("SetBuffTimer", "x/x6gh", "x4qd", "(Lx/x7cd;II)V", true, "(Ljava/lang/Object;II)V");
        m("FindItemTime", "x/xuq7", "x3u4", "(I)Lx/xuq7;", true, "(I)Ljava/lang/Object;");
        m("GameClock", "x/x92o", "x3u4", "()J", true, "()J");
        c("ItemTime", "x/xuq7", "(SI)V");
        c("Xo5j", "x/xo5j", "()V");

        // --- Popup / Effects / Npc ---
        m("AddPopup", "x/x004", "x3u4", "(Ljava/lang/String;ILx/xkb0;)Lx/x004;", true, "(Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/Object;");
        f("CurrPopup", "x/x004", "x3u4", "Lx/x004;", true, true, "Ljava/lang/Object;");
        f("ServerPopup", "x/x004", "xvkd", "Lx/x004;", true, true, "Ljava/lang/Object;");
        f("Eff2V", "x/xm3y", "xvkd", "Lx/xfi1;", true, false, "Lx/xfi1;");
        f("Eff2A", "x/xm3y", "x004", "Lx/xfi1;", true, false, "Lx/xfi1;");
        f("CharPopup", "x/xyhq", "x3u4", "Lx/x004;", true, true, "Ljava/lang/Object;");
        c("Npc", "x/xkb0", "(IIIIII)V");
        f("NpcTplObj", "x/xkb0", "x3u4", "Lx/x5p9;", false, false, "Ljava/lang/Object;");
        f("NpcTplId", "x/x5p9", "x3u4", "I", false, false, "I");

        // --- Top / Boss List (x.xorn) ---
        c("Xorn", "x/xorn", "()V");
        f("TopRank", "x/xorn", "x004", "I", false, true, "I");
        f("TopId", "x/xorn", "xyhq", "I", false, true, "I");
        f("TopHead", "x/xorn", "x3u4", "I", false, true, "I");
        f("TopHeadIcon", "x/xorn", "xvkd", "I", false, true, "I");
        f("TopBody", "x/xorn", "xvkd", "S", false, true, "S");
        f("TopLeg", "x/xorn", "x3u4", "S", false, true, "S");
        f("TopName", "x/xorn", "x3u4", "Ljava/lang/String;", false, true, "Ljava/lang/String;");
        f("TopInfo", "x/xorn", "xvkd", "Ljava/lang/String;", false, true, "Ljava/lang/String;");
        f("TopInfo2", "x/xorn", "xyhq", "Ljava/lang/String;", false, true, "Ljava/lang/String;");

        // --- Parts / GameScr (x.x1at, x.xzkv) ---
        f("Parts", "x/x1at", "x3u4", "[Lx/xzkv;", true, false, "[Ljava/lang/Object;");
        f("PartPi", "x/xzkv", "x3u4", "[Lx/xn01;", false, false, "[Ljava/lang/Object;");
        f("GameScr", "x/x1at", "x3u4", "Lx/x1at;", true, false, "Ljava/lang/Object;");
        m("SwitchToMe", "x/x1at", "x3u4", "()V", false, "(Ljava/lang/Object;)V");
        m("GetScreen", "x/x1at", "x3u4", "()Lx/x1at;", true, "()Ljava/lang/Object;");
        f("InvitePopup", "x/x1at", "x3u4", "Lx/x1uf;", false, true, "Ljava/lang/Object;");
        f("MapChars", "x/x1at", "x004", "Lx/xfi1;", true, false, "Lx/xfi1;");
        f("MapMobs", "x/x1at", "xz82", "Lx/xfi1;", true, false, "Lx/xfi1;");
        f("MapNpcs", "x/x1at", "x9xs", "Lx/xfi1;", true, false, "Lx/xfi1;");
        f("TouchAnalog", "x/x1at", "x43l", "I", true, false, "I");
        f("PeaX", "x/x1at", "x4j7", "I", true, false, "I");
        f("PeaY", "x/x1at", "x5x9", "I", true, false, "I");
        f("BtnImgNormal", "x/x1at", "x43l", "Ljavax/microedition/lcdui/Image;", true, false, "Ljavax/microedition/lcdui/Image;");
        f("BtnImgFocus", "x/x1at", "xhyo", "Ljavax/microedition/lcdui/Image;", true, false, "Ljavax/microedition/lcdui/Image;");
        m("IsPtrHoldIn", "x/x1at", "x3u4", "(IIII)Z", true, "(IIII)Z");

        // --- Save & Player (x.x15f, x.x7cd) ---
        m("GetSave", "x/x15f", "x3u4", "()Lx/x15f;", true, "()Ljava/lang/Object;");
        m("SaveNow", "x/x15f", "xyhq", "()V", false, "(Ljava/lang/Object;)V");
        f("SavePlayer", "x/x15f", "x3u4", "Lx/x7cd;", false, false, "Ljava/lang/Object;");
        f("PlayerBag", "x/x7cd", "x004", "[Lx/xe73;", false, false, "[Ljava/lang/Object;");
        f("PlayerBody", "x/x7cd", "xyhq", "[Lx/xe73;", false, false, "[Ljava/lang/Object;");
        f("PlayerHasPet", "x/x7cd", "x5p9", "Z", false, false, "Z");
        f("PlayerFusion", "x/x7cd", "x38g", "B", false, true, "B");
        f("PlayerGender", "x/x7cd", "x9xs", "B", false, false, "B");
        f("PlayerGold", "x/x7cd", "x3u4", "J", false, true, "J");
        f("PlayerGem", "x/x7cd", "x4qd", "I", false, true, "I");
        f("PetBody", "x/x7cd", "x3u4", "[Lx/xe73;", false, false, "[Ljava/lang/Object;");
        f("PetBag", "x/x7cd", "xvkd", "[Lx/xe73;", false, false, "[Ljava/lang/Object;");
        f("PlayerMaxHp", "x/x7cd", "x99k", "I", false, true, "I");
        f("PlayerMaxKi", "x/x7cd", "x4f0", "I", false, true, "I");
        f("PlayerDmg", "x/x7cd", "xira", "I", false, true, "I");
        f("PlayerCrit", "x/x7cd", "x5y7", "I", false, true, "I");
        f("BuffIds", "x/x7cd", "x5p9", "[I", false, false, "[I");
        f("BuffStarts", "x/x7cd", "x9xs", "[J", false, false, "[J");
        f("BuffDurs", "x/x7cd", "xmrf", "[I", false, false, "[I");
        f("PlayerDailyBoss", "x/x7cd", "xxx5", "I", false, true, "I");
        f("PlayerUnlockMask", "x/x7cd", "x102", "I", false, true, "I");

        // --- Char (x.xyhq) ---
        m("GetMyChar", "x/xyhq", "x3u4", "()Lx/xyhq;", true, "()Ljava/lang/Object;");
        m("CharChat", "x/xyhq", "x3u4", "(Ljava/lang/String;)V", false, "(Ljava/lang/Object;Ljava/lang/String;)V");
        m("CharFocusManual", "x/xyhq", "x3u4", "(Ljava/lang/Object;)V", false, "(Ljava/lang/Object;Ljava/lang/Object;)V");
        f("CharId", "x/xyhq", "x652", "I", false, false, "I");
        f("CharName", "x/xyhq", "x004", "Ljava/lang/String;", false, true, "Ljava/lang/String;");
        f("CharX", "x/xyhq", "xvkd", "I", false, true, "I");
        f("CharY", "x/xyhq", "xyhq", "I", false, true, "I");
        f("CharCxSend", "x/xyhq", "x9jw", "I", false, true, "I");
        f("CharCySend", "x/xyhq", "xo5j", "I", false, true, "I");
        f("CharDir", "x/xyhq", "xv4z", "I", false, true, "I");
        f("CharStatus", "x/xyhq", "x1oh", "I", false, true, "I");
        f("CharActive", "x/xyhq", "x4qd", "Z", false, false, "Z");
        f("CharHp", "x/xyhq", "xyhq", "J", false, true, "J");
        f("CharMaxHp", "x/xyhq", "x004", "J", false, true, "J");
        f("CharSkillId", "x/xyhq", "x4j7", "I", false, false, "I");
        f("CharSkillPaint", "x/xyhq", "x3u4", "Lx/x430;", false, false, "Ljava/lang/Object;");
        f("CharBubble", "x/xyhq", "x3u4", "Lx/xpwz;", false, true, "Ljava/lang/Object;");
        f("CharMp", "x/xyhq", "xvkd", "J", false, true, "J");
        f("CharMaxMp", "x/xyhq", "x4qd", "J", false, true, "J");
        f("MyCharDmg", "x/xyhq", "xz82", "J", false, true, "J");
        f("MyCharCrit", "x/xyhq", "xira", "I", false, true, "I");
        f("MyCharGold", "x/xyhq", "x102", "J", false, true, "J");
        f("MyCharGoldStr", "x/xyhq", "x3u4", "Ljava/lang/String;", false, true, "Ljava/lang/String;");
        f("MyCharGem", "x/xyhq", "xrzw", "I", false, true, "I");
        f("MyCharGemStr", "x/xyhq", "xvkd", "Ljava/lang/String;", false, true, "Ljava/lang/String;");
        f("CharFocus", "x/xyhq", "x3u4", "Lx/xyhq;", false, true, "Ljava/lang/Object;");
        f("MobFocus", "x/xyhq", "x3u4", "Lx/x9io;", false, true, "Ljava/lang/Object;");
        f("NpcFocus", "x/xyhq", "x3u4", "Lx/xkb0;", false, true, "Ljava/lang/Object;");
        f("CharManualFocus", "x/xyhq", "x4j7", "Z", true, true, "Z");
        f("CharFocusLockUntil", "x/xyhq", "xira", "J", false, true, "J");
        f("CharFlagRzw", "x/xyhq", "xrzw", "Z", false, true, "Z");
        f("CharFlag99k", "x/xyhq", "x99k", "Z", false, true, "Z");
        f("CharFlagVkd", "x/xyhq", "xvkd", "Z", false, false, "Z");
        f("CharBlinded", "x/xyhq", "x5p9", "Z", false, false, "Z");

        // --- Mob (x.x9io) ---
        f("MobHp", "x/x9io", "xvkd", "J", false, true, "J");
        f("MobStatus", "x/x9io", "xaqf", "I", false, true, "I");
        f("MobX", "x/x9io", "x1oh", "I", false, true, "I");
        f("MobY", "x/x9io", "xv4z", "I", false, true, "I");
        f("MobTargetChar", "x/x9io", "x3u4", "Lx/xyhq;", false, true, "Ljava/lang/Object;");

        // --- Item (x.xe73) & Bag (x.xkj0, x.x6gh, x.xs7o) ---
        m("CreateItem", "x/xe73", "x3u4", "(IIII)Lx/xe73;", true, "(IIII)Ljava/lang/Object;");
        m("ItemIsNull", "x/xe73", "x3u4", "()Z", false, "(Ljava/lang/Object;)Z");
        m("ItemAddOpt", "x/xe73", "x3u4", "(II)V", false, "(Ljava/lang/Object;II)V");
        f("ItemId", "x/xe73", "x3u4", "I", false, true, "I");
        f("ItemQty", "x/xe73", "xvkd", "I", false, true, "I");
        f("ItemOptIds", "x/xe73", "x3u4", "[I", false, false, "[I");
        f("ItemOptParams", "x/xe73", "xvkd", "[I", false, false, "[I");
        f("ItemOptCount", "x/xe73", "x4qd", "I", false, false, "I");
        m("FindSlot", "x/xkj0", "x3u4", "([Lx/xe73;Lx/xe73;)I", true, "([Ljava/lang/Object;Ljava/lang/Object;)I");
        m("SyncBag", "x/x6gh", "x3u4", "(Lx/x7cd;Z)V", true, "(Ljava/lang/Object;Z)V");
        m("ItemTemplate", "x/xs7o", "x3u4", "(S)Lx/xkok;", true, "(S)Ljava/lang/Object;");

        // --- Input Dialog (x.xy1y, x.xj8y) ---
        m("GetInput", "x/xy1y", "x3u4", "()Lx/xy1y;", true, "()Lx/xqfu;");
        m("ShowInput", "x/xy1y", "x3u4", "(ILjava/lang/String;)V", false, "(Ljava/lang/Object;ILjava/lang/String;)V");
        f("InputFields", "x/xy1y", "x3u4", "[Lx/xj8y;", false, false, "[Ljava/lang/Object;");
        f("InputOk", "x/xqfu", "x004", "Lx/xav5;", false, true, "Lx/xav5;");
        f("InputCancel", "x/xqfu", "xyhq", "Lx/xav5;", false, true, "Lx/xav5;");
        f("TfName", "x/xj8y", "xvkd", "Ljava/lang/String;", false, true, "Ljava/lang/String;");
        m("TfGetText", "x/xj8y", "x3u4", "()Ljava/lang/String;", false, "(Ljava/lang/Object;)Ljava/lang/String;");
        m("TfSetText", "x/xj8y", "x3u4", "(Ljava/lang/String;)V", false, "(Ljava/lang/Object;Ljava/lang/String;)V");
        m("TfSetType", "x/xj8y", "xvkd", "(I)V", false, "(Ljava/lang/Object;I)V");
        m("TfSetMax", "x/xj8y", "x3u4", "(I)V", false, "(Ljava/lang/Object;I)V");

        // --- Pet (x.xg8h) ---
        m("CreatePet", "x/xg8h", "xvkd", "()V", true, "()V");
        m("CreatePetType", "x/xg8h", "x3u4", "(Lx/x7cd;BB)V", true, "(Ljava/lang/Object;BB)V");

        // --- Boss / BossGroups / Drop (x.xm4j, x.xzs3, x.xv8p, x.x4jp) ---
        m("BossEnsureInit", "x/xm4j", "xt2k", "()V", true, "()V");
        m("BossCanSpawn", "x/xm4j", "x3u4", "(Lx/xzs3;Lx/x7cd;I)Z", true, "(Ljava/lang/Object;Ljava/lang/Object;I)Z");
        m("BossLiveChar", "x/xm4j", "x4qd", "(I)Lx/xyhq;", true, "(I)Ljava/lang/Object;");
        m("SpawnBossGroup", "x/xm4j", "x3u4", "(Lx/xv8p;)Z", true, "(Ljava/lang/Object;)Z");
        m("BossSpawnChar", "x/xm4j", "xa7i", "(Lx/xzs3;)V", true, "(Ljava/lang/Object;)V");
        m("BossDropTL", "x/xm4j", "x004", "(II)V", true, "(II)V");
        m("DropItemPlain", "x/x4jp", "x3u4", "(IIII)I", true, "(IIII)I");
        m("DropItemOpts", "x/x4jp", "x3u4", "(II[I[III)I", true, "(II[I[III)I");
        f("DropItemIds", "x/x4jp", "xyhq", "[I", true, false, "[I");
        f("DropOwners", "x/x4jp", "xv4z", "[I", true, false, "[I");
        m("GetDropItem", "x/x4jp", "x3u4", "(I)Lx/xjn4;", true, "(I)Ljava/lang/Object;");
        m("BotPickupDrop", "x/x4jp", "x3u4", "(IIIJ)Z", true, "(IIIJ)Z");
        f("DropX", "x/xjn4", "x3u4", "I", false, false, "I");
        f("DropY", "x/xjn4", "xvkd", "I", false, false, "I");
        f("BossArr", "x/xm4j", "x3u4", "[Lx/xzs3;", true, false, "[Ljava/lang/Object;");
        f("BossCount", "x/xm4j", "x7p7", "I", true, true, "I");
        f("BossBlackHp", "x/xm4j", "xjjj", "J", true, true, "J");
        f("BossGroups", "x/xm4j", "x3u4", "[Lx/xv8p;", true, false, "[Ljava/lang/Object;");
        f("GroupId", "x/xv8p", "x3u4", "I", false, false, "I");
        f("GroupActive", "x/xv8p", "x3u4", "Z", false, true, "Z");
        f("GroupIsTest", "x/xv8p", "xvkd", "Z", false, true, "Z");
        f("GroupDespawnTs", "x/xv8p", "xvkd", "J", false, true, "J");
        c("Xzs3", "x/xzs3", "(IIIIIILjava/lang/String;IIIJII)V");
        f("BSlot", "x/xzs3", "x3u4", "I", false, true, "I");
        f("BTplId", "x/xzs3", "x004", "I", false, false, "I");
        f("BName", "x/xzs3", "x3u4", "Ljava/lang/String;", false, true, "Ljava/lang/String;");
        f("BHead", "x/xzs3", "x1oh", "I", false, true, "I");
        f("BBody", "x/xzs3", "xv4z", "I", false, true, "I");
        f("BLeg", "x/xzs3", "x652", "I", false, true, "I");
        f("BMapId", "x/xzs3", "xz82", "I", false, true, "I");
        f("BSpawnX", "x/xzs3", "x102", "I", false, true, "I");
        f("BCurrX", "x/xzs3", "x9oi", "I", false, false, "I");
        f("BCurrY", "x/xzs3", "xkmf", "I", false, false, "I");
        f("BMaxHp", "x/xzs3", "x3u4", "J", false, true, "J");
        f("BScript", "x/xzs3", "x3u4", "[Ljava/lang/String;", false, false, "[Ljava/lang/String;");
        f("BDmg", "x/xzs3", "xaqf", "I", false, true, "I");
        f("BFlagXfxq", "x/xzs3", "xfxq", "Z", false, true, "Z");
        f("BHpXf2c", "x/xzs3", "xf2c", "J", false, true, "J");
        f("BFlagXe1a", "x/xzs3", "xe1a", "Z", false, true, "Z");
        f("BExpireX8mt", "x/xzs3", "x8mt", "J", false, true, "J");
        f("BFlagX1uf", "x/xzs3", "x1uf", "Z", false, false, "Z");
        f("BHpXku6", "x/xzs3", "xku6", "J", false, false, "J");
        f("BFlagX1dy", "x/xzs3", "x1dy", "Z", false, false, "Z");
        f("BHpXuhh", "x/xzs3", "xuhh", "J", false, false, "J");
        f("BFlagXrzw", "x/xzs3", "xrzw", "Z", false, false, "Z");
        f("BFlagXku6", "x/xzs3", "xku6", "Z", false, false, "Z");
        f("BHpXv43", "x/xzs3", "xv43", "J", false, false, "J");
        f("BFlagXuhh", "x/xzs3", "xuhh", "Z", false, false, "Z");
        f("BHpXfi1", "x/xzs3", "xfi1", "J", false, false, "J");
        f("BFlagX4j7", "x/xzs3", "x4j7", "Z", false, false, "Z");
        f("BHpXeul", "x/xzs3", "xeul", "J", false, false, "J");
        f("BFlagX5x9", "x/xzs3", "x5x9", "Z", false, false, "Z");
        f("BHpX9oi", "x/xzs3", "x9oi", "J", false, false, "J");
        f("BFlagXv43", "x/xzs3", "xv43", "Z", false, false, "Z");
        f("BHpX7p7", "x/xzs3", "x7p7", "J", false, false, "J");
        f("BFlagXh52", "x/xzs3", "xh52", "Z", false, false, "Z");
        f("BFlagXma4", "x/xzs3", "xma4", "Z", false, false, "Z");
        f("BHpXwro", "x/xzs3", "xwro", "J", false, false, "J");
        f("BFlagXss0", "x/xzs3", "xss0", "Z", false, false, "Z");
        f("BFlagXpwz", "x/xzs3", "xpwz", "Z", false, false, "Z");
        f("BHpX8g2", "x/xzs3", "x8g2", "J", false, false, "J");
        f("BFlagXqdt", "x/xzs3", "xqdt", "Z", false, false, "Z");
        f("BHpXi3g", "x/xzs3", "xi3g", "J", false, false, "J");
        f("BFlagXm61", "x/xzs3", "xm61", "Z", false, false, "Z");
        f("BFlagXfi1", "x/xzs3", "xfi1", "Z", false, false, "Z");
        f("BHpXjjh", "x/xzs3", "xjjh", "J", false, false, "J");
        f("BFlagXaqf", "x/xzs3", "xaqf", "Z", false, false, "Z");
        f("BHpX652", "x/xzs3", "x652", "J", false, false, "J");

        // --- KyGui (x.xb73, x.xns7, x.x6wb) ---
        f("KyGuiBuffArr", "x/xb73", "x1oh", "[I", true, true, "[I");
        f("KyGuiListings", "x/xb73", "x3u4", "[Lx/xns7;", true, true, "[Ljava/lang/Object;");
        f("Xns7Item", "x/xns7", "x3u4", "Lx/xe73;", false, false, "Ljava/lang/Object;");
        f("Xns7Id", "x/xns7", "x3u4", "I", false, false, "I");
        m("MakeKyGuiBuff", "x/xb73", "x3u4", "(IIIJ)Lx/xns7;", true, "(IIIJ)Ljava/lang/Object;");
        m("KyGuiBuffPrice", "x/x6wb", "x3u4", "(I)J", true, "(I)J");

        // --- Bots / SmartBotAI (x.xle6, x.x6we, x.xjx9, x.xfgk, x.x6uu, x.x1uf) ---
        f("BotArr", "x/xle6", "x3u4", "[Lx/x6we;", true, false, "[Ljava/lang/Object;");
        f("BotCount", "x/xle6", "x3u4", "I", true, false, "I");
        f("BotId", "x/x6we", "x3u4", "I", false, false, "I");
        f("BotName", "x/x6we", "x3u4", "Ljava/lang/String;", false, true, "Ljava/lang/String;");
        f("ActiveDuel", "x/xle6", "x3u4", "Lx/x6qt;", true, false, "Ljava/lang/Object;");
        f("SpecialEvent", "x/xle6", "x3u4", "Lx/x7a4;", true, false, "Ljava/lang/Object;");
        m("GetBotChar", "x/xle6", "xvkd", "(I)Lx/xyhq;", true, "(I)Ljava/lang/Object;");
        m("GetBotProfile", "x/xle6", "x4qd", "(I)Lx/x6we;", true, "(I)Ljava/lang/Object;");
        m("GetBotState", "x/xle6", "x3u4", "(IZ)Lx/xjx9;", true, "(IZ)Ljava/lang/Object;");
        m("SnapGround", "x/xle6", "x004", "(Lx/xyhq;II)I", true, "(Ljava/lang/Object;II)I");
        m("ClampX", "x/xle6", "x99k", "(I)I", true, "(I)I");
        m("IsLanBusy", "x/xfgk", "x3u4", "()Z", true, "()Z");
        m("IsEventBusy", "x/x6uu", "xvkd", "()Z", true, "()Z");
        f("BotActive", "x/xjx9", "x9xs", "B", false, false, "B");
        f("BotRole", "x/xjx9", "x1oh", "B", false, false, "B");
        f("BotState", "x/xjx9", "x3u4", "B", false, false, "B");
        f("BotLeaveMode", "x/xjx9", "x4qd", "B", false, false, "B");
        f("BotBossTarget", "x/xjx9", "xyhq", "Lx/xyhq;", false, false, "Ljava/lang/Object;");
        c("X1uf", "x/x1uf", "()V");
        m("PopupShow", "x/x1uf", "x3u4", "(Ljava/lang/String;Lx/xav5;Lx/xav5;)V", false, "(Ljava/lang/Object;Ljava/lang/String;Lx/xav5;Lx/xav5;)V");
        f("PopupTimer", "x/x1uf", "x4qd", "I", false, true, "I");

        // --- Misc / Map / Graphics / Chat ---
        f("MapIdStatic", "x/x2qg", "xz82", "I", true, false, "I");
        f("ZoomLevel", "x/xrin", "x3u4", "I", true, false, "I");
        m("XrinDrawImg", "x/xrin", "x3u4", "(Ljavax/microedition/lcdui/Image;III)V", false, "(Ljava/lang/Object;Ljavax/microedition/lcdui/Image;III)V");
        m("SysTime", "x/xi3g", "x3u4", "()J", true, "()J");
        m("SyncMyCharStats", "x/xzdk", "x5e6", "()V", true, "()V");
        m("GetChatTf", "x/x36u", "x3u4", "()Lx/x36u;", true, "()Ljava/lang/Object;");
        f("ChatTfShow", "x/x36u", "x3u4", "Z", false, false, "Z");
        m("MapInfo", "x/xk3w", "x3u4", "(I)[Ljava/lang/String;", true, "(I)[Ljava/lang/String;");
        m("Teleport", "x/x6uu", "x3u4", "(III)Z", true, "(III)Z");
    }

    public static void main(String[] args) throws Exception {
        if (args.length < 3) {
            System.err.println("Usage: J2meLowerAndBridge <inJar> <outGameJar> <outBridgeClsDir>");
            System.exit(1);
        }
        String inJar = args[0];
        String outGameJar = args[1];
        File outBridgeDir = new File(args[2]);

        final Map existingFields = new HashMap();
        final Map existingMethods = new HashMap();
        final Set targetStaticMethods = new HashSet();
        for (int i = 0; i < METHODS.size(); i++) {
            MethodSpec ms = (MethodSpec) METHODS.get(i);
            if (ms.isStatic) targetStaticMethods.add(ms.owner + "." + ms.name + ms.desc);
        }

        try (JarFile jf = new JarFile(inJar);
             JarOutputStream jos = new JarOutputStream(new FileOutputStream(outGameJar))) {
            Enumeration en = jf.entries();
            while (en.hasMoreElements()) {
                JarEntry je = (JarEntry) en.nextElement();
                if (!je.getName().endsWith(".class")) continue;
                byte[] bytes;
                try (InputStream is = jf.getInputStream(je)) {
                    ByteArrayOutputStream baos = new ByteArrayOutputStream();
                    byte[] buf = new byte[8192];
                    int r;
                    while ((r = is.read(buf)) != -1) baos.write(buf, 0, r);
                    bytes = baos.toByteArray();
                }
                ClassReader cr = new ClassReader(bytes);
                ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
                ClassVisitor cv = new ClassVisitor(Opcodes.ASM9, cw) {
                    String clsName;
                    public void visit(int version, int access, String name, String sig, String sup, String[] ifaces) {
                        clsName = name;
                        int newAcc = (access & ~(Opcodes.ACC_PRIVATE | Opcodes.ACC_PROTECTED)) | Opcodes.ACC_PUBLIC;
                        super.visit(Opcodes.V1_3, newAcc, name, null, sup, ifaces);
                    }
                    public FieldVisitor visitField(int access, String name, String desc, String sig, Object val) {
                        existingFields.put(clsName + "." + name + ":" + desc, Boolean.valueOf((access & Opcodes.ACC_STATIC) != 0));
                        int newAcc = (access & ~(Opcodes.ACC_PRIVATE | Opcodes.ACC_PROTECTED | Opcodes.ACC_FINAL)) | Opcodes.ACC_PUBLIC;
                        return super.visitField(newAcc, name, desc, null, val);
                    }
                    public MethodVisitor visitMethod(int access, final String name, final String desc, String sig, String[] ex) {
                        existingMethods.put(clsName + "." + name + desc, Boolean.valueOf((access & Opcodes.ACC_STATIC) != 0));
                        int newAcc = access;
                        if (name.equals("<init>") || targetStaticMethods.contains(clsName + "." + name + desc)) {
                            newAcc = (access & ~(Opcodes.ACC_PRIVATE | Opcodes.ACC_PROTECTED)) | Opcodes.ACC_PUBLIC;
                        }
                        MethodVisitor mv = super.visitMethod(newAcc, name, desc, null, ex);
                        return new MethodVisitor(Opcodes.ASM9, mv) {
                            public void visitLdcInsn(Object value) {
                                if (value instanceof Type) {
                                    Type t = (Type) value;
                                    String cname = (t.getSort() == Type.OBJECT)
                                        ? t.getClassName()
                                        : t.getDescriptor().replace('/', '.');
                                    super.visitLdcInsn(cname);
                                    super.visitMethodInsn(Opcodes.INVOKESTATIC, "mod/J2meBridge", "cls", "(Ljava/lang/String;)Ljava/lang/Class;", false);
                                } else {
                                    super.visitLdcInsn(value);
                                }
                            }
                            public void visitMethodInsn(int opcode, String owner, String mname, String mdesc, boolean itf) {
                                if (owner.equals("javax/microedition/util/ContextHolder") && mname.equals("getResourceAsStream")) {
                                    super.visitMethodInsn(Opcodes.INVOKESTATIC, "mod/J2meBridge", "getResourceAsStream", "(Ljava/lang/Class;Ljava/lang/String;)Ljava/io/InputStream;", false);
                                    return;
                                }
                                if (owner.equals("javax/microedition/shell/MidletSystem") && mname.equals("getProperty")) {
                                    super.visitMethodInsn(Opcodes.INVOKESTATIC, "java/lang/System", "getProperty", "(Ljava/lang/String;)Ljava/lang/String;", false);
                                    return;
                                }
                                if (owner.equals("javax/microedition/shell/GameSpeed")) {
                                    super.visitMethodInsn(Opcodes.INVOKESTATIC, "mod/J2meBridge", mname, mdesc, false);
                                    return;
                                }
                                if (owner.equals("javax/microedition/lcdui/TextBox") && mname.equals("getString") && mdesc.equals("()Ljava/lang/String;")) {
                                    super.visitMethodInsn(Opcodes.INVOKESTATIC, "mod/J2meBridge", "filterTextBoxString", "(Ljavax/microedition/lcdui/TextBox;)Ljava/lang/String;", false);
                                    return;
                                }
                                if (clsName.equals("x/x36u") && name.equals("x3u4") && desc.equals("(ILjava/lang/Object;)V")
                                        && owner.equals("x/xj8y") && mname.equals("x3u4") && mdesc.equals("()Ljava/lang/String;")) {
                                    super.visitMethodInsn(Opcodes.INVOKESTATIC, "mod/J2meBridge", "filterChatFieldText", "(Ljava/lang/Object;)Ljava/lang/String;", false);
                                    return;
                                }
                                super.visitMethodInsn(opcode, owner, mname, mdesc, itf);
                            }
                            public void visitInsn(int opcode) {
                                if (clsName.equals("x/xjcx") && name.equals("xvkd") && desc.equals("()V") && opcode == Opcodes.RETURN) {
                                    super.visitMethodInsn(Opcodes.INVOKESTATIC, "mod/J2meBridge", "onGameTick", "()V", false);
                                }
                                super.visitInsn(opcode);
                            }
                        };
                    }
                };
                cr.accept(cv, ClassReader.SKIP_FRAMES | ClassReader.SKIP_DEBUG);
                jos.putNextEntry(new JarEntry(je.getName()));
                jos.write(cw.toByteArray());
                jos.closeEntry();
            }
        }

        // Verify all bindings against actual bytecode
        List errors = new ArrayList();
        for (int i = 0; i < FIELDS.size(); i++) {
            FieldSpec fs = (FieldSpec) FIELDS.get(i);
            String k = fs.owner + "." + fs.name + ":" + fs.desc;
            Boolean actualStatic = (Boolean) existingFields.get(k);
            if (actualStatic == null) errors.add("Missing field: " + k);
            else if (actualStatic.booleanValue() != fs.isStatic) errors.add("Static mismatch field: " + k);
        }
        for (int i = 0; i < METHODS.size(); i++) {
            MethodSpec ms = (MethodSpec) METHODS.get(i);
            String k = ms.owner + "." + ms.name + ms.desc;
            Boolean actualStatic = (Boolean) existingMethods.get(k);
            if (actualStatic == null) errors.add("Missing method: " + k);
            else if (actualStatic.booleanValue() != ms.isStatic) errors.add("Static mismatch method: " + k);
        }
        for (int i = 0; i < CTORS.size(); i++) {
            CtorSpec cs = (CtorSpec) CTORS.get(i);
            String k = cs.owner + ".<init>" + cs.desc;
            if (!existingMethods.containsKey(k)) errors.add("Missing ctor: " + k);
        }
        if (!errors.isEmpty()) {
            for (int i = 0; i < errors.size(); i++) System.err.println("BRIDGE ERROR: " + errors.get(i));
            throw new RuntimeException("Bridge verification failed with " + errors.size() + " errors");
        }

        // Emit mod/XAccess.class
        byte[] xaccessBytes = generateXAccess();
        File modDir = new File(outBridgeDir, "mod");
        modDir.mkdirs();
        try (FileOutputStream fos = new FileOutputStream(new File(modDir, "XAccess.class"))) {
            fos.write(xaccessBytes);
        }
        System.out.println("Lowered game JAR + verified " + FIELDS.size() + " fields, "
                + METHODS.size() + " methods, " + CTORS.size() + " ctors -> mod/XAccess.class");
    }

    private static byte[] generateXAccess() {
        ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
        cw.visit(Opcodes.V1_3, Opcodes.ACC_PUBLIC | Opcodes.ACC_FINAL | Opcodes.ACC_SUPER,
                "mod/XAccess", null, "java/lang/Object", null);

        // Private constructor
        MethodVisitor init = cw.visitMethod(Opcodes.ACC_PRIVATE, "<init>", "()V", null, null);
        init.visitCode();
        init.visitVarInsn(Opcodes.ALOAD, 0);
        init.visitMethodInsn(Opcodes.INVOKESPECIAL, "java/lang/Object", "<init>", "()V", false);
        init.visitInsn(Opcodes.RETURN);
        init.visitMaxs(1, 1);
        init.visitEnd();

        // Field getters & setters
        for (int i = 0; i < FIELDS.size(); i++) {
            FieldSpec fs = (FieldSpec) FIELDS.get(i);
            String gDesc = fs.isStatic ? ("()" + fs.javaDesc) : ("(Ljava/lang/Object;)" + fs.javaDesc);
            MethodVisitor gm = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "get" + fs.bridgeName, gDesc, null, null);
            gm.visitCode();
            if (fs.isStatic) {
                gm.visitFieldInsn(Opcodes.GETSTATIC, fs.owner, fs.name, fs.desc);
            } else {
                gm.visitVarInsn(Opcodes.ALOAD, 0);
                gm.visitTypeInsn(Opcodes.CHECKCAST, fs.owner);
                gm.visitFieldInsn(Opcodes.GETFIELD, fs.owner, fs.name, fs.desc);
            }
            gm.visitInsn(Type.getType(fs.desc).getOpcode(Opcodes.IRETURN));
            gm.visitMaxs(0, 0);
            gm.visitEnd();

            if (fs.allowSet) {
                String sDesc = fs.isStatic ? ("(" + fs.javaDesc + ")V") : ("(Ljava/lang/Object;" + fs.javaDesc + ")V");
                MethodVisitor sm = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "set" + fs.bridgeName, sDesc, null, null);
                sm.visitCode();
                int varIdx = 0;
                if (!fs.isStatic) {
                    sm.visitVarInsn(Opcodes.ALOAD, 0);
                    sm.visitTypeInsn(Opcodes.CHECKCAST, fs.owner);
                    varIdx = 1;
                }
                Type ft = Type.getType(fs.desc);
                sm.visitVarInsn(ft.getOpcode(Opcodes.ILOAD), varIdx);
                if (ft.getSort() == Type.OBJECT || ft.getSort() == Type.ARRAY) {
                    if (!fs.desc.equals(fs.javaDesc)) {
                        sm.visitTypeInsn(Opcodes.CHECKCAST, ft.getInternalName());
                    }
                }
                sm.visitFieldInsn(fs.isStatic ? Opcodes.PUTSTATIC : Opcodes.PUTFIELD, fs.owner, fs.name, fs.desc);
                sm.visitInsn(Opcodes.RETURN);
                sm.visitMaxs(0, 0);
                sm.visitEnd();
            }
        }

        // Method invokers
        for (int i = 0; i < METHODS.size(); i++) {
            MethodSpec ms = (MethodSpec) METHODS.get(i);
            MethodVisitor mm = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "call" + ms.bridgeName, ms.javaDesc, null, null);
            mm.visitCode();
            Type[] realArgs = Type.getArgumentTypes(ms.desc);
            Type[] javaArgs = Type.getArgumentTypes(ms.javaDesc);
            int local = 0;
            if (!ms.isStatic) {
                mm.visitVarInsn(Opcodes.ALOAD, 0);
                mm.visitTypeInsn(Opcodes.CHECKCAST, ms.owner);
                local = 1;
            }
            for (int a = 0; a < realArgs.length; a++) {
                Type ja = javaArgs[ms.isStatic ? a : a + 1];
                Type ra = realArgs[a];
                mm.visitVarInsn(ja.getOpcode(Opcodes.ILOAD), local);
                if ((ra.getSort() == Type.OBJECT || ra.getSort() == Type.ARRAY) && !ra.equals(ja)) {
                    mm.visitTypeInsn(Opcodes.CHECKCAST, ra.getInternalName());
                }
                local += ja.getSize();
            }
            mm.visitMethodInsn(ms.isStatic ? Opcodes.INVOKESTATIC : Opcodes.INVOKEVIRTUAL, ms.owner, ms.name, ms.desc, false);
            Type ret = Type.getReturnType(ms.desc);
            mm.visitInsn(ret.getOpcode(Opcodes.IRETURN));
            mm.visitMaxs(0, 0);
            mm.visitEnd();
        }

        // Constructors -> return Object
        for (int i = 0; i < CTORS.size(); i++) {
            CtorSpec cs = (CtorSpec) CTORS.get(i);
            Type[] args = Type.getArgumentTypes(cs.desc);
            String jDesc = cs.desc.substring(0, cs.desc.indexOf(')') + 1) + "Ljava/lang/Object;";
            MethodVisitor cm = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "new" + cs.bridgeName, jDesc, null, null);
            cm.visitCode();
            cm.visitTypeInsn(Opcodes.NEW, cs.owner);
            cm.visitInsn(Opcodes.DUP);
            int local = 0;
            for (int a = 0; a < args.length; a++) {
                cm.visitVarInsn(args[a].getOpcode(Opcodes.ILOAD), local);
                local += args[a].getSize();
            }
            cm.visitMethodInsn(Opcodes.INVOKESPECIAL, cs.owner, "<init>", cs.desc, false);
            cm.visitInsn(Opcodes.ARETURN);
            cm.visitMaxs(0, 0);
            cm.visitEnd();
        }

        // Array allocators
        MethodVisitor mGrid = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "newXo5jGrid", "(II)Ljava/lang/Object;", null, null);
        mGrid.visitCode();
        mGrid.visitVarInsn(Opcodes.ILOAD, 0);
        mGrid.visitVarInsn(Opcodes.ILOAD, 1);
        mGrid.visitMultiANewArrayInsn("[[Lx/xo5j;", 2);
        mGrid.visitInsn(Opcodes.ARETURN);
        mGrid.visitMaxs(0, 0);
        mGrid.visitEnd();

        MethodVisitor mGridSet = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "setXo5jGrid", "(Ljava/lang/Object;IILjava/lang/Object;)V", null, null);
        mGridSet.visitCode();
        mGridSet.visitVarInsn(Opcodes.ALOAD, 0);
        mGridSet.visitTypeInsn(Opcodes.CHECKCAST, "[[Lx/xo5j;");
        mGridSet.visitVarInsn(Opcodes.ILOAD, 1);
        mGridSet.visitInsn(Opcodes.AALOAD);
        mGridSet.visitVarInsn(Opcodes.ILOAD, 2);
        mGridSet.visitVarInsn(Opcodes.ALOAD, 3);
        mGridSet.visitTypeInsn(Opcodes.CHECKCAST, "x/xo5j");
        mGridSet.visitInsn(Opcodes.AASTORE);
        mGridSet.visitInsn(Opcodes.RETURN);
        mGridSet.visitMaxs(0, 0);
        mGridSet.visitEnd();

        MethodVisitor mX5 = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "newX5x9Array", "(I)Ljava/lang/Object;", null, null);
        mX5.visitCode();
        mX5.visitVarInsn(Opcodes.ILOAD, 0);
        mX5.visitTypeInsn(Opcodes.ANEWARRAY, "x/x5x9");
        mX5.visitInsn(Opcodes.ARETURN);
        mX5.visitMaxs(0, 0);
        mX5.visitEnd();

        MethodVisitor mXns = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "newXns7Array", "(I)[Ljava/lang/Object;", null, null);
        mXns.visitCode();
        mXns.visitVarInsn(Opcodes.ILOAD, 0);
        mXns.visitTypeInsn(Opcodes.ANEWARRAY, "x/xns7");
        mXns.visitInsn(Opcodes.ARETURN);
        mXns.visitMaxs(0, 0);
        mXns.visitEnd();

        cw.visitEnd();
        return cw.toByteArray();
    }
}
