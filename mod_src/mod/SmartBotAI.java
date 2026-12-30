package mod;

import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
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
        "solo nhẹ ván ko",
        "ngứa tay quá, solo ko",
        "dám làm ván ko bạn",
        "nhìn mạnh đấy, thử ko",
        "ra solo cho vui nè",
        "đang rảnh, làm ván ko",
        "thua ko được khóc nha",
        "nhìn mặt là biết gà rồi",
        "solo ko hay sợ",
        "đứng im cho đánh nè gà",
        "trẻ trâu ra đây solo",
        "nhường 1 tay cũng thắng",
        "đồ xịn mà đánh như gà",
        "ê thằng gà, solo ko"
    };

    private static final String[] ACCEPT_REQ_CHATS = {
        "tui nè",
        "solo đi",
        "đây nè bạn",
        "làm ván luôn",
        "ok chờ tí tới liền",
        "chiến thì chiến",
        "nhẹ tay thôi nha",
        "được luôn"
    };

    private static final String[] EXPIRE_CHATS = {
        "sợ à =))",
        "thôi để lần sau",
        "gà thế",
        "chán ghê",
        "thôi ko ép",
        "bận thì thôi",
        "lúc khác nha",
        "tưởng gan lắm chứ",
        "né hoài vậy",
        "chạy lẹ vl",
        "biết ngay là ko dám",
        "võ mồm là giỏi",
        "sợ vãi ra rồi kìa",
        "nhát như cáy",
        "sợ vãi đái rồi kìa",
        "đồ hèn, võ mồm là giỏi"
    };

    private static final String[] WIN_CHATS = {
        "gà quá bro =))",
        "còn non lắm",
        "gg nhé",
        "tập thêm đi bạn",
        "dễ quá =))",
        "về luyện thêm rồi gặp lại",
        "hên thôi à",
        "suýt thua đấy",
        "làm ván nữa ko",
        "trình còi mà cũng solo",
        "khóc đi, khóc to lên",
        "xoá game đi bạn",
        "tưởng gì, hoá ra gà",
        "đánh bằng chân cũng thắng",
        "về bú sữa đi em",
        "quá non quá xanh",
        "non vcl, về tập đi",
        "ngu thì chết, bệnh tật gì",
        "xoá mẹ game đi"
    };

    private static final String[] LOSE_CHATS = {
        "mạnh thế",
        "cay thế",
        "ảo thật đấy",
        "chịu thua luôn",
        "đánh gì ghê vậy",
        "lag quá mà",
        "để luyện thêm đã",
        "xin làm đệ được ko",
        "hôm nay xui thôi",
        "ăn hên vl",
        "đồ xịn chứ trình gì",
        "chơi dơ vl",
        "cay vl, solo lại",
        "tại lag thôi nhé",
        "có ngon cởi đồ ra solo",
        "đợi đó, bố quay lại",
        "đm ăn hên thôi",
        "cay vcl, lại ván nữa"
    };

    private static final String[] BOSS_BEG_CHATS = {
        "nhường đi",
        "tha",
        "xin đợt này",
        "nhường con này đi",
        "cho a xin đợt này",
        "để tui con này nha",
        "ai cũng có phần mà",
        "canh nãy giờ rồi á",
        "đừng ks nha mấy ông"
    };

    private static final String[] BOSS_ULT_CHATS = {
        "xin nhé",
        "a xin",
        "a xin con này",
        "ăn trọn nhé",
        "né ra né ra",
        "tới công chuyện luôn",
        "đỡ nè",
        "hết máu chưa"
    };

    private static final String[] BOSS_LOOT_DONE_CHATS = {
        "a xin nhé",
        "có cửa ko",
        "ngon",
        "tạm ổn",
        "cảm ơn nhé",
        "hên ghê",
        "ko uổng công",
        "lụm lẹ",
        "đi con khác thôi"
    };

    private static final String[] BOSS_SKIP_LOOT_CHATS = {
        "đồ cùi thế",
        "rác quá",
        "chả có gì",
        "thôi bỏ đi",
        "phí đậu quá",
        "nghèo vẫn hoàn nghèo",
        "lần nào cũng vậy",
        "đi săn con khác"
    };

    private static final String[] AMBIENT_CHATS = {
        "ai có đậu thần cho xin",
        "đang chờ bang gọi đi doanh trại",
        "tối nay săn boss ko",
        "kiếm ngọc rồng hoài ko đủ",
        "hết đậu thần rồi",
        "ai có ngọc 3 sao ko",
        "đợi capsule tí",
        "mới từ Namếc về nè",
        "đệ tử tui lại lười đánh rồi",
        "ước rồng thần gì giờ ta",
        "đi Tương Lai ko ae",
        "Bà Hạt Mít lại ép xịt đồ tui rồi",
        "học Kaioken tốn tiềm năng ghê",
        "có ai thấy Broly đâu ko",
        "ghé Santa coi cải trang tí",
        "lên Siêu Xayda bao giờ đây"
    };

    private static final String[] FARM_CHATS = {
        "quái ra lẹ đi",
        "cày xuyên đêm luôn",
        "sắp đủ tiềm năng rồi",
        "con này trâu thế",
        "đừng ks nha",
        "rớt ngọc rồng đi mà",
        "up chỗ này ngon",
        "đánh hoài ko rớt gì",
        "hết KI rồi",
        "một chưởng một con",
        "sm lên chậm ghê",
        "chỗ này của tui nha",
        "đệ tử đánh phụ cái coi",
        "thêm vài con nữa đi săn boss"
    };

    private static final String[] PLAYER_LOW_HP_CHATS = {
        "ăn đậu kìa bạn",
        "coi chừng chết á",
        "máu đỏ rồi kìa",
        "chạy đi bạn ơi",
        "né ra hồi máu đi",
        "sắp nằm rồi kìa =))",
        "chạy đi gà",
        "lì đòn vậy, chết giờ"
    };

    private static final String[] PLAYER_DEAD_CHATS = {
        "trời ơi chết rồi",
        "hồi sinh lẹ đi bạn",
        "tội ghê",
        "đứng dậy đi bạn ơi",
        "đã nói coi chừng mà",
        "gà vl",
        "nằm đó luôn đi",
        "chết là vừa",
        "đánh thế mà cũng đánh",
        "trình đó mà đòi up",
        "ngủ ngon nha gà",
        "sml chưa",
        "gà vcl",
        "nằm đó luôn đi thằng gà",
        "chết là đáng đời",
        "đánh ngu thì chết thôi",
        "trình đó mà đòi up, phế vl",
        "sml chưa con"
    };

    private static final String[][] BOT_DIALOGUES = {
        {"up ở đây lâu chưa", "từ sáng giờ rồi", "trâu vậy", "quen rồi =))"},
        {"tối săn boss ko", "đi, mấy giờ", "tầm 9h", "ok chốt"},
        {"sm nhiêu rồi", "còn thấp lắm", "ráng cày đi"},
        {"có đậu dư ko", "còn đúng 1 viên", "thôi giữ đi"},
        {"mới rớt đồ ngon nè", "gì đó", "đồ cùi =))", "làm mừng hụt"},
        {"solo ko", "đang bận up", "sợ thì nói"},
        {"bang ông còn chỗ ko", "còn, vô đi", "để tối vô"},
        {"qua map khác up ko", "chỗ này được rồi", "ừ vậy ở lại"},
        {"hôm qua gặp Broly", "rồi sao", "chạy chứ sao =))"},
        {"ông ks con của tui", "ai nhanh thì được", "chơi kỳ vậy"},
        {"gom đủ 7 viên ngọc chưa", "mới 3 viên", "cố lên"},
        {"ước rồng thần gì đó", "đẹp trai nhất vũ trụ", "rồng thần cũng bó tay =))"},
        {"ê thằng ks", "ks cái đầu mày", "đm trả con quái đây", "trình đâu mà đòi, cút"},
        {"nhìn cái gì thằng ngu", "nhìn mặt mày ngu vcl", "thích chết à", "vào đây, bố chờ"},
        {"trình mày bao nhiêu", "đủ đập chết mẹ mày", "mạnh mồm vl", "mồm to hơn trình mày là được"},
        {"nhìn đồ thằng này kìa =))", "sao, ghen ăn tức ở à", "ve chai còn đéo lấy"},
        {"hôm qua thằng nào nằm trước", "tại lag", "ừ lag, lag não"},
        {"cút chỗ khác up", "đất nhà mày à", "ừ đó rồi sao", "ngáo vcl"},
        {"mày hack à thằng kia", "gà thì đổ tại hack", "óc chó", "chó cắn chó sủa =))"}
    };

    private static final String[][] REPLY_KEYWORDS = {
        {"gà", "ga", "gà quá", "noob", "ngu", "cùi", "yếu", "phế", "óc", "non", "rác", "cút", "câm", "trẻ trâu", "tre trau", "blem", "lêu lêu", "sml", "gà vl", "vl", "khóc đi", "blem ko", "óc chó", "ngu vl", "đm", "dm", "vcl", "cc", "đéo", "láo", "chó", "dcm", "đcm"},
        {"boss", "broly", "săn boss", "fide", "xên", "super broly"},
        {"xin vàng", "xin đồ", "xin ngọc", "xin đậu", "cho xin", "cho vàng", "cho đồ", "cho ngọc", "xin vang", "xin do", "xin ngoc", "cho vang"},
        {"sức mạnh", "suc manh", "sm", "cấp mấy", "cap may", "level", "lv"},
        {"up", "farm", "cày", "cay", "luyện", "luyen", "ở đâu", "o dau", "map nào", "map nao"},
        {"bye", "pp", "tạm biệt", "tam biet", "đi ngủ", "di ngu", "off", "out"},
        {"cảm ơn", "cám ơn", "cam on", "thanks", "thank", "tks", "ty"},
        {"mạnh", "pro", "đỉnh", "ghê", "manh", "dinh", "xinh"},
        {"hi", "hello", "helo", "alo", "chào", "chao", "xin chào", "hế lô", "ê", "hey"},
        {"haha", "hihi", "hehe", "kkk", "=))", ":))", "=)", ":)"}
    };

    private static final String[][] REPLY_CHATS = {
        {"gà mà gáy to ghê", "thử rồi biết", "chê thì đánh đi", "nói cái đéo gì đấy thằng gà", "mồm to trình nhỏ", "câm mồm lại đi", "cay rồi kìa, khóc đi", "mạnh thì solo, đừng sủa", "về up thêm rồi hẵng chửi", "chửi như con nít cấp 1", "mày soi gương mà nói à", "đm thích solo ko", "ngu mà cứ thích thể hiện", "thằng này thiếu đòn vl"},
        {"boss giờ đông người giành lắm", "thấy boss nhớ hú nha", "rủ thêm người đi cho chắc", "tui cũng đang canh boss", "con đó trâu lắm, coi chừng"},
        {"tui còn nghèo hơn bạn", "hết sạch rồi bro", "tự cày đi bạn ơi", "có đâu mà cho =))", "ráng farm đi là có"},
        {"mới tập chơi thôi à", "đủ xài =))", "còn thua bạn xa", "bí mật", "hỏi chi, solo là biết"},
        {"up ở đây cũng được nè", "chỗ nào vắng thì up", "qua map cao hơn lên lẹ hơn", "cày đều là mạnh thôi", "rủ bạn up chung cho vui"},
        {"bye bạn", "pp nha", "mai gặp lại", "ngủ ngon nha", "off sớm vậy"},
        {"ko có gì", "có gì đâu bạn", "khách sáo ghê", "hihi"},
        {"quá khen =))", "bạn cũng ghê mà", "bình thường thôi à", "cảm ơn nha", "nói thiệt hả"},
        {"chào bạn", "hi", "hello nha", "alo nghe nè", "chào, up chung ko", "ê bạn"},
        {"cười gì đó", "vui dữ ta", "=))", "haha", "có gì vui kể nghe"}
    };

    private static final String[] QUESTION_CHATS = {
        "ko biết nữa",
        "chắc vậy á",
        "hỏi người khác thử",
        "để nghĩ đã",
        "có thể =))",
        "tui cũng đang thắc mắc"
    };

    private static final String[] SMALL_TALK_CHATS = {
        "ừ",
        "vậy hả",
        "ghê vậy",
        "thiệt ko",
        "nghe cũng được",
        "ờ ha"
    };

    private static final String[] TRASH_CHATS = {
        "ê thằng gà, nhìn cái gì",
        "đánh ngu vcl",
        "trình cc gì mà đòi up ở đây",
        "đồ óc chó giành quái à",
        "tay to mà đánh như hạch",
        "cút ra chỗ khác cho tao up",
        "thằng này mua acc chắc luôn",
        "ngu như bò mà cứ thích solo",
        "mặt thì ngu mà mồm thì to",
        "up cả đời vẫn là phế",
        "đm lại gặp thằng gà này",
        "bấm phím bằng chân à thằng ngu",
        "con quái nó còn khinh mày",
        "đồ thì cùi, người thì láo",
        "kêu cả bang mày ra đây tao chấp",
        "trình này Yamcha còn đập được",
        "sm có 5 mà bày đặt",
        "yếu như Saibamen",
        "đệ tử tao còn đánh hay hơn mày"
    };

    private static final String[][] BOSS_SKIP_NAMES = {
        {"baby", "chilled", "sói", "trộm", "dơ", "thỏ", "virut", "$"}
    };

    private static final String[][] BOSS_KEYWORDS = {
        {"broly"},
        {"cumber"},
        {"fide"},
        {"cooler"},
        {"black"},
        {"xên con"},
        {"xên", "bọ"},
        {"android 13"},
        {"android 14", "android 15"},
        {"android 19", "dr.kôrê"},
        {"king kong"},
        {"pic", "poc"},
        {"kuku"},
        {"mập đầu"},
        {"rambo"},
        {"tiểu đội trưởng"},
        {"số 4"},
        {"số 3"},
        {"saibamen", "số 5", "số 6"},
        {"số 1", "số 2"},
        {"bojack"},
        {"bido", "bujin", "kogu", "zangya"},
        {"drabura"},
        {"bui bui"},
        {"ya côn"},
        {"kid bư"},
        {"mabư"},
        {"bư"},
        {"xanh lơ"},
        {"trung", "ninja", "rôbốt"},
        {"tập", "tân", "chiến", "đội"},
        {"tàu pảy pảy"},
        {"pi láp"},
        {"mai", "su"},
        {"cađíc", "cađích"},
        {"nađíc"},
        {"pôcôlô"},
        {"thiên xin hăng"},
        {"jacky chun"},
        {"gôcu"},
        {"yamcha"},
        {"bubbles"},
        {"karin", "whis", "thượng đế", "thần vũ trụ", "mr.pôpô"},
        {"đracula", "người vô hình", "bông băng", "sa tăng"},
        {"liu liu", "xinbatô", "pon put", "chan xư", "cha pa", "raiti", "yajirô"}
    };

    private static final String[][][] BOSS_CHATS = {
        {
            {"KAKAROT!!!", "GRAAAAA!!!", "UOOOOHHH!!!", "KA... KA... ROT... TO!!!"},
            {"Hahaha! Chỉ có thế thôi à?", "Con sâu này lì đòn đấy", "Đứng dậy! Ta chưa chơi xong!", "Ác quỷ à? Không, ta là ác ma!"},
            {"Đồ cặn bã! Chết đi!", "Ta sẽ bóp nát sọ ngươi!", "Nhãi ranh, câm mồm!", "Ta giết ngươi trước, rồi tới Kakarot!"},
            {"Không... sức mạnh của ta... vỡ ra rồi!", "KAKAROT... TA HẬN NGƯƠI!!!", "Sao ngươi vẫn còn đứng được?!"},
            {"ERASER CANNON!!!", "OMEGA BLASTER!!!", "GIGANTIC ROAR!!!"},
            {"KA... KA... ROT...", "Khí này... ngươi là ai?!"},
            {},
            {"Đồ chơi hỏng mất rồi! Hahaha!", "KAKAROT!!! TIẾP THEO LÀ NGƯƠI!!!"}
        },
        {
            {"GRAAAAAA!!!", "CHIẾN ĐẤU!!! CHIẾN ĐẤU NỮA ĐI!!!"},
            {"Chưa đủ! Mạnh hơn nữa coi!", "Lâu lắm mới được thả ra, vui quá!", "Ngươi mà cũng dám nhận là chiến binh à?"},
            {"Đồ yếu đuối, chết đi!", "Ta xé xác ngươi!", "Thứ rác rưởi làm ta cụt hứng!"},
            {"Khí tà ác của ta... đang tan ra?!", "Không! Ta còn muốn đánh nữa!"},
            {"ĐỠ ĐÒN NÀY ĐI!!!", "TAN XÁC ĐI!!!"},
            {"Mùi chiến binh! Đấu với ta!", "Cuối cùng cũng có thứ để đập!"},
            {"Đánh... đã quá... hahaha..."},
            {"Vỡ nhanh thế? Đứa nữa đâu?!"}
        },
        {
            {"TA SẼ THỔI BAY HÀNH TINH NÀY!!!", "ĐỦ RỒI ĐẤY, LŨ KHỈ!!!", "TA LÀ FIDE ĐẠI ĐẾ!!!"},
            {"Hô hô hô, sức mạnh của ta là 530.000 đấy", "Ta còn biến hình được nữa cơ, sợ chưa?", "Hành tinh Vegeta nổ đẹp như pháo hoa ấy", "Run rồi à? Hô hô hô"},
            {"Lũ khỉ Xayda hôi hám!", "Đồ sâu bọ hạ đẳng!", "Thứ rác rưởi mà dám chạm vào ta!", "Ta cho ngươi nổ tung như thằng Krillin!"},
            {"Không thể nào! Ta là Fide đại đế cơ mà!", "Ta mà lại thua một con khỉ sao?!", "Siêu Xayda... chỉ là truyền thuyết thôi mà?!", "Khoan! Tha cho ta! Ta xin ngươi!"},
            {"DEATH BEAM!!!", "DEATH BALL!!!", "DEATH SAUCER!!!"},
            {"Hô hô hô, chiêm ngưỡng dạng Vàng của ta đi", "Ta khổ luyện 4 tháng chỉ để giết ngươi"},
            {"Ta... lại phải về cái địa ngục gấu bông đó sao?!"},
            {"Hô hô hô! Pháo hoa đẹp đấy", "Lũ khỉ thì chỉ đáng chết như vậy"}
        },
        {
            {"HAAAAAA!!!", "TA MỚI LÀ KẺ MẠNH NHẤT VŨ TRỤ!!!"},
            {"Thằng em Fide của ta ngây thơ quá", "Ngươi chỉ thắng được đứa em bất tài của ta thôi", "Ta hơn Fide một lần biến hình đấy"},
            {"Con khỉ Xayda ngu xuẩn!", "Đồ sâu bọ, biến khỏi mắt ta!", "Ta sẽ chôn ngươi cùng hành tinh này!"},
            {"Mặt trời?! Ta bị đẩy vào mặt trời?!", "Đáng lẽ ngày đó ta phải bắn hạ con tàu ấy...", "Không! Không thể là một tên Xayda!"},
            {"SUPERNOVA!!!", "DEATH BEAM!!!", "DARKNESS EYE BEAM!!!"},
            {"Ngươi là kẻ đã hạ thằng em Fide của ta?"},
            {},
            {"Lũ Xayda chỉ giỏi chết", "Xong một con khỉ"}
        },
        {
            {"HÃY CHIÊM NGƯỠNG CƠN GIẬN CỦA THẦN!!!", "HAAAAA!!!"},
            {"Thân xác của Son Gôku thật tuyệt", "Càng đau ta càng mạnh, cảm ơn nhé", "Màu hồng này đẹp chứ? Gọi nó là Rosé"},
            {"Loài người ngu xuẩn và tội lỗi!", "Thứ phàm nhân bẩn thỉu!", "Sự tồn tại của ngươi là vết nhơ của vũ trụ!"},
            {"Phàm nhân mà dám làm thần đổ máu?!", "Kế hoạch 0 phàm nhân của ta... không!", "Công lý của ta... sao lại thua?!"},
            {"KA... ME... JO... KO!!!", "BLACK POWER BALL!!!"},
            {"Đến lúc thanh tẩy phàm nhân rồi"},
            {},
            {"Kế hoạch 0 phàm nhân tiến thêm một bước", "Cái chết của ngươi thật đẹp"}
        },
        {
            {"KIIII!!!", "KÍ KÍ KÍ!!!"},
            {"Hí hí hí!", "Đánh nó vui quá cha ơi!", "Cha bảo bọn ta cứ chơi thoải mái"},
            {"Yếu xìu! Lêu lêu!", "Bẻ tay nó đi anh em!", "Thằng này chán phèo!"},
            {"Cha ơi! Cha Xên ơi!", "Thằng Gôhan đáng sợ quá!"},
            {"KA... ME... JO... KO!!!"},
            {"Kí kí! Có đồ chơi mới!"},
            {"Kí... cha ơi..."},
            {"Kí kí kí! Hết chơi được rồi!"}
        },
        {
            {"TA LÀ SINH VẬT HOÀN HẢO!!!", "GRAAAA!!! TỨC CHẾT TA RỒI!!!", "GÔHAN!!!"},
            {"Trò Chơi Của Xên bắt đầu rồi đây", "Tế bào của ta có đủ Gôku, Cađíc, Fide đấy", "Cứ khởi động đi, ta chờ được", "Nỗi sợ trên mặt ngươi trông đẹp lắm"},
            {"Đồ rác rưởi, làm mồi cho ta còn không xứng!", "Ta sẽ hút cạn ngươi!", "Câm mồm, thứ hạ cấp!"},
            {"Không! Số 18... đừng chui ra!", "Ta hoàn hảo cơ mà! Không thể thua!", "Ta sẽ tự phát nổ, cả Trái Đất chết chung!"},
            {"KA... ME... JO... KO!!!"},
            {"Chào mừng đến với Trò Chơi Của Xên", "Đánh cho ta vui đi"},
            {"Không thể nào... ta là... hoàn hảo..."},
            {"Chưa đủ để ta khởi động nữa", "Nỗi sợ cuối cùng của ngươi, tuyệt lắm"}
        },
        {
            {"GÔKU!!!", "TIÊU DIỆT GÔKU!!!"},
            {"Bọn ta chỉ cần giết Gôku. Ngươi là món phụ", "Máy tính của Dr.Kôrê đã tính hết rồi", "Đấm máy thì tay ngươi đau thôi"},
            {"Đồ phế phẩm bằng thịt!", "Biến đi, ta đang tìm Gôku!", "Chướng ngại vật rác rưởi!"},
            {"Gôku... phải... tiêu diệt... Gôku...", "Sai số! Sức mạnh này không có trong dữ liệu!"},
            {"S.S. DEADLY BOMBER!!!"},
            {},
            {},
            {"Chướng ngại vật đã dọn. Tìm Gôku tiếp"}
        },
        {
            {"TIÊU DIỆT GÔKU!!!"},
            {"Đấm máy thì tay ngươi đau thôi", "Ngươi không có trong danh sách. Nhưng giết luôn cũng được"},
            {"Đồ phế phẩm bằng thịt!", "Biến đi, ta đang tìm Gôku!"},
            {"Sai số! Sức mạnh này không có trong dữ liệu!"},
            {"NĂNG LƯỢNG TỐI ĐA!!!"},
            {"Kẻ cản đường. Tiêu diệt"},
            {},
            {"Một mục tiêu đã tắt thở", "Đồ bằng thịt hỏng nhanh thật"}
        },
        {
            {"GÔKU! TA SẼ TRẢ THÙ CHO QUÂN RUY BĂNG ĐỎ!!!", "HÚT CẠN NÓ!!!"},
            {"Ngươi càng bắn khí ta càng khoẻ", "Ta theo dõi các ngươi từ lâu rồi", "Đưa tay đây, ta hút chút năng lượng nào"},
            {"Lũ ngu, sao hiểu được thiên tài như ta!", "Đồ cục pin biết đi!", "Ta hút ngươi khô như xác ướp!"},
            {"Số 17! Đưa cái điều khiển đây!", "Không thể nào, dữ liệu của ta không sai được!", "Rút về phòng thí nghiệm ngay!"},
            {"PHOTON WAVE!!!"},
            {"Năng lượng của ngươi khá cao. Đưa đây"},
            {"Năng lượng... cạn rồi...", "Gôku... ta chưa trả được thù..."},
            {"Hút cạn rồi, vứt cái xác đi", "Năng lượng ngon đấy"}
        },
        {
            {"HAAAA!!!", "GÔKU ĐÂU?!"},
            {"Ngươi không phải đối thủ của ta", "Tránh ra đi, chim chóc đang sợ kìa"},
            {"Đừng làm hại chim chóc, đồ ồn ào!", "Phiền phức! Tránh ra!"},
            {"Xên?! Nó tới đây rồi à?!", "Cơ thể ta... hỏng nặng rồi..."},
            {"HELL FLASH!!!"},
            {"Ta là số 16. Mục tiêu của ta chỉ có Gôku"},
            {"Bảo vệ... muông thú... nhé..."},
            {"Xin lỗi. Ngươi cản đường ta"}
        },
        {
            {"HAAAA!!!", "DẸP HẾT!!!"},
            {"Bọn ta có năng lượng vô tận. Còn ngươi thở dốc rồi", "Trò này vui đấy, đánh tiếp đi", "Lão Kôrê còn bị bọn ta xử, ngươi là gì?"},
            {"Yếu mà cứ thích làm anh hùng!", "Phiền phức! Biến đi!", "Đồ vô dụng!"},
            {"Xên?! Nó tới đây rồi à?!", "Sao ngươi mạnh hơn cả người máy được?!"},
            {"PHOTON FLASH!!!"},
            {"Ngủ lâu quá rồi, vận động chút nhỉ"},
            {},
            {"Chán thật, thế mà đã chết", "Làm bẩn hết cả quần áo của ta"}
        },
        {
            {"VEGETA ĐÂU?! RA ĐÂY!!!", "CHẾT ĐI!!!"},
            {"Sức mạnh của ta ngang Vegeta đấy, sợ chưa?", "Máy đo báo ngươi yếu xìu. Rác!", "Giết ngươi xong đại ca Fide thưởng to"},
            {"Đồ rác rưởi!", "Thằng ranh, mày chọc nhầm người rồi!"},
            {"Đ-đợi đã! Ta với ngươi cùng lật đổ Fide!", "Máy đo nổ rồi?! Ngươi là quái vật à?!", "Kìa, ngài Fide tới sau lưng ngươi kìa!"},
            {"NHẬN LẤY NÀY!!!", "BẮN NÁT NÓ!!!"},
            {"Vegeta đâu? Không khai thì chết!"},
            {"Vegeta... ta... chưa thua ngươi..."},
            {"Đại ca Fide sẽ thưởng to đây!", "Yếu thế mà cũng chống lại quân Fide"}
        },
        {
            {"NGỌC RỒNG ĐÂU?! KHAI RA!!!", "TA NGHIỀN NÁT NGƯƠI!!!"},
            {"Lũ Namếc ta giết còn không đếm xuể", "Chạy đi, ta thích đuổi lắm", "Ta húc một phát là ngươi nát sọ"},
            {"Thằng nhãi hỗn láo!", "Đồ sâu bọ Namếc!", "Ta bóp cổ ngươi như bóp gà!"},
            {"Vegeta! Tha cho ta, ta kể bí mật của Fide!", "Khoan! Ta biết vì sao hành tinh Vegeta nổ!"},
            {"MAXIMUM BUSTER!!!"},
            {"Ngọc rồng đâu? Khai ra ta cho chết nhanh"},
            {"Vegeta... đồ phản bội..."},
            {"Ha ha! Nát như quả dưa!"}
        },
        {
            {"ĐỪNG ÉP TA BIẾN THÀNH QUÁI VẬT!!!", "CHẾT ĐI!!!"},
            {"Đánh nhau cũng phải đẹp chứ", "Xấu như ngươi mà đòi đấu với ta?", "Ta biến hình thì ngươi khóc không kịp đâu"},
            {"Đừng đụng vào mặt ta, đồ xấu xí!", "Thứ thô lỗ bẩn thỉu!"},
            {"Khuôn mặt đẹp của ta!!!", "Vegeta... ta với ngươi hợp tác nhé?", "Ngài Fide sẽ giết ta mất!"},
            {"ELEGANT BLASTER!!!"},
            {"Đừng làm bẩn áo choàng của ta nhé"},
            {},
            {"Ta giết người cũng thật đẹp", "Chết mà mặt còn xấu hơn lúc sống"}
        },
        {
            {"TIỂU ĐỘI ĐẶC NHIỆM GINYU CÓ MẶT!!!", "ĐẠI CA FIDE MUÔN NĂM!!!"},
            {"Khoan đánh, để bọn ta tạo dáng xong đã", "Cơ thể ngươi được đấy, ta lấy nhé?", "Sức mạnh của ta là 120.000 đấy"},
            {"Đồ không có khiếu thẩm mỹ!", "Dám cười điệu múa của bọn ta à?!", "Nhãi ranh, phá hỏng tư thế của ta!"},
            {"Ơ, sao ta lại thành con ếch?!", "Cơ thể này... sao yếu vậy?!", "Cơ thể ngươi khoẻ đấy, đổi cho ta!"},
            {"MILKY CANNON!!!"},
            {"Tiểu đội đặc nhiệm Ginyu, tập hợp! Tạo dáng!"},
            {},
            {"Cả đội, tạo dáng ăn mừng nào!"}
        },
        {
            {"HÂYYY!!!", "ĐỨNG IM ĐÓ!!!"},
            {"Ngươi có thấy ta di chuyển không?", "Ta dừng thời gian thì ngươi làm được gì?"},
            {"Đồ nhóc trọc đầu!", "Ta ghét mấy đứa chậm chạp!"},
            {"Hụt hơi rồi... ta nín thở không nổi nữa!", "Đầu ta... đầu ta đâu?!", "Vegeta! Đồ chơi bẩn!"},
            {},
            {"Nhìn gì? Ta có tận 4 con mắt đấy"},
            {},
            {"Ngươi chết lúc nào còn không biết nữa"}
        },
        {
            {"RECOOME!!! TẠO DÁNG!!!", "HÂYYY!!!"},
            {"Dáng này ngầu không? Để làm lại cho coi", "Ngươi lì đấy, ta thích", "Oẳn tù tì thắng nên ta được đánh ngươi"},
            {"Ta bẻ cổ ngươi như bẻ que!", "Nằm xuống đi, đồ chơi hỏng!"},
            {"Răng của ta!!!", "Đau... ai đánh ta vậy?!"},
            {"RECOOME ERASER GUN!!!"},
            {"Ta là Recoome! Xem ta tạo dáng đây!"},
            {},
            {"Ơ, hỏng rồi à? Ta còn chưa chơi đã"}
        },
        {
            {"KÉÉÉT!!!", "KÉC KÉC KÉÉÉC!!!"},
            {"Khè khè khè!", "Kéc kéc kéc!"},
            {"KHÈÈÈ!!!", "KÉC!!!"},
            {"Kéé... éé..."},
            {},
            {"KÉC KÉC?"},
            {"Kéééc..."},
            {"KÉC KÉC KÉC!!!"}
        },
        {
            {"TIỂU ĐỘI ĐẶC NHIỆM GINYU!!!", "HÂYYY!!!"},
            {"Ta nhanh nhất vũ trụ, ngươi theo nổi không?", "Thắng nó thì được bao kem sôcôla nha", "Chậm quá, rùa à?"},
            {"Đồ sên bò!", "Nhãi con, bọn ta băm mày ra!"},
            {"Nó... nó né hết?!", "Tiểu đội trưởng, cứu em!"},
            {"CRUSHER BALL!!!", "PURPLE COMET ATTACK!!!"},
            {"Ai thắng oẳn tù tì thì được đánh trước nhé"},
            {},
            {"Xong! Kem sôcôla của ta đâu?"}
        },
        {
            {"CẢ THIÊN HÀ NÀY LÀ CỦA TA!!!", "UOAAAA!!!"},
            {"Bốn thằng Kaiô nhốt ta lâu quá, giờ giãn gân cốt", "Gọi cha ngươi đến đây đi nhóc", "Trái Đất này làm sân sau cho ta là đẹp"},
            {"Thằng nhãi hỉ mũi chưa sạch!", "Ta bẻ lưng ngươi làm đôi!", "Lũ sâu bọ Trái Đất!"},
            {"Không! Ta không muốn bị phong ấn nữa!", "Thằng nhóc này... sức mạnh gì vậy?!", "Đứa nào ra đỡ đòn cho ta!!!"},
            {"GALACTIC BUSTER!!!", "GRAND SMASHER!!!"},
            {"Cuối cùng cũng thoát khỏi phong ấn!"},
            {},
            {"Trái Đất này là của ta rồi!", "Xuống dưới đợi cha ngươi đi nhóc"}
        },
        {
            {"VÌ ĐẠI CA BOJACK!!!", "HAAA!!!"},
            {"Đại ca Bojack chưa cần ra tay đâu", "Vùng vẫy đi, càng vùng càng chặt"},
            {"Lũ Trái Đất hạ đẳng!", "Khóc đi nhãi!", "Đồ chuột nhắt!"},
            {"Đại ca Bojack! Sao anh đánh cả bọn em?!", "Thằng nhóc tóc vàng này là ai?!"},
            {"NỔ TUNG ĐI!!!"},
            {"Đại ca Bojack, để bọn em dọn thằng này"},
            {},
            {"Đại ca Bojack, xong một đứa!"}
        },
        {
            {"MA GIỚI MUÔN NĂM!!!", "HAAAA!!!"},
            {"Ta nhổ một bãi là ngươi hoá đá", "Linh hồn đen tối của ngươi, chủ nhân Babiđây sẽ thích"},
            {"Đồ người trần hèn mọn!", "Quỳ xuống trước vua Ma Giới!"},
            {"Chủ nhân Babiđây, cứu tôi!", "Mabư... đừng ăn ta!!!"},
            {},
            {"Vua Ma Giới đích thân tiếp ngươi, vinh dự đấy"},
            {"Chủ nhân Babiđây... tha lỗi cho tôi..."},
            {"Linh hồn ngươi thuộc về Ma Giới", "Yếu thế thì để làm tượng đá thôi"}
        },
        {
            {"CHỦ NHÂN BABIĐÂY MUÔN NĂM!!!"},
            {"Trọng lực gấp 10 mà bò rồi à?", "Năng lượng của ngươi sẽ nuôi Mabư"},
            {"Đồ rác, nộp năng lượng đây!", "Ngươi chưa đáng xuống tầng dưới!"},
            {"Trọng lực này... với hắn không là gì sao?!"},
            {},
            {"Tầng này sẽ là mồ của ngươi"},
            {"Chủ nhân Babiđây... cứu..."},
            {"Năng lượng của ngươi là của Mabư rồi"}
        },
        {
            {"GRÀOOOO!!!"},
            {"Ánh sáng ngon quá! Cho ta nữa!", "Trong bóng tối ngươi thấy ta không?"},
            {"Ta nuốt sống ngươi!", "Mồi mà cũng biết cãi à!"},
            {"No... no quá... bụng ta sắp nổ!"},
            {},
            {"Grừ... có mồi ngon tới kìa"},
            {"No... quá... BÙMMM!"},
            {"Chưa đủ nhét kẽ răng!"}
        },
        {
            {"GRÀOOOO!!!", "BƯUUUUU!!!", "UOOOOAAAA!!!"},
            {"KHẶC KHẶC KHẶC!!!", "Hí hí hí! Bư!"},
            {"GRRRR!!!", "BƯ!!! PHÁ HẾT!!!"},
            {"GÀOOO?!", "BƯUU... UUU..."},
            {"PLANET BURST!!!", "KA... ME... JO... KO!!!"},
            {"KHẶC KHẶC! BƯ!"},
            {"BƯUUU... uuu..."},
            {"KHẶC KHẶC KHẶC KHẶC!!!"}
        },
        {
            {"BƯUUUUU!!!", "BƯ NỔI ĐIÊN RỒI!!!"},
            {"Bư đấm một cái là ngươi bẹp dí!", "Ngươi yếu xìu! Bư ngáp nè", "Bư thèm kẹo. Ngươi làm kẹo cho Bư đi"},
            {"Ngươi xấu! Bư ghét ngươi!", "Bư biến ngươi thành sôcôla rồi ăn luôn!", "Ngươi là đồ ngốc!"},
            {"Đau! Bư đau!", "Ai bắn chó của Bư?!"},
            {"KA... ME... JO... KO!!!"},
            {"Bư! Ngươi chơi với Bư không?"},
            {"Bư... buồn ngủ..."},
            {"Bư thắng rồi! Thưởng kẹo cho Bư!", "Ngươi chết rồi à? Bư ăn nha"}
        },
        {
            {"TA LÀ KẺ MẠNH NHẤT VŨ TRỤ!!!", "GRÀOOOO!!!"},
            {"Gôten, Trunks, Gôhan đều nằm trong bụng ta", "Ta hấp thụ luôn ngươi thì sao nhỉ?", "Chán quá, không có ai mạnh hơn à?"},
            {"Đồ sâu bọ, để ta nuốt cho gọn!", "Thứ như ngươi làm sôcôla còn đắng!", "Câm mồm và chết đi!"},
            {"Sức mạnh hấp thụ... đang mất dần?!", "Đừng kéo Mabư mập ra khỏi người ta!"},
            {"KA... ME... JO... KO!!!"},
            {"Cuối cùng cũng có đứa cho ta chơi cùng?"},
            {"Ta là... kẻ mạnh nhất... cơ mà..."},
            {"Để ta hấp thụ luôn cái xác", "Chán quá, gọi Gôku ra đây!"}
        },
        {
            {"RUY BĂNG ĐỎ MUÔN NĂM!!!"},
            {"Trông ta đẹp hơn ngươi nhiều", "Nhìn vào mắt ta này nhóc"},
            {"Đồ nhà quê bẩn thỉu!", "Đừng làm bẩn quân phục của ta!"},
            {"CHUỘT!!! Có con chuột kìa!!!", "Tổng tư lệnh sẽ xử tử ta mất!"},
            {"ĐỪNG LÀM BẨN TA!!!"},
            {"Lại một tên nhà quê lấm lem"},
            {"Khuôn mặt... hoàn hảo của ta..."},
            {"Đừng để máu bắn lên quân phục của ta"}
        },
        {
            {"RUY BĂNG ĐỎ MUÔN NĂM!!!", "XUNG PHONG!!!"},
            {"Một mình xông vào doanh trại à? Gan đấy", "Thằng nhóc có đuôi còn chưa qua nổi ta"},
            {"Thằng ranh, giơ tay lên!", "Đồ chuột cống, dám vào doanh trại của ta!", "Bắn nát mặt nó cho ta!"},
            {"Báo cáo Tổng tư lệnh! Nó mạnh quá!", "Gọi tiếp viện! Gọi tiếp viện ngay!", "Nó là quái vật chứ người gì!"},
            {"BẮN HẾT ĐẠN CHO TA!!!", "ĐỠ NÀY!!!"},
            {"Đứng lại! Khu vực của quân Ruy Băng Đỏ!"},
            {"Ruy Băng Đỏ... muôn năm..."},
            {"Báo cáo, đã hạ kẻ đột nhập!"}
        },
        {
            {"XÔNG LÊN!!!", "BAO VÂY NÓ!!!"},
            {"Máy đo báo sức mạnh ngươi thấp tè", "Hạ ngươi xong bọn ta được thăng chức"},
            {"Đồ rác rưởi, đứng lại!", "Nhãi ranh, dám chống lệnh à!"},
            {"Máy đo nổ rồi?! Chạy thôi!", "Gọi thêm người! Nhanh!"},
            {"BẮN!!!", "TẤT CẢ CÙNG BẮN!!!"},
            {"Kẻ lạ! Báo động!"},
            {"Nó... mạnh quá..."},
            {"Hạ được rồi! Về báo công thôi!"}
        },
        {
            {"CHẾT ĐI!!!", "HÂYYY!!!"},
            {"Sát thủ số một thế giới đây, ngươi nghe tên chưa?", "Ta giết người bằng một cái lưỡi thôi cũng đủ", "Mạng ngươi rẻ quá, ta giảm giá cho"},
            {"Thằng nhãi, ta chỉ cần 10 giây!", "Dám làm rách áo của ta à?!"},
            {"Lựu đạn?! Ngươi trả lại ta à?!", "Khoan! Ta xin lỗi! Tha cho ta!"},
            {"DODONPA!!!"},
            {"Có người thuê ta lấy mạng ngươi đấy"},
            {"Sát thủ số một... mà lại thua..."},
            {"Xong một mạng, về lấy tiền thôi", "Thấy chưa, có 10 giây thôi mà"}
        },
        {
            {"TA SẼ THỐNG TRỊ THẾ GIỚI!!!", "NGỌC RỒNG LÀ CỦA TA!!!"},
            {"Hahaha! Lần này thì sập bẫy rồi!", "Quỳ xuống trước Hoàng đế Pi láp đi!"},
            {"Đồ nhà quê!", "Mai, Su! Đánh nó cho ta!"},
            {"Mai! Su! Cứu ta!!!", "Rút lui! Rút lui!"},
            {},
            {"Bẫy giăng sẵn mà ngươi cũng chui vào!"},
            {"Giấc mơ thống trị thế giới... của ta..."},
            {"Thấy chưa Mai, Su! Ta là thiên tài!"}
        },
        {
            {"VÌ NGÀI PI LÁP!!!"},
            {"Ngài Pi láp sắp có đủ 7 viên rồi", "Đưa ngọc rồng đây thì tha cho"},
            {"Đồ ngốc, tránh ra!", "Dám hỗn với ngài Pi láp à!"},
            {"Ngài Pi láp ơi, nó mạnh quá!", "Chạy thôi ngài ơi!"},
            {},
            {"Ngài Pi láp ơi, có kẻ tới!"},
            {"Ngài Pi láp... chạy đi..."},
            {"Ngài Pi láp ơi, bọn em thắng rồi!"}
        },
        {
            {"TA LÀ HOÀNG TỬ XAYDA!!!", "KAKAROT!!!", "ĐỪNG COI THƯỜNG TA!!!"},
            {"Một tên hạ cấp mà đòi thắng hoàng tử à?", "Hừ, khởi động còn chưa xong", "Kể cả Kakarot cũng không cản được ta"},
            {"Đồ hạ cấp, biến đi!", "Thằng ngu, ngươi đang nói chuyện với ai hả?!", "Rác rưởi! Ta băm ngươi ra!"},
            {"Không thể nào! Ta là hoàng tử cơ mà!", "Lại thua... Kakarot... chết tiệt!!!"},
            {"ANTOMIC!!!", "FINAL FLASH!!!", "BIG BANG ATTACK!!!"},
            {"Hoàng tử Xayda tới rồi, run đi", "Kakarot đâu? Không có thì ngươi thế chỗ"},
            {"Bunma... Trunks... tạm biệt..."},
            {"Hừ, đồ hạ cấp", "Rác thì nên nằm dưới đất"}
        },
        {
            {"GRÀAAA!!! TAO GIẾT HẾT!!!", "HAAAA!!!"},
            {"Trồng Saibamen cho tụi nó chơi trước nhé", "Kakarot chưa tới à? Vậy xử ngươi trước", "Đánh nữa đi, ta có thấy gì đâu"},
            {"Đồ Trái Đất rác rưởi!", "Thằng nhãi, ta bẻ tay ngươi!"},
            {"Cađíc! Cứu ta! Sao anh lại...?!", "Hơn 8000?! Máy đo hỏng rồi!"},
            {},
            {"Thành phố này nổ vui phết! Tới lượt ngươi"},
            {"Cađíc... tại sao..."},
            {"Yếu xìu! Cađíc, thằng này hỏng rồi!"}
        },
        {
            {"HAAAAA!!!", "GÔKU, NGÀY TÀN CỦA NGƯƠI TỚI RỒI!!!"},
            {"Ta còn chưa cởi áo choàng tạ ra", "Gôhan 5 tuổi còn đỡ được đòn này", "Tay đứt thì ta mọc lại, còn ngươi?"},
            {"Đồ ngốc, đừng làm ta mất thời gian!", "Ngươi chết đến nơi còn già mồm!"},
            {"Hừ... ngươi mạnh hơn ta tưởng", "Hãy chăm sóc Gôhan..."},
            {"HELLZONE GRENADE!!!", "MASENKO!!!"},
            {"Ta chờ ngươi lâu rồi"},
            {"Gôhan... chạy đi..."},
            {"Ngươi còn phải khổ luyện nhiều"}
        },
        {
            {"HÂYYY!!!", "HAAAA!!!"},
            {"Ba con mắt của ta thấy hết đòn của ngươi", "Ngươi chưa luyện đủ đâu"},
            {"Phái Hạc không nương tay đâu!", "Đồ ngạo mạn!"},
            {"Tần Khí Công ăn hết sức của ta rồi...", "Chaozu... ta xin lỗi!"},
            {"KIKOHO!!!", "DODONPA!!!"},
            {"Phái Hạc xin lĩnh giáo"},
            {"Chaozu... anh tới với em đây..."},
            {"Ba con mắt của ta không nhìn nhầm bao giờ"}
        },
        {
            {"HÂYYY!!!", "HỰ... HAAAA!!!"},
            {"Lão già này còn khoẻ lắm nhé", "Ta không phải Quy Lão Kame đâu, thật đấy"},
            {"Trẻ con bây giờ hỗn quá!", "Lo luyện tập đi, đồ kiêu ngạo!"},
            {"Ối, cái lưng của ta!", "Tuổi trẻ bây giờ ghê thật"},
            {"KA... ME... JO... KO!!!"},
            {"Lão già này xin lĩnh giáo vài chiêu"},
            {"Già rồi... thua lớp trẻ thôi..."},
            {"Tuổi trẻ phải luyện thêm nhiều nhé"}
        },
        {
            {"HAAAAAA!!!"},
            {"Hà, bạn mạnh thật! Đánh tiếp đi!", "Tui đói bụng rồi mà vẫn đánh được nha"},
            {"Tui không tha cho kẻ hại bạn tui đâu!", "Đừng coi thường tui!"},
            {"Ối, đau quá! Bạn ghê thật", "Sao mạnh dữ vậy ta?!"},
            {"KA... ME... JO... KO!!!"},
            {"Chào! Đấu với tui một trận không?"},
            {"Bạn mạnh thật... lần sau đấu lại nha"},
            {"Ơ, tui lỡ mạnh tay quá hả?"}
        },
        {
            {"HÂYYY!!!"},
            {"Sói sa mạc Yamcha đây, đưa tiền ra!", "Ta từng là học trò Quy Lão Kame đấy"},
            {"Đừng có nhắc vụ Saibamen!", "Đồ hỗn láo!"},
            {"Có... có con gái à?! Ta run quá!", "Lại là ta nằm trước sao?!"},
            {"KA... ME... JO... KO!!!", "SOKIDAN!!!"},
            {"Sói sa mạc Yamcha đây! Đứng lại!"},
            {"Lại... là ta... nằm đầu tiên..."},
            {"Ta thắng? Ta thắng thật rồi!"}
        },
        {
            {"U KÍ KÍ KÍ!!!"},
            {"Khẹc khẹc khẹc!", "U ki u ki!"},
            {"KHẸC!!!", "GỪ... KHẸC!!!"},
            {"U kí... kí..."},
            {},
            {},
            {},
            {"U kí kí!"}
        },
        {
            {"TẬP TRUNG VÀO!!!", "HÂYYY!!!"},
            {"Ngươi còn nhiều động tác thừa quá", "Đánh trúng ta được một đòn rồi hẵng nói", "Khá hơn một chút rồi đấy"},
            {"Kiêu ngạo thế thì không mạnh lên nổi đâu!", "Đừng nhìn bằng mắt, đồ ngốc! Cảm nhận khí đi!"},
            {"Được, được, lần này ngươi khá lắm", "Ngươi tiến bộ nhanh thật"},
            {},
            {},
            {},
            {"Con còn phải luyện nhiều lắm", "Về tập thêm rồi quay lại đây"}
        },
        {
            {"GRAAAA!!!", "HAAAA!!!"},
            {"Đấu sĩ của Bà Hạt Mít không dễ xơi đâu", "Muốn xem bói thì thắng ta đã", "Mặt tái mét rồi kìa, sợ ma à?"},
            {"Ta kéo ngươi xuống địa ngục!", "Xác ngươi để lại đây luôn đi!"},
            {"Bà Hạt Mít ơi, thằng này mạnh quá!", "Ta chết một lần rồi mà vẫn đau!"},
            {"XUỐNG ĐỊA NGỤC ĐI!!!"},
            {"Đấu sĩ của Bà Hạt Mít đây. Dám vào không?"},
            {"Ta chết thêm lần nữa rồi..."},
            {"Bà Hạt Mít ơi, thêm một hồn ma nè!"}
        },
        {
            {"HÂYYY!!!", "ĐẠI HỘI VÕ THUẬT LÀ CỦA TA!!!"},
            {"Ta chưa thua ai ở Đại Hội Võ Thuật đâu", "Rớt đài bây giờ đó, coi chừng", "Võ của ngươi học lỏm ở đâu vậy?"},
            {"Thằng nhãi vô danh!", "Ta đá ngươi văng khỏi võ đài!"},
            {"Trọng tài! Cho nghỉ hiệp!", "Ta... ta bỏ cuộc!"},
            {},
            {"Mời lên võ đài!"},
            {"Ta... nhận thua..."},
            {"Chức vô địch là của ta!"}
        }
    };
    private static final int[] SHOUT_SKILL_IDS = {1, 3, 5, 6, 19, 20, 22, 23};
    private static final String[] SHOUT_SKILL_NAMES = {
        "KA... ME... JO... KO!!!", "MASENKO!!!", "ANTOMIC!!!", "THÁI DƯƠNG HẠ SAN!!!",
        "KHIÊN NĂNG LƯỢNG!!!", "DỊCH CHUYỂN TỨC THỜI!!!", "THÔI MIÊN!!!", "TRÓI!!!"
    };

    private static final String[][] BOSS_GENERIC_CHATS = {
        {"HAAAAAA!!!", "CHẾT ĐI!!!", "GRAAAA!!!"},
        {"Hahaha, ngươi chỉ có thế thôi à?", "Xông hết lên đây, ta chấp cả lũ", "Sức mạnh của ngươi thấp đến buồn cười"},
        {"Đồ sâu bọ!", "Thằng nhãi láo toét!", "Câm mồm lại, thứ rác rưởi!"},
        {"Không thể nào!", "Sức mạnh gì thế này?!", "Chết tiệt, ta khinh địch quá!"},
        {},
        {"Kẻ nào dám tới đây?!", "Lại có đứa tới nộp mạng"},
        {"Không... thể nào...", "Ta sẽ... quay lại..."},
        {"Hahaha! Yếu mà ra gió!", "Đứa tiếp theo đâu?", "Chết rồi à? Ta còn chưa khởi động", "Thứ rác rưởi, chết là đúng rồi", "Chiến binh mà chỉ có vậy thôi à?", "Đi mà gặp Diêm Vương!"}
    };


    private static final String[] BOT_VS_BOSS_CHATS = {
        "câm mồm đi thằng boss rác",
        "hét cái đéo gì nhức đầu vl",
        "mạnh mồm vcl, lát nằm đừng khóc",
        "mày là cái bao cát rớt đồ thôi con",
        "boss gì mà phế vl",
        "sủa ít thôi, rớt đồ ra đây",
        "đập chết mẹ nó đi anh em",
        "xấu mà còn hay nói",
        "phim thua, vô game cũng thua thôi",
        "cút về phim mà diễn",
        "máu trâu chứ trình có đéo gì",
        "chửi nữa đi, bố đập cho câm",
        "trong phim bị Gôku đập sml còn sĩ"
    };

    private static final int[] NPC_IDS = {
        0, 1, 2, 5, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 38,
        39, 42, 43, 44, 46, 53, 54, 55, 63, 64, 65, 67, 70, 73, 76, 78, 81, 83, 84
    };

    private static final String[][] NPC_CHATS = {
        {"Con nhớ giữ viên ngọc 4 sao cẩn thận nha", "Đừng nhìn trăng tròn nghe con!", "Luyện tập chăm chỉ nghe con", "Ông từng là học trò của Quy Lão Kame đó"},
        {"Broly con ta mới là Siêu Xayda huyền thoại!", "Vua Vegeta, mối thù này ta chưa quên", "Đứng thẳng lên, con là người Xayda!"},
        {"Con phải bảo vệ ngọc rồng Namếc", "Bọn Fide lại lùng sục các làng rồi", "Con hãy tới gặp Trưởng lão Guru"},
        {"Meo...", "Meo meo", "Grừ..."},
        {"Máy dò ngọc rồng này ta mới chế đó", "Capsule nhà ta là xịn nhất Trái Đất", "Yamcha lại trốn đi đâu rồi", "Gom đủ 7 viên thì ta ước có bạn trai"},
        {"Ai bị thương để em chữa cho", "Đồ Namếc đây, anh ghé xem đi", "Porunga cho ước tận 3 điều lận đó"},
        {"Đồ của quân đại ca Fide, mua đi", "Dân hành tinh hạ đẳng thì đừng sờ vào", "Máy đo của ngươi cũ quá rồi đấy"},
        {"Phòng tập trọng lực gấp 300 lần sắp xong rồi", "Con tàu của Gôku là ta sửa đó", "Con mèo đen trên vai ta dễ thương không?"},
        {"Tàu Namếc bay nhanh lắm, lên không anh?", "Anh Dende chạy đi đâu rồi nhỉ", "Bọn Fide đáng sợ lắm, anh cẩn thận nha"},
        {"Vegeta hả? Hắn chỉ ăn may thôi", "Tàu vũ trụ Xayda, có tiền thì lên", "Nhìn gì? Muốn ăn đòn à?"},
        {"Muốn học Kamejoko thì siêng tập vào", "Học cho giỏi, chơi cho vui, ăn cho no!", "Có cô nào xinh xinh giới thiệu cho ta với", "Cõng mai rùa 20 ký chạy vài vòng đi con"},
        {"Để ta đánh thức sức mạnh ngủ quên trong con", "Đừng để ngọc rồng rơi vào tay Fide", "Ta sắp hết thọ mệnh rồi, trông cậy vào các con"},
        {"Người Xayda không bao giờ cúi đầu!", "Một ngày nào đó ta sẽ lật đổ Fide", "Con trai ta Vegeta sẽ thành Siêu Xayda"},
        {"Ta biến hình được có 5 phút thôi", "Hồi đó ta ước quần lót đó, thì sao?", "Ở trường mẫu giáo biến hình ta bị đuổi học"},
        {"Gôku từng cứu cha con ta ở tháp Karin", "Có nhiệm vụ mới đây, làm không?", "Vùng đất thánh này ta canh giữ"},
        {"Leo được tới đây cũng giỏi đó", "Lấy được bình nước thánh của ta rồi hãy nói", "Yajirobe lại ăn vụng đậu thần rồi!"},
        {"Ta thấy hết những gì diễn ra dưới trần gian", "Pôcôlô là nửa tà ác của ta ngày trước", "Tâm tĩnh như trời, nhanh như chớp"},
        {"Chọc ta cười được thì ta dạy cho", "Bắt được Bubbles chưa?", "Hành tinh của ta trọng lực gấp 10 đó", "Kaioken quá sức là nát người đó con"},
        {"Để ta nhìn quả cầu pha lê xem nào", "Ép đồ hên xui nha, đừng có khóc", "Muốn gặp người chết thì tìm ta", "Thằng em Quy Lão của ta vẫn mê gái"},
        {"Tương lai của em bị Rôbốt sát thủ tàn phá rồi", "Thuốc trợ tim này phải đưa cho chú Gôku", "Em không để anh Gôhan chết vô ích đâu"},
        {"Hàng mới về, ghé coi đi", "Cải trang thành Gôku không cậu?"},
        {"Con muốn nâng giới hạn sức mạnh không?", "Trái Đất trông cậy vào các con"},
        {"Ta bị nhốt trong thanh kiếm Z tận 15 đời", "Nghi thức nâng sức mạnh hết cả ngày lận", "Hồi đó Bill nhốt ta đó, tức ghê"},
        {"Mabư sắp hồi sinh rồi", "Cẩn thận với phù thuỷ Babiđây", "Drabura là vua Ma Giới, đừng coi thường"},
        {"Mabư, hồi sinh đi!", "Kẻ có tim đen sẽ thành nô lệ của ta", "PARAPAPA!"},
        {"Hirudegarn... đừng thức dậy", "Nửa con quỷ đang bị phong ấn trong ta", "Minosha, anh xin lỗi em..."},
        {"Hôm nay hên không nào?", "Thử vận may với ta không?"},
        {"Ồn ào nữa ta phá luôn hành tinh này", "Pudding của ta đâu?!", "Siêu Xayda Thần đâu, ra đây đấu với ta"},
        {"Siêu tinh anh tuần tra ngân hà Jaco đây!", "Đứng im! Ngươi bị bắt!"},
        {"Trái Đất có món gì ngon không ạ?", "Ngài Bill lại ngủ rồi", "Động tác của cậu còn thừa nhiều quá", "Để tôi quay ngược thời gian 3 phút nhé?"},
        {"Có gì ăn không?", "Tui chém đứt đuôi Vegeta đó nha", "Đánh nhau thì đừng gọi tui"},
        {"Phòng Tinh Thần Thời Gian không dễ chịu đâu", "Con chưa đủ sức gặp Thượng Đế đâu", "Vườn hoa Thần Điện là ta chăm đó"},
        {"Fide sẽ phản bội người Xayda", "Kakarot, con phải sống sót", "Ta sẽ tự tay thay đổi số phận này"},
        {"Hô hô hô, chào lũ khỉ", "Địa ngục toàn gấu bông với tiên nữ, ghê quá", "Ta sẽ hồi sinh và trả thù, cứ chờ đấy"},
        {"Mắt phải của ta nhìn thấu yếu điểm của ngươi", "Người Xayda đã diệt cả hành tinh Cereal", "Fide... ta sẽ tìm ra ngươi"},
        {"Hô hô hô, Giáng sinh vui vẻ!", "Con ngoan mới có quà nha", "Năm nay ai ước ngọc rồng đây?"},
        {"Gôhan! Học bài chưa hả?", "Gôku, anh lại đi luyện tập nữa hả?!", "Gôhan phải thành học giả, không đánh đấm gì hết!"},
        {"Baby sắp hoàn hảo rồi...", "Dữ liệu của ngươi thú vị đấy", "Người máy đột biến của ta sẽ thống trị vũ trụ"},
        {"Nước mía đây, mát lạnh đây!", "Ly mía thơm, ly mía sầu riêng đây", "Ly mía khổng lồ, uống xong đánh boss tiếp nè"}
    };

    private static final int REPLY_INSULT = 0;
    private static final int BOT_STATE_ATTACKING = 2;
    private static final int MAX_SAYS = 8;
    private static final int BOSS_ID_MAX = -20000;
    private static final int BOSS_ID_MIN = -30000;
    private static final int TALK_RANGE = 350;
    private static final int SAIBAMEN_MAP = 144;
    private static final int MOOD_SCREAM = 0;
    private static final int MOOD_MOCK = 1;
    private static final int MOOD_CURSE = 2;
    private static final int MOOD_PANIC = 3;
    private static final int MOOD_SKILL = 4;
    private static final int MOOD_APPEAR = 5;
    private static final int MOOD_DEATH = 6;
    private static final int MOOD_KILL = 7;
    private static final int ENERGY_BLAST_COUNT = 3;
    private static final int SKILL_HYPNOSIS = 22;
    private static final int MAX_KNOWN_BOSSES = 32;
    private static final int MAX_BH = 24;
    private static final int MAX_ULT_CD = 32;

    private static boolean initAttempted = false;
    private static boolean resolved = false;

    private static Field fActiveDuel;
    private static Field fSpecialEvent;
    private static Method mGetBotChar;
    private static Method mGetBotProfile;
    private static Method mGetBotState;
    private static Method mSnapGround;
    private static Method mClampX;

    private static Method mIsLanBusy;
    private static Method mIsEventBusy;

    private static Method mGetScreen;
    private static Field fInvitePopup;
    private static Field fMapChars;
    private static Field fMapNpcs;
    private static Field fNpcTplObj;
    private static Field fNpcTplId;

    private static Constructor<?> ctorPopup;
    private static Method mPopupShow;
    private static Field fPopupTimer;

    private static Method mMyChar;
    private static Method mChatBubble;
    private static Field fCharId;
    private static Field fCharName;
    private static Field fCharX;
    private static Field fCharY;
    private static Field fCharCxSend;
    private static Field fCharCySend;
    private static Field fCharDir;
    private static Field fCharStatus;
    private static Field fCharHp;
    private static Field fCharMaxHp;
    private static Field fCharSkillId;
    private static Field fCharSkillPaint;
    private static Field fCharBubble;
    private static Field fBossArr;
    private static Field fBossScript;
    private static Field fCharFlag;

    private static Field fBotActive;
    private static Field fBotRole;
    private static Field fBotState;
    private static Field fBotLeaveMode;
    private static Field fBotBossTarget;
    private static Field fBotArray;
    private static Field fProfileId;
    private static Field fProfileName;

    private static Field fDropItemIds;
    private static Field fDropOwners;
    private static Method mGetDropItem;
    private static Method mBotPickupDrop;
    private static Field fDropX;
    private static Field fDropY;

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

    private static final Object[] saySpeakers = new Object[MAX_SAYS];
    private static final String[] sayTexts = new String[MAX_SAYS];
    private static final long[] sayAts = new long[MAX_SAYS];
    private static long nextAmbientAt = 0L;
    private static long nextLowHpChatAt = 0L;
    private static long nextBossChatAt = 0L;
    private static long nextGreetAt = 0L;
    private static long nextSkillShoutAt = 0L;
    private static final Object[] knownBosses = new Object[MAX_KNOWN_BOSSES];
    private static int nextKnownBoss = 0;
    private static long nextNpcChatAt = 0L;
    private static boolean playerWasAlive = false;
    private static String lastPicked = null;

    private SmartBotAI() {}

    private static void ensureInit() {
        if (initAttempted) return;
        initAttempted = true;
        try {
            ClassLoader cl = SmartBotAI.class.getClassLoader();
            Class<?> cXle6 = Class.forName("x.xle6", false, cl);
            Class<?> cX6qt = Class.forName("x.x6qt", false, cl);
            Class<?> cX7a4 = Class.forName("x.x7a4", false, cl);
            Class<?> cXyhq = Class.forName("x.xyhq", false, cl);
            Class<?> cX6we = Class.forName("x.x6we", false, cl);
            Class<?> cXjx9 = Class.forName("x.xjx9", false, cl);
            Class<?> cXfgk = Class.forName("x.xfgk", false, cl);
            Class<?> cX6uu = Class.forName("x.x6uu", false, cl);
            Class<?> cX1at = Class.forName("x.x1at", false, cl);
            Class<?> cX1uf = Class.forName("x.x1uf", false, cl);
            Class<?> cXfi1 = Class.forName("x.xfi1", false, cl);

            fActiveDuel = findField(cXle6, "x3u4", cX6qt, true);
            fSpecialEvent = findField(cXle6, "x3u4", cX7a4, true);
            mGetBotChar = findMethod(cXle6, "xvkd", new Class<?>[]{int.class}, cXyhq, true);
            mGetBotProfile = findMethod(cXle6, "x4qd", new Class<?>[]{int.class}, cX6we, true);
            mGetBotState = findMethod(cXle6, "x3u4", new Class<?>[]{int.class, boolean.class}, cXjx9, true);
            mSnapGround = findMethod(cXle6, "x004", new Class<?>[]{cXyhq, int.class, int.class}, int.class, true);
            mClampX = findMethod(cXle6, "x99k", new Class<?>[]{int.class}, int.class, true);

            mIsLanBusy = findMethod(cXfgk, "x3u4", new Class<?>[]{}, boolean.class, true);
            mIsEventBusy = findMethod(cX6uu, "xvkd", new Class<?>[]{}, boolean.class, true);

            mGetScreen = findMethod(cX1at, "x3u4", new Class<?>[]{}, cX1at, true);
            fInvitePopup = findField(cX1at, "x3u4", cX1uf, false);
            fMapChars = findField(cX1at, "x004", cXfi1, true);
            Class<?> cX5p9 = Class.forName("x.x5p9", false, cl);
            fMapNpcs = findField(cX1at, "x9xs", cXfi1, true);
            fNpcTplObj = findField(Class.forName("x.xkb0", false, cl), "x3u4", cX5p9, false);
            fNpcTplId = findField(cX5p9, "x3u4", int.class, false);

            ctorPopup = cX1uf.getDeclaredConstructor();
            ctorPopup.setAccessible(true);
            mPopupShow = findMethod(cX1uf, "x3u4", new Class<?>[]{String.class, xav5.class, xav5.class}, void.class, false);
            fPopupTimer = findField(cX1uf, "x4qd", int.class, false);

            mMyChar = findMethod(cXyhq, "x3u4", new Class<?>[]{}, cXyhq, true);
            mChatBubble = findMethod(cXyhq, "x3u4", new Class<?>[]{String.class}, void.class, false);
            fCharId = findField(cXyhq, "x652", int.class, false);
            fCharName = findField(cXyhq, "x004", String.class, false);
            fCharX = findField(cXyhq, "xvkd", int.class, false);
            fCharY = findField(cXyhq, "xyhq", int.class, false);
            fCharCxSend = findField(cXyhq, "x9jw", int.class, false);
            fCharCySend = findField(cXyhq, "xo5j", int.class, false);
            fCharDir = findField(cXyhq, "xv4z", int.class, false);
            fCharStatus = findField(cXyhq, "x1oh", int.class, false);
            fCharHp = findField(cXyhq, "xyhq", long.class, false);
            fCharMaxHp = findField(cXyhq, "x004", long.class, false);
            fCharSkillId = findField(cXyhq, "x4j7", int.class, false);
            fCharSkillPaint = findField(cXyhq, "x3u4", Class.forName("x.x430", false, cl), false);
            fCharBubble = findField(cXyhq, "x3u4", Class.forName("x.xpwz", false, cl), false);
            Class<?> cXzs3 = Class.forName("x.xzs3", false, cl);
            fBossArr = findField(Class.forName("x.xm4j", false, cl), "x3u4", java.lang.reflect.Array.newInstance(cXzs3, 0).getClass(), true);
            fBossScript = findField(cXzs3, "x3u4", String[].class, false);
            fCharFlag = findField(cXyhq, "xvkd", boolean.class, false);

            fBotActive = findField(cXjx9, "x9xs", byte.class, false);
            fBotRole = findField(cXjx9, "x1oh", byte.class, false);
            fBotState = findField(cXjx9, "x3u4", byte.class, false);
            fBotLeaveMode = findField(cXjx9, "x4qd", byte.class, false);
            fBotBossTarget = findField(cXjx9, "xyhq", cXyhq, false);
            fBotArray = findField(cXle6, "x3u4", java.lang.reflect.Array.newInstance(cX6we, 0).getClass(), true);
            fProfileId = findField(cX6we, "x3u4", int.class, false);
            fProfileName = findField(cX6we, "x3u4", String.class, false);

            try {
                Class<?> cX4jp = Class.forName("x.x4jp", false, cl);
                Class<?> cXjn4 = Class.forName("x.xjn4", false, cl);
                fDropItemIds = findField(cX4jp, "xyhq", int[].class, true);
                fDropOwners = findField(cX4jp, "xv4z", int[].class, true);
                mGetDropItem = findMethod(cX4jp, "x3u4", new Class<?>[]{int.class}, cXjn4, true);
                mBotPickupDrop = findMethod(cX4jp, "x3u4", new Class<?>[]{int.class, int.class, int.class, long.class}, boolean.class, true);
                fDropX = findField(cXjn4, "x3u4", int.class, false);
                fDropY = findField(cXjn4, "xvkd", int.class, false);
            } catch (Throwable ignored) {}

            resolved = fActiveDuel != null && mGetBotChar != null && mGetBotState != null
                    && mGetScreen != null && fInvitePopup != null && fMapChars != null
                    && ctorPopup != null && mPopupShow != null && fPopupTimer != null
                    && mMyChar != null && mChatBubble != null && fCharId != null
                    && fCharX != null && fCharY != null && fCharStatus != null && fCharHp != null && fCharMaxHp != null
                    && fBotActive != null && fBotRole != null && fBotState != null;
        } catch (Throwable ignored) {
            resolved = false;
        }
    }

    private static Field findField(Class<?> cls, String name, Class<?> type, boolean isStatic) {
        Field[] fields = cls.getDeclaredFields();
        for (int i = 0; i < fields.length; i++) {
            Field f = fields[i];
            if (!f.getName().equals(name)) continue;
            if (f.getType() != type) continue;
            if (java.lang.reflect.Modifier.isStatic(f.getModifiers()) != isStatic) continue;
            f.setAccessible(true);
            return f;
        }
        return null;
    }

    private static Method findMethod(Class<?> cls, String name, Class<?>[] params, Class<?> ret, boolean isStatic) {
        Method[] methods = cls.getDeclaredMethods();
        for (int i = 0; i < methods.length; i++) {
            Method m = methods[i];
            if (!m.getName().equals(name)) continue;
            if (m.getReturnType() != ret) continue;
            if (java.lang.reflect.Modifier.isStatic(m.getModifiers()) != isStatic) continue;
            Class<?>[] mp = m.getParameterTypes();
            if (mp.length != params.length) continue;
            boolean ok = true;
            for (int j = 0; j < mp.length; j++) {
                if (mp[j] != params[j]) {
                    ok = false;
                    break;
                }
            }
            if (!ok) continue;
            m.setAccessible(true);
            return m;
        }
        return null;
    }

    private static String pick(String[] arr) {
        String line = arr[RNG.nextInt(arr.length)];
        if (line.equals(lastPicked)) {
            line = arr[RNG.nextInt(arr.length)];
        }
        lastPicked = line;
        return line;
    }

    private static void chat(Object ch, String msg) {
        if (ch == null || msg == null) return;
        try {
            mChatBubble.invoke(ch, msg);
        } catch (Throwable ignored) {}
    }

    private static void resetToIdle(long now, long cooldownMin, long cooldownSpan, boolean clearPopup) {
        if (clearPopup && lastInvitePopup != null) {
            try {
                Object scr = mGetScreen.invoke(null);
                if (scr != null && fInvitePopup.get(scr) == lastInvitePopup) {
                    fInvitePopup.set(scr, null);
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

    private static boolean isPlayerAlive(Object ch) throws Exception {
        if (ch == null) return false;
        int st = fCharStatus.getInt(ch);
        if (st == 5) return false;
        return fCharHp.getLong(ch) > 0L;
    }

    private static boolean isBotEligible(int botId) {
        if (botId <= 0) return false;
        try {
            Object bot = mGetBotChar.invoke(null, Integer.valueOf(botId));
            if (bot == null) return false;
            if (!isPlayerAlive(bot)) return false;
            if (fCharFlag != null && fCharFlag.getBoolean(bot)) return false;
            Object stObj = mGetBotState.invoke(null, Integer.valueOf(botId), Boolean.FALSE);
            if (stObj == null) return false;
            byte active = fBotActive.getByte(stObj);
            byte role = fBotRole.getByte(stObj);
            byte st = fBotState.getByte(stObj);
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
            Object listObj = fMapChars.get(null);
            if (!(listObj instanceof Vector<?>)) return -1;
            Vector<?> chars = (Vector<?>) listObj;
            int px = fCharX.getInt(player);
            int n = chars.size();
            int bestId = -1;
            int bestDist = Integer.MAX_VALUE;
            int[] pool = nearestOnly ? null : new int[Math.min(n, 32)];
            int poolCount = 0;

            for (int i = 0; i < n; i++) {
                Object ch = chars.elementAt(i);
                if (ch == null || ch == player) continue;
                int id = fCharId.getInt(ch);
                if (!isBotEligible(id)) continue;
                int dx = Math.abs(px - fCharX.getInt(ch));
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
            if (fActiveDuel.get(null) != null) return true;
            if (fSpecialEvent != null && fSpecialEvent.get(null) != null) return true;
            if (mIsLanBusy != null && ((Boolean) mIsLanBusy.invoke(null)).booleanValue()) return true;
            if (mIsEventBusy != null && ((Boolean) mIsEventBusy.invoke(null)).booleanValue()) return true;
            return false;
        } catch (Throwable ignored) {
            return true;
        }
    }

    private static String getBotName(int botId, Object botChar) {
        try {
            if (mGetBotProfile != null && fProfileName != null) {
                Object prof = mGetBotProfile.invoke(null, Integer.valueOf(botId));
                if (prof != null) {
                    String n = (String) fProfileName.get(prof);
                    if (n != null && n.length() > 0) return n;
                }
            }
            if (botChar != null && fCharName != null) {
                String n = (String) fCharName.get(botChar);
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
            if (fDropItemIds == null || fDropOwners == null || mGetDropItem == null || fDropX == null || fDropY == null) {
                return null;
            }
            int[] ids = (int[]) fDropItemIds.get(null);
            int[] owners = (int[]) fDropOwners.get(null);
            if (ids == null || owners == null) return null;
            int len = Math.min(ids.length, owners.length);
            int bestX = -1;
            int bestY = -1;
            long bestDistSq = Long.MAX_VALUE;
            for (int i = 1000; i < len; i++) {
                if (ids[i] < 0) continue;
                if (ownerFilter > 0 && owners[i] != ownerFilter) continue;
                Object item = mGetDropItem.invoke(null, Integer.valueOf(i));
                if (item == null) continue;
                int ix = fDropX.getInt(item);
                int iy = fDropY.getInt(item);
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

    private static int stepBotTowardX(Object bot, int targetX, int targetY) throws Exception {
        int bx = fCharX.getInt(bot);
        int by = fCharY.getInt(bot);
        int dx = targetX - bx;
        int absDx = Math.abs(dx);
        if (fCharDir != null) {
            fCharDir.setInt(bot, dx >= 0 ? 1 : -1);
        }
        if (absDx > 32) {
            int step = Math.min(12, absDx - 24);
            int nx = bx + (dx > 0 ? step : -step);
            if (mClampX != null) {
                nx = ((Integer) mClampX.invoke(null, Integer.valueOf(nx))).intValue();
            }
            int ny = by;
            if (mSnapGround != null) {
                int g = ((Integer) mSnapGround.invoke(null, bot, Integer.valueOf(nx), Integer.valueOf(targetY))).intValue();
                if (g >= 0) ny = g;
            }
            fCharX.setInt(bot, nx);
            fCharY.setInt(bot, ny);
            if (fCharCxSend != null) fCharCxSend.setInt(bot, nx);
            if (fCharCySend != null) fCharCySend.setInt(bot, ny);
            fCharStatus.setInt(bot, 2);
            return Math.abs(targetX - nx);
        }
        fCharStatus.setInt(bot, 1);
        return absDx;
    }

    private static void tickBossHunterCombat(int currentMapId, long now) {
        try {
            bhCombatTickCounter++;
            if (bhCombatTickCounter % 15 != 0) return;
            if (fBotArray == null || fProfileId == null || fBotBossTarget == null || fBotLeaveMode == null) return;
            Object arrObj = fBotArray.get(null);
            if (!(arrObj instanceof Object[])) return;
            Object[] profiles = (Object[]) arrObj;
            Object bossFound = null;
            Object[] hunters = new Object[Math.min(profiles.length, 24)];
            int hunterCount = 0;

            for (int i = 0; i < profiles.length; i++) {
                Object prof = profiles[i];
                if (prof == null) continue;
                int botId = fProfileId.getInt(prof);
                if (botId <= 0) continue;
                Object stObj = mGetBotState.invoke(null, Integer.valueOf(botId), Boolean.FALSE);
                if (stObj == null) continue;
                if (fBotActive.getByte(stObj) != 1) continue;
                if (fBotRole.getByte(stObj) != 3) continue;
                if (fBotLeaveMode.getByte(stObj) != 0) continue;
                Object target = fBotBossTarget.get(stObj);
                if (target == null || !isPlayerAlive(target)) continue;
                Object bot = mGetBotChar.invoke(null, Integer.valueOf(botId));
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
            ensureInit();
            if (!resolved || bot == null || aiState == null || fBotRole == null) return;
            if (fBotRole.getByte(aiState) != 3) return;
            int botId = fCharId.getInt(bot);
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
            ensureInit();
            if (!resolved) return;
            int slot = findOrAllocBhSlot(botId);
            if (slot >= 0) {
                bhHadOwnLoot[slot] = true;
            }
            int bx = fCharX.getInt(bot);
            int by = fCharY.getInt(bot);
            int[] pos = findNearestGroundItem(bx, by, botId);
            if (pos != null) {
                int absDx = stepBotTowardX(bot, pos[0], pos[1]);
                if (absDx <= 32 && mBotPickupDrop != null) {
                    int nx = fCharX.getInt(bot);
                    int ny = fCharY.getInt(bot);
                    mBotPickupDrop.invoke(null, Integer.valueOf(botId), Integer.valueOf(nx), Integer.valueOf(ny), Long.valueOf(lastNow));
                }
            }
        } catch (Throwable ignored) {}
    }

    public static boolean tickBossHunterPostKill(int botId, Object bot, int mapId, long now) {
        if (botId <= 0 || bot == null) return false;
        try {
            ensureInit();
            if (!resolved) return false;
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
                int bx = fCharX.getInt(bot);
                int by = fCharY.getInt(bot);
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
                    fCharStatus.setInt(bot, 1);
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

    private static void sayLater(Object speaker, String text, long at) {
        if (speaker == null) return;
        for (int i = 0; i < MAX_SAYS; i++) {
            if (saySpeakers[i] != null) continue;
            saySpeakers[i] = speaker;
            sayTexts[i] = text;
            sayAts[i] = at;
            return;
        }
    }

    private static void sayLater(int botId, String text, long at) throws Exception {
        if (botId > 0) {
            sayLater(mGetBotChar.invoke(null, Integer.valueOf(botId)), text, at);
        }
    }

    private static void flushSays(long now) throws Exception {
        for (int i = 0; i < MAX_SAYS; i++) {
            Object speaker = saySpeakers[i];
            if (speaker == null || now < sayAts[i]) continue;
            saySpeakers[i] = null;
            if (isPlayerAlive(speaker)) {
                chat(speaker, sayTexts[i]);
            }
        }
    }

    private static void resetSmallTalk(long now) {
        for (int i = 0; i < MAX_SAYS; i++) {
            saySpeakers[i] = null;
        }
        for (int i = 0; i < MAX_KNOWN_BOSSES; i++) {
            knownBosses[i] = null;
        }
        nextAmbientAt = now + 5000L + RNG.nextInt(8000);
        nextBossChatAt = now + 2000L + RNG.nextInt(2000);
        nextNpcChatAt = now + 2000L + RNG.nextInt(4000);
        playerWasAlive = false;
    }

    private static void tickPlayerHealth(Object player, long now) throws Exception {
        if (player == null) return;
        if (!isPlayerAlive(player)) {
            if (playerWasAlive) {
                sayLater(findCandidateBot(player, true), pick(PLAYER_DEAD_CHATS), now + 1000L);
                Object boss = findNearbyBoss(player);
                if (boss != null) {
                    chat(boss, pickBossLine(boss, MOOD_KILL));
                    nextBossChatAt = now + 6000L;
                }
            }
            playerWasAlive = false;
            return;
        }
        playerWasAlive = true;
        if (now >= nextLowHpChatAt && fCharHp.getLong(player) < fCharMaxHp.getLong(player) / 4L) {
            nextLowHpChatAt = now + 30000L;
            sayLater(findCandidateBot(player, true), pick(PLAYER_LOW_HP_CHATS), now + 300L);
        }
    }

    private static void tickSmallTalk(Object player, long now) throws Exception {
        if (now < nextAmbientAt) return;
        nextAmbientAt = now + 12000L + RNG.nextInt(18000);
        int botId = findCandidateBot(player, false);
        if (botId <= 0 || botId == activeBotId) return;
        int otherId = findCandidateBot(player, false);
        if (otherId > 0 && otherId != botId && otherId != activeBotId && RNG.nextInt(100) < 60) {
            String[] lines = BOT_DIALOGUES[RNG.nextInt(BOT_DIALOGUES.length)];
            for (int i = 0; i < lines.length; i++) {
                sayLater(i % 2 == 0 ? botId : otherId, lines[i], now + i * 2500L);
            }
            return;
        }
        if (RNG.nextInt(100) < 35) {
            sayLater(botId, pick(TRASH_CHATS), now);
            return;
        }
        boolean attacking = fBotState.getByte(mGetBotState.invoke(null, Integer.valueOf(botId), Boolean.FALSE)) == BOT_STATE_ATTACKING;
        sayLater(botId, pick(attacking ? FARM_CHATS : AMBIENT_CHATS), now);
    }

    private static int findTopic(String[][] keywords, String words) {
        for (int i = 0; i < keywords.length; i++) {
            for (int j = 0; j < keywords[i].length; j++) {
                if (words.indexOf(" " + keywords[i][j] + " ") >= 0) return i;
            }
        }
        return -1;
    }

    private static Object findNearbyBot(Object player) throws Exception {
        Object listObj = fMapChars.get(null);
        if (!(listObj instanceof Vector<?>)) return null;
        Vector<?> chars = (Vector<?>) listObj;
        int px = fCharX.getInt(player);
        int start = RNG.nextInt(chars.size() + 1);
        for (int i = 0; i < chars.size(); i++) {
            Object ch = chars.elementAt((start + i) % chars.size());
            if (ch == null || Math.abs(px - fCharX.getInt(ch)) > TALK_RANGE || !isPlayerAlive(ch)) continue;
            int id = fCharId.getInt(ch);
            Object botState = id > 0 ? mGetBotState.invoke(null, Integer.valueOf(id), Boolean.FALSE) : null;
            if (botState != null && fBotActive.getByte(botState) == 1) return ch;
        }
        return null;
    }

    private static Object findNearbyBoss(Object player) throws Exception {
        Object listObj = fMapChars.get(null);
        if (!(listObj instanceof Vector<?>)) return null;
        Vector<?> chars = (Vector<?>) listObj;
        int px = fCharX.getInt(player);
        int start = RNG.nextInt(chars.size() + 1);
        for (int i = 0; i < chars.size(); i++) {
            Object ch = chars.elementAt((start + i) % chars.size());
            if (ch == null) continue;
            int id = fCharId.getInt(ch);
            if (id > BOSS_ID_MAX || id <= BOSS_ID_MIN) continue;
            if (Math.abs(px - fCharX.getInt(ch)) <= TALK_RANGE && isPlayerAlive(ch) && isTalkingBoss(ch)) return ch;
        }
        return null;
    }

    private static boolean isTalkingBoss(Object boss) throws Exception {
        String name = (String) fCharName.get(boss);
        return name == null || findTopic(BOSS_SKIP_NAMES, " " + name.toLowerCase() + " ") < 0;
    }

    private static int pickBossMood(Object boss) throws Exception {
        long hp = fCharHp.getLong(boss);
        long maxHp = fCharMaxHp.getLong(boss);
        int roll = RNG.nextInt(100);
        if (hp < maxHp / 4L && RNG.nextInt(100) < 70) return MOOD_PANIC;
        if (hp >= maxHp) return roll < 60 ? MOOD_MOCK : roll < 80 ? MOOD_CURSE : MOOD_SCREAM;
        return roll < 45 ? MOOD_CURSE : roll < 75 ? MOOD_SCREAM : MOOD_MOCK;
    }

    private static int bossKind(Object boss) throws Exception {
        String name = (String) fCharName.get(boss);
        if (name == null) return -1;
        if (lastMapId == SAIBAMEN_MAP && name.startsWith("Số ")) name = "saibamen";
        return findTopic(BOSS_KEYWORDS, " " + name.toLowerCase() + " ");
    }

    private static String pickBossLine(Object boss, int mood) throws Exception {
        int kind = bossKind(boss);
        if (kind >= 0 && BOSS_CHATS[kind][mood].length > 0) return pick(BOSS_CHATS[kind][mood]);
        return pick(BOSS_GENERIC_CHATS[mood]);
    }

    private static String pickSkillShout(Object boss, int skillId) throws Exception {
        int skill = SHOUT_SKILL_IDS.length - 1;
        while (skill >= 0 && SHOUT_SKILL_IDS[skill] != skillId) skill--;
        if (skill < 0) return null;
        int kind = bossKind(boss);
        if (skill >= ENERGY_BLAST_COUNT || kind < 0) {
            boolean stopsTime = skillId == SKILL_HYPNOSIS && "Số 4".equals(fCharName.get(boss));
            return stopsTime ? "THỜI GIAN, DỪNG LẠI!!!" : SHOUT_SKILL_NAMES[skill];
        }
        String[] shouts = BOSS_CHATS[kind][MOOD_SKILL];
        int start = RNG.nextInt(shouts.length + 1);
        for (int i = 0; i < shouts.length; i++) {
            String shout = shouts[(start + i) % shouts.length];
            if (shout.equals(SHOUT_SKILL_NAMES[skill]) || !isGameSkillName(shout)) return shout;
        }
        return SHOUT_SKILL_NAMES[skill];
    }

    private static boolean isGameSkillName(String shout) {
        for (int i = 0; i < SHOUT_SKILL_NAMES.length; i++) {
            if (SHOUT_SKILL_NAMES[i].equals(shout)) return true;
        }
        return false;
    }

    private static boolean isKnownBoss(Object boss) {
        for (int i = 0; i < MAX_KNOWN_BOSSES; i++) {
            if (knownBosses[i] == boss) return true;
        }
        return false;
    }

    private static void tickBossEvents(Object player, long now) throws Exception {
        Object listObj = fMapChars.get(null);
        if (player == null || !(listObj instanceof Vector<?>)) return;
        Vector<?> chars = (Vector<?>) listObj;
        int px = fCharX.getInt(player);
        for (int i = 0; i < chars.size(); i++) {
            Object boss = chars.elementAt(i);
            if (boss == null) continue;
            int id = fCharId.getInt(boss);
            if (id > BOSS_ID_MAX || id <= BOSS_ID_MIN) continue;
            if (Math.abs(px - fCharX.getInt(boss)) > TALK_RANGE || !isPlayerAlive(boss) || !isTalkingBoss(boss)) continue;
            if (!isKnownBoss(boss)) {
                greetPlayer(boss, now);
            } else {
                shoutSkill(boss, now);
            }
        }
    }

    private static void greetPlayer(Object boss, long now) throws Exception {
        knownBosses[nextKnownBoss] = boss;
        nextKnownBoss = (nextKnownBoss + 1) % MAX_KNOWN_BOSSES;
        Object entry = ((Object[]) fBossArr.get(null))[BOSS_ID_MAX - fCharId.getInt(boss)];
        String[] intro = (String[]) fBossScript.get(entry);
        if (intro != null && intro.length > 0) return;
        nextGreetAt = Math.max(now, nextGreetAt) + 1200L;
        sayLater(boss, pickBossLine(boss, MOOD_APPEAR), nextGreetAt);
        nextBossChatAt = Math.max(nextBossChatAt, nextGreetAt + 4000L);
    }

    private static void shoutSkill(Object boss, long now) throws Exception {
        if (now < nextSkillShoutAt || fCharSkillPaint.get(boss) == null) return;
        String shout = pickSkillShout(boss, fCharSkillId.getInt(boss));
        if (shout == null) return;
        fCharBubble.set(boss, null);
        chat(boss, shout);
        nextSkillShoutAt = now + 8000L + RNG.nextInt(6000);
        nextBossChatAt = Math.max(nextBossChatAt, now + 3000L);
    }

    public static String[] bossDeathLines(Object boss, String[] gameLines) {
        try {
            if (gameLines.length == 0) {
                if (!isTalkingBoss(boss)) return gameLines;
                gameLines = new String[]{"|-1|" + pickBossLine(boss, MOOD_DEATH)};
            }
            fCharBubble.set(boss, null);
            return gameLines;
        } catch (Throwable ignored) {
            return gameLines;
        }
    }

    private static void tickBossTalk(Object player, long now) throws Exception {
        if (player == null || now < nextBossChatAt) return;
        nextBossChatAt = now + 7000L + RNG.nextInt(6000);
        Object boss = findNearbyBoss(player);
        if (boss == null) return;
        chat(boss, pickBossLine(boss, pickBossMood(boss)));
        Object bot = findNearbyBot(player);
        if (bot == null || RNG.nextInt(100) >= 60) return;
        sayLater(bot, pick(BOT_VS_BOSS_CHATS), now + 1800L);
        if (RNG.nextInt(100) < 60) {
            sayLater(boss, pickBossLine(boss, MOOD_CURSE), now + 3800L);
        }
    }

    private static void tickNpcTalk(Object player, long now) throws Exception {
        if (player == null || now < nextNpcChatAt) return;
        nextNpcChatAt = now + 8000L + RNG.nextInt(9000);
        Object listObj = fMapNpcs == null ? null : fMapNpcs.get(null);
        if (!(listObj instanceof Vector<?>)) return;
        Vector<?> npcs = (Vector<?>) listObj;
        int px = fCharX.getInt(player);
        int start = RNG.nextInt(npcs.size() + 1);
        for (int i = 0; i < npcs.size(); i++) {
            Object npc = npcs.elementAt((start + i) % npcs.size());
            if (npc == null || Math.abs(px - fCharX.getInt(npc)) > TALK_RANGE) continue;
            int templateId = fNpcTplId.getInt(fNpcTplObj.get(npc));
            for (int j = 0; j < NPC_IDS.length; j++) {
                if (NPC_IDS[j] == templateId) {
                    chat(npc, pick(NPC_CHATS[j]));
                    return;
                }
            }
        }
    }

    private static void replyToPlayer(String text) {
        try {
            String words = " " + text.replace('?', ' ').replace('!', ' ').replace(',', ' ').replace('.', ' ').trim() + " ";
            int topic = findTopic(REPLY_KEYWORDS, words);
            Object boss = topic == REPLY_INSULT ? findNearbyBoss(mMyChar.invoke(null)) : null;
            if (boss != null) {
                sayLater(boss, pickBossLine(boss, MOOD_CURSE), lastNow + 900L);
                return;
            }
            String reply;
            if (topic >= 0) {
                reply = pick(REPLY_CHATS[topic]);
            } else if (text.endsWith("?") || words.indexOf(" ko ") >= 0 || words.indexOf(" không ") >= 0) {
                reply = pick(QUESTION_CHATS);
            } else if (words.trim().indexOf(' ') > 0 && RNG.nextInt(100) < 50) {
                reply = pick(SMALL_TALK_CHATS);
            } else {
                return;
            }
            sayLater(findCandidateBot(mMyChar.invoke(null), true), reply, lastNow + 900L + RNG.nextInt(900));
            if (topic == REPLY_INSULT && state == STATE_IDLE && RNG.nextInt(100) < 50) {
                pendingChatTrigger = true;
                pendingChatTriggerAt = lastNow + 3500L;
            }
        } catch (Throwable ignored) {}
    }

    public static void tick(int currentMapId, long now) {
        try {
            lastNow = now;
            ensureInit();
            if (!resolved) return;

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
                resetSmallTalk(now);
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
                    Object bot = mGetBotChar.invoke(null, Integer.valueOf(savedBotId));
                    if (bot != null) {
                        chat(bot, savedText);
                    }
                    if (savedCapsule) {
                        BlackFlagBots.queueLeave(savedBotId, savedMapId, now);
                    }
                }
            }

            tickBossHunterCombat(currentMapId, now);

            Object player = mMyChar.invoke(null);
            flushSays(now);
            tickPlayerHealth(player, now);
            tickBossEvents(player, now);
            tickBossTalk(player, now);
            tickNpcTalk(player, now);
            boolean blocked = isBusyForInvite() || !isPlayerAlive(player);
            if (blocked) {
                if (state != STATE_IDLE) {
                    resetToIdle(now, 60000L, 60000L, true);
                }
                return;
            }

            tickSmallTalk(player, now);
            if (state == STATE_IDLE) {
                if (pendingChatTrigger) {
                    if (now < pendingChatTriggerAt) {
                        return;
                    }
                    pendingChatTrigger = false;
                    pendingChatTriggerAt = 0L;
                    int botId = findCandidateBot(player, true);
                    if (botId > 0) {
                        Object bot = mGetBotChar.invoke(null, Integer.valueOf(botId));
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
                Object bot = mGetBotChar.invoke(null, Integer.valueOf(activeBotId));
                if (bot == null) {
                    resetToIdle(now, 60000L, 60000L, false);
                    return;
                }
                int px = fCharX.getInt(player);
                int py = fCharY.getInt(player);
                int bx = fCharX.getInt(bot);
                int by = fCharY.getInt(bot);
                int dx = px - bx;
                int absDx = Math.abs(dx);
                if (fCharDir != null) {
                    fCharDir.setInt(bot, dx >= 0 ? 1 : -1);
                }
                if (absDx > 50) {
                    int step = Math.min(12, absDx - 45);
                    int nx = bx + (dx > 0 ? step : -step);
                    if (mClampX != null) {
                        nx = ((Integer) mClampX.invoke(null, Integer.valueOf(nx))).intValue();
                    }
                    int ny = by;
                    if (mSnapGround != null) {
                        int g = ((Integer) mSnapGround.invoke(null, bot, Integer.valueOf(nx), Integer.valueOf(py))).intValue();
                        if (g >= 0) ny = g;
                    }
                    fCharX.setInt(bot, nx);
                    fCharY.setInt(bot, ny);
                    if (fCharCxSend != null) fCharCxSend.setInt(bot, nx);
                    if (fCharCySend != null) fCharCySend.setInt(bot, ny);
                    fCharStatus.setInt(bot, 2);
                    return;
                }
                fCharStatus.setInt(bot, 1);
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
                Object bot = mGetBotChar.invoke(null, Integer.valueOf(activeBotId));
                if (bot == null) {
                    resetToIdle(now, 60000L, 60000L, false);
                    return;
                }
                int dx = fCharX.getInt(player) - fCharX.getInt(bot);
                if (fCharDir != null) {
                    fCharDir.setInt(bot, dx >= 0 ? 1 : -1);
                }
                fCharStatus.setInt(bot, 1);

                long elapsed = now - stateSince;
                if (elapsed < tauntDelayMs) return;

                Object scr = mGetScreen.invoke(null);
                if (scr == null) {
                    resetToIdle(now, 60000L, 60000L, false);
                    return;
                }
                if (fInvitePopup.get(scr) != null) {
                    if (elapsed > tauntDelayMs + 4000L) {
                        resetToIdle(now, 60000L, 60000L, false);
                    }
                    return;
                }

                String botName = getBotName(activeBotId, bot);
                String msg = botName + " muốn thách đấu với bạn.";
                xav5 yesCmd = new xav5("Đồng ý", INSTANCE, CMD_ACCEPT_PK, Integer.valueOf(activeBotId));
                xav5 dummyCmd = new xav5("", INSTANCE, CMD_NOOP, null);
                Object popup = ctorPopup.newInstance();
                mPopupShow.invoke(popup, msg, yesCmd, dummyCmd);
                fPopupTimer.setInt(popup, 20);
                fInvitePopup.set(scr, popup);
                lastInvitePopup = popup;
                state = STATE_INVITING;
                stateSince = now;
                return;
            }

            if (state == STATE_INVITING) {
                Object scr = mGetScreen.invoke(null);
                if (scr == null || fInvitePopup.get(scr) != lastInvitePopup) {
                    Object bot = mGetBotChar.invoke(null, Integer.valueOf(activeBotId));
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
                || s.contains(" pk ")
                || s.startsWith("solo ")
                || s.endsWith(" solo")
                || s.contains(" solo ")
                || s.contains("thách đấu")
                || s.contains("giao hữu");
        if (!matched) {
            replyToPlayer(s);
        } else if (state == STATE_IDLE) {
            pendingChatTrigger = true;
            pendingChatTriggerAt = lastNow + 1000L;
        }
    }

    public static void onDuelEnded(int botId, boolean playerWon, int mapId, long now) {
        if (botId <= 0) return;
        try {
            ensureInit();
            if (!resolved) return;
            if (mapId != lastMapId) return;
            pendingEndChatBotId = botId;
            pendingEndChatMapId = mapId;
            pendingEndChatText = playerWon ? pick(LOSE_CHATS) : pick(WIN_CHATS);
            pendingEndChatAt = now + 1000L;
            pendingEndChatCapsule = playerWon;
        } catch (Throwable ignored) {}
    }

    @Override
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
