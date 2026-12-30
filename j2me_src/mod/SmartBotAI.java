package mod;

import java.util.Random;
import java.util.Vector;
import mod.bot.BlackFlagBots;
import mod.bot.PvpDuels;
import x.x5j3;
import x.xav5;

public final class SmartBotAI implements x5j3 {
    private static final int STATE_IDLE = 0;
    private static final int STATE_APPROACHING = 1;
    private static final int STATE_TAUNTING = 2;
    private static final int STATE_INVITING = 3;

    private static final int CMD_ACCEPT_PK = 9101;
    private static final int CMD_NOOP = 9102;

    private static final SmartBotAI INSTANCE = new SmartBotAI();
    private static final Random RNG = new Random();

    private static final String[] TAUNT_CHATS = {
        "pk ko ku",
        "solo 1 ván ko bạn",
        "test dame tí ko",
        "làm ván giao hữu ko bro",
        "ra đây làm ván nào",
        "đứng đó làm gì, pk ko",
        "giao lưu vài chiêu ko",
        "solo nhẹ ván ko"
    };

    private static final String[] ACCEPT_REQ_CHATS = {
        "tui nè",
        "solo đi",
        "đây nè bạn",
        "làm ván luôn"
    };

    private static final String[] EXPIRE_CHATS = {
        "sợ à =))",
        "thôi để lần sau",
        "gà thế",
        "chán ghê"
    };

    private static final String[] WIN_CHATS = {
        "gà quá bro =))",
        "còn non lắm",
        "gg nhé",
        "tập thêm đi bạn"
    };

    private static final String[] LOSE_CHATS = {
        "mạnh thế",
        "cay thế",
        "ảo thật đấy",
        "chịu thua luôn"
    };

    private static final String[] BOSS_BEG_CHATS = {
        "nhường đi",
        "tha",
        "xin đợt này",
        "nhường con này đi",
        "cho a xin đợt này"
    };

    private static final String[] BOSS_ULT_CHATS = {
        "xin nhé",
        "a xin",
        "a xin con này",
        "ăn trọn nhé"
    };

    private static final String[] BOSS_LOOT_DONE_CHATS = {
        "a xin nhé",
        "có cửa ko",
        "ngon",
        "tạm ổn",
        "cảm ơn nhé"
    };

    private static final String[] BOSS_SKIP_LOOT_CHATS = {
        "đồ cùi thế",
        "rác quá",
        "chả có gì",
        "thôi bỏ đi"
    };

    private static final int MAX_BH = 24;
    private static final int MAX_ULT_CD = 32;

    private static int lastMapId = -1;
    private static long lastNow = 0L;
    private static long nextCheckAt = 0L;
    private static int activeBotId = -1;
    private static int state = STATE_IDLE;
    private static long stateSince = 0L;
    private static long tauntDelayMs = 2000L;
    private static boolean pendingChatTrigger = false;
    private static long pendingChatTriggerAt = 0L;
    private static boolean chatTriggeredRun = false;
    private static Object lastInvitePopup = null;
    private static int idleTickCounter = 0;

    private static int pendingEndChatBotId = -1;
    private static int pendingEndChatMapId = -1;
    private static String pendingEndChatText = null;
    private static long pendingEndChatAt = 0L;
    private static boolean pendingEndChatCapsule = false;

    private static int lastBegBossIdentity = 0;
    private static boolean begDoneForBoss = false;
    private static long begScheduledAt = 0L;
    private static int bhCombatTickCounter = 0;

    private static final int[] bhBotIds = new int[MAX_BH];
    private static final int[] bhState = new int[MAX_BH];
    private static final long[] bhTimer = new long[MAX_BH];
    private static final boolean[] bhHadOwnLoot = new boolean[MAX_BH];
    private static final int[] bhTargetX = new int[MAX_BH];
    private static final int[] bhTargetY = new int[MAX_BH];

    private static final int[] ultBotIds = new int[MAX_ULT_CD];
    private static final long[] ultLastAt = new long[MAX_ULT_CD];
    private static int ultRingIdx = 0;

    private SmartBotAI() {}

    private static String pick(String[] arr) {
        return arr[RNG.nextInt(arr.length)];
    }

    private static void chat(Object ch, String msg) {
        if (ch == null || msg == null) return;
        try {
            XAccess.callCharChat(ch, msg);
        } catch (Throwable ignored) {}
    }

    private static void resetToIdle(long now, long cooldownMin, long cooldownSpan, boolean clearPopup) {
        if (clearPopup && lastInvitePopup != null) {
            try {
                Object scr = XAccess.callGetScreen();
                if (scr != null && XAccess.getInvitePopup(scr) == lastInvitePopup) {
                    XAccess.setInvitePopup(scr, null);
                }
            } catch (Throwable ignored) {}
        }
        state = STATE_IDLE;
        activeBotId = -1;
        stateSince = 0L;
        chatTriggeredRun = false;
        lastInvitePopup = null;
        nextCheckAt = now + cooldownMin + RNG.nextInt((int) cooldownSpan + 1);
    }

    private static boolean isPlayerAlive(Object ch) {
        if (ch == null) return false;
        int st = XAccess.getCharStatus(ch);
        if (st == 5) return false;
        return XAccess.getCharHp(ch) > 0L;
    }

    private static boolean isBotEligible(int botId) {
        if (botId <= 0) return false;
        try {
            Object bot = XAccess.callGetBotChar(botId);
            if (bot == null) return false;
            if (!isPlayerAlive(bot)) return false;
            if (XAccess.getCharFlagVkd(bot)) return false;
            Object stObj = XAccess.callGetBotState(botId, false);
            if (stObj == null) return false;
            byte active = XAccess.getBotActive(stObj);
            byte role = XAccess.getBotRole(stObj);
            byte st = XAccess.getBotState(stObj);
            if (active != 1) return false;
            if (role != 1 && role != 2) return false;
            if (st == 3) return false;
            return true;
        } catch (Throwable ignored) {
            return false;
        }
    }

    private static int findCandidateBot(Object player, boolean nearestOnly) {
        try {
            Object listObj = XAccess.getMapChars();
            if (!(listObj instanceof Vector)) return -1;
            Vector chars = (Vector) listObj;
            int px = XAccess.getCharX(player);
            int n = chars.size();
            int bestId = -1;
            int bestDist = Integer.MAX_VALUE;
            int[] pool = nearestOnly ? null : new int[Math.min(n, 32)];
            int poolCount = 0;

            for (int i = 0; i < n; i++) {
                Object ch = chars.elementAt(i);
                if (ch == null || ch == player) continue;
                int id = XAccess.getCharId(ch);
                if (!isBotEligible(id)) continue;
                int dx = Math.abs(px - XAccess.getCharX(ch));
                if (nearestOnly) {
                    if (dx < bestDist) {
                        bestDist = dx;
                        bestId = id;
                    }
                } else {
                    if (dx <= 500 && poolCount < pool.length) {
                        pool[poolCount++] = id;
                    }
                }
            }
            if (nearestOnly) return bestId;
            if (poolCount <= 0) return -1;
            return pool[RNG.nextInt(poolCount)];
        } catch (Throwable ignored) {
            return -1;
        }
    }

    private static boolean isBusyForInvite() {
        try {
            if (XAccess.getActiveDuel() != null) return true;
            if (XAccess.getSpecialEvent() != null) return true;
            if (XAccess.callIsLanBusy()) return true;
            if (XAccess.callIsEventBusy()) return true;
            return false;
        } catch (Throwable ignored) {
            return true;
        }
    }

    private static String getBotName(int botId, Object botChar) {
        try {
            Object prof = XAccess.callGetBotProfile(botId);
            if (prof != null) {
                String n = XAccess.getBotName(prof);
                if (n != null && n.length() > 0) return n;
            }
            if (botChar != null) {
                String n = XAccess.getCharName(botChar);
                if (n != null && n.length() > 0) return n;
            }
        } catch (Throwable ignored) {}
        return "bot";
    }

    private static void clearBossHunterState() {
        lastBegBossIdentity = 0;
        begDoneForBoss = false;
        begScheduledAt = 0L;
        bhCombatTickCounter = 0;
        for (int i = 0; i < MAX_BH; i++) {
            bhBotIds[i] = 0;
            bhState[i] = 0;
            bhTimer[i] = 0L;
            bhHadOwnLoot[i] = false;
            bhTargetX[i] = 0;
            bhTargetY[i] = 0;
        }
        for (int i = 0; i < MAX_ULT_CD; i++) {
            ultBotIds[i] = 0;
            ultLastAt[i] = 0L;
        }
    }

    private static int findOrAllocBhSlot(int botId) {
        int free = -1;
        for (int i = 0; i < MAX_BH; i++) {
            if (bhBotIds[i] == botId) return i;
            if (free < 0 && bhBotIds[i] <= 0) free = i;
        }
        if (free >= 0) {
            bhBotIds[free] = botId;
            bhState[free] = 0;
            bhTimer[free] = 0L;
            bhHadOwnLoot[free] = false;
            bhTargetX[free] = 0;
            bhTargetY[free] = 0;
        }
        return free;
    }

    private static int[] findNearestGroundItem(int bx, int by, int ownerFilter) {
        try {
            int[] ids = XAccess.getDropItemIds();
            int[] owners = XAccess.getDropOwners();
            if (ids == null || owners == null) return null;
            int len = Math.min(ids.length, owners.length);
            int bestX = -1;
            int bestY = -1;
            long bestDistSq = Long.MAX_VALUE;
            for (int i = 1000; i < len; i++) {
                if (ids[i] < 0) continue;
                if (ownerFilter > 0 && owners[i] != ownerFilter) continue;
                Object item = XAccess.callGetDropItem(i);
                if (item == null) continue;
                int ix = XAccess.getDropX(item);
                int iy = XAccess.getDropY(item);
                long dx = (long) ix - bx;
                long dy = (long) iy - by;
                long d2 = dx * dx + dy * dy;
                if (d2 < bestDistSq) {
                    bestDistSq = d2;
                    bestX = ix;
                    bestY = iy;
                }
            }
            if (bestX < 0) return null;
            return new int[]{bestX, bestY};
        } catch (Throwable ignored) {
            return null;
        }
    }

    private static int stepBotTowardX(Object bot, int targetX, int targetY) {
        int bx = XAccess.getCharX(bot);
        int by = XAccess.getCharY(bot);
        int dx = targetX - bx;
        int absDx = Math.abs(dx);
        XAccess.setCharDir(bot, dx >= 0 ? 1 : -1);
        if (absDx > 32) {
            int step = Math.min(12, absDx - 24);
            int nx = bx + (dx > 0 ? step : -step);
            nx = XAccess.callClampX(nx);
            int ny = by;
            int g = XAccess.callSnapGround(bot, nx, targetY);
            if (g >= 0) ny = g;
            XAccess.setCharX(bot, nx);
            XAccess.setCharY(bot, ny);
            XAccess.setCharCxSend(bot, nx);
            XAccess.setCharCySend(bot, ny);
            XAccess.setCharStatus(bot, 2);
            return Math.abs(targetX - nx);
        }
        XAccess.setCharStatus(bot, 1);
        return absDx;
    }

    private static void tickBossHunterCombat(int currentMapId, long now) {
        try {
            bhCombatTickCounter++;
            if (bhCombatTickCounter % 15 != 0) return;
            Object[] profiles = XAccess.getBotArr();
            if (profiles == null) return;
            Object bossFound = null;
            Object[] hunters = new Object[Math.min(profiles.length, 24)];
            int hunterCount = 0;

            for (int i = 0; i < profiles.length; i++) {
                Object prof = profiles[i];
                if (prof == null) continue;
                int botId = XAccess.getBotId(prof);
                if (botId <= 0) continue;
                Object stObj = XAccess.callGetBotState(botId, false);
                if (stObj == null) continue;
                if (XAccess.getBotActive(stObj) != 1) continue;
                if (XAccess.getBotRole(stObj) != 3) continue;
                if (XAccess.getBotLeaveMode(stObj) != 0) continue;
                Object target = XAccess.getBotBossTarget(stObj);
                if (target == null || !isPlayerAlive(target)) continue;
                Object bot = XAccess.callGetBotChar(botId);
                if (bot == null || !isPlayerAlive(bot)) continue;
                if (bossFound == null) bossFound = target;
                if (target == bossFound && hunterCount < hunters.length) {
                    hunters[hunterCount++] = bot;
                }
            }

            if (bossFound == null || hunterCount <= 0) return;
            int bossId = System.identityHashCode(bossFound);
            if (bossId != lastBegBossIdentity) {
                lastBegBossIdentity = bossId;
                begDoneForBoss = false;
                begScheduledAt = now + 2500L + RNG.nextInt(3500);
                return;
            }
            if (!begDoneForBoss && now >= begScheduledAt) {
                Object chosen = hunters[RNG.nextInt(hunterCount)];
                chat(chosen, pick(BOSS_BEG_CHATS));
                begDoneForBoss = true;
            }
        } catch (Throwable ignored) {}
    }

    public static void onBotCastUlt(Object bot, Object aiState) {
        try {
            if (bot == null || aiState == null) return;
            if (XAccess.getBotRole(aiState) != 3) return;
            int botId = XAccess.getCharId(bot);
            long now = lastNow;
            for (int i = 0; i < MAX_ULT_CD; i++) {
                if (ultBotIds[i] == botId) {
                    if (now - ultLastAt[i] < 1200L) return;
                    ultLastAt[i] = now;
                    chat(bot, pick(BOSS_ULT_CHATS));
                    return;
                }
            }
            ultBotIds[ultRingIdx] = botId;
            ultLastAt[ultRingIdx] = now;
            ultRingIdx = (ultRingIdx + 1) % MAX_ULT_CD;
            chat(bot, pick(BOSS_ULT_CHATS));
        } catch (Throwable ignored) {}
    }

    public static void onBossHunterOwnLoot(int botId, Object bot) {
        if (botId <= 0 || bot == null) return;
        try {
            int slot = findOrAllocBhSlot(botId);
            if (slot >= 0) {
                bhHadOwnLoot[slot] = true;
            }
            int bx = XAccess.getCharX(bot);
            int by = XAccess.getCharY(bot);
            int[] pos = findNearestGroundItem(bx, by, botId);
            if (pos != null) {
                int absDx = stepBotTowardX(bot, pos[0], pos[1]);
                if (absDx <= 32) {
                    int nx = XAccess.getCharX(bot);
                    int ny = XAccess.getCharY(bot);
                    XAccess.callBotPickupDrop(botId, nx, ny, lastNow);
                }
            }
        } catch (Throwable ignored) {}
    }

    public static boolean tickBossHunterPostKill(int botId, Object bot, int mapId, long now) {
        if (botId <= 0 || bot == null) return false;
        try {
            if (mapId != lastMapId) return false;
            int slot = findOrAllocBhSlot(botId);
            if (slot < 0) return false;

            int st = bhState[slot];
            if (st == 0) {
                if (bhHadOwnLoot[slot]) {
                    chat(bot, pick(BOSS_LOOT_DONE_CHATS));
                    bhState[slot] = 3;
                    bhTimer[slot] = now + 900L + RNG.nextInt(500);
                    return true;
                }
                int bx = XAccess.getCharX(bot);
                int by = XAccess.getCharY(bot);
                int[] pos = findNearestGroundItem(bx, by, -1);
                if (pos != null && RNG.nextInt(100) < 65) {
                    bhState[slot] = 1;
                    bhTargetX[slot] = pos[0];
                    bhTargetY[slot] = pos[1];
                    bhTimer[slot] = now + 2200L + RNG.nextInt(1400);
                } else {
                    bhState[slot] = 2;
                    bhTimer[slot] = now + 600L + RNG.nextInt(800);
                }
                return true;
            }

            if (st == 1) {
                int absDx = stepBotTowardX(bot, bhTargetX[slot], bhTargetY[slot]);
                if ((absDx <= 32 && now >= bhTimer[slot] - 900L) || now >= bhTimer[slot]) {
                    XAccess.setCharStatus(bot, 1);
                    chat(bot, pick(BOSS_LOOT_DONE_CHATS));
                    bhState[slot] = 3;
                    bhTimer[slot] = now + 900L + RNG.nextInt(500);
                }
                return true;
            }

            if (st == 2) {
                if (now >= bhTimer[slot]) {
                    chat(bot, pick(BOSS_SKIP_LOOT_CHATS));
                    bhState[slot] = 3;
                    bhTimer[slot] = now + 900L + RNG.nextInt(500);
                }
                return true;
            }

            if (st == 3) {
                if (now >= bhTimer[slot]) {
                    bhBotIds[slot] = 0;
                    bhState[slot] = 0;
                    bhTimer[slot] = 0L;
                    bhHadOwnLoot[slot] = false;
                    return false;
                }
                return true;
            }
            return false;
        } catch (Throwable ignored) {
            return false;
        }
    }

    public static void tick(int currentMapId, long now) {
        try {
            lastNow = now;

            if (currentMapId != lastMapId) {
                lastMapId = currentMapId;
                pendingChatTrigger = false;
                pendingChatTriggerAt = 0L;
                pendingEndChatBotId = -1;
                pendingEndChatMapId = -1;
                pendingEndChatText = null;
                pendingEndChatAt = 0L;
                pendingEndChatCapsule = false;
                clearBossHunterState();
                resetToIdle(now, 60000L, 60000L, false);
                return;
            }

            if (pendingEndChatBotId > 0 && now >= pendingEndChatAt) {
                int savedBotId = pendingEndChatBotId;
                int savedMapId = pendingEndChatMapId;
                String savedText = pendingEndChatText;
                boolean savedCapsule = pendingEndChatCapsule;
                pendingEndChatBotId = -1;
                pendingEndChatMapId = -1;
                pendingEndChatText = null;
                pendingEndChatAt = 0L;
                pendingEndChatCapsule = false;
                if (savedMapId == currentMapId) {
                    Object bot = XAccess.callGetBotChar(savedBotId);
                    if (bot != null) {
                        chat(bot, savedText);
                    }
                    if (savedCapsule) {
                        BlackFlagBots.queueLeave(savedBotId, savedMapId, now);
                    }
                }
            }

            tickBossHunterCombat(currentMapId, now);

            Object player = XAccess.callGetMyChar();
            boolean blocked = isBusyForInvite() || !isPlayerAlive(player);
            if (blocked) {
                if (state != STATE_IDLE) {
                    resetToIdle(now, 60000L, 60000L, true);
                }
                return;
            }

            if (state == STATE_IDLE) {
                if (pendingChatTrigger) {
                    if (now < pendingChatTriggerAt) {
                        return;
                    }
                    pendingChatTrigger = false;
                    pendingChatTriggerAt = 0L;
                    int botId = findCandidateBot(player, true);
                    if (botId > 0) {
                        Object bot = XAccess.callGetBotChar(botId);
                        if (bot != null) {
                            activeBotId = botId;
                            state = STATE_APPROACHING;
                            stateSince = now;
                            chatTriggeredRun = true;
                            chat(bot, pick(ACCEPT_REQ_CHATS));
                        }
                    }
                    return;
                }
                idleTickCounter++;
                if (idleTickCounter % 10 != 0) return;
                if (now < nextCheckAt) return;
                if (RNG.nextInt(100) >= 30) {
                    nextCheckAt = now + 60000L + RNG.nextInt(60001);
                    return;
                }
                int botId = findCandidateBot(player, false);
                if (botId <= 0) {
                    nextCheckAt = now + 60000L + RNG.nextInt(60001);
                    return;
                }
                activeBotId = botId;
                state = STATE_APPROACHING;
                stateSince = now;
                chatTriggeredRun = false;
                return;
            }

            if (state == STATE_APPROACHING) {
                if (now - stateSince > 8000L || !isBotEligible(activeBotId)) {
                    resetToIdle(now, 60000L, 60000L, false);
                    return;
                }
                Object bot = XAccess.callGetBotChar(activeBotId);
                if (bot == null) {
                    resetToIdle(now, 60000L, 60000L, false);
                    return;
                }
                int px = XAccess.getCharX(player);
                int py = XAccess.getCharY(player);
                int bx = XAccess.getCharX(bot);
                int by = XAccess.getCharY(bot);
                int dx = px - bx;
                int absDx = Math.abs(dx);
                XAccess.setCharDir(bot, dx >= 0 ? 1 : -1);
                if (absDx > 50) {
                    int step = Math.min(12, absDx - 45);
                    int nx = bx + (dx > 0 ? step : -step);
                    nx = XAccess.callClampX(nx);
                    int ny = by;
                    int g = XAccess.callSnapGround(bot, nx, py);
                    if (g >= 0) ny = g;
                    XAccess.setCharX(bot, nx);
                    XAccess.setCharY(bot, ny);
                    XAccess.setCharCxSend(bot, nx);
                    XAccess.setCharCySend(bot, ny);
                    XAccess.setCharStatus(bot, 2);
                    return;
                }
                XAccess.setCharStatus(bot, 1);
                if (!chatTriggeredRun) {
                    chat(bot, pick(TAUNT_CHATS));
                }
                state = STATE_TAUNTING;
                stateSince = now;
                tauntDelayMs = 1500L + RNG.nextInt(1001);
                return;
            }

            if (state == STATE_TAUNTING) {
                if (!isBotEligible(activeBotId)) {
                    resetToIdle(now, 60000L, 60000L, false);
                    return;
                }
                Object bot = XAccess.callGetBotChar(activeBotId);
                if (bot == null) {
                    resetToIdle(now, 60000L, 60000L, false);
                    return;
                }
                int dx = XAccess.getCharX(player) - XAccess.getCharX(bot);
                XAccess.setCharDir(bot, dx >= 0 ? 1 : -1);
                XAccess.setCharStatus(bot, 1);

                long elapsed = now - stateSince;
                if (elapsed < tauntDelayMs) return;

                Object scr = XAccess.callGetScreen();
                if (scr == null) {
                    resetToIdle(now, 60000L, 60000L, false);
                    return;
                }
                if (XAccess.getInvitePopup(scr) != null) {
                    if (elapsed > tauntDelayMs + 4000L) {
                        resetToIdle(now, 60000L, 60000L, false);
                    }
                    return;
                }

                String botName = getBotName(activeBotId, bot);
                String msg = botName + " muốn thách đấu với bạn.";
                xav5 yesCmd = new xav5("Đồng ý", INSTANCE, CMD_ACCEPT_PK, new Integer(activeBotId));
                xav5 dummyCmd = new xav5("", INSTANCE, CMD_NOOP, null);
                Object popup = XAccess.newX1uf();
                XAccess.callPopupShow(popup, msg, yesCmd, dummyCmd);
                XAccess.setPopupTimer(popup, 20);
                XAccess.setInvitePopup(scr, popup);
                lastInvitePopup = popup;
                state = STATE_INVITING;
                stateSince = now;
                return;
            }

            if (state == STATE_INVITING) {
                Object scr = XAccess.callGetScreen();
                if (scr == null || XAccess.getInvitePopup(scr) != lastInvitePopup) {
                    Object bot = XAccess.callGetBotChar(activeBotId);
                    if (bot != null && isPlayerAlive(bot)) {
                        chat(bot, pick(EXPIRE_CHATS));
                    }
                    resetToIdle(now, 180000L, 180000L, false);
                }
            }
        } catch (Throwable ignored) {}
    }

    public static void onPlayerChat(String text) {
        if (text == null) return;
        String s = text.trim().toLowerCase();
        if (s.length() == 0 || s.length() > 40) return;
        boolean matched = s.equals("pk")
                || s.equals("solo")
                || s.equals("ai pk")
                || s.equals("pk ko")
                || s.equals("solo ko")
                || s.equals("thách đấu")
                || s.equals("thach dau")
                || s.equals("giao hữu")
                || s.equals("giao huu")
                || s.startsWith("pk ")
                || s.endsWith(" pk")
                || s.indexOf(" pk ") >= 0
                || s.startsWith("solo ")
                || s.endsWith(" solo")
                || s.indexOf(" solo ") >= 0
                || s.indexOf("thách đấu") >= 0
                || s.indexOf("giao hữu") >= 0;
        if (matched && state == STATE_IDLE) {
            pendingChatTrigger = true;
            pendingChatTriggerAt = lastNow + 1000L;
        }
    }

    public static void onDuelEnded(int botId, boolean playerWon, int mapId, long now) {
        if (botId <= 0) return;
        try {
            if (mapId != lastMapId) return;
            pendingEndChatBotId = botId;
            pendingEndChatMapId = mapId;
            pendingEndChatText = playerWon ? pick(LOSE_CHATS) : pick(WIN_CHATS);
            pendingEndChatAt = now + 1000L;
            pendingEndChatCapsule = playerWon;
        } catch (Throwable ignored) {}
    }

    public void x3u4(int idAction, Object p) {
        try {
            if (idAction != CMD_ACCEPT_PK) return;
            if (!(p instanceof Integer)) return;
            int botId = ((Integer) p).intValue();
            long now = lastNow;
            resetToIdle(now, 180000L, 180000L, true);
            PvpDuels.acceptNow(botId, lastMapId, 0L);
        } catch (Throwable ignored) {}
    }
}
