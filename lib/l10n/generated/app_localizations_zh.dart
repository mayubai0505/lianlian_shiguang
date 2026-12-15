// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get settingsTitle => '設定';

  @override
  String get changeTheme => '更換主題顏色';

  @override
  String get feedback => '反饋建議';

  @override
  String get changeLanguage => '更換語言';

  @override
  String get allFriendsTitle => '所有好友';

  @override
  String get noFriendsMessage => '您還沒有任何好友。';

  @override
  String get unknownCharacter => '未知角色';

  @override
  String errorLoadingFriends(String error) {
    return '載入好友列表時發生錯誤: $error';
  }

  @override
  String get tagGentle => '溫柔';

  @override
  String get tagCheerful => '開朗';

  @override
  String get tagLively => '活潑';

  @override
  String get tagMischievous => '調皮';

  @override
  String get tagRichYoungLady => '千金';

  @override
  String get tagRichYoungMaster => '少爺';

  @override
  String get tagWealthyFamily => '豪門';

  @override
  String get tagScheming => '勾心鬥角';

  @override
  String get tagPossessive => '佔有';

  @override
  String get tagParanoid => '偏執';

  @override
  String get tagPersistent => '執著';

  @override
  String get tagUncle => '大叔';

  @override
  String get tagAuntie => '阿姨';

  @override
  String get tagSeniorSister => '學姊';

  @override
  String get tagJuniorBrother => '學弟';

  @override
  String get tagHandsome => '帥';

  @override
  String get tagStunning => '美艷動人';

  @override
  String get tagContrast => '反差';

  @override
  String get tagFlirty => '開車';

  @override
  String get tagAgeGap => '年齡差';

  @override
  String get userNotFoundError => '找不到使用者';

  @override
  String get imageDataMismatchError => '圖片資料不一致，請重新選擇圖片。';

  @override
  String get createCharacterTitle => '創建角色';

  @override
  String get charAlbumTitle => '角色相冊 (第一張為主要頭像)';

  @override
  String get charNameLabel => '角色名稱:';

  @override
  String get charDescSection => '角色描述:';

  @override
  String get charAgeLabel => '年齡:';

  @override
  String get charJobLabel => '職業:';

  @override
  String get charBirthdayLabel => '生日:(MMDD)';

  @override
  String get charGenderLabel => '性別';

  @override
  String get genderNotSelected => '未選擇';

  @override
  String get genderMale => '男';

  @override
  String get genderFemale => '女';

  @override
  String get genderOther => '其他';

  @override
  String get charHeightLabel => '身高:(cm)';

  @override
  String get charAppearanceLabel => '外貌形容:';

  @override
  String get charPersonalityTagsSection => '個性標籤';

  @override
  String get charOtherPersonalityTagsHint => '其他個性標籤...';

  @override
  String get otherSectionTitle => '其他';

  @override
  String get charLikesLabel => '喜歡的東西:(例如：草莓蛋糕、貓咪、雨天)';

  @override
  String get charDislikesLabel => '討厭的東西:(例如：苦瓜、吵鬧的地方)';

  @override
  String get charSecretsLabel => '不為人知的小秘密: (例如：其實是個路癡)';

  @override
  String get charMannerismsSection => '言行舉止';

  @override
  String get charToneLabel => '說話語氣與風格: (例如：對陌生人冷淡)';

  @override
  String get charDialogueExampleLabel => '對話範例: (玩家：你真好！ 角色：...喔。)';

  @override
  String get charBackgroundSection => '角色背景:';

  @override
  String get charBackgroundHint => '輸入角色的背景故事 (最多 2500 字)';

  @override
  String get charStoryStartSection => '劇情開頭:';

  @override
  String get charStoryStartHint => '輸入角色的劇情 (最多 2500 字)';

  @override
  String get charStorySummaryLabel => '故事簡介 (最多 50 字，會顯示在邂逅卡片上)';

  @override
  String get charExtraInfoSection => '角色其他補充:';

  @override
  String get charExtraInfoHint => '輸入補充內容...';

  @override
  String get charPublicToggleLabel => '公開讓其他玩家遊玩嗎？';

  @override
  String get yes => '是';

  @override
  String get no => '否';

  @override
  String get createButton => '創建';

  @override
  String get saveButton => '儲存';

  @override
  String get cancelButton => '取消';

  @override
  String get exitCreationTitle => '您將退出創角畫面';

  @override
  String get saveDraftPrompt => '需要儲存為草稿嗎？';

  @override
  String get draftNeeded => '需要';

  @override
  String get draftNotNeeded => '不需要';

  @override
  String get editExtraInfoTitle => '編輯補充內容';

  @override
  String get nameAndAvatarError => '請填寫角色名稱並至少上傳一張頭像！';

  @override
  String get savingStatus => '儲存中...';

  @override
  String get uploadingImagesStatus => '正在上傳圖片...';

  @override
  String get maxImagesError => '最多只能上傳 10 張圖片。';

  @override
  String get uploadingImagesStatusShort => '正在處理圖片...';

  @override
  String get savingCharacterData => '正在儲存角色資料...';

  @override
  String characterCreatedSuccess(String charName) {
    return '角色 \"$charName\" 已創建！';
  }

  @override
  String get uploadImageTimeoutError => '創建角色失敗：圖片上傳超時，請檢查您的網路連線。';

  @override
  String createCharacterGenericError(String error) {
    return '創建角色失敗：$error';
  }

  @override
  String get settingsSectionAppearance => '外觀與內容';

  @override
  String get settingsSectionAccount => '帳號與內容管理';

  @override
  String get settingsSectionAbout => '關於我們';

  @override
  String get accountManagement => '帳號管理';

  @override
  String get userId => 'ID:';

  @override
  String get authMethodGoogle => 'Google';

  @override
  String get authMethodUnknown => '未知';

  @override
  String get userIdCopied => '使用者 ID 已複製到剪貼簿';

  @override
  String get characterManagement => '角色管理';

  @override
  String get viewBlockedCharacters => '查看已封鎖的角色';

  @override
  String get privacyPolicy => '隱私條款';

  @override
  String get termsOfService => '服務條款';

  @override
  String get logoutButton => '登出帳號';

  @override
  String get logoutDialogTitle => '你要登出了嗎?(´;ω;`)';

  @override
  String get logoutDialogActionCancel => '我按錯了';

  @override
  String get logoutDialogActionConfirm => '確認';

  @override
  String get logoutSuccessSnackbar => '好的!那我等你回來(´∀` )';

  @override
  String get deleteAccountButton => '刪除帳號';

  @override
  String get deleteAccountDialogTitle => '你確定要刪掉這個帳號?இдஇ';

  @override
  String get deleteAccountDialogContent => '這個操作無法復原，所有資料都會被永久刪除！';

  @override
  String get deleteAccountDialogActionCancel => '沒有,我沒有要刪掉';

  @override
  String get deleteAccountDialogActionConfirm => '確定';

  @override
  String get deleteAccountSuccessSnackbar => '帳號已成功刪除。';

  @override
  String get appDisclaimer => '遊戲裡面的角色與場景皆為虛構,請勿帶入現實!';

  @override
  String appVersion(String version) {
    return 'App 版本: $version';
  }

  @override
  String get dialogTitleHint => '提示';

  @override
  String get completeProfilePrompt => '請先編輯您的個人檔案以完善資料喔！';

  @override
  String get goToEdit => '前往編輯';

  @override
  String get later => '稍後';

  @override
  String chattingWith(String friendName) {
    return '與 $friendName 聊天';
  }

  @override
  String chatContentWith(String friendName) {
    return '與 $friendName 的聊天內容';
  }

  @override
  String get chatInputHint => '輸入訊息...';

  @override
  String get characterNotFoundError => '找不到角色資料';

  @override
  String errorLoadingCharacterDetails(String errorDetails) {
    return '讀取角色詳情失敗: $errorDetails';
  }

  @override
  String get charInitialRelationshipLabel => '初始關係';

  @override
  String get relationship_childhood_friend => '青梅竹馬';

  @override
  String get relationship_senior_junior => '學長學妹';

  @override
  String get relationship_bickering_couple => '歡喜冤家';

  @override
  String get relationship_colleagues => '職場同事';

  @override
  String get relationship_other => '其他 (請手動輸入)';

  @override
  String get chatModeDaily => '日常模式';

  @override
  String get chatModeStory => '劇情模式';

  @override
  String get chatModeImmersive => '沉浸模式';

  @override
  String get chatModeGemini => '生活陪伴';

  @override
  String get announcement_new => '新公告';

  @override
  String get mail_notification => '有新的時光信件寄達囉，快去羊皮卷看看吧！';

  @override
  String get customer_service_reply => '客服回覆';

  @override
  String get system_announcement => '系統公告';

  @override
  String get empty_announcement => '目前沒有任何公告喔';

  @override
  String get untitled => '無標題';

  @override
  String get no_content => '無內容';

  @override
  String get privacy_policy_title => '《戀戀拾光》隱私權政策';

  @override
  String get privacy_policy_date => '最近更新日期：2026年4月10日';

  @override
  String get privacy_policy_body =>
      '歡迎使用《戀戀拾光》（以下簡稱「本服務」）。我們非常重視您的隱私，本政策旨在說明我們如何收集、使用及保護您的個人資訊。\n\n1. 帳戶資訊：\n第三方登入：當您透過 Google、Facebook 或 Apple 帳號登入時，我們會收集您的 Firebase UID、電子郵件及公開暱稱。\nE-mail 註冊：當您選擇以電子郵件註冊時，我們會收集您的電子郵件帳號。您的登入密碼將透過 Firebase 加密技術進行管理與儲存，開發團隊無法查閱您的原始密碼。 我們承諾將採取業界標準的安全措施保障您的個資安全。\n\n互動資料：為了讓 AI 角色具備連續的記憶，我們會收集並儲存您與AI的對話紀錄與您在遊戲裡面為角色所寫下的內容。\n\n設備資訊：包含設備型號、作業系統版本及唯一設備識別碼，用於系統優化。\n\n2. 資訊的使用方式\n提升AI體驗：利用對話紀錄優化AI的回覆品質與個性連貫性。\n服務營運：用於處理點數充值、消費紀錄及使用者身分驗證。\n安全防護：監測惡意行為，保護伺服器不受攻擊。\n\n3. 第三方技術合作\n本服務採用以下國際主流技術提供支持：\nGoogle Cloud / Firebase：資料存儲與身份驗證。\nOpenRouter / xAI / Meta：提供 AI 模型運算邏輯。\n備註：我們不會向任何廣告商出售您的原始對話紀錄。\n\n4. 資料儲存與刪除\n您的資料將安全地儲存在雲端服務器中。\n您可以隨時聯繫我們要求永久刪除您的帳戶及所有相關對話數據。';

  @override
  String get terms_title => '使用條款';

  @override
  String get terms_date => '最近更新日期：2026年4月10日';

  @override
  String get terms_body =>
      '在使用《戀戀拾光》（以下簡稱「本服務」）前，請仔細閱讀以下條款。開始使用本服務即代表您同意以下內容：\n\n1. 服務本質與免責聲明\n非真人互動：本服務所有角色回覆均由人工智慧（Generative AI）生成。角色言論不代表創作者立場。\n敘事風險：AI可能生成虛構、不準確或令人不適的內容。使用者應具備區分虛構與現實的能力。\n\n2. 虛擬點數與付費模式\n點數性質：本服務內之點數為虛擬商品，一經消耗（如:進入故事、沉浸模式、送出禮物、語音通話）即無法退還。\n成本差異：不同模式（如:日常、故事、沉浸、通話）之點數消耗標準係根據 AI 運算成本設定，本服務保留調整成本之權利。\n\n3. 使用者行為規範\n禁止事項：禁止利用AI生成極端暴力、犯罪引導或違反法律之內容。\n系統干擾：嚴禁透過任何自動化工具、逆向工程手段非法獲取本服務之數據。\n\n4. 智慧財產權與內容所有權\n原創內容：本服務中之角色姓名（如：程安等官方所創建的）、背景設定、劇情劇本、對話文本、遊戲邏輯及專屬品牌名稱，其智慧財產權均屬「戀戀拾光開發團隊」所有。\n第三方授權資源：本服務介面中所使用之圖示（Icons）、字體及表情符號（Emojis），其版權歸原授權方所有（如 Google Material Design、Apple Inc. 等），本服務係依據其開源或授權協議合法使用。\nAI 生成內容：本服務中部分美術圖像係由開發團隊利用 AI 生成工具（如 Niji.journey）產生，開發團隊保證已獲得該工具之商業使用授權。相關圖像之使用權與經營權歸本團隊所有。\n禁止行為：未經本團隊正式授權，嚴禁將上述任何內容用於商業營利、二次散布或進行惡意訓練模型。\n\n5. 服務終止\n若玩家違反上述規定，本服務有權在不預先通知的情況下暫停或永久停用該帳戶。';

  @override
  String get login_required => '請先登入系統';

  @override
  String get cloud_character_mgmt => '雲端角色管理';

  @override
  String get connection_error => '連線出錯';

  @override
  String get no_characters_met => '目前還沒有認識任何角色喔！';

  @override
  String get status_paused => '狀態：已暫停聯繫';

  @override
  String get status_in_progress => '狀態：攻略中';

  @override
  String get unblock => '解除封鎖';

  @override
  String get block => '封鎖';

  @override
  String get confirm_block_title => '確定要封鎖嗎？';

  @override
  String block_warning_msg(String charName) {
    return '封鎖後，將暫時無法收到 $charName 的訊息喔。';
  }

  @override
  String get think_again => '再想想';

  @override
  String get confirm_block_btn => '確定封鎖';

  @override
  String get no_char_info => '目前還沒有這份角色的詳細情報...';

  @override
  String get private_mailbox => '專屬信箱';

  @override
  String get user_info_not_found => '找不到使用者資訊';

  @override
  String get load_failed => '載入失敗，請稍後再試';

  @override
  String get empty_mailbox => '目前信箱空空的喔～';

  @override
  String get system_notification => '系統通知';

  @override
  String get interaction_records => '互動紀錄';

  @override
  String get liked_content => '按讚過的內容';

  @override
  String get my_favorites => '我的收藏';

  @override
  String get login_to_view_records => '請先登入以查看紀錄';

  @override
  String get no_likes_yet => '妳還沒有按讚過任何動態喔！';

  @override
  String get empty_favorites => '專屬收藏夾空空的，快去大廳逛逛吧！';

  @override
  String get theme_sakura_pink => '櫻花粉';

  @override
  String get theme_ocean_blue => '湛藍海';

  @override
  String get theme_sunset_orange => '夕陽橙';

  @override
  String get theme_mint_forest => '薄荷森';

  @override
  String get theme_midnight => '深夜模式';

  @override
  String get change_atmosphere => '更換氛圍';

  @override
  String get custom_color => '自定義色彩';

  @override
  String get custom_color_desc => '調配妳的專屬氛圍色';

  @override
  String get cancel => '取消';

  @override
  String get confirm => '確定';

  @override
  String get confirm_delete_title => '確認刪除';

  @override
  String get confirm_delete_memory_msg => '您確定要讓他忘記這件事嗎？此操作無法復原喔。';

  @override
  String get delete_btn => '刪除';

  @override
  String get memory_erased_msg => '這段記憶已經被抹除了';

  @override
  String get delete_failed_msg => '刪除失敗';

  @override
  String get edit_memory_title => '編輯回憶';

  @override
  String get modify_memory_hint => '修改這段記憶...';

  @override
  String get memory_re_recorded_msg => '記憶已重新記錄';

  @override
  String get update_failed_msg => '更新失敗';

  @override
  String get update_favorite_failed_msg => '更新收藏狀態失敗';

  @override
  String char_notebook_title(String charName) {
    return '$charName的記事本';
  }

  @override
  String get error_loading_memory => '讀取記憶時發生錯誤';

  @override
  String get empty_notebook_msg => '筆記本裡空空的...\n趕快去聊天，讓他記下關於妳的點點滴滴吧！';

  @override
  String get date_format_text => 'yyyy年M月d日';

  @override
  String get remove_special_focus => '取消特別關注';

  @override
  String get mark_special_focus => '標記為特別關注';

  @override
  String get edit_btn => '編輯';

  @override
  String get load_gallery_failed => '讀取圖鑑失敗';

  @override
  String get traditional_chinese => '繁體中文';

  @override
  String get all => '全部';

  @override
  String get official_recommendation => '官方推薦';

  @override
  String get my_exclusive => '我的專屬';

  @override
  String encounter_count(int count) {
    return '$count 次邂逅';
  }

  @override
  String get official => '官方';

  @override
  String get private => '私人';

  @override
  String get first_encounter => '初次相遇';

  @override
  String char_exclusive_memory(String charName) {
    return '$charName的專屬回憶';
  }

  @override
  String affection_required_to_unlock(int affectionLevel) {
    return '好感度需達到 $affectionLevel 才能解鎖這張回憶喔！';
  }

  @override
  String get affection => '好感度';

  @override
  String get unlock => '解鎖';

  @override
  String get change_chat_bg => '更換聊天背景';

  @override
  String confirm_change_chat_bg(String cgDesc, String charName) {
    return '要將「$cgDesc」設為與 $charName 的聊天背景嗎？';
  }

  @override
  String bg_changed_to(String cgDesc) {
    return '已將背景更換為「$cgDesc」';
  }

  @override
  String get confirm_change => '確定更換';

  @override
  String get empty_treasure_box => '百寶箱裡空空的...\n快去聊天尋找隱藏的專屬彩蛋吧！';

  @override
  String get unknown_story => '未知劇情';

  @override
  String get open_this_memory => '開啟這段回憶';

  @override
  String get open_exclusive_story => '開啟專屬劇情';

  @override
  String confirm_use_egg(String eggTitle) {
    return '確定要現在體驗「$eggTitle」嗎？\n\n(此道具為一次性消耗，使用後將自動進入劇情)';
  }

  @override
  String get wait_a_bit => '再等等';

  @override
  String guiding_into_story(String eggTitle) {
    return '正在引導進入...';
  }

  @override
  String get use_now => '立即使用';

  @override
  String playback_failed_status(String statusCode) {
    return '播放失敗，狀態碼：$statusCode';
  }

  @override
  String get playback_error => '播放發生錯誤';

  @override
  String get unknown_contact => '未知聯絡人';

  @override
  String call_memory_with(String charName) {
    return '與 $charName 的通話回憶';
  }

  @override
  String unlock_affection_requirement(int affection) {
    return '好感度$affection解鎖';
  }

  @override
  String get no_call_record => '這通電話似乎沒有留下對話紀錄...';

  @override
  String get me => '我';

  @override
  String get playing => '播放中...';

  @override
  String get listen => '聆聽';

  @override
  String get no_exclusive_voice => '這隻角色還沒有設定專屬聲音喔！';

  @override
  String get voice_download_success => '語音數據下載成功，準備直接播放...';

  @override
  String get onboarding_invitation => '— 拾光邀請函 —';

  @override
  String get onboarding_welcome => '歡迎來到戀戀拾光';

  @override
  String get onboarding_quote => '「所有的相遇，都是久別重逢。」';

  @override
  String get onboarding_gift_title => '獲得初見禮：50 朵花語';

  @override
  String get onboarding_gift_subtitle => '這些花朵將陪伴您開啟與他的故事';

  @override
  String get onboarding_start_button => '開啟您的時光旅程';

  @override
  String get onboarding_more_info => '了解更多關於拾光的故事';

  @override
  String get legal_agreement_prefix => '繼續即表示您同意本遊戲的';

  @override
  String get legal_terms_button => '服務條款';

  @override
  String get legal_and => ' 與 ';

  @override
  String get legal_privacy_button => '隱私權政策';

  @override
  String get call_memory_title => '通話回憶錄';

  @override
  String get please_login_first => '請先登入喔';

  @override
  String get no_call_memories => '目前還沒有保存的通話回憶\n最多只能保存10則收藏哦';

  @override
  String call_with_name(String name) {
    return '與 $name 的通話';
  }

  @override
  String call_duration(String time) {
    return '時長：$time';
  }

  @override
  String get delete_call_title => '銷毀通話紀錄';

  @override
  String delete_call_confirm(String name) {
    return '確定要秘密銷毀這段與 $name 的通話回憶嗎？\n(刪除後無法找回喔)';
  }

  @override
  String get keep_it => '先留著';

  @override
  String get confirm_delete => '確定銷毀';

  @override
  String get press_mic_to_speak => '請按下麥克風開始說話...';

  @override
  String get call_ended => '通話已結束';

  @override
  String character_thinking(String name) {
    return '（$name 正在思考...）';
  }

  @override
  String character_picking_up(String name) {
    return '（$name 正在接起電話...）';
  }

  @override
  String get call_interrupted_login => '（通話中斷）請先登入喔...';

  @override
  String get silence => '（沈默）';

  @override
  String get bad_signal => '（訊號不好...）';

  @override
  String get static_noise => '（沙沙聲）...聽不清楚...';

  @override
  String get type_message_hint => '輸入文字...';

  @override
  String get draft_saved_success => '草稿已安全儲存至秘密工作室！';

  @override
  String get draft_save_failed => '儲存失敗，請稍後再試';

  @override
  String get draft_save_title => '要儲存草稿嗎？';

  @override
  String get draft_save_content => '妳的心血還沒發布，要先存進秘密工作室嗎？';

  @override
  String get not_save => '不儲存';

  @override
  String get save_draft => '儲存草稿';

  @override
  String confirm_delete_char_content(String name) {
    return '你確定要刪除角色 \"$name\" 嗎？\n\n此動作無法復原！';
  }

  @override
  String get char_deleted => '角色已刪除';

  @override
  String get ok_button => '好的!';

  @override
  String get cannot_save_title => '無法儲存';

  @override
  String get cannot_save_content => '請填寫角色名稱並至少上傳一張頭像！';

  @override
  String get word_count_exceeded => '字數過多';

  @override
  String word_count_error_detail(String field, int limit) {
    return '「$field」已超過 $limit 字，請刪減後再儲存。';
  }

  @override
  String get content_missing => '內容缺失';

  @override
  String get content_missing_personality => '請填寫「詳細個性」！請至少寫 10 個字。';

  @override
  String get content_missing_bg => '「角色簡介」太短了！請至少寫 20 個字，交代一下背景。';

  @override
  String get content_missing_tone => '請設定「語氣與習慣」，不然容易OOC！';

  @override
  String get user_not_found => '錯誤：找不到使用者';

  @override
  String char_saved_success(String name, String action) {
    return '角色 \"$name\" 已$action！';
  }

  @override
  String save_error_detail(String error) {
    return '儲存失敗：$error';
  }

  @override
  String get easter_egg_add_title => '新增隱藏彩蛋';

  @override
  String get easter_egg_edit_title => '編輯彩蛋';

  @override
  String get keyword_label => '觸發關鍵字 (必填)';

  @override
  String get keyword_hint => '例如：去遊樂園、草莓蛋糕';

  @override
  String get egg_title_label => '彩蛋標題 (給玩家看)';

  @override
  String get egg_title_hint => '例如：週末的約會';

  @override
  String get egg_teaser_label => '簡短預告 (給玩家看)';

  @override
  String get egg_teaser_hint => '描述即將發生的事情開頭...';

  @override
  String get egg_scene_label => '強制場景切換 (選填)';

  @override
  String get egg_scene_hint => '例如：遊樂園、鬼屋';

  @override
  String get egg_prompt_label => '劇本指令';

  @override
  String get egg_prompt_hint => '如何演出這段劇情。\n(System:場景切換到遊樂園，角色看著(玩家名字)笑了...)';

  @override
  String get confirm_button => '確認';

  @override
  String get keyword_empty_error => '關鍵字不能為空';

  @override
  String get voice_custom_title => '訂製專屬聲線';

  @override
  String get voice_custom_hint => '例如：低沉霸總、溫柔奶狗...';

  @override
  String get voice_generate_start => '開始生成';

  @override
  String get voice_bind_first => '請先選擇並「綁定」一個專屬聲音喔！';

  @override
  String get voice_test_failed => '試聽失敗：請先點擊「就決定是你了！」正式綁定聲音後再微調喔！';

  @override
  String voice_name_default(String name) {
    return '$name 的專屬聲線';
  }

  @override
  String get voice_description_default => '這是「戀戀拾光」中為專屬角色打造的獨一無二聲線，由玩家親自挑選生成。';

  @override
  String get voice_bind_failed => '綁定聲音失敗，請檢查 API 額度或網路狀態';

  @override
  String voice_bind_success(String name) {
    return '\"$name\" 的靈魂聲線已正式綁定！';
  }

  @override
  String get voice_bind_success_draft => '聲線綁定成功！現在可以拉動滑桿測試情緒囉！';

  @override
  String sync_failed(String error) {
    return '同步失敗，請檢查網路：$error';
  }

  @override
  String edit_character_title(String name) {
    return '編輯 $name';
  }

  @override
  String get test_mode_tooltip => '測試 ';

  @override
  String get test_mode_notice => '測試模式將依照各模式原價扣點，且不計入正式回憶喔！';

  @override
  String get delete_character_tooltip => '刪除角色';

  @override
  String get tab_basic_story => '基本與劇情';

  @override
  String get tab_voice => '專屬語音';

  @override
  String get tab_relationship => '社交關係';

  @override
  String get save_changes_button => '儲存變更';

  @override
  String get section_basic_info => '基礎資料';

  @override
  String get hint_occupation => '支援多重身分，請用斜線或逗號分隔 (例如：學生/駭客)';

  @override
  String get hint_appearance => '例如：銀色長髮，琥珀色眼睛，總是穿著白袍...';

  @override
  String get section_story_identity => '劇情與你的身分';

  @override
  String get story_identity_desc => '定義故事開場與「你」在這個存檔裡的特殊設定';

  @override
  String get advanced_writing_tips_title => '進階寫作技巧：\n';

  @override
  String get advanced_writing_tips_1 => '在故事或台詞中輸入 ';

  @override
  String get advanced_writing_tips_2 => '(玩家名字)';

  @override
  String get advanced_writing_tips_3 => '，系統在遊玩時會自動替換成玩家的真實暱稱喔！\n';

  @override
  String get advanced_writing_tips_4 => '範例：「';

  @override
  String get advanced_writing_tips_5 => '(玩家名字)';

  @override
  String get advanced_writing_tips_6 => '，妳怎麼這麼晚才來？」';

  @override
  String get background_label => '角色背景與世界觀 ';

  @override
  String get background_hint =>
      '描述他的過去、所處的世界觀（如：現代都市、ABO、末世）。例如：這是一個喪屍橫行的世界，他是保護你的特種兵...';

  @override
  String get story_summary_label => '一句話故事簡介 ';

  @override
  String get story_initial_label => '初始相遇故事 ';

  @override
  String get story_initial_hint => '例如：妳推開門，看見他坐在窗邊。他轉過頭說：「(玩家名字)，過來。」...';

  @override
  String get first_line_label => '角色的第一句話';

  @override
  String get first_line_hint => '例如：(玩家名字)，妳終於來了。';

  @override
  String get section_personality_evo => '個性與好感度演變';

  @override
  String get detailed_personality_label => '詳細個性 ';

  @override
  String get detailed_personality_hint => '描述他的核心性格。例如：傲嬌，嘴硬心軟。對外人冷漠，只對玩家展露笑容。';

  @override
  String get affection_evo_desc => 'AI 將根據以下設定判斷何時增加好感度：';

  @override
  String get stage_1_label => '階段一：陌生/警戒 (Lv1)';

  @override
  String get stage_1_hint => '剛認識時的反應。觸發好感條件(例如:禮貌、不探聽隱私)。';

  @override
  String get stage_2_label => '階段二：熟悉/朋友 (Lv2)';

  @override
  String get stage_2_hint => '熟了之後的變化。觸發好感條件(例如:分享甜食、聊貓的話題)。';

  @override
  String get stage_3_label => '階段三：親密/戀人 (Lv3)';

  @override
  String get stage_3_hint => '完全淪陷後的反應。會吃醋?還是會生悶氣?';

  @override
  String get social_interaction_label => '社交與環境互動';

  @override
  String get social_interaction_hint => '例如:如何對待路人？遇到討厭的東西(雷點)會怎麼炸毛？';

  @override
  String get section_habits => '喜好與習慣';

  @override
  String get tone_hint_detail => '必填。例如：說話簡短，喜歡反問。口頭禪是「笨蛋」。禁止使用翻譯腔。';

  @override
  String get dialogue_example_hint => '玩家：我好累。\n角色：(摸頭) 乖，快去休息。';

  @override
  String get section_easter_eggs => '隱藏彩蛋與特殊劇情';

  @override
  String get no_easter_eggs => '尚未設定彩蛋，點擊下方按鈕新增';

  @override
  String get no_scene_change => '不切換場景';

  @override
  String get add_easter_egg_button => '新增隱藏彩蛋';

  @override
  String get other_extra_info => '其他補充資訊';

  @override
  String get visibility_label => '角色可見度';

  @override
  String get visibility_public => '公開';

  @override
  String get visibility_private => '私人';

  @override
  String get section_voice_gen => '他專屬聲線生成';

  @override
  String get voice_gen_desc =>
      '輸入提示詞，讓他有全世界獨一無二的專屬聲音！\n（貼心提醒：生成後若不滿意，隨時都能重新訂製喔！）';

  @override
  String get voice_generating_status => '正在調配聲線中...';

  @override
  String get voice_select_prompt => '幫你捏好了三種聲線，請挑選：';

  @override
  String voice_sample_name(int index) {
    return '聲線樣本 $index';
  }

  @override
  String get voice_sample_desc => '點擊卡片選擇，點擊右側試聽';

  @override
  String get voice_preparing => '聲音還在準備中...';

  @override
  String get voice_retry => '放棄並重試';

  @override
  String get voice_confirm_selection => '就決定是你了！';

  @override
  String get voice_bind_success_banner => '已成功綁定專屬聲音！';

  @override
  String get voice_remake => '重製聲線';

  @override
  String get voice_btn_generating => '正在生成中，請稍候...';

  @override
  String get voice_btn_generate => '輸入提示詞，生成專屬聲音';

  @override
  String get voice_advanced_tuning => '進階：微調說話情緒 ';

  @override
  String get voice_stability_low => '野性/氣音';

  @override
  String voice_stability_value(String value) {
    return '理智度: $value';
  }

  @override
  String get voice_stability_high => '平穩/冷靜';

  @override
  String get voice_style_low => '冷淡/壓抑';

  @override
  String voice_style_value(String value) {
    return '戲劇表現: $value';
  }

  @override
  String get voice_style_high => '浮誇/深情';

  @override
  String get voice_test_btn_testing => '正在套用情緒...';

  @override
  String get voice_test_btn => '試聽目前情緒';

  @override
  String get section_social_circle => '他的社交圈';

  @override
  String get social_circle_desc =>
      '設定他對其他角色的看法。當玩家在聊天中提到對方時，他就會根據這裡的設定做出反應（例如：吃醋、生氣）。';

  @override
  String get social_no_drama => '目前還沒有與其他男神的過節...';

  @override
  String social_target(String name) {
    return '對象：$name';
  }

  @override
  String social_attitude(String attitude) {
    return '看法：$attitude';
  }

  @override
  String social_edit_title(String name) {
    return '編輯對 $name 的看法';
  }

  @override
  String get social_attitude_label => '他的看法 / 態度';

  @override
  String get social_attitude_hint => '例如：覺得對方很囉嗦，但其實很依賴他...';

  @override
  String get social_save_changes => '儲存修改';

  @override
  String get social_add_title => '新增角色關係';

  @override
  String get social_select_target => '選擇對象';

  @override
  String get social_thoughts_label => '他對這個人的看法...';

  @override
  String get social_thoughts_hint => '例如：那鋼琴家太吵了...';

  @override
  String get social_add_confirm => '確認新增';

  @override
  String get gallery_load_failed => '圖片載入失敗 \n請確認網路正常。';

  @override
  String gallery_affection_req(int level) {
    return '好感 $level';
  }

  @override
  String get gallery_upload_limit => '最多只能上傳10張圖片';

  @override
  String get gallery_photo_setup => '設定照片解鎖條件';

  @override
  String get gallery_photo_desc_label => '這張照片是什麼？';

  @override
  String get gallery_photo_desc_hint => '例如：睡衣照、約會照';

  @override
  String get gallery_photo_req_label => '需要多少好感度解鎖？';

  @override
  String get gallery_photo_req_hint => '輸入數字，0代表免費';

  @override
  String get gallery_cancel_upload => '取消上傳';

  @override
  String get gallery_confirm_add => '確認新增';

  @override
  String get default_photo_desc => '專屬照片';

  @override
  String get draft_photo_desc => '草稿照片';

  @override
  String get loading_text => '讀取中...';

  @override
  String get default_unnamed_character => '未命名角色';

  @override
  String elevenlabs_error(String code) {
    return 'ElevenLabs 錯誤：$code';
  }

  @override
  String get voice_sample_script =>
      '（清了清嗓子）你好。這是一段專屬於我的聲音測試。在接下來的日子裡，我會在這裡陪著你。不管是開心的時候，還是難過的時候，你都可以跟我分享。這樣說話的節奏和音色，你聽起來還習慣嗎？如果覺得不錯的話，我們就把這個聲音定下來，做為我以後和你聊天的專屬聲線吧。期待我們未來的每一天。';

  @override
  String get voice_test_script => '你到底知不知道，每次看著你的時候，我心裡在想些什麼？……真是拿你沒辦法。';

  @override
  String get field_background => '角色簡介';

  @override
  String get field_tone => '語氣與習慣';

  @override
  String get field_initial_story => '初始故事';

  @override
  String get update_action => '更新';

  @override
  String get default_new_player => '新玩家';

  @override
  String get translating_status => '翻譯中...';

  @override
  String get translate_profile_btn => '翻譯檔案內容';

  @override
  String translate_failed(String error) {
    return '翻譯失敗: $error';
  }

  @override
  String get like_own_char_warning => '不能按自己創造的角色讚喔！';

  @override
  String get like_success_msg => '已送出喜歡！創作者會很開心的';

  @override
  String get unlike_success_msg => '已收回喜歡';

  @override
  String get like_label => '喜歡';

  @override
  String get dislike_label => '不喜歡';

  @override
  String get block_char => '封鎖此角色';

  @override
  String get char_blocked_msg => '已封鎖此角色。';

  @override
  String get dislike_dialog_title => '不太喜歡這個角色？';

  @override
  String get dislike_dialog_subtitle => '請偷偷告訴我們原因，官方會進行審核與把關：';

  @override
  String get dislike_hint => '設定太無聊、圖片不適合...';

  @override
  String get dislike_thanks => '感謝您的回饋！官方已收到您的悄悄話。';

  @override
  String get dislike_submit => '悄悄送出';

  @override
  String get report_title => '檢舉留言';

  @override
  String get report_subtitle => '請選擇檢舉原因：\n檢舉後我們將會盡快審核內容。';

  @override
  String get report_opt_1 => '色情或血腥暴力內容';

  @override
  String get report_opt_2 => '詆毀、侮辱或攻擊角色';

  @override
  String get report_opt_3 => '仇恨言論或人身攻擊';

  @override
  String get report_opt_4 => '垃圾訊息或廣告詐騙';

  @override
  String get report_opt_5 => '其他不當內容';

  @override
  String get report_confirm => '確定檢舉';

  @override
  String get report_success => '檢舉成功，已收到通知！將會盡快審核內容 ';

  @override
  String get report_failed => '檢舉失敗，請檢查網路連線。';

  @override
  String get lore_delete_title => '警告：消除記憶';

  @override
  String get lore_delete_content => '這段記憶一旦刪除就徹底消失囉，確定要狠心抹除它嗎？';

  @override
  String get lore_delete_cancel => '手滑了';

  @override
  String get lore_delete_confirm => '確定抹除';

  @override
  String get lore_delete_success => '記憶碎片已徹底消除。';

  @override
  String get lore_add_title => '撰寫新記憶 ';

  @override
  String get lore_edit_title => '編輯記憶碎片 ';

  @override
  String get lore_title_label => '記憶標題';

  @override
  String get lore_title_hint => '例如：第一次相遇的雨天';

  @override
  String get lore_teaser_label => '摘要 / 引言';

  @override
  String get lore_teaser_hint => '顯示在卡片上的簡短描述...';

  @override
  String get lore_content_label => '完整記憶內容';

  @override
  String get lore_content_hint => '寫下這段詳細的故事或設定...';

  @override
  String get lore_lock_label => '封印這段記憶';

  @override
  String get lore_lock_desc => '打勾後，只有創作者自己看得到，玩家無法觀看';

  @override
  String get lore_empty_error => '標題和內容不能是空的喔！';

  @override
  String get lore_add_success => '新記憶已成功封存！';

  @override
  String get lore_publish => '發布記憶';

  @override
  String get lore_save_edit => '儲存修改';

  @override
  String lore_write_first(Object pronoun) {
    return '快來為$pronoun寫下第一段過往吧！';
  }

  @override
  String lore_waiting(Object pronoun) {
    return '期待與$pronoun的故事...';
  }

  @override
  String get lore_sealed_msg => '這段記憶已被封印，目前無法查看。';

  @override
  String get lore_not_open_msg => '這段記憶尚未對外開放喔...';

  @override
  String get lore_unnamed => '未命名碎片';

  @override
  String get lore_add_btn_limit => '撰寫新的記憶碎片 (上限 10 則)';

  @override
  String get lore_collapse => '收起信件';

  @override
  String get echo_delete_title => '刪除留言';

  @override
  String get echo_delete_content => '確定要刪除這則時空迴音嗎？\n刪除後就再也找不回來囉！';

  @override
  String get echo_keep => '保留';

  @override
  String get echo_clear_success => '時空迴音已清除';

  @override
  String get echo_energy_full_title => '宇宙能量已達上限';

  @override
  String get echo_energy_full_content =>
      '妳的時空能量已達上限 (最多 3 則)，請先刪除妳舊的時空經歷，才能開啟新的宇宙紀錄喔！';

  @override
  String get echo_write_title => '留下妳的時空迴音';

  @override
  String get echo_write_subtitle => '寫下妳在這裡的經歷或心動語錄吧！';

  @override
  String get echo_hint => '「就算世界末日，我也會優先確保妳的呼吸...」';

  @override
  String get echo_theme_label => '選擇便條貼邊框：';

  @override
  String get theme_butterfly => '蝴蝶';

  @override
  String get theme_sprout => '小草';

  @override
  String get theme_star => '星空';

  @override
  String get theme_planet => '星球';

  @override
  String get echo_publish_btn => '發布時空紀錄';

  @override
  String get echo_wall_title => '時空迴音牆';

  @override
  String get echo_leave_memory => '留下經歷';

  @override
  String get echo_empty_msg => '還沒有時空旅人留下紀錄...\n妳要成為第一個嗎？';

  @override
  String get creator_label => '創作者';

  @override
  String get follow_btn => '關注';

  @override
  String get followed_btn => '已關注';

  @override
  String get follow_own_warning => '創作者不能關注自己哦!';

  @override
  String follow_success_msg(String playerName, String creatorName) {
    return '$playerName 關注了 $creatorName！';
  }

  @override
  String get mailbox_follow_title => '獲得新的守護者';

  @override
  String mailbox_follow_body(String playerName) {
    return '$playerName 剛剛關注了妳！';
  }

  @override
  String get tab_private_profile => '私密檔案';

  @override
  String get tab_memory_fragments => '記憶碎片';

  @override
  String get tab_time_echoes => '時空迴音';

  @override
  String get chat_free_btn => '閒聊(免費)';

  @override
  String get start_story_btn => '開始劇情';

  @override
  String get default_chat_initial => '找我有事嗎？';

  @override
  String get gallery_title => '專屬通話背景';

  @override
  String gallery_current_affection(String value) {
    return '目前好感度: $value';
  }

  @override
  String get gallery_empty => '相簿裡還沒有照片喔';

  @override
  String gallery_unlocked_msg(String desc) {
    return '已將背景設為「$desc」！';
  }

  @override
  String gallery_lock_msg(String value) {
    return '好感度達到 $value 即可解鎖喔！';
  }

  @override
  String get gallery_reset_bg => '已恢復預設通話背景';

  @override
  String get background_story_title => '初始相遇故事';

  @override
  String get background_story_empty => '這個角色很神秘，還沒有初始相遇故事...';

  @override
  String followed_creator_msg(String creatorName) {
    return '已關注 $creatorName';
  }

  @override
  String get mailbox_title => '專屬信箱';

  @override
  String get mailbox_empty => '信箱空空的，快去發佈動態吸引他吧！';

  @override
  String get new_notification => '新通知';

  @override
  String get default_he => '他';

  @override
  String affection_upgrade_title(String charName) {
    return '$charName 對妳的好感度提升了！';
  }

  @override
  String get flower_reward => '獲得 5 點花花';

  @override
  String get affection_quote_lv5 =>
      '「沒想到...妳對我來說，已經變得這麼重要了。重要到...我無法想像沒有妳的世界。」';

  @override
  String get affection_quote_lv4 => '「這輩子最幸運的事，大概就是在那天，回頭看見了妳。」';

  @override
  String get affection_quote_lv3 => '「最近...我發現自己發呆的時間變多了，而且腦袋裡全都是妳。」';

  @override
  String get affection_quote_lv2 => '「既然是妳的邀約，那我稍微空出點時間，也不是不行。」';

  @override
  String get affection_quote_lv1 => '「最近常看到妳，感覺...並不討厭這種見面的頻率。」';

  @override
  String get affection_quote_lv0 => '「原來妳也在這裡，這算是一種奇妙的緣分嗎？」';

  @override
  String get lore_edit_success => '記憶碎片已成功更新！';

  @override
  String get delete_failed_network => '刪除失敗，請檢查網路或權限。';

  @override
  String get ai_chat_language => '繁體中文';

  @override
  String get ai_chat_language_code => 'zh-TW';

  @override
  String get chat_home_title => '訊息';

  @override
  String get call_memory_tooltip => '通話回憶';

  @override
  String get login_to_view_chat => '請先登入以查看聊天紀錄';

  @override
  String load_chat_failed(String error) {
    return '讀取聊天列表失敗: $error';
  }

  @override
  String get chat_list_empty => '聊天室空空的...';

  @override
  String get go_to_encounter => '去「邂逅」找個人聊聊吧！';

  @override
  String confirm_delete_chat(String charName) {
    return '確定要刪除與 $charName 的對話嗎？';
  }

  @override
  String affection_score_short(String score) {
    return '好感 $score';
  }

  @override
  String get character_not_found => '無法讀取角色資料，該角色可能已被刪除。';

  @override
  String get preparing_chat_room => '正在為您準備專屬聊天室...';

  @override
  String get rename_chat_title => '為這段記憶命名';

  @override
  String get rename_chat_hint => '例如：(程聿)改成(離婚倒數中)';

  @override
  String get save_tag_btn => '儲存標籤';

  @override
  String get room_name_updated => '房間名稱已更新！';

  @override
  String update_failed(String error) {
    return '更新失敗: $error';
  }

  @override
  String get chat_mode_daily => '日常';

  @override
  String get chat_mode_story => '劇情';

  @override
  String get chat_mode_immersive => '沉浸';

  @override
  String get chat_mode_gemini => '閒聊';

  @override
  String get lang_zh => '繁體中文';

  @override
  String get lang_ja => '日本語';

  @override
  String get lang_ko => '한국어';

  @override
  String get lang_en => 'English';

  @override
  String get lang_vi => 'Tiếng Việt';

  @override
  String get chat_load_char_failed => '找不到角色資料，請返回重試或檢查網路。';

  @override
  String get chat_jump_success => '已跳轉至該段回憶';

  @override
  String get chat_create_room_failed => '連線似乎有點不穩，建立聊天室失敗，請再試一次。';

  @override
  String get chat_secret_file_title => '機密檔案';

  @override
  String get chat_secret_file_desc => '該角色的靈魂檔案已被封存或轉為私人權限，暫時無法查看詳細資料。';

  @override
  String get chat_understood => '了解';

  @override
  String chat_egg_unlocked(String title) {
    return '獲得新回憶：$title';
  }

  @override
  String get chat_egg_saved => '已自動收錄至專屬背包';

  @override
  String get chat_points_not_enough_title => '花花不足';

  @override
  String get chat_points_not_enough_desc => '你的花朵不夠了!請先前往商店補充。';

  @override
  String chat_call_confirm_title(String name) {
    return '要打給 $name 嗎？';
  }

  @override
  String get chat_call_rule_1 => '每次通話都會扣除 20 點花花';

  @override
  String get chat_call_rule_2 => '通話時間為一分鐘，若不方便說話可以透過文字傳達';

  @override
  String get chat_call_rule_3 => '建議配戴耳機，更能聽清楚他的聲音';

  @override
  String get chat_call_btn_cancel => '先不要';

  @override
  String get chat_call_pref_title => '設定您的通話偏好';

  @override
  String get chat_call_lang_select => '選擇通話語言';

  @override
  String get chat_call_save_memory => '保存本次通話回憶';

  @override
  String get chat_call_save_memory_desc => '通話結束後可重複回聽';

  @override
  String get chat_call_btn_start => '開始通話';

  @override
  String chat_points_shortage(String points) {
    return '花花點數不夠喔！目前有 $points 點';
  }

  @override
  String get chat_room_not_ready => '聊天室尚未準備好，請重新進入。';

  @override
  String get chat_stop_generating_msg => '已停止回覆，點數並沒有扣除';

  @override
  String get chat_heartbeat_up => '他心跳加速了...';

  @override
  String get chat_heartbeat_down => '他眼神變冷了...';

  @override
  String get chat_msg_copy => '複製內容';

  @override
  String get chat_msg_copied => '已複製到剪貼簿！';

  @override
  String get chat_msg_report => '舉報該對話框';

  @override
  String get chat_msg_suggest => '給建議';

  @override
  String get chat_report_title => '舉報此對話';

  @override
  String get chat_report_lang => '出現外文';

  @override
  String get chat_report_inapp => '回覆不恰當';

  @override
  String get chat_report_context => '上下文沒有連接';

  @override
  String get chat_report_other => '其他原因';

  @override
  String get chat_report_hint => '請描述您遇到的問題...';

  @override
  String get chat_report_submit => '送出';

  @override
  String get chat_report_success => ' 舉報已送出，我們會盡快調整';

  @override
  String get chat_suggest_title => '給予建議';

  @override
  String get chat_suggest_hint => '請寫下您的寶貴意見...';

  @override
  String get chat_suggest_success => '感謝您的建議，我們會盡快處理';

  @override
  String get chat_del_warn => '訊息刪除後將無法復原。';

  @override
  String get chat_reset_title => '重置記憶';

  @override
  String get chat_reset_desc =>
      '請選擇重置的程度：\n\n1. 【僅對話】：清除對話紀錄，但保留好感度。\n2. 【完全重置】：一切歸零，像初次見面一樣。';

  @override
  String get chat_reset_only_chat => '僅對話紀錄';

  @override
  String get chat_reset_full => '完全重置';

  @override
  String get chat_reset_full_msg => '一切已回歸最初，他不再記得妳了...';

  @override
  String get chat_reset_chat_msg => '對話已清空，但他對妳的愛意依然存在。';

  @override
  String get chat_edit_ai_hint => '編輯他的回覆...';

  @override
  String get chat_edit_user_hint => '請輸入新的內容...';

  @override
  String chat_no_voice_msg(String name) {
    return '目前還沒有 $name 的聲音...';
  }

  @override
  String get chat_poke_btn => '戳一下';

  @override
  String get chat_poke_success => '已幫妳戳戳創作者囉！請期待他的聲音上線～';

  @override
  String chat_gift_points_needed(String cost) {
    return '花花點數不夠喔！需要 $cost 點';
  }

  @override
  String get chat_levelup_soulmate => '命定之人';

  @override
  String get chat_levelup_normal => '關係晉升！';

  @override
  String get chat_levelup_btn_soulmate => '刻入靈魂';

  @override
  String get chat_levelup_btn_normal => '心動收下';

  @override
  String get chat_loc_title => '傳送虛擬定位';

  @override
  String get chat_loc_custom_btn => '發送自訂定位';

  @override
  String get chat_loc_hint => '輸入其他地點... (例如：在你心裡)';

  @override
  String get chat_loc_1 => '在你家樓下';

  @override
  String get chat_loc_2 => '在學校';

  @override
  String get chat_loc_3 => '在剛才路過的咖啡廳';

  @override
  String get chat_loc_4 => '在便利商店';

  @override
  String get chat_interact_title => '想對他做什麼呢？';

  @override
  String get chat_interact_action => '戳一戳與小動作';

  @override
  String get chat_interact_gift => '送他小禮物 (消耗花花 )';

  @override
  String get chat_action_poke => '戳戳臉頰';

  @override
  String get chat_action_hug => '討抱抱';

  @override
  String get chat_action_hand => '偷偷牽手';

  @override
  String get chat_dice_btn => '擲骰子';

  @override
  String get chat_loading_failed => '讀取回憶失敗，請返回重試。';

  @override
  String get chat_test_mode_msg => '測試模式已開啟，隨便聊聊吧！(對話不會存檔喔)';

  @override
  String get chat_empty_msg => '與他開始一段心動的旅程吧!';

  @override
  String get chat_ai_typing => '對方正在回覆...';

  @override
  String get chat_input_hint_default => '想對他說什麼...';

  @override
  String get chat_typing_indicator => '正在輸入中...';

  @override
  String get chat_menu_search => '搜尋對話';

  @override
  String get chat_menu_gallery => '專屬回憶與背景';

  @override
  String get chat_menu_aboutme => '與我相關';

  @override
  String get chat_menu_memo => '給他的備忘錄';

  @override
  String get chat_menu_period => '生理期追蹤';

  @override
  String get chat_menu_reset => '重置記憶';

  @override
  String get chat_search_hint => '想回味哪一段甜蜜對話呢？';

  @override
  String get chat_search_empty => '找不到這段回憶喔';

  @override
  String get chat_search_you => '妳說的';

  @override
  String get chat_search_him => '他說的';

  @override
  String get chat_tool_backpack => '背包';

  @override
  String get chat_tool_story => '劇情摘要';

  @override
  String get chat_tool_photo => '照片';

  @override
  String get chat_tool_record => '錄音';

  @override
  String get chat_tool_profile => '拾光檔案';

  @override
  String get chat_tool_interact => '互動玩法';

  @override
  String get chat_record_recording => '錄音中...';

  @override
  String get chat_record_start => '點擊麥克風開始錄音';

  @override
  String get chat_record_done => '錄音完成';

  @override
  String get chat_mode_daily_desc => '輕鬆愉快的日常閒聊，就像朋友一樣!。';

  @override
  String get chat_mode_story_desc => '小說般的劇情推進。';

  @override
  String get chat_mode_immersive_desc => '極致的感官體驗，無拘無束的深層互動。';

  @override
  String get chat_switch_mode_title => '切換聊天模式';

  @override
  String get chat_voice_call => '語音通話';

  @override
  String chat_sys_gift(String playerName, String giftName) {
    return '【系統事件】$playerName送出了一個【$giftName】。';
  }

  @override
  String get rel_title_soulmate => '靈魂伴侶/深愛';

  @override
  String get rel_title_lover => '熱戀期/專屬男友';

  @override
  String get rel_title_ambiguous => '曖昧期/互相試探';

  @override
  String get rel_title_friend => '普通朋友/好感萌芽';

  @override
  String get rel_title_acquaintance => '點頭之交/稍微眼熟';

  @override
  String get rel_title_stranger => '陌生/初識';

  @override
  String get rel_title_tense => '關係緊張/心生厭煩';

  @override
  String get rel_title_avoiding => '形同陌路/刻意躲避';

  @override
  String get rel_title_hostile => '極度厭惡/冰冷敵意';

  @override
  String get rel_title_nemesis => '不共戴天/永不相見';

  @override
  String get rel_msg_soulmate => '「沒想到...妳對我來說，已經變得這麼重要了。重要到...我無法想像沒有妳的世界。」';

  @override
  String get rel_msg_lover => '「這輩子最幸運的事，大概就是在那天，回頭看見了妳。」';

  @override
  String get rel_msg_ambiguous => '「最近...我發現自己發呆的時間變多了，而且腦袋裡全都是妳。」';

  @override
  String get rel_msg_friend => '「既然是妳的邀約，那我稍微空出點時間，也不是不行。」';

  @override
  String get rel_msg_acquaintance => '「最近常看到妳，感覺...並不討厭這種見面的頻率。」';

  @override
  String get rel_msg_stranger => '「原來妳也在這裡，這算是一種奇妙的緣分嗎？」';

  @override
  String chat_edit_char_count(String count) {
    return '$count 字';
  }

  @override
  String get chat_mysterious_player => '神秘玩家';

  @override
  String chat_poke_message(String playerName, String characterName) {
    return '玩家 $playerName 期待著聽見 $characterName 的聲音，快去生成吧！';
  }

  @override
  String get gift_heart => '愛心';

  @override
  String get gift_flower => '花花';

  @override
  String get gift_sun => '太陽';

  @override
  String get gift_confetti => '拉炮';

  @override
  String get gift_coffee => '咖啡';

  @override
  String get gift_cake => '蛋糕';

  @override
  String get chat_action_poke_prompt => '（玩家突然伸出手，調皮地戳了戳你的臉頰）';

  @override
  String get chat_action_hug_prompt => '（玩家委屈巴巴地張開雙手，想要一個溫暖的抱抱）';

  @override
  String get chat_action_hand_prompt => '（玩家在桌子底下，悄悄握住了你的手）';

  @override
  String get chat_menu_send_location => '發送虛擬定位';

  @override
  String get weekday_mon => '(一)';

  @override
  String get weekday_tue => '(二)';

  @override
  String get weekday_wed => '(三)';

  @override
  String get weekday_thu => '(四)';

  @override
  String get weekday_fri => '(五)';

  @override
  String get weekday_sat => '(六)';

  @override
  String get weekday_sun => '(日)';

  @override
  String chat_egg_unlocked_dynamic(String memoryName) {
    return '獲得新回憶：$memoryName';
  }

  @override
  String get chat_egg_saved_his_backpack => '已自動收錄至他的專屬背包';

  @override
  String get chat_profile_updated_msg => '拾光檔案已更新！他會記住妳的最新設定喔';

  @override
  String get comment_loading_author => '讀取中...';

  @override
  String comment_post_failed(String error) {
    return '留言失敗，請檢查網路連線：$error';
  }

  @override
  String get comment_delete_confirm_desc => '您確定要永久刪除這則留言嗎？';

  @override
  String get comment_delete_failed => '刪除失敗，請檢查網路連線';

  @override
  String get comment_identity_title => '選擇留言身分';

  @override
  String get comment_identity_myself => '我本人';

  @override
  String get comment_report_title => '確認檢舉';

  @override
  String get comment_report_rules_title => '留言檢舉規範';

  @override
  String get comment_report_rules_desc =>
      '1初犯：系統警告並記錄一次違規。\n二犯：禁止留言 1 天。\n累犯：禁用檢舉功能 14 天，並降低留言能見度。\n\n嚴重惡意者：\n禁止與角色互動 1 天，ID 將公告於公佈欄 3 天（期間禁止更改 ID）。\n\n 檢舉送出後，最終審核結果將透過【遊戲內信箱】單獨發送給您。\n請互相尊重，理性檢舉。';

  @override
  String get comment_report_understood => '我已了解';

  @override
  String get comment_report_confirm_desc => '您確定要檢舉這則留言嗎？\n惡意檢舉可能會受到懲罰。';

  @override
  String get comment_report_submit_btn => '確定檢舉';

  @override
  String get comment_report_success => '感謝您的檢舉，我們會盡快核實！';

  @override
  String get comment_report_failed => '檢舉送出失敗，請稍後再試。';

  @override
  String get comment_option_delete => '刪除留言';

  @override
  String get comment_option_report => '檢舉留言';

  @override
  String comment_time_days_ago(String days) {
    return '$days天前';
  }

  @override
  String comment_time_hours_ago(String hours) {
    return '$hours小時前';
  }

  @override
  String comment_time_mins_ago(String mins) {
    return '$mins分鐘前';
  }

  @override
  String get comment_time_just_now => '剛剛';

  @override
  String get comment_sheet_title => '留言';

  @override
  String get comment_empty_state => '還沒有人留言，快來搶頭香！';

  @override
  String get comment_reply_btn => '回覆';

  @override
  String comment_replying_to(String name) {
    return '正在回覆 @$name';
  }

  @override
  String comment_input_hint(String name) {
    return '以 $name 的身分留言...';
  }

  @override
  String char_story_expect(String pronoun) {
    return '期待與$pronoun的故事...';
  }

  @override
  String get common_update_failed => '更新失敗，請檢查網路';

  @override
  String get char_edit_fragment => '編輯碎片';

  @override
  String char_dislikes(String dislikes) {
    return '討厭：$dislikes';
  }

  @override
  String char_likes(String likes) {
    return '喜歡：$likes';
  }

  @override
  String char_age_occupation(String age, String job) {
    return '$age歲 | $job';
  }

  @override
  String get common_got_it => '我知道了';

  @override
  String get common_add_failed => '新增失敗，請檢查網路';

  @override
  String common_delete_failed_with_err(String error) {
    return '刪除失敗，請檢查網路狀態：$error';
  }

  @override
  String get char_exclusive_guardian => '專屬守護';

  @override
  String mailbox_like_body(String playerName, String charName) {
    return '$playerName 喜歡了 $charName！';
  }

  @override
  String chat_translation_prefix(String content) {
    return '【譯】$content (這是翻譯後的感性內容)';
  }

  @override
  String get player_default_nickname => '旅人';

  @override
  String get moment_create_title => '發布新動態';

  @override
  String get moment_create_post_btn => '發布';

  @override
  String get moment_create_hint => '分享新鮮事...';

  @override
  String get moment_create_error_empty => '文字和圖片至少需要一項喔！';

  @override
  String get moment_create_error_failed => '發布失敗，請稍後再試';

  @override
  String get moment_create_visibility_public => '公開 (所有人可見)';

  @override
  String get moment_create_visibility_private => '私密 (僅好友可見)';

  @override
  String chat_player_sent_location(String location) {
    return '(玩家發送了定位：$location)';
  }

  @override
  String get chat_you => '妳';

  @override
  String get chat_opponent => '對手';

  @override
  String chat_dice_duel_result(String name) {
    return '【系統事件】與$name擲骰子對決！結果出來了...';
  }

  @override
  String get chat_loading_status => '正在讀取中...';

  @override
  String chat_error_load_msg(String error) {
    return '讀取訊息失敗: $error';
  }

  @override
  String get chat_voice_msg_label => '語音訊息';

  @override
  String chat_special_story_trigger(String title) {
    return '【開啟特殊劇情：$title】';
  }

  @override
  String common_edit_failed(String error) {
    return '編輯失敗: $error';
  }

  @override
  String common_reset_failed(String error) {
    return '重置失敗: $error';
  }

  @override
  String get chat_default_greeting => '你好...';

  @override
  String get chat_memory_cleared => '記憶已徹底清空';

  @override
  String get chat_history_reset => '對話已重置';

  @override
  String chat_profile_full(String name, String identity, String birthday,
      String height, String appearance, String job, String intro) {
    return '【 專屬拾光檔案 - $name 】\n━━━━━━━━━━━━━━━━━━\n姓名：$identity\n生日：$birthday\n身高：$height\n外貌：$appearance\n職業：$job\n\n【 關於她的靈魂碎片 】\n$intro\n━━━━━━━━━━━━━━━━━━';
  }

  @override
  String chat_profile_locked(String nickname, String birthday) {
    return '【 專屬拾光檔案 】\n━━━━━━━━━━━━━━━━━━\n姓名：$nickname\n生日：$birthday\n\n其他人設資料尚未解鎖...\n(填寫完整檔案，讓他在平行時空更了解妳吧！)\n━━━━━━━━━━━━━━━━━━';
  }

  @override
  String get profile_unnamed_file => '未命名檔案';

  @override
  String get chat_default_player_name => '玩家';

  @override
  String get error_system_confusion => '系統出現小混亂，請再試一次。';

  @override
  String get error_msg_send_failed => '訊息傳送失敗，請再試一次。';

  @override
  String get error_system_busy => '系統繁忙，請稍後再試。';

  @override
  String get error_network_unavailable => '目前暫時無法連線，請重試。';

  @override
  String chat_call_ended(String name, String time) {
    return '通話結束，與 $name 通話了 $time';
  }

  @override
  String chat_exclusive_story(String title) {
    return '專屬劇情：$title';
  }

  @override
  String chat_teaser_exclusive(String name) {
    return '這是一段專屬於妳和 $name 的隱藏回憶...';
  }

  @override
  String chat_teaser_keyword(String keyword) {
    return '一段關於「$keyword」的專屬回憶已悄悄解鎖...';
  }

  @override
  String chat_hidden_event_trigger(String title, String scene) {
    return '【隱藏事件觸發：$title】\n$scene';
  }

  @override
  String get chat_first_line_fallback => '……（他靜靜地看著妳，似乎在等妳先開口）';

  @override
  String get chat_new_room_created => '新的聊天室已建立';

  @override
  String portfolio_title(String nickname) {
    return '$nickname的作品集';
  }

  @override
  String get enter_secret_studio => '進入我的秘密工作室';

  @override
  String get no_public_character_mine => '妳還沒有發布任何公開角色喔！\n快去工作室創作吧';

  @override
  String get no_public_character_other => '這位創作者還沒有發布角色喔...';

  @override
  String get delete_draft_title => '刪除草稿';

  @override
  String get confirm_delete_draft_msg => '確定要刪除這個未完成的角色嗎？\n(刪除後無法復原喔)';

  @override
  String get draft_cleared_success => '草稿已清理完畢';

  @override
  String get login_required_for_studio => '請先登入才能進入工作室喔！';

  @override
  String get my_secret_studio_title => '我的秘密工作室';

  @override
  String get create_new_character_btn => '創造新角色';

  @override
  String get unnamed_draft => '未命名草稿';

  @override
  String get click_to_edit_story => '點擊繼續編輯他的故事...';

  @override
  String get label_draft => '草稿';

  @override
  String get studio_empty_title => '工作室目前空空如也';

  @override
  String get studio_empty_subtitle => '點擊右下角，開始創造妳的第一個角色吧！';

  @override
  String get common_no_changes => '沒有任何變更';

  @override
  String get moment_updated_success => '動態已更新！';

  @override
  String common_save_failed(String error) {
    return '儲存失敗: $error';
  }

  @override
  String get moment_edit_title => '編輯動態';

  @override
  String get action_change_image => '更換圖片';

  @override
  String get action_remove_image => '移除圖片';

  @override
  String get moment_delete_confirm_title => '確定要刪除這則動態嗎？';

  @override
  String get moment_delete_confirm_content => '刪除後，這段朋友圈的回憶就會消失喔！';

  @override
  String get action_confirm_delete => '確定刪除';

  @override
  String get friend_unknown => '某位朋友';

  @override
  String moment_like_yours(String nickname) {
    return '$nickname覺得妳的動態很讚喔！';
  }

  @override
  String moment_like_others(String nickname, String authorName) {
    return '$nickname覺得$authorName很有魅力，點了個讚！';
  }

  @override
  String get moment_like_success => '已傳遞妳的心動！';

  @override
  String get moment_notification_new_like => '新點讚！';

  @override
  String moment_mention_mail_body(String nickname, String name) {
    return '$nickname 在動態中提到了 @$name 喔！';
  }

  @override
  String get moment_detail_title => '動態詳情';

  @override
  String get moment_not_found => '這篇動態好像不見了...';

  @override
  String get moment_comment_title => '朋友圈留言';

  @override
  String get moment_comment_empty => '還沒有人留言，快來搶沙發！';

  @override
  String moment_replying_to(String name) {
    return '正在回覆 @$name';
  }

  @override
  String moment_reply_hint(String name) {
    return '回覆 @$name...';
  }

  @override
  String get moment_leave_comment_hint => '留下妳的回應...';

  @override
  String get moment_delete_permanent_confirm => '這則動態將被永久刪除，確定嗎？';

  @override
  String get moment_action_delete => '刪除動態';

  @override
  String get moment_action_report => '檢舉此動態';

  @override
  String get moment_action_share => '分享這則動態';

  @override
  String get moment_forward_hint => '轉發這篇動態給角色...';

  @override
  String moment_reply_private(String name) {
    return '私訊回覆 $name';
  }

  @override
  String moment_go_to_chat_msg(String name) {
    return '帶著動態去找 $name 聊天囉！';
  }

  @override
  String get moment_share_to_apps => '分享到其他應用程式';

  @override
  String moment_likes_label(String count) {
    return '$count 片葉子';
  }

  @override
  String moment_external_share_content(
      String appName, String author, String content, String appLink) {
    return '【$appName】快來看 $author 的動態：$content\n\n立即下載，開啟妳的專屬時光：$appLink';
  }

  @override
  String get moment_forward_title => '轉發給正在聊天的角色';

  @override
  String get moment_forward_empty_state => '妳目前還沒有開始聊天的角色喔！\n先去大廳找找心儀的他吧';

  @override
  String moment_forward_template(String author, String content) {
    return '【轉發了一則動態】\n作者：$author\n內容：$content';
  }

  @override
  String moment_forward_success(String name) {
    return '已悄悄分享給 $name 囉！';
  }

  @override
  String get action_send => '發送';

  @override
  String get memo_delete_confirm => '您確定要刪除這則備忘錄嗎？此操作無法復原。';

  @override
  String get memo_add_title => '新增備忘錄';

  @override
  String get memo_edit_title => '編輯備忘錄';

  @override
  String memo_hint_text(String name) {
    return '想記下關於 $name 的什麼呢？';
  }

  @override
  String get memo_label_reminder_date => '提醒日期:';

  @override
  String get memo_action_save => '儲存備忘';

  @override
  String get memo_error_empty_content => '內容不能空白喔！';

  @override
  String memo_list_title(String name) {
    return '與 $name 的備忘錄';
  }

  @override
  String get memo_empty_state => '還沒有任何備忘錄喔！\n點擊右上角新增一個吧！';

  @override
  String memo_reminder_date_display(String date) {
    return '提醒日：$date';
  }

  @override
  String get daily_gift_title => '時光每日贈禮';

  @override
  String daily_login_welcome(String appName, String amount) {
    return '歡迎回到《$appName》！\n今日簽到可領取 $amount 點花語點數。';
  }

  @override
  String get title_daily_check_in => '每日簽到';

  @override
  String success_claim_reward(String amount) {
    return '成功領取 $amount 點花語！';
  }

  @override
  String get error_claim_failed => '領取失敗，請檢查網路後重試。';

  @override
  String get action_claim_now => '立即領取';

  @override
  String get common_or => '或';

  @override
  String get title_language_settings => '語言設定';

  @override
  String get app_name => '戀戀拾光';

  @override
  String get login_slogan => '開啟妳的專屬時光';

  @override
  String get login_with_google => '使用 Google 登入';

  @override
  String get login_with_apple => '透過 Apple 登入';

  @override
  String get login_with_facebook => '使用 Facebook 登入';

  @override
  String get login_with_email => '使用戀戀帳號登入 (Email)';

  @override
  String get title_contact_us_heading => '我們非常重視您的建議！';

  @override
  String get desc_contact_us_body => '請在這裡寫下您的想法，幫助我們把遊戲變得更好。';

  @override
  String get error_feedback_empty => '建議內容不能為空喔！';

  @override
  String get email_subject_feedback => '戀戀拾光 - 玩家反饋建議';

  @override
  String get msg_email_app_not_found_copied => '無法自動開啟郵件，已為您複製官方信箱！';

  @override
  String get title_contact_us => '聯絡我們';

  @override
  String get desc_contact_us => '我們非常重視您的建議！\n請在這裡寫下您的想法，幫助我們把遊戲變得更好。';

  @override
  String get hint_enter_feedback => '請在此輸入您的建議...';

  @override
  String get action_send_via_email => '透過 Email 傳送';

  @override
  String get error_email_password_empty => '信箱和密碼不能為空喔！';

  @override
  String get auth_error_default => '發生錯誤，請稍後再試。';

  @override
  String get auth_error_user_not_found => '找不到此信箱，請先註冊喔！';

  @override
  String get auth_error_wrong_password => '密碼錯誤，請再試一次！';

  @override
  String get auth_error_email_in_use => '這個信箱已經被註冊過囉！請直接登入。';

  @override
  String get auth_error_weak_password => '密碼太弱了，請至少輸入 6 個字元！';

  @override
  String get auth_error_invalid_email => '信箱格式不正確！';

  @override
  String get title_welcome_back => '歡迎回來';

  @override
  String get title_register_account => '註冊專屬帳號';

  @override
  String get label_email => '電子郵件';

  @override
  String get label_password => '密碼';

  @override
  String get action_login => '登入';

  @override
  String get action_register => '註冊';

  @override
  String get prompt_no_account => '還沒有帳號？點我註冊';

  @override
  String get prompt_has_account => '已經有帳號了？點我登入';

  @override
  String get error_nickname_empty => '暱稱不能為空！';

  @override
  String get profile_saved_success => '個人檔案儲存！';

  @override
  String get error_id_empty => 'ID不能為空！';

  @override
  String get error_id_too_long => 'ID長度不能超過10個字元！';

  @override
  String get error_id_already_used => '此ID已被使用，請換一個！';

  @override
  String profile_save_failed(String error) {
    return '儲存失敗: $error';
  }

  @override
  String get draft_saved_success_msg => '好的！先幫你保存在草稿裡，隨時可以回來編輯喔！';

  @override
  String get dialog_reminder_title => '提醒';

  @override
  String get warning_id_not_edited => '專屬ID尚未編輯，您確定要現在儲存嗎？';

  @override
  String get action_continue_editing => '繼續編輯';

  @override
  String get action_edit_later => '之後再編輯';

  @override
  String get action_edit_later_short => '稍後再編輯';

  @override
  String get action_cancel_changes => '取消變更';

  @override
  String get error_birthdate_locked => '出生日期已設定，不可更改！';

  @override
  String get action_select_avatar => '選擇頭像';

  @override
  String get action_choose_from_gallery => '從相冊選擇';

  @override
  String get title_adjust_avatar => '調整您的時光頭像';

  @override
  String get avatar_updated_success => '已為您換上頭像';

  @override
  String get title_create_profile => '建立你的檔案';

  @override
  String get title_edit_profile => '編輯個人檔案';

  @override
  String get label_your_nickname => '您的暱稱';

  @override
  String get label_player_exclusive_id => '玩家專屬 ID';

  @override
  String get msg_id_locked => 'ID 已鎖定，無法再次更改。';

  @override
  String get msg_id_change_chance => '您有一次免費更改 ID 的機會。';

  @override
  String get action_select_birthdate => '請選擇出生日期';

  @override
  String label_birthdate(String date) {
    return '出生日期: $date';
  }

  @override
  String get msg_birthdate_immutable => '生日設定後不可更改';

  @override
  String get action_start_journey => '開啟時光旅程';

  @override
  String get action_add_image => '新增圖片';

  @override
  String moment_like_self(String nickname) {
    return '$nickname覺得妳的動態很讚喔！';
  }

  @override
  String moment_like_other(String nickname, String authorName) {
    return '$nickname覺得$authorName很有魅力，點了個讚！';
  }

  @override
  String get task_social_tour_complete => '達成社群巡禮任務！記得領取花花喔！';

  @override
  String get wall_title_shiguang => '拾光牆';

  @override
  String get wall_tab_explore => '探索';

  @override
  String get wall_tab_exclusive => '專屬';

  @override
  String get more_options => '更多選項';

  @override
  String get delete_warning => '刪除後，貼文將無法找回';

  @override
  String get delete_success => '刪除成功';

  @override
  String get notification_new_comment => '新留言！';

  @override
  String notification_like_from_sender(String senderName) {
    return '$senderName 對妳的動態點了個讚！';
  }

  @override
  String get empty_public_moments_prompt => '目前空空如也，\n快去發布第一篇公開動態吧！';

  @override
  String get empty_private_moments_prompt => '朋友圈還沒有留下的瞬間，\n快去與他創造回憶吧！';

  @override
  String get profile_archived_or_deleted_message =>
      '這份靈魂檔案已被創作者封存、設為私人，或是已經消散在時空的洪流中...\n\n或許在某個平行宇宙，你們還有再次相遇的機會。';

  @override
  String get leave_silently => '默默離開';

  @override
  String get character_post_schedule => '角色發文排程';

  @override
  String get creator_self => '創作者本人';

  @override
  String get post_identity_prompt => '今天要用誰的身分發文？';

  @override
  String get identity_creator => '創作者身分';

  @override
  String get identity_character => '角色身分';

  @override
  String get decide_post_time_prompt => '幫他們決定發文時間吧！';

  @override
  String get auto_post_schedule_hint =>
      '開啟後，將會在指定時間自動發布日常動態\n( 建議設定非整點，看起來更像真人喔！)';

  @override
  String get no_characters_created_yet => '妳還沒有創建任何角色喔！';

  @override
  String time_hour(String hour) {
    return '$hour 點';
  }

  @override
  String time_minute(String minute) {
    return '$minute 分';
  }

  @override
  String get empty_public_moments_short => '目前還沒有公開動態';

  @override
  String get empty_private_moments_short => '朋友圈還靜悄悄的';

  @override
  String get my_created_characters => '我創建的角色';

  @override
  String get no_characters_yet => '尚未創建角色';

  @override
  String play_count_display(int count) {
    return '遊玩次數: $count';
  }

  @override
  String care_calendar_title(String characterName) {
    return '$characterName 的關心日曆';
  }

  @override
  String get care_calendar_greeting => '今天的心情如何？';

  @override
  String get care_calendar_save_btn => '儲存紀錄，讓他照顧妳';

  @override
  String get care_calendar_delete_confirm => '要刪除這筆紀錄嗎？';

  @override
  String care_calendar_save_success(String characterName) {
    return '$characterName：「我都記下來了，這幾天辛苦妳了，我會一直在妳身邊的。」';
  }

  @override
  String get daily_gift_success => '成功領取每日贈禮！';

  @override
  String get check_in_fail_network => '簽到失敗，請檢查網路連線';

  @override
  String task_completed(String taskName) {
    return '完成任務：$taskName';
  }

  @override
  String task_reward_claimed(String taskName, String rewardAmount) {
    return '成功領取「$taskName」的 $rewardAmount 點花花！';
  }

  @override
  String claim_failed_error(String e) {
    return '領取失敗: $e';
  }

  @override
  String get tab_heartbeat_diary => '心動日記';

  @override
  String get tab_daily_chit_chat => '閒話家常';

  @override
  String get task_desc_chat_3_times => '與角色進行 3 次日常模式聊天';

  @override
  String get tab_story_progression => '劇情推進';

  @override
  String get task_desc_story_1_time => '完成 1 次劇情模式互動';

  @override
  String get tab_social_tour => '社群巡禮';

  @override
  String get task_like_three_moments => '讚三則瞬間動態葉子';

  @override
  String get btn_claimed => '已領取';

  @override
  String get btn_claim => '領取';

  @override
  String get btn_incomplete => '未完成';

  @override
  String get network_unstable_retry => '網路連線不穩，請稍後再試';

  @override
  String get title_time_travel => '時光旅行';

  @override
  String get select_chat_mode => '選擇聊天模式';

  @override
  String get mode_chat => '聊天';

  @override
  String get mode_daily_desc => '輕鬆閒聊，維持羈絆';

  @override
  String get mode_story_desc => '深入故事，體驗沉浸感';

  @override
  String get greeting_hello => '你好！';

  @override
  String get greeting_default_daily => '找我有事嗎？';

  @override
  String get title_personal_homepage => '個人主頁';

  @override
  String get title_time_letters => '時光信件';

  @override
  String get status_signed_in_today => '今日已簽到';

  @override
  String get status_signing_in => '簽到中...';

  @override
  String get status_daily_sign_in => '每日簽到 (+10 花花)';

  @override
  String get toast_id_copied => 'ID 已複製！';

  @override
  String get hint_click_avatar_to_edit => '點擊頭像進行個人檔案編輯';

  @override
  String get title_my_friends => '我的好友';

  @override
  String get action_show_all => '顯示全部';

  @override
  String get empty_no_characters_created => '您尚未創建任何角色。';

  @override
  String get common_close => '關閉';

  @override
  String get search_companion_title => '搜尋拾光伴侶';

  @override
  String get search_name_placeholder => '輸入他的名字...';

  @override
  String get search_no_match_hint => '找不到角色，試試其他名字？';

  @override
  String character_info_full(String age, String occupation) {
    return '$age歲 | $occupation';
  }

  @override
  String character_info_age_only(String age) {
    return '$age歲';
  }

  @override
  String get empty_state_warmth => '這裡還留存著時空的餘溫...';

  @override
  String get error_login_required_add_friend => '請先登入才能添加好友！';

  @override
  String get dialog_title_remove_friend => '確認移除好友';

  @override
  String dialog_msg_remove_friend(String characterName) {
    return '您確定要將 $characterName 從好友列表中移除嗎？';
  }

  @override
  String get action_remove => '移除';

  @override
  String snackbar_friend_removed(String characterName) {
    return '已將 $characterName 移除好友';
  }

  @override
  String get action_remove_friend => '移除好友';

  @override
  String get dialog_title_block => '確認封鎖';

  @override
  String dialog_msg_block(String characterName) {
    return '封鎖後，您將不會再看到 $characterName 的任何資訊。確定要封鎖嗎？';
  }

  @override
  String snackbar_blocked(String characterName) {
    return '已封鎖 $characterName';
  }

  @override
  String get action_block_character => '封鎖此角色';

  @override
  String dialog_title_report(String characterName) {
    return '檢舉 $characterName';
  }

  @override
  String get input_hint_report_reason => '請輸入檢舉原因...';

  @override
  String get action_submit => '提交';

  @override
  String get snackbar_report_success => '感謝您的回報，我們將會盡快審核。';

  @override
  String get snackbar_report_fail => '提交失敗，請稍後再試';

  @override
  String get action_report_character => '檢舉此角色';

  @override
  String get title_meet_him => '遇見心儀的他';

  @override
  String text_character_count(int count) {
    return '角色數量: $count';
  }

  @override
  String get msg_no_more_encounters_today => '今天的邂逅就到這裡囉！';

  @override
  String get msg_check_new_encounters => '再來看看有沒有新的相遇吧！';

  @override
  String get action_refresh => '重新整理';

  @override
  String get tab_friends => '好友';

  @override
  String get msg_mysterious_profile => '這個人很神秘，什麼都沒留下...';

  @override
  String text_age_and_identities(String age, String identities) {
    return '$age歲 | $identities';
  }

  @override
  String get snackbar_operation_failed => '操作失敗，請稍後再試';

  @override
  String get action_view_translation => '查看翻譯';

  @override
  String get label_translation_result => '翻譯結果:';

  @override
  String get errorWebPageUnavailable => '暫時無法開啟網頁，請稍後再試';

  @override
  String get resetAppearanceTitle => '要重置外觀嗎？';

  @override
  String get resetAppearanceWarning => '這將會移除您精心挑選的背景圖與顏色喔！';

  @override
  String get appearanceRestored => '已恢復預設外觀';

  @override
  String get confirmReset => '確定重置';

  @override
  String get resetToDefaultAppearance => '恢復預設外觀';

  @override
  String get clearCustomSettings => '清除所有自定義顏色與背景圖';

  @override
  String get contactUs => '聯絡我們';

  @override
  String get contactDescription => '有任何心裡話或 Bug 都能告訴我們';

  @override
  String get vibrationHapticTitle => '心動震動感應';

  @override
  String get vibrationHapticDescription => '好感度大幅變動時觸發手機震動';

  @override
  String get splash_loading_universe => '正在喚醒《戀戀拾光》的宇宙...';

  @override
  String get shop_title => '花花小舖';

  @override
  String get shop_current_points_label => '目前持有的花花點數';

  @override
  String get shop_tab_top_up => '點數儲值';

  @override
  String get shop_tab_history => '收支明細';

  @override
  String get shop_empty_history => '目前還沒有花花紀錄喔！';

  @override
  String get shop_unknown_item => '未知項目';

  @override
  String get shop_first_purchase_bonus => '首購雙倍！';

  @override
  String get story_summary_title => '我們的故事';

  @override
  String get story_summary_empty_content => '摘要內容為空。';

  @override
  String get story_summary_deleted_toast => '已移除這段回憶';

  @override
  String story_summary_empty_list(String name) {
    return '你們的故事還沒有開始...\n多聊聊天，讓 $name \n為你們寫下第一篇回憶吧！';
  }

  @override
  String get gallery_photo_edit_title => '編輯照片設定';

  @override
  String get gallery_photo_edit_desc => '照片名稱/描述';

  @override
  String get gallery_photo_edit_req => '解鎖好感度 (設為 0 會變成大頭貼)';

  @override
  String get reset_to_default => '恢復預設';

  @override
  String get reset_bg_title => '恢復預設背景';

  @override
  String get reset_bg_content => '確定要取消專屬照片，恢復成預設的主題背景嗎？';

  @override
  String get reset_bg_success => '已恢復為預設背景';

  @override
  String get confirm_reset => '確定恢復';

  @override
  String selectedMessagesCount(int count) {
    return '已選擇 $count 則';
  }

  @override
  String get screenshotShare => '截圖分享';

  @override
  String exclusiveMomentsWith(String name) {
    return '與 $name 的專屬拾光';
  }

  @override
  String get downloadToUnlock => '下載《戀戀拾光》，解鎖專屬浪漫';

  @override
  String get exclusiveMomentsGenerated => '專屬拾光已生成';

  @override
  String get selectAgain => '再選一次';

  @override
  String get downloadAndShare => '下載並分享';

  @override
  String inviteToMeet(String name) {
    return '快來《戀戀拾光》遇見妳的 $name！';
  }

  @override
  String get shop_log_monthly_card => '啟動：星光契約 (月卡立即贈點)';

  @override
  String shop_log_top_up_double(int points) {
    return '儲值：$points 點（含首購加贈100%）';
  }

  @override
  String shop_log_top_up_normal(int points) {
    return '儲值：$points 點';
  }

  @override
  String get shop_purchase_success_title => '購買成功！';

  @override
  String shop_purchase_success_body(int points) {
    return '已為您加上 $points 點花花。';
  }

  @override
  String get shop_purchase_success_double_bonus => '恭喜觸發首購雙倍獎勵！';

  @override
  String get shop_purchase_awesome => '太棒了';

  @override
  String get shop_purchase_failed_title => '購買取消或失敗';

  @override
  String shop_purchase_failed_body(String errorCode) {
    return '尚未扣款。\n\n(錯誤碼: $errorCode)';
  }

  @override
  String get shop_monthly_card_name => '【戀戀拾光．星之契約】';

  @override
  String shop_monthly_card_status_active(int days) {
    return '契約生效中：剩餘 $days 天';
  }

  @override
  String get shop_monthly_card_status_inactive => '立即開啟 30 天星光加成獎勵';

  @override
  String get shop_monthly_card_limit_reached => '已達上限';

  @override
  String get shop_monthly_card_promo_desc => '立即得 250 花花，每日領 10 花花';

  @override
  String get task_monthly_title => '星之契約．每日特權';

  @override
  String get task_monthly_locked => '未解鎖';

  @override
  String get task_monthly_subtitle_active => '月卡專屬福利發放 ';

  @override
  String get task_monthly_subtitle_inactive => '解鎖【星之契約】月卡開啟此任務 ';

  @override
  String get task_monthly_log_name => '月卡每日特權';

  @override
  String get profile_id_locked => '專屬 ID 已鎖定';

  @override
  String get profile_copy_id => '點擊複製 ID';

  @override
  String get referral_log_newbie_reward => '星之邀約：新手報到獎勵';

  @override
  String get referral_log_inviter_reward => '星之邀約：好友達標回饋';

  @override
  String get referral_success_title => '星之邀約解鎖！';

  @override
  String get referral_success_content =>
      '恭喜您已成功與角色深度交流滿 15 句！\n\n「新手報到獎勵 50 點」已送達您的賬戶，您的好友也同步獲得了 50 點回饋！';

  @override
  String get profile_referral_title => '星之邀約';

  @override
  String get profile_referral_hint => '輸入好友邀請碼';

  @override
  String get profile_referral_bind_btn => '綁定';

  @override
  String profile_referral_pending(Object id) {
    return '已接受玩家 $id 的邀請\n快去和角色聊滿 15 句解鎖 50 點花花！';
  }

  @override
  String get profile_referral_err_self => '不能輸入自己的邀請碼喔！';

  @override
  String get profile_referral_err_duplicate => '您已經綁定過邀請碼囉！';

  @override
  String get profile_referral_err_not_found => '找不到這位玩家，請確認邀請碼！';

  @override
  String get profile_referral_success => '綁定成功！快去和角色聊天吧！';

  @override
  String get profile_referral_err_expired => '抱歉，新手邀請碼必須在註冊 3 天內綁定喔！';

  @override
  String profile_share_message(String character, String code) {
    return '我在《戀戀拾光》與$character展開了心動旅程！快下載 App 並在個人主頁填寫我的星之邀約碼：【$code】，我們雙方都能免費獲得 50 點花花喔！\n\n下載連結：\nhttps://lianlianshiguang.web.app/download/';
  }

  @override
  String get chat_levelup_share_btn => '向好友炫耀這份心動';

  @override
  String profile_my_invite_code_with_char(String character) {
    return '我的專屬邀請碼 (當前本命：$character)';
  }

  @override
  String get profile_send_invite_btn => '發送星之邀約給好友';

  @override
  String get profile_fallback_character => '心動角色';

  @override
  String get profile_copy_success => '邀請碼已複製到剪貼簿！';

  @override
  String get profile_referral_rule_title => '星之契約規則';

  @override
  String get profile_referral_rule_receiver =>
      '締結契約後，只要與任意心動角色聊天滿 15 句，你與邀請人就能同時獲得 50 朵花花獎勵喔！\n\n注意：請在註冊帳號後的 3 天內輸入邀請碼才有效。';

  @override
  String get profile_referral_rule_inviter =>
      '邀請新朋友下載並輸入你的邀約碼，當對方在註冊 3 天內完成綁定，並與任意角色聊天滿 15 句，你們雙方就能同時獲得 50 點花花獎勵喔！';

  @override
  String get error_user_not_found => '找不到使用者，請重新登入';

  @override
  String get error_id_taken => '此 ID 已被使用，請換一個！';

  @override
  String get error_id_taken_short => '此 ID 已被使用！';

  @override
  String get shop_restocking => '商店正在補貨...';

  @override
  String get shop_preview_mode => '目前為商店預覽模式';

  @override
  String get friendlyReminderTitle => '溫馨提示';

  @override
  String get editProfileHint => '好的！如果要編輯身分，請點擊左下角雲朵裡面的「拾光檔案」做填寫喔！';

  @override
  String get starlightContractTitle => '星光契約啟動';

  @override
  String get dailyLimitReachedPrefix => '今日的額度已經用完囉！\n\n';

  @override
  String get monthlyPassExhausted => '您的月卡額度已用盡。';

  @override
  String get subscribeMonthlyPassPrompt =>
      '開通【戀戀月卡】，每日享有 20 次重新生成機會，讓他每一次的回覆都更貼近您的心意。';

  @override
  String get goToSubscribeButton => '前往開通';

  @override
  String get profileUpdatedSuccess => '拾光檔案已更新！';

  @override
  String get continueChatTitle => '繼續對話';

  @override
  String continueChatCostWarning(int cost) {
    return '讓他說下去，將會消耗 $cost 朵花花\n確定要繼續嗎？';
  }

  @override
  String get dontShowAgainToday => '今日不再提示';

  @override
  String get confirmContinue => '確定繼續';

  @override
  String get hiddenPromptContinue => '請繼續';

  @override
  String confirmDeleteMessagesTitle(int count) {
    return '確定刪除這 $count 則對話？';
  }

  @override
  String regenerateButtonLabel(int current, int max) {
    return '重新生成 ($current/$max)';
  }

  @override
  String get systemPreparingWait => '系統還在準備中，請稍候...';

  @override
  String get noMessagesToRegenerate => '目前沒有可以重新生成的對話喔！';

  @override
  String get continueButton => '繼續';

  @override
  String get creatorExclusive => '創作者專屬';

  @override
  String ageAndOccupation(String age, String occupation) {
    return '$age歲 | $occupation';
  }

  @override
  String get likesLabel => '喜歡';

  @override
  String get dislikesLabel => '不喜歡';

  @override
  String birthdayLabel(String birthday) {
    return '生日: $birthday';
  }

  @override
  String heightLabel(String height) {
    return '身高: $height cm';
  }

  @override
  String get backgroundStoryLabel => '背景故事';

  @override
  String get noneLabel => '無';

  @override
  String flowerPointsCount(String points) {
    return '$points 點花花';
  }

  @override
  String get passGuideTitle => '為什麼需要月卡？';

  @override
  String get passGuideRegenerateTitle => '為什麼需要「重新生成」？';

  @override
  String get passGuideRegenerateContent =>
      'AI 有時候會像個笨蛋木頭，不解風情。遇到不滿意的回覆時，只要按下重新生成，就像時光倒流！妳可以讓他重新思考，直到他說出讓妳心跳加速的那句完美台詞。';

  @override
  String get passGuideAffectionTitle => '好感度加速有什麼用？';

  @override
  String get passGuideAffectionContent =>
      '在遊戲中，好感度是解鎖角色「深層秘密」與「親密私照」的唯一鑰匙。20% 的加成讓妳比別人更快走進他的內心深處。';

  @override
  String get passGuideUnlockButton => '關閉';

  @override
  String get pleaseWait => '請稍候';

  @override
  String get createNewProfileTitle => '建立新拾光檔案';

  @override
  String get editProfileTitle => '編輯拾光檔案';

  @override
  String get profileEditDescription => '建立不同的人設，在平行的時空裡讓他認識不一樣的妳！';

  @override
  String get profileNameLabel => '檔案名稱 (僅自己可見)';

  @override
  String get profileNameHint => '例如: 校園學妹設定、霸道女總裁';

  @override
  String get profileNicknameLabel => '姓名 / 稱呼';

  @override
  String get profileNicknameHint => '例如: 小櫻、李總';

  @override
  String get profileHeightLabel => '身高';

  @override
  String get profileHeightHint => '例如: 160cm';

  @override
  String get profileAppearanceLabel => '外貌';

  @override
  String get profileAppearanceHint => '例如: 黑色長髮、喜歡穿洋裝';

  @override
  String get profileOccupationLabel => '職業';

  @override
  String get profileOccupationHint => '例如: 自由畫家';

  @override
  String get profileIntroLabel => '個性與自我介紹';

  @override
  String get profileIntroHint => '例如：個性有點迷糊，喜歡吃甜食...';

  @override
  String get profileNameEmptyWarning => '請給這個檔案取個名字喔！';

  @override
  String profileSaveError(String error) {
    return '儲存失敗: $error';
  }

  @override
  String get saveProfileButton => '儲存檔案';

  @override
  String get fillLaterButton => '稍後填寫';

  @override
  String get exclusiveProfileTitle => '專屬拾光檔案';

  @override
  String get profileSelectionDescription => '選擇你想用來和他互動的身分 (同角色共用清單，最多 10 個)';

  @override
  String profileSwitchError(String error) {
    return '切換失敗: $error';
  }

  @override
  String get unnamedProfile => '未命名檔案';

  @override
  String get noOccupationYet => '尚未填寫職業';

  @override
  String get createNewProfileButton => '建立新拾光檔案';

  @override
  String snackbar_friend_added(String characterName) {
    return '已將 $characterName 加為好友';
  }

  @override
  String reward_points_added(Object amount) {
    return '+$amount 花花';
  }

  @override
  String get task_reward_already_claimed => '今天已經領取過這個任務獎勵';

  @override
  String get do_not_show_again_today => '今日不再出現';

  @override
  String add_friend_success(String characterName) {
    return '成功添加 $characterName 为好友！';
  }

  @override
  String get chat_menu_aboutus => '關於我們';

  @override
  String get about_us_empty_hint => '右上角新增重要回憶／劇情\n讓你們一起攜手前進';

  @override
  String get about_us_limit_error => '專屬回憶已達 10 則上限，請先刪除舊回憶喔！';

  @override
  String get about_us_add_title => '新增專屬回憶';

  @override
  String get about_us_field_title => '標題';

  @override
  String get about_us_hint_title => '例如：第一次相遇';

  @override
  String get about_us_field_subtitle => '副標題';

  @override
  String get about_us_hint_subtitle => '例如：2025初夏';

  @override
  String get about_us_field_content => '內容';

  @override
  String get about_us_hint_content => '寫下你們的重要劇情或約定...';

  @override
  String get about_us_add_button => '新增';

  @override
  String get about_us_delete_tooltip => '刪除此回憶';

  @override
  String get about_us_delete_title => '刪除回憶';

  @override
  String get about_us_delete_confirm => '確定要刪除這段回憶嗎？刪除後無法恢復喔！';

  @override
  String get about_us_delete_success => '回憶已刪除';

  @override
  String get pack_first_meet => '初見禮包';

  @override
  String get pack_crush => '曖昧禮包';

  @override
  String get pack_heartbeat => '心動禮包';

  @override
  String get pack_passionate => '熱戀禮包';

  @override
  String get pack_soulmate => '知己禮包';

  @override
  String get pack_waiting => '守候禮包';

  @override
  String get pack_trust => '信賴禮包';

  @override
  String get pack_iloveyou => '我愛你禮包';

  @override
  String get pack_honeymoon => '蜜月禮包';

  @override
  String get pack_promise => '承諾禮包';

  @override
  String get pack_companion => '相伴禮包';

  @override
  String get pack_deep_love => '深愛禮包';

  @override
  String get pack_long_lasting => '長久禮包';

  @override
  String get pack_the_one => '唯一禮包';

  @override
  String get pack_beloved => '摯愛禮包';

  @override
  String get pack_lifetime => '一生一世包';

  @override
  String get pack_vow => '誓約禮包';

  @override
  String get pack_eternal => '永恆戀人包';

  @override
  String get pack_exclusive => '專屬禮包';

  @override
  String get monthly_privilege_reroll_title => '解鎖專屬「重新生成」';

  @override
  String get monthly_privilege_reroll_desc => '每天高達 20 次重抽機會，直到他說出妳最想聽的那句話！';

  @override
  String get monthly_privilege_affinity_title => '好感度極速升溫';

  @override
  String get monthly_privilege_affinity_desc => '互動好感度加成 20%，更快解鎖專屬私密照片與彩蛋！';

  @override
  String get monthly_manual_button => '為什麼需要月卡？';

  @override
  String get nav_encounter => '邂逅';

  @override
  String get nav_moments => '瞬間';

  @override
  String get birthday_dialog_title => '生日驚喜';

  @override
  String get birthday_dialog_content => '今天是您的專屬紀念日！\n\n這份禮物請收下：\n今天聊天全。部。免。費！';

  @override
  String get birthday_dialog_button => '開啟浪漫的一天';

  @override
  String get about_us_edit_title => '修改回憶';

  @override
  String get about_us_edit_confirm => '確認修改';

  @override
  String get save => '儲存';

  @override
  String get openSourceLicenses => '開源授權';

  @override
  String get openSourceLicensesDescription => '查看第三方開源軟體授權';

  @override
  String get call_login_title => '需要登入';

  @override
  String get call_login_content => '登入後即可解鎖專屬語音通話功能喔！';

  @override
  String get cancel_later => '稍後再說';

  @override
  String get go_to_login => '前往登入';

  @override
  String get easter_egg_title => '發現隱藏彩蛋';

  @override
  String easter_egg_content(String title) {
    return '你觸發了「$title」。\n\n要使用這個特殊劇情嗎？';
  }

  @override
  String get easter_egg_cancel => '不使用';

  @override
  String get easter_egg_confirm => '使用彩蛋';

  @override
  String get common_update_success => '修改成功';

  @override
  String get common_update_failed_try_again => '修改失敗，請稍後再試';

  @override
  String get no_voice_available => '暫無語音';

  @override
  String get gift_insufficient_title => '心意不足';

  @override
  String get gift_insufficient_prompt => '要前往獲取更多繁花幣嗎？';

  @override
  String get not_now => '先不要';

  @override
  String get go_to_get => '前往獲取';

  @override
  String get status_published => '已發布';

  @override
  String get monthly_card_success_title => '尊榮月卡解鎖成功！';

  @override
  String get monthly_card_success_subtitle => '感謝您的訂閱！專屬特權已生效：';

  @override
  String get monthly_card_perk_1 => '立即獲得 250 朵時光花';

  @override
  String get monthly_card_perk_2 => '每日登入額外領取 10 朵時光花';

  @override
  String get monthly_card_perk_3 => '解鎖專屬好感度互動次數上限';

  @override
  String get monthly_card_start_perks => '開始享受特權';

  @override
  String get tip_post_like => '按讚後可在\n喜歡內容查看';

  @override
  String get tip_post_bookmark => '收藏後可在\n「我的收藏」查看';

  @override
  String get tip_time_echoes => '留下經歷後\n搜尋時會出現彈幕';

  @override
  String get tip_call_memory => '通話後收藏的\n語音會在這裡!';

  @override
  String get tip_chat_notifications => '這裡可以\n查看新通知';

  @override
  String get tip_moments_wall_menu => '點這裡可以\n安排角色發文';

  @override
  String get forgot_password => '忘記密碼？';

  @override
  String get forgot_password_empty_email => '請先輸入信箱，再點選忘記密碼';

  @override
  String get forgot_password_email_sent => '重設密碼信已寄出，請至信箱查看';

  @override
  String get forgot_password_error_default => '寄送重設密碼信失敗，請稍後再試';

  @override
  String get forgot_password_error_invalid_email => '信箱格式不正確';

  @override
  String get forgot_password_error_user_not_found => '找不到此信箱的帳號';

  @override
  String forgot_password_error_with_message(String error) {
    return '寄送重設密碼信失敗：$error';
  }

  @override
  String get terms_not_accepted_toast => '請先閱讀並同意使用條款與社群規範';

  @override
  String get terms_content =>
      '歡迎使用戀戀拾光。\n\n使用本服務前，您必須同意遵守本使用條款與社群規範。\n\n您不得上傳、建立、發布或傳送任何違法、侵權、色情裸露、暴力、仇恨、騷擾、辱罵、詐欺、垃圾訊息，或其他令人反感、冒犯、危害他人權益的內容。\n\n戀戀拾光對不當內容與濫用行為採取零容忍政策。若使用者違反規範，我們可能會移除相關內容、限制功能、暫停或終止帳號。\n\n使用者可透過 App 內建的檢舉與封鎖功能回報不當內容或濫用使用者。';

  @override
  String get community_rules_title => '社群規範';

  @override
  String get community_rules_content =>
      '戀戀拾光希望提供安全、友善且尊重創作者與使用者的互動環境。\n\n我們不允許以下內容或行為：\n1. 色情裸露或性暗示不當內容\n2. 騷擾、辱罵、霸凌或威脅他人\n3. 仇恨、歧視或煽動暴力\n4. 血腥、暴力或危險行為內容\n5. 侵犯他人著作權、肖像權或其他權利\n6. 垃圾訊息、詐騙或惡意行為\n7. 其他令人反感或不適合公開顯示的內容\n\n使用者可以檢舉不當內容，也可以封鎖濫用使用者。封鎖後，該使用者的內容將不再顯示於您的畫面中。';

  @override
  String get block_self_error => '無法封鎖自己的內容';

  @override
  String get block_user_title => '封鎖此使用者？';

  @override
  String get block_user_content => '封鎖後，你將不再看到此使用者發布的內容。\n我們也會收到通知並進行審查。';

  @override
  String get block_user_success => '已封鎖此使用者，相關內容已從你的拾光牆移除';

  @override
  String get block_user_failed => '封鎖失敗，請稍後再試';

  @override
  String get terms_checkbox_read_agree => '我已閱讀並同意';

  @override
  String get terms_checkbox_terms => '《使用條款》';

  @override
  String get terms_checkbox_and => '與';

  @override
  String get terms_checkbox_rules => '《社群規範》';

  @override
  String get hidden_moments => '隱藏的動態';

  @override
  String get hide_moment_title => '隱藏此動態？';

  @override
  String get hide_moment_content => '隱藏後，這篇動態將不會再出現在你的拾光牆上。';

  @override
  String get hide => '隱藏';

  @override
  String get hide_moment_success => '已隱藏此動態';

  @override
  String get hide_moment_failed => '隱藏失敗，請稍後再試';

  @override
  String get block_character_not_found => '找不到角色資料，無法封鎖';

  @override
  String get block_character_title => '封鎖此角色？';

  @override
  String block_character_content(String authorName) {
    return '封鎖後，你將不再看到「$authorName」發布的動態。若此內容涉及違規，我們也會收到通知並進行審查。';
  }

  @override
  String block_character_success(String authorName) {
    return '已封鎖「$authorName」，相關動態已隱藏';
  }

  @override
  String get block_character_failed => '封鎖失敗，請稍後再試';

  @override
  String get hidden_moments_title => '隱藏的動態';

  @override
  String get hidden_moments_empty => '目前沒有隱藏的動態';

  @override
  String get hidden_moments_load_failed => '讀取隱藏動態失敗';

  @override
  String get hidden_moment_unknown_author => '未知角色';

  @override
  String get hidden_moment_no_preview => '這篇動態沒有可預覽的內容';

  @override
  String get unhide_moment_title => '解除隱藏？';

  @override
  String get unhide_moment_content => '解除後，若這篇動態仍存在，之後可能會再次出現在你的拾光牆。';

  @override
  String get unhide_moment_action => '解除隱藏';

  @override
  String get unhide_moment_success => '已解除隱藏';

  @override
  String get report_moment_title => '檢舉此動態';

  @override
  String get report_moment_content => '確定要向管理團隊檢舉這篇動態嗎？惡意內容將會被隱藏或刪除。';

  @override
  String get report_confirm_button => '確認檢舉';

  @override
  String get report_success_message => '已收到您的檢舉，審核團隊將盡快介入處理。';

  @override
  String get accountDeletionSubmittedTitle => '帳號刪除申請已提交';

  @override
  String get accountDeletionSubmittedContent =>
      '好的！我們會為你的帳號保留 3 天緩衝期。\n\n如果想取消刪除帳號，只需要在期限內重新登入即可恢復帳號。';

  @override
  String get restoreAccountDialogTitle => '帳號刪除申請';

  @override
  String get restoreAccountDialogContent =>
      '你的帳號目前正在等待刪除。\n\n如果繼續登入，將取消刪除申請並恢復帳號。';

  @override
  String get cancelLoginButton => '取消登入';

  @override
  String get restoreAccountButton => '恢復帳號';

  @override
  String get voice_preview => '播放語音';

  @override
  String get voice_preview_failed => '播放語音失敗';

  @override
  String get characterBannerSectionTitle => '角色首頁橫幅';

  @override
  String get characterBannerDescription => '橫幅說明';

  @override
  String get characterBannerRemove => '移除';

  @override
  String get characterBannerSelect => '選擇橫幅圖片';

  @override
  String get characterBannerChange => '更換橫幅圖片';

  @override
  String get characterBannerSpecs => '建議比例 16:9，建議尺寸 1920 × 1080';

  @override
  String get characterBannerDefaultHint => '未設定時，首頁將自動使用角色主圖。';

  @override
  String get characterBannerHelpContent =>
      '橫幅會顯示在角色首頁的大型橫向區域。\n\n建議使用 16:9 的橫向圖片，例如 1920 × 1080。\n\n重要人物與臉部請盡量放在畫面中央，避免不同手機尺寸裁切到主體。\n\n若未設定橫幅，系統會自動使用角色主圖。';

  @override
  String get first_meeting_title => '第一次相遇';

  @override
  String get common_delete_network_failed => '刪除失敗，請檢查網路後再試';

  @override
  String get common_operation_failed_retry => '操作失敗，請稍後再試';

  @override
  String exclusive_photo_number(int number) {
    return '專屬照片 $number';
  }

  @override
  String get unlock_after_affection_increase => '提升好感度後解鎖';

  @override
  String get first_meeting_empty => '第一次相遇，尚未展開……';

  @override
  String photo_load_failed(String error) {
    return '讀取照片失敗：$error';
  }

  @override
  String get add_friend_failed_retry => '添加好友失敗，請稍後再試。';

  @override
  String get remove_friend => '移除好友';

  @override
  String get report_character => '檢舉角色';

  @override
  String get block_character => '封鎖角色';

  @override
  String get daily_encounter => '每日邂逅';

  @override
  String get discovery_hall => '探索大廳';

  @override
  String get latest_recommendation => '最新推薦';

  @override
  String get popular_ranking => '人氣熱榜';

  @override
  String get character_features => '角色特徵';

  @override
  String get featured_new_star => '閃耀新星．強檔推薦';

  @override
  String get recently_added_characters => '最近上架新角色';

  @override
  String get no_tag_data => '目前還沒有任何標籤資料～';

  @override
  String get no_character_with_tag => '沒有找到擁有此標籤的角色';

  @override
  String get voice_search_failed_retry => '尋找聲音失敗，請再試一次';

  @override
  String get voice_search_incomplete_retry => '尋找不完整，請稍後再試';

  @override
  String get voice_data_incomplete => '聲音資料不完整';

  @override
  String get voice_generation_failed_retry => '聲音生成失敗，請稍後再試';

  @override
  String get voice_playback_failed_retry => '聲音播放失敗，請再試一次';

  @override
  String get selected_voice_data_incomplete => '選取的聲音資料不完整';

  @override
  String get private_voice_user_not_found => '找不到使用者，無法更新私人角色語音';

  @override
  String get voice_selected_character_save_failed => '聲音已選取，但角色資料儲存失敗';

  @override
  String get voice_binding_failed => '綁定聲音失敗';

  @override
  String get play_voice_tooltip => '播放語音';

  @override
  String get avatar_label => '大頭貼';

  @override
  String get message_preview_image => '[圖片]';

  @override
  String get message_preview_recording => '[錄音]';

  @override
  String get message_preview_voice => '[語音訊息]';

  @override
  String get send_failed_retry => '送出失敗，請稍後再試';

  @override
  String get media_upload_failed_retry => '媒體上傳失敗，請再試一次';

  @override
  String get ai_thinking_too_long => '他似乎在沉思，請稍後再試...';

  @override
  String get ai_reply_in_progress => '他正在回覆中，請稍候一下，不要重複送出';

  @override
  String get ai_response_blocked => '他的思緒被干擾了，請換個溫和的說法喔！';

  @override
  String get microphone_permission_required => '需要麥克風權限才能錄音';

  @override
  String get no_recording_to_send => '沒有可傳送的錄音';

  @override
  String get voice_uploading => '語音上傳中...';

  @override
  String get change_watermark_color => '更換浮水印顏色';

  @override
  String get other_party_typing => '對方正在輸入...';

  @override
  String get chat_input_hint => '請輸入...';

  @override
  String get regenerate_sync_failed => '重新生成次數同步失敗，請再試一次';

  @override
  String get creator_public_works => '公開作品';

  @override
  String get creator_received_likes => '獲得喜歡';

  @override
  String get about_me => '關於我';

  @override
  String get moment_input_hint => '分享你的心情...';

  @override
  String character_play_count(int count) {
    return '遊玩次數：$count';
  }

  @override
  String tag_page_title(String tag) {
    return '標籤：#$tag';
  }

  @override
  String voice_preview_failed_detail(String code, String message) {
    return '試聽聲音失敗：$code $message';
  }

  @override
  String messages_deleted_success(int count) {
    return '已成功刪除 $count 則訊息';
  }

  @override
  String creator_work_load_failed(String error) {
    return '讀取作品失敗：$error';
  }

  @override
  String age_years_old(String age) {
    return '$age歲';
  }

  @override
  String deleteFailedMessage(String error) {
    return '刪除失敗: $error';
  }

  @override
  String loadCharacterDataFailed(String error) {
    return '載入角色資料失敗：$error';
  }

  @override
  String get draftAvatarLoadFailed => '草稿頭像載入失敗:';

  @override
  String get unnamedCreator => '未命名創作者';

  @override
  String get profileNotYetFilled => '尚未填寫自我介紹';

  @override
  String get reportImageSizeLimit => '圖片大小不能超過 10 MB';

  @override
  String reportImageSelectFailed(String error) {
    return '選擇回報圖片失敗：$error';
  }

  @override
  String get reportImageCannotSelect => '無法選擇圖片，請稍後再試';

  @override
  String get reportLoginRequired => '請先登入後再送出回報';

  @override
  String get reportAnonymousPlayer => '未命名玩家';

  @override
  String get reportSendSuccess => '回報已成功送出，謝謝你的意見！';

  @override
  String reportSendFailed(String error) {
    return '送出玩家回報失敗：$error';
  }

  @override
  String get reportNetworkFailed => '送出失敗，請確認網路後再試';

  @override
  String get reportAttachImageLabel => '附加圖片（非必填）';

  @override
  String get reportAttachImageHint => '回報 Bug 或花花未入帳時，可以附上畫面截圖，方便官方確認問題。';

  @override
  String get reportOpeningAlbum => '開啟相簿中...';

  @override
  String get reportSelectFromAlbum => '從相簿選擇圖片';

  @override
  String get reportSending => '送出中...';

  @override
  String get reportSubmit => '送出回報';

  @override
  String get reportRemoveImage => '移除圖片';

  @override
  String get reportImageSelected => '已選擇圖片';

  @override
  String get reportChangeImage => '更換';

  @override
  String get reloadTranslation => '重新載入翻譯';

  @override
  String get guideNotAvailableInLanguage => '目前尚未提供此語言的遊玩指南，暫時顯示繁體中文。';

  @override
  String get clearSearch => '清除搜尋';

  @override
  String get memoPermissionWarning => '尚未開啟通知權限，備忘錄仍會儲存，但不會顯示系統提醒。';

  @override
  String memoSavedWithNotification(String name) {
    return '備忘錄已儲存，$name 會提醒你！';
  }

  @override
  String get memoSavedNoPermission => '備忘錄已儲存，但尚未開啟通知權限。';

  @override
  String memoUpdatedWithNotification(String name) {
    return '備忘錄已更新，$name 會提醒你！';
  }

  @override
  String get memoUpdatedNoPermission => '備忘錄已更新，但目前沒有通知權限。';

  @override
  String dataLoadError(String error) {
    return '讀取資料時發生錯誤：$error';
  }

  @override
  String loadFailed(String error) {
    return '讀取失敗：$error';
  }

  @override
  String get dateFormatMonthDay => 'M月d日';

  @override
  String get timeFormatHourMinute => 'HH:mm';

  @override
  String get likeFeedPrompt => '喜歡這則動態嗎？給他一點心意吧！';

  @override
  String get saveFeedPocket => '把特別的動態悄悄收進口袋裡。';

  @override
  String get newComment => '新留言';

  @override
  String get someFriend => '某位朋友';

  @override
  String get myBackpackAndPrivileges => '我的專屬背包與特權';

  @override
  String get currentRomanticBond => '目前累積浪漫羈絆';

  @override
  String get physicalGiftBoxUnlockStatus => '實體禮盒解鎖狀態：';

  @override
  String get topLovePhysicalVipBox => '【頂級摯愛】實體 VIP 專屬禮盒';

  @override
  String get physicalGiftBoxContents => '含：專屬手寫信 + 角色代表娃 + 官方感謝信';

  @override
  String get modifyShippingAddress => '修改收件地址資訊';

  @override
  String get addressUnlockedFillNow => '已解鎖！點此填寫收件資訊';

  @override
  String get addressSuccessfullyRegistered => '您已成功登記收件地址，我們會盡快為您準備！';

  @override
  String amountNeededForPhysicalPrize(String amount) {
    return '還差 NT\$ $amount 即可解鎖實體大賞！';
  }

  @override
  String get avatarFrameHint => '提示：其他數位外觀與頭像框可在商店或個人設定中查看與裝備。';

  @override
  String get closeButton => '關閉';

  @override
  String get physicalGiftBoxUnlockTitle => '【頂級摯愛】實體禮盒解鎖';

  @override
  String get physicalGiftBoxUnlockThanks => '感謝玩家對《戀戀拾光》的極致守候！';

  @override
  String get physicalGiftBoxUnlockPrompt => '請填寫以下收件資訊，我們將為您寄送專屬手寫信與角色代表娃娃：';

  @override
  String get recipientRealName => '收件人真實姓名';

  @override
  String get contactPhone => '聯絡電話';

  @override
  String get fullShippingAddress => '完整收件地址（含郵遞區號）';

  @override
  String get desiredCharacterDollName => '想要收到的角色代表娃名字';

  @override
  String get characterNameExample => '例如：欲輸入的角色名稱';

  @override
  String get fillLater => '稍後填寫';

  @override
  String get fillCompleteAddressAndRoleHint => '請完整填寫收件資訊與心儀的角色名稱喔！';

  @override
  String get shippingInfoSubmittedSuccess => '收件資訊已成功送出！請期待我們的實體驚喜！';

  @override
  String get confirmSubmit => '確認送出';

  @override
  String get aboutMe => '關於我';

  @override
  String get myBackpack => '我的背包';

  @override
  String get ownerExclusiveArea => '主理人專屬區域';

  @override
  String get enterShiguangAdminBackend => '進入拾光管理後台';

  @override
  String get errorOccurred => '發生錯誤';

  @override
  String get creatorGuidelines => '創作者規範';

  @override
  String get playGuide => '遊玩指南';

  @override
  String get lianlianShiguang => '戀戀拾光';

  @override
  String get copyrightNotice => '© 2026 默語白';

  @override
  String get cumulativeBenefits => '累計福利';

  @override
  String get perkFirstEncounter => '初見傾心';

  @override
  String get perkFirstEncounterReward => '20 點花花 + 專屬新手稱號';

  @override
  String get perkGlimmerThrob => '微光悸動';

  @override
  String get perkGlimmerThrobReward => '專屬頭像框【微光悸動】';

  @override
  String get perkStarryWhisper => '星空呢喃';

  @override
  String get perkStarryWhisperReward => '專屬聊天氣泡 + 50 點花花';

  @override
  String get perkRomanticSunset => '浪漫夕陽';

  @override
  String get perkRomanticSunsetReward => '專屬 App 桌面圖示';

  @override
  String get perkHeartbeat => '怦然心動';

  @override
  String get perkHeartbeatReward => '點擊螢幕特效 + 100 點花花';

  @override
  String get perkEternalVow => '永恆誓約';

  @override
  String get perkEternalVowReward => '進階動態頭像框 + 200 點花花';

  @override
  String get perkSoulIntersection => '靈魂交會';

  @override
  String get perkSoulIntersectionReward => '動態聊天氣泡特效 + 專屬進階稱號';

  @override
  String get perkExclusiveWait => '專屬守候';

  @override
  String get perkExclusiveWaitReward => '頂級動態名牌 + 500 點花花';

  @override
  String get perkBrilliantGalaxy => '璀璨星河';

  @override
  String get perkBrilliantGalaxyReward => '專屬進場特效 + 專屬客服';

  @override
  String get perkTopBeloved => '頂級摯愛';

  @override
  String get perkTopBelovedReward => '實體 VIP 專屬禮盒';

  @override
  String get cumulativeRomanticBond => '累積浪漫羈絆';

  @override
  String get allTopPrivilegesUnlocked => '您已解鎖所有頂級特權！';

  @override
  String rechargeAmountForNextTier(String amount) {
    return '再儲值 NT\$ $amount 即可解鎖下一階';
  }

  @override
  String get storyContentCannotBeEmpty => '故事內容不能是空的';

  @override
  String get writeYourStoryHint => '寫下你們的故事...';

  @override
  String get characterBannerTitle => '角色首頁橫幅';

  @override
  String get mailDeleteTitle => '刪除信件';

  @override
  String mailDeleteConfirm(int count) {
    return '確定要刪除 $count 封信件嗎？\n刪除後無法復原。';
  }

  @override
  String mailDeleteSuccess(int count) {
    return '已刪除 $count 封信件';
  }

  @override
  String get mailDeleteFailed => '刪除失敗，請稍後再試';

  @override
  String get mailCancelSelection => '取消選取';

  @override
  String mailSelectedCount(int count) {
    return '已選取 $count 封';
  }

  @override
  String get moreOptions => '更多';

  @override
  String mailDeleteSelected(int count) {
    return '刪除 $count 封信件';
  }

  @override
  String get officialManagementTeam => '戀戀拾光管理團隊';

  @override
  String get rewardCampaignTitle => '活動禮物';

  @override
  String get rewardCampaignMissingData => '這封禮物信缺少活動資料，請稍後再試';

  @override
  String rewardCampaignClaimSuccess(int amount) {
    return '已領取 $amount 朵花花';
  }

  @override
  String get rewardCampaignAlreadyClaimed => '這份禮物已經領取過囉';

  @override
  String get rewardCampaignClaimFailed => '領取失敗，請稍後再試';

  @override
  String get rewardCampaignContains => '這封信裡有';

  @override
  String rewardCampaignFlowerAmount(int amount) {
    return '$amount 朵花花';
  }

  @override
  String rewardCampaignDeadline(String date) {
    return '領取期限：$date';
  }

  @override
  String get rewardCampaignClaiming => '領取中…';

  @override
  String get rewardCampaignClaimed => '已領取';

  @override
  String get rewardCampaignEnded => '活動已結束';

  @override
  String get rewardCampaignClaimButton => '領取禮物';

  @override
  String get mailDetailTitle => '信件';

  @override
  String mailSender(String name) {
    return '寄件者：$name';
  }

  @override
  String get mailCaseNumber => '案件編號';

  @override
  String get mailCopyCaseNumber => '複製案件編號';

  @override
  String get mailCaseNumberCopied => '已複製案件編號';

  @override
  String get profilePageAboutMe => '關於我';

  @override
  String get profilePageTabBio => '自我介紹';

  @override
  String get profilePageTabCharacters => '角色';

  @override
  String get profilePageTabMoments => '動態';

  @override
  String get profilePageEditProfile => '編輯個人檔案';

  @override
  String get profilePageFriends => '朋友';

  @override
  String get profilePageWorks => '作品';

  @override
  String get profilePageFollowing => '追蹤';

  @override
  String get profilePageFollowers => '追蹤者';

  @override
  String get profilePageHeartbeatDiary => '心動日記';

  @override
  String get profilePageEditCharacter => '編輯角色';

  @override
  String get profilePagePreviewCharacter => '預覽角色檔案';

  @override
  String get profilePageNoBio => '還沒有自我介紹';

  @override
  String get profilePageNoBioHint => '點一下寫下關於你的介紹。';

  @override
  String get profilePageCreateCharacter => '建立新角色';

  @override
  String get profilePageNoCharacters => '還沒有創建角色';

  @override
  String get profilePageNoCharactersHint => '開始創建你的第一位角色吧。';

  @override
  String get profilePageCharacterActions => '角色操作';

  @override
  String get profilePagePublic => '公開';

  @override
  String get profilePagePrivate => '私人';

  @override
  String get profilePageCreator => '創作者';

  @override
  String get profilePageSelectPostingIdentity => '選擇發布身分';

  @override
  String get profilePagePostAsCreator => '以創作者本人發布';

  @override
  String get profilePagePublicCharacter => '公開角色';

  @override
  String get profilePagePrivateCharacter => '私人角色';

  @override
  String get profilePagePleaseSignIn => '請先登入';

  @override
  String get profilePagePublishMoment => '發布動態';

  @override
  String get profilePageFilterAll => '全部';

  @override
  String get profilePageFilterCreator => '本人';

  @override
  String get profilePageFilterCharacter => '角色';

  @override
  String get profilePageMomentsLoadFailed => '動態讀取失敗';

  @override
  String get profilePageTryAgainLater => '請稍後再試一次。';

  @override
  String get profilePageNoCreatorMoments => '本人還沒有發布動態';

  @override
  String get profilePageNoCreatorMomentsHint => '以創作者身分發布的內容會顯示在這裡。';

  @override
  String get profilePageNoCharacterMoments => '旗下角色還沒有發布動態';

  @override
  String get profilePageNoCharacterMomentsHint => '以角色身分發布的內容會顯示在這裡。';

  @override
  String get profilePageNoMoments => '還沒有動態';

  @override
  String get profilePageNoMomentsHint => '你與旗下角色發布的動態會顯示在這裡。';

  @override
  String get profilePageDeleteMomentTitle => '刪除動態';

  @override
  String get profilePageDeleteMomentConfirm => '確定要永久刪除這篇動態嗎？';

  @override
  String get profilePageCancel => '取消';

  @override
  String get profilePageDelete => '刪除';

  @override
  String get profilePageMomentDeleted => '動態已刪除';

  @override
  String get profilePageDeleteFailed => '刪除失敗，請稍後再試';

  @override
  String get profilePageReferralCompleted => '星之邀約已完成';

  @override
  String profilePageInviter(String inviterId) {
    return '邀請人：$inviterId';
  }

  @override
  String get profilePageReferralRewardReceived => '雙方已獲得 50 花花';

  @override
  String get profilePageClaimed => '已領取';

  @override
  String profilePageInviterBound(String inviterId) {
    return '已綁定邀請人：$inviterId';
  }

  @override
  String get profilePageReferralProgressHint => '完成 15 句聊天後，雙方各獲得 50 花花';

  @override
  String get profilePageAlreadyCheckedIn => '今天已經簽到過囉';

  @override
  String get profilePageReferralBindFailed => '綁定失敗，請稍後再試';

  @override
  String get profilePageCharacterNotFound => '找不到這個角色的資料';

  @override
  String get periodGuideTitle => '生理期日記怎麼用？';

  @override
  String get periodGuideContent =>
      '① 先點選月曆上的日期。\n② 選擇「今天來了」、「仍在生理期」或「今天結束」。\n③ 勾選當天心情與身體狀態，也可以自行補充。\n④ 按下儲存，角色就能在聊天時理解你今天的狀態。\n\n預測日期會依你的歷史紀錄調整，僅供生活紀錄參考。';

  @override
  String get periodGotIt => '我知道了';

  @override
  String get periodSelectAtLeastOne => '請至少選擇一項紀錄';

  @override
  String get periodFutureDateError => '未來日期不能標記生理期狀態。';

  @override
  String get periodAlreadyOngoingError => '已有一筆進行中的生理期，請先將它結束。';

  @override
  String get periodNoOngoingError => '目前沒有進行中的生理期，請先選擇「今天來了」。';

  @override
  String get periodBeforeStartError => '日期不能早於本次生理期開始日。';

  @override
  String get periodEndBeforeStartError => '結束日期不能早於開始日期。';

  @override
  String periodRecordSaved(String date) {
    return '$date的紀錄已儲存';
  }

  @override
  String get periodSaveFailed => '儲存失敗，請稍後再試';

  @override
  String get periodDeleteTitle => '刪除這次生理期紀錄？';

  @override
  String get periodDeleteContent => '刪除後，週期平均與下次預測也會重新計算。';

  @override
  String get periodCancel => '取消';

  @override
  String get periodDelete => '刪除';

  @override
  String get periodNoOngoing => '目前沒有進行中的生理期';

  @override
  String periodDayCount(int count) {
    return '生理期第 $count 天';
  }

  @override
  String get periodHelp => '使用說明';

  @override
  String get periodAverageCycle => '平均週期';

  @override
  String get periodAverageDuration => '平均經期';

  @override
  String periodDays(int count) {
    return '$count 天';
  }

  @override
  String get periodNextPrediction => '下次預測';

  @override
  String get periodCalculatedAfterRecording => '紀錄後推算';

  @override
  String get periodInsufficientData => '目前資料不足，暫以 28 天週期、5 天經期推估。';

  @override
  String get periodPredictionDisclaimer => '依現有紀錄推估，日期僅供生活紀錄參考。';

  @override
  String get periodStartedToday => '今天來了';

  @override
  String get periodStillOngoing => '仍在生理期';

  @override
  String get periodEndedToday => '今天結束';

  @override
  String get periodDateNotReached => '這天還沒到喔～';

  @override
  String get periodDateBeforeStart => '這一天早於目前生理期的開始日期。';

  @override
  String get periodMoodOkay => '還不錯';

  @override
  String get periodMoodHappy => '開心';

  @override
  String get periodMoodLow => '低落';

  @override
  String get periodMoodUnwell => '難受';

  @override
  String get periodMoodIrritable => '煩躁';

  @override
  String get periodMoodTired => '疲倦';

  @override
  String get periodMoodAnxious => '焦慮';

  @override
  String get periodSymptomAbdominalPain => '腹痛';

  @override
  String get periodSymptomLowerBackPain => '腰痠';

  @override
  String get periodSymptomHeadache => '頭痛';

  @override
  String get periodSymptomBreastTenderness => '胸脹';

  @override
  String get periodSymptomSwelling => '水腫';

  @override
  String get periodSymptomSleepy => '想睡';

  @override
  String get periodSymptomIncreasedAppetite => '食慾增加';

  @override
  String get periodSymptomDigestiveDiscomfort => '腸胃不適';

  @override
  String periodDiaryTitle(String characterName) {
    return '$characterName的貼心日記';
  }

  @override
  String get periodLoadFailed => '讀取紀錄失敗，請稍後再試';

  @override
  String get periodWeekdaySun => '日';

  @override
  String get periodWeekdayMon => '一';

  @override
  String get periodWeekdayTue => '二';

  @override
  String get periodWeekdayWed => '三';

  @override
  String get periodWeekdayThu => '四';

  @override
  String get periodWeekdayFri => '五';

  @override
  String get periodWeekdaySat => '六';

  @override
  String get periodSaveInstruction => '選擇狀態後，請按最下方「儲存今日紀錄」才會正式保存。';

  @override
  String get periodTodayMood => '今天的心情（可複選）';

  @override
  String get periodMoodDescription => '這些是當天日記，不是貼到月曆上的圖示。';

  @override
  String get periodOtherMood => '其他心情';

  @override
  String get periodOtherMoodHint => '例如：委屈、沒安全感……';

  @override
  String get periodTodaySymptoms => '今天的身體狀態（可複選）';

  @override
  String get periodOtherSymptom => '其他身體狀態';

  @override
  String get periodOtherSymptomHint => '例如：怕冷、沒有胃口……';

  @override
  String periodNoteForCharacter(String characterName) {
    return '想讓 $characterName 知道的事（選填）';
  }

  @override
  String get periodNoteHint => '例如：今天想安靜休息，不想被催……';

  @override
  String get periodSaving => '儲存中…';

  @override
  String get periodSaveToday => '儲存今日紀錄';

  @override
  String get periodHistory => '歷史生理期';

  @override
  String get periodOngoing => '進行中';

  @override
  String periodTotalDays(int count) {
    return '共 $count 天';
  }

  @override
  String get periodDeleteRecord => '刪除紀錄';

  @override
  String get privateProfilePleaseSignIn => '請先登入';

  @override
  String privateProfileLoreLoadFailed(String error) {
    return '記憶碎片讀取失敗：$error';
  }

  @override
  String privateProfileWriteNewLore(int count, int limit) {
    return '撰寫新的記憶碎片（$count / $limit）';
  }

  @override
  String get privateProfileNoLore => '還沒有記憶碎片';

  @override
  String get privateProfileNoLoreHint => '可以在這裡整理測試設定、故事線索與角色的重要記憶。';

  @override
  String get privateProfileUntitledLore => '未命名碎片';

  @override
  String get privateProfileEdit => '編輯';

  @override
  String get privateProfileDelete => '刪除';

  @override
  String get privateProfileAddLore => '新增記憶碎片';

  @override
  String get privateProfileLoreTitle => '標題';

  @override
  String get privateProfileLoreTeaser => '簡短提示';

  @override
  String get privateProfileLoreContent => '完整內容';

  @override
  String get privateProfileLockLore => '鎖定碎片';

  @override
  String get privateProfileLockLoreHint => '私人角色目前只有創作者可見，此欄位仍會保留，方便角色公開後沿用。';

  @override
  String get privateProfileCancel => '取消';

  @override
  String get privateProfileTitleContentRequired => '請填寫標題與內容';

  @override
  String get privateProfileLoreAdded => '記憶碎片已新增';

  @override
  String get privateProfileAddFailed => '新增失敗，請稍後再試';

  @override
  String get privateProfilePublish => '發布';

  @override
  String get privateProfileDeleteLoreTitle => '刪除記憶碎片';

  @override
  String get privateProfileDeleteLoreConfirm => '確定要永久刪除這則記憶碎片嗎？';

  @override
  String get privateProfileLoreDeleted => '記憶碎片已刪除';

  @override
  String get privateProfileDeleteFailed => '刪除失敗，請稍後再試';

  @override
  String get privateProfileEditLore => '編輯記憶碎片';

  @override
  String get privateProfileSave => '儲存';

  @override
  String get editProfileBirthdayReminderTitle => '小提醒';

  @override
  String get editProfileBirthdayReminderContent =>
      '生日將影響角色生日祝福、生日禮物及相關活動。\n\n建議確認生日後再完成設定，\n以免影響後續生日獎勵。';

  @override
  String get editProfileGotIt => '知道了';

  @override
  String get editProfileBirthdayConfirmTitle => '確認生日';

  @override
  String get editProfileBirthdayConfirmContent =>
      '請確認生日是否正確。\n\n生日將用於生日祝福、生日禮物及相關活動。\n\n為避免生日獎勵遭到重複領取，生日完成設定後將無法再次修改。\n\n是否確定使用這個生日？';

  @override
  String get editProfileReturnToEdit => '返回修改';

  @override
  String get editProfileConfirmSetting => '確認設定';

  @override
  String get editProfileDefaultNickname => '初識的旅人';

  @override
  String get editProfileNoChanges => '沒有需要儲存的變更';

  @override
  String editProfileCreateFailed(String error) {
    return '建立資料失敗：$error';
  }

  @override
  String editProfileAvatarNumber(int number) {
    return '頭像 $number';
  }

  @override
  String get editProfileImageSelectionFailed => '選擇圖片失敗，請重新選擇一張圖片';

  @override
  String get editProfileCancel => '取消';

  @override
  String get editProfileConfirm => '確定';

  @override
  String get editProfileImageProcessingFailed => '圖片處理失敗，請重新選擇一張圖片';

  @override
  String editProfileLoadFailed(String error) {
    return '載入資料失敗：$error';
  }

  @override
  String get editProfileBioLabel => '自我介紹';

  @override
  String get editProfileBioHelper => '簡單介紹自己或你的創作風格';

  @override
  String get editProfileBioHint => '例如：喜歡創作奇幻、病嬌與沉浸式戀愛角色。';

  @override
  String get editProfileUserNotFound => '找不到使用者';

  @override
  String get editProfileGenerateIdFailed => '產生玩家 ID 失敗，請再試一次';

  @override
  String get editProfileSignedInUserNotFound => '找不到目前登入的使用者';

  @override
  String editProfileAvatarReadFailed(int statusCode) {
    return '讀取頭像失敗，狀態碼：$statusCode';
  }

  @override
  String editProfileAvatarFileNotFound(String path) {
    return '找不到選取的頭像檔案：$path';
  }

  @override
  String get editProfileAvatarEmpty => '頭像圖片資料是空的';

  @override
  String get chatPageSendFailed => '送出失敗，請稍後再試';

  @override
  String get chatPageRegenerateFailed => '重新生成失敗，原本的訊息已保留，請再試一次。';

  @override
  String get chatPageRegenerating => '正在重新思考...';

  @override
  String get chatPageThinkingTooLong => '他似乎在沉思，請稍後再試……';

  @override
  String get chatPageAlreadyReplying => '他正在回覆中，請稍候一下，不要重複送出';

  @override
  String get chatPageMediaUploadFailed => '媒體上傳失敗，請再試一次';

  @override
  String get chatPageReportReceived => '感謝你的回報，我們會盡快確認';

  @override
  String chatPageMessagesDeleted(int count) {
    return '已成功刪除 $count 則訊息';
  }

  @override
  String chatPageSelectPhotoFailed(String error) {
    return '無法選擇照片：$error';
  }

  @override
  String get chatPageRecordingNotFound => '找不到錄音檔案';

  @override
  String get chatPageRecordingEmpty => '錄音檔案是空的';

  @override
  String chatPageAudioPlaybackFailed(String error) {
    return '播放音訊失敗：$error';
  }

  @override
  String get chatPageMicrophonePermissionRequired => '需要麥克風權限才能錄音';

  @override
  String chatPageStartRecordingFailed(String error) {
    return '無法開始錄音：$error';
  }

  @override
  String get chatPageRecordingCreationFailed => '錄音檔案建立失敗，請重新錄製';

  @override
  String chatPageRecordingFailed(String error) {
    return '錄音失敗：$error';
  }

  @override
  String get chatPageRecordingNotFoundRetry => '找不到錄音檔案，請重新錄製';

  @override
  String get chatPageRecordingEmptyRetry => '錄音檔案是空的，請重新錄製';

  @override
  String get chatPageNoRecordingToSend => '沒有可傳送的錄音';

  @override
  String chatPagePointCost(int count) {
    return '$count 點';
  }

  @override
  String get chatPageVoiceUploading => '語音上傳中……';

  @override
  String get chatPageChangeWatermarkColor => '更換浮水印顏色';

  @override
  String chatPageMinutesSeconds(int minutes, int seconds) {
    return '$minutes 分 $seconds 秒';
  }

  @override
  String chatPageSeconds(int seconds) {
    return '$seconds 秒';
  }

  @override
  String get characterEditSelectSupportingCharacter => '請選擇配角。';

  @override
  String get characterEditSelectGender => '請選擇角色性別。';

  @override
  String get characterEditCharacterSettings => '角色設定';

  @override
  String get characterEditWorldview => '世界觀';

  @override
  String get characterEditSettingsMinLength => '角色設定至少需要填寫 10 字。';

  @override
  String get characterEditWorldviewMinLength => '世界觀至少需要填寫 20 字。';

  @override
  String get characterEditSupportingCharacters => '配角';

  @override
  String get characterEditCharacterImage => '角色圖片';

  @override
  String get characterEditWorldviewHint => '描述世界背景、歷史、時代、地區、勢力、制度、科技、魔法與世界規則。';

  @override
  String get characterEditSettingsHint =>
      '描述角色個性、價值觀、思考方式、情緒反應、行為習慣、說話方式與核心信念。';

  @override
  String get characterEditUnknownCharacter => '未知角色';

  @override
  String get characterEditEditSupportingCharacter => '編輯配角';

  @override
  String get characterEditAddSupportingCharacter => '新增配角';

  @override
  String get characterEditSupportingCharacterName => '配角名稱';

  @override
  String get characterEditGender => '性別';

  @override
  String get characterEditMale => '男性';

  @override
  String get characterEditFemale => '女性';

  @override
  String get characterEditOther => '其他';

  @override
  String get characterEditAge => '年齡';

  @override
  String get characterEditIdentityOccupation => '身分／職業';

  @override
  String get characterEditRelationshipWithMain => '與主角色的關係';

  @override
  String get characterEditRelationshipHint => '描述與主角色的過往、立場、情感、秘密與目前關係。';

  @override
  String get characterEditCharacterProfile => '人物設定';

  @override
  String get characterEditCharacterProfileHint =>
      '描述個性、外貌、習慣、價值觀、能力、喜好、地雷與重要經歷。';

  @override
  String get characterEditSpeakingStyle => '說話語氣';

  @override
  String get characterEditSpeakingStyleHint => '例如：語速快、愛吐槽、說話直接。';

  @override
  String get characterEditSupportingNameRequired => '請填寫配角名稱。';

  @override
  String get characterEditSupportingGenderRequired => '請選擇配角性別。';

  @override
  String get characterEditProfileRequired => '請填寫人物設定。';

  @override
  String get characterEditRelationshipTooLong => '與主角色的關係已超過 1,500 字。';

  @override
  String get characterEditProfileTooLong => '人物設定已超過 1,500 字。';

  @override
  String get characterEditSave => '儲存';

  @override
  String get characterEditAdd => '新增';

  @override
  String get creatorProfileNoBio => '尚未填寫自我介紹';

  @override
  String get creatorProfileNoBioHint => '這位創作者還沒有留下介紹。';

  @override
  String get creatorProfileNoCreatorMoments => '創作者還沒有發布動態';

  @override
  String get creatorProfileNoCreatorMomentsHint => '以創作者本人身分發布的公開內容會顯示在這裡。';

  @override
  String get creatorProfileNoCharacterMoments => '旗下角色還沒有發布動態';

  @override
  String get creatorProfileNoCharacterMomentsHint => '旗下公開角色發布的內容會顯示在這裡。';

  @override
  String get creatorProfileNoPublicMoments => '還沒有公開動態';

  @override
  String get creatorProfileNoPublicMomentsHint => '創作者本人與旗下角色發布的公開動態會顯示在這裡。';

  @override
  String get creatorProfilePublicWorks => '公開作品';

  @override
  String get creatorProfileLikesReceived => '獲得喜歡';

  @override
  String get creatorProfileFollow => '追蹤';

  @override
  String get creatorProfileFollowing => '已追蹤';

  @override
  String get creatorProfileUnfollowed => '已取消追蹤';

  @override
  String creatorProfileFollowedCreator(String creatorName) {
    return '已追蹤 $creatorName';
  }

  @override
  String get creatorProfileOperationFailed => '操作失敗，請稍後再試';

  @override
  String creatorProfileWorksLoadFailed(String error) {
    return '讀取作品失敗：$error';
  }

  @override
  String get characterProfileShareInvitation => '一封來自《戀戀拾光》的相遇邀請';

  @override
  String characterProfileShareCreator(String creatorName) {
    return '創作者：$creatorName';
  }

  @override
  String characterProfileShareMessage(String characterName) {
    return '在《戀戀拾光》搜尋「$characterName」，開始這段只屬於你們的故事。';
  }

  @override
  String get characterProfileInvitationLabel => '角色邀請卡';

  @override
  String characterProfileCardCreator(String creatorName) {
    return '創作者  $creatorName';
  }

  @override
  String get characterProfileCardSearchHint => '搜尋角色，開始相遇';

  @override
  String get characterProfileScanToDownload => '掃描下載';

  @override
  String characterProfileShareTitle(String characterName) {
    return '分享角色「$characterName」';
  }

  @override
  String characterProfileShareSubject(String characterName) {
    return '來《戀戀拾光》認識 $characterName';
  }

  @override
  String get characterProfileShareFailed => '邀請卡產生失敗，請稍後再試';

  @override
  String get characterProfilePrivateShareUnavailable => '私人角色目前無法分享';

  @override
  String get characterProfileShareCard => '分享邀請卡';

  @override
  String get characterProfileShareCharacter => '分享角色';

  @override
  String get characterProfileReportCharacter => '檢舉角色';

  @override
  String get characterProfileTranslate => '翻譯';

  @override
  String get loginMethodInfoTooltip => '登入方式說明';

  @override
  String get characterEditCoreSetting => '角色核心設定';

  @override
  String get characterEditCoreSettingHint =>
      '請描述角色的個性、行為模式、待人互動方式及說話語氣。\n\n例如：他外表冷淡寡言，實際十分細心。與陌生人保持距離，面對喜歡的人會用行動照顧對方，說話簡短直接，不會使用過度甜膩或輕浮的稱呼。';

  @override
  String get characterEditNameDescription => '這是角色公開顯示的名稱，完成建立後系統會自動產生角色用戶名。';

  @override
  String get characterEditNameHint => '請輸入角色名稱';

  @override
  String get characterEditAgeDescription => '設定角色的年齡，也可以依世界觀填寫外表年齡。';

  @override
  String get characterEditAgeHint => '例如：25';

  @override
  String get characterEditOccupationDescription => '角色目前的身分或職業，例如學生、醫生、騎士或企業家。';

  @override
  String get characterEditBirthdayDescription => '設定角色的生日，可填寫四位數或使用斜線分隔月份與日期。';

  @override
  String get characterEditBirthdayHint => '例如：0825 或 08/25';

  @override
  String get characterEditHeightDescription => '設定角色的身高，單位為公分。';

  @override
  String get characterEditHeightHint => '例如：182';

  @override
  String get characterEditGenderDescription => '系統會依照角色性別使用合適的代名詞。';

  @override
  String get characterEditAppearanceDescription => '描述角色的五官、髮型、穿著與其他外貌特徵。';

  @override
  String get characterEditPlayerIdentityDescription =>
      '設定玩家在故事中的身分，例如助理、同學或青梅竹馬。';

  @override
  String get characterEditWorldviewDescription =>
      '描述故事發生的時代、地點、社會背景與特殊規則。此內容將公開顯示於角色頁的「角色簡介」，請避免填寫不希望玩家提前得知的秘密或劇情。';

  @override
  String get characterEditStorySummaryDescription => '用一句話簡短介紹這段故事，方便快速了解角色情境。';

  @override
  String get characterEditStorySummaryHint => '例如：與冷面醫生從契約關係開始的戀愛故事';

  @override
  String get characterEditInitialStoryDescription => '玩家第一次進入聊天室時，會先看到的故事情境。';

  @override
  String get characterEditFirstLineDescription => '角色第一次見到玩家時說出的第一句話。';

  @override
  String get characterEditCustomStatusBar => '劇情狀態欄（選填）';

  @override
  String get characterEditCustomStatusBarDescription =>
      '僅套用於劇情模式與沉浸模式。可設定回覆結尾固定顯示的角色狀態、地點、服裝或關係資訊；留空時不會產生狀態欄。';

  @override
  String get characterProfileCharacterIntro => '角色簡介';

  @override
  String get characterProfileNoIntroduction => '創作者尚未填寫角色簡介';

  @override
  String get characterProfileViewMore => '查看更多';

  @override
  String get characterProfileCollapse => '收起來';

  @override
  String get characterEditSelectedTagOrder => '拖曳已選標籤以調整顯示順序';

  @override
  String get mailActivityGiftFallback => '活動禮物';

  @override
  String get mailFilterAll => '全部';

  @override
  String get mailFilterCollected => '珍藏';

  @override
  String get mailCollectedEmptyTitle => '目前還沒有收藏信件';

  @override
  String get mailCollectedEmptyHint => '打開想珍藏的信件，點擊右上角收藏即可。';

  @override
  String get mailQixiLimitedBadge => '七夕限定';

  @override
  String get mailQixiThreeDayPromise => '戀戀七夕・三日之約';

  @override
  String mailQixiFromCharacter(String characterName) {
    return '來自 $characterName 的七夕信';
  }

  @override
  String mailFromCharacter(String characterName) {
    return '來自 $characterName';
  }

  @override
  String get mailQixiCollectionLabel => '2026 七夕限定收藏';

  @override
  String get mailShareGenerating => '正在製作分享圖片……';

  @override
  String mailShareQixiMessage(String characterName) {
    return '我收到了 $characterName 寫來的七夕限定信';
  }

  @override
  String get mailShareDefaultMessage => '來自《戀戀拾光》的信件';

  @override
  String get mailShareImageFailed => '分享圖片產生失敗，請稍後再試';

  @override
  String get mailCollectedSuccess => '已收藏這封信';

  @override
  String get mailCollectedCancelled => '已取消收藏';

  @override
  String get mailCollectedUpdateFailed => '收藏狀態更新失敗，請稍後再試';

  @override
  String get mailRemoveCollectionTooltip => '取消收藏';

  @override
  String get mailAddCollectionTooltip => '收藏信件';

  @override
  String get mailShareTooltip => '分享信件';

  @override
  String mailQixiDayNumber(int day) {
    return '第 $day 日';
  }

  @override
  String get mailQixiDetailTitle => '七夕限定信件';

  @override
  String get mailQixiShareTooltip => '分享七夕信件';

  @override
  String get qixiMaxThreeFriends => '本次活動最多只能選擇 3 位好友角色';

  @override
  String get qixiLoginRequired => '請先登入後再參加七夕活動';

  @override
  String get qixiOutsideEventPeriod => '目前不在七夕活動期間';

  @override
  String get qixiSelectAtLeastOne => '請先選擇至少一位好友角色';

  @override
  String get qixiMysteryCharacter => '神秘角色';

  @override
  String qixiOpeningStory(String characterName) {
    return '（七夕將近，沉睡在夜色深處的星河悄然甦醒。散落的星光沿著天際緩緩匯聚，像是在等待兩個願意赴約的人，寫下彼此的名字。）\n\n（傳說，鵲橋只會為真正想要相見的人亮起。當你與「$characterName」的名字同時出現在星河之上，一道微光穿過夜幕，落進這間只屬於你們的聊天室。）\n\n（從此刻起，你們擁有了一場「七夕三日之約」。不必連續，也不必刻意準備盛大的告白；只要在活動期間，選擇三個不同的日子回到這裡，與對方分享一句問候、一段心情，或一件今天發生的小事。）\n\n（每一次成功相遇，都會讓鵲橋上的一點星光亮起。當三日星光全部點亮，這些散落在對話裡的心意與回憶，將在第三個完成日結束後，化為一封只寫給你的七夕限定信件。）\n\n（此刻，第一縷星光已經落下。鵲橋的另一端，「$characterName」似乎也收到了這場約定。）\n\n——七夕三日之約，現在開始。';
  }

  @override
  String get qixiRoomOpenedLastMessage => '七夕三日之約已開啟';

  @override
  String get qixiCompanionSlotsFull => '七夕同行名額已經選滿了';

  @override
  String get qixiSingleRoomOpened => '七夕專屬聊天室已開啟';

  @override
  String qixiMultipleRoomsOpened(int count) {
    return '$count 間七夕專屬聊天室已開啟';
  }

  @override
  String get qixiCreateRoomFailed => '建立七夕聊天室失敗，請稍後再試';

  @override
  String get qixiEventStartsAt => '活動將於 8/19 00:00 開始';

  @override
  String get qixiEventActiveUntil => '活動進行中・8/26 23:59 截止';

  @override
  String get qixiEventEnded => '本次七夕活動已結束';

  @override
  String get qixiEventHeroTitle => '戀戀七夕・與你共赴鵲橋';

  @override
  String get qixiCharacterSelected => '已選定';

  @override
  String get qixiFriendListLoadFailed => '好友名單讀取失敗，請稍後再試';

  @override
  String get qixiNoFriendCharacters => '目前還沒有好友角色';

  @override
  String get qixiNoFriendCharactersHint => '先去邂逅喜歡的角色，再回來共赴鵲橋吧！';

  @override
  String get qixiLoadingCharacter => '正在讀取角色資料……';

  @override
  String get qixiEventPageTitle => '七夕限定活動';

  @override
  String get qixiEventRules =>
      '活動期間任選 3 個不同日期，在七夕限定聊天室傳送訊息並成功收到角色回覆，即可點亮三日星光。限定信件將於第三個完成日結束後寄出。活動日期與每日進度均以台灣時間（UTC+8）為準。';

  @override
  String qixiSelectCompanions(int count) {
    return '選擇同行角色（$count/3）';
  }

  @override
  String get qixiSelectionLockedHint => '最多可選擇 3 位已添加好友的角色；選定後不可更換。';

  @override
  String get qixiConfirmCompanions => '確認同行角色';

  @override
  String get encounterDailyQuote1 => '今天，也許會遇見新的故事。';

  @override
  String get encounterDailyQuote2 => '今天，讓心動先開口。';

  @override
  String get encounterDailyQuote3 => '今天，也許有人正等著與你相遇。';

  @override
  String get encounterDailyQuote4 => '今天，試著走進一段新的故事。';

  @override
  String get encounterDailyQuote5 => '今天，會遇見怎樣的心動呢？';

  @override
  String get encounterDailyQuote6 => '今天，也替自己留一點期待。';

  @override
  String get encounterDailyQuote7 => '今天，新的相遇正在發生。';

  @override
  String get encounterDailyQuote8 => '今天，也許命運會帶來一點驚喜。';

  @override
  String get encounterDailyQuote9 => '今天，讓一場相遇慢慢開始。';

  @override
  String get encounterDailyQuote10 => '今天，也許會有人讓你停下腳步。';

  @override
  String get encounterDailyQuote11 => '今天，想遇見什麼樣的人？';

  @override
  String get encounterDailyQuote12 => '今天，別錯過悄悄靠近的緣分。';

  @override
  String get encounterJoinedToday => '今天加入戀戀拾光';

  @override
  String get encounterPopularChats => '最近很多人在聊天';

  @override
  String get qixiBannerActiveUntil => '限時開啟・8/26 23:59 截止';

  @override
  String get qixiBannerStartsAt => '8/19 限定開啟';

  @override
  String get encounterRecentlyArrived => '最近來到戀戀拾光';

  @override
  String get encounterRecentlyArrivedPlain => '最近來到戀戀拾光';

  @override
  String get encounterViewMore => '查看更多';

  @override
  String get encounterLovePrompt => '今天想談什麼戀愛？';

  @override
  String get encounterNoCharacters => '目前還沒有角色';

  @override
  String get encounterAllLoveTags => '全部戀愛標籤';

  @override
  String get chatQixiLetterSent => '限定信件已寄出';

  @override
  String get chatQixiLetterPendingTonight => '三日星光已點亮・今夜過後寄出信件';

  @override
  String get chatQixiTodayCompleted => '今日星光已點亮';

  @override
  String get chatQixiTodayNotCompleted => '今日尚未完成';

  @override
  String get chatQixiPromiseTitle => '戀戀七夕・三日之約';

  @override
  String chatQixiStarProgress(int count) {
    return '星光 $count/3';
  }

  @override
  String get chatQixiProgressRule =>
      '任選三日完成聊天，即可點亮星光。限定信件將於第三日結束後寄出；每日進度以台灣時間（UTC+8）計算。';

  @override
  String chatQixiDayNumber(int day) {
    return '第 $day 日';
  }

  @override
  String get chatWebPurchaseUnavailable => '網頁版目前不提供儲值服務，請使用《戀戀拾光》App 購買花花或訂閱。';

  @override
  String get chatAiThinkingTimeout => '他似乎在沉思，請稍後再試……';

  @override
  String get chatAiResponseBlocked => '他的思緒似乎受到干擾了，請換個溫和的說法再試一次。';

  @override
  String get chatRecordingStartFailed => '無法開始錄音，請稍後再試。';

  @override
  String get chatRecordingPlaybackFailed => '播放錄音失敗，請稍後再試。';

  @override
  String get chatRoomNotReady => '聊天室尚未準備完成，請稍後再試。';

  @override
  String get chatRegenerateLimitReached => '今日重新生成次數已用完';

  @override
  String get chatTypingIndicator => '對方正在輸入……';

  @override
  String get chatRegenerateCountSyncFailed => '重新生成成功，但次數同步失敗，請稍後重新整理。';

  @override
  String get chatRoomNotFound => '找不到這個角色的聊天室';

  @override
  String get momentsSearchTooltip => '搜尋拾光牆';

  @override
  String get momentsCreatorNotFound => '找不到這位創作者的資料';

  @override
  String get momentCommentLoadFailed => '留言載入失敗，請稍後再試';

  @override
  String get momentCollapseReplies => '收起回覆';

  @override
  String momentViewOtherReplies(int count) {
    return '查看其他 $count 則回覆';
  }

  @override
  String get momentSwitchCommentIdentity => '切換留言身分';

  @override
  String get momentSendCommentTooltip => '送出留言';

  @override
  String get momentShareCharactersLoadFailed => '讀取聊天角色失敗，請稍後再試';

  @override
  String get momentReportLoginRequired => '請先登入後再檢舉貼文';

  @override
  String get momentReportSubmitted => '檢舉已送出，我們會進行審核';

  @override
  String get momentSelectShareCharacter => '選擇一位聊過天的角色分享這則動態';

  @override
  String get momentTagCharacterUnavailable => '這個標記沒有連結到角色檔案';

  @override
  String get momentCharacterNotFound => '找不到角色資料';

  @override
  String get appUpdateTitle => '發現新版本';

  @override
  String get appUpdateMessage => '戀戀拾光有新的版本可以更新囉。更新後可以獲得最新功能與修正。';

  @override
  String get appUpdateLater => '稍後再說';

  @override
  String get appUpdateGo => '前往更新';

  @override
  String get appUpdateCurrentVersion => '目前版本';

  @override
  String get appUpdateLatestVersion => '最新版本';

  @override
  String get appUpdateStoreOpenFailed => '目前無法開啟商店頁面，請稍後再試。';

  @override
  String get auth_error_requires_recent_login => '登入狀態已過期，請重新登入後再更改密碼。';

  @override
  String get auth_error_too_many_requests => '嘗試次數過多，請稍後再試。';

  @override
  String get auth_error_network_failed => '目前網路連線不穩定，請稍後再試。';

  @override
  String get change_password_failed => '更改密碼失敗，請稍後再試。';

  @override
  String get change_password_account_not_found => '找不到目前登入帳號，請重新登入後再試。';

  @override
  String get change_password_not_password_account =>
      '此帳號不是使用 Email 密碼登入，無法在此變更密碼。';

  @override
  String get change_password_same_as_current => '新密碼不能與目前密碼相同。';

  @override
  String get change_password_success_title => '密碼已更新';

  @override
  String get change_password_success_message => '新的密碼已經設定完成，下次登入請使用新密碼。';

  @override
  String get change_password_title => '更改密碼';

  @override
  String get change_password_security_title => '帳號安全';

  @override
  String get change_password_description => '請先輸入目前密碼完成身分驗證，再設定新的登入密碼。';

  @override
  String get change_password_current_label => '目前密碼';

  @override
  String get change_password_current_required => '請輸入目前密碼';

  @override
  String get change_password_new_label => '新密碼';

  @override
  String get change_password_new_required => '請輸入新密碼';

  @override
  String get change_password_new_min_length => '新密碼至少需要 6 個字元';

  @override
  String get change_password_confirm_label => '確認新密碼';

  @override
  String get change_password_confirm_required => '請再次輸入新密碼';

  @override
  String get change_password_mismatch => '兩次輸入的新密碼不一致';

  @override
  String get change_password_hint => '密碼至少 6 個字元。更改完成後，其他裝置下次重新登入時需使用新密碼。';

  @override
  String get character_npc_add => '＋ 新增配角';

  @override
  String character_npc_added_count(int count) {
    return '已加入的配角 $count';
  }

  @override
  String get character_npc_unnamed => '未命名配角';

  @override
  String get character_npc_title => '配角設定';

  @override
  String get character_npc_description => '建立會在故事裡登場的重要人物，讓角色世界更完整。';

  @override
  String get character_npc_empty_title => '目前尚未新增配角';

  @override
  String get character_npc_empty_description => '新增後可以在這裡查看、編輯與管理配角設定。';

  @override
  String character_npc_age(String age) {
    return '$age歲';
  }

  @override
  String character_npc_relationship_with_main(String relationship) {
    return '與主角色：$relationship';
  }

  @override
  String get character_management_login_required => '請先登入系統';

  @override
  String get character_management_character_tab => '角色';

  @override
  String get character_management_creator_tab => '創作者';

  @override
  String get character_management_blocked_characters_empty =>
      '若你暫停與角色聯繫，會顯示在這裡。';

  @override
  String get character_management_blocked_creators_load_failed => '讀取封鎖創作者失敗';

  @override
  String get character_management_blocked_creators_empty => '若你封鎖創作者，會顯示在這裡。';

  @override
  String get character_management_creator_fallback => '創作者';

  @override
  String get character_management_blocked_creator_status => '已封鎖創作者';

  @override
  String get character_management_blocked_creator_description =>
      '其公開角色與後續新增角色不會出現在推薦中。';

  @override
  String get character_management_unblock_creator_title => '解除封鎖創作者';

  @override
  String character_management_unblock_creator_confirm(String creatorName) {
    return '確定要解除封鎖「$creatorName」嗎？\n\n解除後，這位創作者與其角色可能會再次出現在推薦內容中。你先前「單獨封鎖」的角色仍會維持封鎖。';
  }

  @override
  String character_management_unblock_creator_success(String creatorName) {
    return '已解除封鎖「$creatorName」';
  }

  @override
  String get character_management_unblock_creator_failed => '解除封鎖失敗，請稍後再試';

  @override
  String get character_management_title => '角色管理';

  @override
  String get character_management_subtitle => '管理暫停聯繫的角色';

  @override
  String get character_management_character_fallback => '角色';

  @override
  String get character_management_blocked_character_status => '暫停聯繫中';

  @override
  String get character_management_blocked_character_description =>
      '暫停對話與通知，不會刪除相關資料。';

  @override
  String character_management_unblock_character_confirm(String charName) {
    return '確定要解除封鎖「$charName」嗎？解除後，相關內容可能會再次顯示。';
  }

  @override
  String get creator_follow_following_title => '我追蹤的創作者';

  @override
  String get creator_follow_followers_title => '追蹤我的玩家';

  @override
  String creator_follow_load_failed(String error) {
    return '讀取失敗：$error';
  }

  @override
  String get creator_follow_empty_following_title => '還沒有追蹤創作者';

  @override
  String get creator_follow_empty_followers_title => '目前還沒有追蹤者';

  @override
  String get creator_follow_empty_following_description =>
      '在角色檔案或創作者工作坊追蹤喜歡的創作者吧。';

  @override
  String get creator_follow_empty_followers_description => '當其他玩家追蹤你時，會顯示在這裡。';

  @override
  String get creator_follow_unknown_player => '未知玩家';

  @override
  String creator_follow_player_id(String playerId) {
    return 'ID：$playerId';
  }

  @override
  String get creator_follow_no_player_id => '尚未設定玩家 ID';

  @override
  String get creator_follow_following => '已追蹤';

  @override
  String get creator_follow_unfollow_title => '取消追蹤';

  @override
  String get creator_follow_unfollow_confirm => '確定要取消追蹤這位創作者嗎？';

  @override
  String get creator_follow_unfollow => '取消追蹤';

  @override
  String interaction_history_load_failed(String error) {
    return '讀取失敗：$error';
  }

  @override
  String get creator_profile_report_creator => '檢舉創作者';

  @override
  String get creator_profile_block_creator => '封鎖創作者';

  @override
  String get creator_profile_report_login_required => '請先登入後再檢舉創作者';

  @override
  String get creator_profile_report_self_not_allowed => '無法檢舉自己的創作者頁面';

  @override
  String creator_profile_report_reason_prompt1(String creatorName) {
    return '請選擇檢舉「$creatorName」的原因：';
  }

  @override
  String get creator_profile_report_reason_inappropriate => '不當或違規內容';

  @override
  String get creator_profile_report_reason_harassment => '騷擾、攻擊或仇恨內容';

  @override
  String get creator_profile_report_reason_impersonation => '冒充他人或偽造身分';

  @override
  String get creator_profile_report_reason_spam => '垃圾內容或惡意宣傳';

  @override
  String get creator_profile_report_success => '已收到檢舉，感謝你的回報';

  @override
  String get creator_profile_report_failed => '檢舉送出失敗，請稍後再試';

  @override
  String get creator_profile_block_login_required => '請先登入後再封鎖創作者';

  @override
  String get creator_profile_block_self_not_allowed => '無法封鎖自己';

  @override
  String creator_profile_block_confirm(String creatorName) {
    return '確定要封鎖「$creatorName」嗎？\n\n封鎖後，你將不會再看到這位創作者的公開頁面，目前由他建立的公開角色也會一併加入封鎖名單。';
  }

  @override
  String get creator_profile_block_confirm_button => '確認封鎖';

  @override
  String creator_profile_block_success(String creatorName) {
    return '已封鎖「$creatorName」';
  }

  @override
  String get creator_profile_block_failed => '封鎖失敗，請稍後再試';

  @override
  String get creator_scene_edit_title_edit => '編輯劇場';

  @override
  String get creator_scene_edit_title_add => '新增劇場';

  @override
  String get creator_scene_edit_heading_edit => '調整這段故事的入口';

  @override
  String get creator_scene_edit_heading_add => '寫下一個新的故事入口';

  @override
  String get creator_scene_edit_scene_title_label => '劇場標題';

  @override
  String get creator_scene_edit_scene_title_hint => '例如：雨夜重逢';

  @override
  String get creator_scene_edit_description_label => '場景說明';

  @override
  String get creator_scene_edit_description_hint => '描述故事發生的時間、地點、關係與情境。';

  @override
  String get creator_scene_edit_opening_label => '角色開場';

  @override
  String get creator_scene_edit_opening_hint => '寫下角色進入這段劇情時的第一個反應或第一句話。';

  @override
  String get creator_scene_edit_opening_note =>
      '角色開場會作為這段劇場的第一幕；後續對話仍會以角色原本人設為核心繼續。';

  @override
  String get creator_scene_edit_save_changes => '儲存修改';

  @override
  String get creator_scene_edit_save_scene => '儲存劇場';

  @override
  String get creator_scene_edit_error_title_required => '請先填寫劇場標題。';

  @override
  String get creator_scene_edit_error_description_required => '請先填寫場景說明。';

  @override
  String get creator_scene_edit_error_opening_required => '請先填寫角色開場。';

  @override
  String get creator_scene_edit_save_failed => '儲存失敗，請稍後再試。';

  @override
  String get creator_scene_delete_title => '刪除劇場？';

  @override
  String get creator_scene_delete_target_fallback => '這個劇場';

  @override
  String creator_scene_delete_confirm(String sceneTitle) {
    return '確定要刪除「$sceneTitle」嗎？刪除後無法復原。';
  }

  @override
  String get creator_scene_delete_failed => '刪除失敗，請稍後再試。';

  @override
  String get creator_scene_empty_title => '還沒有創作者劇場';

  @override
  String creator_scene_empty_description(String characterName) {
    return '替 $characterName 寫下不同世界線，\n讓玩家可以從另一段故事開始。';
  }

  @override
  String get creator_scene_add => '新增劇場';

  @override
  String get creator_scene_unnamed => '未命名劇場';

  @override
  String creator_scene_opening(String opening) {
    return '角色開場：$opening';
  }

  @override
  String get creator_scene_edit => '編輯';

  @override
  String get creator_scene_delete => '刪除';

  @override
  String get creator_scene_title => '創作者劇場';

  @override
  String get creator_scene_character_unavailable => '目前無法讀取角色資料。';

  @override
  String get creator_scene_load_failed => '劇場讀取失敗，請稍後再試。';

  @override
  String get creator_scene_heading => '為角色建立不同故事入口';

  @override
  String get custom_scene_edit_heading_edit => '調整這段只屬於你的故事';

  @override
  String get custom_scene_edit_heading_add => '寫下一個只屬於這間聊天室的故事';

  @override
  String get custom_scene_edit_description_hint => '描述故事發生的時間、地點、關係與你想開始的情境。';

  @override
  String get custom_scene_edit_note =>
      '自行創建的劇場沒有預設角色開場。開始後，角色會依照場景說明與原本人設進入故事。';

  @override
  String get moment_create_no_mentionable_characters => '目前沒有可以標記的角色。';

  @override
  String get moment_create_mention_my_characters => '標記我的角色';

  @override
  String get moment_create_no_matching_characters => '找不到符合的角色';

  @override
  String get moment_create_my_character => '我的角色';

  @override
  String get moment_create_friend_character => '好友角色';

  @override
  String get moment_create_public_visibility_hint => '動態將顯示在拾光牆上';

  @override
  String get moment_create_private_visibility_hint => '只有專屬範圍內可見';

  @override
  String get moment_create_add_image => '添加圖片';

  @override
  String get moment_create_mention_character => '提及角色';

  @override
  String get moment_edit_content_hint => '分享你的心情...';

  @override
  String get moment_forward_chat_preview => '【轉發了一則動態】';

  @override
  String get feedback_image_too_large => '圖片大小不能超過 10 MB';

  @override
  String get feedback_image_pick_failed => '無法選擇圖片，請稍後再試';

  @override
  String get feedback_category_general => '一般問題';

  @override
  String get feedback_category_bug => 'Bug 回報';

  @override
  String get feedback_category_suggestion => '功能建議';

  @override
  String get feedback_category_flower => '花花點數問題';

  @override
  String get feedback_category_payment => '儲值／付款問題';

  @override
  String get feedback_category_ai_reply => 'AI 回覆異常';

  @override
  String get feedback_category_character_report => '角色檢舉';

  @override
  String get feedback_category_moment_report => '貼文檢舉';

  @override
  String get feedback_screenshot_required_error => '此類問題請附上畫面截圖，方便我們確認狀況';

  @override
  String get feedback_login_required => '請先登入後再送出回報';

  @override
  String get feedback_mail_received_title => '【案件已建立】已收到你的回報';

  @override
  String feedback_mail_received_body(String caseNumber) {
    return '我們已收到你的回報，會盡快協助確認。\n\n案件編號：$caseNumber\n\n若客服有進一步回覆，會再透過戀戀拾光信箱通知你。';
  }

  @override
  String get feedback_submit_success => '回報已成功送出，謝謝你的意見！';

  @override
  String get feedback_submit_failed => '送出失敗，請確認網路後再試';

  @override
  String get feedback_category_section_title => '問題類型';

  @override
  String get feedback_reported_content_title => '被回報的內容';

  @override
  String get feedback_screenshot_required_title => '問題截圖（必填）';

  @override
  String get feedback_image_optional_title => '附加圖片（選填）';

  @override
  String get feedback_screenshot_required_description =>
      '請附上問題發生時的畫面截圖，方便官方確認實際狀況。';

  @override
  String get feedback_image_optional_description => '若有相關畫面，也可以附上截圖協助官方確認。';

  @override
  String get feedback_footer_message => '您的意見將協助我們持續優化遊戲體驗，謝謝您！';

  @override
  String get feedback_select_image_semantics => '選擇回報圖片';

  @override
  String get feedback_opening_gallery => '開啟相簿中…';

  @override
  String get feedback_select_image_upload => '點擊此處選擇圖片上傳';

  @override
  String get feedback_image_requirements => '支援 jpg、png，單張不超過 10 MB';

  @override
  String get feedback_submitting_semantics => '送出中';

  @override
  String get feedback_submit_semantics => '送出回報';

  @override
  String get feedback_submit_button => '送出';

  @override
  String get feedback_remove_image => '移除圖片';

  @override
  String get feedback_selected_image => '已選擇圖片';

  @override
  String get feedback_change_image => '更換';

  @override
  String get profile_backpack_title => '我的專屬背包與特權';

  @override
  String get profile_backpack_total_spent => '目前累積浪漫羈絆';

  @override
  String profile_backpack_total_spent_amount(int amount) {
    return 'NT\$ $amount';
  }

  @override
  String get profile_backpack_physical_gift_status => '實體禮盒解鎖狀態：';

  @override
  String get profile_backpack_vip_gift_title => '【頂級摯愛】實體 VIP 專屬禮盒';

  @override
  String get profile_backpack_vip_gift_contents => '含：專屬手寫信 + 角色代表娃 + 官方感謝信';

  @override
  String get profile_backpack_edit_shipping_info => '修改收件地址資訊';

  @override
  String get profile_backpack_unlock_shipping_info => '已解鎖！點此填寫收件資訊';

  @override
  String get profile_backpack_shipping_registered => '您已成功登記收件地址，我們會盡快為您準備！';

  @override
  String profile_backpack_amount_remaining(int amount) {
    return '還差 NT\$ $amount 即可解鎖實體大賞！';
  }

  @override
  String get profile_backpack_hint => '小提示：其他外觀與頭像框可以在背包裡查看喔。';

  @override
  String get profile_backpack_close => '關閉';

  @override
  String get profile_physical_gift_title => '【頂級摯愛】實體禮盒解鎖';

  @override
  String get profile_physical_gift_description =>
      '感謝玩家對《戀戀拾光》的極致守候！\n請填寫以下收件資訊，我們將為您寄送專屬手寫信與角色代表娃娃：';

  @override
  String get profile_physical_gift_recipient_name => '收件人真實姓名';

  @override
  String get profile_physical_gift_phone => '聯絡電話';

  @override
  String get profile_physical_gift_address => '完整收件地址（含郵遞區號）';

  @override
  String get profile_physical_gift_character_name => '想要收到的角色代表娃名字';

  @override
  String get profile_physical_gift_character_hint => '例如：欲輸入的角色名稱';

  @override
  String get profile_physical_gift_fill_later => '稍後填寫';

  @override
  String get profile_physical_gift_required_error => '請完整填寫收件資訊與心儀的角色名稱喔！';

  @override
  String get profile_physical_gift_submit_success => '收件資訊已成功送出！請期待我們的實體驚喜！';

  @override
  String get profile_physical_gift_confirm_submit => '確認送出';

  @override
  String get profile_tooltip_announcement => '公告';

  @override
  String get profile_tooltip_settings => '設定';

  @override
  String get profile_tooltip_backpack => '我的背包';

  @override
  String get profile_backpack_menu_title => '我的背包';

  @override
  String get profile_about_me_title => '關於我';

  @override
  String get profile_tab_bio_title => '自我介紹';

  @override
  String get profile_check_in_done => '已簽到';

  @override
  String get profile_check_in => '簽到';

  @override
  String get profile_check_in_done_subtitle => '今天已留下足跡';

  @override
  String get profile_check_in_not_done_subtitle => '今日尚未簽到';

  @override
  String get profile_likes_label => '喜歡';

  @override
  String get profile_heartbeat_diary_subtitle => '記下心動瞬間';

  @override
  String get profile_create_scene => '創建劇場';

  @override
  String get profile_link_invalid => '連結格式不正確';

  @override
  String get profile_link_open_failed => '無法開啟這個連結';

  @override
  String get profile_link_default_name => '我的連結';

  @override
  String get profile_publish_moment_short => '寫下此刻';

  @override
  String edit_profile_default_link_name(int index) {
    return '我的連結 $index';
  }

  @override
  String get edit_profile_done => '完成';

  @override
  String get edit_profile_social_links => '社群與連結';

  @override
  String get edit_profile_add_link => '新增連結';

  @override
  String get edit_profile_link_name_hint => '連結名稱';

  @override
  String get edit_profile_link_url_hint => '輸入連結';

  @override
  String get theme_name_starlight => '拾光紫';

  @override
  String get theme_name_sakura => '櫻花粉';

  @override
  String get theme_name_ocean => '湛藍海';

  @override
  String get theme_name_sunset => '夕陽橙';

  @override
  String get theme_name_mint => '薄荷森';

  @override
  String get theme_name_midnight => '深夜模式';

  @override
  String get theme_name_custom => '自定義色彩';

  @override
  String get theme_selection_choose_theme => '選擇主題色';

  @override
  String get theme_selection_title => '更換氛圍';

  @override
  String get theme_selection_description => '挑選你喜歡的主題色，讓戀戀拾光更像你的樣子。';

  @override
  String get theme_selection_preview => '預覽效果';

  @override
  String get theme_selection_characters => '角色';

  @override
  String get theme_selection_posts => '動態';

  @override
  String theme_selection_previewing(String themeName) {
    return '目前預覽：$themeName';
  }

  @override
  String get theme_selection_apply => '套用主題';

  @override
  String get theme_selection_restore_default => '恢復預設';

  @override
  String get theme_selection_choose_color => '挑選你的專屬色彩';

  @override
  String theme_selection_applied(String themeName) {
    return '已套用「$themeName」';
  }

  @override
  String get welcome_guide_help => '遊玩指南';

  @override
  String get welcome_guide_start => '開始旅程';

  @override
  String get welcome_guide_next => '下一步';

  @override
  String get welcome_guide_welcome_title => '歡迎來到《戀戀拾光》';

  @override
  String get welcome_guide_welcome_description =>
      '在這裡，每一次相遇，都可能成為一段難忘的故事。希望《戀戀拾光》能陪伴你，創造屬於你們的美好回憶。';

  @override
  String get welcome_guide_chat_title => '聊天模式';

  @override
  String get welcome_guide_chat_description => '《戀戀拾光》提供多種聊天模式，每種模式都有不同的互動體驗。';

  @override
  String get welcome_guide_daily_title => '日常模式';

  @override
  String get welcome_guide_daily_description => '陪伴彼此、分享生活，享受輕鬆自在的聊天時光。';

  @override
  String get welcome_guide_story_title => '劇情模式';

  @override
  String get welcome_guide_story_description => '推進角色故事，解鎖更多專屬劇情與互動。';

  @override
  String get welcome_guide_immersive_title => '沉浸模式';

  @override
  String get welcome_guide_immersive_description => '體驗更投入、更有臨場感的對話。';

  @override
  String get welcome_guide_chat_more => '更多聊天模式介紹，可於「遊戲說明」查看。';

  @override
  String get welcome_guide_encounter_title => '邂逅';

  @override
  String get welcome_guide_encounter_description =>
      '每位角色都擁有獨特的個性、故事與聲音。遇見喜歡的角色後，可以加入好友，與他聊天互動、分享生活，一起創造屬於你們的回憶。';

  @override
  String get welcome_guide_more_title => '更多內容';

  @override
  String get welcome_guide_more_description =>
      '還有收藏、創作者、商城等豐富功能，歡迎前往「遊戲說明」了解更多。';

  @override
  String preference_selection_max_error(int count) {
    return '最多選擇 $count 個偏好。';
  }

  @override
  String get preference_selection_save_failed => '目前無法儲存偏好，請稍後再試。';

  @override
  String get preference_selection_title => '你想遇見怎樣的人？';

  @override
  String get preference_selection_description => '選擇 3～5 個你喜歡的類型，戀戀會先從這裡開始認識你。';

  @override
  String get preference_selection_recommendation_note =>
      '之後也會依照你的實際互動，慢慢調整更適合你的推薦。';

  @override
  String get preference_selection_selected => '已選';

  @override
  String get preference_selection_start => '就從這裡開始';

  @override
  String get preference_group_personality => '性格氣質';

  @override
  String get preference_group_relationship_age => '關係・年齡感';

  @override
  String get preference_group_story => '故事氛圍';

  @override
  String get preference_tag_gentle => '溫柔';

  @override
  String get preference_tag_cold => '高冷';

  @override
  String get preference_tag_scheming => '腹黑';

  @override
  String get preference_tag_tsundere => '傲嬌';

  @override
  String get preference_tag_loyal => '忠犬';

  @override
  String get preference_tag_yandere => '病嬌';

  @override
  String get preference_tag_mysterious => '神秘';

  @override
  String get preference_tag_healing => '治癒';

  @override
  String get preference_tag_gap_moe => '反差感';

  @override
  String get preference_tag_older => '年上';

  @override
  String get preference_tag_younger => '年下';

  @override
  String get preference_tag_ceo => '霸總';

  @override
  String get preference_tag_school => '校園';

  @override
  String get preference_tag_workplace => '職場';

  @override
  String get preference_tag_ancient => '古風';

  @override
  String get preference_tag_nonhuman => '非人';

  @override
  String get encounter_load_failed => '邂逅資料載入失敗，請稍後再試。';

  @override
  String get encounter_no_available_characters => '目前還沒有可以邂逅的角色';

  @override
  String get encounter_category_empty => '這個分類目前還沒有角色';

  @override
  String get encounter_category_all => '全部';

  @override
  String get encounter_category_new_characters => '新角色';

  @override
  String get encounter_category_xianxia => '仙俠';

  @override
  String get encounter_category_childhood_friend => '青梅竹馬';

  @override
  String get encounter_category_master_disciple => '師徒';

  @override
  String get encounter_category_sweet_romance => '甜寵';

  @override
  String get encounter_category_other => '其他';

  @override
  String get character_edit_tab_character_settings => '角色設定';

  @override
  String get character_edit_test => '測試';

  @override
  String get character_edit_supporting_basic_info => '基本資料';

  @override
  String get character_edit_supporting_main_setting => '與主角色的設定';

  @override
  String get character_edit_supporting_main_description =>
      '描述這名配角與主角色之間的關係，以及他在故事中的位置。';

  @override
  String get character_edit_banner_preview_hint => '點擊圖片可預覽大圖';

  @override
  String get character_edit_main_photo_hint => '第一張圖片將作為主要頭像';

  @override
  String get character_edit_other_photos => '其他角色照片';

  @override
  String get character_edit_photo_action_hint => '點擊照片可預覽；鉛筆可編輯照片設定';

  @override
  String character_edit_over_limit_warning(String label, String count) {
    return '$label 已超出 $count 字，請修正後再發布。';
  }

  @override
  String get memo_notification_channel_name => '備忘錄提醒';

  @override
  String get memo_notification_channel_description => '由角色提醒玩家已設定的備忘事項';

  @override
  String memo_notification_title(String characterName) {
    return '$characterName 提醒你';
  }

  @override
  String memo_notification_tsundere(String memoContent) {
    return '我才不是擔心你，只是怕你忘記而已。今天別忘了：$memoContent';
  }

  @override
  String memo_notification_dominant(String memoContent) {
    return '行程已經替你記好了，準時完成。今天別忘了：$memoContent';
  }

  @override
  String memo_notification_yandere(String memoContent) {
    return '不可以忘記喔，我可是會一直記得的。今天別忘了：$memoContent';
  }

  @override
  String memo_notification_gentle(String memoContent) {
    return '怕你忙著忙著就忘了，所以想提醒你一下。今天別忘了：$memoContent';
  }

  @override
  String memo_notification_cold(String memoContent) {
    return '提醒你一件事。今天別忘了：$memoContent';
  }

  @override
  String memo_notification_sunny(String memoContent) {
    return '嘿，今天還有一件重要的事喔！別忘了：$memoContent';
  }

  @override
  String memo_notification_lazy(String memoContent) {
    return '雖然很想繼續躺著，但還是得提醒你。今天別忘了：$memoContent';
  }

  @override
  String memo_notification_older(String memoContent) {
    return '乖，今天的事情別忘記了。記得：$memoContent';
  }

  @override
  String memo_notification_younger(String memoContent) {
    return '我有乖乖幫你記住喔！今天別忘了：$memoContent';
  }

  @override
  String memo_notification_mechanical(String memoContent) {
    return '提醒事項已啟動。今日任務：$memoContent';
  }

  @override
  String memo_notification_default(String memoContent) {
    return '今天別忘了：$memoContent';
  }

  @override
  String get recommendation_load_failed => '目前無法載入推薦，請稍後再試。';

  @override
  String get recommendation_reload => '重新載入';

  @override
  String get recommendation_empty => '目前還沒有可以推薦的角色。';

  @override
  String get recommendation_title => '為你挑選的相遇';

  @override
  String get recommendation_featured_title => '先看看這幾位';

  @override
  String get recommendation_featured_subtitle => '會先放最適合你的幾個相遇。';

  @override
  String get recommendation_matched_behavior_title => '越來越像你的偏好';

  @override
  String get recommendation_matched_initial_title => '依照你一開始喜歡的方向';

  @override
  String get recommendation_matched_behavior_subtitle =>
      '第 4 天後開始，最近互動會一起影響排序。';

  @override
  String get recommendation_matched_initial_subtitle => '現在先用你剛開始勾選的標籤，幫你縮小範圍。';

  @override
  String get recommendation_explore_title => '也許你會喜歡';

  @override
  String get recommendation_explore_subtitle => '保留一些隨機探索，讓你也能偶爾遇見不一樣的人。';

  @override
  String get recommendation_refreshing => '正在為你整理新的相遇……';

  @override
  String get recommendation_badge_for_you => '為你推薦';

  @override
  String get recommendation_badge_featured => '精選相遇';

  @override
  String get recommendation_badge_explore => '探索';

  @override
  String get recommendation_default_occupation_hint => '點開看看，也許剛好就是你下一次心動。';

  @override
  String get recommendation_explore_fallback => '換個方向，也許會剛好對上你的心動點。';

  @override
  String get recommendation_behavior_hint_similar_type => '最近常停留在這類型角色';

  @override
  String get recommendation_behavior_hint_forming => '最近互動偏好正在慢慢成形';

  @override
  String get recommendation_behavior_hint_recent => '依照你最近的互動為你整理';

  @override
  String recommendation_reason_liked_tags(String tags) {
    return '因為你喜歡・$tags';
  }

  @override
  String get recommendation_reason_popular => '最近也有不少人點進去看看';

  @override
  String get recommendation_reason_default => '也許會是你下一次剛好的相遇';

  @override
  String get scene_delete_title => '刪除劇場？';

  @override
  String scene_delete_content(String title) {
    return '確定要刪除「$title」嗎？刪除後無法復原。';
  }

  @override
  String get scene_unnamed => '未命名劇場';

  @override
  String get scene_cancel => '取消';

  @override
  String get scene_delete => '刪除';

  @override
  String get scene_delete_failed => '刪除失敗，請稍後再試。';

  @override
  String get scene_start_failed => '目前無法開始劇場，請稍後再試。';

  @override
  String get scene_end_title => '結束劇場？';

  @override
  String get scene_end_content => '結束後會回到一般聊天，但目前的對話紀錄不會被刪除。';

  @override
  String get scene_end_action => '結束劇場';

  @override
  String get scene_ended => '劇場已結束';

  @override
  String get scene_end_failed => '目前無法結束劇場，請稍後再試。';

  @override
  String get scene_active_label => '目前正在進行';

  @override
  String scene_opening(String opening) {
    return '角色開場：$opening';
  }

  @override
  String get scene_edit => '編輯';

  @override
  String get scene_start => '開始劇場';

  @override
  String get scene_creator_load_failed => '創作者劇場讀取失敗。';

  @override
  String get scene_creator_empty_title => '目前還沒有創作者劇場';

  @override
  String get scene_creator_empty_body => '這個角色的創作者還沒有建立額外故事。';

  @override
  String get scene_custom_load_failed => '自行創建劇場讀取失敗。';

  @override
  String get scene_custom_empty_title => '還沒有自己的劇場';

  @override
  String get scene_custom_empty_body => '為這間聊天室建立一段只屬於你的故事。';

  @override
  String get scene_add => '新增劇場';

  @override
  String get scene_title => '劇場';

  @override
  String get scene_tab_creator => '創作者劇場';

  @override
  String get scene_tab_custom => '自行創建';

  @override
  String get chat_book_player => '玩家';

  @override
  String get chat_book_title => '對話紀錄';

  @override
  String get chat_book_export_pdf => '匯出 PDF';

  @override
  String get chat_book_brand => '— 戀戀拾光';

  @override
  String get chat_book_change_cover => '更換封面';

  @override
  String get chat_book_cover_subtitle => '與你的拾光 · 對話紀念書';

  @override
  String get chat_book_choose_cover => '選擇紀念書封面';

  @override
  String get chat_book_initial_story => '初始故事';

  @override
  String chat_book_transcript_title(String characterName) {
    return '$characterName · 對話紀錄';
  }

  @override
  String chat_book_continuation(String name) {
    return '$name · 續';
  }

  @override
  String get chat_book_previous_page => '上一頁';

  @override
  String get chat_book_next_page => '下一頁';

  @override
  String get chat_book_photo_message => '〔照片〕';

  @override
  String get chat_book_audio_message => '〔語音訊息〕';

  @override
  String get chat_book_generic_message => '〔訊息〕';

  @override
  String chat_book_export_failed(String error) {
    return '匯出 PDF 失敗：$error';
  }

  @override
  String email_policy_open_failed(String title) {
    return '無法開啟$title，請確認網路後再試。';
  }

  @override
  String email_policy_read_instruction(String title) {
    return '請先開啟並閱讀完整$title。閱讀後回到《戀戀拾光》，即可按下「我已閱讀並同意」。';
  }

  @override
  String get email_policy_opening => '正在開啟……';

  @override
  String email_policy_read_full(String title) {
    return '閱讀完整$title';
  }

  @override
  String email_policy_opened_ready(String title) {
    return '已開啟$title，可以確認同意。';
  }

  @override
  String email_policy_not_opened(String title) {
    return '尚未開啟$title。';
  }

  @override
  String get email_policy_cancel_login => '取消登入';

  @override
  String get email_policy_agree => '我已閱讀並同意';

  @override
  String get email_policy_status_check_failed => '目前無法確認條款狀態，請稍後再試。';

  @override
  String get email_policy_login_notice => '首次登入或條款更新時，系統將請您閱讀並同意服務條款及隱私權政策。';

  @override
  String get email_policy_refresh => '重新整理';

  @override
  String get email_policy_page_load_failed => '頁面載入失敗';

  @override
  String get email_policy_check_network => '請確認網路連線後再試一次。';

  @override
  String get email_policy_reload => '重新載入';

  @override
  String get login_method_info_google_title => 'Google 快速登入';

  @override
  String get login_method_info_apple_title => 'Apple 登入';

  @override
  String get login_method_info_facebook_title => 'Facebook 登入';

  @override
  String get login_method_info_email_title => '戀戀帳號（Email）';

  @override
  String get login_method_info_email_provider => '戀戀帳號（Email）';

  @override
  String login_method_info_content(String providerName) {
    return '使用 $providerName 登入《戀戀拾光》。\n\n請注意：\n\n• $providerName 與其他登入方式為不同帳號系統。\n\n• 若使用 $providerName 建立帳號，請持續使用相同方式登入。\n\n• 角色資料、聊天紀錄與購買內容不會與其他登入方式互通。\n\n建議首次登入後持續使用相同的登入方式，以避免建立不同帳號而導致資料無法共用。';
  }

  @override
  String get login_method_info_got_it => '知道了';

  @override
  String creator_studio_delete_failed(String error) {
    return '刪除失敗：$error';
  }

  @override
  String get creator_studio_subtitle => '收藏靈感，整理角色，慢慢完成你的作品';

  @override
  String creator_studio_load_failed(String error) {
    return '工作室讀取失敗：$error';
  }

  @override
  String get creator_studio_add_character => '新增角色';

  @override
  String get creator_studio_public_title => '公開角色';

  @override
  String get creator_studio_public_subtitle => '已上架，可被其他玩家認識';

  @override
  String get creator_studio_public_empty => '目前沒有公開角色';

  @override
  String get creator_studio_private_title => '私人角色';

  @override
  String get creator_studio_private_subtitle => '只有你自己看得到';

  @override
  String get creator_studio_private_empty => '目前沒有私人角色';

  @override
  String get creator_studio_draft_title => '草稿';

  @override
  String get creator_studio_draft_subtitle => '尚未完成的創作';

  @override
  String get creator_studio_draft_empty => '目前沒有尚未完成的草稿';

  @override
  String get creator_studio_draft_empty_title => '這裡還沒有草稿';

  @override
  String get creator_studio_draft_empty_hint => '靈感來了，就先記在這裡吧';

  @override
  String get creator_studio_status_public => '已公開';

  @override
  String get creator_studio_status_private => '私人';

  @override
  String get creator_studio_status_draft => '草稿';

  @override
  String get creator_studio_character_load_failed => '角色資料讀取失敗';

  @override
  String get creator_studio_delete_draft_tooltip => '刪除草稿';

  @override
  String get creator_studio_unnamed_creator => '未命名創作者';

  @override
  String get creator_studio_no_bio => '尚未填寫自我介紹';

  @override
  String get chat_input_tools => '功能';

  @override
  String get chat_input_expand_tools => '展開功能';

  @override
  String get chat_input_stop => '停止';

  @override
  String get chat_input_send => '傳送';

  @override
  String get chat_side_menu_section_chat => '聊天';

  @override
  String get chat_side_menu_section_relationship => '關係';

  @override
  String get chat_side_menu_section_memory => '記憶管理';

  @override
  String get character_navigator_confidential_title => '機密檔案';

  @override
  String get character_navigator_unavailable_message =>
      '此角色可能已轉為私人、下架、違規封存或刪除。';

  @override
  String get character_navigator_got_it => '我知道了';

  @override
  String get character_navigator_load_failed_title => '讀取失敗';

  @override
  String get character_navigator_load_failed_message => '暫時無法讀取角色資料，請稍後再試。';

  @override
  String get character_navigator_confirm => '確定';

  @override
  String get character_profile_add_bookmark => '收藏角色';

  @override
  String get character_profile_remove_bookmark => '取消收藏';

  @override
  String get character_profile_pronoun_female => '她';

  @override
  String get character_profile_pronoun_male => '他';

  @override
  String get character_profile_pronoun_neutral => '它';

  @override
  String get chat_home_pin_limit_reached => '最多可置頂 3 個聊天室，請先取消其他置頂聊天室。';

  @override
  String get chat_home_pinned_success => '已置頂聊天室';

  @override
  String get chat_home_unpinned_success => '已取消置頂';

  @override
  String chat_home_pin_update_failed(String error) {
    return '更新置頂狀態失敗：$error';
  }

  @override
  String get chat_home_unpin => '取消置頂';

  @override
  String get chat_home_pin => '置頂聊天室';

  @override
  String chat_home_time_label(String time) {
    return '時間：$time';
  }

  @override
  String get main_check_in_already_done => '今天已經簽到過囉';

  @override
  String get nav_recommend => '推薦';

  @override
  String get moments_auto_reply_title => '允許 AI 自動回覆玩家動態';

  @override
  String get moments_auto_reply_description => '開啟後，角色才會被系統安排回覆玩家。';

  @override
  String get mailOriginalQuestionLabel => '你原本詢問';

  @override
  String get hidden_moments_empty_hint => '暫時還沒有被隱藏的動態喔';

  @override
  String get moment_search_unavailable => '搜尋暫時無法使用，請稍後再試。';

  @override
  String get moment_search_hint => '搜尋公開貼文、角色或創作者';

  @override
  String get moment_search_instruction => '輸入貼文內容、角色名稱或創作者名稱';

  @override
  String get moment_search_no_results => '找不到相關的公開貼文';

  @override
  String get settingsErrorTitle => '發生錯誤';

  @override
  String get settingsChangePasswordSubtitle => '驗證目前密碼後設定新的登入密碼';

  @override
  String get settingsCreatorGuidelines => '創作者規範';

  @override
  String get settingsPlayGuide => '遊玩指南';

  @override
  String get language_selection_subtitle => '選擇你習慣的語言';

  @override
  String get search_character_hint => '搜尋角色、創作者、職業或標籤';

  @override
  String get search_character_clear => '清除';

  @override
  String get search_character_recent => '最近搜尋';

  @override
  String get search_character_load_failed => '搜尋資料載入失敗，請稍後再試。';

  @override
  String get search_character_popular => '大家最近都在喜歡';

  @override
  String search_character_result_count(int count) {
    return '找到 $count 位角色';
  }

  @override
  String get shop_tab_monthly => '月卡專區';

  @override
  String shop_joined_days(int days) {
    return '已來到戀戀拾光 $days 天';
  }

  @override
  String get shop_vip_tier_1_title => '初見傾心';

  @override
  String get shop_vip_tier_1_reward => '20 點花花 + 專屬新手稱號';

  @override
  String get shop_vip_tier_2_title => '微光悸動';

  @override
  String get shop_vip_tier_2_reward => '專屬頭像框【微光悸動】';

  @override
  String get shop_vip_tier_3_title => '星空呢喃';

  @override
  String get shop_vip_tier_3_reward => '專屬聊天氣泡 + 50 點花花';

  @override
  String get shop_vip_tier_4_title => '浪漫夕陽';

  @override
  String get shop_vip_tier_4_reward => '專屬 App 桌面圖示 (Icon)';

  @override
  String get shop_vip_tier_5_title => '怦然心動';

  @override
  String get shop_vip_tier_5_reward => '點擊螢幕特效 (Lottie) + 100 點花花';

  @override
  String get shop_vip_tier_6_title => '永恆誓約';

  @override
  String get shop_vip_tier_6_reward => '進階動態頭像框 + 200 點花花';

  @override
  String get shop_vip_tier_7_title => '靈魂交會';

  @override
  String get shop_vip_tier_7_reward => '動態聊天氣泡特效 + 專屬進階稱號';

  @override
  String get shop_vip_tier_8_title => '專屬守候';

  @override
  String get shop_vip_tier_8_reward => '頂級動態名牌 + 500 點花花';

  @override
  String get shop_vip_tier_9_title => '璀璨星河';

  @override
  String get shop_vip_tier_9_reward => '專屬進場 Lottie 特效 + 專屬客服';

  @override
  String get shop_vip_tier_10_title => '頂級摯愛';

  @override
  String get shop_vip_tier_10_reward => '【實體 VIP 專屬禮盒】(手寫信+代表娃)';

  @override
  String get shop_vip_total_bond => '累積浪漫羈絆';

  @override
  String get shop_vip_all_unlocked => '您已解鎖所有頂級特權！';

  @override
  String shop_vip_next_unlock(int amount) {
    return '再儲值 NT\$ $amount 即可解鎖下一階';
  }

  @override
  String get call_connecting => '電話接通中...';

  @override
  String get call_listening_auto_send => '正在聆聽... (講完會自動發送)';

  @override
  String get call_listening_release_to_send => '正在聆聽... (鬆開手指發送)';

  @override
  String call_sending_transcript(String text) {
    return ' $text\n\n(發送中...)';
  }

  @override
  String get help_translation_fallback => '目前尚未提供此語言的遊玩指南，暫時顯示繁體中文。';

  @override
  String get help_all_categories => '全部';

  @override
  String get help_subtitle_companion => '日常功能與貼心小幫手';

  @override
  String get help_subtitle_ai_chat => '聊天、語音與智慧互動相關';

  @override
  String get help_subtitle_creation => '角色設定與創作功能相關';

  @override
  String get help_subtitle_explore => '探索角色與遊戲內容';

  @override
  String get help_subtitle_care => '溫柔陪伴與日常關懷';

  @override
  String get help_subtitle_general => '常見功能與操作說明';

  @override
  String get chat_interact_fun => '趣味玩法';

  @override
  String get memo_notification_permission_missing =>
      '尚未開啟通知權限，備忘錄仍會儲存，但不會顯示系統提醒。';

  @override
  String memo_saved_with_reminder(String characterName) {
    return '備忘錄已儲存，$characterName 會提醒你！';
  }

  @override
  String get memo_saved_without_notification => '備忘錄已儲存，但尚未開啟通知權限。';

  @override
  String memo_updated_with_reminder(String characterName) {
    return '備忘錄已更新，$characterName 會提醒你！';
  }

  @override
  String get memo_updated_without_notification => '備忘錄已更新，但目前沒有通知權限。';

  @override
  String memo_load_error(String error) {
    return '讀取資料時發生錯誤: $error';
  }

  @override
  String get story_summary_content_required => '故事內容不能是空的';

  @override
  String get story_summary_edit_hint => '寫下你們的故事...';

  @override
  String get profile_section_basic_info => '基本資料';

  @override
  String get profile_section_about_me => '關於這個我';

  @override
  String get dice_duel_you => '你';

  @override
  String get dice_duel_result_saved => '對決結果已封存！';

  @override
  String get dice_duel_rolling => '宇宙能量匯聚中...';

  @override
  String get butterfly_loading_connecting => '正在與時光連結...';

  @override
  String get character_block_login_required => '請先登入後再封鎖角色';

  @override
  String get character_block_self_forbidden => '無法封鎖自己建立的角色';

  @override
  String get character_block_title => '封鎖角色';

  @override
  String character_block_confirm_message(String characterName) {
    return '確定要封鎖「$characterName」嗎？\n\n封鎖後，你將不會再於邂逅、瞬間等推薦內容中看到這個角色。';
  }

  @override
  String get character_block_confirm => '確認封鎖';

  @override
  String character_block_success(String characterName) {
    return '已封鎖「$characterName」';
  }

  @override
  String get character_block_failed => '封鎖失敗，請稍後再試';

  @override
  String get character_unblock_success => '已解除封鎖';

  @override
  String get character_unblock_failed => '解除封鎖失敗，請稍後再試';

  @override
  String get character_report_login_required => '請先登入後再檢舉角色';

  @override
  String get character_report_self_forbidden => '無法檢舉自己建立的角色';

  @override
  String get character_report_submitted => '檢舉已送出，我們會進行審核';

  @override
  String get character_report_open_failed => '無法開啟檢舉頁面，請稍後再試';

  @override
  String chat_loader_error(String error) {
    return '讀取失敗：$error';
  }

  @override
  String get announcement_connection_failed => '連線失敗，請稍後再試';

  @override
  String get announcement_latest => '最新';

  @override
  String announcement_published_at(String date) {
    return '發布時間：$date';
  }

  @override
  String get announcement_operations_team => '戀戀拾光營運團隊';

  @override
  String get legal_creator_guidelines => '創作者規範';

  @override
  String get legal_refresh => '重新整理';

  @override
  String get legal_page_load_failed => '頁面載入失敗';

  @override
  String get legal_check_connection_retry => '請確認網路連線後再試一次。';

  @override
  String get legal_reload => '重新載入';

  @override
  String get chat_web_purchase_unavailable =>
      '網頁版目前不提供儲值服務，請使用《戀戀拾光》App 購買花花或訂閱。';

  @override
  String get chat_dont_show_again => '不再顯示此提示';

  @override
  String get chat_menu_save_transcript => '保存對話紀錄';

  @override
  String get chat_menu_reply_model => '回覆模型';

  @override
  String get chat_reply_model_menu_tip => '回覆模型搬家囉！現在可以從右上角選單找到它。';

  @override
  String get defaultProfileName => '預設檔案';

  @override
  String get creator_social_links_manage => '管理社群連結';

  @override
  String get creator_social_links_title => '個人／社群連結';

  @override
  String get creator_social_links_hint => '填入想公開顯示在創作者頁面的連結，未填寫的項目不會顯示。';

  @override
  String get creator_social_links_website => '個人網站';

  @override
  String get creator_social_links_saved => '社群連結已儲存';

  @override
  String get creator_social_links_load_failed => '讀取社群連結失敗，請稍後再試';

  @override
  String get creator_social_links_save_failed => '儲存社群連結失敗，請稍後再試';

  @override
  String get creator_social_links_open_failed => '無法開啟此連結';

  @override
  String get chat_regenerate_bottom_tip => '「重新生成」搬到這裡囉！想換一個回覆時，可以從這裡重新生成。';

  @override
  String get chat_continue_bottom_tip => '「繼續」搬到這裡囉！想讓角色接著說時，可以從這裡繼續。';

  @override
  String get languageSelectionSubtitle => '選擇你習慣的語言';

  @override
  String get chatStatusBarTitle => '狀態欄';

  @override
  String get chatStatusBarSubtitle => '選擇想在聊天中顯示的資訊';

  @override
  String get chatStatusMood => '心情';

  @override
  String get chatStatusOutfit => '衣著';

  @override
  String get chatStatusRelationship => '關係';

  @override
  String get chatStatusThought => '想法';

  @override
  String get chatStatusWeather => '天氣';

  @override
  String get chatStatusCurrentState => '當前狀態';

  @override
  String get chatStatusAction => '動作';

  @override
  String get chatStatusAffinity => '好感度';

  @override
  String get chatPreferenceTitle => '聊天偏好';

  @override
  String get chatPreferenceSubtitle => '這些設定只套用在目前聊天室，會持續生效，直到你修改或清除。';

  @override
  String get chatPreferenceHint => '例如：\\n不要叫我寶貝\\n回覆短一點\\n不要頻繁替我補動作或表情';

  @override
  String get chatPreferenceClear => '清除';

  @override
  String get chatSettingsDone => '完成';

  @override
  String get chat_mode_resonance => '共鳴';

  @override
  String get chat_mode_gemini_cost => '每日前 10 次免費，之後 1 點';

  @override
  String get chat_mode_gemini_desc => '適合輕鬆聊天與日常陪伴。';

  @override
  String get chat_mode_story_cost => '5 點';

  @override
  String get chat_mode_immersive_cost => '7 點';

  @override
  String get chat_mode_resonance_cost => '10 點';

  @override
  String get chat_mode_resonance_desc => '更細膩地延伸情緒、關係張力與角色反應。';

  @override
  String get chat_mode_gemini_cost_short => '1花';

  @override
  String get chat_mode_story_cost_short => '5花';

  @override
  String get chat_mode_immersive_cost_short => '7花';

  @override
  String get chat_mode_resonance_cost_short => '10花';

  @override
  String get notification_channel_chat_description => '用於接收角色的最新回覆與遊戲提醒。';

  @override
  String get subscription_star_contract_name => '戀戀拾光．星之契約';

  @override
  String moment_notification_comment_on_your_post(
      Object commentText, Object senderNickname) {
    return '$senderNickname在妳的動態下留言：「$commentText」';
  }

  @override
  String get moment_notification_new_reply_title => '動態有新回應！💬';

  @override
  String get moment_notification_character_popularity_title => '角色人氣爆發！🔥';

  @override
  String get font_size_small => '小';

  @override
  String get font_size_standard => '標準';

  @override
  String get font_size_slightly_large => '稍大';

  @override
  String get font_size_large => '大';

  @override
  String get font_size_extra_large => '特大';

  @override
  String get font_selection_title => '字體';

  @override
  String get font_selection_description => '選一種最適合妳閱讀故事與聊天的字體。';

  @override
  String get font_size_title => '字體大小';

  @override
  String get font_selection_tagline => '與你喜歡的他，再次寫下屬於你們的故事。';

  @override
  String font_selection_applied_message(Object value1) {
    return '已套用「$value1」';
  }

  @override
  String get font_selection_local_storage_note =>
      '字體與字級會立即套用並保存在這台裝置；恢復預設外觀時會回到「拾光宋體＋標準大小」。';

  @override
  String get inbox_customer_service_report => '客服回報';

  @override
  String get inbox_content_text_message_player_title_send => '玩家送出的標題';

  @override
  String get inbox_content_text_message_player_content_send => '玩家送出的內容';

  @override
  String avatar_frame_equipped_message(Object value1) {
    return '已裝備「$value1」';
  }

  @override
  String get avatar_frame_unequip_frame_snackbar => '已卸下頭像框';

  @override
  String get avatar_frame_unequip_frame_message_event => '活動頭像框';

  @override
  String get avatar_frame_message => '頭像框';

  @override
  String avatar_frame_load_failed(Object value1) {
    return '讀取頭像框失敗：$value1';
  }

  @override
  String get avatar_frame_parse_frames_message_select => '選擇你想使用的頭像框';

  @override
  String get avatar_frame_parse_frames_message_event => '活動取得後永久保留，可隨時更換或卸下。';

  @override
  String get avatar_frame_parse_frames_title => '不使用頭像框';

  @override
  String get avatar_frame_parse_frames_subtitle_avatar => '顯示原本的頭像';

  @override
  String get avatar_frame_parse_frames_message_event_shop_redeem_current =>
      '目前還沒有已擁有的頭像框。\n活動商店兌換後會出現在這裡。';

  @override
  String get avatar_frame_parse_frames_message_event_variant_b => '活動限定頭像框';

  @override
  String get background_settings_message => '限定背景';

  @override
  String get background_title_exclusive_photo_current => '目前沒有專屬照片';

  @override
  String get background_subtitle_unlock_character_photo => '之後解鎖的角色照片會出現在這裡。';

  @override
  String get background_title_login => '登入後即可查看限定背景';

  @override
  String get background_subtitle_redeem_chat_event => '活動兌換取得的聊天室背景會保存在這裡。';

  @override
  String get background_title => '還沒有取得限定背景';

  @override
  String get background_subtitle_event_shop_redeem_chat =>
      '活動商店兌換的聊天室背景，之後會出現在這裡。';

  @override
  String get background_is_limited_background_type_message_chat_event =>
      '活動限定聊天室背景';

  @override
  String background_is_limited_background_type_message_current_chat(
      Object value1) {
    return '要將「$value1」設為目前聊天室的背景嗎？';
  }

  @override
  String character_edit_message_character_settings(Object value1) {
    return '【角色性格與設定】\n$value1';
  }

  @override
  String character_edit_message(Object value1) {
    return '【說話語氣與風格】\n$value1';
  }

  @override
  String character_edit_message_variant_b(Object value1) {
    return '【社交與環境互動】\n$value1';
  }

  @override
  String character_edit_save_to_draft_message_current_character(Object value1) {
    return '目前主要角色：【$value1】\n';
  }

  @override
  String character_edit_message_back(Object result) {
    return '🚪 返回原本的 ProfilePage：$result';
  }

  @override
  String character_edit_save_character_message(Object value1) {
    return '📦 準備搬移 $value1 則記憶碎片：';
  }

  @override
  String character_edit_message_complete(Object value1) {
    return '✅ 已完成搬移 $value1 則記憶碎片';
  }

  @override
  String character_edit_preload_first_voice_sample_message_background_start(
      Object voiceId) {
    return '⏳ 開始背景預載第一個 Voice：$voiceId';
  }

  @override
  String get character_edit_preload_first_voice_sample_message_update =>
      '⚠️ Voice 清單已更新，略過舊的預載結果';

  @override
  String
      get character_edit_preload_first_voice_sample_message_background_complete =>
          '✅ 第一個 Voice 已背景預載完成';

  @override
  String get character_edit_preload_first_voice_sample_message_failed =>
      '⚠️ 第一個 Voice 預載失敗：';

  @override
  String character_edit_preload_first_voice_sample_message(Object value1) {
    return '✅ matchVoiceFromBank 回傳：$value1';
  }

  @override
  String get character_edit_error_voice => '語音服務回傳格式錯誤';

  @override
  String get character_edit_error_voice_variant_b => '語音服務沒有回傳 previews';

  @override
  String character_edit_message_success_voice_match(Object value1) {
    return '✅ 成功配對 $value1 個 Voice Bank 聲音';
  }

  @override
  String get character_edit_message_failed_match =>
      '========== Voice Bank 配對失敗 ==========';

  @override
  String get character_edit_message_error_match =>
      '========== Voice Bank 配對未知錯誤 ==========';

  @override
  String get character_edit_preview_voice_sample_error_preview => '試聽服務回傳格式錯誤';

  @override
  String get character_edit_preview_voice_sample_error_preview_variant_b =>
      '試聽音訊資料為空';

  @override
  String get character_edit_preview_voice_sample_error_failed_preview =>
      '試聽音訊解析失敗';

  @override
  String get character_edit_test_voice_settings_message_failed =>
      '========== testVoiceSettings 失敗 ==========';

  @override
  String character_edit_confirm_voice_selection_message_selected(
      Object realVoiceId) {
    return '✅ Voice選定正式 Voice ID：$realVoiceId';
  }

  @override
  String
      get character_edit_confirm_voice_selection_message_save_failed_select =>
          '========== 儲存 Voice Bank 選擇失敗 ==========';

  @override
  String
      get character_edit_confirm_voice_selection_message_failed_voice_selected =>
          '========== 選定 Voice Bank 聲音失敗 ==========';

  @override
  String get character_to_map_message_creator => '神祕創作者';

  @override
  String get character_get_character_by_id_message_load_background_story =>
      '背景故事載入中...';

  @override
  String get character_get_character_by_id_message_sync => '初始劇情同步中...';

  @override
  String get character_get_character_by_id_message => '正在準備開場白...';

  @override
  String get character_get_character_by_id_message_background => '正在加載背景...';

  @override
  String get character_get_character_by_id_message_load => '世界觀載入中...';

  @override
  String get character_get_character_by_id_message_load_settings =>
      '正在載入角色核心設定...';

  @override
  String get character_get_character_by_id_message_variant_b => '正在加載性格...';

  @override
  String get character_get_character_by_id_message_appearance => '外貌描述加載中...';

  @override
  String get character_get_character_by_id_message_variant_c => '正在加載語氣...';

  @override
  String get character_get_character_by_id_message_load_variant_b => '尚未讀取';

  @override
  String get character_get_character_by_id_message_variant_d => '陌生人';

  @override
  String get character_get_character_by_id_message_load_variant_c =>
      '對話範例讀取中...';

  @override
  String get character_get_character_by_id_message_variant_e => '初識';

  @override
  String get character_get_character_by_id_message_variant_f => '熟識';

  @override
  String get character_get_character_by_id_message_variant_g => '曖昧';

  @override
  String get chat_input_message_sticker => '貼紙';

  @override
  String get chat_text => '今日免費閒聊已達上限';

  @override
  String get chat_message_flowers_today_continue =>
      '今天的 10 次免費閒聊已使用完畢。\n\n接下來每次閒聊需支付 1 朵花花，是否繼續？';

  @override
  String get chat_text_continue => '同意並繼續';

  @override
  String get chat_empty_message_label_current_sticker => '目前還沒有可使用的貼紙。';

  @override
  String get chat_empty_message_label_sticker => '還沒有最近使用的貼紙';

  @override
  String get chat_empty_message_label_sticker_variant_b => '還沒有喜愛的貼紙';

  @override
  String get chat_empty_message_label_current_sticker_variant_b =>
      '目前還沒有可使用的貼紙';

  @override
  String get chat_empty_message_sticker => '我的貼紙';

  @override
  String get chat_empty_message => '最近使用';

  @override
  String get chat_empty_message_variant_b => '喜愛';

  @override
  String get chat_send_sticker_message_current_unavailable_sticker =>
      '這張貼紙目前無法使用';

  @override
  String chat_message_theater(Object sceneTitle) {
    return '—— 劇場・$sceneTitle ——';
  }

  @override
  String get chat_handle_regenerate_button_message_character_reply_again =>
      '將重新產生角色上一則回覆。';

  @override
  String creator_profile_reason_tile_message_report_select_reason(
      Object creatorName) {
    return '請選擇檢舉「$creatorName」的原因：';
  }

  @override
  String get widget_key_message => '狀態';

  @override
  String get widget_key_message_variant_b => '地點';

  @override
  String get widget_label_character => '尚未有角色狀態';

  @override
  String get widget_format_post_time_label_moment_latest => '最新動態';

  @override
  String get widget_format_post_time_label_update_moment => '剛剛更新了動態';

  @override
  String widget_format_post_time_label_minutes_ago_update_moment(
      Object value1) {
    return '$value1 分鐘前更新了動態';
  }

  @override
  String widget_format_post_time_label_hours_ago_update_moment(Object value1) {
    return '$value1 小時前更新了動態';
  }

  @override
  String get widget_format_post_time_label_update_moment_days => '昨天更新了動態';

  @override
  String widget_format_post_time_label_update_moment_days_ago(Object value1) {
    return '$value1 天前更新了動態';
  }

  @override
  String widget_format_post_time_label_update_moment_variant_b(
      Object value1, Object value2) {
    return '$value1/$value2 更新了動態';
  }

  @override
  String get widget_format_post_time_message_share_photo => '分享了一張照片';

  @override
  String get widget_format_post_time_message_update_moment => '更新了一則動態';

  @override
  String get widget_format_post_time_message_current_character_moment =>
      '目前還沒有角色動態';

  @override
  String get widget_extract_daily_quote_message => '地點：';

  @override
  String get widget_format_daily_quote_time_message_today => '還沒有留下今天的一句話';

  @override
  String get widget_load_period_care_state_message_today =>
      '「今天別太勉強自己，我陪妳慢慢來。」';

  @override
  String widget_load_period_care_state_message_period_days(Object dayCount) {
    return '生理期第 $dayCount 天';
  }

  @override
  String get widget_load_period_care_state_message_days =>
      '「這幾天記得早點休息，別把自己累壞。」';

  @override
  String get widget_load_period_care_state_message_today_start => '預計今天開始';

  @override
  String widget_load_period_care_state_message_days_variant_b(
      Object daysUntil) {
    return '預計還有 $daysUntil 天';
  }

  @override
  String get widget_load_period_care_state_message_today_variant_b =>
      '「辛苦了，今天也要好好照顧自己。」';

  @override
  String get widget_load_period_care_state_message_period_end => '生理期剛結束';

  @override
  String get widget_load_period_care_state_message_today_variant_c =>
      '「今天也記得好好照顧自己。」';

  @override
  String get widget_load_period_care_state_message_current_reminder =>
      '目前沒有特別的週期提醒';

  @override
  String get widget_load_period_care_state_message => '尚未有足夠的週期紀錄';

  @override
  String get widget_parse_character_birthday_message => '年';

  @override
  String get widget_parse_character_birthday_message_variant_b => '月';

  @override
  String get widget_build_birthday_countdown_lines_message_character_birthday =>
      '角色生日';

  @override
  String get widget_build_birthday_countdown_lines_message_birthday_settings =>
      '尚未設定生日';

  @override
  String widget_build_birthday_countdown_lines_message_birthday_countdown(
      Object birthdayLabel) {
    return '距離他的生日・$birthdayLabel';
  }

  @override
  String get widget_build_birthday_countdown_lines_message_today => '就是今天';

  @override
  String widget_build_birthday_countdown_lines_message_days(Object days) {
    return '還有 $days 天';
  }

  @override
  String get widget_build_birthday_countdown_lines_message => '和他相遇';

  @override
  String get widget_build_birthday_countdown_lines_message_variant_b =>
      '尚未有相遇紀錄';

  @override
  String widget_build_birthday_countdown_lines_message_days_variant_b(
      Object value1) {
    return '$value1 天';
  }

  @override
  String get widget_build_birthday_countdown_lines_message_variant_c => '重要的日子';

  @override
  String get widget_build_birthday_countdown_lines_message_date_select =>
      '尚未選擇日期';

  @override
  String widget_build_birthday_countdown_lines_message_elapsed_days(
      Object value1) {
    return '已過 $value1 天';
  }

  @override
  String get widget_settings_remove_title_character_latest => '角色最新貼文';

  @override
  String get widget_settings_remove_subtitle_moment_latest =>
      '不用打開 App，也能看到他的最新動態。';

  @override
  String get widget_settings_remove_title_period => '生理期陪伴';

  @override
  String get widget_settings_remove_subtitle_character_end =>
      '快到、進行中與結束後，都多一點角色的關心。';

  @override
  String get widget_settings_remove_title => '今日一句';

  @override
  String get widget_settings_remove_subtitle_days => '每天打開手機，都有一句話在桌面等著妳。';

  @override
  String get widget_settings_remove_title_reminder => '紀念日／提醒';

  @override
  String get widget_settings_remove_subtitle_character_birthday_reminder =>
      '一起記住相遇、生日，也讓角色提醒妳重要的事。';

  @override
  String get widget_settings_remove_title_character => '角色狀態';

  @override
  String get widget_settings_remove_subtitle_chat_latest_mood =>
      '把聊天室最新的心情、狀態與地點帶到桌面。';

  @override
  String get widget_settings_size_label => '中';

  @override
  String get widget_settings_size_label_message_send => '已送出新增到桌面的請求。';

  @override
  String get widget_settings_size_label_message_try_again_later_failed =>
      '新增到桌面失敗，請稍後再試。';

  @override
  String
      get widget_settings_edit_saved_widget_message_character_reminder_again =>
          '舊版「角色待辦提醒」已併入「紀念日／提醒」，請重新建立。';

  @override
  String get widget_settings_delete_saved_widget_title_delete_small => '刪除小工具？';

  @override
  String
      widget_settings_delete_saved_widget_message_stop_display_long_press_home_after_delete(
          Object value1, Object value2) {
    return '確定要刪除「$value1・$value2」嗎？\n\n刪除後，桌面上的這顆小工具會停止顯示角色內容，並提示玩家長按桌面移除。';
  }

  @override
  String
      get widget_settings_delete_saved_widget_message_delete_settings_small =>
          '已刪除小工具設定；桌面上的對應小工具已停用。';

  @override
  String get widget_settings_message_desktop_widget => '桌面小工具';

  @override
  String get widget_settings_message_character_days => '讓喜歡的角色陪妳出現在每一天。';

  @override
  String get widget_settings_message_small => '我的小工具';

  @override
  String get widget_settings_message_desktop_widget_variant_b => '還沒有桌面小工具';

  @override
  String get widget_settings_message_character_reminder =>
      '選一個喜歡的角色，讓他的提醒、貼文或狀態出現在桌面上。';

  @override
  String widget_settings_message_size(Object value1) {
    return '$value1尺寸';
  }

  @override
  String get widget_settings_tooltip => '新增到桌面';

  @override
  String get widget_settings_tooltip_small => '編輯小工具';

  @override
  String get widget_settings_tooltip_delete_small => '刪除小工具';

  @override
  String get widget_settings_message_desktop_widget_variant_c => '新增桌面小工具';

  @override
  String get widget_settings_message_character_photo_content_select_small =>
      '每個小工具都可以獨立選擇角色、角色照片與顯示內容，也可以同時放多個角色在桌面上。';

  @override
  String get widget_settings_desktop_type_selection_message_select_small =>
      '選擇小工具';

  @override
  String get widget_settings_desktop_type_selection_message_select =>
      '先選擇妳想放到桌面的陪伴方式。';

  @override
  String
      get widget_settings_go_to_photo_step_message_try_again_later_failed_load_character_photo =>
          '角色照片載入失敗，請稍後再試。';

  @override
  String get widget_settings_message_character_select => '選擇角色';

  @override
  String get widget_settings_message_character_friend_days =>
      '只顯示妳已加好友或曾經聊過天的角色。';

  @override
  String get widget_settings_hint_character_search => '搜尋角色';

  @override
  String get widget_settings_message_try_again_later_failed_load_character =>
      '角色載入失敗，請稍後再試。';

  @override
  String get widget_settings_message_current_character_chat_friend_add =>
      '目前沒有符合的角色。先和角色聊聊天，或把他加入好友吧。';

  @override
  String get widget_settings_message_character_photo_select => '下一步・選擇角色照片';

  @override
  String
      get widget_settings_desktop_photo_selection_message_character_photo_select =>
          '選擇角色照片';

  @override
  String
      widget_settings_desktop_photo_selection_message_current_affection_unlocked_photo(
          Object value1) {
    return '目前好感度 $value1・已解鎖的照片可以直接使用。';
  }

  @override
  String
      get widget_settings_desktop_photo_selection_message_current_character_photo =>
          '這個角色目前沒有可用照片。';

  @override
  String
      widget_settings_desktop_photo_selection_message_required_affection_unlock_photo(
          Object value1) {
    return '需要好感度 $value1 才能解鎖這張照片。';
  }

  @override
  String get widget_settings_message_photo_public => '公開照片';

  @override
  String widget_settings_message_unlock(Object value1) {
    return '好感 $value1 解鎖';
  }

  @override
  String widget_settings_message_unlocked(Object value1) {
    return '已解鎖・好感 $value1';
  }

  @override
  String get widget_settings_message_content_settings => '下一步・設定顯示內容';

  @override
  String get widget_settings_open_preview_message_player_select =>
      '請先選擇一個玩家建立的事件／待辦。';

  @override
  String get widget_settings_pick_custom_memo_event_message_login_account =>
      '請先登入帳號。';

  @override
  String
      get widget_settings_pick_custom_memo_event_message_memo_current_character =>
          '這個角色目前還沒有建立任何事件／備忘錄。';

  @override
  String get widget_settings_pick_custom_memo_event_message_player_select =>
      '選擇玩家建立的事件';

  @override
  String get widget_settings_message_try_again_later_failed_load =>
      '事件讀取失敗，請稍後再試。';

  @override
  String get widget_settings_message_content_settings_variant_b => '設定顯示內容';

  @override
  String get widget_settings_subtitle_content => '調整妳想在桌面上看到的內容。';

  @override
  String get widget_settings_message_small_variant_b => '下一步・預覽小工具';

  @override
  String get widget_settings_title => '貼文顯示';

  @override
  String get widget_settings_title_variant_b => '顯示貼文圖片';

  @override
  String get widget_settings_title_variant_c => '顯示心動數';

  @override
  String get widget_settings_title_comment => '顯示留言數';

  @override
  String get widget_settings_title_variant_d => '隱私與陪伴';

  @override
  String get widget_settings_title_variant_e => '隱私模式';

  @override
  String get widget_settings_subtitle_period_character =>
      '桌面只顯示角色關心，不直接寫出生理期資訊。';

  @override
  String get widget_settings_title_variant_f => '詳細模式';

  @override
  String get widget_settings_subtitle_end => '可顯示快到了、進行中或剛結束等週期狀態。';

  @override
  String get widget_settings_title_variant_g => '顯示週期狀態';

  @override
  String get widget_settings_title_time => '顯示時間';

  @override
  String get widget_settings_title_update => '更新方式';

  @override
  String get widget_settings_message_update_days => '每天更新一次';

  @override
  String get widget_settings_message_update => '每次打開 App 後更新';

  @override
  String get widget_settings_text_update => '打開 App 後更新';

  @override
  String get widget_settings_title_content => '紀念日內容';

  @override
  String get widget_settings_title_days => '相遇天數';

  @override
  String get widget_settings_subtitle_character_today_days => '顯示妳和角色認識到今天的天數。';

  @override
  String get widget_settings_subtitle_character_birthday => '顯示距離角色生日還有多久。';

  @override
  String get widget_settings_title_player => '玩家建立的事件／待辦';

  @override
  String get widget_settings_message_memo_character_select_reminder =>
      '從這個角色的備忘錄／提醒中選擇一個事件或待辦。';

  @override
  String widget_settings_message_selected(Object _selectedMemoContent) {
    return '已選：$_selectedMemoContent';
  }

  @override
  String get widget_settings_message_select => '最多選擇 3 項';

  @override
  String get widget_settings_message_character => '角色狀態最多顯示 3 項。';

  @override
  String get widget_settings_message_small_variant_c => '預覽小工具';

  @override
  String get widget_settings_title_confirm => '最後確認';

  @override
  String get widget_settings_subtitle_large => '先看看放到桌面上大概會長什麼樣子。';

  @override
  String get widget_settings_title_size => '尺寸';

  @override
  String get widget_settings_title_variant_h => '版型';

  @override
  String get widget_settings_label_photo => '滿版照片';

  @override
  String get widget_settings_label_character => '角色卡式';

  @override
  String get widget_settings_message_sync => '正在同步…';

  @override
  String get widget_settings_message_desktop_widget_add => '加入桌面小工具';

  @override
  String get widget_settings_sample_lines_message_today_end => '「今天比預想中早一點結束。」';

  @override
  String get widget_settings_sample_lines_message_days => '「這幾天別太勉強自己。」';

  @override
  String get widget_settings_sample_lines_message_period => '生理期進行中';

  @override
  String get widget_settings_sample_lines_message_today => '「今天多休息一點。」';

  @override
  String get widget_settings_sample_lines_message_today_variant_b =>
      '「今天也別忘了好好吃飯。」';

  @override
  String get widget_settings_sample_lines_label_birthday_countdown => '距離他的生日';

  @override
  String get widget_settings_sample_lines_label_days => '還有 12 天';

  @override
  String get widget_settings_sample_lines_label_days_variant_b => '128 天';

  @override
  String get widget_settings_sample_lines_message_mood => '心情｜有點疲倦';

  @override
  String get widget_settings_sample_lines_message_end => '狀態｜剛結束工作';

  @override
  String get widget_settings_sample_lines_message => '地點｜公司樓下';

  @override
  String get widget_settings_sample_lines_message_variant_b => '關係｜戀人';

  @override
  String get widget_settings_sample_lines_message_variant_c => '衣著｜淺灰色針織衫';

  @override
  String get widget_settings_sample_lines_message_days_variant_b => '天氣｜微涼';

  @override
  String get widget_settings_sample_lines_message_variant_d => '想法｜想早點見到妳';

  @override
  String get widget_settings_sample_lines_message_variant_e => '動作｜正在收拾桌面';

  @override
  String get widget_settings_sample_lines_message_affection => '好感度｜安定而親近';

  @override
  String get edit_profile_message => '個人裝扮';

  @override
  String get edit_profile_message_current => '目前未使用';

  @override
  String
      get event_memory_character_load_characters_message_login_character_select =>
          '請先登入後再選擇角色';

  @override
  String get event_memory_character_center_message_memory_select =>
      '選擇想一起留下這段回憶的人';

  @override
  String get event_memory_character_center_message_character_friend_add =>
      '只有你自己建立的角色，以及已加入好友的角色會出現在這裡。';

  @override
  String get event_memory_character_center_message_current_character_select =>
      '目前沒有可以選擇的角色';

  @override
  String
      get event_memory_character_center_message_public_character_character_friend_add =>
          '建立自己的角色，或先將喜歡的公開角色加入好友。';

  @override
  String get event_memory_character_message_character_select => '請先選擇角色';

  @override
  String event_memory_character_message_continue(Object value1) {
    return '與 $value1 繼續';
  }

  @override
  String get event_memory_character_card_message_private => '我的・私人';

  @override
  String get event_memory_character_error_label_load_again => '重新讀取';

  @override
  String
      get event_memory_collection_show_collection_intro_if_needed_message_collection =>
          '拾光收藏';

  @override
  String
      get event_memory_collection_show_collection_intro_if_needed_message_collection_content =>
          '這裡是收藏列表，可以看看自己所有收藏的內容';

  @override
  String get event_memory_collection_text_collection_login => '請先登入後查看收藏';

  @override
  String get event_memory_collection_message_memory => '回憶';

  @override
  String get event_memory_collection_message_chat_background => '聊天室背景';

  @override
  String get event_memory_collection_message_avatar_frame_collection =>
      '還沒有收藏頭像框喔';

  @override
  String get event_memory_collection_message_avatar_frame =>
      '之後獲得的限定頭像框會出現在這裡。';

  @override
  String get event_memory_collection_message_collection_sticker => '還沒有收藏貼紙喔';

  @override
  String get event_memory_collection_message_sticker => '之後收集到的貼紙都會放在這裡。';

  @override
  String get event_memory_collection_message_collection_chat_background =>
      '還沒有收藏聊天室背景喔';

  @override
  String get event_memory_collection_message_chat_background_variant_b =>
      '之後獲得的限定聊天室背景會出現在這裡。';

  @override
  String get event_memory_collection_tab_title_collection_temporary =>
      '暫時讀不到收藏';

  @override
  String get event_memory_collection_tab_title_collection_memory => '還沒有收藏回憶喔';

  @override
  String get event_memory_collection_tab_subtitle_limited_memory_complete =>
      '完成限定回憶後，可以把喜歡的片段留在這裡。';

  @override
  String get event_memory_collection_item_card_label => '限定物品';

  @override
  String get event_memory_collection_confirm_delete_owned_item_message_delete =>
      '刪除限定物品？';

  @override
  String
      event_memory_collection_confirm_delete_owned_item_message_after_delete_unavailable(
          Object _itemTypeLabel) {
    return '刪除後將無法再使用這個$_itemTypeLabel，';
  }

  @override
  String
      get event_memory_collection_confirm_delete_owned_item_message_collection =>
          '也不會再出現在「拾光收藏」中。\n\n';

  @override
  String
      get event_memory_collection_confirm_delete_owned_item_message_unavailable =>
          '這代表你將放棄這次取得的限定物品，且此操作無法復原。\n\n';

  @override
  String
      event_memory_collection_confirm_delete_owned_item_message_delete_variant_b(
          Object value1) {
    return '確定要刪除「$value1」嗎？';
  }

  @override
  String
      get event_memory_collection_confirm_delete_owned_item_message_delete_variant_c =>
          '已刪除限定物品';

  @override
  String
      get event_memory_collection_confirm_delete_owned_item_message_not_found_delete =>
          '找不到這個限定物品，可能已經刪除了';

  @override
  String
      get event_memory_collection_confirm_delete_owned_item_message_collection_current_delete =>
          '這個收藏目前不能刪除';

  @override
  String get event_memory_collection_show_preview_message => '圖片準備中';

  @override
  String get event_memory_collection_show_preview_message_failed_load =>
      '圖片載入失敗';

  @override
  String get event_memory_collection_save_to_gallery_message_save_current =>
      '網頁版目前不支援直接儲存到手機相簿';

  @override
  String get event_memory_collection_save_to_gallery_message_save_memory =>
      '需要相簿權限才能儲存這段回憶';

  @override
  String get event_memory_collection_save_to_gallery_message_memory =>
      '回憶圖片還沒準備好，請再試一次';

  @override
  String get event_memory_collection_save_to_gallery_message_failed_memory =>
      '產生回憶圖片失敗';

  @override
  String get event_memory_collection_save_to_gallery_message_save =>
      '已儲存到手機相簿 ♡';

  @override
  String
      get event_memory_collection_save_to_gallery_message_save_confirm_failed =>
          '儲存失敗，請確認相簿權限後再試一次';

  @override
  String
      get event_memory_collection_delete_collection_title_collection_cancel =>
          '取消收藏？';

  @override
  String
      get event_memory_collection_delete_collection_message_collection_cancel_memory =>
          '取消收藏後，這段回憶將不會再出現在「拾光收藏」中。\n\n確定要取消收藏嗎？';

  @override
  String
      get event_memory_collection_delete_collection_message_try_again_later_collection_cancel_failed =>
          '取消收藏失敗，請稍後再試';

  @override
  String get event_memory_collection_message_collection_memory => '回憶收藏';

  @override
  String get event_memory_collection_label_play => '再次播放';

  @override
  String get event_memory_collection_label_save => '正在儲存…';

  @override
  String get event_memory_collection_label_save_variant_b => '儲存到手機相簿';

  @override
  String get event_memory_collection_collected_card_message_limited_memory =>
      '戀戀拾光・限定回憶';

  @override
  String get event_memory_collection_create_state_message_end_story =>
      '有些瞬間，\n並不會因為故事結束而消失。';

  @override
  String get event_memory_collection_text_collection => '這段收藏沒有可重播的 Scene';

  @override
  String get event_memory_collection_message => '略過';

  @override
  String get event_memory_collection_message_end => '點擊結束';

  @override
  String get event_memory_collection_message_continue => '點擊繼續';

  @override
  String get event_memory_collection_message_variant_b => '點擊顯示全文';

  @override
  String get event_memory_collection_collected_label_collection => '剛剛收藏';

  @override
  String get event_memory_collection_collected_item_label_collection_date =>
      '收藏日期未記錄';

  @override
  String event_memory_collection_collected_item_label_collection(
      Object day, Object month, Object value1) {
    return '收藏於 $value1/$month/$day';
  }

  @override
  String get event_memory_text_not_found_event => '找不到活動資料';

  @override
  String get event_memory_message_limited_memory_failed_load => '限定回憶讀取失敗';

  @override
  String get event_memory_as_map_label_unlocked => '已解鎖';

  @override
  String event_memory_as_map_label_unlock(Object currencyIcon,
      Object currencyName, Object currentValue, Object requiredValue) {
    return '累積 $currencyIcon $requiredValue $currencyName 解鎖（$currentValue / $requiredValue）';
  }

  @override
  String get event_memory_as_map_label_unlock_task_event_complete =>
      '完成指定活動任務後解鎖';

  @override
  String get event_memory_as_map_label_redeem_unlock_event => '兌換指定活動商品後解鎖';

  @override
  String get event_memory_as_map_label_unlock_variant_b => '尚未解鎖';

  @override
  String get event_memory_hero_message => '把只屬於你們的片段，留在這個季節裡。';

  @override
  String event_memory_hero_message_limited_memory(
      Object totalCount, Object unlockedCount) {
    return '限定回憶  $unlockedCount / $totalCount';
  }

  @override
  String get event_memory_status_label_unlocked => '已解鎖・尚未觀看';

  @override
  String get event_memory_status_label => '已觀看';

  @override
  String get event_memory_status_label_collection => '已收藏';

  @override
  String get event_memory_footer_label_memory_start => '可以開始這段回憶';

  @override
  String get event_memory_footer_label => '可以再次觀看';

  @override
  String get event_memory_footer_label_collection => '已收藏至拾光收藏';

  @override
  String get event_memory_empty_message_limited_memory_event_public =>
      '這次活動還沒有公開限定回憶';

  @override
  String get event_memory_performance_finish_message_memory => '這段回憶，留下來了。';

  @override
  String get event_memory_performance_finish_message_save_collection =>
      '收藏會保留在遊戲內；只有儲存到手機相簿時，才會向系統要求相簿權限。';

  @override
  String get event_memory_performance_finish_message => '處理中…';

  @override
  String get event_memory_performance_finish_message_collection_memory =>
      '收藏這段回憶';

  @override
  String
      get event_memory_performance_confirm_uncollect_memory_message_collection_cancel_memory_again_remove =>
          '取消後，這段回憶會從「拾光收藏」中移除。之後仍然可以重新觀看並再次收藏。';

  @override
  String
      get event_memory_performance_uncollect_memory_message_collection_login =>
          '請先登入後再管理收藏';

  @override
  String
      get event_memory_performance_collect_memory_message_collection_login_memory =>
          '請先登入後再收藏這段回憶';

  @override
  String
      get event_memory_performance_collect_memory_message_collection_memory =>
          '已收藏這段回憶 ♡';

  @override
  String
      get event_memory_performance_collect_memory_message_try_again_later_collection_failed =>
          '收藏失敗，請稍後再試';

  @override
  String get event_memory_performance_text_panel_message_complete => '點擊完成';

  @override
  String get event_memory_performance_build_performance_message => '跳過';

  @override
  String get event_memory_performance_text_play => '沒有可播放的 Scene';

  @override
  String get event_memory_profile_change_profile_message_profile => '更換拾光檔案';

  @override
  String get event_memory_profile_message_profile_confirm => '確認拾光檔案';

  @override
  String get event_memory_profile_center_text_profile_not_found =>
      '找不到可使用的拾光檔案';

  @override
  String get event_memory_profile_center_message_memory => '這段回憶，會以誰的身分留下？';

  @override
  String get event_memory_profile_center_message_profile_character_start =>
      '已優先使用你與這個角色最近使用的拾光檔案，也可以在開始前更換。';

  @override
  String event_memory_profile_center_message(Object value1) {
    return '將以「$value1」與';
  }

  @override
  String event_memory_profile_center_message_memory_variant_b(Object value1) {
    return '「$value1」留下這段回憶';
  }

  @override
  String get event_memory_profile_center_label_memory_start => '開始回憶';

  @override
  String get event_message_failed_load => '活動資料讀取失敗';

  @override
  String get event_message_not_found => '找不到這個活動';

  @override
  String get event_remaining_label => '活動進行中';

  @override
  String event_remaining_label_days(Object value1) {
    return '剩餘 $value1 天';
  }

  @override
  String event_remaining_label_hours(Object value1) {
    return '剩餘 $value1 小時';
  }

  @override
  String get event_remaining_label_end => '即將結束';

  @override
  String get event_balance_pill_tooltip_back => '返回';

  @override
  String event_claim_task_message_claim_current(
      Object currency, Object reward, Object value1, Object value2) {
    return '已領取 $value1 $reward $value2，目前共有 $currency';
  }

  @override
  String get event_claim_task_message_reward_claim => '獎勵已領取';

  @override
  String get event_claim_task_message_claim_failed => '領取失敗';

  @override
  String get event_claim_task_message_task_claim => '這個任務已經領取過了';

  @override
  String get event_claim_task_message_incomplete_task => '任務尚未完成';

  @override
  String get event_task_list_label_task_load => '讀取任務中…';

  @override
  String get event_task_list_label_task_current => '目前沒有任務';

  @override
  String get event_task_list_label_task_login_progress => '登入後即可查看活動任務進度';

  @override
  String get event_milestone_progress_label_reward_load => '讀取累積獎勵中…';

  @override
  String get event_milestone_progress_label_reward_current => '目前沒有累積獎勵';

  @override
  String event_build_with_total_message_current(Object totalEarned) {
    return '目前  $totalEarned';
  }

  @override
  String get event_progress_ref_message_redeem_confirm => '確認兌換';

  @override
  String event_progress_ref_message_redeem_flowers(
      Object itemName, Object price, Object rewardAmount, Object value1) {
    return '要使用 $value1 $price 兌換「$itemName」嗎？\n\n兌換後可獲得 $rewardAmount 花花。';
  }

  @override
  String event_progress_ref_message_redeem(
      Object itemName, Object price, Object value1) {
    return '要使用 $value1 $price 兌換「$itemName」嗎？';
  }

  @override
  String event_progress_ref_message_redeem_success_flowers(
      Object returnedReward) {
    return '兌換成功！獲得 $returnedReward 花花';
  }

  @override
  String event_progress_ref_message_event_collection_redeem_success_add(
      Object itemName) {
    return '兌換成功！「$itemName」已加入活動收藏';
  }

  @override
  String get event_progress_ref_message_redeem_failed => '兌換失敗';

  @override
  String get event_progress_ref_message_redeem_variant_b => '這個商品已經兌換過了';

  @override
  String get event_progress_ref_message_insufficient => '貨幣不足';

  @override
  String event_progress_ref_message_insufficient_variant_b(Object value1) {
    return '$value1不足';
  }

  @override
  String get event_progress_ref_message_redeem_variant_c => '兌換';

  @override
  String get event_progress_ref_message_redeem_variant_d => '已兌換';

  @override
  String event_message_redeem_flowers(Object rewardAmount) {
    return '兌換後可獲得 $rewardAmount 花花';
  }

  @override
  String event_message_redeem(Object redeemedCount) {
    return '已兌換 $redeemedCount 次';
  }

  @override
  String get event_message_event_shop_login => '登入後即可使用活動商店';

  @override
  String get event_message_redeem_current => '目前沒有可兌換商品';

  @override
  String event_shop_item_card_message_flowers(Object rewardAmount) {
    return '可獲得 $rewardAmount 花花';
  }

  @override
  String get event_message_insufficient => '不足';

  @override
  String get notification_message_player => '玩家附加圖片';

  @override
  String notification_message_qixi_letter(Object value1) {
    return '來自 $value1 的七夕信';
  }

  @override
  String recommendation_remaining_label_days(Object value1) {
    return '剩 $value1 天';
  }

  @override
  String recommendation_remaining_label_hours(Object value1) {
    return '剩 $value1 小時';
  }

  @override
  String get settings_subtitle_character_days => '讓喜歡的角色陪妳出現在每一天';

  @override
  String moment_notification_comment_on_character_post(
      Object authorName, Object commentText, Object senderNickname) {
    return '$senderNickname給$authorName留了話：「$commentText」';
  }

  @override
  String get inbox_content_text_message_customer_service_message_send =>
      '已送出的客服信件';

  @override
  String get character_edit_relationship_none_label => '无';

  @override
  String get auth_cancel_account_deletion_failed => '取消刪除帳號失敗，請稍後再試';

  @override
  String get auth_delete_account_failed => '刪除帳號失敗';

  @override
  String get auth_request_account_deletion_failed => '申請刪除帳號失敗，請稍後再試';

  @override
  String get theme_font_shiguang_serif => '拾光宋體';

  @override
  String get theme_font_clean_sans => '清雅黑體';

  @override
  String get theme_font_system => '系統字體';

  @override
  String get theme_font_shiguang_serif_description => '文青柔和，適合沉浸閱讀';

  @override
  String get theme_font_clean_sans_description => '清楚俐落，長時間閱讀較輕鬆';

  @override
  String get theme_font_system_description => '跟隨手機系統預設字體';

  @override
  String get font_selection_serif_name => '思源宋體';

  @override
  String get font_selection_sans_name => '思源黑體';

  @override
  String get font_selection_system_name => '系統字體';

  @override
  String get font_selection_serif_description => '典雅的襯線字體，適合沉浸閱讀。';

  @override
  String get font_selection_sans_description => '清晰柔和的無襯線字體。';

  @override
  String get font_selection_system_description => '使用裝置預設字體。';

  @override
  String get font_selection_preview_sentence => '與你喜歡的他，再次寫下屬於你們的故事。';

  @override
  String get avatar_frame_error_generic => '錯誤';

  @override
  String get avatar_frame_sign_in_required => '請先登入';

  @override
  String get avatar_frame_default_name => '活動頭像框';

  @override
  String get background_exclusive_photos_tab => '專屬照片';

  @override
  String get background_world_sign_in_chat => '請先登入並進入世界聊天室';

  @override
  String get background_world_photo_load_error => '錯誤';

  @override
  String get background_world_no_photos => '目前尚無可選擇的世界照片';

  @override
  String get background_world_cover => '世界觀封面';

  @override
  String get background_world_cover_confirm => '要將世界觀封面設為這個聊天室的背景嗎？';

  @override
  String get background_world_default_limited => '限定背景';

  @override
  String get background_world_default_character => '角色';

  @override
  String get background_world_no_character_photos => '尚無可使用的角色照片';

  @override
  String background_world_unlock_required(int count) {
    return '需要 $count 好感度才能解鎖';
  }

  @override
  String background_world_character_confirm(String name) {
    return '要把「$name」的照片設為世界聊天室背景嗎？';
  }

  @override
  String background_world_affection_count(int count) {
    return '$count 好感度';
  }

  @override
  String get reply_selection => '回覆選擇';

  @override
  String get chat_home_character_tab => '角色聊天';

  @override
  String get chat_home_world_tab => '開放世界';

  @override
  String get chat_home_world_error_generic => '錯誤';

  @override
  String get chat_home_world_pinned => '已置頂世界觀聊天室';

  @override
  String get chat_home_world_deleted => '開放世界聊天室與對話紀錄已刪除';

  @override
  String get chat_home_world_action_done => '操作完成';

  @override
  String get chat_home_world_rename_title => '為這段記憶命名';

  @override
  String chat_home_world_delete_confirm(String name) {
    return '確定刪除「$name」的開放世界聊天紀錄？\n\n這將永久刪除對話、劇情摘要、人物關係和備忘錄，無法復原。創作者公開的世界設定不會受到影響。';
  }

  @override
  String get chat_home_world_empty_title => '還沒有開放世界聊天紀錄';

  @override
  String get chat_home_world_empty_desc => '進入開放世界並開始遊玩後，聊天紀錄就會顯示在這裡。';

  @override
  String get chat_home_world_unnamed => '未命名世界';

  @override
  String get chat_home_world_private_test => '私人試玩';

  @override
  String get chat_home_world_no_messages => '尚無訊息';

  @override
  String get expand_features => '展開功能';

  @override
  String get chat_sticker_all => '全部';

  @override
  String get chat_mode_short_daily => '日常';

  @override
  String get chat_mode_short_story => '劇情';

  @override
  String get chat_mode_short_immersive => '沉浸';

  @override
  String get chat_mode_short_resonance => '共鳴';

  @override
  String get chat_mode_short_gemini => '閒聊';

  @override
  String get chat_theater_tool => '劇場';

  @override
  String chat_regenerate_insufficient_flowers(int cost) {
    return '花花不足，重新生成需要 $cost 朵';
  }

  @override
  String get chat_regenerate_paid_title => '付費重新生成';

  @override
  String chat_regenerate_paid_confirm(int cost) {
    return '今日免費次數已用完，本次依目前模式收取 $cost 朵花花。是否繼續？';
  }

  @override
  String get chat_generic_error => '錯誤';

  @override
  String get chat_regenerate_confirm => '確認';

  @override
  String get comment_add_photo => '加入照片';

  @override
  String get comment_error_generic => '錯誤';

  @override
  String creator_profile_report_reason_prompt(String creatorName) {
    return '請選擇檢舉「$creatorName」的原因：';
  }

  @override
  String get creator_profile_open_worlds => '開放世界';

  @override
  String get creator_profile_generic_error => '錯誤';

  @override
  String get creator_profile_refresh => '重新整理';

  @override
  String get creator_profile_no_open_worlds => '這位創作者尚未發布開放世界';

  @override
  String get creator_profile_unnamed_world => '未命名世界';

  @override
  String get creator_program_required_fields => '請填寫創作方向與申請原因。';

  @override
  String get creator_program_submitted => '申請已送出，審核約需 1～3 天。';

  @override
  String get creator_program_error => '錯誤';

  @override
  String get creator_program_login_required => '請先登入後再申請創作者計畫。';

  @override
  String get creator_program_title => '創作者計畫';

  @override
  String get creator_program_headline => '讓創作被更多人看見';

  @override
  String get creator_program_intro =>
      '只要你有公開創作，就歡迎申請加入《戀戀拾光》創作者計畫。申請送出後，官方會在 1～3 天內完成審核。';

  @override
  String get creator_program_benefits_title => '計畫福利';

  @override
  String get creator_program_benefit_dashboard =>
      '創作者後台：查看粉絲數、公開角色數、總愛心與本月新增粉絲。';

  @override
  String get creator_program_benefit_fans => '粉絲經營：可寄信、管理粉絲，並用自己的花花贈送粉絲福利。';

  @override
  String get creator_program_benefit_exposure =>
      '官方曝光：新角色有機會優先登上 IG 與遊戲內創作者推薦。';

  @override
  String get creator_program_benefit_monthly =>
      '每月創作獎勵：當月新增並公開至少 3 隻全新角色，次月可獲 520 朵花花。';

  @override
  String get creator_program_benefit_merch =>
      '實體合作：旗下角色若進入官方實體商品／禮盒合作，可依合作企劃獲得現金創作獎勵。';

  @override
  String creator_program_last_review_note(String reason) {
    return '上次審核說明：$reason';
  }

  @override
  String get creator_program_apply_heading => '申請加入';

  @override
  String get creator_program_direction_label => '創作方向';

  @override
  String get creator_program_direction_hint => '例如：現代戀愛、古風、奇幻、BL、GL…';

  @override
  String get creator_program_reason_label => '想加入創作者計畫的原因';

  @override
  String get creator_program_reason_hint => '和我們說說你想怎麼經營自己的角色與粉絲。';

  @override
  String get creator_program_social_label => '社群連結（選填）';

  @override
  String get creator_program_social_hint => 'IG、Threads、個人網站等';

  @override
  String get creator_program_submit => '送出申請';

  @override
  String get creator_program_public_character_note =>
      '送出前系統會確認帳號目前至少有 1 隻公開角色。';

  @override
  String get creator_program_status_pending => '申請審核中';

  @override
  String get creator_program_status_pending_desc =>
      '申請已送達，審核約需 1～3 天。完成後會透過戀戀信箱通知你。';

  @override
  String get creator_program_status_approved => '創作者資格已通過 🎉';

  @override
  String get creator_program_status_approved_desc =>
      '恭喜加入《戀戀拾光》創作者計畫！創作者後台、粉絲管理與推薦橫幅會在接下來的功能中與這個資格連動。';

  @override
  String get creator_program_status_suspended => '創作者資格暫停';

  @override
  String get creator_program_status_suspended_desc =>
      '目前暫時無法使用創作者專屬功能。請查看戀戀信箱中的官方通知。';

  @override
  String get creator_program_status_revoked => '創作者資格已取消';

  @override
  String get creator_program_status_revoked_desc =>
      '目前無法使用創作者專屬功能。若有疑問，可透過客服聯繫官方。';

  @override
  String get creator_program_status_title => '創作者資格狀態';

  @override
  String creator_program_current_status(String status) {
    return '目前狀態：$status';
  }

  @override
  String creator_program_official_note(String reason) {
    return '官方說明：$reason';
  }

  @override
  String get creator_dashboard_error1 => '錯誤';

  @override
  String get creator_dashboard_access_title1 => '創作者後台';

  @override
  String get creator_dashboard_status_notice_title1 => '創作者後台資格通知';

  @override
  String get creator_dashboard_apply_title1 => '申請創作者後台';

  @override
  String get creator_dashboard_access_subtitle1 => '角色遊玩數據・粉絲新增與移除・粉絲管理';

  @override
  String get creator_dashboard_pending1 => '申請已送出・官方審核中';

  @override
  String get creator_dashboard_legacy_pending1 => '申請資料待官方確認';

  @override
  String get creator_dashboard_syncing1 => '後台權限同步中，請稍後再試';

  @override
  String get creator_dashboard_suspended1 => '後台使用權限已暫停，請聯繫官方';

  @override
  String get creator_dashboard_apply_subtitle1 => '申請開通角色數據與粉絲管理工具';

  @override
  String get creator_dashboard_rejected1 => '申請未通過・可重新申請';

  @override
  String get creator_dashboard_submitted1 => '申請已送出，請等待官方審核';

  @override
  String get creator_dashboard_benefits_title1 => '創作者後台提供的功能';

  @override
  String get creator_dashboard_benefit_monthly1 =>
      '🌸 每月創作獎勵：當月新建並公開 3 位不同角色，可手動領取 300 朵花花（每月限一次）。';

  @override
  String get creator_dashboard_benefit_analytics1 =>
      '• 查看公開角色遊玩數據、粉絲總數及粉絲新增／移除紀錄';

  @override
  String get creator_dashboard_benefit_mail1 => '• 粉絲信件：單人私信與全體公告（依每日額度）';

  @override
  String get creator_dashboard_benefit_gifts1 => '• 粉絲福利：使用自己的花花贈送追蹤者';

  @override
  String get creator_dashboard_reward_note1 =>
      '須經官方審核通過；私人角色、草稿、舊角色重新公開皆不列入每月獎勵。';

  @override
  String get creator_dashboard_apply_cta1 => '點此了解並申請後台權限';

  @override
  String get creator_dashboard_my_characters1 => '我的角色';

  @override
  String get creator_dashboard_my_worlds1 => '我的開放世界';

  @override
  String get creator_dashboard_create_world1 => '創建開放世界';

  @override
  String get creator_dashboard_public_worlds1 => '已公開世界';

  @override
  String get creator_dashboard_public_worlds_hint1 => '其他玩家可以探索';

  @override
  String get creator_dashboard_private_worlds1 => '私人世界';

  @override
  String get creator_dashboard_private_worlds_hint1 => '只有自己可以查看與編輯';

  @override
  String get creator_dashboard_world_drafts1 => '世界觀草稿';

  @override
  String get creator_dashboard_world_drafts_hint1 => '尚未建立完成的世界';

  @override
  String get creator_dashboard_no_drafts1 => '目前沒有草稿';

  @override
  String get creator_dashboard_no_worlds1 => '目前沒有世界觀';

  @override
  String get creator_dashboard_unnamed_world1 => '未命名世界觀';

  @override
  String get creator_dashboard_delete_world_draft1 => '刪除世界觀草稿';

  @override
  String get creator_dashboard_private_test1 => '私人試玩';

  @override
  String get creator_dashboard_delete_world_confirm_title1 => '刪除世界觀草稿？';

  @override
  String get creator_dashboard_delete_world_confirm_body1 =>
      '刪除後無法恢復。已上傳的圖片不會一併刪除。';

  @override
  String get creator_dashboard_draft_deleted1 => '世界觀草稿已刪除';

  @override
  String get creator_dashboard_validation1 => '創作方向須為 2～100 字，申請原因須為 10～500 字';

  @override
  String get creator_dashboard_confirm_application_title1 => '確認申請創作者後台';

  @override
  String get creator_dashboard_confirm_application_body1 =>
      '申請送出後將由官方審核；通過後即可使用創作者後台。申請後台不代表簽訂合作契約。';

  @override
  String get creator_dashboard_confirm_send1 => '確認送出';

  @override
  String get creator_dashboard_form_heading1 => '申請開通戀戀拾光創作者後台';

  @override
  String get creator_dashboard_form_description1 =>
      '請簡單介紹你的創作方向，以及希望如何使用角色數據與粉絲管理功能。審核通過後即可使用創作者後台；此申請不是合作簽約。';

  @override
  String get creator_dashboard_direction_label1 => '創作方向';

  @override
  String get creator_dashboard_direction_hint1 => '例如：現代戀愛、古風、奇幻、BL、GL…';

  @override
  String get creator_dashboard_reason_label1 => '申請後台的原因';

  @override
  String get creator_dashboard_reason_hint1 => '請介紹創作經驗，以及希望使用哪些後台功能';

  @override
  String get creator_dashboard_sending1 => '送出中…';

  @override
  String get creator_dashboard_submit1 => '提交後台申請';

  @override
  String get creator_dashboard_privacy_note1 =>
      '提醒：申請不保證通過，請勿在欄位內填寫身分證字號、銀行帳號或其他敏感個資。';

  @override
  String get creator_dashboard_revoked_limit1 => '後台申請資格已達上限。如有疑問，請聯繫官方。';

  @override
  String get creator_dashboard_revoked_notice1 =>
      '創作者後台使用資格已取消。若需重新申請，請依頁面目前的開放狀態操作。';

  @override
  String get creator_support_page_title1 => '問題回報中心';

  @override
  String get creator_support_new_report1 => '新增問題回報';

  @override
  String get creator_support_error1 => '錯誤';

  @override
  String get creator_support_no_cases1 => '目前沒有回報案件';

  @override
  String get creator_support_unread1 => '未讀';

  @override
  String get creator_support_load_more1 => '載入更多';

  @override
  String get creator_support_category_label1 => '問題分類';

  @override
  String get creator_support_character_optional1 => '相關角色（選填）';

  @override
  String get creator_support_no_character1 => '無指定角色';

  @override
  String get creator_support_report_title1 => '問題標題';

  @override
  String get creator_support_report_description1 => '問題描述';

  @override
  String creator_support_select_images1(int count) {
    return '選擇截圖（$count/3，單張 2MB 以下）';
  }

  @override
  String get creator_support_images_private1 => '截圖僅限案件創作者及官方查看。';

  @override
  String get creator_support_submitting1 => '送出中…';

  @override
  String get creator_support_submit1 => '確認提交';

  @override
  String get creator_support_image_too_large1 => '圖片超過 2MB，請換一張';

  @override
  String get creator_support_fill_title_description1 => '請填寫標題及內容';

  @override
  String get creator_support_case_sent1 => '案件已送出';

  @override
  String creator_support_case_sent_partial1(int count) {
    return '案件已送出，但 $count 張截圖上傳失敗';
  }

  @override
  String get creator_support_detail_title1 => '案件詳情';

  @override
  String get creator_support_image_max1 => '單張截圖不得超過 2MB';

  @override
  String get creator_support_jpg_png_only1 => '僅支援 JPG / PNG';

  @override
  String get creator_support_reply_sent1 => '回覆已送出';

  @override
  String creator_support_reply_sent_partial1(int count) {
    return '文字已送出，但 $count 張圖片上傳失敗';
  }

  @override
  String get creator_support_empty_content1 => '內容不能為空';

  @override
  String get creator_support_recall_message1 => '收回訊息';

  @override
  String get creator_support_delete_message1 => '刪除訊息';

  @override
  String get creator_support_recall_warning1 => '雙方都會看到「此訊息已收回」，附件將無法查看。';

  @override
  String get creator_support_delete_warning1 => '只從自己的畫面隱藏，對方仍保留訊息。';

  @override
  String get creator_support_cancel1 => '取消';

  @override
  String get creator_support_confirm1 => '確定';

  @override
  String get creator_support_operation_success1 => '操作成功';

  @override
  String get creator_support_edit_message1 => '編輯訊息';

  @override
  String creator_support_recall_remaining1(int seconds) {
    return '收回訊息（剩餘 $seconds 秒）';
  }

  @override
  String get creator_support_recall_expired1 => '收回訊息（已超過 60 秒）';

  @override
  String get creator_support_case_updated1 => '案件已更新';

  @override
  String get creator_support_loading1 => '載入中…';

  @override
  String creator_support_creator_uid1(String uid) {
    return '創作者 UID：$uid';
  }

  @override
  String get creator_support_internal_note1 => '官方內部備註（創作者看不到）';

  @override
  String get creator_support_save_internal_note1 => '儲存內部備註';

  @override
  String get creator_support_case_images1 => '案件截圖';

  @override
  String get creator_support_official1 => '戀戀拾光官方';

  @override
  String get creator_support_creator1 => '創作者';

  @override
  String get creator_support_recalled1 => '此訊息已收回';

  @override
  String get creator_support_edited1 => '已編輯';

  @override
  String get creator_support_reply_hint1 => '輸入回覆……';

  @override
  String get creator_support_attach_image1 => '附加截圖（最多 3 張）';

  @override
  String get creator_support_send1 => '送出';

  @override
  String get creator_support_admin_title1 => '創作者案件管理';

  @override
  String get creator_support_new_reply1 => '新回覆';

  @override
  String get creator_support_load_more_cases1 => '載入更多案件';

  @override
  String get creator_support_image_load_error1 => '截圖讀取失敗';

  @override
  String get creator_support_edit_hint1 => '修改訊息內容';

  @override
  String get creator_support_save1 => '儲存';

  @override
  String get creator_support_status_pending1 => '待處理';

  @override
  String get creator_support_status_progress1 => '處理中';

  @override
  String get creator_support_status_waiting1 => '等待補充';

  @override
  String get creator_support_status_resolved1 => '已結案';

  @override
  String get creator_support_cat_character1 => '角色管理問題';

  @override
  String get creator_support_cat_ai1 => 'AI 角色互動異常';

  @override
  String get creator_support_cat_dashboard1 => '創作者後台問題';

  @override
  String get creator_support_cat_cooperation1 => '合作與權益問題';

  @override
  String get creator_support_cat_other1 => '其他問題';

  @override
  String get desktop_widget_size_small1 => '小';

  @override
  String get desktop_widget_size_medium1 => '中';

  @override
  String get desktop_widget_size_large1 => '大';

  @override
  String get desktop_widget_cancel1 => '取消';

  @override
  String get desktop_widget_delete1 => '刪除';

  @override
  String desktop_widget_days_remaining1(int days) {
    return '還有 $days 天';
  }

  @override
  String get desktop_widget_days_today1 => '就是今天';

  @override
  String desktop_widget_days_elapsed1(int days) {
    return '已過 $days 天';
  }

  @override
  String get desktop_widget_daily_quote1 => '今日一句';

  @override
  String get desktop_widget_update_daily1 => '每天更新一次';

  @override
  String get desktop_widget_character_birthday1 => '角色生日';

  @override
  String get desktop_widget_change1 => '更換';

  @override
  String get desktop_widget_mood1 => '心情';

  @override
  String get desktop_widget_current_state1 => '當前狀態';

  @override
  String get desktop_widget_location1 => '地點';

  @override
  String get desktop_widget_relationship1 => '關係';

  @override
  String get desktop_widget_outfit1 => '衣著';

  @override
  String get desktop_widget_weather1 => '天氣';

  @override
  String get desktop_widget_thought1 => '想法';

  @override
  String get desktop_widget_action1 => '動作';

  @override
  String get desktop_widget_affinity1 => '好感度';

  @override
  String get desktop_widget_character_status1 => '角色狀態';

  @override
  String get desktop_widget_no_posts1 => '目前還沒有角色動態';

  @override
  String get desktop_widget_crop_position1 => '調整角色位置';

  @override
  String get desktop_widget_crop_action1 => '放大／拖曳調整取景';

  @override
  String get desktop_widget_crop_hint1 => '進入調整畫面後可雙指縮放、單指拖曳，不會再帶著整個頁面一起上下跑。';

  @override
  String get desktop_widget_crop_title1 => '調整角色取景';

  @override
  String get desktop_widget_reset1 => '重設';

  @override
  String get desktop_widget_crop_instructions1 =>
      '單指拖曳調整上下左右位置；雙指縮放調整大小。框內看到的，就是桌面小工具會顯示的範圍。';

  @override
  String desktop_widget_crop_position_scale1(int x, int y, String scale) {
    return '位置：$x% / $y%　縮放：$scale×';
  }

  @override
  String get desktop_widget_apply1 => '套用';

  @override
  String get desktop_widget_just_posted1 => '剛剛更新了動態';

  @override
  String get desktop_widget_important_day1 => '重要的日子';

  @override
  String get desktop_widget_no_date1 => '尚未選擇日期';

  @override
  String get desktop_widget_first_met1 => '和他相遇';

  @override
  String get desktop_widget_error1 => '錯誤';

  @override
  String get event_memory_select_character_title1 => '選擇角色';

  @override
  String get event_memory_my_characters1 => '我的角色';

  @override
  String get event_memory_friend_characters1 => '好友角色';

  @override
  String get event_memory_friend_badge1 => '好友';

  @override
  String get event_memory_unnamed_character1 => '未命名角色';

  @override
  String get event_memory_generic_error1 => '錯誤';

  @override
  String get memory_collection_title1 => '拾光收藏';

  @override
  String get memory_collection_avatar_frames1 => '頭像框';

  @override
  String get memory_collection_stickers1 => '貼紙';

  @override
  String get memory_collection_memories1 => '回憶';

  @override
  String get memory_collection_try_again1 => '請稍後再試一次。';

  @override
  String get memory_collection_error1 => '錯誤';

  @override
  String get memory_collection_chat_background1 => '聊天室背景';

  @override
  String get memory_collection_got_it1 => '知道了';

  @override
  String get memory_collection_not_now1 => '先不要';

  @override
  String get memory_collection_confirm_delete1 => '確定刪除';

  @override
  String get memory_collection_close1 => '關閉';

  @override
  String get memory_collection_delete1 => '刪除';

  @override
  String get memory_collection_image_preparing1 => '圖片準備中';

  @override
  String get memory_collection_remove_favorite1 => '取消收藏';

  @override
  String get memory_collection_removed1 => '已取消收藏';

  @override
  String get event_memory_performance_opening1 => '有些瞬間，\n並不會因為故事結束而消失。';

  @override
  String get event_memory_performance_generic_error1 => '錯誤';

  @override
  String get event_memory_performance_collected1 => '已收藏';

  @override
  String get event_memory_performance_saving1 => '正在儲存…';

  @override
  String get event_memory_performance_save_gallery1 => '儲存到手機相簿';

  @override
  String get event_memory_performance_done1 => '完成';

  @override
  String get event_memory_performance_uncollect_title1 => '取消收藏？';

  @override
  String get event_memory_performance_not_now1 => '先不要';

  @override
  String get event_memory_performance_uncollect1 => '取消收藏';

  @override
  String get event_memory_performance_uncollected1 => '已取消收藏';

  @override
  String get event_memory_performance_login_to_collect1 => '請先登入後再收藏這段回憶';

  @override
  String get event_memory_performance_web_gallery_unsupported1 =>
      '網頁版目前不支援直接儲存到手機相簿';

  @override
  String get event_memory_performance_gallery_permission1 => '需要相簿權限才能儲存這段回憶';

  @override
  String get event_memory_performance_image_not_ready1 => '回憶圖片還沒準備好，請再試一次';

  @override
  String get event_memory_performance_gallery_saved1 => '已儲存到手機相簿';

  @override
  String get event_memory_performance_skip1 => '略過';

  @override
  String get event_memory_performance_memory_label1 => '回憶';

  @override
  String get event_memory_performance_tap_continue1 => '點擊繼續';

  @override
  String get event_memory_performance_tap_show_full1 => '點擊顯示全文';

  @override
  String get event_memory_performance_brand_limited_memory1 => '戀戀拾光・限定回憶';

  @override
  String get event_ended1 => '活動已結束';

  @override
  String get event_default_name1 => '期間限定活動';

  @override
  String get event_default_subtitle1 => '和他一起留下這個季節的特別回憶。';

  @override
  String get event_currency_default1 => '活動貨幣';

  @override
  String get event_tasks_today1 => '今日任務';

  @override
  String event_tasks_subtitle1(String currency) {
    return '完成任務，收集$currency，解鎖更多限定內容。';
  }

  @override
  String get event_milestones_title1 => '累積進度';

  @override
  String event_milestones_subtitle1(String currency) {
    return '累積$currency，領取活動限定獎勵。';
  }

  @override
  String get event_memory_title1 => '限定回憶';

  @override
  String get event_memory_subtitle1 => '留下這次活動的專屬回憶。';

  @override
  String get event_shop_title1 => '活動商店';

  @override
  String event_shop_subtitle1(String currency) {
    return '使用$currency兌換限定獎勵。';
  }

  @override
  String get event_info_title1 => '活動說明';

  @override
  String get event_info_default1 =>
      '活動期間完成指定任務即可取得活動貨幣。\n兌換的獎勵會依活動規則發放至帳號。\n活動結束後，未使用的活動貨幣將依活動規則處理。';

  @override
  String get event_generic_error1 => '錯誤';

  @override
  String get event_task_default1 => '活動任務';

  @override
  String get event_claimed1 => '已領取';

  @override
  String get event_claim1 => '領取';

  @override
  String get event_in_progress1 => '進行中';

  @override
  String get event_reward_default1 => '限定獎勵';

  @override
  String get event_product_default1 => '活動商品';

  @override
  String get event_cancel1 => '取消';

  @override
  String get event_confirm_exchange1 => '確認兌換';

  @override
  String get event_limited_product1 => '限定商品';

  @override
  String event_insufficient_currency1(String currency) {
    return '$currency不足';
  }

  @override
  String get event_close1 => '關閉';

  @override
  String event_redeemed_count_limit1(int count, int max) {
    return '已兌換 $count / $max 次';
  }

  @override
  String event_redeemed_count1(int count) {
    return '已兌換 $count 次';
  }

  @override
  String get event_redeemed1 => '已兌換';

  @override
  String get event_exchange1 => '兌換';

  @override
  String get login_account_deletion_started1 => '帳號已進入刪除程序';

  @override
  String get login_account_deletion_expired_description1 =>
      '此帳號已超過三天取消期限，無法再恢復使用。如需協助，請聯絡客服。';

  @override
  String get login_account_deletion_confirm1 => '確定';

  @override
  String get event_memory_limited_title1 => '限定回憶';

  @override
  String get moment_detail_add_photo1 => '加入照片';

  @override
  String get moment_detail_error1 => '錯誤';

  @override
  String get notification_claim_before_delete1 => '請先領取花花，再刪除禮物信件';

  @override
  String get notification_error1 => '錯誤';

  @override
  String get notification_creator_gift_already_claimed1 => '這份花花已領取過';

  @override
  String notification_creator_gift_claim_success1(Object amount) {
    return '成功領取 $amount 朵花花！';
  }

  @override
  String get notification_creator_gift_title1 => '創作者贈禮';

  @override
  String notification_creator_gift_amount1(Object amount) {
    return '$amount 朵花花';
  }

  @override
  String get notification_creator_gift_claimed1 => '已領取';

  @override
  String get notification_creator_gift_claiming1 => '領取中…';

  @override
  String get notification_creator_gift_claim_button1 => '領取花花';

  @override
  String get notification_support_subject1 => '玩家送出的標題';

  @override
  String get notification_support_content1 => '玩家送出的內容';

  @override
  String get notification_support_reported1 => '被回報的內容';

  @override
  String get notification_support_reply1 => '客服回覆';

  @override
  String get notification_share_mail1 => '分享信件';

  @override
  String get notification_original_question1 => '你原本詢問';

  @override
  String get notification_preferences_chat_title1 => '角色聊天';

  @override
  String get notification_preferences_chat_subtitle1 => '角色回覆訊息的推播';

  @override
  String get notification_preferences_moments_title1 => '新瞬間';

  @override
  String get notification_preferences_moments_subtitle1 => '關注的創作者及角色發布新貼文';

  @override
  String get notification_preferences_social_title1 => '社交通知';

  @override
  String get notification_preferences_social_subtitle1 => '按讚、留言、追蹤與角色互動';

  @override
  String get notification_preferences_announcements_title1 => '官方公告';

  @override
  String get notification_preferences_announcements_subtitle1 => '一般官方公告推播';

  @override
  String get notification_preferences_events_title1 => '活動提醒';

  @override
  String get notification_preferences_events_subtitle1 => '活動即將結束的推播';

  @override
  String get notification_preferences_save_failed1 => '通知設定儲存失敗，請稍後重試';

  @override
  String get notification_preferences_page_title1 => '通知偏好';

  @override
  String get notification_preferences_login_required1 => '請先登入帳號';

  @override
  String get notification_preferences_load_failed1 => '無法讀取通知偏好，請稍後再試';

  @override
  String get notification_preferences_footer1 =>
      '此處設定同步至同一玩家帳號的所有裝置。手機系統通知權限需在各裝置分別設定。關閉推播不會刪除遊戲內信箱或已收到的通知。';

  @override
  String get official_studio_text_0011 => '導覽已結束，但同步觀看紀錄失敗，之後可能再次顯示';

  @override
  String get official_studio_text_0021 => '請先登入帳號';

  @override
  String get official_studio_text_0031 => '合作創作者專區';

  @override
  String get official_studio_text_0041 => '說明';

  @override
  String get official_studio_text_0051 => '無法驗證合作創作者資格，請稍後再試';

  @override
  String get official_studio_text_0061 => '目前沒有官方合作創作者權限。\n如已審核通過，請聯繫官方確認開通狀態。';

  @override
  String get official_studio_text_0071 => '已認證合作創作者';

  @override
  String get official_studio_text_0081 => '歡迎回到戀戀拾光創作者專區。專屬功能將陸續開放。';

  @override
  String get official_studio_text_0091 => '專屬工具';

  @override
  String get official_studio_text_0101 => '粉絲管理';

  @override
  String get official_studio_text_0111 => '查看追蹤者、移除粉絲';

  @override
  String get official_studio_text_0121 => '創作數據';

  @override
  String get official_studio_text_0131 => '角色人氣與累計遊玩次數';

  @override
  String get official_studio_text_0141 => '粉絲信件';

  @override
  String get official_studio_text_0151 => '寄送訊息給追蹤者';

  @override
  String get official_studio_text_0161 => '粉絲福利';

  @override
  String get official_studio_text_0171 => '贈送自己的花花給追蹤者';

  @override
  String get official_studio_text_0181 => '每月創作獎勵';

  @override
  String get official_studio_text_0191 => '新建並公開 3 位角色，可領取 300 花花';

  @override
  String get official_studio_text_0201 => '專屬橫幅';

  @override
  String get official_studio_text_0211 => '設定創作者公開頁面的橫幅圖片';

  @override
  String get official_studio_text_0221 => '合作資訊';

  @override
  String get official_studio_text_0231 => '合作狀態、權益與公告';

  @override
  String get official_studio_text_0241 => '問題回報中心';

  @override
  String get official_studio_text_0251 => '提出問題、查看官方回覆與處理進度';

  @override
  String get official_studio_text_0261 => '資格驗證失敗，請稍後重試';

  @override
  String get official_studio_text_0271 => '目前沒有官方合作創作者權限';

  @override
  String get official_studio_text_0281 => '公開角色資料載入失敗';

  @override
  String get official_studio_text_0291 => '創作總覽';

  @override
  String get official_studio_text_0301 => '累計遊玩次數';

  @override
  String get official_studio_text_0311 => '目前追蹤者';

  @override
  String get official_studio_text_0321 => '暫無法取得';

  @override
  String get official_studio_text_0331 => '各公開角色';

  @override
  String get official_studio_text_0341 => '還沒有公開角色，發布後就會顯示在這裡。';

  @override
  String get official_studio_text_0351 => '未命名角色';

  @override
  String get official_studio_text_0361 => '累計遊玩次數（playCount）';

  @override
  String get official_studio_text_0371 =>
      '數據以資料庫現有欄位為準；累計遊玩次數不等於聊天訊息數、獨立玩家數或收入。';

  @override
  String get official_studio_text_0381 => '追蹤者資料載入失敗';

  @override
  String get official_studio_text_0391 => '目前還沒有追蹤者';

  @override
  String get official_studio_text_0401 => '追蹤者名單';

  @override
  String get official_studio_text_0411 => '目前顯示最多 100 位追蹤者；僅顯示公開暱稱與頭像。';

  @override
  String get official_studio_text_0421 => '移除粉絲';

  @override
  String get official_studio_text_0431 => '取消';

  @override
  String get official_studio_text_0441 => '確認移除';

  @override
  String get official_studio_text_0451 => '已移除粉絲';

  @override
  String get official_studio_text_0461 => '移除失敗，請稍後重試';

  @override
  String get official_studio_text_0471 => '玩家';

  @override
  String get official_studio_text_0481 => '無法載入公開資料';

  @override
  String get official_studio_text_0491 => '這位玩家';

  @override
  String get official_studio_text_0501 => '裁切後圖片仍過大，請使用其他圖片';

  @override
  String get official_studio_text_0511 => '橫幅已更新';

  @override
  String get official_studio_text_0521 => '圖片處理失敗，請重新選擇圖片';

  @override
  String get official_studio_text_0531 => '已移除橫幅';

  @override
  String get official_studio_text_0541 => '移除失敗';

  @override
  String get official_studio_text_0551 => '請先登入';

  @override
  String get official_studio_text_0561 => '公開頁橫幅';

  @override
  String get official_studio_text_0571 => '圖片讀取失敗';

  @override
  String get official_studio_text_0581 => '尚未設定橫幅';

  @override
  String get official_studio_text_0591 => '選擇照片後可在白色取景框內調整位置、縮放，確認後才上傳。';

  @override
  String get official_studio_text_0601 => '處理中…';

  @override
  String get official_studio_text_0611 => '選擇圖片並裁切';

  @override
  String get official_studio_text_0621 => '移除目前橫幅';

  @override
  String get official_studio_text_0631 => '無法開啟這張圖片';

  @override
  String get official_studio_text_0641 => '裁切後檔案過大，請更換照片';

  @override
  String get official_studio_text_0651 => '裁切失敗，請再試一次';

  @override
  String get official_studio_text_0661 => '調整橫幅取景';

  @override
  String get official_studio_text_0671 => '移動照片，選擇橫幅要顯示的範圍';

  @override
  String get official_studio_text_0681 => '單指拖曳位置・雙指縮放・也可以用下方滑桿';

  @override
  String get official_studio_text_0691 => '白框內的畫面，就是上傳後的橫幅（2.5：1）';

  @override
  String get official_studio_text_0701 => '縮放';

  @override
  String get official_studio_text_0711 => '重設位置';

  @override
  String get official_studio_text_0721 => '裁切中…';

  @override
  String get official_studio_text_0731 => '確認裁切並上傳';

  @override
  String get official_studio_text_0741 => '合作資格';

  @override
  String get official_studio_text_0751 => '資格確認中';

  @override
  String get official_studio_text_0761 => '目前可使用的專屬工具';

  @override
  String get official_studio_text_0771 => '粉絲管理、創作數據、粉絲信件、花花福利、每月創作獎勵及專屬橫幅。';

  @override
  String get official_studio_text_0781 =>
      '依目前系統規則，當月新建且首次公開 3 位符合資格的角色，可申請領取 300 朵花花。實際資格與核發以後端審核結果為準。';

  @override
  String get official_studio_text_0791 => '官方公告與合約';

  @override
  String get official_studio_text_0801 =>
      '合作條款以雙方實際簽署的版本與官方正式通知為準；此頁不取代合作契約。若有資格或權益相關疑問，請聯繫官方。';

  @override
  String get official_studio_text_0811 => '信件標題須在 1～100 字之間';

  @override
  String get official_studio_text_0821 => '信件內容須在 1～5000 字之間';

  @override
  String get official_studio_text_0831 => '請選擇一位追蹤者';

  @override
  String get official_studio_text_0841 => '確認寄送粉絲信件';

  @override
  String get official_studio_text_0851 => '確定寄送給目前的全部追蹤者嗎？這次將使用 1 次群發額度。';

  @override
  String get official_studio_text_0861 => '確定寄送給這位粉絲嗎？這次將使用 1 次單人私信額度。';

  @override
  String get official_studio_text_0871 => '確認寄出';

  @override
  String get official_studio_text_0881 => '已建立寄送工作；信件將由系統陸續投遞。';

  @override
  String get official_studio_text_0891 => '今日寄送額度';

  @override
  String get official_studio_text_0901 => '台灣時間每天 00:00 重置；群發一次可寄送給所有追蹤者。';

  @override
  String get official_studio_text_0911 => '全體粉絲';

  @override
  String get official_studio_text_0921 => '單一粉絲';

  @override
  String get official_studio_text_0931 => '無法取得粉絲名單';

  @override
  String get official_studio_text_0941 => '目前沒有可以寄信的粉絲';

  @override
  String get official_studio_text_0951 => '選擇追蹤者（前 100 位）';

  @override
  String get official_studio_text_0961 => '信件標題';

  @override
  String get official_studio_text_0971 => '信件內容';

  @override
  String get official_studio_text_0981 => '寫一封給粉絲的信……';

  @override
  String get official_studio_text_0991 => '提交中…';

  @override
  String get official_studio_text_1001 => '確認並寄送';

  @override
  String get official_studio_text_1011 => '寄送紀錄';

  @override
  String get official_studio_text_1021 => '還沒有寄送紀錄';

  @override
  String get official_studio_text_1031 => '排隊中';

  @override
  String get official_studio_text_1041 => '投遞中';

  @override
  String get official_studio_text_1051 => '已完成';

  @override
  String get official_studio_text_1061 => '已取消';

  @override
  String get official_studio_text_1071 => '寄送失敗';

  @override
  String get official_studio_text_1081 => '未命名信件';

  @override
  String get official_studio_text_1091 =>
      '寄送紀錄顯示近 20 筆；取消合作資格後，新的寄送與未投遞的工作都會停止。';

  @override
  String get official_studio_text_1101 => '未設定暱稱的玩家';

  @override
  String get official_studio_text_1111 => '讀取粉絲失敗，請稍後重試';

  @override
  String get official_studio_text_1121 => '花花餘額不足';

  @override
  String get official_studio_text_1131 => '稍後再說';

  @override
  String get official_studio_text_1141 => '前往商店';

  @override
  String get official_studio_text_1151 => '每位粉絲可贈送 1～1000 朵花花';

  @override
  String get official_studio_text_1161 => '每次請選擇 1～20 位粉絲';

  @override
  String get official_studio_text_1171 => '單次贈送最多 5000 朵花花';

  @override
  String get official_studio_text_1181 => '祝福文字最多 300 字';

  @override
  String get official_studio_text_1191 => '確認贈送花花';

  @override
  String get official_studio_text_1201 => '確認贈送';

  @override
  String get official_studio_text_1211 => '這筆贈送已建立，沒有重複扣點';

  @override
  String get official_studio_text_1221 => '粉絲福利・花花贈送';

  @override
  String get official_studio_text_1231 => '無法讀取花花餘額';

  @override
  String get official_studio_text_1241 => '我的花花餘額';

  @override
  String get official_studio_text_1251 => '花花從妳自己的帳戶扣除，不會由平台額外發放。';

  @override
  String get official_studio_text_1261 => '選擇粉絲（單次最多 20 位）';

  @override
  String get official_studio_text_1271 => '依玩家目前公開暱稱或 UID 搜尋；實際送出時由伺服器再次驗證。';

  @override
  String get official_studio_text_1281 => '搜尋粉絲';

  @override
  String get official_studio_text_1291 => '輸入暱稱或玩家 UID';

  @override
  String get official_studio_text_1301 => '清除搜尋';

  @override
  String get official_studio_text_1311 => '目前沒有可以贈送的粉絲';

  @override
  String get official_studio_text_1321 => '這批沒有符合的粉絲，可以繼續搜尋';

  @override
  String get official_studio_text_1331 => '找不到符合的粉絲';

  @override
  String get official_studio_text_1341 => '單次最多選擇 20 位粉絲';

  @override
  String get official_studio_text_1351 => '搜尋中…';

  @override
  String get official_studio_text_1361 => '載入更多粉絲';

  @override
  String get official_studio_text_1371 => '繼續搜尋更多粉絲';

  @override
  String get official_studio_text_1381 => '每位粉絲贈送花花';

  @override
  String get official_studio_text_1391 => '例如：10';

  @override
  String get official_studio_text_1401 => '祝福文字（選填）';

  @override
  String get official_studio_text_1411 => '預計扣除';

  @override
  String get official_studio_text_1421 =>
      '每次最多 20 位粉絲，單次最多 5000 朵。送出時先扣除創作者花花，玩家須至信箱手動領取後才會入帳。';

  @override
  String get official_studio_text_1431 => '無法讀取每月任務';

  @override
  String get official_studio_text_1441 => '讀取進度失敗，請稍後重試';

  @override
  String get official_studio_text_1451 => '確認領取創作獎勵';

  @override
  String get official_studio_text_1461 => '確定要領取本月 300 朵花花嗎？同一月份僅能領取一次。';

  @override
  String get official_studio_text_1471 => '確認領取';

  @override
  String get official_studio_text_1481 => '本月獎勵已領取';

  @override
  String get official_studio_text_1491 => '成功領取 300 朵花花！';

  @override
  String get official_studio_text_1501 => '領取失敗，請稍後重試';

  @override
  String get official_studio_text_1511 => '無法確認領取結果，請重新整理紀錄';

  @override
  String get official_studio_text_1521 => '本月';

  @override
  String get official_studio_text_1531 => '每月新建立並首次公開 3 位不同角色，手動領取 300 朵花花。';

  @override
  String get official_studio_text_1541 =>
      '規則：僅限已簽約並認證的合作創作者；當月新建、當月首次公開、目前仍公開的不同角色才計入。私人角色、草稿、舊角色重新公開均不計入。台灣時間每月重置，每月限領一次。';

  @override
  String get official_studio_text_1551 =>
      '如有重複、空白或違反創作規範的角色，官方得依合作條款暫停審查或合作資格。';

  @override
  String get official_studio_text_1561 => '歡迎加入官方合作創作者';

  @override
  String get official_studio_text_1571 => '掌握作品表現，與粉絲保持聯繫';

  @override
  String get official_studio_text_1581 => '分享花花，領取專屬創作獎勵';

  @override
  String get official_studio_text_1591 => '打造專屬頁面，隨時取得協助';

  @override
  String get official_studio_text_1601 => '妳的專屬創作空間';

  @override
  String get official_studio_text_1611 => '粉絲管理・創作數據・粉絲信件';

  @override
  String get official_studio_text_1621 => '粉絲福利・每月創作獎勵';

  @override
  String get official_studio_text_1631 => '專屬橫幅・合作資訊・問題回報';

  @override
  String get official_studio_text_1641 =>
      '歡迎來到《戀戀拾光》官方合作創作者專區。這裡整合了創作管理、粉絲互動、專屬福利及合作資訊，讓妳能更方便地經營自己的角色與創作。';

  @override
  String get official_studio_text_1651 =>
      '妳可以查看追蹤者、管理粉絲名單，並了解公開角色的遊玩次數與作品表現。也可以透過粉絲信件，向一位粉絲或所有追蹤者傳達訊息。';

  @override
  String get official_studio_text_1661 =>
      '可以將自己帳戶中的花花贈送給粉絲，傳遞一份小小心意。另外，每月新建並首次公開符合資格的角色，還有機會領取專屬創作獎勵。';

  @override
  String get official_studio_text_1671 =>
      '上傳專屬橫幅，打造屬於自己的創作者頁面。合作相關規範與權益可以在「合作資訊」查看；遇到問題，也可以透過「問題回報中心」聯繫官方。';

  @override
  String get official_studio_text_1681 => '只有符合官方合作資格的創作者，才能使用這裡的專屬功能。';

  @override
  String get official_studio_text_1691 => '粉絲信件設有每日寄送額度，使用前請留意頁面中的額度說明。';

  @override
  String get official_studio_text_1701 =>
      '贈送花花會扣除自己的餘額；每月創作獎勵依現行活動規則與系統審核結果發放。';

  @override
  String get official_studio_text_1711 => '未來新增的創作者專屬功能，也會陸續在這裡開放。';

  @override
  String get official_studio_text_1721 => '創作者專區導覽';

  @override
  String get official_studio_text_1731 => '略過';

  @override
  String get official_studio_text_1741 => '上一步';

  @override
  String get official_studio_text_1751 => '完成';

  @override
  String get official_studio_text_1761 => '下一步';

  @override
  String official_studio_text_1771(String name) {
    return '確定將「$name」移出追蹤者名單嗎？對方將不再追蹤你，但未來仍可再次追蹤。';
  }

  @override
  String official_studio_text_1781(int count) {
    return '單人私信：$count / 30 封';
  }

  @override
  String official_studio_text_1791(int count) {
    return '全體粉絲群發：$count / 5 次';
  }

  @override
  String official_studio_text_1801(int count) {
    return '贈送成功！$count 朵花花已寄到粉絲信箱，等待領取。';
  }

  @override
  String official_studio_text_1811(int count) {
    return '$count 朵 🌸';
  }

  @override
  String official_studio_text_1821(int count) {
    return '$count 位';
  }

  @override
  String official_studio_text_1831(int count) {
    return '$count 朵';
  }

  @override
  String official_studio_text_1841(String month) {
    return '$month 創作獎勵';
  }

  @override
  String official_studio_text_1851(int count) {
    return '本月進度：$count / 3 位';
  }

  @override
  String official_studio_text_1861(int count) {
    return '尚差 $count 位公開角色';
  }

  @override
  String official_studio_text_1871(int count) {
    return '花花餘額不足，尚缺 $count 朵';
  }

  @override
  String get official_studio_text_1881 => '讀取信件額度失敗，請稍後重試';

  @override
  String get official_studio_text_1891 => '寄送未確認成功，請檢查紀錄后重試';

  @override
  String get official_studio_text_1901 => '連線失敗，請確認紀錄后再重試';

  @override
  String get official_studio_text_1911 => '贈送未確認成功，請先查詢紀錄再重試。';

  @override
  String official_studio_text_1921(int balance, int total, int missing) {
    return '目前餘額：$balance 朵\n本次需要：$total 朵\n尚缺少：$missing 朵\n\n可以前往商店補充花花。';
  }

  @override
  String official_studio_text_1931(int followers, int amount, int total) {
    return '即將贈送給 $followers 位粉絲，每人 $amount 朵，共扣除 $total 朵花花。\n贈送完成後無法自行撤回。';
  }

  @override
  String official_studio_text_1941(String mode, String status, int count) {
    return '$mode · $status · 已投遞 $count 人';
  }

  @override
  String get official_studio_text_1951 => '公開角色';

  @override
  String get official_studio_text_1961 => '讀取中…';

  @override
  String get official_studio_text_1971 => '選擇粉絲';

  @override
  String get official_studio_text_1981 => '本月已領取';

  @override
  String get preference_selection_title1 => '選擇你喜歡的角色類型';

  @override
  String get preference_selection_description1 =>
      '挑選 3～5 個你感興趣的標籤，讓我們推薦更合你心意的角色。';

  @override
  String get preference_selection_recommendation_note1 =>
      '這些偏好只用於改善推薦，你之後仍可以探索其他類型的角色。';

  @override
  String get preference_selection_selected1 => '已選擇';

  @override
  String get preference_selection_start1 => '開始探索';

  @override
  String preference_selection_max_error1(int count) {
    return '最多只能選擇 $count 個標籤';
  }

  @override
  String get preference_selection_save_failed1 => '儲存偏好失敗，請稍後再試';

  @override
  String get preference_group_personality1 => '性格氣質';

  @override
  String get preference_group_relationship_age1 => '關係・年齡感';

  @override
  String get preference_group_story1 => '故事氛圍';

  @override
  String get preference_tag_gentle1 => '溫柔';

  @override
  String get preference_tag_cold1 => '高冷';

  @override
  String get preference_tag_scheming1 => '腹黑';

  @override
  String get preference_tag_tsundere1 => '傲嬌';

  @override
  String get preference_tag_loyal1 => '忠犬';

  @override
  String get preference_tag_yandere1 => '病嬌';

  @override
  String get preference_tag_mysterious1 => '神秘';

  @override
  String get preference_tag_healing1 => '治癒';

  @override
  String get preference_tag_gap_moe1 => '反差感';

  @override
  String get preference_tag_older1 => '年上';

  @override
  String get preference_tag_younger1 => '年下';

  @override
  String get preference_tag_ceo1 => '霸總';

  @override
  String get preference_tag_school1 => '校園';

  @override
  String get preference_tag_workplace1 => '職場';

  @override
  String get preference_tag_ancient1 => '古風';

  @override
  String get preference_tag_nonhuman1 => '非人';

  @override
  String get private_label1 => '私密';

  @override
  String get profile_page_world_tab1 => '開放世界';

  @override
  String get profile_page_login_required1 => '請先登入';

  @override
  String get profile_page_world_load_failed1 => '讀取世界觀失敗，請稍後再試';

  @override
  String get profile_page_my_worlds1 => '我的開放世界';

  @override
  String get profile_page_create_world1 => '建立世界觀';

  @override
  String get profile_page_worlds_empty1 => '還沒有建立開放世界';

  @override
  String get profile_page_worlds_empty_hint1 => '建立妳的第一個世界觀吧';

  @override
  String get profile_page_world_untitled1 => '未命名世界觀';

  @override
  String get profile_page_world_public1 => '公開';

  @override
  String get profile_page_world_private1 => '私人';

  @override
  String profile_page_world_character_count1(int count) {
    return '$count 位人物';
  }

  @override
  String get profile_page_world_enter_chat1 => '進入聊天';

  @override
  String get profile_page_world_edit1 => '編輯';

  @override
  String get profile_page_create_character1 => '創建角色';

  @override
  String get profile_page_event_frame_default1 => '活動頭像框';

  @override
  String get public_worlds_explore_title1 => '探索公開世界';

  @override
  String get public_worlds_search_tooltip1 => '搜尋開放世界';

  @override
  String get public_worlds_load_failed1 => '公開世界暫時無法載入';

  @override
  String get public_worlds_refresh1 => '重新整理';

  @override
  String get public_worlds_empty1 => '公開世界正在準備中，敬請期待';

  @override
  String get public_worlds_unnamed1 => '未命名世界';

  @override
  String get world_explore_subtitle1 => '走進不同的世界，探索不一樣的旅程';

  @override
  String get settings_notification_preferences_title1 => '通知偏好';

  @override
  String get settings_notification_preferences_subtitle1 => '設定想收到的通知類型，跨裝置同步';

  @override
  String get settings_admin_section1 => '管理';

  @override
  String get settings_admin_dashboard1 => '管理後台';

  @override
  String get settings_admin_tools_subtitle1 => '拾光內部管理工具';

  @override
  String get world_chat_back1 => '返回';

  @override
  String get world_chat_mode_tooltip1 => '回覆模式（AI 與扣花尚未串接）';

  @override
  String get world_chat_menu1 => '世界觀選單';

  @override
  String get world_chat_mode_story1 => '劇情';

  @override
  String get world_chat_mode_immersive1 => '沉浸';

  @override
  String get world_chat_mode_resonance1 => '共鳴';

  @override
  String get world_chat_mode_interaction1 => '互動';

  @override
  String world_chat_mode_cost1(String mode, int cost) {
    return '$mode · $cost 花';
  }

  @override
  String world_memo_read_failed1(String error) {
    return '備忘錄讀取失敗：$error';
  }

  @override
  String get world_memo_sync_failed1 => '同步暫時失敗，目前顯示上次讀取的備忘錄。';

  @override
  String get world_memo_server_no_id1 => '伺服器未回傳備忘錄 ID';

  @override
  String world_memo_save_failed1(String error) {
    return '儲存失敗：$error';
  }

  @override
  String get world_memo_delete_title1 => '刪除備忘錄？';

  @override
  String get world_memo_delete_warning1 => '刪除後無法復原。';

  @override
  String get world_memo_cancel1 => '取消';

  @override
  String get world_memo_delete1 => '刪除';

  @override
  String world_memo_cancel_reminder_failed1(String error) {
    return '備忘錄已刪除，但舊裝置提醒取消失敗：$error';
  }

  @override
  String world_memo_delete_failed1(String error) {
    return '刪除失敗：$error';
  }

  @override
  String get world_memo_title1 => '備忘錄';

  @override
  String world_memo_world_personal1(String worldName) {
    return '$worldName｜個人備忘錄';
  }

  @override
  String get world_memo_sync_notice1 => '提醒時間會跨裝置同步，並透過推播通知已登入且允許通知的裝置。';

  @override
  String get world_memo_loading1 => '正在讀取…';

  @override
  String get world_memo_empty1 => '尚無備忘錄，點擊右下角＋新增';

  @override
  String world_memo_reminder_date1(String date) {
    return '提醒日期：$date';
  }

  @override
  String get world_memo_reminder_future1 => '提醒時間必須晚於現在';

  @override
  String get world_memo_content_required1 => '請先輸入備忘錄內容';

  @override
  String get world_memo_edit_title1 => '編輯備忘錄';

  @override
  String get world_memo_add_title1 => '新增備忘錄';

  @override
  String get world_memo_content_label1 => '備忘錄內容';

  @override
  String get world_memo_content_hint1 => '寫下想記住的事情…';

  @override
  String get world_memo_reminder_settings1 => '提醒設定';

  @override
  String get world_memo_no_reminder1 => '未設定提醒';

  @override
  String get world_memo_reminder_choose1 => '選擇日期和時間，使用雲端跨裝置提醒';

  @override
  String get world_memo_clear_reminder1 => '清除提醒日期';

  @override
  String get world_memo_save1 => '儲存備忘錄';

  @override
  String get world_chat_open_world1 => '開放世界';

  @override
  String get world_chat_flower_sync1 => '花花餘額暫時無法同步';

  @override
  String get world_chat_web_store_unavailable1 => '網頁版暫不支援購買花花';

  @override
  String get world_chat_sync_unavailable1 => '即時同步暫時不可用，仍可重新進入讀取紀錄';

  @override
  String get world_chat_stopped1 => '已停止生成，本次不扣花花';

  @override
  String get world_chat_cannot_stop1 => '回覆可能已完成，無法再停止；請確認聊天紀錄與花花';

  @override
  String get world_chat_stop_retry1 => '停止請求暫時失敗，請再試一次';

  @override
  String get world_chat_connection_failed1 => '連線失敗';

  @override
  String get world_chat_network_failed1 => '網路暫時無法連線';

  @override
  String get world_chat_no_regenerate1 => '尚無可重新生成的回覆';

  @override
  String get world_chat_paid_regenerate1 => '付費重新生成';

  @override
  String get world_chat_cancel1 => '取消';

  @override
  String get world_chat_confirm1 => '確認';

  @override
  String get world_chat_no_continue1 => '尚無可接續的劇情';

  @override
  String get world_chat_no_save1 => '目前還沒有可以保存的對話';

  @override
  String get world_chat_loading1 => '聊天室仍在載入中';

  @override
  String get world_chat_unnamed_character1 => '未命名角色';

  @override
  String get world_chat_bg_wait1 => '聊天室載入完成後即可更換背景';

  @override
  String get world_chat_sign_in1 => '請先登入帳號';

  @override
  String get world_chat_choose_mode1 => '選擇世界觀模式';

  @override
  String get world_chat_mode_charge_expl1 => '每則成功回覆依模式扣花花；失敗不收費';

  @override
  String get world_chat_photo_selected1 => '已選取照片';

  @override
  String get world_chat_got_it1 => '知道了';

  @override
  String get world_chat_status_settings1 => '世界觀狀態欄設定';

  @override
  String get world_chat_save_settings1 => '儲存設定';

  @override
  String get world_chat_status_saved1 => '已儲存此世界的狀態欄顯示偏好';

  @override
  String get world_chat_not_ready1 => '世界觀聊天室尚未就緒';

  @override
  String get world_chat_enter_first1 => '請先進入世界觀聊天室';

  @override
  String get world_chat_photo1 => '照片';

  @override
  String get world_chat_profile1 => '拾光檔案';

  @override
  String get world_chat_interaction1 => '互動玩法';

  @override
  String get world_chat_theater1 => '劇場';

  @override
  String get world_chat_status1 => '狀態欄';

  @override
  String get world_chat_secret1 => '秘密篇章';

  @override
  String get world_chat_mood1 => '心情';

  @override
  String get world_chat_outfit1 => '服裝';

  @override
  String get world_chat_relationship1 => '關係';

  @override
  String get world_chat_thought1 => '想法';

  @override
  String get world_chat_weather1 => '天氣';

  @override
  String get world_chat_current_state1 => '目前狀態';

  @override
  String get world_chat_action1 => '動作';

  @override
  String get world_chat_affinity1 => '好感度';

  @override
  String get world_chat_generating1 => '世界正在悄悄運轉…';

  @override
  String get world_chat_screenshot1 => '截圖分享';

  @override
  String get world_chat_copy1 => '複製內容';

  @override
  String get world_chat_copied1 => '已複製';

  @override
  String get world_chat_edit1 => '編輯';

  @override
  String get world_chat_delete1 => '刪除';

  @override
  String get world_chat_report1 => '舉報此對話';

  @override
  String get world_chat_feedback1 => '給建議';

  @override
  String get world_chat_edit_segment1 => '編輯角色段落';

  @override
  String get world_chat_save1 => '儲存';

  @override
  String get world_chat_updated1 => '訊息已更新';

  @override
  String get world_chat_delete_segment1 => '刪除單一段落';

  @override
  String get world_chat_deleted_segment1 => '已刪除這一段';

  @override
  String get world_chat_edit_message1 => '編輯訊息';

  @override
  String get world_chat_edit_hint1 => '修改你的文字';

  @override
  String get world_chat_delete_conversation1 => '刪除對話';

  @override
  String get world_chat_no_chat1 => '尚無對話';

  @override
  String get world_chat_cancel_select1 => '取消選取';

  @override
  String get world_chat_input_hint1 => '書寫你們的故事…';

  @override
  String get world_chat_screenshot_done1 => '專屬時光已生成';

  @override
  String get world_chat_screenshot_style1 => '切換截圖配色';

  @override
  String get world_chat_reselect1 => '重新選取';

  @override
  String get world_chat_download_share1 => '下載並分享';

  @override
  String get world_records_summary_title1 => '剧情摘要';

  @override
  String world_records_loaded_count1(int count) {
    return '已加载 $count 条聊天消息；按剧情发生顺序整理。';
  }

  @override
  String get world_records_auto_summary_pending1 =>
      '目前提供已加载对话的剧情回顾；AI 自动浓缩摘要尚未接入。';

  @override
  String get world_records_empty_story1 => '目前没有可以回顾的剧情';

  @override
  String get world_records_narrator_name1 => '世界旁白';

  @override
  String get world_records_relationships_title1 => '人物关系';

  @override
  String get world_records_affinity_note1 => '每位正式角色的好感度独立计算；临时 NPC 不计分。';

  @override
  String get world_records_empty_characters1 => '目前没有正式人物资料';

  @override
  String world_records_affinity_score_with_next1(int score, int next) {
    return '好感度 $score / $next';
  }

  @override
  String world_records_affinity_score_only1(int score) {
    return '好感度 $score';
  }

  @override
  String world_records_relationship_stage1(int stage) {
    return '關係階段 $stage';
  }

  @override
  String get world_records_local_memo_read_failed1 => '本機備忘錄讀取失敗';

  @override
  String get world_records_memo_saved_local1 => '備忘錄已保存在此裝置';

  @override
  String get world_records_memo_save_failed1 => '備忘錄保存失敗';

  @override
  String get world_records_memo_unsaved1 => '備忘錄尚未儲存';

  @override
  String get world_records_memo_save_before_exit1 => '要先儲存再離開嗎？';

  @override
  String get world_records_continue_editing1 => '繼續編輯';

  @override
  String get world_records_save_and_exit1 => '儲存並離開';

  @override
  String get world_records_world_memo_title1 => '給世界的備忘錄';

  @override
  String get world_records_save1 => '儲存';

  @override
  String get world_records_memo_local_disclaimer1 =>
      '私人備忘錄｜此版本僅儲存於目前裝置，不會傳給 AI，也不會跨裝置同步。';

  @override
  String get world_records_memo_hint1 => '記下世界裡發現的線索、想完成的事，或想對角色說的話…';

  @override
  String get world_records_narrator_short1 => '旁白';

  @override
  String get world_records_summary_service_missing1 =>
      '劇情摘要服務尚未部署（worldStoryMemory）。請部署後重新進入。';

  @override
  String get world_records_summary_load_failed1 => '暫時無法讀取劇情摘要，請稍後重試。';

  @override
  String get world_records_summary_intro1 =>
      '每段相遇與抉擇，都將成為故事的一部分。重要經歷與人物關係會在此留下紀錄，陪伴故事繼續向前。';

  @override
  String get world_records_summary_empty1 => '故事仍在持續，精彩篇章即將收錄於此。';

  @override
  String get world_search_title1 => '搜尋對話';

  @override
  String get world_search_hint1 => '搜尋人物、對白或世界旁白';

  @override
  String get world_search_clear1 => '清除搜尋';

  @override
  String get world_search_start1 => '輸入關鍵字開始搜尋';

  @override
  String world_search_results1(int count) {
    return '找到 $count 筆結果';
  }

  @override
  String get world_search_empty_prompt1 => '搜尋玩家、人物及世界旁白';

  @override
  String get world_search_no_results1 => '沒有符合的對話';

  @override
  String get world_search_unknown_speaker1 => '未知人物';

  @override
  String get world_search_collapse1 => '收合';

  @override
  String get world_search_expand1 => '展開';

  @override
  String get world_search_scope1 => '目前搜尋範圍：聊天室已載入的最近 200 筆訊息';

  @override
  String get world_menu_subtitle1 => '開放世界 · 功能逐步開放';

  @override
  String get worldAboutUsTitle => '關於我們';

  @override
  String get worldAboutUsAddMemory => '新增記憶';

  @override
  String get worldAboutUsEditMemory => '編輯記憶';

  @override
  String get worldAboutUsAddSharedMemory => '新增共同記憶';

  @override
  String get worldAboutUsEditSharedMemory => '編輯共同記憶';

  @override
  String get worldAboutUsMemoryHint => '記錄這段世界劇情中值得記住的人物關係或共同事件';

  @override
  String get worldAboutUsCancel => '取消';

  @override
  String get worldAboutUsSave => '儲存';

  @override
  String get worldAboutUsDelete => '刪除';

  @override
  String get worldAboutUsSaved => '共同記憶已儲存';

  @override
  String worldAboutUsSaveFailed(String error) {
    return '儲存失敗：$error';
  }

  @override
  String get worldAboutUsSavePermissionHint => '（請確認 Firestore 存取規則）';

  @override
  String get worldAboutUsDeleteConfirmTitle => '刪除共同記憶？';

  @override
  String get worldAboutUsDeleteConfirmBody => '刪除後這筆記憶不會再供 AI 讀取。';

  @override
  String get worldAboutUsDeleted => '已刪除共同記憶';

  @override
  String worldAboutUsDeleteFailed(String error) {
    return '刪除失敗：$error';
  }

  @override
  String get worldAboutUsSignInRequired => '請先登入，再查看共同記憶。';

  @override
  String get worldAboutUsDescription => '這裡記錄此世界劇情房間的共同回憶';

  @override
  String worldAboutUsLoadFailed(String error) {
    return '記憶讀取失敗，請檢查 Firestore 權限：$error';
  }

  @override
  String get worldAboutUsEmpty => '目前還沒有共同記憶。';

  @override
  String get worldAboutUsEditTooltip => '編輯記憶';

  @override
  String get worldAboutUsDeleteTooltip => '刪除記憶';

  @override
  String get weeklyRecommendations => '本週推薦';

  @override
  String get profile_delete_confirm_message =>
      '刪除後無法復原。使用此身分的聊天室將取消套用，聊天紀錄不會刪除。';

  @override
  String get world_menu_chat_section1 => '聊天';

  @override
  String get world_menu_search1 => '搜尋對話';

  @override
  String get world_menu_save_transcript1 => '保存對話紀錄';

  @override
  String get world_menu_memories_background1 => '專屬回憶與背景';

  @override
  String get world_menu_relations_section1 => '世界關係';

  @override
  String get world_menu_story_summary1 => '劇情摘要';

  @override
  String get world_menu_relationships1 => '人物關係';

  @override
  String get world_menu_memos1 => '備忘錄';

  @override
  String get world_menu_memory_section1 => '記憶管理';

  @override
  String get world_menu_reset_progress1 => '重置世界進度';

  @override
  String get world_chat_book_confirm1 => '確定';

  @override
  String get world_custom_scene_title_required1 => '請先填寫劇場標題。';

  @override
  String get world_custom_scene_description_required1 => '請先填寫場景說明。';

  @override
  String get world_custom_scene_save_failed1 => '儲存失敗，請稍後再試。';

  @override
  String get world_custom_scene_edit_title1 => '編輯劇場';

  @override
  String get world_custom_scene_add_title1 => '新增劇場';

  @override
  String get world_discovery_share_desc1 => '走進創作者的開放世界，展開屬於你的故事。';

  @override
  String world_discovery_share_text1(
      String title, String description, String link) {
    return '戀戀拾光・開放世界邀請\n\n「$title」\n\n$description\n\n立即探索：$link';
  }

  @override
  String get world_discovery_brand1 => '戀戀拾光';

  @override
  String get world_discovery_invite1 => '開放世界邀請';

  @override
  String get world_discovery_scan1 => '掃描下載';

  @override
  String get world_discovery_cancel1 => '取消';

  @override
  String get world_discovery_share_button1 => '分享邀請卡';

  @override
  String get world_discovery_share_missing_card1 => '找不到開放世界邀請卡';

  @override
  String get world_discovery_share_image_failed1 => '無法產生分享圖片';

  @override
  String get world_discovery_share_failed1 => '分享邀請卡失敗，請再試一次';

  @override
  String get world_discovery_story_open1 => '故事開場';

  @override
  String get world_discovery_story_unset1 => '尚未設定故事開場';

  @override
  String get world_discovery_first_unset1 => '尚未設定第一句話';

  @override
  String get world_discovery_background_title1 => '世界觀背景與說明';

  @override
  String world_discovery_era1(String era) {
    return '時空背景：$era';
  }

  @override
  String get world_discovery_background_unset1 => '尚未設定世界觀背景';

  @override
  String get world_discovery_background_full1 => '完整世界背景';

  @override
  String get world_discovery_people_unset1 => '尚未設定人物';

  @override
  String get world_discovery_people_intro1 => '人物介紹';

  @override
  String get world_discovery_appearance_unset1 => '未提供外貌特徵';

  @override
  String get world_discovery_creator_unset1 => '尚無創作者資料';

  @override
  String get world_discovery_creator1 => '創作者';

  @override
  String get world_discovery_creator_load_failed1 => '暫時無法讀取創作者資料';

  @override
  String world_discovery_world_load_failed1(String error) {
    return '開放世界讀取失敗：$error';
  }

  @override
  String get world_discovery_unpublished1 => '此世界觀未公開';

  @override
  String get world_discovery_open_world1 => '開放世界';

  @override
  String get world_discovery_share_tooltip1 => '分享開放世界';

  @override
  String get world_discovery_world_background1 => '世界背景';

  @override
  String get world_edit_custom_status_title1 => '自訂回覆格式／狀態欄';

  @override
  String get world_edit_custom_status_hint1 =>
      '選填。可設定世界互動時的狀態欄模板，例如時間、地點、人物狀態等；此內容不是公開簡介。';

  @override
  String get world_edit_custom_status_field1 => '自訂狀態欄內容';

  @override
  String get world_discovery_not_playable1 => '這個開放世界尚未開放遊玩。';

  @override
  String get world_discovery_enter1 => '進入世界';

  @override
  String get world_edit_login_required1 => '請先登入';

  @override
  String get world_edit_no_edit_permission1 => '無權編輯此世界觀';

  @override
  String get world_edit_secret_permission_error1 =>
      '秘密篇章讀取權限不足，請確認 Firestore Rules 已部署。已暫停儲存以保護原資料。';

  @override
  String world_edit_secret_read_error_code1(String code) {
    return '秘密篇章讀取失敗（$code），已暫停儲存以保護原資料。';
  }

  @override
  String get world_edit_secret_read_error1 => '秘密篇章讀取失敗，已暫停儲存以保護原資料。';

  @override
  String world_edit_world_read_error1(String error) {
    return '讀取世界觀失敗：$error';
  }

  @override
  String world_edit_image_max1(int count) {
    return '世界觀最多只能放 $count 張圖片';
  }

  @override
  String world_edit_image_read_error1(String error) {
    return '讀取圖片失敗：$error';
  }

  @override
  String get world_edit_tag_heading1 => '主題標籤';

  @override
  String get world_edit_tag_max1 => '最多選擇 5 個標籤';

  @override
  String get world_edit_tag_custom1 => '標籤（可自訂，以頓號分隔）';

  @override
  String get world_edit_secret_not_ready1 =>
      '秘密篇章尚未成功讀取，為保護既有內容暫時無法發布。請確認權限並重新開啟頁面。';

  @override
  String get world_edit_required_publish1 => '請完成世界名稱、至少一張圖片、世界背景、故事開場與第一句話';

  @override
  String get world_edit_max_tags_save1 => '主題標籤最多 5 個，請刪減後再儲存';

  @override
  String get world_edit_secret_validation1 => '每章請填寫標題、解鎖條件與秘密內容，最多 12 章';

  @override
  String get world_edit_draft_saved1 => '開放世界草稿與秘密篇章已儲存';

  @override
  String get world_edit_publish_unconfirmed1 => '後端尚未確認公開資格，請稍後再次發布。';

  @override
  String world_edit_publish_backend_error1(String code, String message) {
    return '開放世界資料已儲存，但公開啟用失敗（$code）：$message。修正後可再次按「發布開放世界」。';
  }

  @override
  String get world_edit_publish_service_missing1 => '請確認 worldPublish 已部署';

  @override
  String get world_edit_public_published1 => '公開開放世界已發布';

  @override
  String get world_edit_private_saved1 => '私人開放世界已儲存';

  @override
  String world_edit_save_publish_failed1(String error) {
    return '儲存／發布失敗：$error';
  }

  @override
  String get world_edit_save_draft_question1 => '是否儲存草稿？';

  @override
  String get world_edit_save_draft_explain1 => '離開前要儲存目前的世界觀嗎？未儲存的內容將會遺失。';

  @override
  String get world_edit_discard1 => '不儲存';

  @override
  String get world_edit_cancel1 => '取消';

  @override
  String get world_edit_save_draft1 => '儲存草稿';

  @override
  String get world_edit_world_name1 => '開放世界名稱 *';

  @override
  String get world_edit_world_images1 => '世界觀圖片（最多 6 張，第一張為主要封面）';

  @override
  String get world_edit_cover1 => '封面';

  @override
  String get world_edit_set_cover1 => '設為封面';

  @override
  String get world_edit_short_pitch1 => '卡片一句話介紹（選填，最多 60 字）';

  @override
  String get world_edit_public_summary1 => '世界觀公開簡介';

  @override
  String get world_edit_creator_message_optional1 => '創作者的話（選填）';

  @override
  String get world_discovery_creator_message1 => '創作者的話';

  @override
  String get world_edit_era1 => '時空背景（例：架空現代、民國時期）';

  @override
  String get world_edit_world_rules1 => '世界觀背景與規則 *';

  @override
  String get world_edit_full_lore1 => '完整世界背景／事件與地點（給 AI 的設定）';

  @override
  String get world_edit_npc_intro1 =>
      '主要角色與 NPC 都能設定姓名、外貌、生日、人物關係與照片。玩家仍是自己故事的主角。';

  @override
  String get world_edit_main_characters1 => '主要角色';

  @override
  String get world_edit_main_subtitle1 => '在世界觀中較常登場的重要人物';

  @override
  String get world_edit_npc_subtitle1 => '其他登場人物，也能隨劇情成為互動焦點';

  @override
  String world_edit_people_count1(int count) {
    return '$count 位';
  }

  @override
  String get world_edit_role_unset1 => '尚未設定身分／職業';

  @override
  String get world_edit_remove_person1 => '移除人物';

  @override
  String world_edit_add_person1(String type) {
    return '新增$type';
  }

  @override
  String get world_edit_add_secret1 => '新增秘密篇章';

  @override
  String get world_edit_edit_secret1 => '編輯秘密篇章';

  @override
  String get world_edit_chapter_title1 => '篇章標題 *';

  @override
  String get world_edit_unlock_condition1 => '解鎖條件（給後端判定的描述）*';

  @override
  String get world_edit_secret_content1 => '秘密內容 *';

  @override
  String get world_edit_confirm1 => '確認';

  @override
  String get world_edit_story_opening1 => '故事開場 *';

  @override
  String get world_edit_first_line1 => '故事第一句話 *';

  @override
  String get world_edit_secret_chapters1 => '秘密篇章';

  @override
  String get world_edit_secret_explain1 =>
      '秘密篇章只儲存在私密資料區。正式公開不會直接公開內容；玩家需在遊玩中達成劇情條件才可解鎖。';

  @override
  String get world_edit_add_secret_max1 => '新增秘密篇章（最多 12 章）';

  @override
  String get world_edit_publish_settings1 => '發布設定';

  @override
  String get world_edit_private_world1 => '私人開放世界';

  @override
  String get world_edit_private_world_desc1 => '僅自己可以遊玩及測試，其他玩家無法進入';

  @override
  String get world_edit_public_world1 => '公開開放世界';

  @override
  String get world_edit_public_world_desc1 => '其他玩家可進入遊玩，每位玩家有獨立劇情進度';

  @override
  String get world_edit_create_world1 => '創立開放世界';

  @override
  String get world_edit_basic_tab1 => '基本設定';

  @override
  String get world_edit_characters_tab1 => '世界觀人物';

  @override
  String get world_edit_story_tab1 => '故事設定';

  @override
  String get world_edit_publish_world1 => '發布開放世界';

  @override
  String get world_edit_name_required1 => '請先填寫人物姓名';

  @override
  String world_edit_edit_person1(String type) {
    return '編輯$type';
  }

  @override
  String get world_edit_upload_photo1 => '上傳人物照片（選填）';

  @override
  String get world_edit_allow_photo1 => '允許使用此人物照片生成其他照片';

  @override
  String get world_edit_allow_photo_explain1 =>
      '僅在劇情適合時可將此人物的圖片作為生成參考。不勾選仍可正常聊天及贈送一般禮物；每位人物獨立設定。';

  @override
  String get world_edit_name1 => '姓名 *';

  @override
  String get world_edit_gender1 => '性別／性別設定';

  @override
  String get world_edit_birthday1 => '生日（例：5月16日）';

  @override
  String get world_edit_age1 => '年齡';

  @override
  String get world_edit_role1 => '身分／職業';

  @override
  String get world_edit_appearance1 => '外貌特徵';

  @override
  String get world_edit_personality1 => '個性與人物設定';

  @override
  String get world_edit_background1 => '過去經歷';

  @override
  String get world_edit_relationships1 => '與其他人物的關係';

  @override
  String get world_edit_speech_style1 => '說話方式／口吻';

  @override
  String get world_edit_dialogue_examples1 => '對話範例（幫助 AI 理解語氣）';

  @override
  String get world_edit_save_person1 => '儲存人物設定';

  @override
  String get world_edit_tag_mystery1 => '懸疑';

  @override
  String get world_edit_tag_horror1 => '恐怖';

  @override
  String get world_edit_tag_romance1 => '戀愛';

  @override
  String get world_edit_tag_modern_fantasy1 => '現代奇幻';

  @override
  String get world_edit_tag_school1 => '校園';

  @override
  String get world_edit_tag_ensemble1 => '群像';

  @override
  String get world_edit_tag_adventure1 => '冒險';

  @override
  String get world_edit_tag_daily1 => '日常';

  @override
  String get world_edit_tag_detective1 => '推理';

  @override
  String get world_edit_tag_otherworld1 => '異世界';

  @override
  String get chooseNpc1 => '請選擇 NPC';

  @override
  String get chooseInteractionTarget1 => '選擇互動對象';

  @override
  String get unnamedCharacter1 => '未命名角色';

  @override
  String get chooseTargetFirst1 => '請先選擇互動對象';

  @override
  String get confirmGift1 => '確認送禮';

  @override
  String giftConfirmDetail1(String target, String gift, int cost) {
    return '送給 $target：$gift，消耗 $cost 朵花花。只有 AI 成功回覆後才正式扣點。';
  }

  @override
  String get cancel1 => '取消';

  @override
  String get send1 => '送出';

  @override
  String get sendLocationTitle1 => '傳送地點（3 朵）';

  @override
  String get customLocation1 => '自訂地點';

  @override
  String get confirm1 => '確認';

  @override
  String get cafe1 => '咖啡廳';

  @override
  String get park1 => '公園';

  @override
  String get restaurant1 => '餐廳';

  @override
  String get street1 => '街道';

  @override
  String get giftHeart1 => '愛心';

  @override
  String get giftFlower1 => '花朵';

  @override
  String get giftSun1 => '太陽';

  @override
  String get giftConfetti1 => '彩帶';

  @override
  String get giftCoffee1 => '咖啡';

  @override
  String get giftCake1 => '蛋糕';

  @override
  String get interactionPlayTitle1 => '互動玩法';

  @override
  String interactionTargetLabel1(String target) {
    return '互動對象：$target';
  }

  @override
  String get intimateInteraction1 => '親密互動';

  @override
  String get poke1 => '戳一戳';

  @override
  String get hug1 => '擁抱';

  @override
  String get holdHands1 => '牽手';

  @override
  String get gifts1 => '送禮';

  @override
  String get funActivities1 => '趣味玩法';

  @override
  String get sendLocation1 => '傳送地點';

  @override
  String get diceDuel1 => '骰子對決';

  @override
  String get world_profile_name_too_long1 => '世界觀角色稱呼最多 40 字，請縮短後再儲存';

  @override
  String get world_profile_identity_too_long1 => '世界觀人物資料超過 2000 字，請縮短後再儲存';

  @override
  String get world_relationship_live_title1 => '人物關係';

  @override
  String get world_relationship_live_load_failed1 =>
      '關係資料讀取失敗，請檢查 Firestore 權限';

  @override
  String get world_relationship_live_no_people1 => '這個世界尚未建立人物';

  @override
  String get world_relationship_live_not_met1 => '目前關係：尚未相遇';

  @override
  String get world_relationship_live_first_meeting1 => '初次相遇';

  @override
  String world_relationship_live_current_relation1(String relation) {
    return '目前關係：$relation';
  }

  @override
  String get world_relationship_live_thought_title1 => '對玩家目前的想法';

  @override
  String get world_relationship_live_thought_pending1 => '尚待後續互動逐漸形成印象';

  @override
  String world_scene_full_load_error1(String error) {
    return '讀取劇場失敗：$error';
  }

  @override
  String get world_scene_full_delete_title1 => '刪除劇場';

  @override
  String world_scene_full_delete_confirm1(String title) {
    return '確定刪除「$title」嗎？';
  }

  @override
  String get world_scene_full_cancel1 => '取消';

  @override
  String get world_scene_full_delete1 => '刪除';

  @override
  String world_scene_full_delete_error1(String error) {
    return '刪除劇場失敗：$error';
  }

  @override
  String get world_scene_full_missing_fields1 => '劇場內容不足，請先補齊標題與場景說明';

  @override
  String world_scene_full_activate_error1(String error) {
    return '啟用劇場失敗：$error';
  }

  @override
  String get world_scene_full_end_title1 => '結束劇場';

  @override
  String get world_scene_full_end_confirm1 => '確定結束目前進行中的劇場嗎？';

  @override
  String world_scene_full_end_error1(String error) {
    return '結束劇場失敗：$error';
  }

  @override
  String get world_scene_full_unnamed1 => '未命名劇場';

  @override
  String world_scene_full_opening1(String opening) {
    return '開場：$opening';
  }

  @override
  String get world_scene_full_edit1 => '編輯';

  @override
  String get world_scene_full_start1 => '開始劇場';

  @override
  String get world_scene_full_creator_empty1 => '目前尚無創作者劇場';

  @override
  String get world_scene_full_custom_empty1 => '還沒有自行建立的劇場';

  @override
  String get world_scene_full_add1 => '新增劇場';

  @override
  String get world_scene_full_page_title1 => '劇場';

  @override
  String get world_scene_full_creator_tab1 => '創作者劇場';

  @override
  String get world_scene_full_custom_tab1 => '自行創建劇場';

  @override
  String world_scene_full_active1(String title) {
    return '進行中的劇場：$title';
  }

  @override
  String get world_scene_required1 => '請填寫場景標題與內容';

  @override
  String get world_scene_title1 => '劇場';

  @override
  String get world_scene_beta_notice1 =>
      '世界觀劇場測試版：沿用世界觀聊天 AI 開啟場景；劇場專屬存檔及正式開場 API 尚未串接。';

  @override
  String get world_scene_creator_scenes1 => '創作者劇場';

  @override
  String get world_scene_no_creator_scenes1 => '這個世界目前沒有可讀取的創作者劇場設定';

  @override
  String get world_scene_custom_scenes1 => '自行創建劇場';

  @override
  String get world_scene_name1 => '場景名稱';

  @override
  String get world_scene_setup1 => '背景、地點、角色及開場情境';

  @override
  String get world_scene_start1 => '開始劇場';

  @override
  String get worldSearchTitle1 => '搜尋開放世界';

  @override
  String get worldSearchHint1 => '搜尋世界名稱、創作者、標籤';

  @override
  String get worldSearchClear1 => '清除搜尋';

  @override
  String get worldSearchEmpty1 => '找不到符合的開放世界';

  @override
  String get worldSearchTrending1 => '熱門探索';

  @override
  String get worldSearchResults1 => '搜尋結果';

  @override
  String get worldSearchUnnamed1 => '未命名世界';

  @override
  String worldSearchCreator1(String creator) {
    return '創作者：$creator';
  }

  @override
  String get world_secret_chapters_title1 => '秘密篇章';

  @override
  String get world_secret_chapters_close1 => '關閉';

  @override
  String get world_secret_chapters_read_failed1 => '秘密篇章暫時無法讀取';

  @override
  String get world_secret_chapters_retry1 => '讀取失敗，點此重試';

  @override
  String get world_secret_chapters_empty1 => '創作者尚未設定秘密篇章';

  @override
  String world_secret_chapters_locked_chapter1(String number) {
    return '第 $number 章 · ？？？';
  }

  @override
  String get world_secret_chapters_unlocked1 => '已解鎖，點擊閱讀';

  @override
  String get world_secret_chapters_locked1 => '尚未解鎖 · 繼續探索劇情';

  @override
  String world_timeline_load_failed1(String error) {
    return '劇情摘要讀取失敗：$error';
  }

  @override
  String get world_timeline_edit_summary1 => '編輯劇情摘要';

  @override
  String get world_timeline_cancel1 => '取消';

  @override
  String get world_timeline_save1 => '儲存';

  @override
  String world_timeline_save_failed1(String error) {
    return '儲存失敗：$error';
  }

  @override
  String get world_timeline_delete_summary1 => '刪除摘要';

  @override
  String get world_timeline_delete_confirm1 => '確定刪除這段故事紀錄嗎？';

  @override
  String get world_timeline_delete1 => '刪除';

  @override
  String world_timeline_delete_failed1(String error) {
    return '刪除失敗：$error';
  }

  @override
  String get world_timeline_our_story1 => '我們的故事';

  @override
  String get world_timeline_retry1 => '重試';

  @override
  String get world_timeline_empty1 => '故事還在展開中，累積一些劇情後就會有新的紀錄。';

  @override
  String get world_timeline_recent1 => '近期紀錄';

  @override
  String get world_timeline_edit1 => '編輯';

  @override
  String get echo_login_to_post1 => '請先登入後再留下時空迴音';

  @override
  String get echo_limit1 => '每位玩家在同一個開放世界最多留下 3 則時空迴音';

  @override
  String get echo_count_fail1 => '無法確認迴音數量，請稍後再試';

  @override
  String get echo_compose_title1 => '留下時空迴音';

  @override
  String get echo_compose_desc1 => '選擇喜歡的卡面，再寫下一段想留下的話。';

  @override
  String get echo_compose_hint1 => '在這個世界裡，你想留下什麼話？';

  @override
  String get echo_send1 => '送出迴音';

  @override
  String get echo_player1 => '玩家';

  @override
  String get echo_sent1 => '時空迴音已留下';

  @override
  String get echo_post_fail1 => '留言失敗，請確認權限與網路';

  @override
  String get echo_login1 => '請先登入';

  @override
  String get echo_like_fail1 => '按讚失敗';

  @override
  String get echo_delete_title1 => '刪除時空迴音？';

  @override
  String get echo_delete_warning1 => '刪除後將無法復原。';

  @override
  String get echo_cancel1 => '取消';

  @override
  String get echo_delete1 => '刪除';

  @override
  String get echo_deleted1 => '時空迴音已刪除';

  @override
  String get echo_delete_fail1 => '刪除失敗';

  @override
  String get echo_reason_inappropriate1 => '不當內容';

  @override
  String get echo_reason_harassment1 => '騷擾或攻擊';

  @override
  String get echo_reason_spam1 => '垃圾訊息';

  @override
  String get echo_reason_other1 => '其他';

  @override
  String get echo_report_title1 => '檢舉時空迴音';

  @override
  String get echo_already_reported1 => '這則迴音已檢舉過';

  @override
  String get echo_report_received1 => '已收到檢舉';

  @override
  String get echo_report_fail1 => '檢舉失敗';

  @override
  String get echo_options1 => '迴音選項';

  @override
  String get echo_delete_option1 => '刪除迴音';

  @override
  String get echo_report_option1 => '檢舉迴音';

  @override
  String get echo_wall_title1 => '時空迴音';

  @override
  String get echo_add1 => '留下迴音';

  @override
  String get echo_load_fail1 => '時空迴音讀取失敗，請檢查 Firestore 權限設定';

  @override
  String get echo_empty1 => '還沒有時空迴音，留下第一段故事吧。';

  @override
  String get store_pack_30_name1 => '初見禮包';

  @override
  String get store_pack_70_name1 => '曖昧禮包';

  @override
  String get store_pack_120_name1 => '心動禮包';

  @override
  String get store_pack_190_name1 => '熱戀禮包';

  @override
  String get store_pack_250_name1 => '知己禮包';

  @override
  String get store_pack_330_name1 => '守候禮包';

  @override
  String get store_pack_450_name1 => '信賴禮包';

  @override
  String get store_pack_520_name1 => '我愛你禮包';

  @override
  String get store_pack_690_name1 => '蜜月禮包';

  @override
  String get store_pack_720_name1 => '承諾禮包';

  @override
  String get store_pack_750_name1 => '相伴禮包';

  @override
  String get store_pack_830_name1 => '深愛禮包';

  @override
  String get store_pack_990_name1 => '長久禮包';

  @override
  String get store_pack_1050_name1 => '唯一禮包';

  @override
  String get store_pack_1290_name1 => '摯愛禮包';

  @override
  String get store_pack_1314_name1 => '一生一世包';

  @override
  String get store_pack_1930_name1 => '誓約禮包';

  @override
  String get store_pack_2990_name1 => '永恆戀人包';

  @override
  String get characterEditWorldLore => '世界觀（後台設定）';

  @override
  String get characterEditWorldLoreDescription =>
      '供 AI 演繹參考的世界背景、規則、地點與事件；不顯示於角色介紹卡。';

  @override
  String get characterEditWorldLoreHint => '例如：世界背景、勢力與組織、特殊規則、重要事件……';

  @override
  String get shop_monthly_v2_name => '拾光月契';

  @override
  String get shop_monthly_v2_renewal => '有效期30天，手動續購，不會自動扣款';

  @override
  String get monthly_v2_daily_title => '每日專屬贈禮';

  @override
  String get monthly_v2_daily_desc => '月卡有效期間，每日可在心動日記領取30朵花花，持續30天。';

  @override
  String get monthly_v2_topup_title => '會員儲值禮遇';

  @override
  String get monthly_v2_topup_desc => '有效期間每個花花禮包額外加贈5%，不限次數，可與各禮包首購優惠疊加。';

  @override
  String get monthly_v2_collection_title => '月契限定收藏';

  @override
  String get monthly_v2_collection_desc =>
      '頭像框、8張貼圖及聊天室背景，至信箱領取後永久收藏，同一套收藏僅可領取一次。';

  @override
  String get monthly_v2_badge_title => '月契會員徽章';

  @override
  String get monthly_v2_badge_desc => '會員有效期間顯示，到期自動隱藏。';

  @override
  String get monthly_v2_max_total => '全勤最高可獲1,150朵花花';

  @override
  String get shop_v2_preview => '12/1 測試預覽・請使用平台測試付款';

  @override
  String shop_first_bonus_percent(int percent) {
    return '首購 +$percent%';
  }

  @override
  String shop_member_bonus_percent(int percent) {
    return '月契 +$percent%';
  }

  @override
  String get monthly_v2_task_locked => '開通拾光月契即可解鎖此任務';

  @override
  String get heartbeat_tasks_load_failed => '任務資料讀取失敗，請返回後重試。';

  @override
  String get passGuideV2Title => '適合怎樣的拾光旅人？';

  @override
  String get passGuideV2Content =>
      '如果你每天都想和角色聊聊天，或平常就有儲值、收藏的習慣，月卡能讓你更從容地安排聊天預算。如果免費福利已經足夠，也不必急著購買。';

  @override
  String get monthly_v2_collection_claim => '月契限定收藏請至信箱領取';

  @override
  String reward_claim_named(String name) {
    return '已領取：$name';
  }

  @override
  String get comment_photo_reload => '重新載入';

  @override
  String get limited_memory_permission => '目前無法生成此回憶，請確認活動及角色資格。';

  @override
  String get limited_memory_conditions => '活動、費用或花花餘額可能已變更，請確認後重試。';

  @override
  String get limited_memory_data_changed => '資料已變更，請重新確認角色圖片及活動設定。';

  @override
  String get limited_memory_status_unknown => '暫時無法確認生成結果，請重新查詢狀態。';

  @override
  String get limited_memory_refunded => '上次生成未成功，已完成退款處理。';

  @override
  String get limited_memory_generate_again => '再次生成限定回憶';

  @override
  String get limited_memory_generate => '生成限定回憶';

  @override
  String limited_memory_confirm_cost(int cost) {
    return '本次消耗 $cost 花花。每次生成的卡面可能不同，已收藏的卡片不會被覆蓋；失敗自動退款。確定生成？';
  }

  @override
  String get limited_memory_confirm_generate => '確認生成';

  @override
  String get limited_memory_pending_short => '已有一張回憶正在處理中，請稍後查詢。';

  @override
  String get limited_memory_weaving => '正在編織專屬回憶…';

  @override
  String limited_memory_count(int count) {
    return '已收藏 $count 張專屬限定回憶';
  }

  @override
  String get limited_memory_latest => '查看最近一張回憶';

  @override
  String get limited_memory_all_collection => '查看所有拾光收藏';

  @override
  String get limited_memory_pending => '帳號已有一張回憶正在處理中，請稍後重新查詢。請勿重複付款。';

  @override
  String get limited_memory_refresh => '重新查詢狀態';

  @override
  String get limited_memory_reference => '選擇角色參考圖片';

  @override
  String get limited_memory_no_image => '這位角色目前沒有可使用的圖片。';

  @override
  String limited_memory_cost(int cost) {
    return '每次生成：$cost 花花';
  }

  @override
  String limited_memory_generate_again_cost(int cost) {
    return '再次生成・$cost 花花';
  }

  @override
  String limited_memory_generate_cost(int cost) {
    return '生成限定回憶・$cost 花花';
  }

  @override
  String get limited_memory_regenerate_note => '活動期間可再次生成，也可於拾光收藏刪除不想保留的卡片。';

  @override
  String get limited_memory_unavailable => '活動或篇章目前未開放生成，既有收藏仍可查看。';

  @override
  String get limited_memory_image_retry => '圖片暫時無法載入，請至收藏重試';

  @override
  String get limited_memory_saved => '已永久收藏至拾光檔案';

  @override
  String get limited_memory_view_collection => '查看收藏';

  @override
  String get limited_memory_delete_title => '刪除限定回憶？';

  @override
  String get limited_memory_delete_notice =>
      '刪除後將無法復原，已消耗的花花不會退還。活動期間仍可重新付費生成，其他收藏不受影響。';

  @override
  String get limited_memory_delete => '刪除限定回憶';

  @override
  String get role_agreement_call_loading => '角色來電・載入中…';

  @override
  String get role_agreement_call_decline => '拒接';

  @override
  String get role_agreement_call_answer => '接聽';

  @override
  String get role_agreement_call_connecting => '正在連線中…';

  @override
  String get role_agreement_call_title => '拾光約定・角色主動來電';

  @override
  String get role_agreement_call_ringing => '正在撥打電話給你…';

  @override
  String get role_agreement_call_cost => '接通後將扣除20朵花花';

  @override
  String role_agreement_call_decline_error(String error) {
    return '拒接失敗：$error';
  }

  @override
  String role_agreement_call_answer_error(String error) {
    return '接聽失敗：$error';
  }

  @override
  String role_agreement_call_open_error(String error) {
    return '無法開啟約定來電：$error';
  }

  @override
  String get role_agreement_call_missing => '找不到這通約定來電，請重新建立約定。';

  @override
  String get role_agreement_call_unavailable => '目前無法接聽，請稍後再試。';

  @override
  String get role_agreement_call_already_answered => '這通電話已被接聽。';

  @override
  String get role_agreement_call_closed => '來電頁面已關閉';

  @override
  String get role_agreement_missing => '找不到這筆角色約定';

  @override
  String get role_agreement_call_ended_or_early => '這通約定來電已結束或尚未到時間';

  @override
  String get role_agreement_call_character_missing => '無法找到來電角色';

  @override
  String get role_agreement_modify_confirm => '修改拾光約定？';

  @override
  String role_agreement_original_time(String time) {
    return '原訂：$time';
  }

  @override
  String role_agreement_new_time(String time) {
    return '改為：$time';
  }

  @override
  String get role_agreement_keep_call => '保留原本的角色來電方式';

  @override
  String get role_agreement_keep_notification => '保留原本的免費訊息提醒';

  @override
  String get role_agreement_modify_note => '按下確認前，不會變更原本的約定，也不會新增第二通來電。';

  @override
  String get role_agreement_keep_original => '保留原約定';

  @override
  String get role_agreement_future_time => '請選擇未來的約定時間';

  @override
  String role_agreement_modify_error(String error) {
    return '修改失敗，原約定維持不變：$error';
  }

  @override
  String get role_agreement_updating => '更新中…';

  @override
  String get role_agreement_create => '建立拾光約定？';

  @override
  String get role_agreement_confirm_datetime => '請確認日期和時間';

  @override
  String get role_agreement_free_notification => '角色訊息提醒（免費）';

  @override
  String get role_agreement_paid_call => '角色主動來電（接聽 20 花花）';

  @override
  String get role_agreement_schedule_note => '確認後將安排通知；主動來電只有玩家確認接聽後才扣除 20 花花。';

  @override
  String role_agreement_save_error(String error) {
    return '約定儲存失敗：$error';
  }

  @override
  String get role_agreement_confirm => '確認約定';

  @override
  String get role_agreement_modified => '約定時間已修改，原時段不會再通知。';

  @override
  String get role_agreement_created => '約定已建立！可至角色備忘錄的「角色約定」查看。';

  @override
  String get role_agreement_dnd_on => '約定勿擾已開啟（23:00–08:00）';

  @override
  String get role_agreement_dnd_settings => '約定勿擾設定';

  @override
  String get role_agreement_dnd_title => '角色約定勿擾';

  @override
  String get role_agreement_dnd_disable_note =>
      '目前已啟用 23:00–08:00 勿擾。此時段到期的約定不會發送提醒或來電；不會延後補打。要關閉嗎？';

  @override
  String get role_agreement_dnd_enable_note =>
      '是否啟用 23:00–08:00 勿擾？此時段到期的約定會標示「勿擾時段未發送」，不會補打電話。';

  @override
  String get role_agreement_dnd_disable => '關閉勿擾';

  @override
  String get role_agreement_dnd_enable => '啟用勿擾';

  @override
  String role_agreement_dnd_error(String error) {
    return '設定勿擾失敗：$error';
  }

  @override
  String get role_agreement_cancel_title => '取消角色約定？';

  @override
  String get role_agreement_cancel_note => '取消後，這項約定將不再執行。';

  @override
  String get role_agreement_confirm_cancel => '確認取消';

  @override
  String get role_agreement_cancelled => '已取消角色約定';

  @override
  String get role_agreement_cannot_edit => '此約定已開始執行或不允許修改';

  @override
  String get role_agreement_chat_missing => '找不到約定聊天室資訊';

  @override
  String get role_agreement_edit => '修改角色約定';

  @override
  String get role_agreement_edit_datetime => '點選修改日期與時間';

  @override
  String get role_agreement_keep_time => '保留原時間';

  @override
  String get role_agreement_time_updated => '約定時間已更新';

  @override
  String get role_agreement_delete_title => '刪除角色約定？';

  @override
  String get role_agreement_delete_note => '尚未送出的提醒會同步取消，刪除後將無法復原。';

  @override
  String get role_agreement_deleted => '角色約定已刪除';

  @override
  String get role_agreement_sign_in => '請先登入後查看角色約定';

  @override
  String role_agreement_load_error(String error) {
    return '角色約定載入失敗：$error';
  }

  @override
  String get role_agreement_empty => '還沒有角色約定';

  @override
  String get role_agreement_empty_note => '在角色的閒聊模式中，約好提醒時間並完成確認後，約定就會顯示在這裡。';

  @override
  String get role_agreement_incoming => '角色主動來電';

  @override
  String get role_agreement_reminder => '訊息提醒';

  @override
  String get role_agreement_no_content => '未填寫約定內容';

  @override
  String get role_agreement_charge_note => '接聽前確認扣除 20 花花；未接聽不扣費';

  @override
  String get role_agreement_time_pending => '時間待確認';

  @override
  String get role_agreement_status_scheduled => '已約定';

  @override
  String get role_agreement_status_pending => '待啟用提醒';

  @override
  String get role_agreement_status_missed => '未接聽';

  @override
  String get role_agreement_status_ringing => '等待接聽';

  @override
  String get role_agreement_status_accepted => '通話中';

  @override
  String get role_agreement_status_refunded => '連線失敗（已退花）';

  @override
  String get role_agreement_status_delivery_failed => '通知發送失敗';

  @override
  String get role_agreement_status_dnd => '勿擾時段未發送';

  @override
  String role_agreement_status_unknown(String status) {
    return '狀態：$status';
  }

  @override
  String get role_agreement_status_completed => '已完成';

  @override
  String get role_agreement_status_cancelled => '已取消';

  @override
  String get ui_sign_in_again => '請重新登入後再試。';

  @override
  String world_regenerate_insufficient(int price) {
    return '花花不足，重新生成需要 $price 朵';
  }

  @override
  String world_regenerate_paid_confirm(int price) {
    return '今日 3 次免費額度已用完，依原回覆模式收取 $price 朵花花。是否繼續？';
  }

  @override
  String world_mode_cost_success(int price) {
    return '$price 朵花花／成功回覆';
  }

  @override
  String get world_photo_unavailable =>
      '目前世界觀 AI 尚未串接照片上傳與辨識。照片不會傳送，也不會扣花花；待世界觀媒體 API 完成後才能正式送出。';

  @override
  String world_character_state(String name) {
    return '$name · 角色狀態';
  }

  @override
  String world_delete_segment_confirm(String speaker) {
    return '確定只刪除「$speaker」的這一段嗎？其他角色與旁白會保留。刪除後無法復原。';
  }

  @override
  String world_delete_selected_confirm(int count) {
    return '確定刪除選取的 $count 段對話？其他未選取的角色與旁白會保留。刪除後無法還原。';
  }

  @override
  String world_screenshot_title(String name) {
    return '與$name的專屬時光';
  }

  @override
  String world_selected_count(int count) {
    return '已選 $count 段（可繼續點選）';
  }

  @override
  String get world_regenerate_tooltip => '重新生成（每日前 3 次免費，之後依模式扣花花）';

  @override
  String get world_continue_tooltip => '繼續回覆（依目前模式扣花花）';

  @override
  String world_retry_after_back(String error) {
    return '$error\n可返回後重試';
  }

  @override
  String get world_brand_footer => '戀戀拾光 · 開放世界';

  @override
  String get activity_daily_checkin => '每日活動簽到';

  @override
  String get activity_daily_note => '每天簽到領取活動專屬獎勵（台灣時間 00:00 重置）';

  @override
  String activity_checkin_success(int amount, String reward) {
    return '簽到成功，獲得 $amount $reward！';
  }

  @override
  String get activity_checkin_failed => '簽到失敗，請稍後再試';

  @override
  String get activity_checkin_closed => '活動簽到目前未開放';

  @override
  String get activity_checkin_login => '請先登入才能領取活動簽到獎勵';

  @override
  String get activity_checkin_load_failed => '簽到紀錄讀取失敗';

  @override
  String activity_today_reward(String reward) {
    return '今日獎勵：$reward';
  }

  @override
  String activity_checkin_days(int days) {
    return '本活動累計簽到 $days 天';
  }

  @override
  String get activity_checkin_claim => '領取今日簽到獎勵';

  @override
  String get creator_monthly_combined_note => '公開角色與公開世界合計完成 3 個，即可領取 300 朵花花。';

  @override
  String creator_monthly_breakdown(int characters, int worlds) {
    return '公開角色 $characters 個・公開世界 $worlds 個';
  }

  @override
  String creator_monthly_progress(int count) {
    return '本月公開作品進度：$count / 3';
  }

  @override
  String get creator_monthly_claim => '領取 300 朵花花';

  @override
  String get creator_monthly_count_rule =>
      '計算方式：公開角色與公開世界合併計算；同一作品只計一次，私人或未公開作品不計入。';

  @override
  String get creator_monthly_verify_note =>
      '達成 3 個公開作品後可領取 300 朵花花；獎勵領取狀態仍由伺服器驗證。';

  @override
  String get role_agreement_tab_memo => '我的備忘';

  @override
  String get role_agreement_tab_appointments => '角色約定';

  @override
  String get role_agreement_notice_call => '拾光約定・角色來電';

  @override
  String get role_agreement_notice_reminder => '拾光約定提醒';

  @override
  String get role_agreement_notice_due => '約定時間到了';

  @override
  String get role_agreement_notice_view_call => '查看來電';

  @override
  String get role_agreement_notice_view_reminder => '查看提醒';

  @override
  String creator_monthly_remaining(int count) {
    return '尚差 $count 個公開作品';
  }

  @override
  String get limited_memory_character_partial_failure => '部分角色讀取失敗，可下拉重新整理。';

  @override
  String get limited_memory_character_prompt => '選擇曾經聊過的角色，留下本次活動的專屬回憶。';

  @override
  String limited_memory_character_searching(int checked, int total) {
    return '正在尋找聊過的角色… $checked / $total';
  }

  @override
  String get limited_memory_character_public_chatted => '聊過的公開角色';

  @override
  String get limited_memory_character_chat_first => '先與喜歡的角色聊聊天，再來生成限定回憶吧。';

  @override
  String get limited_memory_character_chatted => '聊過的角色';

  @override
  String get social_promotion_invite_title => '恭喜您成功公開作品！';

  @override
  String get social_promotion_invite_body => '想讓更多玩家認識您的創作嗎？戀戀拾光官方很樂意免費協助您宣傳！';

  @override
  String get social_promotion_invite_later => '下次再說';

  @override
  String get social_promotion_invite_accept => '我想讓官方幫忙宣傳！';

  @override
  String get social_promotion_unsupported_format =>
      '不支援此格式，請選擇 JPG、PNG、WEBP、MP4 或 MOV。';

  @override
  String get social_promotion_media_limit => '圖片最多 10 MB，影片最多 50 MB。';

  @override
  String get social_promotion_media_size_invalid => '素材大小不符合限制。';

  @override
  String get social_promotion_incomplete => '請完成文案、素材、創作者名稱與 ID，並勾選授權同意。';

  @override
  String get social_promotion_submitted => '已送出宣傳申請，謝謝您的創作！';

  @override
  String get social_promotion_title => '官方宣傳計畫';

  @override
  String get social_promotion_hero_title => '讓更多人遇見您的作品';

  @override
  String get social_promotion_hero_subtitle => '每一份創作，都值得被更多人看見。';

  @override
  String get social_promotion_intro =>
      '感謝您在戀戀拾光創造了獨一無二的故事！如果您願意讓官方免費協助宣傳作品，歡迎填寫以下宣傳內文並上傳素材。文末將自動附上您的創作者名稱及 ID。';

  @override
  String get social_promotion_no_works => '目前沒有可投稿的公開作品。請先公開角色或世界。';

  @override
  String get social_promotion_work => '宣傳作品';

  @override
  String get social_promotion_world => '世界';

  @override
  String get social_promotion_published => '已完成宣傳';

  @override
  String get social_promotion_pending => '已送出，等待官方處理';

  @override
  String get social_promotion_return_reason => '退回原因：';

  @override
  String get social_promotion_incomplete_previous => '上次投稿尚未完成，請重新選擇素材並送出。';

  @override
  String get social_promotion_caption => '宣傳內文';

  @override
  String get social_promotion_caption_hint => '在這裡介紹您的角色或世界，讓更多玩家認識您的創作吧！';

  @override
  String get social_promotion_not_set => '未設定';

  @override
  String get social_promotion_creator_id => '創作者 ID';

  @override
  String get social_promotion_appended => '將自動附於宣傳文末，無須重複輸入。';

  @override
  String get social_promotion_identity_required => '請先至個人主頁設定暱稱與 ID。';

  @override
  String get social_promotion_media => '宣傳素材';

  @override
  String get social_promotion_video => '影片';

  @override
  String get social_promotion_image => '圖片';

  @override
  String get social_promotion_preview => '素材預覽';

  @override
  String get social_promotion_preview_unavailable => '此裝置無法預覽這個檔案，但仍可上傳原始素材。';

  @override
  String get social_promotion_preview_original => '預覽原始素材';

  @override
  String get social_promotion_upload => '上傳一張圖片或一部影片';

  @override
  String get social_promotion_replace => '更換素材';

  @override
  String get social_promotion_format_limits =>
      'JPG / PNG / WEBP：10 MB｜MP4 / MOV：50 MB';

  @override
  String get social_promotion_media_use => '宣傳素材處理說明';

  @override
  String get social_promotion_images_use =>
      '圖片：官方將加上「戀戀拾光」、「新角色公開／新世界公開」及您的創作者名稱。';

  @override
  String get social_promotion_videos_use =>
      '影片：保留您的原始創作，不進行額外修改。素材將用於官方 IG 與 Threads 宣傳。';

  @override
  String get social_promotion_consent =>
      '我確認擁有素材的使用權利，並同意戀戀拾光官方依上述方式使用本次提交的文案及素材進行社群宣傳。';

  @override
  String get social_promotion_sending => '投稿處理中，請勿離開';

  @override
  String get social_promotion_submit => '送出宣傳申請';

  @override
  String get social_promotion_footer => '免費宣傳・自願參加・由官方審核後安排發布';

  @override
  String get social_promotion_studio_entry => '申請官方免費宣傳';

  @override
  String social_promotion_load_failed(String error) {
    return '讀取作品失敗：$error';
  }

  @override
  String social_promotion_status_failed(String error) {
    return '讀取投稿狀態失敗：$error';
  }

  @override
  String social_promotion_select_failed(String error) {
    return '無法選取素材：$error';
  }

  @override
  String social_promotion_submit_failed(String error) {
    return '投稿未完成：$error';
  }

  @override
  String get social_promotion_file_type => '圖片 / 影片';

  @override
  String get world_secret_required_field => '此欄位不可留白';

  @override
  String get world_secret_editor_explanation =>
      '請撰寫秘密篇章正文。AI 優先比對玩家已發生的劇情；也可以選填「備援解鎖條件」，供正文判斷未通過時再審核。兩者都需要真實的劇情證據。';

  @override
  String get world_secret_backup_condition => '備援解鎖條件（選填）';

  @override
  String get world_secret_condition_hint => '只有實際劇情達成才會解鎖；不能只填數字或關鍵字。';

  @override
  String get world_secret_locked_toast => '劇情還未解鎖喔~';

  @override
  String get world_secret_untitled => '未命名篇章';

  @override
  String world_secret_chapter_label(String number, String title) {
    return '第$number篇章　$title';
  }

  @override
  String world_secret_unlock_count(int unlocked, int total) {
    return '已解鎖 $unlocked / $total';
  }

  @override
  String get call_realtime_status => '即時通話中';

  @override
  String call_realtime_speaking(String name) {
    return '$name 正在說話';
  }

  @override
  String call_realtime_unavailable(String name) {
    return '$name 暫時無法接聽。';
  }

  @override
  String get role_agreement_no_reschedule_target => '沒有找到可修改的未來約定，請先建立約定。';

  @override
  String get role_agreement_multiple_reschedule_targets =>
      '找到多筆約定，請到拾光約定列表選擇要修改的那一筆。';

  @override
  String get role_agreement_reschedule_time_unknown =>
      '新時間無法自動判定，請在接下來的視窗手動選擇日期與時間。';

  @override
  String get role_agreement_lookup_failed => '查詢約定失敗，請稍後再試。';

  @override
  String get mail_reward_limited_frame => '限定頭像框';

  @override
  String get mail_reward_limited_sticker => '限定貼圖';

  @override
  String get character_public_intro_description =>
      '將顯示於前台角色介紹卡，請填寫提供給玩家閱讀的角色介紹。';

  @override
  String get character_public_intro_hint => '介紹角色背景、人物故事，以及想讓玩家了解的資訊……';

  @override
  String get desktop_chat_select_room => '選擇一個聊天室吧！';

  @override
  String get world_new_story_failed => '無法建立新故事，請重試';

  @override
  String creator_support_case_load_error(String error) {
    return '創作者案件載入失敗：$error';
  }

  @override
  String get legal_web_document_hint => '網頁版將在新分頁開啟正式文件，方便完整閱讀。';

  @override
  String get legal_web_open_document => '開啟正式文件';

  @override
  String get sharedWorkUnavailable => '作品目前無法開啟，可能已下架或網路異常。';

  @override
  String get sharedWorkCopyLink => '複製連結';

  @override
  String get sharedWorkCopied => '已複製作品連結';

  @override
  String get sharedWorkCopyFailed => '無法複製網址';

  @override
  String get sharedWorkSignIn => '登入即可開啟故事！';

  @override
  String get sharedWorkEnterWorld => '踏入世界';

  @override
  String get statusMasterLabelText => '啟用狀態欄';

  @override
  String get statusMasterDescriptionText => '包含創作者自訂狀態欄；關閉仍會正常推進故事。';

  @override
  String get worldModeSyncFailed => '模式已在本機保留，但跨裝置同步失敗，請連線後重新選擇一次。';

  @override
  String get worldReplyUnconfirmed => '尚未確認本輪回覆。';

  @override
  String get worldReplyRetrySame => '尚未確認本輪新回覆，請重試同一筆請求以避免重複扣花。';

  @override
  String get worldRoomMismatch => '房間資料不一致，為避免顯示其他劇情，已停止載入。請稍後再試。';

  @override
  String get worldResetWait => '請先等目前的回覆完成，再重置記憶。';

  @override
  String get worldResetFailed => '重置記憶失敗，請稍後再試。';

  @override
  String get worldStatusSaveFailed => '狀態欄設定失敗，請稍後再試。';

  @override
  String get worldProfileSynced => '世界觀拾光檔案已同步，下一輪 AI 對話將使用。';

  @override
  String get sharedWorkStoryBegins => '屬於你的故事，從這裡開始。';

  @override
  String get sharedWorkOpenApp => '開啟戀戀拾光 App';

  @override
  String get sharedWorkAndroidHint => '已安裝 App 將開啟作品介紹；尚未安裝請前往 Google Play。';

  @override
  String get sharedWorkGooglePlay => '前往 Google Play';

  @override
  String get sharedWorkDownloadApp => '下載戀戀拾光 App';

  @override
  String get sharedWorkReadFailed => '暫時無法讀取作品，請稍後再試。';

  @override
  String get memoryRoomNotCreated => '聊天室尚未建立，無法讀取記憶。';

  @override
  String get memoryRoomOwnerMismatch => '聊天室與目前玩家／角色不相符，無法讀取記憶。';

  @override
  String get memoryProfileSyncing => '拾光檔案同步中，請返回聊天室後重新開啟。';

  @override
  String get memoryProfileNotBound => '聊天室尚未綁定拾光檔案，無法確認記憶範圍。';

  @override
  String get memoryProfileUnverified => '無法確認目前拾光檔案，請返回聊天室重新選擇。';

  @override
  String worldFeaturePreviewNotice(String feature) {
    return '$feature 的正式資料與後端尚未串接，目前是聊天室介面預覽。';
  }

  @override
  String get worldSceneSendDraftFirst => '請先送出目前輸入框內容，再開始劇場。';

  @override
  String worldDialogueSegmentsDeleted(int count) {
    return '已刪除 $count 段對話。';
  }

  @override
  String worldScreenshotContinued(String name) {
    return '$name（續）';
  }

  @override
  String get worldScreenshotNoDialogue => '沒有可以輸出的對話。';

  @override
  String get worldScreenshotTooLong => '選取的對話太長，請減少勾選段數後再截圖。';

  @override
  String get worldScreenshotEncodeFailed => '長截圖編碼失敗。';

  @override
  String worldScreenshotShareFailed(String error) {
    return '截圖分享失敗：$error';
  }

  @override
  String get creator_unique_players_v1 => '角色遊玩人數（不重複）';

  @override
  String get creator_unique_players_scope_v1 =>
      '僅統計功能啟用後成功遊玩的不同帳號，不含創作者本人；歷史資料尚未回填。';

  @override
  String get creator_scene_background_label => '劇情背景設定（選填）';

  @override
  String get creator_scene_background_hint => '填寫本劇場專屬的世界線、前情、事件、人物關係及伏筆。';

  @override
  String get creator_scene_background_note =>
      '此設定僅供創作者編輯及 AI 演繹，不直接顯示給玩家。故事可能自然揭露設定，請勿填入真實個資或機密。';

  @override
  String get creator_scene_background_retry => '背景讀取失敗，點此重試';

  @override
  String get creator_scene_background_too_long => '劇情背景設定最多 6,000 字。';

  @override
  String get shiguang_guide_title => '小戀導航｜拾光指南';

  @override
  String get shiguang_guide_view => '查看教學';

  @override
  String get shiguang_guide_skip => '跳過';

  @override
  String get shiguang_guide_back => '上一步';

  @override
  String get shiguang_guide_next => '下一步';

  @override
  String get shiguang_guide_done => '完成';

  @override
  String get shiguang_guide_library_intro => '想了解哪個功能？點選即可重新觀看，無須重置紀錄。';

  @override
  String shiguang_guide_step_count(int count) {
    return '$count 個步驟';
  }

  @override
  String get shiguang_guide_notice_title => '拾光指南正式登場！';

  @override
  String get shiguang_guide_notice_body => '現在可以從設定隨時查看各項功能的使用教學囉！';

  @override
  String get shiguang_guide_notice_dismiss => '我知道了';

  @override
  String get shiguang_guide_notice_open => '前往看看';

  @override
  String get shiguang_guide_topic_home => '首頁與探索';

  @override
  String get shiguang_guide_topic_chat => '一般聊天室';

  @override
  String get shiguang_guide_topic_chatSettings => '聊天設定與記憶';

  @override
  String get shiguang_guide_topic_world => '開放世界';

  @override
  String get shiguang_guide_topic_agreement => '拾光約定';

  @override
  String get shiguang_guide_topic_affection => '好感度';

  @override
  String get shiguang_guide_topic_moments => '拾光牆';

  @override
  String get shiguang_guide_topic_event => '活動頁';

  @override
  String get shiguang_guide_topic_shop => '活動商店';

  @override
  String get shiguang_guide_topic_character => '角色創作';

  @override
  String get shiguang_guide_topic_worldCreate => '世界創作';

  @override
  String get shiguang_guide_topic_profile => '個人主頁與收藏';

  @override
  String get shiguang_guide_step_1_title => '找到喜歡的角色';

  @override
  String get shiguang_guide_step_1_body =>
      '在推薦與邂逅探索角色，也可以搜尋或收藏作品。開放世界則有獨立世界觀與多名人物。';

  @override
  String get shiguang_guide_step_2_title => '每日花花與通知';

  @override
  String get shiguang_guide_step_2_body => '記得查看每日任務、登入獎勵與信箱；活動入口及公告可能有期間限定消息。';

  @override
  String get shiguang_guide_step_3_title => '切換聊天模式';

  @override
  String get shiguang_guide_step_3_body =>
      '點上方目前模式旁的箭頭，可以切換閒聊、劇情、沉浸、共鳴。每輪所需花花以模式選單顯示為準。';

  @override
  String get shiguang_guide_step_4_title => '重新生成與繼續';

  @override
  String get shiguang_guide_step_4_body =>
      '輸入框附近的重新生成可改寫上一則 AI 回覆；繼續則讓故事接著演下去。操作前請留意花花與免費次數提示。';

  @override
  String get shiguang_guide_step_5_title => '管理對話';

  @override
  String get shiguang_guide_step_5_body =>
      '長按訊息（網頁依畫面操作選單）可查看可用的編輯、刪除與分享等操作。刪除可能影響後續劇情，請先確認。';

  @override
  String get shiguang_guide_step_6_title => '更多聊天室功能';

  @override
  String get shiguang_guide_step_6_body =>
      '右上方選單與輸入框工具箱內有對話紀錄、記憶、拾光檔案及狀態欄等功能。也可在設定的拾光指南重看教學。';

  @override
  String get shiguang_guide_step_7_title => '拾光檔案';

  @override
  String get shiguang_guide_step_7_body =>
      '在聊天室工具箱選擇拾光檔案，提供角色可使用的稱呼、身分與設定。不同聊天室可有不同設定。';

  @override
  String get shiguang_guide_step_8_title => '狀態欄與記憶';

  @override
  String get shiguang_guide_step_8_body =>
      '依需要開啟玩家狀態欄；創作者自訂狀態欄由作品決定。記憶及摘要可幫助延續故事，但生成內容仍可能有誤差。';

  @override
  String get shiguang_guide_step_9_title => '世界的四種模式';

  @override
  String get shiguang_guide_step_9_body => '點上方模式箭頭切換劇情、沉浸、共鳴、互動，消耗以選單顯示為準。';

  @override
  String get shiguang_guide_step_10_title => '與世界人物互動';

  @override
  String get shiguang_guide_step_10_body =>
      '依世界設定與主角、NPC 互動，使用文字描述行動。可以明確說出對誰說話、去了哪裡，幫助故事延續。';

  @override
  String get shiguang_guide_step_11_title => '故事時間及狀態欄';

  @override
  String get shiguang_guide_step_11_body =>
      '用明確的時間描述推進故事，例如「隔天早上」。創作者可設定狀態欄；若有時間或狀態異常，可回報完整上下文。';

  @override
  String get shiguang_guide_step_12_title => '世界記憶與對話';

  @override
  String get shiguang_guide_step_12_body =>
      '右上角選單可查看劇情摘要、人物關係、記憶與對話紀錄；重新生成與繼續在輸入框附近。';

  @override
  String get shiguang_guide_step_13_title => '拾光約定';

  @override
  String get shiguang_guide_step_13_body =>
      '支援的角色與模式中，可透過拾光約定安排角色來電或生活委託。依畫面提示確認時間與內容。';

  @override
  String get shiguang_guide_step_14_title => '來電與通知';

  @override
  String get shiguang_guide_step_14_body =>
      '請確認裝置的通知與通話權限。可用性依裝置、系統與角色設定而異；未接時請查看相關紀錄。';

  @override
  String get shiguang_guide_step_15_title => '好感度與專屬收藏';

  @override
  String get shiguang_guide_step_15_body =>
      '聊天室頂部可查看好感度。隨互動及作品設定，有機會解鎖專屬圖片；可從角色相關選單查看已解鎖內容。';

  @override
  String get shiguang_guide_step_16_title => '拾光牆';

  @override
  String get shiguang_guide_step_16_body =>
      '探索公開對話與角色動態，使用搜尋或依頁面提供的選項瀏覽、收藏與互動。';

  @override
  String get shiguang_guide_step_17_title => '分享前先確認';

  @override
  String get shiguang_guide_step_17_body =>
      '分享對話前先確認選取內容與公開範圍，避免將個人資料或不希望公開的訊息一起分享。';

  @override
  String get shiguang_guide_step_18_title => '活動時間';

  @override
  String get shiguang_guide_step_18_body =>
      '先查看活動期間與頁面說明。部分活動的任務截止和商品兌換截止不同，以該活動公告為準。';

  @override
  String get shiguang_guide_step_19_title => '簽到與任務';

  @override
  String get shiguang_guide_step_19_body =>
      '若活動開放簽到或任務，完成指定條件後記得領取獎勵。每日重置與有效次數依活動規則。';

  @override
  String get shiguang_guide_step_20_title => '活動貨幣與商店';

  @override
  String get shiguang_guide_step_20_body =>
      '活動貨幣與一般花花不同（依活動設定）。有商店時可從活動頁進入，查看兌換價格與限量條件。';

  @override
  String get shiguang_guide_step_21_title => '兌換限定商品';

  @override
  String get shiguang_guide_step_21_body =>
      '先確認活動貨幣餘額、商品價格、兌換上限及截止時間，再確認兌換。不同商品的使用入口可能不同。';

  @override
  String get shiguang_guide_step_22_title => '建立人物設定';

  @override
  String get shiguang_guide_step_22_body =>
      '先填寫角色基本資料、個性、背景、故事開場及第一句。清楚的設定能幫助角色維持一致。';

  @override
  String get shiguang_guide_step_23_title => '自訂回覆格式';

  @override
  String get shiguang_guide_step_23_body =>
      '可在創作設定中描述固定狀態欄及顯示條件。多人心聲可一人一行，也可依作品指定特殊格式。';

  @override
  String get shiguang_guide_step_24_title => '測試再發布';

  @override
  String get shiguang_guide_step_24_body =>
      '使用上方試玩檢查對話風格及設定，再依頁面選項儲存或發布。只發布有權使用的原創內容與素材。';

  @override
  String get shiguang_guide_step_25_title => '建立世界規則';

  @override
  String get shiguang_guide_step_25_body =>
      '在基本設定中說明時空背景、世界觀規則與故事背景。玩家公開簡介與完整世界設定用途不同。';

  @override
  String get shiguang_guide_step_26_title => '人物與 NPC';

  @override
  String get shiguang_guide_step_26_body =>
      '在人物分頁建立主角及 NPC，明確寫出姓名、性格與關係，避免人物設定混淆。';

  @override
  String get shiguang_guide_step_27_title => '故事、秘密與狀態欄';

  @override
  String get shiguang_guide_step_27_body =>
      '設定故事開場、第一句、自訂狀態欄及秘密篇章。秘密內容依條件出現，不應放在公開簡介。發布前先確認內容與可見性。';

  @override
  String get shiguang_guide_step_28_title => '裝飾與收藏';

  @override
  String get shiguang_guide_step_28_body =>
      '個人主頁與設定可管理個人資料、主題及已取得的裝飾；聊天室專屬背景及收藏品依各自入口操作。';

  @override
  String get shiguang_guide_step_29_title => '重新查看教學';

  @override
  String get shiguang_guide_step_29_body =>
      '設定 → 小戀導航｜拾光指南，可以隨時重看各項教學，不會清除已完成的紀錄。';

  @override
  String get shiguang_guide_choose_chat => '先選擇一位角色並進入聊天室，小戀會接著引導你。';

  @override
  String get shiguang_guide_choose_world => '先選擇一個開放世界並進入故事，小戀會接著引導你。';

  @override
  String get shiguang_guide_choose_event => '請從首頁進入目前開放的活動；若暫無活動，請等活動開始後再試。';
}

/// The translations for Chinese, using the Han script (`zh_Hans`).
class AppLocalizationsZhHans extends AppLocalizationsZh {
  AppLocalizationsZhHans() : super('zh_Hans');

  @override
  String get settingsTitle => '设定';

  @override
  String get changeTheme => '更换主题颜色';

  @override
  String get feedback => '反馈建议';

  @override
  String get changeLanguage => '更换语言';

  @override
  String get allFriendsTitle => '所有好友';

  @override
  String get noFriendsMessage => '您还没有任何好友。';

  @override
  String get unknownCharacter => '未知角色';

  @override
  String errorLoadingFriends(String error) {
    return '加载好友列表时发生错误: $error';
  }

  @override
  String get tagGentle => '温柔';

  @override
  String get tagCheerful => '开朗';

  @override
  String get tagLively => '活泼';

  @override
  String get tagMischievous => '调皮';

  @override
  String get tagRichYoungLady => '千金';

  @override
  String get tagRichYoungMaster => '少爷';

  @override
  String get tagWealthyFamily => '豪门';

  @override
  String get tagScheming => '勾心斗角';

  @override
  String get tagPossessive => '占有';

  @override
  String get tagParanoid => '偏执';

  @override
  String get tagPersistent => '执着';

  @override
  String get tagUncle => '大叔';

  @override
  String get tagAuntie => '阿姨';

  @override
  String get tagSeniorSister => '学姐';

  @override
  String get tagJuniorBrother => '学弟';

  @override
  String get tagHandsome => '帅';

  @override
  String get tagStunning => '美艳动人';

  @override
  String get tagContrast => '反差';

  @override
  String get tagFlirty => '开车';

  @override
  String get tagAgeGap => '年龄差';

  @override
  String get userNotFoundError => '找不到使用者';

  @override
  String get imageDataMismatchError => '图片资料不一致，请重新选择图片。';

  @override
  String get createCharacterTitle => '创建角色';

  @override
  String get charAlbumTitle => '角色相册 (第一张为主要头像)';

  @override
  String get charNameLabel => '角色名称:';

  @override
  String get charDescSection => '角色描述:';

  @override
  String get charAgeLabel => '年龄:';

  @override
  String get charJobLabel => '职业:';

  @override
  String get charBirthdayLabel => '生日:(MMDD)';

  @override
  String get charGenderLabel => '性别';

  @override
  String get genderNotSelected => '未选择';

  @override
  String get genderMale => '男';

  @override
  String get genderFemale => '女';

  @override
  String get genderOther => '其他';

  @override
  String get charHeightLabel => '身高:(cm)';

  @override
  String get charAppearanceLabel => '外貌形容:';

  @override
  String get charPersonalityTagsSection => '个性标签';

  @override
  String get charOtherPersonalityTagsHint => '其他个性标签...';

  @override
  String get otherSectionTitle => '其他';

  @override
  String get charLikesLabel => '喜欢的东西:(例如：草莓蛋糕、猫咪、雨天)';

  @override
  String get charDislikesLabel => '讨厌的东西:(例如：苦瓜、吵闹的地方)';

  @override
  String get charSecretsLabel => '不为人知的小秘密: (例如：其实是个路痴)';

  @override
  String get charMannerismsSection => '言行举止';

  @override
  String get charToneLabel => '说话语气与风格: (例如：对陌生人冷淡)';

  @override
  String get charDialogueExampleLabel => '对话范例: (玩家：你真好！ 角色：...喔。)';

  @override
  String get charBackgroundSection => '角色背景:';

  @override
  String get charBackgroundHint => '输入角色的背景故事 (最多 2500 字)';

  @override
  String get charStoryStartSection => '剧情开头:';

  @override
  String get charStoryStartHint => '输入角色的剧情 (最多 2500 字)';

  @override
  String get charStorySummaryLabel => '故事简介 (最多 50 字，会显示在邂逅卡片上)';

  @override
  String get charExtraInfoSection => '角色其他补充:';

  @override
  String get charExtraInfoHint => '输入补充内容...';

  @override
  String get charPublicToggleLabel => '公开让其他玩家游玩吗？';

  @override
  String get yes => '是';

  @override
  String get no => '否';

  @override
  String get createButton => '创建';

  @override
  String get saveButton => '储存';

  @override
  String get cancelButton => '取消';

  @override
  String get exitCreationTitle => '您将退出创角画面';

  @override
  String get saveDraftPrompt => '需要储存为草稿吗？';

  @override
  String get draftNeeded => '需要';

  @override
  String get draftNotNeeded => '不需要';

  @override
  String get editExtraInfoTitle => '编辑补充内容';

  @override
  String get nameAndAvatarError => '请填写角色名称并至少上传一张头像！';

  @override
  String get savingStatus => '储存中...';

  @override
  String get uploadingImagesStatus => '正在上传图片...';

  @override
  String get maxImagesError => '最多只能上传 10 张图片。';

  @override
  String get uploadingImagesStatusShort => '正在处理图片...';

  @override
  String get savingCharacterData => '正在储存角色数据...';

  @override
  String characterCreatedSuccess(String charName) {
    return '角色 \"$charName\" 已创建！';
  }

  @override
  String get uploadImageTimeoutError => '创建角色失败：图片上传超时，请检查您的网络连接。';

  @override
  String createCharacterGenericError(String error) {
    return '创建角色失败：$error';
  }

  @override
  String get settingsSectionAppearance => '外观与内容';

  @override
  String get settingsSectionAccount => '帐号与内容管理';

  @override
  String get settingsSectionAbout => '关于我们';

  @override
  String get accountManagement => '帐号管理';

  @override
  String get userId => 'ID:';

  @override
  String get authMethodGoogle => 'Google';

  @override
  String get authMethodUnknown => '未知';

  @override
  String get userIdCopied => '使用者 ID 已复制到剪贴簿';

  @override
  String get characterManagement => '角色管理';

  @override
  String get viewBlockedCharacters => '查看已封锁的角色';

  @override
  String get privacyPolicy => '隐私条款';

  @override
  String get termsOfService => '服务条款';

  @override
  String get logoutButton => '登出帐号';

  @override
  String get logoutDialogTitle => '你要登出了吗?(´;ω;`)';

  @override
  String get logoutDialogActionCancel => '我按错了';

  @override
  String get logoutDialogActionConfirm => '确认';

  @override
  String get logoutSuccessSnackbar => '好的!那我等你回来(´∀` )';

  @override
  String get deleteAccountButton => '删除帐号';

  @override
  String get deleteAccountDialogTitle => '你确定要删掉这个帐号?இдஇ';

  @override
  String get deleteAccountDialogContent => '这个操作无法复原，所有资料都会被永久删除！';

  @override
  String get deleteAccountDialogActionCancel => '没有,我没有要删掉';

  @override
  String get deleteAccountDialogActionConfirm => '确定';

  @override
  String get deleteAccountSuccessSnackbar => '帐号已成功删除。';

  @override
  String get appDisclaimer => '游戏里面的角色与场景皆为虚构,请勿带入现实!';

  @override
  String appVersion(String version) {
    return 'App 版本: $version';
  }

  @override
  String get dialogTitleHint => '提示';

  @override
  String get completeProfilePrompt => '请先编辑您的个人档案以完善资料喔！';

  @override
  String get goToEdit => '前往编辑';

  @override
  String get later => '稍后';

  @override
  String chattingWith(String friendName) {
    return '与 $friendName 聊天';
  }

  @override
  String chatContentWith(String friendName) {
    return '与 $friendName 的聊天内容';
  }

  @override
  String get chatInputHint => '输入讯息...';

  @override
  String get characterNotFoundError => '找不到角色资料';

  @override
  String errorLoadingCharacterDetails(String errorDetails) {
    return '读取角色详情失败: $errorDetails';
  }

  @override
  String get charInitialRelationshipLabel => '初始关系';

  @override
  String get relationship_childhood_friend => '青梅竹马';

  @override
  String get relationship_senior_junior => '学长学妹';

  @override
  String get relationship_bickering_couple => '欢喜冤家';

  @override
  String get relationship_colleagues => '职场同事';

  @override
  String get relationship_other => '其他 (请手动输入)';

  @override
  String get chatModeDaily => '日常模式';

  @override
  String get chatModeStory => '剧情模式';

  @override
  String get chatModeImmersive => '沉浸模式';

  @override
  String get chatModeGemini => '生活陪伴';

  @override
  String get announcement_new => '新公告';

  @override
  String get mail_notification => '有新的时光信件寄达囉，快去羊皮卷看看吧！';

  @override
  String get customer_service_reply => '客服回复';

  @override
  String get system_announcement => '系统公告';

  @override
  String get empty_announcement => '目前没有任何公告喔';

  @override
  String get untitled => '无标题';

  @override
  String get no_content => '无内容';

  @override
  String get privacy_policy_title => '《恋恋拾光》隐私权政策';

  @override
  String get privacy_policy_date => '最近更新日期：2026年4月10日';

  @override
  String get privacy_policy_body =>
      '《恋恋拾光》隐私权政策\n最近更新日期：2026年4月10日\n\n欢迎使用《恋恋拾光》（以下简称“本服务”）。我们非常重视您的隐私，本政策旨在说明我们如何收集、使用及保护您的个人信息。\n\n1. 帐户信息：\n第三方登录：当您通过 Google、Facebook 或 Apple 帐号登录时，我们会收集您的 Firebase UID、电子邮件及公开昵称。\nE-mail 注册：您的登录密码将通过 Firebase 加密技术进行管理与存储，开发团队无法查阅您的原始密码。\n\n互动资料：为了让 AI 角色具备连续的记忆，我们会收集并存储您与 AI 的对话记录与您在游戏里面为角色所写下的内容。\n\n设备信息：包含设备型号、操作系统版本及唯一设备识别码。\n\n2. 信息的使用方式\n提升 AI 体验：优化 AI 的回复质量与个性连贯性。\n服务运营：用于处理点数充值、消费记录及身份验证。\n安全防护：监测恶意行为，保护服务器。\n\n3. 第三方技术合作\n本服务采用 Google Cloud / Firebase 以及 OpenRouter / xAI / Meta 提供技术支持。我们承诺不会向任何广告商出售您的原始对话记录。\n\n4. 数据存储与删除\n您的数据将安全地存储在云端服务器中。您可以随时联系我们要求永久删除您的帐户及所有相关对话数据。';

  @override
  String get terms_title => '使用条款';

  @override
  String get terms_date => '最近更新日期：2026年4月10日';

  @override
  String get terms_body =>
      '《恋恋拾光》服务使用条款\n最近更新日期：2026年4月10日\n\n在使用《恋恋拾光》前，请仔细阅读以下条款：\n\n1. 服务本质与免责声明\n非真人互动：所有角色回复均由人工智能（Generative AI）生成。AI 可能生成虚构或不准确的内容。\n\n2. 虚拟点数与付费模式\n点数性质：点数一经消耗（如：故事模式、通话、礼物）即无法退还。消耗标准系根据 AI 运算成本设定。\n\n3. 使用者行为规范\n禁止事项：禁止利用 AI 生成极端暴力、犯罪或违反法律之内容。\n\n4. 知识产权\n原创内容：角色姓名（如：程安等）、背景设定、剧情剧本及游戏逻辑，其知识产权均属“恋恋拾光开发团队”所有。\n\n5. 服务终止\n若违反上述规定，本服务有权在不预先通知的情况下暂停或永久停用该帐户。';

  @override
  String get login_required => '请先登录系统';

  @override
  String get cloud_character_mgmt => '云端角色管理';

  @override
  String get connection_error => '连线出错';

  @override
  String get no_characters_met => '目前还没有认识任何角色喔！';

  @override
  String get status_paused => '状态：已暂停联系';

  @override
  String get status_in_progress => '状态：攻略中';

  @override
  String get unblock => '解除封锁';

  @override
  String get block => '封锁';

  @override
  String get confirm_block_title => '确定要封锁吗？';

  @override
  String block_warning_msg(String charName) {
    return '屏蔽后，将暂时无法收到 $charName 的消息哦。';
  }

  @override
  String get think_again => '再想想';

  @override
  String get confirm_block_btn => '确定封锁';

  @override
  String get no_char_info => '目前还没有这份角色的详细情报...';

  @override
  String get private_mailbox => '专属信箱';

  @override
  String get user_info_not_found => '找不到使用者资讯';

  @override
  String get load_failed => '载入失败，请稍后再试';

  @override
  String get empty_mailbox => '目前信箱空空的喔～';

  @override
  String get system_notification => '系统通知';

  @override
  String get interaction_records => '互动纪录';

  @override
  String get liked_content => '按赞过的内容';

  @override
  String get my_favorites => '我的收藏';

  @override
  String get login_to_view_records => '请先登录以查看纪录';

  @override
  String get no_likes_yet => '妳还没有按赞过任何动态喔！';

  @override
  String get empty_favorites => '专属收藏夹空空的，快去大厅逛逛吧！';

  @override
  String get theme_sakura_pink => '樱花粉';

  @override
  String get theme_ocean_blue => '湛蓝海';

  @override
  String get theme_sunset_orange => '夕阳橙';

  @override
  String get theme_mint_forest => '薄荷森';

  @override
  String get theme_midnight => '深夜模式';

  @override
  String get change_atmosphere => '更换氛围';

  @override
  String get custom_color => '自定义色彩';

  @override
  String get custom_color_desc => '调配妳的专属氛围色';

  @override
  String get cancel => '取消';

  @override
  String get confirm => '确定';

  @override
  String get confirm_delete_title => '确认删除';

  @override
  String get confirm_delete_memory_msg => '您确定要让他忘记这件事吗？此操作无法复原哦。';

  @override
  String get delete_btn => '删除';

  @override
  String get memory_erased_msg => '这段记忆已经被抹除了';

  @override
  String get delete_failed_msg => '删除失败';

  @override
  String get edit_memory_title => '编辑回忆';

  @override
  String get modify_memory_hint => '修改这段记忆...';

  @override
  String get memory_re_recorded_msg => '记忆已重新记录';

  @override
  String get update_failed_msg => '更新失败';

  @override
  String get update_favorite_failed_msg => '更新收藏状态失败';

  @override
  String char_notebook_title(String charName) {
    return '$charName的记事本';
  }

  @override
  String get error_loading_memory => '读取记忆时发生错误';

  @override
  String get empty_notebook_msg => '笔记本里空空的...\n赶快去聊天，让他记下关于你的点点滴滴吧！';

  @override
  String get date_format_text => 'yyyy年M月d日';

  @override
  String get remove_special_focus => '取消特别关注';

  @override
  String get mark_special_focus => '标记为特别关注';

  @override
  String get edit_btn => '编辑';

  @override
  String get load_gallery_failed => '读取图鉴失败';

  @override
  String get traditional_chinese => '繁体中文';

  @override
  String get all => '全部';

  @override
  String get official_recommendation => '官方推荐';

  @override
  String get my_exclusive => '我的专属';

  @override
  String encounter_count(int count) {
    return '$count 次邂逅';
  }

  @override
  String get official => '官方';

  @override
  String get private => '私人';

  @override
  String get first_encounter => '初次相遇';

  @override
  String char_exclusive_memory(String charName) {
    return '$charName的专属回忆';
  }

  @override
  String affection_required_to_unlock(int affectionLevel) {
    return '好感度需达到 $affectionLevel 才能解锁这张回忆哦！';
  }

  @override
  String get affection => '好感度';

  @override
  String get unlock => '解锁';

  @override
  String get change_chat_bg => '更换聊天背景';

  @override
  String confirm_change_chat_bg(String cgDesc, String charName) {
    return '要将“$cgDesc”设为与 $charName 的聊天背景吗？';
  }

  @override
  String bg_changed_to(String cgDesc) {
    return '已将背景更换为“$cgDesc”';
  }

  @override
  String get confirm_change => '确定更换';

  @override
  String get empty_treasure_box => '百宝箱里空空的...\n快去聊天寻找隐藏的专属彩蛋吧！';

  @override
  String get unknown_story => '未知剧情';

  @override
  String get open_this_memory => '开启这段回忆';

  @override
  String get open_exclusive_story => '开启专属剧情';

  @override
  String confirm_use_egg(String eggTitle) {
    return '确定要现在体验“$eggTitle”吗？\n\n(此道具为一次性消耗，使用后将自动进入剧情)';
  }

  @override
  String get wait_a_bit => '再等等';

  @override
  String guiding_into_story(String eggTitle) {
    return '正在引导进入...';
  }

  @override
  String get use_now => '立即使用';

  @override
  String playback_failed_status(String statusCode) {
    return '播放失败，状态码：$statusCode';
  }

  @override
  String get playback_error => '播放发生错误';

  @override
  String get unknown_contact => '未知联系人';

  @override
  String call_memory_with(String charName) {
    return '与 $charName 的通话回忆';
  }

  @override
  String unlock_affection_requirement(int affection) {
    return '好感度 $affection 解锁';
  }

  @override
  String get no_call_record => '这通电话似乎没有留下对话纪录...';

  @override
  String get me => '我';

  @override
  String get playing => '播放中...';

  @override
  String get listen => '聆听';

  @override
  String get no_exclusive_voice => '这只角色还没有设定专属声音哦！';

  @override
  String get voice_download_success => '语音数据下载成功，准备直接播放...';

  @override
  String get onboarding_invitation => '— 拾光邀请函 —';

  @override
  String get onboarding_welcome => '欢迎来到恋恋拾光';

  @override
  String get onboarding_quote => '「所有的相遇，都是久别重逢。」';

  @override
  String get onboarding_gift_title => '获得初见礼：50 朵花语';

  @override
  String get onboarding_gift_subtitle => '这些花朵将陪伴您开启与他的故事';

  @override
  String get onboarding_start_button => '开启您的时光旅程';

  @override
  String get onboarding_more_info => '了解更多关于拾光的故事';

  @override
  String get legal_agreement_prefix => '继续即表示您同意本游戏的';

  @override
  String get legal_terms_button => '服务条款';

  @override
  String get legal_and => ' 与 ';

  @override
  String get legal_privacy_button => '隐私权政策';

  @override
  String get call_memory_title => '通话回忆录';

  @override
  String get please_login_first => '请先登录哦';

  @override
  String get no_call_memories => '目前还没有保存的通话回忆\n最多只能保存10则收藏哦';

  @override
  String call_with_name(String name) {
    return '与 $name 的通话';
  }

  @override
  String call_duration(String time) {
    return '时长：$time';
  }

  @override
  String get delete_call_title => '销毁通话记录';

  @override
  String delete_call_confirm(String name) {
    return '确定要秘密销毁这段与 $name 的通话回忆吗？\n(删除后无法找回哦)';
  }

  @override
  String get keep_it => '先留着';

  @override
  String get confirm_delete => '确定销毁';

  @override
  String get press_mic_to_speak => '请按下麦克风开始说话...';

  @override
  String get call_ended => '通话已结束';

  @override
  String character_thinking(String name) {
    return '（$name 正在思考...）';
  }

  @override
  String character_picking_up(String name) {
    return '（$name 正在接起电话...）';
  }

  @override
  String get call_interrupted_login => '（通话中断）请先登录喔...';

  @override
  String get silence => '（沈默）';

  @override
  String get bad_signal => '（信号不好...）';

  @override
  String get static_noise => '（沙沙声）...听不清楚...';

  @override
  String get type_message_hint => '输入文字...';

  @override
  String get draft_saved_success => '草稿已安全储存至秘密工作室！';

  @override
  String get draft_save_failed => '储存失败，请稍后再试';

  @override
  String get draft_save_title => '要储存草稿吗？';

  @override
  String get draft_save_content => '你的心血还没发布，要先存进秘密工作室吗？';

  @override
  String get not_save => '不储存';

  @override
  String get save_draft => '储存草稿';

  @override
  String confirm_delete_char_content(String name) {
    return '你确定要删除角色 \"$name\" 吗？\n\n此动作无法复原！';
  }

  @override
  String get char_deleted => '角色已删除';

  @override
  String get ok_button => '好的!';

  @override
  String get cannot_save_title => '无法储存';

  @override
  String get cannot_save_content => '请填写角色名称并至少上传一张头像！';

  @override
  String get word_count_exceeded => '字数过多';

  @override
  String word_count_error_detail(String field, int limit) {
    return '「$field」已超过 $limit 字，请删减后再储存。';
  }

  @override
  String get content_missing => '内容缺失';

  @override
  String get content_missing_personality => '请填写「详细个性」！请至少写 10 个字。';

  @override
  String get content_missing_bg => '「角色简介」太短了！请至少写 20 个字，交代一下背景。';

  @override
  String get content_missing_tone => '请设定「语气与习惯」，不然容易OOC！';

  @override
  String get user_not_found => '错误：找不到使用者';

  @override
  String char_saved_success(String name, String action) {
    return '角色 \"$name\" 已$action！';
  }

  @override
  String save_error_detail(String error) {
    return '储存失败：$error';
  }

  @override
  String get easter_egg_add_title => '新增隐藏彩蛋';

  @override
  String get easter_egg_edit_title => '编辑彩蛋';

  @override
  String get keyword_label => '触发关键字 (必填)';

  @override
  String get keyword_hint => '例如：去游乐园、草莓蛋糕';

  @override
  String get egg_title_label => '彩蛋标题 (给玩家看)';

  @override
  String get egg_title_hint => '例如：周末的约会';

  @override
  String get egg_teaser_label => '简短预告 (给玩家看)';

  @override
  String get egg_teaser_hint => '描述即将发生的事情开头...';

  @override
  String get egg_scene_label => '强制场景切换 (选填)';

  @override
  String get egg_scene_hint => '例如：游乐园、鬼屋';

  @override
  String get egg_prompt_label => '剧本指令';

  @override
  String get egg_prompt_hint => '如何演出这段剧情。\n(System:场景切换到游乐园，角色看着(玩家名字)笑了...)';

  @override
  String get confirm_button => '确认';

  @override
  String get keyword_empty_error => '关键字不能为空';

  @override
  String get voice_custom_title => '订制专属声线';

  @override
  String get voice_custom_hint => '例如：低沉霸总、温柔奶狗...';

  @override
  String get voice_generate_start => '开始生成';

  @override
  String get voice_bind_first => '请先选择并「绑定」一个专属声音喔！';

  @override
  String get voice_test_failed => '试听失败：请先点击「就决定是你了！」正式绑定声音后再微调喔！';

  @override
  String voice_name_default(String name) {
    return '$name 的专属声线';
  }

  @override
  String get voice_description_default => '这是「恋恋拾光」中为专属角色打造的独一无二声线，由玩家亲自挑选生成。';

  @override
  String get voice_bind_failed => '绑定声音失败，请检查 API 额度或网络状态';

  @override
  String voice_bind_success(String name) {
    return '\"$name\" 的灵魂声线已正式绑定！';
  }

  @override
  String get voice_bind_success_draft => '声线绑定成功！现在可以拉动滑杆测试情绪啰！';

  @override
  String sync_failed(String error) {
    return '同步失败，请检查网络：$error';
  }

  @override
  String edit_character_title(String name) {
    return '编辑 $name';
  }

  @override
  String get test_mode_tooltip => '测试 ';

  @override
  String get test_mode_notice => '测试模式将依照各模式原价扣点，且不计入正式回忆喔！';

  @override
  String get delete_character_tooltip => '删除角色';

  @override
  String get tab_basic_story => '基本与剧情';

  @override
  String get tab_voice => '专属语音';

  @override
  String get tab_relationship => '社交关系';

  @override
  String get save_changes_button => '储存变更';

  @override
  String get section_basic_info => '基础资料';

  @override
  String get hint_occupation => '支援多重身分，请用斜线或逗号分隔 (例如：学生/骇客)';

  @override
  String get hint_appearance => '例如：银色长发，琥珀色眼睛，总是穿着白袍...';

  @override
  String get section_story_identity => '剧情与你的身分';

  @override
  String get story_identity_desc => '定义故事开场与「你」在这个存档里的特殊设定';

  @override
  String get advanced_writing_tips_title => '进阶写作技巧：\n';

  @override
  String get advanced_writing_tips_1 => '在故事或台词中输入 ';

  @override
  String get advanced_writing_tips_2 => '(玩家名字)';

  @override
  String get advanced_writing_tips_3 => '，系统在游玩时会自动替换成玩家的真实昵称喔！\n';

  @override
  String get advanced_writing_tips_4 => '范例：「';

  @override
  String get advanced_writing_tips_5 => '(玩家名字)';

  @override
  String get advanced_writing_tips_6 => '，妳怎么这么晚才来？」';

  @override
  String get background_label => '角色背景与世界观 ';

  @override
  String get background_hint =>
      '描述他的过去、所处的世界观（如：现代都市、ABO、末世）。例如：这是一个丧尸横行的世界，他是保护你的特种兵...';

  @override
  String get story_summary_label => '一句话故事简介 ';

  @override
  String get story_initial_label => '初始相遇故事 ';

  @override
  String get story_initial_hint => '例如：妳推开门，看见他坐在窗边。他转过头说：「(玩家名字)，过来。」...';

  @override
  String get first_line_label => '角色的第一句话';

  @override
  String get first_line_hint => '例如：(玩家名字)，妳终于来了。';

  @override
  String get section_personality_evo => '个性与好感度演变';

  @override
  String get detailed_personality_label => '详细个性 ';

  @override
  String get detailed_personality_hint => '描述他的核心性格。例如：傲娇，嘴硬心软。对外人冷漠，只对玩家展露笑容。';

  @override
  String get affection_evo_desc => 'AI 将根据以下设定判断何时增加好感度：';

  @override
  String get stage_1_label => '阶段一：陌生/警戒 (Lv1)';

  @override
  String get stage_1_hint => '刚认识时的反应。触发好感条件(例如:礼貌、不探听隐私)。';

  @override
  String get stage_2_label => '阶段二：熟悉/朋友 (Lv2)';

  @override
  String get stage_2_hint => '熟了之后的变化。触发好感条件(例如:分享甜食、聊猫的话题)。';

  @override
  String get stage_3_label => '阶段三：亲密/恋人 (Lv3)';

  @override
  String get stage_3_hint => '完全沦陷后的反应。会吃醋?还是会生闷气?';

  @override
  String get social_interaction_label => '社交与环境互动';

  @override
  String get social_interaction_hint => '例如:如何对待路人？遇到讨厌的东西(雷点)会怎么炸毛？';

  @override
  String get section_habits => '喜好与习惯';

  @override
  String get tone_hint_detail => '必填。例如：说话简短，喜欢反问。口头禅是「笨蛋」。禁止使用翻译腔。';

  @override
  String get dialogue_example_hint => '玩家：我好累。\n角色：(摸头) 乖，快去休息。';

  @override
  String get section_easter_eggs => '隐藏彩蛋与特殊剧情';

  @override
  String get no_easter_eggs => '尚未设定彩蛋，点击下方按钮新增';

  @override
  String get no_scene_change => '不切换场景';

  @override
  String get add_easter_egg_button => '新增隐藏彩蛋';

  @override
  String get other_extra_info => '其他补充资讯';

  @override
  String get visibility_label => '角色可见度';

  @override
  String get visibility_public => '公开';

  @override
  String get visibility_private => '私人';

  @override
  String get section_voice_gen => '他专属声线生成';

  @override
  String get voice_gen_desc =>
      '输入提示词，让他有全世界独一无二的专属声音！\n（ 贴心提醒：生成后若不满意，随时都能重新订制喔！）';

  @override
  String get voice_generating_status => '正在调配声线中...';

  @override
  String get voice_select_prompt => '帮你捏好了三种声线，请挑选：';

  @override
  String voice_sample_name(int index) {
    return '声线样本 $index';
  }

  @override
  String get voice_sample_desc => '点击卡片选择，点击右侧试听';

  @override
  String get voice_preparing => '声音还在准备中...';

  @override
  String get voice_retry => '放弃并重试';

  @override
  String get voice_confirm_selection => '就决定是你了！';

  @override
  String get voice_bind_success_banner => '已成功绑定专属声音！';

  @override
  String get voice_remake => '重制声線';

  @override
  String get voice_btn_generating => '正在生成中，请稍候...';

  @override
  String get voice_btn_generate => '输入提示词，生成专属声音';

  @override
  String get voice_advanced_tuning => '进阶：微调说话情绪 ';

  @override
  String get voice_stability_low => '野性/气音';

  @override
  String voice_stability_value(String value) {
    return '理智度: $value';
  }

  @override
  String get voice_stability_high => '平稳/冷静';

  @override
  String get voice_style_low => '冷淡/压抑';

  @override
  String voice_style_value(String value) {
    return '戏剧表现: $value';
  }

  @override
  String get voice_style_high => '浮夸/深情';

  @override
  String get voice_test_btn_testing => '正在套用情绪...';

  @override
  String get voice_test_btn => '试听目前情绪';

  @override
  String get section_social_circle => '他的社交圈';

  @override
  String get social_circle_desc =>
      '设定他对其他角色的看法。当玩家在聊天中提到对方时，他就会根据这里的设定做出反应（例如：吃醋、生气）。';

  @override
  String get social_no_drama => '目前还没有与其他男神的过节...';

  @override
  String social_target(String name) {
    return '对象：$name';
  }

  @override
  String social_attitude(String attitude) {
    return '看法：$attitude';
  }

  @override
  String social_edit_title(String name) {
    return '编辑对 $name 的看法';
  }

  @override
  String get social_attitude_label => '他的看法 / 态度';

  @override
  String get social_attitude_hint => '例如：觉得对方很啰嗦，但其实很依赖他...';

  @override
  String get social_save_changes => '储存修改';

  @override
  String get social_add_title => '新增角色关系';

  @override
  String get social_select_target => '选择对象';

  @override
  String get social_thoughts_label => '他对这个人的看法...';

  @override
  String get social_thoughts_hint => '例如：那钢琴家太吵了...';

  @override
  String get social_add_confirm => '确认新增';

  @override
  String get gallery_load_failed => '图片载入失败\n请确认网络正常。';

  @override
  String gallery_affection_req(int level) {
    return '好感 $level';
  }

  @override
  String get gallery_upload_limit => '最多只能上传10张图片';

  @override
  String get gallery_photo_setup => '设定照片解锁条件';

  @override
  String get gallery_photo_desc_label => '这张照片是什么？';

  @override
  String get gallery_photo_desc_hint => '例如：睡衣照、约会照';

  @override
  String get gallery_photo_req_label => '需要多少好感度解锁？';

  @override
  String get gallery_photo_req_hint => '输入数字，0代表免费';

  @override
  String get gallery_cancel_upload => '取消上传';

  @override
  String get gallery_confirm_add => '确认新增';

  @override
  String get default_photo_desc => '专属照片';

  @override
  String get draft_photo_desc => '草稿照片';

  @override
  String get loading_text => '读取中...';

  @override
  String get default_unnamed_character => '未命名角色';

  @override
  String elevenlabs_error(String code) {
    return 'ElevenLabs 错误：$code';
  }

  @override
  String get voice_sample_script =>
      '（清了清嗓子）你好。这是一段专属于我的声音测试。在接下来的日子里，我会在这里陪着你。不管是开心的时候，还是难过的时候，你都可以跟我分享。这样说话的节奏和音色，你听起来还习惯吗？如果觉得不错的话，我们就把这个声音定下来，做为我以后和你聊天的专属声线吧。期待我们未来的每一天。';

  @override
  String get voice_test_script => '你到底知不知道，每次看着你的时候，我心里在想些什么？……真是拿你没办法。';

  @override
  String get field_background => '角色简介';

  @override
  String get field_tone => '语气与习惯';

  @override
  String get field_initial_story => '初始故事';

  @override
  String get update_action => '更新';

  @override
  String get default_new_player => '新玩家';

  @override
  String get translating_status => '翻译中...';

  @override
  String get translate_profile_btn => '翻译档案内容';

  @override
  String translate_failed(String error) {
    return '翻译失败: $error';
  }

  @override
  String get like_own_char_warning => '不能给自创的角色点赞哦！';

  @override
  String get like_success_msg => '已送出喜欢！创作者会很开心的';

  @override
  String get unlike_success_msg => '已收回喜欢';

  @override
  String get like_label => '喜欢';

  @override
  String get dislike_label => '不喜欢';

  @override
  String get block_char => '封锁此角色';

  @override
  String get char_blocked_msg => '已封锁此角色。';

  @override
  String get dislike_dialog_title => '不太喜欢这个角色？';

  @override
  String get dislike_dialog_subtitle => '请偷偷告诉我们原因，官方会进行审核与把关：';

  @override
  String get dislike_hint => '设定太无聊、图片不适合...';

  @override
  String get dislike_thanks => '感谢您的反馈！官方已收到您的悄悄话。';

  @override
  String get dislike_submit => '悄悄送出';

  @override
  String get report_title => '检举留言';

  @override
  String get report_subtitle => '请选择检举原因：\n检举后我们将尽快审核内容。';

  @override
  String get report_opt_1 => '色情或血腥暴力内容';

  @override
  String get report_opt_2 => '诋毁、侮辱或攻击角色';

  @override
  String get report_opt_3 => '仇恨言论或人身攻击';

  @override
  String get report_opt_4 => '垃圾讯息或广告诈骗';

  @override
  String get report_opt_5 => '其他不当内容';

  @override
  String get report_confirm => '确定检举';

  @override
  String get report_success => '检举成功，已收到通知！将尽快审核内容';

  @override
  String get report_failed => '检举失败，请检查网络连接。';

  @override
  String get lore_delete_title => '警告：消除记忆';

  @override
  String get lore_delete_content => '这段记忆一旦删除就彻底消失啰，确定要狠心抹除它吗？';

  @override
  String get lore_delete_cancel => '手滑了';

  @override
  String get lore_delete_confirm => '确定抹除';

  @override
  String get lore_delete_success => '记忆碎片已彻底消除。';

  @override
  String get lore_add_title => '撰写新记忆';

  @override
  String get lore_edit_title => '编辑记忆碎片';

  @override
  String get lore_title_label => '记忆标题';

  @override
  String get lore_title_hint => '例如：第一次相遇的雨天';

  @override
  String get lore_teaser_label => '摘要 / 引言';

  @override
  String get lore_teaser_hint => '显示在卡片上的简短描述...';

  @override
  String get lore_content_label => '完整记忆内容';

  @override
  String get lore_content_hint => '写下这段详细的故事或设定...';

  @override
  String get lore_lock_label => ' 封印这段记忆';

  @override
  String get lore_lock_desc => '勾选后，只有创作者自己看得到，玩家无法观看';

  @override
  String get lore_empty_error => '标题和内容不能是空的喔！';

  @override
  String get lore_add_success => '新记忆已成功封存！';

  @override
  String get lore_publish => '发布记忆';

  @override
  String get lore_save_edit => '储存修改';

  @override
  String lore_write_first(Object pronoun) {
    return '快来为$pronoun写下第一段过往吧！';
  }

  @override
  String lore_waiting(Object pronoun) {
    return '期待与$pronoun的故事...';
  }

  @override
  String get lore_sealed_msg => '这段记忆已被封印，目前无法查看。';

  @override
  String get lore_not_open_msg => '这段记忆尚未对外开放喔...';

  @override
  String get lore_unnamed => '未命名碎片';

  @override
  String get lore_add_btn_limit => '撰写新的记忆碎片 (上限 10 则)';

  @override
  String get lore_collapse => '收起信件';

  @override
  String get echo_delete_title => '删除留言';

  @override
  String get echo_delete_content => '确定要删除这条时空回音吗？\n删除后就再也找不回来啰！';

  @override
  String get echo_keep => '保留';

  @override
  String get echo_clear_success => '时空回音已清除';

  @override
  String get echo_energy_full_title => '宇宙能量已达上限';

  @override
  String get echo_energy_full_content =>
      '妳的时空能量已达上限 (最多 3 条)，请先删除妳旧的时空经历，才能开启新的宇宙记录喔！';

  @override
  String get echo_write_title => '留下妳的时空回音';

  @override
  String get echo_write_subtitle => '写下妳在这里的经历或心动语录吧！';

  @override
  String get echo_hint => '「就算世界末日，我也回优先确保妳的呼吸...」';

  @override
  String get echo_theme_label => '选择便签贴边框：';

  @override
  String get theme_butterfly => '蝴蝶';

  @override
  String get theme_sprout => '小草';

  @override
  String get theme_star => '星空';

  @override
  String get theme_planet => '星球';

  @override
  String get echo_publish_btn => '发布时空记录';

  @override
  String get echo_wall_title => '时空回音墙';

  @override
  String get echo_leave_memory => '留下经历';

  @override
  String get echo_empty_msg => '还没有时空旅人留下记录...\n妳要成为第一个吗？';

  @override
  String get creator_label => '创作者';

  @override
  String get follow_btn => '关注';

  @override
  String get followed_btn => '已关注';

  @override
  String get follow_own_warning => '创作者不能关注自己哦！';

  @override
  String follow_success_msg(String playerName, String creatorName) {
    return '$playerName 关注了 $creatorName！';
  }

  @override
  String get mailbox_follow_title => '获得新的守护者';

  @override
  String mailbox_follow_body(String playerName) {
    return '$playerName 刚刚关注了妳！';
  }

  @override
  String get tab_private_profile => '私密档案';

  @override
  String get tab_memory_fragments => '记忆碎片';

  @override
  String get tab_time_echoes => '时空回音';

  @override
  String get chat_free_btn => '闲聊(免费)';

  @override
  String get start_story_btn => '开始剧情';

  @override
  String get default_chat_initial => '找我有事吗？';

  @override
  String get gallery_title => '专属通话背景';

  @override
  String gallery_current_affection(String value) {
    return '目前好感度: $value';
  }

  @override
  String get gallery_empty => '相册里还没有照片喔';

  @override
  String gallery_unlocked_msg(String desc) {
    return '已将背景设为「$desc」！';
  }

  @override
  String gallery_lock_msg(String value) {
    return '好感度达到 $value 即可解锁喔！';
  }

  @override
  String get gallery_reset_bg => '已恢复默认通话背景';

  @override
  String get background_story_title => '初始相遇故事';

  @override
  String get background_story_empty => '这个角色很神秘，还没有初始相遇故事...';

  @override
  String followed_creator_msg(String creatorName) {
    return '已关注 $creatorName';
  }

  @override
  String get mailbox_title => '专属信箱';

  @override
  String get mailbox_empty => '信箱空空的，快去发布动态吸引他吧！';

  @override
  String get new_notification => '新通知';

  @override
  String get default_he => '他';

  @override
  String affection_upgrade_title(String charName) {
    return '$charName 对妳的好感度提升了！';
  }

  @override
  String get flower_reward => '获得 5 点花花';

  @override
  String get affection_quote_lv5 =>
      '「没想到...妳对我来说，已经变得这么重要了。重要到...我无法想象没有妳的世界。」';

  @override
  String get affection_quote_lv4 => '「这辈子最幸运的事，大概就是在那天，回头看见了妳。」';

  @override
  String get affection_quote_lv3 => '「最近...我发现自己发呆的时间变多了，而且脑袋里全都是妳。」';

  @override
  String get affection_quote_lv2 => '「既然是妳的邀约，那我稍微空出点时间，也不是不行。」';

  @override
  String get affection_quote_lv1 => '「最近常看到妳，感觉...并不讨厌这种见面的频率。」';

  @override
  String get affection_quote_lv0 => '「原来妳也在这里，這算是一种奇妙的缘分吗？」';

  @override
  String get lore_edit_success => '记忆碎片已成功更新！';

  @override
  String get delete_failed_network => '删除失败，请检查网络或权限。';

  @override
  String get ai_chat_language => '简体中文';

  @override
  String get ai_chat_language_code => 'zh-CN';

  @override
  String get chat_home_title => '消息';

  @override
  String get call_memory_tooltip => '通话回忆';

  @override
  String get login_to_view_chat => '请先登录以查看聊天记录';

  @override
  String load_chat_failed(String error) {
    return '读取聊天列表失败: $error';
  }

  @override
  String get chat_list_empty => '聊天室空空的...';

  @override
  String get go_to_encounter => '去“邂逅”找个人聊聊吧！';

  @override
  String confirm_delete_chat(String charName) {
    return '确定要删除与 $charName 的对话吗？';
  }

  @override
  String affection_score_short(String score) {
    return '好感 $score';
  }

  @override
  String get character_not_found => '无法读取角色资料，该角色可能已被删除。';

  @override
  String get preparing_chat_room => '正在为您准备专属聊天室...';

  @override
  String get rename_chat_title => '为这段记忆命名';

  @override
  String get rename_chat_hint => '例如：(程聿)改成(离婚倒数中)';

  @override
  String get save_tag_btn => '储存标签';

  @override
  String get room_name_updated => '房间名称已更新！';

  @override
  String update_failed(String error) {
    return '更新失败: $error';
  }

  @override
  String get chat_mode_daily => '日常';

  @override
  String get chat_mode_story => '剧情';

  @override
  String get chat_mode_immersive => '沉浸';

  @override
  String get chat_mode_gemini => '闲聊';

  @override
  String get lang_zh => '繁體中文';

  @override
  String get lang_ja => '日本語';

  @override
  String get lang_ko => '한국어';

  @override
  String get lang_en => 'English';

  @override
  String get lang_vi => 'Tiếng Việt';

  @override
  String get chat_load_char_failed => '找不到角色资料，请返回重试或检查网络。';

  @override
  String get chat_jump_success => '已跳转至该段回忆';

  @override
  String get chat_create_room_failed => '连线似乎有点不稳，建立聊天室失败，请再试一次。';

  @override
  String get chat_secret_file_title => '机密档案';

  @override
  String get chat_secret_file_desc => '该角色的灵魂档案已被封存或转为私人权限，暂时无法查看详细资料。';

  @override
  String get chat_understood => '了解';

  @override
  String chat_egg_unlocked(String title) {
    return '获得新回忆：$title';
  }

  @override
  String get chat_egg_saved => '已自动收录至专属背包';

  @override
  String get chat_points_not_enough_title => '花花不足';

  @override
  String get chat_points_not_enough_desc => '你的花朵不够了！请先前往商店补充。';

  @override
  String chat_call_confirm_title(String name) {
    return '要打给 $name 吗？';
  }

  @override
  String get chat_call_rule_1 => '每次通话都会扣除 20 点花花';

  @override
  String get chat_call_rule_2 => '通话时间为一分钟，若不方便说话可以透过文字传达';

  @override
  String get chat_call_rule_3 => '建议佩戴耳机，更能听清楚他的声音';

  @override
  String get chat_call_btn_cancel => '先不要';

  @override
  String get chat_call_pref_title => '设定您的通话偏好';

  @override
  String get chat_call_lang_select => '选择通话语言';

  @override
  String get chat_call_save_memory => '保存本次通话回忆';

  @override
  String get chat_call_save_memory_desc => '通话结束后可重复回听';

  @override
  String get chat_call_btn_start => '开始通话';

  @override
  String chat_points_shortage(String points) {
    return '花花点数不够喔！目前有 $points 点';
  }

  @override
  String get chat_room_not_ready => '聊天室尚未准备好，请重新进入。';

  @override
  String get chat_stop_generating_msg => '已停止回复，点数并没有扣除';

  @override
  String get chat_heartbeat_up => '他心跳加速了...';

  @override
  String get chat_heartbeat_down => '他眼神变冷了...';

  @override
  String get chat_msg_copy => '复制内容';

  @override
  String get chat_msg_copied => '已复制到剪贴板！';

  @override
  String get chat_msg_report => '举报该对话框';

  @override
  String get chat_msg_suggest => '给建议';

  @override
  String get chat_report_title => '举报此对话';

  @override
  String get chat_report_lang => '出现外文';

  @override
  String get chat_report_inapp => '回复不恰当';

  @override
  String get chat_report_context => '上下文没有连接';

  @override
  String get chat_report_other => '其他原因';

  @override
  String get chat_report_hint => '请描述您遇到的问题...';

  @override
  String get chat_report_submit => '送出';

  @override
  String get chat_report_success => ' 举报已送出，我们会尽快调整';

  @override
  String get chat_suggest_title => '给予建议';

  @override
  String get chat_suggest_hint => '请写下您的宝贵意见...';

  @override
  String get chat_suggest_success => '感谢您的建议，我们会尽快处理';

  @override
  String get chat_del_warn => '讯息删除后将无法复原。';

  @override
  String get chat_reset_title => '重置记忆';

  @override
  String get chat_reset_desc =>
      '请选择重置的程度：\n\n1. 【仅对话】：清除对话纪录，但保留好感度。\n2. 【完全重置】：一切归零，像初次见面一样。';

  @override
  String get chat_reset_only_chat => '仅对话纪录';

  @override
  String get chat_reset_full => '完全重置';

  @override
  String get chat_reset_full_msg => '一切已回归最初，他不再记得妳了...';

  @override
  String get chat_reset_chat_msg => '对话已清空，但他对妳的爱意依然存在。';

  @override
  String get chat_edit_ai_hint => '编辑他的回复...';

  @override
  String get chat_edit_user_hint => '请输入新的内容...';

  @override
  String chat_no_voice_msg(String name) {
    return '目前还没有 $name 的声音...';
  }

  @override
  String get chat_poke_btn => '戳一下';

  @override
  String get chat_poke_success => '已帮妳戳戳创作者啰！请期待他的声音上线～';

  @override
  String chat_gift_points_needed(String cost) {
    return '花花点数不够喔！需要 $cost 点';
  }

  @override
  String get chat_levelup_soulmate => '命定之人';

  @override
  String get chat_levelup_normal => '关系晋升！';

  @override
  String get chat_levelup_btn_soulmate => '刻入灵魂';

  @override
  String get chat_levelup_btn_normal => '心动收下';

  @override
  String get chat_loc_title => '传送虚拟定位';

  @override
  String get chat_loc_custom_btn => '发送自订定位';

  @override
  String get chat_loc_hint => '输入其他地点... (例如：在你心里)';

  @override
  String get chat_loc_1 => '在你家楼下';

  @override
  String get chat_loc_2 => '在学校';

  @override
  String get chat_loc_3 => '在刚才路过的咖啡厅';

  @override
  String get chat_loc_4 => '在便利商店';

  @override
  String get chat_interact_title => '想对他做什么呢？';

  @override
  String get chat_interact_action => '戳一戳与小动作';

  @override
  String get chat_interact_gift => '送他小礼物 (消耗花花 )';

  @override
  String get chat_action_poke => '戳戳脸颊';

  @override
  String get chat_action_hug => '讨抱抱';

  @override
  String get chat_action_hand => '偷偷牵手';

  @override
  String get chat_dice_btn => '掷骰子';

  @override
  String get chat_loading_failed => '读取回忆失败，请返回重试。';

  @override
  String get chat_test_mode_msg => '测试模式已开启，随便聊聊吧！(对话不会存档喔)';

  @override
  String get chat_empty_msg => '与他开始一段心动的旅程吧!';

  @override
  String get chat_ai_typing => '对方正在回复...';

  @override
  String get chat_input_hint_default => '想对他说什么...';

  @override
  String get chat_typing_indicator => '正在输入中...';

  @override
  String get chat_menu_search => '搜索对话';

  @override
  String get chat_menu_gallery => '专属回忆与背景';

  @override
  String get chat_menu_aboutme => '与我相关';

  @override
  String get chat_menu_memo => '给他的备忘录';

  @override
  String get chat_menu_period => '生理期追踪';

  @override
  String get chat_menu_reset => '重置记忆';

  @override
  String get chat_search_hint => '想回味哪一段甜蜜对话呢？';

  @override
  String get chat_search_empty => '找不到这段回忆喔';

  @override
  String get chat_search_you => '妳说的';

  @override
  String get chat_search_him => '他说的';

  @override
  String get chat_tool_backpack => '背包';

  @override
  String get chat_tool_story => '剧情摘要';

  @override
  String get chat_tool_photo => '照片';

  @override
  String get chat_tool_record => '录音';

  @override
  String get chat_tool_profile => '拾光档案';

  @override
  String get chat_tool_interact => '互动玩法';

  @override
  String get chat_record_recording => '录音中...';

  @override
  String get chat_record_start => '点击麦克风开始录音';

  @override
  String get chat_record_done => '录音完成';

  @override
  String get chat_mode_daily_desc => '轻松愉快的日常闲聊，就像朋友一样！';

  @override
  String get chat_mode_story_desc => '小说般的剧情推进。';

  @override
  String get chat_mode_immersive_desc => '极致的感官体验，无拘无束的深层互动。';

  @override
  String get chat_switch_mode_title => '切换聊天模式';

  @override
  String get chat_voice_call => '语音通话';

  @override
  String chat_sys_gift(String playerName, String giftName) {
    return '【系统事件】$playerName送出了一个【$giftName】。';
  }

  @override
  String get rel_title_soulmate => '灵魂伴侣/深爱';

  @override
  String get rel_title_lover => '热恋期/专属男友';

  @override
  String get rel_title_ambiguous => '暧昧期/互相试探';

  @override
  String get rel_title_friend => '普通朋友/好感萌芽';

  @override
  String get rel_title_acquaintance => '点头之交/稍微眼熟';

  @override
  String get rel_title_stranger => '陌生/初识';

  @override
  String get rel_title_tense => '关系紧张/心生厌烦';

  @override
  String get rel_title_avoiding => '形同陌路/刻意躲避';

  @override
  String get rel_title_hostile => '极度厌恶/冰冷敌意';

  @override
  String get rel_title_nemesis => '不共戴天/永不相见';

  @override
  String get rel_msg_soulmate => '「没想到...妳对我来说，已经变得这么重要了。重要到...我无法想象没有妳的世界。」';

  @override
  String get rel_msg_lover => '「这辈子最幸运的事，大概就是在那天，回头看见了妳。」';

  @override
  String get rel_msg_ambiguous => '「最近...我发现自己发呆的时间变多了，而且脑袋里全都是妳。」';

  @override
  String get rel_msg_friend => '「既然是妳的邀约，那我稍微空出点时间，也不是不行。」';

  @override
  String get rel_msg_acquaintance => '「最近常看到妳，感觉...并不讨厌这种见面的频率。」';

  @override
  String get rel_msg_stranger => '「原来妳也在这里，這算是一种奇妙的缘分吗？」';

  @override
  String chat_edit_char_count(String count) {
    return '$count 字';
  }

  @override
  String get chat_mysterious_player => '神秘玩家';

  @override
  String chat_poke_message(String playerName, String characterName) {
    return '玩家 $playerName 期待着听见 $characterName 的声音，快去生成吧！';
  }

  @override
  String get gift_heart => '爱心';

  @override
  String get gift_flower => '花花';

  @override
  String get gift_sun => '太阳';

  @override
  String get gift_confetti => '拉炮';

  @override
  String get gift_coffee => '咖啡';

  @override
  String get gift_cake => '蛋糕';

  @override
  String get chat_action_poke_prompt => '（玩家突然伸出手，调皮地戳了戳你的脸颊）';

  @override
  String get chat_action_hug_prompt => '（玩家委屈巴巴地张开双手，想要一个温暖的抱抱）';

  @override
  String get chat_action_hand_prompt => '（玩家在桌子底下，悄悄握住了你的手）';

  @override
  String get chat_menu_send_location => '发送虚拟定位';

  @override
  String get weekday_mon => '(一)';

  @override
  String get weekday_tue => '(二)';

  @override
  String get weekday_wed => '(三)';

  @override
  String get weekday_thu => '(四)';

  @override
  String get weekday_fri => '(五)';

  @override
  String get weekday_sat => '(六)';

  @override
  String get weekday_sun => '(日)';

  @override
  String chat_egg_unlocked_dynamic(String memoryName) {
    return '获得新回忆：$memoryName';
  }

  @override
  String get chat_egg_saved_his_backpack => '已自动收录至他的专属背包';

  @override
  String get chat_profile_updated_msg => '拾光档案已更新！他会记住妳的最新设定喔';

  @override
  String get comment_loading_author => '读取中...';

  @override
  String comment_post_failed(String error) {
    return '留言失败，请检查网络连接：$error';
  }

  @override
  String get comment_delete_confirm_desc => '您确定要永久删除这则留言吗？';

  @override
  String get comment_delete_failed => '删除失败，请检查网络连接';

  @override
  String get comment_identity_title => '选择留言身份';

  @override
  String get comment_identity_myself => '我本人';

  @override
  String get comment_report_title => '确认检举';

  @override
  String get comment_report_rules_title => '留言检举规范';

  @override
  String get comment_report_rules_desc =>
      '初犯：系统警告并记录一次违规。\n2⃣ 二犯：禁止留言 1 天。\n3⃣ 累犯：禁用检舉功能 14 天，并降低留言能见度。\n\n严重恶意者：\n禁止与角色互动 1 天，ID 将公告于公布栏 3 天（期间禁止更改 ID）。\n\n检举送出后，最终审核结果将通过【游戏内信箱】单独发送给您。\n请互相尊重，理性检举。';

  @override
  String get comment_report_understood => '我已了解';

  @override
  String get comment_report_confirm_desc => '您确定要检举这则留言吗？\n恶意检举可能会受到惩罚。';

  @override
  String get comment_report_submit_btn => '确定检举';

  @override
  String get comment_report_success => '感谢您的检举，我们会尽快核实！';

  @override
  String get comment_report_failed => '检举送出失败，请稍后再试。';

  @override
  String get comment_option_delete => '删除留言';

  @override
  String get comment_option_report => '检举留言';

  @override
  String comment_time_days_ago(String days) {
    return '$days天前';
  }

  @override
  String comment_time_hours_ago(String hours) {
    return '$hours小时前';
  }

  @override
  String comment_time_mins_ago(String mins) {
    return '$mins分钟前';
  }

  @override
  String get comment_time_just_now => '刚刚';

  @override
  String get comment_sheet_title => '留言';

  @override
  String get comment_empty_state => '还没有人留言，快来抢头香！';

  @override
  String get comment_reply_btn => '回复';

  @override
  String comment_replying_to(String name) {
    return '正在回复 @$name';
  }

  @override
  String comment_input_hint(String name) {
    return '以 $name 的身份留言...';
  }

  @override
  String char_story_expect(String pronoun) {
    return '期待与$pronoun的故事...';
  }

  @override
  String get common_update_failed => '更新失败，请检查网络';

  @override
  String get char_edit_fragment => '编辑碎片';

  @override
  String char_dislikes(String dislikes) {
    return '讨厌：$dislikes';
  }

  @override
  String char_likes(String likes) {
    return '喜欢：$likes';
  }

  @override
  String char_age_occupation(String age, String job) {
    return '$age岁 | $job';
  }

  @override
  String get common_got_it => '我知道了';

  @override
  String get common_add_failed => '添加失败，请检查网络';

  @override
  String common_delete_failed_with_err(String error) {
    return '删除失败，请检查网络状态：$error';
  }

  @override
  String get char_exclusive_guardian => '专属守护';

  @override
  String mailbox_like_body(String playerName, String charName) {
    return '$playerName 喜欢了 $charName！';
  }

  @override
  String chat_translation_prefix(String content) {
    return '【译】$content (这是翻译后的感性内容)';
  }

  @override
  String get player_default_nickname => '旅人';

  @override
  String get moment_create_title => '发布新动态';

  @override
  String get moment_create_post_btn => '发布';

  @override
  String get moment_create_hint => '分享新鲜事...';

  @override
  String get moment_create_error_empty => '文字和图片至少需要一项喔！';

  @override
  String get moment_create_error_failed => '发布失败，请稍后再试';

  @override
  String get moment_create_visibility_public => '公开 (所有人可见)';

  @override
  String get moment_create_visibility_private => '私密 (仅好友可见)';

  @override
  String chat_player_sent_location(String location) {
    return '(玩家发送了定位：$location)';
  }

  @override
  String get chat_you => '妳';

  @override
  String get chat_opponent => '对手';

  @override
  String chat_dice_duel_result(String name) {
    return '【系统事件】与$name掷骰子对决！结果出来了...';
  }

  @override
  String get chat_loading_status => '正在读取中...';

  @override
  String chat_error_load_msg(String error) {
    return '读取消息失败: $error';
  }

  @override
  String get chat_voice_msg_label => '语音消息';

  @override
  String chat_special_story_trigger(String title) {
    return '【开启特殊剧情：$title】';
  }

  @override
  String common_edit_failed(String error) {
    return '编辑失败: $error';
  }

  @override
  String common_reset_failed(String error) {
    return '重置失败: $error';
  }

  @override
  String get chat_default_greeting => '你好...';

  @override
  String get chat_memory_cleared => '记忆已彻底清空';

  @override
  String get chat_history_reset => '对话已重置';

  @override
  String chat_profile_full(String name, String identity, String birthday,
      String height, String appearance, String job, String intro) {
    return '【 专属拾光档案 - $name 】\n━━━━━━━━━━━━━━━━━━\n姓名：$identity\n生日：$birthday\n身高：$height\n外貌：$appearance\n职业：$job\n\n【 关于她的灵魂碎片 】\n$intro\n━━━━━━━━━━━━━━━━━━';
  }

  @override
  String chat_profile_locked(String nickname, String birthday) {
    return '【 专属拾光档案 】\n━━━━━━━━━━━━━━━━━━\n姓名：$nickname\n生日：$birthday\n\n其他人设资料尚未解锁...\n(填写完整档案，让他在平行时空更了解妳吧！)\n━━━━━━━━━━━━━━━━━━';
  }

  @override
  String get profile_unnamed_file => '未命名档案';

  @override
  String get chat_default_player_name => '玩家';

  @override
  String get error_system_confusion => '系统出现小混乱，请再试一次。';

  @override
  String get error_msg_send_failed => '消息发送失败，请再试一次。';

  @override
  String get error_system_busy => '系统繁忙，请稍后再试。';

  @override
  String get error_network_unavailable => '目前暂时无法连线，请重试。';

  @override
  String chat_call_ended(String name, String time) {
    return '通话结束，与 $name 通话了 $time';
  }

  @override
  String chat_exclusive_story(String title) {
    return '专属剧情：$title';
  }

  @override
  String chat_teaser_exclusive(String name) {
    return '这是一段专属于妳和 $name 的隐藏回忆...';
  }

  @override
  String chat_teaser_keyword(String keyword) {
    return '一段关于「$keyword」的专属回忆已悄悄解锁...';
  }

  @override
  String chat_hidden_event_trigger(String title, String scene) {
    return '【隐藏事件触发：$title】\n$scene';
  }

  @override
  String get chat_first_line_fallback => '……（他静静地看着妳，似乎在等妳先开口）';

  @override
  String get chat_new_room_created => '新的聊天室已建立';

  @override
  String portfolio_title(String nickname) {
    return '$nickname的作品集';
  }

  @override
  String get enter_secret_studio => '进入我的秘密工作室';

  @override
  String get no_public_character_mine => '你还没有发布任何公开角色喔！\n快去工作室创作吧';

  @override
  String get no_public_character_other => '这位创作者还没有发布角色喔...';

  @override
  String get delete_draft_title => '删除草稿';

  @override
  String get confirm_delete_draft_msg => '确定要删除这个未完成的角色吗？\n(删除后无法复原喔)';

  @override
  String get draft_cleared_success => '草稿已清理完毕';

  @override
  String get login_required_for_studio => '请先登录才能进入工作室喔！';

  @override
  String get my_secret_studio_title => '我的秘密工作室';

  @override
  String get create_new_character_btn => '创造新角色';

  @override
  String get unnamed_draft => '未命名草稿';

  @override
  String get click_to_edit_story => '点击继续编辑他的故事...';

  @override
  String get label_draft => '草稿';

  @override
  String get studio_empty_title => '工作室目前空空如也';

  @override
  String get studio_empty_subtitle => '点击右下角，开始创造妳的第一个角色吧！';

  @override
  String get common_no_changes => '没有任何变更';

  @override
  String get moment_updated_success => '动态已更新！';

  @override
  String common_save_failed(String error) {
    return '保存失败: $error';
  }

  @override
  String get moment_edit_title => '编辑动态';

  @override
  String get action_change_image => '更换图片';

  @override
  String get action_remove_image => '移除图片';

  @override
  String get moment_delete_confirm_title => '确定要删除这则动态吗？';

  @override
  String get moment_delete_confirm_content => '删除后，这段朋友圈的回忆就会消失喔！';

  @override
  String get action_confirm_delete => '确定删除';

  @override
  String get friend_unknown => '某位朋友';

  @override
  String moment_like_yours(String nickname) {
    return '$nickname觉得妳的动态很赞喔！';
  }

  @override
  String moment_like_others(String nickname, String authorName) {
    return '$nickname觉得$authorName很有魅力，点了个赞！';
  }

  @override
  String get moment_like_success => '已传递妳的心动！';

  @override
  String get moment_notification_new_like => '新点赞！';

  @override
  String moment_mention_mail_body(String nickname, String name) {
    return '$nickname 在动态中提到了 @$name 喔！';
  }

  @override
  String get moment_detail_title => '动态详情';

  @override
  String get moment_not_found => '这篇动态好像不见了...';

  @override
  String get moment_comment_title => '朋友圈留言';

  @override
  String get moment_comment_empty => '还没有人留言，快来抢沙发！';

  @override
  String moment_replying_to(String name) {
    return '正在回复 @$name';
  }

  @override
  String moment_reply_hint(String name) {
    return '回复 @$name...';
  }

  @override
  String get moment_leave_comment_hint => '留下妳的回应...';

  @override
  String get moment_delete_permanent_confirm => '这则动态将被永久删除，确定吗？';

  @override
  String get moment_action_delete => '删除动态';

  @override
  String get moment_action_report => '举报此动态';

  @override
  String get moment_action_share => '分享这则动态';

  @override
  String get moment_forward_hint => '转发这篇动态给角色...';

  @override
  String moment_reply_private(String name) {
    return '私信回复 $name';
  }

  @override
  String moment_go_to_chat_msg(String name) {
    return '带着动态去找 $name 聊天囉！';
  }

  @override
  String get moment_share_to_apps => '分享到其他应用程序';

  @override
  String moment_likes_label(String count) {
    return '$count 片叶子';
  }

  @override
  String moment_external_share_content(
      String appName, String author, String content, String appLink) {
    return '【$appName】快来看 $author 的动态：$content\n\n立即下载，开启妳的专属时光：$appLink';
  }

  @override
  String get moment_forward_title => '转发给正在聊天的角色';

  @override
  String get moment_forward_empty_state => '你目前还没有开始聊天的角色喔！\n先去大厅找找心仪的他吧';

  @override
  String moment_forward_template(String author, String content) {
    return '【转发了一则动态】\n作者：$author\n内容：$content';
  }

  @override
  String moment_forward_success(String name) {
    return '已悄悄分享给 $name 啰！';
  }

  @override
  String get action_send => '发送';

  @override
  String get memo_delete_confirm => '您确定要删除这則备忘录吗？此操作无法复原。';

  @override
  String get memo_add_title => '新增备忘录';

  @override
  String get memo_edit_title => '编辑备忘录';

  @override
  String memo_hint_text(String name) {
    return '想记下关于 $name 的什么呢？';
  }

  @override
  String get memo_label_reminder_date => '提醒日期:';

  @override
  String get memo_action_save => '储存备忘';

  @override
  String get memo_error_empty_content => '内容不能空白喔！';

  @override
  String memo_list_title(String name) {
    return '与 $name 的备忘录';
  }

  @override
  String get memo_empty_state => '还没有任何备忘录喔！\n点击右上角新增一个吧！';

  @override
  String memo_reminder_date_display(String date) {
    return '提醒日：$date';
  }

  @override
  String get daily_gift_title => '时光每日赠礼';

  @override
  String daily_login_welcome(String appName, String amount) {
    return '欢迎回到《$appName》！\n今日签到可领取 $amount 点花语点数。';
  }

  @override
  String get title_daily_check_in => '每日签到';

  @override
  String success_claim_reward(String amount) {
    return '成功领取 $amount 点花语！';
  }

  @override
  String get error_claim_failed => '领取失败，请检查网络后重试。';

  @override
  String get action_claim_now => '立即领取';

  @override
  String get common_or => '或';

  @override
  String get title_language_settings => '语言设置';

  @override
  String get app_name => '恋恋拾光';

  @override
  String get login_slogan => '开启妳的专属时光';

  @override
  String get login_with_google => '使用 Google 登录';

  @override
  String get login_with_apple => '通过 Apple 登录';

  @override
  String get login_with_facebook => '使用 Facebook 登录';

  @override
  String get login_with_email => '使用恋恋账号登录 (Email)';

  @override
  String get title_contact_us_heading => '我们非常重视您的建议！';

  @override
  String get desc_contact_us_body => '请在这里写下您的想法，帮助我们把游戏变得更好。';

  @override
  String get error_feedback_empty => '建议内容不能为空喔！';

  @override
  String get email_subject_feedback => '恋恋拾光 - 玩家反馈建议';

  @override
  String get msg_email_app_not_found_copied => '无法自动开启邮件，已为您复制官方邮箱！';

  @override
  String get title_contact_us => '联络我们';

  @override
  String get desc_contact_us => '我们非常重视您的建议！\n请在这里写下您的想法，帮助我们把游戏变得更好。';

  @override
  String get hint_enter_feedback => '请在此输入您的建议...';

  @override
  String get action_send_via_email => '通过 Email 传送';

  @override
  String get error_email_password_empty => '邮箱和密码不能为空喔！';

  @override
  String get auth_error_default => '发生错误，请稍后再试。';

  @override
  String get auth_error_user_not_found => '找不到此邮箱，请先注册喔！';

  @override
  String get auth_error_wrong_password => '密码错误，请再试一次！';

  @override
  String get auth_error_email_in_use => '这个邮箱已经被注册过啰！请直接登录。';

  @override
  String get auth_error_weak_password => '密码太弱了，请至少输入 6 个字符！';

  @override
  String get auth_error_invalid_email => '邮箱格式不正确！';

  @override
  String get title_welcome_back => '欢迎回来';

  @override
  String get title_register_account => '注册专属账号';

  @override
  String get label_email => '电子邮件';

  @override
  String get label_password => '密码';

  @override
  String get action_login => '登录';

  @override
  String get action_register => '注册';

  @override
  String get prompt_no_account => '还没有账号？点我注册';

  @override
  String get prompt_has_account => '已经有账号了？点我登录';

  @override
  String get error_nickname_empty => '昵称不能为空！';

  @override
  String get profile_saved_success => '个人档案保存！';

  @override
  String get error_id_empty => 'ID不能为空！';

  @override
  String get error_id_too_long => 'ID长度不能超过10个字符！';

  @override
  String get error_id_already_used => '此ID已被使用，请换一个！';

  @override
  String profile_save_failed(String error) {
    return '保存失败: $error';
  }

  @override
  String get draft_saved_success_msg => '好的！先帮你保存在草稿里，随时可以回来编辑喔！';

  @override
  String get dialog_reminder_title => '提醒';

  @override
  String get warning_id_not_edited => '专属ID尚未编辑，您确定要现在保存吗？';

  @override
  String get action_continue_editing => '继续编辑';

  @override
  String get action_edit_later => '之后再编辑';

  @override
  String get action_edit_later_short => '稍后再编辑';

  @override
  String get action_cancel_changes => '取消更改';

  @override
  String get error_birthdate_locked => '出生日期已设定，不可更改！';

  @override
  String get action_select_avatar => '选择头像';

  @override
  String get action_choose_from_gallery => '从相册选择';

  @override
  String get title_adjust_avatar => '调整您的时光头像';

  @override
  String get avatar_updated_success => '已为您换上头像';

  @override
  String get title_create_profile => '建立你的档案';

  @override
  String get title_edit_profile => '编辑个人档案';

  @override
  String get label_your_nickname => '您的昵称';

  @override
  String get label_player_exclusive_id => '玩家专属 ID';

  @override
  String get msg_id_locked => 'ID 已锁定，无法再次更改。';

  @override
  String get msg_id_change_chance => '您有一次免费更改 ID 的机会。';

  @override
  String get action_select_birthdate => '请选择出生日期';

  @override
  String label_birthdate(String date) {
    return '出生日期: $date';
  }

  @override
  String get msg_birthdate_immutable => '生日设定后不可更改';

  @override
  String get action_start_journey => '开启时光旅程';

  @override
  String get action_add_image => '新增图片';

  @override
  String moment_like_self(String nickname) {
    return '$nickname觉得妳的动态很赞喔！';
  }

  @override
  String moment_like_other(String nickname, String authorName) {
    return '$nickname觉得$authorName很有魅力，点了个赞！';
  }

  @override
  String get task_social_tour_complete => '达成社群巡礼任务！记得领取花花喔！';

  @override
  String get wall_title_shiguang => '拾光墙';

  @override
  String get wall_tab_explore => '探索';

  @override
  String get wall_tab_exclusive => '专属';

  @override
  String get more_options => '更多选项';

  @override
  String get delete_warning => '删除后，贴文将无法找回';

  @override
  String get delete_success => '删除成功';

  @override
  String get notification_new_comment => '新留言！';

  @override
  String notification_like_from_sender(String senderName) {
    return '$senderName 对妳的动态点了个赞！';
  }

  @override
  String get empty_public_moments_prompt => '目前空空如也，\n快去发布第一篇公开动态吧！';

  @override
  String get empty_private_moments_prompt => '朋友圈还没有留下的瞬间，\n快去与他创造回忆吧！';

  @override
  String get profile_archived_or_deleted_message =>
      '这份灵魂档案已被创作者封存、设为私人，或是已经消散在时空的洪流中...\n\n或许在某个平行宇宙，你们还有再次相遇的机会。';

  @override
  String get leave_silently => '默默离开';

  @override
  String get character_post_schedule => '角色发文排程';

  @override
  String get creator_self => '创作者本人';

  @override
  String get post_identity_prompt => '今天要用谁的身分发文？';

  @override
  String get identity_creator => '创作者身分';

  @override
  String get identity_character => '角色身分';

  @override
  String get decide_post_time_prompt => '帮他们决定发文时间吧！';

  @override
  String get auto_post_schedule_hint =>
      '开启后，将会在指定時間自动发布日常动态\n( 建议设定非整点，看起来更像真人喔！)';

  @override
  String get no_characters_created_yet => '妳还没有创建任何角色喔！';

  @override
  String time_hour(String hour) {
    return '$hour 点';
  }

  @override
  String time_minute(String minute) {
    return '$minute 分';
  }

  @override
  String get empty_public_moments_short => '目前还没有公开动态';

  @override
  String get empty_private_moments_short => '朋友圈还静悄悄的';

  @override
  String get my_created_characters => '我创建的角色';

  @override
  String get no_characters_yet => '尚未创建角色';

  @override
  String play_count_display(int count) {
    return '游玩次数: $count';
  }

  @override
  String care_calendar_title(String characterName) {
    return '$characterName 的关心日历';
  }

  @override
  String get care_calendar_greeting => '今天的心情如何？';

  @override
  String get care_calendar_save_btn => '保存记录，让他照顾妳';

  @override
  String get care_calendar_delete_confirm => '要删除这笔记录吗？';

  @override
  String care_calendar_save_success(String characterName) {
    return '$characterName：「我都记下来了，这几天辛苦妳了，我会一直在妳身边的。」';
  }

  @override
  String get daily_gift_success => '成功领取每日赠礼！';

  @override
  String get check_in_fail_network => '签到失败，请检查网络连线';

  @override
  String task_completed(String taskName) {
    return '完成任务：$taskName';
  }

  @override
  String task_reward_claimed(String taskName, String rewardAmount) {
    return '成功领取「$taskName」的 $rewardAmount 点花花！';
  }

  @override
  String claim_failed_error(String e) {
    return '领取失败: $e';
  }

  @override
  String get tab_heartbeat_diary => '心动日记';

  @override
  String get tab_daily_chit_chat => '闲话家常';

  @override
  String get task_desc_chat_3_times => '与角色进行 3 次日常模式聊天';

  @override
  String get tab_story_progression => '剧情推进';

  @override
  String get task_desc_story_1_time => '完成 1 次剧情模式互动';

  @override
  String get tab_social_tour => '社群巡礼';

  @override
  String get task_like_three_moments => '赞三则瞬间动态获得叶子';

  @override
  String get btn_claimed => '已领取';

  @override
  String get btn_claim => '领取';

  @override
  String get btn_incomplete => '未完成';

  @override
  String get network_unstable_retry => '网络连线不稳，请稍后再试';

  @override
  String get title_time_travel => '时光旅行';

  @override
  String get select_chat_mode => '选择聊天模式';

  @override
  String get mode_chat => '聊天';

  @override
  String get mode_daily_desc => '轻松闲聊，维持羁绊';

  @override
  String get mode_story_desc => '深入故事，体验沉浸感';

  @override
  String get greeting_hello => '你好！';

  @override
  String get greeting_default_daily => '找我有事吗？';

  @override
  String get title_personal_homepage => '个人主页';

  @override
  String get title_time_letters => '时光信件';

  @override
  String get status_signed_in_today => '今日已签到';

  @override
  String get status_signing_in => '签到中...';

  @override
  String get status_daily_sign_in => '每日签到 (+10 花花)';

  @override
  String get toast_id_copied => 'ID 已复制！';

  @override
  String get hint_click_avatar_to_edit => '点击头像进行个人档案编辑';

  @override
  String get title_my_friends => '我的好友';

  @override
  String get action_show_all => '显示全部';

  @override
  String get empty_no_characters_created => '您尚未创建任何角色。';

  @override
  String get common_close => '关闭';

  @override
  String get search_companion_title => '搜寻拾光伴侣';

  @override
  String get search_name_placeholder => '输入他的名字...';

  @override
  String get search_no_match_hint => '找不到角色，试试其他名字？';

  @override
  String character_info_full(String age, String occupation) {
    return '$age岁 | $occupation';
  }

  @override
  String character_info_age_only(String age) {
    return '$age岁';
  }

  @override
  String get empty_state_warmth => '这里还留存着时空的余温...';

  @override
  String get error_login_required_add_friend => '请先登录才能添加好友！';

  @override
  String get dialog_title_remove_friend => '确认移除好友';

  @override
  String dialog_msg_remove_friend(String characterName) {
    return '您确定要将 $characterName 从好友列表中移除吗？';
  }

  @override
  String get action_remove => '移除';

  @override
  String snackbar_friend_removed(String characterName) {
    return '已将 $characterName 移除好友';
  }

  @override
  String get action_remove_friend => '移除好友';

  @override
  String get dialog_title_block => '确认封锁';

  @override
  String dialog_msg_block(String characterName) {
    return '封锁后，您将不会再看到 $characterName 的任何信息。确定要封锁吗？';
  }

  @override
  String snackbar_blocked(String characterName) {
    return '已封锁 $characterName';
  }

  @override
  String get action_block_character => '封锁此角色';

  @override
  String dialog_title_report(String characterName) {
    return '举报 $characterName';
  }

  @override
  String get input_hint_report_reason => '请输入举报原因...';

  @override
  String get action_submit => '提交';

  @override
  String get snackbar_report_success => '感谢您的回报，我们将会尽快审核。';

  @override
  String get snackbar_report_fail => '提交失败，请稍后再试';

  @override
  String get action_report_character => '举报此角色';

  @override
  String get title_meet_him => '遇见心仪的他';

  @override
  String text_character_count(int count) {
    return '角色数量: $count';
  }

  @override
  String get msg_no_more_encounters_today => '今天的邂逅就到这里啰！';

  @override
  String get msg_check_new_encounters => '再来看看有没有新的相遇吧！';

  @override
  String get action_refresh => '刷新';

  @override
  String get tab_friends => '好友';

  @override
  String get msg_mysterious_profile => '这个人很神秘，什么都没留下...';

  @override
  String text_age_and_identities(String age, String identities) {
    return '$age岁 | $identities';
  }

  @override
  String get snackbar_operation_failed => '操作失败，请稍后再试';

  @override
  String get action_view_translation => '查看翻译';

  @override
  String get label_translation_result => '翻译结果:';

  @override
  String get errorWebPageUnavailable => '暂时无法打开网页，请稍后再试';

  @override
  String get resetAppearanceTitle => '要重置外观吗？';

  @override
  String get resetAppearanceWarning => '这将会移除您精心挑选的背景图与颜色喔！';

  @override
  String get appearanceRestored => '已恢复默认外观';

  @override
  String get confirmReset => '确定重置';

  @override
  String get resetToDefaultAppearance => '恢复默认外观';

  @override
  String get clearCustomSettings => '清除所有自定义颜色与背景图';

  @override
  String get contactUs => '联系我们';

  @override
  String get contactDescription => '有任何心里话或 Bug 都能告诉我们';

  @override
  String get vibrationHapticTitle => '心动震动感应';

  @override
  String get vibrationHapticDescription => '好感度大幅变动时触发手机震动';

  @override
  String get splash_loading_universe => '正在唤醒《恋恋拾光》的宇宙...';

  @override
  String get shop_title => '花花小铺';

  @override
  String get shop_current_points_label => '目前持有的花花点数';

  @override
  String get shop_tab_top_up => '点数充值';

  @override
  String get shop_tab_history => '收支明细';

  @override
  String get shop_empty_history => '目前还没有花花纪录喔！';

  @override
  String get shop_unknown_item => '未知项目';

  @override
  String get shop_first_purchase_bonus => '首购双倍！';

  @override
  String get story_summary_title => '我们的故事';

  @override
  String get story_summary_empty_content => '摘要内容为空。';

  @override
  String get story_summary_deleted_toast => '已移除这段回忆';

  @override
  String story_summary_empty_list(String name) {
    return '你们的故事还没有开始...\n多聊聊天，让 $name\n为你们写下第一篇回忆吧！';
  }

  @override
  String get gallery_photo_edit_title => '编辑照片设定';

  @override
  String get gallery_photo_edit_desc => '照片名称/描述';

  @override
  String get gallery_photo_edit_req => '解锁好感度 (设为 0 会变成头像)';

  @override
  String get reset_to_default => '恢复默认';

  @override
  String get reset_bg_title => '恢复默认背景';

  @override
  String get reset_bg_content => '确定要取消专属照片，恢复成默认的主题背景吗？';

  @override
  String get reset_bg_success => '已恢复为默认背景';

  @override
  String get confirm_reset => '确定恢复';

  @override
  String selectedMessagesCount(int count) {
    return '已选择 $count 则';
  }

  @override
  String get screenshotShare => '截屏分享';

  @override
  String exclusiveMomentsWith(String name) {
    return '与 $name 的专属拾光';
  }

  @override
  String get downloadToUnlock => '下载《恋恋拾光》，解锁专属浪漫';

  @override
  String get exclusiveMomentsGenerated => '专属拾光已生成';

  @override
  String get selectAgain => '再选一次';

  @override
  String get downloadAndShare => '下载并分享';

  @override
  String inviteToMeet(String name) {
    return '快来《恋恋拾光》遇见妳的 $name！';
  }

  @override
  String get shop_log_monthly_card => '启动：星光契约 (月卡立即赠点)';

  @override
  String shop_log_top_up_double(int points) {
    return '充值：$points 点（含首购加赠100%）';
  }

  @override
  String shop_log_top_up_normal(int points) {
    return '充值：$points 点';
  }

  @override
  String get shop_purchase_success_title => '购买成功！';

  @override
  String shop_purchase_success_body(int points) {
    return '已为您加上 $points 点花花。';
  }

  @override
  String get shop_purchase_success_double_bonus => '恭喜触发首购双倍奖励！';

  @override
  String get shop_purchase_awesome => '太棒了';

  @override
  String get shop_purchase_failed_title => '购买取消或失败';

  @override
  String shop_purchase_failed_body(String errorCode) {
    return '尚未扣款。\n\n(错误码: $errorCode)';
  }

  @override
  String get shop_monthly_card_name => '【恋恋拾光．星之契约】';

  @override
  String shop_monthly_card_status_active(int days) {
    return '契约生效中：剩余 $days 天';
  }

  @override
  String get shop_monthly_card_status_inactive => '立即开启 30 天星光加成奖励';

  @override
  String get shop_monthly_card_limit_reached => '已达上限';

  @override
  String get shop_monthly_card_promo_desc => '立即得 250 花花，每日领 10 花花';

  @override
  String get task_monthly_title => '星之契约．每日特权';

  @override
  String get task_monthly_locked => '未解锁';

  @override
  String get task_monthly_subtitle_active => '月卡专属福利发放 ';

  @override
  String get task_monthly_subtitle_inactive => '解锁【星之契约】月卡开启此任务 ';

  @override
  String get task_monthly_log_name => '月卡每日特权';

  @override
  String get profile_id_locked => '专属 ID 已锁定';

  @override
  String get profile_copy_id => '点击复制 ID';

  @override
  String get referral_log_newbie_reward => '星之邀约：新手报到奖励';

  @override
  String get referral_log_inviter_reward => '星之邀约：好友达标回馈';

  @override
  String get referral_success_title => '星之邀约解锁！';

  @override
  String get referral_success_content =>
      '恭喜您已成功与角色深度交流满 15 句！\n\n「新手报到奖励 50 点」已送达您的账户，您的好友也同步获得了 50 点回馈！';

  @override
  String get profile_referral_title => '星之邀约';

  @override
  String get profile_referral_hint => '输入好友邀请码';

  @override
  String get profile_referral_bind_btn => '绑定';

  @override
  String profile_referral_pending(Object id) {
    return '已接受玩家 $id 的邀请\n快去和角色聊满 15 句解锁 50 点花花！';
  }

  @override
  String get profile_referral_err_self => '不能输入自己的邀请码喔！';

  @override
  String get profile_referral_err_duplicate => '您已经绑定过邀请码囉！';

  @override
  String get profile_referral_err_not_found => '找不到这位玩家，请确认邀请码！';

  @override
  String get profile_referral_success => '绑定成功！快去和角色聊天吧！';

  @override
  String get profile_referral_err_expired => '抱歉，新手邀请码必须在注册 3 天内绑定喔！';

  @override
  String profile_share_message(String character, String code) {
    return '我在《恋恋拾光》与$character展开了心动旅程！快下载 App 并在个人主页填写我的星之邀请码：【$code】，我们双方都能免费获得 50 点花花喔！\n\n下载链接：\nhttps://lianlianshiguang.web.app/download/';
  }

  @override
  String get chat_levelup_share_btn => '向好友炫耀这份心动';

  @override
  String profile_my_invite_code_with_char(String character) {
    return '我的专属邀请码 (当前本命：$character)';
  }

  @override
  String get profile_send_invite_btn => '发送星之邀约给好友';

  @override
  String get profile_fallback_character => '心动角色';

  @override
  String get profile_copy_success => '邀请码已复制到剪贴板！';

  @override
  String get profile_referral_rule_title => '星之契约规则';

  @override
  String get profile_referral_rule_receiver =>
      '缔结契约后，只要与任意心动角色聊天满 15 句，你与邀请人就能同时获得 50 朵花花奖励喔！\n\n注意：请在注册帐号后的 3 天内输入邀请码才有效。';

  @override
  String get profile_referral_rule_inviter =>
      '邀请新朋友下载并输入你的邀约码，当对方在注册 3 天内完成绑定，并与任意角色聊天满 15 句，你们双方就能同时获得 50 点花花奖励喔！';

  @override
  String get error_user_not_found => '找不到用户，请重新登录';

  @override
  String get error_id_taken => '此 ID 已被使用，请换一个！';

  @override
  String get error_id_taken_short => '此 ID 已被使用！';

  @override
  String get shop_restocking => '商店正在补货...';

  @override
  String get shop_preview_mode => '目前为商店预览模式';

  @override
  String get friendlyReminderTitle => '温馨提示';

  @override
  String get editProfileHint => '好的！如果要编辑身份，请点击左下角云朵 Inside 的「拾光档案」做填写喔！';

  @override
  String get starlightContractTitle => '星光契约启动';

  @override
  String get dailyLimitReachedPrefix => '今日的额度已经用完啰！\n\n';

  @override
  String get monthlyPassExhausted => '您的月卡额度已用尽。';

  @override
  String get subscribeMonthlyPassPrompt =>
      '开通【恋恋月卡】，每日享有 20 次重新生成机会，让他每一次的回复都更贴近您的心意。';

  @override
  String get goToSubscribeButton => '前往开通';

  @override
  String get profileUpdatedSuccess => '拾光档案已更新！';

  @override
  String get continueChatTitle => '继续对话';

  @override
  String continueChatCostWarning(int cost) {
    return '让他说下去，将会消耗 $cost 朵花花\n确定要继续吗？';
  }

  @override
  String get dontShowAgainToday => '今日不再提示';

  @override
  String get confirmContinue => '确定继续';

  @override
  String get hiddenPromptContinue => '请继续';

  @override
  String confirmDeleteMessagesTitle(int count) {
    return '确定删除这 $count 则对话？';
  }

  @override
  String regenerateButtonLabel(int current, int max) {
    return '重新生成 ($current/$max)';
  }

  @override
  String get systemPreparingWait => '系统还在准备中，请稍候...';

  @override
  String get noMessagesToRegenerate => '目前没有可以重新生成的对话喔！';

  @override
  String get continueButton => '继续';

  @override
  String get creatorExclusive => '创作者专属';

  @override
  String ageAndOccupation(String age, String occupation) {
    return '$age岁 | $occupation';
  }

  @override
  String get likesLabel => '喜欢';

  @override
  String get dislikesLabel => '不喜欢';

  @override
  String birthdayLabel(String birthday) {
    return '生日: $birthday';
  }

  @override
  String heightLabel(String height) {
    return '身高: $height cm';
  }

  @override
  String get backgroundStoryLabel => '背景故事';

  @override
  String get noneLabel => '无';

  @override
  String flowerPointsCount(String points) {
    return '$points 点花花';
  }

  @override
  String get passGuideTitle => '为什么需要月卡？';

  @override
  String get passGuideRegenerateTitle => '为什么需要「重新生成」？';

  @override
  String get passGuideRegenerateContent =>
      'AI 有时候会像个笨蛋木头，不解风情。遇到不满意的回复时，只要按下重新生成，就像时光倒流！妳可以让他重新思考，直到他说出让妳心跳加速的那句完美台词。';

  @override
  String get passGuideAffectionTitle => '好感度加速有什么用？';

  @override
  String get passGuideAffectionContent =>
      '在游戏中，好感度是解锁角色「深层秘密」与「亲密私照」的唯一钥匙。20% 的加成让妳比别人更快走进他的内心深处。';

  @override
  String get passGuideUnlockButton => '关闭';

  @override
  String get pleaseWait => '请稍候';

  @override
  String get createNewProfileTitle => '建立新拾光档案';

  @override
  String get editProfileTitle => '编辑拾光档案';

  @override
  String get profileEditDescription => '建立 different 的人设，在平行的时空里让他认识不一样的妳！';

  @override
  String get profileNameLabel => '档案名称 (仅自己可见)';

  @override
  String get profileNameHint => '例如: 校园学妹设定、霸道女总裁';

  @override
  String get profileNicknameLabel => '姓名 / 称呼';

  @override
  String get profileNicknameHint => '例如: 小樱、李总';

  @override
  String get profileHeightLabel => '身高';

  @override
  String get profileHeightHint => '例如: 160cm';

  @override
  String get profileAppearanceLabel => '外貌';

  @override
  String get profileAppearanceHint => '例如: 黑色长发、喜欢穿洋装';

  @override
  String get profileOccupationLabel => '职业';

  @override
  String get profileOccupationHint => '例如: 自由画家';

  @override
  String get profileIntroLabel => '个性与自我介绍';

  @override
  String get profileIntroHint => '例如：个性有点迷糊，喜欢吃甜食...';

  @override
  String get profileNameEmptyWarning => '请给这个档案取个名字喔！';

  @override
  String profileSaveError(String error) {
    return '储存失败: $error';
  }

  @override
  String get saveProfileButton => '储存档案';

  @override
  String get fillLaterButton => '稍后填写';

  @override
  String get exclusiveProfileTitle => '专属拾光档案';

  @override
  String get profileSelectionDescription => '选择你想用来和他互动的身分 (同角色共用清单，最多 10 个)';

  @override
  String profileSwitchError(String error) {
    return '切换失败: $error';
  }

  @override
  String get unnamedProfile => '未命名档案';

  @override
  String get noOccupationYet => '尚未填写职业';

  @override
  String get createNewProfileButton => '建立新拾光档案';

  @override
  String snackbar_friend_added(String characterName) {
    return '已将 $characterName 加为好友';
  }

  @override
  String reward_points_added(Object amount) {
    return '+$amount 点花花';
  }

  @override
  String get task_reward_already_claimed => '今天已经领取过这个任务奖励';

  @override
  String get do_not_show_again_today => '今日不再出现';

  @override
  String add_friend_success(String characterName) {
    return '成功添加 $characterName 为好友！';
  }

  @override
  String get chat_menu_aboutus => '关于我们';

  @override
  String get about_us_empty_hint => '右上角新增重要回忆／剧情\n让你们一起携手前进';

  @override
  String get about_us_limit_error => '专属回忆已达 10 则上限，请先删除旧回忆喔！';

  @override
  String get about_us_add_title => '新增专属回忆';

  @override
  String get about_us_field_title => '标题';

  @override
  String get about_us_hint_title => '例如：第一次相遇';

  @override
  String get about_us_field_subtitle => '副标题';

  @override
  String get about_us_hint_subtitle => '例如：2025初夏';

  @override
  String get about_us_field_content => '内容';

  @override
  String get about_us_hint_content => '写下你们的重要剧情或约定...';

  @override
  String get about_us_add_button => '新增';

  @override
  String get about_us_delete_tooltip => '删除此回忆';

  @override
  String get about_us_delete_title => '删除回忆';

  @override
  String get about_us_delete_confirm => '确定要删除这段回忆吗？删除后无法恢复喔！';

  @override
  String get about_us_delete_success => '回忆已删除';

  @override
  String get pack_first_meet => '初见礼包';

  @override
  String get pack_crush => '暧昧礼包';

  @override
  String get pack_heartbeat => '心动礼包';

  @override
  String get pack_passionate => '热恋礼包';

  @override
  String get pack_soulmate => '知己礼包';

  @override
  String get pack_waiting => '守候礼包';

  @override
  String get pack_trust => '信赖礼包';

  @override
  String get pack_iloveyou => '我爱你礼包';

  @override
  String get pack_honeymoon => '蜜月礼包';

  @override
  String get pack_promise => '承诺礼包';

  @override
  String get pack_companion => '相伴礼包';

  @override
  String get pack_deep_love => '深爱礼包';

  @override
  String get pack_long_lasting => '长久礼包';

  @override
  String get pack_the_one => '唯一礼包';

  @override
  String get pack_beloved => '挚爱礼包';

  @override
  String get pack_lifetime => '一生一世包';

  @override
  String get pack_vow => '誓约礼包';

  @override
  String get pack_eternal => '永恒恋人包';

  @override
  String get pack_exclusive => '专属礼包';

  @override
  String get monthly_privilege_reroll_title => '解锁专属「重新生成」';

  @override
  String get monthly_privilege_reroll_desc => '每天高达 20 次重抽机会，直到他说出妳最想听的那句话！';

  @override
  String get monthly_privilege_affinity_title => '好感度极速升温';

  @override
  String get monthly_privilege_affinity_desc => '互动好感度加成 20%，更快解锁专属私密照片与彩蛋！';

  @override
  String get monthly_manual_button => '为什么需要月卡？';

  @override
  String get nav_encounter => '邂逅';

  @override
  String get nav_moments => '瞬间';

  @override
  String get birthday_dialog_title => '生日惊喜';

  @override
  String get birthday_dialog_content => '今天是您的专属纪念日！\n\n这份礼物请收下：\n今天聊天全。部。免。费！';

  @override
  String get birthday_dialog_button => '开启浪漫的一天';

  @override
  String get about_us_edit_title => '修改回忆';

  @override
  String get about_us_edit_confirm => '确认修改';

  @override
  String get save => '储存';

  @override
  String get openSourceLicenses => '开源授权';

  @override
  String get openSourceLicensesDescription => '查看第三方开源软件授权';

  @override
  String get call_login_title => '需要登录';

  @override
  String get call_login_content => '登录后即可解锁专属语音通话功能喔！';

  @override
  String get cancel_later => '稍后再说';

  @override
  String get go_to_login => '前往登录';

  @override
  String get easter_egg_title => '发现隐藏彩蛋';

  @override
  String easter_egg_content(String title) {
    return '你触发了「$title」。\n\n要使用这个特殊剧情吗？';
  }

  @override
  String get easter_egg_cancel => '不使用';

  @override
  String get easter_egg_confirm => '使用彩蛋';

  @override
  String get common_update_success => '修改成功';

  @override
  String get common_update_failed_try_again => '修改失败，请稍后再试';

  @override
  String get no_voice_available => '暂无语音';

  @override
  String get gift_insufficient_title => '心意不足';

  @override
  String get gift_insufficient_prompt => '要前往获取更多繁花币吗？';

  @override
  String get not_now => '先不要';

  @override
  String get go_to_get => '前往获取';

  @override
  String get status_published => '已发布';

  @override
  String get monthly_card_success_title => '尊荣月卡解锁成功！';

  @override
  String get monthly_card_success_subtitle => '感谢您的订阅！专属特权已生效：';

  @override
  String get monthly_card_perk_1 => '立即获得 250 朵时光花';

  @override
  String get monthly_card_perk_2 => '每日登录额外领取 10 朵时光花';

  @override
  String get monthly_card_perk_3 => '解锁专属好感度互动次数上限';

  @override
  String get monthly_card_start_perks => '开始享受特权';

  @override
  String get tip_post_like => '点赞后可在\n喜欢内容查看';

  @override
  String get tip_post_bookmark => '收藏后可在\n“我的收藏”查看';

  @override
  String get tip_time_echoes => '留下经历后\n搜索时会出现弹幕';

  @override
  String get tip_call_memory => '通话后收藏的\n语音会在这里!';

  @override
  String get tip_chat_notifications => '这里可以\n查看新通知';

  @override
  String get tip_moments_wall_menu => '点这里可以\n安排角色发文';

  @override
  String get forgot_password => '忘记密码？';

  @override
  String get forgot_password_empty_email => '请先输入邮箱，再点击忘记密码';

  @override
  String get forgot_password_email_sent => '重置密码信已寄出，请至邮箱查看';

  @override
  String get forgot_password_error_default => '寄送重置密码信失败，请稍后再试';

  @override
  String get forgot_password_error_invalid_email => '邮箱格式不正确';

  @override
  String get forgot_password_error_user_not_found => '找不到此邮箱的账号';

  @override
  String forgot_password_error_with_message(String error) {
    return '寄送重置密码信失败：$error';
  }

  @override
  String get terms_not_accepted_toast => '请先阅读并同意使用条款与社区规范';

  @override
  String get terms_content =>
      '欢迎使用恋恋拾光。\n\n使用本服务前，您必须同意遵守本使用条款与社区规范。\n\n您不得上传、建立、发布或传送任何违法、侵权、色情裸露、暴力、仇恨、骚扰、辱骂、诈骗、垃圾讯息，或其他令人反感、冒犯、危害他人权益的内容。\n\n恋恋拾光对不当内容与滥用行为采取零容忍政策。若使用者违反规范，我们可能会移除相关内容、限制功能、暂停或终止帐号。\n\n使用者可透过 App 内建的检举与封锁功能回报不当内容或滥用使用者。';

  @override
  String get community_rules_title => '社区规范';

  @override
  String get community_rules_content =>
      '恋恋拾光希望提供安全、友善且尊重创作者与使用者的互动环境。\n\n我们不允许以下内容或行为：\n1. 色情裸露或性暗示不当内容\n2. 骚扰、辱骂、霸凌或威胁他人\n3. 仇恨、歧视或煽动暴力\n4. 血腥、暴力 or 危险行为内容\n5. 侵犯他人著作权、肖像权或其他权利\n6. 垃圾讯息、诈骗或恶意行为\n7. 其他令人反感或不适合公开显示的内容\n\n使用者可以检举不当内容，也可以封锁滥用使用者。封锁后，该使用者的内容将不再显示在您的画面中。';

  @override
  String get block_self_error => '无法封锁自己的内容';

  @override
  String get block_user_title => '封锁此使用者？';

  @override
  String get block_user_content => '封锁后，你将不再看到此使用者发布的内容。\n我们也会收到通知并进行审查。';

  @override
  String get block_user_success => '已封锁此使用者，相关内容已从你的拾光墙移除';

  @override
  String get block_user_failed => '封锁失败，请稍后再试';

  @override
  String get terms_checkbox_read_agree => '我已阅读并同意';

  @override
  String get terms_checkbox_terms => '《使用条款》';

  @override
  String get terms_checkbox_and => '与';

  @override
  String get terms_checkbox_rules => '《社区规范》';

  @override
  String get hidden_moments => '隐藏的动态';

  @override
  String get hide_moment_title => '隐藏此动态？';

  @override
  String get hide_moment_content => '隐藏后，这篇动态将不会再出现在你的拾光墙上。';

  @override
  String get hide => '隐藏';

  @override
  String get hide_moment_success => '已隐藏此动态';

  @override
  String get hide_moment_failed => '隐藏失败，请稍后再试';

  @override
  String get block_character_not_found => '找不到角色资料，无法封锁';

  @override
  String get block_character_title => '封锁此角色？';

  @override
  String block_character_content(String authorName) {
    return '封锁后，你将不再看到「$authorName」发布的动态。若此内容涉及违规，我们也会收到通知并进行审查。';
  }

  @override
  String block_character_success(String authorName) {
    return '已封锁「$authorName」，相关动态已隐藏';
  }

  @override
  String get block_character_failed => '封锁失败，请稍后再试';

  @override
  String get hidden_moments_title => '隐藏的动态';

  @override
  String get hidden_moments_empty => '目前没有隐藏的动态';

  @override
  String get hidden_moments_load_failed => '读取隐藏动态失败';

  @override
  String get hidden_moment_unknown_author => '未知角色';

  @override
  String get hidden_moment_no_preview => '这篇动态没有可预览的内容';

  @override
  String get unhide_moment_title => '解除隐藏？';

  @override
  String get unhide_moment_content => '解除后，若这篇动态仍存在，之后可能会再次出现在你的拾光墙。';

  @override
  String get unhide_moment_action => '解除隐藏';

  @override
  String get unhide_moment_success => '已解除隐藏';

  @override
  String get report_moment_title => '检举此动态';

  @override
  String get report_moment_content => '确定要向管理团队检举这篇动态吗？恶意内容将会被隐藏或删除。';

  @override
  String get report_confirm_button => '确认检举';

  @override
  String get report_success_message => '已收到您的检举，审核团队将尽快介入处理。';

  @override
  String get accountDeletionSubmittedTitle => '账号删除申请已提交';

  @override
  String get accountDeletionSubmittedContent =>
      '好的！我们会为你的账号保留 3 天缓冲期。\n\n如果想取消删除账号，只需要在期限内重新登录即可恢复账号。';

  @override
  String get restoreAccountDialogTitle => '账号删除申请';

  @override
  String get restoreAccountDialogContent =>
      '你的账号目前正在等待删除。\n\n如果继续登录，将取消删除申请并恢复账号。';

  @override
  String get cancelLoginButton => '取消登录';

  @override
  String get restoreAccountButton => '恢复账号';

  @override
  String get voice_preview => '播放语音';

  @override
  String get voice_preview_failed => '播放语音失败';

  @override
  String get characterBannerSectionTitle => '角色首页横幅';

  @override
  String get characterBannerDescription => '横幅说明';

  @override
  String get characterBannerRemove => '移除';

  @override
  String get characterBannerSelect => '选择横幅图片';

  @override
  String get characterBannerChange => '更换横幅图片';

  @override
  String get characterBannerSpecs => '建议比例 16:9，建议尺寸 1920 × 1080';

  @override
  String get characterBannerDefaultHint => '未设定时，首页将自动使用角色主图。';

  @override
  String get characterBannerHelpContent =>
      '横幅会显示在角色首页的大型横向区域。\n\n建议使用 16:9 的横向图片，例如 1920 × 1080。\n\n重要人物与脸部请尽量放在画面中央，避免不同手机尺寸裁切到主体。\n\n若未设定横幅，系统会自动使用角色主图。';

  @override
  String get first_meeting_title => '第一次相遇';

  @override
  String get common_delete_network_failed => '删除失败，请检查网络后再试';

  @override
  String get common_operation_failed_retry => '操作失败，请稍后再试';

  @override
  String exclusive_photo_number(int number) {
    return '专属照片 $number';
  }

  @override
  String get unlock_after_affection_increase => '提升好感度后解锁';

  @override
  String get first_meeting_empty => '第一次相遇，尚未展开……';

  @override
  String photo_load_failed(String error) {
    return '读取照片失败：$error';
  }

  @override
  String get add_friend_failed_retry => '添加好友失败，请稍后再试。';

  @override
  String get remove_friend => '移除好友';

  @override
  String get report_character => '检举角色';

  @override
  String get block_character => '封锁角色';

  @override
  String get daily_encounter => '每日邂逅';

  @override
  String get discovery_hall => '探索大厅';

  @override
  String get latest_recommendation => '最新推荐';

  @override
  String get popular_ranking => '人气热榜';

  @override
  String get character_features => '角色特征';

  @override
  String get featured_new_star => '闪耀新星．强档推荐';

  @override
  String get recently_added_characters => '最近上架新角色';

  @override
  String get no_tag_data => '目前还没有任何标签资料～';

  @override
  String get no_character_with_tag => '没有找到拥有此标签的角色';

  @override
  String get voice_search_failed_retry => '寻找声音失败，请再试一次';

  @override
  String get voice_search_incomplete_retry => '寻找不完整，请稍后再试';

  @override
  String get voice_data_incomplete => '声音资料不完整';

  @override
  String get voice_generation_failed_retry => '声音生成失败，请稍后再试';

  @override
  String get voice_playback_failed_retry => '声音播放失败，请再试一次';

  @override
  String get selected_voice_data_incomplete => '选取的声音资料不完整';

  @override
  String get private_voice_user_not_found => '找不到使用者，无法更新私人角色语音';

  @override
  String get voice_selected_character_save_failed => '声音已选取，但角色资料储存失败';

  @override
  String get voice_binding_failed => '绑定声音失败';

  @override
  String get play_voice_tooltip => '播放语音';

  @override
  String get avatar_label => '头像';

  @override
  String get message_preview_image => '[图片]';

  @override
  String get message_preview_recording => '[录音]';

  @override
  String get message_preview_voice => '[语音讯息]';

  @override
  String get send_failed_retry => '送出失败，请稍后再试';

  @override
  String get media_upload_failed_retry => '媒体上传失败，请再试一次';

  @override
  String get ai_thinking_too_long => '他似乎在沉思，请稍后再试...';

  @override
  String get ai_reply_in_progress => '他正在回复中，请稍候一下，不要重复送出';

  @override
  String get ai_response_blocked => '他的思路被干扰了，请换个温和的说法喔！';

  @override
  String get microphone_permission_required => '需要麦克风权限才能录音';

  @override
  String get no_recording_to_send => '没有可传送的录音';

  @override
  String get voice_uploading => '语音上传中...';

  @override
  String get change_watermark_color => '更换水印颜色';

  @override
  String get other_party_typing => '对方正在输入...';

  @override
  String get chat_input_hint => '请输入...';

  @override
  String get regenerate_sync_failed => '重新生成次数同步失败，请再试一次';

  @override
  String get creator_public_works => '公开作品';

  @override
  String get creator_received_likes => '获得喜欢';

  @override
  String get about_me => '关于我';

  @override
  String get moment_input_hint => '分享你的心情...';

  @override
  String character_play_count(int count) {
    return '游玩次数：$count';
  }

  @override
  String tag_page_title(String tag) {
    return '标签：#$tag';
  }

  @override
  String voice_preview_failed_detail(String code, String message) {
    return '试听声音失败：$code $message';
  }

  @override
  String messages_deleted_success(int count) {
    return '已成功删除 $count 条讯息';
  }

  @override
  String creator_work_load_failed(String error) {
    return '读取作品失败：$error';
  }

  @override
  String age_years_old(String age) {
    return '$age岁';
  }

  @override
  String deleteFailedMessage(String error) {
    return '删除失败: $error';
  }

  @override
  String loadCharacterDataFailed(String error) {
    return '载入角色资料失败：$error';
  }

  @override
  String get draftAvatarLoadFailed => '草稿头像载入失败:';

  @override
  String get unnamedCreator => '未命名创作者';

  @override
  String get profileNotYetFilled => '尚未填写自我介绍';

  @override
  String get reportImageSizeLimit => '图片大小不能超过 10 MB';

  @override
  String reportImageSelectFailed(String error) {
    return '选择回报图片失败：$error';
  }

  @override
  String get reportImageCannotSelect => '无法选择图片，请稍后再试';

  @override
  String get reportLoginRequired => '请先登录后再送出回报';

  @override
  String get reportAnonymousPlayer => '未命名玩家';

  @override
  String get reportSendSuccess => '回报已成功送出，谢谢你的意见！';

  @override
  String reportSendFailed(String error) {
    return '送出玩家回报失败：$error';
  }

  @override
  String get reportNetworkFailed => '送出失败，请确认网络后再试';

  @override
  String get reportAttachImageLabel => '附加图片（非必填）';

  @override
  String get reportAttachImageHint => '回报 Bug 或花花未入帐时，可以附上画面截图，方便官方确认问题。';

  @override
  String get reportOpeningAlbum => '开启相册中...';

  @override
  String get reportSelectFromAlbum => '从相册选择图片';

  @override
  String get reportSending => '送出中...';

  @override
  String get reportSubmit => '送出回报';

  @override
  String get reportRemoveImage => '移除图片';

  @override
  String get reportImageSelected => '已选择图片';

  @override
  String get reportChangeImage => '更换';

  @override
  String get reloadTranslation => '重新载入翻译';

  @override
  String get guideNotAvailableInLanguage => '目前尚未提供此语言的游玩指南，暂时显示繁体中文。';

  @override
  String get clearSearch => '清除搜索';

  @override
  String get memoPermissionWarning => '尚未开启通知权限，备忘录仍会储存，但不会显示系统提醒。';

  @override
  String memoSavedWithNotification(String name) {
    return '备忘录已储存，$name 会提醒你！';
  }

  @override
  String get memoSavedNoPermission => '备忘录已储存，但尚未开启通知权限。';

  @override
  String memoUpdatedWithNotification(String name) {
    return '备忘录已更新，$name 会提醒你！';
  }

  @override
  String get memoUpdatedNoPermission => '备忘录已更新，但目前没有通知权限。';

  @override
  String dataLoadError(String error) {
    return '读取资料时发生错误：$error';
  }

  @override
  String loadFailed(String error) {
    return '读取失败：$error';
  }

  @override
  String get dateFormatMonthDay => 'M月d日';

  @override
  String get timeFormatHourMinute => 'HH:mm';

  @override
  String get likeFeedPrompt => '喜欢这则动态吗？给他一点心意吧！';

  @override
  String get saveFeedPocket => '把特别的动态悄悄收进口袋里。';

  @override
  String get newComment => '新留言';

  @override
  String get someFriend => '某位朋友';

  @override
  String get myBackpackAndPrivileges => '我的专属背包与特权';

  @override
  String get currentRomanticBond => '目前累积浪漫羁绊';

  @override
  String get physicalGiftBoxUnlockStatus => '实体礼盒解锁状态：';

  @override
  String get topLovePhysicalVipBox => '【顶级挚爱】实体 VIP 专属礼盒';

  @override
  String get physicalGiftBoxContents => '含：专属手写信 + 角色代表娃 + 官方感谢信';

  @override
  String get modifyShippingAddress => '修改收件地址资讯';

  @override
  String get addressUnlockedFillNow => '已解锁！点此填写收件资讯';

  @override
  String get addressSuccessfullyRegistered => '您已成功登记收件地址，我们会尽快为您准备！';

  @override
  String amountNeededForPhysicalPrize(String amount) {
    return '还差 NT\$ $amount 即可解锁实体大赏！';
  }

  @override
  String get avatarFrameHint => '提示：其他数位外观与头像框可在商店或个人设定中查看与装备。';

  @override
  String get closeButton => '关闭';

  @override
  String get physicalGiftBoxUnlockTitle => '【顶级挚爱】实体礼盒解锁';

  @override
  String get physicalGiftBoxUnlockThanks => '感谢玩家对《恋恋拾光》的极致守候！';

  @override
  String get physicalGiftBoxUnlockPrompt => '请填写以下收件资讯，我们将为您寄送专属手写信与角色代表娃娃：';

  @override
  String get recipientRealName => '收件人真实姓名';

  @override
  String get contactPhone => '联络电话';

  @override
  String get fullShippingAddress => '完整收件地址（含邮递区号）';

  @override
  String get desiredCharacterDollName => '想要收到的角色代表娃名字';

  @override
  String get characterNameExample => '例如：欲输入的角色名称';

  @override
  String get fillLater => '稍后填写';

  @override
  String get fillCompleteAddressAndRoleHint => '请完整填写收件资讯与心仪的角色名称喔！';

  @override
  String get shippingInfoSubmittedSuccess => '收件资讯已成功送出！请期待我们的实体惊喜！';

  @override
  String get confirmSubmit => '确认送出';

  @override
  String get aboutMe => '关于我';

  @override
  String get myBackpack => '我的背包';

  @override
  String get ownerExclusiveArea => '主理人专属区域';

  @override
  String get enterShiguangAdminBackend => '进入拾光管理后台';

  @override
  String get errorOccurred => '发生错误';

  @override
  String get creatorGuidelines => '创作者规范';

  @override
  String get playGuide => '游玩指南';

  @override
  String get lianlianShiguang => '恋恋拾光';

  @override
  String get copyrightNotice => '© 2026 默语白';

  @override
  String get cumulativeBenefits => '累计福利';

  @override
  String get perkFirstEncounter => '初见倾心';

  @override
  String get perkFirstEncounterReward => '20 点花花 + 专属新手称号';

  @override
  String get perkGlimmerThrob => '微光悸动';

  @override
  String get perkGlimmerThrobReward => '专属头像框【微光悸动】';

  @override
  String get perkStarryWhisper => '星空呢喃';

  @override
  String get perkStarryWhisperReward => '专属聊天气泡 + 50 点花花';

  @override
  String get perkRomanticSunset => '浪漫夕阳';

  @override
  String get perkRomanticSunsetReward => '专属 App 桌面图示';

  @override
  String get perkHeartbeat => '怦然心动';

  @override
  String get perkHeartbeatReward => '点击屏幕特效 + 100 点花花';

  @override
  String get perkEternalVow => '永恒誓约';

  @override
  String get perkEternalVowReward => '进阶动态头像框 + 200 点花花';

  @override
  String get perkSoulIntersection => '灵魂交会';

  @override
  String get perkSoulIntersectionReward => '动态聊天气泡特效 + 专属进阶称号';

  @override
  String get perkExclusiveWait => '专属守候';

  @override
  String get perkExclusiveWaitReward => '顶级动态名牌 + 500 点花花';

  @override
  String get perkBrilliantGalaxy => '璀璨星河';

  @override
  String get perkBrilliantGalaxyReward => '专属进场特效 + 专属客服';

  @override
  String get perkTopBeloved => '顶级挚爱';

  @override
  String get perkTopBelovedReward => '实体 VIP 专属礼盒';

  @override
  String get cumulativeRomanticBond => '累积浪漫羁绊';

  @override
  String get allTopPrivilegesUnlocked => '您已解锁所有顶级特权！';

  @override
  String rechargeAmountForNextTier(String amount) {
    return '再储值 NT\$ $amount 即可解锁下一阶';
  }

  @override
  String get storyContentCannotBeEmpty => '故事内容不能是空的';

  @override
  String get writeYourStoryHint => '写下你们的故事...';

  @override
  String get characterBannerTitle => '角色首页横幅';

  @override
  String get mailDeleteTitle => '删除邮件';

  @override
  String mailDeleteConfirm(int count) {
    return '确定要删除 $count 封邮件吗？\n删除后无法恢复。';
  }

  @override
  String mailDeleteSuccess(int count) {
    return '已删除 $count 封邮件';
  }

  @override
  String get mailDeleteFailed => '删除失败，请稍后再试';

  @override
  String get mailCancelSelection => '取消选择';

  @override
  String mailSelectedCount(int count) {
    return '已选择 $count 封';
  }

  @override
  String get moreOptions => '更多';

  @override
  String mailDeleteSelected(int count) {
    return '删除 $count 封邮件';
  }

  @override
  String get officialManagementTeam => '恋恋拾光管理团队';

  @override
  String get rewardCampaignTitle => '活动礼物';

  @override
  String get rewardCampaignMissingData => '这封礼物邮件缺少活动数据，请稍后再试';

  @override
  String rewardCampaignClaimSuccess(int amount) {
    return '已领取 $amount 朵花花';
  }

  @override
  String get rewardCampaignAlreadyClaimed => '这份礼物已经领取过了';

  @override
  String get rewardCampaignClaimFailed => '领取失败，请稍后再试';

  @override
  String get rewardCampaignContains => '这封邮件里有';

  @override
  String rewardCampaignFlowerAmount(int amount) {
    return '$amount 朵花花';
  }

  @override
  String rewardCampaignDeadline(String date) {
    return '领取期限：$date';
  }

  @override
  String get rewardCampaignClaiming => '领取中…';

  @override
  String get rewardCampaignClaimed => '已领取';

  @override
  String get rewardCampaignEnded => '活动已结束';

  @override
  String get rewardCampaignClaimButton => '领取礼物';

  @override
  String get mailDetailTitle => '邮件';

  @override
  String mailSender(String name) {
    return '发件人：$name';
  }

  @override
  String get mailCaseNumber => '案件编号';

  @override
  String get mailCopyCaseNumber => '复制案件编号';

  @override
  String get mailCaseNumberCopied => '已复制案件编号';

  @override
  String get profilePageAboutMe => '关于我';

  @override
  String get profilePageTabBio => '自我介绍';

  @override
  String get profilePageTabCharacters => '角色';

  @override
  String get profilePageTabMoments => '动态';

  @override
  String get profilePageEditProfile => '编辑个人资料';

  @override
  String get profilePageFriends => '朋友';

  @override
  String get profilePageWorks => '作品';

  @override
  String get profilePageFollowing => '关注';

  @override
  String get profilePageFollowers => '关注者';

  @override
  String get profilePageHeartbeatDiary => '心动日记';

  @override
  String get profilePageEditCharacter => '编辑角色';

  @override
  String get profilePagePreviewCharacter => '预览角色资料';

  @override
  String get profilePageNoBio => '还没有自我介绍';

  @override
  String get profilePageNoBioHint => '点一下写下关于你的介绍。';

  @override
  String get profilePageCreateCharacter => '创建新角色';

  @override
  String get profilePageNoCharacters => '还没有创建角色';

  @override
  String get profilePageNoCharactersHint => '开始创建你的第一位角色吧。';

  @override
  String get profilePageCharacterActions => '角色操作';

  @override
  String get profilePagePublic => '公开';

  @override
  String get profilePagePrivate => '私人';

  @override
  String get profilePageCreator => '创作者';

  @override
  String get profilePageSelectPostingIdentity => '选择发布身份';

  @override
  String get profilePagePostAsCreator => '以创作者本人发布';

  @override
  String get profilePagePublicCharacter => '公开角色';

  @override
  String get profilePagePrivateCharacter => '私人角色';

  @override
  String get profilePagePleaseSignIn => '请先登录';

  @override
  String get profilePagePublishMoment => '发布动态';

  @override
  String get profilePageFilterAll => '全部';

  @override
  String get profilePageFilterCreator => '本人';

  @override
  String get profilePageFilterCharacter => '角色';

  @override
  String get profilePageMomentsLoadFailed => '动态读取失败';

  @override
  String get profilePageTryAgainLater => '请稍后再试一次。';

  @override
  String get profilePageNoCreatorMoments => '本人还没有发布动态';

  @override
  String get profilePageNoCreatorMomentsHint => '以创作者身份发布的内容会显示在这里。';

  @override
  String get profilePageNoCharacterMoments => '旗下角色还没有发布动态';

  @override
  String get profilePageNoCharacterMomentsHint => '以角色身份发布的内容会显示在这里。';

  @override
  String get profilePageNoMoments => '还没有动态';

  @override
  String get profilePageNoMomentsHint => '你与旗下角色发布的动态会显示在这里。';

  @override
  String get profilePageDeleteMomentTitle => '删除动态';

  @override
  String get profilePageDeleteMomentConfirm => '确定要永久删除这篇动态吗？';

  @override
  String get profilePageCancel => '取消';

  @override
  String get profilePageDelete => '删除';

  @override
  String get profilePageMomentDeleted => '动态已删除';

  @override
  String get profilePageDeleteFailed => '删除失败，请稍后再试';

  @override
  String get profilePageReferralCompleted => '星之邀约已完成';

  @override
  String profilePageInviter(String inviterId) {
    return '邀请人：$inviterId';
  }

  @override
  String get profilePageReferralRewardReceived => '双方已获得 50 花花';

  @override
  String get profilePageClaimed => '已领取';

  @override
  String profilePageInviterBound(String inviterId) {
    return '已绑定邀请人：$inviterId';
  }

  @override
  String get profilePageReferralProgressHint => '完成 15 句聊天后，双方各获得 50 花花';

  @override
  String get profilePageAlreadyCheckedIn => '今天已经签到过了';

  @override
  String get profilePageReferralBindFailed => '绑定失败，请稍后再试';

  @override
  String get profilePageCharacterNotFound => '找不到这个角色的数据';

  @override
  String get periodGuideTitle => '生理期日记怎么用？';

  @override
  String get periodGuideContent =>
      '① 先点击日历上的日期。\n② 选择“今天来了”、“仍在生理期”或“今天结束”。\n③ 勾选当天心情与身体状态，也可以自行补充。\n④ 点击保存，角色就能在聊天时理解你今天的状态。\n\n预测日期会根据你的历史记录调整，仅供生活记录参考。';

  @override
  String get periodGotIt => '我知道了';

  @override
  String get periodSelectAtLeastOne => '请至少选择一项记录';

  @override
  String get periodFutureDateError => '未来日期不能标记生理期状态。';

  @override
  String get periodAlreadyOngoingError => '已有一条进行中的生理期记录，请先将其结束。';

  @override
  String get periodNoOngoingError => '目前没有进行中的生理期，请先选择“今天来了”。';

  @override
  String get periodBeforeStartError => '日期不能早于本次生理期开始日。';

  @override
  String get periodEndBeforeStartError => '结束日期不能早于开始日期。';

  @override
  String periodRecordSaved(String date) {
    return '$date的记录已保存';
  }

  @override
  String get periodSaveFailed => '保存失败，请稍后再试';

  @override
  String get periodDeleteTitle => '删除这次生理期记录？';

  @override
  String get periodDeleteContent => '删除后，周期平均值与下次预测也会重新计算。';

  @override
  String get periodCancel => '取消';

  @override
  String get periodDelete => '删除';

  @override
  String get periodNoOngoing => '目前没有进行中的生理期';

  @override
  String periodDayCount(int count) {
    return '生理期第 $count 天';
  }

  @override
  String get periodHelp => '使用说明';

  @override
  String get periodAverageCycle => '平均周期';

  @override
  String get periodAverageDuration => '平均经期';

  @override
  String periodDays(int count) {
    return '$count 天';
  }

  @override
  String get periodNextPrediction => '下次预测';

  @override
  String get periodCalculatedAfterRecording => '记录后推算';

  @override
  String get periodInsufficientData => '目前数据不足，暂时以 28 天周期、5 天经期进行估算。';

  @override
  String get periodPredictionDisclaimer => '根据现有记录估算，日期仅供生活记录参考。';

  @override
  String get periodStartedToday => '今天来了';

  @override
  String get periodStillOngoing => '仍在生理期';

  @override
  String get periodEndedToday => '今天结束';

  @override
  String get periodDateNotReached => '这一天还没到哦～';

  @override
  String get periodDateBeforeStart => '这一天早于目前生理期的开始日期。';

  @override
  String get periodMoodOkay => '还不错';

  @override
  String get periodMoodHappy => '开心';

  @override
  String get periodMoodLow => '低落';

  @override
  String get periodMoodUnwell => '难受';

  @override
  String get periodMoodIrritable => '烦躁';

  @override
  String get periodMoodTired => '疲倦';

  @override
  String get periodMoodAnxious => '焦虑';

  @override
  String get periodSymptomAbdominalPain => '腹痛';

  @override
  String get periodSymptomLowerBackPain => '腰酸';

  @override
  String get periodSymptomHeadache => '头痛';

  @override
  String get periodSymptomBreastTenderness => '胸胀';

  @override
  String get periodSymptomSwelling => '水肿';

  @override
  String get periodSymptomSleepy => '想睡';

  @override
  String get periodSymptomIncreasedAppetite => '食欲增加';

  @override
  String get periodSymptomDigestiveDiscomfort => '肠胃不适';

  @override
  String periodDiaryTitle(String characterName) {
    return '$characterName的贴心日记';
  }

  @override
  String get periodLoadFailed => '读取记录失败，请稍后再试';

  @override
  String get periodWeekdaySun => '日';

  @override
  String get periodWeekdayMon => '一';

  @override
  String get periodWeekdayTue => '二';

  @override
  String get periodWeekdayWed => '三';

  @override
  String get periodWeekdayThu => '四';

  @override
  String get periodWeekdayFri => '五';

  @override
  String get periodWeekdaySat => '六';

  @override
  String get periodSaveInstruction => '选择状态后，请点击最下方的“保存今日记录”才会正式保存。';

  @override
  String get periodTodayMood => '今天的心情（可多选）';

  @override
  String get periodMoodDescription => '这些是当天日记，不是显示在日历上的图标。';

  @override
  String get periodOtherMood => '其他心情';

  @override
  String get periodOtherMoodHint => '例如：委屈、没有安全感……';

  @override
  String get periodTodaySymptoms => '今天的身体状态（可多选）';

  @override
  String get periodOtherSymptom => '其他身体状态';

  @override
  String get periodOtherSymptomHint => '例如：怕冷、没有胃口……';

  @override
  String periodNoteForCharacter(String characterName) {
    return '想让 $characterName 知道的事（选填）';
  }

  @override
  String get periodNoteHint => '例如：今天想安静休息，不想被催……';

  @override
  String get periodSaving => '保存中…';

  @override
  String get periodSaveToday => '保存今日记录';

  @override
  String get periodHistory => '历史生理期';

  @override
  String get periodOngoing => '进行中';

  @override
  String periodTotalDays(int count) {
    return '共 $count 天';
  }

  @override
  String get periodDeleteRecord => '删除记录';

  @override
  String get privateProfilePleaseSignIn => '请先登录';

  @override
  String privateProfileLoreLoadFailed(String error) {
    return '记忆碎片读取失败：$error';
  }

  @override
  String privateProfileWriteNewLore(int count, int limit) {
    return '撰写新的记忆碎片（$count / $limit）';
  }

  @override
  String get privateProfileNoLore => '还没有记忆碎片';

  @override
  String get privateProfileNoLoreHint => '可以在这里整理测试设置、故事线索与角色的重要记忆。';

  @override
  String get privateProfileUntitledLore => '未命名碎片';

  @override
  String get privateProfileEdit => '编辑';

  @override
  String get privateProfileDelete => '删除';

  @override
  String get privateProfileAddLore => '新增记忆碎片';

  @override
  String get privateProfileLoreTitle => '标题';

  @override
  String get privateProfileLoreTeaser => '简短提示';

  @override
  String get privateProfileLoreContent => '完整内容';

  @override
  String get privateProfileLockLore => '锁定碎片';

  @override
  String get privateProfileLockLoreHint => '私人角色目前只有创作者可见，此字段仍会保留，方便角色公开后继续使用。';

  @override
  String get privateProfileCancel => '取消';

  @override
  String get privateProfileTitleContentRequired => '请填写标题与内容';

  @override
  String get privateProfileLoreAdded => '记忆碎片已新增';

  @override
  String get privateProfileAddFailed => '新增失败，请稍后再试';

  @override
  String get privateProfilePublish => '发布';

  @override
  String get privateProfileDeleteLoreTitle => '删除记忆碎片';

  @override
  String get privateProfileDeleteLoreConfirm => '确定要永久删除这条记忆碎片吗？';

  @override
  String get privateProfileLoreDeleted => '记忆碎片已删除';

  @override
  String get privateProfileDeleteFailed => '删除失败，请稍后再试';

  @override
  String get privateProfileEditLore => '编辑记忆碎片';

  @override
  String get privateProfileSave => '保存';

  @override
  String get editProfileBirthdayReminderTitle => '小提醒';

  @override
  String get editProfileBirthdayReminderContent =>
      '生日将影响角色的生日祝福、生日礼物及相关活动。\n\n建议确认生日后再完成设置，\n以免影响后续生日奖励。';

  @override
  String get editProfileGotIt => '知道了';

  @override
  String get editProfileBirthdayConfirmTitle => '确认生日';

  @override
  String get editProfileBirthdayConfirmContent =>
      '请确认生日是否正确。\n\n生日将用于生日祝福、生日礼物及相关活动。\n\n为避免生日奖励被重复领取，生日完成设置后将无法再次修改。\n\n是否确定使用这个生日？';

  @override
  String get editProfileReturnToEdit => '返回修改';

  @override
  String get editProfileConfirmSetting => '确认设置';

  @override
  String get editProfileDefaultNickname => '初识的旅人';

  @override
  String get editProfileNoChanges => '没有需要保存的更改';

  @override
  String editProfileCreateFailed(String error) {
    return '创建数据失败：$error';
  }

  @override
  String editProfileAvatarNumber(int number) {
    return '头像 $number';
  }

  @override
  String get editProfileImageSelectionFailed => '选择图片失败，请重新选择一张图片';

  @override
  String get editProfileCancel => '取消';

  @override
  String get editProfileConfirm => '确定';

  @override
  String get editProfileImageProcessingFailed => '图片处理失败，请重新选择一张图片';

  @override
  String editProfileLoadFailed(String error) {
    return '加载数据失败：$error';
  }

  @override
  String get editProfileBioLabel => '自我介绍';

  @override
  String get editProfileBioHelper => '简单介绍自己或你的创作风格';

  @override
  String get editProfileBioHint => '例如：喜欢创作奇幻、病娇与沉浸式恋爱角色。';

  @override
  String get editProfileUserNotFound => '找不到用户';

  @override
  String get editProfileGenerateIdFailed => '生成玩家 ID 失败，请再试一次';

  @override
  String get editProfileSignedInUserNotFound => '找不到当前登录的用户';

  @override
  String editProfileAvatarReadFailed(int statusCode) {
    return '读取头像失败，状态码：$statusCode';
  }

  @override
  String editProfileAvatarFileNotFound(String path) {
    return '找不到所选的头像文件：$path';
  }

  @override
  String get editProfileAvatarEmpty => '头像图片数据为空';

  @override
  String get chatPageSendFailed => '发送失败，请稍后再试';

  @override
  String get chatPageRegenerateFailed => '重新生成失败，原来的消息已保留，请再试一次。';

  @override
  String get chatPageRegenerating => '正在重新思考...';

  @override
  String get chatPageThinkingTooLong => '他似乎在沉思，请稍后再试……';

  @override
  String get chatPageAlreadyReplying => '他正在回复中，请稍等一下，不要重复发送';

  @override
  String get chatPageMediaUploadFailed => '媒体上传失败，请再试一次';

  @override
  String get chatPageReportReceived => '感谢你的反馈，我们会尽快确认';

  @override
  String chatPageMessagesDeleted(int count) {
    return '已成功删除 $count 条消息';
  }

  @override
  String chatPageSelectPhotoFailed(String error) {
    return '无法选择照片：$error';
  }

  @override
  String get chatPageRecordingNotFound => '找不到录音文件';

  @override
  String get chatPageRecordingEmpty => '录音文件是空的';

  @override
  String chatPageAudioPlaybackFailed(String error) {
    return '播放音频失败：$error';
  }

  @override
  String get chatPageMicrophonePermissionRequired => '需要麦克风权限才能录音';

  @override
  String chatPageStartRecordingFailed(String error) {
    return '无法开始录音：$error';
  }

  @override
  String get chatPageRecordingCreationFailed => '录音文件创建失败，请重新录制';

  @override
  String chatPageRecordingFailed(String error) {
    return '录音失败：$error';
  }

  @override
  String get chatPageRecordingNotFoundRetry => '找不到录音文件，请重新录制';

  @override
  String get chatPageRecordingEmptyRetry => '录音文件是空的，请重新录制';

  @override
  String get chatPageNoRecordingToSend => '没有可发送的录音';

  @override
  String chatPagePointCost(int count) {
    return '$count 点';
  }

  @override
  String get chatPageVoiceUploading => '语音上传中……';

  @override
  String get chatPageChangeWatermarkColor => '更换水印颜色';

  @override
  String chatPageMinutesSeconds(int minutes, int seconds) {
    return '$minutes 分 $seconds 秒';
  }

  @override
  String chatPageSeconds(int seconds) {
    return '$seconds 秒';
  }

  @override
  String get characterEditSelectSupportingCharacter => '请选择配角。';

  @override
  String get characterEditSelectGender => '请选择角色性别。';

  @override
  String get characterEditCharacterSettings => '角色设置';

  @override
  String get characterEditWorldview => '世界观';

  @override
  String get characterEditSettingsMinLength => '角色设置至少需要填写 10 个字。';

  @override
  String get characterEditWorldviewMinLength => '世界观至少需要填写 20 个字。';

  @override
  String get characterEditSupportingCharacters => '配角';

  @override
  String get characterEditCharacterImage => '角色图片';

  @override
  String get characterEditWorldviewHint => '描述世界背景、历史、时代、地区、势力、制度、科技、魔法与世界规则。';

  @override
  String get characterEditSettingsHint =>
      '描述角色个性、价值观、思考方式、情绪反应、行为习惯、说话方式与核心信念。';

  @override
  String get characterEditUnknownCharacter => '未知角色';

  @override
  String get characterEditEditSupportingCharacter => '编辑配角';

  @override
  String get characterEditAddSupportingCharacter => '新增配角';

  @override
  String get characterEditSupportingCharacterName => '配角名称';

  @override
  String get characterEditGender => '性别';

  @override
  String get characterEditMale => '男性';

  @override
  String get characterEditFemale => '女性';

  @override
  String get characterEditOther => '其他';

  @override
  String get characterEditAge => '年龄';

  @override
  String get characterEditIdentityOccupation => '身份／职业';

  @override
  String get characterEditRelationshipWithMain => '与主角色的关系';

  @override
  String get characterEditRelationshipHint => '描述与主角色的过往、立场、情感、秘密与目前关系。';

  @override
  String get characterEditCharacterProfile => '人物设置';

  @override
  String get characterEditCharacterProfileHint =>
      '描述个性、外貌、习惯、价值观、能力、喜好、雷区与重要经历。';

  @override
  String get characterEditSpeakingStyle => '说话语气';

  @override
  String get characterEditSpeakingStyleHint => '例如：语速快、爱吐槽、说话直接。';

  @override
  String get characterEditSupportingNameRequired => '请填写配角名称。';

  @override
  String get characterEditSupportingGenderRequired => '请选择配角性别。';

  @override
  String get characterEditProfileRequired => '请填写人物设置。';

  @override
  String get characterEditRelationshipTooLong => '与主角色的关系已超过 1,500 个字。';

  @override
  String get characterEditProfileTooLong => '人物设置已超过 1,500 个字。';

  @override
  String get characterEditSave => '保存';

  @override
  String get characterEditAdd => '新增';

  @override
  String get creatorProfileNoBio => '尚未填写自我介绍';

  @override
  String get creatorProfileNoBioHint => '这位创作者还没有留下介绍。';

  @override
  String get creatorProfileNoCreatorMoments => '创作者还没有发布动态';

  @override
  String get creatorProfileNoCreatorMomentsHint => '以创作者本人身份发布的公开内容会显示在这里。';

  @override
  String get creatorProfileNoCharacterMoments => '旗下角色还没有发布动态';

  @override
  String get creatorProfileNoCharacterMomentsHint => '旗下公开角色发布的内容会显示在这里。';

  @override
  String get creatorProfileNoPublicMoments => '还没有公开动态';

  @override
  String get creatorProfileNoPublicMomentsHint => '创作者本人和旗下角色发布的公开动态会显示在这里。';

  @override
  String get creatorProfilePublicWorks => '公开作品';

  @override
  String get creatorProfileLikesReceived => '获得喜欢';

  @override
  String get creatorProfileFollow => '关注';

  @override
  String get creatorProfileFollowing => '已关注';

  @override
  String get creatorProfileUnfollowed => '已取消关注';

  @override
  String creatorProfileFollowedCreator(String creatorName) {
    return '已关注 $creatorName';
  }

  @override
  String get creatorProfileOperationFailed => '操作失败，请稍后再试';

  @override
  String creatorProfileWorksLoadFailed(String error) {
    return '读取作品失败：$error';
  }

  @override
  String get characterProfileShareInvitation => '一封来自《恋恋拾光》的相遇邀请';

  @override
  String characterProfileShareCreator(String creatorName) {
    return '创作者：$creatorName';
  }

  @override
  String characterProfileShareMessage(String characterName) {
    return '在《恋恋拾光》搜索“$characterName”，开始这段只属于你们的故事。';
  }

  @override
  String get characterProfileInvitationLabel => '角色邀请卡';

  @override
  String characterProfileCardCreator(String creatorName) {
    return '创作者  $creatorName';
  }

  @override
  String get characterProfileCardSearchHint => '搜索角色，开始相遇';

  @override
  String get characterProfileScanToDownload => '扫描下载';

  @override
  String characterProfileShareTitle(String characterName) {
    return '分享角色“$characterName”';
  }

  @override
  String characterProfileShareSubject(String characterName) {
    return '来《恋恋拾光》认识 $characterName';
  }

  @override
  String get characterProfileShareFailed => '邀请卡生成失败，请稍后再试';

  @override
  String get characterProfilePrivateShareUnavailable => '私人角色目前无法分享';

  @override
  String get characterProfileShareCard => '分享邀请卡';

  @override
  String get characterProfileShareCharacter => '分享角色';

  @override
  String get characterProfileReportCharacter => '举报角色';

  @override
  String get characterProfileTranslate => '翻译';

  @override
  String get loginMethodInfoTooltip => '登录方式说明';

  @override
  String get characterEditCoreSetting => '角色核心设置';

  @override
  String get characterEditCoreSettingHint =>
      '请描述角色的个性、行为模式、待人互动方式及说话语气。\n\n例如：他外表冷淡寡言，实际十分细心。与陌生人保持距离，面对喜欢的人会用行动照顾对方，说话简短直接，不会使用过度甜腻或轻浮的称呼。';

  @override
  String get characterEditNameDescription => '这是角色公开显示的名称，完成创建后系统会自动生成角色用户名。';

  @override
  String get characterEditNameHint => '请输入角色名称';

  @override
  String get characterEditAgeDescription => '设置角色的年龄，也可以依世界观填写外表年龄。';

  @override
  String get characterEditAgeHint => '例如：25';

  @override
  String get characterEditOccupationDescription => '角色目前的身份或职业，例如学生、医生、骑士或企业家。';

  @override
  String get characterEditBirthdayDescription => '设置角色的生日，可填写四位数或使用斜线分隔月份与日期。';

  @override
  String get characterEditBirthdayHint => '例如：0825 或 08/25';

  @override
  String get characterEditHeightDescription => '设置角色的身高，单位为厘米。';

  @override
  String get characterEditHeightHint => '例如：182';

  @override
  String get characterEditGenderDescription => '系统会依照角色性别使用合适的代名词。';

  @override
  String get characterEditAppearanceDescription => '描述角色的五官、发型、穿着与其他外貌特征。';

  @override
  String get characterEditPlayerIdentityDescription =>
      '设置玩家在故事中的身份，例如助理、同学或青梅竹马。';

  @override
  String get characterEditWorldviewDescription =>
      '描述故事发生的时代、地点、社会背景与特殊规则。此内容将公开显示于角色页的“角色简介”，请避免填写不希望玩家提前得知的秘密或剧情。';

  @override
  String get characterEditStorySummaryDescription => '用一句话简短介绍这段故事，方便快速了解角色情境。';

  @override
  String get characterEditStorySummaryHint => '例如：与冷面医生从契约关系开始的恋爱故事';

  @override
  String get characterEditInitialStoryDescription => '玩家第一次进入聊天室时，会先看到的故事情境。';

  @override
  String get characterEditFirstLineDescription => '角色第一次见到玩家时说出的第一句话。';

  @override
  String get characterEditCustomStatusBar => '剧情状态栏（选填）';

  @override
  String get characterEditCustomStatusBarDescription =>
      '仅应用于剧情模式与沉浸模式。可设置回复结尾固定显示的角色状态、地点、服装或关系信息；留空时不会生成状态栏。';

  @override
  String get characterProfileCharacterIntro => '角色简介';

  @override
  String get characterProfileNoIntroduction => '创作者尚未填写角色简介';

  @override
  String get characterProfileViewMore => '查看更多';

  @override
  String get characterProfileCollapse => '收起';

  @override
  String get characterEditSelectedTagOrder => '拖动已选标签以调整显示顺序';

  @override
  String get mailActivityGiftFallback => '活动礼物';

  @override
  String get mailFilterAll => '全部';

  @override
  String get mailFilterCollected => '珍藏';

  @override
  String get mailCollectedEmptyTitle => '目前还没有收藏信件';

  @override
  String get mailCollectedEmptyHint => '打开想珍藏的信件，点击右上角收藏即可。';

  @override
  String get mailQixiLimitedBadge => '七夕限定';

  @override
  String get mailQixiThreeDayPromise => '恋恋七夕・三日之约';

  @override
  String mailQixiFromCharacter(String characterName) {
    return '来自 $characterName 的七夕信';
  }

  @override
  String mailFromCharacter(String characterName) {
    return '来自 $characterName';
  }

  @override
  String get mailQixiCollectionLabel => '2026 七夕限定收藏';

  @override
  String get mailShareGenerating => '正在制作分享图片……';

  @override
  String mailShareQixiMessage(String characterName) {
    return '我收到了 $characterName 写来的七夕限定信';
  }

  @override
  String get mailShareDefaultMessage => '来自《恋恋拾光》的信件';

  @override
  String get mailShareImageFailed => '分享图片生成失败，请稍后再试';

  @override
  String get mailCollectedSuccess => '已收藏这封信';

  @override
  String get mailCollectedCancelled => '已取消收藏';

  @override
  String get mailCollectedUpdateFailed => '收藏状态更新失败，请稍后再试';

  @override
  String get mailRemoveCollectionTooltip => '取消收藏';

  @override
  String get mailAddCollectionTooltip => '收藏信件';

  @override
  String get mailShareTooltip => '分享信件';

  @override
  String mailQixiDayNumber(int day) {
    return '第 $day 日';
  }

  @override
  String get mailQixiDetailTitle => '七夕限定信件';

  @override
  String get mailQixiShareTooltip => '分享七夕信件';

  @override
  String get qixiMaxThreeFriends => '本次活动最多只能选择 3 位好友角色';

  @override
  String get qixiLoginRequired => '请先登录后再参加七夕活动';

  @override
  String get qixiOutsideEventPeriod => '目前不在七夕活动期间';

  @override
  String get qixiSelectAtLeastOne => '请先选择至少一位好友角色';

  @override
  String get qixiMysteryCharacter => '神秘角色';

  @override
  String qixiOpeningStory(String characterName) {
    return '（七夕将近，沉睡在夜色深处的星河悄然苏醒。散落的星光沿着天际缓缓汇聚，像是在等待两个愿意赴约的人，写下彼此的名字。）\n\n（传说，鹊桥只会为真正想要相见的人亮起。当你与「$characterName」的名字同时出现在星河之上，一道微光穿过夜幕，落进这间只属于你们的聊天室。）\n\n（从此刻起，你们拥有了一场「七夕三日之约」。不必连续，也不必刻意准备盛大的告白；只要在活动期间，选择三个不同的日子回到这里，与对方分享一句问候、一段心情，或一件今天发生的小事。）\n\n（每一次成功相遇，都会让鹊桥上的一点星光亮起。当三日星光全部点亮，这些散落在对话里的心意与回忆，将在第三个完成日结束后，化为一封只写给你的七夕限定信件。）\n\n（此刻，第一缕星光已经落下。鹊桥的另一端，「$characterName」似乎也收到了这场约定。）\n\n——七夕三日之约，现在开始。';
  }

  @override
  String get qixiRoomOpenedLastMessage => '七夕三日之约已开启';

  @override
  String get qixiCompanionSlotsFull => '七夕同行名额已经选满了';

  @override
  String get qixiSingleRoomOpened => '七夕专属聊天室已开启';

  @override
  String qixiMultipleRoomsOpened(int count) {
    return '$count 间七夕专属聊天室已开启';
  }

  @override
  String get qixiCreateRoomFailed => '创建七夕聊天室失败，请稍后再试';

  @override
  String get qixiEventStartsAt => '活动将于 8/19 00:00 开始';

  @override
  String get qixiEventActiveUntil => '活动进行中・8/26 23:59 截止';

  @override
  String get qixiEventEnded => '本次七夕活动已结束';

  @override
  String get qixiEventHeroTitle => '恋恋七夕・与你共赴鹊桥';

  @override
  String get qixiCharacterSelected => '已选定';

  @override
  String get qixiFriendListLoadFailed => '好友名单读取失败，请稍后再试';

  @override
  String get qixiNoFriendCharacters => '目前还没有好友角色';

  @override
  String get qixiNoFriendCharactersHint => '先去邂逅喜欢的角色，再回来共赴鹊桥吧！';

  @override
  String get qixiLoadingCharacter => '正在读取角色资料……';

  @override
  String get qixiEventPageTitle => '七夕限定活动';

  @override
  String get qixiEventRules =>
      '活动期间任选 3 个不同日期，在七夕限定聊天室发送消息并成功收到角色回复，即可点亮三日星光。限定信件将在第三个完成日结束后寄出。活动日期与每日进度均以台湾时间（UTC+8）为准。';

  @override
  String qixiSelectCompanions(int count) {
    return '选择同行角色（$count/3）';
  }

  @override
  String get qixiSelectionLockedHint => '最多可选择 3 位已添加好友的角色；选定后不可更换。';

  @override
  String get qixiConfirmCompanions => '确认同行角色';

  @override
  String get encounterDailyQuote1 => '今天，也许会遇见新的故事。';

  @override
  String get encounterDailyQuote2 => '今天，让心动先开口。';

  @override
  String get encounterDailyQuote3 => '今天，也许有人正等着与你相遇。';

  @override
  String get encounterDailyQuote4 => '今天，试着走进一段新的故事。';

  @override
  String get encounterDailyQuote5 => '今天，会遇见怎样的心动呢？';

  @override
  String get encounterDailyQuote6 => '今天，也替自己留一点期待。';

  @override
  String get encounterDailyQuote7 => '今天，新的相遇正在发生。';

  @override
  String get encounterDailyQuote8 => '今天，也许命运会带来一点惊喜。';

  @override
  String get encounterDailyQuote9 => '今天，让一场相遇慢慢开始。';

  @override
  String get encounterDailyQuote10 => '今天，也许会有人让你停下脚步。';

  @override
  String get encounterDailyQuote11 => '今天，想遇见什么样的人？';

  @override
  String get encounterDailyQuote12 => '今天，别错过悄悄靠近的缘分。';

  @override
  String get encounterJoinedToday => '今天加入恋恋拾光';

  @override
  String get encounterPopularChats => '最近很多人在聊天';

  @override
  String get qixiBannerActiveUntil => '限时开启・8/26 23:59 截止';

  @override
  String get qixiBannerStartsAt => '8/19 限定开启';

  @override
  String get encounterRecentlyArrived => '最近来到恋恋拾光';

  @override
  String get encounterRecentlyArrivedPlain => '最近来到恋恋拾光';

  @override
  String get encounterViewMore => '查看更多';

  @override
  String get encounterLovePrompt => '今天想谈什么恋爱？';

  @override
  String get encounterNoCharacters => '目前还没有角色';

  @override
  String get encounterAllLoveTags => '全部恋爱标签';

  @override
  String get chatQixiLetterSent => '限定信件已寄出';

  @override
  String get chatQixiLetterPendingTonight => '三日星光已点亮・今夜过后寄出信件';

  @override
  String get chatQixiTodayCompleted => '今日星光已点亮';

  @override
  String get chatQixiTodayNotCompleted => '今日尚未完成';

  @override
  String get chatQixiPromiseTitle => '恋恋七夕・三日之约';

  @override
  String chatQixiStarProgress(int count) {
    return '星光 $count/3';
  }

  @override
  String get chatQixiProgressRule =>
      '任选三日完成聊天，即可点亮星光。限定信件将于第三日结束后寄出；每日进度以台湾时间（UTC+8）计算。';

  @override
  String chatQixiDayNumber(int day) {
    return '第 $day 日';
  }

  @override
  String get chatWebPurchaseUnavailable => '网页版目前不提供充值服务，请使用《恋恋拾光》App 购买花花或订阅。';

  @override
  String get chatAiThinkingTimeout => '他似乎在沉思，请稍后再试……';

  @override
  String get chatAiResponseBlocked => '他的思绪似乎受到干扰了，请换个温和的说法再试一次。';

  @override
  String get chatRecordingStartFailed => '无法开始录音，请稍后再试。';

  @override
  String get chatRecordingPlaybackFailed => '播放录音失败，请稍后再试。';

  @override
  String get chatRoomNotReady => '聊天室尚未准备完成，请稍后再试。';

  @override
  String get chatRegenerateLimitReached => '今日重新生成次数已用完';

  @override
  String get chatTypingIndicator => '对方正在输入……';

  @override
  String get chatRegenerateCountSyncFailed => '重新生成成功，但次数同步失败，请稍后刷新。';

  @override
  String get chatRoomNotFound => '找不到这个角色的聊天室';

  @override
  String get momentsSearchTooltip => '搜索拾光墙';

  @override
  String get momentsCreatorNotFound => '找不到这位创作者的资料';

  @override
  String get momentCommentLoadFailed => '留言加载失败，请稍后再试';

  @override
  String get momentCollapseReplies => '收起回复';

  @override
  String momentViewOtherReplies(int count) {
    return '查看其他 $count 条回复';
  }

  @override
  String get momentSwitchCommentIdentity => '切换留言身份';

  @override
  String get momentSendCommentTooltip => '发送留言';

  @override
  String get momentShareCharactersLoadFailed => '读取聊天角色失败，请稍后再试';

  @override
  String get momentReportLoginRequired => '请先登录后再举报帖子';

  @override
  String get momentReportSubmitted => '举报已提交，我们会进行审核';

  @override
  String get momentSelectShareCharacter => '选择一位聊过天的角色分享这则动态';

  @override
  String get momentTagCharacterUnavailable => '这个标记没有链接到角色档案';

  @override
  String get momentCharacterNotFound => '找不到角色资料';

  @override
  String get appUpdateTitle => '发现新版本';

  @override
  String get appUpdateMessage => '恋恋拾光有新的版本可以更新啦。更新后可以获得最新功能与修复。';

  @override
  String get appUpdateLater => '稍后再说';

  @override
  String get appUpdateGo => '前往更新';

  @override
  String get appUpdateCurrentVersion => '当前版本';

  @override
  String get appUpdateLatestVersion => '最新版本';

  @override
  String get appUpdateStoreOpenFailed => '目前无法打开商店页面，请稍后再试。';

  @override
  String get auth_error_requires_recent_login => '登录状态已过期，请重新登录后再更改密码。';

  @override
  String get auth_error_too_many_requests => '尝试次数过多，请稍后再试。';

  @override
  String get auth_error_network_failed => '当前网络连接不稳定，请稍后再试。';

  @override
  String get change_password_failed => '更改密码失败，请稍后再试。';

  @override
  String get change_password_account_not_found => '找不到当前登录账号，请重新登录后再试。';

  @override
  String get change_password_not_password_account => '此账号不是使用邮箱密码登录，无法在此更改密码。';

  @override
  String get change_password_same_as_current => '新密码不能与当前密码相同。';

  @override
  String get change_password_success_title => '密码已更新';

  @override
  String get change_password_success_message => '新的密码已经设置完成，下次登录请使用新密码。';

  @override
  String get change_password_title => '更改密码';

  @override
  String get change_password_security_title => '账号安全';

  @override
  String get change_password_description => '请先输入当前密码完成身份验证，再设置新的登录密码。';

  @override
  String get change_password_current_label => '当前密码';

  @override
  String get change_password_current_required => '请输入当前密码';

  @override
  String get change_password_new_label => '新密码';

  @override
  String get change_password_new_required => '请输入新密码';

  @override
  String get change_password_new_min_length => '新密码至少需要 6 个字符';

  @override
  String get change_password_confirm_label => '确认新密码';

  @override
  String get change_password_confirm_required => '请再次输入新密码';

  @override
  String get change_password_mismatch => '两次输入的新密码不一致';

  @override
  String get change_password_hint => '密码至少需要 6 个字符。更改完成后，其他设备下次重新登录时需使用新密码。';

  @override
  String get character_npc_add => '＋ 新增配角';

  @override
  String character_npc_added_count(int count) {
    return '已加入的配角 $count';
  }

  @override
  String get character_npc_unnamed => '未命名配角';

  @override
  String get character_npc_title => '配角设置';

  @override
  String get character_npc_description => '创建会在故事中登场的重要人物，让角色世界更加完整。';

  @override
  String get character_npc_empty_title => '目前尚未新增配角';

  @override
  String get character_npc_empty_description => '新增后可以在这里查看、编辑与管理配角设置。';

  @override
  String character_npc_age(String age) {
    return '$age岁';
  }

  @override
  String character_npc_relationship_with_main(String relationship) {
    return '与主角色：$relationship';
  }

  @override
  String get character_management_login_required => '请先登录系统';

  @override
  String get character_management_character_tab => '角色';

  @override
  String get character_management_creator_tab => '创作者';

  @override
  String get character_management_blocked_characters_empty =>
      '若你暂停与角色联系，会显示在这里。';

  @override
  String get character_management_blocked_creators_load_failed => '读取封锁创作者失败';

  @override
  String get character_management_blocked_creators_empty => '若你封锁创作者，会显示在这里。';

  @override
  String get character_management_creator_fallback => '创作者';

  @override
  String get character_management_blocked_creator_status => '已封锁创作者';

  @override
  String get character_management_blocked_creator_description =>
      '其公开角色与后续新增角色不会出现在推荐中。';

  @override
  String get character_management_unblock_creator_title => '解除封锁创作者';

  @override
  String character_management_unblock_creator_confirm(String creatorName) {
    return '确定要解除封锁“$creatorName”吗？\n\n解除后，这位创作者及其角色可能会再次出现在推荐内容中。你先前“单独封锁”的角色仍会维持封锁。';
  }

  @override
  String character_management_unblock_creator_success(String creatorName) {
    return '已解除封锁“$creatorName”';
  }

  @override
  String get character_management_unblock_creator_failed => '解除封锁失败，请稍后再试';

  @override
  String get character_management_title => '角色管理';

  @override
  String get character_management_subtitle => '管理暂停联系的角色';

  @override
  String get character_management_character_fallback => '角色';

  @override
  String get character_management_blocked_character_status => '暂停联系中';

  @override
  String get character_management_blocked_character_description =>
      '暂停对话与通知，不会删除相关数据。';

  @override
  String character_management_unblock_character_confirm(String charName) {
    return '确定要解除封锁“$charName”吗？解除后，相关内容可能会再次显示。';
  }

  @override
  String get creator_follow_following_title => '我关注的创作者';

  @override
  String get creator_follow_followers_title => '关注我的玩家';

  @override
  String creator_follow_load_failed(String error) {
    return '读取失败：$error';
  }

  @override
  String get creator_follow_empty_following_title => '还没有关注创作者';

  @override
  String get creator_follow_empty_followers_title => '目前还没有关注者';

  @override
  String get creator_follow_empty_following_description =>
      '在角色档案或创作者工作坊关注喜欢的创作者吧。';

  @override
  String get creator_follow_empty_followers_description => '当其他玩家关注你时，会显示在这里。';

  @override
  String get creator_follow_unknown_player => '未知玩家';

  @override
  String creator_follow_player_id(String playerId) {
    return 'ID：$playerId';
  }

  @override
  String get creator_follow_no_player_id => '尚未设置玩家 ID';

  @override
  String get creator_follow_following => '已关注';

  @override
  String get creator_follow_unfollow_title => '取消关注';

  @override
  String get creator_follow_unfollow_confirm => '确定要取消关注这位创作者吗？';

  @override
  String get creator_follow_unfollow => '取消关注';

  @override
  String interaction_history_load_failed(String error) {
    return '读取失败：$error';
  }

  @override
  String get creator_profile_report_creator => '举报创作者';

  @override
  String get creator_profile_block_creator => '封锁创作者';

  @override
  String get creator_profile_report_login_required => '请先登录后再举报创作者';

  @override
  String get creator_profile_report_self_not_allowed => '无法举报自己的创作者页面';

  @override
  String creator_profile_report_reason_prompt1(String creatorName) {
    return '请选择举报“$creatorName”的原因：';
  }

  @override
  String get creator_profile_report_reason_inappropriate => '不当或违规内容';

  @override
  String get creator_profile_report_reason_harassment => '骚扰、攻击或仇恨内容';

  @override
  String get creator_profile_report_reason_impersonation => '冒充他人或伪造身份';

  @override
  String get creator_profile_report_reason_spam => '垃圾内容或恶意宣传';

  @override
  String get creator_profile_report_success => '已收到举报，感谢你的反馈';

  @override
  String get creator_profile_report_failed => '举报提交失败，请稍后再试';

  @override
  String get creator_profile_block_login_required => '请先登录后再封锁创作者';

  @override
  String get creator_profile_block_self_not_allowed => '无法封锁自己';

  @override
  String creator_profile_block_confirm(String creatorName) {
    return '确定要封锁“$creatorName”吗？\n\n封锁后，你将不会再看到这位创作者的公开页面，目前由其创建的公开角色也会一并加入封锁名单。';
  }

  @override
  String get creator_profile_block_confirm_button => '确认封锁';

  @override
  String creator_profile_block_success(String creatorName) {
    return '已封锁“$creatorName”';
  }

  @override
  String get creator_profile_block_failed => '封锁失败，请稍后再试';

  @override
  String get creator_scene_edit_title_edit => '编辑剧场';

  @override
  String get creator_scene_edit_title_add => '新增剧场';

  @override
  String get creator_scene_edit_heading_edit => '调整这段故事的入口';

  @override
  String get creator_scene_edit_heading_add => '写下一个新的故事入口';

  @override
  String get creator_scene_edit_scene_title_label => '剧场标题';

  @override
  String get creator_scene_edit_scene_title_hint => '例如：雨夜重逢';

  @override
  String get creator_scene_edit_description_label => '场景说明';

  @override
  String get creator_scene_edit_description_hint => '描述故事发生的时间、地点、关系与情境。';

  @override
  String get creator_scene_edit_opening_label => '角色开场';

  @override
  String get creator_scene_edit_opening_hint => '写下角色进入这段剧情时的第一个反应或第一句话。';

  @override
  String get creator_scene_edit_opening_note =>
      '角色开场会作为这段剧场的第一幕；后续对话仍会以角色原本人设为核心继续。';

  @override
  String get creator_scene_edit_save_changes => '保存修改';

  @override
  String get creator_scene_edit_save_scene => '保存剧场';

  @override
  String get creator_scene_edit_error_title_required => '请先填写剧场标题。';

  @override
  String get creator_scene_edit_error_description_required => '请先填写场景说明。';

  @override
  String get creator_scene_edit_error_opening_required => '请先填写角色开场。';

  @override
  String get creator_scene_edit_save_failed => '保存失败，请稍后再试。';

  @override
  String get creator_scene_delete_title => '删除剧场？';

  @override
  String get creator_scene_delete_target_fallback => '这个剧场';

  @override
  String creator_scene_delete_confirm(String sceneTitle) {
    return '确定要删除“$sceneTitle”吗？删除后无法恢复。';
  }

  @override
  String get creator_scene_delete_failed => '删除失败，请稍后再试。';

  @override
  String get creator_scene_empty_title => '还没有创作者剧场';

  @override
  String creator_scene_empty_description(String characterName) {
    return '为 $characterName 写下不同世界线，\n让玩家可以从另一段故事开始。';
  }

  @override
  String get creator_scene_add => '新增剧场';

  @override
  String get creator_scene_unnamed => '未命名剧场';

  @override
  String creator_scene_opening(String opening) {
    return '角色开场：$opening';
  }

  @override
  String get creator_scene_edit => '编辑';

  @override
  String get creator_scene_delete => '删除';

  @override
  String get creator_scene_title => '创作者剧场';

  @override
  String get creator_scene_character_unavailable => '目前无法读取角色资料。';

  @override
  String get creator_scene_load_failed => '剧场读取失败，请稍后再试。';

  @override
  String get creator_scene_heading => '为角色创建不同故事入口';

  @override
  String get custom_scene_edit_heading_edit => '调整这段只属于你的故事';

  @override
  String get custom_scene_edit_heading_add => '写下一个只属于这间聊天室的故事';

  @override
  String get custom_scene_edit_description_hint => '描述故事发生的时间、地点、关系与你想开始的情境。';

  @override
  String get custom_scene_edit_note =>
      '自行创建的剧场没有预设角色开场。开始后，角色会按照场景说明与原本人设进入故事。';

  @override
  String get moment_create_no_mentionable_characters => '目前没有可以标记的角色。';

  @override
  String get moment_create_mention_my_characters => '标记我的角色';

  @override
  String get moment_create_no_matching_characters => '找不到符合的角色';

  @override
  String get moment_create_my_character => '我的角色';

  @override
  String get moment_create_friend_character => '好友角色';

  @override
  String get moment_create_public_visibility_hint => '动态将显示在拾光墙上';

  @override
  String get moment_create_private_visibility_hint => '仅在专属范围内可见';

  @override
  String get moment_create_add_image => '添加图片';

  @override
  String get moment_create_mention_character => '提及角色';

  @override
  String get moment_edit_content_hint => '分享你的心情...';

  @override
  String get moment_forward_chat_preview => '【转发了一条动态】';

  @override
  String get feedback_image_too_large => '图片大小不能超过 10 MB';

  @override
  String get feedback_image_pick_failed => '无法选择图片，请稍后再试';

  @override
  String get feedback_category_general => '一般问题';

  @override
  String get feedback_category_bug => 'Bug 反馈';

  @override
  String get feedback_category_suggestion => '功能建议';

  @override
  String get feedback_category_flower => '花花点数问题';

  @override
  String get feedback_category_payment => '充值／付款问题';

  @override
  String get feedback_category_ai_reply => 'AI 回复异常';

  @override
  String get feedback_category_character_report => '角色举报';

  @override
  String get feedback_category_moment_report => '帖子举报';

  @override
  String get feedback_screenshot_required_error => '此类问题请附上画面截图，方便我们确认情况';

  @override
  String get feedback_login_required => '请先登录后再提交反馈';

  @override
  String get feedback_mail_received_title => '【工单已创建】已收到你的反馈';

  @override
  String feedback_mail_received_body(String caseNumber) {
    return '我们已收到你的反馈，会尽快协助确认。\n\n工单编号：$caseNumber\n\n若客服有进一步回复，会再通过恋恋拾光信箱通知你。';
  }

  @override
  String get feedback_submit_success => '反馈已成功提交，谢谢你的意见！';

  @override
  String get feedback_submit_failed => '提交失败，请确认网络后再试';

  @override
  String get feedback_category_section_title => '问题类型';

  @override
  String get feedback_reported_content_title => '被举报的内容';

  @override
  String get feedback_screenshot_required_title => '问题截图（必填）';

  @override
  String get feedback_image_optional_title => '附加图片（选填）';

  @override
  String get feedback_screenshot_required_description =>
      '请附上问题发生时的画面截图，方便官方确认实际情况。';

  @override
  String get feedback_image_optional_description => '若有相关画面，也可以附上截图协助官方确认。';

  @override
  String get feedback_footer_message => '您的意见将帮助我们持续优化游戏体验，谢谢您！';

  @override
  String get feedback_select_image_semantics => '选择反馈图片';

  @override
  String get feedback_opening_gallery => '正在打开相册…';

  @override
  String get feedback_select_image_upload => '点击此处选择图片上传';

  @override
  String get feedback_image_requirements => '支持 JPG、PNG，单张不超过 10 MB';

  @override
  String get feedback_submitting_semantics => '提交中';

  @override
  String get feedback_submit_semantics => '提交反馈';

  @override
  String get feedback_submit_button => '提交';

  @override
  String get feedback_remove_image => '移除图片';

  @override
  String get feedback_selected_image => '已选择图片';

  @override
  String get feedback_change_image => '更换';

  @override
  String get profile_backpack_title => '我的专属背包与特权';

  @override
  String get profile_backpack_total_spent => '目前累计浪漫羁绊';

  @override
  String profile_backpack_total_spent_amount(int amount) {
    return 'NT\$ $amount';
  }

  @override
  String get profile_backpack_physical_gift_status => '实体礼盒解锁状态：';

  @override
  String get profile_backpack_vip_gift_title => '【顶级挚爱】实体 VIP 专属礼盒';

  @override
  String get profile_backpack_vip_gift_contents => '含：专属手写信 + 角色代表娃 + 官方感谢信';

  @override
  String get profile_backpack_edit_shipping_info => '修改收件地址信息';

  @override
  String get profile_backpack_unlock_shipping_info => '已解锁！点击此处填写收件信息';

  @override
  String get profile_backpack_shipping_registered => '您已成功登记收件地址，我们会尽快为您准备！';

  @override
  String profile_backpack_amount_remaining(int amount) {
    return '还差 NT\$ $amount 即可解锁实体大奖！';
  }

  @override
  String get profile_backpack_hint => '小提示：其他外观与头像框可以在背包里查看哦。';

  @override
  String get profile_backpack_close => '关闭';

  @override
  String get profile_physical_gift_title => '【顶级挚爱】实体礼盒解锁';

  @override
  String get profile_physical_gift_description =>
      '感谢玩家对《恋恋拾光》的极致守候！\n请填写以下收件信息，我们将为您寄送专属手写信与角色代表娃娃：';

  @override
  String get profile_physical_gift_recipient_name => '收件人真实姓名';

  @override
  String get profile_physical_gift_phone => '联系电话';

  @override
  String get profile_physical_gift_address => '完整收件地址（含邮政编码）';

  @override
  String get profile_physical_gift_character_name => '想要收到的角色代表娃名字';

  @override
  String get profile_physical_gift_character_hint => '例如：想要的角色名称';

  @override
  String get profile_physical_gift_fill_later => '稍后填写';

  @override
  String get profile_physical_gift_required_error => '请完整填写收件信息与心仪的角色名称哦！';

  @override
  String get profile_physical_gift_submit_success => '收件信息已成功提交！请期待我们的实体惊喜！';

  @override
  String get profile_physical_gift_confirm_submit => '确认提交';

  @override
  String get profile_tooltip_announcement => '公告';

  @override
  String get profile_tooltip_settings => '设置';

  @override
  String get profile_tooltip_backpack => '我的背包';

  @override
  String get profile_backpack_menu_title => '我的背包';

  @override
  String get profile_about_me_title => '关于我';

  @override
  String get profile_tab_bio_title => '自我介绍';

  @override
  String get profile_check_in_done => '已签到';

  @override
  String get profile_check_in => '签到';

  @override
  String get profile_check_in_done_subtitle => '今天已留下足迹';

  @override
  String get profile_check_in_not_done_subtitle => '今日尚未签到';

  @override
  String get profile_likes_label => '喜欢';

  @override
  String get profile_heartbeat_diary_subtitle => '记下心动瞬间';

  @override
  String get profile_create_scene => '创建剧场';

  @override
  String get profile_link_invalid => '链接格式不正确';

  @override
  String get profile_link_open_failed => '无法打开这个链接';

  @override
  String get profile_link_default_name => '我的链接';

  @override
  String get profile_publish_moment_short => '写下此刻';

  @override
  String edit_profile_default_link_name(int index) {
    return '我的链接 $index';
  }

  @override
  String get edit_profile_done => '完成';

  @override
  String get edit_profile_social_links => '社交平台与链接';

  @override
  String get edit_profile_add_link => '新增链接';

  @override
  String get edit_profile_link_name_hint => '链接名称';

  @override
  String get edit_profile_link_url_hint => '输入链接';

  @override
  String get theme_name_starlight => '拾光紫';

  @override
  String get theme_name_sakura => '樱花粉';

  @override
  String get theme_name_ocean => '湛蓝海';

  @override
  String get theme_name_sunset => '夕阳橙';

  @override
  String get theme_name_mint => '薄荷森';

  @override
  String get theme_name_midnight => '深夜模式';

  @override
  String get theme_name_custom => '自定义色彩';

  @override
  String get theme_selection_choose_theme => '选择主题色';

  @override
  String get theme_selection_title => '更换氛围';

  @override
  String get theme_selection_description => '挑选你喜欢的主题色，让恋恋拾光更像你的样子。';

  @override
  String get theme_selection_preview => '预览效果';

  @override
  String get theme_selection_characters => '角色';

  @override
  String get theme_selection_posts => '动态';

  @override
  String theme_selection_previewing(String themeName) {
    return '当前预览：$themeName';
  }

  @override
  String get theme_selection_apply => '应用主题';

  @override
  String get theme_selection_restore_default => '恢复默认';

  @override
  String get theme_selection_choose_color => '挑选你的专属色彩';

  @override
  String theme_selection_applied(String themeName) {
    return '已应用“$themeName”';
  }

  @override
  String get welcome_guide_help => '游玩指南';

  @override
  String get welcome_guide_start => '开始旅程';

  @override
  String get welcome_guide_next => '下一步';

  @override
  String get welcome_guide_welcome_title => '欢迎来到《恋恋拾光》';

  @override
  String get welcome_guide_welcome_description =>
      '在这里，每一次相遇，都可能成为一段难忘的故事。希望《恋恋拾光》能陪伴你，创造属于你们的美好回忆。';

  @override
  String get welcome_guide_chat_title => '聊天模式';

  @override
  String get welcome_guide_chat_description => '《恋恋拾光》提供多种聊天模式，每种模式都有不同的互动体验。';

  @override
  String get welcome_guide_daily_title => '日常模式';

  @override
  String get welcome_guide_daily_description => '陪伴彼此、分享生活，享受轻松自在的聊天时光。';

  @override
  String get welcome_guide_story_title => '剧情模式';

  @override
  String get welcome_guide_story_description => '推进角色故事，解锁更多专属剧情与互动。';

  @override
  String get welcome_guide_immersive_title => '沉浸模式';

  @override
  String get welcome_guide_immersive_description => '体验更投入、更有临场感的对话。';

  @override
  String get welcome_guide_chat_more => '更多聊天模式介绍，可在“游戏说明”中查看。';

  @override
  String get welcome_guide_encounter_title => '邂逅';

  @override
  String get welcome_guide_encounter_description =>
      '每位角色都拥有独特的个性、故事与声音。遇见喜欢的角色后，可以添加好友，与其聊天互动、分享生活，一起创造属于你们的回忆。';

  @override
  String get welcome_guide_more_title => '更多内容';

  @override
  String get welcome_guide_more_description =>
      '还有收藏、创作者、商城等丰富功能，欢迎前往“游戏说明”了解更多。';

  @override
  String preference_selection_max_error(int count) {
    return '最多选择 $count 个偏好。';
  }

  @override
  String get preference_selection_save_failed => '目前无法保存偏好，请稍后再试。';

  @override
  String get preference_selection_title => '你想遇见怎样的人？';

  @override
  String get preference_selection_description => '选择 3～5 个你喜欢的类型，恋恋会先从这里开始认识你。';

  @override
  String get preference_selection_recommendation_note =>
      '之后也会根据你的实际互动，慢慢调整更适合你的推荐。';

  @override
  String get preference_selection_selected => '已选';

  @override
  String get preference_selection_start => '就从这里开始';

  @override
  String get preference_group_personality => '性格气质';

  @override
  String get preference_group_relationship_age => '关系・年龄感';

  @override
  String get preference_group_story => '故事氛围';

  @override
  String get preference_tag_gentle => '温柔';

  @override
  String get preference_tag_cold => '高冷';

  @override
  String get preference_tag_scheming => '腹黑';

  @override
  String get preference_tag_tsundere => '傲娇';

  @override
  String get preference_tag_loyal => '忠犬';

  @override
  String get preference_tag_yandere => '病娇';

  @override
  String get preference_tag_mysterious => '神秘';

  @override
  String get preference_tag_healing => '治愈';

  @override
  String get preference_tag_gap_moe => '反差感';

  @override
  String get preference_tag_older => '年上';

  @override
  String get preference_tag_younger => '年下';

  @override
  String get preference_tag_ceo => '霸总';

  @override
  String get preference_tag_school => '校园';

  @override
  String get preference_tag_workplace => '职场';

  @override
  String get preference_tag_ancient => '古风';

  @override
  String get preference_tag_nonhuman => '非人';

  @override
  String get encounter_load_failed => '邂逅数据加载失败，请稍后再试。';

  @override
  String get encounter_no_available_characters => '目前还没有可以邂逅的角色';

  @override
  String get encounter_category_empty => '这个分类目前还没有角色';

  @override
  String get encounter_category_all => '全部';

  @override
  String get encounter_category_new_characters => '新角色';

  @override
  String get encounter_category_xianxia => '仙侠';

  @override
  String get encounter_category_childhood_friend => '青梅竹马';

  @override
  String get encounter_category_master_disciple => '师徒';

  @override
  String get encounter_category_sweet_romance => '甜宠';

  @override
  String get encounter_category_other => '其他';

  @override
  String get character_edit_tab_character_settings => '角色设置';

  @override
  String get character_edit_test => '测试';

  @override
  String get character_edit_supporting_basic_info => '基本资料';

  @override
  String get character_edit_supporting_main_setting => '与主角色的设置';

  @override
  String get character_edit_supporting_main_description =>
      '描述这名配角与主角色之间的关系，以及其在故事中的定位。';

  @override
  String get character_edit_banner_preview_hint => '点击图片可预览大图';

  @override
  String get character_edit_main_photo_hint => '第一张图片将作为主要头像';

  @override
  String get character_edit_other_photos => '其他角色照片';

  @override
  String get character_edit_photo_action_hint => '点击照片可预览；点击铅笔图标可编辑照片设置';

  @override
  String character_edit_over_limit_warning(String label, String count) {
    return '$label 已超出 $count 字，请修改后再发布。';
  }

  @override
  String get memo_notification_channel_name => '备忘录提醒';

  @override
  String get memo_notification_channel_description => '由角色提醒玩家已设置的备忘事项';

  @override
  String memo_notification_title(String characterName) {
    return '$characterName 提醒你';
  }

  @override
  String memo_notification_tsundere(String memoContent) {
    return '我才不是担心你，只是怕你忘记而已。今天别忘了：$memoContent';
  }

  @override
  String memo_notification_dominant(String memoContent) {
    return '行程已经替你记好了，准时完成。今天别忘了：$memoContent';
  }

  @override
  String memo_notification_yandere(String memoContent) {
    return '不可以忘记哦，我可是会一直记得的。今天别忘了：$memoContent';
  }

  @override
  String memo_notification_gentle(String memoContent) {
    return '怕你忙着忙着就忘了，所以想提醒你一下。今天别忘了：$memoContent';
  }

  @override
  String memo_notification_cold(String memoContent) {
    return '提醒你一件事。今天别忘了：$memoContent';
  }

  @override
  String memo_notification_sunny(String memoContent) {
    return '嘿，今天还有一件重要的事哦！别忘了：$memoContent';
  }

  @override
  String memo_notification_lazy(String memoContent) {
    return '虽然很想继续躺着，但还是得提醒你。今天别忘了：$memoContent';
  }

  @override
  String memo_notification_older(String memoContent) {
    return '乖，今天的事情别忘记了。记得：$memoContent';
  }

  @override
  String memo_notification_younger(String memoContent) {
    return '我有乖乖帮你记住哦！今天别忘了：$memoContent';
  }

  @override
  String memo_notification_mechanical(String memoContent) {
    return '提醒事项已启动。今日任务：$memoContent';
  }

  @override
  String memo_notification_default(String memoContent) {
    return '今天别忘了：$memoContent';
  }

  @override
  String get recommendation_load_failed => '目前无法加载推荐，请稍后再试。';

  @override
  String get recommendation_reload => '重新加载';

  @override
  String get recommendation_empty => '目前还没有可以推荐的角色。';

  @override
  String get recommendation_title => '为你挑选的相遇';

  @override
  String get recommendation_featured_title => '先看看这几位';

  @override
  String get recommendation_featured_subtitle => '会先放最适合你的几个相遇。';

  @override
  String get recommendation_matched_behavior_title => '越来越像你的偏好';

  @override
  String get recommendation_matched_initial_title => '按照你一开始喜欢的方向';

  @override
  String get recommendation_matched_behavior_subtitle =>
      '第 4 天后开始，最近互动会一起影响排序。';

  @override
  String get recommendation_matched_initial_subtitle => '现在先用你刚开始勾选的标签，帮你缩小范围。';

  @override
  String get recommendation_explore_title => '也许你会喜欢';

  @override
  String get recommendation_explore_subtitle => '保留一些随机探索，让你也能偶尔遇见不一样的人。';

  @override
  String get recommendation_refreshing => '正在为你整理新的相遇……';

  @override
  String get recommendation_badge_for_you => '为你推荐';

  @override
  String get recommendation_badge_featured => '精选相遇';

  @override
  String get recommendation_badge_explore => '探索';

  @override
  String get recommendation_default_occupation_hint => '点开看看，也许刚好就是你下一次心动。';

  @override
  String get recommendation_explore_fallback => '换个方向，也许会刚好对上你的心动点。';

  @override
  String get recommendation_behavior_hint_similar_type => '最近常停留在这类角色';

  @override
  String get recommendation_behavior_hint_forming => '最近互动偏好正在慢慢成形';

  @override
  String get recommendation_behavior_hint_recent => '按照你最近的互动为你整理';

  @override
  String recommendation_reason_liked_tags(String tags) {
    return '因为你喜欢・$tags';
  }

  @override
  String get recommendation_reason_popular => '最近也有不少人点进去看看';

  @override
  String get recommendation_reason_default => '也许会是你下一次刚好的相遇';

  @override
  String get scene_delete_title => '删除剧场？';

  @override
  String scene_delete_content(String title) {
    return '确定要删除“$title”吗？删除后无法恢复。';
  }

  @override
  String get scene_unnamed => '未命名剧场';

  @override
  String get scene_cancel => '取消';

  @override
  String get scene_delete => '删除';

  @override
  String get scene_delete_failed => '删除失败，请稍后再试。';

  @override
  String get scene_start_failed => '目前无法开始剧场，请稍后再试。';

  @override
  String get scene_end_title => '结束剧场？';

  @override
  String get scene_end_content => '结束后会回到一般聊天，但目前的对话记录不会被删除。';

  @override
  String get scene_end_action => '结束剧场';

  @override
  String get scene_ended => '剧场已结束';

  @override
  String get scene_end_failed => '目前无法结束剧场，请稍后再试。';

  @override
  String get scene_active_label => '目前正在进行';

  @override
  String scene_opening(String opening) {
    return '角色开场：$opening';
  }

  @override
  String get scene_edit => '编辑';

  @override
  String get scene_start => '开始剧场';

  @override
  String get scene_creator_load_failed => '创作者剧场读取失败。';

  @override
  String get scene_creator_empty_title => '目前还没有创作者剧场';

  @override
  String get scene_creator_empty_body => '这个角色的创作者还没有创建额外故事。';

  @override
  String get scene_custom_load_failed => '自行创建剧场读取失败。';

  @override
  String get scene_custom_empty_title => '还没有自己的剧场';

  @override
  String get scene_custom_empty_body => '为这间聊天室创建一段只属于你的故事。';

  @override
  String get scene_add => '新增剧场';

  @override
  String get scene_title => '剧场';

  @override
  String get scene_tab_creator => '创作者剧场';

  @override
  String get scene_tab_custom => '自行创建';

  @override
  String get chat_book_player => '玩家';

  @override
  String get chat_book_title => '对话记录';

  @override
  String get chat_book_export_pdf => '导出 PDF';

  @override
  String get chat_book_brand => '— 恋恋拾光';

  @override
  String get chat_book_change_cover => '更换封面';

  @override
  String get chat_book_cover_subtitle => '与你的拾光 · 对话纪念书';

  @override
  String get chat_book_choose_cover => '选择纪念书封面';

  @override
  String get chat_book_initial_story => '初始故事';

  @override
  String chat_book_transcript_title(String characterName) {
    return '$characterName · 对话记录';
  }

  @override
  String chat_book_continuation(String name) {
    return '$name · 续';
  }

  @override
  String get chat_book_previous_page => '上一页';

  @override
  String get chat_book_next_page => '下一页';

  @override
  String get chat_book_photo_message => '〔照片〕';

  @override
  String get chat_book_audio_message => '〔语音消息〕';

  @override
  String get chat_book_generic_message => '〔消息〕';

  @override
  String chat_book_export_failed(String error) {
    return '导出 PDF 失败：$error';
  }

  @override
  String email_policy_open_failed(String title) {
    return '无法打开$title，请确认网络后再试。';
  }

  @override
  String email_policy_read_instruction(String title) {
    return '请先打开并阅读完整$title。阅读后回到《恋恋拾光》，即可点击“我已阅读并同意”。';
  }

  @override
  String get email_policy_opening => '正在打开……';

  @override
  String email_policy_read_full(String title) {
    return '阅读完整$title';
  }

  @override
  String email_policy_opened_ready(String title) {
    return '已打开$title，可以确认同意。';
  }

  @override
  String email_policy_not_opened(String title) {
    return '尚未打开$title。';
  }

  @override
  String get email_policy_cancel_login => '取消登录';

  @override
  String get email_policy_agree => '我已阅读并同意';

  @override
  String get email_policy_status_check_failed => '目前无法确认条款状态，请稍后再试。';

  @override
  String get email_policy_login_notice => '首次登录或条款更新时，系统将请您阅读并同意服务条款及隐私政策。';

  @override
  String get email_policy_refresh => '刷新';

  @override
  String get email_policy_page_load_failed => '页面加载失败';

  @override
  String get email_policy_check_network => '请确认网络连接后再试一次。';

  @override
  String get email_policy_reload => '重新加载';

  @override
  String get login_method_info_google_title => 'Google 快速登录';

  @override
  String get login_method_info_apple_title => 'Apple 登录';

  @override
  String get login_method_info_facebook_title => 'Facebook 登录';

  @override
  String get login_method_info_email_title => '恋恋账号（Email）';

  @override
  String get login_method_info_email_provider => '恋恋账号（Email）';

  @override
  String login_method_info_content(String providerName) {
    return '使用 $providerName 登录《恋恋拾光》。\n\n请注意：\n\n• $providerName 与其他登录方式为不同账号系统。\n\n• 若使用 $providerName 创建账号，请持续使用相同方式登录。\n\n• 角色资料、聊天记录与购买内容不会与其他登录方式互通。\n\n建议首次登录后持续使用相同的登录方式，以避免创建不同账号而导致数据无法共用。';
  }

  @override
  String get login_method_info_got_it => '知道了';

  @override
  String creator_studio_delete_failed(String error) {
    return '删除失败：$error';
  }

  @override
  String get creator_studio_subtitle => '收藏灵感，整理角色，慢慢完成你的作品';

  @override
  String creator_studio_load_failed(String error) {
    return '工作室读取失败：$error';
  }

  @override
  String get creator_studio_add_character => '新增角色';

  @override
  String get creator_studio_public_title => '公开角色';

  @override
  String get creator_studio_public_subtitle => '已上架，可被其他玩家认识';

  @override
  String get creator_studio_public_empty => '目前没有公开角色';

  @override
  String get creator_studio_private_title => '私人角色';

  @override
  String get creator_studio_private_subtitle => '只有你自己看得到';

  @override
  String get creator_studio_private_empty => '目前没有私人角色';

  @override
  String get creator_studio_draft_title => '草稿';

  @override
  String get creator_studio_draft_subtitle => '尚未完成的创作';

  @override
  String get creator_studio_draft_empty => '目前没有尚未完成的草稿';

  @override
  String get creator_studio_draft_empty_title => '这里还没有草稿';

  @override
  String get creator_studio_draft_empty_hint => '灵感来了，就先记在这里吧';

  @override
  String get creator_studio_status_public => '已公开';

  @override
  String get creator_studio_status_private => '私人';

  @override
  String get creator_studio_status_draft => '草稿';

  @override
  String get creator_studio_character_load_failed => '角色资料读取失败';

  @override
  String get creator_studio_delete_draft_tooltip => '删除草稿';

  @override
  String get creator_studio_unnamed_creator => '未命名创作者';

  @override
  String get creator_studio_no_bio => '尚未填写自我介绍';

  @override
  String get chat_input_tools => '功能';

  @override
  String get chat_input_expand_tools => '展开功能';

  @override
  String get chat_input_stop => '停止';

  @override
  String get chat_input_send => '发送';

  @override
  String get chat_side_menu_section_chat => '聊天';

  @override
  String get chat_side_menu_section_relationship => '关系';

  @override
  String get chat_side_menu_section_memory => '记忆管理';

  @override
  String get character_navigator_confidential_title => '机密档案';

  @override
  String get character_navigator_unavailable_message =>
      '此角色可能已转为私人、下架、违规封存或删除。';

  @override
  String get character_navigator_got_it => '我知道了';

  @override
  String get character_navigator_load_failed_title => '读取失败';

  @override
  String get character_navigator_load_failed_message => '暂时无法读取角色资料，请稍后再试。';

  @override
  String get character_navigator_confirm => '确定';

  @override
  String get character_profile_add_bookmark => '收藏角色';

  @override
  String get character_profile_remove_bookmark => '取消收藏';

  @override
  String get character_profile_pronoun_female => '她';

  @override
  String get character_profile_pronoun_male => '他';

  @override
  String get character_profile_pronoun_neutral => '它';

  @override
  String get chat_home_pin_limit_reached => '最多可置顶 3 个聊天室，请先取消其他置顶聊天室。';

  @override
  String get chat_home_pinned_success => '已置顶聊天室';

  @override
  String get chat_home_unpinned_success => '已取消置顶';

  @override
  String chat_home_pin_update_failed(String error) {
    return '更新置顶状态失败：$error';
  }

  @override
  String get chat_home_unpin => '取消置顶';

  @override
  String get chat_home_pin => '置顶聊天室';

  @override
  String chat_home_time_label(String time) {
    return '时间：$time';
  }

  @override
  String get main_check_in_already_done => '今天已经签到过啦';

  @override
  String get nav_recommend => '推荐';

  @override
  String get moments_auto_reply_title => '允许 AI 自动回复玩家动态';

  @override
  String get moments_auto_reply_description => '开启后，系统才会安排该角色回复玩家。';

  @override
  String get mailOriginalQuestionLabel => '你原本询问';

  @override
  String get hidden_moments_empty_hint => '暂时还没有被隐藏的动态哦';

  @override
  String get moment_search_unavailable => '搜索暂时无法使用，请稍后再试。';

  @override
  String get moment_search_hint => '搜索公开帖子、角色或创作者';

  @override
  String get moment_search_instruction => '输入帖子内容、角色名称或创作者名称';

  @override
  String get moment_search_no_results => '找不到相关的公开帖子';

  @override
  String get settingsErrorTitle => '发生错误';

  @override
  String get settingsChangePasswordSubtitle => '验证当前密码后设置新的登录密码';

  @override
  String get settingsCreatorGuidelines => '创作者规范';

  @override
  String get settingsPlayGuide => '游玩指南';

  @override
  String get language_selection_subtitle => '选择你习惯使用的语言';

  @override
  String get search_character_hint => '搜索角色、创作者、职业或标签';

  @override
  String get search_character_clear => '清除';

  @override
  String get search_character_recent => '最近搜索';

  @override
  String get search_character_load_failed => '搜索数据加载失败，请稍后再试。';

  @override
  String get search_character_popular => '大家最近都在喜欢';

  @override
  String search_character_result_count(int count) {
    return '找到 $count 位角色';
  }

  @override
  String get shop_tab_monthly => '月卡专区';

  @override
  String shop_joined_days(int days) {
    return '已来到恋恋拾光 $days 天';
  }

  @override
  String get shop_vip_tier_1_title => '初见倾心';

  @override
  String get shop_vip_tier_1_reward => '20 点花花 + 专属新手称号';

  @override
  String get shop_vip_tier_2_title => '微光悸动';

  @override
  String get shop_vip_tier_2_reward => '专属头像框【微光悸动】';

  @override
  String get shop_vip_tier_3_title => '星空呢喃';

  @override
  String get shop_vip_tier_3_reward => '专属聊天气泡 + 50 点花花';

  @override
  String get shop_vip_tier_4_title => '浪漫夕阳';

  @override
  String get shop_vip_tier_4_reward => '专属 App 桌面图标 (Icon)';

  @override
  String get shop_vip_tier_5_title => '怦然心动';

  @override
  String get shop_vip_tier_5_reward => '点击屏幕特效 (Lottie) + 100 点花花';

  @override
  String get shop_vip_tier_6_title => '永恒誓约';

  @override
  String get shop_vip_tier_6_reward => '进阶动态头像框 + 200 点花花';

  @override
  String get shop_vip_tier_7_title => '灵魂交会';

  @override
  String get shop_vip_tier_7_reward => '动态聊天气泡特效 + 专属进阶称号';

  @override
  String get shop_vip_tier_8_title => '专属守候';

  @override
  String get shop_vip_tier_8_reward => '顶级动态名牌 + 500 点花花';

  @override
  String get shop_vip_tier_9_title => '璀璨星河';

  @override
  String get shop_vip_tier_9_reward => '专属进场 Lottie 特效 + 专属客服';

  @override
  String get shop_vip_tier_10_title => '顶级挚爱';

  @override
  String get shop_vip_tier_10_reward => '【实体 VIP 专属礼盒】(手写信+代表娃)';

  @override
  String get shop_vip_total_bond => '累计浪漫羁绊';

  @override
  String get shop_vip_all_unlocked => '您已解锁所有顶级特权！';

  @override
  String shop_vip_next_unlock(int amount) {
    return '再充值 NT\$ $amount 即可解锁下一阶';
  }

  @override
  String get call_connecting => '电话接通中...';

  @override
  String get call_listening_auto_send => '正在聆听...（讲完会自动发送）';

  @override
  String get call_listening_release_to_send => '正在聆听...（松开手指发送）';

  @override
  String call_sending_transcript(String text) {
    return ' $text\n\n（发送中...）';
  }

  @override
  String get help_translation_fallback => '目前尚未提供此语言的游玩指南，暂时显示繁体中文。';

  @override
  String get help_all_categories => '全部';

  @override
  String get help_subtitle_companion => '日常功能与贴心小助手';

  @override
  String get help_subtitle_ai_chat => '聊天、语音与智能互动相关';

  @override
  String get help_subtitle_creation => '角色设置与创作功能相关';

  @override
  String get help_subtitle_explore => '探索角色与游戏内容';

  @override
  String get help_subtitle_care => '温柔陪伴与日常关怀';

  @override
  String get help_subtitle_general => '常见功能与操作说明';

  @override
  String get chat_interact_fun => '趣味玩法';

  @override
  String get memo_notification_permission_missing =>
      '尚未开启通知权限，备忘录仍会保存，但不会显示系统提醒。';

  @override
  String memo_saved_with_reminder(String characterName) {
    return '备忘录已保存，$characterName 会提醒你！';
  }

  @override
  String get memo_saved_without_notification => '备忘录已保存，但尚未开启通知权限。';

  @override
  String memo_updated_with_reminder(String characterName) {
    return '备忘录已更新，$characterName 会提醒你！';
  }

  @override
  String get memo_updated_without_notification => '备忘录已更新，但目前没有通知权限。';

  @override
  String memo_load_error(String error) {
    return '读取数据时发生错误：$error';
  }

  @override
  String get story_summary_content_required => '故事内容不能为空';

  @override
  String get story_summary_edit_hint => '写下你们的故事...';

  @override
  String get profile_section_basic_info => '基本资料';

  @override
  String get profile_section_about_me => '关于这个我';

  @override
  String get dice_duel_you => '你';

  @override
  String get dice_duel_result_saved => '对决结果已封存！';

  @override
  String get dice_duel_rolling => '宇宙能量汇聚中...';

  @override
  String get butterfly_loading_connecting => '正在与时光连接...';

  @override
  String get character_block_login_required => '请先登录后再封锁角色';

  @override
  String get character_block_self_forbidden => '无法封锁自己创建的角色';

  @override
  String get character_block_title => '封锁角色';

  @override
  String character_block_confirm_message(String characterName) {
    return '确定要封锁“$characterName”吗？\n\n封锁后，你将不会再在邂逅、瞬间等推荐内容中看到这个角色。';
  }

  @override
  String get character_block_confirm => '确认封锁';

  @override
  String character_block_success(String characterName) {
    return '已封锁“$characterName”';
  }

  @override
  String get character_block_failed => '封锁失败，请稍后再试';

  @override
  String get character_unblock_success => '已解除封锁';

  @override
  String get character_unblock_failed => '解除封锁失败，请稍后再试';

  @override
  String get character_report_login_required => '请先登录后再举报角色';

  @override
  String get character_report_self_forbidden => '无法举报自己创建的角色';

  @override
  String get character_report_submitted => '举报已提交，我们会进行审核';

  @override
  String get character_report_open_failed => '无法打开举报页面，请稍后再试';

  @override
  String chat_loader_error(String error) {
    return '读取失败：$error';
  }

  @override
  String get announcement_connection_failed => '连接失败，请稍后再试';

  @override
  String get announcement_latest => '最新';

  @override
  String announcement_published_at(String date) {
    return '发布时间：$date';
  }

  @override
  String get announcement_operations_team => '恋恋拾光运营团队';

  @override
  String get legal_creator_guidelines => '创作者规范';

  @override
  String get legal_refresh => '刷新';

  @override
  String get legal_page_load_failed => '页面加载失败';

  @override
  String get legal_check_connection_retry => '请确认网络连接后再试一次。';

  @override
  String get legal_reload => '重新加载';

  @override
  String get chat_web_purchase_unavailable =>
      '网页版目前不提供充值服务，请使用《恋恋拾光》App 购买花花或订阅。';

  @override
  String get chat_dont_show_again => '不再显示此提示';

  @override
  String get chat_menu_save_transcript => '保存对话记录';

  @override
  String get chat_menu_reply_model => '回复模型';

  @override
  String get chat_reply_model_menu_tip => '回复模型搬家啦！现在可以从右上角菜单找到它。';

  @override
  String get defaultProfileName => '默认档案';

  @override
  String get creator_social_links_manage => '管理社交链接';

  @override
  String get creator_social_links_title => '个人／社交链接';

  @override
  String get creator_social_links_hint => '填写想公开显示在创作者页面的链接，未填写的项目不会显示。';

  @override
  String get creator_social_links_website => '个人网站';

  @override
  String get creator_social_links_saved => '社交链接已保存';

  @override
  String get creator_social_links_load_failed => '读取社交链接失败，请稍后再试';

  @override
  String get creator_social_links_save_failed => '保存社交链接失败，请稍后再试';

  @override
  String get creator_social_links_open_failed => '无法打开此链接';

  @override
  String get chat_regenerate_bottom_tip => '「重新生成」搬到这里啦！想换一个回复时，可以从这里重新生成。';

  @override
  String get chat_continue_bottom_tip => '「继续」搬到这里啦！想让角色接着说时，可以从这里继续。';

  @override
  String get languageSelectionSubtitle => '选择你习惯的语言';

  @override
  String get chatStatusBarTitle => '状态栏';

  @override
  String get chatStatusBarSubtitle => '选择想在聊天中显示的信息';

  @override
  String get chatStatusMood => '心情';

  @override
  String get chatStatusOutfit => '穿着';

  @override
  String get chatStatusRelationship => '关系';

  @override
  String get chatStatusThought => '想法';

  @override
  String get chatStatusWeather => '天气';

  @override
  String get chatStatusCurrentState => '当前状态';

  @override
  String get chatStatusAction => '动作';

  @override
  String get chatStatusAffinity => '好感度';

  @override
  String get chatPreferenceTitle => '聊天偏好';

  @override
  String get chatPreferenceSubtitle => '这些设置只应用于当前聊天室，并会持续生效，直到你修改或清除。';

  @override
  String get chatPreferenceHint => '例如：\\n不要叫我宝贝\\n回复短一点\\n不要频繁替我补动作或表情';

  @override
  String get chatPreferenceClear => '清除';

  @override
  String get chatSettingsDone => '完成';

  @override
  String get chat_mode_resonance => '共鸣';

  @override
  String get chat_mode_gemini_cost => '每天前 10 次免费，之后 1 点';

  @override
  String get chat_mode_gemini_desc => '适合轻松聊天与日常陪伴。';

  @override
  String get chat_mode_story_cost => '5 点';

  @override
  String get chat_mode_immersive_cost => '7 点';

  @override
  String get chat_mode_resonance_cost => '10 点';

  @override
  String get chat_mode_resonance_desc => '更细腻地延伸情绪、关系张力与角色反应。';

  @override
  String get chat_mode_gemini_cost_short => '1朵花';

  @override
  String get chat_mode_story_cost_short => '5朵花';

  @override
  String get chat_mode_immersive_cost_short => '7朵花';

  @override
  String get chat_mode_resonance_cost_short => '10朵花';

  @override
  String get notification_channel_chat_description => '用于接收角色的最新回复与游戏提醒。';

  @override
  String get subscription_star_contract_name => '恋恋拾光．星之契约';

  @override
  String moment_notification_comment_on_your_post(
      Object commentText, Object senderNickname) {
    return '$senderNickname在你的动态下留言：「$commentText」';
  }

  @override
  String get moment_notification_new_reply_title => '动态有新回应！💬';

  @override
  String get moment_notification_character_popularity_title => '角色人气爆发！🔥';

  @override
  String get font_size_small => '小';

  @override
  String get font_size_standard => '标准';

  @override
  String get font_size_slightly_large => '稍大';

  @override
  String get font_size_large => '大';

  @override
  String get font_size_extra_large => '特大';

  @override
  String get font_selection_title => '字体';

  @override
  String get font_selection_description => '选一种最适合你阅读故事与聊天的字体。';

  @override
  String get font_size_title => '字体大小';

  @override
  String get font_selection_tagline => '与你喜欢的他，再次写下属于你们的故事。';

  @override
  String font_selection_applied_message(Object value1) {
    return '已套用「$value1」';
  }

  @override
  String get font_selection_local_storage_note =>
      '字体与字级会立即套用并保存在这台装置；恢复预设外观时会回到「拾光宋体＋标准大小」。';

  @override
  String get inbox_customer_service_report => '客服回报';

  @override
  String get inbox_content_text_message_player_title_send => '玩家送出的标题';

  @override
  String get inbox_content_text_message_player_content_send => '玩家送出的内容';

  @override
  String avatar_frame_equipped_message(Object value1) {
    return '已装备「$value1」';
  }

  @override
  String get avatar_frame_unequip_frame_snackbar => '已卸下头像框';

  @override
  String get avatar_frame_unequip_frame_message_event => '活动头像框';

  @override
  String get avatar_frame_message => '头像框';

  @override
  String avatar_frame_load_failed(Object value1) {
    return '读取头像框失败：$value1';
  }

  @override
  String get avatar_frame_parse_frames_message_select => '选择你想使用的头像框';

  @override
  String get avatar_frame_parse_frames_message_event => '活动取得后永久保留，可随时更换或卸下。';

  @override
  String get avatar_frame_parse_frames_title => '不使用头像框';

  @override
  String get avatar_frame_parse_frames_subtitle_avatar => '显示原本的头像';

  @override
  String get avatar_frame_parse_frames_message_event_shop_redeem_current =>
      '目前还没有已拥有的头像框。\n活动商店兑换后会出现在这里。';

  @override
  String get avatar_frame_parse_frames_message_event_variant_b => '活动限定头像框';

  @override
  String get background_settings_message => '限定背景';

  @override
  String get background_title_exclusive_photo_current => '目前没有专属照片';

  @override
  String get background_subtitle_unlock_character_photo => '之后解锁的角色照片会出现在这里。';

  @override
  String get background_title_login => '登入后即可查看限定背景';

  @override
  String get background_subtitle_redeem_chat_event => '活动兑换取得的聊天室背景会保存在这里。';

  @override
  String get background_title => '还没有取得限定背景';

  @override
  String get background_subtitle_event_shop_redeem_chat =>
      '活动商店兑换的聊天室背景，之后会出现在这里。';

  @override
  String get background_is_limited_background_type_message_chat_event =>
      '活动限定聊天室背景';

  @override
  String background_is_limited_background_type_message_current_chat(
      Object value1) {
    return '要将「$value1」设为目前聊天室的背景吗？';
  }

  @override
  String character_edit_message_character_settings(Object value1) {
    return '【角色性格与设定】\n$value1';
  }

  @override
  String character_edit_message(Object value1) {
    return '【说话语气与风格】\n$value1';
  }

  @override
  String character_edit_message_variant_b(Object value1) {
    return '【社交与环境互动】\n$value1';
  }

  @override
  String character_edit_save_to_draft_message_current_character(Object value1) {
    return '目前主要角色：【$value1】\n';
  }

  @override
  String character_edit_message_back(Object result) {
    return '🚪 返回原本的 ProfilePage：$result';
  }

  @override
  String character_edit_save_character_message(Object value1) {
    return '📦 准备迁移 $value1 条记忆碎片：';
  }

  @override
  String character_edit_message_complete(Object value1) {
    return '✅ 已完成迁移 $value1 条记忆碎片';
  }

  @override
  String character_edit_preload_first_voice_sample_message_background_start(
      Object voiceId) {
    return '⏳ 开始后台预加载第一个 Voice：$voiceId';
  }

  @override
  String get character_edit_preload_first_voice_sample_message_update =>
      '⚠️ Voice 列表已更新，跳过旧的预加载结果';

  @override
  String
      get character_edit_preload_first_voice_sample_message_background_complete =>
          '✅ 第一个 Voice 已后台预加载完成';

  @override
  String get character_edit_preload_first_voice_sample_message_failed =>
      '⚠️ 第一个 Voice 预加载失败：';

  @override
  String character_edit_preload_first_voice_sample_message(Object value1) {
    return '✅ matchVoiceFromBank 返回：$value1';
  }

  @override
  String get character_edit_error_voice => '语音服务返回格式错误';

  @override
  String get character_edit_error_voice_variant_b => '语音服务没有返回 previews';

  @override
  String character_edit_message_success_voice_match(Object value1) {
    return '✅ 成功匹配 $value1 个 Voice Bank 声音';
  }

  @override
  String get character_edit_message_failed_match =>
      '========== Voice Bank 匹配失败 ==========';

  @override
  String get character_edit_message_error_match =>
      '========== Voice Bank 匹配未知错误 ==========';

  @override
  String get character_edit_preview_voice_sample_error_preview => '试听服务返回格式错误';

  @override
  String get character_edit_preview_voice_sample_error_preview_variant_b =>
      '试听音频数据为空';

  @override
  String get character_edit_preview_voice_sample_error_failed_preview =>
      '试听音频解析失败';

  @override
  String get character_edit_test_voice_settings_message_failed =>
      '========== testVoiceSettings 失败 ==========';

  @override
  String character_edit_confirm_voice_selection_message_selected(
      Object realVoiceId) {
    return '✅ 已选定正式 Voice ID：$realVoiceId';
  }

  @override
  String
      get character_edit_confirm_voice_selection_message_save_failed_select =>
          '========== 保存 Voice Bank 选择失败 ==========';

  @override
  String
      get character_edit_confirm_voice_selection_message_failed_voice_selected =>
          '========== 选定 Voice Bank 声音失败 ==========';

  @override
  String get character_to_map_message_creator => '神秘创作者';

  @override
  String get character_get_character_by_id_message_load_background_story =>
      '背景故事加载中...';

  @override
  String get character_get_character_by_id_message_sync => '初始剧情同步中...';

  @override
  String get character_get_character_by_id_message => '正在准备开场白...';

  @override
  String get character_get_character_by_id_message_background => '正在加载背景...';

  @override
  String get character_get_character_by_id_message_load => '世界观加载中...';

  @override
  String get character_get_character_by_id_message_load_settings =>
      '正在加载角色核心设定...';

  @override
  String get character_get_character_by_id_message_variant_b => '正在加载性格...';

  @override
  String get character_get_character_by_id_message_appearance => '外貌描述加载中...';

  @override
  String get character_get_character_by_id_message_variant_c => '正在加载语气...';

  @override
  String get character_get_character_by_id_message_load_variant_b => '尚未读取';

  @override
  String get character_get_character_by_id_message_variant_d => '陌生人';

  @override
  String get character_get_character_by_id_message_load_variant_c =>
      '对话范例读取中...';

  @override
  String get character_get_character_by_id_message_variant_e => '初识';

  @override
  String get character_get_character_by_id_message_variant_f => '熟识';

  @override
  String get character_get_character_by_id_message_variant_g => '暧昧';

  @override
  String get chat_input_message_sticker => '贴纸';

  @override
  String get chat_text => '今日免费闲聊已达上限';

  @override
  String get chat_message_flowers_today_continue =>
      '今天的 10 次免费闲聊已使用完毕。\n\n接下来每次闲聊需支付 1 朵花花，是否继续？';

  @override
  String get chat_text_continue => '同意并继续';

  @override
  String get chat_empty_message_label_current_sticker => '目前还没有可使用的贴纸。';

  @override
  String get chat_empty_message_label_sticker => '还没有最近使用的贴纸';

  @override
  String get chat_empty_message_label_sticker_variant_b => '还没有喜爱的贴纸';

  @override
  String get chat_empty_message_label_current_sticker_variant_b =>
      '目前还没有可使用的贴纸';

  @override
  String get chat_empty_message_sticker => '我的贴纸';

  @override
  String get chat_empty_message => '最近使用';

  @override
  String get chat_empty_message_variant_b => '喜爱';

  @override
  String get chat_send_sticker_message_current_unavailable_sticker =>
      '这张贴纸目前无法使用';

  @override
  String chat_message_theater(Object sceneTitle) {
    return '—— 剧场・$sceneTitle ——';
  }

  @override
  String get chat_handle_regenerate_button_message_character_reply_again =>
      '将重新产生角色上一则回复。';

  @override
  String creator_profile_reason_tile_message_report_select_reason(
      Object creatorName) {
    return '请选择检举「$creatorName」的原因：';
  }

  @override
  String get widget_key_message => '状态';

  @override
  String get widget_key_message_variant_b => '地点';

  @override
  String get widget_label_character => '尚未有角色状态';

  @override
  String get widget_format_post_time_label_moment_latest => '最新动态';

  @override
  String get widget_format_post_time_label_update_moment => '刚刚更新了动态';

  @override
  String widget_format_post_time_label_minutes_ago_update_moment(
      Object value1) {
    return '$value1 分钟前更新了动态';
  }

  @override
  String widget_format_post_time_label_hours_ago_update_moment(Object value1) {
    return '$value1 小时前更新了动态';
  }

  @override
  String get widget_format_post_time_label_update_moment_days => '昨天更新了动态';

  @override
  String widget_format_post_time_label_update_moment_days_ago(Object value1) {
    return '$value1 天前更新了动态';
  }

  @override
  String widget_format_post_time_label_update_moment_variant_b(
      Object value1, Object value2) {
    return '$value1/$value2 更新了动态';
  }

  @override
  String get widget_format_post_time_message_share_photo => '分享了一张照片';

  @override
  String get widget_format_post_time_message_update_moment => '更新了一则动态';

  @override
  String get widget_format_post_time_message_current_character_moment =>
      '目前还没有角色动态';

  @override
  String get widget_extract_daily_quote_message => '地点：';

  @override
  String get widget_format_daily_quote_time_message_today => '还没有留下今天的一句话';

  @override
  String get widget_load_period_care_state_message_today =>
      '「今天别太勉强自己，我陪你慢慢来。」';

  @override
  String widget_load_period_care_state_message_period_days(Object dayCount) {
    return '生理期第 $dayCount 天';
  }

  @override
  String get widget_load_period_care_state_message_days =>
      '「这几天记得早点休息，别把自己累坏。」';

  @override
  String get widget_load_period_care_state_message_today_start => '预计今天开始';

  @override
  String widget_load_period_care_state_message_days_variant_b(
      Object daysUntil) {
    return '预计还有 $daysUntil 天';
  }

  @override
  String get widget_load_period_care_state_message_today_variant_b =>
      '「辛苦了，今天也要好好照顾自己。」';

  @override
  String get widget_load_period_care_state_message_period_end => '生理期刚结束';

  @override
  String get widget_load_period_care_state_message_today_variant_c =>
      '「今天也记得好好照顾自己。」';

  @override
  String get widget_load_period_care_state_message_current_reminder =>
      '目前没有特别的周期提醒';

  @override
  String get widget_load_period_care_state_message => '尚未有足够的周期纪录';

  @override
  String get widget_parse_character_birthday_message => '年';

  @override
  String get widget_parse_character_birthday_message_variant_b => '月';

  @override
  String get widget_build_birthday_countdown_lines_message_character_birthday =>
      '角色生日';

  @override
  String get widget_build_birthday_countdown_lines_message_birthday_settings =>
      '尚未设定生日';

  @override
  String widget_build_birthday_countdown_lines_message_birthday_countdown(
      Object birthdayLabel) {
    return '距离他的生日・$birthdayLabel';
  }

  @override
  String get widget_build_birthday_countdown_lines_message_today => '就是今天';

  @override
  String widget_build_birthday_countdown_lines_message_days(Object days) {
    return '还有 $days 天';
  }

  @override
  String get widget_build_birthday_countdown_lines_message => '和他相遇';

  @override
  String get widget_build_birthday_countdown_lines_message_variant_b =>
      '尚未有相遇纪录';

  @override
  String widget_build_birthday_countdown_lines_message_days_variant_b(
      Object value1) {
    return '$value1 天';
  }

  @override
  String get widget_build_birthday_countdown_lines_message_variant_c => '重要的日子';

  @override
  String get widget_build_birthday_countdown_lines_message_date_select =>
      '尚未选择日期';

  @override
  String widget_build_birthday_countdown_lines_message_elapsed_days(
      Object value1) {
    return '已过 $value1 天';
  }

  @override
  String get widget_settings_remove_title_character_latest => '角色最新帖子';

  @override
  String get widget_settings_remove_subtitle_moment_latest =>
      '不用打开 App，也能看到他的最新动态。';

  @override
  String get widget_settings_remove_title_period => '生理期陪伴';

  @override
  String get widget_settings_remove_subtitle_character_end =>
      '快到、进行中与结束后，都多一点角色的关心。';

  @override
  String get widget_settings_remove_title => '今日一句';

  @override
  String get widget_settings_remove_subtitle_days => '每天打开手机，都有一句话在桌面等着你。';

  @override
  String get widget_settings_remove_title_reminder => '纪念日／提醒';

  @override
  String get widget_settings_remove_subtitle_character_birthday_reminder =>
      '一起记住相遇、生日，也让角色提醒你重要的事。';

  @override
  String get widget_settings_remove_title_character => '角色状态';

  @override
  String get widget_settings_remove_subtitle_chat_latest_mood =>
      '把聊天室最新的心情、状态与地点带到桌面。';

  @override
  String get widget_settings_size_label => '中';

  @override
  String get widget_settings_size_label_message_send => '已送出新增到桌面的请求。';

  @override
  String get widget_settings_size_label_message_try_again_later_failed =>
      '新增到桌面失败，请稍后再试。';

  @override
  String
      get widget_settings_edit_saved_widget_message_character_reminder_again =>
          '旧版「角色待办提醒」已并入「纪念日／提醒」，请重新建立。';

  @override
  String get widget_settings_delete_saved_widget_title_delete_small => '删除小组件？';

  @override
  String
      widget_settings_delete_saved_widget_message_stop_display_long_press_home_after_delete(
          Object value1, Object value2) {
    return '确定要删除「$value1・$value2」吗？\n\n删除后，桌面上的这颗小组件会停止显示角色内容，并提示玩家长按桌面移除。';
  }

  @override
  String
      get widget_settings_delete_saved_widget_message_delete_settings_small =>
          '已删除小组件设定；桌面上的对应小组件已停用。';

  @override
  String get widget_settings_message_desktop_widget => '桌面小组件';

  @override
  String get widget_settings_message_character_days => '让喜欢的角色陪你出现在每一天。';

  @override
  String get widget_settings_message_small => '我的小组件';

  @override
  String get widget_settings_message_desktop_widget_variant_b => '还没有桌面小组件';

  @override
  String get widget_settings_message_character_reminder =>
      '选一个喜欢的角色，让他的提醒、帖子或状态出现在桌面上。';

  @override
  String widget_settings_message_size(Object value1) {
    return '$value1尺寸';
  }

  @override
  String get widget_settings_tooltip => '新增到桌面';

  @override
  String get widget_settings_tooltip_small => '编辑小组件';

  @override
  String get widget_settings_tooltip_delete_small => '删除小组件';

  @override
  String get widget_settings_message_desktop_widget_variant_c => '新增桌面小组件';

  @override
  String get widget_settings_message_character_photo_content_select_small =>
      '每个小组件都可以独立选择角色、角色照片与显示内容，也可以同时放多个角色在桌面上。';

  @override
  String get widget_settings_desktop_type_selection_message_select_small =>
      '选择小组件';

  @override
  String get widget_settings_desktop_type_selection_message_select =>
      '先选择你想放到桌面的陪伴方式。';

  @override
  String
      get widget_settings_go_to_photo_step_message_try_again_later_failed_load_character_photo =>
          '角色照片加载失败，请稍后再试。';

  @override
  String get widget_settings_message_character_select => '选择角色';

  @override
  String get widget_settings_message_character_friend_days =>
      '只显示你已加好友或曾经聊过天的角色。';

  @override
  String get widget_settings_hint_character_search => '搜寻角色';

  @override
  String get widget_settings_message_try_again_later_failed_load_character =>
      '角色加载失败，请稍后再试。';

  @override
  String get widget_settings_message_current_character_chat_friend_add =>
      '目前没有符合的角色。先和角色聊聊天，或把他加入好友吧。';

  @override
  String get widget_settings_message_character_photo_select => '下一步・选择角色照片';

  @override
  String
      get widget_settings_desktop_photo_selection_message_character_photo_select =>
          '选择角色照片';

  @override
  String
      widget_settings_desktop_photo_selection_message_current_affection_unlocked_photo(
          Object value1) {
    return '目前好感度 $value1・已解锁的照片可以直接使用。';
  }

  @override
  String
      get widget_settings_desktop_photo_selection_message_current_character_photo =>
          '这个角色目前没有可用照片。';

  @override
  String
      widget_settings_desktop_photo_selection_message_required_affection_unlock_photo(
          Object value1) {
    return '需要好感度 $value1 才能解锁这张照片。';
  }

  @override
  String get widget_settings_message_photo_public => '公开照片';

  @override
  String widget_settings_message_unlock(Object value1) {
    return '好感 $value1 解锁';
  }

  @override
  String widget_settings_message_unlocked(Object value1) {
    return '已解锁・好感 $value1';
  }

  @override
  String get widget_settings_message_content_settings => '下一步・设定显示内容';

  @override
  String get widget_settings_open_preview_message_player_select =>
      '请先选择一个玩家建立的事件／待办。';

  @override
  String get widget_settings_pick_custom_memo_event_message_login_account =>
      '请先登入帐号。';

  @override
  String
      get widget_settings_pick_custom_memo_event_message_memo_current_character =>
          '这个角色目前还没有建立任何事件／备忘录。';

  @override
  String get widget_settings_pick_custom_memo_event_message_player_select =>
      '选择玩家建立的事件';

  @override
  String get widget_settings_message_try_again_later_failed_load =>
      '事件读取失败，请稍后再试。';

  @override
  String get widget_settings_message_content_settings_variant_b => '设定显示内容';

  @override
  String get widget_settings_subtitle_content => '调整你想在桌面上看到的内容。';

  @override
  String get widget_settings_message_small_variant_b => '下一步・预览小组件';

  @override
  String get widget_settings_title => '帖子显示';

  @override
  String get widget_settings_title_variant_b => '显示帖子图片';

  @override
  String get widget_settings_title_variant_c => '显示心动数';

  @override
  String get widget_settings_title_comment => '显示留言数';

  @override
  String get widget_settings_title_variant_d => '隐私与陪伴';

  @override
  String get widget_settings_title_variant_e => '隐私模式';

  @override
  String get widget_settings_subtitle_period_character =>
      '桌面只显示角色关心，不直接写出生理期资讯。';

  @override
  String get widget_settings_title_variant_f => '详细模式';

  @override
  String get widget_settings_subtitle_end => '可显示快到了、进行中或刚结束等周期状态。';

  @override
  String get widget_settings_title_variant_g => '显示周期状态';

  @override
  String get widget_settings_title_time => '显示时间';

  @override
  String get widget_settings_title_update => '更新方式';

  @override
  String get widget_settings_message_update_days => '每天更新一次';

  @override
  String get widget_settings_message_update => '每次打开 App 后更新';

  @override
  String get widget_settings_text_update => '打开 App 后更新';

  @override
  String get widget_settings_title_content => '纪念日内容';

  @override
  String get widget_settings_title_days => '相遇天数';

  @override
  String get widget_settings_subtitle_character_today_days => '显示你和角色认识到今天的天数。';

  @override
  String get widget_settings_subtitle_character_birthday => '显示距离角色生日还有多久。';

  @override
  String get widget_settings_title_player => '玩家建立的事件／待办';

  @override
  String get widget_settings_message_memo_character_select_reminder =>
      '从这个角色的备忘录／提醒中选择一个事件或待办。';

  @override
  String widget_settings_message_selected(Object _selectedMemoContent) {
    return '已选：$_selectedMemoContent';
  }

  @override
  String get widget_settings_message_select => '最多选择 3 项';

  @override
  String get widget_settings_message_character => '角色状态最多显示 3 项。';

  @override
  String get widget_settings_message_small_variant_c => '预览小组件';

  @override
  String get widget_settings_title_confirm => '最后确认';

  @override
  String get widget_settings_subtitle_large => '先看看放到桌面上大概会长什么样子。';

  @override
  String get widget_settings_title_size => '尺寸';

  @override
  String get widget_settings_title_variant_h => '版型';

  @override
  String get widget_settings_label_photo => '满版照片';

  @override
  String get widget_settings_label_character => '角色卡式';

  @override
  String get widget_settings_message_sync => '正在同步…';

  @override
  String get widget_settings_message_desktop_widget_add => '加入桌面小组件';

  @override
  String get widget_settings_sample_lines_message_today_end => '「今天比预想中早一点结束。」';

  @override
  String get widget_settings_sample_lines_message_days => '「这几天别太勉强自己。」';

  @override
  String get widget_settings_sample_lines_message_period => '生理期进行中';

  @override
  String get widget_settings_sample_lines_message_today => '「今天多休息一点。」';

  @override
  String get widget_settings_sample_lines_message_today_variant_b =>
      '「今天也别忘了好好吃饭。」';

  @override
  String get widget_settings_sample_lines_label_birthday_countdown => '距离他的生日';

  @override
  String get widget_settings_sample_lines_label_days => '还有 12 天';

  @override
  String get widget_settings_sample_lines_label_days_variant_b => '128 天';

  @override
  String get widget_settings_sample_lines_message_mood => '心情｜有点疲倦';

  @override
  String get widget_settings_sample_lines_message_end => '状态｜刚结束工作';

  @override
  String get widget_settings_sample_lines_message => '地点｜公司楼下';

  @override
  String get widget_settings_sample_lines_message_variant_b => '关系｜恋人';

  @override
  String get widget_settings_sample_lines_message_variant_c => '衣着｜浅灰色针织衫';

  @override
  String get widget_settings_sample_lines_message_days_variant_b => '天气｜微凉';

  @override
  String get widget_settings_sample_lines_message_variant_d => '想法｜想早点见到你';

  @override
  String get widget_settings_sample_lines_message_variant_e => '动作｜正在收拾桌面';

  @override
  String get widget_settings_sample_lines_message_affection => '好感度｜安定而亲近';

  @override
  String get edit_profile_message => '个人装扮';

  @override
  String get edit_profile_message_current => '目前未使用';

  @override
  String
      get event_memory_character_load_characters_message_login_character_select =>
          '请先登入后再选择角色';

  @override
  String get event_memory_character_center_message_memory_select =>
      '选择想一起留下这段回忆的人';

  @override
  String get event_memory_character_center_message_character_friend_add =>
      '只有你自己建立的角色，以及已加入好友的角色会出现在这里。';

  @override
  String get event_memory_character_center_message_current_character_select =>
      '目前没有可以选择的角色';

  @override
  String
      get event_memory_character_center_message_public_character_character_friend_add =>
          '建立自己的角色，或先将喜欢的公开角色加入好友。';

  @override
  String get event_memory_character_message_character_select => '请先选择角色';

  @override
  String event_memory_character_message_continue(Object value1) {
    return '与 $value1 继续';
  }

  @override
  String get event_memory_character_card_message_private => '我的・私人';

  @override
  String get event_memory_character_error_label_load_again => '重新读取';

  @override
  String
      get event_memory_collection_show_collection_intro_if_needed_message_collection =>
          '拾光收藏';

  @override
  String
      get event_memory_collection_show_collection_intro_if_needed_message_collection_content =>
          '这里是收藏列表，可以看看自己所有收藏的内容';

  @override
  String get event_memory_collection_text_collection_login => '请先登入后查看收藏';

  @override
  String get event_memory_collection_message_memory => '回忆';

  @override
  String get event_memory_collection_message_chat_background => '聊天室背景';

  @override
  String get event_memory_collection_message_avatar_frame_collection =>
      '还没有收藏头像框喔';

  @override
  String get event_memory_collection_message_avatar_frame =>
      '之后获得的限定头像框会出现在这里。';

  @override
  String get event_memory_collection_message_collection_sticker => '还没有收藏贴纸喔';

  @override
  String get event_memory_collection_message_sticker => '之后收集到的贴纸都会放在这里。';

  @override
  String get event_memory_collection_message_collection_chat_background =>
      '还没有收藏聊天室背景喔';

  @override
  String get event_memory_collection_message_chat_background_variant_b =>
      '之后获得的限定聊天室背景会出现在这里。';

  @override
  String get event_memory_collection_tab_title_collection_temporary =>
      '暂时读不到收藏';

  @override
  String get event_memory_collection_tab_title_collection_memory => '还没有收藏回忆喔';

  @override
  String get event_memory_collection_tab_subtitle_limited_memory_complete =>
      '完成限定回忆后，可以把喜欢的片段留在这里。';

  @override
  String get event_memory_collection_item_card_label => '限定物品';

  @override
  String get event_memory_collection_confirm_delete_owned_item_message_delete =>
      '删除限定物品？';

  @override
  String
      event_memory_collection_confirm_delete_owned_item_message_after_delete_unavailable(
          Object _itemTypeLabel) {
    return '删除后将无法再使用这个$_itemTypeLabel，';
  }

  @override
  String
      get event_memory_collection_confirm_delete_owned_item_message_collection =>
          '也不会再出现在「拾光收藏」中。\n\n';

  @override
  String
      get event_memory_collection_confirm_delete_owned_item_message_unavailable =>
          '这代表你将放弃这次取得的限定物品，且此操作无法复原。\n\n';

  @override
  String
      event_memory_collection_confirm_delete_owned_item_message_delete_variant_b(
          Object value1) {
    return '确定要删除「$value1」吗？';
  }

  @override
  String
      get event_memory_collection_confirm_delete_owned_item_message_delete_variant_c =>
          '已删除限定物品';

  @override
  String
      get event_memory_collection_confirm_delete_owned_item_message_not_found_delete =>
          '找不到这个限定物品，可能已经删除了';

  @override
  String
      get event_memory_collection_confirm_delete_owned_item_message_collection_current_delete =>
          '这个收藏目前不能删除';

  @override
  String get event_memory_collection_show_preview_message => '图片准备中';

  @override
  String get event_memory_collection_show_preview_message_failed_load =>
      '图片加载失败';

  @override
  String get event_memory_collection_save_to_gallery_message_save_current =>
      '网页版目前不支援直接保存到手机相册';

  @override
  String get event_memory_collection_save_to_gallery_message_save_memory =>
      '需要相册权限才能保存这段回忆';

  @override
  String get event_memory_collection_save_to_gallery_message_memory =>
      '回忆图片还没准备好，请再试一次';

  @override
  String get event_memory_collection_save_to_gallery_message_failed_memory =>
      '产生回忆图片失败';

  @override
  String get event_memory_collection_save_to_gallery_message_save =>
      '已保存到手机相册 ♡';

  @override
  String
      get event_memory_collection_save_to_gallery_message_save_confirm_failed =>
          '保存失败，请确认相册权限后再试一次';

  @override
  String
      get event_memory_collection_delete_collection_title_collection_cancel =>
          '取消收藏？';

  @override
  String
      get event_memory_collection_delete_collection_message_collection_cancel_memory =>
          '取消收藏后，这段回忆将不会再出现在「拾光收藏」中。\n\n确定要取消收藏吗？';

  @override
  String
      get event_memory_collection_delete_collection_message_try_again_later_collection_cancel_failed =>
          '取消收藏失败，请稍后再试';

  @override
  String get event_memory_collection_message_collection_memory => '回忆收藏';

  @override
  String get event_memory_collection_label_play => '再次播放';

  @override
  String get event_memory_collection_label_save => '正在保存…';

  @override
  String get event_memory_collection_label_save_variant_b => '保存到手机相册';

  @override
  String get event_memory_collection_collected_card_message_limited_memory =>
      '恋恋拾光・限定回忆';

  @override
  String get event_memory_collection_create_state_message_end_story =>
      '有些瞬间，\n并不会因为故事结束而消失。';

  @override
  String get event_memory_collection_text_collection => '这段收藏没有可重播的 Scene';

  @override
  String get event_memory_collection_message => '略过';

  @override
  String get event_memory_collection_message_end => '点击结束';

  @override
  String get event_memory_collection_message_continue => '点击继续';

  @override
  String get event_memory_collection_message_variant_b => '点击显示全文';

  @override
  String get event_memory_collection_collected_label_collection => '刚刚收藏';

  @override
  String get event_memory_collection_collected_item_label_collection_date =>
      '收藏日期未记录';

  @override
  String event_memory_collection_collected_item_label_collection(
      Object day, Object month, Object value1) {
    return '收藏于 $value1/$month/$day';
  }

  @override
  String get event_memory_text_not_found_event => '找不到活动资料';

  @override
  String get event_memory_message_limited_memory_failed_load => '限定回忆读取失败';

  @override
  String get event_memory_as_map_label_unlocked => '已解锁';

  @override
  String event_memory_as_map_label_unlock(Object currencyIcon,
      Object currencyName, Object currentValue, Object requiredValue) {
    return '累积 $currencyIcon $requiredValue $currencyName 解锁（$currentValue / $requiredValue）';
  }

  @override
  String get event_memory_as_map_label_unlock_task_event_complete =>
      '完成指定活动任务后解锁';

  @override
  String get event_memory_as_map_label_redeem_unlock_event => '兑换指定活动商品后解锁';

  @override
  String get event_memory_as_map_label_unlock_variant_b => '尚未解锁';

  @override
  String get event_memory_hero_message => '把只属于你们的片段，留在这个季节里。';

  @override
  String event_memory_hero_message_limited_memory(
      Object totalCount, Object unlockedCount) {
    return '限定回忆  $unlockedCount / $totalCount';
  }

  @override
  String get event_memory_status_label_unlocked => '已解锁・尚未观看';

  @override
  String get event_memory_status_label => '已观看';

  @override
  String get event_memory_status_label_collection => '已收藏';

  @override
  String get event_memory_footer_label_memory_start => '可以开始这段回忆';

  @override
  String get event_memory_footer_label => '可以再次观看';

  @override
  String get event_memory_footer_label_collection => '已收藏至拾光收藏';

  @override
  String get event_memory_empty_message_limited_memory_event_public =>
      '这次活动还没有公开限定回忆';

  @override
  String get event_memory_performance_finish_message_memory => '这段回忆，留下来了。';

  @override
  String get event_memory_performance_finish_message_save_collection =>
      '收藏会保留在游戏内；只有保存到手机相册时，才会向系统要求相册权限。';

  @override
  String get event_memory_performance_finish_message => '处理中…';

  @override
  String get event_memory_performance_finish_message_collection_memory =>
      '收藏这段回忆';

  @override
  String
      get event_memory_performance_confirm_uncollect_memory_message_collection_cancel_memory_again_remove =>
          '取消后，这段回忆会从「拾光收藏」中移除。之后仍然可以重新观看并再次收藏。';

  @override
  String
      get event_memory_performance_uncollect_memory_message_collection_login =>
          '请先登入后再管理收藏';

  @override
  String
      get event_memory_performance_collect_memory_message_collection_login_memory =>
          '请先登入后再收藏这段回忆';

  @override
  String
      get event_memory_performance_collect_memory_message_collection_memory =>
          '已收藏这段回忆 ♡';

  @override
  String
      get event_memory_performance_collect_memory_message_try_again_later_collection_failed =>
          '收藏失败，请稍后再试';

  @override
  String get event_memory_performance_text_panel_message_complete => '点击完成';

  @override
  String get event_memory_performance_build_performance_message => '跳过';

  @override
  String get event_memory_performance_text_play => '没有可播放的 Scene';

  @override
  String get event_memory_profile_change_profile_message_profile => '更换拾光档案';

  @override
  String get event_memory_profile_message_profile_confirm => '确认拾光档案';

  @override
  String get event_memory_profile_center_text_profile_not_found =>
      '找不到可使用的拾光档案';

  @override
  String get event_memory_profile_center_message_memory => '这段回忆，会以谁的身分留下？';

  @override
  String get event_memory_profile_center_message_profile_character_start =>
      '已优先使用你与这个角色最近使用的拾光档案，也可以在开始前更换。';

  @override
  String event_memory_profile_center_message(Object value1) {
    return '将以「$value1」与';
  }

  @override
  String event_memory_profile_center_message_memory_variant_b(Object value1) {
    return '「$value1」留下这段回忆';
  }

  @override
  String get event_memory_profile_center_label_memory_start => '开始回忆';

  @override
  String get event_message_failed_load => '活动资料读取失败';

  @override
  String get event_message_not_found => '找不到这个活动';

  @override
  String get event_remaining_label => '活动进行中';

  @override
  String event_remaining_label_days(Object value1) {
    return '剩余 $value1 天';
  }

  @override
  String event_remaining_label_hours(Object value1) {
    return '剩余 $value1 小时';
  }

  @override
  String get event_remaining_label_end => '即将结束';

  @override
  String get event_balance_pill_tooltip_back => '返回';

  @override
  String event_claim_task_message_claim_current(
      Object currency, Object reward, Object value1, Object value2) {
    return '已领取 $value1 $reward $value2，目前共有 $currency';
  }

  @override
  String get event_claim_task_message_reward_claim => '奖励已领取';

  @override
  String get event_claim_task_message_claim_failed => '领取失败';

  @override
  String get event_claim_task_message_task_claim => '这个任务已经领取过了';

  @override
  String get event_claim_task_message_incomplete_task => '任务尚未完成';

  @override
  String get event_task_list_label_task_load => '读取任务中…';

  @override
  String get event_task_list_label_task_current => '目前没有任务';

  @override
  String get event_task_list_label_task_login_progress => '登入后即可查看活动任务进度';

  @override
  String get event_milestone_progress_label_reward_load => '读取累积奖励中…';

  @override
  String get event_milestone_progress_label_reward_current => '目前没有累积奖励';

  @override
  String event_build_with_total_message_current(Object totalEarned) {
    return '目前  $totalEarned';
  }

  @override
  String get event_progress_ref_message_redeem_confirm => '确认兑换';

  @override
  String event_progress_ref_message_redeem_flowers(
      Object itemName, Object price, Object rewardAmount, Object value1) {
    return '要使用 $value1 $price 兑换「$itemName」吗？\n\n兑换后可获得 $rewardAmount 花花。';
  }

  @override
  String event_progress_ref_message_redeem(
      Object itemName, Object price, Object value1) {
    return '要使用 $value1 $price 兑换「$itemName」吗？';
  }

  @override
  String event_progress_ref_message_redeem_success_flowers(
      Object returnedReward) {
    return '兑换成功！获得 $returnedReward 花花';
  }

  @override
  String event_progress_ref_message_event_collection_redeem_success_add(
      Object itemName) {
    return '兑换成功！「$itemName」已加入活动收藏';
  }

  @override
  String get event_progress_ref_message_redeem_failed => '兑换失败';

  @override
  String get event_progress_ref_message_redeem_variant_b => '这个商品已经兑换过了';

  @override
  String get event_progress_ref_message_insufficient => '货币不足';

  @override
  String event_progress_ref_message_insufficient_variant_b(Object value1) {
    return '$value1不足';
  }

  @override
  String get event_progress_ref_message_redeem_variant_c => '兑换';

  @override
  String get event_progress_ref_message_redeem_variant_d => '已兑换';

  @override
  String event_message_redeem_flowers(Object rewardAmount) {
    return '兑换后可获得 $rewardAmount 花花';
  }

  @override
  String event_message_redeem(Object redeemedCount) {
    return '已兑换 $redeemedCount 次';
  }

  @override
  String get event_message_event_shop_login => '登入后即可使用活动商店';

  @override
  String get event_message_redeem_current => '目前没有可兑换商品';

  @override
  String event_shop_item_card_message_flowers(Object rewardAmount) {
    return '可获得 $rewardAmount 花花';
  }

  @override
  String get event_message_insufficient => '不足';

  @override
  String get notification_message_player => '玩家附加图片';

  @override
  String notification_message_qixi_letter(Object value1) {
    return '来自 $value1 的七夕信';
  }

  @override
  String recommendation_remaining_label_days(Object value1) {
    return '剩 $value1 天';
  }

  @override
  String recommendation_remaining_label_hours(Object value1) {
    return '剩 $value1 小时';
  }

  @override
  String get settings_subtitle_character_days => '让喜欢的角色陪你出现在每一天';

  @override
  String moment_notification_comment_on_character_post(
      Object authorName, Object commentText, Object senderNickname) {
    return '$senderNickname给$authorName留了话：「$commentText」';
  }

  @override
  String get inbox_content_text_message_customer_service_message_send =>
      '已送出的客服信件';

  @override
  String get character_edit_relationship_none_label => '无';

  @override
  String get auth_cancel_account_deletion_failed => '取消删除帐号失败，请稍后再试';

  @override
  String get auth_delete_account_failed => '删除帐号失败';

  @override
  String get auth_request_account_deletion_failed => '申请删除帐号失败，请稍后再试';

  @override
  String get theme_font_shiguang_serif => '拾光宋体';

  @override
  String get theme_font_clean_sans => '清雅黑体';

  @override
  String get theme_font_system => '系统字体';

  @override
  String get theme_font_shiguang_serif_description => '文青柔和，适合沉浸阅读';

  @override
  String get theme_font_clean_sans_description => '清楚俐落，长时间阅读较轻松';

  @override
  String get theme_font_system_description => '跟随手机系统预设字体';

  @override
  String get font_selection_serif_name => '思源宋体';

  @override
  String get font_selection_sans_name => '思源黑体';

  @override
  String get font_selection_system_name => '系统字体';

  @override
  String get font_selection_serif_description => '典雅的衬线字体，适合沉浸阅读。';

  @override
  String get font_selection_sans_description => '清晰柔和的无衬线字体。';

  @override
  String get font_selection_system_description => '使用设备默认字体。';

  @override
  String get font_selection_preview_sentence => '与你喜欢的他，再次写下属于你们的故事。';

  @override
  String get avatar_frame_error_generic => '错误';

  @override
  String get avatar_frame_sign_in_required => '请先登录';

  @override
  String get avatar_frame_default_name => '活动头像框';

  @override
  String get background_exclusive_photos_tab => '专属照片';

  @override
  String get background_world_sign_in_chat => '请先登录并进入世界聊天室';

  @override
  String get background_world_photo_load_error => '错误';

  @override
  String get background_world_no_photos => '目前没有可选择的世界照片';

  @override
  String get background_world_cover => '世界观封面';

  @override
  String get background_world_cover_confirm => '要将世界观封面设为这个聊天室的背景吗？';

  @override
  String get background_world_default_limited => '限定背景';

  @override
  String get background_world_default_character => '角色';

  @override
  String get background_world_no_character_photos => '暂无可使用的角色照片';

  @override
  String background_world_unlock_required(int count) {
    return '需要 $count 好感度才能解锁';
  }

  @override
  String background_world_character_confirm(String name) {
    return '要将“$name”的照片设为世界聊天室背景吗？';
  }

  @override
  String background_world_affection_count(int count) {
    return '$count 好感度';
  }

  @override
  String get reply_selection => '回复选项';

  @override
  String get chat_home_character_tab => '角色聊天';

  @override
  String get chat_home_world_tab => '开放世界';

  @override
  String get chat_home_world_error_generic => '错误';

  @override
  String get chat_home_world_pinned => '已置顶世界聊天';

  @override
  String get chat_home_world_deleted => '开放世界聊天室及聊天记录已删除';

  @override
  String get chat_home_world_action_done => '操作完成';

  @override
  String get chat_home_world_rename_title => '为这段回忆命名';

  @override
  String chat_home_world_delete_confirm(String name) {
    return '确定删除“$name”的开放世界聊天记录？\n\n这将永久删除对话、剧情摘要、人物关系和备忘录，无法恢复。创作者发布的世界设定不受影响。';
  }

  @override
  String get chat_home_world_empty_title => '还没有开放世界聊天记录';

  @override
  String get chat_home_world_empty_desc => '进入开放世界并开始游玩后，聊天记录就会显示在这里。';

  @override
  String get chat_home_world_unnamed => '未命名世界';

  @override
  String get chat_home_world_private_test => '私人试玩';

  @override
  String get chat_home_world_no_messages => '暂无消息';

  @override
  String get expand_features => '展开功能';

  @override
  String get chat_sticker_all => '全部';

  @override
  String get chat_mode_short_daily => '日常';

  @override
  String get chat_mode_short_story => '剧情';

  @override
  String get chat_mode_short_immersive => '沉浸';

  @override
  String get chat_mode_short_resonance => '共鸣';

  @override
  String get chat_mode_short_gemini => '闲聊';

  @override
  String get chat_theater_tool => '剧场';

  @override
  String chat_regenerate_insufficient_flowers(int cost) {
    return '花花不足，重新生成需要 $cost 朵';
  }

  @override
  String get chat_regenerate_paid_title => '付费重新生成';

  @override
  String chat_regenerate_paid_confirm(int cost) {
    return '今日免费次数已用完，本次依当前模式收取 $cost 朵花花。是否继续？';
  }

  @override
  String get chat_generic_error => '错误';

  @override
  String get chat_regenerate_confirm => '确认';

  @override
  String get comment_add_photo => '添加照片';

  @override
  String get comment_error_generic => '错误';

  @override
  String creator_profile_report_reason_prompt(String creatorName) {
    return '请选择举报“$creatorName”的原因：';
  }

  @override
  String get creator_profile_open_worlds => '开放世界';

  @override
  String get creator_profile_generic_error => '错误';

  @override
  String get creator_profile_refresh => '重新加载';

  @override
  String get creator_profile_no_open_worlds => '这位创作者尚未发布开放世界';

  @override
  String get creator_profile_unnamed_world => '未命名世界';

  @override
  String get creator_program_required_fields => '请填写创作方向与申请原因。';

  @override
  String get creator_program_submitted => '申请已送出，审核约需 1～3 天。';

  @override
  String get creator_program_error => '错误';

  @override
  String get creator_program_login_required => '请先登录后再申请创作者计划。';

  @override
  String get creator_program_title => '创作者计划';

  @override
  String get creator_program_headline => '让更多人看见你的创作';

  @override
  String get creator_program_intro =>
      '只要你有公开创作，就欢迎申请加入《恋恋拾光》创作者计划。申请送出后，官方会在 1～3 天内完成审核。';

  @override
  String get creator_program_benefits_title => '计划福利';

  @override
  String get creator_program_benefit_dashboard =>
      '创作者后台：查看粉丝数、公开角色数、总爱心与本月新增粉丝。';

  @override
  String get creator_program_benefit_fans => '粉丝经营：可寄信、管理粉丝，并用自己的花花赠送粉丝福利。';

  @override
  String get creator_program_benefit_exposure =>
      '官方曝光：新角色有机会优先登上 IG 与游戏内创作者推荐。';

  @override
  String get creator_program_benefit_monthly =>
      '每月创作奖励：当月新增并公开至少 3 个全新角色，次月可获 520 朵花花。';

  @override
  String get creator_program_benefit_merch =>
      '实体合作：旗下角色若进入官方实体商品／礼盒合作，可依合作企划获得现金创作奖励。';

  @override
  String creator_program_last_review_note(String reason) {
    return '上次审核说明：$reason';
  }

  @override
  String get creator_program_apply_heading => '申请加入';

  @override
  String get creator_program_direction_label => '创作方向';

  @override
  String get creator_program_direction_hint => '例如：现代恋爱、古风、奇幻、BL、GL…';

  @override
  String get creator_program_reason_label => '想加入创作者计划的原因';

  @override
  String get creator_program_reason_hint => '和我们说说你想怎么经营自己的角色与粉丝。';

  @override
  String get creator_program_social_label => '社群链接（选填）';

  @override
  String get creator_program_social_hint => 'IG、Threads、个人网站等';

  @override
  String get creator_program_submit => '送出申请';

  @override
  String get creator_program_public_character_note =>
      '送出前系统会确认账号目前至少有 1 个公开角色。';

  @override
  String get creator_program_status_pending => '申请审核中';

  @override
  String get creator_program_status_pending_desc =>
      '申请已送达，审核约需 1～3 天。完成后会通过恋恋信箱通知你。';

  @override
  String get creator_program_status_approved => '创作者资格已通过 🎉';

  @override
  String get creator_program_status_approved_desc =>
      '恭喜加入《恋恋拾光》创作者计划！创作者后台、粉丝管理与推荐横幅会在接下来的功能中与这个资格连动。';

  @override
  String get creator_program_status_suspended => '创作者资格暂停';

  @override
  String get creator_program_status_suspended_desc =>
      '目前暂时无法使用创作者专属功能。请查看恋恋信箱中的官方通知。';

  @override
  String get creator_program_status_revoked => '创作者资格已取消';

  @override
  String get creator_program_status_revoked_desc =>
      '目前无法使用创作者专属功能。若有疑问，可通过客服联系官方。';

  @override
  String get creator_program_status_title => '创作者资格状态';

  @override
  String creator_program_current_status(String status) {
    return '目前状态：$status';
  }

  @override
  String creator_program_official_note(String reason) {
    return '官方说明：$reason';
  }

  @override
  String get creator_dashboard_error1 => '错误';

  @override
  String get creator_dashboard_access_title1 => '创作者后台';

  @override
  String get creator_dashboard_status_notice_title1 => '创作者后台资格通知';

  @override
  String get creator_dashboard_apply_title1 => '申请创作者后台';

  @override
  String get creator_dashboard_access_subtitle1 => '角色游玩数据・粉丝新增与移除・粉丝管理';

  @override
  String get creator_dashboard_pending1 => '申请已送出・官方审核中';

  @override
  String get creator_dashboard_legacy_pending1 => '申请资料待官方确认';

  @override
  String get creator_dashboard_syncing1 => '后台权限同步中，请稍后再試';

  @override
  String get creator_dashboard_suspended1 => '后台使用权限已暂停，请联繫官方';

  @override
  String get creator_dashboard_apply_subtitle1 => '申请开通角色数据与粉丝管理工具';

  @override
  String get creator_dashboard_rejected1 => '申请未通过・可重新申请';

  @override
  String get creator_dashboard_submitted1 => '申请已送出，请等待官方审核';

  @override
  String get creator_dashboard_benefits_title1 => '创作者后台提供的功能';

  @override
  String get creator_dashboard_benefit_monthly1 =>
      '🌸 每月创作奖励：當月新建並公开 3 位不同角色，可手动領取 300 朵花花（每月限一次）。';

  @override
  String get creator_dashboard_benefit_analytics1 =>
      '• 查看公开角色游玩数据、粉丝總数及粉丝新增／移除紀录';

  @override
  String get creator_dashboard_benefit_mail1 => '• 粉丝信件：单人私信与全体公告（依每日額度）';

  @override
  String get creator_dashboard_benefit_gifts1 => '• 粉丝福利：使用自己的花花贈送追蹤者';

  @override
  String get creator_dashboard_reward_note1 =>
      '須经官方审核通过；私人角色、草稿、舊角色重新公开皆不列入每月奖励。';

  @override
  String get creator_dashboard_apply_cta1 => '點此了解並申请后台权限';

  @override
  String get creator_dashboard_my_characters1 => '我的角色';

  @override
  String get creator_dashboard_my_worlds1 => '我的开放世界';

  @override
  String get creator_dashboard_create_world1 => '创建开放世界';

  @override
  String get creator_dashboard_public_worlds1 => '已公开世界';

  @override
  String get creator_dashboard_public_worlds_hint1 => '其他玩家可以探索';

  @override
  String get creator_dashboard_private_worlds1 => '私人世界';

  @override
  String get creator_dashboard_private_worlds_hint1 => '只有自己可以查看与編輯';

  @override
  String get creator_dashboard_world_drafts1 => '世界观草稿';

  @override
  String get creator_dashboard_world_drafts_hint1 => '尚未建立完成的世界';

  @override
  String get creator_dashboard_no_drafts1 => '目前沒有草稿';

  @override
  String get creator_dashboard_no_worlds1 => '目前沒有世界观';

  @override
  String get creator_dashboard_unnamed_world1 => '未命名世界观';

  @override
  String get creator_dashboard_delete_world_draft1 => '删除世界观草稿';

  @override
  String get creator_dashboard_private_test1 => '私人试玩';

  @override
  String get creator_dashboard_delete_world_confirm_title1 => '删除世界观草稿？';

  @override
  String get creator_dashboard_delete_world_confirm_body1 =>
      '删除后无法恢复。已上傳的图片不会一併删除。';

  @override
  String get creator_dashboard_draft_deleted1 => '世界观草稿已删除';

  @override
  String get creator_dashboard_validation1 => '创作方向須为 2～100 字，申请原因須为 10～500 字';

  @override
  String get creator_dashboard_confirm_application_title1 => '确认申请创作者后台';

  @override
  String get creator_dashboard_confirm_application_body1 =>
      '申请送出后将由官方审核；通过后即可使用创作者后台。申请后台不代表簽訂合作契約。';

  @override
  String get creator_dashboard_confirm_send1 => '确认提交';

  @override
  String get creator_dashboard_form_heading1 => '申请开通戀戀拾光创作者后台';

  @override
  String get creator_dashboard_form_description1 =>
      '请简单介紹你的创作方向，以及希望如何使用角色数据与粉丝管理功能。审核通过后即可使用创作者后台；此申请不是合作簽約。';

  @override
  String get creator_dashboard_direction_label1 => '创作方向';

  @override
  String get creator_dashboard_direction_hint1 => '例如：现代恋爱、古风、奇幻、BL、GL…';

  @override
  String get creator_dashboard_reason_label1 => '申请后台的原因';

  @override
  String get creator_dashboard_reason_hint1 => '请介紹创作经驗，以及希望使用哪些后台功能';

  @override
  String get creator_dashboard_sending1 => '提交中…';

  @override
  String get creator_dashboard_submit1 => '提交后台申请';

  @override
  String get creator_dashboard_privacy_note1 =>
      '提醒：申请不保证通过，请勿在欄位内填写身分证字号、银行账号或其他敏感个资。';

  @override
  String get creator_dashboard_revoked_limit1 => '后台申请资格已達上限。如有疑問，请联繫官方。';

  @override
  String get creator_dashboard_revoked_notice1 =>
      '创作者后台使用资格已取消。若需重新申请，请依頁面目前的开放状态操作。';

  @override
  String get creator_support_page_title1 => '问题反馈中心';

  @override
  String get creator_support_new_report1 => '新增问题反馈';

  @override
  String get creator_support_error1 => '错误';

  @override
  String get creator_support_no_cases1 => '目前没有反馈记录';

  @override
  String get creator_support_unread1 => '未读';

  @override
  String get creator_support_load_more1 => '加载更多';

  @override
  String get creator_support_category_label1 => '问题分类';

  @override
  String get creator_support_character_optional1 => '相关角色（选填）';

  @override
  String get creator_support_no_character1 => '未指定角色';

  @override
  String get creator_support_report_title1 => '问题标题';

  @override
  String get creator_support_report_description1 => '问题描述';

  @override
  String creator_support_select_images1(int count) {
    return '选择截图（$count/3，单张小于 2MB）';
  }

  @override
  String get creator_support_images_private1 => '截图仅限案件创作者及官方查看。';

  @override
  String get creator_support_submitting1 => '提交中…';

  @override
  String get creator_support_submit1 => '确认提交';

  @override
  String get creator_support_image_too_large1 => '图片超过 2MB，请更换。';

  @override
  String get creator_support_fill_title_description1 => '请填写标题和内容';

  @override
  String get creator_support_case_sent1 => '案件已提交';

  @override
  String creator_support_case_sent_partial1(int count) {
    return '案件已提交，但 $count 张截图上传失败';
  }

  @override
  String get creator_support_detail_title1 => '案件详情';

  @override
  String get creator_support_image_max1 => '单张截图不得超过 2MB';

  @override
  String get creator_support_jpg_png_only1 => '仅支持 JPG / PNG';

  @override
  String get creator_support_reply_sent1 => '回复已发送';

  @override
  String creator_support_reply_sent_partial1(int count) {
    return '文字已发送，但 $count 张图片上传失败';
  }

  @override
  String get creator_support_empty_content1 => '内容不能为空';

  @override
  String get creator_support_recall_message1 => '撤回消息';

  @override
  String get creator_support_delete_message1 => '删除消息';

  @override
  String get creator_support_recall_warning1 => '双方都会看到“此消息已撤回”，附件将无法查看。';

  @override
  String get creator_support_delete_warning1 => '仅从自己的界面隐藏，对方仍保留消息。';

  @override
  String get creator_support_cancel1 => '取消';

  @override
  String get creator_support_confirm1 => '确定';

  @override
  String get creator_support_operation_success1 => '操作成功';

  @override
  String get creator_support_edit_message1 => '编辑消息';

  @override
  String creator_support_recall_remaining1(int seconds) {
    return '撤回消息（剩余 $seconds 秒）';
  }

  @override
  String get creator_support_recall_expired1 => '撤回消息（已超过 60 秒）';

  @override
  String get creator_support_case_updated1 => '案件已更新';

  @override
  String get creator_support_loading1 => '加载中…';

  @override
  String creator_support_creator_uid1(String uid) {
    return '创作者 UID：$uid';
  }

  @override
  String get creator_support_internal_note1 => '官方内部备注（创作者不可见）';

  @override
  String get creator_support_save_internal_note1 => '保存内部备注';

  @override
  String get creator_support_case_images1 => '案件截图';

  @override
  String get creator_support_official1 => '恋恋拾光官方';

  @override
  String get creator_support_creator1 => '创作者';

  @override
  String get creator_support_recalled1 => '此消息已撤回';

  @override
  String get creator_support_edited1 => '已编辑';

  @override
  String get creator_support_reply_hint1 => '输入回复……';

  @override
  String get creator_support_attach_image1 => '添加截图（最多 3 张）';

  @override
  String get creator_support_send1 => '发送';

  @override
  String get creator_support_admin_title1 => '创作者案件管理';

  @override
  String get creator_support_new_reply1 => '新回复';

  @override
  String get creator_support_load_more_cases1 => '加载更多案件';

  @override
  String get creator_support_image_load_error1 => '截图加载失败';

  @override
  String get creator_support_edit_hint1 => '修改消息内容';

  @override
  String get creator_support_save1 => '保存';

  @override
  String get creator_support_status_pending1 => '待处理';

  @override
  String get creator_support_status_progress1 => '处理中';

  @override
  String get creator_support_status_waiting1 => '等待补充';

  @override
  String get creator_support_status_resolved1 => '已结案';

  @override
  String get creator_support_cat_character1 => '角色管理问题';

  @override
  String get creator_support_cat_ai1 => 'AI 角色互动异常';

  @override
  String get creator_support_cat_dashboard1 => '创作者后台问题';

  @override
  String get creator_support_cat_cooperation1 => '合作与权益问题';

  @override
  String get creator_support_cat_other1 => '其他问题';

  @override
  String get desktop_widget_size_small1 => '小';

  @override
  String get desktop_widget_size_medium1 => '中';

  @override
  String get desktop_widget_size_large1 => '大';

  @override
  String get desktop_widget_cancel1 => '取消';

  @override
  String get desktop_widget_delete1 => '删除';

  @override
  String desktop_widget_days_remaining1(int days) {
    return '还有 $days 天';
  }

  @override
  String get desktop_widget_days_today1 => '就是今天';

  @override
  String desktop_widget_days_elapsed1(int days) {
    return '已过 $days 天';
  }

  @override
  String get desktop_widget_daily_quote1 => '今日一句';

  @override
  String get desktop_widget_update_daily1 => '每天更新一次';

  @override
  String get desktop_widget_character_birthday1 => '角色生日';

  @override
  String get desktop_widget_change1 => '更换';

  @override
  String get desktop_widget_mood1 => '心情';

  @override
  String get desktop_widget_current_state1 => '当前状态';

  @override
  String get desktop_widget_location1 => '地点';

  @override
  String get desktop_widget_relationship1 => '关系';

  @override
  String get desktop_widget_outfit1 => '衣着';

  @override
  String get desktop_widget_weather1 => '天气';

  @override
  String get desktop_widget_thought1 => '想法';

  @override
  String get desktop_widget_action1 => '动作';

  @override
  String get desktop_widget_affinity1 => '好感度';

  @override
  String get desktop_widget_character_status1 => '角色状态';

  @override
  String get desktop_widget_no_posts1 => '目前还没有角色动态';

  @override
  String get desktop_widget_crop_position1 => '调整角色位置';

  @override
  String get desktop_widget_crop_action1 => '放大／拖动调整取景';

  @override
  String get desktop_widget_crop_hint1 => '进入调整画面后可双指缩放、单指拖动，不会再带着整个页面一起上下移动。';

  @override
  String get desktop_widget_crop_title1 => '调整角色取景';

  @override
  String get desktop_widget_reset1 => '重置';

  @override
  String get desktop_widget_crop_instructions1 =>
      '单指拖动调整上下左右位置；双指缩放调整大小。框内看到的，就是桌面小工具会显示的范围。';

  @override
  String desktop_widget_crop_position_scale1(int x, int y, String scale) {
    return '位置：$x% / $y%　缩放：$scale×';
  }

  @override
  String get desktop_widget_apply1 => '应用';

  @override
  String get desktop_widget_just_posted1 => '刚刚更新了动态';

  @override
  String get desktop_widget_important_day1 => '重要的日子';

  @override
  String get desktop_widget_no_date1 => '尚未选择日期';

  @override
  String get desktop_widget_first_met1 => '和他相遇';

  @override
  String get desktop_widget_error1 => '错误';

  @override
  String get event_memory_select_character_title1 => '选择角色';

  @override
  String get event_memory_my_characters1 => '我的角色';

  @override
  String get event_memory_friend_characters1 => '好友角色';

  @override
  String get event_memory_friend_badge1 => '好友';

  @override
  String get event_memory_unnamed_character1 => '未命名角色';

  @override
  String get event_memory_generic_error1 => '错误';

  @override
  String get memory_collection_title1 => '拾光收藏';

  @override
  String get memory_collection_avatar_frames1 => '头像框';

  @override
  String get memory_collection_stickers1 => '贴纸';

  @override
  String get memory_collection_memories1 => '回忆';

  @override
  String get memory_collection_try_again1 => '请稍后再试一次。';

  @override
  String get memory_collection_error1 => '错误';

  @override
  String get memory_collection_chat_background1 => '聊天背景';

  @override
  String get memory_collection_got_it1 => '知道了';

  @override
  String get memory_collection_not_now1 => '先不要';

  @override
  String get memory_collection_confirm_delete1 => '确认删除';

  @override
  String get memory_collection_close1 => '关闭';

  @override
  String get memory_collection_delete1 => '删除';

  @override
  String get memory_collection_image_preparing1 => '图片准备中';

  @override
  String get memory_collection_remove_favorite1 => '取消收藏';

  @override
  String get memory_collection_removed1 => '已取消收藏';

  @override
  String get event_memory_performance_opening1 => '有些瞬间，\n并不会因为故事结束而消失。';

  @override
  String get event_memory_performance_generic_error1 => '错误';

  @override
  String get event_memory_performance_collected1 => '已收藏';

  @override
  String get event_memory_performance_saving1 => '正在保存…';

  @override
  String get event_memory_performance_save_gallery1 => '保存到手机相册';

  @override
  String get event_memory_performance_done1 => '完成';

  @override
  String get event_memory_performance_uncollect_title1 => '取消收藏？';

  @override
  String get event_memory_performance_not_now1 => '先不要';

  @override
  String get event_memory_performance_uncollect1 => '取消收藏';

  @override
  String get event_memory_performance_uncollected1 => '已取消收藏';

  @override
  String get event_memory_performance_login_to_collect1 => '请先登录后再收藏这段回忆';

  @override
  String get event_memory_performance_web_gallery_unsupported1 =>
      '网页版目前不支持直接保存到手机相册';

  @override
  String get event_memory_performance_gallery_permission1 => '需要相册权限才能保存这段回忆';

  @override
  String get event_memory_performance_image_not_ready1 => '回忆图片尚未准备好，请重试';

  @override
  String get event_memory_performance_gallery_saved1 => '已保存到手机相册';

  @override
  String get event_memory_performance_skip1 => '跳过';

  @override
  String get event_memory_performance_memory_label1 => '回忆';

  @override
  String get event_memory_performance_tap_continue1 => '点击继续';

  @override
  String get event_memory_performance_tap_show_full1 => '点击显示全文';

  @override
  String get event_memory_performance_brand_limited_memory1 => '恋恋拾光・限定回忆';

  @override
  String get event_ended1 => '活动已结束';

  @override
  String get event_default_name1 => '限时活动';

  @override
  String get event_default_subtitle1 => '与他一起留下这个季节的特别回忆。';

  @override
  String get event_currency_default1 => '活动货币';

  @override
  String get event_tasks_today1 => '今日任务';

  @override
  String event_tasks_subtitle1(String currency) {
    return '完成任务，收集$currency，解锁更多限定内容。';
  }

  @override
  String get event_milestones_title1 => '累计进度';

  @override
  String event_milestones_subtitle1(String currency) {
    return '累计$currency，领取活动限定奖励。';
  }

  @override
  String get event_memory_title1 => '限定回忆';

  @override
  String get event_memory_subtitle1 => '留下这次活动的专属回忆。';

  @override
  String get event_shop_title1 => '活动商店';

  @override
  String event_shop_subtitle1(String currency) {
    return '使用$currency兑换限定奖励。';
  }

  @override
  String get event_info_title1 => '活动说明';

  @override
  String get event_info_default1 =>
      '活动期间完成指定任务即可获得活动货币。\n兑换的奖励将按照活动规则发放至账号。\n活动结束后，未使用的活动货币将按活动规则处理。';

  @override
  String get event_generic_error1 => '错误';

  @override
  String get event_task_default1 => '活动任务';

  @override
  String get event_claimed1 => '已领取';

  @override
  String get event_claim1 => '领取';

  @override
  String get event_in_progress1 => '进行中';

  @override
  String get event_reward_default1 => '限定奖励';

  @override
  String get event_product_default1 => '活动商品';

  @override
  String get event_cancel1 => '取消';

  @override
  String get event_confirm_exchange1 => '确认兑换';

  @override
  String get event_limited_product1 => '限定商品';

  @override
  String event_insufficient_currency1(String currency) {
    return '$currency不足';
  }

  @override
  String get event_close1 => '关闭';

  @override
  String event_redeemed_count_limit1(int count, int max) {
    return '已兑换 $count / $max 次';
  }

  @override
  String event_redeemed_count1(int count) {
    return '已兑换 $count 次';
  }

  @override
  String get event_redeemed1 => '已兑换';

  @override
  String get event_exchange1 => '兑换';

  @override
  String get login_account_deletion_started1 => '账号已进入删除程序';

  @override
  String get login_account_deletion_expired_description1 =>
      '此账号已超过三天取消期限，无法再恢复使用。如需协助，请联系客服。';

  @override
  String get login_account_deletion_confirm1 => '确定';

  @override
  String get event_memory_limited_title1 => '限定回忆';

  @override
  String get moment_detail_add_photo1 => '添加照片';

  @override
  String get moment_detail_error1 => '错误';

  @override
  String get notification_claim_before_delete1 => '请先领取花花，再删除礼物信件';

  @override
  String get notification_error1 => '错误';

  @override
  String get notification_creator_gift_already_claimed1 => '这份花花已经领取过';

  @override
  String notification_creator_gift_claim_success1(Object amount) {
    return '成功领取 $amount 朵花花！';
  }

  @override
  String get notification_creator_gift_title1 => '创作者赠礼';

  @override
  String notification_creator_gift_amount1(Object amount) {
    return '$amount 朵花花';
  }

  @override
  String get notification_creator_gift_claimed1 => '已领取';

  @override
  String get notification_creator_gift_claiming1 => '领取中…';

  @override
  String get notification_creator_gift_claim_button1 => '领取花花';

  @override
  String get notification_support_subject1 => '玩家提交的标题';

  @override
  String get notification_support_content1 => '玩家提交的内容';

  @override
  String get notification_support_reported1 => '被举报的内容';

  @override
  String get notification_support_reply1 => '客服回复';

  @override
  String get notification_share_mail1 => '分享信件';

  @override
  String get notification_original_question1 => '你之前询问';

  @override
  String get notification_preferences_chat_title1 => '角色聊天';

  @override
  String get notification_preferences_chat_subtitle1 => '角色回复消息的推送通知';

  @override
  String get notification_preferences_moments_title1 => '新动态';

  @override
  String get notification_preferences_moments_subtitle1 => '关注的创作者及角色发布新帖子';

  @override
  String get notification_preferences_social_title1 => '社交通知';

  @override
  String get notification_preferences_social_subtitle1 => '点赞、评论、关注与角色互动';

  @override
  String get notification_preferences_announcements_title1 => '官方公告';

  @override
  String get notification_preferences_announcements_subtitle1 => '一般官方公告推送';

  @override
  String get notification_preferences_events_title1 => '活动提醒';

  @override
  String get notification_preferences_events_subtitle1 => '活动即将结束的推送通知';

  @override
  String get notification_preferences_save_failed1 => '通知设置保存失败，请稍后重试';

  @override
  String get notification_preferences_page_title1 => '通知偏好';

  @override
  String get notification_preferences_login_required1 => '请先登录账号';

  @override
  String get notification_preferences_load_failed1 => '无法读取通知偏好，请稍后再试';

  @override
  String get notification_preferences_footer1 =>
      '此处的设置会同步至同一玩家账号的所有设备。手机系统通知权限须在每台设备上分别设置。关闭推送不会删除游戏内邮箱或已收到的通知。';

  @override
  String get official_studio_text_0011 => '导览已结束，但同步观看纪录失败，之后可能再次显示';

  @override
  String get official_studio_text_0021 => '请先登入帐号';

  @override
  String get official_studio_text_0031 => '合作创作者专区';

  @override
  String get official_studio_text_0041 => '说明';

  @override
  String get official_studio_text_0051 => '无法验证合作创作者资格，请稍后再试';

  @override
  String get official_studio_text_0061 => '目前没有官方合作创作者权限。\n如已审核通过，请联系官方确认开通状态。';

  @override
  String get official_studio_text_0071 => '已认证合作创作者';

  @override
  String get official_studio_text_0081 => '欢迎回到恋恋拾光创作者专区。专属功能将陆续开放。';

  @override
  String get official_studio_text_0091 => '专属工具';

  @override
  String get official_studio_text_0101 => '粉丝管理';

  @override
  String get official_studio_text_0111 => '查看追踪者、移除粉丝';

  @override
  String get official_studio_text_0121 => '创作数据';

  @override
  String get official_studio_text_0131 => '角色人气与累计游玩次数';

  @override
  String get official_studio_text_0141 => '粉丝信件';

  @override
  String get official_studio_text_0151 => '寄送讯息给追踪者';

  @override
  String get official_studio_text_0161 => '粉丝福利';

  @override
  String get official_studio_text_0171 => '赠送自己的花花给追踪者';

  @override
  String get official_studio_text_0181 => '每月创作奖励';

  @override
  String get official_studio_text_0191 => '新建并公开 3 位角色，可领取 300 花花';

  @override
  String get official_studio_text_0201 => '专属横幅';

  @override
  String get official_studio_text_0211 => '设定创作者公开页面的横幅图片';

  @override
  String get official_studio_text_0221 => '合作资讯';

  @override
  String get official_studio_text_0231 => '合作状态、权益与公告';

  @override
  String get official_studio_text_0241 => '问题回报中心';

  @override
  String get official_studio_text_0251 => '提出问题、查看官方回覆与处理进度';

  @override
  String get official_studio_text_0261 => '资格验证失败，请稍后重试';

  @override
  String get official_studio_text_0271 => '目前没有官方合作创作者权限';

  @override
  String get official_studio_text_0281 => '公开角色资料载入失败';

  @override
  String get official_studio_text_0291 => '创作总览';

  @override
  String get official_studio_text_0301 => '累计游玩次数';

  @override
  String get official_studio_text_0311 => '目前追踪者';

  @override
  String get official_studio_text_0321 => '暂无法取得';

  @override
  String get official_studio_text_0331 => '各公开角色';

  @override
  String get official_studio_text_0341 => '还没有公开角色，发布后就会显示在这里。';

  @override
  String get official_studio_text_0351 => '未命名角色';

  @override
  String get official_studio_text_0361 => '累计游玩次数（playCount）';

  @override
  String get official_studio_text_0371 =>
      '数据以资料库现有栏位为准；累计游玩次数不等于聊天讯息数、独立玩家数或收入。';

  @override
  String get official_studio_text_0381 => '追踪者资料载入失败';

  @override
  String get official_studio_text_0391 => '目前还没有追踪者';

  @override
  String get official_studio_text_0401 => '追踪者名单';

  @override
  String get official_studio_text_0411 => '目前显示最多 100 位追踪者；仅显示公开昵称与头像。';

  @override
  String get official_studio_text_0421 => '移除粉丝';

  @override
  String get official_studio_text_0431 => '取消';

  @override
  String get official_studio_text_0441 => '确认移除';

  @override
  String get official_studio_text_0451 => '已移除粉丝';

  @override
  String get official_studio_text_0461 => '移除失败，请稍后重试';

  @override
  String get official_studio_text_0471 => '玩家';

  @override
  String get official_studio_text_0481 => '无法载入公开资料';

  @override
  String get official_studio_text_0491 => '这位玩家';

  @override
  String get official_studio_text_0501 => '裁切后图片仍过大，请使用其他图片';

  @override
  String get official_studio_text_0511 => '横幅已更新';

  @override
  String get official_studio_text_0521 => '图片处理失败，请重新选择图片';

  @override
  String get official_studio_text_0531 => '已移除横幅';

  @override
  String get official_studio_text_0541 => '移除失败';

  @override
  String get official_studio_text_0551 => '请先登入';

  @override
  String get official_studio_text_0561 => '公开页横幅';

  @override
  String get official_studio_text_0571 => '图片读取失败';

  @override
  String get official_studio_text_0581 => '尚未设定横幅';

  @override
  String get official_studio_text_0591 => '选择照片后可在白色取景框内调整位置、缩放，确认后才上传。';

  @override
  String get official_studio_text_0601 => '处理中…';

  @override
  String get official_studio_text_0611 => '选择图片并裁切';

  @override
  String get official_studio_text_0621 => '移除目前横幅';

  @override
  String get official_studio_text_0631 => '无法开启这张图片';

  @override
  String get official_studio_text_0641 => '裁切后档案过大，请更换照片';

  @override
  String get official_studio_text_0651 => '裁切失败，请再试一次';

  @override
  String get official_studio_text_0661 => '调整横幅取景';

  @override
  String get official_studio_text_0671 => '移动照片，选择横幅要显示的范围';

  @override
  String get official_studio_text_0681 => '单指拖曳位置・双指缩放・也可以用下方滑杆';

  @override
  String get official_studio_text_0691 => '白框内的画面，就是上传后的横幅（2.5：1）';

  @override
  String get official_studio_text_0701 => '缩放';

  @override
  String get official_studio_text_0711 => '重设位置';

  @override
  String get official_studio_text_0721 => '裁切中…';

  @override
  String get official_studio_text_0731 => '确认裁切并上传';

  @override
  String get official_studio_text_0741 => '合作资格';

  @override
  String get official_studio_text_0751 => '资格确认中';

  @override
  String get official_studio_text_0761 => '目前可使用的专属工具';

  @override
  String get official_studio_text_0771 => '粉丝管理、创作数据、粉丝信件、花花福利、每月创作奖励及专属横幅。';

  @override
  String get official_studio_text_0781 =>
      '依目前系统规则，当月新建且首次公开 3 位符合资格的角色，可申请领取 300 朵花花。实际资格与核发以后端审核结果为准。';

  @override
  String get official_studio_text_0791 => '官方公告与合约';

  @override
  String get official_studio_text_0801 =>
      '合作条款以双方实际签署的版本与官方正式通知为准；此页不取代合作契约。若有资格或权益相关疑问，请联系官方。';

  @override
  String get official_studio_text_0811 => '信件标题须在 1～100 字之间';

  @override
  String get official_studio_text_0821 => '信件内容须在 1～5000 字之间';

  @override
  String get official_studio_text_0831 => '请选择一位追踪者';

  @override
  String get official_studio_text_0841 => '确认寄送粉丝信件';

  @override
  String get official_studio_text_0851 => '确定寄送给目前的全部追踪者吗？这次将使用 1 次群发额度。';

  @override
  String get official_studio_text_0861 => '确定寄送给这位粉丝吗？这次将使用 1 次单人私信额度。';

  @override
  String get official_studio_text_0871 => '确认寄出';

  @override
  String get official_studio_text_0881 => '已建立寄送工作；信件将由系统陆续投递。';

  @override
  String get official_studio_text_0891 => '今日寄送额度';

  @override
  String get official_studio_text_0901 => '台湾时间每天 00:00 重置；群发一次可寄送给所有追踪者。';

  @override
  String get official_studio_text_0911 => '全体粉丝';

  @override
  String get official_studio_text_0921 => '单一粉丝';

  @override
  String get official_studio_text_0931 => '无法取得粉丝名单';

  @override
  String get official_studio_text_0941 => '目前没有可以寄信的粉丝';

  @override
  String get official_studio_text_0951 => '选择追踪者（前 100 位）';

  @override
  String get official_studio_text_0961 => '信件标题';

  @override
  String get official_studio_text_0971 => '信件内容';

  @override
  String get official_studio_text_0981 => '写一封给粉丝的信……';

  @override
  String get official_studio_text_0991 => '提交中…';

  @override
  String get official_studio_text_1001 => '确认并寄送';

  @override
  String get official_studio_text_1011 => '寄送纪录';

  @override
  String get official_studio_text_1021 => '还没有寄送纪录';

  @override
  String get official_studio_text_1031 => '排队中';

  @override
  String get official_studio_text_1041 => '投递中';

  @override
  String get official_studio_text_1051 => '已完成';

  @override
  String get official_studio_text_1061 => '已取消';

  @override
  String get official_studio_text_1071 => '寄送失败';

  @override
  String get official_studio_text_1081 => '未命名信件';

  @override
  String get official_studio_text_1091 =>
      '寄送纪录显示近 20 笔；取消合作资格后，新的寄送与未投递的工作都会停止。';

  @override
  String get official_studio_text_1101 => '未设定昵称的玩家';

  @override
  String get official_studio_text_1111 => '读取粉丝失败，请稍后重试';

  @override
  String get official_studio_text_1121 => '花花余额不足';

  @override
  String get official_studio_text_1131 => '稍后再说';

  @override
  String get official_studio_text_1141 => '前往商店';

  @override
  String get official_studio_text_1151 => '每位粉丝可赠送 1～1000 朵花花';

  @override
  String get official_studio_text_1161 => '每次请选择 1～20 位粉丝';

  @override
  String get official_studio_text_1171 => '单次赠送最多 5000 朵花花';

  @override
  String get official_studio_text_1181 => '祝福文字最多 300 字';

  @override
  String get official_studio_text_1191 => '确认赠送花花';

  @override
  String get official_studio_text_1201 => '确认赠送';

  @override
  String get official_studio_text_1211 => '这笔赠送已建立，没有重复扣点';

  @override
  String get official_studio_text_1221 => '粉丝福利・花花赠送';

  @override
  String get official_studio_text_1231 => '无法读取花花余额';

  @override
  String get official_studio_text_1241 => '我的花花余额';

  @override
  String get official_studio_text_1251 => '花花从妳自己的帐户扣除，不会由平台额外发放。';

  @override
  String get official_studio_text_1261 => '选择粉丝（单次最多 20 位）';

  @override
  String get official_studio_text_1271 => '依玩家目前公开昵称或 UID 搜寻；实际送出时由伺服器再次验证。';

  @override
  String get official_studio_text_1281 => '搜寻粉丝';

  @override
  String get official_studio_text_1291 => '输入昵称或玩家 UID';

  @override
  String get official_studio_text_1301 => '清除搜寻';

  @override
  String get official_studio_text_1311 => '目前没有可以赠送的粉丝';

  @override
  String get official_studio_text_1321 => '这批没有符合的粉丝，可以继续搜寻';

  @override
  String get official_studio_text_1331 => '找不到符合的粉丝';

  @override
  String get official_studio_text_1341 => '单次最多选择 20 位粉丝';

  @override
  String get official_studio_text_1351 => '搜寻中…';

  @override
  String get official_studio_text_1361 => '载入更多粉丝';

  @override
  String get official_studio_text_1371 => '继续搜寻更多粉丝';

  @override
  String get official_studio_text_1381 => '每位粉丝赠送花花';

  @override
  String get official_studio_text_1391 => '例如：10';

  @override
  String get official_studio_text_1401 => '祝福文字（选填）';

  @override
  String get official_studio_text_1411 => '预计扣除';

  @override
  String get official_studio_text_1421 =>
      '每次最多 20 位粉丝，单次最多 5000 朵。送出时先扣除创作者花花，玩家须至信箱手动领取后才会入帐。';

  @override
  String get official_studio_text_1431 => '无法读取每月任务';

  @override
  String get official_studio_text_1441 => '读取进度失败，请稍后重试';

  @override
  String get official_studio_text_1451 => '确认领取创作奖励';

  @override
  String get official_studio_text_1461 => '确定要领取本月 300 朵花花吗？同一月份仅能领取一次。';

  @override
  String get official_studio_text_1471 => '确认领取';

  @override
  String get official_studio_text_1481 => '本月奖励已领取';

  @override
  String get official_studio_text_1491 => '成功领取 300 朵花花！';

  @override
  String get official_studio_text_1501 => '领取失败，请稍后重试';

  @override
  String get official_studio_text_1511 => '无法确认领取结果，请重新整理纪录';

  @override
  String get official_studio_text_1521 => '本月';

  @override
  String get official_studio_text_1531 => '每月新建立并首次公开 3 位不同角色，手动领取 300 朵花花。';

  @override
  String get official_studio_text_1541 =>
      '规则：仅限已签约并认证的合作创作者；当月新建、当月首次公开、目前仍公开的不同角色才计入。私人角色、草稿、旧角色重新公开均不计入。台湾时间每月重置，每月限领一次。';

  @override
  String get official_studio_text_1551 =>
      '如有重复、空白或违反创作规范的角色，官方得依合作条款暂停审查或合作资格。';

  @override
  String get official_studio_text_1561 => '欢迎加入官方合作创作者';

  @override
  String get official_studio_text_1571 => '掌握作品表现，与粉丝保持联系';

  @override
  String get official_studio_text_1581 => '分享花花，领取专属创作奖励';

  @override
  String get official_studio_text_1591 => '打造专属页面，随时取得协助';

  @override
  String get official_studio_text_1601 => '妳的专属创作空间';

  @override
  String get official_studio_text_1611 => '粉丝管理・创作数据・粉丝信件';

  @override
  String get official_studio_text_1621 => '粉丝福利・每月创作奖励';

  @override
  String get official_studio_text_1631 => '专属横幅・合作资讯・问题回报';

  @override
  String get official_studio_text_1641 =>
      '欢迎来到《恋恋拾光》官方合作创作者专区。这里整合了创作管理、粉丝互动、专属福利及合作资讯，让妳能更方便地经营自己的角色与创作。';

  @override
  String get official_studio_text_1651 =>
      '妳可以查看追踪者、管理粉丝名单，并了解公开角色的游玩次数与作品表现。也可以透过粉丝信件，向一位粉丝或所有追踪者传达讯息。';

  @override
  String get official_studio_text_1661 =>
      '可以将自己帐户中的花花赠送给粉丝，传递一份小小心意。另外，每月新建并首次公开符合资格的角色，还有机会领取专属创作奖励。';

  @override
  String get official_studio_text_1671 =>
      '上传专属横幅，打造属于自己的创作者页面。合作相关规范与权益可以在「合作资讯」查看；遇到问题，也可以透过「问题回报中心」联系官方。';

  @override
  String get official_studio_text_1681 => '只有符合官方合作资格的创作者，才能使用这里的专属功能。';

  @override
  String get official_studio_text_1691 => '粉丝信件设有每日寄送额度，使用前请留意页面中的额度说明。';

  @override
  String get official_studio_text_1701 =>
      '赠送花花会扣除自己的余额；每月创作奖励依现行活动规则与系统审核结果发放。';

  @override
  String get official_studio_text_1711 => '未来新增的创作者专属功能，也会陆续在这里开放。';

  @override
  String get official_studio_text_1721 => '创作者专区导览';

  @override
  String get official_studio_text_1731 => '略过';

  @override
  String get official_studio_text_1741 => '上一步';

  @override
  String get official_studio_text_1751 => '完成';

  @override
  String get official_studio_text_1761 => '下一步';

  @override
  String official_studio_text_1771(String name) {
    return '确定将「$name」移出追踪者名单吗？对方将不再追踪你，但未来仍可再次追踪。';
  }

  @override
  String official_studio_text_1781(int count) {
    return '单人私信：$count / 30 封';
  }

  @override
  String official_studio_text_1791(int count) {
    return '全体粉丝群发：$count / 5 次';
  }

  @override
  String official_studio_text_1801(int count) {
    return '赠送成功！$count 朵花花已寄到粉丝信箱，等待领取。';
  }

  @override
  String official_studio_text_1811(int count) {
    return '$count 朵 🌸';
  }

  @override
  String official_studio_text_1821(int count) {
    return '$count 位';
  }

  @override
  String official_studio_text_1831(int count) {
    return '$count 朵';
  }

  @override
  String official_studio_text_1841(String month) {
    return '$month 创作奖励';
  }

  @override
  String official_studio_text_1851(int count) {
    return '本月进度：$count / 3 位';
  }

  @override
  String official_studio_text_1861(int count) {
    return '尚差 $count 位公开角色';
  }

  @override
  String official_studio_text_1871(int count) {
    return '花花余额不足，尚缺 $count 朵';
  }

  @override
  String get official_studio_text_1881 => '读取信件额度失败，请稍后重试';

  @override
  String get official_studio_text_1891 => '寄送未确认成功，请检查纪录后重试';

  @override
  String get official_studio_text_1901 => '连线失败，请确认纪录后再重试';

  @override
  String get official_studio_text_1911 => '赠送未确认成功，请先查询纪录再重试。';

  @override
  String official_studio_text_1921(int balance, int total, int missing) {
    return '目前余额：$balance 朵\n本次需要：$total 朵\n尚缺少：$missing 朵\n\n可以前往商店补充花花。';
  }

  @override
  String official_studio_text_1931(int followers, int amount, int total) {
    return '即将赠送给 $followers 位粉丝，每人 $amount 朵，共扣除 $total 朵花花。\n赠送完成后无法自行撤回。';
  }

  @override
  String official_studio_text_1941(String mode, String status, int count) {
    return '$mode · $status · 已投递 $count 人';
  }

  @override
  String get official_studio_text_1951 => '公开角色';

  @override
  String get official_studio_text_1961 => '读取中…';

  @override
  String get official_studio_text_1971 => '选择粉丝';

  @override
  String get official_studio_text_1981 => '本月已领取';

  @override
  String get preference_selection_title1 => '选择你喜欢的角色类型';

  @override
  String get preference_selection_description1 =>
      '挑选 3～5 个你感兴趣的标签，让我们推荐更合你心意的角色。';

  @override
  String get preference_selection_recommendation_note1 =>
      '这些偏好仅用于改善推荐，你之后仍可以探索其他类型的角色。';

  @override
  String get preference_selection_selected1 => '已选择';

  @override
  String get preference_selection_start1 => '开始探索';

  @override
  String preference_selection_max_error1(int count) {
    return '最多只能选择 $count 个标签';
  }

  @override
  String get preference_selection_save_failed1 => '保存偏好失败，请稍后再试';

  @override
  String get preference_group_personality1 => '性格气质';

  @override
  String get preference_group_relationship_age1 => '关系・年龄感';

  @override
  String get preference_group_story1 => '故事氛围';

  @override
  String get preference_tag_gentle1 => '温柔';

  @override
  String get preference_tag_cold1 => '高冷';

  @override
  String get preference_tag_scheming1 => '腹黑';

  @override
  String get preference_tag_tsundere1 => '傲娇';

  @override
  String get preference_tag_loyal1 => '忠犬';

  @override
  String get preference_tag_yandere1 => '病娇';

  @override
  String get preference_tag_mysterious1 => '神秘';

  @override
  String get preference_tag_healing1 => '治愈';

  @override
  String get preference_tag_gap_moe1 => '反差感';

  @override
  String get preference_tag_older1 => '年上';

  @override
  String get preference_tag_younger1 => '年下';

  @override
  String get preference_tag_ceo1 => '霸总';

  @override
  String get preference_tag_school1 => '校园';

  @override
  String get preference_tag_workplace1 => '职场';

  @override
  String get preference_tag_ancient1 => '古风';

  @override
  String get preference_tag_nonhuman1 => '非人';

  @override
  String get private_label1 => '私密';

  @override
  String get profile_page_world_tab1 => '开放世界';

  @override
  String get profile_page_login_required1 => '请先登录';

  @override
  String get profile_page_world_load_failed1 => '读取世界观失败，请稍后再试';

  @override
  String get profile_page_my_worlds1 => '我的开放世界';

  @override
  String get profile_page_create_world1 => '创建世界观';

  @override
  String get profile_page_worlds_empty1 => '还没有创建开放世界';

  @override
  String get profile_page_worlds_empty_hint1 => '创建你的第一个世界观吧';

  @override
  String get profile_page_world_untitled1 => '未命名世界观';

  @override
  String get profile_page_world_public1 => '公开';

  @override
  String get profile_page_world_private1 => '私人';

  @override
  String profile_page_world_character_count1(int count) {
    return '$count 位人物';
  }

  @override
  String get profile_page_world_enter_chat1 => '进入聊天';

  @override
  String get profile_page_world_edit1 => '编辑';

  @override
  String get profile_page_create_character1 => '创建角色';

  @override
  String get profile_page_event_frame_default1 => '活动头像框';

  @override
  String get public_worlds_explore_title1 => '探索公开世界';

  @override
  String get public_worlds_search_tooltip1 => '搜索开放世界';

  @override
  String get public_worlds_load_failed1 => '公开世界暂时无法加载';

  @override
  String get public_worlds_refresh1 => '重新加载';

  @override
  String get public_worlds_empty1 => '公开世界正在准备中，敬请期待';

  @override
  String get public_worlds_unnamed1 => '未命名世界';

  @override
  String get world_explore_subtitle1 => '走进不同的世界，探索不一样的旅程';

  @override
  String get settings_notification_preferences_title1 => '通知偏好';

  @override
  String get settings_notification_preferences_subtitle1 => '设置想收到的通知类型，跨设备同步';

  @override
  String get settings_admin_section1 => '管理';

  @override
  String get settings_admin_dashboard1 => '管理后台';

  @override
  String get settings_admin_tools_subtitle1 => '拾光内部管理工具';

  @override
  String get world_chat_back1 => '返回';

  @override
  String get world_chat_mode_tooltip1 => '回复模式（AI 与扣花尚未连接）';

  @override
  String get world_chat_menu1 => '世界观菜单';

  @override
  String get world_chat_mode_story1 => '剧情';

  @override
  String get world_chat_mode_immersive1 => '沉浸';

  @override
  String get world_chat_mode_resonance1 => '共鸣';

  @override
  String get world_chat_mode_interaction1 => '互动';

  @override
  String world_chat_mode_cost1(String mode, int cost) {
    return '$mode · $cost 朵花花';
  }

  @override
  String world_memo_read_failed1(String error) {
    return '备忘录读取失败：$error';
  }

  @override
  String get world_memo_sync_failed1 => '同步暂时失败，目前显示上次读取的备忘录。';

  @override
  String get world_memo_server_no_id1 => '服务器未返回备忘录 ID';

  @override
  String world_memo_save_failed1(String error) {
    return '保存失败：$error';
  }

  @override
  String get world_memo_delete_title1 => '删除备忘录？';

  @override
  String get world_memo_delete_warning1 => '删除后无法恢复。';

  @override
  String get world_memo_cancel1 => '取消';

  @override
  String get world_memo_delete1 => '删除';

  @override
  String world_memo_cancel_reminder_failed1(String error) {
    return '备忘录已删除，但取消旧设备提醒失败：$error';
  }

  @override
  String world_memo_delete_failed1(String error) {
    return '删除失败：$error';
  }

  @override
  String get world_memo_title1 => '备忘录';

  @override
  String world_memo_world_personal1(String worldName) {
    return '$worldName｜个人备忘录';
  }

  @override
  String get world_memo_sync_notice1 => '提醒时间会跨设备同步，并通过推送通知已登录且允许通知的设备。';

  @override
  String get world_memo_loading1 => '正在读取…';

  @override
  String get world_memo_empty1 => '暂无备忘录，点击右下角＋新增';

  @override
  String world_memo_reminder_date1(String date) {
    return '提醒日期：$date';
  }

  @override
  String get world_memo_reminder_future1 => '提醒时间必须晚于现在';

  @override
  String get world_memo_content_required1 => '请先输入备忘录内容';

  @override
  String get world_memo_edit_title1 => '编辑备忘录';

  @override
  String get world_memo_add_title1 => '新增备忘录';

  @override
  String get world_memo_content_label1 => '备忘录内容';

  @override
  String get world_memo_content_hint1 => '写下想记住的事情…';

  @override
  String get world_memo_reminder_settings1 => '提醒设置';

  @override
  String get world_memo_no_reminder1 => '未设置提醒';

  @override
  String get world_memo_reminder_choose1 => '选择日期和时间，使用云端跨设备提醒';

  @override
  String get world_memo_clear_reminder1 => '清除提醒日期';

  @override
  String get world_memo_save1 => '保存备忘录';

  @override
  String get world_chat_open_world1 => '开放世界';

  @override
  String get world_chat_flower_sync1 => '花花余额暂时无法同步';

  @override
  String get world_chat_web_store_unavailable1 => '网页版暂不支持购买花花';

  @override
  String get world_chat_sync_unavailable1 => '即时同步暂时不可用，仍可重新进入读取记录';

  @override
  String get world_chat_stopped1 => '已停止生成，本次不扣花花';

  @override
  String get world_chat_cannot_stop1 => '回复可能已完成，无法再停止；请确认聊天记录与花花';

  @override
  String get world_chat_stop_retry1 => '停止请求暂时失败，请再试一次';

  @override
  String get world_chat_connection_failed1 => '连接失败';

  @override
  String get world_chat_network_failed1 => '网络暂时无法连接';

  @override
  String get world_chat_no_regenerate1 => '尚无可重新生成的回复';

  @override
  String get world_chat_paid_regenerate1 => '付费重新生成';

  @override
  String get world_chat_cancel1 => '取消';

  @override
  String get world_chat_confirm1 => '确认';

  @override
  String get world_chat_no_continue1 => '尚无可接续的剧情';

  @override
  String get world_chat_no_save1 => '目前还没有可以保存的对话';

  @override
  String get world_chat_loading1 => '聊天室仍在加载中';

  @override
  String get world_chat_unnamed_character1 => '未命名角色';

  @override
  String get world_chat_bg_wait1 => '聊天室加载完成后即可更换背景';

  @override
  String get world_chat_sign_in1 => '请先登录账号';

  @override
  String get world_chat_choose_mode1 => '选择世界观模式';

  @override
  String get world_chat_mode_charge_expl1 => '每条成功回复按模式扣花花；失败不收费';

  @override
  String get world_chat_photo_selected1 => '已选取照片';

  @override
  String get world_chat_got_it1 => '知道了';

  @override
  String get world_chat_status_settings1 => '世界观状态栏设置';

  @override
  String get world_chat_save_settings1 => '保存设置';

  @override
  String get world_chat_status_saved1 => '已保存此世界的状态栏显示偏好';

  @override
  String get world_chat_not_ready1 => '世界观聊天室尚未就绪';

  @override
  String get world_chat_enter_first1 => '请先进入世界观聊天室';

  @override
  String get world_chat_photo1 => '照片';

  @override
  String get world_chat_profile1 => '拾光档案';

  @override
  String get world_chat_interaction1 => '互动玩法';

  @override
  String get world_chat_theater1 => '剧场';

  @override
  String get world_chat_status1 => '状态栏';

  @override
  String get world_chat_secret1 => '秘密篇章';

  @override
  String get world_chat_mood1 => '心情';

  @override
  String get world_chat_outfit1 => '服装';

  @override
  String get world_chat_relationship1 => '关系';

  @override
  String get world_chat_thought1 => '想法';

  @override
  String get world_chat_weather1 => '天气';

  @override
  String get world_chat_current_state1 => '目前状态';

  @override
  String get world_chat_action1 => '动作';

  @override
  String get world_chat_affinity1 => '好感度';

  @override
  String get world_chat_generating1 => '世界正在悄悄运转…';

  @override
  String get world_chat_screenshot1 => '截图分享';

  @override
  String get world_chat_copy1 => '复制内容';

  @override
  String get world_chat_copied1 => '已复制';

  @override
  String get world_chat_edit1 => '编辑';

  @override
  String get world_chat_delete1 => '删除';

  @override
  String get world_chat_report1 => '举报此对话';

  @override
  String get world_chat_feedback1 => '提建议';

  @override
  String get world_chat_edit_segment1 => '编辑角色段落';

  @override
  String get world_chat_save1 => '保存';

  @override
  String get world_chat_updated1 => '消息已更新';

  @override
  String get world_chat_delete_segment1 => '删除单个段落';

  @override
  String get world_chat_deleted_segment1 => '已删除这一段';

  @override
  String get world_chat_edit_message1 => '编辑消息';

  @override
  String get world_chat_edit_hint1 => '修改你的文字';

  @override
  String get world_chat_delete_conversation1 => '删除对话';

  @override
  String get world_chat_no_chat1 => '尚无对话';

  @override
  String get world_chat_cancel_select1 => '取消选择';

  @override
  String get world_chat_input_hint1 => '书写你们的故事…';

  @override
  String get world_chat_screenshot_done1 => '专属时光已生成';

  @override
  String get world_chat_screenshot_style1 => '切换截图配色';

  @override
  String get world_chat_reselect1 => '重新选择';

  @override
  String get world_chat_download_share1 => '下载并分享';

  @override
  String get world_records_summary_title1 => '剧情摘要';

  @override
  String world_records_loaded_count1(int count) {
    return '已载入 $count 笔聊天讯息；依剧情发生顺序整理。';
  }

  @override
  String get world_records_auto_summary_pending1 =>
      '目前提供已载入对话的剧情回顾；AI 自动浓缩摘要尚未接入。';

  @override
  String get world_records_empty_story1 => '目前没有可以回顾的剧情';

  @override
  String get world_records_narrator_name1 => '世界旁白';

  @override
  String get world_records_relationships_title1 => '人物关系';

  @override
  String get world_records_affinity_note1 => '每位正式角色的好感度独立计算；临时 NPC 不计分。';

  @override
  String get world_records_empty_characters1 => '目前没有正式人物资料';

  @override
  String world_records_affinity_score_with_next1(int score, int next) {
    return '好感度 $score / $next';
  }

  @override
  String world_records_affinity_score_only1(int score) {
    return '好感度 $score';
  }

  @override
  String world_records_relationship_stage1(int stage) {
    return '关系阶段 $stage';
  }

  @override
  String get world_records_local_memo_read_failed1 => '本地备忘录读取失败';

  @override
  String get world_records_memo_saved_local1 => '备忘录已保存在此设备';

  @override
  String get world_records_memo_save_failed1 => '备忘录保存失败';

  @override
  String get world_records_memo_unsaved1 => '备忘录尚未保存';

  @override
  String get world_records_memo_save_before_exit1 => '要先保存再离开吗？';

  @override
  String get world_records_continue_editing1 => '继续编辑';

  @override
  String get world_records_save_and_exit1 => '保存并离开';

  @override
  String get world_records_world_memo_title1 => '给世界的备忘录';

  @override
  String get world_records_save1 => '保存';

  @override
  String get world_records_memo_local_disclaimer1 =>
      '私人备忘录｜此版本仅保存在当前设备，不会发送给 AI，也不会跨设备同步。';

  @override
  String get world_records_memo_hint1 => '记下世界里发现的线索、想完成的事，或想对角色说的话…';

  @override
  String get world_records_narrator_short1 => '旁白';

  @override
  String get world_records_summary_service_missing1 =>
      '剧情摘要服务尚未部署（worldStoryMemory）。请部署后重新进入。';

  @override
  String get world_records_summary_load_failed1 => '暂时无法读取剧情摘要，请稍后重试。';

  @override
  String get world_records_summary_intro1 =>
      '每段相遇与抉择，都将成为故事的一部分。重要经历与人物关系会在此留下记录，陪伴故事继续向前。';

  @override
  String get world_records_summary_empty1 => '故事仍在继续，精彩篇章即将收录于此。';

  @override
  String get world_search_title1 => '搜索对话';

  @override
  String get world_search_hint1 => '搜索人物、对白或世界旁白';

  @override
  String get world_search_clear1 => '清除搜索';

  @override
  String get world_search_start1 => '输入关键词开始搜索';

  @override
  String world_search_results1(int count) {
    return '找到 $count 条结果';
  }

  @override
  String get world_search_empty_prompt1 => '搜索玩家、人物及世界旁白';

  @override
  String get world_search_no_results1 => '没有符合的对话';

  @override
  String get world_search_unknown_speaker1 => '未知人物';

  @override
  String get world_search_collapse1 => '收起';

  @override
  String get world_search_expand1 => '展开';

  @override
  String get world_search_scope1 => '当前搜索范围：聊天室已加载的最近 200 条消息';

  @override
  String get world_menu_subtitle1 => '开放世界 · 功能逐步开放';

  @override
  String get worldAboutUsTitle => '关于我们';

  @override
  String get worldAboutUsAddMemory => '添加记忆';

  @override
  String get worldAboutUsEditMemory => '编辑记忆';

  @override
  String get worldAboutUsAddSharedMemory => '添加共同记忆';

  @override
  String get worldAboutUsEditSharedMemory => '编辑共同记忆';

  @override
  String get worldAboutUsMemoryHint => '记录这段世界剧情中值得记住的人物关系或共同事件';

  @override
  String get worldAboutUsCancel => '取消';

  @override
  String get worldAboutUsSave => '保存';

  @override
  String get worldAboutUsDelete => '删除';

  @override
  String get worldAboutUsSaved => '共同记忆已保存';

  @override
  String worldAboutUsSaveFailed(String error) {
    return '保存失败：$error';
  }

  @override
  String get worldAboutUsSavePermissionHint => '（请检查 Firestore 访问规则）';

  @override
  String get worldAboutUsDeleteConfirmTitle => '删除共同记忆？';

  @override
  String get worldAboutUsDeleteConfirmBody => '删除后，AI 将不再读取这条记忆。';

  @override
  String get worldAboutUsDeleted => '已删除共同记忆';

  @override
  String worldAboutUsDeleteFailed(String error) {
    return '删除失败：$error';
  }

  @override
  String get worldAboutUsSignInRequired => '请先登录，再查看共同记忆。';

  @override
  String get worldAboutUsDescription => '这里记录此世界剧情房间的共同回忆';

  @override
  String worldAboutUsLoadFailed(String error) {
    return '读取记忆失败，请检查 Firestore 权限：$error';
  }

  @override
  String get worldAboutUsEmpty => '目前还没有共同记忆。';

  @override
  String get worldAboutUsEditTooltip => '编辑记忆';

  @override
  String get worldAboutUsDeleteTooltip => '删除记忆';

  @override
  String get weeklyRecommendations => '本周推荐';

  @override
  String get profile_delete_confirm_message =>
      '删除后无法恢复。使用此身份的聊天室将取消套用，聊天记录不会删除。';

  @override
  String get world_menu_chat_section1 => '聊天';

  @override
  String get world_menu_search1 => '搜索对话';

  @override
  String get world_menu_save_transcript1 => '保存对话记录';

  @override
  String get world_menu_memories_background1 => '专属回忆与背景';

  @override
  String get world_menu_relations_section1 => '世界关系';

  @override
  String get world_menu_story_summary1 => '剧情摘要';

  @override
  String get world_menu_relationships1 => '人物关系';

  @override
  String get world_menu_memos1 => '备忘录';

  @override
  String get world_menu_memory_section1 => '记忆管理';

  @override
  String get world_menu_reset_progress1 => '重置世界进度';

  @override
  String get world_chat_book_confirm1 => '确定';

  @override
  String get world_custom_scene_title_required1 => '请先填写剧场标题。';

  @override
  String get world_custom_scene_description_required1 => '请先填写场景说明。';

  @override
  String get world_custom_scene_save_failed1 => '保存失败，请稍后重试。';

  @override
  String get world_custom_scene_edit_title1 => '编辑剧场';

  @override
  String get world_custom_scene_add_title1 => '新增剧场';

  @override
  String get world_discovery_share_desc1 => '走进创作者的开放世界，展开属于你的故事。';

  @override
  String world_discovery_share_text1(
      String title, String description, String link) {
    return '恋恋拾光・开放世界邀请\n\n「$title」\n\n$description\n\n立即探索：$link';
  }

  @override
  String get world_discovery_brand1 => '恋恋拾光';

  @override
  String get world_discovery_invite1 => '开放世界邀请';

  @override
  String get world_discovery_scan1 => '扫码下载';

  @override
  String get world_discovery_cancel1 => '取消';

  @override
  String get world_discovery_share_button1 => '分享邀请卡';

  @override
  String get world_discovery_share_missing_card1 => '找不到开放世界邀请卡';

  @override
  String get world_discovery_share_image_failed1 => '无法生成分享图片';

  @override
  String get world_discovery_share_failed1 => '分享邀请卡失败，请再试一次';

  @override
  String get world_discovery_story_open1 => '故事开场';

  @override
  String get world_discovery_story_unset1 => '尚未设置故事开场';

  @override
  String get world_discovery_first_unset1 => '尚未设置第一句话';

  @override
  String get world_discovery_background_title1 => '世界观背景与说明';

  @override
  String world_discovery_era1(String era) {
    return '时空背景：$era';
  }

  @override
  String get world_discovery_background_unset1 => '尚未设置世界观背景';

  @override
  String get world_discovery_background_full1 => '完整世界背景';

  @override
  String get world_discovery_people_unset1 => '尚未设置人物';

  @override
  String get world_discovery_people_intro1 => '人物介绍';

  @override
  String get world_discovery_appearance_unset1 => '未提供外貌特征';

  @override
  String get world_discovery_creator_unset1 => '暂无创作者资料';

  @override
  String get world_discovery_creator1 => '创作者';

  @override
  String get world_discovery_creator_load_failed1 => '暂时无法读取创作者资料';

  @override
  String world_discovery_world_load_failed1(String error) {
    return '开放世界读取失败：$error';
  }

  @override
  String get world_discovery_unpublished1 => '此世界观未公开';

  @override
  String get world_discovery_open_world1 => '开放世界';

  @override
  String get world_discovery_share_tooltip1 => '分享开放世界';

  @override
  String get world_discovery_world_background1 => '世界背景';

  @override
  String get world_edit_custom_status_title1 => '自定义回复格式／状态栏';

  @override
  String get world_edit_custom_status_hint1 =>
      '选填。可设置世界互动时的状态栏模板，例如时间、地点、人物状态等；此内容不是公开简介。';

  @override
  String get world_edit_custom_status_field1 => '自定义状态栏内容';

  @override
  String get world_discovery_not_playable1 => '这个开放世界尚未开放游玩。';

  @override
  String get world_discovery_enter1 => '进入世界';

  @override
  String get world_edit_login_required1 => '请先登入';

  @override
  String get world_edit_no_edit_permission1 => '无权编辑此世界观';

  @override
  String get world_edit_secret_permission_error1 =>
      '秘密篇章读取权限不足，请确认 Firestore Rules 已部署。已暂停储存以保护原资料。';

  @override
  String world_edit_secret_read_error_code1(String code) {
    return '秘密篇章读取失败（$code），已暂停储存以保护原资料。';
  }

  @override
  String get world_edit_secret_read_error1 => '秘密篇章读取失败，已暂停储存以保护原资料。';

  @override
  String world_edit_world_read_error1(String error) {
    return '读取世界观失败：$error';
  }

  @override
  String world_edit_image_max1(int count) {
    return '世界观最多只能放 $count 张图片';
  }

  @override
  String world_edit_image_read_error1(String error) {
    return '读取图片失败：$error';
  }

  @override
  String get world_edit_tag_heading1 => '主题标签';

  @override
  String get world_edit_tag_max1 => '最多选择 5 个标签';

  @override
  String get world_edit_tag_custom1 => '标签（可自订，以顿号分隔）';

  @override
  String get world_edit_secret_not_ready1 =>
      '秘密篇章尚未成功读取，为保护既有内容暂时无法发布。请确认权限并重新开启页面。';

  @override
  String get world_edit_required_publish1 => '请完成世界名称、至少一张图片、世界背景、故事开场与第一句话';

  @override
  String get world_edit_max_tags_save1 => '主题标签最多 5 个，请删减后再储存';

  @override
  String get world_edit_secret_validation1 => '每章请填写标题、解锁条件与秘密内容，最多 12 章';

  @override
  String get world_edit_draft_saved1 => '开放世界草稿与秘密篇章已储存';

  @override
  String get world_edit_publish_unconfirmed1 => '后端尚未确认公开资格，请稍后再次发布。';

  @override
  String world_edit_publish_backend_error1(String code, String message) {
    return '开放世界资料已储存，但公开启用失败（$code）：$message。修正后可再次按「发布开放世界」。';
  }

  @override
  String get world_edit_publish_service_missing1 => '请确认 worldPublish 已部署';

  @override
  String get world_edit_public_published1 => '公开开放世界已发布';

  @override
  String get world_edit_private_saved1 => '私人开放世界已储存';

  @override
  String world_edit_save_publish_failed1(String error) {
    return '储存／发布失败：$error';
  }

  @override
  String get world_edit_save_draft_question1 => '是否储存草稿？';

  @override
  String get world_edit_save_draft_explain1 => '离开前要储存目前的世界观吗？未储存的内容将会遗失。';

  @override
  String get world_edit_discard1 => '不储存';

  @override
  String get world_edit_cancel1 => '取消';

  @override
  String get world_edit_save_draft1 => '储存草稿';

  @override
  String get world_edit_world_name1 => '开放世界名称 *';

  @override
  String get world_edit_world_images1 => '世界观图片（最多 6 张，第一张为主要封面）';

  @override
  String get world_edit_cover1 => '封面';

  @override
  String get world_edit_set_cover1 => '设为封面';

  @override
  String get world_edit_short_pitch1 => '卡片一句话介绍（选填，最多 60 字）';

  @override
  String get world_edit_public_summary1 => '世界观公开简介';

  @override
  String get world_edit_creator_message_optional1 => '创作者的话（选填）';

  @override
  String get world_discovery_creator_message1 => '创作者的话';

  @override
  String get world_edit_era1 => '时空背景（例：架空现代、民国时期）';

  @override
  String get world_edit_world_rules1 => '世界观背景与规则 *';

  @override
  String get world_edit_full_lore1 => '完整世界背景／事件与地点（给 AI 的设定）';

  @override
  String get world_edit_npc_intro1 =>
      '主要角色与 NPC 都能设定姓名、外貌、生日、人物关系与照片。玩家仍是自己故事的主角。';

  @override
  String get world_edit_main_characters1 => '主要角色';

  @override
  String get world_edit_main_subtitle1 => '在世界观中较常登场的重要人物';

  @override
  String get world_edit_npc_subtitle1 => '其他登场人物，也能随剧情成为互动焦点';

  @override
  String world_edit_people_count1(int count) {
    return '$count 位';
  }

  @override
  String get world_edit_role_unset1 => '尚未设定身分／职业';

  @override
  String get world_edit_remove_person1 => '移除人物';

  @override
  String world_edit_add_person1(String type) {
    return '新增$type';
  }

  @override
  String get world_edit_add_secret1 => '新增秘密篇章';

  @override
  String get world_edit_edit_secret1 => '编辑秘密篇章';

  @override
  String get world_edit_chapter_title1 => '篇章标题 *';

  @override
  String get world_edit_unlock_condition1 => '解锁条件（给后端判定的描述）*';

  @override
  String get world_edit_secret_content1 => '秘密内容 *';

  @override
  String get world_edit_confirm1 => '确认';

  @override
  String get world_edit_story_opening1 => '故事开场 *';

  @override
  String get world_edit_first_line1 => '故事第一句话 *';

  @override
  String get world_edit_secret_chapters1 => '秘密篇章';

  @override
  String get world_edit_secret_explain1 =>
      '秘密篇章只储存在私密资料区。正式公开不会直接公开内容；玩家需在游玩中达成剧情条件才可解锁。';

  @override
  String get world_edit_add_secret_max1 => '新增秘密篇章（最多 12 章）';

  @override
  String get world_edit_publish_settings1 => '发布设定';

  @override
  String get world_edit_private_world1 => '私人开放世界';

  @override
  String get world_edit_private_world_desc1 => '仅自己可以游玩及测试，其他玩家无法进入';

  @override
  String get world_edit_public_world1 => '公开开放世界';

  @override
  String get world_edit_public_world_desc1 => '其他玩家可进入游玩，每位玩家有独立剧情进度';

  @override
  String get world_edit_create_world1 => '创立开放世界';

  @override
  String get world_edit_basic_tab1 => '基本设定';

  @override
  String get world_edit_characters_tab1 => '世界观人物';

  @override
  String get world_edit_story_tab1 => '故事设定';

  @override
  String get world_edit_publish_world1 => '发布开放世界';

  @override
  String get world_edit_name_required1 => '请先填写人物姓名';

  @override
  String world_edit_edit_person1(String type) {
    return '编辑$type';
  }

  @override
  String get world_edit_upload_photo1 => '上传人物照片（选填）';

  @override
  String get world_edit_allow_photo1 => '允许使用此人物照片生成其他照片';

  @override
  String get world_edit_allow_photo_explain1 =>
      '仅在剧情适合时可将此人物的图片作为生成参考。不勾选仍可正常聊天及赠送一般礼物；每位人物独立设定。';

  @override
  String get world_edit_name1 => '姓名 *';

  @override
  String get world_edit_gender1 => '性别／性别设定';

  @override
  String get world_edit_birthday1 => '生日（例：5月16日）';

  @override
  String get world_edit_age1 => '年龄';

  @override
  String get world_edit_role1 => '身分／职业';

  @override
  String get world_edit_appearance1 => '外貌特征';

  @override
  String get world_edit_personality1 => '个性与人物设定';

  @override
  String get world_edit_background1 => '过去经历';

  @override
  String get world_edit_relationships1 => '与其他人物的关系';

  @override
  String get world_edit_speech_style1 => '说话方式／口吻';

  @override
  String get world_edit_dialogue_examples1 => '对话范例（帮助 AI 理解语气）';

  @override
  String get world_edit_save_person1 => '储存人物设定';

  @override
  String get world_edit_tag_mystery1 => '悬疑';

  @override
  String get world_edit_tag_horror1 => '恐怖';

  @override
  String get world_edit_tag_romance1 => '恋爱';

  @override
  String get world_edit_tag_modern_fantasy1 => '现代奇幻';

  @override
  String get world_edit_tag_school1 => '校园';

  @override
  String get world_edit_tag_ensemble1 => '群像';

  @override
  String get world_edit_tag_adventure1 => '冒险';

  @override
  String get world_edit_tag_daily1 => '日常';

  @override
  String get world_edit_tag_detective1 => '推理';

  @override
  String get world_edit_tag_otherworld1 => '异世界';

  @override
  String get chooseNpc1 => '请选择 NPC';

  @override
  String get chooseInteractionTarget1 => '选择互动对象';

  @override
  String get unnamedCharacter1 => '未命名角色';

  @override
  String get chooseTargetFirst1 => '请先选择互动对象';

  @override
  String get confirmGift1 => '确认送礼';

  @override
  String giftConfirmDetail1(String target, String gift, int cost) {
    return '送给 $target：$gift，消耗 $cost 朵花花。只有 AI 成功回复后才正式扣点。';
  }

  @override
  String get cancel1 => '取消';

  @override
  String get send1 => '送出';

  @override
  String get sendLocationTitle1 => '发送地点（3 朵）';

  @override
  String get customLocation1 => '自定义地点';

  @override
  String get confirm1 => '确认';

  @override
  String get cafe1 => '咖啡厅';

  @override
  String get park1 => '公园';

  @override
  String get restaurant1 => '餐厅';

  @override
  String get street1 => '街道';

  @override
  String get giftHeart1 => '爱心';

  @override
  String get giftFlower1 => '花朵';

  @override
  String get giftSun1 => '太阳';

  @override
  String get giftConfetti1 => '彩带';

  @override
  String get giftCoffee1 => '咖啡';

  @override
  String get giftCake1 => '蛋糕';

  @override
  String get interactionPlayTitle1 => '互动玩法';

  @override
  String interactionTargetLabel1(String target) {
    return '互动对象：$target';
  }

  @override
  String get intimateInteraction1 => '亲密互动';

  @override
  String get poke1 => '戳一戳';

  @override
  String get hug1 => '拥抱';

  @override
  String get holdHands1 => '牵手';

  @override
  String get gifts1 => '送礼';

  @override
  String get funActivities1 => '趣味玩法';

  @override
  String get sendLocation1 => '发送地点';

  @override
  String get diceDuel1 => '骰子对决';

  @override
  String get world_profile_name_too_long1 => '世界观角色称呼最多 40 字，请缩短后再保存';

  @override
  String get world_profile_identity_too_long1 => '世界观人物资料超过 2000 字，请缩短后再保存';

  @override
  String get world_relationship_live_title1 => '人物关系';

  @override
  String get world_relationship_live_load_failed1 =>
      '关系数据读取失败，请检查 Firestore 权限';

  @override
  String get world_relationship_live_no_people1 => '这个世界尚未建立人物';

  @override
  String get world_relationship_live_not_met1 => '当前关系：尚未相遇';

  @override
  String get world_relationship_live_first_meeting1 => '初次相遇';

  @override
  String world_relationship_live_current_relation1(String relation) {
    return '当前关系：$relation';
  }

  @override
  String get world_relationship_live_thought_title1 => '目前对玩家的想法';

  @override
  String get world_relationship_live_thought_pending1 => '仍需通过后续互动逐渐形成印象';

  @override
  String world_scene_full_load_error1(String error) {
    return '读取剧场失败：$error';
  }

  @override
  String get world_scene_full_delete_title1 => '删除剧场';

  @override
  String world_scene_full_delete_confirm1(String title) {
    return '确定删除「$title」吗？';
  }

  @override
  String get world_scene_full_cancel1 => '取消';

  @override
  String get world_scene_full_delete1 => '删除';

  @override
  String world_scene_full_delete_error1(String error) {
    return '删除剧场失败：$error';
  }

  @override
  String get world_scene_full_missing_fields1 => '剧场内容不足，请先补齐标题与场景说明';

  @override
  String world_scene_full_activate_error1(String error) {
    return '启用剧场失败：$error';
  }

  @override
  String get world_scene_full_end_title1 => '结束剧场';

  @override
  String get world_scene_full_end_confirm1 => '确定结束目前进行中的剧场吗？';

  @override
  String world_scene_full_end_error1(String error) {
    return '结束剧场失败：$error';
  }

  @override
  String get world_scene_full_unnamed1 => '未命名剧场';

  @override
  String world_scene_full_opening1(String opening) {
    return '开场：$opening';
  }

  @override
  String get world_scene_full_edit1 => '编辑';

  @override
  String get world_scene_full_start1 => '开始剧场';

  @override
  String get world_scene_full_creator_empty1 => '目前尚无创作者剧场';

  @override
  String get world_scene_full_custom_empty1 => '还没有自行创建的剧场';

  @override
  String get world_scene_full_add1 => '新增剧场';

  @override
  String get world_scene_full_page_title1 => '剧场';

  @override
  String get world_scene_full_creator_tab1 => '创作者剧场';

  @override
  String get world_scene_full_custom_tab1 => '自行创建剧场';

  @override
  String world_scene_full_active1(String title) {
    return '进行中的剧场：$title';
  }

  @override
  String get world_scene_required1 => '请填写场景标题与内容';

  @override
  String get world_scene_title1 => '剧场';

  @override
  String get world_scene_beta_notice1 =>
      '世界观剧场测试版：沿用世界观聊天 AI 开启场景；剧场专属存档及正式开场 API 尚未接入。';

  @override
  String get world_scene_creator_scenes1 => '创作者剧场';

  @override
  String get world_scene_no_creator_scenes1 => '这个世界目前没有可读取的创作者剧场设置';

  @override
  String get world_scene_custom_scenes1 => '自行创建剧场';

  @override
  String get world_scene_name1 => '场景名称';

  @override
  String get world_scene_setup1 => '背景、地点、角色及开场情境';

  @override
  String get world_scene_start1 => '开始剧场';

  @override
  String get worldSearchTitle1 => '搜索开放世界';

  @override
  String get worldSearchHint1 => '搜索世界名称、创作者、标签';

  @override
  String get worldSearchClear1 => '清除搜索';

  @override
  String get worldSearchEmpty1 => '找不到符合的开放世界';

  @override
  String get worldSearchTrending1 => '热门探索';

  @override
  String get worldSearchResults1 => '搜索结果';

  @override
  String get worldSearchUnnamed1 => '未命名世界';

  @override
  String worldSearchCreator1(String creator) {
    return '创作者：$creator';
  }

  @override
  String get world_secret_chapters_title1 => '秘密篇章';

  @override
  String get world_secret_chapters_close1 => '关闭';

  @override
  String get world_secret_chapters_read_failed1 => '秘密篇章暂时无法读取';

  @override
  String get world_secret_chapters_retry1 => '读取失败，点击重试';

  @override
  String get world_secret_chapters_empty1 => '创作者尚未设置秘密篇章';

  @override
  String world_secret_chapters_locked_chapter1(String number) {
    return '第 $number 章 · ？？？';
  }

  @override
  String get world_secret_chapters_unlocked1 => '已解锁，点击阅读';

  @override
  String get world_secret_chapters_locked1 => '尚未解锁 · 继续探索剧情';

  @override
  String world_timeline_load_failed1(String error) {
    return '剧情摘要读取失败：$error';
  }

  @override
  String get world_timeline_edit_summary1 => '编辑剧情摘要';

  @override
  String get world_timeline_cancel1 => '取消';

  @override
  String get world_timeline_save1 => '保存';

  @override
  String world_timeline_save_failed1(String error) {
    return '保存失败：$error';
  }

  @override
  String get world_timeline_delete_summary1 => '删除摘要';

  @override
  String get world_timeline_delete_confirm1 => '确定删除这段故事记录吗？';

  @override
  String get world_timeline_delete1 => '删除';

  @override
  String world_timeline_delete_failed1(String error) {
    return '删除失败：$error';
  }

  @override
  String get world_timeline_our_story1 => '我们的故事';

  @override
  String get world_timeline_retry1 => '重试';

  @override
  String get world_timeline_empty1 => '故事仍在展开，积累一些剧情后就会有新的记录。';

  @override
  String get world_timeline_recent1 => '近期记录';

  @override
  String get world_timeline_edit1 => '编辑';

  @override
  String get echo_login_to_post1 => '请先登录后再留下时空回音';

  @override
  String get echo_limit1 => '每位玩家在同一个开放世界最多留下 3 则时空回音';

  @override
  String get echo_count_fail1 => '无法确认回音数量，请稍后再试';

  @override
  String get echo_compose_title1 => '留下时空回音';

  @override
  String get echo_compose_desc1 => '选择喜欢的卡面，再写下一段想留下的话。';

  @override
  String get echo_compose_hint1 => '在这个世界里，你想留下什么话？';

  @override
  String get echo_send1 => '发送回音';

  @override
  String get echo_player1 => '玩家';

  @override
  String get echo_sent1 => '时空回音已留下';

  @override
  String get echo_post_fail1 => '留言失败，请检查权限与网络';

  @override
  String get echo_login1 => '请先登录';

  @override
  String get echo_like_fail1 => '点赞失败';

  @override
  String get echo_delete_title1 => '删除时空回音？';

  @override
  String get echo_delete_warning1 => '删除后将无法恢复。';

  @override
  String get echo_cancel1 => '取消';

  @override
  String get echo_delete1 => '删除';

  @override
  String get echo_deleted1 => '时空回音已删除';

  @override
  String get echo_delete_fail1 => '删除失败';

  @override
  String get echo_reason_inappropriate1 => '不当内容';

  @override
  String get echo_reason_harassment1 => '骚扰或攻击';

  @override
  String get echo_reason_spam1 => '垃圾信息';

  @override
  String get echo_reason_other1 => '其他';

  @override
  String get echo_report_title1 => '举报时空回音';

  @override
  String get echo_already_reported1 => '这则回音已举报过';

  @override
  String get echo_report_received1 => '已收到举报';

  @override
  String get echo_report_fail1 => '举报失败';

  @override
  String get echo_options1 => '回音选项';

  @override
  String get echo_delete_option1 => '删除回音';

  @override
  String get echo_report_option1 => '举报回音';

  @override
  String get echo_wall_title1 => '时空回音';

  @override
  String get echo_add1 => '留下回音';

  @override
  String get echo_load_fail1 => '时空回音读取失败，请检查 Firestore 权限设置';

  @override
  String get echo_empty1 => '还没有时空回音，留下第一段故事吧。';

  @override
  String get store_pack_30_name1 => '初见礼包';

  @override
  String get store_pack_70_name1 => '暧昧礼包';

  @override
  String get store_pack_120_name1 => '心动礼包';

  @override
  String get store_pack_190_name1 => '热恋礼包';

  @override
  String get store_pack_250_name1 => '知己礼包';

  @override
  String get store_pack_330_name1 => '守候礼包';

  @override
  String get store_pack_450_name1 => '信赖礼包';

  @override
  String get store_pack_520_name1 => '我爱你礼包';

  @override
  String get store_pack_690_name1 => '蜜月礼包';

  @override
  String get store_pack_720_name1 => '承诺礼包';

  @override
  String get store_pack_750_name1 => '相伴礼包';

  @override
  String get store_pack_830_name1 => '深爱礼包';

  @override
  String get store_pack_990_name1 => '长久礼包';

  @override
  String get store_pack_1050_name1 => '唯一礼包';

  @override
  String get store_pack_1290_name1 => '挚爱礼包';

  @override
  String get store_pack_1314_name1 => '一生一世礼包';

  @override
  String get store_pack_1930_name1 => '誓约礼包';

  @override
  String get store_pack_2990_name1 => '永恒恋人礼包';

  @override
  String get characterEditWorldLore => '世界观（后台设定）';

  @override
  String get characterEditWorldLoreDescription =>
      '供 AI 演绎参考的世界背景、规则、地点与事件；不显示于角色介绍卡。';

  @override
  String get characterEditWorldLoreHint => '例如：世界背景、势力与组织、特殊规则、重要事件……';

  @override
  String get shop_monthly_v2_name => '拾光月契';

  @override
  String get shop_monthly_v2_renewal => '有效期30天，手动续购，不会自动扣款';

  @override
  String get monthly_v2_daily_title => '每日专属赠礼';

  @override
  String get monthly_v2_daily_desc => '月卡有效期间，每日可在心动日记领取30朵花花，持续30天。';

  @override
  String get monthly_v2_topup_title => '会员充值礼遇';

  @override
  String get monthly_v2_topup_desc => '有效期间每个花花礼包额外加赠5%，不限次数，可与各礼包首购优惠叠加。';

  @override
  String get monthly_v2_collection_title => '月契限定收藏';

  @override
  String get monthly_v2_collection_desc =>
      '头像框、8张贴图及聊天室背景，至信箱领取后永久收藏，同一套收藏仅可领取一次。';

  @override
  String get monthly_v2_badge_title => '月契会员徽章';

  @override
  String get monthly_v2_badge_desc => '会员有效期间显示，到期自动隐藏。';

  @override
  String get monthly_v2_max_total => '全勤最高可获1,150朵花花';

  @override
  String get shop_v2_preview => '12/1 测试预览・请使用平台测试付款';

  @override
  String shop_first_bonus_percent(int percent) {
    return '首购 +$percent%';
  }

  @override
  String shop_member_bonus_percent(int percent) {
    return '月契 +$percent%';
  }

  @override
  String get monthly_v2_task_locked => '开通拾光月契即可解锁此任务';

  @override
  String get heartbeat_tasks_load_failed => '任务数据读取失败，请返回后重试。';

  @override
  String get passGuideV2Title => '适合怎样的拾光旅人？';

  @override
  String get passGuideV2Content =>
      '如果你每天都想和角色聊聊天，或平常就有充值、收藏的习惯，月卡能让你更从容地安排聊天预算。如果免费福利已经足够，也不必急着购买。';

  @override
  String get monthly_v2_collection_claim => '月契限定收藏请至信箱领取';

  @override
  String reward_claim_named(String name) {
    return '已领取：$name';
  }

  @override
  String get comment_photo_reload => '重新加载';

  @override
  String get limited_memory_permission => '目前无法生成此回忆，请确认活动及角色资格。';

  @override
  String get limited_memory_conditions => '活动、费用或花花余额可能已变更，请确认后重试。';

  @override
  String get limited_memory_data_changed => '资料已变更，请重新确认角色图片及活动设定。';

  @override
  String get limited_memory_status_unknown => '暂时无法确认生成结果，请重新查询状态。';

  @override
  String get limited_memory_refunded => '上次生成未成功，已完成退款处理。';

  @override
  String get limited_memory_generate_again => '再次生成限定回忆';

  @override
  String get limited_memory_generate => '生成限定回忆';

  @override
  String limited_memory_confirm_cost(int cost) {
    return '本次消耗 $cost 花花。每次生成的卡面可能不同，已收藏的卡片不会被覆盖；失败自动退款。确定生成？';
  }

  @override
  String get limited_memory_confirm_generate => '确认生成';

  @override
  String get limited_memory_pending_short => '已有一张回忆正在处理中，请稍后查询。';

  @override
  String get limited_memory_weaving => '正在编织专属回忆…';

  @override
  String limited_memory_count(int count) {
    return '已收藏 $count 张专属限定回忆';
  }

  @override
  String get limited_memory_latest => '查看最近一张回忆';

  @override
  String get limited_memory_all_collection => '查看所有拾光收藏';

  @override
  String get limited_memory_pending => '帐号已有一张回忆正在处理中，请稍后重新查询。请勿重复付款。';

  @override
  String get limited_memory_refresh => '重新查询状态';

  @override
  String get limited_memory_reference => '选择角色参考图片';

  @override
  String get limited_memory_no_image => '这位角色目前没有可使用的图片。';

  @override
  String limited_memory_cost(int cost) {
    return '每次生成：$cost 花花';
  }

  @override
  String limited_memory_generate_again_cost(int cost) {
    return '再次生成・$cost 花花';
  }

  @override
  String limited_memory_generate_cost(int cost) {
    return '生成限定回忆・$cost 花花';
  }

  @override
  String get limited_memory_regenerate_note => '活动期间可再次生成，也可于拾光收藏删除不想保留的卡片。';

  @override
  String get limited_memory_unavailable => '活动或篇章目前未开放生成，既有收藏仍可查看。';

  @override
  String get limited_memory_image_retry => '图片暂时无法载入，请至收藏重试';

  @override
  String get limited_memory_saved => '已永久收藏至拾光档案';

  @override
  String get limited_memory_view_collection => '查看收藏';

  @override
  String get limited_memory_delete_title => '删除限定回忆？';

  @override
  String get limited_memory_delete_notice =>
      '删除后将无法复原，已消耗的花花不会退还。活动期间仍可重新付费生成，其他收藏不受影响。';

  @override
  String get limited_memory_delete => '删除限定回忆';

  @override
  String get role_agreement_call_loading => '角色来电・载入中…';

  @override
  String get role_agreement_call_decline => '拒接';

  @override
  String get role_agreement_call_answer => '接听';

  @override
  String get role_agreement_call_connecting => '正在连线中…';

  @override
  String get role_agreement_call_title => '拾光约定・角色主动来电';

  @override
  String get role_agreement_call_ringing => '正在拨打电话给你…';

  @override
  String get role_agreement_call_cost => '接通后将扣除20朵花花';

  @override
  String role_agreement_call_decline_error(String error) {
    return '拒接失败：$error';
  }

  @override
  String role_agreement_call_answer_error(String error) {
    return '接听失败：$error';
  }

  @override
  String role_agreement_call_open_error(String error) {
    return '无法开启约定来电：$error';
  }

  @override
  String get role_agreement_call_missing => '找不到这通约定来电，请重新建立约定。';

  @override
  String get role_agreement_call_unavailable => '目前无法接听，请稍后再试。';

  @override
  String get role_agreement_call_already_answered => '这通电话已被接听。';

  @override
  String get role_agreement_call_closed => '来电页面已关闭';

  @override
  String get role_agreement_missing => '找不到这笔角色约定';

  @override
  String get role_agreement_call_ended_or_early => '这通约定来电已结束或尚未到时间';

  @override
  String get role_agreement_call_character_missing => '无法找到来电角色';

  @override
  String get role_agreement_modify_confirm => '修改拾光约定？';

  @override
  String role_agreement_original_time(String time) {
    return '原订：$time';
  }

  @override
  String role_agreement_new_time(String time) {
    return '改为：$time';
  }

  @override
  String get role_agreement_keep_call => '保留原本的角色来电方式';

  @override
  String get role_agreement_keep_notification => '保留原本的免费讯息提醒';

  @override
  String get role_agreement_modify_note => '按下确认前，不会变更原本的约定，也不会新增第二通来电。';

  @override
  String get role_agreement_keep_original => '保留原约定';

  @override
  String get role_agreement_future_time => '请选择未来的约定时间';

  @override
  String role_agreement_modify_error(String error) {
    return '修改失败，原约定维持不变：$error';
  }

  @override
  String get role_agreement_updating => '更新中…';

  @override
  String get role_agreement_create => '建立拾光约定？';

  @override
  String get role_agreement_confirm_datetime => '请确认日期和时间';

  @override
  String get role_agreement_free_notification => '角色讯息提醒（免费）';

  @override
  String get role_agreement_paid_call => '角色主动来电（接听 20 花花）';

  @override
  String get role_agreement_schedule_note => '确认后将安排通知；主动来电只有玩家确认接听后才扣除 20 花花。';

  @override
  String role_agreement_save_error(String error) {
    return '约定储存失败：$error';
  }

  @override
  String get role_agreement_confirm => '确认约定';

  @override
  String get role_agreement_modified => '约定时间已修改，原时段不会再通知。';

  @override
  String get role_agreement_created => '约定已建立！可至角色备忘录的「角色约定」查看。';

  @override
  String get role_agreement_dnd_on => '约定勿扰已开启（23:00–08:00）';

  @override
  String get role_agreement_dnd_settings => '约定勿扰设定';

  @override
  String get role_agreement_dnd_title => '角色约定勿扰';

  @override
  String get role_agreement_dnd_disable_note =>
      '目前已启用 23:00–08:00 勿扰。此时段到期的约定不会发送提醒或来电；不会延后补打。要关闭吗？';

  @override
  String get role_agreement_dnd_enable_note =>
      '是否启用 23:00–08:00 勿扰？此时段到期的约定会标示「勿扰时段未发送」，不会补打电话。';

  @override
  String get role_agreement_dnd_disable => '关闭勿扰';

  @override
  String get role_agreement_dnd_enable => '启用勿扰';

  @override
  String role_agreement_dnd_error(String error) {
    return '设定勿扰失败：$error';
  }

  @override
  String get role_agreement_cancel_title => '取消角色约定？';

  @override
  String get role_agreement_cancel_note => '取消后，这项约定将不再执行。';

  @override
  String get role_agreement_confirm_cancel => '确认取消';

  @override
  String get role_agreement_cancelled => '已取消角色约定';

  @override
  String get role_agreement_cannot_edit => '此约定已开始执行或不允许修改';

  @override
  String get role_agreement_chat_missing => '找不到约定聊天室资讯';

  @override
  String get role_agreement_edit => '修改角色约定';

  @override
  String get role_agreement_edit_datetime => '点选修改日期与时间';

  @override
  String get role_agreement_keep_time => '保留原时间';

  @override
  String get role_agreement_time_updated => '约定时间已更新';

  @override
  String get role_agreement_delete_title => '删除角色约定？';

  @override
  String get role_agreement_delete_note => '尚未送出的提醒会同步取消，删除后将无法复原。';

  @override
  String get role_agreement_deleted => '角色约定已删除';

  @override
  String get role_agreement_sign_in => '请先登入后查看角色约定';

  @override
  String role_agreement_load_error(String error) {
    return '角色约定载入失败：$error';
  }

  @override
  String get role_agreement_empty => '还没有角色约定';

  @override
  String get role_agreement_empty_note => '在角色的闲聊模式中，约好提醒时间并完成确认后，约定就会显示在这里。';

  @override
  String get role_agreement_incoming => '角色主动来电';

  @override
  String get role_agreement_reminder => '讯息提醒';

  @override
  String get role_agreement_no_content => '未填写约定内容';

  @override
  String get role_agreement_charge_note => '接听前确认扣除 20 花花；未接听不扣费';

  @override
  String get role_agreement_time_pending => '时间待确认';

  @override
  String get role_agreement_status_scheduled => '已约定';

  @override
  String get role_agreement_status_pending => '待启用提醒';

  @override
  String get role_agreement_status_missed => '未接听';

  @override
  String get role_agreement_status_ringing => '等待接听';

  @override
  String get role_agreement_status_accepted => '通话中';

  @override
  String get role_agreement_status_refunded => '连线失败（已退花）';

  @override
  String get role_agreement_status_delivery_failed => '通知发送失败';

  @override
  String get role_agreement_status_dnd => '勿扰时段未发送';

  @override
  String role_agreement_status_unknown(String status) {
    return '状态：$status';
  }

  @override
  String get role_agreement_status_completed => '已完成';

  @override
  String get role_agreement_status_cancelled => '已取消';

  @override
  String get ui_sign_in_again => '请重新登入后再试。';

  @override
  String world_regenerate_insufficient(int price) {
    return '花花不足，重新生成需要 $price 朵';
  }

  @override
  String world_regenerate_paid_confirm(int price) {
    return '今日 3 次免费额度已用完，依原回覆模式收取 $price 朵花花。是否继续？';
  }

  @override
  String world_mode_cost_success(int price) {
    return '$price 朵花花／成功回覆';
  }

  @override
  String get world_photo_unavailable =>
      '目前世界观 AI 尚未串接照片上传与辨识。照片不会传送，也不会扣花花；待世界观媒体 API 完成后才能正式送出。';

  @override
  String world_character_state(String name) {
    return '$name · 角色状态';
  }

  @override
  String world_delete_segment_confirm(String speaker) {
    return '确定只删除「$speaker」的这一段吗？其他角色与旁白会保留。删除后无法复原。';
  }

  @override
  String world_delete_selected_confirm(int count) {
    return '确定删除选取的 $count 段对话？其他未选取的角色与旁白会保留。删除后无法还原。';
  }

  @override
  String world_screenshot_title(String name) {
    return '与$name的专属时光';
  }

  @override
  String world_selected_count(int count) {
    return '已选 $count 段（可继续点选）';
  }

  @override
  String get world_regenerate_tooltip => '重新生成（每日前 3 次免费，之后依模式扣花花）';

  @override
  String get world_continue_tooltip => '继续回覆（依目前模式扣花花）';

  @override
  String world_retry_after_back(String error) {
    return '$error\n可返回后重试';
  }

  @override
  String get world_brand_footer => '恋恋拾光 · 开放世界';

  @override
  String get activity_daily_checkin => '每日活动签到';

  @override
  String get activity_daily_note => '每天签到领取活动专属奖励（台湾时间 00:00 重置）';

  @override
  String activity_checkin_success(int amount, String reward) {
    return '签到成功，获得 $amount $reward！';
  }

  @override
  String get activity_checkin_failed => '签到失败，请稍后再试';

  @override
  String get activity_checkin_closed => '活动签到目前未开放';

  @override
  String get activity_checkin_login => '请先登入才能领取活动签到奖励';

  @override
  String get activity_checkin_load_failed => '签到纪录读取失败';

  @override
  String activity_today_reward(String reward) {
    return '今日奖励：$reward';
  }

  @override
  String activity_checkin_days(int days) {
    return '本活动累计签到 $days 天';
  }

  @override
  String get activity_checkin_claim => '领取今日签到奖励';

  @override
  String get creator_monthly_combined_note => '公开角色与公开世界合计完成 3 个，即可领取 300 朵花花。';

  @override
  String creator_monthly_breakdown(int characters, int worlds) {
    return '公开角色 $characters 个・公开世界 $worlds 个';
  }

  @override
  String creator_monthly_progress(int count) {
    return '本月公开作品进度：$count / 3';
  }

  @override
  String get creator_monthly_claim => '领取 300 朵花花';

  @override
  String get creator_monthly_count_rule =>
      '计算方式：公开角色与公开世界合并计算；同一作品只计一次，私人或未公开作品不计入。';

  @override
  String get creator_monthly_verify_note =>
      '达成 3 个公开作品后可领取 300 朵花花；奖励领取状态仍由伺服器验证。';

  @override
  String get role_agreement_tab_memo => '我的备忘';

  @override
  String get role_agreement_tab_appointments => '角色约定';

  @override
  String get role_agreement_notice_call => '拾光约定・角色来电';

  @override
  String get role_agreement_notice_reminder => '拾光约定提醒';

  @override
  String get role_agreement_notice_due => '约定时间到了';

  @override
  String get role_agreement_notice_view_call => '查看来电';

  @override
  String get role_agreement_notice_view_reminder => '查看提醒';

  @override
  String creator_monthly_remaining(int count) {
    return '尚差 $count 个公开作品';
  }

  @override
  String get limited_memory_character_partial_failure => '部分角色读取失败，可下拉重新整理。';

  @override
  String get limited_memory_character_prompt => '选择曾经聊过的角色，留下本次活动的专属回忆。';

  @override
  String limited_memory_character_searching(int checked, int total) {
    return '正在寻找聊过的角色… $checked / $total';
  }

  @override
  String get limited_memory_character_public_chatted => '聊过的公开角色';

  @override
  String get limited_memory_character_chat_first => '先与喜欢的角色聊聊天，再来生成限定回忆吧。';

  @override
  String get limited_memory_character_chatted => '聊过的角色';

  @override
  String get social_promotion_invite_title => '恭喜您成功公开作品！';

  @override
  String get social_promotion_invite_body => '想让更多玩家认识您的创作吗？恋恋拾光官方很乐意免费协助您宣传！';

  @override
  String get social_promotion_invite_later => '下次再说';

  @override
  String get social_promotion_invite_accept => '我想让官方帮忙宣传！';

  @override
  String get social_promotion_unsupported_format =>
      '不支持此格式，请选择 JPG、PNG、WEBP、MP4 或 MOV。';

  @override
  String get social_promotion_media_limit => '图片最多 10 MB，视频最多 50 MB。';

  @override
  String get social_promotion_media_size_invalid => '素材大小不符合限制。';

  @override
  String get social_promotion_incomplete => '请填写文案、上传素材、填写创作者名称和 ID，并勾选授权同意。';

  @override
  String get social_promotion_submitted => '已提交宣传申请，谢谢您的创作！';

  @override
  String get social_promotion_title => '官方宣传计划';

  @override
  String get social_promotion_hero_title => '让更多人遇见您的作品';

  @override
  String get social_promotion_hero_subtitle => '每一份创作，都值得被更多人看见。';

  @override
  String get social_promotion_intro =>
      '感谢您在恋恋拾光创造了独一无二的故事！如果您愿意让官方免费协助宣传作品，欢迎填写以下宣传文案并上传素材。文末将自动附上您的创作者名称及 ID。';

  @override
  String get social_promotion_no_works => '目前没有可投稿的公开作品。请先公开角色或世界。';

  @override
  String get social_promotion_work => '宣传作品';

  @override
  String get social_promotion_world => '世界';

  @override
  String get social_promotion_published => '已完成宣传';

  @override
  String get social_promotion_pending => '已提交，等待官方处理';

  @override
  String get social_promotion_return_reason => '退回原因：';

  @override
  String get social_promotion_incomplete_previous => '上次投稿尚未完成，请重新选择素材并提交。';

  @override
  String get social_promotion_caption => '宣传文案';

  @override
  String get social_promotion_caption_hint => '在这里介绍您的角色或世界，让更多玩家认识您的创作吧！';

  @override
  String get social_promotion_not_set => '未设置';

  @override
  String get social_promotion_creator_id => '创作者 ID';

  @override
  String get social_promotion_appended => '将自动附在宣传文末，无需重复输入。';

  @override
  String get social_promotion_identity_required => '请先在个人主页设置昵称与 ID。';

  @override
  String get social_promotion_media => '宣传素材';

  @override
  String get social_promotion_video => '视频';

  @override
  String get social_promotion_image => '图片';

  @override
  String get social_promotion_preview => '素材预览';

  @override
  String get social_promotion_preview_unavailable => '此设备无法预览这个文件，但仍可上传原始素材。';

  @override
  String get social_promotion_preview_original => '预览原始素材';

  @override
  String get social_promotion_upload => '上传一张图片或一段视频';

  @override
  String get social_promotion_replace => '更换素材';

  @override
  String get social_promotion_format_limits =>
      'JPG / PNG / WEBP：10 MB｜MP4 / MOV：50 MB';

  @override
  String get social_promotion_media_use => '宣传素材处理说明';

  @override
  String get social_promotion_images_use =>
      '图片：官方将加上「恋恋拾光」、「新角色公开／新世界公开」及您的创作者名称。';

  @override
  String get social_promotion_videos_use =>
      '视频：保留您的原始创作，不进行额外修改。素材将用于官方 IG 与 Threads 宣传。';

  @override
  String get social_promotion_consent =>
      '我确认拥有素材的使用权利，并同意恋恋拾光官方按上述方式使用本次提交的文案及素材进行社交媒体宣传。';

  @override
  String get social_promotion_sending => '投稿处理中，请勿离开';

  @override
  String get social_promotion_submit => '提交宣传申请';

  @override
  String get social_promotion_footer => '免费宣传・自愿参加・由官方审核后安排发布';

  @override
  String get social_promotion_studio_entry => '申请官方免费宣传';

  @override
  String social_promotion_load_failed(String error) {
    return '读取作品失败：$error';
  }

  @override
  String social_promotion_status_failed(String error) {
    return '读取投稿状态失败：$error';
  }

  @override
  String social_promotion_select_failed(String error) {
    return '无法选择素材：$error';
  }

  @override
  String social_promotion_submit_failed(String error) {
    return '投稿未完成：$error';
  }

  @override
  String get social_promotion_file_type => '图片 / 视频';

  @override
  String get world_secret_required_field => '此字段不能为空';

  @override
  String get world_secret_editor_explanation =>
      '请撰写秘密篇章正文。AI 优先比对玩家已经发生的剧情；也可以选填「备用解锁条件」，在正文判断未通过时再次审核。两者都需要真实的剧情证据。';

  @override
  String get world_secret_backup_condition => '备用解锁条件（选填）';

  @override
  String get world_secret_condition_hint => '只有实际剧情达成才会解锁；不能只填写数字或关键词。';

  @override
  String get world_secret_locked_toast => '剧情还未解锁哦～';

  @override
  String get world_secret_untitled => '未命名篇章';

  @override
  String world_secret_chapter_label(String number, String title) {
    return '第$number篇章　$title';
  }

  @override
  String world_secret_unlock_count(int unlocked, int total) {
    return '已解锁 $unlocked / $total';
  }

  @override
  String get call_realtime_status => '实时通话中';

  @override
  String call_realtime_speaking(String name) {
    return '$name 正在说话';
  }

  @override
  String call_realtime_unavailable(String name) {
    return '$name 暂时无法接听。';
  }

  @override
  String get role_agreement_no_reschedule_target => '没有找到可修改的未来约定，请先建立约定。';

  @override
  String get role_agreement_multiple_reschedule_targets =>
      '找到多笔约定，请到拾光约定列表选择要修改的那一笔。';

  @override
  String get role_agreement_reschedule_time_unknown =>
      '新时间无法自动判定，请在接下来的窗口手动选择日期与时间。';

  @override
  String get role_agreement_lookup_failed => '查询约定失败，请稍后再试。';

  @override
  String get mail_reward_limited_frame => '限定头像框';

  @override
  String get mail_reward_limited_sticker => '限定贴图';

  @override
  String get character_public_intro_description => '显示在角色介绍卡中，请填写供玩家阅读的角色介绍。';

  @override
  String get character_public_intro_hint => '介绍角色背景、人物故事及希望玩家了解的信息……';

  @override
  String get desktop_chat_select_room => '选择一个聊天室吧！';

  @override
  String get world_new_story_failed => '无法创建新故事，请重试';

  @override
  String creator_support_case_load_error(String error) {
    return '创作者案件加载失败：$error';
  }

  @override
  String get legal_web_document_hint => '网页版将在新标签页打开正式文件，方便完整阅读。';

  @override
  String get legal_web_open_document => '打开正式文件';

  @override
  String get sharedWorkUnavailable => '作品目前无法打开，可能已下架或网络异常。';

  @override
  String get sharedWorkCopyLink => '复制链接';

  @override
  String get sharedWorkCopied => '已复制作品链接';

  @override
  String get sharedWorkCopyFailed => '无法复制网址';

  @override
  String get sharedWorkSignIn => '登录即可开启故事！';

  @override
  String get sharedWorkEnterWorld => '踏入世界';

  @override
  String get statusMasterLabelText => '启用状态栏';

  @override
  String get statusMasterDescriptionText => '包含创作者自定义状态栏；关闭仍会正常推进故事。';

  @override
  String get worldModeSyncFailed => '模式已在本机保留，但跨设备同步失败，请联网后重新选择一次。';

  @override
  String get worldReplyUnconfirmed => '尚未确认本轮回复。';

  @override
  String get worldReplyRetrySame => '尚未确认本轮新回复，请重试同一笔请求以避免重复扣花。';

  @override
  String get worldRoomMismatch => '房间数据不一致，为避免显示其他剧情，已停止加载。请稍后再试。';

  @override
  String get worldResetWait => '请先等待当前回复完成，再重置记忆。';

  @override
  String get worldResetFailed => '重置记忆失败，请稍后再试。';

  @override
  String get worldStatusSaveFailed => '状态栏设置失败，请稍后再试。';

  @override
  String get worldProfileSynced => '世界观拾光档案已同步，下一轮 AI 对话将使用。';

  @override
  String get sharedWorkStoryBegins => '属于你的故事，从这里开始。';

  @override
  String get sharedWorkOpenApp => '打开恋恋拾光 App';

  @override
  String get sharedWorkAndroidHint => '已安装 App 将打开作品介绍；尚未安装请前往 Google Play。';

  @override
  String get sharedWorkGooglePlay => '前往 Google Play';

  @override
  String get sharedWorkDownloadApp => '下载恋恋拾光 App';

  @override
  String get sharedWorkReadFailed => '暂时无法读取作品，请稍后再试。';

  @override
  String get memoryRoomNotCreated => '聊天室尚未建立，无法读取记忆。';

  @override
  String get memoryRoomOwnerMismatch => '聊天室与当前玩家／角色不匹配，无法读取记忆。';

  @override
  String get memoryProfileSyncing => '拾光档案同步中，请返回聊天室后重新打开。';

  @override
  String get memoryProfileNotBound => '聊天室尚未绑定拾光档案，无法确认记忆范围。';

  @override
  String get memoryProfileUnverified => '无法确认当前拾光档案，请返回聊天室重新选择。';

  @override
  String worldFeaturePreviewNotice(String feature) {
    return '$feature 的正式数据与后端尚未接通，目前仅为聊天室界面预览。';
  }

  @override
  String get worldSceneSendDraftFirst => '请先发送当前输入框内容，再开始剧场。';

  @override
  String worldDialogueSegmentsDeleted(int count) {
    return '已删除 $count 段对话。';
  }

  @override
  String worldScreenshotContinued(String name) {
    return '$name（续）';
  }

  @override
  String get worldScreenshotNoDialogue => '没有可以导出的对话。';

  @override
  String get worldScreenshotTooLong => '选中的对话太长，请减少选中的段数后再截图。';

  @override
  String get worldScreenshotEncodeFailed => '长截图编码失败。';

  @override
  String worldScreenshotShareFailed(String error) {
    return '截图分享失败：$error';
  }

  @override
  String get creator_unique_players_v1 => '角色游玩人数（去重）';

  @override
  String get creator_unique_players_scope_v1 =>
      '仅统计功能启用后成功游玩的不同账号，不含创作者本人；历史数据尚未回填。';

  @override
  String get creator_scene_background_label => '剧情背景设定（选填）';

  @override
  String get creator_scene_background_hint => '填写本剧场专属的世界线、前情、事件、人物关系及伏笔。';

  @override
  String get creator_scene_background_note =>
      '此设定仅供创作者编辑及 AI 演绎，不直接显示给玩家。故事可能自然揭露设定，请勿填入真实个人信息或机密。';

  @override
  String get creator_scene_background_retry => '背景读取失败，点击重试';

  @override
  String get creator_scene_background_too_long => '剧情背景设定最多 6,000 字。';

  @override
  String get shiguang_guide_title => '小恋导航｜拾光指南';

  @override
  String get shiguang_guide_view => '查看教学';

  @override
  String get shiguang_guide_skip => '跳过';

  @override
  String get shiguang_guide_back => '上一步';

  @override
  String get shiguang_guide_next => '下一步';

  @override
  String get shiguang_guide_done => '完成';

  @override
  String get shiguang_guide_library_intro => '想了解哪个功能？点选即可重新观看，无须重置纪录。';

  @override
  String shiguang_guide_step_count(int count) {
    return '$count 个步骤';
  }

  @override
  String get shiguang_guide_notice_title => '拾光指南正式登场！';

  @override
  String get shiguang_guide_notice_body => '现在可以从设定随时查看各项功能的使用教学啰！';

  @override
  String get shiguang_guide_notice_dismiss => '我知道了';

  @override
  String get shiguang_guide_notice_open => '前往看看';

  @override
  String get shiguang_guide_topic_home => '首页与探索';

  @override
  String get shiguang_guide_topic_chat => '一般聊天室';

  @override
  String get shiguang_guide_topic_chatSettings => '聊天设定与记忆';

  @override
  String get shiguang_guide_topic_world => '开放世界';

  @override
  String get shiguang_guide_topic_agreement => '拾光约定';

  @override
  String get shiguang_guide_topic_affection => '好感度';

  @override
  String get shiguang_guide_topic_moments => '拾光墙';

  @override
  String get shiguang_guide_topic_event => '活动页';

  @override
  String get shiguang_guide_topic_shop => '活动商店';

  @override
  String get shiguang_guide_topic_character => '角色创作';

  @override
  String get shiguang_guide_topic_worldCreate => '世界创作';

  @override
  String get shiguang_guide_topic_profile => '个人主页与收藏';

  @override
  String get shiguang_guide_step_1_title => '找到喜欢的角色';

  @override
  String get shiguang_guide_step_1_body =>
      '在推荐与邂逅探索角色，也可以搜寻或收藏作品。开放世界则有独立世界观与多名人物。';

  @override
  String get shiguang_guide_step_2_title => '每日花花与通知';

  @override
  String get shiguang_guide_step_2_body => '记得查看每日任务、登入奖励与信箱；活动入口及公告可能有期间限定消息。';

  @override
  String get shiguang_guide_step_3_title => '切换聊天模式';

  @override
  String get shiguang_guide_step_3_body =>
      '点上方目前模式旁的箭头，可以切换闲聊、剧情、沉浸、共鸣。每轮所需花花以模式选单显示为准。';

  @override
  String get shiguang_guide_step_4_title => '重新生成与继续';

  @override
  String get shiguang_guide_step_4_body =>
      '输入框附近的重新生成可改写上一则 AI 回覆；继续则让故事接着演下去。操作前请留意花花与免费次数提示。';

  @override
  String get shiguang_guide_step_5_title => '管理对话';

  @override
  String get shiguang_guide_step_5_body =>
      '长按讯息（网页依画面操作选单）可查看可用的编辑、删除与分享等操作。删除可能影响后续剧情，请先确认。';

  @override
  String get shiguang_guide_step_6_title => '更多聊天室功能';

  @override
  String get shiguang_guide_step_6_body =>
      '右上方选单与输入框工具箱内有对话纪录、记忆、拾光档案及状态栏等功能。也可在设定的拾光指南重看教学。';

  @override
  String get shiguang_guide_step_7_title => '拾光档案';

  @override
  String get shiguang_guide_step_7_body =>
      '在聊天室工具箱选择拾光档案，提供角色可使用的称呼、身分与设定。不同聊天室可有不同设定。';

  @override
  String get shiguang_guide_step_8_title => '状态栏与记忆';

  @override
  String get shiguang_guide_step_8_body =>
      '依需要开启玩家状态栏；创作者自订状态栏由作品决定。记忆及摘要可帮助延续故事，但生成内容仍可能有误差。';

  @override
  String get shiguang_guide_step_9_title => '世界的四种模式';

  @override
  String get shiguang_guide_step_9_body => '点上方模式箭头切换剧情、沉浸、共鸣、互动，消耗以选单显示为准。';

  @override
  String get shiguang_guide_step_10_title => '与世界人物互动';

  @override
  String get shiguang_guide_step_10_body =>
      '依世界设定与主角、NPC 互动，使用文字描述行动。可以明确说出对谁说话、去了哪里，帮助故事延续。';

  @override
  String get shiguang_guide_step_11_title => '故事时间及状态栏';

  @override
  String get shiguang_guide_step_11_body =>
      '用明确的时间描述推进故事，例如「隔天早上」。创作者可设定状态栏；若有时间或状态异常，可回报完整上下文。';

  @override
  String get shiguang_guide_step_12_title => '世界记忆与对话';

  @override
  String get shiguang_guide_step_12_body =>
      '右上角选单可查看剧情摘要、人物关系、记忆与对话纪录；重新生成与继续在输入框附近。';

  @override
  String get shiguang_guide_step_13_title => '拾光约定';

  @override
  String get shiguang_guide_step_13_body =>
      '支援的角色与模式中，可透过拾光约定安排角色来电或生活委托。依画面提示确认时间与内容。';

  @override
  String get shiguang_guide_step_14_title => '来电与通知';

  @override
  String get shiguang_guide_step_14_body =>
      '请确认装置的通知与通话权限。可用性依装置、系统与角色设定而异；未接时请查看相关纪录。';

  @override
  String get shiguang_guide_step_15_title => '好感度与专属收藏';

  @override
  String get shiguang_guide_step_15_body =>
      '聊天室顶部可查看好感度。随互动及作品设定，有机会解锁专属图片；可从角色相关选单查看已解锁内容。';

  @override
  String get shiguang_guide_step_16_title => '拾光墙';

  @override
  String get shiguang_guide_step_16_body =>
      '探索公开对话与角色动态，使用搜寻或依页面提供的选项浏览、收藏与互动。';

  @override
  String get shiguang_guide_step_17_title => '分享前先确认';

  @override
  String get shiguang_guide_step_17_body =>
      '分享对话前先确认选取内容与公开范围，避免将个人资料或不希望公开的讯息一起分享。';

  @override
  String get shiguang_guide_step_18_title => '活动时间';

  @override
  String get shiguang_guide_step_18_body =>
      '先查看活动期间与页面说明。部分活动的任务截止和商品兑换截止不同，以该活动公告为准。';

  @override
  String get shiguang_guide_step_19_title => '签到与任务';

  @override
  String get shiguang_guide_step_19_body =>
      '若活动开放签到或任务，完成指定条件后记得领取奖励。每日重置与有效次数依活动规则。';

  @override
  String get shiguang_guide_step_20_title => '活动货币与商店';

  @override
  String get shiguang_guide_step_20_body =>
      '活动货币与一般花花不同（依活动设定）。有商店时可从活动页进入，查看兑换价格与限量条件。';

  @override
  String get shiguang_guide_step_21_title => '兑换限定商品';

  @override
  String get shiguang_guide_step_21_body =>
      '先确认活动货币余额、商品价格、兑换上限及截止时间，再确认兑换。不同商品的使用入口可能不同。';

  @override
  String get shiguang_guide_step_22_title => '建立人物设定';

  @override
  String get shiguang_guide_step_22_body =>
      '先填写角色基本资料、个性、背景、故事开场及第一句。清楚的设定能帮助角色维持一致。';

  @override
  String get shiguang_guide_step_23_title => '自订回覆格式';

  @override
  String get shiguang_guide_step_23_body =>
      '可在创作设定中描述固定状态栏及显示条件。多人心声可一人一行，也可依作品指定特殊格式。';

  @override
  String get shiguang_guide_step_24_title => '测试再发布';

  @override
  String get shiguang_guide_step_24_body =>
      '使用上方试玩检查对话风格及设定，再依页面选项储存或发布。只发布有权使用的原创内容与素材。';

  @override
  String get shiguang_guide_step_25_title => '建立世界规则';

  @override
  String get shiguang_guide_step_25_body =>
      '在基本设定中说明时空背景、世界观规则与故事背景。玩家公开简介与完整世界设定用途不同。';

  @override
  String get shiguang_guide_step_26_title => '人物与 NPC';

  @override
  String get shiguang_guide_step_26_body =>
      '在人物分页建立主角及 NPC，明确写出姓名、性格与关系，避免人物设定混淆。';

  @override
  String get shiguang_guide_step_27_title => '故事、秘密与状态栏';

  @override
  String get shiguang_guide_step_27_body =>
      '设定故事开场、第一句、自订状态栏及秘密篇章。秘密内容依条件出现，不应放在公开简介。发布前先确认内容与可见性。';

  @override
  String get shiguang_guide_step_28_title => '装饰与收藏';

  @override
  String get shiguang_guide_step_28_body =>
      '个人主页与设定可管理个人资料、主题及已取得的装饰；聊天室专属背景及收藏品依各自入口操作。';

  @override
  String get shiguang_guide_step_29_title => '重新查看教学';

  @override
  String get shiguang_guide_step_29_body =>
      '设定 → 小恋导航｜拾光指南，可以随时重看各项教学，不会清除已完成的纪录。';

  @override
  String get shiguang_guide_choose_chat => '先选择一位角色并进入聊天室，小恋会接着引导你。';

  @override
  String get shiguang_guide_choose_world => '先选择一个开放世界并进入故事，小恋会接着引导你。';

  @override
  String get shiguang_guide_choose_event => '请从首页进入当前开放的活动；如果暂无活动，请等活动开始后再试。';
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class AppLocalizationsZhHant extends AppLocalizationsZh {
  AppLocalizationsZhHant() : super('zh_Hant');

  @override
  String get settingsTitle => '設定';

  @override
  String get changeTheme => '更換主題顏色';

  @override
  String get feedback => '反饋建議';

  @override
  String get changeLanguage => '更換語言';

  @override
  String get allFriendsTitle => '所有好友';

  @override
  String get noFriendsMessage => '您還沒有任何好友。';

  @override
  String get unknownCharacter => '未知角色';

  @override
  String errorLoadingFriends(String error) {
    return '載入好友列表時發生錯誤: $error';
  }

  @override
  String get tagGentle => '溫柔';

  @override
  String get tagCheerful => '開朗';

  @override
  String get tagLively => '活潑';

  @override
  String get tagMischievous => '調皮';

  @override
  String get tagRichYoungLady => '千金';

  @override
  String get tagRichYoungMaster => '少爺';

  @override
  String get tagWealthyFamily => '豪門';

  @override
  String get tagScheming => '勾心鬥角';

  @override
  String get tagPossessive => '佔有';

  @override
  String get tagParanoid => '偏執';

  @override
  String get tagPersistent => '執著';

  @override
  String get tagUncle => '大叔';

  @override
  String get tagAuntie => '阿姨';

  @override
  String get tagSeniorSister => '學姊';

  @override
  String get tagJuniorBrother => '學弟';

  @override
  String get tagHandsome => '帥';

  @override
  String get tagStunning => '美艷動人';

  @override
  String get tagContrast => '反差';

  @override
  String get tagFlirty => '開車';

  @override
  String get tagAgeGap => '年齡差';

  @override
  String get userNotFoundError => '找不到使用者';

  @override
  String get imageDataMismatchError => '圖片資料不一致，請重新選擇圖片。';

  @override
  String get createCharacterTitle => '創建角色';

  @override
  String get charAlbumTitle => '角色相冊 (第一張為主要頭像)';

  @override
  String get charNameLabel => '角色名稱:';

  @override
  String get charDescSection => '角色描述:';

  @override
  String get charAgeLabel => '年齡:';

  @override
  String get charJobLabel => '職業:';

  @override
  String get charBirthdayLabel => '生日:(MMDD)';

  @override
  String get charGenderLabel => '性別';

  @override
  String get genderNotSelected => '未選擇';

  @override
  String get genderMale => '男';

  @override
  String get genderFemale => '女';

  @override
  String get genderOther => '其他';

  @override
  String get charHeightLabel => '身高:(cm)';

  @override
  String get charAppearanceLabel => '外貌形容:';

  @override
  String get charPersonalityTagsSection => '個性標籤';

  @override
  String get charOtherPersonalityTagsHint => '其他個性標籤...';

  @override
  String get otherSectionTitle => '其他';

  @override
  String get charLikesLabel => '喜歡的東西:(例如：草莓蛋糕、貓咪、雨天)';

  @override
  String get charDislikesLabel => '討厭的東西:(例如：苦瓜、吵鬧的地方)';

  @override
  String get charSecretsLabel => '不為人知的小秘密: (例如：其實是個路癡)';

  @override
  String get charMannerismsSection => '言行舉止';

  @override
  String get charToneLabel => '說話語氣與風格: (例如：對陌生人冷淡)';

  @override
  String get charDialogueExampleLabel => '對話範例: (玩家：你真好！ 角色：...喔。)';

  @override
  String get charBackgroundSection => '角色背景:';

  @override
  String get charBackgroundHint => '輸入角色的背景故事 (最多 2500 字)';

  @override
  String get charStoryStartSection => '劇情開頭:';

  @override
  String get charStoryStartHint => '輸入角色的劇情 (最多 2500 字)';

  @override
  String get charStorySummaryLabel => '故事簡介 (最多 50 字，會顯示在邂逅卡片上)';

  @override
  String get charExtraInfoSection => '角色其他補充:';

  @override
  String get charExtraInfoHint => '輸入補充內容...';

  @override
  String get charPublicToggleLabel => '公開讓其他玩家遊玩嗎？';

  @override
  String get yes => '是';

  @override
  String get no => '否';

  @override
  String get createButton => '創建';

  @override
  String get saveButton => '儲存';

  @override
  String get cancelButton => '取消';

  @override
  String get exitCreationTitle => '您將退出創角畫面';

  @override
  String get saveDraftPrompt => '需要儲存為草稿嗎？';

  @override
  String get draftNeeded => '需要';

  @override
  String get draftNotNeeded => '不需要';

  @override
  String get editExtraInfoTitle => '編輯補充內容';

  @override
  String get nameAndAvatarError => '請填寫角色名稱並至少上傳一張頭像！';

  @override
  String get savingStatus => '儲存中...';

  @override
  String get uploadingImagesStatus => '正在上傳圖片...';

  @override
  String get maxImagesError => '最多只能上傳 10 張圖片。';

  @override
  String get uploadingImagesStatusShort => '正在處理圖片...';

  @override
  String get savingCharacterData => '正在儲存角色資料...';

  @override
  String characterCreatedSuccess(String charName) {
    return '角色 \"$charName\" 已創建！';
  }

  @override
  String get uploadImageTimeoutError => '創建角色失敗：圖片上傳超時，請檢查您的網路連線。';

  @override
  String createCharacterGenericError(String error) {
    return '創建角色失敗：$error';
  }

  @override
  String get settingsSectionAppearance => '外觀與內容';

  @override
  String get settingsSectionAccount => '帳號與內容管理';

  @override
  String get settingsSectionAbout => '關於我們';

  @override
  String get accountManagement => '帳號管理';

  @override
  String get userId => 'ID:';

  @override
  String get authMethodGoogle => 'Google';

  @override
  String get authMethodUnknown => '未知';

  @override
  String get userIdCopied => '使用者 ID 已複製到剪貼簿';

  @override
  String get characterManagement => '角色管理';

  @override
  String get viewBlockedCharacters => '查看已封鎖的角色';

  @override
  String get privacyPolicy => '隱私條款';

  @override
  String get termsOfService => '服務條款';

  @override
  String get logoutButton => '登出帳號';

  @override
  String get logoutDialogTitle => '你要登出了嗎?(´;ω;`)';

  @override
  String get logoutDialogActionCancel => '我按錯了';

  @override
  String get logoutDialogActionConfirm => '確認';

  @override
  String get logoutSuccessSnackbar => '好的!那我等你回來(´∀` )';

  @override
  String get deleteAccountButton => '刪除帳號';

  @override
  String get deleteAccountDialogTitle => '你確定要刪掉這個帳號?இдஇ';

  @override
  String get deleteAccountDialogContent => '這個操作無法復原，所有資料都會被永久刪除！';

  @override
  String get deleteAccountDialogActionCancel => '沒有,我沒有要刪掉';

  @override
  String get deleteAccountDialogActionConfirm => '確定';

  @override
  String get deleteAccountSuccessSnackbar => '帳號已成功刪除。';

  @override
  String get appDisclaimer => '遊戲裡面的角色與場景皆為虛構,請勿帶入現實!';

  @override
  String appVersion(String version) {
    return 'App 版本: $version';
  }

  @override
  String get dialogTitleHint => '提示';

  @override
  String get completeProfilePrompt => '請先編輯您的個人檔案以完善資料喔！';

  @override
  String get goToEdit => '前往編輯';

  @override
  String get later => '稍後';

  @override
  String chattingWith(String friendName) {
    return '與 $friendName 聊天';
  }

  @override
  String chatContentWith(String friendName) {
    return '與 $friendName 的聊天內容';
  }

  @override
  String get chatInputHint => '輸入訊息...';

  @override
  String get characterNotFoundError => '找不到角色資料';

  @override
  String errorLoadingCharacterDetails(String errorDetails) {
    return '讀取角色詳情失敗: $errorDetails';
  }

  @override
  String get charInitialRelationshipLabel => '初始關係';

  @override
  String get relationship_childhood_friend => '青梅竹馬';

  @override
  String get relationship_senior_junior => '學長學妹';

  @override
  String get relationship_bickering_couple => '歡喜冤家';

  @override
  String get relationship_colleagues => '職場同事';

  @override
  String get relationship_other => '其他 (請手動輸入)';

  @override
  String get chatModeDaily => '日常模式';

  @override
  String get chatModeStory => '劇情模式';

  @override
  String get chatModeImmersive => '沉浸模式';

  @override
  String get chatModeGemini => '生活陪伴';

  @override
  String get announcement_new => '新公告';

  @override
  String get mail_notification => '有新的時光信件寄達囉，快去羊皮卷看看吧！';

  @override
  String get customer_service_reply => '客服回覆';

  @override
  String get system_announcement => '系統公告';

  @override
  String get empty_announcement => '目前沒有任何公告喔';

  @override
  String get untitled => '無標題';

  @override
  String get no_content => '無內容';

  @override
  String get privacy_policy_title => '《戀戀拾光》隱私權政策';

  @override
  String get privacy_policy_date => '最近更新日期：2026年4月10日';

  @override
  String get privacy_policy_body =>
      '歡迎使用《戀戀拾光》（以下簡稱「本服務」）。我們非常重視您的隱私，本政策旨在說明我們如何收集、使用及保護您的個人資訊。\n\n1. 帳戶資訊：\n第三方登入：當您透過 Google、Facebook 或 Apple 帳號登入時，我們會收集您的 Firebase UID、電子郵件及公開暱稱。\nE-mail 註冊：當您選擇以電子郵件註冊時，我們會收集您的電子郵件帳號。您的登入密碼將透過 Firebase 加密技術進行管理與儲存，開發團隊無法查閱您的原始密碼。 我們承諾將採取業界標準的安全措施保障您的個資安全。\n\n互動資料：為了讓 AI 角色具備連續的記憶，我們會收集並儲存您與AI的對話紀錄與您在遊戲裡面為角色所寫下的內容。\n\n設備資訊：包含設備型號、作業系統版本及唯一設備識別碼，用於系統優化。\n\n2. 資訊的使用方式\n提升AI體驗：利用對話紀錄優化AI的回覆品質與個性連貫性。\n服務營運：用於處理點數充值、消費紀錄及使用者身分驗證。\n安全防護：監測惡意行為，保護伺服器不受攻擊。\n\n3. 第三方技術合作\n本服務採用以下國際主流技術提供支持：\nGoogle Cloud / Firebase：資料存儲與身份驗證。\nOpenRouter / xAI / Meta：提供 AI 模型運算邏輯。\n備註：我們不會向任何廣告商出售您的原始對話紀錄。\n\n4. 資料儲存與刪除\n您的資料將安全地儲存在雲端服務器中。\n您可以隨時聯繫我們要求永久刪除您的帳戶及所有相關對話數據。';

  @override
  String get terms_title => '使用條款';

  @override
  String get terms_date => '最近更新日期：2026年4月10日';

  @override
  String get terms_body =>
      '在使用《戀戀拾光》（以下簡稱「本服務」）前，請仔細閱讀以下條款。開始使用本服務即代表您同意以下內容：\n\n1. 服務本質與免責聲明\n非真人互動：本服務所有角色回覆均由人工智慧（Generative AI）生成。角色言論不代表創作者立場。\n敘事風險：AI可能生成虛構、不準確或令人不適的內容。使用者應具備區分虛構與現實的能力。\n\n2. 虛擬點數與付費模式\n點數性質：本服務內之點數為虛擬商品，一經消耗（如:進入故事、沉浸模式、送出禮物、語音通話）即無法退還。\n成本差異：不同模式（如:日常、故事、沉浸、通話）之點數消耗標準係根據 AI 運算成本設定，本服務保留調整成本之權利。\n\n3. 使用者行為規範\n禁止事項：禁止利用AI生成極端暴力、犯罪引導或違反法律之內容。\n系統干擾：嚴禁透過任何自動化工具、逆向工程手段非法獲取本服務之數據。\n\n4. 智慧財產權與內容所有權\n原創內容：本服務中之角色姓名（如：程安等官方所創建的）、背景設定、劇情劇本、對話文本、遊戲邏輯及專屬品牌名稱，其智慧財產權均屬「戀戀拾光開發團隊」所有。\n第三方授權資源：本服務介面中所使用之圖示（Icons）、字體及表情符號（Emojis），其版權歸原授權方所有（如 Google Material Design、Apple Inc. 等），本服務係依據其開源或授權協議合法使用。\nAI 生成內容：本服務中部分美術圖像係由開發團隊利用 AI 生成工具（如 Niji.journey）產生，開發團隊保證已獲得該工具之商業使用授權。相關圖像之使用權與經營權歸本團隊所有。\n禁止行為：未經本團隊正式授權，嚴禁將上述任何內容用於商業營利、二次散布或進行惡意訓練模型。\n\n5. 服務終止\n若玩家違反上述規定，本服務有權在不預先通知的情況下暫停或永久停用該帳戶。';

  @override
  String get login_required => '請先登入系統';

  @override
  String get cloud_character_mgmt => '雲端角色管理';

  @override
  String get connection_error => '連線出錯';

  @override
  String get no_characters_met => '目前還沒有認識任何角色喔！';

  @override
  String get status_paused => '狀態：已暫停聯繫';

  @override
  String get status_in_progress => '狀態：攻略中';

  @override
  String get unblock => '解除封鎖';

  @override
  String get block => '封鎖';

  @override
  String get confirm_block_title => '確定要封鎖嗎？';

  @override
  String block_warning_msg(String charName) {
    return '封鎖後，將暫時無法收到 $charName 的訊息喔。';
  }

  @override
  String get think_again => '再想想';

  @override
  String get confirm_block_btn => '確定封鎖';

  @override
  String get no_char_info => '目前還沒有這份角色的詳細情報...';

  @override
  String get private_mailbox => '專屬信箱';

  @override
  String get user_info_not_found => '找不到使用者資訊';

  @override
  String get load_failed => '載入失敗，請稍後再試';

  @override
  String get empty_mailbox => '目前信箱空空的喔～';

  @override
  String get system_notification => '系統通知';

  @override
  String get interaction_records => '互動紀錄';

  @override
  String get liked_content => '按讚過的內容';

  @override
  String get my_favorites => '我的收藏';

  @override
  String get login_to_view_records => '請先登入以查看紀錄';

  @override
  String get no_likes_yet => '妳還沒有按讚過任何動態喔！';

  @override
  String get empty_favorites => '專屬收藏夾空空的，快去大廳逛逛吧！';

  @override
  String get theme_sakura_pink => '櫻花粉';

  @override
  String get theme_ocean_blue => '湛藍海';

  @override
  String get theme_sunset_orange => '夕陽橙';

  @override
  String get theme_mint_forest => '薄荷森';

  @override
  String get theme_midnight => '深夜模式';

  @override
  String get change_atmosphere => '更換氛圍';

  @override
  String get custom_color => '自定義色彩';

  @override
  String get custom_color_desc => '調配妳的專屬氛圍色';

  @override
  String get cancel => '取消';

  @override
  String get confirm => '確定';

  @override
  String get confirm_delete_title => '確認刪除';

  @override
  String get confirm_delete_memory_msg => '您確定要讓他忘記這件事嗎？此操作無法復原喔。';

  @override
  String get delete_btn => '刪除';

  @override
  String get memory_erased_msg => '這段記憶已經被抹除了';

  @override
  String get delete_failed_msg => '刪除失敗';

  @override
  String get edit_memory_title => '編輯回憶';

  @override
  String get modify_memory_hint => '修改這段記憶...';

  @override
  String get memory_re_recorded_msg => '記憶已重新記錄';

  @override
  String get update_failed_msg => '更新失敗';

  @override
  String get update_favorite_failed_msg => '更新收藏狀態失敗';

  @override
  String char_notebook_title(String charName) {
    return '$charName的記事本';
  }

  @override
  String get error_loading_memory => '讀取記憶時發生錯誤';

  @override
  String get empty_notebook_msg => '筆記本裡空空的...\n趕快去聊天，讓他記下關於妳的點點滴滴吧！';

  @override
  String get date_format_text => 'yyyy年M月d日';

  @override
  String get remove_special_focus => '取消特別關注';

  @override
  String get mark_special_focus => '標記為特別關注';

  @override
  String get edit_btn => '編輯';

  @override
  String get load_gallery_failed => '讀取圖鑑失敗';

  @override
  String get traditional_chinese => '繁體中文';

  @override
  String get all => '全部';

  @override
  String get official_recommendation => '官方推薦';

  @override
  String get my_exclusive => '我的專屬';

  @override
  String encounter_count(int count) {
    return '$count 次邂逅';
  }

  @override
  String get official => '官方';

  @override
  String get private => '私人';

  @override
  String get first_encounter => '初次相遇';

  @override
  String char_exclusive_memory(String charName) {
    return '$charName的專屬回憶';
  }

  @override
  String affection_required_to_unlock(int affectionLevel) {
    return '好感度需達到 $affectionLevel 才能解鎖這張回憶喔！';
  }

  @override
  String get affection => '好感度';

  @override
  String get unlock => '解鎖';

  @override
  String get change_chat_bg => '更換聊天背景';

  @override
  String confirm_change_chat_bg(String cgDesc, String charName) {
    return '要將「$cgDesc」設為與 $charName 的聊天背景嗎？';
  }

  @override
  String bg_changed_to(String cgDesc) {
    return '已將背景更換為「$cgDesc」';
  }

  @override
  String get confirm_change => '確定更換';

  @override
  String get empty_treasure_box => '百寶箱裡空空的...\n快去聊天尋找隱藏的專屬彩蛋吧！';

  @override
  String get unknown_story => '未知劇情';

  @override
  String get open_this_memory => '開啟這段回憶';

  @override
  String get open_exclusive_story => '開啟專屬劇情';

  @override
  String confirm_use_egg(String eggTitle) {
    return '確定要現在體驗「$eggTitle」嗎？\n\n(此道具為一次性消耗，使用後將自動進入劇情)';
  }

  @override
  String get wait_a_bit => '再等等';

  @override
  String guiding_into_story(String eggTitle) {
    return '正在引導進入「$eggTitle」...';
  }

  @override
  String get use_now => '立即使用';

  @override
  String playback_failed_status(String statusCode) {
    return '播放失敗，狀態碼：$statusCode';
  }

  @override
  String get playback_error => '播放發生錯誤';

  @override
  String get unknown_contact => '未知聯絡人';

  @override
  String call_memory_with(String charName) {
    return '與 $charName 的通話回憶';
  }

  @override
  String unlock_affection_requirement(int affection) {
    return '好感度$affection解鎖';
  }

  @override
  String get no_call_record => '這通電話似乎沒有留下對話紀錄...';

  @override
  String get me => '我';

  @override
  String get playing => '播放中...';

  @override
  String get listen => '聆聽';

  @override
  String get no_exclusive_voice => '這隻角色還沒有設定專屬聲音喔！';

  @override
  String get voice_download_success => '語音數據下載成功，準備直接播放...';

  @override
  String get onboarding_invitation => '— 拾光邀請函 —';

  @override
  String get onboarding_welcome => '歡迎來到戀戀拾光';

  @override
  String get onboarding_quote => '「所有的相遇，都是久別重逢。」';

  @override
  String get onboarding_gift_title => '獲得初見禮：50 朵花語';

  @override
  String get onboarding_gift_subtitle => '這些花朵將陪伴您開啟與他的故事';

  @override
  String get onboarding_start_button => '開啟您的時光旅程';

  @override
  String get onboarding_more_info => '了解更多關於拾光的故事';

  @override
  String get legal_agreement_prefix => '繼續即表示您同意本遊戲的';

  @override
  String get legal_terms_button => '服務條款';

  @override
  String get legal_and => ' 與 ';

  @override
  String get legal_privacy_button => '隱私權政策';

  @override
  String get call_memory_title => '通話回憶錄';

  @override
  String get please_login_first => '請先登入喔';

  @override
  String get no_call_memories => '目前還沒有保存的通話回憶\n最多只能保存10則收藏哦';

  @override
  String call_with_name(String name) {
    return '與 $name 的通話';
  }

  @override
  String call_duration(String time) {
    return '時長：$time';
  }

  @override
  String get delete_call_title => '銷毀通話紀錄';

  @override
  String delete_call_confirm(String name) {
    return '確定要秘密銷毀這段與 $name 的通話回憶嗎？\n(刪除後無法找回喔)';
  }

  @override
  String get keep_it => '先留著';

  @override
  String get confirm_delete => '確定銷毀';

  @override
  String get press_mic_to_speak => '請按下麥克風開始說話...';

  @override
  String get call_ended => '通話已結束';

  @override
  String character_thinking(String name) {
    return '（$name 正在思考...）';
  }

  @override
  String character_picking_up(String name) {
    return '（$name 正在接起電話...）';
  }

  @override
  String get call_interrupted_login => '（通話中斷）請先登入喔...';

  @override
  String get silence => '（沈默）';

  @override
  String get bad_signal => '（訊號不好...）';

  @override
  String get static_noise => '（沙沙聲）...聽不清楚...';

  @override
  String get type_message_hint => '輸入文字...';

  @override
  String get draft_saved_success => '草稿已安全儲存至秘密工作室！';

  @override
  String get draft_save_failed => '儲存失敗，請稍後再試';

  @override
  String get draft_save_title => '要儲存草稿嗎？';

  @override
  String get draft_save_content => '妳的心血還沒發布，要先存進秘密工作室嗎？';

  @override
  String get not_save => '不儲存';

  @override
  String get save_draft => '儲存草稿';

  @override
  String confirm_delete_char_content(String name) {
    return '你確定要刪除角色 \"$name\" 嗎？\n\n此動作無法復原！';
  }

  @override
  String get char_deleted => '角色已刪除';

  @override
  String get ok_button => '好的!';

  @override
  String get cannot_save_title => '無法儲存';

  @override
  String get cannot_save_content => '請填寫角色名稱並至少上傳一張頭像！';

  @override
  String get word_count_exceeded => '字數過多';

  @override
  String word_count_error_detail(String field, int limit) {
    return '「$field」已超過 $limit 字，請刪減後再儲存。';
  }

  @override
  String get content_missing => '內容缺失';

  @override
  String get content_missing_personality => '請填寫「詳細個性」！請至少寫 10 個字。';

  @override
  String get content_missing_bg => '「角色簡介」太短了！請至少寫 20 個字，交代一下背景。';

  @override
  String get content_missing_tone => '請設定「語氣與習慣」，不然容易OOC！';

  @override
  String get user_not_found => '錯誤：找不到使用者';

  @override
  String char_saved_success(String name, String action) {
    return '角色 \"$name\" 已$action！';
  }

  @override
  String save_error_detail(String error) {
    return '儲存失敗：$error';
  }

  @override
  String get easter_egg_add_title => '新增隱藏彩蛋';

  @override
  String get easter_egg_edit_title => '編輯彩蛋';

  @override
  String get keyword_label => '觸發關鍵字 (必填)';

  @override
  String get keyword_hint => '例如：去遊樂園、草莓蛋糕';

  @override
  String get egg_title_label => '彩蛋標題 (給玩家看)';

  @override
  String get egg_title_hint => '例如：週末的約會';

  @override
  String get egg_teaser_label => '簡短預告 (給玩家看)';

  @override
  String get egg_teaser_hint => '描述即將發生的事情開頭...';

  @override
  String get egg_scene_label => '強制場景切換 (選填)';

  @override
  String get egg_scene_hint => '例如：遊樂園、鬼屋';

  @override
  String get egg_prompt_label => '劇本指令';

  @override
  String get egg_prompt_hint => '如何演出這段劇情。\n(System:場景切換到遊樂園，角色看著(玩家名字)笑了...)';

  @override
  String get confirm_button => '確認';

  @override
  String get keyword_empty_error => '關鍵字不能為空';

  @override
  String get voice_custom_title => '訂製專屬聲線';

  @override
  String get voice_custom_hint => '例如：低沉霸總、溫柔奶狗...';

  @override
  String get voice_generate_start => '開始生成';

  @override
  String get voice_bind_first => '請先選擇並「綁定」一個專屬聲音喔！';

  @override
  String get voice_test_failed => '試聽失敗：請先點擊「就決定是你了！」正式綁定聲音後再微調喔！';

  @override
  String voice_name_default(String name) {
    return '$name 的專屬聲線';
  }

  @override
  String get voice_description_default => '這是「戀戀拾光」中為專屬角色打造的獨一無二聲線，由玩家親自挑選生成。';

  @override
  String get voice_bind_failed => '綁定聲音失敗，請檢查 API 額度或網路狀態';

  @override
  String voice_bind_success(String name) {
    return '\"$name\" 的靈魂聲線已正式綁定！';
  }

  @override
  String get voice_bind_success_draft => '聲線綁定成功！現在可以拉動滑桿測試情緒囉！';

  @override
  String sync_failed(String error) {
    return '同步失敗，請檢查網路：$error';
  }

  @override
  String edit_character_title(String name) {
    return '編輯 $name';
  }

  @override
  String get test_mode_tooltip => '測試 ';

  @override
  String get test_mode_notice => '測試模式將依照各模式原價扣點，且不計入正式回憶喔！';

  @override
  String get delete_character_tooltip => '刪除角色';

  @override
  String get tab_basic_story => '基本與劇情';

  @override
  String get tab_voice => '專屬語音';

  @override
  String get tab_relationship => '社交關係';

  @override
  String get save_changes_button => '儲存變更';

  @override
  String get section_basic_info => '基礎資料';

  @override
  String get hint_occupation => '支援多重身分，請用斜線或逗號分隔 (例如：學生/駭客)';

  @override
  String get hint_appearance => '例如：銀色長髮，琥珀色眼睛，總是穿著白袍...';

  @override
  String get section_story_identity => '劇情與你的身分';

  @override
  String get story_identity_desc => '定義故事開場與「你」在這個存檔裡的特殊設定';

  @override
  String get advanced_writing_tips_title => '進階寫作技巧：\n';

  @override
  String get advanced_writing_tips_1 => '在故事或台詞中輸入 ';

  @override
  String get advanced_writing_tips_2 => '(玩家名字)';

  @override
  String get advanced_writing_tips_3 => '，系統在遊玩時會自動替換成玩家的真實暱稱喔！\n';

  @override
  String get advanced_writing_tips_4 => '範例：「';

  @override
  String get advanced_writing_tips_5 => '(玩家名字)';

  @override
  String get advanced_writing_tips_6 => '，妳怎麼這麼晚才來？」';

  @override
  String get background_label => '角色背景與世界觀 ';

  @override
  String get background_hint =>
      '描述他的過去、所處的世界觀（如：現代都市、ABO、末世）。例如：這是一個喪屍橫行的世界，他是保護你的特種兵...';

  @override
  String get story_summary_label => '一句話故事簡介 ';

  @override
  String get story_initial_label => '初始相遇故事 ';

  @override
  String get story_initial_hint => '例如：妳推開門，看見他坐在窗邊。他轉過頭說：「(玩家名字)，過來。」...';

  @override
  String get first_line_label => '角色的第一句話';

  @override
  String get first_line_hint => '例如：(玩家名字)，妳終於來了。';

  @override
  String get section_personality_evo => '個性與好感度演變';

  @override
  String get detailed_personality_label => '詳細個性 ';

  @override
  String get detailed_personality_hint => '描述他的核心性格。例如：傲嬌，嘴硬心軟。對外人冷漠，只對玩家展露笑容。';

  @override
  String get affection_evo_desc => 'AI 將根據以下設定判斷何時增加好感度：';

  @override
  String get stage_1_label => '階段一：陌生/警戒 (Lv1)';

  @override
  String get stage_1_hint => '剛認識時的反應。觸發好感條件(例如:禮貌、不探聽隱私)。';

  @override
  String get stage_2_label => '階段二：熟悉/朋友 (Lv2)';

  @override
  String get stage_2_hint => '熟了之後的變化。觸發好感條件(例如:分享甜食、聊貓的話題)。';

  @override
  String get stage_3_label => '階段三：親密/戀人 (Lv3)';

  @override
  String get stage_3_hint => '完全淪陷後的反應。會吃醋?還是會生悶氣?';

  @override
  String get social_interaction_label => '社交與環境互動';

  @override
  String get social_interaction_hint => '例如:如何對待路人？遇到討厭的東西(雷點)會怎麼炸毛？';

  @override
  String get section_habits => '喜好與習慣';

  @override
  String get tone_hint_detail => '必填。例如：說話簡短，喜歡反問。口頭禪是「笨蛋」。禁止使用翻譯腔。';

  @override
  String get dialogue_example_hint => '玩家：我好累。\n角色：(摸頭) 乖，快去休息。';

  @override
  String get section_easter_eggs => '隱藏彩蛋與特殊劇情';

  @override
  String get no_easter_eggs => '尚未設定彩蛋，點擊下方按鈕新增';

  @override
  String get no_scene_change => '不切換場景';

  @override
  String get add_easter_egg_button => '新增隱藏彩蛋';

  @override
  String get other_extra_info => '其他補充資訊';

  @override
  String get visibility_label => '角色可見度';

  @override
  String get visibility_public => '公開';

  @override
  String get visibility_private => '私人';

  @override
  String get section_voice_gen => '他專屬聲線生成';

  @override
  String get voice_gen_desc =>
      '輸入提示詞，讓他有全世界獨一無二的專屬聲音！\n（貼心提醒：生成後若不滿意，隨時都能重新訂製喔！）';

  @override
  String get voice_generating_status => '正在調配聲線中...';

  @override
  String get voice_select_prompt => '幫你捏好了三種聲線，請挑選：';

  @override
  String voice_sample_name(int index) {
    return '聲線樣本 $index';
  }

  @override
  String get voice_sample_desc => '點擊卡片選擇，點擊右側試聽';

  @override
  String get voice_preparing => '聲音還在準備中...';

  @override
  String get voice_retry => '放棄並重試';

  @override
  String get voice_confirm_selection => '就決定是你了！';

  @override
  String get voice_bind_success_banner => '已成功綁定專屬聲音！';

  @override
  String get voice_remake => '重製聲線';

  @override
  String get voice_btn_generating => '正在生成中，請稍候...';

  @override
  String get voice_btn_generate => '輸入提示詞，生成專屬聲音';

  @override
  String get voice_advanced_tuning => '進階：微調說話情緒 ';

  @override
  String get voice_stability_low => '野性/氣音';

  @override
  String voice_stability_value(String value) {
    return '理智度: $value';
  }

  @override
  String get voice_stability_high => '平穩/冷靜';

  @override
  String get voice_style_low => '冷淡/壓抑';

  @override
  String voice_style_value(String value) {
    return '戲劇表現: $value';
  }

  @override
  String get voice_style_high => '浮誇/深情';

  @override
  String get voice_test_btn_testing => '正在套用情緒...';

  @override
  String get voice_test_btn => '試聽目前情緒';

  @override
  String get section_social_circle => '他的社交圈';

  @override
  String get social_circle_desc =>
      '設定他對其他角色的看法。當玩家在聊天中提到對方時，他就會根據這裡的設定做出反應（例如：吃醋、生氣）。';

  @override
  String get social_no_drama => '目前還沒有與其他男神的過節...';

  @override
  String social_target(String name) {
    return '對象：$name';
  }

  @override
  String social_attitude(String attitude) {
    return '看法：$attitude';
  }

  @override
  String social_edit_title(String name) {
    return '編輯對 $name 的看法 ';
  }

  @override
  String get social_attitude_label => '他的看法 / 態度';

  @override
  String get social_attitude_hint => '例如：覺得對方很囉嗦，但其實很依賴他...';

  @override
  String get social_save_changes => '儲存修改';

  @override
  String get social_add_title => '新增角色關係 ';

  @override
  String get social_select_target => '選擇對象';

  @override
  String get social_thoughts_label => '他對這個人的看法...';

  @override
  String get social_thoughts_hint => '例如：那鋼琴家太吵了...';

  @override
  String get social_add_confirm => '確認新增';

  @override
  String get gallery_load_failed => '圖片載入失敗 \n請確認網路正常。';

  @override
  String gallery_affection_req(int level) {
    return '好感 $level';
  }

  @override
  String get gallery_upload_limit => '最多只能上傳10張圖片';

  @override
  String get gallery_photo_setup => '設定照片解鎖條件';

  @override
  String get gallery_photo_desc_label => '這張照片是什麼？';

  @override
  String get gallery_photo_desc_hint => '例如：睡衣照、約會照';

  @override
  String get gallery_photo_req_label => '需要多少好感度解鎖？';

  @override
  String get gallery_photo_req_hint => '輸入數字，0代表免費';

  @override
  String get gallery_cancel_upload => '取消上傳';

  @override
  String get gallery_confirm_add => '確認新增';

  @override
  String get default_photo_desc => '專屬照片';

  @override
  String get draft_photo_desc => '草稿照片';

  @override
  String get loading_text => '讀取中...';

  @override
  String get default_unnamed_character => '未命名角色';

  @override
  String elevenlabs_error(String code) {
    return 'ElevenLabs 錯誤：$code';
  }

  @override
  String get voice_sample_script =>
      '（清了清嗓子）你好。這是一段專屬於我的聲音測試。在接下來的日子裡，我會在這裡陪著你。不管是開心的時候，還是難過的時候，你都可以跟我分享。這樣說話的節奏和音色，你聽起來還習慣嗎？如果覺得不錯的話，我們就把這個聲音定下來，做為我以後和你聊天的專屬聲線吧。期待我們未來的每一天。';

  @override
  String get voice_test_script => '你到底知不知道，每次看著你的時候，我心裡在想些什麼？……真是拿你沒辦法。';

  @override
  String get field_background => '角色簡介';

  @override
  String get field_tone => '語氣與習慣';

  @override
  String get field_initial_story => '初始故事';

  @override
  String get update_action => '更新';

  @override
  String get default_new_player => '新玩家';

  @override
  String get translating_status => '翻譯中...';

  @override
  String get translate_profile_btn => '翻譯檔案內容';

  @override
  String translate_failed(String error) {
    return '翻譯失敗: $error';
  }

  @override
  String get like_own_char_warning => '不能按自己創造的角色讚喔！';

  @override
  String get like_success_msg => '已送出喜歡！創作者會很開心的';

  @override
  String get unlike_success_msg => '已收回喜歡';

  @override
  String get like_label => '喜歡';

  @override
  String get dislike_label => '不喜歡';

  @override
  String get block_char => '封鎖此角色';

  @override
  String get char_blocked_msg => '已封鎖此角色。';

  @override
  String get dislike_dialog_title => '不太喜歡這個角色？';

  @override
  String get dislike_dialog_subtitle => '請偷偷告訴我們原因，官方會進行審核與把關：';

  @override
  String get dislike_hint => '設定太無聊、圖片不適合...';

  @override
  String get dislike_thanks => '感謝您的回饋！官方已收到您的悄悄話。';

  @override
  String get dislike_submit => '悄悄送出';

  @override
  String get report_title => '檢舉留言';

  @override
  String get report_subtitle => '請選擇檢舉原因：\n檢舉後我們將會盡快審核內容。';

  @override
  String get report_opt_1 => '色情或血腥暴力內容';

  @override
  String get report_opt_2 => '詆毀、侮辱或攻擊角色';

  @override
  String get report_opt_3 => '仇恨言論或人身攻擊';

  @override
  String get report_opt_4 => '垃圾訊息或廣告詐騙';

  @override
  String get report_opt_5 => '其他不當內容';

  @override
  String get report_confirm => '確定檢舉';

  @override
  String get report_success => '檢舉成功，已收到通知！將會盡快審核內容 ';

  @override
  String get report_failed => '檢舉失敗，請檢查網路連線。';

  @override
  String get lore_delete_title => '警告：消除記憶';

  @override
  String get lore_delete_content => '這段記憶一旦刪除就徹底消失囉，確定要狠心抹除它嗎？';

  @override
  String get lore_delete_cancel => '手滑了';

  @override
  String get lore_delete_confirm => '確定抹除';

  @override
  String get lore_delete_success => '記憶碎片已徹底消除。';

  @override
  String get lore_add_title => '撰寫新記憶 ';

  @override
  String get lore_edit_title => '編輯記憶碎片';

  @override
  String get lore_title_label => '記憶標題';

  @override
  String get lore_title_hint => '例如：第一次相遇的雨天';

  @override
  String get lore_teaser_label => '摘要 / 引言';

  @override
  String get lore_teaser_hint => '顯示在卡片上的簡短描述...';

  @override
  String get lore_content_label => '完整記憶內容';

  @override
  String get lore_content_hint => '寫下這段詳細的故事或設定...';

  @override
  String get lore_lock_label => '封印這段記憶';

  @override
  String get lore_lock_desc => '打勾後，只有創作者自己看得到，玩家無法觀看';

  @override
  String get lore_empty_error => '標題和內容不能是空的喔！';

  @override
  String get lore_add_success => '新記憶已成功封存！';

  @override
  String get lore_publish => '發布記憶';

  @override
  String get lore_save_edit => '儲存修改';

  @override
  String lore_write_first(Object pronoun) {
    return '快來為$pronoun寫下第一段過往吧！';
  }

  @override
  String lore_waiting(Object pronoun) {
    return '期待與$pronoun的故事...';
  }

  @override
  String get lore_sealed_msg => '這段記憶已被封印，目前無法查看。';

  @override
  String get lore_not_open_msg => '這段記憶尚未對外開放喔...';

  @override
  String get lore_unnamed => '未命名碎片';

  @override
  String get lore_add_btn_limit => '撰寫新的記憶碎片 (上限 10 則)';

  @override
  String get lore_collapse => '收起信件';

  @override
  String get echo_delete_title => '刪除留言';

  @override
  String get echo_delete_content => '確定要刪除這則時空迴音嗎？\n刪除後就再也找不回來囉！';

  @override
  String get echo_keep => '保留';

  @override
  String get echo_clear_success => '時空迴音已清除';

  @override
  String get echo_energy_full_title => '宇宙能量已達上限';

  @override
  String get echo_energy_full_content =>
      '妳的時空能量已達上限 (最多 3 則)，請先刪除妳舊的時空經歷，才能開啟新的宇宙紀錄喔！';

  @override
  String get echo_write_title => '留下妳的時空迴音';

  @override
  String get echo_write_subtitle => '寫下妳在這裡的經歷或心動語錄吧！';

  @override
  String get echo_hint => '「就算世界末日，我也會優先確保妳的呼吸...」';

  @override
  String get echo_theme_label => '選擇便條貼邊框：';

  @override
  String get theme_butterfly => '蝴蝶';

  @override
  String get theme_sprout => '小草';

  @override
  String get theme_star => '星空';

  @override
  String get theme_planet => '星球';

  @override
  String get echo_publish_btn => '發布時空紀錄';

  @override
  String get echo_wall_title => '時空迴音牆';

  @override
  String get echo_leave_memory => '留下經歷';

  @override
  String get echo_empty_msg => '還沒有時空旅人留下紀錄...\n妳要成為第一個嗎？';

  @override
  String get creator_label => '創作者';

  @override
  String get follow_btn => '關注';

  @override
  String get followed_btn => '已關注';

  @override
  String get follow_own_warning => '創作者不能關注自己哦！';

  @override
  String follow_success_msg(String playerName, String creatorName) {
    return ' $playerName 關注了 $creatorName！';
  }

  @override
  String get mailbox_follow_title => '獲得新的守護者 ';

  @override
  String mailbox_follow_body(String playerName) {
    return '$playerName 剛剛關注了妳！';
  }

  @override
  String get tab_private_profile => '私密檔案';

  @override
  String get tab_memory_fragments => '記憶碎片';

  @override
  String get tab_time_echoes => '時空迴音';

  @override
  String get chat_free_btn => '閒聊';

  @override
  String get start_story_btn => '開始劇情';

  @override
  String get default_chat_initial => '找我有事嗎？';

  @override
  String get gallery_title => '專屬通話背景';

  @override
  String gallery_current_affection(String value) {
    return '目前好感度: $value';
  }

  @override
  String get gallery_empty => '相簿裡還沒有照片喔';

  @override
  String gallery_unlocked_msg(String desc) {
    return '已將背景設為「$desc」！';
  }

  @override
  String gallery_lock_msg(String value) {
    return '好感度達到 $value 即可解鎖喔！';
  }

  @override
  String get gallery_reset_bg => '已恢復預設通話背景';

  @override
  String get background_story_title => '初始相遇故事';

  @override
  String get background_story_empty => '這個角色很神秘，還沒有初始相遇故事...';

  @override
  String followed_creator_msg(String creatorName) {
    return '已關注 $creatorName';
  }

  @override
  String get mailbox_title => '專屬信箱';

  @override
  String get mailbox_empty => '信箱空空的，快去發佈動態吸引他吧！';

  @override
  String get new_notification => '新通知';

  @override
  String get default_he => '他';

  @override
  String affection_upgrade_title(String charName) {
    return '$charName 對妳的好感度提升了！';
  }

  @override
  String get flower_reward => '獲得 5 點花花';

  @override
  String get affection_quote_lv5 =>
      '「沒想到...妳對我來說，已經變得這麼重要了。重要到...我無法想像沒有妳的世界。」';

  @override
  String get affection_quote_lv4 => '「這輩子最幸運的事，大概就是在那天，回頭看見了妳。」';

  @override
  String get affection_quote_lv3 => '「最近...我發現自己發呆的時間變多了，而且腦袋裡全都是妳。」';

  @override
  String get affection_quote_lv2 => '「既然是妳的邀約，那我稍微空出點時間，也不是不行。」';

  @override
  String get affection_quote_lv1 => '「最近常看到妳，感覺...並不討厭這種見面的頻率。」';

  @override
  String get affection_quote_lv0 => '「原來妳也在這裡，這算是一種奇妙的緣分嗎？」';

  @override
  String get lore_edit_success => '記憶碎片已成功更新！';

  @override
  String get delete_failed_network => '刪除失敗，請檢查網路或權限。';

  @override
  String get ai_chat_language => '繁體中文';

  @override
  String get ai_chat_language_code => 'zh-TW';

  @override
  String get chat_home_title => '訊息';

  @override
  String get call_memory_tooltip => '通話回憶';

  @override
  String get login_to_view_chat => '請先登入以查看聊天紀錄';

  @override
  String load_chat_failed(String error) {
    return '讀取聊天列表失敗: $error';
  }

  @override
  String get chat_list_empty => '聊天室空空的...';

  @override
  String get go_to_encounter => '去「邂逅」找個人聊聊吧！';

  @override
  String confirm_delete_chat(String charName) {
    return '確定要刪除與 $charName 的對話嗎？';
  }

  @override
  String affection_score_short(String score) {
    return '好感 $score';
  }

  @override
  String get character_not_found => '無法讀取角色資料，該角色可能已被刪除。';

  @override
  String get preparing_chat_room => '正在為您準備專屬聊天室...';

  @override
  String get rename_chat_title => '為這段記憶命名';

  @override
  String get rename_chat_hint => '例如：(程聿)改成(離婚倒數中)';

  @override
  String get save_tag_btn => '儲存標籤';

  @override
  String get room_name_updated => '房間名稱已更新！';

  @override
  String update_failed(String error) {
    return '更新失敗: $error';
  }

  @override
  String get chat_mode_daily => '日常';

  @override
  String get chat_mode_story => '劇情';

  @override
  String get chat_mode_immersive => '沉浸';

  @override
  String get chat_mode_gemini => '閒聊';

  @override
  String get lang_zh => '繁體中文';

  @override
  String get lang_ja => '日本語';

  @override
  String get lang_ko => '한국어';

  @override
  String get lang_en => 'English';

  @override
  String get lang_vi => 'Tiếng Việt';

  @override
  String get chat_load_char_failed => '找不到角色資料，請返回重試或檢查網路。';

  @override
  String get chat_jump_success => '已跳轉至該段回憶';

  @override
  String get chat_create_room_failed => '連線似乎有點不穩，建立聊天室失敗，請再試一次。';

  @override
  String get chat_secret_file_title => '機密檔案';

  @override
  String get chat_secret_file_desc => '該角色的靈魂檔案已被封存或轉為私人權限，暫時無法查看詳細資料。';

  @override
  String get chat_understood => '了解';

  @override
  String chat_egg_unlocked(String title) {
    return '獲得新回憶：$title';
  }

  @override
  String get chat_egg_saved => '已自動收錄至專屬背包';

  @override
  String get chat_points_not_enough_title => '花花不足';

  @override
  String get chat_points_not_enough_desc => '你的花朵不夠了!請先前往商店補充。';

  @override
  String chat_call_confirm_title(String name) {
    return '要打給 $name 嗎？';
  }

  @override
  String get chat_call_rule_1 => '每次通話都會扣除 20 點花花';

  @override
  String get chat_call_rule_2 => '通話時間為一分鐘，若不方便說話可以透過文字傳達';

  @override
  String get chat_call_rule_3 => '建議配戴耳機，更能聽清楚他的聲音';

  @override
  String get chat_call_btn_cancel => '先不要';

  @override
  String get chat_call_pref_title => '設定您的通話偏好';

  @override
  String get chat_call_lang_select => '選擇通話語言';

  @override
  String get chat_call_save_memory => '保存本次通話回憶';

  @override
  String get chat_call_save_memory_desc => '通話結束後可重複回聽';

  @override
  String get chat_call_btn_start => '開始通話';

  @override
  String chat_points_shortage(String points) {
    return '花花點數不夠喔！目前有 $points 點';
  }

  @override
  String get chat_room_not_ready => '聊天室尚未準備好，請重新進入。';

  @override
  String get chat_stop_generating_msg => '已停止回覆，點數並沒有扣除';

  @override
  String get chat_heartbeat_up => '他心跳加速了...';

  @override
  String get chat_heartbeat_down => '他眼神變冷了...';

  @override
  String get chat_msg_copy => '複製內容';

  @override
  String get chat_msg_copied => '已複製到剪貼簿！';

  @override
  String get chat_msg_report => '舉報該對話框';

  @override
  String get chat_msg_suggest => '給建議';

  @override
  String get chat_report_title => '舉報此對話';

  @override
  String get chat_report_lang => '出現外文';

  @override
  String get chat_report_inapp => '回覆不恰當';

  @override
  String get chat_report_context => '上下文沒有連接';

  @override
  String get chat_report_other => '其他原因';

  @override
  String get chat_report_hint => '請描述您遇到的問題...';

  @override
  String get chat_report_submit => '送出';

  @override
  String get chat_report_success => '舉報已送出，我們會盡快調整';

  @override
  String get chat_suggest_title => '給予建議';

  @override
  String get chat_suggest_hint => '請寫下您的寶貴意見...';

  @override
  String get chat_suggest_success => '感謝您的建議，我們會盡快處理';

  @override
  String get chat_del_warn => '訊息刪除後將無法復原。';

  @override
  String get chat_reset_title => '重置記憶';

  @override
  String get chat_reset_desc =>
      '請選擇重置的程度：\n\n1. 【僅對話】：清除對話紀錄，但保留好感度。\n2. 【完全重置】：一切歸零，像初次見面一樣。';

  @override
  String get chat_reset_only_chat => '僅對話紀錄';

  @override
  String get chat_reset_full => '完全重置';

  @override
  String get chat_reset_full_msg => '一切已回歸最初，他不再記得妳了...';

  @override
  String get chat_reset_chat_msg => '對話已清空，但他對妳的愛意依然存在。';

  @override
  String get chat_edit_ai_hint => '編輯他的回覆...';

  @override
  String get chat_edit_user_hint => '請輸入新的內容...';

  @override
  String chat_no_voice_msg(String name) {
    return '目前還沒有 $name 的聲音...';
  }

  @override
  String get chat_poke_btn => '戳一下';

  @override
  String get chat_poke_success => '已幫妳戳戳創作者囉！請期待他的聲音上線～';

  @override
  String chat_gift_points_needed(String cost) {
    return '花花點數不夠喔！需要 $cost 點';
  }

  @override
  String get chat_levelup_soulmate => '命定之人';

  @override
  String get chat_levelup_normal => '關係晉升！';

  @override
  String get chat_levelup_btn_soulmate => '刻入靈魂';

  @override
  String get chat_levelup_btn_normal => '心動收下';

  @override
  String get chat_loc_title => '傳送虛擬定位';

  @override
  String get chat_loc_custom_btn => '發送自訂定位';

  @override
  String get chat_loc_hint => '輸入其他地點... (例如：在你心裡)';

  @override
  String get chat_loc_1 => '在你家樓下';

  @override
  String get chat_loc_2 => '在學校';

  @override
  String get chat_loc_3 => '在剛才路過的咖啡廳';

  @override
  String get chat_loc_4 => '在便利商店';

  @override
  String get chat_interact_title => '想對他做什麼呢？';

  @override
  String get chat_interact_action => '戳一戳與小動作';

  @override
  String get chat_interact_gift => '送他小禮物 (消耗花花 )';

  @override
  String get chat_action_poke => '戳戳臉頰';

  @override
  String get chat_action_hug => '討抱抱';

  @override
  String get chat_action_hand => '偷偷牽手';

  @override
  String get chat_dice_btn => '擲骰子';

  @override
  String get chat_loading_failed => '讀取回憶失敗，請返回重試。';

  @override
  String get chat_test_mode_msg => '測試模式已開啟，隨便聊聊吧！(對話不會存檔喔)';

  @override
  String get chat_empty_msg => '與他開始一段心動的旅程吧!';

  @override
  String get chat_ai_typing => '對方正在回覆...';

  @override
  String get chat_input_hint_default => '想對他說什麼...';

  @override
  String get chat_typing_indicator => '正在輸入中...';

  @override
  String get chat_menu_search => '搜尋對話';

  @override
  String get chat_menu_gallery => '專屬回憶與背景';

  @override
  String get chat_menu_aboutme => '與我相關';

  @override
  String get chat_menu_memo => '給他的備忘錄';

  @override
  String get chat_menu_period => '生理期追蹤';

  @override
  String get chat_menu_reset => '重置記憶';

  @override
  String get chat_search_hint => '想回味哪一段甜蜜對話呢？';

  @override
  String get chat_search_empty => '找不到這段回憶喔';

  @override
  String get chat_search_you => '妳說的';

  @override
  String get chat_search_him => '他說的';

  @override
  String get chat_tool_backpack => '背包';

  @override
  String get chat_tool_story => '劇情摘要';

  @override
  String get chat_tool_photo => '照片';

  @override
  String get chat_tool_record => '錄音';

  @override
  String get chat_tool_profile => '拾光檔案';

  @override
  String get chat_tool_interact => '互動玩法';

  @override
  String get chat_record_recording => '錄音中...';

  @override
  String get chat_record_start => '點擊麥克風開始錄音';

  @override
  String get chat_record_done => '錄音完成';

  @override
  String get chat_mode_daily_desc => '輕鬆愉快的日常閒聊，就像朋友一樣!。';

  @override
  String get chat_mode_story_desc => '小說般的劇情推進。';

  @override
  String get chat_mode_immersive_desc => '極致的感官體驗，無拘無束的深層互動。';

  @override
  String get chat_switch_mode_title => '切換聊天模式';

  @override
  String get chat_voice_call => '語音通話';

  @override
  String chat_sys_gift(String playerName, String giftName) {
    return '【系統事件】$playerName送出了一個【$giftName】。';
  }

  @override
  String get rel_title_soulmate => '靈魂伴侶/深愛';

  @override
  String get rel_title_lover => '熱戀期/專屬男友';

  @override
  String get rel_title_ambiguous => '曖昧期/互相試探';

  @override
  String get rel_title_friend => '普通朋友/好感萌芽';

  @override
  String get rel_title_acquaintance => '點頭之交/稍微眼熟';

  @override
  String get rel_title_stranger => '陌生/初識';

  @override
  String get rel_title_tense => '關係緊張/心生厭煩';

  @override
  String get rel_title_avoiding => '形同陌路/刻意躲避';

  @override
  String get rel_title_hostile => '極度厭惡/冰冷敵意';

  @override
  String get rel_title_nemesis => '不共戴天/永不相見';

  @override
  String get rel_msg_soulmate => '「沒想到...妳對我來說，已經變得這麼重要了。重要到...我無法想像沒有妳的世界。」';

  @override
  String get rel_msg_lover => '「這輩子最幸運的事，大概就是在那天，回頭看見了妳。」';

  @override
  String get rel_msg_ambiguous => '「最近...我發現自己發呆的時間變多了，而且腦袋裡全都是妳。」';

  @override
  String get rel_msg_friend => '「既然是妳的邀約，那我稍微空出點時間，也不是不行。」';

  @override
  String get rel_msg_acquaintance => '「最近常看到妳，感覺...並不討厭這種見面的頻率。」';

  @override
  String get rel_msg_stranger => '「原來妳也在這裡，這算是一種奇妙的緣分嗎？」';

  @override
  String chat_edit_char_count(String count) {
    return '$count 字';
  }

  @override
  String get chat_mysterious_player => '神秘玩家';

  @override
  String chat_poke_message(String playerName, String characterName) {
    return '玩家 $playerName 期待著聽見 $characterName 的聲音，快去生成吧！';
  }

  @override
  String get gift_heart => '愛心';

  @override
  String get gift_flower => '花花';

  @override
  String get gift_sun => '太陽';

  @override
  String get gift_confetti => '拉炮';

  @override
  String get gift_coffee => '咖啡';

  @override
  String get gift_cake => '蛋糕';

  @override
  String get chat_action_poke_prompt => '（玩家突然伸出手，調皮地戳了戳你的臉頰）';

  @override
  String get chat_action_hug_prompt => '（玩家委屈巴巴地張開雙手，想要一個溫暖的抱抱）';

  @override
  String get chat_action_hand_prompt => '（玩家在桌子底下，悄悄握住了你的手）';

  @override
  String get chat_menu_send_location => '發送虛擬定位';

  @override
  String get weekday_mon => '(一)';

  @override
  String get weekday_tue => '(二)';

  @override
  String get weekday_wed => '(三)';

  @override
  String get weekday_thu => '(四)';

  @override
  String get weekday_fri => '(五)';

  @override
  String get weekday_sat => '(六)';

  @override
  String get weekday_sun => '(日)';

  @override
  String chat_egg_unlocked_dynamic(String memoryName) {
    return '獲得新回憶：$memoryName';
  }

  @override
  String get chat_egg_saved_his_backpack => '已自動收錄至他的專屬背包';

  @override
  String get chat_profile_updated_msg => '拾光檔案已更新！他會記住妳的最新設定喔';

  @override
  String get comment_loading_author => '讀取中...';

  @override
  String comment_post_failed(String error) {
    return '留言失敗，請檢查網路連線：$error';
  }

  @override
  String get comment_delete_confirm_desc => '您確定要永久刪除這則留言嗎？';

  @override
  String get comment_delete_failed => '刪除失敗，請檢查網路連線';

  @override
  String get comment_identity_title => '選擇留言身分';

  @override
  String get comment_identity_myself => '我本人';

  @override
  String get comment_report_title => '確認檢舉';

  @override
  String get comment_report_rules_title => '留言檢舉規範';

  @override
  String get comment_report_rules_desc =>
      '初犯：系統警告並記錄一次違規。\n2⃣ 二犯：禁止留言 1 天。\n3⃣ 累犯：禁用檢舉功能 14 天，並降低留言能見度。\n\n嚴重惡意者：\n禁止與角色互動 1 天，ID 將公告於公佈欄 3 天（期間禁止更改 ID）。\n\n檢舉送出後，最終審核結果將透過【遊戲內信箱】單獨發送給您。\n請互相尊重，理性檢舉。';

  @override
  String get comment_report_understood => '我已了解';

  @override
  String get comment_report_confirm_desc => '您確定要檢舉這則留言嗎？\n惡意檢舉可能會受到懲罰。';

  @override
  String get comment_report_submit_btn => '確定檢舉';

  @override
  String get comment_report_success => '感謝您的檢舉，我們會盡快核實！';

  @override
  String get comment_report_failed => '檢舉送出失敗，請稍後再試。';

  @override
  String get comment_option_delete => '刪除留言';

  @override
  String get comment_option_report => '檢舉留言';

  @override
  String comment_time_days_ago(String days) {
    return '$days天前';
  }

  @override
  String comment_time_hours_ago(String hours) {
    return '$hours小時前';
  }

  @override
  String comment_time_mins_ago(String mins) {
    return '$mins分鐘前';
  }

  @override
  String get comment_time_just_now => '剛剛';

  @override
  String get comment_sheet_title => '留言';

  @override
  String get comment_empty_state => '還沒有人留言，快來搶頭香！';

  @override
  String get comment_reply_btn => '回覆';

  @override
  String comment_replying_to(String name) {
    return '正在回覆 @$name';
  }

  @override
  String comment_input_hint(String name) {
    return '以 $name 的身分留言...';
  }

  @override
  String char_story_expect(String pronoun) {
    return '期待與$pronoun的故事...';
  }

  @override
  String get common_update_failed => '更新失敗，請檢查網路';

  @override
  String get char_edit_fragment => '編輯碎片';

  @override
  String char_dislikes(String dislikes) {
    return '討厭：$dislikes';
  }

  @override
  String char_likes(String likes) {
    return '喜歡：$likes';
  }

  @override
  String char_age_occupation(String age, String job) {
    return '$age歲 | $job';
  }

  @override
  String get common_got_it => '我知道了';

  @override
  String get common_add_failed => '新增失敗，請檢查網路';

  @override
  String common_delete_failed_with_err(String error) {
    return '刪除失敗，請檢查網路狀態：$error';
  }

  @override
  String get char_exclusive_guardian => '專屬守護';

  @override
  String mailbox_like_body(String playerName, String charName) {
    return '$playerName 喜歡了 $charName！';
  }

  @override
  String chat_translation_prefix(String content) {
    return '【譯】$content (這是翻譯後的感性內容)';
  }

  @override
  String get player_default_nickname => '旅人';

  @override
  String get moment_create_title => '發布新動態';

  @override
  String get moment_create_post_btn => '發布';

  @override
  String get moment_create_hint => '分享新鮮事...';

  @override
  String get moment_create_error_empty => '文字和圖片至少需要一項喔！';

  @override
  String get moment_create_error_failed => '發布失敗，請稍後再試';

  @override
  String get moment_create_visibility_public => '公開 (所有人可見)';

  @override
  String get moment_create_visibility_private => '私密 (僅好友可見)';

  @override
  String chat_player_sent_location(String location) {
    return '(玩家發送了定位：$location)';
  }

  @override
  String get chat_you => '妳';

  @override
  String get chat_opponent => '對手';

  @override
  String chat_dice_duel_result(String name) {
    return '【系統事件】與$name擲骰子對決！結果出來了...';
  }

  @override
  String get chat_loading_status => '正在讀取中...';

  @override
  String chat_error_load_msg(String error) {
    return '讀取訊息失敗: $error';
  }

  @override
  String get chat_voice_msg_label => '語音訊息';

  @override
  String chat_special_story_trigger(String title) {
    return '【開啟特殊劇情：$title】';
  }

  @override
  String common_edit_failed(String error) {
    return '編輯失敗: $error';
  }

  @override
  String common_reset_failed(String error) {
    return '重置失敗: $error';
  }

  @override
  String get chat_default_greeting => '你好...';

  @override
  String get chat_memory_cleared => '記憶已徹底清空';

  @override
  String get chat_history_reset => '對話已重置';

  @override
  String chat_profile_full(String name, String identity, String birthday,
      String height, String appearance, String job, String intro) {
    return '【 專屬拾光檔案 - $name 】\n━━━━━━━━━━━━━━━━━━\n姓名：$identity\n生日：$birthday\n身高：$height\n外貌：$appearance\n職業：$job\n\n【 關於她的靈魂碎片 】\n$intro\n━━━━━━━━━━━━━━━━━━';
  }

  @override
  String chat_profile_locked(String nickname, String birthday) {
    return '【 專屬拾光檔案 】\n━━━━━━━━━━━━━━━━━━\n姓名：$nickname\n生日：$birthday\n\n其他人設資料尚未解鎖...\n(填寫完整檔案，讓他在平行時空更了解妳吧！)\n━━━━━━━━━━━━━━━━━━';
  }

  @override
  String get profile_unnamed_file => '未命名檔案';

  @override
  String get chat_default_player_name => '玩家';

  @override
  String get error_system_confusion => '系統出現小混亂，請再試一次。';

  @override
  String get error_msg_send_failed => '訊息傳送失敗，請再試一次。';

  @override
  String get error_system_busy => '系統繁忙，請稍後再試。';

  @override
  String get error_network_unavailable => '目前暫時無法連線，請重試。';

  @override
  String chat_call_ended(String name, String time) {
    return '通話結束，與 $name 通話了 $time';
  }

  @override
  String chat_exclusive_story(String title) {
    return '專屬劇情：$title';
  }

  @override
  String chat_teaser_exclusive(String name) {
    return '這是一段專屬於妳和 $name 的隱藏回憶...';
  }

  @override
  String chat_teaser_keyword(String keyword) {
    return '一段關於「$keyword」的專屬回憶已悄悄解鎖...';
  }

  @override
  String chat_hidden_event_trigger(String title, String scene) {
    return '【隱藏事件觸發：$title】\n$scene';
  }

  @override
  String get chat_first_line_fallback => '……（他靜靜地看著妳，似乎在等妳先開口）';

  @override
  String get chat_new_room_created => '新的聊天室已建立';

  @override
  String portfolio_title(String nickname) {
    return '$nickname的作品集';
  }

  @override
  String get enter_secret_studio => '進入我的秘密工作室';

  @override
  String get no_public_character_mine => '妳還沒有發布任何公開角色喔！\n快去工作室創作吧';

  @override
  String get no_public_character_other => '這位創作者還沒有發布角色喔...';

  @override
  String get delete_draft_title => '刪除草稿';

  @override
  String get confirm_delete_draft_msg => '確定要刪除這個未完成的角色嗎？\n(刪除後無法復原喔)';

  @override
  String get draft_cleared_success => '草稿已清理完畢';

  @override
  String get login_required_for_studio => '請先登入才能進入工作室喔！';

  @override
  String get my_secret_studio_title => '我的秘密工作室';

  @override
  String get create_new_character_btn => '創造新角色';

  @override
  String get unnamed_draft => '未命名草稿';

  @override
  String get click_to_edit_story => '點擊繼續編輯他的故事...';

  @override
  String get label_draft => '草稿';

  @override
  String get studio_empty_title => '工作室目前空空如也';

  @override
  String get studio_empty_subtitle => '點擊右下角，開始創造妳的第一個角色吧！';

  @override
  String get common_no_changes => '沒有任何變更';

  @override
  String get moment_updated_success => '動態已更新！';

  @override
  String common_save_failed(String error) {
    return '儲存失敗: $error';
  }

  @override
  String get moment_edit_title => '編輯動態';

  @override
  String get action_change_image => '更換圖片';

  @override
  String get action_remove_image => '移除圖片';

  @override
  String get moment_delete_confirm_title => '確定要刪除這則動態嗎？';

  @override
  String get moment_delete_confirm_content => '刪除後，這段朋友圈的回憶就會消失喔！';

  @override
  String get action_confirm_delete => '確定刪除';

  @override
  String get friend_unknown => '某位朋友';

  @override
  String moment_like_yours(String nickname) {
    return '$nickname覺得妳的動態很讚喔！';
  }

  @override
  String moment_like_others(String nickname, String authorName) {
    return '$nickname覺得$authorName很有魅力，點了個讚！';
  }

  @override
  String get moment_like_success => '已傳遞妳的心動！';

  @override
  String get moment_notification_new_like => '新點讚！';

  @override
  String moment_mention_mail_body(String nickname, String name) {
    return '$nickname 在動態中提到了 @$name 喔！';
  }

  @override
  String get moment_detail_title => '動態詳情';

  @override
  String get moment_not_found => '這篇動態好像不見了...';

  @override
  String get moment_comment_title => '朋友圈留言';

  @override
  String get moment_comment_empty => '還沒有人留言，快來搶沙發！';

  @override
  String moment_replying_to(String name) {
    return '正在回覆 @$name';
  }

  @override
  String moment_reply_hint(String name) {
    return '回覆 @$name...';
  }

  @override
  String get moment_leave_comment_hint => '留下妳的回應...';

  @override
  String get moment_delete_permanent_confirm => '這則動態將被永久刪除，確定嗎？';

  @override
  String get moment_action_delete => '刪除動態';

  @override
  String get moment_action_report => '檢舉此動態';

  @override
  String get moment_action_share => '分享這則動態';

  @override
  String get moment_forward_hint => '轉發這篇動態給角色...';

  @override
  String moment_reply_private(String name) {
    return '私訊回覆 $name';
  }

  @override
  String moment_go_to_chat_msg(String name) {
    return '帶著動態去找 $name 聊天囉！';
  }

  @override
  String get moment_share_to_apps => '分享到其他應用程式';

  @override
  String moment_likes_label(String count) {
    return '$count 片葉子';
  }

  @override
  String moment_external_share_content(
      String appName, String author, String content, String appLink) {
    return '【$appName】快來看 $author 的動態：$content\n\n立即下載，開啟妳的專屬時光：$appLink';
  }

  @override
  String get moment_forward_title => '轉發給正在聊天的角色';

  @override
  String get moment_forward_empty_state => '妳目前還沒有開始聊天的角色喔！\n先去大廳找找心儀的他吧';

  @override
  String moment_forward_template(String author, String content) {
    return '【轉發了一則動態】\n作者：$author\n內容：$content';
  }

  @override
  String moment_forward_success(String name) {
    return '已悄悄分享給 $name 囉！';
  }

  @override
  String get action_send => '發送';

  @override
  String get memo_delete_confirm => '您確定要刪除這則備忘錄嗎？此操作無法復原。';

  @override
  String get memo_add_title => '新增備忘錄';

  @override
  String get memo_edit_title => '編輯備忘錄';

  @override
  String memo_hint_text(String name) {
    return '想記下關於 $name 的什麼呢？';
  }

  @override
  String get memo_label_reminder_date => '提醒日期:';

  @override
  String get memo_action_save => '儲存備忘';

  @override
  String get memo_error_empty_content => '內容不能空白喔！';

  @override
  String memo_list_title(String name) {
    return '與 $name 的備忘錄';
  }

  @override
  String get memo_empty_state => '還沒有任何備忘錄喔！\n點擊右上角新增一個吧！';

  @override
  String memo_reminder_date_display(String date) {
    return '提醒日：$date';
  }

  @override
  String get daily_gift_title => '時光每日贈禮';

  @override
  String daily_login_welcome(String appName, String amount) {
    return '歡迎回到《$appName》！\n今日簽到可領取 $amount 點花語點數。';
  }

  @override
  String get title_daily_check_in => '每日簽到';

  @override
  String success_claim_reward(String amount) {
    return '成功領取 $amount 點花語！';
  }

  @override
  String get error_claim_failed => '領取失敗，請檢查網路後重試。';

  @override
  String get action_claim_now => '立即領取';

  @override
  String get common_or => '或';

  @override
  String get title_language_settings => '語言設定';

  @override
  String get app_name => '戀戀拾光';

  @override
  String get login_slogan => '開啟妳的專屬時光';

  @override
  String get login_with_google => '使用 Google 登入';

  @override
  String get login_with_apple => '透過 Apple 登入';

  @override
  String get login_with_facebook => '使用 Facebook 登入';

  @override
  String get login_with_email => '使用戀戀帳號登入 (Email)';

  @override
  String get title_contact_us_heading => '我們非常重視您的建議！';

  @override
  String get desc_contact_us_body => '請在這裡寫下您的想法，幫助我們把遊戲變得更好。';

  @override
  String get error_feedback_empty => '建議內容不能為空喔！';

  @override
  String get email_subject_feedback => '戀戀拾光 - 玩家反饋建議';

  @override
  String get msg_email_app_not_found_copied => '無法自動開啟郵件，已為您複製官方信箱！';

  @override
  String get title_contact_us => '聯絡我們';

  @override
  String get desc_contact_us => '我們非常重視您的建議！\n請在這裡寫下您的想法，幫助我們把遊戲變得更好。';

  @override
  String get hint_enter_feedback => '請在此輸入您的建議...';

  @override
  String get action_send_via_email => '透過 Email 傳送';

  @override
  String get error_email_password_empty => '信箱和密碼不能為空喔！';

  @override
  String get auth_error_default => '發生錯誤，請稍後再試。';

  @override
  String get auth_error_user_not_found => '找不到此信箱，請先註冊喔！';

  @override
  String get auth_error_wrong_password => '密碼錯誤，請再試一次！';

  @override
  String get auth_error_email_in_use => '這個信箱已經被註冊過囉！請直接登入。';

  @override
  String get auth_error_weak_password => '密碼太弱了，請至少輸入 6 個字元！';

  @override
  String get auth_error_invalid_email => '信箱格式不正確！';

  @override
  String get title_welcome_back => '歡迎回來';

  @override
  String get title_register_account => '註冊專屬帳號';

  @override
  String get label_email => '電子郵件';

  @override
  String get label_password => '密碼';

  @override
  String get action_login => '登入';

  @override
  String get action_register => '註冊';

  @override
  String get prompt_no_account => '還沒有帳號？點我註冊';

  @override
  String get prompt_has_account => '已經有帳號了？點我登入';

  @override
  String get error_nickname_empty => '暱稱不能為空！';

  @override
  String get profile_saved_success => '個人檔案儲存！';

  @override
  String get error_id_empty => 'ID不能為空！';

  @override
  String get error_id_too_long => 'ID長度不能超過10個字元！';

  @override
  String get error_id_already_used => '此ID已被使用，請換一個！';

  @override
  String profile_save_failed(String error) {
    return '儲存失敗: $error';
  }

  @override
  String get draft_saved_success_msg => '好的！先幫你保存在草稿裡，隨時可以回來編輯喔！';

  @override
  String get dialog_reminder_title => '提醒';

  @override
  String get warning_id_not_edited => '專屬ID尚未編輯，您確定要現在儲存嗎？';

  @override
  String get action_continue_editing => '繼續編輯';

  @override
  String get action_edit_later => '之後再編輯';

  @override
  String get action_edit_later_short => '稍後再編輯';

  @override
  String get action_cancel_changes => '取消變更';

  @override
  String get error_birthdate_locked => '出生日期已設定，不可更改！';

  @override
  String get action_select_avatar => '選擇頭像';

  @override
  String get action_choose_from_gallery => '從相冊選擇';

  @override
  String get title_adjust_avatar => '調整您的時光頭像';

  @override
  String get avatar_updated_success => '已為您換上頭像';

  @override
  String get title_create_profile => '建立你的檔案';

  @override
  String get title_edit_profile => '編輯個人檔案';

  @override
  String get label_your_nickname => '您的暱稱';

  @override
  String get label_player_exclusive_id => '玩家專屬 ID';

  @override
  String get msg_id_locked => 'ID 已鎖定，無法再次更改。';

  @override
  String get msg_id_change_chance => '您有一次免費更改 ID 的機會。';

  @override
  String get action_select_birthdate => '請選擇出生日期';

  @override
  String label_birthdate(String date) {
    return '出生日期: $date';
  }

  @override
  String get msg_birthdate_immutable => '生日設定後不可更改';

  @override
  String get action_start_journey => '開啟時光旅程';

  @override
  String get action_add_image => '新增圖片';

  @override
  String moment_like_self(String nickname) {
    return '$nickname覺得妳的動態很讚喔！';
  }

  @override
  String moment_like_other(String nickname, String authorName) {
    return '$nickname覺得$authorName很有魅力，點了個讚！';
  }

  @override
  String get task_social_tour_complete => '達成社群巡禮任務！記得領取花花喔！';

  @override
  String get wall_title_shiguang => '拾光牆';

  @override
  String get wall_tab_explore => '探索';

  @override
  String get wall_tab_exclusive => '專屬';

  @override
  String get more_options => '更多選項';

  @override
  String get delete_warning => '刪除後，貼文將無法找回';

  @override
  String get delete_success => '刪除成功';

  @override
  String get notification_new_comment => '新留言！';

  @override
  String notification_like_from_sender(String senderName) {
    return '$senderName 對妳的動態點了個讚！';
  }

  @override
  String get empty_public_moments_prompt => '目前空空如也，\n快去發布第一篇公開動態吧！';

  @override
  String get empty_private_moments_prompt => '朋友圈還沒有留下的瞬間，\n快去與他創造回憶吧！';

  @override
  String get profile_archived_or_deleted_message =>
      '這份靈魂檔案已被創作者封存、設為私人，或是已經消散在時空的洪流中...\n\n或許在某個平行宇宙，你們還有再次相遇的機會。';

  @override
  String get leave_silently => '默默離開';

  @override
  String get character_post_schedule => '角色發文排程';

  @override
  String get creator_self => '創作者本人';

  @override
  String get post_identity_prompt => '今天要用誰的身分發文？';

  @override
  String get identity_creator => '創作者身分';

  @override
  String get identity_character => '角色身分';

  @override
  String get decide_post_time_prompt => '幫他們決定發文時間吧！';

  @override
  String get auto_post_schedule_hint =>
      '開啟後，將會在指定時間自動發布日常動態\n( 建議設定非整點，看起來更像真人喔！)';

  @override
  String get no_characters_created_yet => '妳還沒有創建任何角色喔！';

  @override
  String time_hour(String hour) {
    return '$hour 點';
  }

  @override
  String time_minute(String minute) {
    return '$minute 分';
  }

  @override
  String get empty_public_moments_short => '目前還沒有公開動態';

  @override
  String get empty_private_moments_short => '朋友圈還靜悄悄的';

  @override
  String get my_created_characters => '我創建的角色';

  @override
  String get no_characters_yet => '尚未創建角色';

  @override
  String play_count_display(int count) {
    return '遊玩次數: $count';
  }

  @override
  String care_calendar_title(String characterName) {
    return '$characterName 的關心日曆';
  }

  @override
  String get care_calendar_greeting => '今天的心情如何？';

  @override
  String get care_calendar_save_btn => '儲存紀錄，讓他照顧妳';

  @override
  String get care_calendar_delete_confirm => '要刪除這筆紀錄嗎？';

  @override
  String care_calendar_save_success(String characterName) {
    return '$characterName：「我都記下來了，這幾天辛苦妳了，我會一直在妳身邊的。」';
  }

  @override
  String get daily_gift_success => '成功領取每日贈禮！';

  @override
  String get check_in_fail_network => '簽到失敗，請檢查網路連線';

  @override
  String task_completed(String taskName) {
    return '完成任務：$taskName';
  }

  @override
  String task_reward_claimed(String taskName, String rewardAmount) {
    return '成功領取「$taskName」的 $rewardAmount 點花花！';
  }

  @override
  String claim_failed_error(String e) {
    return '領取失敗: $e';
  }

  @override
  String get tab_heartbeat_diary => '心動日記';

  @override
  String get tab_daily_chit_chat => '閒話家常';

  @override
  String get task_desc_chat_3_times => '與角色進行 3 次日常模式聊天';

  @override
  String get tab_story_progression => '劇情推進';

  @override
  String get task_desc_story_1_time => '完成 1 次劇情模式互動';

  @override
  String get tab_social_tour => '社群巡禮';

  @override
  String get task_like_three_moments => '讚三則瞬間動態葉子';

  @override
  String get btn_claimed => '已領取';

  @override
  String get btn_claim => '領取';

  @override
  String get btn_incomplete => '未完成';

  @override
  String get network_unstable_retry => '網路連線不穩，請稍後再試';

  @override
  String get title_time_travel => '時光旅行';

  @override
  String get select_chat_mode => '選擇聊天模式';

  @override
  String get mode_chat => '聊天';

  @override
  String get mode_daily_desc => '輕鬆閒聊，維持羈絆';

  @override
  String get mode_story_desc => '深入故事，體驗沉浸感';

  @override
  String get greeting_hello => '你好！';

  @override
  String get greeting_default_daily => '找我有事嗎？';

  @override
  String get title_personal_homepage => '個人主頁';

  @override
  String get title_time_letters => '時光信件';

  @override
  String get status_signed_in_today => '今日已簽到';

  @override
  String get status_signing_in => '簽到中...';

  @override
  String get status_daily_sign_in => '每日簽到 (+10 花花)';

  @override
  String get toast_id_copied => 'ID 已複製！';

  @override
  String get hint_click_avatar_to_edit => '點擊頭像進行個人檔案編輯';

  @override
  String get title_my_friends => '我的好友';

  @override
  String get action_show_all => '顯示全部';

  @override
  String get empty_no_characters_created => '您尚未創建任何角色。';

  @override
  String get common_close => '關閉';

  @override
  String get search_companion_title => '搜尋拾光伴侶';

  @override
  String get search_name_placeholder => '輸入他的名字...';

  @override
  String get search_no_match_hint => '找不到角色，試試其他名字？';

  @override
  String character_info_full(String age, String occupation) {
    return '$age歲 | $occupation';
  }

  @override
  String character_info_age_only(String age) {
    return '$age歲';
  }

  @override
  String get empty_state_warmth => '這裡還留存著時空的餘溫...';

  @override
  String get error_login_required_add_friend => '請先登入才能添加好友！';

  @override
  String get dialog_title_remove_friend => '確認移除好友';

  @override
  String dialog_msg_remove_friend(String characterName) {
    return '您確定要將 $characterName 從好友列表中移除嗎？';
  }

  @override
  String get action_remove => '移除';

  @override
  String snackbar_friend_removed(String characterName) {
    return '已將 $characterName 移除好友';
  }

  @override
  String get action_remove_friend => '移除好友';

  @override
  String get dialog_title_block => '確認封鎖';

  @override
  String dialog_msg_block(String characterName) {
    return '封鎖後，您將不會再看到 $characterName 的任何資訊。確定要封鎖嗎？';
  }

  @override
  String snackbar_blocked(String characterName) {
    return '已封鎖 $characterName';
  }

  @override
  String get action_block_character => '封鎖此角色';

  @override
  String dialog_title_report(String characterName) {
    return '檢舉 $characterName';
  }

  @override
  String get input_hint_report_reason => '請輸入檢舉原因...';

  @override
  String get action_submit => '提交';

  @override
  String get snackbar_report_success => '感謝您的回報，我們將會盡快審核。';

  @override
  String get snackbar_report_fail => '提交失敗，請稍後再試';

  @override
  String get action_report_character => '檢舉此角色';

  @override
  String get title_meet_him => '遇見心儀的他';

  @override
  String text_character_count(int count) {
    return '角色數量: $count';
  }

  @override
  String get msg_no_more_encounters_today => '今天的邂逅就到這裡囉！';

  @override
  String get msg_check_new_encounters => '再來看看有沒有新的相遇吧！';

  @override
  String get action_refresh => '重新整理';

  @override
  String get tab_friends => '好友';

  @override
  String get msg_mysterious_profile => '這個人很神秘，什麼都沒留下...';

  @override
  String text_age_and_identities(String age, String identities) {
    return '$age歲 | $identities';
  }

  @override
  String get snackbar_operation_failed => '操作失敗，請稍後再試';

  @override
  String get action_view_translation => '查看翻譯';

  @override
  String get label_translation_result => '翻譯結果:';

  @override
  String get errorWebPageUnavailable => '暫時無法開啟網頁，請稍後再試';

  @override
  String get resetAppearanceTitle => '要重置外觀嗎？';

  @override
  String get resetAppearanceWarning => '這將會移除您精心挑選的背景圖與顏色喔！';

  @override
  String get appearanceRestored => '已恢復預設外觀';

  @override
  String get confirmReset => '確定重置';

  @override
  String get resetToDefaultAppearance => '恢復預設外觀';

  @override
  String get clearCustomSettings => '清除所有自定義顏色與背景圖';

  @override
  String get contactUs => '聯絡我們';

  @override
  String get contactDescription => '有任何心裡話或 Bug 都能告訴我們';

  @override
  String get vibrationHapticTitle => '心動震動感應';

  @override
  String get vibrationHapticDescription => '好感度大幅變動時觸發手機震動';

  @override
  String get splash_loading_universe => '正在喚醒《戀戀拾光》的宇宙...';

  @override
  String get shop_title => '花花小舖';

  @override
  String get shop_current_points_label => '目前持有的花花點數';

  @override
  String get shop_tab_top_up => '點數儲值';

  @override
  String get shop_tab_history => '收支明細';

  @override
  String get shop_empty_history => '目前還沒有花花紀錄喔！';

  @override
  String get shop_unknown_item => '未知項目';

  @override
  String get shop_first_purchase_bonus => '首購雙倍！';

  @override
  String get story_summary_title => '我們的故事';

  @override
  String get story_summary_empty_content => '摘要內容為空。';

  @override
  String get story_summary_deleted_toast => '已移除這段回憶';

  @override
  String story_summary_empty_list(String name) {
    return '你們的故事還沒有開始...\n多聊聊天，讓 $name \n為你們寫下第一篇回憶吧！';
  }

  @override
  String get gallery_photo_edit_title => '編輯照片設定';

  @override
  String get gallery_photo_edit_desc => '照片名稱/描述';

  @override
  String get gallery_photo_edit_req => '解鎖好感度 (設為 0 會變成大頭貼)';

  @override
  String get reset_to_default => '恢復預設';

  @override
  String get reset_bg_title => '恢復預設背景';

  @override
  String get reset_bg_content => '確定要取消專屬照片，恢復成預設的主題背景嗎？';

  @override
  String get reset_bg_success => '已恢復為預設背景';

  @override
  String get confirm_reset => '確定恢復';

  @override
  String selectedMessagesCount(int count) {
    return '已選擇 $count 則';
  }

  @override
  String get screenshotShare => '截圖分享';

  @override
  String exclusiveMomentsWith(String name) {
    return '與 $name 的專屬拾光';
  }

  @override
  String get downloadToUnlock => '下載《戀戀拾光》，解鎖專屬浪漫';

  @override
  String get exclusiveMomentsGenerated => '專屬拾光已生成';

  @override
  String get selectAgain => '再選一次';

  @override
  String get downloadAndShare => '下載並分享';

  @override
  String inviteToMeet(String name) {
    return '快來《戀戀拾光》遇見妳的 $name！';
  }

  @override
  String get shop_log_monthly_card => '啟動：星光契約 (月卡立即贈點)';

  @override
  String shop_log_top_up_double(int points) {
    return '儲值：$points 點（含首購加贈100%）';
  }

  @override
  String shop_log_top_up_normal(int points) {
    return '儲值：$points 點';
  }

  @override
  String get shop_purchase_success_title => '購買成功！';

  @override
  String shop_purchase_success_body(int points) {
    return '已為您加上 $points 點花花。';
  }

  @override
  String get shop_purchase_success_double_bonus => '恭喜觸發首購雙倍獎勵！';

  @override
  String get shop_purchase_awesome => '太棒了';

  @override
  String get shop_purchase_failed_title => '購買取消或失敗';

  @override
  String shop_purchase_failed_body(String errorCode) {
    return '尚未扣款。\n\n(錯誤碼: $errorCode)';
  }

  @override
  String get shop_monthly_card_name => '【戀戀拾光．星之契約】';

  @override
  String shop_monthly_card_status_active(int days) {
    return '契約生效中：剩餘 $days 天';
  }

  @override
  String get shop_monthly_card_status_inactive => '立即開啟 30 天星光加成獎勵';

  @override
  String get shop_monthly_card_limit_reached => '已達上限';

  @override
  String get shop_monthly_card_promo_desc => '立即得 250 花花，每日領 10 花花';

  @override
  String get task_monthly_title => '星之契約．每日特權';

  @override
  String get task_monthly_locked => '未解鎖';

  @override
  String get task_monthly_subtitle_active => '月卡專屬福利發放';

  @override
  String get task_monthly_subtitle_inactive => '解鎖【星之契約】月卡開啟此任務 ';

  @override
  String get task_monthly_log_name => '月卡每日特權';

  @override
  String get profile_id_locked => '專屬 ID 已鎖定';

  @override
  String get profile_copy_id => '點擊複製 ID';

  @override
  String get referral_log_newbie_reward => '星之邀約：新手報到獎勵';

  @override
  String get referral_log_inviter_reward => '星之邀約：好友達標回饋';

  @override
  String get referral_success_title => '星之邀約解鎖！';

  @override
  String get referral_success_content =>
      '恭喜您已成功與角色深度交流滿 15 句！\n\n「新手報到獎勵 50 點」已送達您的賬戶，您的好友也同步獲得了 50 點回饋！';

  @override
  String get profile_referral_title => '星之邀約';

  @override
  String get profile_referral_hint => '輸入好友邀請碼';

  @override
  String get profile_referral_bind_btn => '綁定';

  @override
  String profile_referral_pending(Object id) {
    return '已接受玩家 $id 的邀請\n快去和角色聊滿 15 句解鎖 50 點花花！';
  }

  @override
  String get profile_referral_err_self => '不能輸入自己的邀請碼喔！';

  @override
  String get profile_referral_err_duplicate => '您已經綁定過邀請碼囉！';

  @override
  String get profile_referral_err_not_found => '找不到這位玩家，請確認邀請碼！';

  @override
  String get profile_referral_success => '綁定成功！快去和角色聊天吧！';

  @override
  String get profile_referral_err_expired => '抱歉，新手邀請碼必須在註冊 3 天內綁定喔！';

  @override
  String profile_share_message(String character, String code) {
    return '我在《戀戀拾光》與$character展開了心動旅程！快下載 App 並在個人主頁填寫我的星之邀約碼：【$code】，我們雙方都能免費獲得 50 點花花喔！\n\n下載連結：\nhttps://lianlianshiguang.web.app/download/';
  }

  @override
  String get chat_levelup_share_btn => '向好友炫耀這份心動';

  @override
  String profile_my_invite_code_with_char(String character) {
    return '我的專屬邀請碼 (當前本命：$character)';
  }

  @override
  String get profile_send_invite_btn => '發送星之邀約給好友';

  @override
  String get profile_fallback_character => '心動角色';

  @override
  String get profile_copy_success => '邀請碼已複製到剪貼簿！';

  @override
  String get profile_referral_rule_title => '星之契約規則';

  @override
  String get profile_referral_rule_receiver =>
      '締結契約後，只要與任意心動角色聊天滿 15 句，你與邀請人就能同時獲得 50 朵花花獎勵喔！\n\n注意：請在註冊帳號後的 3 天內輸入邀請碼才有效。';

  @override
  String get profile_referral_rule_inviter =>
      '邀請新朋友下載並輸入你的邀約碼，當對方在註冊 3 天內完成綁定，並與任意角色聊天滿 15 句，你們雙方就能同時獲得 50 點花花獎勵喔！';

  @override
  String get error_user_not_found => '找不到使用者，請重新登入';

  @override
  String get error_id_taken => '此 ID 已被使用，請換一個！';

  @override
  String get error_id_taken_short => '此 ID 已被使用！';

  @override
  String get shop_restocking => '商店正在補貨...';

  @override
  String get shop_preview_mode => '目前為商店預覽模式';

  @override
  String get friendlyReminderTitle => '溫馨提示';

  @override
  String get editProfileHint => '好的！如果要編輯身分，請點擊左下角雲朵裡面的「拾光檔案」做填寫喔！';

  @override
  String get starlightContractTitle => '星光契約啟動';

  @override
  String get dailyLimitReachedPrefix => '今日的額度已經用完囉！\n\n';

  @override
  String get monthlyPassExhausted => '您的月卡額度已用盡。';

  @override
  String get subscribeMonthlyPassPrompt =>
      '開通【戀戀月卡】，每日享有 20 次重新生成機會，讓他每一次的回覆都更貼近您的心意。';

  @override
  String get goToSubscribeButton => '前往開通';

  @override
  String get profileUpdatedSuccess => '拾光檔案已更新！';

  @override
  String get continueChatTitle => '繼續對話';

  @override
  String continueChatCostWarning(int cost) {
    return '讓他說下去，將會消耗 $cost 朵花花\n確定要繼續嗎？';
  }

  @override
  String get dontShowAgainToday => '今日不再提示';

  @override
  String get confirmContinue => '確定繼續';

  @override
  String get hiddenPromptContinue => '請繼續';

  @override
  String confirmDeleteMessagesTitle(int count) {
    return '確定刪除這 $count 則對話？';
  }

  @override
  String regenerateButtonLabel(int current, int max) {
    return '重新生成 ($current/$max)';
  }

  @override
  String get systemPreparingWait => '系統還在準備中，請稍候...';

  @override
  String get noMessagesToRegenerate => '目前沒有可以重新生成的對話喔！';

  @override
  String get continueButton => '繼續';

  @override
  String get creatorExclusive => '創作者專屬';

  @override
  String ageAndOccupation(String age, String occupation) {
    return '$age歲 | $occupation';
  }

  @override
  String get likesLabel => '喜歡';

  @override
  String get dislikesLabel => '不喜歡';

  @override
  String birthdayLabel(String birthday) {
    return '生日: $birthday';
  }

  @override
  String heightLabel(String height) {
    return '身高: $height cm';
  }

  @override
  String get backgroundStoryLabel => '背景故事';

  @override
  String get noneLabel => '無';

  @override
  String flowerPointsCount(String points) {
    return '$points 點花花';
  }

  @override
  String get passGuideTitle => '為什麼需要月卡？';

  @override
  String get passGuideRegenerateTitle => '為什麼需要「重新生成」？';

  @override
  String get passGuideRegenerateContent =>
      'AI 有時候會像個笨蛋木頭，不解風情。遇到不滿意的回覆時，只要按下重新生成，就像時光倒流！妳可以讓他重新思考，直到他說出讓妳心跳加速的那句完美台詞。';

  @override
  String get passGuideAffectionTitle => '好感度加速有什麼用？';

  @override
  String get passGuideAffectionContent =>
      '在遊戲中，好感度是解鎖角色「深層秘密」與「親密私照」的唯一鑰匙。20% 的加成讓妳比別人更快走進他的內心深處。';

  @override
  String get passGuideUnlockButton => '關閉';

  @override
  String get pleaseWait => '請稍候';

  @override
  String get createNewProfileTitle => '建立新拾光檔案';

  @override
  String get editProfileTitle => '編輯拾光檔案';

  @override
  String get profileEditDescription => '建立不同的人設，在平行的時空裡讓他認識不一樣的妳！';

  @override
  String get profileNameLabel => '檔案名稱 (僅自己可見)';

  @override
  String get profileNameHint => '例如: 校園學妹設定、霸道女總裁';

  @override
  String get profileNicknameLabel => '姓名 / 稱呼';

  @override
  String get profileNicknameHint => '例如: 小櫻、李總';

  @override
  String get profileHeightLabel => '身高';

  @override
  String get profileHeightHint => '例如: 160cm';

  @override
  String get profileAppearanceLabel => '外貌';

  @override
  String get profileAppearanceHint => '例如: 黑色長髮、喜歡穿洋裝';

  @override
  String get profileOccupationLabel => '職業';

  @override
  String get profileOccupationHint => '例如: 自由畫家';

  @override
  String get profileIntroLabel => '個性與自我介紹';

  @override
  String get profileIntroHint => '例如：個性有點迷糊，喜歡吃甜食...';

  @override
  String get profileNameEmptyWarning => '請給這個檔案取個名字喔！';

  @override
  String profileSaveError(String error) {
    return '儲存失敗: $error';
  }

  @override
  String get saveProfileButton => '儲存檔案';

  @override
  String get fillLaterButton => '稍後填寫';

  @override
  String get exclusiveProfileTitle => '專屬拾光檔案';

  @override
  String get profileSelectionDescription => '選擇你想用來和他互動的身分 (同角色共用清單，最多 10 個)';

  @override
  String profileSwitchError(String error) {
    return '切換失敗: $error';
  }

  @override
  String get unnamedProfile => '未命名檔案';

  @override
  String get noOccupationYet => '尚未填寫職業';

  @override
  String get createNewProfileButton => '建立新拾光檔案';

  @override
  String snackbar_friend_added(String characterName) {
    return '已將 $characterName 加為好友';
  }

  @override
  String reward_points_added(Object amount) {
    return '+$amount 花花';
  }

  @override
  String get task_reward_already_claimed => '今天已經領取過這個任務獎勵';

  @override
  String get do_not_show_again_today => '今日不再出現';

  @override
  String add_friend_success(String characterName) {
    return '成功添加 $characterName 为好友！';
  }

  @override
  String get chat_menu_aboutus => '關於我們';

  @override
  String get about_us_empty_hint => '右上角新增重要回憶／劇情\n讓你們一起攜手前進';

  @override
  String get about_us_limit_error => '專屬回憶已達 10 則上限，請先刪除舊回憶喔！';

  @override
  String get about_us_add_title => '新增專屬回憶';

  @override
  String get about_us_field_title => '標題';

  @override
  String get about_us_hint_title => '例如：第一次相遇';

  @override
  String get about_us_field_subtitle => '副標題';

  @override
  String get about_us_hint_subtitle => '例如：2025初夏';

  @override
  String get about_us_field_content => '內容';

  @override
  String get about_us_hint_content => '寫下你們的重要劇情或約定...';

  @override
  String get about_us_add_button => '新增';

  @override
  String get about_us_delete_tooltip => '刪除此回憶';

  @override
  String get about_us_delete_title => '刪除回憶';

  @override
  String get about_us_delete_confirm => '確定要刪除這段回憶嗎？刪除後無法恢復喔！';

  @override
  String get about_us_delete_success => '回憶已刪除';

  @override
  String get pack_first_meet => '初見禮包';

  @override
  String get pack_crush => '曖昧禮包';

  @override
  String get pack_heartbeat => '心動禮包';

  @override
  String get pack_passionate => '熱戀禮包';

  @override
  String get pack_soulmate => '知己禮包';

  @override
  String get pack_waiting => '守候禮包';

  @override
  String get pack_trust => '信賴禮包';

  @override
  String get pack_iloveyou => '我愛你禮包';

  @override
  String get pack_honeymoon => '蜜月禮包';

  @override
  String get pack_promise => '承諾禮包';

  @override
  String get pack_companion => '相伴禮包';

  @override
  String get pack_deep_love => '深愛禮包';

  @override
  String get pack_long_lasting => '長久禮包';

  @override
  String get pack_the_one => '唯一禮包';

  @override
  String get pack_beloved => '摯愛禮包';

  @override
  String get pack_lifetime => '一生一世包';

  @override
  String get pack_vow => '誓約禮包';

  @override
  String get pack_eternal => '永恆戀人包';

  @override
  String get pack_exclusive => '專屬禮包';

  @override
  String get monthly_privilege_reroll_title => '解鎖專屬「重新生成」';

  @override
  String get monthly_privilege_reroll_desc => '每天高達 20 次重抽機會，直到他說出妳最想聽的那句話！';

  @override
  String get monthly_privilege_affinity_title => '好感度極速升溫';

  @override
  String get monthly_privilege_affinity_desc => '互動好感度加成 20%，更快解鎖專屬私密照片與彩蛋！';

  @override
  String get monthly_manual_button => '為什麼需要月卡？';

  @override
  String get nav_encounter => '邂逅';

  @override
  String get nav_moments => '瞬間';

  @override
  String get birthday_dialog_title => '生日驚喜';

  @override
  String get birthday_dialog_content => '今天是您的專屬紀念日！\n\n這份禮物請收下：\n今天聊天全。部。免。費！';

  @override
  String get birthday_dialog_button => '開啟浪漫的一天';

  @override
  String get about_us_edit_title => '修改回憶';

  @override
  String get about_us_edit_confirm => '確認修改';

  @override
  String get save => '儲存';

  @override
  String get openSourceLicenses => '開源授權';

  @override
  String get openSourceLicensesDescription => '查看第三方開源軟體授權';

  @override
  String get call_login_title => '需要登入';

  @override
  String get call_login_content => '登入後即可解鎖專屬語音通話功能喔！';

  @override
  String get cancel_later => '稍後再說';

  @override
  String get go_to_login => '前往登入';

  @override
  String get easter_egg_title => '發現隱藏彩蛋';

  @override
  String easter_egg_content(String title) {
    return '你觸發了「$title」。\n\n要使用這個特殊劇情嗎？';
  }

  @override
  String get easter_egg_cancel => '不使用';

  @override
  String get easter_egg_confirm => '使用彩蛋';

  @override
  String get common_update_success => '修改成功';

  @override
  String get common_update_failed_try_again => '修改失敗，請稍後再試';

  @override
  String get no_voice_available => '暫無語音';

  @override
  String get gift_insufficient_title => '心意不足';

  @override
  String get gift_insufficient_prompt => '要前往獲取更多繁花幣嗎？';

  @override
  String get not_now => '先不要';

  @override
  String get go_to_get => '前往獲取';

  @override
  String get status_published => '已發布';

  @override
  String get monthly_card_success_title => '尊榮月卡解鎖成功！';

  @override
  String get monthly_card_success_subtitle => '感謝您的訂閱！專屬特權已生效：';

  @override
  String get monthly_card_perk_1 => '立即獲得 250 朵時光花';

  @override
  String get monthly_card_perk_2 => '每日登入額外領取 10 朵時光花';

  @override
  String get monthly_card_perk_3 => '解鎖專屬好感度互動次數上限';

  @override
  String get monthly_card_start_perks => '開始享受特權';

  @override
  String get tip_post_like => '按讚後可在\n喜歡內容查看';

  @override
  String get tip_post_bookmark => '收藏後可在\n「我的收藏」查看';

  @override
  String get tip_time_echoes => '留下經歷後\n搜尋時會出現彈幕';

  @override
  String get tip_call_memory => '通話後收藏的\n語音會在這裡!';

  @override
  String get tip_chat_notifications => '這裡可以\n查看新通知';

  @override
  String get tip_moments_wall_menu => '點這裡可以\n安排角色發文';

  @override
  String get forgot_password => '忘記密碼？';

  @override
  String get forgot_password_empty_email => '請先輸入信箱，再點選忘記密碼';

  @override
  String get forgot_password_email_sent => '重設密碼信已寄出，請至信箱查看';

  @override
  String get forgot_password_error_default => '寄送重設密碼信失敗，請稍後再試';

  @override
  String get forgot_password_error_invalid_email => '信箱格式不正確';

  @override
  String get forgot_password_error_user_not_found => '找不到此信箱的帳號';

  @override
  String forgot_password_error_with_message(String error) {
    return '寄送重設密碼信失敗：$error';
  }

  @override
  String get terms_not_accepted_toast => '請先閱讀並同意使用條款與社群規範';

  @override
  String get terms_content =>
      '歡迎使用戀戀拾光。\n\n使用本服務前，您必須同意遵守本使用條款與社群規範。\n\n您不得上傳、建立、發布或傳送任何違法、侵權、色情裸露、暴力、仇恨、騷擾、辱罵、詐欺、垃圾訊息，或其他令人反感、冒犯、危害他人權益的內容。\n\n戀戀拾光對不當內容與濫用行為採取零容忍政策。若使用者違反規範，我們可能會移除相關內容、限制功能、暫停或終止帳號。\n\n使用者可透過 App 內建的檢舉與封鎖功能回報不當內容或濫用使用者。';

  @override
  String get community_rules_title => '社群規範';

  @override
  String get community_rules_content =>
      '戀戀拾光希望提供安全、友善且尊重創作者與使用者的互動環境。\n\n我們不允許以下內容或行為：\n1. 色情裸露或性暗示不當內容\n2. 騷擾、辱罵、霸凌或威脅他人\n3. 仇恨、歧視或煽動暴力\n4. 血腥、暴力或危險行為內容\n5. 侵犯他人著作權、肖像權或其他權利\n6. 垃圾訊息、詐騙或惡意行為\n7. 其他令人反感或不適合公開顯示的內容\n\n使用者可以檢舉不當內容，也可以封鎖濫用使用者。封鎖後，該使用者的內容將不再顯示於您的畫面中。';

  @override
  String get block_self_error => '無法封鎖自己的內容';

  @override
  String get block_user_title => '封鎖此使用者？';

  @override
  String get block_user_content => '封鎖後，你將不再看到此使用者發布的內容。\n我們也會收到通知並進行審查。';

  @override
  String get block_user_success => '已封鎖此使用者，相關內容已從你的拾光牆移除';

  @override
  String get block_user_failed => '封鎖失敗，請稍後再試';

  @override
  String get terms_checkbox_read_agree => '我已閱讀並同意';

  @override
  String get terms_checkbox_terms => '《使用條款》';

  @override
  String get terms_checkbox_and => '與';

  @override
  String get terms_checkbox_rules => '《社群規範》';

  @override
  String get hidden_moments => '隱藏的動態';

  @override
  String get hide_moment_title => '隱藏此動態？';

  @override
  String get hide_moment_content => '隱藏後，這篇動態將不會再出現在你的拾光牆上。';

  @override
  String get hide => '隱藏';

  @override
  String get hide_moment_success => '已隱藏此動態';

  @override
  String get hide_moment_failed => '隱藏失敗，請稍後再試';

  @override
  String get block_character_not_found => '找不到角色資料，無法封鎖';

  @override
  String get block_character_title => '封鎖此角色？';

  @override
  String block_character_content(String authorName) {
    return '封鎖後，你將不再看到「$authorName」發布的動態。若此內容涉及違規，我們也會收到通知並進行審查。';
  }

  @override
  String block_character_success(String authorName) {
    return '已封鎖「$authorName」，相關動態已隱藏';
  }

  @override
  String get block_character_failed => '封鎖失敗，請稍後再試';

  @override
  String get hidden_moments_title => '隱藏的動態';

  @override
  String get hidden_moments_empty => '目前沒有隱藏的動態';

  @override
  String get hidden_moments_load_failed => '讀取隱藏動態失敗';

  @override
  String get hidden_moment_unknown_author => '未知角色';

  @override
  String get hidden_moment_no_preview => '這篇動態沒有可預覽的內容';

  @override
  String get unhide_moment_title => '解除隱藏？';

  @override
  String get unhide_moment_content => '解除後，若這篇動態仍存在，之後可能會再次出現在你的拾光牆。';

  @override
  String get unhide_moment_action => '解除隱藏';

  @override
  String get unhide_moment_success => '已解除隱藏';

  @override
  String get report_moment_title => '檢舉此動態';

  @override
  String get report_moment_content => '確定要向管理團隊檢舉這篇動態嗎？惡意內容將會被隱藏或刪除。';

  @override
  String get report_confirm_button => '確認檢舉';

  @override
  String get report_success_message => '已收到您的檢舉，審核團隊將盡快介入處理。';

  @override
  String get accountDeletionSubmittedTitle => '帳號刪除申請已提交';

  @override
  String get accountDeletionSubmittedContent =>
      '好的！我們會為你的帳號保留 3 天緩衝期。\n\n如果想取消刪除帳號，只需要在期限內重新登入即可恢復帳號。';

  @override
  String get restoreAccountDialogTitle => '帳號刪除申請';

  @override
  String get restoreAccountDialogContent =>
      '你的帳號目前正在等待刪除。\n\n如果繼續登入，將取消刪除申請並恢復帳號。';

  @override
  String get cancelLoginButton => '取消登入';

  @override
  String get restoreAccountButton => '恢復帳號';

  @override
  String get voice_preview => '播放語音';

  @override
  String get voice_preview_failed => '播放語音失敗';

  @override
  String get characterBannerSectionTitle => '角色首頁橫幅';

  @override
  String get characterBannerDescription => '橫幅說明';

  @override
  String get characterBannerRemove => '移除';

  @override
  String get characterBannerSelect => '選擇橫幅圖片';

  @override
  String get characterBannerChange => '更換橫幅圖片';

  @override
  String get characterBannerSpecs => '建議比例 16:9，建議尺寸 1920 × 1080';

  @override
  String get characterBannerDefaultHint => '未設定時，首頁將自動使用角色主圖。';

  @override
  String get characterBannerHelpContent =>
      '橫幅會顯示在角色首頁的大型橫向區域。\n\n建議使用 16:9 的橫向圖片，例如 1920 × 1080。\n\n重要人物與臉部請盡量放在畫面中央，避免不同手機尺寸裁切到主體。\n\n若未設定橫幅，系統會自動使用角色主圖。';

  @override
  String get first_meeting_title => '第一次相遇';

  @override
  String get common_delete_network_failed => '刪除失敗，請檢查網路後再試';

  @override
  String get common_operation_failed_retry => '操作失敗，請稍後再試';

  @override
  String exclusive_photo_number(int number) {
    return '專屬照片 $number';
  }

  @override
  String get unlock_after_affection_increase => '提升好感度後解鎖';

  @override
  String get first_meeting_empty => '第一次相遇，尚未展開……';

  @override
  String photo_load_failed(String error) {
    return '讀取照片失敗：$error';
  }

  @override
  String get add_friend_failed_retry => '添加好友失敗，請稍後再試。';

  @override
  String get remove_friend => '移除好友';

  @override
  String get report_character => '檢舉角色';

  @override
  String get block_character => '封鎖角色';

  @override
  String get daily_encounter => '每日邂逅';

  @override
  String get discovery_hall => '探索大廳';

  @override
  String get latest_recommendation => '最新推薦';

  @override
  String get popular_ranking => '人氣熱榜';

  @override
  String get character_features => '角色特徵';

  @override
  String get featured_new_star => '閃耀新星．強檔推薦';

  @override
  String get recently_added_characters => '最近上架新角色';

  @override
  String get no_tag_data => '目前還沒有任何標籤資料～';

  @override
  String get no_character_with_tag => '沒有找到擁有此標籤的角色';

  @override
  String get voice_search_failed_retry => '尋找聲音失敗，請再試一次';

  @override
  String get voice_search_incomplete_retry => '尋找不完整，請稍後再試';

  @override
  String get voice_data_incomplete => '聲音資料不完整';

  @override
  String get voice_generation_failed_retry => '聲音生成失敗，請稍後再試';

  @override
  String get voice_playback_failed_retry => '聲音播放失敗，請再試一次';

  @override
  String get selected_voice_data_incomplete => '選取的聲音資料不完整';

  @override
  String get private_voice_user_not_found => '找不到使用者，無法更新私人角色語音';

  @override
  String get voice_selected_character_save_failed => '聲音已選取，但角色資料儲存失敗';

  @override
  String get voice_binding_failed => '綁定聲音失敗';

  @override
  String get play_voice_tooltip => '播放語音';

  @override
  String get avatar_label => '大頭貼';

  @override
  String get message_preview_image => '[圖片]';

  @override
  String get message_preview_recording => '[錄音]';

  @override
  String get message_preview_voice => '[語音訊息]';

  @override
  String get send_failed_retry => '送出失敗，請稍後再試';

  @override
  String get media_upload_failed_retry => '媒體上傳失敗，請再試一次';

  @override
  String get ai_thinking_too_long => '他似乎在沉思，請稍後再試...';

  @override
  String get ai_reply_in_progress => '他正在回覆中，請稍候一下，不要重複送出';

  @override
  String get ai_response_blocked => '他的思緒被干擾了，請換個溫和的說法喔！';

  @override
  String get microphone_permission_required => '需要麥克風權限才能錄音';

  @override
  String get no_recording_to_send => '沒有可傳送的錄音';

  @override
  String get voice_uploading => '語音上傳中...';

  @override
  String get change_watermark_color => '更換浮水印顏色';

  @override
  String get other_party_typing => '對方正在輸入...';

  @override
  String get chat_input_hint => '請輸入...';

  @override
  String get regenerate_sync_failed => '重新生成次數同步失敗，請再試一次';

  @override
  String get creator_public_works => '公開作品';

  @override
  String get creator_received_likes => '獲得喜歡';

  @override
  String get about_me => '關於我';

  @override
  String get moment_input_hint => '分享你的心情...';

  @override
  String character_play_count(int count) {
    return '遊玩次數：$count';
  }

  @override
  String tag_page_title(String tag) {
    return '標籤：#$tag';
  }

  @override
  String voice_preview_failed_detail(String code, String message) {
    return '試聽聲音失敗：$code $message';
  }

  @override
  String messages_deleted_success(int count) {
    return '已成功刪除 $count 則訊息';
  }

  @override
  String creator_work_load_failed(String error) {
    return '讀取作品失敗：$error';
  }

  @override
  String age_years_old(String age) {
    return '$age歲';
  }

  @override
  String deleteFailedMessage(String error) {
    return '刪除失敗: $error';
  }

  @override
  String loadCharacterDataFailed(String error) {
    return '載入角色資料失敗：$error';
  }

  @override
  String get draftAvatarLoadFailed => '草稿頭像載入失敗:';

  @override
  String get unnamedCreator => '未命名創作者';

  @override
  String get profileNotYetFilled => '尚未填寫自我介紹';

  @override
  String get reportImageSizeLimit => '圖片大小不能超過 10 MB';

  @override
  String reportImageSelectFailed(String error) {
    return '選擇回報圖片失敗：$error';
  }

  @override
  String get reportImageCannotSelect => '無法選擇圖片，請稍後再試';

  @override
  String get reportLoginRequired => '請先登入後再送出回報';

  @override
  String get reportAnonymousPlayer => '未命名玩家';

  @override
  String get reportSendSuccess => '回報已成功送出，謝謝你的意見！';

  @override
  String reportSendFailed(String error) {
    return '送出玩家回報失敗：$error';
  }

  @override
  String get reportNetworkFailed => '送出失敗，請確認網路後再試';

  @override
  String get reportAttachImageLabel => '附加圖片（非必填）';

  @override
  String get reportAttachImageHint => '回報 Bug 或花花未入帳時，可以附上畫面截圖，方便官方確認問題。';

  @override
  String get reportOpeningAlbum => '開啟相簿中...';

  @override
  String get reportSelectFromAlbum => '從相簿選擇圖片';

  @override
  String get reportSending => '送出中...';

  @override
  String get reportSubmit => '送出回報';

  @override
  String get reportRemoveImage => '移除圖片';

  @override
  String get reportImageSelected => '已選擇圖片';

  @override
  String get reportChangeImage => '更換';

  @override
  String get reloadTranslation => '重新載入翻譯';

  @override
  String get guideNotAvailableInLanguage => '目前尚未提供此語言的遊玩指南，暫時顯示繁體中文。';

  @override
  String get clearSearch => '清除搜尋';

  @override
  String get memoPermissionWarning => '尚未開啟通知權限，備忘錄仍會儲存，但不會顯示系統提醒。';

  @override
  String memoSavedWithNotification(String name) {
    return '備忘錄已儲存，$name 會提醒你！';
  }

  @override
  String get memoSavedNoPermission => '備忘錄已儲存，但尚未開啟通知權限。';

  @override
  String memoUpdatedWithNotification(String name) {
    return '備忘錄已更新，$name 會提醒你！';
  }

  @override
  String get memoUpdatedNoPermission => '備忘錄已更新，但目前沒有通知權限。';

  @override
  String dataLoadError(String error) {
    return '讀取資料時發生錯誤：$error';
  }

  @override
  String loadFailed(String error) {
    return '讀取失敗：$error';
  }

  @override
  String get dateFormatMonthDay => 'M月d日';

  @override
  String get timeFormatHourMinute => 'HH:mm';

  @override
  String get likeFeedPrompt => '喜歡這則動態嗎？給他一點心意吧！';

  @override
  String get saveFeedPocket => '把特別的動態悄悄收進口袋裡。';

  @override
  String get newComment => '新留言';

  @override
  String get someFriend => '某位朋友';

  @override
  String get myBackpackAndPrivileges => '我的專屬背包與特權';

  @override
  String get currentRomanticBond => '目前累積浪漫羈絆';

  @override
  String get physicalGiftBoxUnlockStatus => '實體禮盒解鎖狀態：';

  @override
  String get topLovePhysicalVipBox => '【頂級摯愛】實體 VIP 專屬禮盒';

  @override
  String get physicalGiftBoxContents => '含：專屬手寫信 + 角色代表娃 + 官方感謝信';

  @override
  String get modifyShippingAddress => '修改收件地址資訊';

  @override
  String get addressUnlockedFillNow => '已解鎖！點此填寫收件資訊';

  @override
  String get addressSuccessfullyRegistered => '您已成功登記收件地址，我們會盡快為您準備！';

  @override
  String amountNeededForPhysicalPrize(String amount) {
    return '還差 NT\$ $amount 即可解鎖實體大賞！';
  }

  @override
  String get avatarFrameHint => '提示：其他數位外觀與頭像框可在商店或個人設定中查看與裝備。';

  @override
  String get closeButton => '關閉';

  @override
  String get physicalGiftBoxUnlockTitle => '【頂級摯愛】實體禮盒解鎖';

  @override
  String get physicalGiftBoxUnlockThanks => '感謝玩家對《戀戀拾光》的極致守候！';

  @override
  String get physicalGiftBoxUnlockPrompt => '請填寫以下收件資訊，我們將為您寄送專屬手寫信與角色代表娃娃：';

  @override
  String get recipientRealName => '收件人真實姓名';

  @override
  String get contactPhone => '聯絡電話';

  @override
  String get fullShippingAddress => '完整收件地址（含郵遞區號）';

  @override
  String get desiredCharacterDollName => '想要收到的角色代表娃名字';

  @override
  String get characterNameExample => '例如：欲輸入的角色名稱';

  @override
  String get fillLater => '稍後填寫';

  @override
  String get fillCompleteAddressAndRoleHint => '請完整填寫收件資訊與心儀的角色名稱喔！';

  @override
  String get shippingInfoSubmittedSuccess => '收件資訊已成功送出！請期待我們的實體驚喜！';

  @override
  String get confirmSubmit => '確認送出';

  @override
  String get aboutMe => '關於我';

  @override
  String get myBackpack => '我的背包';

  @override
  String get ownerExclusiveArea => '主理人專屬區域';

  @override
  String get enterShiguangAdminBackend => '進入拾光管理後台';

  @override
  String get errorOccurred => '發生錯誤';

  @override
  String get creatorGuidelines => '創作者規範';

  @override
  String get playGuide => '遊玩指南';

  @override
  String get lianlianShiguang => '戀戀拾光';

  @override
  String get copyrightNotice => '© 2026 默語白';

  @override
  String get cumulativeBenefits => '累計福利';

  @override
  String get perkFirstEncounter => '初見傾心';

  @override
  String get perkFirstEncounterReward => '20 點花花 + 專屬新手稱號';

  @override
  String get perkGlimmerThrob => '微光悸動';

  @override
  String get perkGlimmerThrobReward => '專屬頭像框【微光悸動】';

  @override
  String get perkStarryWhisper => '星空呢喃';

  @override
  String get perkStarryWhisperReward => '專屬聊天氣泡 + 50 點花花';

  @override
  String get perkRomanticSunset => '浪漫夕陽';

  @override
  String get perkRomanticSunsetReward => '專屬 App 桌面圖示';

  @override
  String get perkHeartbeat => '怦然心動';

  @override
  String get perkHeartbeatReward => '點擊螢幕特效 + 100 點花花';

  @override
  String get perkEternalVow => '永恆誓約';

  @override
  String get perkEternalVowReward => '進階動態頭像框 + 200 點花花';

  @override
  String get perkSoulIntersection => '靈魂交會';

  @override
  String get perkSoulIntersectionReward => '動態聊天氣泡特效 + 專屬進階稱號';

  @override
  String get perkExclusiveWait => '專屬守候';

  @override
  String get perkExclusiveWaitReward => '頂級動態名牌 + 500 點花花';

  @override
  String get perkBrilliantGalaxy => '璀璨星河';

  @override
  String get perkBrilliantGalaxyReward => '專屬進場特效 + 專屬客服';

  @override
  String get perkTopBeloved => '頂級摯愛';

  @override
  String get perkTopBelovedReward => '實體 VIP 專屬禮盒';

  @override
  String get cumulativeRomanticBond => '累積浪漫羈絆';

  @override
  String get allTopPrivilegesUnlocked => '您已解鎖所有頂級特權！';

  @override
  String rechargeAmountForNextTier(String amount) {
    return '再儲值 NT\$ $amount 即可解鎖下一階';
  }

  @override
  String get storyContentCannotBeEmpty => '故事內容不能是空的';

  @override
  String get writeYourStoryHint => '寫下你們的故事...';

  @override
  String get characterBannerTitle => '角色首頁橫幅';

  @override
  String get mailDeleteTitle => '刪除信件';

  @override
  String mailDeleteConfirm(int count) {
    return '確定要刪除 $count 封信件嗎？\n刪除後無法復原。';
  }

  @override
  String mailDeleteSuccess(int count) {
    return '已刪除 $count 封信件';
  }

  @override
  String get mailDeleteFailed => '刪除失敗，請稍後再試';

  @override
  String get mailCancelSelection => '取消選取';

  @override
  String mailSelectedCount(int count) {
    return '已選取 $count 封';
  }

  @override
  String get moreOptions => '更多';

  @override
  String mailDeleteSelected(int count) {
    return '刪除 $count 封信件';
  }

  @override
  String get officialManagementTeam => '戀戀拾光管理團隊';

  @override
  String get rewardCampaignTitle => '活動禮物';

  @override
  String get rewardCampaignMissingData => '這封禮物信缺少活動資料，請稍後再試';

  @override
  String rewardCampaignClaimSuccess(int amount) {
    return '已領取 $amount 朵花花';
  }

  @override
  String get rewardCampaignAlreadyClaimed => '這份禮物已經領取過囉';

  @override
  String get rewardCampaignClaimFailed => '領取失敗，請稍後再試';

  @override
  String get rewardCampaignContains => '這封信裡有';

  @override
  String rewardCampaignFlowerAmount(int amount) {
    return '$amount 朵花花';
  }

  @override
  String rewardCampaignDeadline(String date) {
    return '領取期限：$date';
  }

  @override
  String get rewardCampaignClaiming => '領取中…';

  @override
  String get rewardCampaignClaimed => '已領取';

  @override
  String get rewardCampaignEnded => '活動已結束';

  @override
  String get rewardCampaignClaimButton => '領取禮物';

  @override
  String get mailDetailTitle => '信件';

  @override
  String mailSender(String name) {
    return '寄件者：$name';
  }

  @override
  String get mailCaseNumber => '案件編號';

  @override
  String get mailCopyCaseNumber => '複製案件編號';

  @override
  String get mailCaseNumberCopied => '已複製案件編號';

  @override
  String get profilePageAboutMe => '關於我';

  @override
  String get profilePageTabBio => '自我介紹';

  @override
  String get profilePageTabCharacters => '角色';

  @override
  String get profilePageTabMoments => '動態';

  @override
  String get profilePageEditProfile => '編輯個人檔案';

  @override
  String get profilePageFriends => '朋友';

  @override
  String get profilePageWorks => '作品';

  @override
  String get profilePageFollowing => '追蹤';

  @override
  String get profilePageFollowers => '追蹤者';

  @override
  String get profilePageHeartbeatDiary => '心動日記';

  @override
  String get profilePageEditCharacter => '編輯角色';

  @override
  String get profilePagePreviewCharacter => '預覽角色檔案';

  @override
  String get profilePageNoBio => '還沒有自我介紹';

  @override
  String get profilePageNoBioHint => '點一下寫下關於你的介紹。';

  @override
  String get profilePageCreateCharacter => '建立新角色';

  @override
  String get profilePageNoCharacters => '還沒有創建角色';

  @override
  String get profilePageNoCharactersHint => '開始創建你的第一位角色吧。';

  @override
  String get profilePageCharacterActions => '角色操作';

  @override
  String get profilePagePublic => '公開';

  @override
  String get profilePagePrivate => '私人';

  @override
  String get profilePageCreator => '創作者';

  @override
  String get profilePageSelectPostingIdentity => '選擇發布身分';

  @override
  String get profilePagePostAsCreator => '以創作者本人發布';

  @override
  String get profilePagePublicCharacter => '公開角色';

  @override
  String get profilePagePrivateCharacter => '私人角色';

  @override
  String get profilePagePleaseSignIn => '請先登入';

  @override
  String get profilePagePublishMoment => '發布動態';

  @override
  String get profilePageFilterAll => '全部';

  @override
  String get profilePageFilterCreator => '本人';

  @override
  String get profilePageFilterCharacter => '角色';

  @override
  String get profilePageMomentsLoadFailed => '動態讀取失敗';

  @override
  String get profilePageTryAgainLater => '請稍後再試一次。';

  @override
  String get profilePageNoCreatorMoments => '本人還沒有發布動態';

  @override
  String get profilePageNoCreatorMomentsHint => '以創作者身分發布的內容會顯示在這裡。';

  @override
  String get profilePageNoCharacterMoments => '旗下角色還沒有發布動態';

  @override
  String get profilePageNoCharacterMomentsHint => '以角色身分發布的內容會顯示在這裡。';

  @override
  String get profilePageNoMoments => '還沒有動態';

  @override
  String get profilePageNoMomentsHint => '你與旗下角色發布的動態會顯示在這裡。';

  @override
  String get profilePageDeleteMomentTitle => '刪除動態';

  @override
  String get profilePageDeleteMomentConfirm => '確定要永久刪除這篇動態嗎？';

  @override
  String get profilePageCancel => '取消';

  @override
  String get profilePageDelete => '刪除';

  @override
  String get profilePageMomentDeleted => '動態已刪除';

  @override
  String get profilePageDeleteFailed => '刪除失敗，請稍後再試';

  @override
  String get profilePageReferralCompleted => '星之邀約已完成';

  @override
  String profilePageInviter(String inviterId) {
    return '邀請人：$inviterId';
  }

  @override
  String get profilePageReferralRewardReceived => '雙方已獲得 50 花花';

  @override
  String get profilePageClaimed => '已領取';

  @override
  String profilePageInviterBound(String inviterId) {
    return '已綁定邀請人：$inviterId';
  }

  @override
  String get profilePageReferralProgressHint => '完成 15 句聊天後，雙方各獲得 50 花花';

  @override
  String get profilePageAlreadyCheckedIn => '今天已經簽到過囉';

  @override
  String get profilePageReferralBindFailed => '綁定失敗，請稍後再試';

  @override
  String get profilePageCharacterNotFound => '找不到這個角色的資料';

  @override
  String get periodGuideTitle => '生理期日記怎麼用？';

  @override
  String get periodGuideContent =>
      '① 先點選月曆上的日期。\n② 選擇「今天來了」、「仍在生理期」或「今天結束」。\n③ 勾選當天心情與身體狀態，也可以自行補充。\n④ 按下儲存，角色就能在聊天時理解你今天的狀態。\n\n預測日期會依你的歷史紀錄調整，僅供生活紀錄參考。';

  @override
  String get periodGotIt => '我知道了';

  @override
  String get periodSelectAtLeastOne => '請至少選擇一項紀錄';

  @override
  String get periodFutureDateError => '未來日期不能標記生理期狀態。';

  @override
  String get periodAlreadyOngoingError => '已有一筆進行中的生理期，請先將它結束。';

  @override
  String get periodNoOngoingError => '目前沒有進行中的生理期，請先選擇「今天來了」。';

  @override
  String get periodBeforeStartError => '日期不能早於本次生理期開始日。';

  @override
  String get periodEndBeforeStartError => '結束日期不能早於開始日期。';

  @override
  String periodRecordSaved(String date) {
    return '$date的紀錄已儲存';
  }

  @override
  String get periodSaveFailed => '儲存失敗，請稍後再試';

  @override
  String get periodDeleteTitle => '刪除這次生理期紀錄？';

  @override
  String get periodDeleteContent => '刪除後，週期平均與下次預測也會重新計算。';

  @override
  String get periodCancel => '取消';

  @override
  String get periodDelete => '刪除';

  @override
  String get periodNoOngoing => '目前沒有進行中的生理期';

  @override
  String periodDayCount(int count) {
    return '生理期第 $count 天';
  }

  @override
  String get periodHelp => '使用說明';

  @override
  String get periodAverageCycle => '平均週期';

  @override
  String get periodAverageDuration => '平均經期';

  @override
  String periodDays(int count) {
    return '$count 天';
  }

  @override
  String get periodNextPrediction => '下次預測';

  @override
  String get periodCalculatedAfterRecording => '紀錄後推算';

  @override
  String get periodInsufficientData => '目前資料不足，暫以 28 天週期、5 天經期推估。';

  @override
  String get periodPredictionDisclaimer => '依現有紀錄推估，日期僅供生活紀錄參考。';

  @override
  String get periodStartedToday => '今天來了';

  @override
  String get periodStillOngoing => '仍在生理期';

  @override
  String get periodEndedToday => '今天結束';

  @override
  String get periodDateNotReached => '這天還沒到喔～';

  @override
  String get periodDateBeforeStart => '這一天早於目前生理期的開始日期。';

  @override
  String get periodMoodOkay => '還不錯';

  @override
  String get periodMoodHappy => '開心';

  @override
  String get periodMoodLow => '低落';

  @override
  String get periodMoodUnwell => '難受';

  @override
  String get periodMoodIrritable => '煩躁';

  @override
  String get periodMoodTired => '疲倦';

  @override
  String get periodMoodAnxious => '焦慮';

  @override
  String get periodSymptomAbdominalPain => '腹痛';

  @override
  String get periodSymptomLowerBackPain => '腰痠';

  @override
  String get periodSymptomHeadache => '頭痛';

  @override
  String get periodSymptomBreastTenderness => '胸脹';

  @override
  String get periodSymptomSwelling => '水腫';

  @override
  String get periodSymptomSleepy => '想睡';

  @override
  String get periodSymptomIncreasedAppetite => '食慾增加';

  @override
  String get periodSymptomDigestiveDiscomfort => '腸胃不適';

  @override
  String periodDiaryTitle(String characterName) {
    return '$characterName的貼心日記';
  }

  @override
  String get periodLoadFailed => '讀取紀錄失敗，請稍後再試';

  @override
  String get periodWeekdaySun => '日';

  @override
  String get periodWeekdayMon => '一';

  @override
  String get periodWeekdayTue => '二';

  @override
  String get periodWeekdayWed => '三';

  @override
  String get periodWeekdayThu => '四';

  @override
  String get periodWeekdayFri => '五';

  @override
  String get periodWeekdaySat => '六';

  @override
  String get periodSaveInstruction => '選擇狀態後，請按最下方「儲存今日紀錄」才會正式保存。';

  @override
  String get periodTodayMood => '今天的心情（可複選）';

  @override
  String get periodMoodDescription => '這些是當天日記，不是貼到月曆上的圖示。';

  @override
  String get periodOtherMood => '其他心情';

  @override
  String get periodOtherMoodHint => '例如：委屈、沒安全感……';

  @override
  String get periodTodaySymptoms => '今天的身體狀態（可複選）';

  @override
  String get periodOtherSymptom => '其他身體狀態';

  @override
  String get periodOtherSymptomHint => '例如：怕冷、沒有胃口……';

  @override
  String periodNoteForCharacter(String characterName) {
    return '想讓 $characterName 知道的事（選填）';
  }

  @override
  String get periodNoteHint => '例如：今天想安靜休息，不想被催……';

  @override
  String get periodSaving => '儲存中…';

  @override
  String get periodSaveToday => '儲存今日紀錄';

  @override
  String get periodHistory => '歷史生理期';

  @override
  String get periodOngoing => '進行中';

  @override
  String periodTotalDays(int count) {
    return '共 $count 天';
  }

  @override
  String get periodDeleteRecord => '刪除紀錄';

  @override
  String get privateProfilePleaseSignIn => '請先登入';

  @override
  String privateProfileLoreLoadFailed(String error) {
    return '記憶碎片讀取失敗：$error';
  }

  @override
  String privateProfileWriteNewLore(int count, int limit) {
    return '撰寫新的記憶碎片（$count / $limit）';
  }

  @override
  String get privateProfileNoLore => '還沒有記憶碎片';

  @override
  String get privateProfileNoLoreHint => '可以在這裡整理測試設定、故事線索與角色的重要記憶。';

  @override
  String get privateProfileUntitledLore => '未命名碎片';

  @override
  String get privateProfileEdit => '編輯';

  @override
  String get privateProfileDelete => '刪除';

  @override
  String get privateProfileAddLore => '新增記憶碎片';

  @override
  String get privateProfileLoreTitle => '標題';

  @override
  String get privateProfileLoreTeaser => '簡短提示';

  @override
  String get privateProfileLoreContent => '完整內容';

  @override
  String get privateProfileLockLore => '鎖定碎片';

  @override
  String get privateProfileLockLoreHint => '私人角色目前只有創作者可見，此欄位仍會保留，方便角色公開後沿用。';

  @override
  String get privateProfileCancel => '取消';

  @override
  String get privateProfileTitleContentRequired => '請填寫標題與內容';

  @override
  String get privateProfileLoreAdded => '記憶碎片已新增';

  @override
  String get privateProfileAddFailed => '新增失敗，請稍後再試';

  @override
  String get privateProfilePublish => '發布';

  @override
  String get privateProfileDeleteLoreTitle => '刪除記憶碎片';

  @override
  String get privateProfileDeleteLoreConfirm => '確定要永久刪除這則記憶碎片嗎？';

  @override
  String get privateProfileLoreDeleted => '記憶碎片已刪除';

  @override
  String get privateProfileDeleteFailed => '刪除失敗，請稍後再試';

  @override
  String get privateProfileEditLore => '編輯記憶碎片';

  @override
  String get privateProfileSave => '儲存';

  @override
  String get editProfileBirthdayReminderTitle => '小提醒';

  @override
  String get editProfileBirthdayReminderContent =>
      '生日將影響角色生日祝福、生日禮物及相關活動。\n\n建議確認生日後再完成設定，\n以免影響後續生日獎勵。';

  @override
  String get editProfileGotIt => '知道了';

  @override
  String get editProfileBirthdayConfirmTitle => '確認生日';

  @override
  String get editProfileBirthdayConfirmContent =>
      '請確認生日是否正確。\n\n生日將用於生日祝福、生日禮物及相關活動。\n\n為避免生日獎勵遭到重複領取，生日完成設定後將無法再次修改。\n\n是否確定使用這個生日？';

  @override
  String get editProfileReturnToEdit => '返回修改';

  @override
  String get editProfileConfirmSetting => '確認設定';

  @override
  String get editProfileDefaultNickname => '初識的旅人';

  @override
  String get editProfileNoChanges => '沒有需要儲存的變更';

  @override
  String editProfileCreateFailed(String error) {
    return '建立資料失敗：$error';
  }

  @override
  String editProfileAvatarNumber(int number) {
    return '頭像 $number';
  }

  @override
  String get editProfileImageSelectionFailed => '選擇圖片失敗，請重新選擇一張圖片';

  @override
  String get editProfileCancel => '取消';

  @override
  String get editProfileConfirm => '確定';

  @override
  String get editProfileImageProcessingFailed => '圖片處理失敗，請重新選擇一張圖片';

  @override
  String editProfileLoadFailed(String error) {
    return '載入資料失敗：$error';
  }

  @override
  String get editProfileBioLabel => '自我介紹';

  @override
  String get editProfileBioHelper => '簡單介紹自己或你的創作風格';

  @override
  String get editProfileBioHint => '例如：喜歡創作奇幻、病嬌與沉浸式戀愛角色。';

  @override
  String get editProfileUserNotFound => '找不到使用者';

  @override
  String get editProfileGenerateIdFailed => '產生玩家 ID 失敗，請再試一次';

  @override
  String get editProfileSignedInUserNotFound => '找不到目前登入的使用者';

  @override
  String editProfileAvatarReadFailed(int statusCode) {
    return '讀取頭像失敗，狀態碼：$statusCode';
  }

  @override
  String editProfileAvatarFileNotFound(String path) {
    return '找不到選取的頭像檔案：$path';
  }

  @override
  String get editProfileAvatarEmpty => '頭像圖片資料是空的';

  @override
  String get chatPageSendFailed => '送出失敗，請稍後再試';

  @override
  String get chatPageRegenerateFailed => '重新生成失敗，原本的訊息已保留，請再試一次。';

  @override
  String get chatPageRegenerating => '正在重新思考...';

  @override
  String get chatPageThinkingTooLong => '他似乎在沉思，請稍後再試……';

  @override
  String get chatPageAlreadyReplying => '他正在回覆中，請稍候一下，不要重複送出';

  @override
  String get chatPageMediaUploadFailed => '媒體上傳失敗，請再試一次';

  @override
  String get chatPageReportReceived => '感謝你的回報，我們會盡快確認';

  @override
  String chatPageMessagesDeleted(int count) {
    return '已成功刪除 $count 則訊息';
  }

  @override
  String chatPageSelectPhotoFailed(String error) {
    return '無法選擇照片：$error';
  }

  @override
  String get chatPageRecordingNotFound => '找不到錄音檔案';

  @override
  String get chatPageRecordingEmpty => '錄音檔案是空的';

  @override
  String chatPageAudioPlaybackFailed(String error) {
    return '播放音訊失敗：$error';
  }

  @override
  String get chatPageMicrophonePermissionRequired => '需要麥克風權限才能錄音';

  @override
  String chatPageStartRecordingFailed(String error) {
    return '無法開始錄音：$error';
  }

  @override
  String get chatPageRecordingCreationFailed => '錄音檔案建立失敗，請重新錄製';

  @override
  String chatPageRecordingFailed(String error) {
    return '錄音失敗：$error';
  }

  @override
  String get chatPageRecordingNotFoundRetry => '找不到錄音檔案，請重新錄製';

  @override
  String get chatPageRecordingEmptyRetry => '錄音檔案是空的，請重新錄製';

  @override
  String get chatPageNoRecordingToSend => '沒有可傳送的錄音';

  @override
  String chatPagePointCost(int count) {
    return '$count 點';
  }

  @override
  String get chatPageVoiceUploading => '語音上傳中……';

  @override
  String get chatPageChangeWatermarkColor => '更換浮水印顏色';

  @override
  String chatPageMinutesSeconds(int minutes, int seconds) {
    return '$minutes 分 $seconds 秒';
  }

  @override
  String chatPageSeconds(int seconds) {
    return '$seconds 秒';
  }

  @override
  String get characterEditSelectSupportingCharacter => '請選擇配角。';

  @override
  String get characterEditSelectGender => '請選擇角色性別。';

  @override
  String get characterEditCharacterSettings => '角色設定';

  @override
  String get characterEditWorldview => '世界觀';

  @override
  String get characterEditSettingsMinLength => '角色設定至少需要填寫 10 字。';

  @override
  String get characterEditWorldviewMinLength => '世界觀至少需要填寫 20 字。';

  @override
  String get characterEditSupportingCharacters => '配角';

  @override
  String get characterEditCharacterImage => '角色圖片';

  @override
  String get characterEditWorldviewHint => '描述世界背景、歷史、時代、地區、勢力、制度、科技、魔法與世界規則。';

  @override
  String get characterEditSettingsHint =>
      '描述角色個性、價值觀、思考方式、情緒反應、行為習慣、說話方式與核心信念。';

  @override
  String get characterEditUnknownCharacter => '未知角色';

  @override
  String get characterEditEditSupportingCharacter => '編輯配角';

  @override
  String get characterEditAddSupportingCharacter => '新增配角';

  @override
  String get characterEditSupportingCharacterName => '配角名稱';

  @override
  String get characterEditGender => '性別';

  @override
  String get characterEditMale => '男性';

  @override
  String get characterEditFemale => '女性';

  @override
  String get characterEditOther => '其他';

  @override
  String get characterEditAge => '年齡';

  @override
  String get characterEditIdentityOccupation => '身分／職業';

  @override
  String get characterEditRelationshipWithMain => '與主角色的關係';

  @override
  String get characterEditRelationshipHint => '描述與主角色的過往、立場、情感、秘密與目前關係。';

  @override
  String get characterEditCharacterProfile => '人物設定';

  @override
  String get characterEditCharacterProfileHint =>
      '描述個性、外貌、習慣、價值觀、能力、喜好、地雷與重要經歷。';

  @override
  String get characterEditSpeakingStyle => '說話語氣';

  @override
  String get characterEditSpeakingStyleHint => '例如：語速快、愛吐槽、說話直接。';

  @override
  String get characterEditSupportingNameRequired => '請填寫配角名稱。';

  @override
  String get characterEditSupportingGenderRequired => '請選擇配角性別。';

  @override
  String get characterEditProfileRequired => '請填寫人物設定。';

  @override
  String get characterEditRelationshipTooLong => '與主角色的關係已超過 1,500 字。';

  @override
  String get characterEditProfileTooLong => '人物設定已超過 1,500 字。';

  @override
  String get characterEditSave => '儲存';

  @override
  String get characterEditAdd => '新增';

  @override
  String get creatorProfileNoBio => '尚未填寫自我介紹';

  @override
  String get creatorProfileNoBioHint => '這位創作者還沒有留下介紹。';

  @override
  String get creatorProfileNoCreatorMoments => '創作者還沒有發布動態';

  @override
  String get creatorProfileNoCreatorMomentsHint => '以創作者本人身分發布的公開內容會顯示在這裡。';

  @override
  String get creatorProfileNoCharacterMoments => '旗下角色還沒有發布動態';

  @override
  String get creatorProfileNoCharacterMomentsHint => '旗下公開角色發布的內容會顯示在這裡。';

  @override
  String get creatorProfileNoPublicMoments => '還沒有公開動態';

  @override
  String get creatorProfileNoPublicMomentsHint => '創作者本人與旗下角色發布的公開動態會顯示在這裡。';

  @override
  String get creatorProfilePublicWorks => '公開作品';

  @override
  String get creatorProfileLikesReceived => '獲得喜歡';

  @override
  String get creatorProfileFollow => '追蹤';

  @override
  String get creatorProfileFollowing => '已追蹤';

  @override
  String get creatorProfileUnfollowed => '已取消追蹤';

  @override
  String creatorProfileFollowedCreator(String creatorName) {
    return '已追蹤 $creatorName';
  }

  @override
  String get creatorProfileOperationFailed => '操作失敗，請稍後再試';

  @override
  String creatorProfileWorksLoadFailed(String error) {
    return '讀取作品失敗：$error';
  }

  @override
  String get characterProfileShareInvitation => '一封來自《戀戀拾光》的相遇邀請';

  @override
  String characterProfileShareCreator(String creatorName) {
    return '創作者：$creatorName';
  }

  @override
  String characterProfileShareMessage(String characterName) {
    return '在《戀戀拾光》搜尋「$characterName」，開始這段只屬於你們的故事。';
  }

  @override
  String get characterProfileInvitationLabel => '角色邀請卡';

  @override
  String characterProfileCardCreator(String creatorName) {
    return '創作者  $creatorName';
  }

  @override
  String get characterProfileCardSearchHint => '搜尋角色，開始相遇';

  @override
  String get characterProfileScanToDownload => '掃描下載';

  @override
  String characterProfileShareTitle(String characterName) {
    return '分享角色「$characterName」';
  }

  @override
  String characterProfileShareSubject(String characterName) {
    return '來《戀戀拾光》認識 $characterName';
  }

  @override
  String get characterProfileShareFailed => '邀請卡產生失敗，請稍後再試';

  @override
  String get characterProfilePrivateShareUnavailable => '私人角色目前無法分享';

  @override
  String get characterProfileShareCard => '分享邀請卡';

  @override
  String get characterProfileShareCharacter => '分享角色';

  @override
  String get characterProfileReportCharacter => '檢舉角色';

  @override
  String get characterProfileTranslate => '翻譯';

  @override
  String get loginMethodInfoTooltip => '登入方式說明';

  @override
  String get characterEditCoreSetting => '角色核心設定';

  @override
  String get characterEditCoreSettingHint =>
      '請描述角色的個性、行為模式、待人互動方式及說話語氣。\n\n例如：他外表冷淡寡言，實際十分細心。與陌生人保持距離，面對喜歡的人會用行動照顧對方，說話簡短直接，不會使用過度甜膩或輕浮的稱呼。';

  @override
  String get characterEditNameDescription => '這是角色公開顯示的名稱，完成建立後系統會自動產生角色用戶名。';

  @override
  String get characterEditNameHint => '請輸入角色名稱';

  @override
  String get characterEditAgeDescription => '設定角色的年齡，也可以依世界觀填寫外表年齡。';

  @override
  String get characterEditAgeHint => '例如：25';

  @override
  String get characterEditOccupationDescription => '角色目前的身分或職業，例如學生、醫生、騎士或企業家。';

  @override
  String get characterEditBirthdayDescription => '設定角色的生日，可填寫四位數或使用斜線分隔月份與日期。';

  @override
  String get characterEditBirthdayHint => '例如：0825 或 08/25';

  @override
  String get characterEditHeightDescription => '設定角色的身高，單位為公分。';

  @override
  String get characterEditHeightHint => '例如：182';

  @override
  String get characterEditGenderDescription => '系統會依照角色性別使用合適的代名詞。';

  @override
  String get characterEditAppearanceDescription => '描述角色的五官、髮型、穿著與其他外貌特徵。';

  @override
  String get characterEditPlayerIdentityDescription =>
      '設定玩家在故事中的身分，例如助理、同學或青梅竹馬。';

  @override
  String get characterEditWorldviewDescription =>
      '描述故事發生的時代、地點、社會背景與特殊規則。此內容將公開顯示於角色頁的「角色簡介」，請避免填寫不希望玩家提前得知的秘密或劇情。';

  @override
  String get characterEditStorySummaryDescription => '用一句話簡短介紹這段故事，方便快速了解角色情境。';

  @override
  String get characterEditStorySummaryHint => '例如：與冷面醫生從契約關係開始的戀愛故事';

  @override
  String get characterEditInitialStoryDescription => '玩家第一次進入聊天室時，會先看到的故事情境。';

  @override
  String get characterEditFirstLineDescription => '角色第一次見到玩家時說出的第一句話。';

  @override
  String get characterEditCustomStatusBar => '劇情狀態欄（選填）';

  @override
  String get characterEditCustomStatusBarDescription =>
      '僅套用於劇情模式與沉浸模式。可設定回覆結尾固定顯示的角色狀態、地點、服裝或關係資訊；留空時不會產生狀態欄。';

  @override
  String get characterProfileCharacterIntro => '角色簡介';

  @override
  String get characterProfileNoIntroduction => '創作者尚未填寫角色簡介';

  @override
  String get characterProfileViewMore => '查看更多';

  @override
  String get characterProfileCollapse => '收起來';

  @override
  String get characterEditSelectedTagOrder => '拖曳已選標籤以調整顯示順序';

  @override
  String get mailActivityGiftFallback => '活動禮物';

  @override
  String get mailFilterAll => '全部';

  @override
  String get mailFilterCollected => '珍藏';

  @override
  String get mailCollectedEmptyTitle => '目前還沒有收藏信件';

  @override
  String get mailCollectedEmptyHint => '打開想珍藏的信件，點擊右上角收藏即可。';

  @override
  String get mailQixiLimitedBadge => '七夕限定';

  @override
  String get mailQixiThreeDayPromise => '戀戀七夕・三日之約';

  @override
  String mailQixiFromCharacter(String characterName) {
    return '來自 $characterName 的七夕信';
  }

  @override
  String mailFromCharacter(String characterName) {
    return '來自 $characterName';
  }

  @override
  String get mailQixiCollectionLabel => '2026 七夕限定收藏';

  @override
  String get mailShareGenerating => '正在製作分享圖片……';

  @override
  String mailShareQixiMessage(String characterName) {
    return '我收到了 $characterName 寫來的七夕限定信';
  }

  @override
  String get mailShareDefaultMessage => '來自《戀戀拾光》的信件';

  @override
  String get mailShareImageFailed => '分享圖片產生失敗，請稍後再試';

  @override
  String get mailCollectedSuccess => '已收藏這封信';

  @override
  String get mailCollectedCancelled => '已取消收藏';

  @override
  String get mailCollectedUpdateFailed => '收藏狀態更新失敗，請稍後再試';

  @override
  String get mailRemoveCollectionTooltip => '取消收藏';

  @override
  String get mailAddCollectionTooltip => '收藏信件';

  @override
  String get mailShareTooltip => '分享信件';

  @override
  String mailQixiDayNumber(int day) {
    return '第 $day 日';
  }

  @override
  String get mailQixiDetailTitle => '七夕限定信件';

  @override
  String get mailQixiShareTooltip => '分享七夕信件';

  @override
  String get qixiMaxThreeFriends => '本次活動最多只能選擇 3 位好友角色';

  @override
  String get qixiLoginRequired => '請先登入後再參加七夕活動';

  @override
  String get qixiOutsideEventPeriod => '目前不在七夕活動期間';

  @override
  String get qixiSelectAtLeastOne => '請先選擇至少一位好友角色';

  @override
  String get qixiMysteryCharacter => '神秘角色';

  @override
  String qixiOpeningStory(String characterName) {
    return '（七夕將近，沉睡在夜色深處的星河悄然甦醒。散落的星光沿著天際緩緩匯聚，像是在等待兩個願意赴約的人，寫下彼此的名字。）\n\n（傳說，鵲橋只會為真正想要相見的人亮起。當你與「$characterName」的名字同時出現在星河之上，一道微光穿過夜幕，落進這間只屬於你們的聊天室。）\n\n（從此刻起，你們擁有了一場「七夕三日之約」。不必連續，也不必刻意準備盛大的告白；只要在活動期間，選擇三個不同的日子回到這裡，與對方分享一句問候、一段心情，或一件今天發生的小事。）\n\n（每一次成功相遇，都會讓鵲橋上的一點星光亮起。當三日星光全部點亮，這些散落在對話裡的心意與回憶，將在第三個完成日結束後，化為一封只寫給你的七夕限定信件。）\n\n（此刻，第一縷星光已經落下。鵲橋的另一端，「$characterName」似乎也收到了這場約定。）\n\n——七夕三日之約，現在開始。';
  }

  @override
  String get qixiRoomOpenedLastMessage => '七夕三日之約已開啟';

  @override
  String get qixiCompanionSlotsFull => '七夕同行名額已經選滿了';

  @override
  String get qixiSingleRoomOpened => '七夕專屬聊天室已開啟';

  @override
  String qixiMultipleRoomsOpened(int count) {
    return '$count 間七夕專屬聊天室已開啟';
  }

  @override
  String get qixiCreateRoomFailed => '建立七夕聊天室失敗，請稍後再試';

  @override
  String get qixiEventStartsAt => '活動將於 8/19 00:00 開始';

  @override
  String get qixiEventActiveUntil => '活動進行中・8/26 23:59 截止';

  @override
  String get qixiEventEnded => '本次七夕活動已結束';

  @override
  String get qixiEventHeroTitle => '戀戀七夕・與你共赴鵲橋';

  @override
  String get qixiCharacterSelected => '已選定';

  @override
  String get qixiFriendListLoadFailed => '好友名單讀取失敗，請稍後再試';

  @override
  String get qixiNoFriendCharacters => '目前還沒有好友角色';

  @override
  String get qixiNoFriendCharactersHint => '先去邂逅喜歡的角色，再回來共赴鵲橋吧！';

  @override
  String get qixiLoadingCharacter => '正在讀取角色資料……';

  @override
  String get qixiEventPageTitle => '七夕限定活動';

  @override
  String get qixiEventRules =>
      '活動期間任選 3 個不同日期，在七夕限定聊天室傳送訊息並成功收到角色回覆，即可點亮三日星光。限定信件將於第三個完成日結束後寄出。活動日期與每日進度均以台灣時間（UTC+8）為準。';

  @override
  String qixiSelectCompanions(int count) {
    return '選擇同行角色（$count/3）';
  }

  @override
  String get qixiSelectionLockedHint => '最多可選擇 3 位已添加好友的角色；選定後不可更換。';

  @override
  String get qixiConfirmCompanions => '確認同行角色';

  @override
  String get encounterDailyQuote1 => '今天，也許會遇見新的故事。';

  @override
  String get encounterDailyQuote2 => '今天，讓心動先開口。';

  @override
  String get encounterDailyQuote3 => '今天，也許有人正等著與你相遇。';

  @override
  String get encounterDailyQuote4 => '今天，試著走進一段新的故事。';

  @override
  String get encounterDailyQuote5 => '今天，會遇見怎樣的心動呢？';

  @override
  String get encounterDailyQuote6 => '今天，也替自己留一點期待。';

  @override
  String get encounterDailyQuote7 => '今天，新的相遇正在發生。';

  @override
  String get encounterDailyQuote8 => '今天，也許命運會帶來一點驚喜。';

  @override
  String get encounterDailyQuote9 => '今天，讓一場相遇慢慢開始。';

  @override
  String get encounterDailyQuote10 => '今天，也許會有人讓你停下腳步。';

  @override
  String get encounterDailyQuote11 => '今天，想遇見什麼樣的人？';

  @override
  String get encounterDailyQuote12 => '今天，別錯過悄悄靠近的緣分。';

  @override
  String get encounterJoinedToday => '今天加入戀戀拾光';

  @override
  String get encounterPopularChats => '最近很多人在聊天';

  @override
  String get qixiBannerActiveUntil => '限時開啟・8/26 23:59 截止';

  @override
  String get qixiBannerStartsAt => '8/19 限定開啟';

  @override
  String get encounterRecentlyArrived => '最近來到戀戀拾光';

  @override
  String get encounterRecentlyArrivedPlain => '最近來到戀戀拾光';

  @override
  String get encounterViewMore => '查看更多';

  @override
  String get encounterLovePrompt => '今天想談什麼戀愛？';

  @override
  String get encounterNoCharacters => '目前還沒有角色';

  @override
  String get encounterAllLoveTags => '全部戀愛標籤';

  @override
  String get chatQixiLetterSent => '限定信件已寄出';

  @override
  String get chatQixiLetterPendingTonight => '三日星光已點亮・今夜過後寄出信件';

  @override
  String get chatQixiTodayCompleted => '今日星光已點亮';

  @override
  String get chatQixiTodayNotCompleted => '今日尚未完成';

  @override
  String get chatQixiPromiseTitle => '戀戀七夕・三日之約';

  @override
  String chatQixiStarProgress(int count) {
    return '星光 $count/3';
  }

  @override
  String get chatQixiProgressRule =>
      '任選三日完成聊天，即可點亮星光。限定信件將於第三日結束後寄出；每日進度以台灣時間（UTC+8）計算。';

  @override
  String chatQixiDayNumber(int day) {
    return '第 $day 日';
  }

  @override
  String get chatWebPurchaseUnavailable => '網頁版目前不提供儲值服務，請使用《戀戀拾光》App 購買花花或訂閱。';

  @override
  String get chatAiThinkingTimeout => '他似乎在沉思，請稍後再試……';

  @override
  String get chatAiResponseBlocked => '他的思緒似乎受到干擾了，請換個溫和的說法再試一次。';

  @override
  String get chatRecordingStartFailed => '無法開始錄音，請稍後再試。';

  @override
  String get chatRecordingPlaybackFailed => '播放錄音失敗，請稍後再試。';

  @override
  String get chatRoomNotReady => '聊天室尚未準備完成，請稍後再試。';

  @override
  String get chatRegenerateLimitReached => '今日重新生成次數已用完';

  @override
  String get chatTypingIndicator => '對方正在輸入……';

  @override
  String get chatRegenerateCountSyncFailed => '重新生成成功，但次數同步失敗，請稍後重新整理。';

  @override
  String get chatRoomNotFound => '找不到這個角色的聊天室';

  @override
  String get momentsSearchTooltip => '搜尋拾光牆';

  @override
  String get momentsCreatorNotFound => '找不到這位創作者的資料';

  @override
  String get momentCommentLoadFailed => '留言載入失敗，請稍後再試';

  @override
  String get momentCollapseReplies => '收起回覆';

  @override
  String momentViewOtherReplies(int count) {
    return '查看其他 $count 則回覆';
  }

  @override
  String get momentSwitchCommentIdentity => '切換留言身分';

  @override
  String get momentSendCommentTooltip => '送出留言';

  @override
  String get momentShareCharactersLoadFailed => '讀取聊天角色失敗，請稍後再試';

  @override
  String get momentReportLoginRequired => '請先登入後再檢舉貼文';

  @override
  String get momentReportSubmitted => '檢舉已送出，我們會進行審核';

  @override
  String get momentSelectShareCharacter => '選擇一位聊過天的角色分享這則動態';

  @override
  String get momentTagCharacterUnavailable => '這個標記沒有連結到角色檔案';

  @override
  String get momentCharacterNotFound => '找不到角色資料';

  @override
  String get appUpdateTitle => '發現新版本';

  @override
  String get appUpdateMessage => '戀戀拾光有新的版本可以更新囉。更新後可以獲得最新功能與修正。';

  @override
  String get appUpdateLater => '稍後再說';

  @override
  String get appUpdateGo => '前往更新';

  @override
  String get appUpdateCurrentVersion => '目前版本';

  @override
  String get appUpdateLatestVersion => '最新版本';

  @override
  String get appUpdateStoreOpenFailed => '目前無法開啟商店頁面，請稍後再試。';

  @override
  String get auth_error_requires_recent_login => '登入狀態已過期，請重新登入後再更改密碼。';

  @override
  String get auth_error_too_many_requests => '嘗試次數過多，請稍後再試。';

  @override
  String get auth_error_network_failed => '目前網路連線不穩定，請稍後再試。';

  @override
  String get change_password_failed => '更改密碼失敗，請稍後再試。';

  @override
  String get change_password_account_not_found => '找不到目前登入帳號，請重新登入後再試。';

  @override
  String get change_password_not_password_account =>
      '此帳號不是使用 Email 密碼登入，無法在此變更密碼。';

  @override
  String get change_password_same_as_current => '新密碼不能與目前密碼相同。';

  @override
  String get change_password_success_title => '密碼已更新';

  @override
  String get change_password_success_message => '新的密碼已經設定完成，下次登入請使用新密碼。';

  @override
  String get change_password_title => '更改密碼';

  @override
  String get change_password_security_title => '帳號安全';

  @override
  String get change_password_description => '請先輸入目前密碼完成身分驗證，再設定新的登入密碼。';

  @override
  String get change_password_current_label => '目前密碼';

  @override
  String get change_password_current_required => '請輸入目前密碼';

  @override
  String get change_password_new_label => '新密碼';

  @override
  String get change_password_new_required => '請輸入新密碼';

  @override
  String get change_password_new_min_length => '新密碼至少需要 6 個字元';

  @override
  String get change_password_confirm_label => '確認新密碼';

  @override
  String get change_password_confirm_required => '請再次輸入新密碼';

  @override
  String get change_password_mismatch => '兩次輸入的新密碼不一致';

  @override
  String get change_password_hint => '密碼至少 6 個字元。更改完成後，其他裝置下次重新登入時需使用新密碼。';

  @override
  String get character_npc_add => '＋ 新增配角';

  @override
  String character_npc_added_count(int count) {
    return '已加入的配角 $count';
  }

  @override
  String get character_npc_unnamed => '未命名配角';

  @override
  String get character_npc_title => '配角設定';

  @override
  String get character_npc_description => '建立會在故事裡登場的重要人物，讓角色世界更完整。';

  @override
  String get character_npc_empty_title => '目前尚未新增配角';

  @override
  String get character_npc_empty_description => '新增後可以在這裡查看、編輯與管理配角設定。';

  @override
  String character_npc_age(String age) {
    return '$age歲';
  }

  @override
  String character_npc_relationship_with_main(String relationship) {
    return '與主角色：$relationship';
  }

  @override
  String get character_management_login_required => '請先登入系統';

  @override
  String get character_management_character_tab => '角色';

  @override
  String get character_management_creator_tab => '創作者';

  @override
  String get character_management_blocked_characters_empty =>
      '若你暫停與角色聯繫，會顯示在這裡。';

  @override
  String get character_management_blocked_creators_load_failed => '讀取封鎖創作者失敗';

  @override
  String get character_management_blocked_creators_empty => '若你封鎖創作者，會顯示在這裡。';

  @override
  String get character_management_creator_fallback => '創作者';

  @override
  String get character_management_blocked_creator_status => '已封鎖創作者';

  @override
  String get character_management_blocked_creator_description =>
      '其公開角色與後續新增角色不會出現在推薦中。';

  @override
  String get character_management_unblock_creator_title => '解除封鎖創作者';

  @override
  String character_management_unblock_creator_confirm(String creatorName) {
    return '確定要解除封鎖「$creatorName」嗎？\n\n解除後，這位創作者與其角色可能會再次出現在推薦內容中。你先前「單獨封鎖」的角色仍會維持封鎖。';
  }

  @override
  String character_management_unblock_creator_success(String creatorName) {
    return '已解除封鎖「$creatorName」';
  }

  @override
  String get character_management_unblock_creator_failed => '解除封鎖失敗，請稍後再試';

  @override
  String get character_management_title => '角色管理';

  @override
  String get character_management_subtitle => '管理暫停聯繫的角色';

  @override
  String get character_management_character_fallback => '角色';

  @override
  String get character_management_blocked_character_status => '暫停聯繫中';

  @override
  String get character_management_blocked_character_description =>
      '暫停對話與通知，不會刪除相關資料。';

  @override
  String character_management_unblock_character_confirm(String charName) {
    return '確定要解除封鎖「$charName」嗎？解除後，相關內容可能會再次顯示。';
  }

  @override
  String get creator_follow_following_title => '我追蹤的創作者';

  @override
  String get creator_follow_followers_title => '追蹤我的玩家';

  @override
  String creator_follow_load_failed(String error) {
    return '讀取失敗：$error';
  }

  @override
  String get creator_follow_empty_following_title => '還沒有追蹤創作者';

  @override
  String get creator_follow_empty_followers_title => '目前還沒有追蹤者';

  @override
  String get creator_follow_empty_following_description =>
      '在角色檔案或創作者工作坊追蹤喜歡的創作者吧。';

  @override
  String get creator_follow_empty_followers_description => '當其他玩家追蹤你時，會顯示在這裡。';

  @override
  String get creator_follow_unknown_player => '未知玩家';

  @override
  String creator_follow_player_id(String playerId) {
    return 'ID：$playerId';
  }

  @override
  String get creator_follow_no_player_id => '尚未設定玩家 ID';

  @override
  String get creator_follow_following => '已追蹤';

  @override
  String get creator_follow_unfollow_title => '取消追蹤';

  @override
  String get creator_follow_unfollow_confirm => '確定要取消追蹤這位創作者嗎？';

  @override
  String get creator_follow_unfollow => '取消追蹤';

  @override
  String interaction_history_load_failed(String error) {
    return '讀取失敗：$error';
  }

  @override
  String get creator_profile_report_creator => '檢舉創作者';

  @override
  String get creator_profile_block_creator => '封鎖創作者';

  @override
  String get creator_profile_report_login_required => '請先登入後再檢舉創作者';

  @override
  String get creator_profile_report_self_not_allowed => '無法檢舉自己的創作者頁面';

  @override
  String creator_profile_report_reason_prompt1(String creatorName) {
    return '請選擇檢舉「$creatorName」的原因：';
  }

  @override
  String get creator_profile_report_reason_inappropriate => '不當或違規內容';

  @override
  String get creator_profile_report_reason_harassment => '騷擾、攻擊或仇恨內容';

  @override
  String get creator_profile_report_reason_impersonation => '冒充他人或偽造身分';

  @override
  String get creator_profile_report_reason_spam => '垃圾內容或惡意宣傳';

  @override
  String get creator_profile_report_success => '已收到檢舉，感謝你的回報';

  @override
  String get creator_profile_report_failed => '檢舉送出失敗，請稍後再試';

  @override
  String get creator_profile_block_login_required => '請先登入後再封鎖創作者';

  @override
  String get creator_profile_block_self_not_allowed => '無法封鎖自己';

  @override
  String creator_profile_block_confirm(String creatorName) {
    return '確定要封鎖「$creatorName」嗎？\n\n封鎖後，你將不會再看到這位創作者的公開頁面，目前由他建立的公開角色也會一併加入封鎖名單。';
  }

  @override
  String get creator_profile_block_confirm_button => '確認封鎖';

  @override
  String creator_profile_block_success(String creatorName) {
    return '已封鎖「$creatorName」';
  }

  @override
  String get creator_profile_block_failed => '封鎖失敗，請稍後再試';

  @override
  String get creator_scene_edit_title_edit => '編輯劇場';

  @override
  String get creator_scene_edit_title_add => '新增劇場';

  @override
  String get creator_scene_edit_heading_edit => '調整這段故事的入口';

  @override
  String get creator_scene_edit_heading_add => '寫下一個新的故事入口';

  @override
  String get creator_scene_edit_scene_title_label => '劇場標題';

  @override
  String get creator_scene_edit_scene_title_hint => '例如：雨夜重逢';

  @override
  String get creator_scene_edit_description_label => '場景說明';

  @override
  String get creator_scene_edit_description_hint => '描述故事發生的時間、地點、關係與情境。';

  @override
  String get creator_scene_edit_opening_label => '角色開場';

  @override
  String get creator_scene_edit_opening_hint => '寫下角色進入這段劇情時的第一個反應或第一句話。';

  @override
  String get creator_scene_edit_opening_note =>
      '角色開場會作為這段劇場的第一幕；後續對話仍會以角色原本人設為核心繼續。';

  @override
  String get creator_scene_edit_save_changes => '儲存修改';

  @override
  String get creator_scene_edit_save_scene => '儲存劇場';

  @override
  String get creator_scene_edit_error_title_required => '請先填寫劇場標題。';

  @override
  String get creator_scene_edit_error_description_required => '請先填寫場景說明。';

  @override
  String get creator_scene_edit_error_opening_required => '請先填寫角色開場。';

  @override
  String get creator_scene_edit_save_failed => '儲存失敗，請稍後再試。';

  @override
  String get creator_scene_delete_title => '刪除劇場？';

  @override
  String get creator_scene_delete_target_fallback => '這個劇場';

  @override
  String creator_scene_delete_confirm(String sceneTitle) {
    return '確定要刪除「$sceneTitle」嗎？刪除後無法復原。';
  }

  @override
  String get creator_scene_delete_failed => '刪除失敗，請稍後再試。';

  @override
  String get creator_scene_empty_title => '還沒有創作者劇場';

  @override
  String creator_scene_empty_description(String characterName) {
    return '替 $characterName 寫下不同世界線，\n讓玩家可以從另一段故事開始。';
  }

  @override
  String get creator_scene_add => '新增劇場';

  @override
  String get creator_scene_unnamed => '未命名劇場';

  @override
  String creator_scene_opening(String opening) {
    return '角色開場：$opening';
  }

  @override
  String get creator_scene_edit => '編輯';

  @override
  String get creator_scene_delete => '刪除';

  @override
  String get creator_scene_title => '創作者劇場';

  @override
  String get creator_scene_character_unavailable => '目前無法讀取角色資料。';

  @override
  String get creator_scene_load_failed => '劇場讀取失敗，請稍後再試。';

  @override
  String get creator_scene_heading => '為角色建立不同故事入口';

  @override
  String get custom_scene_edit_heading_edit => '調整這段只屬於你的故事';

  @override
  String get custom_scene_edit_heading_add => '寫下一個只屬於這間聊天室的故事';

  @override
  String get custom_scene_edit_description_hint => '描述故事發生的時間、地點、關係與你想開始的情境。';

  @override
  String get custom_scene_edit_note =>
      '自行創建的劇場沒有預設角色開場。開始後，角色會依照場景說明與原本人設進入故事。';

  @override
  String get moment_create_no_mentionable_characters => '目前沒有可以標記的角色。';

  @override
  String get moment_create_mention_my_characters => '標記我的角色';

  @override
  String get moment_create_no_matching_characters => '找不到符合的角色';

  @override
  String get moment_create_my_character => '我的角色';

  @override
  String get moment_create_friend_character => '好友角色';

  @override
  String get moment_create_public_visibility_hint => '動態將顯示在拾光牆上';

  @override
  String get moment_create_private_visibility_hint => '只有專屬範圍內可見';

  @override
  String get moment_create_add_image => '添加圖片';

  @override
  String get moment_create_mention_character => '提及角色';

  @override
  String get moment_edit_content_hint => '分享你的心情...';

  @override
  String get moment_forward_chat_preview => '【轉發了一則動態】';

  @override
  String get feedback_image_too_large => '圖片大小不能超過 10 MB';

  @override
  String get feedback_image_pick_failed => '無法選擇圖片，請稍後再試';

  @override
  String get feedback_category_general => '一般問題';

  @override
  String get feedback_category_bug => 'Bug 回報';

  @override
  String get feedback_category_suggestion => '功能建議';

  @override
  String get feedback_category_flower => '花花點數問題';

  @override
  String get feedback_category_payment => '儲值／付款問題';

  @override
  String get feedback_category_ai_reply => 'AI 回覆異常';

  @override
  String get feedback_category_character_report => '角色檢舉';

  @override
  String get feedback_category_moment_report => '貼文檢舉';

  @override
  String get feedback_screenshot_required_error => '此類問題請附上畫面截圖，方便我們確認狀況';

  @override
  String get feedback_login_required => '請先登入後再送出回報';

  @override
  String get feedback_mail_received_title => '【案件已建立】已收到你的回報';

  @override
  String feedback_mail_received_body(String caseNumber) {
    return '我們已收到你的回報，會盡快協助確認。\n\n案件編號：$caseNumber\n\n若客服有進一步回覆，會再透過戀戀拾光信箱通知你。';
  }

  @override
  String get feedback_submit_success => '回報已成功送出，謝謝你的意見！';

  @override
  String get feedback_submit_failed => '送出失敗，請確認網路後再試';

  @override
  String get feedback_category_section_title => '問題類型';

  @override
  String get feedback_reported_content_title => '被回報的內容';

  @override
  String get feedback_screenshot_required_title => '問題截圖（必填）';

  @override
  String get feedback_image_optional_title => '附加圖片（選填）';

  @override
  String get feedback_screenshot_required_description =>
      '請附上問題發生時的畫面截圖，方便官方確認實際狀況。';

  @override
  String get feedback_image_optional_description => '若有相關畫面，也可以附上截圖協助官方確認。';

  @override
  String get feedback_footer_message => '您的意見將協助我們持續優化遊戲體驗，謝謝您！';

  @override
  String get feedback_select_image_semantics => '選擇回報圖片';

  @override
  String get feedback_opening_gallery => '開啟相簿中…';

  @override
  String get feedback_select_image_upload => '點擊此處選擇圖片上傳';

  @override
  String get feedback_image_requirements => '支援 jpg、png，單張不超過 10 MB';

  @override
  String get feedback_submitting_semantics => '送出中';

  @override
  String get feedback_submit_semantics => '送出回報';

  @override
  String get feedback_submit_button => '送出';

  @override
  String get feedback_remove_image => '移除圖片';

  @override
  String get feedback_selected_image => '已選擇圖片';

  @override
  String get feedback_change_image => '更換';

  @override
  String get profile_backpack_title => '我的專屬背包與特權';

  @override
  String get profile_backpack_total_spent => '目前累積浪漫羈絆';

  @override
  String profile_backpack_total_spent_amount(int amount) {
    return 'NT\$ $amount';
  }

  @override
  String get profile_backpack_physical_gift_status => '實體禮盒解鎖狀態：';

  @override
  String get profile_backpack_vip_gift_title => '【頂級摯愛】實體 VIP 專屬禮盒';

  @override
  String get profile_backpack_vip_gift_contents => '含：專屬手寫信 + 角色代表娃 + 官方感謝信';

  @override
  String get profile_backpack_edit_shipping_info => '修改收件地址資訊';

  @override
  String get profile_backpack_unlock_shipping_info => '已解鎖！點此填寫收件資訊';

  @override
  String get profile_backpack_shipping_registered => '您已成功登記收件地址，我們會盡快為您準備！';

  @override
  String profile_backpack_amount_remaining(int amount) {
    return '還差 NT\$ $amount 即可解鎖實體大賞！';
  }

  @override
  String get profile_backpack_hint => '小提示：其他外觀與頭像框可以在背包裡查看喔。';

  @override
  String get profile_backpack_close => '關閉';

  @override
  String get profile_physical_gift_title => '【頂級摯愛】實體禮盒解鎖';

  @override
  String get profile_physical_gift_description =>
      '感謝玩家對《戀戀拾光》的極致守候！\n請填寫以下收件資訊，我們將為您寄送專屬手寫信與角色代表娃娃：';

  @override
  String get profile_physical_gift_recipient_name => '收件人真實姓名';

  @override
  String get profile_physical_gift_phone => '聯絡電話';

  @override
  String get profile_physical_gift_address => '完整收件地址（含郵遞區號）';

  @override
  String get profile_physical_gift_character_name => '想要收到的角色代表娃名字';

  @override
  String get profile_physical_gift_character_hint => '例如：欲輸入的角色名稱';

  @override
  String get profile_physical_gift_fill_later => '稍後填寫';

  @override
  String get profile_physical_gift_required_error => '請完整填寫收件資訊與心儀的角色名稱喔！';

  @override
  String get profile_physical_gift_submit_success => '收件資訊已成功送出！請期待我們的實體驚喜！';

  @override
  String get profile_physical_gift_confirm_submit => '確認送出';

  @override
  String get profile_tooltip_announcement => '公告';

  @override
  String get profile_tooltip_settings => '設定';

  @override
  String get profile_tooltip_backpack => '我的背包';

  @override
  String get profile_backpack_menu_title => '我的背包';

  @override
  String get profile_about_me_title => '關於我';

  @override
  String get profile_tab_bio_title => '自我介紹';

  @override
  String get profile_check_in_done => '已簽到';

  @override
  String get profile_check_in => '簽到';

  @override
  String get profile_check_in_done_subtitle => '今天已留下足跡';

  @override
  String get profile_check_in_not_done_subtitle => '今日尚未簽到';

  @override
  String get profile_likes_label => '喜歡';

  @override
  String get profile_heartbeat_diary_subtitle => '記下心動瞬間';

  @override
  String get profile_create_scene => '創建劇場';

  @override
  String get profile_link_invalid => '連結格式不正確';

  @override
  String get profile_link_open_failed => '無法開啟這個連結';

  @override
  String get profile_link_default_name => '我的連結';

  @override
  String get profile_publish_moment_short => '寫下此刻';

  @override
  String edit_profile_default_link_name(int index) {
    return '我的連結 $index';
  }

  @override
  String get edit_profile_done => '完成';

  @override
  String get edit_profile_social_links => '社群與連結';

  @override
  String get edit_profile_add_link => '新增連結';

  @override
  String get edit_profile_link_name_hint => '連結名稱';

  @override
  String get edit_profile_link_url_hint => '輸入連結';

  @override
  String get theme_name_starlight => '拾光紫';

  @override
  String get theme_name_sakura => '櫻花粉';

  @override
  String get theme_name_ocean => '湛藍海';

  @override
  String get theme_name_sunset => '夕陽橙';

  @override
  String get theme_name_mint => '薄荷森';

  @override
  String get theme_name_midnight => '深夜模式';

  @override
  String get theme_name_custom => '自定義色彩';

  @override
  String get theme_selection_choose_theme => '選擇主題色';

  @override
  String get theme_selection_title => '更換氛圍';

  @override
  String get theme_selection_description => '挑選你喜歡的主題色，讓戀戀拾光更像你的樣子。';

  @override
  String get theme_selection_preview => '預覽效果';

  @override
  String get theme_selection_characters => '角色';

  @override
  String get theme_selection_posts => '動態';

  @override
  String theme_selection_previewing(String themeName) {
    return '目前預覽：$themeName';
  }

  @override
  String get theme_selection_apply => '套用主題';

  @override
  String get theme_selection_restore_default => '恢復預設';

  @override
  String get theme_selection_choose_color => '挑選你的專屬色彩';

  @override
  String theme_selection_applied(String themeName) {
    return '已套用「$themeName」';
  }

  @override
  String get welcome_guide_help => '遊玩指南';

  @override
  String get welcome_guide_start => '開始旅程';

  @override
  String get welcome_guide_next => '下一步';

  @override
  String get welcome_guide_welcome_title => '歡迎來到《戀戀拾光》';

  @override
  String get welcome_guide_welcome_description =>
      '在這裡，每一次相遇，都可能成為一段難忘的故事。希望《戀戀拾光》能陪伴你，創造屬於你們的美好回憶。';

  @override
  String get welcome_guide_chat_title => '聊天模式';

  @override
  String get welcome_guide_chat_description => '《戀戀拾光》提供多種聊天模式，每種模式都有不同的互動體驗。';

  @override
  String get welcome_guide_daily_title => '日常模式';

  @override
  String get welcome_guide_daily_description => '陪伴彼此、分享生活，享受輕鬆自在的聊天時光。';

  @override
  String get welcome_guide_story_title => '劇情模式';

  @override
  String get welcome_guide_story_description => '推進角色故事，解鎖更多專屬劇情與互動。';

  @override
  String get welcome_guide_immersive_title => '沉浸模式';

  @override
  String get welcome_guide_immersive_description => '體驗更投入、更有臨場感的對話。';

  @override
  String get welcome_guide_chat_more => '更多聊天模式介紹，可於「遊戲說明」查看。';

  @override
  String get welcome_guide_encounter_title => '邂逅';

  @override
  String get welcome_guide_encounter_description =>
      '每位角色都擁有獨特的個性、故事與聲音。遇見喜歡的角色後，可以加入好友，與他聊天互動、分享生活，一起創造屬於你們的回憶。';

  @override
  String get welcome_guide_more_title => '更多內容';

  @override
  String get welcome_guide_more_description =>
      '還有收藏、創作者、商城等豐富功能，歡迎前往「遊戲說明」了解更多。';

  @override
  String preference_selection_max_error(int count) {
    return '最多選擇 $count 個偏好。';
  }

  @override
  String get preference_selection_save_failed => '目前無法儲存偏好，請稍後再試。';

  @override
  String get preference_selection_title => '你想遇見怎樣的人？';

  @override
  String get preference_selection_description => '選擇 3～5 個你喜歡的類型，戀戀會先從這裡開始認識你。';

  @override
  String get preference_selection_recommendation_note =>
      '之後也會依照你的實際互動，慢慢調整更適合你的推薦。';

  @override
  String get preference_selection_selected => '已選';

  @override
  String get preference_selection_start => '就從這裡開始';

  @override
  String get preference_group_personality => '性格氣質';

  @override
  String get preference_group_relationship_age => '關係・年齡感';

  @override
  String get preference_group_story => '故事氛圍';

  @override
  String get preference_tag_gentle => '溫柔';

  @override
  String get preference_tag_cold => '高冷';

  @override
  String get preference_tag_scheming => '腹黑';

  @override
  String get preference_tag_tsundere => '傲嬌';

  @override
  String get preference_tag_loyal => '忠犬';

  @override
  String get preference_tag_yandere => '病嬌';

  @override
  String get preference_tag_mysterious => '神秘';

  @override
  String get preference_tag_healing => '治癒';

  @override
  String get preference_tag_gap_moe => '反差感';

  @override
  String get preference_tag_older => '年上';

  @override
  String get preference_tag_younger => '年下';

  @override
  String get preference_tag_ceo => '霸總';

  @override
  String get preference_tag_school => '校園';

  @override
  String get preference_tag_workplace => '職場';

  @override
  String get preference_tag_ancient => '古風';

  @override
  String get preference_tag_nonhuman => '非人';

  @override
  String get encounter_load_failed => '邂逅資料載入失敗，請稍後再試。';

  @override
  String get encounter_no_available_characters => '目前還沒有可以邂逅的角色';

  @override
  String get encounter_category_empty => '這個分類目前還沒有角色';

  @override
  String get encounter_category_all => '全部';

  @override
  String get encounter_category_new_characters => '新角色';

  @override
  String get encounter_category_xianxia => '仙俠';

  @override
  String get encounter_category_childhood_friend => '青梅竹馬';

  @override
  String get encounter_category_master_disciple => '師徒';

  @override
  String get encounter_category_sweet_romance => '甜寵';

  @override
  String get encounter_category_other => '其他';

  @override
  String get character_edit_tab_character_settings => '角色設定';

  @override
  String get character_edit_test => '測試';

  @override
  String get character_edit_supporting_basic_info => '基本資料';

  @override
  String get character_edit_supporting_main_setting => '與主角色的設定';

  @override
  String get character_edit_supporting_main_description =>
      '描述這名配角與主角色之間的關係，以及他在故事中的位置。';

  @override
  String get character_edit_banner_preview_hint => '點擊圖片可預覽大圖';

  @override
  String get character_edit_main_photo_hint => '第一張圖片將作為主要頭像';

  @override
  String get character_edit_other_photos => '其他角色照片';

  @override
  String get character_edit_photo_action_hint => '點擊照片可預覽；鉛筆可編輯照片設定';

  @override
  String character_edit_over_limit_warning(String label, String count) {
    return '$label 已超出 $count 字，請修正後再發布。';
  }

  @override
  String get memo_notification_channel_name => '備忘錄提醒';

  @override
  String get memo_notification_channel_description => '由角色提醒玩家已設定的備忘事項';

  @override
  String memo_notification_title(String characterName) {
    return '$characterName 提醒你';
  }

  @override
  String memo_notification_tsundere(String memoContent) {
    return '我才不是擔心你，只是怕你忘記而已。今天別忘了：$memoContent';
  }

  @override
  String memo_notification_dominant(String memoContent) {
    return '行程已經替你記好了，準時完成。今天別忘了：$memoContent';
  }

  @override
  String memo_notification_yandere(String memoContent) {
    return '不可以忘記喔，我可是會一直記得的。今天別忘了：$memoContent';
  }

  @override
  String memo_notification_gentle(String memoContent) {
    return '怕你忙著忙著就忘了，所以想提醒你一下。今天別忘了：$memoContent';
  }

  @override
  String memo_notification_cold(String memoContent) {
    return '提醒你一件事。今天別忘了：$memoContent';
  }

  @override
  String memo_notification_sunny(String memoContent) {
    return '嘿，今天還有一件重要的事喔！別忘了：$memoContent';
  }

  @override
  String memo_notification_lazy(String memoContent) {
    return '雖然很想繼續躺著，但還是得提醒你。今天別忘了：$memoContent';
  }

  @override
  String memo_notification_older(String memoContent) {
    return '乖，今天的事情別忘記了。記得：$memoContent';
  }

  @override
  String memo_notification_younger(String memoContent) {
    return '我有乖乖幫你記住喔！今天別忘了：$memoContent';
  }

  @override
  String memo_notification_mechanical(String memoContent) {
    return '提醒事項已啟動。今日任務：$memoContent';
  }

  @override
  String memo_notification_default(String memoContent) {
    return '今天別忘了：$memoContent';
  }

  @override
  String get recommendation_load_failed => '目前無法載入推薦，請稍後再試。';

  @override
  String get recommendation_reload => '重新載入';

  @override
  String get recommendation_empty => '目前還沒有可以推薦的角色。';

  @override
  String get recommendation_title => '為你挑選的相遇';

  @override
  String get recommendation_featured_title => '先看看這幾位';

  @override
  String get recommendation_featured_subtitle => '會先放最適合你的幾個相遇。';

  @override
  String get recommendation_matched_behavior_title => '越來越像你的偏好';

  @override
  String get recommendation_matched_initial_title => '依照你一開始喜歡的方向';

  @override
  String get recommendation_matched_behavior_subtitle =>
      '第 4 天後開始，最近互動會一起影響排序。';

  @override
  String get recommendation_matched_initial_subtitle => '現在先用你剛開始勾選的標籤，幫你縮小範圍。';

  @override
  String get recommendation_explore_title => '也許你會喜歡';

  @override
  String get recommendation_explore_subtitle => '保留一些隨機探索，讓你也能偶爾遇見不一樣的人。';

  @override
  String get recommendation_refreshing => '正在為你整理新的相遇……';

  @override
  String get recommendation_badge_for_you => '為你推薦';

  @override
  String get recommendation_badge_featured => '精選相遇';

  @override
  String get recommendation_badge_explore => '探索';

  @override
  String get recommendation_default_occupation_hint => '點開看看，也許剛好就是你下一次心動。';

  @override
  String get recommendation_explore_fallback => '換個方向，也許會剛好對上你的心動點。';

  @override
  String get recommendation_behavior_hint_similar_type => '最近常停留在這類型角色';

  @override
  String get recommendation_behavior_hint_forming => '最近互動偏好正在慢慢成形';

  @override
  String get recommendation_behavior_hint_recent => '依照你最近的互動為你整理';

  @override
  String recommendation_reason_liked_tags(String tags) {
    return '因為你喜歡・$tags';
  }

  @override
  String get recommendation_reason_popular => '最近也有不少人點進去看看';

  @override
  String get recommendation_reason_default => '也許會是你下一次剛好的相遇';

  @override
  String get scene_delete_title => '刪除劇場？';

  @override
  String scene_delete_content(String title) {
    return '確定要刪除「$title」嗎？刪除後無法復原。';
  }

  @override
  String get scene_unnamed => '未命名劇場';

  @override
  String get scene_cancel => '取消';

  @override
  String get scene_delete => '刪除';

  @override
  String get scene_delete_failed => '刪除失敗，請稍後再試。';

  @override
  String get scene_start_failed => '目前無法開始劇場，請稍後再試。';

  @override
  String get scene_end_title => '結束劇場？';

  @override
  String get scene_end_content => '結束後會回到一般聊天，但目前的對話紀錄不會被刪除。';

  @override
  String get scene_end_action => '結束劇場';

  @override
  String get scene_ended => '劇場已結束';

  @override
  String get scene_end_failed => '目前無法結束劇場，請稍後再試。';

  @override
  String get scene_active_label => '目前正在進行';

  @override
  String scene_opening(String opening) {
    return '角色開場：$opening';
  }

  @override
  String get scene_edit => '編輯';

  @override
  String get scene_start => '開始劇場';

  @override
  String get scene_creator_load_failed => '創作者劇場讀取失敗。';

  @override
  String get scene_creator_empty_title => '目前還沒有創作者劇場';

  @override
  String get scene_creator_empty_body => '這個角色的創作者還沒有建立額外故事。';

  @override
  String get scene_custom_load_failed => '自行創建劇場讀取失敗。';

  @override
  String get scene_custom_empty_title => '還沒有自己的劇場';

  @override
  String get scene_custom_empty_body => '為這間聊天室建立一段只屬於你的故事。';

  @override
  String get scene_add => '新增劇場';

  @override
  String get scene_title => '劇場';

  @override
  String get scene_tab_creator => '創作者劇場';

  @override
  String get scene_tab_custom => '自行創建';

  @override
  String get chat_book_player => '玩家';

  @override
  String get chat_book_title => '對話紀錄';

  @override
  String get chat_book_export_pdf => '匯出 PDF';

  @override
  String get chat_book_brand => '— 戀戀拾光';

  @override
  String get chat_book_change_cover => '更換封面';

  @override
  String get chat_book_cover_subtitle => '與你的拾光 · 對話紀念書';

  @override
  String get chat_book_choose_cover => '選擇紀念書封面';

  @override
  String get chat_book_initial_story => '初始故事';

  @override
  String chat_book_transcript_title(String characterName) {
    return '$characterName · 對話紀錄';
  }

  @override
  String chat_book_continuation(String name) {
    return '$name · 續';
  }

  @override
  String get chat_book_previous_page => '上一頁';

  @override
  String get chat_book_next_page => '下一頁';

  @override
  String get chat_book_photo_message => '〔照片〕';

  @override
  String get chat_book_audio_message => '〔語音訊息〕';

  @override
  String get chat_book_generic_message => '〔訊息〕';

  @override
  String chat_book_export_failed(String error) {
    return '匯出 PDF 失敗：$error';
  }

  @override
  String email_policy_open_failed(String title) {
    return '無法開啟$title，請確認網路後再試。';
  }

  @override
  String email_policy_read_instruction(String title) {
    return '請先開啟並閱讀完整$title。閱讀後回到《戀戀拾光》，即可按下「我已閱讀並同意」。';
  }

  @override
  String get email_policy_opening => '正在開啟……';

  @override
  String email_policy_read_full(String title) {
    return '閱讀完整$title';
  }

  @override
  String email_policy_opened_ready(String title) {
    return '已開啟$title，可以確認同意。';
  }

  @override
  String email_policy_not_opened(String title) {
    return '尚未開啟$title。';
  }

  @override
  String get email_policy_cancel_login => '取消登入';

  @override
  String get email_policy_agree => '我已閱讀並同意';

  @override
  String get email_policy_status_check_failed => '目前無法確認條款狀態，請稍後再試。';

  @override
  String get email_policy_login_notice => '首次登入或條款更新時，系統將請您閱讀並同意服務條款及隱私權政策。';

  @override
  String get email_policy_refresh => '重新整理';

  @override
  String get email_policy_page_load_failed => '頁面載入失敗';

  @override
  String get email_policy_check_network => '請確認網路連線後再試一次。';

  @override
  String get email_policy_reload => '重新載入';

  @override
  String get login_method_info_google_title => 'Google 快速登入';

  @override
  String get login_method_info_apple_title => 'Apple 登入';

  @override
  String get login_method_info_facebook_title => 'Facebook 登入';

  @override
  String get login_method_info_email_title => '戀戀帳號（Email）';

  @override
  String get login_method_info_email_provider => '戀戀帳號（Email）';

  @override
  String login_method_info_content(String providerName) {
    return '使用 $providerName 登入《戀戀拾光》。\n\n請注意：\n\n• $providerName 與其他登入方式為不同帳號系統。\n\n• 若使用 $providerName 建立帳號，請持續使用相同方式登入。\n\n• 角色資料、聊天紀錄與購買內容不會與其他登入方式互通。\n\n建議首次登入後持續使用相同的登入方式，以避免建立不同帳號而導致資料無法共用。';
  }

  @override
  String get login_method_info_got_it => '知道了';

  @override
  String creator_studio_delete_failed(String error) {
    return '刪除失敗：$error';
  }

  @override
  String get creator_studio_subtitle => '收藏靈感，整理角色，慢慢完成你的作品';

  @override
  String creator_studio_load_failed(String error) {
    return '工作室讀取失敗：$error';
  }

  @override
  String get creator_studio_add_character => '新增角色';

  @override
  String get creator_studio_public_title => '公開角色';

  @override
  String get creator_studio_public_subtitle => '已上架，可被其他玩家認識';

  @override
  String get creator_studio_public_empty => '目前沒有公開角色';

  @override
  String get creator_studio_private_title => '私人角色';

  @override
  String get creator_studio_private_subtitle => '只有你自己看得到';

  @override
  String get creator_studio_private_empty => '目前沒有私人角色';

  @override
  String get creator_studio_draft_title => '草稿';

  @override
  String get creator_studio_draft_subtitle => '尚未完成的創作';

  @override
  String get creator_studio_draft_empty => '目前沒有尚未完成的草稿';

  @override
  String get creator_studio_draft_empty_title => '這裡還沒有草稿';

  @override
  String get creator_studio_draft_empty_hint => '靈感來了，就先記在這裡吧';

  @override
  String get creator_studio_status_public => '已公開';

  @override
  String get creator_studio_status_private => '私人';

  @override
  String get creator_studio_status_draft => '草稿';

  @override
  String get creator_studio_character_load_failed => '角色資料讀取失敗';

  @override
  String get creator_studio_delete_draft_tooltip => '刪除草稿';

  @override
  String get creator_studio_unnamed_creator => '未命名創作者';

  @override
  String get creator_studio_no_bio => '尚未填寫自我介紹';

  @override
  String get chat_input_tools => '功能';

  @override
  String get chat_input_expand_tools => '展開功能';

  @override
  String get chat_input_stop => '停止';

  @override
  String get chat_input_send => '傳送';

  @override
  String get chat_side_menu_section_chat => '聊天';

  @override
  String get chat_side_menu_section_relationship => '關係';

  @override
  String get chat_side_menu_section_memory => '記憶管理';

  @override
  String get character_navigator_confidential_title => '機密檔案';

  @override
  String get character_navigator_unavailable_message =>
      '此角色可能已轉為私人、下架、違規封存或刪除。';

  @override
  String get character_navigator_got_it => '我知道了';

  @override
  String get character_navigator_load_failed_title => '讀取失敗';

  @override
  String get character_navigator_load_failed_message => '暫時無法讀取角色資料，請稍後再試。';

  @override
  String get character_navigator_confirm => '確定';

  @override
  String get character_profile_add_bookmark => '收藏角色';

  @override
  String get character_profile_remove_bookmark => '取消收藏';

  @override
  String get character_profile_pronoun_female => '她';

  @override
  String get character_profile_pronoun_male => '他';

  @override
  String get character_profile_pronoun_neutral => '它';

  @override
  String get chat_home_pin_limit_reached => '最多可置頂 3 個聊天室，請先取消其他置頂聊天室。';

  @override
  String get chat_home_pinned_success => '已置頂聊天室';

  @override
  String get chat_home_unpinned_success => '已取消置頂';

  @override
  String chat_home_pin_update_failed(String error) {
    return '更新置頂狀態失敗：$error';
  }

  @override
  String get chat_home_unpin => '取消置頂';

  @override
  String get chat_home_pin => '置頂聊天室';

  @override
  String chat_home_time_label(String time) {
    return '時間：$time';
  }

  @override
  String get main_check_in_already_done => '今天已經簽到過囉';

  @override
  String get nav_recommend => '推薦';

  @override
  String get moments_auto_reply_title => '允許 AI 自動回覆玩家動態';

  @override
  String get moments_auto_reply_description => '開啟後，角色才會被系統安排回覆玩家。';

  @override
  String get mailOriginalQuestionLabel => '你原本詢問';

  @override
  String get hidden_moments_empty_hint => '暫時還沒有被隱藏的動態喔';

  @override
  String get moment_search_unavailable => '搜尋暫時無法使用，請稍後再試。';

  @override
  String get moment_search_hint => '搜尋公開貼文、角色或創作者';

  @override
  String get moment_search_instruction => '輸入貼文內容、角色名稱或創作者名稱';

  @override
  String get moment_search_no_results => '找不到相關的公開貼文';

  @override
  String get settingsErrorTitle => '發生錯誤';

  @override
  String get settingsChangePasswordSubtitle => '驗證目前密碼後設定新的登入密碼';

  @override
  String get settingsCreatorGuidelines => '創作者規範';

  @override
  String get settingsPlayGuide => '遊玩指南';

  @override
  String get language_selection_subtitle => '選擇你習慣的語言';

  @override
  String get search_character_hint => '搜尋角色、創作者、職業或標籤';

  @override
  String get search_character_clear => '清除';

  @override
  String get search_character_recent => '最近搜尋';

  @override
  String get search_character_load_failed => '搜尋資料載入失敗，請稍後再試。';

  @override
  String get search_character_popular => '大家最近都在喜歡';

  @override
  String search_character_result_count(int count) {
    return '找到 $count 位角色';
  }

  @override
  String get shop_tab_monthly => '月卡專區';

  @override
  String shop_joined_days(int days) {
    return '已來到戀戀拾光 $days 天';
  }

  @override
  String get shop_vip_tier_1_title => '初見傾心';

  @override
  String get shop_vip_tier_1_reward => '20 點花花 + 專屬新手稱號';

  @override
  String get shop_vip_tier_2_title => '微光悸動';

  @override
  String get shop_vip_tier_2_reward => '專屬頭像框【微光悸動】';

  @override
  String get shop_vip_tier_3_title => '星空呢喃';

  @override
  String get shop_vip_tier_3_reward => '專屬聊天氣泡 + 50 點花花';

  @override
  String get shop_vip_tier_4_title => '浪漫夕陽';

  @override
  String get shop_vip_tier_4_reward => '專屬 App 桌面圖示 (Icon)';

  @override
  String get shop_vip_tier_5_title => '怦然心動';

  @override
  String get shop_vip_tier_5_reward => '點擊螢幕特效 (Lottie) + 100 點花花';

  @override
  String get shop_vip_tier_6_title => '永恆誓約';

  @override
  String get shop_vip_tier_6_reward => '進階動態頭像框 + 200 點花花';

  @override
  String get shop_vip_tier_7_title => '靈魂交會';

  @override
  String get shop_vip_tier_7_reward => '動態聊天氣泡特效 + 專屬進階稱號';

  @override
  String get shop_vip_tier_8_title => '專屬守候';

  @override
  String get shop_vip_tier_8_reward => '頂級動態名牌 + 500 點花花';

  @override
  String get shop_vip_tier_9_title => '璀璨星河';

  @override
  String get shop_vip_tier_9_reward => '專屬進場 Lottie 特效 + 專屬客服';

  @override
  String get shop_vip_tier_10_title => '頂級摯愛';

  @override
  String get shop_vip_tier_10_reward => '【實體 VIP 專屬禮盒】(手寫信+代表娃)';

  @override
  String get shop_vip_total_bond => '累積浪漫羈絆';

  @override
  String get shop_vip_all_unlocked => '您已解鎖所有頂級特權！';

  @override
  String shop_vip_next_unlock(int amount) {
    return '再儲值 NT\$ $amount 即可解鎖下一階';
  }

  @override
  String get call_connecting => '電話接通中...';

  @override
  String get call_listening_auto_send => '正在聆聽... (講完會自動發送)';

  @override
  String get call_listening_release_to_send => '正在聆聽... (鬆開手指發送)';

  @override
  String call_sending_transcript(String text) {
    return ' $text\n\n(發送中...)';
  }

  @override
  String get help_translation_fallback => '目前尚未提供此語言的遊玩指南，暫時顯示繁體中文。';

  @override
  String get help_all_categories => '全部';

  @override
  String get help_subtitle_companion => '日常功能與貼心小幫手';

  @override
  String get help_subtitle_ai_chat => '聊天、語音與智慧互動相關';

  @override
  String get help_subtitle_creation => '角色設定與創作功能相關';

  @override
  String get help_subtitle_explore => '探索角色與遊戲內容';

  @override
  String get help_subtitle_care => '溫柔陪伴與日常關懷';

  @override
  String get help_subtitle_general => '常見功能與操作說明';

  @override
  String get chat_interact_fun => '趣味玩法';

  @override
  String get memo_notification_permission_missing =>
      '尚未開啟通知權限，備忘錄仍會儲存，但不會顯示系統提醒。';

  @override
  String memo_saved_with_reminder(String characterName) {
    return '備忘錄已儲存，$characterName 會提醒你！';
  }

  @override
  String get memo_saved_without_notification => '備忘錄已儲存，但尚未開啟通知權限。';

  @override
  String memo_updated_with_reminder(String characterName) {
    return '備忘錄已更新，$characterName 會提醒你！';
  }

  @override
  String get memo_updated_without_notification => '備忘錄已更新，但目前沒有通知權限。';

  @override
  String memo_load_error(String error) {
    return '讀取資料時發生錯誤: $error';
  }

  @override
  String get story_summary_content_required => '故事內容不能是空的';

  @override
  String get story_summary_edit_hint => '寫下你們的故事...';

  @override
  String get profile_section_basic_info => '基本資料';

  @override
  String get profile_section_about_me => '關於這個我';

  @override
  String get dice_duel_you => '你';

  @override
  String get dice_duel_result_saved => '對決結果已封存！';

  @override
  String get dice_duel_rolling => '宇宙能量匯聚中...';

  @override
  String get butterfly_loading_connecting => '正在與時光連結...';

  @override
  String get character_block_login_required => '請先登入後再封鎖角色';

  @override
  String get character_block_self_forbidden => '無法封鎖自己建立的角色';

  @override
  String get character_block_title => '封鎖角色';

  @override
  String character_block_confirm_message(String characterName) {
    return '確定要封鎖「$characterName」嗎？\n\n封鎖後，你將不會再於邂逅、瞬間等推薦內容中看到這個角色。';
  }

  @override
  String get character_block_confirm => '確認封鎖';

  @override
  String character_block_success(String characterName) {
    return '已封鎖「$characterName」';
  }

  @override
  String get character_block_failed => '封鎖失敗，請稍後再試';

  @override
  String get character_unblock_success => '已解除封鎖';

  @override
  String get character_unblock_failed => '解除封鎖失敗，請稍後再試';

  @override
  String get character_report_login_required => '請先登入後再檢舉角色';

  @override
  String get character_report_self_forbidden => '無法檢舉自己建立的角色';

  @override
  String get character_report_submitted => '檢舉已送出，我們會進行審核';

  @override
  String get character_report_open_failed => '無法開啟檢舉頁面，請稍後再試';

  @override
  String chat_loader_error(String error) {
    return '讀取失敗：$error';
  }

  @override
  String get announcement_connection_failed => '連線失敗，請稍後再試';

  @override
  String get announcement_latest => '最新';

  @override
  String announcement_published_at(String date) {
    return '發布時間：$date';
  }

  @override
  String get announcement_operations_team => '戀戀拾光營運團隊';

  @override
  String get legal_creator_guidelines => '創作者規範';

  @override
  String get legal_refresh => '重新整理';

  @override
  String get legal_page_load_failed => '頁面載入失敗';

  @override
  String get legal_check_connection_retry => '請確認網路連線後再試一次。';

  @override
  String get legal_reload => '重新載入';

  @override
  String get chat_web_purchase_unavailable =>
      '網頁版目前不提供儲值服務，請使用《戀戀拾光》App 購買花花或訂閱。';

  @override
  String get chat_dont_show_again => '不再顯示此提示';

  @override
  String get chat_menu_save_transcript => '保存對話紀錄';

  @override
  String get chat_menu_reply_model => '回覆模型';

  @override
  String get chat_reply_model_menu_tip => '回覆模型搬家囉！現在可以從右上角選單找到它。';

  @override
  String get defaultProfileName => '預設檔案';

  @override
  String get creator_social_links_manage => '管理社群連結';

  @override
  String get creator_social_links_title => '個人／社群連結';

  @override
  String get creator_social_links_hint => '填入想公開顯示在創作者頁面的連結，未填寫的項目不會顯示。';

  @override
  String get creator_social_links_website => '個人網站';

  @override
  String get creator_social_links_saved => '社群連結已儲存';

  @override
  String get creator_social_links_load_failed => '讀取社群連結失敗，請稍後再試';

  @override
  String get creator_social_links_save_failed => '儲存社群連結失敗，請稍後再試';

  @override
  String get creator_social_links_open_failed => '無法開啟此連結';

  @override
  String get chat_regenerate_bottom_tip => '「重新生成」搬到這裡囉！想換一個回覆時，可以從這裡重新生成。';

  @override
  String get chat_continue_bottom_tip => '「繼續」搬到這裡囉！想讓角色接著說時，可以從這裡繼續。';

  @override
  String get languageSelectionSubtitle => '選擇你習慣的語言';

  @override
  String get chatStatusBarTitle => '狀態欄';

  @override
  String get chatStatusBarSubtitle => '選擇想在聊天中顯示的資訊';

  @override
  String get chatStatusMood => '心情';

  @override
  String get chatStatusOutfit => '衣著';

  @override
  String get chatStatusRelationship => '關係';

  @override
  String get chatStatusThought => '想法';

  @override
  String get chatStatusWeather => '天氣';

  @override
  String get chatStatusCurrentState => '當前狀態';

  @override
  String get chatStatusAction => '動作';

  @override
  String get chatStatusAffinity => '好感度';

  @override
  String get chatPreferenceTitle => '聊天偏好';

  @override
  String get chatPreferenceSubtitle => '這些設定只套用在目前聊天室，會持續生效，直到你修改或清除。';

  @override
  String get chatPreferenceHint => '例如：\\n不要叫我寶貝\\n回覆短一點\\n不要頻繁替我補動作或表情';

  @override
  String get chatPreferenceClear => '清除';

  @override
  String get chatSettingsDone => '完成';

  @override
  String get chat_mode_resonance => '共鳴';

  @override
  String get chat_mode_gemini_cost => '每日前 10 次免費，之後 1 點';

  @override
  String get chat_mode_gemini_desc => '適合輕鬆聊天與日常陪伴。';

  @override
  String get chat_mode_story_cost => '5 點';

  @override
  String get chat_mode_immersive_cost => '7 點';

  @override
  String get chat_mode_resonance_cost => '10 點';

  @override
  String get chat_mode_resonance_desc => '更細膩地延伸情緒、關係張力與角色反應。';

  @override
  String get chat_mode_gemini_cost_short => '1花';

  @override
  String get chat_mode_story_cost_short => '5花';

  @override
  String get chat_mode_immersive_cost_short => '7花';

  @override
  String get chat_mode_resonance_cost_short => '10花';

  @override
  String get notification_channel_chat_description => '用於接收角色的最新回覆與遊戲提醒。';

  @override
  String get subscription_star_contract_name => '戀戀拾光．星之契約';

  @override
  String moment_notification_comment_on_your_post(
      Object commentText, Object senderNickname) {
    return '$senderNickname在妳的動態下留言：「$commentText」';
  }

  @override
  String get moment_notification_new_reply_title => '動態有新回應！💬';

  @override
  String get moment_notification_character_popularity_title => '角色人氣爆發！🔥';

  @override
  String get font_size_small => '小';

  @override
  String get font_size_standard => '標準';

  @override
  String get font_size_slightly_large => '稍大';

  @override
  String get font_size_large => '大';

  @override
  String get font_size_extra_large => '特大';

  @override
  String get font_selection_title => '字體';

  @override
  String get font_selection_description => '選一種最適合妳閱讀故事與聊天的字體。';

  @override
  String get font_size_title => '字體大小';

  @override
  String get font_selection_tagline => '與你喜歡的他，再次寫下屬於你們的故事。';

  @override
  String font_selection_applied_message(Object value1) {
    return '已套用「$value1」';
  }

  @override
  String get font_selection_local_storage_note =>
      '字體與字級會立即套用並保存在這台裝置；恢復預設外觀時會回到「拾光宋體＋標準大小」。';

  @override
  String get inbox_customer_service_report => '客服回報';

  @override
  String get inbox_content_text_message_player_title_send => '玩家送出的標題';

  @override
  String get inbox_content_text_message_player_content_send => '玩家送出的內容';

  @override
  String avatar_frame_equipped_message(Object value1) {
    return '已裝備「$value1」';
  }

  @override
  String get avatar_frame_unequip_frame_snackbar => '已卸下頭像框';

  @override
  String get avatar_frame_unequip_frame_message_event => '活動頭像框';

  @override
  String get avatar_frame_message => '頭像框';

  @override
  String avatar_frame_load_failed(Object value1) {
    return '讀取頭像框失敗：$value1';
  }

  @override
  String get avatar_frame_parse_frames_message_select => '選擇你想使用的頭像框';

  @override
  String get avatar_frame_parse_frames_message_event => '活動取得後永久保留，可隨時更換或卸下。';

  @override
  String get avatar_frame_parse_frames_title => '不使用頭像框';

  @override
  String get avatar_frame_parse_frames_subtitle_avatar => '顯示原本的頭像';

  @override
  String get avatar_frame_parse_frames_message_event_shop_redeem_current =>
      '目前還沒有已擁有的頭像框。\n活動商店兌換後會出現在這裡。';

  @override
  String get avatar_frame_parse_frames_message_event_variant_b => '活動限定頭像框';

  @override
  String get background_settings_message => '限定背景';

  @override
  String get background_title_exclusive_photo_current => '目前沒有專屬照片';

  @override
  String get background_subtitle_unlock_character_photo => '之後解鎖的角色照片會出現在這裡。';

  @override
  String get background_title_login => '登入後即可查看限定背景';

  @override
  String get background_subtitle_redeem_chat_event => '活動兌換取得的聊天室背景會保存在這裡。';

  @override
  String get background_title => '還沒有取得限定背景';

  @override
  String get background_subtitle_event_shop_redeem_chat =>
      '活動商店兌換的聊天室背景，之後會出現在這裡。';

  @override
  String get background_is_limited_background_type_message_chat_event =>
      '活動限定聊天室背景';

  @override
  String background_is_limited_background_type_message_current_chat(
      Object value1) {
    return '要將「$value1」設為目前聊天室的背景嗎？';
  }

  @override
  String character_edit_message_character_settings(Object value1) {
    return '【角色性格與設定】\n$value1';
  }

  @override
  String character_edit_message(Object value1) {
    return '【說話語氣與風格】\n$value1';
  }

  @override
  String character_edit_message_variant_b(Object value1) {
    return '【社交與環境互動】\n$value1';
  }

  @override
  String character_edit_save_to_draft_message_current_character(Object value1) {
    return '目前主要角色：【$value1】\n';
  }

  @override
  String character_edit_message_back(Object result) {
    return '🚪 返回原本的 ProfilePage：$result';
  }

  @override
  String character_edit_save_character_message(Object value1) {
    return '📦 準備搬移 $value1 則記憶碎片：';
  }

  @override
  String character_edit_message_complete(Object value1) {
    return '✅ 已完成搬移 $value1 則記憶碎片';
  }

  @override
  String character_edit_preload_first_voice_sample_message_background_start(
      Object voiceId) {
    return '⏳ 開始背景預載第一個 Voice：$voiceId';
  }

  @override
  String get character_edit_preload_first_voice_sample_message_update =>
      '⚠️ Voice 清單已更新，略過舊的預載結果';

  @override
  String
      get character_edit_preload_first_voice_sample_message_background_complete =>
          '✅ 第一個 Voice 已背景預載完成';

  @override
  String get character_edit_preload_first_voice_sample_message_failed =>
      '⚠️ 第一個 Voice 預載失敗：';

  @override
  String character_edit_preload_first_voice_sample_message(Object value1) {
    return '✅ matchVoiceFromBank 回傳：$value1';
  }

  @override
  String get character_edit_error_voice => '語音服務回傳格式錯誤';

  @override
  String get character_edit_error_voice_variant_b => '語音服務沒有回傳 previews';

  @override
  String character_edit_message_success_voice_match(Object value1) {
    return '✅ 成功配對 $value1 個 Voice Bank 聲音';
  }

  @override
  String get character_edit_message_failed_match =>
      '========== Voice Bank 配對失敗 ==========';

  @override
  String get character_edit_message_error_match =>
      '========== Voice Bank 配對未知錯誤 ==========';

  @override
  String get character_edit_preview_voice_sample_error_preview => '試聽服務回傳格式錯誤';

  @override
  String get character_edit_preview_voice_sample_error_preview_variant_b =>
      '試聽音訊資料為空';

  @override
  String get character_edit_preview_voice_sample_error_failed_preview =>
      '試聽音訊解析失敗';

  @override
  String get character_edit_test_voice_settings_message_failed =>
      '========== testVoiceSettings 失敗 ==========';

  @override
  String character_edit_confirm_voice_selection_message_selected(
      Object realVoiceId) {
    return '✅ Voice選定正式 Voice ID：$realVoiceId';
  }

  @override
  String
      get character_edit_confirm_voice_selection_message_save_failed_select =>
          '========== 儲存 Voice Bank 選擇失敗 ==========';

  @override
  String
      get character_edit_confirm_voice_selection_message_failed_voice_selected =>
          '========== 選定 Voice Bank 聲音失敗 ==========';

  @override
  String get character_to_map_message_creator => '神祕創作者';

  @override
  String get character_get_character_by_id_message_load_background_story =>
      '背景故事載入中...';

  @override
  String get character_get_character_by_id_message_sync => '初始劇情同步中...';

  @override
  String get character_get_character_by_id_message => '正在準備開場白...';

  @override
  String get character_get_character_by_id_message_background => '正在加載背景...';

  @override
  String get character_get_character_by_id_message_load => '世界觀載入中...';

  @override
  String get character_get_character_by_id_message_load_settings =>
      '正在載入角色核心設定...';

  @override
  String get character_get_character_by_id_message_variant_b => '正在加載性格...';

  @override
  String get character_get_character_by_id_message_appearance => '外貌描述加載中...';

  @override
  String get character_get_character_by_id_message_variant_c => '正在加載語氣...';

  @override
  String get character_get_character_by_id_message_load_variant_b => '尚未讀取';

  @override
  String get character_get_character_by_id_message_variant_d => '陌生人';

  @override
  String get character_get_character_by_id_message_load_variant_c =>
      '對話範例讀取中...';

  @override
  String get character_get_character_by_id_message_variant_e => '初識';

  @override
  String get character_get_character_by_id_message_variant_f => '熟識';

  @override
  String get character_get_character_by_id_message_variant_g => '曖昧';

  @override
  String get chat_input_message_sticker => '貼紙';

  @override
  String get chat_text => '今日免費閒聊已達上限';

  @override
  String get chat_message_flowers_today_continue =>
      '今天的 10 次免費閒聊已使用完畢。\n\n接下來每次閒聊需支付 1 朵花花，是否繼續？';

  @override
  String get chat_text_continue => '同意並繼續';

  @override
  String get chat_empty_message_label_current_sticker => '目前還沒有可使用的貼紙。';

  @override
  String get chat_empty_message_label_sticker => '還沒有最近使用的貼紙';

  @override
  String get chat_empty_message_label_sticker_variant_b => '還沒有喜愛的貼紙';

  @override
  String get chat_empty_message_label_current_sticker_variant_b =>
      '目前還沒有可使用的貼紙';

  @override
  String get chat_empty_message_sticker => '我的貼紙';

  @override
  String get chat_empty_message => '最近使用';

  @override
  String get chat_empty_message_variant_b => '喜愛';

  @override
  String get chat_send_sticker_message_current_unavailable_sticker =>
      '這張貼紙目前無法使用';

  @override
  String chat_message_theater(Object sceneTitle) {
    return '—— 劇場・$sceneTitle ——';
  }

  @override
  String get chat_handle_regenerate_button_message_character_reply_again =>
      '將重新產生角色上一則回覆。';

  @override
  String creator_profile_reason_tile_message_report_select_reason(
      Object creatorName) {
    return '請選擇檢舉「$creatorName」的原因：';
  }

  @override
  String get widget_key_message => '狀態';

  @override
  String get widget_key_message_variant_b => '地點';

  @override
  String get widget_label_character => '尚未有角色狀態';

  @override
  String get widget_format_post_time_label_moment_latest => '最新動態';

  @override
  String get widget_format_post_time_label_update_moment => '剛剛更新了動態';

  @override
  String widget_format_post_time_label_minutes_ago_update_moment(
      Object value1) {
    return '$value1 分鐘前更新了動態';
  }

  @override
  String widget_format_post_time_label_hours_ago_update_moment(Object value1) {
    return '$value1 小時前更新了動態';
  }

  @override
  String get widget_format_post_time_label_update_moment_days => '昨天更新了動態';

  @override
  String widget_format_post_time_label_update_moment_days_ago(Object value1) {
    return '$value1 天前更新了動態';
  }

  @override
  String widget_format_post_time_label_update_moment_variant_b(
      Object value1, Object value2) {
    return '$value1/$value2 更新了動態';
  }

  @override
  String get widget_format_post_time_message_share_photo => '分享了一張照片';

  @override
  String get widget_format_post_time_message_update_moment => '更新了一則動態';

  @override
  String get widget_format_post_time_message_current_character_moment =>
      '目前還沒有角色動態';

  @override
  String get widget_extract_daily_quote_message => '地點：';

  @override
  String get widget_format_daily_quote_time_message_today => '還沒有留下今天的一句話';

  @override
  String get widget_load_period_care_state_message_today =>
      '「今天別太勉強自己，我陪妳慢慢來。」';

  @override
  String widget_load_period_care_state_message_period_days(Object dayCount) {
    return '生理期第 $dayCount 天';
  }

  @override
  String get widget_load_period_care_state_message_days =>
      '「這幾天記得早點休息，別把自己累壞。」';

  @override
  String get widget_load_period_care_state_message_today_start => '預計今天開始';

  @override
  String widget_load_period_care_state_message_days_variant_b(
      Object daysUntil) {
    return '預計還有 $daysUntil 天';
  }

  @override
  String get widget_load_period_care_state_message_today_variant_b =>
      '「辛苦了，今天也要好好照顧自己。」';

  @override
  String get widget_load_period_care_state_message_period_end => '生理期剛結束';

  @override
  String get widget_load_period_care_state_message_today_variant_c =>
      '「今天也記得好好照顧自己。」';

  @override
  String get widget_load_period_care_state_message_current_reminder =>
      '目前沒有特別的週期提醒';

  @override
  String get widget_load_period_care_state_message => '尚未有足夠的週期紀錄';

  @override
  String get widget_parse_character_birthday_message => '年';

  @override
  String get widget_parse_character_birthday_message_variant_b => '月';

  @override
  String get widget_build_birthday_countdown_lines_message_character_birthday =>
      '角色生日';

  @override
  String get widget_build_birthday_countdown_lines_message_birthday_settings =>
      '尚未設定生日';

  @override
  String widget_build_birthday_countdown_lines_message_birthday_countdown(
      Object birthdayLabel) {
    return '距離他的生日・$birthdayLabel';
  }

  @override
  String get widget_build_birthday_countdown_lines_message_today => '就是今天';

  @override
  String widget_build_birthday_countdown_lines_message_days(Object days) {
    return '還有 $days 天';
  }

  @override
  String get widget_build_birthday_countdown_lines_message => '和他相遇';

  @override
  String get widget_build_birthday_countdown_lines_message_variant_b =>
      '尚未有相遇紀錄';

  @override
  String widget_build_birthday_countdown_lines_message_days_variant_b(
      Object value1) {
    return '$value1 天';
  }

  @override
  String get widget_build_birthday_countdown_lines_message_variant_c => '重要的日子';

  @override
  String get widget_build_birthday_countdown_lines_message_date_select =>
      '尚未選擇日期';

  @override
  String widget_build_birthday_countdown_lines_message_elapsed_days(
      Object value1) {
    return '已過 $value1 天';
  }

  @override
  String get widget_settings_remove_title_character_latest => '角色最新貼文';

  @override
  String get widget_settings_remove_subtitle_moment_latest =>
      '不用打開 App，也能看到他的最新動態。';

  @override
  String get widget_settings_remove_title_period => '生理期陪伴';

  @override
  String get widget_settings_remove_subtitle_character_end =>
      '快到、進行中與結束後，都多一點角色的關心。';

  @override
  String get widget_settings_remove_title => '今日一句';

  @override
  String get widget_settings_remove_subtitle_days => '每天打開手機，都有一句話在桌面等著妳。';

  @override
  String get widget_settings_remove_title_reminder => '紀念日／提醒';

  @override
  String get widget_settings_remove_subtitle_character_birthday_reminder =>
      '一起記住相遇、生日，也讓角色提醒妳重要的事。';

  @override
  String get widget_settings_remove_title_character => '角色狀態';

  @override
  String get widget_settings_remove_subtitle_chat_latest_mood =>
      '把聊天室最新的心情、狀態與地點帶到桌面。';

  @override
  String get widget_settings_size_label => '中';

  @override
  String get widget_settings_size_label_message_send => '已送出新增到桌面的請求。';

  @override
  String get widget_settings_size_label_message_try_again_later_failed =>
      '新增到桌面失敗，請稍後再試。';

  @override
  String
      get widget_settings_edit_saved_widget_message_character_reminder_again =>
          '舊版「角色待辦提醒」已併入「紀念日／提醒」，請重新建立。';

  @override
  String get widget_settings_delete_saved_widget_title_delete_small => '刪除小工具？';

  @override
  String
      widget_settings_delete_saved_widget_message_stop_display_long_press_home_after_delete(
          Object value1, Object value2) {
    return '確定要刪除「$value1・$value2」嗎？\n\n刪除後，桌面上的這顆小工具會停止顯示角色內容，並提示玩家長按桌面移除。';
  }

  @override
  String
      get widget_settings_delete_saved_widget_message_delete_settings_small =>
          '已刪除小工具設定；桌面上的對應小工具已停用。';

  @override
  String get widget_settings_message_desktop_widget => '桌面小工具';

  @override
  String get widget_settings_message_character_days => '讓喜歡的角色陪妳出現在每一天。';

  @override
  String get widget_settings_message_small => '我的小工具';

  @override
  String get widget_settings_message_desktop_widget_variant_b => '還沒有桌面小工具';

  @override
  String get widget_settings_message_character_reminder =>
      '選一個喜歡的角色，讓他的提醒、貼文或狀態出現在桌面上。';

  @override
  String widget_settings_message_size(Object value1) {
    return '$value1尺寸';
  }

  @override
  String get widget_settings_tooltip => '新增到桌面';

  @override
  String get widget_settings_tooltip_small => '編輯小工具';

  @override
  String get widget_settings_tooltip_delete_small => '刪除小工具';

  @override
  String get widget_settings_message_desktop_widget_variant_c => '新增桌面小工具';

  @override
  String get widget_settings_message_character_photo_content_select_small =>
      '每個小工具都可以獨立選擇角色、角色照片與顯示內容，也可以同時放多個角色在桌面上。';

  @override
  String get widget_settings_desktop_type_selection_message_select_small =>
      '選擇小工具';

  @override
  String get widget_settings_desktop_type_selection_message_select =>
      '先選擇妳想放到桌面的陪伴方式。';

  @override
  String
      get widget_settings_go_to_photo_step_message_try_again_later_failed_load_character_photo =>
          '角色照片載入失敗，請稍後再試。';

  @override
  String get widget_settings_message_character_select => '選擇角色';

  @override
  String get widget_settings_message_character_friend_days =>
      '只顯示妳已加好友或曾經聊過天的角色。';

  @override
  String get widget_settings_hint_character_search => '搜尋角色';

  @override
  String get widget_settings_message_try_again_later_failed_load_character =>
      '角色載入失敗，請稍後再試。';

  @override
  String get widget_settings_message_current_character_chat_friend_add =>
      '目前沒有符合的角色。先和角色聊聊天，或把他加入好友吧。';

  @override
  String get widget_settings_message_character_photo_select => '下一步・選擇角色照片';

  @override
  String
      get widget_settings_desktop_photo_selection_message_character_photo_select =>
          '選擇角色照片';

  @override
  String
      widget_settings_desktop_photo_selection_message_current_affection_unlocked_photo(
          Object value1) {
    return '目前好感度 $value1・已解鎖的照片可以直接使用。';
  }

  @override
  String
      get widget_settings_desktop_photo_selection_message_current_character_photo =>
          '這個角色目前沒有可用照片。';

  @override
  String
      widget_settings_desktop_photo_selection_message_required_affection_unlock_photo(
          Object value1) {
    return '需要好感度 $value1 才能解鎖這張照片。';
  }

  @override
  String get widget_settings_message_photo_public => '公開照片';

  @override
  String widget_settings_message_unlock(Object value1) {
    return '好感 $value1 解鎖';
  }

  @override
  String widget_settings_message_unlocked(Object value1) {
    return '已解鎖・好感 $value1';
  }

  @override
  String get widget_settings_message_content_settings => '下一步・設定顯示內容';

  @override
  String get widget_settings_open_preview_message_player_select =>
      '請先選擇一個玩家建立的事件／待辦。';

  @override
  String get widget_settings_pick_custom_memo_event_message_login_account =>
      '請先登入帳號。';

  @override
  String
      get widget_settings_pick_custom_memo_event_message_memo_current_character =>
          '這個角色目前還沒有建立任何事件／備忘錄。';

  @override
  String get widget_settings_pick_custom_memo_event_message_player_select =>
      '選擇玩家建立的事件';

  @override
  String get widget_settings_message_try_again_later_failed_load =>
      '事件讀取失敗，請稍後再試。';

  @override
  String get widget_settings_message_content_settings_variant_b => '設定顯示內容';

  @override
  String get widget_settings_subtitle_content => '調整妳想在桌面上看到的內容。';

  @override
  String get widget_settings_message_small_variant_b => '下一步・預覽小工具';

  @override
  String get widget_settings_title => '貼文顯示';

  @override
  String get widget_settings_title_variant_b => '顯示貼文圖片';

  @override
  String get widget_settings_title_variant_c => '顯示心動數';

  @override
  String get widget_settings_title_comment => '顯示留言數';

  @override
  String get widget_settings_title_variant_d => '隱私與陪伴';

  @override
  String get widget_settings_title_variant_e => '隱私模式';

  @override
  String get widget_settings_subtitle_period_character =>
      '桌面只顯示角色關心，不直接寫出生理期資訊。';

  @override
  String get widget_settings_title_variant_f => '詳細模式';

  @override
  String get widget_settings_subtitle_end => '可顯示快到了、進行中或剛結束等週期狀態。';

  @override
  String get widget_settings_title_variant_g => '顯示週期狀態';

  @override
  String get widget_settings_title_time => '顯示時間';

  @override
  String get widget_settings_title_update => '更新方式';

  @override
  String get widget_settings_message_update_days => '每天更新一次';

  @override
  String get widget_settings_message_update => '每次打開 App 後更新';

  @override
  String get widget_settings_text_update => '打開 App 後更新';

  @override
  String get widget_settings_title_content => '紀念日內容';

  @override
  String get widget_settings_title_days => '相遇天數';

  @override
  String get widget_settings_subtitle_character_today_days => '顯示妳和角色認識到今天的天數。';

  @override
  String get widget_settings_subtitle_character_birthday => '顯示距離角色生日還有多久。';

  @override
  String get widget_settings_title_player => '玩家建立的事件／待辦';

  @override
  String get widget_settings_message_memo_character_select_reminder =>
      '從這個角色的備忘錄／提醒中選擇一個事件或待辦。';

  @override
  String widget_settings_message_selected(Object _selectedMemoContent) {
    return '已選：$_selectedMemoContent';
  }

  @override
  String get widget_settings_message_select => '最多選擇 3 項';

  @override
  String get widget_settings_message_character => '角色狀態最多顯示 3 項。';

  @override
  String get widget_settings_message_small_variant_c => '預覽小工具';

  @override
  String get widget_settings_title_confirm => '最後確認';

  @override
  String get widget_settings_subtitle_large => '先看看放到桌面上大概會長什麼樣子。';

  @override
  String get widget_settings_title_size => '尺寸';

  @override
  String get widget_settings_title_variant_h => '版型';

  @override
  String get widget_settings_label_photo => '滿版照片';

  @override
  String get widget_settings_label_character => '角色卡式';

  @override
  String get widget_settings_message_sync => '正在同步…';

  @override
  String get widget_settings_message_desktop_widget_add => '加入桌面小工具';

  @override
  String get widget_settings_sample_lines_message_today_end => '「今天比預想中早一點結束。」';

  @override
  String get widget_settings_sample_lines_message_days => '「這幾天別太勉強自己。」';

  @override
  String get widget_settings_sample_lines_message_period => '生理期進行中';

  @override
  String get widget_settings_sample_lines_message_today => '「今天多休息一點。」';

  @override
  String get widget_settings_sample_lines_message_today_variant_b =>
      '「今天也別忘了好好吃飯。」';

  @override
  String get widget_settings_sample_lines_label_birthday_countdown => '距離他的生日';

  @override
  String get widget_settings_sample_lines_label_days => '還有 12 天';

  @override
  String get widget_settings_sample_lines_label_days_variant_b => '128 天';

  @override
  String get widget_settings_sample_lines_message_mood => '心情｜有點疲倦';

  @override
  String get widget_settings_sample_lines_message_end => '狀態｜剛結束工作';

  @override
  String get widget_settings_sample_lines_message => '地點｜公司樓下';

  @override
  String get widget_settings_sample_lines_message_variant_b => '關係｜戀人';

  @override
  String get widget_settings_sample_lines_message_variant_c => '衣著｜淺灰色針織衫';

  @override
  String get widget_settings_sample_lines_message_days_variant_b => '天氣｜微涼';

  @override
  String get widget_settings_sample_lines_message_variant_d => '想法｜想早點見到妳';

  @override
  String get widget_settings_sample_lines_message_variant_e => '動作｜正在收拾桌面';

  @override
  String get widget_settings_sample_lines_message_affection => '好感度｜安定而親近';

  @override
  String get edit_profile_message => '個人裝扮';

  @override
  String get edit_profile_message_current => '目前未使用';

  @override
  String
      get event_memory_character_load_characters_message_login_character_select =>
          '請先登入後再選擇角色';

  @override
  String get event_memory_character_center_message_memory_select =>
      '選擇想一起留下這段回憶的人';

  @override
  String get event_memory_character_center_message_character_friend_add =>
      '只有你自己建立的角色，以及已加入好友的角色會出現在這裡。';

  @override
  String get event_memory_character_center_message_current_character_select =>
      '目前沒有可以選擇的角色';

  @override
  String
      get event_memory_character_center_message_public_character_character_friend_add =>
          '建立自己的角色，或先將喜歡的公開角色加入好友。';

  @override
  String get event_memory_character_message_character_select => '請先選擇角色';

  @override
  String event_memory_character_message_continue(Object value1) {
    return '與 $value1 繼續';
  }

  @override
  String get event_memory_character_card_message_private => '我的・私人';

  @override
  String get event_memory_character_error_label_load_again => '重新讀取';

  @override
  String
      get event_memory_collection_show_collection_intro_if_needed_message_collection =>
          '拾光收藏';

  @override
  String
      get event_memory_collection_show_collection_intro_if_needed_message_collection_content =>
          '這裡是收藏列表，可以看看自己所有收藏的內容';

  @override
  String get event_memory_collection_text_collection_login => '請先登入後查看收藏';

  @override
  String get event_memory_collection_message_memory => '回憶';

  @override
  String get event_memory_collection_message_chat_background => '聊天室背景';

  @override
  String get event_memory_collection_message_avatar_frame_collection =>
      '還沒有收藏頭像框喔';

  @override
  String get event_memory_collection_message_avatar_frame =>
      '之後獲得的限定頭像框會出現在這裡。';

  @override
  String get event_memory_collection_message_collection_sticker => '還沒有收藏貼紙喔';

  @override
  String get event_memory_collection_message_sticker => '之後收集到的貼紙都會放在這裡。';

  @override
  String get event_memory_collection_message_collection_chat_background =>
      '還沒有收藏聊天室背景喔';

  @override
  String get event_memory_collection_message_chat_background_variant_b =>
      '之後獲得的限定聊天室背景會出現在這裡。';

  @override
  String get event_memory_collection_tab_title_collection_temporary =>
      '暫時讀不到收藏';

  @override
  String get event_memory_collection_tab_title_collection_memory => '還沒有收藏回憶喔';

  @override
  String get event_memory_collection_tab_subtitle_limited_memory_complete =>
      '完成限定回憶後，可以把喜歡的片段留在這裡。';

  @override
  String get event_memory_collection_item_card_label => '限定物品';

  @override
  String get event_memory_collection_confirm_delete_owned_item_message_delete =>
      '刪除限定物品？';

  @override
  String
      event_memory_collection_confirm_delete_owned_item_message_after_delete_unavailable(
          Object _itemTypeLabel) {
    return '刪除後將無法再使用這個$_itemTypeLabel，';
  }

  @override
  String
      get event_memory_collection_confirm_delete_owned_item_message_collection =>
          '也不會再出現在「拾光收藏」中。\n\n';

  @override
  String
      get event_memory_collection_confirm_delete_owned_item_message_unavailable =>
          '這代表你將放棄這次取得的限定物品，且此操作無法復原。\n\n';

  @override
  String
      event_memory_collection_confirm_delete_owned_item_message_delete_variant_b(
          Object value1) {
    return '確定要刪除「$value1」嗎？';
  }

  @override
  String
      get event_memory_collection_confirm_delete_owned_item_message_delete_variant_c =>
          '已刪除限定物品';

  @override
  String
      get event_memory_collection_confirm_delete_owned_item_message_not_found_delete =>
          '找不到這個限定物品，可能已經刪除了';

  @override
  String
      get event_memory_collection_confirm_delete_owned_item_message_collection_current_delete =>
          '這個收藏目前不能刪除';

  @override
  String get event_memory_collection_show_preview_message => '圖片準備中';

  @override
  String get event_memory_collection_show_preview_message_failed_load =>
      '圖片載入失敗';

  @override
  String get event_memory_collection_save_to_gallery_message_save_current =>
      '網頁版目前不支援直接儲存到手機相簿';

  @override
  String get event_memory_collection_save_to_gallery_message_save_memory =>
      '需要相簿權限才能儲存這段回憶';

  @override
  String get event_memory_collection_save_to_gallery_message_memory =>
      '回憶圖片還沒準備好，請再試一次';

  @override
  String get event_memory_collection_save_to_gallery_message_failed_memory =>
      '產生回憶圖片失敗';

  @override
  String get event_memory_collection_save_to_gallery_message_save =>
      '已儲存到手機相簿 ♡';

  @override
  String
      get event_memory_collection_save_to_gallery_message_save_confirm_failed =>
          '儲存失敗，請確認相簿權限後再試一次';

  @override
  String
      get event_memory_collection_delete_collection_title_collection_cancel =>
          '取消收藏？';

  @override
  String
      get event_memory_collection_delete_collection_message_collection_cancel_memory =>
          '取消收藏後，這段回憶將不會再出現在「拾光收藏」中。\n\n確定要取消收藏嗎？';

  @override
  String
      get event_memory_collection_delete_collection_message_try_again_later_collection_cancel_failed =>
          '取消收藏失敗，請稍後再試';

  @override
  String get event_memory_collection_message_collection_memory => '回憶收藏';

  @override
  String get event_memory_collection_label_play => '再次播放';

  @override
  String get event_memory_collection_label_save => '正在儲存…';

  @override
  String get event_memory_collection_label_save_variant_b => '儲存到手機相簿';

  @override
  String get event_memory_collection_collected_card_message_limited_memory =>
      '戀戀拾光・限定回憶';

  @override
  String get event_memory_collection_create_state_message_end_story =>
      '有些瞬間，\n並不會因為故事結束而消失。';

  @override
  String get event_memory_collection_text_collection => '這段收藏沒有可重播的 Scene';

  @override
  String get event_memory_collection_message => '略過';

  @override
  String get event_memory_collection_message_end => '點擊結束';

  @override
  String get event_memory_collection_message_continue => '點擊繼續';

  @override
  String get event_memory_collection_message_variant_b => '點擊顯示全文';

  @override
  String get event_memory_collection_collected_label_collection => '剛剛收藏';

  @override
  String get event_memory_collection_collected_item_label_collection_date =>
      '收藏日期未記錄';

  @override
  String event_memory_collection_collected_item_label_collection(
      Object day, Object month, Object value1) {
    return '收藏於 $value1/$month/$day';
  }

  @override
  String get event_memory_text_not_found_event => '找不到活動資料';

  @override
  String get event_memory_message_limited_memory_failed_load => '限定回憶讀取失敗';

  @override
  String get event_memory_as_map_label_unlocked => '已解鎖';

  @override
  String event_memory_as_map_label_unlock(Object currencyIcon,
      Object currencyName, Object currentValue, Object requiredValue) {
    return '累積 $currencyIcon $requiredValue $currencyName 解鎖（$currentValue / $requiredValue）';
  }

  @override
  String get event_memory_as_map_label_unlock_task_event_complete =>
      '完成指定活動任務後解鎖';

  @override
  String get event_memory_as_map_label_redeem_unlock_event => '兌換指定活動商品後解鎖';

  @override
  String get event_memory_as_map_label_unlock_variant_b => '尚未解鎖';

  @override
  String get event_memory_hero_message => '把只屬於你們的片段，留在這個季節裡。';

  @override
  String event_memory_hero_message_limited_memory(
      Object totalCount, Object unlockedCount) {
    return '限定回憶  $unlockedCount / $totalCount';
  }

  @override
  String get event_memory_status_label_unlocked => '已解鎖・尚未觀看';

  @override
  String get event_memory_status_label => '已觀看';

  @override
  String get event_memory_status_label_collection => '已收藏';

  @override
  String get event_memory_footer_label_memory_start => '可以開始這段回憶';

  @override
  String get event_memory_footer_label => '可以再次觀看';

  @override
  String get event_memory_footer_label_collection => '已收藏至拾光收藏';

  @override
  String get event_memory_empty_message_limited_memory_event_public =>
      '這次活動還沒有公開限定回憶';

  @override
  String get event_memory_performance_finish_message_memory => '這段回憶，留下來了。';

  @override
  String get event_memory_performance_finish_message_save_collection =>
      '收藏會保留在遊戲內；只有儲存到手機相簿時，才會向系統要求相簿權限。';

  @override
  String get event_memory_performance_finish_message => '處理中…';

  @override
  String get event_memory_performance_finish_message_collection_memory =>
      '收藏這段回憶';

  @override
  String
      get event_memory_performance_confirm_uncollect_memory_message_collection_cancel_memory_again_remove =>
          '取消後，這段回憶會從「拾光收藏」中移除。之後仍然可以重新觀看並再次收藏。';

  @override
  String
      get event_memory_performance_uncollect_memory_message_collection_login =>
          '請先登入後再管理收藏';

  @override
  String
      get event_memory_performance_collect_memory_message_collection_login_memory =>
          '請先登入後再收藏這段回憶';

  @override
  String
      get event_memory_performance_collect_memory_message_collection_memory =>
          '已收藏這段回憶 ♡';

  @override
  String
      get event_memory_performance_collect_memory_message_try_again_later_collection_failed =>
          '收藏失敗，請稍後再試';

  @override
  String get event_memory_performance_text_panel_message_complete => '點擊完成';

  @override
  String get event_memory_performance_build_performance_message => '跳過';

  @override
  String get event_memory_performance_text_play => '沒有可播放的 Scene';

  @override
  String get event_memory_profile_change_profile_message_profile => '更換拾光檔案';

  @override
  String get event_memory_profile_message_profile_confirm => '確認拾光檔案';

  @override
  String get event_memory_profile_center_text_profile_not_found =>
      '找不到可使用的拾光檔案';

  @override
  String get event_memory_profile_center_message_memory => '這段回憶，會以誰的身分留下？';

  @override
  String get event_memory_profile_center_message_profile_character_start =>
      '已優先使用你與這個角色最近使用的拾光檔案，也可以在開始前更換。';

  @override
  String event_memory_profile_center_message(Object value1) {
    return '將以「$value1」與';
  }

  @override
  String event_memory_profile_center_message_memory_variant_b(Object value1) {
    return '「$value1」留下這段回憶';
  }

  @override
  String get event_memory_profile_center_label_memory_start => '開始回憶';

  @override
  String get event_message_failed_load => '活動資料讀取失敗';

  @override
  String get event_message_not_found => '找不到這個活動';

  @override
  String get event_remaining_label => '活動進行中';

  @override
  String event_remaining_label_days(Object value1) {
    return '剩餘 $value1 天';
  }

  @override
  String event_remaining_label_hours(Object value1) {
    return '剩餘 $value1 小時';
  }

  @override
  String get event_remaining_label_end => '即將結束';

  @override
  String get event_balance_pill_tooltip_back => '返回';

  @override
  String event_claim_task_message_claim_current(
      Object currency, Object reward, Object value1, Object value2) {
    return '已領取 $value1 $reward $value2，目前共有 $currency';
  }

  @override
  String get event_claim_task_message_reward_claim => '獎勵已領取';

  @override
  String get event_claim_task_message_claim_failed => '領取失敗';

  @override
  String get event_claim_task_message_task_claim => '這個任務已經領取過了';

  @override
  String get event_claim_task_message_incomplete_task => '任務尚未完成';

  @override
  String get event_task_list_label_task_load => '讀取任務中…';

  @override
  String get event_task_list_label_task_current => '目前沒有任務';

  @override
  String get event_task_list_label_task_login_progress => '登入後即可查看活動任務進度';

  @override
  String get event_milestone_progress_label_reward_load => '讀取累積獎勵中…';

  @override
  String get event_milestone_progress_label_reward_current => '目前沒有累積獎勵';

  @override
  String event_build_with_total_message_current(Object totalEarned) {
    return '目前  $totalEarned';
  }

  @override
  String get event_progress_ref_message_redeem_confirm => '確認兌換';

  @override
  String event_progress_ref_message_redeem_flowers(
      Object itemName, Object price, Object rewardAmount, Object value1) {
    return '要使用 $value1 $price 兌換「$itemName」嗎？\n\n兌換後可獲得 $rewardAmount 花花。';
  }

  @override
  String event_progress_ref_message_redeem(
      Object itemName, Object price, Object value1) {
    return '要使用 $value1 $price 兌換「$itemName」嗎？';
  }

  @override
  String event_progress_ref_message_redeem_success_flowers(
      Object returnedReward) {
    return '兌換成功！獲得 $returnedReward 花花';
  }

  @override
  String event_progress_ref_message_event_collection_redeem_success_add(
      Object itemName) {
    return '兌換成功！「$itemName」已加入活動收藏';
  }

  @override
  String get event_progress_ref_message_redeem_failed => '兌換失敗';

  @override
  String get event_progress_ref_message_redeem_variant_b => '這個商品已經兌換過了';

  @override
  String get event_progress_ref_message_insufficient => '貨幣不足';

  @override
  String event_progress_ref_message_insufficient_variant_b(Object value1) {
    return '$value1不足';
  }

  @override
  String get event_progress_ref_message_redeem_variant_c => '兌換';

  @override
  String get event_progress_ref_message_redeem_variant_d => '已兌換';

  @override
  String event_message_redeem_flowers(Object rewardAmount) {
    return '兌換後可獲得 $rewardAmount 花花';
  }

  @override
  String event_message_redeem(Object redeemedCount) {
    return '已兌換 $redeemedCount 次';
  }

  @override
  String get event_message_event_shop_login => '登入後即可使用活動商店';

  @override
  String get event_message_redeem_current => '目前沒有可兌換商品';

  @override
  String event_shop_item_card_message_flowers(Object rewardAmount) {
    return '可獲得 $rewardAmount 花花';
  }

  @override
  String get event_message_insufficient => '不足';

  @override
  String get notification_message_player => '玩家附加圖片';

  @override
  String notification_message_qixi_letter(Object value1) {
    return '來自 $value1 的七夕信';
  }

  @override
  String recommendation_remaining_label_days(Object value1) {
    return '剩 $value1 天';
  }

  @override
  String recommendation_remaining_label_hours(Object value1) {
    return '剩 $value1 小時';
  }

  @override
  String get settings_subtitle_character_days => '讓喜歡的角色陪妳出現在每一天';

  @override
  String moment_notification_comment_on_character_post(
      Object authorName, Object commentText, Object senderNickname) {
    return '$senderNickname給$authorName留了話：「$commentText」';
  }

  @override
  String get inbox_content_text_message_customer_service_message_send =>
      '已送出的客服信件';

  @override
  String get character_edit_relationship_none_label => '无';

  @override
  String get auth_cancel_account_deletion_failed => '取消刪除帳號失敗，請稍後再試';

  @override
  String get auth_delete_account_failed => '刪除帳號失敗';

  @override
  String get auth_request_account_deletion_failed => '申請刪除帳號失敗，請稍後再試';

  @override
  String get theme_font_shiguang_serif => '拾光宋體';

  @override
  String get theme_font_clean_sans => '清雅黑體';

  @override
  String get theme_font_system => '系統字體';

  @override
  String get theme_font_shiguang_serif_description => '文青柔和，適合沉浸閱讀';

  @override
  String get theme_font_clean_sans_description => '清楚俐落，長時間閱讀較輕鬆';

  @override
  String get theme_font_system_description => '跟隨手機系統預設字體';

  @override
  String get font_selection_serif_name => '思源宋體';

  @override
  String get font_selection_sans_name => '思源黑體';

  @override
  String get font_selection_system_name => '系統字體';

  @override
  String get font_selection_serif_description => '典雅的襯線字體，適合沉浸閱讀。';

  @override
  String get font_selection_sans_description => '清晰柔和的無襯線字體。';

  @override
  String get font_selection_system_description => '使用裝置預設字體。';

  @override
  String get font_selection_preview_sentence => '與你喜歡的他，再次寫下屬於你們的故事。';

  @override
  String get avatar_frame_error_generic => '錯誤';

  @override
  String get avatar_frame_sign_in_required => '請先登入';

  @override
  String get avatar_frame_default_name => '活動頭像框';

  @override
  String get background_exclusive_photos_tab => '專屬照片';

  @override
  String get background_world_sign_in_chat => '請先登入並進入世界聊天室';

  @override
  String get background_world_photo_load_error => '錯誤';

  @override
  String get background_world_no_photos => '目前尚無可選擇的世界照片';

  @override
  String get background_world_cover => '世界觀封面';

  @override
  String get background_world_cover_confirm => '要將世界觀封面設為這個聊天室的背景嗎？';

  @override
  String get background_world_default_limited => '限定背景';

  @override
  String get background_world_default_character => '角色';

  @override
  String get background_world_no_character_photos => '尚無可使用的角色照片';

  @override
  String background_world_unlock_required(int count) {
    return '需要 $count 好感度才能解鎖';
  }

  @override
  String background_world_character_confirm(String name) {
    return '要把「$name」的照片設為世界聊天室背景嗎？';
  }

  @override
  String background_world_affection_count(int count) {
    return '$count 好感度';
  }

  @override
  String get reply_selection => '回覆選擇';

  @override
  String get chat_home_character_tab => '角色聊天';

  @override
  String get chat_home_world_tab => '開放世界';

  @override
  String get chat_home_world_error_generic => '錯誤';

  @override
  String get chat_home_world_pinned => '已置頂世界觀聊天室';

  @override
  String get chat_home_world_deleted => '開放世界聊天室與對話紀錄已刪除';

  @override
  String get chat_home_world_action_done => '操作完成';

  @override
  String get chat_home_world_rename_title => '為這段記憶命名';

  @override
  String chat_home_world_delete_confirm(String name) {
    return '確定刪除「$name」的開放世界聊天紀錄？\n\n這將永久刪除對話、劇情摘要、人物關係和備忘錄，無法復原。創作者公開的世界設定不會受到影響。';
  }

  @override
  String get chat_home_world_empty_title => '還沒有開放世界聊天紀錄';

  @override
  String get chat_home_world_empty_desc => '進入開放世界並開始遊玩後，聊天紀錄就會顯示在這裡。';

  @override
  String get chat_home_world_unnamed => '未命名世界';

  @override
  String get chat_home_world_private_test => '私人試玩';

  @override
  String get chat_home_world_no_messages => '尚無訊息';

  @override
  String get expand_features => '展開功能';

  @override
  String get chat_sticker_all => '全部';

  @override
  String get chat_mode_short_daily => '日常';

  @override
  String get chat_mode_short_story => '劇情';

  @override
  String get chat_mode_short_immersive => '沉浸';

  @override
  String get chat_mode_short_resonance => '共鳴';

  @override
  String get chat_mode_short_gemini => '閒聊';

  @override
  String get chat_theater_tool => '劇場';

  @override
  String chat_regenerate_insufficient_flowers(int cost) {
    return '花花不足，重新生成需要 $cost 朵';
  }

  @override
  String get chat_regenerate_paid_title => '付費重新生成';

  @override
  String chat_regenerate_paid_confirm(int cost) {
    return '今日免費次數已用完，本次依目前模式收取 $cost 朵花花。是否繼續？';
  }

  @override
  String get chat_generic_error => '錯誤';

  @override
  String get chat_regenerate_confirm => '確認';

  @override
  String get comment_add_photo => '加入照片';

  @override
  String get comment_error_generic => '錯誤';

  @override
  String creator_profile_report_reason_prompt(String creatorName) {
    return '請選擇檢舉「$creatorName」的原因：';
  }

  @override
  String get creator_profile_open_worlds => '開放世界';

  @override
  String get creator_profile_generic_error => '錯誤';

  @override
  String get creator_profile_refresh => '重新整理';

  @override
  String get creator_profile_no_open_worlds => '這位創作者尚未發布開放世界';

  @override
  String get creator_profile_unnamed_world => '未命名世界';

  @override
  String get creator_program_required_fields => '請填寫創作方向與申請原因。';

  @override
  String get creator_program_submitted => '申請已送出，審核約需 1～3 天。';

  @override
  String get creator_program_error => '錯誤';

  @override
  String get creator_program_login_required => '請先登入後再申請創作者計畫。';

  @override
  String get creator_program_title => '創作者計畫';

  @override
  String get creator_program_headline => '讓創作被更多人看見';

  @override
  String get creator_program_intro =>
      '只要你有公開創作，就歡迎申請加入《戀戀拾光》創作者計畫。申請送出後，官方會在 1～3 天內完成審核。';

  @override
  String get creator_program_benefits_title => '計畫福利';

  @override
  String get creator_program_benefit_dashboard =>
      '創作者後台：查看粉絲數、公開角色數、總愛心與本月新增粉絲。';

  @override
  String get creator_program_benefit_fans => '粉絲經營：可寄信、管理粉絲，並用自己的花花贈送粉絲福利。';

  @override
  String get creator_program_benefit_exposure =>
      '官方曝光：新角色有機會優先登上 IG 與遊戲內創作者推薦。';

  @override
  String get creator_program_benefit_monthly =>
      '每月創作獎勵：當月新增並公開至少 3 隻全新角色，次月可獲 520 朵花花。';

  @override
  String get creator_program_benefit_merch =>
      '實體合作：旗下角色若進入官方實體商品／禮盒合作，可依合作企劃獲得現金創作獎勵。';

  @override
  String creator_program_last_review_note(String reason) {
    return '上次審核說明：$reason';
  }

  @override
  String get creator_program_apply_heading => '申請加入';

  @override
  String get creator_program_direction_label => '創作方向';

  @override
  String get creator_program_direction_hint => '例如：現代戀愛、古風、奇幻、BL、GL…';

  @override
  String get creator_program_reason_label => '想加入創作者計畫的原因';

  @override
  String get creator_program_reason_hint => '和我們說說你想怎麼經營自己的角色與粉絲。';

  @override
  String get creator_program_social_label => '社群連結（選填）';

  @override
  String get creator_program_social_hint => 'IG、Threads、個人網站等';

  @override
  String get creator_program_submit => '送出申請';

  @override
  String get creator_program_public_character_note =>
      '送出前系統會確認帳號目前至少有 1 隻公開角色。';

  @override
  String get creator_program_status_pending => '申請審核中';

  @override
  String get creator_program_status_pending_desc =>
      '申請已送達，審核約需 1～3 天。完成後會透過戀戀信箱通知你。';

  @override
  String get creator_program_status_approved => '創作者資格已通過 🎉';

  @override
  String get creator_program_status_approved_desc =>
      '恭喜加入《戀戀拾光》創作者計畫！創作者後台、粉絲管理與推薦橫幅會在接下來的功能中與這個資格連動。';

  @override
  String get creator_program_status_suspended => '創作者資格暫停';

  @override
  String get creator_program_status_suspended_desc =>
      '目前暫時無法使用創作者專屬功能。請查看戀戀信箱中的官方通知。';

  @override
  String get creator_program_status_revoked => '創作者資格已取消';

  @override
  String get creator_program_status_revoked_desc =>
      '目前無法使用創作者專屬功能。若有疑問，可透過客服聯繫官方。';

  @override
  String get creator_program_status_title => '創作者資格狀態';

  @override
  String creator_program_current_status(String status) {
    return '目前狀態：$status';
  }

  @override
  String creator_program_official_note(String reason) {
    return '官方說明：$reason';
  }

  @override
  String get creator_dashboard_error1 => '錯誤';

  @override
  String get creator_dashboard_access_title1 => '創作者後台';

  @override
  String get creator_dashboard_status_notice_title1 => '創作者後台資格通知';

  @override
  String get creator_dashboard_apply_title1 => '申請創作者後台';

  @override
  String get creator_dashboard_access_subtitle1 => '角色遊玩數據・粉絲新增與移除・粉絲管理';

  @override
  String get creator_dashboard_pending1 => '申請已送出・官方審核中';

  @override
  String get creator_dashboard_legacy_pending1 => '申請資料待官方確認';

  @override
  String get creator_dashboard_syncing1 => '後台權限同步中，請稍後再試';

  @override
  String get creator_dashboard_suspended1 => '後台使用權限已暫停，請聯繫官方';

  @override
  String get creator_dashboard_apply_subtitle1 => '申請開通角色數據與粉絲管理工具';

  @override
  String get creator_dashboard_rejected1 => '申請未通過・可重新申請';

  @override
  String get creator_dashboard_submitted1 => '申請已送出，請等待官方審核';

  @override
  String get creator_dashboard_benefits_title1 => '創作者後台提供的功能';

  @override
  String get creator_dashboard_benefit_monthly1 =>
      '🌸 每月創作獎勵：當月新建並公開 3 位不同角色，可手動領取 300 朵花花（每月限一次）。';

  @override
  String get creator_dashboard_benefit_analytics1 =>
      '• 查看公開角色遊玩數據、粉絲總數及粉絲新增／移除紀錄';

  @override
  String get creator_dashboard_benefit_mail1 => '• 粉絲信件：單人私信與全體公告（依每日額度）';

  @override
  String get creator_dashboard_benefit_gifts1 => '• 粉絲福利：使用自己的花花贈送追蹤者';

  @override
  String get creator_dashboard_reward_note1 =>
      '須經官方審核通過；私人角色、草稿、舊角色重新公開皆不列入每月獎勵。';

  @override
  String get creator_dashboard_apply_cta1 => '點此了解並申請後台權限';

  @override
  String get creator_dashboard_my_characters1 => '我的角色';

  @override
  String get creator_dashboard_my_worlds1 => '我的開放世界';

  @override
  String get creator_dashboard_create_world1 => '創建開放世界';

  @override
  String get creator_dashboard_public_worlds1 => '已公開世界';

  @override
  String get creator_dashboard_public_worlds_hint1 => '其他玩家可以探索';

  @override
  String get creator_dashboard_private_worlds1 => '私人世界';

  @override
  String get creator_dashboard_private_worlds_hint1 => '只有自己可以查看與編輯';

  @override
  String get creator_dashboard_world_drafts1 => '世界觀草稿';

  @override
  String get creator_dashboard_world_drafts_hint1 => '尚未建立完成的世界';

  @override
  String get creator_dashboard_no_drafts1 => '目前沒有草稿';

  @override
  String get creator_dashboard_no_worlds1 => '目前沒有世界觀';

  @override
  String get creator_dashboard_unnamed_world1 => '未命名世界觀';

  @override
  String get creator_dashboard_delete_world_draft1 => '刪除世界觀草稿';

  @override
  String get creator_dashboard_private_test1 => '私人試玩';

  @override
  String get creator_dashboard_delete_world_confirm_title1 => '刪除世界觀草稿？';

  @override
  String get creator_dashboard_delete_world_confirm_body1 =>
      '刪除後無法恢復。已上傳的圖片不會一併刪除。';

  @override
  String get creator_dashboard_draft_deleted1 => '世界觀草稿已刪除';

  @override
  String get creator_dashboard_validation1 => '創作方向須為 2～100 字，申請原因須為 10～500 字';

  @override
  String get creator_dashboard_confirm_application_title1 => '確認申請創作者後台';

  @override
  String get creator_dashboard_confirm_application_body1 =>
      '申請送出後將由官方審核；通過後即可使用創作者後台。申請後台不代表簽訂合作契約。';

  @override
  String get creator_dashboard_confirm_send1 => '確認送出';

  @override
  String get creator_dashboard_form_heading1 => '申請開通戀戀拾光創作者後台';

  @override
  String get creator_dashboard_form_description1 =>
      '請簡單介紹你的創作方向，以及希望如何使用角色數據與粉絲管理功能。審核通過後即可使用創作者後台；此申請不是合作簽約。';

  @override
  String get creator_dashboard_direction_label1 => '創作方向';

  @override
  String get creator_dashboard_direction_hint1 => '例如：現代戀愛、古風、奇幻、BL、GL…';

  @override
  String get creator_dashboard_reason_label1 => '申請後台的原因';

  @override
  String get creator_dashboard_reason_hint1 => '請介紹創作經驗，以及希望使用哪些後台功能';

  @override
  String get creator_dashboard_sending1 => '送出中…';

  @override
  String get creator_dashboard_submit1 => '提交後台申請';

  @override
  String get creator_dashboard_privacy_note1 =>
      '提醒：申請不保證通過，請勿在欄位內填寫身分證字號、銀行帳號或其他敏感個資。';

  @override
  String get creator_dashboard_revoked_limit1 => '後台申請資格已達上限。如有疑問，請聯繫官方。';

  @override
  String get creator_dashboard_revoked_notice1 =>
      '創作者後台使用資格已取消。若需重新申請，請依頁面目前的開放狀態操作。';

  @override
  String get creator_support_page_title1 => '問題回報中心';

  @override
  String get creator_support_new_report1 => '新增問題回報';

  @override
  String get creator_support_error1 => '錯誤';

  @override
  String get creator_support_no_cases1 => '目前沒有回報案件';

  @override
  String get creator_support_unread1 => '未讀';

  @override
  String get creator_support_load_more1 => '載入更多';

  @override
  String get creator_support_category_label1 => '問題分類';

  @override
  String get creator_support_character_optional1 => '相關角色（選填）';

  @override
  String get creator_support_no_character1 => '無指定角色';

  @override
  String get creator_support_report_title1 => '問題標題';

  @override
  String get creator_support_report_description1 => '問題描述';

  @override
  String creator_support_select_images1(int count) {
    return '選擇截圖（$count/3，單張 2MB 以下）';
  }

  @override
  String get creator_support_images_private1 => '截圖僅限案件創作者及官方查看。';

  @override
  String get creator_support_submitting1 => '送出中…';

  @override
  String get creator_support_submit1 => '確認提交';

  @override
  String get creator_support_image_too_large1 => '圖片超過 2MB，請換一張';

  @override
  String get creator_support_fill_title_description1 => '請填寫標題及內容';

  @override
  String get creator_support_case_sent1 => '案件已送出';

  @override
  String creator_support_case_sent_partial1(int count) {
    return '案件已送出，但 $count 張截圖上傳失敗';
  }

  @override
  String get creator_support_detail_title1 => '案件詳情';

  @override
  String get creator_support_image_max1 => '單張截圖不得超過 2MB';

  @override
  String get creator_support_jpg_png_only1 => '僅支援 JPG / PNG';

  @override
  String get creator_support_reply_sent1 => '回覆已送出';

  @override
  String creator_support_reply_sent_partial1(int count) {
    return '文字已送出，但 $count 張圖片上傳失敗';
  }

  @override
  String get creator_support_empty_content1 => '內容不能為空';

  @override
  String get creator_support_recall_message1 => '收回訊息';

  @override
  String get creator_support_delete_message1 => '刪除訊息';

  @override
  String get creator_support_recall_warning1 => '雙方都會看到「此訊息已收回」，附件將無法查看。';

  @override
  String get creator_support_delete_warning1 => '只從自己的畫面隱藏，對方仍保留訊息。';

  @override
  String get creator_support_cancel1 => '取消';

  @override
  String get creator_support_confirm1 => '確定';

  @override
  String get creator_support_operation_success1 => '操作成功';

  @override
  String get creator_support_edit_message1 => '編輯訊息';

  @override
  String creator_support_recall_remaining1(int seconds) {
    return '收回訊息（剩餘 $seconds 秒）';
  }

  @override
  String get creator_support_recall_expired1 => '收回訊息（已超過 60 秒）';

  @override
  String get creator_support_case_updated1 => '案件已更新';

  @override
  String get creator_support_loading1 => '載入中…';

  @override
  String creator_support_creator_uid1(String uid) {
    return '創作者 UID：$uid';
  }

  @override
  String get creator_support_internal_note1 => '官方內部備註（創作者看不到）';

  @override
  String get creator_support_save_internal_note1 => '儲存內部備註';

  @override
  String get creator_support_case_images1 => '案件截圖';

  @override
  String get creator_support_official1 => '戀戀拾光官方';

  @override
  String get creator_support_creator1 => '創作者';

  @override
  String get creator_support_recalled1 => '此訊息已收回';

  @override
  String get creator_support_edited1 => '已編輯';

  @override
  String get creator_support_reply_hint1 => '輸入回覆……';

  @override
  String get creator_support_attach_image1 => '附加截圖（最多 3 張）';

  @override
  String get creator_support_send1 => '送出';

  @override
  String get creator_support_admin_title1 => '創作者案件管理';

  @override
  String get creator_support_new_reply1 => '新回覆';

  @override
  String get creator_support_load_more_cases1 => '載入更多案件';

  @override
  String get creator_support_image_load_error1 => '截圖讀取失敗';

  @override
  String get creator_support_edit_hint1 => '修改訊息內容';

  @override
  String get creator_support_save1 => '儲存';

  @override
  String get creator_support_status_pending1 => '待處理';

  @override
  String get creator_support_status_progress1 => '處理中';

  @override
  String get creator_support_status_waiting1 => '等待補充';

  @override
  String get creator_support_status_resolved1 => '已結案';

  @override
  String get creator_support_cat_character1 => '角色管理問題';

  @override
  String get creator_support_cat_ai1 => 'AI 角色互動異常';

  @override
  String get creator_support_cat_dashboard1 => '創作者後台問題';

  @override
  String get creator_support_cat_cooperation1 => '合作與權益問題';

  @override
  String get creator_support_cat_other1 => '其他問題';

  @override
  String get desktop_widget_size_small1 => '小';

  @override
  String get desktop_widget_size_medium1 => '中';

  @override
  String get desktop_widget_size_large1 => '大';

  @override
  String get desktop_widget_cancel1 => '取消';

  @override
  String get desktop_widget_delete1 => '刪除';

  @override
  String desktop_widget_days_remaining1(int days) {
    return '還有 $days 天';
  }

  @override
  String get desktop_widget_days_today1 => '就是今天';

  @override
  String desktop_widget_days_elapsed1(int days) {
    return '已過 $days 天';
  }

  @override
  String get desktop_widget_daily_quote1 => '今日一句';

  @override
  String get desktop_widget_update_daily1 => '每天更新一次';

  @override
  String get desktop_widget_character_birthday1 => '角色生日';

  @override
  String get desktop_widget_change1 => '更換';

  @override
  String get desktop_widget_mood1 => '心情';

  @override
  String get desktop_widget_current_state1 => '當前狀態';

  @override
  String get desktop_widget_location1 => '地點';

  @override
  String get desktop_widget_relationship1 => '關係';

  @override
  String get desktop_widget_outfit1 => '衣著';

  @override
  String get desktop_widget_weather1 => '天氣';

  @override
  String get desktop_widget_thought1 => '想法';

  @override
  String get desktop_widget_action1 => '動作';

  @override
  String get desktop_widget_affinity1 => '好感度';

  @override
  String get desktop_widget_character_status1 => '角色狀態';

  @override
  String get desktop_widget_no_posts1 => '目前還沒有角色動態';

  @override
  String get desktop_widget_crop_position1 => '調整角色位置';

  @override
  String get desktop_widget_crop_action1 => '放大／拖曳調整取景';

  @override
  String get desktop_widget_crop_hint1 => '進入調整畫面後可雙指縮放、單指拖曳，不會再帶著整個頁面一起上下跑。';

  @override
  String get desktop_widget_crop_title1 => '調整角色取景';

  @override
  String get desktop_widget_reset1 => '重設';

  @override
  String get desktop_widget_crop_instructions1 =>
      '單指拖曳調整上下左右位置；雙指縮放調整大小。框內看到的，就是桌面小工具會顯示的範圍。';

  @override
  String desktop_widget_crop_position_scale1(int x, int y, String scale) {
    return '位置：$x% / $y%　縮放：$scale×';
  }

  @override
  String get desktop_widget_apply1 => '套用';

  @override
  String get desktop_widget_just_posted1 => '剛剛更新了動態';

  @override
  String get desktop_widget_important_day1 => '重要的日子';

  @override
  String get desktop_widget_no_date1 => '尚未選擇日期';

  @override
  String get desktop_widget_first_met1 => '和他相遇';

  @override
  String get desktop_widget_error1 => '錯誤';

  @override
  String get event_memory_select_character_title1 => '選擇角色';

  @override
  String get event_memory_my_characters1 => '我的角色';

  @override
  String get event_memory_friend_characters1 => '好友角色';

  @override
  String get event_memory_friend_badge1 => '好友';

  @override
  String get event_memory_unnamed_character1 => '未命名角色';

  @override
  String get event_memory_generic_error1 => '錯誤';

  @override
  String get memory_collection_title1 => '拾光收藏';

  @override
  String get memory_collection_avatar_frames1 => '頭像框';

  @override
  String get memory_collection_stickers1 => '貼紙';

  @override
  String get memory_collection_memories1 => '回憶';

  @override
  String get memory_collection_try_again1 => '請稍後再試一次。';

  @override
  String get memory_collection_error1 => '錯誤';

  @override
  String get memory_collection_chat_background1 => '聊天室背景';

  @override
  String get memory_collection_got_it1 => '知道了';

  @override
  String get memory_collection_not_now1 => '先不要';

  @override
  String get memory_collection_confirm_delete1 => '確定刪除';

  @override
  String get memory_collection_close1 => '關閉';

  @override
  String get memory_collection_delete1 => '刪除';

  @override
  String get memory_collection_image_preparing1 => '圖片準備中';

  @override
  String get memory_collection_remove_favorite1 => '取消收藏';

  @override
  String get memory_collection_removed1 => '已取消收藏';

  @override
  String get event_memory_performance_opening1 => '有些瞬間，\n並不會因為故事結束而消失。';

  @override
  String get event_memory_performance_generic_error1 => '錯誤';

  @override
  String get event_memory_performance_collected1 => '已收藏';

  @override
  String get event_memory_performance_saving1 => '正在儲存…';

  @override
  String get event_memory_performance_save_gallery1 => '儲存到手機相簿';

  @override
  String get event_memory_performance_done1 => '完成';

  @override
  String get event_memory_performance_uncollect_title1 => '取消收藏？';

  @override
  String get event_memory_performance_not_now1 => '先不要';

  @override
  String get event_memory_performance_uncollect1 => '取消收藏';

  @override
  String get event_memory_performance_uncollected1 => '已取消收藏';

  @override
  String get event_memory_performance_login_to_collect1 => '請先登入後再收藏這段回憶';

  @override
  String get event_memory_performance_web_gallery_unsupported1 =>
      '網頁版目前不支援直接儲存到手機相簿';

  @override
  String get event_memory_performance_gallery_permission1 => '需要相簿權限才能儲存這段回憶';

  @override
  String get event_memory_performance_image_not_ready1 => '回憶圖片還沒準備好，請再試一次';

  @override
  String get event_memory_performance_gallery_saved1 => '已儲存到手機相簿';

  @override
  String get event_memory_performance_skip1 => '略過';

  @override
  String get event_memory_performance_memory_label1 => '回憶';

  @override
  String get event_memory_performance_tap_continue1 => '點擊繼續';

  @override
  String get event_memory_performance_tap_show_full1 => '點擊顯示全文';

  @override
  String get event_memory_performance_brand_limited_memory1 => '戀戀拾光・限定回憶';

  @override
  String get event_ended1 => '活動已結束';

  @override
  String get event_default_name1 => '期間限定活動';

  @override
  String get event_default_subtitle1 => '和他一起留下這個季節的特別回憶。';

  @override
  String get event_currency_default1 => '活動貨幣';

  @override
  String get event_tasks_today1 => '今日任務';

  @override
  String event_tasks_subtitle1(String currency) {
    return '完成任務，收集$currency，解鎖更多限定內容。';
  }

  @override
  String get event_milestones_title1 => '累積進度';

  @override
  String event_milestones_subtitle1(String currency) {
    return '累積$currency，領取活動限定獎勵。';
  }

  @override
  String get event_memory_title1 => '限定回憶';

  @override
  String get event_memory_subtitle1 => '留下這次活動的專屬回憶。';

  @override
  String get event_shop_title1 => '活動商店';

  @override
  String event_shop_subtitle1(String currency) {
    return '使用$currency兌換限定獎勵。';
  }

  @override
  String get event_info_title1 => '活動說明';

  @override
  String get event_info_default1 =>
      '活動期間完成指定任務即可取得活動貨幣。\n兌換的獎勵會依活動規則發放至帳號。\n活動結束後，未使用的活動貨幣將依活動規則處理。';

  @override
  String get event_generic_error1 => '錯誤';

  @override
  String get event_task_default1 => '活動任務';

  @override
  String get event_claimed1 => '已領取';

  @override
  String get event_claim1 => '領取';

  @override
  String get event_in_progress1 => '進行中';

  @override
  String get event_reward_default1 => '限定獎勵';

  @override
  String get event_product_default1 => '活動商品';

  @override
  String get event_cancel1 => '取消';

  @override
  String get event_confirm_exchange1 => '確認兌換';

  @override
  String get event_limited_product1 => '限定商品';

  @override
  String event_insufficient_currency1(String currency) {
    return '$currency不足';
  }

  @override
  String get event_close1 => '關閉';

  @override
  String event_redeemed_count_limit1(int count, int max) {
    return '已兌換 $count / $max 次';
  }

  @override
  String event_redeemed_count1(int count) {
    return '已兌換 $count 次';
  }

  @override
  String get event_redeemed1 => '已兌換';

  @override
  String get event_exchange1 => '兌換';

  @override
  String get login_account_deletion_started1 => '帳號已進入刪除程序';

  @override
  String get login_account_deletion_expired_description1 =>
      '此帳號已超過三天取消期限，無法再恢復使用。如需協助，請聯絡客服。';

  @override
  String get login_account_deletion_confirm1 => '確定';

  @override
  String get event_memory_limited_title1 => '限定回憶';

  @override
  String get moment_detail_add_photo1 => '加入照片';

  @override
  String get moment_detail_error1 => '錯誤';

  @override
  String get notification_claim_before_delete1 => '請先領取花花，再刪除禮物信件';

  @override
  String get notification_error1 => '錯誤';

  @override
  String get notification_creator_gift_already_claimed1 => '這份花花已領取過';

  @override
  String notification_creator_gift_claim_success1(Object amount) {
    return '成功領取 $amount 朵花花！';
  }

  @override
  String get notification_creator_gift_title1 => '創作者贈禮';

  @override
  String notification_creator_gift_amount1(Object amount) {
    return '$amount 朵花花';
  }

  @override
  String get notification_creator_gift_claimed1 => '已領取';

  @override
  String get notification_creator_gift_claiming1 => '領取中…';

  @override
  String get notification_creator_gift_claim_button1 => '領取花花';

  @override
  String get notification_support_subject1 => '玩家送出的標題';

  @override
  String get notification_support_content1 => '玩家送出的內容';

  @override
  String get notification_support_reported1 => '被回報的內容';

  @override
  String get notification_support_reply1 => '客服回覆';

  @override
  String get notification_share_mail1 => '分享信件';

  @override
  String get notification_original_question1 => '你原本詢問';

  @override
  String get notification_preferences_chat_title1 => '角色聊天';

  @override
  String get notification_preferences_chat_subtitle1 => '角色回覆訊息的推播';

  @override
  String get notification_preferences_moments_title1 => '新瞬間';

  @override
  String get notification_preferences_moments_subtitle1 => '關注的創作者及角色發布新貼文';

  @override
  String get notification_preferences_social_title1 => '社交通知';

  @override
  String get notification_preferences_social_subtitle1 => '按讚、留言、追蹤與角色互動';

  @override
  String get notification_preferences_announcements_title1 => '官方公告';

  @override
  String get notification_preferences_announcements_subtitle1 => '一般官方公告推播';

  @override
  String get notification_preferences_events_title1 => '活動提醒';

  @override
  String get notification_preferences_events_subtitle1 => '活動即將結束的推播';

  @override
  String get notification_preferences_save_failed1 => '通知設定儲存失敗，請稍後重試';

  @override
  String get notification_preferences_page_title1 => '通知偏好';

  @override
  String get notification_preferences_login_required1 => '請先登入帳號';

  @override
  String get notification_preferences_load_failed1 => '無法讀取通知偏好，請稍後再試';

  @override
  String get notification_preferences_footer1 =>
      '此處設定同步至同一玩家帳號的所有裝置。手機系統通知權限需在各裝置分別設定。關閉推播不會刪除遊戲內信箱或已收到的通知。';

  @override
  String get official_studio_text_0011 => '導覽已結束，但同步觀看紀錄失敗，之後可能再次顯示';

  @override
  String get official_studio_text_0021 => '請先登入帳號';

  @override
  String get official_studio_text_0031 => '合作創作者專區';

  @override
  String get official_studio_text_0041 => '說明';

  @override
  String get official_studio_text_0051 => '無法驗證合作創作者資格，請稍後再試';

  @override
  String get official_studio_text_0061 => '目前沒有官方合作創作者權限。\n如已審核通過，請聯繫官方確認開通狀態。';

  @override
  String get official_studio_text_0071 => '已認證合作創作者';

  @override
  String get official_studio_text_0081 => '歡迎回到戀戀拾光創作者專區。專屬功能將陸續開放。';

  @override
  String get official_studio_text_0091 => '專屬工具';

  @override
  String get official_studio_text_0101 => '粉絲管理';

  @override
  String get official_studio_text_0111 => '查看追蹤者、移除粉絲';

  @override
  String get official_studio_text_0121 => '創作數據';

  @override
  String get official_studio_text_0131 => '角色人氣與累計遊玩次數';

  @override
  String get official_studio_text_0141 => '粉絲信件';

  @override
  String get official_studio_text_0151 => '寄送訊息給追蹤者';

  @override
  String get official_studio_text_0161 => '粉絲福利';

  @override
  String get official_studio_text_0171 => '贈送自己的花花給追蹤者';

  @override
  String get official_studio_text_0181 => '每月創作獎勵';

  @override
  String get official_studio_text_0191 => '新建並公開 3 位角色，可領取 300 花花';

  @override
  String get official_studio_text_0201 => '專屬橫幅';

  @override
  String get official_studio_text_0211 => '設定創作者公開頁面的橫幅圖片';

  @override
  String get official_studio_text_0221 => '合作資訊';

  @override
  String get official_studio_text_0231 => '合作狀態、權益與公告';

  @override
  String get official_studio_text_0241 => '問題回報中心';

  @override
  String get official_studio_text_0251 => '提出問題、查看官方回覆與處理進度';

  @override
  String get official_studio_text_0261 => '資格驗證失敗，請稍後重試';

  @override
  String get official_studio_text_0271 => '目前沒有官方合作創作者權限';

  @override
  String get official_studio_text_0281 => '公開角色資料載入失敗';

  @override
  String get official_studio_text_0291 => '創作總覽';

  @override
  String get official_studio_text_0301 => '累計遊玩次數';

  @override
  String get official_studio_text_0311 => '目前追蹤者';

  @override
  String get official_studio_text_0321 => '暫無法取得';

  @override
  String get official_studio_text_0331 => '各公開角色';

  @override
  String get official_studio_text_0341 => '還沒有公開角色，發布後就會顯示在這裡。';

  @override
  String get official_studio_text_0351 => '未命名角色';

  @override
  String get official_studio_text_0361 => '累計遊玩次數（playCount）';

  @override
  String get official_studio_text_0371 =>
      '數據以資料庫現有欄位為準；累計遊玩次數不等於聊天訊息數、獨立玩家數或收入。';

  @override
  String get official_studio_text_0381 => '追蹤者資料載入失敗';

  @override
  String get official_studio_text_0391 => '目前還沒有追蹤者';

  @override
  String get official_studio_text_0401 => '追蹤者名單';

  @override
  String get official_studio_text_0411 => '目前顯示最多 100 位追蹤者；僅顯示公開暱稱與頭像。';

  @override
  String get official_studio_text_0421 => '移除粉絲';

  @override
  String get official_studio_text_0431 => '取消';

  @override
  String get official_studio_text_0441 => '確認移除';

  @override
  String get official_studio_text_0451 => '已移除粉絲';

  @override
  String get official_studio_text_0461 => '移除失敗，請稍後重試';

  @override
  String get official_studio_text_0471 => '玩家';

  @override
  String get official_studio_text_0481 => '無法載入公開資料';

  @override
  String get official_studio_text_0491 => '這位玩家';

  @override
  String get official_studio_text_0501 => '裁切後圖片仍過大，請使用其他圖片';

  @override
  String get official_studio_text_0511 => '橫幅已更新';

  @override
  String get official_studio_text_0521 => '圖片處理失敗，請重新選擇圖片';

  @override
  String get official_studio_text_0531 => '已移除橫幅';

  @override
  String get official_studio_text_0541 => '移除失敗';

  @override
  String get official_studio_text_0551 => '請先登入';

  @override
  String get official_studio_text_0561 => '公開頁橫幅';

  @override
  String get official_studio_text_0571 => '圖片讀取失敗';

  @override
  String get official_studio_text_0581 => '尚未設定橫幅';

  @override
  String get official_studio_text_0591 => '選擇照片後可在白色取景框內調整位置、縮放，確認後才上傳。';

  @override
  String get official_studio_text_0601 => '處理中…';

  @override
  String get official_studio_text_0611 => '選擇圖片並裁切';

  @override
  String get official_studio_text_0621 => '移除目前橫幅';

  @override
  String get official_studio_text_0631 => '無法開啟這張圖片';

  @override
  String get official_studio_text_0641 => '裁切後檔案過大，請更換照片';

  @override
  String get official_studio_text_0651 => '裁切失敗，請再試一次';

  @override
  String get official_studio_text_0661 => '調整橫幅取景';

  @override
  String get official_studio_text_0671 => '移動照片，選擇橫幅要顯示的範圍';

  @override
  String get official_studio_text_0681 => '單指拖曳位置・雙指縮放・也可以用下方滑桿';

  @override
  String get official_studio_text_0691 => '白框內的畫面，就是上傳後的橫幅（2.5：1）';

  @override
  String get official_studio_text_0701 => '縮放';

  @override
  String get official_studio_text_0711 => '重設位置';

  @override
  String get official_studio_text_0721 => '裁切中…';

  @override
  String get official_studio_text_0731 => '確認裁切並上傳';

  @override
  String get official_studio_text_0741 => '合作資格';

  @override
  String get official_studio_text_0751 => '資格確認中';

  @override
  String get official_studio_text_0761 => '目前可使用的專屬工具';

  @override
  String get official_studio_text_0771 => '粉絲管理、創作數據、粉絲信件、花花福利、每月創作獎勵及專屬橫幅。';

  @override
  String get official_studio_text_0781 =>
      '依目前系統規則，當月新建且首次公開 3 位符合資格的角色，可申請領取 300 朵花花。實際資格與核發以後端審核結果為準。';

  @override
  String get official_studio_text_0791 => '官方公告與合約';

  @override
  String get official_studio_text_0801 =>
      '合作條款以雙方實際簽署的版本與官方正式通知為準；此頁不取代合作契約。若有資格或權益相關疑問，請聯繫官方。';

  @override
  String get official_studio_text_0811 => '信件標題須在 1～100 字之間';

  @override
  String get official_studio_text_0821 => '信件內容須在 1～5000 字之間';

  @override
  String get official_studio_text_0831 => '請選擇一位追蹤者';

  @override
  String get official_studio_text_0841 => '確認寄送粉絲信件';

  @override
  String get official_studio_text_0851 => '確定寄送給目前的全部追蹤者嗎？這次將使用 1 次群發額度。';

  @override
  String get official_studio_text_0861 => '確定寄送給這位粉絲嗎？這次將使用 1 次單人私信額度。';

  @override
  String get official_studio_text_0871 => '確認寄出';

  @override
  String get official_studio_text_0881 => '已建立寄送工作；信件將由系統陸續投遞。';

  @override
  String get official_studio_text_0891 => '今日寄送額度';

  @override
  String get official_studio_text_0901 => '台灣時間每天 00:00 重置；群發一次可寄送給所有追蹤者。';

  @override
  String get official_studio_text_0911 => '全體粉絲';

  @override
  String get official_studio_text_0921 => '單一粉絲';

  @override
  String get official_studio_text_0931 => '無法取得粉絲名單';

  @override
  String get official_studio_text_0941 => '目前沒有可以寄信的粉絲';

  @override
  String get official_studio_text_0951 => '選擇追蹤者（前 100 位）';

  @override
  String get official_studio_text_0961 => '信件標題';

  @override
  String get official_studio_text_0971 => '信件內容';

  @override
  String get official_studio_text_0981 => '寫一封給粉絲的信……';

  @override
  String get official_studio_text_0991 => '提交中…';

  @override
  String get official_studio_text_1001 => '確認並寄送';

  @override
  String get official_studio_text_1011 => '寄送紀錄';

  @override
  String get official_studio_text_1021 => '還沒有寄送紀錄';

  @override
  String get official_studio_text_1031 => '排隊中';

  @override
  String get official_studio_text_1041 => '投遞中';

  @override
  String get official_studio_text_1051 => '已完成';

  @override
  String get official_studio_text_1061 => '已取消';

  @override
  String get official_studio_text_1071 => '寄送失敗';

  @override
  String get official_studio_text_1081 => '未命名信件';

  @override
  String get official_studio_text_1091 =>
      '寄送紀錄顯示近 20 筆；取消合作資格後，新的寄送與未投遞的工作都會停止。';

  @override
  String get official_studio_text_1101 => '未設定暱稱的玩家';

  @override
  String get official_studio_text_1111 => '讀取粉絲失敗，請稍後重試';

  @override
  String get official_studio_text_1121 => '花花餘額不足';

  @override
  String get official_studio_text_1131 => '稍後再說';

  @override
  String get official_studio_text_1141 => '前往商店';

  @override
  String get official_studio_text_1151 => '每位粉絲可贈送 1～1000 朵花花';

  @override
  String get official_studio_text_1161 => '每次請選擇 1～20 位粉絲';

  @override
  String get official_studio_text_1171 => '單次贈送最多 5000 朵花花';

  @override
  String get official_studio_text_1181 => '祝福文字最多 300 字';

  @override
  String get official_studio_text_1191 => '確認贈送花花';

  @override
  String get official_studio_text_1201 => '確認贈送';

  @override
  String get official_studio_text_1211 => '這筆贈送已建立，沒有重複扣點';

  @override
  String get official_studio_text_1221 => '粉絲福利・花花贈送';

  @override
  String get official_studio_text_1231 => '無法讀取花花餘額';

  @override
  String get official_studio_text_1241 => '我的花花餘額';

  @override
  String get official_studio_text_1251 => '花花從妳自己的帳戶扣除，不會由平台額外發放。';

  @override
  String get official_studio_text_1261 => '選擇粉絲（單次最多 20 位）';

  @override
  String get official_studio_text_1271 => '依玩家目前公開暱稱或 UID 搜尋；實際送出時由伺服器再次驗證。';

  @override
  String get official_studio_text_1281 => '搜尋粉絲';

  @override
  String get official_studio_text_1291 => '輸入暱稱或玩家 UID';

  @override
  String get official_studio_text_1301 => '清除搜尋';

  @override
  String get official_studio_text_1311 => '目前沒有可以贈送的粉絲';

  @override
  String get official_studio_text_1321 => '這批沒有符合的粉絲，可以繼續搜尋';

  @override
  String get official_studio_text_1331 => '找不到符合的粉絲';

  @override
  String get official_studio_text_1341 => '單次最多選擇 20 位粉絲';

  @override
  String get official_studio_text_1351 => '搜尋中…';

  @override
  String get official_studio_text_1361 => '載入更多粉絲';

  @override
  String get official_studio_text_1371 => '繼續搜尋更多粉絲';

  @override
  String get official_studio_text_1381 => '每位粉絲贈送花花';

  @override
  String get official_studio_text_1391 => '例如：10';

  @override
  String get official_studio_text_1401 => '祝福文字（選填）';

  @override
  String get official_studio_text_1411 => '預計扣除';

  @override
  String get official_studio_text_1421 =>
      '每次最多 20 位粉絲，單次最多 5000 朵。送出時先扣除創作者花花，玩家須至信箱手動領取後才會入帳。';

  @override
  String get official_studio_text_1431 => '無法讀取每月任務';

  @override
  String get official_studio_text_1441 => '讀取進度失敗，請稍後重試';

  @override
  String get official_studio_text_1451 => '確認領取創作獎勵';

  @override
  String get official_studio_text_1461 => '確定要領取本月 300 朵花花嗎？同一月份僅能領取一次。';

  @override
  String get official_studio_text_1471 => '確認領取';

  @override
  String get official_studio_text_1481 => '本月獎勵已領取';

  @override
  String get official_studio_text_1491 => '成功領取 300 朵花花！';

  @override
  String get official_studio_text_1501 => '領取失敗，請稍後重試';

  @override
  String get official_studio_text_1511 => '無法確認領取結果，請重新整理紀錄';

  @override
  String get official_studio_text_1521 => '本月';

  @override
  String get official_studio_text_1531 => '每月新建立並首次公開 3 位不同角色，手動領取 300 朵花花。';

  @override
  String get official_studio_text_1541 =>
      '規則：僅限已簽約並認證的合作創作者；當月新建、當月首次公開、目前仍公開的不同角色才計入。私人角色、草稿、舊角色重新公開均不計入。台灣時間每月重置，每月限領一次。';

  @override
  String get official_studio_text_1551 =>
      '如有重複、空白或違反創作規範的角色，官方得依合作條款暫停審查或合作資格。';

  @override
  String get official_studio_text_1561 => '歡迎加入官方合作創作者';

  @override
  String get official_studio_text_1571 => '掌握作品表現，與粉絲保持聯繫';

  @override
  String get official_studio_text_1581 => '分享花花，領取專屬創作獎勵';

  @override
  String get official_studio_text_1591 => '打造專屬頁面，隨時取得協助';

  @override
  String get official_studio_text_1601 => '妳的專屬創作空間';

  @override
  String get official_studio_text_1611 => '粉絲管理・創作數據・粉絲信件';

  @override
  String get official_studio_text_1621 => '粉絲福利・每月創作獎勵';

  @override
  String get official_studio_text_1631 => '專屬橫幅・合作資訊・問題回報';

  @override
  String get official_studio_text_1641 =>
      '歡迎來到《戀戀拾光》官方合作創作者專區。這裡整合了創作管理、粉絲互動、專屬福利及合作資訊，讓妳能更方便地經營自己的角色與創作。';

  @override
  String get official_studio_text_1651 =>
      '妳可以查看追蹤者、管理粉絲名單，並了解公開角色的遊玩次數與作品表現。也可以透過粉絲信件，向一位粉絲或所有追蹤者傳達訊息。';

  @override
  String get official_studio_text_1661 =>
      '可以將自己帳戶中的花花贈送給粉絲，傳遞一份小小心意。另外，每月新建並首次公開符合資格的角色，還有機會領取專屬創作獎勵。';

  @override
  String get official_studio_text_1671 =>
      '上傳專屬橫幅，打造屬於自己的創作者頁面。合作相關規範與權益可以在「合作資訊」查看；遇到問題，也可以透過「問題回報中心」聯繫官方。';

  @override
  String get official_studio_text_1681 => '只有符合官方合作資格的創作者，才能使用這裡的專屬功能。';

  @override
  String get official_studio_text_1691 => '粉絲信件設有每日寄送額度，使用前請留意頁面中的額度說明。';

  @override
  String get official_studio_text_1701 =>
      '贈送花花會扣除自己的餘額；每月創作獎勵依現行活動規則與系統審核結果發放。';

  @override
  String get official_studio_text_1711 => '未來新增的創作者專屬功能，也會陸續在這裡開放。';

  @override
  String get official_studio_text_1721 => '創作者專區導覽';

  @override
  String get official_studio_text_1731 => '略過';

  @override
  String get official_studio_text_1741 => '上一步';

  @override
  String get official_studio_text_1751 => '完成';

  @override
  String get official_studio_text_1761 => '下一步';

  @override
  String official_studio_text_1771(String name) {
    return '確定將「$name」移出追蹤者名單嗎？對方將不再追蹤你，但未來仍可再次追蹤。';
  }

  @override
  String official_studio_text_1781(int count) {
    return '單人私信：$count / 30 封';
  }

  @override
  String official_studio_text_1791(int count) {
    return '全體粉絲群發：$count / 5 次';
  }

  @override
  String official_studio_text_1801(int count) {
    return '贈送成功！$count 朵花花已寄到粉絲信箱，等待領取。';
  }

  @override
  String official_studio_text_1811(int count) {
    return '$count 朵 🌸';
  }

  @override
  String official_studio_text_1821(int count) {
    return '$count 位';
  }

  @override
  String official_studio_text_1831(int count) {
    return '$count 朵';
  }

  @override
  String official_studio_text_1841(String month) {
    return '$month 創作獎勵';
  }

  @override
  String official_studio_text_1851(int count) {
    return '本月進度：$count / 3 位';
  }

  @override
  String official_studio_text_1861(int count) {
    return '尚差 $count 位公開角色';
  }

  @override
  String official_studio_text_1871(int count) {
    return '花花餘額不足，尚缺 $count 朵';
  }

  @override
  String get official_studio_text_1881 => '讀取信件額度失敗，請稍後重試';

  @override
  String get official_studio_text_1891 => '寄送未確認成功，請檢查紀錄后重試';

  @override
  String get official_studio_text_1901 => '連線失敗，請確認紀錄后再重試';

  @override
  String get official_studio_text_1911 => '贈送未確認成功，請先查詢紀錄再重試。';

  @override
  String official_studio_text_1921(int balance, int total, int missing) {
    return '目前餘額：$balance 朵\n本次需要：$total 朵\n尚缺少：$missing 朵\n\n可以前往商店補充花花。';
  }

  @override
  String official_studio_text_1931(int followers, int amount, int total) {
    return '即將贈送給 $followers 位粉絲，每人 $amount 朵，共扣除 $total 朵花花。\n贈送完成後無法自行撤回。';
  }

  @override
  String official_studio_text_1941(String mode, String status, int count) {
    return '$mode · $status · 已投遞 $count 人';
  }

  @override
  String get official_studio_text_1951 => '公開角色';

  @override
  String get official_studio_text_1961 => '讀取中…';

  @override
  String get official_studio_text_1971 => '選擇粉絲';

  @override
  String get official_studio_text_1981 => '本月已領取';

  @override
  String get preference_selection_title1 => '選擇你喜歡的角色類型';

  @override
  String get preference_selection_description1 =>
      '挑選 3～5 個你感興趣的標籤，讓我們推薦更合你心意的角色。';

  @override
  String get preference_selection_recommendation_note1 =>
      '這些偏好只用於改善推薦，你之後仍可以探索其他類型的角色。';

  @override
  String get preference_selection_selected1 => '已選擇';

  @override
  String get preference_selection_start1 => '開始探索';

  @override
  String preference_selection_max_error1(int count) {
    return '最多只能選擇 $count 個標籤';
  }

  @override
  String get preference_selection_save_failed1 => '儲存偏好失敗，請稍後再試';

  @override
  String get preference_group_personality1 => '性格氣質';

  @override
  String get preference_group_relationship_age1 => '關係・年齡感';

  @override
  String get preference_group_story1 => '故事氛圍';

  @override
  String get preference_tag_gentle1 => '溫柔';

  @override
  String get preference_tag_cold1 => '高冷';

  @override
  String get preference_tag_scheming1 => '腹黑';

  @override
  String get preference_tag_tsundere1 => '傲嬌';

  @override
  String get preference_tag_loyal1 => '忠犬';

  @override
  String get preference_tag_yandere1 => '病嬌';

  @override
  String get preference_tag_mysterious1 => '神秘';

  @override
  String get preference_tag_healing1 => '治癒';

  @override
  String get preference_tag_gap_moe1 => '反差感';

  @override
  String get preference_tag_older1 => '年上';

  @override
  String get preference_tag_younger1 => '年下';

  @override
  String get preference_tag_ceo1 => '霸總';

  @override
  String get preference_tag_school1 => '校園';

  @override
  String get preference_tag_workplace1 => '職場';

  @override
  String get preference_tag_ancient1 => '古風';

  @override
  String get preference_tag_nonhuman1 => '非人';

  @override
  String get private_label1 => '私密';

  @override
  String get profile_page_world_tab1 => '開放世界';

  @override
  String get profile_page_login_required1 => '請先登入';

  @override
  String get profile_page_world_load_failed1 => '讀取世界觀失敗，請稍後再試';

  @override
  String get profile_page_my_worlds1 => '我的開放世界';

  @override
  String get profile_page_create_world1 => '建立世界觀';

  @override
  String get profile_page_worlds_empty1 => '還沒有建立開放世界';

  @override
  String get profile_page_worlds_empty_hint1 => '建立妳的第一個世界觀吧';

  @override
  String get profile_page_world_untitled1 => '未命名世界觀';

  @override
  String get profile_page_world_public1 => '公開';

  @override
  String get profile_page_world_private1 => '私人';

  @override
  String profile_page_world_character_count1(int count) {
    return '$count 位人物';
  }

  @override
  String get profile_page_world_enter_chat1 => '進入聊天';

  @override
  String get profile_page_world_edit1 => '編輯';

  @override
  String get profile_page_create_character1 => '創建角色';

  @override
  String get profile_page_event_frame_default1 => '活動頭像框';

  @override
  String get public_worlds_explore_title1 => '探索公開世界';

  @override
  String get public_worlds_search_tooltip1 => '搜尋開放世界';

  @override
  String get public_worlds_load_failed1 => '公開世界暫時無法載入';

  @override
  String get public_worlds_refresh1 => '重新整理';

  @override
  String get public_worlds_empty1 => '公開世界正在準備中，敬請期待';

  @override
  String get public_worlds_unnamed1 => '未命名世界';

  @override
  String get world_explore_subtitle1 => '走進不同的世界，探索不一樣的旅程';

  @override
  String get settings_notification_preferences_title1 => '通知偏好';

  @override
  String get settings_notification_preferences_subtitle1 => '設定想收到的通知類型，跨裝置同步';

  @override
  String get settings_admin_section1 => '管理';

  @override
  String get settings_admin_dashboard1 => '管理後台';

  @override
  String get settings_admin_tools_subtitle1 => '拾光內部管理工具';

  @override
  String get world_chat_back1 => '返回';

  @override
  String get world_chat_mode_tooltip1 => '回覆模式（AI 與扣花尚未串接）';

  @override
  String get world_chat_menu1 => '世界觀選單';

  @override
  String get world_chat_mode_story1 => '劇情';

  @override
  String get world_chat_mode_immersive1 => '沉浸';

  @override
  String get world_chat_mode_resonance1 => '共鳴';

  @override
  String get world_chat_mode_interaction1 => '互動';

  @override
  String world_chat_mode_cost1(String mode, int cost) {
    return '$mode · $cost 花';
  }

  @override
  String world_memo_read_failed1(String error) {
    return '備忘錄讀取失敗：$error';
  }

  @override
  String get world_memo_sync_failed1 => '同步暫時失敗，目前顯示上次讀取的備忘錄。';

  @override
  String get world_memo_server_no_id1 => '伺服器未回傳備忘錄 ID';

  @override
  String world_memo_save_failed1(String error) {
    return '儲存失敗：$error';
  }

  @override
  String get world_memo_delete_title1 => '刪除備忘錄？';

  @override
  String get world_memo_delete_warning1 => '刪除後無法復原。';

  @override
  String get world_memo_cancel1 => '取消';

  @override
  String get world_memo_delete1 => '刪除';

  @override
  String world_memo_cancel_reminder_failed1(String error) {
    return '備忘錄已刪除，但舊裝置提醒取消失敗：$error';
  }

  @override
  String world_memo_delete_failed1(String error) {
    return '刪除失敗：$error';
  }

  @override
  String get world_memo_title1 => '備忘錄';

  @override
  String world_memo_world_personal1(String worldName) {
    return '$worldName｜個人備忘錄';
  }

  @override
  String get world_memo_sync_notice1 => '提醒時間會跨裝置同步，並透過推播通知已登入且允許通知的裝置。';

  @override
  String get world_memo_loading1 => '正在讀取…';

  @override
  String get world_memo_empty1 => '尚無備忘錄，點擊右下角＋新增';

  @override
  String world_memo_reminder_date1(String date) {
    return '提醒日期：$date';
  }

  @override
  String get world_memo_reminder_future1 => '提醒時間必須晚於現在';

  @override
  String get world_memo_content_required1 => '請先輸入備忘錄內容';

  @override
  String get world_memo_edit_title1 => '編輯備忘錄';

  @override
  String get world_memo_add_title1 => '新增備忘錄';

  @override
  String get world_memo_content_label1 => '備忘錄內容';

  @override
  String get world_memo_content_hint1 => '寫下想記住的事情…';

  @override
  String get world_memo_reminder_settings1 => '提醒設定';

  @override
  String get world_memo_no_reminder1 => '未設定提醒';

  @override
  String get world_memo_reminder_choose1 => '選擇日期和時間，使用雲端跨裝置提醒';

  @override
  String get world_memo_clear_reminder1 => '清除提醒日期';

  @override
  String get world_memo_save1 => '儲存備忘錄';

  @override
  String get world_chat_open_world1 => '開放世界';

  @override
  String get world_chat_flower_sync1 => '花花餘額暫時無法同步';

  @override
  String get world_chat_web_store_unavailable1 => '網頁版暫不支援購買花花';

  @override
  String get world_chat_sync_unavailable1 => '即時同步暫時不可用，仍可重新進入讀取紀錄';

  @override
  String get world_chat_stopped1 => '已停止生成，本次不扣花花';

  @override
  String get world_chat_cannot_stop1 => '回覆可能已完成，無法再停止；請確認聊天紀錄與花花';

  @override
  String get world_chat_stop_retry1 => '停止請求暫時失敗，請再試一次';

  @override
  String get world_chat_connection_failed1 => '連線失敗';

  @override
  String get world_chat_network_failed1 => '網路暫時無法連線';

  @override
  String get world_chat_no_regenerate1 => '尚無可重新生成的回覆';

  @override
  String get world_chat_paid_regenerate1 => '付費重新生成';

  @override
  String get world_chat_cancel1 => '取消';

  @override
  String get world_chat_confirm1 => '確認';

  @override
  String get world_chat_no_continue1 => '尚無可接續的劇情';

  @override
  String get world_chat_no_save1 => '目前還沒有可以保存的對話';

  @override
  String get world_chat_loading1 => '聊天室仍在載入中';

  @override
  String get world_chat_unnamed_character1 => '未命名角色';

  @override
  String get world_chat_bg_wait1 => '聊天室載入完成後即可更換背景';

  @override
  String get world_chat_sign_in1 => '請先登入帳號';

  @override
  String get world_chat_choose_mode1 => '選擇世界觀模式';

  @override
  String get world_chat_mode_charge_expl1 => '每則成功回覆依模式扣花花；失敗不收費';

  @override
  String get world_chat_photo_selected1 => '已選取照片';

  @override
  String get world_chat_got_it1 => '知道了';

  @override
  String get world_chat_status_settings1 => '世界觀狀態欄設定';

  @override
  String get world_chat_save_settings1 => '儲存設定';

  @override
  String get world_chat_status_saved1 => '已儲存此世界的狀態欄顯示偏好';

  @override
  String get world_chat_not_ready1 => '世界觀聊天室尚未就緒';

  @override
  String get world_chat_enter_first1 => '請先進入世界觀聊天室';

  @override
  String get world_chat_photo1 => '照片';

  @override
  String get world_chat_profile1 => '拾光檔案';

  @override
  String get world_chat_interaction1 => '互動玩法';

  @override
  String get world_chat_theater1 => '劇場';

  @override
  String get world_chat_status1 => '狀態欄';

  @override
  String get world_chat_secret1 => '秘密篇章';

  @override
  String get world_chat_mood1 => '心情';

  @override
  String get world_chat_outfit1 => '服裝';

  @override
  String get world_chat_relationship1 => '關係';

  @override
  String get world_chat_thought1 => '想法';

  @override
  String get world_chat_weather1 => '天氣';

  @override
  String get world_chat_current_state1 => '目前狀態';

  @override
  String get world_chat_action1 => '動作';

  @override
  String get world_chat_affinity1 => '好感度';

  @override
  String get world_chat_generating1 => '世界正在悄悄運轉…';

  @override
  String get world_chat_screenshot1 => '截圖分享';

  @override
  String get world_chat_copy1 => '複製內容';

  @override
  String get world_chat_copied1 => '已複製';

  @override
  String get world_chat_edit1 => '編輯';

  @override
  String get world_chat_delete1 => '刪除';

  @override
  String get world_chat_report1 => '舉報此對話';

  @override
  String get world_chat_feedback1 => '給建議';

  @override
  String get world_chat_edit_segment1 => '編輯角色段落';

  @override
  String get world_chat_save1 => '儲存';

  @override
  String get world_chat_updated1 => '訊息已更新';

  @override
  String get world_chat_delete_segment1 => '刪除單一段落';

  @override
  String get world_chat_deleted_segment1 => '已刪除這一段';

  @override
  String get world_chat_edit_message1 => '編輯訊息';

  @override
  String get world_chat_edit_hint1 => '修改你的文字';

  @override
  String get world_chat_delete_conversation1 => '刪除對話';

  @override
  String get world_chat_no_chat1 => '尚無對話';

  @override
  String get world_chat_cancel_select1 => '取消選取';

  @override
  String get world_chat_input_hint1 => '書寫你們的故事…';

  @override
  String get world_chat_screenshot_done1 => '專屬時光已生成';

  @override
  String get world_chat_screenshot_style1 => '切換截圖配色';

  @override
  String get world_chat_reselect1 => '重新選取';

  @override
  String get world_chat_download_share1 => '下載並分享';

  @override
  String get world_records_summary_title1 => '劇情摘要';

  @override
  String world_records_loaded_count1(int count) {
    return '已載入 $count 筆聊天訊息；依劇情發生順序整理。';
  }

  @override
  String get world_records_auto_summary_pending1 =>
      '目前提供已載入對話的劇情回顧；AI 自動濃縮摘要尚未接入。';

  @override
  String get world_records_empty_story1 => '目前沒有可以回顧的劇情';

  @override
  String get world_records_narrator_name1 => '世界旁白';

  @override
  String get world_records_relationships_title1 => '人物關係';

  @override
  String get world_records_affinity_note1 => '每位正式角色的好感度獨立計算；臨時 NPC 不計分。';

  @override
  String get world_records_empty_characters1 => '目前沒有正式人物資料';

  @override
  String world_records_affinity_score_with_next1(int score, int next) {
    return '好感度 $score / $next';
  }

  @override
  String world_records_affinity_score_only1(int score) {
    return '好感度 $score';
  }

  @override
  String world_records_relationship_stage1(int stage) {
    return '關係階段 $stage';
  }

  @override
  String get world_records_local_memo_read_failed1 => '本機備忘錄讀取失敗';

  @override
  String get world_records_memo_saved_local1 => '備忘錄已保存在此裝置';

  @override
  String get world_records_memo_save_failed1 => '備忘錄保存失敗';

  @override
  String get world_records_memo_unsaved1 => '備忘錄尚未儲存';

  @override
  String get world_records_memo_save_before_exit1 => '要先儲存再離開嗎？';

  @override
  String get world_records_continue_editing1 => '繼續編輯';

  @override
  String get world_records_save_and_exit1 => '儲存並離開';

  @override
  String get world_records_world_memo_title1 => '給世界的備忘錄';

  @override
  String get world_records_save1 => '儲存';

  @override
  String get world_records_memo_local_disclaimer1 =>
      '私人備忘錄｜此版本僅儲存於目前裝置，不會傳給 AI，也不會跨裝置同步。';

  @override
  String get world_records_memo_hint1 => '記下世界裡發現的線索、想完成的事，或想對角色說的話…';

  @override
  String get world_records_narrator_short1 => '旁白';

  @override
  String get world_records_summary_service_missing1 =>
      '劇情摘要服務尚未部署（worldStoryMemory）。請部署後重新進入。';

  @override
  String get world_records_summary_load_failed1 => '暫時無法讀取劇情摘要，請稍後重試。';

  @override
  String get world_records_summary_intro1 =>
      '每段相遇與抉擇，都將成為故事的一部分。重要經歷與人物關係會在此留下紀錄，陪伴故事繼續向前。';

  @override
  String get world_records_summary_empty1 => '故事仍在持續，精彩篇章即將收錄於此。';

  @override
  String get world_search_title1 => '搜尋對話';

  @override
  String get world_search_hint1 => '搜尋人物、對白或世界旁白';

  @override
  String get world_search_clear1 => '清除搜尋';

  @override
  String get world_search_start1 => '輸入關鍵字開始搜尋';

  @override
  String world_search_results1(int count) {
    return '找到 $count 筆結果';
  }

  @override
  String get world_search_empty_prompt1 => '搜尋玩家、人物及世界旁白';

  @override
  String get world_search_no_results1 => '沒有符合的對話';

  @override
  String get world_search_unknown_speaker1 => '未知人物';

  @override
  String get world_search_collapse1 => '收合';

  @override
  String get world_search_expand1 => '展開';

  @override
  String get world_search_scope1 => '目前搜尋範圍：聊天室已載入的最近 200 筆訊息';

  @override
  String get world_menu_subtitle1 => '開放世界 · 功能逐步開放';

  @override
  String get worldAboutUsTitle => '關於我們';

  @override
  String get worldAboutUsAddMemory => '新增記憶';

  @override
  String get worldAboutUsEditMemory => '編輯記憶';

  @override
  String get worldAboutUsAddSharedMemory => '新增共同記憶';

  @override
  String get worldAboutUsEditSharedMemory => '編輯共同記憶';

  @override
  String get worldAboutUsMemoryHint => '記錄這段世界劇情中值得記住的人物關係或共同事件';

  @override
  String get worldAboutUsCancel => '取消';

  @override
  String get worldAboutUsSave => '儲存';

  @override
  String get worldAboutUsDelete => '刪除';

  @override
  String get worldAboutUsSaved => '共同記憶已儲存';

  @override
  String worldAboutUsSaveFailed(String error) {
    return '儲存失敗：$error';
  }

  @override
  String get worldAboutUsSavePermissionHint => '（請確認 Firestore 存取規則）';

  @override
  String get worldAboutUsDeleteConfirmTitle => '刪除共同記憶？';

  @override
  String get worldAboutUsDeleteConfirmBody => '刪除後這筆記憶不會再供 AI 讀取。';

  @override
  String get worldAboutUsDeleted => '已刪除共同記憶';

  @override
  String worldAboutUsDeleteFailed(String error) {
    return '刪除失敗：$error';
  }

  @override
  String get worldAboutUsSignInRequired => '請先登入，再查看共同記憶。';

  @override
  String get worldAboutUsDescription => '這裡記錄此世界劇情房間的共同回憶';

  @override
  String worldAboutUsLoadFailed(String error) {
    return '記憶讀取失敗，請檢查 Firestore 權限：$error';
  }

  @override
  String get worldAboutUsEmpty => '目前還沒有共同記憶。';

  @override
  String get worldAboutUsEditTooltip => '編輯記憶';

  @override
  String get worldAboutUsDeleteTooltip => '刪除記憶';

  @override
  String get weeklyRecommendations => '本週推薦';

  @override
  String get profile_delete_confirm_message =>
      '刪除後無法復原。使用此身分的聊天室將取消套用，聊天紀錄不會刪除。';

  @override
  String get world_menu_chat_section1 => '聊天';

  @override
  String get world_menu_search1 => '搜尋對話';

  @override
  String get world_menu_save_transcript1 => '保存對話紀錄';

  @override
  String get world_menu_memories_background1 => '專屬回憶與背景';

  @override
  String get world_menu_relations_section1 => '世界關係';

  @override
  String get world_menu_story_summary1 => '劇情摘要';

  @override
  String get world_menu_relationships1 => '人物關係';

  @override
  String get world_menu_memos1 => '備忘錄';

  @override
  String get world_menu_memory_section1 => '記憶管理';

  @override
  String get world_menu_reset_progress1 => '重置世界進度';

  @override
  String get world_chat_book_confirm1 => '確定';

  @override
  String get world_custom_scene_title_required1 => '請先填寫劇場標題。';

  @override
  String get world_custom_scene_description_required1 => '請先填寫場景說明。';

  @override
  String get world_custom_scene_save_failed1 => '儲存失敗，請稍後再試。';

  @override
  String get world_custom_scene_edit_title1 => '編輯劇場';

  @override
  String get world_custom_scene_add_title1 => '新增劇場';

  @override
  String get world_discovery_share_desc1 => '走進創作者的開放世界，展開屬於你的故事。';

  @override
  String world_discovery_share_text1(
      String title, String description, String link) {
    return '戀戀拾光・開放世界邀請\n\n「$title」\n\n$description\n\n立即探索：$link';
  }

  @override
  String get world_discovery_brand1 => '戀戀拾光';

  @override
  String get world_discovery_invite1 => '開放世界邀請';

  @override
  String get world_discovery_scan1 => '掃描下載';

  @override
  String get world_discovery_cancel1 => '取消';

  @override
  String get world_discovery_share_button1 => '分享邀請卡';

  @override
  String get world_discovery_share_missing_card1 => '找不到開放世界邀請卡';

  @override
  String get world_discovery_share_image_failed1 => '無法產生分享圖片';

  @override
  String get world_discovery_share_failed1 => '分享邀請卡失敗，請再試一次';

  @override
  String get world_discovery_story_open1 => '故事開場';

  @override
  String get world_discovery_story_unset1 => '尚未設定故事開場';

  @override
  String get world_discovery_first_unset1 => '尚未設定第一句話';

  @override
  String get world_discovery_background_title1 => '世界觀背景與說明';

  @override
  String world_discovery_era1(String era) {
    return '時空背景：$era';
  }

  @override
  String get world_discovery_background_unset1 => '尚未設定世界觀背景';

  @override
  String get world_discovery_background_full1 => '完整世界背景';

  @override
  String get world_discovery_people_unset1 => '尚未設定人物';

  @override
  String get world_discovery_people_intro1 => '人物介紹';

  @override
  String get world_discovery_appearance_unset1 => '未提供外貌特徵';

  @override
  String get world_discovery_creator_unset1 => '尚無創作者資料';

  @override
  String get world_discovery_creator1 => '創作者';

  @override
  String get world_discovery_creator_load_failed1 => '暫時無法讀取創作者資料';

  @override
  String world_discovery_world_load_failed1(String error) {
    return '開放世界讀取失敗：$error';
  }

  @override
  String get world_discovery_unpublished1 => '此世界觀未公開';

  @override
  String get world_discovery_open_world1 => '開放世界';

  @override
  String get world_discovery_share_tooltip1 => '分享開放世界';

  @override
  String get world_discovery_world_background1 => '世界背景';

  @override
  String get world_edit_custom_status_title1 => '自訂回覆格式／狀態欄';

  @override
  String get world_edit_custom_status_hint1 =>
      '選填。可設定世界互動時的狀態欄模板，例如時間、地點、人物狀態等；此內容不是公開簡介。';

  @override
  String get world_edit_custom_status_field1 => '自訂狀態欄內容';

  @override
  String get world_discovery_not_playable1 => '這個開放世界尚未開放遊玩。';

  @override
  String get world_discovery_enter1 => '進入世界';

  @override
  String get world_edit_login_required1 => '請先登入';

  @override
  String get world_edit_no_edit_permission1 => '無權編輯此世界觀';

  @override
  String get world_edit_secret_permission_error1 =>
      '秘密篇章讀取權限不足，請確認 Firestore Rules 已部署。已暫停儲存以保護原資料。';

  @override
  String world_edit_secret_read_error_code1(String code) {
    return '秘密篇章讀取失敗（$code），已暫停儲存以保護原資料。';
  }

  @override
  String get world_edit_secret_read_error1 => '秘密篇章讀取失敗，已暫停儲存以保護原資料。';

  @override
  String world_edit_world_read_error1(String error) {
    return '讀取世界觀失敗：$error';
  }

  @override
  String world_edit_image_max1(int count) {
    return '世界觀最多只能放 $count 張圖片';
  }

  @override
  String world_edit_image_read_error1(String error) {
    return '讀取圖片失敗：$error';
  }

  @override
  String get world_edit_tag_heading1 => '主題標籤';

  @override
  String get world_edit_tag_max1 => '最多選擇 5 個標籤';

  @override
  String get world_edit_tag_custom1 => '標籤（可自訂，以頓號分隔）';

  @override
  String get world_edit_secret_not_ready1 =>
      '秘密篇章尚未成功讀取，為保護既有內容暫時無法發布。請確認權限並重新開啟頁面。';

  @override
  String get world_edit_required_publish1 => '請完成世界名稱、至少一張圖片、世界背景、故事開場與第一句話';

  @override
  String get world_edit_max_tags_save1 => '主題標籤最多 5 個，請刪減後再儲存';

  @override
  String get world_edit_secret_validation1 => '每章請填寫標題、解鎖條件與秘密內容，最多 12 章';

  @override
  String get world_edit_draft_saved1 => '開放世界草稿與秘密篇章已儲存';

  @override
  String get world_edit_publish_unconfirmed1 => '後端尚未確認公開資格，請稍後再次發布。';

  @override
  String world_edit_publish_backend_error1(String code, String message) {
    return '開放世界資料已儲存，但公開啟用失敗（$code）：$message。修正後可再次按「發布開放世界」。';
  }

  @override
  String get world_edit_publish_service_missing1 => '請確認 worldPublish 已部署';

  @override
  String get world_edit_public_published1 => '公開開放世界已發布';

  @override
  String get world_edit_private_saved1 => '私人開放世界已儲存';

  @override
  String world_edit_save_publish_failed1(String error) {
    return '儲存／發布失敗：$error';
  }

  @override
  String get world_edit_save_draft_question1 => '是否儲存草稿？';

  @override
  String get world_edit_save_draft_explain1 => '離開前要儲存目前的世界觀嗎？未儲存的內容將會遺失。';

  @override
  String get world_edit_discard1 => '不儲存';

  @override
  String get world_edit_cancel1 => '取消';

  @override
  String get world_edit_save_draft1 => '儲存草稿';

  @override
  String get world_edit_world_name1 => '開放世界名稱 *';

  @override
  String get world_edit_world_images1 => '世界觀圖片（最多 6 張，第一張為主要封面）';

  @override
  String get world_edit_cover1 => '封面';

  @override
  String get world_edit_set_cover1 => '設為封面';

  @override
  String get world_edit_short_pitch1 => '卡片一句話介紹（選填，最多 60 字）';

  @override
  String get world_edit_public_summary1 => '世界觀公開簡介';

  @override
  String get world_edit_creator_message_optional1 => '創作者的話（選填）';

  @override
  String get world_discovery_creator_message1 => '創作者的話';

  @override
  String get world_edit_era1 => '時空背景（例：架空現代、民國時期）';

  @override
  String get world_edit_world_rules1 => '世界觀背景與規則 *';

  @override
  String get world_edit_full_lore1 => '完整世界背景／事件與地點（給 AI 的設定）';

  @override
  String get world_edit_npc_intro1 =>
      '主要角色與 NPC 都能設定姓名、外貌、生日、人物關係與照片。玩家仍是自己故事的主角。';

  @override
  String get world_edit_main_characters1 => '主要角色';

  @override
  String get world_edit_main_subtitle1 => '在世界觀中較常登場的重要人物';

  @override
  String get world_edit_npc_subtitle1 => '其他登場人物，也能隨劇情成為互動焦點';

  @override
  String world_edit_people_count1(int count) {
    return '$count 位';
  }

  @override
  String get world_edit_role_unset1 => '尚未設定身分／職業';

  @override
  String get world_edit_remove_person1 => '移除人物';

  @override
  String world_edit_add_person1(String type) {
    return '新增$type';
  }

  @override
  String get world_edit_add_secret1 => '新增秘密篇章';

  @override
  String get world_edit_edit_secret1 => '編輯秘密篇章';

  @override
  String get world_edit_chapter_title1 => '篇章標題 *';

  @override
  String get world_edit_unlock_condition1 => '解鎖條件（給後端判定的描述）*';

  @override
  String get world_edit_secret_content1 => '秘密內容 *';

  @override
  String get world_edit_confirm1 => '確認';

  @override
  String get world_edit_story_opening1 => '故事開場 *';

  @override
  String get world_edit_first_line1 => '故事第一句話 *';

  @override
  String get world_edit_secret_chapters1 => '秘密篇章';

  @override
  String get world_edit_secret_explain1 =>
      '秘密篇章只儲存在私密資料區。正式公開不會直接公開內容；玩家需在遊玩中達成劇情條件才可解鎖。';

  @override
  String get world_edit_add_secret_max1 => '新增秘密篇章（最多 12 章）';

  @override
  String get world_edit_publish_settings1 => '發布設定';

  @override
  String get world_edit_private_world1 => '私人開放世界';

  @override
  String get world_edit_private_world_desc1 => '僅自己可以遊玩及測試，其他玩家無法進入';

  @override
  String get world_edit_public_world1 => '公開開放世界';

  @override
  String get world_edit_public_world_desc1 => '其他玩家可進入遊玩，每位玩家有獨立劇情進度';

  @override
  String get world_edit_create_world1 => '創立開放世界';

  @override
  String get world_edit_basic_tab1 => '基本設定';

  @override
  String get world_edit_characters_tab1 => '世界觀人物';

  @override
  String get world_edit_story_tab1 => '故事設定';

  @override
  String get world_edit_publish_world1 => '發布開放世界';

  @override
  String get world_edit_name_required1 => '請先填寫人物姓名';

  @override
  String world_edit_edit_person1(String type) {
    return '編輯$type';
  }

  @override
  String get world_edit_upload_photo1 => '上傳人物照片（選填）';

  @override
  String get world_edit_allow_photo1 => '允許使用此人物照片生成其他照片';

  @override
  String get world_edit_allow_photo_explain1 =>
      '僅在劇情適合時可將此人物的圖片作為生成參考。不勾選仍可正常聊天及贈送一般禮物；每位人物獨立設定。';

  @override
  String get world_edit_name1 => '姓名 *';

  @override
  String get world_edit_gender1 => '性別／性別設定';

  @override
  String get world_edit_birthday1 => '生日（例：5月16日）';

  @override
  String get world_edit_age1 => '年齡';

  @override
  String get world_edit_role1 => '身分／職業';

  @override
  String get world_edit_appearance1 => '外貌特徵';

  @override
  String get world_edit_personality1 => '個性與人物設定';

  @override
  String get world_edit_background1 => '過去經歷';

  @override
  String get world_edit_relationships1 => '與其他人物的關係';

  @override
  String get world_edit_speech_style1 => '說話方式／口吻';

  @override
  String get world_edit_dialogue_examples1 => '對話範例（幫助 AI 理解語氣）';

  @override
  String get world_edit_save_person1 => '儲存人物設定';

  @override
  String get world_edit_tag_mystery1 => '懸疑';

  @override
  String get world_edit_tag_horror1 => '恐怖';

  @override
  String get world_edit_tag_romance1 => '戀愛';

  @override
  String get world_edit_tag_modern_fantasy1 => '現代奇幻';

  @override
  String get world_edit_tag_school1 => '校園';

  @override
  String get world_edit_tag_ensemble1 => '群像';

  @override
  String get world_edit_tag_adventure1 => '冒險';

  @override
  String get world_edit_tag_daily1 => '日常';

  @override
  String get world_edit_tag_detective1 => '推理';

  @override
  String get world_edit_tag_otherworld1 => '異世界';

  @override
  String get chooseNpc1 => '請選擇 NPC';

  @override
  String get chooseInteractionTarget1 => '選擇互動對象';

  @override
  String get unnamedCharacter1 => '未命名角色';

  @override
  String get chooseTargetFirst1 => '請先選擇互動對象';

  @override
  String get confirmGift1 => '確認送禮';

  @override
  String giftConfirmDetail1(String target, String gift, int cost) {
    return '送給 $target：$gift，消耗 $cost 朵花花。只有 AI 成功回覆後才正式扣點。';
  }

  @override
  String get cancel1 => '取消';

  @override
  String get send1 => '送出';

  @override
  String get sendLocationTitle1 => '傳送地點（3 朵）';

  @override
  String get customLocation1 => '自訂地點';

  @override
  String get confirm1 => '確認';

  @override
  String get cafe1 => '咖啡廳';

  @override
  String get park1 => '公園';

  @override
  String get restaurant1 => '餐廳';

  @override
  String get street1 => '街道';

  @override
  String get giftHeart1 => '愛心';

  @override
  String get giftFlower1 => '花朵';

  @override
  String get giftSun1 => '太陽';

  @override
  String get giftConfetti1 => '彩帶';

  @override
  String get giftCoffee1 => '咖啡';

  @override
  String get giftCake1 => '蛋糕';

  @override
  String get interactionPlayTitle1 => '互動玩法';

  @override
  String interactionTargetLabel1(String target) {
    return '互動對象：$target';
  }

  @override
  String get intimateInteraction1 => '親密互動';

  @override
  String get poke1 => '戳一戳';

  @override
  String get hug1 => '擁抱';

  @override
  String get holdHands1 => '牽手';

  @override
  String get gifts1 => '送禮';

  @override
  String get funActivities1 => '趣味玩法';

  @override
  String get sendLocation1 => '傳送地點';

  @override
  String get diceDuel1 => '骰子對決';

  @override
  String get world_profile_name_too_long1 => '世界觀角色稱呼最多 40 字，請縮短後再儲存';

  @override
  String get world_profile_identity_too_long1 => '世界觀人物資料超過 2000 字，請縮短後再儲存';

  @override
  String get world_relationship_live_title1 => '人物關係';

  @override
  String get world_relationship_live_load_failed1 =>
      '關係資料讀取失敗，請檢查 Firestore 權限';

  @override
  String get world_relationship_live_no_people1 => '這個世界尚未建立人物';

  @override
  String get world_relationship_live_not_met1 => '目前關係：尚未相遇';

  @override
  String get world_relationship_live_first_meeting1 => '初次相遇';

  @override
  String world_relationship_live_current_relation1(String relation) {
    return '目前關係：$relation';
  }

  @override
  String get world_relationship_live_thought_title1 => '對玩家目前的想法';

  @override
  String get world_relationship_live_thought_pending1 => '尚待後續互動逐漸形成印象';

  @override
  String world_scene_full_load_error1(String error) {
    return '讀取劇場失敗：$error';
  }

  @override
  String get world_scene_full_delete_title1 => '刪除劇場';

  @override
  String world_scene_full_delete_confirm1(String title) {
    return '確定刪除「$title」嗎？';
  }

  @override
  String get world_scene_full_cancel1 => '取消';

  @override
  String get world_scene_full_delete1 => '刪除';

  @override
  String world_scene_full_delete_error1(String error) {
    return '刪除劇場失敗：$error';
  }

  @override
  String get world_scene_full_missing_fields1 => '劇場內容不足，請先補齊標題與場景說明';

  @override
  String world_scene_full_activate_error1(String error) {
    return '啟用劇場失敗：$error';
  }

  @override
  String get world_scene_full_end_title1 => '結束劇場';

  @override
  String get world_scene_full_end_confirm1 => '確定結束目前進行中的劇場嗎？';

  @override
  String world_scene_full_end_error1(String error) {
    return '結束劇場失敗：$error';
  }

  @override
  String get world_scene_full_unnamed1 => '未命名劇場';

  @override
  String world_scene_full_opening1(String opening) {
    return '開場：$opening';
  }

  @override
  String get world_scene_full_edit1 => '編輯';

  @override
  String get world_scene_full_start1 => '開始劇場';

  @override
  String get world_scene_full_creator_empty1 => '目前尚無創作者劇場';

  @override
  String get world_scene_full_custom_empty1 => '還沒有自行建立的劇場';

  @override
  String get world_scene_full_add1 => '新增劇場';

  @override
  String get world_scene_full_page_title1 => '劇場';

  @override
  String get world_scene_full_creator_tab1 => '創作者劇場';

  @override
  String get world_scene_full_custom_tab1 => '自行創建劇場';

  @override
  String world_scene_full_active1(String title) {
    return '進行中的劇場：$title';
  }

  @override
  String get world_scene_required1 => '請填寫場景標題與內容';

  @override
  String get world_scene_title1 => '劇場';

  @override
  String get world_scene_beta_notice1 =>
      '世界觀劇場測試版：沿用世界觀聊天 AI 開啟場景；劇場專屬存檔及正式開場 API 尚未串接。';

  @override
  String get world_scene_creator_scenes1 => '創作者劇場';

  @override
  String get world_scene_no_creator_scenes1 => '這個世界目前沒有可讀取的創作者劇場設定';

  @override
  String get world_scene_custom_scenes1 => '自行創建劇場';

  @override
  String get world_scene_name1 => '場景名稱';

  @override
  String get world_scene_setup1 => '背景、地點、角色及開場情境';

  @override
  String get world_scene_start1 => '開始劇場';

  @override
  String get worldSearchTitle1 => '搜尋開放世界';

  @override
  String get worldSearchHint1 => '搜尋世界名稱、創作者、標籤';

  @override
  String get worldSearchClear1 => '清除搜尋';

  @override
  String get worldSearchEmpty1 => '找不到符合的開放世界';

  @override
  String get worldSearchTrending1 => '熱門探索';

  @override
  String get worldSearchResults1 => '搜尋結果';

  @override
  String get worldSearchUnnamed1 => '未命名世界';

  @override
  String worldSearchCreator1(String creator) {
    return '創作者：$creator';
  }

  @override
  String get world_secret_chapters_title1 => '秘密篇章';

  @override
  String get world_secret_chapters_close1 => '關閉';

  @override
  String get world_secret_chapters_read_failed1 => '秘密篇章暫時無法讀取';

  @override
  String get world_secret_chapters_retry1 => '讀取失敗，點此重試';

  @override
  String get world_secret_chapters_empty1 => '創作者尚未設定秘密篇章';

  @override
  String world_secret_chapters_locked_chapter1(String number) {
    return '第 $number 章 · ？？？';
  }

  @override
  String get world_secret_chapters_unlocked1 => '已解鎖，點擊閱讀';

  @override
  String get world_secret_chapters_locked1 => '尚未解鎖 · 繼續探索劇情';

  @override
  String world_timeline_load_failed1(String error) {
    return '劇情摘要讀取失敗：$error';
  }

  @override
  String get world_timeline_edit_summary1 => '編輯劇情摘要';

  @override
  String get world_timeline_cancel1 => '取消';

  @override
  String get world_timeline_save1 => '儲存';

  @override
  String world_timeline_save_failed1(String error) {
    return '儲存失敗：$error';
  }

  @override
  String get world_timeline_delete_summary1 => '刪除摘要';

  @override
  String get world_timeline_delete_confirm1 => '確定刪除這段故事紀錄嗎？';

  @override
  String get world_timeline_delete1 => '刪除';

  @override
  String world_timeline_delete_failed1(String error) {
    return '刪除失敗：$error';
  }

  @override
  String get world_timeline_our_story1 => '我們的故事';

  @override
  String get world_timeline_retry1 => '重試';

  @override
  String get world_timeline_empty1 => '故事還在展開中，累積一些劇情後就會有新的紀錄。';

  @override
  String get world_timeline_recent1 => '近期紀錄';

  @override
  String get world_timeline_edit1 => '編輯';

  @override
  String get echo_login_to_post1 => '請先登入後再留下時空迴音';

  @override
  String get echo_limit1 => '每位玩家在同一個開放世界最多留下 3 則時空迴音';

  @override
  String get echo_count_fail1 => '無法確認迴音數量，請稍後再試';

  @override
  String get echo_compose_title1 => '留下時空迴音';

  @override
  String get echo_compose_desc1 => '選擇喜歡的卡面，再寫下一段想留下的話。';

  @override
  String get echo_compose_hint1 => '在這個世界裡，你想留下什麼話？';

  @override
  String get echo_send1 => '送出迴音';

  @override
  String get echo_player1 => '玩家';

  @override
  String get echo_sent1 => '時空迴音已留下';

  @override
  String get echo_post_fail1 => '留言失敗，請確認權限與網路';

  @override
  String get echo_login1 => '請先登入';

  @override
  String get echo_like_fail1 => '按讚失敗';

  @override
  String get echo_delete_title1 => '刪除時空迴音？';

  @override
  String get echo_delete_warning1 => '刪除後將無法復原。';

  @override
  String get echo_cancel1 => '取消';

  @override
  String get echo_delete1 => '刪除';

  @override
  String get echo_deleted1 => '時空迴音已刪除';

  @override
  String get echo_delete_fail1 => '刪除失敗';

  @override
  String get echo_reason_inappropriate1 => '不當內容';

  @override
  String get echo_reason_harassment1 => '騷擾或攻擊';

  @override
  String get echo_reason_spam1 => '垃圾訊息';

  @override
  String get echo_reason_other1 => '其他';

  @override
  String get echo_report_title1 => '檢舉時空迴音';

  @override
  String get echo_already_reported1 => '這則迴音已檢舉過';

  @override
  String get echo_report_received1 => '已收到檢舉';

  @override
  String get echo_report_fail1 => '檢舉失敗';

  @override
  String get echo_options1 => '迴音選項';

  @override
  String get echo_delete_option1 => '刪除迴音';

  @override
  String get echo_report_option1 => '檢舉迴音';

  @override
  String get echo_wall_title1 => '時空迴音';

  @override
  String get echo_add1 => '留下迴音';

  @override
  String get echo_load_fail1 => '時空迴音讀取失敗，請檢查 Firestore 權限設定';

  @override
  String get echo_empty1 => '還沒有時空迴音，留下第一段故事吧。';

  @override
  String get store_pack_30_name1 => '初見禮包';

  @override
  String get store_pack_70_name1 => '曖昧禮包';

  @override
  String get store_pack_120_name1 => '心動禮包';

  @override
  String get store_pack_190_name1 => '熱戀禮包';

  @override
  String get store_pack_250_name1 => '知己禮包';

  @override
  String get store_pack_330_name1 => '守候禮包';

  @override
  String get store_pack_450_name1 => '信賴禮包';

  @override
  String get store_pack_520_name1 => '我愛你禮包';

  @override
  String get store_pack_690_name1 => '蜜月禮包';

  @override
  String get store_pack_720_name1 => '承諾禮包';

  @override
  String get store_pack_750_name1 => '相伴禮包';

  @override
  String get store_pack_830_name1 => '深愛禮包';

  @override
  String get store_pack_990_name1 => '長久禮包';

  @override
  String get store_pack_1050_name1 => '唯一禮包';

  @override
  String get store_pack_1290_name1 => '摯愛禮包';

  @override
  String get store_pack_1314_name1 => '一生一世包';

  @override
  String get store_pack_1930_name1 => '誓約禮包';

  @override
  String get store_pack_2990_name1 => '永恆戀人包';

  @override
  String get characterEditWorldLore => '世界觀（後台設定）';

  @override
  String get characterEditWorldLoreDescription =>
      '供 AI 演繹參考的世界背景、規則、地點與事件；不顯示於角色介紹卡。';

  @override
  String get characterEditWorldLoreHint => '例如：世界背景、勢力與組織、特殊規則、重要事件……';

  @override
  String get shop_monthly_v2_name => '拾光月契';

  @override
  String get shop_monthly_v2_renewal => '有效期30天，手動續購，不會自動扣款';

  @override
  String get monthly_v2_daily_title => '每日專屬贈禮';

  @override
  String get monthly_v2_daily_desc => '月卡有效期間，每日可在心動日記領取30朵花花，持續30天。';

  @override
  String get monthly_v2_topup_title => '會員儲值禮遇';

  @override
  String get monthly_v2_topup_desc => '有效期間每個花花禮包額外加贈5%，不限次數，可與各禮包首購優惠疊加。';

  @override
  String get monthly_v2_collection_title => '月契限定收藏';

  @override
  String get monthly_v2_collection_desc =>
      '頭像框、8張貼圖及聊天室背景，至信箱領取後永久收藏，同一套收藏僅可領取一次。';

  @override
  String get monthly_v2_badge_title => '月契會員徽章';

  @override
  String get monthly_v2_badge_desc => '會員有效期間顯示，到期自動隱藏。';

  @override
  String get monthly_v2_max_total => '全勤最高可獲1,150朵花花';

  @override
  String get shop_v2_preview => '12/1 測試預覽・請使用平台測試付款';

  @override
  String shop_first_bonus_percent(int percent) {
    return '首購 +$percent%';
  }

  @override
  String shop_member_bonus_percent(int percent) {
    return '月契 +$percent%';
  }

  @override
  String get monthly_v2_task_locked => '開通拾光月契即可解鎖此任務';

  @override
  String get heartbeat_tasks_load_failed => '任務資料讀取失敗，請返回後重試。';

  @override
  String get passGuideV2Title => '適合怎樣的拾光旅人？';

  @override
  String get passGuideV2Content =>
      '如果你每天都想和角色聊聊天，或平常就有儲值、收藏的習慣，月卡能讓你更從容地安排聊天預算。如果免費福利已經足夠，也不必急著購買。';

  @override
  String get monthly_v2_collection_claim => '月契限定收藏請至信箱領取';

  @override
  String reward_claim_named(String name) {
    return '已領取：$name';
  }

  @override
  String get comment_photo_reload => '重新載入';

  @override
  String get limited_memory_permission => '目前無法生成此回憶，請確認活動及角色資格。';

  @override
  String get limited_memory_conditions => '活動、費用或花花餘額可能已變更，請確認後重試。';

  @override
  String get limited_memory_data_changed => '資料已變更，請重新確認角色圖片及活動設定。';

  @override
  String get limited_memory_status_unknown => '暫時無法確認生成結果，請重新查詢狀態。';

  @override
  String get limited_memory_refunded => '上次生成未成功，已完成退款處理。';

  @override
  String get limited_memory_generate_again => '再次生成限定回憶';

  @override
  String get limited_memory_generate => '生成限定回憶';

  @override
  String limited_memory_confirm_cost(int cost) {
    return '本次消耗 $cost 花花。每次生成的卡面可能不同，已收藏的卡片不會被覆蓋；失敗自動退款。確定生成？';
  }

  @override
  String get limited_memory_confirm_generate => '確認生成';

  @override
  String get limited_memory_pending_short => '已有一張回憶正在處理中，請稍後查詢。';

  @override
  String get limited_memory_weaving => '正在編織專屬回憶…';

  @override
  String limited_memory_count(int count) {
    return '已收藏 $count 張專屬限定回憶';
  }

  @override
  String get limited_memory_latest => '查看最近一張回憶';

  @override
  String get limited_memory_all_collection => '查看所有拾光收藏';

  @override
  String get limited_memory_pending => '帳號已有一張回憶正在處理中，請稍後重新查詢。請勿重複付款。';

  @override
  String get limited_memory_refresh => '重新查詢狀態';

  @override
  String get limited_memory_reference => '選擇角色參考圖片';

  @override
  String get limited_memory_no_image => '這位角色目前沒有可使用的圖片。';

  @override
  String limited_memory_cost(int cost) {
    return '每次生成：$cost 花花';
  }

  @override
  String limited_memory_generate_again_cost(int cost) {
    return '再次生成・$cost 花花';
  }

  @override
  String limited_memory_generate_cost(int cost) {
    return '生成限定回憶・$cost 花花';
  }

  @override
  String get limited_memory_regenerate_note => '活動期間可再次生成，也可於拾光收藏刪除不想保留的卡片。';

  @override
  String get limited_memory_unavailable => '活動或篇章目前未開放生成，既有收藏仍可查看。';

  @override
  String get limited_memory_image_retry => '圖片暫時無法載入，請至收藏重試';

  @override
  String get limited_memory_saved => '已永久收藏至拾光檔案';

  @override
  String get limited_memory_view_collection => '查看收藏';

  @override
  String get limited_memory_delete_title => '刪除限定回憶？';

  @override
  String get limited_memory_delete_notice =>
      '刪除後將無法復原，已消耗的花花不會退還。活動期間仍可重新付費生成，其他收藏不受影響。';

  @override
  String get limited_memory_delete => '刪除限定回憶';

  @override
  String get role_agreement_call_loading => '角色來電・載入中…';

  @override
  String get role_agreement_call_decline => '拒接';

  @override
  String get role_agreement_call_answer => '接聽';

  @override
  String get role_agreement_call_connecting => '正在連線中…';

  @override
  String get role_agreement_call_title => '拾光約定・角色主動來電';

  @override
  String get role_agreement_call_ringing => '正在撥打電話給你…';

  @override
  String get role_agreement_call_cost => '接通後將扣除20朵花花';

  @override
  String role_agreement_call_decline_error(String error) {
    return '拒接失敗：$error';
  }

  @override
  String role_agreement_call_answer_error(String error) {
    return '接聽失敗：$error';
  }

  @override
  String role_agreement_call_open_error(String error) {
    return '無法開啟約定來電：$error';
  }

  @override
  String get role_agreement_call_missing => '找不到這通約定來電，請重新建立約定。';

  @override
  String get role_agreement_call_unavailable => '目前無法接聽，請稍後再試。';

  @override
  String get role_agreement_call_already_answered => '這通電話已被接聽。';

  @override
  String get role_agreement_call_closed => '來電頁面已關閉';

  @override
  String get role_agreement_missing => '找不到這筆角色約定';

  @override
  String get role_agreement_call_ended_or_early => '這通約定來電已結束或尚未到時間';

  @override
  String get role_agreement_call_character_missing => '無法找到來電角色';

  @override
  String get role_agreement_modify_confirm => '修改拾光約定？';

  @override
  String role_agreement_original_time(String time) {
    return '原訂：$time';
  }

  @override
  String role_agreement_new_time(String time) {
    return '改為：$time';
  }

  @override
  String get role_agreement_keep_call => '保留原本的角色來電方式';

  @override
  String get role_agreement_keep_notification => '保留原本的免費訊息提醒';

  @override
  String get role_agreement_modify_note => '按下確認前，不會變更原本的約定，也不會新增第二通來電。';

  @override
  String get role_agreement_keep_original => '保留原約定';

  @override
  String get role_agreement_future_time => '請選擇未來的約定時間';

  @override
  String role_agreement_modify_error(String error) {
    return '修改失敗，原約定維持不變：$error';
  }

  @override
  String get role_agreement_updating => '更新中…';

  @override
  String get role_agreement_create => '建立拾光約定？';

  @override
  String get role_agreement_confirm_datetime => '請確認日期和時間';

  @override
  String get role_agreement_free_notification => '角色訊息提醒（免費）';

  @override
  String get role_agreement_paid_call => '角色主動來電（接聽 20 花花）';

  @override
  String get role_agreement_schedule_note => '確認後將安排通知；主動來電只有玩家確認接聽後才扣除 20 花花。';

  @override
  String role_agreement_save_error(String error) {
    return '約定儲存失敗：$error';
  }

  @override
  String get role_agreement_confirm => '確認約定';

  @override
  String get role_agreement_modified => '約定時間已修改，原時段不會再通知。';

  @override
  String get role_agreement_created => '約定已建立！可至角色備忘錄的「角色約定」查看。';

  @override
  String get role_agreement_dnd_on => '約定勿擾已開啟（23:00–08:00）';

  @override
  String get role_agreement_dnd_settings => '約定勿擾設定';

  @override
  String get role_agreement_dnd_title => '角色約定勿擾';

  @override
  String get role_agreement_dnd_disable_note =>
      '目前已啟用 23:00–08:00 勿擾。此時段到期的約定不會發送提醒或來電；不會延後補打。要關閉嗎？';

  @override
  String get role_agreement_dnd_enable_note =>
      '是否啟用 23:00–08:00 勿擾？此時段到期的約定會標示「勿擾時段未發送」，不會補打電話。';

  @override
  String get role_agreement_dnd_disable => '關閉勿擾';

  @override
  String get role_agreement_dnd_enable => '啟用勿擾';

  @override
  String role_agreement_dnd_error(String error) {
    return '設定勿擾失敗：$error';
  }

  @override
  String get role_agreement_cancel_title => '取消角色約定？';

  @override
  String get role_agreement_cancel_note => '取消後，這項約定將不再執行。';

  @override
  String get role_agreement_confirm_cancel => '確認取消';

  @override
  String get role_agreement_cancelled => '已取消角色約定';

  @override
  String get role_agreement_cannot_edit => '此約定已開始執行或不允許修改';

  @override
  String get role_agreement_chat_missing => '找不到約定聊天室資訊';

  @override
  String get role_agreement_edit => '修改角色約定';

  @override
  String get role_agreement_edit_datetime => '點選修改日期與時間';

  @override
  String get role_agreement_keep_time => '保留原時間';

  @override
  String get role_agreement_time_updated => '約定時間已更新';

  @override
  String get role_agreement_delete_title => '刪除角色約定？';

  @override
  String get role_agreement_delete_note => '尚未送出的提醒會同步取消，刪除後將無法復原。';

  @override
  String get role_agreement_deleted => '角色約定已刪除';

  @override
  String get role_agreement_sign_in => '請先登入後查看角色約定';

  @override
  String role_agreement_load_error(String error) {
    return '角色約定載入失敗：$error';
  }

  @override
  String get role_agreement_empty => '還沒有角色約定';

  @override
  String get role_agreement_empty_note => '在角色的閒聊模式中，約好提醒時間並完成確認後，約定就會顯示在這裡。';

  @override
  String get role_agreement_incoming => '角色主動來電';

  @override
  String get role_agreement_reminder => '訊息提醒';

  @override
  String get role_agreement_no_content => '未填寫約定內容';

  @override
  String get role_agreement_charge_note => '接聽前確認扣除 20 花花；未接聽不扣費';

  @override
  String get role_agreement_time_pending => '時間待確認';

  @override
  String get role_agreement_status_scheduled => '已約定';

  @override
  String get role_agreement_status_pending => '待啟用提醒';

  @override
  String get role_agreement_status_missed => '未接聽';

  @override
  String get role_agreement_status_ringing => '等待接聽';

  @override
  String get role_agreement_status_accepted => '通話中';

  @override
  String get role_agreement_status_refunded => '連線失敗（已退花）';

  @override
  String get role_agreement_status_delivery_failed => '通知發送失敗';

  @override
  String get role_agreement_status_dnd => '勿擾時段未發送';

  @override
  String role_agreement_status_unknown(String status) {
    return '狀態：$status';
  }

  @override
  String get role_agreement_status_completed => '已完成';

  @override
  String get role_agreement_status_cancelled => '已取消';

  @override
  String get ui_sign_in_again => '請重新登入後再試。';

  @override
  String world_regenerate_insufficient(int price) {
    return '花花不足，重新生成需要 $price 朵';
  }

  @override
  String world_regenerate_paid_confirm(int price) {
    return '今日 3 次免費額度已用完，依原回覆模式收取 $price 朵花花。是否繼續？';
  }

  @override
  String world_mode_cost_success(int price) {
    return '$price 朵花花／成功回覆';
  }

  @override
  String get world_photo_unavailable =>
      '目前世界觀 AI 尚未串接照片上傳與辨識。照片不會傳送，也不會扣花花；待世界觀媒體 API 完成後才能正式送出。';

  @override
  String world_character_state(String name) {
    return '$name · 角色狀態';
  }

  @override
  String world_delete_segment_confirm(String speaker) {
    return '確定只刪除「$speaker」的這一段嗎？其他角色與旁白會保留。刪除後無法復原。';
  }

  @override
  String world_delete_selected_confirm(int count) {
    return '確定刪除選取的 $count 段對話？其他未選取的角色與旁白會保留。刪除後無法還原。';
  }

  @override
  String world_screenshot_title(String name) {
    return '與$name的專屬時光';
  }

  @override
  String world_selected_count(int count) {
    return '已選 $count 段（可繼續點選）';
  }

  @override
  String get world_regenerate_tooltip => '重新生成（每日前 3 次免費，之後依模式扣花花）';

  @override
  String get world_continue_tooltip => '繼續回覆（依目前模式扣花花）';

  @override
  String world_retry_after_back(String error) {
    return '$error\n可返回後重試';
  }

  @override
  String get world_brand_footer => '戀戀拾光 · 開放世界';

  @override
  String get activity_daily_checkin => '每日活動簽到';

  @override
  String get activity_daily_note => '每天簽到領取活動專屬獎勵（台灣時間 00:00 重置）';

  @override
  String activity_checkin_success(int amount, String reward) {
    return '簽到成功，獲得 $amount $reward！';
  }

  @override
  String get activity_checkin_failed => '簽到失敗，請稍後再試';

  @override
  String get activity_checkin_closed => '活動簽到目前未開放';

  @override
  String get activity_checkin_login => '請先登入才能領取活動簽到獎勵';

  @override
  String get activity_checkin_load_failed => '簽到紀錄讀取失敗';

  @override
  String activity_today_reward(String reward) {
    return '今日獎勵：$reward';
  }

  @override
  String activity_checkin_days(int days) {
    return '本活動累計簽到 $days 天';
  }

  @override
  String get activity_checkin_claim => '領取今日簽到獎勵';

  @override
  String get creator_monthly_combined_note => '公開角色與公開世界合計完成 3 個，即可領取 300 朵花花。';

  @override
  String creator_monthly_breakdown(int characters, int worlds) {
    return '公開角色 $characters 個・公開世界 $worlds 個';
  }

  @override
  String creator_monthly_progress(int count) {
    return '本月公開作品進度：$count / 3';
  }

  @override
  String get creator_monthly_claim => '領取 300 朵花花';

  @override
  String get creator_monthly_count_rule =>
      '計算方式：公開角色與公開世界合併計算；同一作品只計一次，私人或未公開作品不計入。';

  @override
  String get creator_monthly_verify_note =>
      '達成 3 個公開作品後可領取 300 朵花花；獎勵領取狀態仍由伺服器驗證。';

  @override
  String get role_agreement_tab_memo => '我的備忘';

  @override
  String get role_agreement_tab_appointments => '角色約定';

  @override
  String get role_agreement_notice_call => '拾光約定・角色來電';

  @override
  String get role_agreement_notice_reminder => '拾光約定提醒';

  @override
  String get role_agreement_notice_due => '約定時間到了';

  @override
  String get role_agreement_notice_view_call => '查看來電';

  @override
  String get role_agreement_notice_view_reminder => '查看提醒';

  @override
  String creator_monthly_remaining(int count) {
    return '尚差 $count 個公開作品';
  }

  @override
  String get limited_memory_character_partial_failure => '部分角色讀取失敗，可下拉重新整理。';

  @override
  String get limited_memory_character_prompt => '選擇曾經聊過的角色，留下本次活動的專屬回憶。';

  @override
  String limited_memory_character_searching(int checked, int total) {
    return '正在尋找聊過的角色… $checked / $total';
  }

  @override
  String get limited_memory_character_public_chatted => '聊過的公開角色';

  @override
  String get limited_memory_character_chat_first => '先與喜歡的角色聊聊天，再來生成限定回憶吧。';

  @override
  String get limited_memory_character_chatted => '聊過的角色';

  @override
  String get social_promotion_invite_title => '恭喜您成功公開作品！';

  @override
  String get social_promotion_invite_body => '想讓更多玩家認識您的創作嗎？戀戀拾光官方很樂意免費協助您宣傳！';

  @override
  String get social_promotion_invite_later => '下次再說';

  @override
  String get social_promotion_invite_accept => '我想讓官方幫忙宣傳！';

  @override
  String get social_promotion_unsupported_format =>
      '不支援此格式，請選擇 JPG、PNG、WEBP、MP4 或 MOV。';

  @override
  String get social_promotion_media_limit => '圖片最多 10 MB，影片最多 50 MB。';

  @override
  String get social_promotion_media_size_invalid => '素材大小不符合限制。';

  @override
  String get social_promotion_incomplete => '請完成文案、素材、創作者名稱與 ID，並勾選授權同意。';

  @override
  String get social_promotion_submitted => '已送出宣傳申請，謝謝您的創作！';

  @override
  String get social_promotion_title => '官方宣傳計畫';

  @override
  String get social_promotion_hero_title => '讓更多人遇見您的作品';

  @override
  String get social_promotion_hero_subtitle => '每一份創作，都值得被更多人看見。';

  @override
  String get social_promotion_intro =>
      '感謝您在戀戀拾光創造了獨一無二的故事！如果您願意讓官方免費協助宣傳作品，歡迎填寫以下宣傳內文並上傳素材。文末將自動附上您的創作者名稱及 ID。';

  @override
  String get social_promotion_no_works => '目前沒有可投稿的公開作品。請先公開角色或世界。';

  @override
  String get social_promotion_work => '宣傳作品';

  @override
  String get social_promotion_world => '世界';

  @override
  String get social_promotion_published => '已完成宣傳';

  @override
  String get social_promotion_pending => '已送出，等待官方處理';

  @override
  String get social_promotion_return_reason => '退回原因：';

  @override
  String get social_promotion_incomplete_previous => '上次投稿尚未完成，請重新選擇素材並送出。';

  @override
  String get social_promotion_caption => '宣傳內文';

  @override
  String get social_promotion_caption_hint => '在這裡介紹您的角色或世界，讓更多玩家認識您的創作吧！';

  @override
  String get social_promotion_not_set => '未設定';

  @override
  String get social_promotion_creator_id => '創作者 ID';

  @override
  String get social_promotion_appended => '將自動附於宣傳文末，無須重複輸入。';

  @override
  String get social_promotion_identity_required => '請先至個人主頁設定暱稱與 ID。';

  @override
  String get social_promotion_media => '宣傳素材';

  @override
  String get social_promotion_video => '影片';

  @override
  String get social_promotion_image => '圖片';

  @override
  String get social_promotion_preview => '素材預覽';

  @override
  String get social_promotion_preview_unavailable => '此裝置無法預覽這個檔案，但仍可上傳原始素材。';

  @override
  String get social_promotion_preview_original => '預覽原始素材';

  @override
  String get social_promotion_upload => '上傳一張圖片或一部影片';

  @override
  String get social_promotion_replace => '更換素材';

  @override
  String get social_promotion_format_limits =>
      'JPG / PNG / WEBP：10 MB｜MP4 / MOV：50 MB';

  @override
  String get social_promotion_media_use => '宣傳素材處理說明';

  @override
  String get social_promotion_images_use =>
      '圖片：官方將加上「戀戀拾光」、「新角色公開／新世界公開」及您的創作者名稱。';

  @override
  String get social_promotion_videos_use =>
      '影片：保留您的原始創作，不進行額外修改。素材將用於官方 IG 與 Threads 宣傳。';

  @override
  String get social_promotion_consent =>
      '我確認擁有素材的使用權利，並同意戀戀拾光官方依上述方式使用本次提交的文案及素材進行社群宣傳。';

  @override
  String get social_promotion_sending => '投稿處理中，請勿離開';

  @override
  String get social_promotion_submit => '送出宣傳申請';

  @override
  String get social_promotion_footer => '免費宣傳・自願參加・由官方審核後安排發布';

  @override
  String get social_promotion_studio_entry => '申請官方免費宣傳';

  @override
  String social_promotion_load_failed(String error) {
    return '讀取作品失敗：$error';
  }

  @override
  String social_promotion_status_failed(String error) {
    return '讀取投稿狀態失敗：$error';
  }

  @override
  String social_promotion_select_failed(String error) {
    return '無法選取素材：$error';
  }

  @override
  String social_promotion_submit_failed(String error) {
    return '投稿未完成：$error';
  }

  @override
  String get social_promotion_file_type => '圖片 / 影片';

  @override
  String get world_secret_required_field => '此欄位不可留白';

  @override
  String get world_secret_editor_explanation =>
      '請撰寫秘密篇章正文。AI 優先比對玩家已發生的劇情；也可以選填「備援解鎖條件」，供正文判斷未通過時再審核。兩者都需要真實的劇情證據。';

  @override
  String get world_secret_backup_condition => '備援解鎖條件（選填）';

  @override
  String get world_secret_condition_hint => '只有實際劇情達成才會解鎖；不能只填數字或關鍵字。';

  @override
  String get world_secret_locked_toast => '劇情還未解鎖喔~';

  @override
  String get world_secret_untitled => '未命名篇章';

  @override
  String world_secret_chapter_label(String number, String title) {
    return '第$number篇章　$title';
  }

  @override
  String world_secret_unlock_count(int unlocked, int total) {
    return '已解鎖 $unlocked / $total';
  }

  @override
  String get call_realtime_status => '即時通話中';

  @override
  String call_realtime_speaking(String name) {
    return '$name 正在說話';
  }

  @override
  String call_realtime_unavailable(String name) {
    return '$name 暫時無法接聽。';
  }

  @override
  String get role_agreement_no_reschedule_target => '沒有找到可修改的未來約定，請先建立約定。';

  @override
  String get role_agreement_multiple_reschedule_targets =>
      '找到多筆約定，請到拾光約定列表選擇要修改的那一筆。';

  @override
  String get role_agreement_reschedule_time_unknown =>
      '新時間無法自動判定，請在接下來的視窗手動選擇日期與時間。';

  @override
  String get role_agreement_lookup_failed => '查詢約定失敗，請稍後再試。';

  @override
  String get mail_reward_limited_frame => '限定頭像框';

  @override
  String get mail_reward_limited_sticker => '限定貼圖';

  @override
  String get character_public_intro_description =>
      '將顯示於前台角色介紹卡，請填寫提供給玩家閱讀的角色介紹。';

  @override
  String get character_public_intro_hint => '介紹角色背景、人物故事，以及想讓玩家了解的資訊……';

  @override
  String get desktop_chat_select_room => '選擇一個聊天室吧！';

  @override
  String get world_new_story_failed => '無法建立新故事，請重試';

  @override
  String creator_support_case_load_error(String error) {
    return '創作者案件載入失敗：$error';
  }

  @override
  String get legal_web_document_hint => '網頁版將在新分頁開啟正式文件，方便完整閱讀。';

  @override
  String get legal_web_open_document => '開啟正式文件';

  @override
  String get sharedWorkUnavailable => '作品目前無法開啟，可能已下架或網路異常。';

  @override
  String get sharedWorkCopyLink => '複製連結';

  @override
  String get sharedWorkCopied => '已複製作品連結';

  @override
  String get sharedWorkCopyFailed => '無法複製網址';

  @override
  String get sharedWorkSignIn => '登入即可開啟故事！';

  @override
  String get sharedWorkEnterWorld => '踏入世界';

  @override
  String get statusMasterLabelText => '啟用狀態欄';

  @override
  String get statusMasterDescriptionText => '包含創作者自訂狀態欄；關閉仍會正常推進故事。';

  @override
  String get worldModeSyncFailed => '模式已在本機保留，但跨裝置同步失敗，請連線後重新選擇一次。';

  @override
  String get worldReplyUnconfirmed => '尚未確認本輪回覆。';

  @override
  String get worldReplyRetrySame => '尚未確認本輪新回覆，請重試同一筆請求以避免重複扣花。';

  @override
  String get worldRoomMismatch => '房間資料不一致，為避免顯示其他劇情，已停止載入。請稍後再試。';

  @override
  String get worldResetWait => '請先等目前的回覆完成，再重置記憶。';

  @override
  String get worldResetFailed => '重置記憶失敗，請稍後再試。';

  @override
  String get worldStatusSaveFailed => '狀態欄設定失敗，請稍後再試。';

  @override
  String get worldProfileSynced => '世界觀拾光檔案已同步，下一輪 AI 對話將使用。';

  @override
  String get sharedWorkStoryBegins => '屬於你的故事，從這裡開始。';

  @override
  String get sharedWorkOpenApp => '開啟戀戀拾光 App';

  @override
  String get sharedWorkAndroidHint => '已安裝 App 將開啟作品介紹；尚未安裝請前往 Google Play。';

  @override
  String get sharedWorkGooglePlay => '前往 Google Play';

  @override
  String get sharedWorkDownloadApp => '下載戀戀拾光 App';

  @override
  String get sharedWorkReadFailed => '暫時無法讀取作品，請稍後再試。';

  @override
  String get memoryRoomNotCreated => '聊天室尚未建立，無法讀取記憶。';

  @override
  String get memoryRoomOwnerMismatch => '聊天室與目前玩家／角色不相符，無法讀取記憶。';

  @override
  String get memoryProfileSyncing => '拾光檔案同步中，請返回聊天室後重新開啟。';

  @override
  String get memoryProfileNotBound => '聊天室尚未綁定拾光檔案，無法確認記憶範圍。';

  @override
  String get memoryProfileUnverified => '無法確認目前拾光檔案，請返回聊天室重新選擇。';

  @override
  String worldFeaturePreviewNotice(String feature) {
    return '$feature 的正式資料與後端尚未串接，目前是聊天室介面預覽。';
  }

  @override
  String get worldSceneSendDraftFirst => '請先送出目前輸入框內容，再開始劇場。';

  @override
  String worldDialogueSegmentsDeleted(int count) {
    return '已刪除 $count 段對話。';
  }

  @override
  String worldScreenshotContinued(String name) {
    return '$name（續）';
  }

  @override
  String get worldScreenshotNoDialogue => '沒有可以輸出的對話。';

  @override
  String get worldScreenshotTooLong => '選取的對話太長，請減少勾選段數後再截圖。';

  @override
  String get worldScreenshotEncodeFailed => '長截圖編碼失敗。';

  @override
  String worldScreenshotShareFailed(String error) {
    return '截圖分享失敗：$error';
  }

  @override
  String get creator_unique_players_v1 => '角色遊玩人數（不重複）';

  @override
  String get creator_unique_players_scope_v1 =>
      '僅統計功能啟用後成功遊玩的不同帳號，不含創作者本人；歷史資料尚未回填。';

  @override
  String get creator_scene_background_label => '劇情背景設定（選填）';

  @override
  String get creator_scene_background_hint => '填寫本劇場專屬的世界線、前情、事件、人物關係及伏筆。';

  @override
  String get creator_scene_background_note =>
      '此設定僅供創作者編輯及 AI 演繹，不直接顯示給玩家。故事可能自然揭露設定，請勿填入真實個資或機密。';

  @override
  String get creator_scene_background_retry => '背景讀取失敗，點此重試';

  @override
  String get creator_scene_background_too_long => '劇情背景設定最多 6,000 字。';

  @override
  String get shiguang_guide_title => '小戀導航｜拾光指南';

  @override
  String get shiguang_guide_view => '查看教學';

  @override
  String get shiguang_guide_skip => '跳過';

  @override
  String get shiguang_guide_back => '上一步';

  @override
  String get shiguang_guide_next => '下一步';

  @override
  String get shiguang_guide_done => '完成';

  @override
  String get shiguang_guide_library_intro => '想了解哪個功能？點選即可重新觀看，無須重置紀錄。';

  @override
  String shiguang_guide_step_count(int count) {
    return '$count 個步驟';
  }

  @override
  String get shiguang_guide_notice_title => '拾光指南正式登場！';

  @override
  String get shiguang_guide_notice_body => '現在可以從設定隨時查看各項功能的使用教學囉！';

  @override
  String get shiguang_guide_notice_dismiss => '我知道了';

  @override
  String get shiguang_guide_notice_open => '前往看看';

  @override
  String get shiguang_guide_topic_home => '首頁與探索';

  @override
  String get shiguang_guide_topic_chat => '一般聊天室';

  @override
  String get shiguang_guide_topic_chatSettings => '聊天設定與記憶';

  @override
  String get shiguang_guide_topic_world => '開放世界';

  @override
  String get shiguang_guide_topic_agreement => '拾光約定';

  @override
  String get shiguang_guide_topic_affection => '好感度';

  @override
  String get shiguang_guide_topic_moments => '拾光牆';

  @override
  String get shiguang_guide_topic_event => '活動頁';

  @override
  String get shiguang_guide_topic_shop => '活動商店';

  @override
  String get shiguang_guide_topic_character => '角色創作';

  @override
  String get shiguang_guide_topic_worldCreate => '世界創作';

  @override
  String get shiguang_guide_topic_profile => '個人主頁與收藏';

  @override
  String get shiguang_guide_step_1_title => '找到喜歡的角色';

  @override
  String get shiguang_guide_step_1_body =>
      '在推薦與邂逅探索角色，也可以搜尋或收藏作品。開放世界則有獨立世界觀與多名人物。';

  @override
  String get shiguang_guide_step_2_title => '每日花花與通知';

  @override
  String get shiguang_guide_step_2_body => '記得查看每日任務、登入獎勵與信箱；活動入口及公告可能有期間限定消息。';

  @override
  String get shiguang_guide_step_3_title => '切換聊天模式';

  @override
  String get shiguang_guide_step_3_body =>
      '點上方目前模式旁的箭頭，可以切換閒聊、劇情、沉浸、共鳴。每輪所需花花以模式選單顯示為準。';

  @override
  String get shiguang_guide_step_4_title => '重新生成與繼續';

  @override
  String get shiguang_guide_step_4_body =>
      '輸入框附近的重新生成可改寫上一則 AI 回覆；繼續則讓故事接著演下去。操作前請留意花花與免費次數提示。';

  @override
  String get shiguang_guide_step_5_title => '管理對話';

  @override
  String get shiguang_guide_step_5_body =>
      '長按訊息（網頁依畫面操作選單）可查看可用的編輯、刪除與分享等操作。刪除可能影響後續劇情，請先確認。';

  @override
  String get shiguang_guide_step_6_title => '更多聊天室功能';

  @override
  String get shiguang_guide_step_6_body =>
      '右上方選單與輸入框工具箱內有對話紀錄、記憶、拾光檔案及狀態欄等功能。也可在設定的拾光指南重看教學。';

  @override
  String get shiguang_guide_step_7_title => '拾光檔案';

  @override
  String get shiguang_guide_step_7_body =>
      '在聊天室工具箱選擇拾光檔案，提供角色可使用的稱呼、身分與設定。不同聊天室可有不同設定。';

  @override
  String get shiguang_guide_step_8_title => '狀態欄與記憶';

  @override
  String get shiguang_guide_step_8_body =>
      '依需要開啟玩家狀態欄；創作者自訂狀態欄由作品決定。記憶及摘要可幫助延續故事，但生成內容仍可能有誤差。';

  @override
  String get shiguang_guide_step_9_title => '世界的四種模式';

  @override
  String get shiguang_guide_step_9_body => '點上方模式箭頭切換劇情、沉浸、共鳴、互動，消耗以選單顯示為準。';

  @override
  String get shiguang_guide_step_10_title => '與世界人物互動';

  @override
  String get shiguang_guide_step_10_body =>
      '依世界設定與主角、NPC 互動，使用文字描述行動。可以明確說出對誰說話、去了哪裡，幫助故事延續。';

  @override
  String get shiguang_guide_step_11_title => '故事時間及狀態欄';

  @override
  String get shiguang_guide_step_11_body =>
      '用明確的時間描述推進故事，例如「隔天早上」。創作者可設定狀態欄；若有時間或狀態異常，可回報完整上下文。';

  @override
  String get shiguang_guide_step_12_title => '世界記憶與對話';

  @override
  String get shiguang_guide_step_12_body =>
      '右上角選單可查看劇情摘要、人物關係、記憶與對話紀錄；重新生成與繼續在輸入框附近。';

  @override
  String get shiguang_guide_step_13_title => '拾光約定';

  @override
  String get shiguang_guide_step_13_body =>
      '支援的角色與模式中，可透過拾光約定安排角色來電或生活委託。依畫面提示確認時間與內容。';

  @override
  String get shiguang_guide_step_14_title => '來電與通知';

  @override
  String get shiguang_guide_step_14_body =>
      '請確認裝置的通知與通話權限。可用性依裝置、系統與角色設定而異；未接時請查看相關紀錄。';

  @override
  String get shiguang_guide_step_15_title => '好感度與專屬收藏';

  @override
  String get shiguang_guide_step_15_body =>
      '聊天室頂部可查看好感度。隨互動及作品設定，有機會解鎖專屬圖片；可從角色相關選單查看已解鎖內容。';

  @override
  String get shiguang_guide_step_16_title => '拾光牆';

  @override
  String get shiguang_guide_step_16_body =>
      '探索公開對話與角色動態，使用搜尋或依頁面提供的選項瀏覽、收藏與互動。';

  @override
  String get shiguang_guide_step_17_title => '分享前先確認';

  @override
  String get shiguang_guide_step_17_body =>
      '分享對話前先確認選取內容與公開範圍，避免將個人資料或不希望公開的訊息一起分享。';

  @override
  String get shiguang_guide_step_18_title => '活動時間';

  @override
  String get shiguang_guide_step_18_body =>
      '先查看活動期間與頁面說明。部分活動的任務截止和商品兌換截止不同，以該活動公告為準。';

  @override
  String get shiguang_guide_step_19_title => '簽到與任務';

  @override
  String get shiguang_guide_step_19_body =>
      '若活動開放簽到或任務，完成指定條件後記得領取獎勵。每日重置與有效次數依活動規則。';

  @override
  String get shiguang_guide_step_20_title => '活動貨幣與商店';

  @override
  String get shiguang_guide_step_20_body =>
      '活動貨幣與一般花花不同（依活動設定）。有商店時可從活動頁進入，查看兌換價格與限量條件。';

  @override
  String get shiguang_guide_step_21_title => '兌換限定商品';

  @override
  String get shiguang_guide_step_21_body =>
      '先確認活動貨幣餘額、商品價格、兌換上限及截止時間，再確認兌換。不同商品的使用入口可能不同。';

  @override
  String get shiguang_guide_step_22_title => '建立人物設定';

  @override
  String get shiguang_guide_step_22_body =>
      '先填寫角色基本資料、個性、背景、故事開場及第一句。清楚的設定能幫助角色維持一致。';

  @override
  String get shiguang_guide_step_23_title => '自訂回覆格式';

  @override
  String get shiguang_guide_step_23_body =>
      '可在創作設定中描述固定狀態欄及顯示條件。多人心聲可一人一行，也可依作品指定特殊格式。';

  @override
  String get shiguang_guide_step_24_title => '測試再發布';

  @override
  String get shiguang_guide_step_24_body =>
      '使用上方試玩檢查對話風格及設定，再依頁面選項儲存或發布。只發布有權使用的原創內容與素材。';

  @override
  String get shiguang_guide_step_25_title => '建立世界規則';

  @override
  String get shiguang_guide_step_25_body =>
      '在基本設定中說明時空背景、世界觀規則與故事背景。玩家公開簡介與完整世界設定用途不同。';

  @override
  String get shiguang_guide_step_26_title => '人物與 NPC';

  @override
  String get shiguang_guide_step_26_body =>
      '在人物分頁建立主角及 NPC，明確寫出姓名、性格與關係，避免人物設定混淆。';

  @override
  String get shiguang_guide_step_27_title => '故事、秘密與狀態欄';

  @override
  String get shiguang_guide_step_27_body =>
      '設定故事開場、第一句、自訂狀態欄及秘密篇章。秘密內容依條件出現，不應放在公開簡介。發布前先確認內容與可見性。';

  @override
  String get shiguang_guide_step_28_title => '裝飾與收藏';

  @override
  String get shiguang_guide_step_28_body =>
      '個人主頁與設定可管理個人資料、主題及已取得的裝飾；聊天室專屬背景及收藏品依各自入口操作。';

  @override
  String get shiguang_guide_step_29_title => '重新查看教學';

  @override
  String get shiguang_guide_step_29_body =>
      '設定 → 小戀導航｜拾光指南，可以隨時重看各項教學，不會清除已完成的紀錄。';

  @override
  String get shiguang_guide_choose_chat => '先選擇一位角色並進入聊天室，小戀會接著引導你。';

  @override
  String get shiguang_guide_choose_world => '先選擇一個開放世界並進入故事，小戀會接著引導你。';

  @override
  String get shiguang_guide_choose_event => '請從首頁進入目前開放的活動；若暫無活動，請等活動開始後再試。';
}
