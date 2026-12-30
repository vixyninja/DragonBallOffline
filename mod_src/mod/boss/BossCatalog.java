package mod.boss;

import static mod.core.GameRefs.*;

public final class BossCatalog {
    private static final String[][] MINI_BOSS_PATTERNS = {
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

    private static final String[] EXCLUDED_NAME_PARTS = {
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

    public static boolean matchesMiniBoss(String nameLower, int miniIdx) {
        String[] pats = MINI_BOSS_PATTERNS[miniIdx];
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

    public static boolean isMiniBoss(String nameLower) {
        if (nameLower != null && nameLower.indexOf("ssj broly") >= 0) return false;
        for (int i = 0; i < MINI_BOSS_PATTERNS.length; i++) {
            if (matchesMiniBoss(nameLower, i)) return true;
        }
        return false;
    }

    public static boolean isExcludedWorldBoss(String nameLower, int tplId) {
        if (nameLower == null || nameLower.length() == 0 || "$".equals(nameLower)) return true;
        // Exclude Saibamen clones (Số 1..6), Nađíc, Cađích (-6001..-6011) and event bosses (-93..-97)
        if ((tplId <= -6001 && tplId >= -6020) || (tplId <= -93 && tplId >= -97)) return true;
        for (int i = 0; i < EXCLUDED_NAME_PARTS.length; i++) {
            if (nameLower.indexOf(EXCLUDED_NAME_PARTS[i]) >= 0) return true;
        }
        return false;
    }

    public static int worldBossOrder(Object b, String nameLower) {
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

    public static String groupKey(Object b, String nameLower) {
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

    public static String displayName(Object b, String name, String nameLower) {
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

    private BossCatalog() {}
}
