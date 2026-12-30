package mod;

import java.util.Random;

/**
 * Port of src-25-06 NewBot.Getname() for diverse bot naming.
 * Deterministic per botId so a bot keeps the same name across ticks.
 */
public final class BotNameGen {
    private static final int MIN_LENGTH = 5;
    private static final int MAX_LENGTH = 10;

    private static final String[] HEROES = {
        "goku", "vegeta", "kakarot", "cadic", "gohan", "goten",
        "trunks", "broly", "picolo", "krillin", "yamcha", "tienshin",
        "chaozu", "nappa", "raditz", "bardock", "fide", "cooler",
        "xenbohung", "mabu", "bubu", "cell", "berus", "whis",
        "hit", "jiren", "toppo", "kefla", "caulifla", "zamasu",
        "gogeta", "vegito", "gotenks", "tapion", "janemba", "turles",
        "bulma", "chichi", "videl", "pan", "uub", "kaio",
        "namek", "saiyan", "xayda", "ssj", "kame"
    };

    private static final String[] GIVEN_NAMES = {
        "tuananh", "minhduc", "hoanglong", "quanghuy", "thanhdat", "ductrong",
        "anhtuan", "huyhoang", "vanlam", "hoangnam", "quocbao", "giabao",
        "minhkhoi", "trungkien", "vietanh", "duykhanh", "tienphat", "hailong",
        "bexinh", "thuylinh", "ngoclan", "kieutrang", "baotran", "myngoc",
        "linhchi", "thaovy", "phuongnhi", "khanhlinh", "huy", "long",
        "dat", "nam", "khoa", "phong", "linh", "trang",
        "yen", "hung", "cuong", "thang", "tung"
    };

    private static final String[] NICKNAMES = {
        "gacon", "danchoi", "cuchoi", "satthu", "trumcuoi", "codon",
        "thosan", "langtu", "daigia", "thantai", "vodoi", "bomthoi",
        "aimong", "ngheo", "luoibieng", "noobvn", "trumup", "saibatu",
        "cuopboss", "sanboss", "cayngoc", "bocphot", "nhoccon", "hacam",
        "bachho", "songgio", "cantho", "saigon", "hanoi", "miendat",
        "ngocrong", "denlong", "tiachop", "baotap"
    };

    private static final String[] TITLES = {
        "mr", "be", "anh", "cu", "ong", "vua",
        "trum", "chu", "em", "kid", "pro", "top",
        "sir", "its", "thay"
    };

    private static final String[] TAILS = {
        "vn", "pro", "vip", "kun", "tv", "boy",
        "no1", "xx", "zz", "ne", "day", "vjp",
        "pk", "god"
    };

    private static final String[] NUMBER_TAILS = {
        "123", "99", "88", "68", "79", "113",
        "007", "01", "9x", "2k", "2k1", "2k3",
        "2k5", "86", "6789", "1st"
    };

    private BotNameGen() {}

    public static String pickName(int botId, String origName) {
        if (origName == null || origName.startsWith("BOT test")) {
            return origName;
        }
        int bucket = Math.abs(botId * 31 + 17) % 100;
        if (bucket < 65) {
            return getName(botId).toLowerCase(java.util.Locale.US);
        }
        return origName.toLowerCase(java.util.Locale.US);
    }

    public static String getName(int botId) {
        long seed = (((long) botId) * 0x9E3779B97F4A7C15L) ^ 0x517CC1B727220A95L;
        Random rnd = new Random(seed);
        int style = rnd.nextInt(100);
        if (style < 25) {
            return withTail(GIVEN_NAMES, String.valueOf(rnd.nextInt(90) + 10), rnd);
        }
        if (style < 40) {
            return withTail(HEROES, String.valueOf(rnd.nextInt(990) + 10), rnd);
        }
        if (style < 55) {
            return withTail(NICKNAMES, randomValue(NUMBER_TAILS, rnd), rnd);
        }
        if (style < 70) {
            return withTail(rnd.nextInt(2) == 0 ? HEROES : NICKNAMES, randomValue(TAILS, rnd), rnd);
        }
        if (style < 85) {
            String title = randomValue(TITLES, rnd);
            String tail = String.valueOf(rnd.nextInt(10));
            String[] names = rnd.nextInt(2) == 0 ? HEROES : GIVEN_NAMES;
            return title + withTail(names, tail, MAX_LENGTH - title.length(), rnd);
        }
        if (style < 95) {
            String hero = fittingValue(HEROES, MAX_LENGTH - MIN_LENGTH + 1, rnd);
            return hero + fittingValue(GIVEN_NAMES, MAX_LENGTH - hero.length(), rnd);
        }
        return "x" + withTail(HEROES, "x", MAX_LENGTH - 1, rnd);
    }

    private static String randomValue(String[] values, Random rnd) {
        return values[rnd.nextInt(values.length)];
    }

    private static String withTail(String[] values, String tail, Random rnd) {
        return withTail(values, tail, MAX_LENGTH, rnd);
    }

    private static String withTail(String[] values, String tail, int maxLength, Random rnd) {
        return fittingValue(values, maxLength - tail.length(), rnd) + tail;
    }

    private static String fittingValue(String[] values, int maxLength, Random rnd) {
        String value = randomValue(values, rnd);
        for (int i = 0; i < 30 && value.length() > maxLength; i++) {
            value = randomValue(values, rnd);
        }
        return value.substring(0, Math.min(value.length(), maxLength));
    }
}
