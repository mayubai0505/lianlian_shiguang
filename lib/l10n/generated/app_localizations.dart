import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_id.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_ms.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_th.dart';
import 'app_localizations_vi.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('hi'),
    Locale('id'),
    Locale('ja'),
    Locale('ko'),
    Locale('ms'),
    Locale('pt'),
    Locale('th'),
    Locale('vi'),
    Locale('zh'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant')
  ];

  /// No description provided for @settingsTitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'設定'**
  String get settingsTitle;

  /// No description provided for @changeTheme.
  ///
  /// In zh_Hant, this message translates to:
  /// **'更換主題顏色'**
  String get changeTheme;

  /// No description provided for @feedback.
  ///
  /// In zh_Hant, this message translates to:
  /// **'反饋建議'**
  String get feedback;

  /// No description provided for @changeLanguage.
  ///
  /// In zh_Hant, this message translates to:
  /// **'更換語言'**
  String get changeLanguage;

  /// No description provided for @allFriendsTitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'所有好友'**
  String get allFriendsTitle;

  /// No description provided for @noFriendsMessage.
  ///
  /// In zh_Hant, this message translates to:
  /// **'您還沒有任何好友。'**
  String get noFriendsMessage;

  /// No description provided for @unknownCharacter.
  ///
  /// In zh_Hant, this message translates to:
  /// **'未知角色'**
  String get unknownCharacter;

  /// No description provided for @errorLoadingFriends.
  ///
  /// In zh_Hant, this message translates to:
  /// **'載入好友列表時發生錯誤: {error}'**
  String errorLoadingFriends(String error);

  /// No description provided for @tagGentle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'溫柔'**
  String get tagGentle;

  /// No description provided for @tagCheerful.
  ///
  /// In zh_Hant, this message translates to:
  /// **'開朗'**
  String get tagCheerful;

  /// No description provided for @tagLively.
  ///
  /// In zh_Hant, this message translates to:
  /// **'活潑'**
  String get tagLively;

  /// No description provided for @tagMischievous.
  ///
  /// In zh_Hant, this message translates to:
  /// **'調皮'**
  String get tagMischievous;

  /// No description provided for @tagRichYoungLady.
  ///
  /// In zh_Hant, this message translates to:
  /// **'千金'**
  String get tagRichYoungLady;

  /// No description provided for @tagRichYoungMaster.
  ///
  /// In zh_Hant, this message translates to:
  /// **'少爺'**
  String get tagRichYoungMaster;

  /// No description provided for @tagWealthyFamily.
  ///
  /// In zh_Hant, this message translates to:
  /// **'豪門'**
  String get tagWealthyFamily;

  /// No description provided for @tagScheming.
  ///
  /// In zh_Hant, this message translates to:
  /// **'勾心鬥角'**
  String get tagScheming;

  /// No description provided for @tagPossessive.
  ///
  /// In zh_Hant, this message translates to:
  /// **'佔有'**
  String get tagPossessive;

  /// No description provided for @tagParanoid.
  ///
  /// In zh_Hant, this message translates to:
  /// **'偏執'**
  String get tagParanoid;

  /// No description provided for @tagPersistent.
  ///
  /// In zh_Hant, this message translates to:
  /// **'執著'**
  String get tagPersistent;

  /// No description provided for @tagUncle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'大叔'**
  String get tagUncle;

  /// No description provided for @tagAuntie.
  ///
  /// In zh_Hant, this message translates to:
  /// **'阿姨'**
  String get tagAuntie;

  /// No description provided for @tagSeniorSister.
  ///
  /// In zh_Hant, this message translates to:
  /// **'學姊'**
  String get tagSeniorSister;

  /// No description provided for @tagJuniorBrother.
  ///
  /// In zh_Hant, this message translates to:
  /// **'學弟'**
  String get tagJuniorBrother;

  /// No description provided for @tagHandsome.
  ///
  /// In zh_Hant, this message translates to:
  /// **'帥'**
  String get tagHandsome;

  /// No description provided for @tagStunning.
  ///
  /// In zh_Hant, this message translates to:
  /// **'美艷動人'**
  String get tagStunning;

  /// No description provided for @tagContrast.
  ///
  /// In zh_Hant, this message translates to:
  /// **'反差'**
  String get tagContrast;

  /// No description provided for @tagFlirty.
  ///
  /// In zh_Hant, this message translates to:
  /// **'開車'**
  String get tagFlirty;

  /// No description provided for @tagAgeGap.
  ///
  /// In zh_Hant, this message translates to:
  /// **'年齡差'**
  String get tagAgeGap;

  /// No description provided for @userNotFoundError.
  ///
  /// In zh_Hant, this message translates to:
  /// **'找不到使用者'**
  String get userNotFoundError;

  /// No description provided for @imageDataMismatchError.
  ///
  /// In zh_Hant, this message translates to:
  /// **'圖片資料不一致，請重新選擇圖片。'**
  String get imageDataMismatchError;

  /// No description provided for @createCharacterTitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'創建角色'**
  String get createCharacterTitle;

  /// No description provided for @charAlbumTitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色相冊 (第一張為主要頭像)'**
  String get charAlbumTitle;

  /// No description provided for @charNameLabel.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色名稱:'**
  String get charNameLabel;

  /// No description provided for @charDescSection.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色描述:'**
  String get charDescSection;

  /// No description provided for @charAgeLabel.
  ///
  /// In zh_Hant, this message translates to:
  /// **'年齡:'**
  String get charAgeLabel;

  /// No description provided for @charJobLabel.
  ///
  /// In zh_Hant, this message translates to:
  /// **'職業:'**
  String get charJobLabel;

  /// No description provided for @charBirthdayLabel.
  ///
  /// In zh_Hant, this message translates to:
  /// **'生日:(MMDD)'**
  String get charBirthdayLabel;

  /// No description provided for @charGenderLabel.
  ///
  /// In zh_Hant, this message translates to:
  /// **'性別'**
  String get charGenderLabel;

  /// No description provided for @genderNotSelected.
  ///
  /// In zh_Hant, this message translates to:
  /// **'未選擇'**
  String get genderNotSelected;

  /// No description provided for @genderMale.
  ///
  /// In zh_Hant, this message translates to:
  /// **'男'**
  String get genderMale;

  /// No description provided for @genderFemale.
  ///
  /// In zh_Hant, this message translates to:
  /// **'女'**
  String get genderFemale;

  /// No description provided for @genderOther.
  ///
  /// In zh_Hant, this message translates to:
  /// **'其他'**
  String get genderOther;

  /// No description provided for @charHeightLabel.
  ///
  /// In zh_Hant, this message translates to:
  /// **'身高:(cm)'**
  String get charHeightLabel;

  /// No description provided for @charAppearanceLabel.
  ///
  /// In zh_Hant, this message translates to:
  /// **'外貌形容:'**
  String get charAppearanceLabel;

  /// No description provided for @charPersonalityTagsSection.
  ///
  /// In zh_Hant, this message translates to:
  /// **'個性標籤'**
  String get charPersonalityTagsSection;

  /// No description provided for @charOtherPersonalityTagsHint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'其他個性標籤...'**
  String get charOtherPersonalityTagsHint;

  /// No description provided for @otherSectionTitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'其他'**
  String get otherSectionTitle;

  /// No description provided for @charLikesLabel.
  ///
  /// In zh_Hant, this message translates to:
  /// **'喜歡的東西:(例如：草莓蛋糕、貓咪、雨天)'**
  String get charLikesLabel;

  /// No description provided for @charDislikesLabel.
  ///
  /// In zh_Hant, this message translates to:
  /// **'討厭的東西:(例如：苦瓜、吵鬧的地方)'**
  String get charDislikesLabel;

  /// No description provided for @charSecretsLabel.
  ///
  /// In zh_Hant, this message translates to:
  /// **'不為人知的小秘密: (例如：其實是個路癡)'**
  String get charSecretsLabel;

  /// No description provided for @charMannerismsSection.
  ///
  /// In zh_Hant, this message translates to:
  /// **'言行舉止'**
  String get charMannerismsSection;

  /// No description provided for @charToneLabel.
  ///
  /// In zh_Hant, this message translates to:
  /// **'說話語氣與風格: (例如：對陌生人冷淡)'**
  String get charToneLabel;

  /// No description provided for @charDialogueExampleLabel.
  ///
  /// In zh_Hant, this message translates to:
  /// **'對話範例: (玩家：你真好！ 角色：...喔。)'**
  String get charDialogueExampleLabel;

  /// No description provided for @charBackgroundSection.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色背景:'**
  String get charBackgroundSection;

  /// No description provided for @charBackgroundHint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'輸入角色的背景故事 (最多 2500 字)'**
  String get charBackgroundHint;

  /// No description provided for @charStoryStartSection.
  ///
  /// In zh_Hant, this message translates to:
  /// **'劇情開頭:'**
  String get charStoryStartSection;

  /// No description provided for @charStoryStartHint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'輸入角色的劇情 (最多 2500 字)'**
  String get charStoryStartHint;

  /// No description provided for @charStorySummaryLabel.
  ///
  /// In zh_Hant, this message translates to:
  /// **'故事簡介 (最多 50 字，會顯示在邂逅卡片上)'**
  String get charStorySummaryLabel;

  /// No description provided for @charExtraInfoSection.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色其他補充:'**
  String get charExtraInfoSection;

  /// No description provided for @charExtraInfoHint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'輸入補充內容...'**
  String get charExtraInfoHint;

  /// No description provided for @charPublicToggleLabel.
  ///
  /// In zh_Hant, this message translates to:
  /// **'公開讓其他玩家遊玩嗎？'**
  String get charPublicToggleLabel;

  /// No description provided for @yes.
  ///
  /// In zh_Hant, this message translates to:
  /// **'是'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In zh_Hant, this message translates to:
  /// **'否'**
  String get no;

  /// No description provided for @createButton.
  ///
  /// In zh_Hant, this message translates to:
  /// **'創建'**
  String get createButton;

  /// No description provided for @saveButton.
  ///
  /// In zh_Hant, this message translates to:
  /// **'儲存'**
  String get saveButton;

  /// No description provided for @cancelButton.
  ///
  /// In zh_Hant, this message translates to:
  /// **'取消'**
  String get cancelButton;

  /// No description provided for @exitCreationTitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'您將退出創角畫面'**
  String get exitCreationTitle;

  /// No description provided for @saveDraftPrompt.
  ///
  /// In zh_Hant, this message translates to:
  /// **'需要儲存為草稿嗎？'**
  String get saveDraftPrompt;

  /// No description provided for @draftNeeded.
  ///
  /// In zh_Hant, this message translates to:
  /// **'需要'**
  String get draftNeeded;

  /// No description provided for @draftNotNeeded.
  ///
  /// In zh_Hant, this message translates to:
  /// **'不需要'**
  String get draftNotNeeded;

  /// No description provided for @editExtraInfoTitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'編輯補充內容'**
  String get editExtraInfoTitle;

  /// No description provided for @nameAndAvatarError.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請填寫角色名稱並至少上傳一張頭像！'**
  String get nameAndAvatarError;

  /// No description provided for @savingStatus.
  ///
  /// In zh_Hant, this message translates to:
  /// **'儲存中...'**
  String get savingStatus;

  /// No description provided for @uploadingImagesStatus.
  ///
  /// In zh_Hant, this message translates to:
  /// **'正在上傳圖片...'**
  String get uploadingImagesStatus;

  /// No description provided for @maxImagesError.
  ///
  /// In zh_Hant, this message translates to:
  /// **'最多只能上傳 10 張圖片。'**
  String get maxImagesError;

  /// No description provided for @uploadingImagesStatusShort.
  ///
  /// In zh_Hant, this message translates to:
  /// **'正在處理圖片...'**
  String get uploadingImagesStatusShort;

  /// No description provided for @savingCharacterData.
  ///
  /// In zh_Hant, this message translates to:
  /// **'正在儲存角色資料...'**
  String get savingCharacterData;

  /// No description provided for @characterCreatedSuccess.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色 \"{charName}\" 已創建！'**
  String characterCreatedSuccess(String charName);

  /// No description provided for @uploadImageTimeoutError.
  ///
  /// In zh_Hant, this message translates to:
  /// **'創建角色失敗：圖片上傳超時，請檢查您的網路連線。'**
  String get uploadImageTimeoutError;

  /// No description provided for @createCharacterGenericError.
  ///
  /// In zh_Hant, this message translates to:
  /// **'創建角色失敗：{error}'**
  String createCharacterGenericError(String error);

  /// No description provided for @settingsSectionAppearance.
  ///
  /// In zh_Hant, this message translates to:
  /// **'外觀與內容'**
  String get settingsSectionAppearance;

  /// No description provided for @settingsSectionAccount.
  ///
  /// In zh_Hant, this message translates to:
  /// **'帳號與內容管理'**
  String get settingsSectionAccount;

  /// No description provided for @settingsSectionAbout.
  ///
  /// In zh_Hant, this message translates to:
  /// **'關於我們'**
  String get settingsSectionAbout;

  /// No description provided for @accountManagement.
  ///
  /// In zh_Hant, this message translates to:
  /// **'帳號管理'**
  String get accountManagement;

  /// No description provided for @userId.
  ///
  /// In zh_Hant, this message translates to:
  /// **'ID:'**
  String get userId;

  /// No description provided for @authMethodGoogle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'Google'**
  String get authMethodGoogle;

  /// No description provided for @authMethodUnknown.
  ///
  /// In zh_Hant, this message translates to:
  /// **'未知'**
  String get authMethodUnknown;

  /// No description provided for @userIdCopied.
  ///
  /// In zh_Hant, this message translates to:
  /// **'使用者 ID 已複製到剪貼簿'**
  String get userIdCopied;

  /// No description provided for @characterManagement.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色管理'**
  String get characterManagement;

  /// No description provided for @viewBlockedCharacters.
  ///
  /// In zh_Hant, this message translates to:
  /// **'查看已封鎖的角色'**
  String get viewBlockedCharacters;

  /// No description provided for @privacyPolicy.
  ///
  /// In zh_Hant, this message translates to:
  /// **'隱私條款'**
  String get privacyPolicy;

  /// No description provided for @termsOfService.
  ///
  /// In zh_Hant, this message translates to:
  /// **'服務條款'**
  String get termsOfService;

  /// No description provided for @logoutButton.
  ///
  /// In zh_Hant, this message translates to:
  /// **'登出帳號'**
  String get logoutButton;

  /// No description provided for @logoutDialogTitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'你要登出了嗎?(´;ω;`)'**
  String get logoutDialogTitle;

  /// No description provided for @logoutDialogActionCancel.
  ///
  /// In zh_Hant, this message translates to:
  /// **'我按錯了'**
  String get logoutDialogActionCancel;

  /// No description provided for @logoutDialogActionConfirm.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確認'**
  String get logoutDialogActionConfirm;

  /// No description provided for @logoutSuccessSnackbar.
  ///
  /// In zh_Hant, this message translates to:
  /// **'好的!那我等你回來(´∀` )'**
  String get logoutSuccessSnackbar;

  /// No description provided for @deleteAccountButton.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除帳號'**
  String get deleteAccountButton;

  /// No description provided for @deleteAccountDialogTitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'你確定要刪掉這個帳號?இдஇ'**
  String get deleteAccountDialogTitle;

  /// No description provided for @deleteAccountDialogContent.
  ///
  /// In zh_Hant, this message translates to:
  /// **'這個操作無法復原，所有資料都會被永久刪除！'**
  String get deleteAccountDialogContent;

  /// No description provided for @deleteAccountDialogActionCancel.
  ///
  /// In zh_Hant, this message translates to:
  /// **'沒有,我沒有要刪掉'**
  String get deleteAccountDialogActionCancel;

  /// No description provided for @deleteAccountDialogActionConfirm.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確定'**
  String get deleteAccountDialogActionConfirm;

  /// No description provided for @deleteAccountSuccessSnackbar.
  ///
  /// In zh_Hant, this message translates to:
  /// **'帳號已成功刪除。'**
  String get deleteAccountSuccessSnackbar;

  /// No description provided for @appDisclaimer.
  ///
  /// In zh_Hant, this message translates to:
  /// **'遊戲裡面的角色與場景皆為虛構,請勿帶入現實!'**
  String get appDisclaimer;

  /// 顯示 App 版本號
  ///
  /// In zh_Hant, this message translates to:
  /// **'App 版本: {version}'**
  String appVersion(String version);

  /// No description provided for @dialogTitleHint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'提示'**
  String get dialogTitleHint;

  /// No description provided for @completeProfilePrompt.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請先編輯您的個人檔案以完善資料喔！'**
  String get completeProfilePrompt;

  /// No description provided for @goToEdit.
  ///
  /// In zh_Hant, this message translates to:
  /// **'前往編輯'**
  String get goToEdit;

  /// No description provided for @later.
  ///
  /// In zh_Hant, this message translates to:
  /// **'稍後'**
  String get later;

  /// No description provided for @chattingWith.
  ///
  /// In zh_Hant, this message translates to:
  /// **'與 {friendName} 聊天'**
  String chattingWith(String friendName);

  /// No description provided for @chatContentWith.
  ///
  /// In zh_Hant, this message translates to:
  /// **'與 {friendName} 的聊天內容'**
  String chatContentWith(String friendName);

  /// No description provided for @chatInputHint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'輸入訊息...'**
  String get chatInputHint;

  /// 當找不到角色個人檔案時顯示的錯誤訊息
  ///
  /// In zh_Hant, this message translates to:
  /// **'找不到角色資料'**
  String get characterNotFoundError;

  /// 從 Firestore 讀取角色詳細資料失敗時顯示的錯誤訊息
  ///
  /// In zh_Hant, this message translates to:
  /// **'讀取角色詳情失敗: {errorDetails}'**
  String errorLoadingCharacterDetails(String errorDetails);

  /// No description provided for @charInitialRelationshipLabel.
  ///
  /// In zh_Hant, this message translates to:
  /// **'初始關係'**
  String get charInitialRelationshipLabel;

  /// No description provided for @relationship_childhood_friend.
  ///
  /// In zh_Hant, this message translates to:
  /// **'青梅竹馬'**
  String get relationship_childhood_friend;

  /// No description provided for @relationship_senior_junior.
  ///
  /// In zh_Hant, this message translates to:
  /// **'學長學妹'**
  String get relationship_senior_junior;

  /// No description provided for @relationship_bickering_couple.
  ///
  /// In zh_Hant, this message translates to:
  /// **'歡喜冤家'**
  String get relationship_bickering_couple;

  /// No description provided for @relationship_colleagues.
  ///
  /// In zh_Hant, this message translates to:
  /// **'職場同事'**
  String get relationship_colleagues;

  /// No description provided for @relationship_other.
  ///
  /// In zh_Hant, this message translates to:
  /// **'其他 (請手動輸入)'**
  String get relationship_other;

  /// No description provided for @chatModeDaily.
  ///
  /// In zh_Hant, this message translates to:
  /// **'日常模式'**
  String get chatModeDaily;

  /// No description provided for @chatModeStory.
  ///
  /// In zh_Hant, this message translates to:
  /// **'劇情模式'**
  String get chatModeStory;

  /// No description provided for @chatModeImmersive.
  ///
  /// In zh_Hant, this message translates to:
  /// **'沉浸模式'**
  String get chatModeImmersive;

  /// No description provided for @chatModeGemini.
  ///
  /// In zh_Hant, this message translates to:
  /// **'生活陪伴'**
  String get chatModeGemini;

  /// No description provided for @announcement_new.
  ///
  /// In zh_Hant, this message translates to:
  /// **'新公告'**
  String get announcement_new;

  /// No description provided for @mail_notification.
  ///
  /// In zh_Hant, this message translates to:
  /// **'有新的時光信件寄達囉，快去羊皮卷看看吧！'**
  String get mail_notification;

  /// No description provided for @customer_service_reply.
  ///
  /// In zh_Hant, this message translates to:
  /// **'客服回覆'**
  String get customer_service_reply;

  /// No description provided for @system_announcement.
  ///
  /// In zh_Hant, this message translates to:
  /// **'系統公告'**
  String get system_announcement;

  /// No description provided for @empty_announcement.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前沒有任何公告喔'**
  String get empty_announcement;

  /// No description provided for @untitled.
  ///
  /// In zh_Hant, this message translates to:
  /// **'無標題'**
  String get untitled;

  /// No description provided for @no_content.
  ///
  /// In zh_Hant, this message translates to:
  /// **'無內容'**
  String get no_content;

  /// No description provided for @privacy_policy_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'《戀戀拾光》隱私權政策'**
  String get privacy_policy_title;

  /// No description provided for @privacy_policy_date.
  ///
  /// In zh_Hant, this message translates to:
  /// **'最近更新日期：2026年4月10日'**
  String get privacy_policy_date;

  /// No description provided for @privacy_policy_body.
  ///
  /// In zh_Hant, this message translates to:
  /// **'歡迎使用《戀戀拾光》（以下簡稱「本服務」）。我們非常重視您的隱私，本政策旨在說明我們如何收集、使用及保護您的個人資訊。\n\n1. 帳戶資訊：\n第三方登入：當您透過 Google、Facebook 或 Apple 帳號登入時，我們會收集您的 Firebase UID、電子郵件及公開暱稱。\nE-mail 註冊：當您選擇以電子郵件註冊時，我們會收集您的電子郵件帳號。您的登入密碼將透過 Firebase 加密技術進行管理與儲存，開發團隊無法查閱您的原始密碼。 我們承諾將採取業界標準的安全措施保障您的個資安全。\n\n互動資料：為了讓 AI 角色具備連續的記憶，我們會收集並儲存您與AI的對話紀錄與您在遊戲裡面為角色所寫下的內容。\n\n設備資訊：包含設備型號、作業系統版本及唯一設備識別碼，用於系統優化。\n\n2. 資訊的使用方式\n提升AI體驗：利用對話紀錄優化AI的回覆品質與個性連貫性。\n服務營運：用於處理點數充值、消費紀錄及使用者身分驗證。\n安全防護：監測惡意行為，保護伺服器不受攻擊。\n\n3. 第三方技術合作\n本服務採用以下國際主流技術提供支持：\nGoogle Cloud / Firebase：資料存儲與身份驗證。\nOpenRouter / xAI / Meta：提供 AI 模型運算邏輯。\n備註：我們不會向任何廣告商出售您的原始對話紀錄。\n\n4. 資料儲存與刪除\n您的資料將安全地儲存在雲端服務器中。\n您可以隨時聯繫我們要求永久刪除您的帳戶及所有相關對話數據。'**
  String get privacy_policy_body;

  /// No description provided for @terms_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'使用條款'**
  String get terms_title;

  /// No description provided for @terms_date.
  ///
  /// In zh_Hant, this message translates to:
  /// **'最近更新日期：2026年4月10日'**
  String get terms_date;

  /// No description provided for @terms_body.
  ///
  /// In zh_Hant, this message translates to:
  /// **'在使用《戀戀拾光》（以下簡稱「本服務」）前，請仔細閱讀以下條款。開始使用本服務即代表您同意以下內容：\n\n1. 服務本質與免責聲明\n非真人互動：本服務所有角色回覆均由人工智慧（Generative AI）生成。角色言論不代表創作者立場。\n敘事風險：AI可能生成虛構、不準確或令人不適的內容。使用者應具備區分虛構與現實的能力。\n\n2. 虛擬點數與付費模式\n點數性質：本服務內之點數為虛擬商品，一經消耗（如:進入故事、沉浸模式、送出禮物、語音通話）即無法退還。\n成本差異：不同模式（如:日常、故事、沉浸、通話）之點數消耗標準係根據 AI 運算成本設定，本服務保留調整成本之權利。\n\n3. 使用者行為規範\n禁止事項：禁止利用AI生成極端暴力、犯罪引導或違反法律之內容。\n系統干擾：嚴禁透過任何自動化工具、逆向工程手段非法獲取本服務之數據。\n\n4. 智慧財產權與內容所有權\n原創內容：本服務中之角色姓名（如：程安等官方所創建的）、背景設定、劇情劇本、對話文本、遊戲邏輯及專屬品牌名稱，其智慧財產權均屬「戀戀拾光開發團隊」所有。\n第三方授權資源：本服務介面中所使用之圖示（Icons）、字體及表情符號（Emojis），其版權歸原授權方所有（如 Google Material Design、Apple Inc. 等），本服務係依據其開源或授權協議合法使用。\nAI 生成內容：本服務中部分美術圖像係由開發團隊利用 AI 生成工具（如 Niji.journey）產生，開發團隊保證已獲得該工具之商業使用授權。相關圖像之使用權與經營權歸本團隊所有。\n禁止行為：未經本團隊正式授權，嚴禁將上述任何內容用於商業營利、二次散布或進行惡意訓練模型。\n\n5. 服務終止\n若玩家違反上述規定，本服務有權在不預先通知的情況下暫停或永久停用該帳戶。'**
  String get terms_body;

  /// No description provided for @login_required.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請先登入系統'**
  String get login_required;

  /// No description provided for @cloud_character_mgmt.
  ///
  /// In zh_Hant, this message translates to:
  /// **'雲端角色管理'**
  String get cloud_character_mgmt;

  /// No description provided for @connection_error.
  ///
  /// In zh_Hant, this message translates to:
  /// **'連線出錯'**
  String get connection_error;

  /// No description provided for @no_characters_met.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前還沒有認識任何角色喔！'**
  String get no_characters_met;

  /// No description provided for @status_paused.
  ///
  /// In zh_Hant, this message translates to:
  /// **'狀態：已暫停聯繫'**
  String get status_paused;

  /// No description provided for @status_in_progress.
  ///
  /// In zh_Hant, this message translates to:
  /// **'狀態：攻略中'**
  String get status_in_progress;

  /// No description provided for @unblock.
  ///
  /// In zh_Hant, this message translates to:
  /// **'解除封鎖'**
  String get unblock;

  /// No description provided for @block.
  ///
  /// In zh_Hant, this message translates to:
  /// **'封鎖'**
  String get block;

  /// No description provided for @confirm_block_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確定要封鎖嗎？'**
  String get confirm_block_title;

  /// 封鎖確認彈窗的警示文字
  ///
  /// In zh_Hant, this message translates to:
  /// **'封鎖後，將暫時無法收到 {charName} 的訊息喔。'**
  String block_warning_msg(String charName);

  /// No description provided for @think_again.
  ///
  /// In zh_Hant, this message translates to:
  /// **'再想想'**
  String get think_again;

  /// No description provided for @confirm_block_btn.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確定封鎖'**
  String get confirm_block_btn;

  /// No description provided for @no_char_info.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前還沒有這份角色的詳細情報...'**
  String get no_char_info;

  /// No description provided for @private_mailbox.
  ///
  /// In zh_Hant, this message translates to:
  /// **'專屬信箱'**
  String get private_mailbox;

  /// No description provided for @user_info_not_found.
  ///
  /// In zh_Hant, this message translates to:
  /// **'找不到使用者資訊'**
  String get user_info_not_found;

  /// No description provided for @load_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'載入失敗，請稍後再試'**
  String get load_failed;

  /// No description provided for @empty_mailbox.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前信箱空空的喔～'**
  String get empty_mailbox;

  /// No description provided for @system_notification.
  ///
  /// In zh_Hant, this message translates to:
  /// **'系統通知'**
  String get system_notification;

  /// No description provided for @interaction_records.
  ///
  /// In zh_Hant, this message translates to:
  /// **'互動紀錄'**
  String get interaction_records;

  /// No description provided for @liked_content.
  ///
  /// In zh_Hant, this message translates to:
  /// **'按讚過的內容'**
  String get liked_content;

  /// No description provided for @my_favorites.
  ///
  /// In zh_Hant, this message translates to:
  /// **'我的收藏'**
  String get my_favorites;

  /// No description provided for @login_to_view_records.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請先登入以查看紀錄'**
  String get login_to_view_records;

  /// No description provided for @no_likes_yet.
  ///
  /// In zh_Hant, this message translates to:
  /// **'妳還沒有按讚過任何動態喔！'**
  String get no_likes_yet;

  /// No description provided for @empty_favorites.
  ///
  /// In zh_Hant, this message translates to:
  /// **'專屬收藏夾空空的，快去大廳逛逛吧！'**
  String get empty_favorites;

  /// No description provided for @theme_sakura_pink.
  ///
  /// In zh_Hant, this message translates to:
  /// **'櫻花粉'**
  String get theme_sakura_pink;

  /// No description provided for @theme_ocean_blue.
  ///
  /// In zh_Hant, this message translates to:
  /// **'湛藍海'**
  String get theme_ocean_blue;

  /// No description provided for @theme_sunset_orange.
  ///
  /// In zh_Hant, this message translates to:
  /// **'夕陽橙'**
  String get theme_sunset_orange;

  /// No description provided for @theme_mint_forest.
  ///
  /// In zh_Hant, this message translates to:
  /// **'薄荷森'**
  String get theme_mint_forest;

  /// No description provided for @theme_midnight.
  ///
  /// In zh_Hant, this message translates to:
  /// **'深夜模式'**
  String get theme_midnight;

  /// No description provided for @change_atmosphere.
  ///
  /// In zh_Hant, this message translates to:
  /// **'更換氛圍'**
  String get change_atmosphere;

  /// No description provided for @custom_color.
  ///
  /// In zh_Hant, this message translates to:
  /// **'自定義色彩'**
  String get custom_color;

  /// No description provided for @custom_color_desc.
  ///
  /// In zh_Hant, this message translates to:
  /// **'調配妳的專屬氛圍色'**
  String get custom_color_desc;

  /// No description provided for @cancel.
  ///
  /// In zh_Hant, this message translates to:
  /// **'取消'**
  String get cancel;

  /// No description provided for @confirm.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確定'**
  String get confirm;

  /// No description provided for @confirm_delete_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確認刪除'**
  String get confirm_delete_title;

  /// No description provided for @confirm_delete_memory_msg.
  ///
  /// In zh_Hant, this message translates to:
  /// **'您確定要讓他忘記這件事嗎？此操作無法復原喔。'**
  String get confirm_delete_memory_msg;

  /// No description provided for @delete_btn.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除'**
  String get delete_btn;

  /// No description provided for @memory_erased_msg.
  ///
  /// In zh_Hant, this message translates to:
  /// **'這段記憶已經被抹除了'**
  String get memory_erased_msg;

  /// No description provided for @delete_failed_msg.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除失敗'**
  String get delete_failed_msg;

  /// No description provided for @edit_memory_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'編輯回憶'**
  String get edit_memory_title;

  /// No description provided for @modify_memory_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'修改這段記憶...'**
  String get modify_memory_hint;

  /// No description provided for @memory_re_recorded_msg.
  ///
  /// In zh_Hant, this message translates to:
  /// **'記憶已重新記錄'**
  String get memory_re_recorded_msg;

  /// No description provided for @update_failed_msg.
  ///
  /// In zh_Hant, this message translates to:
  /// **'更新失敗'**
  String get update_failed_msg;

  /// No description provided for @update_favorite_failed_msg.
  ///
  /// In zh_Hant, this message translates to:
  /// **'更新收藏狀態失敗'**
  String get update_favorite_failed_msg;

  /// 記事本的標題
  ///
  /// In zh_Hant, this message translates to:
  /// **'{charName}的記事本'**
  String char_notebook_title(String charName);

  /// No description provided for @error_loading_memory.
  ///
  /// In zh_Hant, this message translates to:
  /// **'讀取記憶時發生錯誤'**
  String get error_loading_memory;

  /// No description provided for @empty_notebook_msg.
  ///
  /// In zh_Hant, this message translates to:
  /// **'筆記本裡空空的...\n趕快去聊天，讓他記下關於妳的點點滴滴吧！'**
  String get empty_notebook_msg;

  /// No description provided for @date_format_text.
  ///
  /// In zh_Hant, this message translates to:
  /// **'yyyy年M月d日'**
  String get date_format_text;

  /// No description provided for @remove_special_focus.
  ///
  /// In zh_Hant, this message translates to:
  /// **'取消特別關注'**
  String get remove_special_focus;

  /// No description provided for @mark_special_focus.
  ///
  /// In zh_Hant, this message translates to:
  /// **'標記為特別關注'**
  String get mark_special_focus;

  /// No description provided for @edit_btn.
  ///
  /// In zh_Hant, this message translates to:
  /// **'編輯'**
  String get edit_btn;

  /// No description provided for @load_gallery_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'讀取圖鑑失敗'**
  String get load_gallery_failed;

  /// No description provided for @traditional_chinese.
  ///
  /// In zh_Hant, this message translates to:
  /// **'繁體中文'**
  String get traditional_chinese;

  /// No description provided for @all.
  ///
  /// In zh_Hant, this message translates to:
  /// **'全部'**
  String get all;

  /// No description provided for @official_recommendation.
  ///
  /// In zh_Hant, this message translates to:
  /// **'官方推薦'**
  String get official_recommendation;

  /// No description provided for @my_exclusive.
  ///
  /// In zh_Hant, this message translates to:
  /// **'我的專屬'**
  String get my_exclusive;

  /// No description provided for @encounter_count.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{count} 次邂逅'**
  String encounter_count(int count);

  /// No description provided for @official.
  ///
  /// In zh_Hant, this message translates to:
  /// **'官方'**
  String get official;

  /// No description provided for @private.
  ///
  /// In zh_Hant, this message translates to:
  /// **'私人'**
  String get private;

  /// No description provided for @first_encounter.
  ///
  /// In zh_Hant, this message translates to:
  /// **'初次相遇'**
  String get first_encounter;

  /// No description provided for @char_exclusive_memory.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{charName}的專屬回憶'**
  String char_exclusive_memory(String charName);

  /// No description provided for @affection_required_to_unlock.
  ///
  /// In zh_Hant, this message translates to:
  /// **'好感度需達到 {affectionLevel} 才能解鎖這張回憶喔！'**
  String affection_required_to_unlock(int affectionLevel);

  /// No description provided for @affection.
  ///
  /// In zh_Hant, this message translates to:
  /// **'好感度'**
  String get affection;

  /// No description provided for @unlock.
  ///
  /// In zh_Hant, this message translates to:
  /// **'解鎖'**
  String get unlock;

  /// No description provided for @change_chat_bg.
  ///
  /// In zh_Hant, this message translates to:
  /// **'更換聊天背景'**
  String get change_chat_bg;

  /// No description provided for @confirm_change_chat_bg.
  ///
  /// In zh_Hant, this message translates to:
  /// **'要將「{cgDesc}」設為與 {charName} 的聊天背景嗎？'**
  String confirm_change_chat_bg(String cgDesc, String charName);

  /// No description provided for @bg_changed_to.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已將背景更換為「{cgDesc}」'**
  String bg_changed_to(String cgDesc);

  /// No description provided for @confirm_change.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確定更換'**
  String get confirm_change;

  /// No description provided for @empty_treasure_box.
  ///
  /// In zh_Hant, this message translates to:
  /// **'百寶箱裡空空的...\n快去聊天尋找隱藏的專屬彩蛋吧！'**
  String get empty_treasure_box;

  /// No description provided for @unknown_story.
  ///
  /// In zh_Hant, this message translates to:
  /// **'未知劇情'**
  String get unknown_story;

  /// No description provided for @open_this_memory.
  ///
  /// In zh_Hant, this message translates to:
  /// **'開啟這段回憶'**
  String get open_this_memory;

  /// No description provided for @open_exclusive_story.
  ///
  /// In zh_Hant, this message translates to:
  /// **'開啟專屬劇情'**
  String get open_exclusive_story;

  /// No description provided for @confirm_use_egg.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確定要現在體驗「{eggTitle}」嗎？\n\n(此道具為一次性消耗，使用後將自動進入劇情)'**
  String confirm_use_egg(String eggTitle);

  /// No description provided for @wait_a_bit.
  ///
  /// In zh_Hant, this message translates to:
  /// **'再等等'**
  String get wait_a_bit;

  /// No description provided for @guiding_into_story.
  ///
  /// In zh_Hant, this message translates to:
  /// **'正在引導進入「{eggTitle}」...'**
  String guiding_into_story(String eggTitle);

  /// No description provided for @use_now.
  ///
  /// In zh_Hant, this message translates to:
  /// **'立即使用'**
  String get use_now;

  /// No description provided for @playback_failed_status.
  ///
  /// In zh_Hant, this message translates to:
  /// **'播放失敗，狀態碼：{statusCode}'**
  String playback_failed_status(String statusCode);

  /// No description provided for @playback_error.
  ///
  /// In zh_Hant, this message translates to:
  /// **'播放發生錯誤'**
  String get playback_error;

  /// No description provided for @unknown_contact.
  ///
  /// In zh_Hant, this message translates to:
  /// **'未知聯絡人'**
  String get unknown_contact;

  /// No description provided for @call_memory_with.
  ///
  /// In zh_Hant, this message translates to:
  /// **'與 {charName} 的通話回憶'**
  String call_memory_with(String charName);

  /// No description provided for @unlock_affection_requirement.
  ///
  /// In zh_Hant, this message translates to:
  /// **'好感度{affection}解鎖'**
  String unlock_affection_requirement(int affection);

  /// No description provided for @no_call_record.
  ///
  /// In zh_Hant, this message translates to:
  /// **'這通電話似乎沒有留下對話紀錄...'**
  String get no_call_record;

  /// No description provided for @me.
  ///
  /// In zh_Hant, this message translates to:
  /// **'我'**
  String get me;

  /// No description provided for @playing.
  ///
  /// In zh_Hant, this message translates to:
  /// **'播放中...'**
  String get playing;

  /// No description provided for @listen.
  ///
  /// In zh_Hant, this message translates to:
  /// **'聆聽'**
  String get listen;

  /// No description provided for @no_exclusive_voice.
  ///
  /// In zh_Hant, this message translates to:
  /// **'這隻角色還沒有設定專屬聲音喔！'**
  String get no_exclusive_voice;

  /// No description provided for @voice_download_success.
  ///
  /// In zh_Hant, this message translates to:
  /// **'語音數據下載成功，準備直接播放...'**
  String get voice_download_success;

  /// No description provided for @onboarding_invitation.
  ///
  /// In zh_Hant, this message translates to:
  /// **'— 拾光邀請函 —'**
  String get onboarding_invitation;

  /// No description provided for @onboarding_welcome.
  ///
  /// In zh_Hant, this message translates to:
  /// **'歡迎來到戀戀拾光'**
  String get onboarding_welcome;

  /// No description provided for @onboarding_quote.
  ///
  /// In zh_Hant, this message translates to:
  /// **'「所有的相遇，都是久別重逢。」'**
  String get onboarding_quote;

  /// No description provided for @onboarding_gift_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'獲得初見禮：50 朵花語'**
  String get onboarding_gift_title;

  /// No description provided for @onboarding_gift_subtitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'這些花朵將陪伴您開啟與他的故事'**
  String get onboarding_gift_subtitle;

  /// No description provided for @onboarding_start_button.
  ///
  /// In zh_Hant, this message translates to:
  /// **'開啟您的時光旅程'**
  String get onboarding_start_button;

  /// No description provided for @onboarding_more_info.
  ///
  /// In zh_Hant, this message translates to:
  /// **'了解更多關於拾光的故事'**
  String get onboarding_more_info;

  /// No description provided for @legal_agreement_prefix.
  ///
  /// In zh_Hant, this message translates to:
  /// **'繼續即表示您同意本遊戲的'**
  String get legal_agreement_prefix;

  /// No description provided for @legal_terms_button.
  ///
  /// In zh_Hant, this message translates to:
  /// **'服務條款'**
  String get legal_terms_button;

  /// No description provided for @legal_and.
  ///
  /// In zh_Hant, this message translates to:
  /// **' 與 '**
  String get legal_and;

  /// No description provided for @legal_privacy_button.
  ///
  /// In zh_Hant, this message translates to:
  /// **'隱私權政策'**
  String get legal_privacy_button;

  /// No description provided for @call_memory_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'通話回憶錄'**
  String get call_memory_title;

  /// No description provided for @please_login_first.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請先登入喔'**
  String get please_login_first;

  /// No description provided for @no_call_memories.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前還沒有保存的通話回憶\n最多只能保存10則收藏哦'**
  String get no_call_memories;

  /// No description provided for @call_with_name.
  ///
  /// In zh_Hant, this message translates to:
  /// **'與 {name} 的通話'**
  String call_with_name(String name);

  /// No description provided for @call_duration.
  ///
  /// In zh_Hant, this message translates to:
  /// **'時長：{time}'**
  String call_duration(String time);

  /// No description provided for @delete_call_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'銷毀通話紀錄'**
  String get delete_call_title;

  /// No description provided for @delete_call_confirm.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確定要秘密銷毀這段與 {name} 的通話回憶嗎？\n(刪除後無法找回喔)'**
  String delete_call_confirm(String name);

  /// No description provided for @keep_it.
  ///
  /// In zh_Hant, this message translates to:
  /// **'先留著'**
  String get keep_it;

  /// No description provided for @confirm_delete.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確定銷毀'**
  String get confirm_delete;

  /// No description provided for @press_mic_to_speak.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請按下麥克風開始說話...'**
  String get press_mic_to_speak;

  /// No description provided for @call_ended.
  ///
  /// In zh_Hant, this message translates to:
  /// **'通話已結束'**
  String get call_ended;

  /// No description provided for @character_thinking.
  ///
  /// In zh_Hant, this message translates to:
  /// **'（{name} 正在思考...）'**
  String character_thinking(String name);

  /// No description provided for @character_picking_up.
  ///
  /// In zh_Hant, this message translates to:
  /// **'（{name} 正在接起電話...）'**
  String character_picking_up(String name);

  /// No description provided for @call_interrupted_login.
  ///
  /// In zh_Hant, this message translates to:
  /// **'（通話中斷）請先登入喔...'**
  String get call_interrupted_login;

  /// No description provided for @silence.
  ///
  /// In zh_Hant, this message translates to:
  /// **'（沈默）'**
  String get silence;

  /// No description provided for @bad_signal.
  ///
  /// In zh_Hant, this message translates to:
  /// **'（訊號不好...）'**
  String get bad_signal;

  /// No description provided for @static_noise.
  ///
  /// In zh_Hant, this message translates to:
  /// **'（沙沙聲）...聽不清楚...'**
  String get static_noise;

  /// No description provided for @type_message_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'輸入文字...'**
  String get type_message_hint;

  /// No description provided for @draft_saved_success.
  ///
  /// In zh_Hant, this message translates to:
  /// **'草稿已安全儲存至秘密工作室！'**
  String get draft_saved_success;

  /// No description provided for @draft_save_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'儲存失敗，請稍後再試'**
  String get draft_save_failed;

  /// No description provided for @draft_save_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'要儲存草稿嗎？'**
  String get draft_save_title;

  /// No description provided for @draft_save_content.
  ///
  /// In zh_Hant, this message translates to:
  /// **'妳的心血還沒發布，要先存進秘密工作室嗎？'**
  String get draft_save_content;

  /// No description provided for @not_save.
  ///
  /// In zh_Hant, this message translates to:
  /// **'不儲存'**
  String get not_save;

  /// No description provided for @save_draft.
  ///
  /// In zh_Hant, this message translates to:
  /// **'儲存草稿'**
  String get save_draft;

  /// No description provided for @confirm_delete_char_content.
  ///
  /// In zh_Hant, this message translates to:
  /// **'你確定要刪除角色 \"{name}\" 嗎？\n\n此動作無法復原！'**
  String confirm_delete_char_content(String name);

  /// No description provided for @char_deleted.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色已刪除'**
  String get char_deleted;

  /// No description provided for @ok_button.
  ///
  /// In zh_Hant, this message translates to:
  /// **'好的!'**
  String get ok_button;

  /// No description provided for @cannot_save_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'無法儲存'**
  String get cannot_save_title;

  /// No description provided for @cannot_save_content.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請填寫角色名稱並至少上傳一張頭像！'**
  String get cannot_save_content;

  /// No description provided for @word_count_exceeded.
  ///
  /// In zh_Hant, this message translates to:
  /// **'字數過多'**
  String get word_count_exceeded;

  /// No description provided for @word_count_error_detail.
  ///
  /// In zh_Hant, this message translates to:
  /// **'「{field}」已超過 {limit} 字，請刪減後再儲存。'**
  String word_count_error_detail(String field, int limit);

  /// No description provided for @content_missing.
  ///
  /// In zh_Hant, this message translates to:
  /// **'內容缺失'**
  String get content_missing;

  /// No description provided for @content_missing_personality.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請填寫「詳細個性」！請至少寫 10 個字。'**
  String get content_missing_personality;

  /// No description provided for @content_missing_bg.
  ///
  /// In zh_Hant, this message translates to:
  /// **'「角色簡介」太短了！請至少寫 20 個字，交代一下背景。'**
  String get content_missing_bg;

  /// No description provided for @content_missing_tone.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請設定「語氣與習慣」，不然容易OOC！'**
  String get content_missing_tone;

  /// No description provided for @user_not_found.
  ///
  /// In zh_Hant, this message translates to:
  /// **'錯誤：找不到使用者'**
  String get user_not_found;

  /// No description provided for @char_saved_success.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色 \"{name}\" 已{action}！'**
  String char_saved_success(String name, String action);

  /// No description provided for @save_error_detail.
  ///
  /// In zh_Hant, this message translates to:
  /// **'儲存失敗：{error}'**
  String save_error_detail(String error);

  /// No description provided for @easter_egg_add_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'新增隱藏彩蛋'**
  String get easter_egg_add_title;

  /// No description provided for @easter_egg_edit_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'編輯彩蛋'**
  String get easter_egg_edit_title;

  /// No description provided for @keyword_label.
  ///
  /// In zh_Hant, this message translates to:
  /// **'觸發關鍵字 (必填)'**
  String get keyword_label;

  /// No description provided for @keyword_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'例如：去遊樂園、草莓蛋糕'**
  String get keyword_hint;

  /// No description provided for @egg_title_label.
  ///
  /// In zh_Hant, this message translates to:
  /// **'彩蛋標題 (給玩家看)'**
  String get egg_title_label;

  /// No description provided for @egg_title_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'例如：週末的約會'**
  String get egg_title_hint;

  /// No description provided for @egg_teaser_label.
  ///
  /// In zh_Hant, this message translates to:
  /// **'簡短預告 (給玩家看)'**
  String get egg_teaser_label;

  /// No description provided for @egg_teaser_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'描述即將發生的事情開頭...'**
  String get egg_teaser_hint;

  /// No description provided for @egg_scene_label.
  ///
  /// In zh_Hant, this message translates to:
  /// **'強制場景切換 (選填)'**
  String get egg_scene_label;

  /// No description provided for @egg_scene_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'例如：遊樂園、鬼屋'**
  String get egg_scene_hint;

  /// No description provided for @egg_prompt_label.
  ///
  /// In zh_Hant, this message translates to:
  /// **'劇本指令'**
  String get egg_prompt_label;

  /// No description provided for @egg_prompt_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'如何演出這段劇情。\n(System:場景切換到遊樂園，角色看著(玩家名字)笑了...)'**
  String get egg_prompt_hint;

  /// No description provided for @confirm_button.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確認'**
  String get confirm_button;

  /// No description provided for @keyword_empty_error.
  ///
  /// In zh_Hant, this message translates to:
  /// **'關鍵字不能為空'**
  String get keyword_empty_error;

  /// No description provided for @voice_custom_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'訂製專屬聲線'**
  String get voice_custom_title;

  /// No description provided for @voice_custom_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'例如：低沉霸總、溫柔奶狗...'**
  String get voice_custom_hint;

  /// No description provided for @voice_generate_start.
  ///
  /// In zh_Hant, this message translates to:
  /// **'開始生成'**
  String get voice_generate_start;

  /// No description provided for @voice_bind_first.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請先選擇並「綁定」一個專屬聲音喔！'**
  String get voice_bind_first;

  /// No description provided for @voice_test_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'試聽失敗：請先點擊「就決定是你了！」正式綁定聲音後再微調喔！'**
  String get voice_test_failed;

  /// No description provided for @voice_name_default.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{name} 的專屬聲線'**
  String voice_name_default(String name);

  /// No description provided for @voice_description_default.
  ///
  /// In zh_Hant, this message translates to:
  /// **'這是「戀戀拾光」中為專屬角色打造的獨一無二聲線，由玩家親自挑選生成。'**
  String get voice_description_default;

  /// No description provided for @voice_bind_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'綁定聲音失敗，請檢查 API 額度或網路狀態'**
  String get voice_bind_failed;

  /// No description provided for @voice_bind_success.
  ///
  /// In zh_Hant, this message translates to:
  /// **'\"{name}\" 的靈魂聲線已正式綁定！'**
  String voice_bind_success(String name);

  /// No description provided for @voice_bind_success_draft.
  ///
  /// In zh_Hant, this message translates to:
  /// **'聲線綁定成功！現在可以拉動滑桿測試情緒囉！'**
  String get voice_bind_success_draft;

  /// No description provided for @sync_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'同步失敗，請檢查網路：{error}'**
  String sync_failed(String error);

  /// No description provided for @edit_character_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'編輯 {name}'**
  String edit_character_title(String name);

  /// No description provided for @test_mode_tooltip.
  ///
  /// In zh_Hant, this message translates to:
  /// **'測試 '**
  String get test_mode_tooltip;

  /// No description provided for @test_mode_notice.
  ///
  /// In zh_Hant, this message translates to:
  /// **'測試模式將依照各模式原價扣點，且不計入正式回憶喔！'**
  String get test_mode_notice;

  /// No description provided for @delete_character_tooltip.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除角色'**
  String get delete_character_tooltip;

  /// No description provided for @tab_basic_story.
  ///
  /// In zh_Hant, this message translates to:
  /// **'基本與劇情'**
  String get tab_basic_story;

  /// No description provided for @tab_voice.
  ///
  /// In zh_Hant, this message translates to:
  /// **'專屬語音'**
  String get tab_voice;

  /// No description provided for @tab_relationship.
  ///
  /// In zh_Hant, this message translates to:
  /// **'社交關係'**
  String get tab_relationship;

  /// No description provided for @save_changes_button.
  ///
  /// In zh_Hant, this message translates to:
  /// **'儲存變更'**
  String get save_changes_button;

  /// No description provided for @section_basic_info.
  ///
  /// In zh_Hant, this message translates to:
  /// **'基礎資料'**
  String get section_basic_info;

  /// No description provided for @hint_occupation.
  ///
  /// In zh_Hant, this message translates to:
  /// **'支援多重身分，請用斜線或逗號分隔 (例如：學生/駭客)'**
  String get hint_occupation;

  /// No description provided for @hint_appearance.
  ///
  /// In zh_Hant, this message translates to:
  /// **'例如：銀色長髮，琥珀色眼睛，總是穿著白袍...'**
  String get hint_appearance;

  /// No description provided for @section_story_identity.
  ///
  /// In zh_Hant, this message translates to:
  /// **'劇情與你的身分'**
  String get section_story_identity;

  /// No description provided for @story_identity_desc.
  ///
  /// In zh_Hant, this message translates to:
  /// **'定義故事開場與「你」在這個存檔裡的特殊設定'**
  String get story_identity_desc;

  /// No description provided for @advanced_writing_tips_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'進階寫作技巧：\n'**
  String get advanced_writing_tips_title;

  /// No description provided for @advanced_writing_tips_1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'在故事或台詞中輸入 '**
  String get advanced_writing_tips_1;

  /// No description provided for @advanced_writing_tips_2.
  ///
  /// In zh_Hant, this message translates to:
  /// **'(玩家名字)'**
  String get advanced_writing_tips_2;

  /// No description provided for @advanced_writing_tips_3.
  ///
  /// In zh_Hant, this message translates to:
  /// **'，系統在遊玩時會自動替換成玩家的真實暱稱喔！\n'**
  String get advanced_writing_tips_3;

  /// No description provided for @advanced_writing_tips_4.
  ///
  /// In zh_Hant, this message translates to:
  /// **'範例：「'**
  String get advanced_writing_tips_4;

  /// No description provided for @advanced_writing_tips_5.
  ///
  /// In zh_Hant, this message translates to:
  /// **'(玩家名字)'**
  String get advanced_writing_tips_5;

  /// No description provided for @advanced_writing_tips_6.
  ///
  /// In zh_Hant, this message translates to:
  /// **'，妳怎麼這麼晚才來？」'**
  String get advanced_writing_tips_6;

  /// No description provided for @background_label.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色背景與世界觀 '**
  String get background_label;

  /// No description provided for @background_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'描述他的過去、所處的世界觀（如：現代都市、ABO、末世）。例如：這是一個喪屍橫行的世界，他是保護你的特種兵...'**
  String get background_hint;

  /// No description provided for @story_summary_label.
  ///
  /// In zh_Hant, this message translates to:
  /// **'一句話故事簡介 '**
  String get story_summary_label;

  /// No description provided for @story_initial_label.
  ///
  /// In zh_Hant, this message translates to:
  /// **'初始相遇故事 '**
  String get story_initial_label;

  /// No description provided for @story_initial_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'例如：妳推開門，看見他坐在窗邊。他轉過頭說：「(玩家名字)，過來。」...'**
  String get story_initial_hint;

  /// No description provided for @first_line_label.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色的第一句話'**
  String get first_line_label;

  /// No description provided for @first_line_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'例如：(玩家名字)，妳終於來了。'**
  String get first_line_hint;

  /// No description provided for @section_personality_evo.
  ///
  /// In zh_Hant, this message translates to:
  /// **'個性與好感度演變'**
  String get section_personality_evo;

  /// No description provided for @detailed_personality_label.
  ///
  /// In zh_Hant, this message translates to:
  /// **'詳細個性 '**
  String get detailed_personality_label;

  /// No description provided for @detailed_personality_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'描述他的核心性格。例如：傲嬌，嘴硬心軟。對外人冷漠，只對玩家展露笑容。'**
  String get detailed_personality_hint;

  /// No description provided for @affection_evo_desc.
  ///
  /// In zh_Hant, this message translates to:
  /// **'AI 將根據以下設定判斷何時增加好感度：'**
  String get affection_evo_desc;

  /// No description provided for @stage_1_label.
  ///
  /// In zh_Hant, this message translates to:
  /// **'階段一：陌生/警戒 (Lv1)'**
  String get stage_1_label;

  /// No description provided for @stage_1_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'剛認識時的反應。觸發好感條件(例如:禮貌、不探聽隱私)。'**
  String get stage_1_hint;

  /// No description provided for @stage_2_label.
  ///
  /// In zh_Hant, this message translates to:
  /// **'階段二：熟悉/朋友 (Lv2)'**
  String get stage_2_label;

  /// No description provided for @stage_2_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'熟了之後的變化。觸發好感條件(例如:分享甜食、聊貓的話題)。'**
  String get stage_2_hint;

  /// No description provided for @stage_3_label.
  ///
  /// In zh_Hant, this message translates to:
  /// **'階段三：親密/戀人 (Lv3)'**
  String get stage_3_label;

  /// No description provided for @stage_3_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'完全淪陷後的反應。會吃醋?還是會生悶氣?'**
  String get stage_3_hint;

  /// No description provided for @social_interaction_label.
  ///
  /// In zh_Hant, this message translates to:
  /// **'社交與環境互動'**
  String get social_interaction_label;

  /// No description provided for @social_interaction_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'例如:如何對待路人？遇到討厭的東西(雷點)會怎麼炸毛？'**
  String get social_interaction_hint;

  /// No description provided for @section_habits.
  ///
  /// In zh_Hant, this message translates to:
  /// **'喜好與習慣'**
  String get section_habits;

  /// No description provided for @tone_hint_detail.
  ///
  /// In zh_Hant, this message translates to:
  /// **'必填。例如：說話簡短，喜歡反問。口頭禪是「笨蛋」。禁止使用翻譯腔。'**
  String get tone_hint_detail;

  /// No description provided for @dialogue_example_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'玩家：我好累。\n角色：(摸頭) 乖，快去休息。'**
  String get dialogue_example_hint;

  /// No description provided for @section_easter_eggs.
  ///
  /// In zh_Hant, this message translates to:
  /// **'隱藏彩蛋與特殊劇情'**
  String get section_easter_eggs;

  /// No description provided for @no_easter_eggs.
  ///
  /// In zh_Hant, this message translates to:
  /// **'尚未設定彩蛋，點擊下方按鈕新增'**
  String get no_easter_eggs;

  /// No description provided for @no_scene_change.
  ///
  /// In zh_Hant, this message translates to:
  /// **'不切換場景'**
  String get no_scene_change;

  /// No description provided for @add_easter_egg_button.
  ///
  /// In zh_Hant, this message translates to:
  /// **'新增隱藏彩蛋'**
  String get add_easter_egg_button;

  /// No description provided for @other_extra_info.
  ///
  /// In zh_Hant, this message translates to:
  /// **'其他補充資訊'**
  String get other_extra_info;

  /// No description provided for @visibility_label.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色可見度'**
  String get visibility_label;

  /// No description provided for @visibility_public.
  ///
  /// In zh_Hant, this message translates to:
  /// **'公開'**
  String get visibility_public;

  /// No description provided for @visibility_private.
  ///
  /// In zh_Hant, this message translates to:
  /// **'私人'**
  String get visibility_private;

  /// No description provided for @section_voice_gen.
  ///
  /// In zh_Hant, this message translates to:
  /// **'他專屬聲線生成'**
  String get section_voice_gen;

  /// No description provided for @voice_gen_desc.
  ///
  /// In zh_Hant, this message translates to:
  /// **'輸入提示詞，讓他有全世界獨一無二的專屬聲音！\n（貼心提醒：生成後若不滿意，隨時都能重新訂製喔！）'**
  String get voice_gen_desc;

  /// No description provided for @voice_generating_status.
  ///
  /// In zh_Hant, this message translates to:
  /// **'正在調配聲線中...'**
  String get voice_generating_status;

  /// No description provided for @voice_select_prompt.
  ///
  /// In zh_Hant, this message translates to:
  /// **'幫你捏好了三種聲線，請挑選：'**
  String get voice_select_prompt;

  /// No description provided for @voice_sample_name.
  ///
  /// In zh_Hant, this message translates to:
  /// **'聲線樣本 {index}'**
  String voice_sample_name(int index);

  /// No description provided for @voice_sample_desc.
  ///
  /// In zh_Hant, this message translates to:
  /// **'點擊卡片選擇，點擊右側試聽'**
  String get voice_sample_desc;

  /// No description provided for @voice_preparing.
  ///
  /// In zh_Hant, this message translates to:
  /// **'聲音還在準備中...'**
  String get voice_preparing;

  /// No description provided for @voice_retry.
  ///
  /// In zh_Hant, this message translates to:
  /// **'放棄並重試'**
  String get voice_retry;

  /// No description provided for @voice_confirm_selection.
  ///
  /// In zh_Hant, this message translates to:
  /// **'就決定是你了！'**
  String get voice_confirm_selection;

  /// No description provided for @voice_bind_success_banner.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已成功綁定專屬聲音！'**
  String get voice_bind_success_banner;

  /// No description provided for @voice_remake.
  ///
  /// In zh_Hant, this message translates to:
  /// **'重製聲線'**
  String get voice_remake;

  /// No description provided for @voice_btn_generating.
  ///
  /// In zh_Hant, this message translates to:
  /// **'正在生成中，請稍候...'**
  String get voice_btn_generating;

  /// No description provided for @voice_btn_generate.
  ///
  /// In zh_Hant, this message translates to:
  /// **'輸入提示詞，生成專屬聲音'**
  String get voice_btn_generate;

  /// No description provided for @voice_advanced_tuning.
  ///
  /// In zh_Hant, this message translates to:
  /// **'進階：微調說話情緒 '**
  String get voice_advanced_tuning;

  /// No description provided for @voice_stability_low.
  ///
  /// In zh_Hant, this message translates to:
  /// **'野性/氣音'**
  String get voice_stability_low;

  /// No description provided for @voice_stability_value.
  ///
  /// In zh_Hant, this message translates to:
  /// **'理智度: {value}'**
  String voice_stability_value(String value);

  /// No description provided for @voice_stability_high.
  ///
  /// In zh_Hant, this message translates to:
  /// **'平穩/冷靜'**
  String get voice_stability_high;

  /// No description provided for @voice_style_low.
  ///
  /// In zh_Hant, this message translates to:
  /// **'冷淡/壓抑'**
  String get voice_style_low;

  /// No description provided for @voice_style_value.
  ///
  /// In zh_Hant, this message translates to:
  /// **'戲劇表現: {value}'**
  String voice_style_value(String value);

  /// No description provided for @voice_style_high.
  ///
  /// In zh_Hant, this message translates to:
  /// **'浮誇/深情'**
  String get voice_style_high;

  /// No description provided for @voice_test_btn_testing.
  ///
  /// In zh_Hant, this message translates to:
  /// **'正在套用情緒...'**
  String get voice_test_btn_testing;

  /// No description provided for @voice_test_btn.
  ///
  /// In zh_Hant, this message translates to:
  /// **'試聽目前情緒'**
  String get voice_test_btn;

  /// No description provided for @section_social_circle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'他的社交圈'**
  String get section_social_circle;

  /// No description provided for @social_circle_desc.
  ///
  /// In zh_Hant, this message translates to:
  /// **'設定他對其他角色的看法。當玩家在聊天中提到對方時，他就會根據這裡的設定做出反應（例如：吃醋、生氣）。'**
  String get social_circle_desc;

  /// No description provided for @social_no_drama.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前還沒有與其他男神的過節...'**
  String get social_no_drama;

  /// No description provided for @social_target.
  ///
  /// In zh_Hant, this message translates to:
  /// **'對象：{name}'**
  String social_target(String name);

  /// No description provided for @social_attitude.
  ///
  /// In zh_Hant, this message translates to:
  /// **'看法：{attitude}'**
  String social_attitude(String attitude);

  /// No description provided for @social_edit_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'編輯對 {name} 的看法 '**
  String social_edit_title(String name);

  /// No description provided for @social_attitude_label.
  ///
  /// In zh_Hant, this message translates to:
  /// **'他的看法 / 態度'**
  String get social_attitude_label;

  /// No description provided for @social_attitude_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'例如：覺得對方很囉嗦，但其實很依賴他...'**
  String get social_attitude_hint;

  /// No description provided for @social_save_changes.
  ///
  /// In zh_Hant, this message translates to:
  /// **'儲存修改'**
  String get social_save_changes;

  /// No description provided for @social_add_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'新增角色關係 '**
  String get social_add_title;

  /// No description provided for @social_select_target.
  ///
  /// In zh_Hant, this message translates to:
  /// **'選擇對象'**
  String get social_select_target;

  /// No description provided for @social_thoughts_label.
  ///
  /// In zh_Hant, this message translates to:
  /// **'他對這個人的看法...'**
  String get social_thoughts_label;

  /// No description provided for @social_thoughts_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'例如：那鋼琴家太吵了...'**
  String get social_thoughts_hint;

  /// No description provided for @social_add_confirm.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確認新增'**
  String get social_add_confirm;

  /// No description provided for @gallery_load_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'圖片載入失敗 \n請確認網路正常。'**
  String get gallery_load_failed;

  /// No description provided for @gallery_affection_req.
  ///
  /// In zh_Hant, this message translates to:
  /// **'好感 {level}'**
  String gallery_affection_req(int level);

  /// No description provided for @gallery_upload_limit.
  ///
  /// In zh_Hant, this message translates to:
  /// **'最多只能上傳10張圖片'**
  String get gallery_upload_limit;

  /// No description provided for @gallery_photo_setup.
  ///
  /// In zh_Hant, this message translates to:
  /// **'設定照片解鎖條件'**
  String get gallery_photo_setup;

  /// No description provided for @gallery_photo_desc_label.
  ///
  /// In zh_Hant, this message translates to:
  /// **'這張照片是什麼？'**
  String get gallery_photo_desc_label;

  /// No description provided for @gallery_photo_desc_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'例如：睡衣照、約會照'**
  String get gallery_photo_desc_hint;

  /// No description provided for @gallery_photo_req_label.
  ///
  /// In zh_Hant, this message translates to:
  /// **'需要多少好感度解鎖？'**
  String get gallery_photo_req_label;

  /// No description provided for @gallery_photo_req_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'輸入數字，0代表免費'**
  String get gallery_photo_req_hint;

  /// No description provided for @gallery_cancel_upload.
  ///
  /// In zh_Hant, this message translates to:
  /// **'取消上傳'**
  String get gallery_cancel_upload;

  /// No description provided for @gallery_confirm_add.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確認新增'**
  String get gallery_confirm_add;

  /// No description provided for @default_photo_desc.
  ///
  /// In zh_Hant, this message translates to:
  /// **'專屬照片'**
  String get default_photo_desc;

  /// No description provided for @draft_photo_desc.
  ///
  /// In zh_Hant, this message translates to:
  /// **'草稿照片'**
  String get draft_photo_desc;

  /// No description provided for @loading_text.
  ///
  /// In zh_Hant, this message translates to:
  /// **'讀取中...'**
  String get loading_text;

  /// No description provided for @default_unnamed_character.
  ///
  /// In zh_Hant, this message translates to:
  /// **'未命名角色'**
  String get default_unnamed_character;

  /// No description provided for @elevenlabs_error.
  ///
  /// In zh_Hant, this message translates to:
  /// **'ElevenLabs 錯誤：{code}'**
  String elevenlabs_error(String code);

  /// No description provided for @voice_sample_script.
  ///
  /// In zh_Hant, this message translates to:
  /// **'（清了清嗓子）你好。這是一段專屬於我的聲音測試。在接下來的日子裡，我會在這裡陪著你。不管是開心的時候，還是難過的時候，你都可以跟我分享。這樣說話的節奏和音色，你聽起來還習慣嗎？如果覺得不錯的話，我們就把這個聲音定下來，做為我以後和你聊天的專屬聲線吧。期待我們未來的每一天。'**
  String get voice_sample_script;

  /// No description provided for @voice_test_script.
  ///
  /// In zh_Hant, this message translates to:
  /// **'你到底知不知道，每次看著你的時候，我心裡在想些什麼？……真是拿你沒辦法。'**
  String get voice_test_script;

  /// No description provided for @field_background.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色簡介'**
  String get field_background;

  /// No description provided for @field_tone.
  ///
  /// In zh_Hant, this message translates to:
  /// **'語氣與習慣'**
  String get field_tone;

  /// No description provided for @field_initial_story.
  ///
  /// In zh_Hant, this message translates to:
  /// **'初始故事'**
  String get field_initial_story;

  /// No description provided for @update_action.
  ///
  /// In zh_Hant, this message translates to:
  /// **'更新'**
  String get update_action;

  /// No description provided for @default_new_player.
  ///
  /// In zh_Hant, this message translates to:
  /// **'新玩家'**
  String get default_new_player;

  /// No description provided for @translating_status.
  ///
  /// In zh_Hant, this message translates to:
  /// **'翻譯中...'**
  String get translating_status;

  /// No description provided for @translate_profile_btn.
  ///
  /// In zh_Hant, this message translates to:
  /// **'翻譯檔案內容'**
  String get translate_profile_btn;

  /// No description provided for @translate_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'翻譯失敗: {error}'**
  String translate_failed(String error);

  /// No description provided for @like_own_char_warning.
  ///
  /// In zh_Hant, this message translates to:
  /// **'不能按自己創造的角色讚喔！'**
  String get like_own_char_warning;

  /// No description provided for @like_success_msg.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已送出喜歡！創作者會很開心的'**
  String get like_success_msg;

  /// No description provided for @unlike_success_msg.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已收回喜歡'**
  String get unlike_success_msg;

  /// No description provided for @like_label.
  ///
  /// In zh_Hant, this message translates to:
  /// **'喜歡'**
  String get like_label;

  /// No description provided for @dislike_label.
  ///
  /// In zh_Hant, this message translates to:
  /// **'不喜歡'**
  String get dislike_label;

  /// No description provided for @block_char.
  ///
  /// In zh_Hant, this message translates to:
  /// **'封鎖此角色'**
  String get block_char;

  /// No description provided for @char_blocked_msg.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已封鎖此角色。'**
  String get char_blocked_msg;

  /// No description provided for @dislike_dialog_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'不太喜歡這個角色？'**
  String get dislike_dialog_title;

  /// No description provided for @dislike_dialog_subtitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請偷偷告訴我們原因，官方會進行審核與把關：'**
  String get dislike_dialog_subtitle;

  /// No description provided for @dislike_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'設定太無聊、圖片不適合...'**
  String get dislike_hint;

  /// No description provided for @dislike_thanks.
  ///
  /// In zh_Hant, this message translates to:
  /// **'感謝您的回饋！官方已收到您的悄悄話。'**
  String get dislike_thanks;

  /// No description provided for @dislike_submit.
  ///
  /// In zh_Hant, this message translates to:
  /// **'悄悄送出'**
  String get dislike_submit;

  /// No description provided for @report_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'檢舉留言'**
  String get report_title;

  /// No description provided for @report_subtitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請選擇檢舉原因：\n檢舉後我們將會盡快審核內容。'**
  String get report_subtitle;

  /// No description provided for @report_opt_1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'色情或血腥暴力內容'**
  String get report_opt_1;

  /// No description provided for @report_opt_2.
  ///
  /// In zh_Hant, this message translates to:
  /// **'詆毀、侮辱或攻擊角色'**
  String get report_opt_2;

  /// No description provided for @report_opt_3.
  ///
  /// In zh_Hant, this message translates to:
  /// **'仇恨言論或人身攻擊'**
  String get report_opt_3;

  /// No description provided for @report_opt_4.
  ///
  /// In zh_Hant, this message translates to:
  /// **'垃圾訊息或廣告詐騙'**
  String get report_opt_4;

  /// No description provided for @report_opt_5.
  ///
  /// In zh_Hant, this message translates to:
  /// **'其他不當內容'**
  String get report_opt_5;

  /// No description provided for @report_confirm.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確定檢舉'**
  String get report_confirm;

  /// No description provided for @report_success.
  ///
  /// In zh_Hant, this message translates to:
  /// **'檢舉成功，已收到通知！將會盡快審核內容 '**
  String get report_success;

  /// No description provided for @report_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'檢舉失敗，請檢查網路連線。'**
  String get report_failed;

  /// No description provided for @lore_delete_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'警告：消除記憶'**
  String get lore_delete_title;

  /// No description provided for @lore_delete_content.
  ///
  /// In zh_Hant, this message translates to:
  /// **'這段記憶一旦刪除就徹底消失囉，確定要狠心抹除它嗎？'**
  String get lore_delete_content;

  /// No description provided for @lore_delete_cancel.
  ///
  /// In zh_Hant, this message translates to:
  /// **'手滑了'**
  String get lore_delete_cancel;

  /// No description provided for @lore_delete_confirm.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確定抹除'**
  String get lore_delete_confirm;

  /// No description provided for @lore_delete_success.
  ///
  /// In zh_Hant, this message translates to:
  /// **'記憶碎片已徹底消除。'**
  String get lore_delete_success;

  /// No description provided for @lore_add_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'撰寫新記憶 '**
  String get lore_add_title;

  /// No description provided for @lore_edit_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'編輯記憶碎片'**
  String get lore_edit_title;

  /// No description provided for @lore_title_label.
  ///
  /// In zh_Hant, this message translates to:
  /// **'記憶標題'**
  String get lore_title_label;

  /// No description provided for @lore_title_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'例如：第一次相遇的雨天'**
  String get lore_title_hint;

  /// No description provided for @lore_teaser_label.
  ///
  /// In zh_Hant, this message translates to:
  /// **'摘要 / 引言'**
  String get lore_teaser_label;

  /// No description provided for @lore_teaser_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'顯示在卡片上的簡短描述...'**
  String get lore_teaser_hint;

  /// No description provided for @lore_content_label.
  ///
  /// In zh_Hant, this message translates to:
  /// **'完整記憶內容'**
  String get lore_content_label;

  /// No description provided for @lore_content_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'寫下這段詳細的故事或設定...'**
  String get lore_content_hint;

  /// No description provided for @lore_lock_label.
  ///
  /// In zh_Hant, this message translates to:
  /// **'封印這段記憶'**
  String get lore_lock_label;

  /// No description provided for @lore_lock_desc.
  ///
  /// In zh_Hant, this message translates to:
  /// **'打勾後，只有創作者自己看得到，玩家無法觀看'**
  String get lore_lock_desc;

  /// No description provided for @lore_empty_error.
  ///
  /// In zh_Hant, this message translates to:
  /// **'標題和內容不能是空的喔！'**
  String get lore_empty_error;

  /// No description provided for @lore_add_success.
  ///
  /// In zh_Hant, this message translates to:
  /// **'新記憶已成功封存！'**
  String get lore_add_success;

  /// No description provided for @lore_publish.
  ///
  /// In zh_Hant, this message translates to:
  /// **'發布記憶'**
  String get lore_publish;

  /// No description provided for @lore_save_edit.
  ///
  /// In zh_Hant, this message translates to:
  /// **'儲存修改'**
  String get lore_save_edit;

  /// No description provided for @lore_write_first.
  ///
  /// In zh_Hant, this message translates to:
  /// **'快來為{pronoun}寫下第一段過往吧！'**
  String lore_write_first(Object pronoun);

  /// No description provided for @lore_waiting.
  ///
  /// In zh_Hant, this message translates to:
  /// **'期待與{pronoun}的故事...'**
  String lore_waiting(Object pronoun);

  /// No description provided for @lore_sealed_msg.
  ///
  /// In zh_Hant, this message translates to:
  /// **'這段記憶已被封印，目前無法查看。'**
  String get lore_sealed_msg;

  /// No description provided for @lore_not_open_msg.
  ///
  /// In zh_Hant, this message translates to:
  /// **'這段記憶尚未對外開放喔...'**
  String get lore_not_open_msg;

  /// No description provided for @lore_unnamed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'未命名碎片'**
  String get lore_unnamed;

  /// No description provided for @lore_add_btn_limit.
  ///
  /// In zh_Hant, this message translates to:
  /// **'撰寫新的記憶碎片 (上限 10 則)'**
  String get lore_add_btn_limit;

  /// No description provided for @lore_collapse.
  ///
  /// In zh_Hant, this message translates to:
  /// **'收起信件'**
  String get lore_collapse;

  /// No description provided for @echo_delete_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除留言'**
  String get echo_delete_title;

  /// No description provided for @echo_delete_content.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確定要刪除這則時空迴音嗎？\n刪除後就再也找不回來囉！'**
  String get echo_delete_content;

  /// No description provided for @echo_keep.
  ///
  /// In zh_Hant, this message translates to:
  /// **'保留'**
  String get echo_keep;

  /// No description provided for @echo_clear_success.
  ///
  /// In zh_Hant, this message translates to:
  /// **'時空迴音已清除'**
  String get echo_clear_success;

  /// No description provided for @echo_energy_full_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'宇宙能量已達上限'**
  String get echo_energy_full_title;

  /// No description provided for @echo_energy_full_content.
  ///
  /// In zh_Hant, this message translates to:
  /// **'妳的時空能量已達上限 (最多 3 則)，請先刪除妳舊的時空經歷，才能開啟新的宇宙紀錄喔！'**
  String get echo_energy_full_content;

  /// No description provided for @echo_write_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'留下妳的時空迴音'**
  String get echo_write_title;

  /// No description provided for @echo_write_subtitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'寫下妳在這裡的經歷或心動語錄吧！'**
  String get echo_write_subtitle;

  /// No description provided for @echo_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'「就算世界末日，我也會優先確保妳的呼吸...」'**
  String get echo_hint;

  /// No description provided for @echo_theme_label.
  ///
  /// In zh_Hant, this message translates to:
  /// **'選擇便條貼邊框：'**
  String get echo_theme_label;

  /// No description provided for @theme_butterfly.
  ///
  /// In zh_Hant, this message translates to:
  /// **'蝴蝶'**
  String get theme_butterfly;

  /// No description provided for @theme_sprout.
  ///
  /// In zh_Hant, this message translates to:
  /// **'小草'**
  String get theme_sprout;

  /// No description provided for @theme_star.
  ///
  /// In zh_Hant, this message translates to:
  /// **'星空'**
  String get theme_star;

  /// No description provided for @theme_planet.
  ///
  /// In zh_Hant, this message translates to:
  /// **'星球'**
  String get theme_planet;

  /// No description provided for @echo_publish_btn.
  ///
  /// In zh_Hant, this message translates to:
  /// **'發布時空紀錄'**
  String get echo_publish_btn;

  /// No description provided for @echo_wall_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'時空迴音牆'**
  String get echo_wall_title;

  /// No description provided for @echo_leave_memory.
  ///
  /// In zh_Hant, this message translates to:
  /// **'留下經歷'**
  String get echo_leave_memory;

  /// No description provided for @echo_empty_msg.
  ///
  /// In zh_Hant, this message translates to:
  /// **'還沒有時空旅人留下紀錄...\n妳要成為第一個嗎？'**
  String get echo_empty_msg;

  /// No description provided for @creator_label.
  ///
  /// In zh_Hant, this message translates to:
  /// **'創作者'**
  String get creator_label;

  /// No description provided for @follow_btn.
  ///
  /// In zh_Hant, this message translates to:
  /// **'關注'**
  String get follow_btn;

  /// No description provided for @followed_btn.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已關注'**
  String get followed_btn;

  /// No description provided for @follow_own_warning.
  ///
  /// In zh_Hant, this message translates to:
  /// **'創作者不能關注自己哦！'**
  String get follow_own_warning;

  /// No description provided for @follow_success_msg.
  ///
  /// In zh_Hant, this message translates to:
  /// **' {playerName} 關注了 {creatorName}！'**
  String follow_success_msg(String playerName, String creatorName);

  /// No description provided for @mailbox_follow_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'獲得新的守護者 '**
  String get mailbox_follow_title;

  /// No description provided for @mailbox_follow_body.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{playerName} 剛剛關注了妳！'**
  String mailbox_follow_body(String playerName);

  /// No description provided for @tab_private_profile.
  ///
  /// In zh_Hant, this message translates to:
  /// **'私密檔案'**
  String get tab_private_profile;

  /// No description provided for @tab_memory_fragments.
  ///
  /// In zh_Hant, this message translates to:
  /// **'記憶碎片'**
  String get tab_memory_fragments;

  /// No description provided for @tab_time_echoes.
  ///
  /// In zh_Hant, this message translates to:
  /// **'時空迴音'**
  String get tab_time_echoes;

  /// No description provided for @chat_free_btn.
  ///
  /// In zh_Hant, this message translates to:
  /// **'閒聊'**
  String get chat_free_btn;

  /// No description provided for @start_story_btn.
  ///
  /// In zh_Hant, this message translates to:
  /// **'開始劇情'**
  String get start_story_btn;

  /// No description provided for @default_chat_initial.
  ///
  /// In zh_Hant, this message translates to:
  /// **'找我有事嗎？'**
  String get default_chat_initial;

  /// No description provided for @gallery_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'專屬通話背景'**
  String get gallery_title;

  /// No description provided for @gallery_current_affection.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前好感度: {value}'**
  String gallery_current_affection(String value);

  /// No description provided for @gallery_empty.
  ///
  /// In zh_Hant, this message translates to:
  /// **'相簿裡還沒有照片喔'**
  String get gallery_empty;

  /// No description provided for @gallery_unlocked_msg.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已將背景設為「{desc}」！'**
  String gallery_unlocked_msg(String desc);

  /// No description provided for @gallery_lock_msg.
  ///
  /// In zh_Hant, this message translates to:
  /// **'好感度達到 {value} 即可解鎖喔！'**
  String gallery_lock_msg(String value);

  /// No description provided for @gallery_reset_bg.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已恢復預設通話背景'**
  String get gallery_reset_bg;

  /// No description provided for @background_story_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'初始相遇故事'**
  String get background_story_title;

  /// No description provided for @background_story_empty.
  ///
  /// In zh_Hant, this message translates to:
  /// **'這個角色很神秘，還沒有初始相遇故事...'**
  String get background_story_empty;

  /// No description provided for @followed_creator_msg.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已關注 {creatorName}'**
  String followed_creator_msg(String creatorName);

  /// No description provided for @mailbox_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'專屬信箱'**
  String get mailbox_title;

  /// No description provided for @mailbox_empty.
  ///
  /// In zh_Hant, this message translates to:
  /// **'信箱空空的，快去發佈動態吸引他吧！'**
  String get mailbox_empty;

  /// No description provided for @new_notification.
  ///
  /// In zh_Hant, this message translates to:
  /// **'新通知'**
  String get new_notification;

  /// No description provided for @default_he.
  ///
  /// In zh_Hant, this message translates to:
  /// **'他'**
  String get default_he;

  /// No description provided for @affection_upgrade_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{charName} 對妳的好感度提升了！'**
  String affection_upgrade_title(String charName);

  /// No description provided for @flower_reward.
  ///
  /// In zh_Hant, this message translates to:
  /// **'獲得 5 點花花'**
  String get flower_reward;

  /// No description provided for @affection_quote_lv5.
  ///
  /// In zh_Hant, this message translates to:
  /// **'「沒想到...妳對我來說，已經變得這麼重要了。重要到...我無法想像沒有妳的世界。」'**
  String get affection_quote_lv5;

  /// No description provided for @affection_quote_lv4.
  ///
  /// In zh_Hant, this message translates to:
  /// **'「這輩子最幸運的事，大概就是在那天，回頭看見了妳。」'**
  String get affection_quote_lv4;

  /// No description provided for @affection_quote_lv3.
  ///
  /// In zh_Hant, this message translates to:
  /// **'「最近...我發現自己發呆的時間變多了，而且腦袋裡全都是妳。」'**
  String get affection_quote_lv3;

  /// No description provided for @affection_quote_lv2.
  ///
  /// In zh_Hant, this message translates to:
  /// **'「既然是妳的邀約，那我稍微空出點時間，也不是不行。」'**
  String get affection_quote_lv2;

  /// No description provided for @affection_quote_lv1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'「最近常看到妳，感覺...並不討厭這種見面的頻率。」'**
  String get affection_quote_lv1;

  /// No description provided for @affection_quote_lv0.
  ///
  /// In zh_Hant, this message translates to:
  /// **'「原來妳也在這裡，這算是一種奇妙的緣分嗎？」'**
  String get affection_quote_lv0;

  /// No description provided for @lore_edit_success.
  ///
  /// In zh_Hant, this message translates to:
  /// **'記憶碎片已成功更新！'**
  String get lore_edit_success;

  /// No description provided for @delete_failed_network.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除失敗，請檢查網路或權限。'**
  String get delete_failed_network;

  /// No description provided for @ai_chat_language.
  ///
  /// In zh_Hant, this message translates to:
  /// **'繁體中文'**
  String get ai_chat_language;

  /// No description provided for @ai_chat_language_code.
  ///
  /// In zh_Hant, this message translates to:
  /// **'zh-TW'**
  String get ai_chat_language_code;

  /// No description provided for @chat_home_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'訊息'**
  String get chat_home_title;

  /// No description provided for @call_memory_tooltip.
  ///
  /// In zh_Hant, this message translates to:
  /// **'通話回憶'**
  String get call_memory_tooltip;

  /// No description provided for @login_to_view_chat.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請先登入以查看聊天紀錄'**
  String get login_to_view_chat;

  /// No description provided for @load_chat_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'讀取聊天列表失敗: {error}'**
  String load_chat_failed(String error);

  /// No description provided for @chat_list_empty.
  ///
  /// In zh_Hant, this message translates to:
  /// **'聊天室空空的...'**
  String get chat_list_empty;

  /// No description provided for @go_to_encounter.
  ///
  /// In zh_Hant, this message translates to:
  /// **'去「邂逅」找個人聊聊吧！'**
  String get go_to_encounter;

  /// No description provided for @confirm_delete_chat.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確定要刪除與 {charName} 的對話嗎？'**
  String confirm_delete_chat(String charName);

  /// No description provided for @affection_score_short.
  ///
  /// In zh_Hant, this message translates to:
  /// **'好感 {score}'**
  String affection_score_short(String score);

  /// No description provided for @character_not_found.
  ///
  /// In zh_Hant, this message translates to:
  /// **'無法讀取角色資料，該角色可能已被刪除。'**
  String get character_not_found;

  /// No description provided for @preparing_chat_room.
  ///
  /// In zh_Hant, this message translates to:
  /// **'正在為您準備專屬聊天室...'**
  String get preparing_chat_room;

  /// No description provided for @rename_chat_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'為這段記憶命名'**
  String get rename_chat_title;

  /// No description provided for @rename_chat_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'例如：(程聿)改成(離婚倒數中)'**
  String get rename_chat_hint;

  /// No description provided for @save_tag_btn.
  ///
  /// In zh_Hant, this message translates to:
  /// **'儲存標籤'**
  String get save_tag_btn;

  /// No description provided for @room_name_updated.
  ///
  /// In zh_Hant, this message translates to:
  /// **'房間名稱已更新！'**
  String get room_name_updated;

  /// No description provided for @update_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'更新失敗: {error}'**
  String update_failed(String error);

  /// No description provided for @chat_mode_daily.
  ///
  /// In zh_Hant, this message translates to:
  /// **'日常'**
  String get chat_mode_daily;

  /// No description provided for @chat_mode_story.
  ///
  /// In zh_Hant, this message translates to:
  /// **'劇情'**
  String get chat_mode_story;

  /// No description provided for @chat_mode_immersive.
  ///
  /// In zh_Hant, this message translates to:
  /// **'沉浸'**
  String get chat_mode_immersive;

  /// No description provided for @chat_mode_gemini.
  ///
  /// In zh_Hant, this message translates to:
  /// **'閒聊'**
  String get chat_mode_gemini;

  /// No description provided for @lang_zh.
  ///
  /// In zh_Hant, this message translates to:
  /// **'繁體中文'**
  String get lang_zh;

  /// No description provided for @lang_ja.
  ///
  /// In zh_Hant, this message translates to:
  /// **'日本語'**
  String get lang_ja;

  /// No description provided for @lang_ko.
  ///
  /// In zh_Hant, this message translates to:
  /// **'한국어'**
  String get lang_ko;

  /// No description provided for @lang_en.
  ///
  /// In zh_Hant, this message translates to:
  /// **'English'**
  String get lang_en;

  /// No description provided for @lang_vi.
  ///
  /// In zh_Hant, this message translates to:
  /// **'Tiếng Việt'**
  String get lang_vi;

  /// No description provided for @chat_load_char_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'找不到角色資料，請返回重試或檢查網路。'**
  String get chat_load_char_failed;

  /// No description provided for @chat_jump_success.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已跳轉至該段回憶'**
  String get chat_jump_success;

  /// No description provided for @chat_create_room_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'連線似乎有點不穩，建立聊天室失敗，請再試一次。'**
  String get chat_create_room_failed;

  /// No description provided for @chat_secret_file_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'機密檔案'**
  String get chat_secret_file_title;

  /// No description provided for @chat_secret_file_desc.
  ///
  /// In zh_Hant, this message translates to:
  /// **'該角色的靈魂檔案已被封存或轉為私人權限，暫時無法查看詳細資料。'**
  String get chat_secret_file_desc;

  /// No description provided for @chat_understood.
  ///
  /// In zh_Hant, this message translates to:
  /// **'了解'**
  String get chat_understood;

  /// No description provided for @chat_egg_unlocked.
  ///
  /// In zh_Hant, this message translates to:
  /// **'獲得新回憶：{title}'**
  String chat_egg_unlocked(String title);

  /// No description provided for @chat_egg_saved.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已自動收錄至專屬背包'**
  String get chat_egg_saved;

  /// No description provided for @chat_points_not_enough_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'花花不足'**
  String get chat_points_not_enough_title;

  /// No description provided for @chat_points_not_enough_desc.
  ///
  /// In zh_Hant, this message translates to:
  /// **'你的花朵不夠了!請先前往商店補充。'**
  String get chat_points_not_enough_desc;

  /// No description provided for @chat_call_confirm_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'要打給 {name} 嗎？'**
  String chat_call_confirm_title(String name);

  /// No description provided for @chat_call_rule_1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'每次通話都會扣除 20 點花花'**
  String get chat_call_rule_1;

  /// No description provided for @chat_call_rule_2.
  ///
  /// In zh_Hant, this message translates to:
  /// **'通話時間為一分鐘，若不方便說話可以透過文字傳達'**
  String get chat_call_rule_2;

  /// No description provided for @chat_call_rule_3.
  ///
  /// In zh_Hant, this message translates to:
  /// **'建議配戴耳機，更能聽清楚他的聲音'**
  String get chat_call_rule_3;

  /// No description provided for @chat_call_btn_cancel.
  ///
  /// In zh_Hant, this message translates to:
  /// **'先不要'**
  String get chat_call_btn_cancel;

  /// No description provided for @chat_call_pref_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'設定您的通話偏好'**
  String get chat_call_pref_title;

  /// No description provided for @chat_call_lang_select.
  ///
  /// In zh_Hant, this message translates to:
  /// **'選擇通話語言'**
  String get chat_call_lang_select;

  /// No description provided for @chat_call_save_memory.
  ///
  /// In zh_Hant, this message translates to:
  /// **'保存本次通話回憶'**
  String get chat_call_save_memory;

  /// No description provided for @chat_call_save_memory_desc.
  ///
  /// In zh_Hant, this message translates to:
  /// **'通話結束後可重複回聽'**
  String get chat_call_save_memory_desc;

  /// No description provided for @chat_call_btn_start.
  ///
  /// In zh_Hant, this message translates to:
  /// **'開始通話'**
  String get chat_call_btn_start;

  /// No description provided for @chat_points_shortage.
  ///
  /// In zh_Hant, this message translates to:
  /// **'花花點數不夠喔！目前有 {points} 點'**
  String chat_points_shortage(String points);

  /// No description provided for @chat_room_not_ready.
  ///
  /// In zh_Hant, this message translates to:
  /// **'聊天室尚未準備好，請重新進入。'**
  String get chat_room_not_ready;

  /// No description provided for @chat_stop_generating_msg.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已停止回覆，點數並沒有扣除'**
  String get chat_stop_generating_msg;

  /// No description provided for @chat_heartbeat_up.
  ///
  /// In zh_Hant, this message translates to:
  /// **'他心跳加速了...'**
  String get chat_heartbeat_up;

  /// No description provided for @chat_heartbeat_down.
  ///
  /// In zh_Hant, this message translates to:
  /// **'他眼神變冷了...'**
  String get chat_heartbeat_down;

  /// No description provided for @chat_msg_copy.
  ///
  /// In zh_Hant, this message translates to:
  /// **'複製內容'**
  String get chat_msg_copy;

  /// No description provided for @chat_msg_copied.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已複製到剪貼簿！'**
  String get chat_msg_copied;

  /// No description provided for @chat_msg_report.
  ///
  /// In zh_Hant, this message translates to:
  /// **'舉報該對話框'**
  String get chat_msg_report;

  /// No description provided for @chat_msg_suggest.
  ///
  /// In zh_Hant, this message translates to:
  /// **'給建議'**
  String get chat_msg_suggest;

  /// No description provided for @chat_report_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'舉報此對話'**
  String get chat_report_title;

  /// No description provided for @chat_report_lang.
  ///
  /// In zh_Hant, this message translates to:
  /// **'出現外文'**
  String get chat_report_lang;

  /// No description provided for @chat_report_inapp.
  ///
  /// In zh_Hant, this message translates to:
  /// **'回覆不恰當'**
  String get chat_report_inapp;

  /// No description provided for @chat_report_context.
  ///
  /// In zh_Hant, this message translates to:
  /// **'上下文沒有連接'**
  String get chat_report_context;

  /// No description provided for @chat_report_other.
  ///
  /// In zh_Hant, this message translates to:
  /// **'其他原因'**
  String get chat_report_other;

  /// No description provided for @chat_report_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請描述您遇到的問題...'**
  String get chat_report_hint;

  /// No description provided for @chat_report_submit.
  ///
  /// In zh_Hant, this message translates to:
  /// **'送出'**
  String get chat_report_submit;

  /// No description provided for @chat_report_success.
  ///
  /// In zh_Hant, this message translates to:
  /// **'舉報已送出，我們會盡快調整'**
  String get chat_report_success;

  /// No description provided for @chat_suggest_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'給予建議'**
  String get chat_suggest_title;

  /// No description provided for @chat_suggest_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請寫下您的寶貴意見...'**
  String get chat_suggest_hint;

  /// No description provided for @chat_suggest_success.
  ///
  /// In zh_Hant, this message translates to:
  /// **'感謝您的建議，我們會盡快處理'**
  String get chat_suggest_success;

  /// No description provided for @chat_del_warn.
  ///
  /// In zh_Hant, this message translates to:
  /// **'訊息刪除後將無法復原。'**
  String get chat_del_warn;

  /// No description provided for @chat_reset_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'重置記憶'**
  String get chat_reset_title;

  /// No description provided for @chat_reset_desc.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請選擇重置的程度：\n\n1. 【僅對話】：清除對話紀錄，但保留好感度。\n2. 【完全重置】：一切歸零，像初次見面一樣。'**
  String get chat_reset_desc;

  /// No description provided for @chat_reset_only_chat.
  ///
  /// In zh_Hant, this message translates to:
  /// **'僅對話紀錄'**
  String get chat_reset_only_chat;

  /// No description provided for @chat_reset_full.
  ///
  /// In zh_Hant, this message translates to:
  /// **'完全重置'**
  String get chat_reset_full;

  /// No description provided for @chat_reset_full_msg.
  ///
  /// In zh_Hant, this message translates to:
  /// **'一切已回歸最初，他不再記得妳了...'**
  String get chat_reset_full_msg;

  /// No description provided for @chat_reset_chat_msg.
  ///
  /// In zh_Hant, this message translates to:
  /// **'對話已清空，但他對妳的愛意依然存在。'**
  String get chat_reset_chat_msg;

  /// No description provided for @chat_edit_ai_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'編輯他的回覆...'**
  String get chat_edit_ai_hint;

  /// No description provided for @chat_edit_user_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請輸入新的內容...'**
  String get chat_edit_user_hint;

  /// No description provided for @chat_no_voice_msg.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前還沒有 {name} 的聲音...'**
  String chat_no_voice_msg(String name);

  /// No description provided for @chat_poke_btn.
  ///
  /// In zh_Hant, this message translates to:
  /// **'戳一下'**
  String get chat_poke_btn;

  /// No description provided for @chat_poke_success.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已幫妳戳戳創作者囉！請期待他的聲音上線～'**
  String get chat_poke_success;

  /// No description provided for @chat_gift_points_needed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'花花點數不夠喔！需要 {cost} 點'**
  String chat_gift_points_needed(String cost);

  /// No description provided for @chat_levelup_soulmate.
  ///
  /// In zh_Hant, this message translates to:
  /// **'命定之人'**
  String get chat_levelup_soulmate;

  /// No description provided for @chat_levelup_normal.
  ///
  /// In zh_Hant, this message translates to:
  /// **'關係晉升！'**
  String get chat_levelup_normal;

  /// No description provided for @chat_levelup_btn_soulmate.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刻入靈魂'**
  String get chat_levelup_btn_soulmate;

  /// No description provided for @chat_levelup_btn_normal.
  ///
  /// In zh_Hant, this message translates to:
  /// **'心動收下'**
  String get chat_levelup_btn_normal;

  /// No description provided for @chat_loc_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'傳送虛擬定位'**
  String get chat_loc_title;

  /// No description provided for @chat_loc_custom_btn.
  ///
  /// In zh_Hant, this message translates to:
  /// **'發送自訂定位'**
  String get chat_loc_custom_btn;

  /// No description provided for @chat_loc_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'輸入其他地點... (例如：在你心裡)'**
  String get chat_loc_hint;

  /// No description provided for @chat_loc_1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'在你家樓下'**
  String get chat_loc_1;

  /// No description provided for @chat_loc_2.
  ///
  /// In zh_Hant, this message translates to:
  /// **'在學校'**
  String get chat_loc_2;

  /// No description provided for @chat_loc_3.
  ///
  /// In zh_Hant, this message translates to:
  /// **'在剛才路過的咖啡廳'**
  String get chat_loc_3;

  /// No description provided for @chat_loc_4.
  ///
  /// In zh_Hant, this message translates to:
  /// **'在便利商店'**
  String get chat_loc_4;

  /// No description provided for @chat_interact_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'想對他做什麼呢？'**
  String get chat_interact_title;

  /// No description provided for @chat_interact_action.
  ///
  /// In zh_Hant, this message translates to:
  /// **'戳一戳與小動作'**
  String get chat_interact_action;

  /// No description provided for @chat_interact_gift.
  ///
  /// In zh_Hant, this message translates to:
  /// **'送他小禮物 (消耗花花 )'**
  String get chat_interact_gift;

  /// No description provided for @chat_action_poke.
  ///
  /// In zh_Hant, this message translates to:
  /// **'戳戳臉頰'**
  String get chat_action_poke;

  /// No description provided for @chat_action_hug.
  ///
  /// In zh_Hant, this message translates to:
  /// **'討抱抱'**
  String get chat_action_hug;

  /// No description provided for @chat_action_hand.
  ///
  /// In zh_Hant, this message translates to:
  /// **'偷偷牽手'**
  String get chat_action_hand;

  /// No description provided for @chat_dice_btn.
  ///
  /// In zh_Hant, this message translates to:
  /// **'擲骰子'**
  String get chat_dice_btn;

  /// No description provided for @chat_loading_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'讀取回憶失敗，請返回重試。'**
  String get chat_loading_failed;

  /// No description provided for @chat_test_mode_msg.
  ///
  /// In zh_Hant, this message translates to:
  /// **'測試模式已開啟，隨便聊聊吧！(對話不會存檔喔)'**
  String get chat_test_mode_msg;

  /// No description provided for @chat_empty_msg.
  ///
  /// In zh_Hant, this message translates to:
  /// **'與他開始一段心動的旅程吧!'**
  String get chat_empty_msg;

  /// No description provided for @chat_ai_typing.
  ///
  /// In zh_Hant, this message translates to:
  /// **'對方正在回覆...'**
  String get chat_ai_typing;

  /// No description provided for @chat_input_hint_default.
  ///
  /// In zh_Hant, this message translates to:
  /// **'想對他說什麼...'**
  String get chat_input_hint_default;

  /// No description provided for @chat_typing_indicator.
  ///
  /// In zh_Hant, this message translates to:
  /// **'正在輸入中...'**
  String get chat_typing_indicator;

  /// No description provided for @chat_menu_search.
  ///
  /// In zh_Hant, this message translates to:
  /// **'搜尋對話'**
  String get chat_menu_search;

  /// No description provided for @chat_menu_gallery.
  ///
  /// In zh_Hant, this message translates to:
  /// **'專屬回憶與背景'**
  String get chat_menu_gallery;

  /// No description provided for @chat_menu_aboutme.
  ///
  /// In zh_Hant, this message translates to:
  /// **'與我相關'**
  String get chat_menu_aboutme;

  /// No description provided for @chat_menu_memo.
  ///
  /// In zh_Hant, this message translates to:
  /// **'給他的備忘錄'**
  String get chat_menu_memo;

  /// No description provided for @chat_menu_period.
  ///
  /// In zh_Hant, this message translates to:
  /// **'生理期追蹤'**
  String get chat_menu_period;

  /// No description provided for @chat_menu_reset.
  ///
  /// In zh_Hant, this message translates to:
  /// **'重置記憶'**
  String get chat_menu_reset;

  /// No description provided for @chat_search_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'想回味哪一段甜蜜對話呢？'**
  String get chat_search_hint;

  /// No description provided for @chat_search_empty.
  ///
  /// In zh_Hant, this message translates to:
  /// **'找不到這段回憶喔'**
  String get chat_search_empty;

  /// No description provided for @chat_search_you.
  ///
  /// In zh_Hant, this message translates to:
  /// **'妳說的'**
  String get chat_search_you;

  /// No description provided for @chat_search_him.
  ///
  /// In zh_Hant, this message translates to:
  /// **'他說的'**
  String get chat_search_him;

  /// No description provided for @chat_tool_backpack.
  ///
  /// In zh_Hant, this message translates to:
  /// **'背包'**
  String get chat_tool_backpack;

  /// No description provided for @chat_tool_story.
  ///
  /// In zh_Hant, this message translates to:
  /// **'劇情摘要'**
  String get chat_tool_story;

  /// No description provided for @chat_tool_photo.
  ///
  /// In zh_Hant, this message translates to:
  /// **'照片'**
  String get chat_tool_photo;

  /// No description provided for @chat_tool_record.
  ///
  /// In zh_Hant, this message translates to:
  /// **'錄音'**
  String get chat_tool_record;

  /// No description provided for @chat_tool_profile.
  ///
  /// In zh_Hant, this message translates to:
  /// **'拾光檔案'**
  String get chat_tool_profile;

  /// No description provided for @chat_tool_interact.
  ///
  /// In zh_Hant, this message translates to:
  /// **'互動玩法'**
  String get chat_tool_interact;

  /// No description provided for @chat_record_recording.
  ///
  /// In zh_Hant, this message translates to:
  /// **'錄音中...'**
  String get chat_record_recording;

  /// No description provided for @chat_record_start.
  ///
  /// In zh_Hant, this message translates to:
  /// **'點擊麥克風開始錄音'**
  String get chat_record_start;

  /// No description provided for @chat_record_done.
  ///
  /// In zh_Hant, this message translates to:
  /// **'錄音完成'**
  String get chat_record_done;

  /// No description provided for @chat_mode_daily_desc.
  ///
  /// In zh_Hant, this message translates to:
  /// **'輕鬆愉快的日常閒聊，就像朋友一樣!。'**
  String get chat_mode_daily_desc;

  /// No description provided for @chat_mode_story_desc.
  ///
  /// In zh_Hant, this message translates to:
  /// **'小說般的劇情推進。'**
  String get chat_mode_story_desc;

  /// No description provided for @chat_mode_immersive_desc.
  ///
  /// In zh_Hant, this message translates to:
  /// **'極致的感官體驗，無拘無束的深層互動。'**
  String get chat_mode_immersive_desc;

  /// No description provided for @chat_switch_mode_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'切換聊天模式'**
  String get chat_switch_mode_title;

  /// No description provided for @chat_voice_call.
  ///
  /// In zh_Hant, this message translates to:
  /// **'語音通話'**
  String get chat_voice_call;

  /// No description provided for @chat_sys_gift.
  ///
  /// In zh_Hant, this message translates to:
  /// **'【系統事件】{playerName}送出了一個【{giftName}】。'**
  String chat_sys_gift(String playerName, String giftName);

  /// No description provided for @rel_title_soulmate.
  ///
  /// In zh_Hant, this message translates to:
  /// **'靈魂伴侶/深愛'**
  String get rel_title_soulmate;

  /// No description provided for @rel_title_lover.
  ///
  /// In zh_Hant, this message translates to:
  /// **'熱戀期/專屬男友'**
  String get rel_title_lover;

  /// No description provided for @rel_title_ambiguous.
  ///
  /// In zh_Hant, this message translates to:
  /// **'曖昧期/互相試探'**
  String get rel_title_ambiguous;

  /// No description provided for @rel_title_friend.
  ///
  /// In zh_Hant, this message translates to:
  /// **'普通朋友/好感萌芽'**
  String get rel_title_friend;

  /// No description provided for @rel_title_acquaintance.
  ///
  /// In zh_Hant, this message translates to:
  /// **'點頭之交/稍微眼熟'**
  String get rel_title_acquaintance;

  /// No description provided for @rel_title_stranger.
  ///
  /// In zh_Hant, this message translates to:
  /// **'陌生/初識'**
  String get rel_title_stranger;

  /// No description provided for @rel_title_tense.
  ///
  /// In zh_Hant, this message translates to:
  /// **'關係緊張/心生厭煩'**
  String get rel_title_tense;

  /// No description provided for @rel_title_avoiding.
  ///
  /// In zh_Hant, this message translates to:
  /// **'形同陌路/刻意躲避'**
  String get rel_title_avoiding;

  /// No description provided for @rel_title_hostile.
  ///
  /// In zh_Hant, this message translates to:
  /// **'極度厭惡/冰冷敵意'**
  String get rel_title_hostile;

  /// No description provided for @rel_title_nemesis.
  ///
  /// In zh_Hant, this message translates to:
  /// **'不共戴天/永不相見'**
  String get rel_title_nemesis;

  /// No description provided for @rel_msg_soulmate.
  ///
  /// In zh_Hant, this message translates to:
  /// **'「沒想到...妳對我來說，已經變得這麼重要了。重要到...我無法想像沒有妳的世界。」'**
  String get rel_msg_soulmate;

  /// No description provided for @rel_msg_lover.
  ///
  /// In zh_Hant, this message translates to:
  /// **'「這輩子最幸運的事，大概就是在那天，回頭看見了妳。」'**
  String get rel_msg_lover;

  /// No description provided for @rel_msg_ambiguous.
  ///
  /// In zh_Hant, this message translates to:
  /// **'「最近...我發現自己發呆的時間變多了，而且腦袋裡全都是妳。」'**
  String get rel_msg_ambiguous;

  /// No description provided for @rel_msg_friend.
  ///
  /// In zh_Hant, this message translates to:
  /// **'「既然是妳的邀約，那我稍微空出點時間，也不是不行。」'**
  String get rel_msg_friend;

  /// No description provided for @rel_msg_acquaintance.
  ///
  /// In zh_Hant, this message translates to:
  /// **'「最近常看到妳，感覺...並不討厭這種見面的頻率。」'**
  String get rel_msg_acquaintance;

  /// No description provided for @rel_msg_stranger.
  ///
  /// In zh_Hant, this message translates to:
  /// **'「原來妳也在這裡，這算是一種奇妙的緣分嗎？」'**
  String get rel_msg_stranger;

  /// No description provided for @chat_edit_char_count.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{count} 字'**
  String chat_edit_char_count(String count);

  /// No description provided for @chat_mysterious_player.
  ///
  /// In zh_Hant, this message translates to:
  /// **'神秘玩家'**
  String get chat_mysterious_player;

  /// No description provided for @chat_poke_message.
  ///
  /// In zh_Hant, this message translates to:
  /// **'玩家 {playerName} 期待著聽見 {characterName} 的聲音，快去生成吧！'**
  String chat_poke_message(String playerName, String characterName);

  /// No description provided for @gift_heart.
  ///
  /// In zh_Hant, this message translates to:
  /// **'愛心'**
  String get gift_heart;

  /// No description provided for @gift_flower.
  ///
  /// In zh_Hant, this message translates to:
  /// **'花花'**
  String get gift_flower;

  /// No description provided for @gift_sun.
  ///
  /// In zh_Hant, this message translates to:
  /// **'太陽'**
  String get gift_sun;

  /// No description provided for @gift_confetti.
  ///
  /// In zh_Hant, this message translates to:
  /// **'拉炮'**
  String get gift_confetti;

  /// No description provided for @gift_coffee.
  ///
  /// In zh_Hant, this message translates to:
  /// **'咖啡'**
  String get gift_coffee;

  /// No description provided for @gift_cake.
  ///
  /// In zh_Hant, this message translates to:
  /// **'蛋糕'**
  String get gift_cake;

  /// No description provided for @chat_action_poke_prompt.
  ///
  /// In zh_Hant, this message translates to:
  /// **'（玩家突然伸出手，調皮地戳了戳你的臉頰）'**
  String get chat_action_poke_prompt;

  /// No description provided for @chat_action_hug_prompt.
  ///
  /// In zh_Hant, this message translates to:
  /// **'（玩家委屈巴巴地張開雙手，想要一個溫暖的抱抱）'**
  String get chat_action_hug_prompt;

  /// No description provided for @chat_action_hand_prompt.
  ///
  /// In zh_Hant, this message translates to:
  /// **'（玩家在桌子底下，悄悄握住了你的手）'**
  String get chat_action_hand_prompt;

  /// No description provided for @chat_menu_send_location.
  ///
  /// In zh_Hant, this message translates to:
  /// **'發送虛擬定位'**
  String get chat_menu_send_location;

  /// No description provided for @weekday_mon.
  ///
  /// In zh_Hant, this message translates to:
  /// **'(一)'**
  String get weekday_mon;

  /// No description provided for @weekday_tue.
  ///
  /// In zh_Hant, this message translates to:
  /// **'(二)'**
  String get weekday_tue;

  /// No description provided for @weekday_wed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'(三)'**
  String get weekday_wed;

  /// No description provided for @weekday_thu.
  ///
  /// In zh_Hant, this message translates to:
  /// **'(四)'**
  String get weekday_thu;

  /// No description provided for @weekday_fri.
  ///
  /// In zh_Hant, this message translates to:
  /// **'(五)'**
  String get weekday_fri;

  /// No description provided for @weekday_sat.
  ///
  /// In zh_Hant, this message translates to:
  /// **'(六)'**
  String get weekday_sat;

  /// No description provided for @weekday_sun.
  ///
  /// In zh_Hant, this message translates to:
  /// **'(日)'**
  String get weekday_sun;

  /// No description provided for @chat_egg_unlocked_dynamic.
  ///
  /// In zh_Hant, this message translates to:
  /// **'獲得新回憶：{memoryName}'**
  String chat_egg_unlocked_dynamic(String memoryName);

  /// No description provided for @chat_egg_saved_his_backpack.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已自動收錄至他的專屬背包'**
  String get chat_egg_saved_his_backpack;

  /// No description provided for @chat_profile_updated_msg.
  ///
  /// In zh_Hant, this message translates to:
  /// **'拾光檔案已更新！他會記住妳的最新設定喔'**
  String get chat_profile_updated_msg;

  /// No description provided for @comment_loading_author.
  ///
  /// In zh_Hant, this message translates to:
  /// **'讀取中...'**
  String get comment_loading_author;

  /// No description provided for @comment_post_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'留言失敗，請檢查網路連線：{error}'**
  String comment_post_failed(String error);

  /// No description provided for @comment_delete_confirm_desc.
  ///
  /// In zh_Hant, this message translates to:
  /// **'您確定要永久刪除這則留言嗎？'**
  String get comment_delete_confirm_desc;

  /// No description provided for @comment_delete_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除失敗，請檢查網路連線'**
  String get comment_delete_failed;

  /// No description provided for @comment_identity_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'選擇留言身分'**
  String get comment_identity_title;

  /// No description provided for @comment_identity_myself.
  ///
  /// In zh_Hant, this message translates to:
  /// **'我本人'**
  String get comment_identity_myself;

  /// No description provided for @comment_report_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確認檢舉'**
  String get comment_report_title;

  /// No description provided for @comment_report_rules_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'留言檢舉規範'**
  String get comment_report_rules_title;

  /// No description provided for @comment_report_rules_desc.
  ///
  /// In zh_Hant, this message translates to:
  /// **'初犯：系統警告並記錄一次違規。\n2⃣ 二犯：禁止留言 1 天。\n3⃣ 累犯：禁用檢舉功能 14 天，並降低留言能見度。\n\n嚴重惡意者：\n禁止與角色互動 1 天，ID 將公告於公佈欄 3 天（期間禁止更改 ID）。\n\n檢舉送出後，最終審核結果將透過【遊戲內信箱】單獨發送給您。\n請互相尊重，理性檢舉。'**
  String get comment_report_rules_desc;

  /// No description provided for @comment_report_understood.
  ///
  /// In zh_Hant, this message translates to:
  /// **'我已了解'**
  String get comment_report_understood;

  /// No description provided for @comment_report_confirm_desc.
  ///
  /// In zh_Hant, this message translates to:
  /// **'您確定要檢舉這則留言嗎？\n惡意檢舉可能會受到懲罰。'**
  String get comment_report_confirm_desc;

  /// No description provided for @comment_report_submit_btn.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確定檢舉'**
  String get comment_report_submit_btn;

  /// No description provided for @comment_report_success.
  ///
  /// In zh_Hant, this message translates to:
  /// **'感謝您的檢舉，我們會盡快核實！'**
  String get comment_report_success;

  /// No description provided for @comment_report_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'檢舉送出失敗，請稍後再試。'**
  String get comment_report_failed;

  /// No description provided for @comment_option_delete.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除留言'**
  String get comment_option_delete;

  /// No description provided for @comment_option_report.
  ///
  /// In zh_Hant, this message translates to:
  /// **'檢舉留言'**
  String get comment_option_report;

  /// No description provided for @comment_time_days_ago.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{days}天前'**
  String comment_time_days_ago(String days);

  /// No description provided for @comment_time_hours_ago.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{hours}小時前'**
  String comment_time_hours_ago(String hours);

  /// No description provided for @comment_time_mins_ago.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{mins}分鐘前'**
  String comment_time_mins_ago(String mins);

  /// No description provided for @comment_time_just_now.
  ///
  /// In zh_Hant, this message translates to:
  /// **'剛剛'**
  String get comment_time_just_now;

  /// No description provided for @comment_sheet_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'留言'**
  String get comment_sheet_title;

  /// No description provided for @comment_empty_state.
  ///
  /// In zh_Hant, this message translates to:
  /// **'還沒有人留言，快來搶頭香！'**
  String get comment_empty_state;

  /// No description provided for @comment_reply_btn.
  ///
  /// In zh_Hant, this message translates to:
  /// **'回覆'**
  String get comment_reply_btn;

  /// No description provided for @comment_replying_to.
  ///
  /// In zh_Hant, this message translates to:
  /// **'正在回覆 @{name}'**
  String comment_replying_to(String name);

  /// No description provided for @comment_input_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'以 {name} 的身分留言...'**
  String comment_input_hint(String name);

  /// No description provided for @char_story_expect.
  ///
  /// In zh_Hant, this message translates to:
  /// **'期待與{pronoun}的故事...'**
  String char_story_expect(String pronoun);

  /// No description provided for @common_update_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'更新失敗，請檢查網路'**
  String get common_update_failed;

  /// No description provided for @char_edit_fragment.
  ///
  /// In zh_Hant, this message translates to:
  /// **'編輯碎片'**
  String get char_edit_fragment;

  /// No description provided for @char_dislikes.
  ///
  /// In zh_Hant, this message translates to:
  /// **'討厭：{dislikes}'**
  String char_dislikes(String dislikes);

  /// No description provided for @char_likes.
  ///
  /// In zh_Hant, this message translates to:
  /// **'喜歡：{likes}'**
  String char_likes(String likes);

  /// No description provided for @char_age_occupation.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{age}歲 | {job}'**
  String char_age_occupation(String age, String job);

  /// No description provided for @common_got_it.
  ///
  /// In zh_Hant, this message translates to:
  /// **'我知道了'**
  String get common_got_it;

  /// No description provided for @common_add_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'新增失敗，請檢查網路'**
  String get common_add_failed;

  /// No description provided for @common_delete_failed_with_err.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除失敗，請檢查網路狀態：{error}'**
  String common_delete_failed_with_err(String error);

  /// No description provided for @char_exclusive_guardian.
  ///
  /// In zh_Hant, this message translates to:
  /// **'專屬守護'**
  String get char_exclusive_guardian;

  /// No description provided for @mailbox_like_body.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{playerName} 喜歡了 {charName}！'**
  String mailbox_like_body(String playerName, String charName);

  /// No description provided for @chat_translation_prefix.
  ///
  /// In zh_Hant, this message translates to:
  /// **'【譯】{content} (這是翻譯後的感性內容)'**
  String chat_translation_prefix(String content);

  /// No description provided for @player_default_nickname.
  ///
  /// In zh_Hant, this message translates to:
  /// **'旅人'**
  String get player_default_nickname;

  /// No description provided for @moment_create_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'發布新動態'**
  String get moment_create_title;

  /// No description provided for @moment_create_post_btn.
  ///
  /// In zh_Hant, this message translates to:
  /// **'發布'**
  String get moment_create_post_btn;

  /// No description provided for @moment_create_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'分享新鮮事...'**
  String get moment_create_hint;

  /// No description provided for @moment_create_error_empty.
  ///
  /// In zh_Hant, this message translates to:
  /// **'文字和圖片至少需要一項喔！'**
  String get moment_create_error_empty;

  /// No description provided for @moment_create_error_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'發布失敗，請稍後再試'**
  String get moment_create_error_failed;

  /// No description provided for @moment_create_visibility_public.
  ///
  /// In zh_Hant, this message translates to:
  /// **'公開 (所有人可見)'**
  String get moment_create_visibility_public;

  /// No description provided for @moment_create_visibility_private.
  ///
  /// In zh_Hant, this message translates to:
  /// **'私密 (僅好友可見)'**
  String get moment_create_visibility_private;

  /// No description provided for @chat_player_sent_location.
  ///
  /// In zh_Hant, this message translates to:
  /// **'(玩家發送了定位：{location})'**
  String chat_player_sent_location(String location);

  /// No description provided for @chat_you.
  ///
  /// In zh_Hant, this message translates to:
  /// **'妳'**
  String get chat_you;

  /// No description provided for @chat_opponent.
  ///
  /// In zh_Hant, this message translates to:
  /// **'對手'**
  String get chat_opponent;

  /// No description provided for @chat_dice_duel_result.
  ///
  /// In zh_Hant, this message translates to:
  /// **'【系統事件】與{name}擲骰子對決！結果出來了...'**
  String chat_dice_duel_result(String name);

  /// No description provided for @chat_loading_status.
  ///
  /// In zh_Hant, this message translates to:
  /// **'正在讀取中...'**
  String get chat_loading_status;

  /// No description provided for @chat_error_load_msg.
  ///
  /// In zh_Hant, this message translates to:
  /// **'讀取訊息失敗: {error}'**
  String chat_error_load_msg(String error);

  /// No description provided for @chat_voice_msg_label.
  ///
  /// In zh_Hant, this message translates to:
  /// **'語音訊息'**
  String get chat_voice_msg_label;

  /// No description provided for @chat_special_story_trigger.
  ///
  /// In zh_Hant, this message translates to:
  /// **'【開啟特殊劇情：{title}】'**
  String chat_special_story_trigger(String title);

  /// No description provided for @common_edit_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'編輯失敗: {error}'**
  String common_edit_failed(String error);

  /// No description provided for @common_reset_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'重置失敗: {error}'**
  String common_reset_failed(String error);

  /// No description provided for @chat_default_greeting.
  ///
  /// In zh_Hant, this message translates to:
  /// **'你好...'**
  String get chat_default_greeting;

  /// No description provided for @chat_memory_cleared.
  ///
  /// In zh_Hant, this message translates to:
  /// **'記憶已徹底清空'**
  String get chat_memory_cleared;

  /// No description provided for @chat_history_reset.
  ///
  /// In zh_Hant, this message translates to:
  /// **'對話已重置'**
  String get chat_history_reset;

  /// No description provided for @chat_profile_full.
  ///
  /// In zh_Hant, this message translates to:
  /// **'【 專屬拾光檔案 - {name} 】\n━━━━━━━━━━━━━━━━━━\n姓名：{identity}\n生日：{birthday}\n身高：{height}\n外貌：{appearance}\n職業：{job}\n\n【 關於她的靈魂碎片 】\n{intro}\n━━━━━━━━━━━━━━━━━━'**
  String chat_profile_full(String name, String identity, String birthday,
      String height, String appearance, String job, String intro);

  /// No description provided for @chat_profile_locked.
  ///
  /// In zh_Hant, this message translates to:
  /// **'【 專屬拾光檔案 】\n━━━━━━━━━━━━━━━━━━\n姓名：{nickname}\n生日：{birthday}\n\n其他人設資料尚未解鎖...\n(填寫完整檔案，讓他在平行時空更了解妳吧！)\n━━━━━━━━━━━━━━━━━━'**
  String chat_profile_locked(String nickname, String birthday);

  /// No description provided for @profile_unnamed_file.
  ///
  /// In zh_Hant, this message translates to:
  /// **'未命名檔案'**
  String get profile_unnamed_file;

  /// No description provided for @chat_default_player_name.
  ///
  /// In zh_Hant, this message translates to:
  /// **'玩家'**
  String get chat_default_player_name;

  /// No description provided for @error_system_confusion.
  ///
  /// In zh_Hant, this message translates to:
  /// **'系統出現小混亂，請再試一次。'**
  String get error_system_confusion;

  /// No description provided for @error_msg_send_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'訊息傳送失敗，請再試一次。'**
  String get error_msg_send_failed;

  /// No description provided for @error_system_busy.
  ///
  /// In zh_Hant, this message translates to:
  /// **'系統繁忙，請稍後再試。'**
  String get error_system_busy;

  /// No description provided for @error_network_unavailable.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前暫時無法連線，請重試。'**
  String get error_network_unavailable;

  /// No description provided for @chat_call_ended.
  ///
  /// In zh_Hant, this message translates to:
  /// **'通話結束，與 {name} 通話了 {time}'**
  String chat_call_ended(String name, String time);

  /// No description provided for @chat_exclusive_story.
  ///
  /// In zh_Hant, this message translates to:
  /// **'專屬劇情：{title}'**
  String chat_exclusive_story(String title);

  /// No description provided for @chat_teaser_exclusive.
  ///
  /// In zh_Hant, this message translates to:
  /// **'這是一段專屬於妳和 {name} 的隱藏回憶...'**
  String chat_teaser_exclusive(String name);

  /// No description provided for @chat_teaser_keyword.
  ///
  /// In zh_Hant, this message translates to:
  /// **'一段關於「{keyword}」的專屬回憶已悄悄解鎖...'**
  String chat_teaser_keyword(String keyword);

  /// No description provided for @chat_hidden_event_trigger.
  ///
  /// In zh_Hant, this message translates to:
  /// **'【隱藏事件觸發：{title}】\n{scene}'**
  String chat_hidden_event_trigger(String title, String scene);

  /// No description provided for @chat_first_line_fallback.
  ///
  /// In zh_Hant, this message translates to:
  /// **'……（他靜靜地看著妳，似乎在等妳先開口）'**
  String get chat_first_line_fallback;

  /// No description provided for @chat_new_room_created.
  ///
  /// In zh_Hant, this message translates to:
  /// **'新的聊天室已建立'**
  String get chat_new_room_created;

  /// No description provided for @portfolio_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{nickname}的作品集'**
  String portfolio_title(String nickname);

  /// No description provided for @enter_secret_studio.
  ///
  /// In zh_Hant, this message translates to:
  /// **'進入我的秘密工作室'**
  String get enter_secret_studio;

  /// No description provided for @no_public_character_mine.
  ///
  /// In zh_Hant, this message translates to:
  /// **'妳還沒有發布任何公開角色喔！\n快去工作室創作吧'**
  String get no_public_character_mine;

  /// No description provided for @no_public_character_other.
  ///
  /// In zh_Hant, this message translates to:
  /// **'這位創作者還沒有發布角色喔...'**
  String get no_public_character_other;

  /// No description provided for @delete_draft_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除草稿'**
  String get delete_draft_title;

  /// No description provided for @confirm_delete_draft_msg.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確定要刪除這個未完成的角色嗎？\n(刪除後無法復原喔)'**
  String get confirm_delete_draft_msg;

  /// No description provided for @draft_cleared_success.
  ///
  /// In zh_Hant, this message translates to:
  /// **'草稿已清理完畢'**
  String get draft_cleared_success;

  /// No description provided for @login_required_for_studio.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請先登入才能進入工作室喔！'**
  String get login_required_for_studio;

  /// No description provided for @my_secret_studio_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'我的秘密工作室'**
  String get my_secret_studio_title;

  /// No description provided for @create_new_character_btn.
  ///
  /// In zh_Hant, this message translates to:
  /// **'創造新角色'**
  String get create_new_character_btn;

  /// No description provided for @unnamed_draft.
  ///
  /// In zh_Hant, this message translates to:
  /// **'未命名草稿'**
  String get unnamed_draft;

  /// No description provided for @click_to_edit_story.
  ///
  /// In zh_Hant, this message translates to:
  /// **'點擊繼續編輯他的故事...'**
  String get click_to_edit_story;

  /// No description provided for @label_draft.
  ///
  /// In zh_Hant, this message translates to:
  /// **'草稿'**
  String get label_draft;

  /// No description provided for @studio_empty_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'工作室目前空空如也'**
  String get studio_empty_title;

  /// No description provided for @studio_empty_subtitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'點擊右下角，開始創造妳的第一個角色吧！'**
  String get studio_empty_subtitle;

  /// No description provided for @common_no_changes.
  ///
  /// In zh_Hant, this message translates to:
  /// **'沒有任何變更'**
  String get common_no_changes;

  /// No description provided for @moment_updated_success.
  ///
  /// In zh_Hant, this message translates to:
  /// **'動態已更新！'**
  String get moment_updated_success;

  /// No description provided for @common_save_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'儲存失敗: {error}'**
  String common_save_failed(String error);

  /// No description provided for @moment_edit_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'編輯動態'**
  String get moment_edit_title;

  /// No description provided for @action_change_image.
  ///
  /// In zh_Hant, this message translates to:
  /// **'更換圖片'**
  String get action_change_image;

  /// No description provided for @action_remove_image.
  ///
  /// In zh_Hant, this message translates to:
  /// **'移除圖片'**
  String get action_remove_image;

  /// No description provided for @moment_delete_confirm_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確定要刪除這則動態嗎？'**
  String get moment_delete_confirm_title;

  /// No description provided for @moment_delete_confirm_content.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除後，這段朋友圈的回憶就會消失喔！'**
  String get moment_delete_confirm_content;

  /// No description provided for @action_confirm_delete.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確定刪除'**
  String get action_confirm_delete;

  /// No description provided for @friend_unknown.
  ///
  /// In zh_Hant, this message translates to:
  /// **'某位朋友'**
  String get friend_unknown;

  /// No description provided for @moment_like_yours.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{nickname}覺得妳的動態很讚喔！'**
  String moment_like_yours(String nickname);

  /// No description provided for @moment_like_others.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{nickname}覺得{authorName}很有魅力，點了個讚！'**
  String moment_like_others(String nickname, String authorName);

  /// No description provided for @moment_like_success.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已傳遞妳的心動！'**
  String get moment_like_success;

  /// No description provided for @moment_notification_new_like.
  ///
  /// In zh_Hant, this message translates to:
  /// **'新點讚！'**
  String get moment_notification_new_like;

  /// No description provided for @moment_mention_mail_body.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{nickname} 在動態中提到了 @{name} 喔！'**
  String moment_mention_mail_body(String nickname, String name);

  /// No description provided for @moment_detail_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'動態詳情'**
  String get moment_detail_title;

  /// No description provided for @moment_not_found.
  ///
  /// In zh_Hant, this message translates to:
  /// **'這篇動態好像不見了...'**
  String get moment_not_found;

  /// No description provided for @moment_comment_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'朋友圈留言'**
  String get moment_comment_title;

  /// No description provided for @moment_comment_empty.
  ///
  /// In zh_Hant, this message translates to:
  /// **'還沒有人留言，快來搶沙發！'**
  String get moment_comment_empty;

  /// No description provided for @moment_replying_to.
  ///
  /// In zh_Hant, this message translates to:
  /// **'正在回覆 @{name}'**
  String moment_replying_to(String name);

  /// No description provided for @moment_reply_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'回覆 @{name}...'**
  String moment_reply_hint(String name);

  /// No description provided for @moment_leave_comment_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'留下妳的回應...'**
  String get moment_leave_comment_hint;

  /// No description provided for @moment_delete_permanent_confirm.
  ///
  /// In zh_Hant, this message translates to:
  /// **'這則動態將被永久刪除，確定嗎？'**
  String get moment_delete_permanent_confirm;

  /// No description provided for @moment_action_delete.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除動態'**
  String get moment_action_delete;

  /// No description provided for @moment_action_report.
  ///
  /// In zh_Hant, this message translates to:
  /// **'檢舉此動態'**
  String get moment_action_report;

  /// No description provided for @moment_action_share.
  ///
  /// In zh_Hant, this message translates to:
  /// **'分享這則動態'**
  String get moment_action_share;

  /// No description provided for @moment_forward_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'轉發這篇動態給角色...'**
  String get moment_forward_hint;

  /// No description provided for @moment_reply_private.
  ///
  /// In zh_Hant, this message translates to:
  /// **'私訊回覆 {name}'**
  String moment_reply_private(String name);

  /// No description provided for @moment_go_to_chat_msg.
  ///
  /// In zh_Hant, this message translates to:
  /// **'帶著動態去找 {name} 聊天囉！'**
  String moment_go_to_chat_msg(String name);

  /// No description provided for @moment_share_to_apps.
  ///
  /// In zh_Hant, this message translates to:
  /// **'分享到其他應用程式'**
  String get moment_share_to_apps;

  /// No description provided for @moment_likes_label.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{count} 片葉子'**
  String moment_likes_label(String count);

  /// No description provided for @moment_external_share_content.
  ///
  /// In zh_Hant, this message translates to:
  /// **'【{appName}】快來看 {author} 的動態：{content}\n\n立即下載，開啟妳的專屬時光：{appLink}'**
  String moment_external_share_content(
      String appName, String author, String content, String appLink);

  /// No description provided for @moment_forward_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'轉發給正在聊天的角色'**
  String get moment_forward_title;

  /// No description provided for @moment_forward_empty_state.
  ///
  /// In zh_Hant, this message translates to:
  /// **'妳目前還沒有開始聊天的角色喔！\n先去大廳找找心儀的他吧'**
  String get moment_forward_empty_state;

  /// No description provided for @moment_forward_template.
  ///
  /// In zh_Hant, this message translates to:
  /// **'【轉發了一則動態】\n作者：{author}\n內容：{content}'**
  String moment_forward_template(String author, String content);

  /// No description provided for @moment_forward_success.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已悄悄分享給 {name} 囉！'**
  String moment_forward_success(String name);

  /// No description provided for @action_send.
  ///
  /// In zh_Hant, this message translates to:
  /// **'發送'**
  String get action_send;

  /// No description provided for @memo_delete_confirm.
  ///
  /// In zh_Hant, this message translates to:
  /// **'您確定要刪除這則備忘錄嗎？此操作無法復原。'**
  String get memo_delete_confirm;

  /// No description provided for @memo_add_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'新增備忘錄'**
  String get memo_add_title;

  /// No description provided for @memo_edit_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'編輯備忘錄'**
  String get memo_edit_title;

  /// No description provided for @memo_hint_text.
  ///
  /// In zh_Hant, this message translates to:
  /// **'想記下關於 {name} 的什麼呢？'**
  String memo_hint_text(String name);

  /// No description provided for @memo_label_reminder_date.
  ///
  /// In zh_Hant, this message translates to:
  /// **'提醒日期:'**
  String get memo_label_reminder_date;

  /// No description provided for @memo_action_save.
  ///
  /// In zh_Hant, this message translates to:
  /// **'儲存備忘'**
  String get memo_action_save;

  /// No description provided for @memo_error_empty_content.
  ///
  /// In zh_Hant, this message translates to:
  /// **'內容不能空白喔！'**
  String get memo_error_empty_content;

  /// No description provided for @memo_list_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'與 {name} 的備忘錄'**
  String memo_list_title(String name);

  /// No description provided for @memo_empty_state.
  ///
  /// In zh_Hant, this message translates to:
  /// **'還沒有任何備忘錄喔！\n點擊右上角新增一個吧！'**
  String get memo_empty_state;

  /// No description provided for @memo_reminder_date_display.
  ///
  /// In zh_Hant, this message translates to:
  /// **'提醒日：{date}'**
  String memo_reminder_date_display(String date);

  /// No description provided for @daily_gift_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'時光每日贈禮'**
  String get daily_gift_title;

  /// No description provided for @daily_login_welcome.
  ///
  /// In zh_Hant, this message translates to:
  /// **'歡迎回到《{appName}》！\n今日簽到可領取 {amount} 點花語點數。'**
  String daily_login_welcome(String appName, String amount);

  /// No description provided for @title_daily_check_in.
  ///
  /// In zh_Hant, this message translates to:
  /// **'每日簽到'**
  String get title_daily_check_in;

  /// No description provided for @success_claim_reward.
  ///
  /// In zh_Hant, this message translates to:
  /// **'成功領取 {amount} 點花語！'**
  String success_claim_reward(String amount);

  /// No description provided for @error_claim_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'領取失敗，請檢查網路後重試。'**
  String get error_claim_failed;

  /// No description provided for @action_claim_now.
  ///
  /// In zh_Hant, this message translates to:
  /// **'立即領取'**
  String get action_claim_now;

  /// No description provided for @common_or.
  ///
  /// In zh_Hant, this message translates to:
  /// **'或'**
  String get common_or;

  /// No description provided for @title_language_settings.
  ///
  /// In zh_Hant, this message translates to:
  /// **'語言設定'**
  String get title_language_settings;

  /// No description provided for @app_name.
  ///
  /// In zh_Hant, this message translates to:
  /// **'戀戀拾光'**
  String get app_name;

  /// No description provided for @login_slogan.
  ///
  /// In zh_Hant, this message translates to:
  /// **'開啟妳的專屬時光'**
  String get login_slogan;

  /// No description provided for @login_with_google.
  ///
  /// In zh_Hant, this message translates to:
  /// **'使用 Google 登入'**
  String get login_with_google;

  /// No description provided for @login_with_apple.
  ///
  /// In zh_Hant, this message translates to:
  /// **'透過 Apple 登入'**
  String get login_with_apple;

  /// No description provided for @login_with_facebook.
  ///
  /// In zh_Hant, this message translates to:
  /// **'使用 Facebook 登入'**
  String get login_with_facebook;

  /// No description provided for @login_with_email.
  ///
  /// In zh_Hant, this message translates to:
  /// **'使用戀戀帳號登入 (Email)'**
  String get login_with_email;

  /// No description provided for @title_contact_us_heading.
  ///
  /// In zh_Hant, this message translates to:
  /// **'我們非常重視您的建議！'**
  String get title_contact_us_heading;

  /// No description provided for @desc_contact_us_body.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請在這裡寫下您的想法，幫助我們把遊戲變得更好。'**
  String get desc_contact_us_body;

  /// No description provided for @error_feedback_empty.
  ///
  /// In zh_Hant, this message translates to:
  /// **'建議內容不能為空喔！'**
  String get error_feedback_empty;

  /// No description provided for @email_subject_feedback.
  ///
  /// In zh_Hant, this message translates to:
  /// **'戀戀拾光 - 玩家反饋建議'**
  String get email_subject_feedback;

  /// No description provided for @msg_email_app_not_found_copied.
  ///
  /// In zh_Hant, this message translates to:
  /// **'無法自動開啟郵件，已為您複製官方信箱！'**
  String get msg_email_app_not_found_copied;

  /// No description provided for @title_contact_us.
  ///
  /// In zh_Hant, this message translates to:
  /// **'聯絡我們'**
  String get title_contact_us;

  /// No description provided for @desc_contact_us.
  ///
  /// In zh_Hant, this message translates to:
  /// **'我們非常重視您的建議！\n請在這裡寫下您的想法，幫助我們把遊戲變得更好。'**
  String get desc_contact_us;

  /// No description provided for @hint_enter_feedback.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請在此輸入您的建議...'**
  String get hint_enter_feedback;

  /// No description provided for @action_send_via_email.
  ///
  /// In zh_Hant, this message translates to:
  /// **'透過 Email 傳送'**
  String get action_send_via_email;

  /// No description provided for @error_email_password_empty.
  ///
  /// In zh_Hant, this message translates to:
  /// **'信箱和密碼不能為空喔！'**
  String get error_email_password_empty;

  /// No description provided for @auth_error_default.
  ///
  /// In zh_Hant, this message translates to:
  /// **'發生錯誤，請稍後再試。'**
  String get auth_error_default;

  /// No description provided for @auth_error_user_not_found.
  ///
  /// In zh_Hant, this message translates to:
  /// **'找不到此信箱，請先註冊喔！'**
  String get auth_error_user_not_found;

  /// No description provided for @auth_error_wrong_password.
  ///
  /// In zh_Hant, this message translates to:
  /// **'密碼錯誤，請再試一次！'**
  String get auth_error_wrong_password;

  /// No description provided for @auth_error_email_in_use.
  ///
  /// In zh_Hant, this message translates to:
  /// **'這個信箱已經被註冊過囉！請直接登入。'**
  String get auth_error_email_in_use;

  /// No description provided for @auth_error_weak_password.
  ///
  /// In zh_Hant, this message translates to:
  /// **'密碼太弱了，請至少輸入 6 個字元！'**
  String get auth_error_weak_password;

  /// No description provided for @auth_error_invalid_email.
  ///
  /// In zh_Hant, this message translates to:
  /// **'信箱格式不正確！'**
  String get auth_error_invalid_email;

  /// No description provided for @title_welcome_back.
  ///
  /// In zh_Hant, this message translates to:
  /// **'歡迎回來'**
  String get title_welcome_back;

  /// No description provided for @title_register_account.
  ///
  /// In zh_Hant, this message translates to:
  /// **'註冊專屬帳號'**
  String get title_register_account;

  /// No description provided for @label_email.
  ///
  /// In zh_Hant, this message translates to:
  /// **'電子郵件'**
  String get label_email;

  /// No description provided for @label_password.
  ///
  /// In zh_Hant, this message translates to:
  /// **'密碼'**
  String get label_password;

  /// No description provided for @action_login.
  ///
  /// In zh_Hant, this message translates to:
  /// **'登入'**
  String get action_login;

  /// No description provided for @action_register.
  ///
  /// In zh_Hant, this message translates to:
  /// **'註冊'**
  String get action_register;

  /// No description provided for @prompt_no_account.
  ///
  /// In zh_Hant, this message translates to:
  /// **'還沒有帳號？點我註冊'**
  String get prompt_no_account;

  /// No description provided for @prompt_has_account.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已經有帳號了？點我登入'**
  String get prompt_has_account;

  /// No description provided for @error_nickname_empty.
  ///
  /// In zh_Hant, this message translates to:
  /// **'暱稱不能為空！'**
  String get error_nickname_empty;

  /// No description provided for @profile_saved_success.
  ///
  /// In zh_Hant, this message translates to:
  /// **'個人檔案儲存！'**
  String get profile_saved_success;

  /// No description provided for @error_id_empty.
  ///
  /// In zh_Hant, this message translates to:
  /// **'ID不能為空！'**
  String get error_id_empty;

  /// No description provided for @error_id_too_long.
  ///
  /// In zh_Hant, this message translates to:
  /// **'ID長度不能超過10個字元！'**
  String get error_id_too_long;

  /// No description provided for @error_id_already_used.
  ///
  /// In zh_Hant, this message translates to:
  /// **'此ID已被使用，請換一個！'**
  String get error_id_already_used;

  /// No description provided for @profile_save_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'儲存失敗: {error}'**
  String profile_save_failed(String error);

  /// No description provided for @draft_saved_success_msg.
  ///
  /// In zh_Hant, this message translates to:
  /// **'好的！先幫你保存在草稿裡，隨時可以回來編輯喔！'**
  String get draft_saved_success_msg;

  /// No description provided for @dialog_reminder_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'提醒'**
  String get dialog_reminder_title;

  /// No description provided for @warning_id_not_edited.
  ///
  /// In zh_Hant, this message translates to:
  /// **'專屬ID尚未編輯，您確定要現在儲存嗎？'**
  String get warning_id_not_edited;

  /// No description provided for @action_continue_editing.
  ///
  /// In zh_Hant, this message translates to:
  /// **'繼續編輯'**
  String get action_continue_editing;

  /// No description provided for @action_edit_later.
  ///
  /// In zh_Hant, this message translates to:
  /// **'之後再編輯'**
  String get action_edit_later;

  /// No description provided for @action_edit_later_short.
  ///
  /// In zh_Hant, this message translates to:
  /// **'稍後再編輯'**
  String get action_edit_later_short;

  /// No description provided for @action_cancel_changes.
  ///
  /// In zh_Hant, this message translates to:
  /// **'取消變更'**
  String get action_cancel_changes;

  /// No description provided for @error_birthdate_locked.
  ///
  /// In zh_Hant, this message translates to:
  /// **'出生日期已設定，不可更改！'**
  String get error_birthdate_locked;

  /// No description provided for @action_select_avatar.
  ///
  /// In zh_Hant, this message translates to:
  /// **'選擇頭像'**
  String get action_select_avatar;

  /// No description provided for @action_choose_from_gallery.
  ///
  /// In zh_Hant, this message translates to:
  /// **'從相冊選擇'**
  String get action_choose_from_gallery;

  /// No description provided for @title_adjust_avatar.
  ///
  /// In zh_Hant, this message translates to:
  /// **'調整您的時光頭像'**
  String get title_adjust_avatar;

  /// No description provided for @avatar_updated_success.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已為您換上頭像'**
  String get avatar_updated_success;

  /// No description provided for @title_create_profile.
  ///
  /// In zh_Hant, this message translates to:
  /// **'建立你的檔案'**
  String get title_create_profile;

  /// No description provided for @title_edit_profile.
  ///
  /// In zh_Hant, this message translates to:
  /// **'編輯個人檔案'**
  String get title_edit_profile;

  /// No description provided for @label_your_nickname.
  ///
  /// In zh_Hant, this message translates to:
  /// **'您的暱稱'**
  String get label_your_nickname;

  /// No description provided for @label_player_exclusive_id.
  ///
  /// In zh_Hant, this message translates to:
  /// **'玩家專屬 ID'**
  String get label_player_exclusive_id;

  /// No description provided for @msg_id_locked.
  ///
  /// In zh_Hant, this message translates to:
  /// **'ID 已鎖定，無法再次更改。'**
  String get msg_id_locked;

  /// No description provided for @msg_id_change_chance.
  ///
  /// In zh_Hant, this message translates to:
  /// **'您有一次免費更改 ID 的機會。'**
  String get msg_id_change_chance;

  /// No description provided for @action_select_birthdate.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請選擇出生日期'**
  String get action_select_birthdate;

  /// No description provided for @label_birthdate.
  ///
  /// In zh_Hant, this message translates to:
  /// **'出生日期: {date}'**
  String label_birthdate(String date);

  /// No description provided for @msg_birthdate_immutable.
  ///
  /// In zh_Hant, this message translates to:
  /// **'生日設定後不可更改'**
  String get msg_birthdate_immutable;

  /// No description provided for @action_start_journey.
  ///
  /// In zh_Hant, this message translates to:
  /// **'開啟時光旅程'**
  String get action_start_journey;

  /// No description provided for @action_add_image.
  ///
  /// In zh_Hant, this message translates to:
  /// **'新增圖片'**
  String get action_add_image;

  /// No description provided for @moment_like_self.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{nickname}覺得妳的動態很讚喔！'**
  String moment_like_self(String nickname);

  /// No description provided for @moment_like_other.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{nickname}覺得{authorName}很有魅力，點了個讚！'**
  String moment_like_other(String nickname, String authorName);

  /// No description provided for @task_social_tour_complete.
  ///
  /// In zh_Hant, this message translates to:
  /// **'達成社群巡禮任務！記得領取花花喔！'**
  String get task_social_tour_complete;

  /// No description provided for @wall_title_shiguang.
  ///
  /// In zh_Hant, this message translates to:
  /// **'拾光牆'**
  String get wall_title_shiguang;

  /// No description provided for @wall_tab_explore.
  ///
  /// In zh_Hant, this message translates to:
  /// **'探索'**
  String get wall_tab_explore;

  /// No description provided for @wall_tab_exclusive.
  ///
  /// In zh_Hant, this message translates to:
  /// **'專屬'**
  String get wall_tab_exclusive;

  /// No description provided for @more_options.
  ///
  /// In zh_Hant, this message translates to:
  /// **'更多選項'**
  String get more_options;

  /// No description provided for @delete_warning.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除後，貼文將無法找回'**
  String get delete_warning;

  /// No description provided for @delete_success.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除成功'**
  String get delete_success;

  /// No description provided for @notification_new_comment.
  ///
  /// In zh_Hant, this message translates to:
  /// **'新留言！'**
  String get notification_new_comment;

  /// No description provided for @notification_like_from_sender.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{senderName} 對妳的動態點了個讚！'**
  String notification_like_from_sender(String senderName);

  /// No description provided for @empty_public_moments_prompt.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前空空如也，\n快去發布第一篇公開動態吧！'**
  String get empty_public_moments_prompt;

  /// No description provided for @empty_private_moments_prompt.
  ///
  /// In zh_Hant, this message translates to:
  /// **'朋友圈還沒有留下的瞬間，\n快去與他創造回憶吧！'**
  String get empty_private_moments_prompt;

  /// No description provided for @profile_archived_or_deleted_message.
  ///
  /// In zh_Hant, this message translates to:
  /// **'這份靈魂檔案已被創作者封存、設為私人，或是已經消散在時空的洪流中...\n\n或許在某個平行宇宙，你們還有再次相遇的機會。'**
  String get profile_archived_or_deleted_message;

  /// No description provided for @leave_silently.
  ///
  /// In zh_Hant, this message translates to:
  /// **'默默離開'**
  String get leave_silently;

  /// No description provided for @character_post_schedule.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色發文排程'**
  String get character_post_schedule;

  /// No description provided for @creator_self.
  ///
  /// In zh_Hant, this message translates to:
  /// **'創作者本人'**
  String get creator_self;

  /// No description provided for @post_identity_prompt.
  ///
  /// In zh_Hant, this message translates to:
  /// **'今天要用誰的身分發文？'**
  String get post_identity_prompt;

  /// No description provided for @identity_creator.
  ///
  /// In zh_Hant, this message translates to:
  /// **'創作者身分'**
  String get identity_creator;

  /// No description provided for @identity_character.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色身分'**
  String get identity_character;

  /// No description provided for @decide_post_time_prompt.
  ///
  /// In zh_Hant, this message translates to:
  /// **'幫他們決定發文時間吧！'**
  String get decide_post_time_prompt;

  /// No description provided for @auto_post_schedule_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'開啟後，將會在指定時間自動發布日常動態\n( 建議設定非整點，看起來更像真人喔！)'**
  String get auto_post_schedule_hint;

  /// No description provided for @no_characters_created_yet.
  ///
  /// In zh_Hant, this message translates to:
  /// **'妳還沒有創建任何角色喔！'**
  String get no_characters_created_yet;

  /// No description provided for @time_hour.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{hour} 點'**
  String time_hour(String hour);

  /// No description provided for @time_minute.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{minute} 分'**
  String time_minute(String minute);

  /// No description provided for @empty_public_moments_short.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前還沒有公開動態'**
  String get empty_public_moments_short;

  /// No description provided for @empty_private_moments_short.
  ///
  /// In zh_Hant, this message translates to:
  /// **'朋友圈還靜悄悄的'**
  String get empty_private_moments_short;

  /// No description provided for @my_created_characters.
  ///
  /// In zh_Hant, this message translates to:
  /// **'我創建的角色'**
  String get my_created_characters;

  /// No description provided for @no_characters_yet.
  ///
  /// In zh_Hant, this message translates to:
  /// **'尚未創建角色'**
  String get no_characters_yet;

  /// No description provided for @play_count_display.
  ///
  /// In zh_Hant, this message translates to:
  /// **'遊玩次數: {count}'**
  String play_count_display(int count);

  /// No description provided for @care_calendar_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{characterName} 的關心日曆'**
  String care_calendar_title(String characterName);

  /// No description provided for @care_calendar_greeting.
  ///
  /// In zh_Hant, this message translates to:
  /// **'今天的心情如何？'**
  String get care_calendar_greeting;

  /// No description provided for @care_calendar_save_btn.
  ///
  /// In zh_Hant, this message translates to:
  /// **'儲存紀錄，讓他照顧妳'**
  String get care_calendar_save_btn;

  /// No description provided for @care_calendar_delete_confirm.
  ///
  /// In zh_Hant, this message translates to:
  /// **'要刪除這筆紀錄嗎？'**
  String get care_calendar_delete_confirm;

  /// No description provided for @care_calendar_save_success.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{characterName}：「我都記下來了，這幾天辛苦妳了，我會一直在妳身邊的。」'**
  String care_calendar_save_success(String characterName);

  /// No description provided for @daily_gift_success.
  ///
  /// In zh_Hant, this message translates to:
  /// **'成功領取每日贈禮！'**
  String get daily_gift_success;

  /// No description provided for @check_in_fail_network.
  ///
  /// In zh_Hant, this message translates to:
  /// **'簽到失敗，請檢查網路連線'**
  String get check_in_fail_network;

  /// No description provided for @task_completed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'完成任務：{taskName}'**
  String task_completed(String taskName);

  /// No description provided for @task_reward_claimed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'成功領取「{taskName}」的 {rewardAmount} 點花花！'**
  String task_reward_claimed(String taskName, String rewardAmount);

  /// No description provided for @claim_failed_error.
  ///
  /// In zh_Hant, this message translates to:
  /// **'領取失敗: {e}'**
  String claim_failed_error(String e);

  /// No description provided for @tab_heartbeat_diary.
  ///
  /// In zh_Hant, this message translates to:
  /// **'心動日記'**
  String get tab_heartbeat_diary;

  /// No description provided for @tab_daily_chit_chat.
  ///
  /// In zh_Hant, this message translates to:
  /// **'閒話家常'**
  String get tab_daily_chit_chat;

  /// No description provided for @task_desc_chat_3_times.
  ///
  /// In zh_Hant, this message translates to:
  /// **'與角色進行 3 次日常模式聊天'**
  String get task_desc_chat_3_times;

  /// No description provided for @tab_story_progression.
  ///
  /// In zh_Hant, this message translates to:
  /// **'劇情推進'**
  String get tab_story_progression;

  /// No description provided for @task_desc_story_1_time.
  ///
  /// In zh_Hant, this message translates to:
  /// **'完成 1 次劇情模式互動'**
  String get task_desc_story_1_time;

  /// No description provided for @tab_social_tour.
  ///
  /// In zh_Hant, this message translates to:
  /// **'社群巡禮'**
  String get tab_social_tour;

  /// No description provided for @task_like_three_moments.
  ///
  /// In zh_Hant, this message translates to:
  /// **'讚三則瞬間動態葉子'**
  String get task_like_three_moments;

  /// No description provided for @btn_claimed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已領取'**
  String get btn_claimed;

  /// No description provided for @btn_claim.
  ///
  /// In zh_Hant, this message translates to:
  /// **'領取'**
  String get btn_claim;

  /// No description provided for @btn_incomplete.
  ///
  /// In zh_Hant, this message translates to:
  /// **'未完成'**
  String get btn_incomplete;

  /// No description provided for @network_unstable_retry.
  ///
  /// In zh_Hant, this message translates to:
  /// **'網路連線不穩，請稍後再試'**
  String get network_unstable_retry;

  /// No description provided for @title_time_travel.
  ///
  /// In zh_Hant, this message translates to:
  /// **'時光旅行'**
  String get title_time_travel;

  /// No description provided for @select_chat_mode.
  ///
  /// In zh_Hant, this message translates to:
  /// **'選擇聊天模式'**
  String get select_chat_mode;

  /// No description provided for @mode_chat.
  ///
  /// In zh_Hant, this message translates to:
  /// **'聊天'**
  String get mode_chat;

  /// No description provided for @mode_daily_desc.
  ///
  /// In zh_Hant, this message translates to:
  /// **'輕鬆閒聊，維持羈絆'**
  String get mode_daily_desc;

  /// No description provided for @mode_story_desc.
  ///
  /// In zh_Hant, this message translates to:
  /// **'深入故事，體驗沉浸感'**
  String get mode_story_desc;

  /// No description provided for @greeting_hello.
  ///
  /// In zh_Hant, this message translates to:
  /// **'你好！'**
  String get greeting_hello;

  /// No description provided for @greeting_default_daily.
  ///
  /// In zh_Hant, this message translates to:
  /// **'找我有事嗎？'**
  String get greeting_default_daily;

  /// No description provided for @title_personal_homepage.
  ///
  /// In zh_Hant, this message translates to:
  /// **'個人主頁'**
  String get title_personal_homepage;

  /// No description provided for @title_time_letters.
  ///
  /// In zh_Hant, this message translates to:
  /// **'時光信件'**
  String get title_time_letters;

  /// No description provided for @status_signed_in_today.
  ///
  /// In zh_Hant, this message translates to:
  /// **'今日已簽到'**
  String get status_signed_in_today;

  /// No description provided for @status_signing_in.
  ///
  /// In zh_Hant, this message translates to:
  /// **'簽到中...'**
  String get status_signing_in;

  /// No description provided for @status_daily_sign_in.
  ///
  /// In zh_Hant, this message translates to:
  /// **'每日簽到 (+10 花花)'**
  String get status_daily_sign_in;

  /// No description provided for @toast_id_copied.
  ///
  /// In zh_Hant, this message translates to:
  /// **'ID 已複製！'**
  String get toast_id_copied;

  /// No description provided for @hint_click_avatar_to_edit.
  ///
  /// In zh_Hant, this message translates to:
  /// **'點擊頭像進行個人檔案編輯'**
  String get hint_click_avatar_to_edit;

  /// No description provided for @title_my_friends.
  ///
  /// In zh_Hant, this message translates to:
  /// **'我的好友'**
  String get title_my_friends;

  /// No description provided for @action_show_all.
  ///
  /// In zh_Hant, this message translates to:
  /// **'顯示全部'**
  String get action_show_all;

  /// No description provided for @empty_no_characters_created.
  ///
  /// In zh_Hant, this message translates to:
  /// **'您尚未創建任何角色。'**
  String get empty_no_characters_created;

  /// 通用關閉按鈕文字
  ///
  /// In zh_Hant, this message translates to:
  /// **'關閉'**
  String get common_close;

  /// No description provided for @search_companion_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'搜尋拾光伴侶'**
  String get search_companion_title;

  /// No description provided for @search_name_placeholder.
  ///
  /// In zh_Hant, this message translates to:
  /// **'輸入他的名字...'**
  String get search_name_placeholder;

  /// No description provided for @search_no_match_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'找不到角色，試試其他名字？'**
  String get search_no_match_hint;

  /// No description provided for @character_info_full.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{age}歲 | {occupation}'**
  String character_info_full(String age, String occupation);

  /// No description provided for @character_info_age_only.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{age}歲'**
  String character_info_age_only(String age);

  /// No description provided for @empty_state_warmth.
  ///
  /// In zh_Hant, this message translates to:
  /// **'這裡還留存著時空的餘溫...'**
  String get empty_state_warmth;

  /// No description provided for @error_login_required_add_friend.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請先登入才能添加好友！'**
  String get error_login_required_add_friend;

  /// No description provided for @dialog_title_remove_friend.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確認移除好友'**
  String get dialog_title_remove_friend;

  /// No description provided for @dialog_msg_remove_friend.
  ///
  /// In zh_Hant, this message translates to:
  /// **'您確定要將 {characterName} 從好友列表中移除嗎？'**
  String dialog_msg_remove_friend(String characterName);

  /// No description provided for @action_remove.
  ///
  /// In zh_Hant, this message translates to:
  /// **'移除'**
  String get action_remove;

  /// No description provided for @snackbar_friend_removed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已將 {characterName} 移除好友'**
  String snackbar_friend_removed(String characterName);

  /// No description provided for @action_remove_friend.
  ///
  /// In zh_Hant, this message translates to:
  /// **'移除好友'**
  String get action_remove_friend;

  /// No description provided for @dialog_title_block.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確認封鎖'**
  String get dialog_title_block;

  /// No description provided for @dialog_msg_block.
  ///
  /// In zh_Hant, this message translates to:
  /// **'封鎖後，您將不會再看到 {characterName} 的任何資訊。確定要封鎖嗎？'**
  String dialog_msg_block(String characterName);

  /// No description provided for @snackbar_blocked.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已封鎖 {characterName}'**
  String snackbar_blocked(String characterName);

  /// No description provided for @action_block_character.
  ///
  /// In zh_Hant, this message translates to:
  /// **'封鎖此角色'**
  String get action_block_character;

  /// No description provided for @dialog_title_report.
  ///
  /// In zh_Hant, this message translates to:
  /// **'檢舉 {characterName}'**
  String dialog_title_report(String characterName);

  /// No description provided for @input_hint_report_reason.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請輸入檢舉原因...'**
  String get input_hint_report_reason;

  /// No description provided for @action_submit.
  ///
  /// In zh_Hant, this message translates to:
  /// **'提交'**
  String get action_submit;

  /// No description provided for @snackbar_report_success.
  ///
  /// In zh_Hant, this message translates to:
  /// **'感謝您的回報，我們將會盡快審核。'**
  String get snackbar_report_success;

  /// No description provided for @snackbar_report_fail.
  ///
  /// In zh_Hant, this message translates to:
  /// **'提交失敗，請稍後再試'**
  String get snackbar_report_fail;

  /// No description provided for @action_report_character.
  ///
  /// In zh_Hant, this message translates to:
  /// **'檢舉此角色'**
  String get action_report_character;

  /// No description provided for @title_meet_him.
  ///
  /// In zh_Hant, this message translates to:
  /// **'遇見心儀的他'**
  String get title_meet_him;

  /// No description provided for @text_character_count.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色數量: {count}'**
  String text_character_count(int count);

  /// No description provided for @msg_no_more_encounters_today.
  ///
  /// In zh_Hant, this message translates to:
  /// **'今天的邂逅就到這裡囉！'**
  String get msg_no_more_encounters_today;

  /// No description provided for @msg_check_new_encounters.
  ///
  /// In zh_Hant, this message translates to:
  /// **'再來看看有沒有新的相遇吧！'**
  String get msg_check_new_encounters;

  /// No description provided for @action_refresh.
  ///
  /// In zh_Hant, this message translates to:
  /// **'重新整理'**
  String get action_refresh;

  /// No description provided for @tab_friends.
  ///
  /// In zh_Hant, this message translates to:
  /// **'好友'**
  String get tab_friends;

  /// No description provided for @msg_mysterious_profile.
  ///
  /// In zh_Hant, this message translates to:
  /// **'這個人很神秘，什麼都沒留下...'**
  String get msg_mysterious_profile;

  /// No description provided for @text_age_and_identities.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{age}歲 | {identities}'**
  String text_age_and_identities(String age, String identities);

  /// No description provided for @snackbar_operation_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'操作失敗，請稍後再試'**
  String get snackbar_operation_failed;

  /// No description provided for @action_view_translation.
  ///
  /// In zh_Hant, this message translates to:
  /// **'查看翻譯'**
  String get action_view_translation;

  /// No description provided for @label_translation_result.
  ///
  /// In zh_Hant, this message translates to:
  /// **'翻譯結果:'**
  String get label_translation_result;

  /// No description provided for @errorWebPageUnavailable.
  ///
  /// In zh_Hant, this message translates to:
  /// **'暫時無法開啟網頁，請稍後再試'**
  String get errorWebPageUnavailable;

  /// No description provided for @resetAppearanceTitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'要重置外觀嗎？'**
  String get resetAppearanceTitle;

  /// No description provided for @resetAppearanceWarning.
  ///
  /// In zh_Hant, this message translates to:
  /// **'這將會移除您精心挑選的背景圖與顏色喔！'**
  String get resetAppearanceWarning;

  /// No description provided for @appearanceRestored.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已恢復預設外觀'**
  String get appearanceRestored;

  /// No description provided for @confirmReset.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確定重置'**
  String get confirmReset;

  /// No description provided for @resetToDefaultAppearance.
  ///
  /// In zh_Hant, this message translates to:
  /// **'恢復預設外觀'**
  String get resetToDefaultAppearance;

  /// No description provided for @clearCustomSettings.
  ///
  /// In zh_Hant, this message translates to:
  /// **'清除所有自定義顏色與背景圖'**
  String get clearCustomSettings;

  /// No description provided for @contactUs.
  ///
  /// In zh_Hant, this message translates to:
  /// **'聯絡我們'**
  String get contactUs;

  /// No description provided for @contactDescription.
  ///
  /// In zh_Hant, this message translates to:
  /// **'有任何心裡話或 Bug 都能告訴我們'**
  String get contactDescription;

  /// No description provided for @vibrationHapticTitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'心動震動感應'**
  String get vibrationHapticTitle;

  /// No description provided for @vibrationHapticDescription.
  ///
  /// In zh_Hant, this message translates to:
  /// **'好感度大幅變動時觸發手機震動'**
  String get vibrationHapticDescription;

  /// No description provided for @splash_loading_universe.
  ///
  /// In zh_Hant, this message translates to:
  /// **'正在喚醒《戀戀拾光》的宇宙...'**
  String get splash_loading_universe;

  /// No description provided for @shop_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'花花小舖'**
  String get shop_title;

  /// No description provided for @shop_current_points_label.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前持有的花花點數'**
  String get shop_current_points_label;

  /// No description provided for @shop_tab_top_up.
  ///
  /// In zh_Hant, this message translates to:
  /// **'點數儲值'**
  String get shop_tab_top_up;

  /// No description provided for @shop_tab_history.
  ///
  /// In zh_Hant, this message translates to:
  /// **'收支明細'**
  String get shop_tab_history;

  /// No description provided for @shop_empty_history.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前還沒有花花紀錄喔！'**
  String get shop_empty_history;

  /// No description provided for @shop_unknown_item.
  ///
  /// In zh_Hant, this message translates to:
  /// **'未知項目'**
  String get shop_unknown_item;

  /// No description provided for @shop_first_purchase_bonus.
  ///
  /// In zh_Hant, this message translates to:
  /// **'首購雙倍！'**
  String get shop_first_purchase_bonus;

  /// No description provided for @story_summary_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'我們的故事'**
  String get story_summary_title;

  /// No description provided for @story_summary_empty_content.
  ///
  /// In zh_Hant, this message translates to:
  /// **'摘要內容為空。'**
  String get story_summary_empty_content;

  /// No description provided for @story_summary_deleted_toast.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已移除這段回憶'**
  String get story_summary_deleted_toast;

  /// No description provided for @story_summary_empty_list.
  ///
  /// In zh_Hant, this message translates to:
  /// **'你們的故事還沒有開始...\n多聊聊天，讓 {name} \n為你們寫下第一篇回憶吧！'**
  String story_summary_empty_list(String name);

  /// No description provided for @gallery_photo_edit_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'編輯照片設定'**
  String get gallery_photo_edit_title;

  /// No description provided for @gallery_photo_edit_desc.
  ///
  /// In zh_Hant, this message translates to:
  /// **'照片名稱/描述'**
  String get gallery_photo_edit_desc;

  /// No description provided for @gallery_photo_edit_req.
  ///
  /// In zh_Hant, this message translates to:
  /// **'解鎖好感度 (設為 0 會變成大頭貼)'**
  String get gallery_photo_edit_req;

  /// No description provided for @reset_to_default.
  ///
  /// In zh_Hant, this message translates to:
  /// **'恢復預設'**
  String get reset_to_default;

  /// No description provided for @reset_bg_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'恢復預設背景'**
  String get reset_bg_title;

  /// No description provided for @reset_bg_content.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確定要取消專屬照片，恢復成預設的主題背景嗎？'**
  String get reset_bg_content;

  /// No description provided for @reset_bg_success.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已恢復為預設背景'**
  String get reset_bg_success;

  /// No description provided for @confirm_reset.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確定恢復'**
  String get confirm_reset;

  /// No description provided for @selectedMessagesCount.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已選擇 {count} 則'**
  String selectedMessagesCount(int count);

  /// No description provided for @screenshotShare.
  ///
  /// In zh_Hant, this message translates to:
  /// **'截圖分享'**
  String get screenshotShare;

  /// No description provided for @exclusiveMomentsWith.
  ///
  /// In zh_Hant, this message translates to:
  /// **'與 {name} 的專屬拾光'**
  String exclusiveMomentsWith(String name);

  /// No description provided for @downloadToUnlock.
  ///
  /// In zh_Hant, this message translates to:
  /// **'下載《戀戀拾光》，解鎖專屬浪漫'**
  String get downloadToUnlock;

  /// No description provided for @exclusiveMomentsGenerated.
  ///
  /// In zh_Hant, this message translates to:
  /// **'專屬拾光已生成'**
  String get exclusiveMomentsGenerated;

  /// No description provided for @selectAgain.
  ///
  /// In zh_Hant, this message translates to:
  /// **'再選一次'**
  String get selectAgain;

  /// No description provided for @downloadAndShare.
  ///
  /// In zh_Hant, this message translates to:
  /// **'下載並分享'**
  String get downloadAndShare;

  /// No description provided for @inviteToMeet.
  ///
  /// In zh_Hant, this message translates to:
  /// **'快來《戀戀拾光》遇見妳的 {name}！'**
  String inviteToMeet(String name);

  /// No description provided for @shop_log_monthly_card.
  ///
  /// In zh_Hant, this message translates to:
  /// **'啟動：星光契約 (月卡立即贈點)'**
  String get shop_log_monthly_card;

  /// No description provided for @shop_log_top_up_double.
  ///
  /// In zh_Hant, this message translates to:
  /// **'儲值：{points} 點（含首購加贈100%）'**
  String shop_log_top_up_double(int points);

  /// No description provided for @shop_log_top_up_normal.
  ///
  /// In zh_Hant, this message translates to:
  /// **'儲值：{points} 點'**
  String shop_log_top_up_normal(int points);

  /// No description provided for @shop_purchase_success_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'購買成功！'**
  String get shop_purchase_success_title;

  /// No description provided for @shop_purchase_success_body.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已為您加上 {points} 點花花。'**
  String shop_purchase_success_body(int points);

  /// No description provided for @shop_purchase_success_double_bonus.
  ///
  /// In zh_Hant, this message translates to:
  /// **'恭喜觸發首購雙倍獎勵！'**
  String get shop_purchase_success_double_bonus;

  /// No description provided for @shop_purchase_awesome.
  ///
  /// In zh_Hant, this message translates to:
  /// **'太棒了'**
  String get shop_purchase_awesome;

  /// No description provided for @shop_purchase_failed_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'購買取消或失敗'**
  String get shop_purchase_failed_title;

  /// No description provided for @shop_purchase_failed_body.
  ///
  /// In zh_Hant, this message translates to:
  /// **'尚未扣款。\n\n(錯誤碼: {errorCode})'**
  String shop_purchase_failed_body(String errorCode);

  /// No description provided for @shop_monthly_card_name.
  ///
  /// In zh_Hant, this message translates to:
  /// **'【戀戀拾光．星之契約】'**
  String get shop_monthly_card_name;

  /// No description provided for @shop_monthly_card_status_active.
  ///
  /// In zh_Hant, this message translates to:
  /// **'契約生效中：剩餘 {days} 天'**
  String shop_monthly_card_status_active(int days);

  /// No description provided for @shop_monthly_card_status_inactive.
  ///
  /// In zh_Hant, this message translates to:
  /// **'立即開啟 30 天星光加成獎勵'**
  String get shop_monthly_card_status_inactive;

  /// No description provided for @shop_monthly_card_limit_reached.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已達上限'**
  String get shop_monthly_card_limit_reached;

  /// No description provided for @shop_monthly_card_promo_desc.
  ///
  /// In zh_Hant, this message translates to:
  /// **'立即得 250 花花，每日領 10 花花'**
  String get shop_monthly_card_promo_desc;

  /// No description provided for @task_monthly_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'星之契約．每日特權'**
  String get task_monthly_title;

  /// No description provided for @task_monthly_locked.
  ///
  /// In zh_Hant, this message translates to:
  /// **'未解鎖'**
  String get task_monthly_locked;

  /// No description provided for @task_monthly_subtitle_active.
  ///
  /// In zh_Hant, this message translates to:
  /// **'月卡專屬福利發放'**
  String get task_monthly_subtitle_active;

  /// No description provided for @task_monthly_subtitle_inactive.
  ///
  /// In zh_Hant, this message translates to:
  /// **'解鎖【星之契約】月卡開啟此任務 '**
  String get task_monthly_subtitle_inactive;

  /// No description provided for @task_monthly_log_name.
  ///
  /// In zh_Hant, this message translates to:
  /// **'月卡每日特權'**
  String get task_monthly_log_name;

  /// No description provided for @profile_id_locked.
  ///
  /// In zh_Hant, this message translates to:
  /// **'專屬 ID 已鎖定'**
  String get profile_id_locked;

  /// No description provided for @profile_copy_id.
  ///
  /// In zh_Hant, this message translates to:
  /// **'點擊複製 ID'**
  String get profile_copy_id;

  /// No description provided for @referral_log_newbie_reward.
  ///
  /// In zh_Hant, this message translates to:
  /// **'星之邀約：新手報到獎勵'**
  String get referral_log_newbie_reward;

  /// No description provided for @referral_log_inviter_reward.
  ///
  /// In zh_Hant, this message translates to:
  /// **'星之邀約：好友達標回饋'**
  String get referral_log_inviter_reward;

  /// No description provided for @referral_success_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'星之邀約解鎖！'**
  String get referral_success_title;

  /// No description provided for @referral_success_content.
  ///
  /// In zh_Hant, this message translates to:
  /// **'恭喜您已成功與角色深度交流滿 15 句！\n\n「新手報到獎勵 50 點」已送達您的賬戶，您的好友也同步獲得了 50 點回饋！'**
  String get referral_success_content;

  /// No description provided for @profile_referral_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'星之邀約'**
  String get profile_referral_title;

  /// No description provided for @profile_referral_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'輸入好友邀請碼'**
  String get profile_referral_hint;

  /// No description provided for @profile_referral_bind_btn.
  ///
  /// In zh_Hant, this message translates to:
  /// **'綁定'**
  String get profile_referral_bind_btn;

  /// No description provided for @profile_referral_pending.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已接受玩家 {id} 的邀請\n快去和角色聊滿 15 句解鎖 50 點花花！'**
  String profile_referral_pending(Object id);

  /// No description provided for @profile_referral_err_self.
  ///
  /// In zh_Hant, this message translates to:
  /// **'不能輸入自己的邀請碼喔！'**
  String get profile_referral_err_self;

  /// No description provided for @profile_referral_err_duplicate.
  ///
  /// In zh_Hant, this message translates to:
  /// **'您已經綁定過邀請碼囉！'**
  String get profile_referral_err_duplicate;

  /// No description provided for @profile_referral_err_not_found.
  ///
  /// In zh_Hant, this message translates to:
  /// **'找不到這位玩家，請確認邀請碼！'**
  String get profile_referral_err_not_found;

  /// No description provided for @profile_referral_success.
  ///
  /// In zh_Hant, this message translates to:
  /// **'綁定成功！快去和角色聊天吧！'**
  String get profile_referral_success;

  /// No description provided for @profile_referral_err_expired.
  ///
  /// In zh_Hant, this message translates to:
  /// **'抱歉，新手邀請碼必須在註冊 3 天內綁定喔！'**
  String get profile_referral_err_expired;

  /// No description provided for @profile_share_message.
  ///
  /// In zh_Hant, this message translates to:
  /// **'我在《戀戀拾光》與{character}展開了心動旅程！快下載 App 並在個人主頁填寫我的星之邀約碼：【{code}】，我們雙方都能免費獲得 50 點花花喔！\n\n下載連結：\nhttps://lianlianshiguang.web.app/download/'**
  String profile_share_message(String character, String code);

  /// No description provided for @chat_levelup_share_btn.
  ///
  /// In zh_Hant, this message translates to:
  /// **'向好友炫耀這份心動'**
  String get chat_levelup_share_btn;

  /// No description provided for @profile_my_invite_code_with_char.
  ///
  /// In zh_Hant, this message translates to:
  /// **'我的專屬邀請碼 (當前本命：{character})'**
  String profile_my_invite_code_with_char(String character);

  /// No description provided for @profile_send_invite_btn.
  ///
  /// In zh_Hant, this message translates to:
  /// **'發送星之邀約給好友'**
  String get profile_send_invite_btn;

  /// No description provided for @profile_fallback_character.
  ///
  /// In zh_Hant, this message translates to:
  /// **'心動角色'**
  String get profile_fallback_character;

  /// No description provided for @profile_copy_success.
  ///
  /// In zh_Hant, this message translates to:
  /// **'邀請碼已複製到剪貼簿！'**
  String get profile_copy_success;

  /// No description provided for @profile_referral_rule_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'星之契約規則'**
  String get profile_referral_rule_title;

  /// No description provided for @profile_referral_rule_receiver.
  ///
  /// In zh_Hant, this message translates to:
  /// **'締結契約後，只要與任意心動角色聊天滿 15 句，你與邀請人就能同時獲得 50 朵花花獎勵喔！\n\n注意：請在註冊帳號後的 3 天內輸入邀請碼才有效。'**
  String get profile_referral_rule_receiver;

  /// No description provided for @profile_referral_rule_inviter.
  ///
  /// In zh_Hant, this message translates to:
  /// **'邀請新朋友下載並輸入你的邀約碼，當對方在註冊 3 天內完成綁定，並與任意角色聊天滿 15 句，你們雙方就能同時獲得 50 點花花獎勵喔！'**
  String get profile_referral_rule_inviter;

  /// 找不到使用者時的錯誤提示
  ///
  /// In zh_Hant, this message translates to:
  /// **'找不到使用者，請重新登入'**
  String get error_user_not_found;

  /// ID 重複時的錯誤提示 (長版)
  ///
  /// In zh_Hant, this message translates to:
  /// **'此 ID 已被使用，請換一個！'**
  String get error_id_taken;

  /// ID 重複時的錯誤提示 (短版)
  ///
  /// In zh_Hant, this message translates to:
  /// **'此 ID 已被使用！'**
  String get error_id_taken_short;

  /// 商店載入中或商品為空時的提示
  ///
  /// In zh_Hant, this message translates to:
  /// **'商店正在補貨...'**
  String get shop_restocking;

  /// 商店預覽模式的警告標語
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前為商店預覽模式'**
  String get shop_preview_mode;

  /// No description provided for @friendlyReminderTitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'溫馨提示'**
  String get friendlyReminderTitle;

  /// No description provided for @editProfileHint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'好的！如果要編輯身分，請點擊左下角雲朵裡面的「拾光檔案」做填寫喔！'**
  String get editProfileHint;

  /// No description provided for @starlightContractTitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'星光契約啟動'**
  String get starlightContractTitle;

  /// No description provided for @dailyLimitReachedPrefix.
  ///
  /// In zh_Hant, this message translates to:
  /// **'今日的額度已經用完囉！\n\n'**
  String get dailyLimitReachedPrefix;

  /// No description provided for @monthlyPassExhausted.
  ///
  /// In zh_Hant, this message translates to:
  /// **'您的月卡額度已用盡。'**
  String get monthlyPassExhausted;

  /// No description provided for @subscribeMonthlyPassPrompt.
  ///
  /// In zh_Hant, this message translates to:
  /// **'開通【戀戀月卡】，每日享有 20 次重新生成機會，讓他每一次的回覆都更貼近您的心意。'**
  String get subscribeMonthlyPassPrompt;

  /// No description provided for @goToSubscribeButton.
  ///
  /// In zh_Hant, this message translates to:
  /// **'前往開通'**
  String get goToSubscribeButton;

  /// No description provided for @profileUpdatedSuccess.
  ///
  /// In zh_Hant, this message translates to:
  /// **'拾光檔案已更新！'**
  String get profileUpdatedSuccess;

  /// No description provided for @continueChatTitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'繼續對話'**
  String get continueChatTitle;

  /// No description provided for @continueChatCostWarning.
  ///
  /// In zh_Hant, this message translates to:
  /// **'讓他說下去，將會消耗 {cost} 朵花花\n確定要繼續嗎？'**
  String continueChatCostWarning(int cost);

  /// No description provided for @dontShowAgainToday.
  ///
  /// In zh_Hant, this message translates to:
  /// **'今日不再提示'**
  String get dontShowAgainToday;

  /// No description provided for @confirmContinue.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確定繼續'**
  String get confirmContinue;

  /// No description provided for @hiddenPromptContinue.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請繼續'**
  String get hiddenPromptContinue;

  /// No description provided for @confirmDeleteMessagesTitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確定刪除這 {count} 則對話？'**
  String confirmDeleteMessagesTitle(int count);

  /// No description provided for @regenerateButtonLabel.
  ///
  /// In zh_Hant, this message translates to:
  /// **'重新生成 ({current}/{max})'**
  String regenerateButtonLabel(int current, int max);

  /// No description provided for @systemPreparingWait.
  ///
  /// In zh_Hant, this message translates to:
  /// **'系統還在準備中，請稍候...'**
  String get systemPreparingWait;

  /// No description provided for @noMessagesToRegenerate.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前沒有可以重新生成的對話喔！'**
  String get noMessagesToRegenerate;

  /// No description provided for @continueButton.
  ///
  /// In zh_Hant, this message translates to:
  /// **'繼續'**
  String get continueButton;

  /// No description provided for @creatorExclusive.
  ///
  /// In zh_Hant, this message translates to:
  /// **'創作者專屬'**
  String get creatorExclusive;

  /// No description provided for @ageAndOccupation.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{age}歲 | {occupation}'**
  String ageAndOccupation(String age, String occupation);

  /// No description provided for @likesLabel.
  ///
  /// In zh_Hant, this message translates to:
  /// **'喜歡'**
  String get likesLabel;

  /// No description provided for @dislikesLabel.
  ///
  /// In zh_Hant, this message translates to:
  /// **'不喜歡'**
  String get dislikesLabel;

  /// No description provided for @birthdayLabel.
  ///
  /// In zh_Hant, this message translates to:
  /// **'生日: {birthday}'**
  String birthdayLabel(String birthday);

  /// No description provided for @heightLabel.
  ///
  /// In zh_Hant, this message translates to:
  /// **'身高: {height} cm'**
  String heightLabel(String height);

  /// No description provided for @backgroundStoryLabel.
  ///
  /// In zh_Hant, this message translates to:
  /// **'背景故事'**
  String get backgroundStoryLabel;

  /// No description provided for @noneLabel.
  ///
  /// In zh_Hant, this message translates to:
  /// **'無'**
  String get noneLabel;

  /// No description provided for @flowerPointsCount.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{points} 點花花'**
  String flowerPointsCount(String points);

  /// No description provided for @passGuideTitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'為什麼需要月卡？'**
  String get passGuideTitle;

  /// No description provided for @passGuideRegenerateTitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'為什麼需要「重新生成」？'**
  String get passGuideRegenerateTitle;

  /// No description provided for @passGuideRegenerateContent.
  ///
  /// In zh_Hant, this message translates to:
  /// **'AI 有時候會像個笨蛋木頭，不解風情。遇到不滿意的回覆時，只要按下重新生成，就像時光倒流！妳可以讓他重新思考，直到他說出讓妳心跳加速的那句完美台詞。'**
  String get passGuideRegenerateContent;

  /// No description provided for @passGuideAffectionTitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'好感度加速有什麼用？'**
  String get passGuideAffectionTitle;

  /// No description provided for @passGuideAffectionContent.
  ///
  /// In zh_Hant, this message translates to:
  /// **'在遊戲中，好感度是解鎖角色「深層秘密」與「親密私照」的唯一鑰匙。20% 的加成讓妳比別人更快走進他的內心深處。'**
  String get passGuideAffectionContent;

  /// No description provided for @passGuideUnlockButton.
  ///
  /// In zh_Hant, this message translates to:
  /// **'關閉'**
  String get passGuideUnlockButton;

  /// No description provided for @pleaseWait.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請稍候'**
  String get pleaseWait;

  /// No description provided for @createNewProfileTitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'建立新拾光檔案'**
  String get createNewProfileTitle;

  /// No description provided for @editProfileTitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'編輯拾光檔案'**
  String get editProfileTitle;

  /// No description provided for @profileEditDescription.
  ///
  /// In zh_Hant, this message translates to:
  /// **'建立不同的人設，在平行的時空裡讓他認識不一樣的妳！'**
  String get profileEditDescription;

  /// No description provided for @profileNameLabel.
  ///
  /// In zh_Hant, this message translates to:
  /// **'檔案名稱 (僅自己可見)'**
  String get profileNameLabel;

  /// No description provided for @profileNameHint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'例如: 校園學妹設定、霸道女總裁'**
  String get profileNameHint;

  /// No description provided for @profileNicknameLabel.
  ///
  /// In zh_Hant, this message translates to:
  /// **'姓名 / 稱呼'**
  String get profileNicknameLabel;

  /// No description provided for @profileNicknameHint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'例如: 小櫻、李總'**
  String get profileNicknameHint;

  /// No description provided for @profileHeightLabel.
  ///
  /// In zh_Hant, this message translates to:
  /// **'身高'**
  String get profileHeightLabel;

  /// No description provided for @profileHeightHint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'例如: 160cm'**
  String get profileHeightHint;

  /// No description provided for @profileAppearanceLabel.
  ///
  /// In zh_Hant, this message translates to:
  /// **'外貌'**
  String get profileAppearanceLabel;

  /// No description provided for @profileAppearanceHint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'例如: 黑色長髮、喜歡穿洋裝'**
  String get profileAppearanceHint;

  /// No description provided for @profileOccupationLabel.
  ///
  /// In zh_Hant, this message translates to:
  /// **'職業'**
  String get profileOccupationLabel;

  /// No description provided for @profileOccupationHint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'例如: 自由畫家'**
  String get profileOccupationHint;

  /// No description provided for @profileIntroLabel.
  ///
  /// In zh_Hant, this message translates to:
  /// **'個性與自我介紹'**
  String get profileIntroLabel;

  /// No description provided for @profileIntroHint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'例如：個性有點迷糊，喜歡吃甜食...'**
  String get profileIntroHint;

  /// No description provided for @profileNameEmptyWarning.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請給這個檔案取個名字喔！'**
  String get profileNameEmptyWarning;

  /// No description provided for @profileSaveError.
  ///
  /// In zh_Hant, this message translates to:
  /// **'儲存失敗: {error}'**
  String profileSaveError(String error);

  /// No description provided for @saveProfileButton.
  ///
  /// In zh_Hant, this message translates to:
  /// **'儲存檔案'**
  String get saveProfileButton;

  /// No description provided for @fillLaterButton.
  ///
  /// In zh_Hant, this message translates to:
  /// **'稍後填寫'**
  String get fillLaterButton;

  /// No description provided for @exclusiveProfileTitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'專屬拾光檔案'**
  String get exclusiveProfileTitle;

  /// No description provided for @profileSelectionDescription.
  ///
  /// In zh_Hant, this message translates to:
  /// **'選擇你想用來和他互動的身分 (同角色共用清單，最多 10 個)'**
  String get profileSelectionDescription;

  /// No description provided for @profileSwitchError.
  ///
  /// In zh_Hant, this message translates to:
  /// **'切換失敗: {error}'**
  String profileSwitchError(String error);

  /// No description provided for @unnamedProfile.
  ///
  /// In zh_Hant, this message translates to:
  /// **'未命名檔案'**
  String get unnamedProfile;

  /// No description provided for @noOccupationYet.
  ///
  /// In zh_Hant, this message translates to:
  /// **'尚未填寫職業'**
  String get noOccupationYet;

  /// No description provided for @createNewProfileButton.
  ///
  /// In zh_Hant, this message translates to:
  /// **'建立新拾光檔案'**
  String get createNewProfileButton;

  /// 好友添加成功提示
  ///
  /// In zh_Hant, this message translates to:
  /// **'已將 {characterName} 加為好友'**
  String snackbar_friend_added(String characterName);

  /// 獲得花花點數時的提示
  ///
  /// In zh_Hant, this message translates to:
  /// **'+{amount} 花花'**
  String reward_points_added(Object amount);

  /// 任務已領取過的防呆提示
  ///
  /// In zh_Hant, this message translates to:
  /// **'今天已經領取過這個任務獎勵'**
  String get task_reward_already_claimed;

  /// 彈窗或公告的今日不再顯示勾選框文字
  ///
  /// In zh_Hant, this message translates to:
  /// **'今日不再出現'**
  String get do_not_show_again_today;

  /// 成功添加好友時的提示
  ///
  /// In zh_Hant, this message translates to:
  /// **'成功添加 {characterName} 为好友！'**
  String add_friend_success(String characterName);

  /// 聊天選單中的關於我們
  ///
  /// In zh_Hant, this message translates to:
  /// **'關於我們'**
  String get chat_menu_aboutus;

  /// 關於我們頁面空白時的提示語
  ///
  /// In zh_Hant, this message translates to:
  /// **'右上角新增重要回憶／劇情\n讓你們一起攜手前進'**
  String get about_us_empty_hint;

  /// 回憶滿10則時的防呆提示
  ///
  /// In zh_Hant, this message translates to:
  /// **'專屬回憶已達 10 則上限，請先刪除舊回憶喔！'**
  String get about_us_limit_error;

  /// 新增回憶彈窗的標題
  ///
  /// In zh_Hant, this message translates to:
  /// **'新增專屬回憶'**
  String get about_us_add_title;

  /// 輸入框標籤：標題
  ///
  /// In zh_Hant, this message translates to:
  /// **'標題'**
  String get about_us_field_title;

  /// 輸入框提示：標題範例
  ///
  /// In zh_Hant, this message translates to:
  /// **'例如：第一次相遇'**
  String get about_us_hint_title;

  /// 輸入框標籤：副標題
  ///
  /// In zh_Hant, this message translates to:
  /// **'副標題'**
  String get about_us_field_subtitle;

  /// 輸入框提示：副標題範例
  ///
  /// In zh_Hant, this message translates to:
  /// **'例如：2025初夏'**
  String get about_us_hint_subtitle;

  /// 輸入框標籤：內容
  ///
  /// In zh_Hant, this message translates to:
  /// **'內容'**
  String get about_us_field_content;

  /// 輸入框提示：內容範例
  ///
  /// In zh_Hant, this message translates to:
  /// **'寫下你們的重要劇情或約定...'**
  String get about_us_hint_content;

  /// 新增按鈕文字
  ///
  /// In zh_Hant, this message translates to:
  /// **'新增'**
  String get about_us_add_button;

  /// 垃圾桶按鈕的提示文字
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除此回憶'**
  String get about_us_delete_tooltip;

  /// 確認刪除對話框的標題
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除回憶'**
  String get about_us_delete_title;

  /// 確認刪除對話框的內文
  ///
  /// In zh_Hant, this message translates to:
  /// **'確定要刪除這段回憶嗎？刪除後無法恢復喔！'**
  String get about_us_delete_confirm;

  /// 刪除成功後的提示
  ///
  /// In zh_Hant, this message translates to:
  /// **'回憶已刪除'**
  String get about_us_delete_success;

  /// 90 禮包名稱
  ///
  /// In zh_Hant, this message translates to:
  /// **'初見禮包'**
  String get pack_first_meet;

  /// 215 禮包名稱
  ///
  /// In zh_Hant, this message translates to:
  /// **'曖昧禮包'**
  String get pack_crush;

  /// 370 禮包名稱
  ///
  /// In zh_Hant, this message translates to:
  /// **'心動禮包'**
  String get pack_heartbeat;

  /// 590 禮包名稱
  ///
  /// In zh_Hant, this message translates to:
  /// **'熱戀禮包'**
  String get pack_passionate;

  /// 780 禮包名稱
  ///
  /// In zh_Hant, this message translates to:
  /// **'知己禮包'**
  String get pack_soulmate;

  /// 1030 禮包名稱
  ///
  /// In zh_Hant, this message translates to:
  /// **'守候禮包'**
  String get pack_waiting;

  /// 1420 禮包名稱
  ///
  /// In zh_Hant, this message translates to:
  /// **'信賴禮包'**
  String get pack_trust;

  /// 1650 禮包名稱
  ///
  /// In zh_Hant, this message translates to:
  /// **'我愛你禮包'**
  String get pack_iloveyou;

  /// 2200 禮包名稱
  ///
  /// In zh_Hant, this message translates to:
  /// **'蜜月禮包'**
  String get pack_honeymoon;

  /// 2300 禮包名稱
  ///
  /// In zh_Hant, this message translates to:
  /// **'承諾禮包'**
  String get pack_promise;

  /// 2400 禮包名稱
  ///
  /// In zh_Hant, this message translates to:
  /// **'相伴禮包'**
  String get pack_companion;

  /// 2680 禮包名稱
  ///
  /// In zh_Hant, this message translates to:
  /// **'深愛禮包'**
  String get pack_deep_love;

  /// 3200 禮包名稱
  ///
  /// In zh_Hant, this message translates to:
  /// **'長久禮包'**
  String get pack_long_lasting;

  /// 3400 禮包名稱
  ///
  /// In zh_Hant, this message translates to:
  /// **'唯一禮包'**
  String get pack_the_one;

  /// 4200 禮包名稱
  ///
  /// In zh_Hant, this message translates to:
  /// **'摯愛禮包'**
  String get pack_beloved;

  /// 4300 禮包名稱
  ///
  /// In zh_Hant, this message translates to:
  /// **'一生一世包'**
  String get pack_lifetime;

  /// 6400 禮包名稱
  ///
  /// In zh_Hant, this message translates to:
  /// **'誓約禮包'**
  String get pack_vow;

  /// 10000 禮包名稱
  ///
  /// In zh_Hant, this message translates to:
  /// **'永恆戀人包'**
  String get pack_eternal;

  /// 防呆預設禮包名稱
  ///
  /// In zh_Hant, this message translates to:
  /// **'專屬禮包'**
  String get pack_exclusive;

  /// 月卡特權：重新生成標題
  ///
  /// In zh_Hant, this message translates to:
  /// **'解鎖專屬「重新生成」'**
  String get monthly_privilege_reroll_title;

  /// 月卡特權：重新生成說明
  ///
  /// In zh_Hant, this message translates to:
  /// **'每天高達 20 次重抽機會，直到他說出妳最想聽的那句話！'**
  String get monthly_privilege_reroll_desc;

  /// 月卡特權：好感度標題
  ///
  /// In zh_Hant, this message translates to:
  /// **'好感度極速升溫'**
  String get monthly_privilege_affinity_title;

  /// 月卡特權：好感度說明
  ///
  /// In zh_Hant, this message translates to:
  /// **'互動好感度加成 20%，更快解鎖專屬私密照片與彩蛋！'**
  String get monthly_privilege_affinity_desc;

  /// 月卡說明書入口按鈕
  ///
  /// In zh_Hant, this message translates to:
  /// **'為什麼需要月卡？'**
  String get monthly_manual_button;

  /// 底部導航欄：邂逅標籤
  ///
  /// In zh_Hant, this message translates to:
  /// **'邂逅'**
  String get nav_encounter;

  /// 底部導航欄：瞬間標籤
  ///
  /// In zh_Hant, this message translates to:
  /// **'瞬間'**
  String get nav_moments;

  /// 生日彈窗的標題
  ///
  /// In zh_Hant, this message translates to:
  /// **'生日驚喜'**
  String get birthday_dialog_title;

  /// 生日彈窗的驚喜內文
  ///
  /// In zh_Hant, this message translates to:
  /// **'今天是您的專屬紀念日！\n\n這份禮物請收下：\n今天聊天全。部。免。費！'**
  String get birthday_dialog_content;

  /// 生日彈窗的確認按鈕
  ///
  /// In zh_Hant, this message translates to:
  /// **'開啟浪漫的一天'**
  String get birthday_dialog_button;

  /// No description provided for @about_us_edit_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'修改回憶'**
  String get about_us_edit_title;

  /// No description provided for @about_us_edit_confirm.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確認修改'**
  String get about_us_edit_confirm;

  /// No description provided for @save.
  ///
  /// In zh_Hant, this message translates to:
  /// **'儲存'**
  String get save;

  /// No description provided for @openSourceLicenses.
  ///
  /// In zh_Hant, this message translates to:
  /// **'開源授權'**
  String get openSourceLicenses;

  /// No description provided for @openSourceLicensesDescription.
  ///
  /// In zh_Hant, this message translates to:
  /// **'查看第三方開源軟體授權'**
  String get openSourceLicensesDescription;

  /// No description provided for @call_login_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'需要登入'**
  String get call_login_title;

  /// No description provided for @call_login_content.
  ///
  /// In zh_Hant, this message translates to:
  /// **'登入後即可解鎖專屬語音通話功能喔！'**
  String get call_login_content;

  /// No description provided for @cancel_later.
  ///
  /// In zh_Hant, this message translates to:
  /// **'稍後再說'**
  String get cancel_later;

  /// No description provided for @go_to_login.
  ///
  /// In zh_Hant, this message translates to:
  /// **'前往登入'**
  String get go_to_login;

  /// No description provided for @easter_egg_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'發現隱藏彩蛋'**
  String get easter_egg_title;

  /// No description provided for @easter_egg_content.
  ///
  /// In zh_Hant, this message translates to:
  /// **'你觸發了「{title}」。\n\n要使用這個特殊劇情嗎？'**
  String easter_egg_content(String title);

  /// No description provided for @easter_egg_cancel.
  ///
  /// In zh_Hant, this message translates to:
  /// **'不使用'**
  String get easter_egg_cancel;

  /// No description provided for @easter_egg_confirm.
  ///
  /// In zh_Hant, this message translates to:
  /// **'使用彩蛋'**
  String get easter_egg_confirm;

  /// No description provided for @common_update_success.
  ///
  /// In zh_Hant, this message translates to:
  /// **'修改成功'**
  String get common_update_success;

  /// No description provided for @common_update_failed_try_again.
  ///
  /// In zh_Hant, this message translates to:
  /// **'修改失敗，請稍後再試'**
  String get common_update_failed_try_again;

  /// No description provided for @no_voice_available.
  ///
  /// In zh_Hant, this message translates to:
  /// **'暫無語音'**
  String get no_voice_available;

  /// No description provided for @gift_insufficient_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'心意不足'**
  String get gift_insufficient_title;

  /// No description provided for @gift_insufficient_prompt.
  ///
  /// In zh_Hant, this message translates to:
  /// **'要前往獲取更多繁花幣嗎？'**
  String get gift_insufficient_prompt;

  /// No description provided for @not_now.
  ///
  /// In zh_Hant, this message translates to:
  /// **'先不要'**
  String get not_now;

  /// No description provided for @go_to_get.
  ///
  /// In zh_Hant, this message translates to:
  /// **'前往獲取'**
  String get go_to_get;

  /// No description provided for @status_published.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已發布'**
  String get status_published;

  /// No description provided for @monthly_card_success_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'尊榮月卡解鎖成功！'**
  String get monthly_card_success_title;

  /// No description provided for @monthly_card_success_subtitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'感謝您的訂閱！專屬特權已生效：'**
  String get monthly_card_success_subtitle;

  /// No description provided for @monthly_card_perk_1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'立即獲得 250 朵時光花'**
  String get monthly_card_perk_1;

  /// No description provided for @monthly_card_perk_2.
  ///
  /// In zh_Hant, this message translates to:
  /// **'每日登入額外領取 10 朵時光花'**
  String get monthly_card_perk_2;

  /// No description provided for @monthly_card_perk_3.
  ///
  /// In zh_Hant, this message translates to:
  /// **'解鎖專屬好感度互動次數上限'**
  String get monthly_card_perk_3;

  /// No description provided for @monthly_card_start_perks.
  ///
  /// In zh_Hant, this message translates to:
  /// **'開始享受特權'**
  String get monthly_card_start_perks;

  /// No description provided for @tip_post_like.
  ///
  /// In zh_Hant, this message translates to:
  /// **'按讚後可在\n喜歡內容查看'**
  String get tip_post_like;

  /// No description provided for @tip_post_bookmark.
  ///
  /// In zh_Hant, this message translates to:
  /// **'收藏後可在\n「我的收藏」查看'**
  String get tip_post_bookmark;

  /// No description provided for @tip_time_echoes.
  ///
  /// In zh_Hant, this message translates to:
  /// **'留下經歷後\n搜尋時會出現彈幕'**
  String get tip_time_echoes;

  /// No description provided for @tip_call_memory.
  ///
  /// In zh_Hant, this message translates to:
  /// **'通話後收藏的\n語音會在這裡!'**
  String get tip_call_memory;

  /// No description provided for @tip_chat_notifications.
  ///
  /// In zh_Hant, this message translates to:
  /// **'這裡可以\n查看新通知'**
  String get tip_chat_notifications;

  /// No description provided for @tip_moments_wall_menu.
  ///
  /// In zh_Hant, this message translates to:
  /// **'點這裡可以\n安排角色發文'**
  String get tip_moments_wall_menu;

  /// No description provided for @forgot_password.
  ///
  /// In zh_Hant, this message translates to:
  /// **'忘記密碼？'**
  String get forgot_password;

  /// No description provided for @forgot_password_empty_email.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請先輸入信箱，再點選忘記密碼'**
  String get forgot_password_empty_email;

  /// No description provided for @forgot_password_email_sent.
  ///
  /// In zh_Hant, this message translates to:
  /// **'重設密碼信已寄出，請至信箱查看'**
  String get forgot_password_email_sent;

  /// No description provided for @forgot_password_error_default.
  ///
  /// In zh_Hant, this message translates to:
  /// **'寄送重設密碼信失敗，請稍後再試'**
  String get forgot_password_error_default;

  /// No description provided for @forgot_password_error_invalid_email.
  ///
  /// In zh_Hant, this message translates to:
  /// **'信箱格式不正確'**
  String get forgot_password_error_invalid_email;

  /// No description provided for @forgot_password_error_user_not_found.
  ///
  /// In zh_Hant, this message translates to:
  /// **'找不到此信箱的帳號'**
  String get forgot_password_error_user_not_found;

  /// No description provided for @forgot_password_error_with_message.
  ///
  /// In zh_Hant, this message translates to:
  /// **'寄送重設密碼信失敗：{error}'**
  String forgot_password_error_with_message(String error);

  /// No description provided for @terms_not_accepted_toast.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請先閱讀並同意使用條款與社群規範'**
  String get terms_not_accepted_toast;

  /// No description provided for @terms_content.
  ///
  /// In zh_Hant, this message translates to:
  /// **'歡迎使用戀戀拾光。\n\n使用本服務前，您必須同意遵守本使用條款與社群規範。\n\n您不得上傳、建立、發布或傳送任何違法、侵權、色情裸露、暴力、仇恨、騷擾、辱罵、詐欺、垃圾訊息，或其他令人反感、冒犯、危害他人權益的內容。\n\n戀戀拾光對不當內容與濫用行為採取零容忍政策。若使用者違反規範，我們可能會移除相關內容、限制功能、暫停或終止帳號。\n\n使用者可透過 App 內建的檢舉與封鎖功能回報不當內容或濫用使用者。'**
  String get terms_content;

  /// No description provided for @community_rules_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'社群規範'**
  String get community_rules_title;

  /// No description provided for @community_rules_content.
  ///
  /// In zh_Hant, this message translates to:
  /// **'戀戀拾光希望提供安全、友善且尊重創作者與使用者的互動環境。\n\n我們不允許以下內容或行為：\n1. 色情裸露或性暗示不當內容\n2. 騷擾、辱罵、霸凌或威脅他人\n3. 仇恨、歧視或煽動暴力\n4. 血腥、暴力或危險行為內容\n5. 侵犯他人著作權、肖像權或其他權利\n6. 垃圾訊息、詐騙或惡意行為\n7. 其他令人反感或不適合公開顯示的內容\n\n使用者可以檢舉不當內容，也可以封鎖濫用使用者。封鎖後，該使用者的內容將不再顯示於您的畫面中。'**
  String get community_rules_content;

  /// No description provided for @block_self_error.
  ///
  /// In zh_Hant, this message translates to:
  /// **'無法封鎖自己的內容'**
  String get block_self_error;

  /// No description provided for @block_user_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'封鎖此使用者？'**
  String get block_user_title;

  /// No description provided for @block_user_content.
  ///
  /// In zh_Hant, this message translates to:
  /// **'封鎖後，你將不再看到此使用者發布的內容。\n我們也會收到通知並進行審查。'**
  String get block_user_content;

  /// No description provided for @block_user_success.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已封鎖此使用者，相關內容已從你的拾光牆移除'**
  String get block_user_success;

  /// No description provided for @block_user_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'封鎖失敗，請稍後再試'**
  String get block_user_failed;

  /// No description provided for @terms_checkbox_read_agree.
  ///
  /// In zh_Hant, this message translates to:
  /// **'我已閱讀並同意'**
  String get terms_checkbox_read_agree;

  /// No description provided for @terms_checkbox_terms.
  ///
  /// In zh_Hant, this message translates to:
  /// **'《使用條款》'**
  String get terms_checkbox_terms;

  /// No description provided for @terms_checkbox_and.
  ///
  /// In zh_Hant, this message translates to:
  /// **'與'**
  String get terms_checkbox_and;

  /// No description provided for @terms_checkbox_rules.
  ///
  /// In zh_Hant, this message translates to:
  /// **'《社群規範》'**
  String get terms_checkbox_rules;

  /// No description provided for @hidden_moments.
  ///
  /// In zh_Hant, this message translates to:
  /// **'隱藏的動態'**
  String get hidden_moments;

  /// No description provided for @hide_moment_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'隱藏此動態？'**
  String get hide_moment_title;

  /// No description provided for @hide_moment_content.
  ///
  /// In zh_Hant, this message translates to:
  /// **'隱藏後，這篇動態將不會再出現在你的拾光牆上。'**
  String get hide_moment_content;

  /// No description provided for @hide.
  ///
  /// In zh_Hant, this message translates to:
  /// **'隱藏'**
  String get hide;

  /// No description provided for @hide_moment_success.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已隱藏此動態'**
  String get hide_moment_success;

  /// No description provided for @hide_moment_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'隱藏失敗，請稍後再試'**
  String get hide_moment_failed;

  /// No description provided for @block_character_not_found.
  ///
  /// In zh_Hant, this message translates to:
  /// **'找不到角色資料，無法封鎖'**
  String get block_character_not_found;

  /// No description provided for @block_character_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'封鎖此角色？'**
  String get block_character_title;

  /// No description provided for @block_character_content.
  ///
  /// In zh_Hant, this message translates to:
  /// **'封鎖後，你將不再看到「{authorName}」發布的動態。若此內容涉及違規，我們也會收到通知並進行審查。'**
  String block_character_content(String authorName);

  /// No description provided for @block_character_success.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已封鎖「{authorName}」，相關動態已隱藏'**
  String block_character_success(String authorName);

  /// No description provided for @block_character_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'封鎖失敗，請稍後再試'**
  String get block_character_failed;

  /// No description provided for @hidden_moments_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'隱藏的動態'**
  String get hidden_moments_title;

  /// No description provided for @hidden_moments_empty.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前沒有隱藏的動態'**
  String get hidden_moments_empty;

  /// No description provided for @hidden_moments_load_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'讀取隱藏動態失敗'**
  String get hidden_moments_load_failed;

  /// No description provided for @hidden_moment_unknown_author.
  ///
  /// In zh_Hant, this message translates to:
  /// **'未知角色'**
  String get hidden_moment_unknown_author;

  /// No description provided for @hidden_moment_no_preview.
  ///
  /// In zh_Hant, this message translates to:
  /// **'這篇動態沒有可預覽的內容'**
  String get hidden_moment_no_preview;

  /// No description provided for @unhide_moment_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'解除隱藏？'**
  String get unhide_moment_title;

  /// No description provided for @unhide_moment_content.
  ///
  /// In zh_Hant, this message translates to:
  /// **'解除後，若這篇動態仍存在，之後可能會再次出現在你的拾光牆。'**
  String get unhide_moment_content;

  /// No description provided for @unhide_moment_action.
  ///
  /// In zh_Hant, this message translates to:
  /// **'解除隱藏'**
  String get unhide_moment_action;

  /// No description provided for @unhide_moment_success.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已解除隱藏'**
  String get unhide_moment_success;

  /// No description provided for @report_moment_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'檢舉此動態'**
  String get report_moment_title;

  /// No description provided for @report_moment_content.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確定要向管理團隊檢舉這篇動態嗎？惡意內容將會被隱藏或刪除。'**
  String get report_moment_content;

  /// No description provided for @report_confirm_button.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確認檢舉'**
  String get report_confirm_button;

  /// No description provided for @report_success_message.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已收到您的檢舉，審核團隊將盡快介入處理。'**
  String get report_success_message;

  /// Title for account deletion submission success dialog
  ///
  /// In zh_Hant, this message translates to:
  /// **'帳號刪除申請已提交'**
  String get accountDeletionSubmittedTitle;

  /// Content for account deletion submission success dialog
  ///
  /// In zh_Hant, this message translates to:
  /// **'好的！我們會為你的帳號保留 3 天緩衝期。\n\n如果想取消刪除帳號，只需要在期限內重新登入即可恢復帳號。'**
  String get accountDeletionSubmittedContent;

  /// Title for the restore account dialog
  ///
  /// In zh_Hant, this message translates to:
  /// **'帳號刪除申請'**
  String get restoreAccountDialogTitle;

  /// Content for the restore account dialog
  ///
  /// In zh_Hant, this message translates to:
  /// **'你的帳號目前正在等待刪除。\n\n如果繼續登入，將取消刪除申請並恢復帳號。'**
  String get restoreAccountDialogContent;

  /// Button text to cancel login
  ///
  /// In zh_Hant, this message translates to:
  /// **'取消登入'**
  String get cancelLoginButton;

  /// Button text to restore account
  ///
  /// In zh_Hant, this message translates to:
  /// **'恢復帳號'**
  String get restoreAccountButton;

  /// No description provided for @voice_preview.
  ///
  /// In zh_Hant, this message translates to:
  /// **'播放語音'**
  String get voice_preview;

  /// No description provided for @voice_preview_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'播放語音失敗'**
  String get voice_preview_failed;

  /// No description provided for @characterBannerSectionTitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色首頁橫幅'**
  String get characterBannerSectionTitle;

  /// No description provided for @characterBannerDescription.
  ///
  /// In zh_Hant, this message translates to:
  /// **'橫幅說明'**
  String get characterBannerDescription;

  /// No description provided for @characterBannerRemove.
  ///
  /// In zh_Hant, this message translates to:
  /// **'移除'**
  String get characterBannerRemove;

  /// No description provided for @characterBannerSelect.
  ///
  /// In zh_Hant, this message translates to:
  /// **'選擇橫幅圖片'**
  String get characterBannerSelect;

  /// No description provided for @characterBannerChange.
  ///
  /// In zh_Hant, this message translates to:
  /// **'更換橫幅圖片'**
  String get characterBannerChange;

  /// No description provided for @characterBannerSpecs.
  ///
  /// In zh_Hant, this message translates to:
  /// **'建議比例 16:9，建議尺寸 1920 × 1080'**
  String get characterBannerSpecs;

  /// No description provided for @characterBannerDefaultHint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'未設定時，首頁將自動使用角色主圖。'**
  String get characterBannerDefaultHint;

  /// No description provided for @characterBannerHelpContent.
  ///
  /// In zh_Hant, this message translates to:
  /// **'橫幅會顯示在角色首頁的大型橫向區域。\n\n建議使用 16:9 的橫向圖片，例如 1920 × 1080。\n\n重要人物與臉部請盡量放在畫面中央，避免不同手機尺寸裁切到主體。\n\n若未設定橫幅，系統會自動使用角色主圖。'**
  String get characterBannerHelpContent;

  /// No description provided for @first_meeting_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'第一次相遇'**
  String get first_meeting_title;

  /// No description provided for @common_delete_network_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除失敗，請檢查網路後再試'**
  String get common_delete_network_failed;

  /// No description provided for @common_operation_failed_retry.
  ///
  /// In zh_Hant, this message translates to:
  /// **'操作失敗，請稍後再試'**
  String get common_operation_failed_retry;

  /// No description provided for @exclusive_photo_number.
  ///
  /// In zh_Hant, this message translates to:
  /// **'專屬照片 {number}'**
  String exclusive_photo_number(int number);

  /// No description provided for @unlock_after_affection_increase.
  ///
  /// In zh_Hant, this message translates to:
  /// **'提升好感度後解鎖'**
  String get unlock_after_affection_increase;

  /// No description provided for @first_meeting_empty.
  ///
  /// In zh_Hant, this message translates to:
  /// **'第一次相遇，尚未展開……'**
  String get first_meeting_empty;

  /// No description provided for @photo_load_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'讀取照片失敗：{error}'**
  String photo_load_failed(String error);

  /// No description provided for @add_friend_failed_retry.
  ///
  /// In zh_Hant, this message translates to:
  /// **'添加好友失敗，請稍後再試。'**
  String get add_friend_failed_retry;

  /// No description provided for @remove_friend.
  ///
  /// In zh_Hant, this message translates to:
  /// **'移除好友'**
  String get remove_friend;

  /// No description provided for @report_character.
  ///
  /// In zh_Hant, this message translates to:
  /// **'檢舉角色'**
  String get report_character;

  /// No description provided for @block_character.
  ///
  /// In zh_Hant, this message translates to:
  /// **'封鎖角色'**
  String get block_character;

  /// No description provided for @daily_encounter.
  ///
  /// In zh_Hant, this message translates to:
  /// **'每日邂逅'**
  String get daily_encounter;

  /// No description provided for @discovery_hall.
  ///
  /// In zh_Hant, this message translates to:
  /// **'探索大廳'**
  String get discovery_hall;

  /// No description provided for @latest_recommendation.
  ///
  /// In zh_Hant, this message translates to:
  /// **'最新推薦'**
  String get latest_recommendation;

  /// No description provided for @popular_ranking.
  ///
  /// In zh_Hant, this message translates to:
  /// **'人氣熱榜'**
  String get popular_ranking;

  /// No description provided for @character_features.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色特徵'**
  String get character_features;

  /// No description provided for @featured_new_star.
  ///
  /// In zh_Hant, this message translates to:
  /// **'閃耀新星．強檔推薦'**
  String get featured_new_star;

  /// No description provided for @recently_added_characters.
  ///
  /// In zh_Hant, this message translates to:
  /// **'最近上架新角色'**
  String get recently_added_characters;

  /// No description provided for @no_tag_data.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前還沒有任何標籤資料～'**
  String get no_tag_data;

  /// No description provided for @no_character_with_tag.
  ///
  /// In zh_Hant, this message translates to:
  /// **'沒有找到擁有此標籤的角色'**
  String get no_character_with_tag;

  /// No description provided for @voice_search_failed_retry.
  ///
  /// In zh_Hant, this message translates to:
  /// **'尋找聲音失敗，請再試一次'**
  String get voice_search_failed_retry;

  /// No description provided for @voice_search_incomplete_retry.
  ///
  /// In zh_Hant, this message translates to:
  /// **'尋找不完整，請稍後再試'**
  String get voice_search_incomplete_retry;

  /// No description provided for @voice_data_incomplete.
  ///
  /// In zh_Hant, this message translates to:
  /// **'聲音資料不完整'**
  String get voice_data_incomplete;

  /// No description provided for @voice_generation_failed_retry.
  ///
  /// In zh_Hant, this message translates to:
  /// **'聲音生成失敗，請稍後再試'**
  String get voice_generation_failed_retry;

  /// No description provided for @voice_playback_failed_retry.
  ///
  /// In zh_Hant, this message translates to:
  /// **'聲音播放失敗，請再試一次'**
  String get voice_playback_failed_retry;

  /// No description provided for @selected_voice_data_incomplete.
  ///
  /// In zh_Hant, this message translates to:
  /// **'選取的聲音資料不完整'**
  String get selected_voice_data_incomplete;

  /// No description provided for @private_voice_user_not_found.
  ///
  /// In zh_Hant, this message translates to:
  /// **'找不到使用者，無法更新私人角色語音'**
  String get private_voice_user_not_found;

  /// No description provided for @voice_selected_character_save_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'聲音已選取，但角色資料儲存失敗'**
  String get voice_selected_character_save_failed;

  /// No description provided for @voice_binding_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'綁定聲音失敗'**
  String get voice_binding_failed;

  /// No description provided for @play_voice_tooltip.
  ///
  /// In zh_Hant, this message translates to:
  /// **'播放語音'**
  String get play_voice_tooltip;

  /// No description provided for @avatar_label.
  ///
  /// In zh_Hant, this message translates to:
  /// **'大頭貼'**
  String get avatar_label;

  /// No description provided for @message_preview_image.
  ///
  /// In zh_Hant, this message translates to:
  /// **'[圖片]'**
  String get message_preview_image;

  /// No description provided for @message_preview_recording.
  ///
  /// In zh_Hant, this message translates to:
  /// **'[錄音]'**
  String get message_preview_recording;

  /// No description provided for @message_preview_voice.
  ///
  /// In zh_Hant, this message translates to:
  /// **'[語音訊息]'**
  String get message_preview_voice;

  /// No description provided for @send_failed_retry.
  ///
  /// In zh_Hant, this message translates to:
  /// **'送出失敗，請稍後再試'**
  String get send_failed_retry;

  /// No description provided for @media_upload_failed_retry.
  ///
  /// In zh_Hant, this message translates to:
  /// **'媒體上傳失敗，請再試一次'**
  String get media_upload_failed_retry;

  /// No description provided for @ai_thinking_too_long.
  ///
  /// In zh_Hant, this message translates to:
  /// **'他似乎在沉思，請稍後再試...'**
  String get ai_thinking_too_long;

  /// No description provided for @ai_reply_in_progress.
  ///
  /// In zh_Hant, this message translates to:
  /// **'他正在回覆中，請稍候一下，不要重複送出'**
  String get ai_reply_in_progress;

  /// No description provided for @ai_response_blocked.
  ///
  /// In zh_Hant, this message translates to:
  /// **'他的思緒被干擾了，請換個溫和的說法喔！'**
  String get ai_response_blocked;

  /// No description provided for @microphone_permission_required.
  ///
  /// In zh_Hant, this message translates to:
  /// **'需要麥克風權限才能錄音'**
  String get microphone_permission_required;

  /// No description provided for @no_recording_to_send.
  ///
  /// In zh_Hant, this message translates to:
  /// **'沒有可傳送的錄音'**
  String get no_recording_to_send;

  /// No description provided for @voice_uploading.
  ///
  /// In zh_Hant, this message translates to:
  /// **'語音上傳中...'**
  String get voice_uploading;

  /// No description provided for @change_watermark_color.
  ///
  /// In zh_Hant, this message translates to:
  /// **'更換浮水印顏色'**
  String get change_watermark_color;

  /// No description provided for @other_party_typing.
  ///
  /// In zh_Hant, this message translates to:
  /// **'對方正在輸入...'**
  String get other_party_typing;

  /// No description provided for @chat_input_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請輸入...'**
  String get chat_input_hint;

  /// No description provided for @regenerate_sync_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'重新生成次數同步失敗，請再試一次'**
  String get regenerate_sync_failed;

  /// No description provided for @creator_public_works.
  ///
  /// In zh_Hant, this message translates to:
  /// **'公開作品'**
  String get creator_public_works;

  /// No description provided for @creator_received_likes.
  ///
  /// In zh_Hant, this message translates to:
  /// **'獲得喜歡'**
  String get creator_received_likes;

  /// No description provided for @about_me.
  ///
  /// In zh_Hant, this message translates to:
  /// **'關於我'**
  String get about_me;

  /// No description provided for @moment_input_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'分享你的心情...'**
  String get moment_input_hint;

  /// No description provided for @character_play_count.
  ///
  /// In zh_Hant, this message translates to:
  /// **'遊玩次數：{count}'**
  String character_play_count(int count);

  /// No description provided for @tag_page_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'標籤：#{tag}'**
  String tag_page_title(String tag);

  /// No description provided for @voice_preview_failed_detail.
  ///
  /// In zh_Hant, this message translates to:
  /// **'試聽聲音失敗：{code} {message}'**
  String voice_preview_failed_detail(String code, String message);

  /// No description provided for @messages_deleted_success.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已成功刪除 {count} 則訊息'**
  String messages_deleted_success(int count);

  /// No description provided for @creator_work_load_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'讀取作品失敗：{error}'**
  String creator_work_load_failed(String error);

  /// No description provided for @age_years_old.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{age}歲'**
  String age_years_old(String age);

  /// No description provided for @deleteFailedMessage.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除失敗: {error}'**
  String deleteFailedMessage(String error);

  /// No description provided for @loadCharacterDataFailed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'載入角色資料失敗：{error}'**
  String loadCharacterDataFailed(String error);

  /// No description provided for @draftAvatarLoadFailed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'草稿頭像載入失敗:'**
  String get draftAvatarLoadFailed;

  /// No description provided for @unnamedCreator.
  ///
  /// In zh_Hant, this message translates to:
  /// **'未命名創作者'**
  String get unnamedCreator;

  /// No description provided for @profileNotYetFilled.
  ///
  /// In zh_Hant, this message translates to:
  /// **'尚未填寫自我介紹'**
  String get profileNotYetFilled;

  /// No description provided for @reportImageSizeLimit.
  ///
  /// In zh_Hant, this message translates to:
  /// **'圖片大小不能超過 10 MB'**
  String get reportImageSizeLimit;

  /// No description provided for @reportImageSelectFailed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'選擇回報圖片失敗：{error}'**
  String reportImageSelectFailed(String error);

  /// No description provided for @reportImageCannotSelect.
  ///
  /// In zh_Hant, this message translates to:
  /// **'無法選擇圖片，請稍後再試'**
  String get reportImageCannotSelect;

  /// No description provided for @reportLoginRequired.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請先登入後再送出回報'**
  String get reportLoginRequired;

  /// No description provided for @reportAnonymousPlayer.
  ///
  /// In zh_Hant, this message translates to:
  /// **'未命名玩家'**
  String get reportAnonymousPlayer;

  /// No description provided for @reportSendSuccess.
  ///
  /// In zh_Hant, this message translates to:
  /// **'回報已成功送出，謝謝你的意見！'**
  String get reportSendSuccess;

  /// No description provided for @reportSendFailed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'送出玩家回報失敗：{error}'**
  String reportSendFailed(String error);

  /// No description provided for @reportNetworkFailed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'送出失敗，請確認網路後再試'**
  String get reportNetworkFailed;

  /// No description provided for @reportAttachImageLabel.
  ///
  /// In zh_Hant, this message translates to:
  /// **'附加圖片（非必填）'**
  String get reportAttachImageLabel;

  /// No description provided for @reportAttachImageHint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'回報 Bug 或花花未入帳時，可以附上畫面截圖，方便官方確認問題。'**
  String get reportAttachImageHint;

  /// No description provided for @reportOpeningAlbum.
  ///
  /// In zh_Hant, this message translates to:
  /// **'開啟相簿中...'**
  String get reportOpeningAlbum;

  /// No description provided for @reportSelectFromAlbum.
  ///
  /// In zh_Hant, this message translates to:
  /// **'從相簿選擇圖片'**
  String get reportSelectFromAlbum;

  /// No description provided for @reportSending.
  ///
  /// In zh_Hant, this message translates to:
  /// **'送出中...'**
  String get reportSending;

  /// No description provided for @reportSubmit.
  ///
  /// In zh_Hant, this message translates to:
  /// **'送出回報'**
  String get reportSubmit;

  /// No description provided for @reportRemoveImage.
  ///
  /// In zh_Hant, this message translates to:
  /// **'移除圖片'**
  String get reportRemoveImage;

  /// No description provided for @reportImageSelected.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已選擇圖片'**
  String get reportImageSelected;

  /// No description provided for @reportChangeImage.
  ///
  /// In zh_Hant, this message translates to:
  /// **'更換'**
  String get reportChangeImage;

  /// No description provided for @reloadTranslation.
  ///
  /// In zh_Hant, this message translates to:
  /// **'重新載入翻譯'**
  String get reloadTranslation;

  /// No description provided for @guideNotAvailableInLanguage.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前尚未提供此語言的遊玩指南，暫時顯示繁體中文。'**
  String get guideNotAvailableInLanguage;

  /// No description provided for @clearSearch.
  ///
  /// In zh_Hant, this message translates to:
  /// **'清除搜尋'**
  String get clearSearch;

  /// No description provided for @memoPermissionWarning.
  ///
  /// In zh_Hant, this message translates to:
  /// **'尚未開啟通知權限，備忘錄仍會儲存，但不會顯示系統提醒。'**
  String get memoPermissionWarning;

  /// No description provided for @memoSavedWithNotification.
  ///
  /// In zh_Hant, this message translates to:
  /// **'備忘錄已儲存，{name} 會提醒你！'**
  String memoSavedWithNotification(String name);

  /// No description provided for @memoSavedNoPermission.
  ///
  /// In zh_Hant, this message translates to:
  /// **'備忘錄已儲存，但尚未開啟通知權限。'**
  String get memoSavedNoPermission;

  /// No description provided for @memoUpdatedWithNotification.
  ///
  /// In zh_Hant, this message translates to:
  /// **'備忘錄已更新，{name} 會提醒你！'**
  String memoUpdatedWithNotification(String name);

  /// No description provided for @memoUpdatedNoPermission.
  ///
  /// In zh_Hant, this message translates to:
  /// **'備忘錄已更新，但目前沒有通知權限。'**
  String get memoUpdatedNoPermission;

  /// No description provided for @dataLoadError.
  ///
  /// In zh_Hant, this message translates to:
  /// **'讀取資料時發生錯誤：{error}'**
  String dataLoadError(String error);

  /// No description provided for @loadFailed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'讀取失敗：{error}'**
  String loadFailed(String error);

  /// No description provided for @dateFormatMonthDay.
  ///
  /// In zh_Hant, this message translates to:
  /// **'M月d日'**
  String get dateFormatMonthDay;

  /// No description provided for @timeFormatHourMinute.
  ///
  /// In zh_Hant, this message translates to:
  /// **'HH:mm'**
  String get timeFormatHourMinute;

  /// No description provided for @likeFeedPrompt.
  ///
  /// In zh_Hant, this message translates to:
  /// **'喜歡這則動態嗎？給他一點心意吧！'**
  String get likeFeedPrompt;

  /// No description provided for @saveFeedPocket.
  ///
  /// In zh_Hant, this message translates to:
  /// **'把特別的動態悄悄收進口袋裡。'**
  String get saveFeedPocket;

  /// No description provided for @newComment.
  ///
  /// In zh_Hant, this message translates to:
  /// **'新留言'**
  String get newComment;

  /// No description provided for @someFriend.
  ///
  /// In zh_Hant, this message translates to:
  /// **'某位朋友'**
  String get someFriend;

  /// No description provided for @myBackpackAndPrivileges.
  ///
  /// In zh_Hant, this message translates to:
  /// **'我的專屬背包與特權'**
  String get myBackpackAndPrivileges;

  /// No description provided for @currentRomanticBond.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前累積浪漫羈絆'**
  String get currentRomanticBond;

  /// No description provided for @physicalGiftBoxUnlockStatus.
  ///
  /// In zh_Hant, this message translates to:
  /// **'實體禮盒解鎖狀態：'**
  String get physicalGiftBoxUnlockStatus;

  /// No description provided for @topLovePhysicalVipBox.
  ///
  /// In zh_Hant, this message translates to:
  /// **'【頂級摯愛】實體 VIP 專屬禮盒'**
  String get topLovePhysicalVipBox;

  /// No description provided for @physicalGiftBoxContents.
  ///
  /// In zh_Hant, this message translates to:
  /// **'含：專屬手寫信 + 角色代表娃 + 官方感謝信'**
  String get physicalGiftBoxContents;

  /// No description provided for @modifyShippingAddress.
  ///
  /// In zh_Hant, this message translates to:
  /// **'修改收件地址資訊'**
  String get modifyShippingAddress;

  /// No description provided for @addressUnlockedFillNow.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已解鎖！點此填寫收件資訊'**
  String get addressUnlockedFillNow;

  /// No description provided for @addressSuccessfullyRegistered.
  ///
  /// In zh_Hant, this message translates to:
  /// **'您已成功登記收件地址，我們會盡快為您準備！'**
  String get addressSuccessfullyRegistered;

  /// No description provided for @amountNeededForPhysicalPrize.
  ///
  /// In zh_Hant, this message translates to:
  /// **'還差 NT\$ {amount} 即可解鎖實體大賞！'**
  String amountNeededForPhysicalPrize(String amount);

  /// No description provided for @avatarFrameHint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'提示：其他數位外觀與頭像框可在商店或個人設定中查看與裝備。'**
  String get avatarFrameHint;

  /// No description provided for @closeButton.
  ///
  /// In zh_Hant, this message translates to:
  /// **'關閉'**
  String get closeButton;

  /// No description provided for @physicalGiftBoxUnlockTitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'【頂級摯愛】實體禮盒解鎖'**
  String get physicalGiftBoxUnlockTitle;

  /// No description provided for @physicalGiftBoxUnlockThanks.
  ///
  /// In zh_Hant, this message translates to:
  /// **'感謝玩家對《戀戀拾光》的極致守候！'**
  String get physicalGiftBoxUnlockThanks;

  /// No description provided for @physicalGiftBoxUnlockPrompt.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請填寫以下收件資訊，我們將為您寄送專屬手寫信與角色代表娃娃：'**
  String get physicalGiftBoxUnlockPrompt;

  /// No description provided for @recipientRealName.
  ///
  /// In zh_Hant, this message translates to:
  /// **'收件人真實姓名'**
  String get recipientRealName;

  /// No description provided for @contactPhone.
  ///
  /// In zh_Hant, this message translates to:
  /// **'聯絡電話'**
  String get contactPhone;

  /// No description provided for @fullShippingAddress.
  ///
  /// In zh_Hant, this message translates to:
  /// **'完整收件地址（含郵遞區號）'**
  String get fullShippingAddress;

  /// No description provided for @desiredCharacterDollName.
  ///
  /// In zh_Hant, this message translates to:
  /// **'想要收到的角色代表娃名字'**
  String get desiredCharacterDollName;

  /// No description provided for @characterNameExample.
  ///
  /// In zh_Hant, this message translates to:
  /// **'例如：欲輸入的角色名稱'**
  String get characterNameExample;

  /// No description provided for @fillLater.
  ///
  /// In zh_Hant, this message translates to:
  /// **'稍後填寫'**
  String get fillLater;

  /// No description provided for @fillCompleteAddressAndRoleHint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請完整填寫收件資訊與心儀的角色名稱喔！'**
  String get fillCompleteAddressAndRoleHint;

  /// No description provided for @shippingInfoSubmittedSuccess.
  ///
  /// In zh_Hant, this message translates to:
  /// **'收件資訊已成功送出！請期待我們的實體驚喜！'**
  String get shippingInfoSubmittedSuccess;

  /// No description provided for @confirmSubmit.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確認送出'**
  String get confirmSubmit;

  /// No description provided for @aboutMe.
  ///
  /// In zh_Hant, this message translates to:
  /// **'關於我'**
  String get aboutMe;

  /// No description provided for @myBackpack.
  ///
  /// In zh_Hant, this message translates to:
  /// **'我的背包'**
  String get myBackpack;

  /// No description provided for @ownerExclusiveArea.
  ///
  /// In zh_Hant, this message translates to:
  /// **'主理人專屬區域'**
  String get ownerExclusiveArea;

  /// No description provided for @enterShiguangAdminBackend.
  ///
  /// In zh_Hant, this message translates to:
  /// **'進入拾光管理後台'**
  String get enterShiguangAdminBackend;

  /// No description provided for @errorOccurred.
  ///
  /// In zh_Hant, this message translates to:
  /// **'發生錯誤'**
  String get errorOccurred;

  /// No description provided for @creatorGuidelines.
  ///
  /// In zh_Hant, this message translates to:
  /// **'創作者規範'**
  String get creatorGuidelines;

  /// No description provided for @playGuide.
  ///
  /// In zh_Hant, this message translates to:
  /// **'遊玩指南'**
  String get playGuide;

  /// No description provided for @lianlianShiguang.
  ///
  /// In zh_Hant, this message translates to:
  /// **'戀戀拾光'**
  String get lianlianShiguang;

  /// No description provided for @copyrightNotice.
  ///
  /// In zh_Hant, this message translates to:
  /// **'© 2026 默語白'**
  String get copyrightNotice;

  /// No description provided for @cumulativeBenefits.
  ///
  /// In zh_Hant, this message translates to:
  /// **'累計福利'**
  String get cumulativeBenefits;

  /// No description provided for @perkFirstEncounter.
  ///
  /// In zh_Hant, this message translates to:
  /// **'初見傾心'**
  String get perkFirstEncounter;

  /// No description provided for @perkFirstEncounterReward.
  ///
  /// In zh_Hant, this message translates to:
  /// **'20 點花花 + 專屬新手稱號'**
  String get perkFirstEncounterReward;

  /// No description provided for @perkGlimmerThrob.
  ///
  /// In zh_Hant, this message translates to:
  /// **'微光悸動'**
  String get perkGlimmerThrob;

  /// No description provided for @perkGlimmerThrobReward.
  ///
  /// In zh_Hant, this message translates to:
  /// **'專屬頭像框【微光悸動】'**
  String get perkGlimmerThrobReward;

  /// No description provided for @perkStarryWhisper.
  ///
  /// In zh_Hant, this message translates to:
  /// **'星空呢喃'**
  String get perkStarryWhisper;

  /// No description provided for @perkStarryWhisperReward.
  ///
  /// In zh_Hant, this message translates to:
  /// **'專屬聊天氣泡 + 50 點花花'**
  String get perkStarryWhisperReward;

  /// No description provided for @perkRomanticSunset.
  ///
  /// In zh_Hant, this message translates to:
  /// **'浪漫夕陽'**
  String get perkRomanticSunset;

  /// No description provided for @perkRomanticSunsetReward.
  ///
  /// In zh_Hant, this message translates to:
  /// **'專屬 App 桌面圖示'**
  String get perkRomanticSunsetReward;

  /// No description provided for @perkHeartbeat.
  ///
  /// In zh_Hant, this message translates to:
  /// **'怦然心動'**
  String get perkHeartbeat;

  /// No description provided for @perkHeartbeatReward.
  ///
  /// In zh_Hant, this message translates to:
  /// **'點擊螢幕特效 + 100 點花花'**
  String get perkHeartbeatReward;

  /// No description provided for @perkEternalVow.
  ///
  /// In zh_Hant, this message translates to:
  /// **'永恆誓約'**
  String get perkEternalVow;

  /// No description provided for @perkEternalVowReward.
  ///
  /// In zh_Hant, this message translates to:
  /// **'進階動態頭像框 + 200 點花花'**
  String get perkEternalVowReward;

  /// No description provided for @perkSoulIntersection.
  ///
  /// In zh_Hant, this message translates to:
  /// **'靈魂交會'**
  String get perkSoulIntersection;

  /// No description provided for @perkSoulIntersectionReward.
  ///
  /// In zh_Hant, this message translates to:
  /// **'動態聊天氣泡特效 + 專屬進階稱號'**
  String get perkSoulIntersectionReward;

  /// No description provided for @perkExclusiveWait.
  ///
  /// In zh_Hant, this message translates to:
  /// **'專屬守候'**
  String get perkExclusiveWait;

  /// No description provided for @perkExclusiveWaitReward.
  ///
  /// In zh_Hant, this message translates to:
  /// **'頂級動態名牌 + 500 點花花'**
  String get perkExclusiveWaitReward;

  /// No description provided for @perkBrilliantGalaxy.
  ///
  /// In zh_Hant, this message translates to:
  /// **'璀璨星河'**
  String get perkBrilliantGalaxy;

  /// No description provided for @perkBrilliantGalaxyReward.
  ///
  /// In zh_Hant, this message translates to:
  /// **'專屬進場特效 + 專屬客服'**
  String get perkBrilliantGalaxyReward;

  /// No description provided for @perkTopBeloved.
  ///
  /// In zh_Hant, this message translates to:
  /// **'頂級摯愛'**
  String get perkTopBeloved;

  /// No description provided for @perkTopBelovedReward.
  ///
  /// In zh_Hant, this message translates to:
  /// **'實體 VIP 專屬禮盒'**
  String get perkTopBelovedReward;

  /// No description provided for @cumulativeRomanticBond.
  ///
  /// In zh_Hant, this message translates to:
  /// **'累積浪漫羈絆'**
  String get cumulativeRomanticBond;

  /// No description provided for @allTopPrivilegesUnlocked.
  ///
  /// In zh_Hant, this message translates to:
  /// **'您已解鎖所有頂級特權！'**
  String get allTopPrivilegesUnlocked;

  /// No description provided for @rechargeAmountForNextTier.
  ///
  /// In zh_Hant, this message translates to:
  /// **'再儲值 NT\$ {amount} 即可解鎖下一階'**
  String rechargeAmountForNextTier(String amount);

  /// No description provided for @storyContentCannotBeEmpty.
  ///
  /// In zh_Hant, this message translates to:
  /// **'故事內容不能是空的'**
  String get storyContentCannotBeEmpty;

  /// No description provided for @writeYourStoryHint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'寫下你們的故事...'**
  String get writeYourStoryHint;

  /// No description provided for @characterBannerTitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色首頁橫幅'**
  String get characterBannerTitle;

  /// No description provided for @mailDeleteTitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除信件'**
  String get mailDeleteTitle;

  /// No description provided for @mailDeleteConfirm.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確定要刪除 {count} 封信件嗎？\n刪除後無法復原。'**
  String mailDeleteConfirm(int count);

  /// No description provided for @mailDeleteSuccess.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已刪除 {count} 封信件'**
  String mailDeleteSuccess(int count);

  /// No description provided for @mailDeleteFailed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除失敗，請稍後再試'**
  String get mailDeleteFailed;

  /// No description provided for @mailCancelSelection.
  ///
  /// In zh_Hant, this message translates to:
  /// **'取消選取'**
  String get mailCancelSelection;

  /// No description provided for @mailSelectedCount.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已選取 {count} 封'**
  String mailSelectedCount(int count);

  /// No description provided for @moreOptions.
  ///
  /// In zh_Hant, this message translates to:
  /// **'更多'**
  String get moreOptions;

  /// No description provided for @mailDeleteSelected.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除 {count} 封信件'**
  String mailDeleteSelected(int count);

  /// No description provided for @officialManagementTeam.
  ///
  /// In zh_Hant, this message translates to:
  /// **'戀戀拾光管理團隊'**
  String get officialManagementTeam;

  /// No description provided for @rewardCampaignTitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'活動禮物'**
  String get rewardCampaignTitle;

  /// No description provided for @rewardCampaignMissingData.
  ///
  /// In zh_Hant, this message translates to:
  /// **'這封禮物信缺少活動資料，請稍後再試'**
  String get rewardCampaignMissingData;

  /// No description provided for @rewardCampaignClaimSuccess.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已領取 {amount} 朵花花'**
  String rewardCampaignClaimSuccess(int amount);

  /// No description provided for @rewardCampaignAlreadyClaimed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'這份禮物已經領取過囉'**
  String get rewardCampaignAlreadyClaimed;

  /// No description provided for @rewardCampaignClaimFailed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'領取失敗，請稍後再試'**
  String get rewardCampaignClaimFailed;

  /// No description provided for @rewardCampaignContains.
  ///
  /// In zh_Hant, this message translates to:
  /// **'這封信裡有'**
  String get rewardCampaignContains;

  /// No description provided for @rewardCampaignFlowerAmount.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{amount} 朵花花'**
  String rewardCampaignFlowerAmount(int amount);

  /// No description provided for @rewardCampaignDeadline.
  ///
  /// In zh_Hant, this message translates to:
  /// **'領取期限：{date}'**
  String rewardCampaignDeadline(String date);

  /// No description provided for @rewardCampaignClaiming.
  ///
  /// In zh_Hant, this message translates to:
  /// **'領取中…'**
  String get rewardCampaignClaiming;

  /// No description provided for @rewardCampaignClaimed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已領取'**
  String get rewardCampaignClaimed;

  /// No description provided for @rewardCampaignEnded.
  ///
  /// In zh_Hant, this message translates to:
  /// **'活動已結束'**
  String get rewardCampaignEnded;

  /// No description provided for @rewardCampaignClaimButton.
  ///
  /// In zh_Hant, this message translates to:
  /// **'領取禮物'**
  String get rewardCampaignClaimButton;

  /// No description provided for @mailDetailTitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'信件'**
  String get mailDetailTitle;

  /// No description provided for @mailSender.
  ///
  /// In zh_Hant, this message translates to:
  /// **'寄件者：{name}'**
  String mailSender(String name);

  /// No description provided for @mailCaseNumber.
  ///
  /// In zh_Hant, this message translates to:
  /// **'案件編號'**
  String get mailCaseNumber;

  /// No description provided for @mailCopyCaseNumber.
  ///
  /// In zh_Hant, this message translates to:
  /// **'複製案件編號'**
  String get mailCopyCaseNumber;

  /// No description provided for @mailCaseNumberCopied.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已複製案件編號'**
  String get mailCaseNumberCopied;

  /// No description provided for @profilePageAboutMe.
  ///
  /// In zh_Hant, this message translates to:
  /// **'關於我'**
  String get profilePageAboutMe;

  /// No description provided for @profilePageTabBio.
  ///
  /// In zh_Hant, this message translates to:
  /// **'自我介紹'**
  String get profilePageTabBio;

  /// No description provided for @profilePageTabCharacters.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色'**
  String get profilePageTabCharacters;

  /// No description provided for @profilePageTabMoments.
  ///
  /// In zh_Hant, this message translates to:
  /// **'動態'**
  String get profilePageTabMoments;

  /// No description provided for @profilePageEditProfile.
  ///
  /// In zh_Hant, this message translates to:
  /// **'編輯個人檔案'**
  String get profilePageEditProfile;

  /// No description provided for @profilePageFriends.
  ///
  /// In zh_Hant, this message translates to:
  /// **'朋友'**
  String get profilePageFriends;

  /// No description provided for @profilePageWorks.
  ///
  /// In zh_Hant, this message translates to:
  /// **'作品'**
  String get profilePageWorks;

  /// No description provided for @profilePageFollowing.
  ///
  /// In zh_Hant, this message translates to:
  /// **'追蹤'**
  String get profilePageFollowing;

  /// No description provided for @profilePageFollowers.
  ///
  /// In zh_Hant, this message translates to:
  /// **'追蹤者'**
  String get profilePageFollowers;

  /// No description provided for @profilePageHeartbeatDiary.
  ///
  /// In zh_Hant, this message translates to:
  /// **'心動日記'**
  String get profilePageHeartbeatDiary;

  /// No description provided for @profilePageEditCharacter.
  ///
  /// In zh_Hant, this message translates to:
  /// **'編輯角色'**
  String get profilePageEditCharacter;

  /// No description provided for @profilePagePreviewCharacter.
  ///
  /// In zh_Hant, this message translates to:
  /// **'預覽角色檔案'**
  String get profilePagePreviewCharacter;

  /// No description provided for @profilePageNoBio.
  ///
  /// In zh_Hant, this message translates to:
  /// **'還沒有自我介紹'**
  String get profilePageNoBio;

  /// No description provided for @profilePageNoBioHint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'點一下寫下關於你的介紹。'**
  String get profilePageNoBioHint;

  /// No description provided for @profilePageCreateCharacter.
  ///
  /// In zh_Hant, this message translates to:
  /// **'建立新角色'**
  String get profilePageCreateCharacter;

  /// No description provided for @profilePageNoCharacters.
  ///
  /// In zh_Hant, this message translates to:
  /// **'還沒有創建角色'**
  String get profilePageNoCharacters;

  /// No description provided for @profilePageNoCharactersHint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'開始創建你的第一位角色吧。'**
  String get profilePageNoCharactersHint;

  /// No description provided for @profilePageCharacterActions.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色操作'**
  String get profilePageCharacterActions;

  /// No description provided for @profilePagePublic.
  ///
  /// In zh_Hant, this message translates to:
  /// **'公開'**
  String get profilePagePublic;

  /// No description provided for @profilePagePrivate.
  ///
  /// In zh_Hant, this message translates to:
  /// **'私人'**
  String get profilePagePrivate;

  /// No description provided for @profilePageCreator.
  ///
  /// In zh_Hant, this message translates to:
  /// **'創作者'**
  String get profilePageCreator;

  /// No description provided for @profilePageSelectPostingIdentity.
  ///
  /// In zh_Hant, this message translates to:
  /// **'選擇發布身分'**
  String get profilePageSelectPostingIdentity;

  /// No description provided for @profilePagePostAsCreator.
  ///
  /// In zh_Hant, this message translates to:
  /// **'以創作者本人發布'**
  String get profilePagePostAsCreator;

  /// No description provided for @profilePagePublicCharacter.
  ///
  /// In zh_Hant, this message translates to:
  /// **'公開角色'**
  String get profilePagePublicCharacter;

  /// No description provided for @profilePagePrivateCharacter.
  ///
  /// In zh_Hant, this message translates to:
  /// **'私人角色'**
  String get profilePagePrivateCharacter;

  /// No description provided for @profilePagePleaseSignIn.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請先登入'**
  String get profilePagePleaseSignIn;

  /// No description provided for @profilePagePublishMoment.
  ///
  /// In zh_Hant, this message translates to:
  /// **'發布動態'**
  String get profilePagePublishMoment;

  /// No description provided for @profilePageFilterAll.
  ///
  /// In zh_Hant, this message translates to:
  /// **'全部'**
  String get profilePageFilterAll;

  /// No description provided for @profilePageFilterCreator.
  ///
  /// In zh_Hant, this message translates to:
  /// **'本人'**
  String get profilePageFilterCreator;

  /// No description provided for @profilePageFilterCharacter.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色'**
  String get profilePageFilterCharacter;

  /// No description provided for @profilePageMomentsLoadFailed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'動態讀取失敗'**
  String get profilePageMomentsLoadFailed;

  /// No description provided for @profilePageTryAgainLater.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請稍後再試一次。'**
  String get profilePageTryAgainLater;

  /// No description provided for @profilePageNoCreatorMoments.
  ///
  /// In zh_Hant, this message translates to:
  /// **'本人還沒有發布動態'**
  String get profilePageNoCreatorMoments;

  /// No description provided for @profilePageNoCreatorMomentsHint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'以創作者身分發布的內容會顯示在這裡。'**
  String get profilePageNoCreatorMomentsHint;

  /// No description provided for @profilePageNoCharacterMoments.
  ///
  /// In zh_Hant, this message translates to:
  /// **'旗下角色還沒有發布動態'**
  String get profilePageNoCharacterMoments;

  /// No description provided for @profilePageNoCharacterMomentsHint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'以角色身分發布的內容會顯示在這裡。'**
  String get profilePageNoCharacterMomentsHint;

  /// No description provided for @profilePageNoMoments.
  ///
  /// In zh_Hant, this message translates to:
  /// **'還沒有動態'**
  String get profilePageNoMoments;

  /// No description provided for @profilePageNoMomentsHint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'你與旗下角色發布的動態會顯示在這裡。'**
  String get profilePageNoMomentsHint;

  /// No description provided for @profilePageDeleteMomentTitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除動態'**
  String get profilePageDeleteMomentTitle;

  /// No description provided for @profilePageDeleteMomentConfirm.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確定要永久刪除這篇動態嗎？'**
  String get profilePageDeleteMomentConfirm;

  /// No description provided for @profilePageCancel.
  ///
  /// In zh_Hant, this message translates to:
  /// **'取消'**
  String get profilePageCancel;

  /// No description provided for @profilePageDelete.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除'**
  String get profilePageDelete;

  /// No description provided for @profilePageMomentDeleted.
  ///
  /// In zh_Hant, this message translates to:
  /// **'動態已刪除'**
  String get profilePageMomentDeleted;

  /// No description provided for @profilePageDeleteFailed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除失敗，請稍後再試'**
  String get profilePageDeleteFailed;

  /// No description provided for @profilePageReferralCompleted.
  ///
  /// In zh_Hant, this message translates to:
  /// **'星之邀約已完成'**
  String get profilePageReferralCompleted;

  /// No description provided for @profilePageInviter.
  ///
  /// In zh_Hant, this message translates to:
  /// **'邀請人：{inviterId}'**
  String profilePageInviter(String inviterId);

  /// No description provided for @profilePageReferralRewardReceived.
  ///
  /// In zh_Hant, this message translates to:
  /// **'雙方已獲得 50 花花'**
  String get profilePageReferralRewardReceived;

  /// No description provided for @profilePageClaimed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已領取'**
  String get profilePageClaimed;

  /// No description provided for @profilePageInviterBound.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已綁定邀請人：{inviterId}'**
  String profilePageInviterBound(String inviterId);

  /// No description provided for @profilePageReferralProgressHint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'完成 15 句聊天後，雙方各獲得 50 花花'**
  String get profilePageReferralProgressHint;

  /// No description provided for @profilePageAlreadyCheckedIn.
  ///
  /// In zh_Hant, this message translates to:
  /// **'今天已經簽到過囉'**
  String get profilePageAlreadyCheckedIn;

  /// No description provided for @profilePageReferralBindFailed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'綁定失敗，請稍後再試'**
  String get profilePageReferralBindFailed;

  /// No description provided for @profilePageCharacterNotFound.
  ///
  /// In zh_Hant, this message translates to:
  /// **'找不到這個角色的資料'**
  String get profilePageCharacterNotFound;

  /// No description provided for @periodGuideTitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'生理期日記怎麼用？'**
  String get periodGuideTitle;

  /// No description provided for @periodGuideContent.
  ///
  /// In zh_Hant, this message translates to:
  /// **'① 先點選月曆上的日期。\n② 選擇「今天來了」、「仍在生理期」或「今天結束」。\n③ 勾選當天心情與身體狀態，也可以自行補充。\n④ 按下儲存，角色就能在聊天時理解你今天的狀態。\n\n預測日期會依你的歷史紀錄調整，僅供生活紀錄參考。'**
  String get periodGuideContent;

  /// No description provided for @periodGotIt.
  ///
  /// In zh_Hant, this message translates to:
  /// **'我知道了'**
  String get periodGotIt;

  /// No description provided for @periodSelectAtLeastOne.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請至少選擇一項紀錄'**
  String get periodSelectAtLeastOne;

  /// No description provided for @periodFutureDateError.
  ///
  /// In zh_Hant, this message translates to:
  /// **'未來日期不能標記生理期狀態。'**
  String get periodFutureDateError;

  /// No description provided for @periodAlreadyOngoingError.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已有一筆進行中的生理期，請先將它結束。'**
  String get periodAlreadyOngoingError;

  /// No description provided for @periodNoOngoingError.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前沒有進行中的生理期，請先選擇「今天來了」。'**
  String get periodNoOngoingError;

  /// No description provided for @periodBeforeStartError.
  ///
  /// In zh_Hant, this message translates to:
  /// **'日期不能早於本次生理期開始日。'**
  String get periodBeforeStartError;

  /// No description provided for @periodEndBeforeStartError.
  ///
  /// In zh_Hant, this message translates to:
  /// **'結束日期不能早於開始日期。'**
  String get periodEndBeforeStartError;

  /// No description provided for @periodRecordSaved.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{date}的紀錄已儲存'**
  String periodRecordSaved(String date);

  /// No description provided for @periodSaveFailed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'儲存失敗，請稍後再試'**
  String get periodSaveFailed;

  /// No description provided for @periodDeleteTitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除這次生理期紀錄？'**
  String get periodDeleteTitle;

  /// No description provided for @periodDeleteContent.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除後，週期平均與下次預測也會重新計算。'**
  String get periodDeleteContent;

  /// No description provided for @periodCancel.
  ///
  /// In zh_Hant, this message translates to:
  /// **'取消'**
  String get periodCancel;

  /// No description provided for @periodDelete.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除'**
  String get periodDelete;

  /// No description provided for @periodNoOngoing.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前沒有進行中的生理期'**
  String get periodNoOngoing;

  /// No description provided for @periodDayCount.
  ///
  /// In zh_Hant, this message translates to:
  /// **'生理期第 {count} 天'**
  String periodDayCount(int count);

  /// No description provided for @periodHelp.
  ///
  /// In zh_Hant, this message translates to:
  /// **'使用說明'**
  String get periodHelp;

  /// No description provided for @periodAverageCycle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'平均週期'**
  String get periodAverageCycle;

  /// No description provided for @periodAverageDuration.
  ///
  /// In zh_Hant, this message translates to:
  /// **'平均經期'**
  String get periodAverageDuration;

  /// No description provided for @periodDays.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{count} 天'**
  String periodDays(int count);

  /// No description provided for @periodNextPrediction.
  ///
  /// In zh_Hant, this message translates to:
  /// **'下次預測'**
  String get periodNextPrediction;

  /// No description provided for @periodCalculatedAfterRecording.
  ///
  /// In zh_Hant, this message translates to:
  /// **'紀錄後推算'**
  String get periodCalculatedAfterRecording;

  /// No description provided for @periodInsufficientData.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前資料不足，暫以 28 天週期、5 天經期推估。'**
  String get periodInsufficientData;

  /// No description provided for @periodPredictionDisclaimer.
  ///
  /// In zh_Hant, this message translates to:
  /// **'依現有紀錄推估，日期僅供生活紀錄參考。'**
  String get periodPredictionDisclaimer;

  /// No description provided for @periodStartedToday.
  ///
  /// In zh_Hant, this message translates to:
  /// **'今天來了'**
  String get periodStartedToday;

  /// No description provided for @periodStillOngoing.
  ///
  /// In zh_Hant, this message translates to:
  /// **'仍在生理期'**
  String get periodStillOngoing;

  /// No description provided for @periodEndedToday.
  ///
  /// In zh_Hant, this message translates to:
  /// **'今天結束'**
  String get periodEndedToday;

  /// No description provided for @periodDateNotReached.
  ///
  /// In zh_Hant, this message translates to:
  /// **'這天還沒到喔～'**
  String get periodDateNotReached;

  /// No description provided for @periodDateBeforeStart.
  ///
  /// In zh_Hant, this message translates to:
  /// **'這一天早於目前生理期的開始日期。'**
  String get periodDateBeforeStart;

  /// No description provided for @periodMoodOkay.
  ///
  /// In zh_Hant, this message translates to:
  /// **'還不錯'**
  String get periodMoodOkay;

  /// No description provided for @periodMoodHappy.
  ///
  /// In zh_Hant, this message translates to:
  /// **'開心'**
  String get periodMoodHappy;

  /// No description provided for @periodMoodLow.
  ///
  /// In zh_Hant, this message translates to:
  /// **'低落'**
  String get periodMoodLow;

  /// No description provided for @periodMoodUnwell.
  ///
  /// In zh_Hant, this message translates to:
  /// **'難受'**
  String get periodMoodUnwell;

  /// No description provided for @periodMoodIrritable.
  ///
  /// In zh_Hant, this message translates to:
  /// **'煩躁'**
  String get periodMoodIrritable;

  /// No description provided for @periodMoodTired.
  ///
  /// In zh_Hant, this message translates to:
  /// **'疲倦'**
  String get periodMoodTired;

  /// No description provided for @periodMoodAnxious.
  ///
  /// In zh_Hant, this message translates to:
  /// **'焦慮'**
  String get periodMoodAnxious;

  /// No description provided for @periodSymptomAbdominalPain.
  ///
  /// In zh_Hant, this message translates to:
  /// **'腹痛'**
  String get periodSymptomAbdominalPain;

  /// No description provided for @periodSymptomLowerBackPain.
  ///
  /// In zh_Hant, this message translates to:
  /// **'腰痠'**
  String get periodSymptomLowerBackPain;

  /// No description provided for @periodSymptomHeadache.
  ///
  /// In zh_Hant, this message translates to:
  /// **'頭痛'**
  String get periodSymptomHeadache;

  /// No description provided for @periodSymptomBreastTenderness.
  ///
  /// In zh_Hant, this message translates to:
  /// **'胸脹'**
  String get periodSymptomBreastTenderness;

  /// No description provided for @periodSymptomSwelling.
  ///
  /// In zh_Hant, this message translates to:
  /// **'水腫'**
  String get periodSymptomSwelling;

  /// No description provided for @periodSymptomSleepy.
  ///
  /// In zh_Hant, this message translates to:
  /// **'想睡'**
  String get periodSymptomSleepy;

  /// No description provided for @periodSymptomIncreasedAppetite.
  ///
  /// In zh_Hant, this message translates to:
  /// **'食慾增加'**
  String get periodSymptomIncreasedAppetite;

  /// No description provided for @periodSymptomDigestiveDiscomfort.
  ///
  /// In zh_Hant, this message translates to:
  /// **'腸胃不適'**
  String get periodSymptomDigestiveDiscomfort;

  /// No description provided for @periodDiaryTitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{characterName}的貼心日記'**
  String periodDiaryTitle(String characterName);

  /// No description provided for @periodLoadFailed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'讀取紀錄失敗，請稍後再試'**
  String get periodLoadFailed;

  /// No description provided for @periodWeekdaySun.
  ///
  /// In zh_Hant, this message translates to:
  /// **'日'**
  String get periodWeekdaySun;

  /// No description provided for @periodWeekdayMon.
  ///
  /// In zh_Hant, this message translates to:
  /// **'一'**
  String get periodWeekdayMon;

  /// No description provided for @periodWeekdayTue.
  ///
  /// In zh_Hant, this message translates to:
  /// **'二'**
  String get periodWeekdayTue;

  /// No description provided for @periodWeekdayWed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'三'**
  String get periodWeekdayWed;

  /// No description provided for @periodWeekdayThu.
  ///
  /// In zh_Hant, this message translates to:
  /// **'四'**
  String get periodWeekdayThu;

  /// No description provided for @periodWeekdayFri.
  ///
  /// In zh_Hant, this message translates to:
  /// **'五'**
  String get periodWeekdayFri;

  /// No description provided for @periodWeekdaySat.
  ///
  /// In zh_Hant, this message translates to:
  /// **'六'**
  String get periodWeekdaySat;

  /// No description provided for @periodSaveInstruction.
  ///
  /// In zh_Hant, this message translates to:
  /// **'選擇狀態後，請按最下方「儲存今日紀錄」才會正式保存。'**
  String get periodSaveInstruction;

  /// No description provided for @periodTodayMood.
  ///
  /// In zh_Hant, this message translates to:
  /// **'今天的心情（可複選）'**
  String get periodTodayMood;

  /// No description provided for @periodMoodDescription.
  ///
  /// In zh_Hant, this message translates to:
  /// **'這些是當天日記，不是貼到月曆上的圖示。'**
  String get periodMoodDescription;

  /// No description provided for @periodOtherMood.
  ///
  /// In zh_Hant, this message translates to:
  /// **'其他心情'**
  String get periodOtherMood;

  /// No description provided for @periodOtherMoodHint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'例如：委屈、沒安全感……'**
  String get periodOtherMoodHint;

  /// No description provided for @periodTodaySymptoms.
  ///
  /// In zh_Hant, this message translates to:
  /// **'今天的身體狀態（可複選）'**
  String get periodTodaySymptoms;

  /// No description provided for @periodOtherSymptom.
  ///
  /// In zh_Hant, this message translates to:
  /// **'其他身體狀態'**
  String get periodOtherSymptom;

  /// No description provided for @periodOtherSymptomHint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'例如：怕冷、沒有胃口……'**
  String get periodOtherSymptomHint;

  /// No description provided for @periodNoteForCharacter.
  ///
  /// In zh_Hant, this message translates to:
  /// **'想讓 {characterName} 知道的事（選填）'**
  String periodNoteForCharacter(String characterName);

  /// No description provided for @periodNoteHint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'例如：今天想安靜休息，不想被催……'**
  String get periodNoteHint;

  /// No description provided for @periodSaving.
  ///
  /// In zh_Hant, this message translates to:
  /// **'儲存中…'**
  String get periodSaving;

  /// No description provided for @periodSaveToday.
  ///
  /// In zh_Hant, this message translates to:
  /// **'儲存今日紀錄'**
  String get periodSaveToday;

  /// No description provided for @periodHistory.
  ///
  /// In zh_Hant, this message translates to:
  /// **'歷史生理期'**
  String get periodHistory;

  /// No description provided for @periodOngoing.
  ///
  /// In zh_Hant, this message translates to:
  /// **'進行中'**
  String get periodOngoing;

  /// No description provided for @periodTotalDays.
  ///
  /// In zh_Hant, this message translates to:
  /// **'共 {count} 天'**
  String periodTotalDays(int count);

  /// No description provided for @periodDeleteRecord.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除紀錄'**
  String get periodDeleteRecord;

  /// No description provided for @privateProfilePleaseSignIn.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請先登入'**
  String get privateProfilePleaseSignIn;

  /// No description provided for @privateProfileLoreLoadFailed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'記憶碎片讀取失敗：{error}'**
  String privateProfileLoreLoadFailed(String error);

  /// No description provided for @privateProfileWriteNewLore.
  ///
  /// In zh_Hant, this message translates to:
  /// **'撰寫新的記憶碎片（{count} / {limit}）'**
  String privateProfileWriteNewLore(int count, int limit);

  /// No description provided for @privateProfileNoLore.
  ///
  /// In zh_Hant, this message translates to:
  /// **'還沒有記憶碎片'**
  String get privateProfileNoLore;

  /// No description provided for @privateProfileNoLoreHint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'可以在這裡整理測試設定、故事線索與角色的重要記憶。'**
  String get privateProfileNoLoreHint;

  /// No description provided for @privateProfileUntitledLore.
  ///
  /// In zh_Hant, this message translates to:
  /// **'未命名碎片'**
  String get privateProfileUntitledLore;

  /// No description provided for @privateProfileEdit.
  ///
  /// In zh_Hant, this message translates to:
  /// **'編輯'**
  String get privateProfileEdit;

  /// No description provided for @privateProfileDelete.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除'**
  String get privateProfileDelete;

  /// No description provided for @privateProfileAddLore.
  ///
  /// In zh_Hant, this message translates to:
  /// **'新增記憶碎片'**
  String get privateProfileAddLore;

  /// No description provided for @privateProfileLoreTitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'標題'**
  String get privateProfileLoreTitle;

  /// No description provided for @privateProfileLoreTeaser.
  ///
  /// In zh_Hant, this message translates to:
  /// **'簡短提示'**
  String get privateProfileLoreTeaser;

  /// No description provided for @privateProfileLoreContent.
  ///
  /// In zh_Hant, this message translates to:
  /// **'完整內容'**
  String get privateProfileLoreContent;

  /// No description provided for @privateProfileLockLore.
  ///
  /// In zh_Hant, this message translates to:
  /// **'鎖定碎片'**
  String get privateProfileLockLore;

  /// No description provided for @privateProfileLockLoreHint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'私人角色目前只有創作者可見，此欄位仍會保留，方便角色公開後沿用。'**
  String get privateProfileLockLoreHint;

  /// No description provided for @privateProfileCancel.
  ///
  /// In zh_Hant, this message translates to:
  /// **'取消'**
  String get privateProfileCancel;

  /// No description provided for @privateProfileTitleContentRequired.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請填寫標題與內容'**
  String get privateProfileTitleContentRequired;

  /// No description provided for @privateProfileLoreAdded.
  ///
  /// In zh_Hant, this message translates to:
  /// **'記憶碎片已新增'**
  String get privateProfileLoreAdded;

  /// No description provided for @privateProfileAddFailed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'新增失敗，請稍後再試'**
  String get privateProfileAddFailed;

  /// No description provided for @privateProfilePublish.
  ///
  /// In zh_Hant, this message translates to:
  /// **'發布'**
  String get privateProfilePublish;

  /// No description provided for @privateProfileDeleteLoreTitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除記憶碎片'**
  String get privateProfileDeleteLoreTitle;

  /// No description provided for @privateProfileDeleteLoreConfirm.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確定要永久刪除這則記憶碎片嗎？'**
  String get privateProfileDeleteLoreConfirm;

  /// No description provided for @privateProfileLoreDeleted.
  ///
  /// In zh_Hant, this message translates to:
  /// **'記憶碎片已刪除'**
  String get privateProfileLoreDeleted;

  /// No description provided for @privateProfileDeleteFailed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除失敗，請稍後再試'**
  String get privateProfileDeleteFailed;

  /// No description provided for @privateProfileEditLore.
  ///
  /// In zh_Hant, this message translates to:
  /// **'編輯記憶碎片'**
  String get privateProfileEditLore;

  /// No description provided for @privateProfileSave.
  ///
  /// In zh_Hant, this message translates to:
  /// **'儲存'**
  String get privateProfileSave;

  /// No description provided for @editProfileBirthdayReminderTitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'小提醒'**
  String get editProfileBirthdayReminderTitle;

  /// No description provided for @editProfileBirthdayReminderContent.
  ///
  /// In zh_Hant, this message translates to:
  /// **'生日將影響角色生日祝福、生日禮物及相關活動。\n\n建議確認生日後再完成設定，\n以免影響後續生日獎勵。'**
  String get editProfileBirthdayReminderContent;

  /// No description provided for @editProfileGotIt.
  ///
  /// In zh_Hant, this message translates to:
  /// **'知道了'**
  String get editProfileGotIt;

  /// No description provided for @editProfileBirthdayConfirmTitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確認生日'**
  String get editProfileBirthdayConfirmTitle;

  /// No description provided for @editProfileBirthdayConfirmContent.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請確認生日是否正確。\n\n生日將用於生日祝福、生日禮物及相關活動。\n\n為避免生日獎勵遭到重複領取，生日完成設定後將無法再次修改。\n\n是否確定使用這個生日？'**
  String get editProfileBirthdayConfirmContent;

  /// No description provided for @editProfileReturnToEdit.
  ///
  /// In zh_Hant, this message translates to:
  /// **'返回修改'**
  String get editProfileReturnToEdit;

  /// No description provided for @editProfileConfirmSetting.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確認設定'**
  String get editProfileConfirmSetting;

  /// No description provided for @editProfileDefaultNickname.
  ///
  /// In zh_Hant, this message translates to:
  /// **'初識的旅人'**
  String get editProfileDefaultNickname;

  /// No description provided for @editProfileNoChanges.
  ///
  /// In zh_Hant, this message translates to:
  /// **'沒有需要儲存的變更'**
  String get editProfileNoChanges;

  /// No description provided for @editProfileCreateFailed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'建立資料失敗：{error}'**
  String editProfileCreateFailed(String error);

  /// No description provided for @editProfileAvatarNumber.
  ///
  /// In zh_Hant, this message translates to:
  /// **'頭像 {number}'**
  String editProfileAvatarNumber(int number);

  /// No description provided for @editProfileImageSelectionFailed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'選擇圖片失敗，請重新選擇一張圖片'**
  String get editProfileImageSelectionFailed;

  /// No description provided for @editProfileCancel.
  ///
  /// In zh_Hant, this message translates to:
  /// **'取消'**
  String get editProfileCancel;

  /// No description provided for @editProfileConfirm.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確定'**
  String get editProfileConfirm;

  /// No description provided for @editProfileImageProcessingFailed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'圖片處理失敗，請重新選擇一張圖片'**
  String get editProfileImageProcessingFailed;

  /// No description provided for @editProfileLoadFailed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'載入資料失敗：{error}'**
  String editProfileLoadFailed(String error);

  /// No description provided for @editProfileBioLabel.
  ///
  /// In zh_Hant, this message translates to:
  /// **'自我介紹'**
  String get editProfileBioLabel;

  /// No description provided for @editProfileBioHelper.
  ///
  /// In zh_Hant, this message translates to:
  /// **'簡單介紹自己或你的創作風格'**
  String get editProfileBioHelper;

  /// No description provided for @editProfileBioHint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'例如：喜歡創作奇幻、病嬌與沉浸式戀愛角色。'**
  String get editProfileBioHint;

  /// No description provided for @editProfileUserNotFound.
  ///
  /// In zh_Hant, this message translates to:
  /// **'找不到使用者'**
  String get editProfileUserNotFound;

  /// No description provided for @editProfileGenerateIdFailed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'產生玩家 ID 失敗，請再試一次'**
  String get editProfileGenerateIdFailed;

  /// No description provided for @editProfileSignedInUserNotFound.
  ///
  /// In zh_Hant, this message translates to:
  /// **'找不到目前登入的使用者'**
  String get editProfileSignedInUserNotFound;

  /// No description provided for @editProfileAvatarReadFailed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'讀取頭像失敗，狀態碼：{statusCode}'**
  String editProfileAvatarReadFailed(int statusCode);

  /// No description provided for @editProfileAvatarFileNotFound.
  ///
  /// In zh_Hant, this message translates to:
  /// **'找不到選取的頭像檔案：{path}'**
  String editProfileAvatarFileNotFound(String path);

  /// No description provided for @editProfileAvatarEmpty.
  ///
  /// In zh_Hant, this message translates to:
  /// **'頭像圖片資料是空的'**
  String get editProfileAvatarEmpty;

  /// No description provided for @chatPageSendFailed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'送出失敗，請稍後再試'**
  String get chatPageSendFailed;

  /// No description provided for @chatPageRegenerateFailed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'重新生成失敗，原本的訊息已保留，請再試一次。'**
  String get chatPageRegenerateFailed;

  /// No description provided for @chatPageRegenerating.
  ///
  /// In zh_Hant, this message translates to:
  /// **'正在重新思考...'**
  String get chatPageRegenerating;

  /// No description provided for @chatPageThinkingTooLong.
  ///
  /// In zh_Hant, this message translates to:
  /// **'他似乎在沉思，請稍後再試……'**
  String get chatPageThinkingTooLong;

  /// No description provided for @chatPageAlreadyReplying.
  ///
  /// In zh_Hant, this message translates to:
  /// **'他正在回覆中，請稍候一下，不要重複送出'**
  String get chatPageAlreadyReplying;

  /// No description provided for @chatPageMediaUploadFailed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'媒體上傳失敗，請再試一次'**
  String get chatPageMediaUploadFailed;

  /// No description provided for @chatPageReportReceived.
  ///
  /// In zh_Hant, this message translates to:
  /// **'感謝你的回報，我們會盡快確認'**
  String get chatPageReportReceived;

  /// No description provided for @chatPageMessagesDeleted.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已成功刪除 {count} 則訊息'**
  String chatPageMessagesDeleted(int count);

  /// No description provided for @chatPageSelectPhotoFailed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'無法選擇照片：{error}'**
  String chatPageSelectPhotoFailed(String error);

  /// No description provided for @chatPageRecordingNotFound.
  ///
  /// In zh_Hant, this message translates to:
  /// **'找不到錄音檔案'**
  String get chatPageRecordingNotFound;

  /// No description provided for @chatPageRecordingEmpty.
  ///
  /// In zh_Hant, this message translates to:
  /// **'錄音檔案是空的'**
  String get chatPageRecordingEmpty;

  /// No description provided for @chatPageAudioPlaybackFailed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'播放音訊失敗：{error}'**
  String chatPageAudioPlaybackFailed(String error);

  /// No description provided for @chatPageMicrophonePermissionRequired.
  ///
  /// In zh_Hant, this message translates to:
  /// **'需要麥克風權限才能錄音'**
  String get chatPageMicrophonePermissionRequired;

  /// No description provided for @chatPageStartRecordingFailed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'無法開始錄音：{error}'**
  String chatPageStartRecordingFailed(String error);

  /// No description provided for @chatPageRecordingCreationFailed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'錄音檔案建立失敗，請重新錄製'**
  String get chatPageRecordingCreationFailed;

  /// No description provided for @chatPageRecordingFailed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'錄音失敗：{error}'**
  String chatPageRecordingFailed(String error);

  /// No description provided for @chatPageRecordingNotFoundRetry.
  ///
  /// In zh_Hant, this message translates to:
  /// **'找不到錄音檔案，請重新錄製'**
  String get chatPageRecordingNotFoundRetry;

  /// No description provided for @chatPageRecordingEmptyRetry.
  ///
  /// In zh_Hant, this message translates to:
  /// **'錄音檔案是空的，請重新錄製'**
  String get chatPageRecordingEmptyRetry;

  /// No description provided for @chatPageNoRecordingToSend.
  ///
  /// In zh_Hant, this message translates to:
  /// **'沒有可傳送的錄音'**
  String get chatPageNoRecordingToSend;

  /// No description provided for @chatPagePointCost.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{count} 點'**
  String chatPagePointCost(int count);

  /// No description provided for @chatPageVoiceUploading.
  ///
  /// In zh_Hant, this message translates to:
  /// **'語音上傳中……'**
  String get chatPageVoiceUploading;

  /// No description provided for @chatPageChangeWatermarkColor.
  ///
  /// In zh_Hant, this message translates to:
  /// **'更換浮水印顏色'**
  String get chatPageChangeWatermarkColor;

  /// No description provided for @chatPageMinutesSeconds.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{minutes} 分 {seconds} 秒'**
  String chatPageMinutesSeconds(int minutes, int seconds);

  /// No description provided for @chatPageSeconds.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{seconds} 秒'**
  String chatPageSeconds(int seconds);

  /// No description provided for @characterEditSelectSupportingCharacter.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請選擇配角。'**
  String get characterEditSelectSupportingCharacter;

  /// No description provided for @characterEditSelectGender.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請選擇角色性別。'**
  String get characterEditSelectGender;

  /// No description provided for @characterEditCharacterSettings.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色設定'**
  String get characterEditCharacterSettings;

  /// No description provided for @characterEditWorldview.
  ///
  /// In zh_Hant, this message translates to:
  /// **'世界觀'**
  String get characterEditWorldview;

  /// No description provided for @characterEditSettingsMinLength.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色設定至少需要填寫 10 字。'**
  String get characterEditSettingsMinLength;

  /// No description provided for @characterEditWorldviewMinLength.
  ///
  /// In zh_Hant, this message translates to:
  /// **'世界觀至少需要填寫 20 字。'**
  String get characterEditWorldviewMinLength;

  /// No description provided for @characterEditSupportingCharacters.
  ///
  /// In zh_Hant, this message translates to:
  /// **'配角'**
  String get characterEditSupportingCharacters;

  /// No description provided for @characterEditCharacterImage.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色圖片'**
  String get characterEditCharacterImage;

  /// No description provided for @characterEditWorldviewHint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'描述世界背景、歷史、時代、地區、勢力、制度、科技、魔法與世界規則。'**
  String get characterEditWorldviewHint;

  /// No description provided for @characterEditSettingsHint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'描述角色個性、價值觀、思考方式、情緒反應、行為習慣、說話方式與核心信念。'**
  String get characterEditSettingsHint;

  /// No description provided for @characterEditUnknownCharacter.
  ///
  /// In zh_Hant, this message translates to:
  /// **'未知角色'**
  String get characterEditUnknownCharacter;

  /// No description provided for @characterEditEditSupportingCharacter.
  ///
  /// In zh_Hant, this message translates to:
  /// **'編輯配角'**
  String get characterEditEditSupportingCharacter;

  /// No description provided for @characterEditAddSupportingCharacter.
  ///
  /// In zh_Hant, this message translates to:
  /// **'新增配角'**
  String get characterEditAddSupportingCharacter;

  /// No description provided for @characterEditSupportingCharacterName.
  ///
  /// In zh_Hant, this message translates to:
  /// **'配角名稱'**
  String get characterEditSupportingCharacterName;

  /// No description provided for @characterEditGender.
  ///
  /// In zh_Hant, this message translates to:
  /// **'性別'**
  String get characterEditGender;

  /// No description provided for @characterEditMale.
  ///
  /// In zh_Hant, this message translates to:
  /// **'男性'**
  String get characterEditMale;

  /// No description provided for @characterEditFemale.
  ///
  /// In zh_Hant, this message translates to:
  /// **'女性'**
  String get characterEditFemale;

  /// No description provided for @characterEditOther.
  ///
  /// In zh_Hant, this message translates to:
  /// **'其他'**
  String get characterEditOther;

  /// No description provided for @characterEditAge.
  ///
  /// In zh_Hant, this message translates to:
  /// **'年齡'**
  String get characterEditAge;

  /// No description provided for @characterEditIdentityOccupation.
  ///
  /// In zh_Hant, this message translates to:
  /// **'身分／職業'**
  String get characterEditIdentityOccupation;

  /// No description provided for @characterEditRelationshipWithMain.
  ///
  /// In zh_Hant, this message translates to:
  /// **'與主角色的關係'**
  String get characterEditRelationshipWithMain;

  /// No description provided for @characterEditRelationshipHint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'描述與主角色的過往、立場、情感、秘密與目前關係。'**
  String get characterEditRelationshipHint;

  /// No description provided for @characterEditCharacterProfile.
  ///
  /// In zh_Hant, this message translates to:
  /// **'人物設定'**
  String get characterEditCharacterProfile;

  /// No description provided for @characterEditCharacterProfileHint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'描述個性、外貌、習慣、價值觀、能力、喜好、地雷與重要經歷。'**
  String get characterEditCharacterProfileHint;

  /// No description provided for @characterEditSpeakingStyle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'說話語氣'**
  String get characterEditSpeakingStyle;

  /// No description provided for @characterEditSpeakingStyleHint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'例如：語速快、愛吐槽、說話直接。'**
  String get characterEditSpeakingStyleHint;

  /// No description provided for @characterEditSupportingNameRequired.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請填寫配角名稱。'**
  String get characterEditSupportingNameRequired;

  /// No description provided for @characterEditSupportingGenderRequired.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請選擇配角性別。'**
  String get characterEditSupportingGenderRequired;

  /// No description provided for @characterEditProfileRequired.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請填寫人物設定。'**
  String get characterEditProfileRequired;

  /// No description provided for @characterEditRelationshipTooLong.
  ///
  /// In zh_Hant, this message translates to:
  /// **'與主角色的關係已超過 1,500 字。'**
  String get characterEditRelationshipTooLong;

  /// No description provided for @characterEditProfileTooLong.
  ///
  /// In zh_Hant, this message translates to:
  /// **'人物設定已超過 1,500 字。'**
  String get characterEditProfileTooLong;

  /// No description provided for @characterEditSave.
  ///
  /// In zh_Hant, this message translates to:
  /// **'儲存'**
  String get characterEditSave;

  /// No description provided for @characterEditAdd.
  ///
  /// In zh_Hant, this message translates to:
  /// **'新增'**
  String get characterEditAdd;

  /// No description provided for @creatorProfileNoBio.
  ///
  /// In zh_Hant, this message translates to:
  /// **'尚未填寫自我介紹'**
  String get creatorProfileNoBio;

  /// No description provided for @creatorProfileNoBioHint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'這位創作者還沒有留下介紹。'**
  String get creatorProfileNoBioHint;

  /// No description provided for @creatorProfileNoCreatorMoments.
  ///
  /// In zh_Hant, this message translates to:
  /// **'創作者還沒有發布動態'**
  String get creatorProfileNoCreatorMoments;

  /// No description provided for @creatorProfileNoCreatorMomentsHint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'以創作者本人身分發布的公開內容會顯示在這裡。'**
  String get creatorProfileNoCreatorMomentsHint;

  /// No description provided for @creatorProfileNoCharacterMoments.
  ///
  /// In zh_Hant, this message translates to:
  /// **'旗下角色還沒有發布動態'**
  String get creatorProfileNoCharacterMoments;

  /// No description provided for @creatorProfileNoCharacterMomentsHint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'旗下公開角色發布的內容會顯示在這裡。'**
  String get creatorProfileNoCharacterMomentsHint;

  /// No description provided for @creatorProfileNoPublicMoments.
  ///
  /// In zh_Hant, this message translates to:
  /// **'還沒有公開動態'**
  String get creatorProfileNoPublicMoments;

  /// No description provided for @creatorProfileNoPublicMomentsHint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'創作者本人與旗下角色發布的公開動態會顯示在這裡。'**
  String get creatorProfileNoPublicMomentsHint;

  /// No description provided for @creatorProfilePublicWorks.
  ///
  /// In zh_Hant, this message translates to:
  /// **'公開作品'**
  String get creatorProfilePublicWorks;

  /// No description provided for @creatorProfileLikesReceived.
  ///
  /// In zh_Hant, this message translates to:
  /// **'獲得喜歡'**
  String get creatorProfileLikesReceived;

  /// No description provided for @creatorProfileFollow.
  ///
  /// In zh_Hant, this message translates to:
  /// **'追蹤'**
  String get creatorProfileFollow;

  /// No description provided for @creatorProfileFollowing.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已追蹤'**
  String get creatorProfileFollowing;

  /// No description provided for @creatorProfileUnfollowed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已取消追蹤'**
  String get creatorProfileUnfollowed;

  /// No description provided for @creatorProfileFollowedCreator.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已追蹤 {creatorName}'**
  String creatorProfileFollowedCreator(String creatorName);

  /// No description provided for @creatorProfileOperationFailed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'操作失敗，請稍後再試'**
  String get creatorProfileOperationFailed;

  /// No description provided for @creatorProfileWorksLoadFailed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'讀取作品失敗：{error}'**
  String creatorProfileWorksLoadFailed(String error);

  /// No description provided for @characterProfileShareInvitation.
  ///
  /// In zh_Hant, this message translates to:
  /// **'一封來自《戀戀拾光》的相遇邀請'**
  String get characterProfileShareInvitation;

  /// No description provided for @characterProfileShareCreator.
  ///
  /// In zh_Hant, this message translates to:
  /// **'創作者：{creatorName}'**
  String characterProfileShareCreator(String creatorName);

  /// No description provided for @characterProfileShareMessage.
  ///
  /// In zh_Hant, this message translates to:
  /// **'在《戀戀拾光》搜尋「{characterName}」，開始這段只屬於你們的故事。'**
  String characterProfileShareMessage(String characterName);

  /// No description provided for @characterProfileInvitationLabel.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色邀請卡'**
  String get characterProfileInvitationLabel;

  /// No description provided for @characterProfileCardCreator.
  ///
  /// In zh_Hant, this message translates to:
  /// **'創作者  {creatorName}'**
  String characterProfileCardCreator(String creatorName);

  /// No description provided for @characterProfileCardSearchHint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'搜尋角色，開始相遇'**
  String get characterProfileCardSearchHint;

  /// No description provided for @characterProfileScanToDownload.
  ///
  /// In zh_Hant, this message translates to:
  /// **'掃描下載'**
  String get characterProfileScanToDownload;

  /// No description provided for @characterProfileShareTitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'分享角色「{characterName}」'**
  String characterProfileShareTitle(String characterName);

  /// No description provided for @characterProfileShareSubject.
  ///
  /// In zh_Hant, this message translates to:
  /// **'來《戀戀拾光》認識 {characterName}'**
  String characterProfileShareSubject(String characterName);

  /// No description provided for @characterProfileShareFailed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'邀請卡產生失敗，請稍後再試'**
  String get characterProfileShareFailed;

  /// No description provided for @characterProfilePrivateShareUnavailable.
  ///
  /// In zh_Hant, this message translates to:
  /// **'私人角色目前無法分享'**
  String get characterProfilePrivateShareUnavailable;

  /// No description provided for @characterProfileShareCard.
  ///
  /// In zh_Hant, this message translates to:
  /// **'分享邀請卡'**
  String get characterProfileShareCard;

  /// No description provided for @characterProfileShareCharacter.
  ///
  /// In zh_Hant, this message translates to:
  /// **'分享角色'**
  String get characterProfileShareCharacter;

  /// No description provided for @characterProfileReportCharacter.
  ///
  /// In zh_Hant, this message translates to:
  /// **'檢舉角色'**
  String get characterProfileReportCharacter;

  /// No description provided for @characterProfileTranslate.
  ///
  /// In zh_Hant, this message translates to:
  /// **'翻譯'**
  String get characterProfileTranslate;

  /// No description provided for @loginMethodInfoTooltip.
  ///
  /// In zh_Hant, this message translates to:
  /// **'登入方式說明'**
  String get loginMethodInfoTooltip;

  /// No description provided for @characterEditCoreSetting.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色核心設定'**
  String get characterEditCoreSetting;

  /// No description provided for @characterEditCoreSettingHint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請描述角色的個性、行為模式、待人互動方式及說話語氣。\n\n例如：他外表冷淡寡言，實際十分細心。與陌生人保持距離，面對喜歡的人會用行動照顧對方，說話簡短直接，不會使用過度甜膩或輕浮的稱呼。'**
  String get characterEditCoreSettingHint;

  /// No description provided for @characterEditNameDescription.
  ///
  /// In zh_Hant, this message translates to:
  /// **'這是角色公開顯示的名稱，完成建立後系統會自動產生角色用戶名。'**
  String get characterEditNameDescription;

  /// No description provided for @characterEditNameHint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請輸入角色名稱'**
  String get characterEditNameHint;

  /// No description provided for @characterEditAgeDescription.
  ///
  /// In zh_Hant, this message translates to:
  /// **'設定角色的年齡，也可以依世界觀填寫外表年齡。'**
  String get characterEditAgeDescription;

  /// No description provided for @characterEditAgeHint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'例如：25'**
  String get characterEditAgeHint;

  /// No description provided for @characterEditOccupationDescription.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色目前的身分或職業，例如學生、醫生、騎士或企業家。'**
  String get characterEditOccupationDescription;

  /// No description provided for @characterEditBirthdayDescription.
  ///
  /// In zh_Hant, this message translates to:
  /// **'設定角色的生日，可填寫四位數或使用斜線分隔月份與日期。'**
  String get characterEditBirthdayDescription;

  /// No description provided for @characterEditBirthdayHint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'例如：0825 或 08/25'**
  String get characterEditBirthdayHint;

  /// No description provided for @characterEditHeightDescription.
  ///
  /// In zh_Hant, this message translates to:
  /// **'設定角色的身高，單位為公分。'**
  String get characterEditHeightDescription;

  /// No description provided for @characterEditHeightHint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'例如：182'**
  String get characterEditHeightHint;

  /// No description provided for @characterEditGenderDescription.
  ///
  /// In zh_Hant, this message translates to:
  /// **'系統會依照角色性別使用合適的代名詞。'**
  String get characterEditGenderDescription;

  /// No description provided for @characterEditAppearanceDescription.
  ///
  /// In zh_Hant, this message translates to:
  /// **'描述角色的五官、髮型、穿著與其他外貌特徵。'**
  String get characterEditAppearanceDescription;

  /// No description provided for @characterEditPlayerIdentityDescription.
  ///
  /// In zh_Hant, this message translates to:
  /// **'設定玩家在故事中的身分，例如助理、同學或青梅竹馬。'**
  String get characterEditPlayerIdentityDescription;

  /// No description provided for @characterEditWorldviewDescription.
  ///
  /// In zh_Hant, this message translates to:
  /// **'描述故事發生的時代、地點、社會背景與特殊規則。此內容將公開顯示於角色頁的「角色簡介」，請避免填寫不希望玩家提前得知的秘密或劇情。'**
  String get characterEditWorldviewDescription;

  /// No description provided for @characterEditStorySummaryDescription.
  ///
  /// In zh_Hant, this message translates to:
  /// **'用一句話簡短介紹這段故事，方便快速了解角色情境。'**
  String get characterEditStorySummaryDescription;

  /// No description provided for @characterEditStorySummaryHint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'例如：與冷面醫生從契約關係開始的戀愛故事'**
  String get characterEditStorySummaryHint;

  /// No description provided for @characterEditInitialStoryDescription.
  ///
  /// In zh_Hant, this message translates to:
  /// **'玩家第一次進入聊天室時，會先看到的故事情境。'**
  String get characterEditInitialStoryDescription;

  /// No description provided for @characterEditFirstLineDescription.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色第一次見到玩家時說出的第一句話。'**
  String get characterEditFirstLineDescription;

  /// No description provided for @characterEditCustomStatusBar.
  ///
  /// In zh_Hant, this message translates to:
  /// **'劇情狀態欄（選填）'**
  String get characterEditCustomStatusBar;

  /// No description provided for @characterEditCustomStatusBarDescription.
  ///
  /// In zh_Hant, this message translates to:
  /// **'僅套用於劇情模式與沉浸模式。可設定回覆結尾固定顯示的角色狀態、地點、服裝或關係資訊；留空時不會產生狀態欄。'**
  String get characterEditCustomStatusBarDescription;

  /// No description provided for @characterProfileCharacterIntro.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色簡介'**
  String get characterProfileCharacterIntro;

  /// No description provided for @characterProfileNoIntroduction.
  ///
  /// In zh_Hant, this message translates to:
  /// **'創作者尚未填寫角色簡介'**
  String get characterProfileNoIntroduction;

  /// No description provided for @characterProfileViewMore.
  ///
  /// In zh_Hant, this message translates to:
  /// **'查看更多'**
  String get characterProfileViewMore;

  /// No description provided for @characterProfileCollapse.
  ///
  /// In zh_Hant, this message translates to:
  /// **'收起來'**
  String get characterProfileCollapse;

  /// No description provided for @characterEditSelectedTagOrder.
  ///
  /// In zh_Hant, this message translates to:
  /// **'拖曳已選標籤以調整顯示順序'**
  String get characterEditSelectedTagOrder;

  /// No description provided for @mailActivityGiftFallback.
  ///
  /// In zh_Hant, this message translates to:
  /// **'活動禮物'**
  String get mailActivityGiftFallback;

  /// No description provided for @mailFilterAll.
  ///
  /// In zh_Hant, this message translates to:
  /// **'全部'**
  String get mailFilterAll;

  /// No description provided for @mailFilterCollected.
  ///
  /// In zh_Hant, this message translates to:
  /// **'珍藏'**
  String get mailFilterCollected;

  /// No description provided for @mailCollectedEmptyTitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前還沒有收藏信件'**
  String get mailCollectedEmptyTitle;

  /// No description provided for @mailCollectedEmptyHint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'打開想珍藏的信件，點擊右上角收藏即可。'**
  String get mailCollectedEmptyHint;

  /// No description provided for @mailQixiLimitedBadge.
  ///
  /// In zh_Hant, this message translates to:
  /// **'七夕限定'**
  String get mailQixiLimitedBadge;

  /// No description provided for @mailQixiThreeDayPromise.
  ///
  /// In zh_Hant, this message translates to:
  /// **'戀戀七夕・三日之約'**
  String get mailQixiThreeDayPromise;

  /// No description provided for @mailQixiFromCharacter.
  ///
  /// In zh_Hant, this message translates to:
  /// **'來自 {characterName} 的七夕信'**
  String mailQixiFromCharacter(String characterName);

  /// No description provided for @mailFromCharacter.
  ///
  /// In zh_Hant, this message translates to:
  /// **'來自 {characterName}'**
  String mailFromCharacter(String characterName);

  /// No description provided for @mailQixiCollectionLabel.
  ///
  /// In zh_Hant, this message translates to:
  /// **'2026 七夕限定收藏'**
  String get mailQixiCollectionLabel;

  /// No description provided for @mailShareGenerating.
  ///
  /// In zh_Hant, this message translates to:
  /// **'正在製作分享圖片……'**
  String get mailShareGenerating;

  /// No description provided for @mailShareQixiMessage.
  ///
  /// In zh_Hant, this message translates to:
  /// **'我收到了 {characterName} 寫來的七夕限定信'**
  String mailShareQixiMessage(String characterName);

  /// No description provided for @mailShareDefaultMessage.
  ///
  /// In zh_Hant, this message translates to:
  /// **'來自《戀戀拾光》的信件'**
  String get mailShareDefaultMessage;

  /// No description provided for @mailShareImageFailed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'分享圖片產生失敗，請稍後再試'**
  String get mailShareImageFailed;

  /// No description provided for @mailCollectedSuccess.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已收藏這封信'**
  String get mailCollectedSuccess;

  /// No description provided for @mailCollectedCancelled.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已取消收藏'**
  String get mailCollectedCancelled;

  /// No description provided for @mailCollectedUpdateFailed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'收藏狀態更新失敗，請稍後再試'**
  String get mailCollectedUpdateFailed;

  /// No description provided for @mailRemoveCollectionTooltip.
  ///
  /// In zh_Hant, this message translates to:
  /// **'取消收藏'**
  String get mailRemoveCollectionTooltip;

  /// No description provided for @mailAddCollectionTooltip.
  ///
  /// In zh_Hant, this message translates to:
  /// **'收藏信件'**
  String get mailAddCollectionTooltip;

  /// No description provided for @mailShareTooltip.
  ///
  /// In zh_Hant, this message translates to:
  /// **'分享信件'**
  String get mailShareTooltip;

  /// No description provided for @mailQixiDayNumber.
  ///
  /// In zh_Hant, this message translates to:
  /// **'第 {day} 日'**
  String mailQixiDayNumber(int day);

  /// No description provided for @mailQixiDetailTitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'七夕限定信件'**
  String get mailQixiDetailTitle;

  /// No description provided for @mailQixiShareTooltip.
  ///
  /// In zh_Hant, this message translates to:
  /// **'分享七夕信件'**
  String get mailQixiShareTooltip;

  /// No description provided for @qixiMaxThreeFriends.
  ///
  /// In zh_Hant, this message translates to:
  /// **'本次活動最多只能選擇 3 位好友角色'**
  String get qixiMaxThreeFriends;

  /// No description provided for @qixiLoginRequired.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請先登入後再參加七夕活動'**
  String get qixiLoginRequired;

  /// No description provided for @qixiOutsideEventPeriod.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前不在七夕活動期間'**
  String get qixiOutsideEventPeriod;

  /// No description provided for @qixiSelectAtLeastOne.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請先選擇至少一位好友角色'**
  String get qixiSelectAtLeastOne;

  /// No description provided for @qixiMysteryCharacter.
  ///
  /// In zh_Hant, this message translates to:
  /// **'神秘角色'**
  String get qixiMysteryCharacter;

  /// No description provided for @qixiOpeningStory.
  ///
  /// In zh_Hant, this message translates to:
  /// **'（七夕將近，沉睡在夜色深處的星河悄然甦醒。散落的星光沿著天際緩緩匯聚，像是在等待兩個願意赴約的人，寫下彼此的名字。）\n\n（傳說，鵲橋只會為真正想要相見的人亮起。當你與「{characterName}」的名字同時出現在星河之上，一道微光穿過夜幕，落進這間只屬於你們的聊天室。）\n\n（從此刻起，你們擁有了一場「七夕三日之約」。不必連續，也不必刻意準備盛大的告白；只要在活動期間，選擇三個不同的日子回到這裡，與對方分享一句問候、一段心情，或一件今天發生的小事。）\n\n（每一次成功相遇，都會讓鵲橋上的一點星光亮起。當三日星光全部點亮，這些散落在對話裡的心意與回憶，將在第三個完成日結束後，化為一封只寫給你的七夕限定信件。）\n\n（此刻，第一縷星光已經落下。鵲橋的另一端，「{characterName}」似乎也收到了這場約定。）\n\n——七夕三日之約，現在開始。'**
  String qixiOpeningStory(String characterName);

  /// No description provided for @qixiRoomOpenedLastMessage.
  ///
  /// In zh_Hant, this message translates to:
  /// **'七夕三日之約已開啟'**
  String get qixiRoomOpenedLastMessage;

  /// No description provided for @qixiCompanionSlotsFull.
  ///
  /// In zh_Hant, this message translates to:
  /// **'七夕同行名額已經選滿了'**
  String get qixiCompanionSlotsFull;

  /// No description provided for @qixiSingleRoomOpened.
  ///
  /// In zh_Hant, this message translates to:
  /// **'七夕專屬聊天室已開啟'**
  String get qixiSingleRoomOpened;

  /// No description provided for @qixiMultipleRoomsOpened.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{count} 間七夕專屬聊天室已開啟'**
  String qixiMultipleRoomsOpened(int count);

  /// No description provided for @qixiCreateRoomFailed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'建立七夕聊天室失敗，請稍後再試'**
  String get qixiCreateRoomFailed;

  /// No description provided for @qixiEventStartsAt.
  ///
  /// In zh_Hant, this message translates to:
  /// **'活動將於 8/19 00:00 開始'**
  String get qixiEventStartsAt;

  /// No description provided for @qixiEventActiveUntil.
  ///
  /// In zh_Hant, this message translates to:
  /// **'活動進行中・8/26 23:59 截止'**
  String get qixiEventActiveUntil;

  /// No description provided for @qixiEventEnded.
  ///
  /// In zh_Hant, this message translates to:
  /// **'本次七夕活動已結束'**
  String get qixiEventEnded;

  /// No description provided for @qixiEventHeroTitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'戀戀七夕・與你共赴鵲橋'**
  String get qixiEventHeroTitle;

  /// No description provided for @qixiCharacterSelected.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已選定'**
  String get qixiCharacterSelected;

  /// No description provided for @qixiFriendListLoadFailed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'好友名單讀取失敗，請稍後再試'**
  String get qixiFriendListLoadFailed;

  /// No description provided for @qixiNoFriendCharacters.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前還沒有好友角色'**
  String get qixiNoFriendCharacters;

  /// No description provided for @qixiNoFriendCharactersHint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'先去邂逅喜歡的角色，再回來共赴鵲橋吧！'**
  String get qixiNoFriendCharactersHint;

  /// No description provided for @qixiLoadingCharacter.
  ///
  /// In zh_Hant, this message translates to:
  /// **'正在讀取角色資料……'**
  String get qixiLoadingCharacter;

  /// No description provided for @qixiEventPageTitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'七夕限定活動'**
  String get qixiEventPageTitle;

  /// No description provided for @qixiEventRules.
  ///
  /// In zh_Hant, this message translates to:
  /// **'活動期間任選 3 個不同日期，在七夕限定聊天室傳送訊息並成功收到角色回覆，即可點亮三日星光。限定信件將於第三個完成日結束後寄出。活動日期與每日進度均以台灣時間（UTC+8）為準。'**
  String get qixiEventRules;

  /// No description provided for @qixiSelectCompanions.
  ///
  /// In zh_Hant, this message translates to:
  /// **'選擇同行角色（{count}/3）'**
  String qixiSelectCompanions(int count);

  /// No description provided for @qixiSelectionLockedHint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'最多可選擇 3 位已添加好友的角色；選定後不可更換。'**
  String get qixiSelectionLockedHint;

  /// No description provided for @qixiConfirmCompanions.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確認同行角色'**
  String get qixiConfirmCompanions;

  /// No description provided for @encounterDailyQuote1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'今天，也許會遇見新的故事。'**
  String get encounterDailyQuote1;

  /// No description provided for @encounterDailyQuote2.
  ///
  /// In zh_Hant, this message translates to:
  /// **'今天，讓心動先開口。'**
  String get encounterDailyQuote2;

  /// No description provided for @encounterDailyQuote3.
  ///
  /// In zh_Hant, this message translates to:
  /// **'今天，也許有人正等著與你相遇。'**
  String get encounterDailyQuote3;

  /// No description provided for @encounterDailyQuote4.
  ///
  /// In zh_Hant, this message translates to:
  /// **'今天，試著走進一段新的故事。'**
  String get encounterDailyQuote4;

  /// No description provided for @encounterDailyQuote5.
  ///
  /// In zh_Hant, this message translates to:
  /// **'今天，會遇見怎樣的心動呢？'**
  String get encounterDailyQuote5;

  /// No description provided for @encounterDailyQuote6.
  ///
  /// In zh_Hant, this message translates to:
  /// **'今天，也替自己留一點期待。'**
  String get encounterDailyQuote6;

  /// No description provided for @encounterDailyQuote7.
  ///
  /// In zh_Hant, this message translates to:
  /// **'今天，新的相遇正在發生。'**
  String get encounterDailyQuote7;

  /// No description provided for @encounterDailyQuote8.
  ///
  /// In zh_Hant, this message translates to:
  /// **'今天，也許命運會帶來一點驚喜。'**
  String get encounterDailyQuote8;

  /// No description provided for @encounterDailyQuote9.
  ///
  /// In zh_Hant, this message translates to:
  /// **'今天，讓一場相遇慢慢開始。'**
  String get encounterDailyQuote9;

  /// No description provided for @encounterDailyQuote10.
  ///
  /// In zh_Hant, this message translates to:
  /// **'今天，也許會有人讓你停下腳步。'**
  String get encounterDailyQuote10;

  /// No description provided for @encounterDailyQuote11.
  ///
  /// In zh_Hant, this message translates to:
  /// **'今天，想遇見什麼樣的人？'**
  String get encounterDailyQuote11;

  /// No description provided for @encounterDailyQuote12.
  ///
  /// In zh_Hant, this message translates to:
  /// **'今天，別錯過悄悄靠近的緣分。'**
  String get encounterDailyQuote12;

  /// No description provided for @encounterJoinedToday.
  ///
  /// In zh_Hant, this message translates to:
  /// **'今天加入戀戀拾光'**
  String get encounterJoinedToday;

  /// No description provided for @encounterPopularChats.
  ///
  /// In zh_Hant, this message translates to:
  /// **'最近很多人在聊天'**
  String get encounterPopularChats;

  /// No description provided for @qixiBannerActiveUntil.
  ///
  /// In zh_Hant, this message translates to:
  /// **'限時開啟・8/26 23:59 截止'**
  String get qixiBannerActiveUntil;

  /// No description provided for @qixiBannerStartsAt.
  ///
  /// In zh_Hant, this message translates to:
  /// **'8/19 限定開啟'**
  String get qixiBannerStartsAt;

  /// No description provided for @encounterRecentlyArrived.
  ///
  /// In zh_Hant, this message translates to:
  /// **'最近來到戀戀拾光'**
  String get encounterRecentlyArrived;

  /// No description provided for @encounterRecentlyArrivedPlain.
  ///
  /// In zh_Hant, this message translates to:
  /// **'最近來到戀戀拾光'**
  String get encounterRecentlyArrivedPlain;

  /// No description provided for @encounterViewMore.
  ///
  /// In zh_Hant, this message translates to:
  /// **'查看更多'**
  String get encounterViewMore;

  /// No description provided for @encounterLovePrompt.
  ///
  /// In zh_Hant, this message translates to:
  /// **'今天想談什麼戀愛？'**
  String get encounterLovePrompt;

  /// No description provided for @encounterNoCharacters.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前還沒有角色'**
  String get encounterNoCharacters;

  /// No description provided for @encounterAllLoveTags.
  ///
  /// In zh_Hant, this message translates to:
  /// **'全部戀愛標籤'**
  String get encounterAllLoveTags;

  /// No description provided for @chatQixiLetterSent.
  ///
  /// In zh_Hant, this message translates to:
  /// **'限定信件已寄出'**
  String get chatQixiLetterSent;

  /// No description provided for @chatQixiLetterPendingTonight.
  ///
  /// In zh_Hant, this message translates to:
  /// **'三日星光已點亮・今夜過後寄出信件'**
  String get chatQixiLetterPendingTonight;

  /// No description provided for @chatQixiTodayCompleted.
  ///
  /// In zh_Hant, this message translates to:
  /// **'今日星光已點亮'**
  String get chatQixiTodayCompleted;

  /// No description provided for @chatQixiTodayNotCompleted.
  ///
  /// In zh_Hant, this message translates to:
  /// **'今日尚未完成'**
  String get chatQixiTodayNotCompleted;

  /// No description provided for @chatQixiPromiseTitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'戀戀七夕・三日之約'**
  String get chatQixiPromiseTitle;

  /// No description provided for @chatQixiStarProgress.
  ///
  /// In zh_Hant, this message translates to:
  /// **'星光 {count}/3'**
  String chatQixiStarProgress(int count);

  /// No description provided for @chatQixiProgressRule.
  ///
  /// In zh_Hant, this message translates to:
  /// **'任選三日完成聊天，即可點亮星光。限定信件將於第三日結束後寄出；每日進度以台灣時間（UTC+8）計算。'**
  String get chatQixiProgressRule;

  /// No description provided for @chatQixiDayNumber.
  ///
  /// In zh_Hant, this message translates to:
  /// **'第 {day} 日'**
  String chatQixiDayNumber(int day);

  /// No description provided for @chatWebPurchaseUnavailable.
  ///
  /// In zh_Hant, this message translates to:
  /// **'網頁版目前不提供儲值服務，請使用《戀戀拾光》App 購買花花或訂閱。'**
  String get chatWebPurchaseUnavailable;

  /// No description provided for @chatAiThinkingTimeout.
  ///
  /// In zh_Hant, this message translates to:
  /// **'他似乎在沉思，請稍後再試……'**
  String get chatAiThinkingTimeout;

  /// No description provided for @chatAiResponseBlocked.
  ///
  /// In zh_Hant, this message translates to:
  /// **'他的思緒似乎受到干擾了，請換個溫和的說法再試一次。'**
  String get chatAiResponseBlocked;

  /// No description provided for @chatRecordingStartFailed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'無法開始錄音，請稍後再試。'**
  String get chatRecordingStartFailed;

  /// No description provided for @chatRecordingPlaybackFailed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'播放錄音失敗，請稍後再試。'**
  String get chatRecordingPlaybackFailed;

  /// No description provided for @chatRoomNotReady.
  ///
  /// In zh_Hant, this message translates to:
  /// **'聊天室尚未準備完成，請稍後再試。'**
  String get chatRoomNotReady;

  /// No description provided for @chatRegenerateLimitReached.
  ///
  /// In zh_Hant, this message translates to:
  /// **'今日重新生成次數已用完'**
  String get chatRegenerateLimitReached;

  /// No description provided for @chatTypingIndicator.
  ///
  /// In zh_Hant, this message translates to:
  /// **'對方正在輸入……'**
  String get chatTypingIndicator;

  /// No description provided for @chatRegenerateCountSyncFailed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'重新生成成功，但次數同步失敗，請稍後重新整理。'**
  String get chatRegenerateCountSyncFailed;

  /// No description provided for @chatRoomNotFound.
  ///
  /// In zh_Hant, this message translates to:
  /// **'找不到這個角色的聊天室'**
  String get chatRoomNotFound;

  /// No description provided for @momentsSearchTooltip.
  ///
  /// In zh_Hant, this message translates to:
  /// **'搜尋拾光牆'**
  String get momentsSearchTooltip;

  /// No description provided for @momentsCreatorNotFound.
  ///
  /// In zh_Hant, this message translates to:
  /// **'找不到這位創作者的資料'**
  String get momentsCreatorNotFound;

  /// No description provided for @momentCommentLoadFailed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'留言載入失敗，請稍後再試'**
  String get momentCommentLoadFailed;

  /// No description provided for @momentCollapseReplies.
  ///
  /// In zh_Hant, this message translates to:
  /// **'收起回覆'**
  String get momentCollapseReplies;

  /// No description provided for @momentViewOtherReplies.
  ///
  /// In zh_Hant, this message translates to:
  /// **'查看其他 {count} 則回覆'**
  String momentViewOtherReplies(int count);

  /// No description provided for @momentSwitchCommentIdentity.
  ///
  /// In zh_Hant, this message translates to:
  /// **'切換留言身分'**
  String get momentSwitchCommentIdentity;

  /// No description provided for @momentSendCommentTooltip.
  ///
  /// In zh_Hant, this message translates to:
  /// **'送出留言'**
  String get momentSendCommentTooltip;

  /// No description provided for @momentShareCharactersLoadFailed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'讀取聊天角色失敗，請稍後再試'**
  String get momentShareCharactersLoadFailed;

  /// No description provided for @momentReportLoginRequired.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請先登入後再檢舉貼文'**
  String get momentReportLoginRequired;

  /// No description provided for @momentReportSubmitted.
  ///
  /// In zh_Hant, this message translates to:
  /// **'檢舉已送出，我們會進行審核'**
  String get momentReportSubmitted;

  /// No description provided for @momentSelectShareCharacter.
  ///
  /// In zh_Hant, this message translates to:
  /// **'選擇一位聊過天的角色分享這則動態'**
  String get momentSelectShareCharacter;

  /// No description provided for @momentTagCharacterUnavailable.
  ///
  /// In zh_Hant, this message translates to:
  /// **'這個標記沒有連結到角色檔案'**
  String get momentTagCharacterUnavailable;

  /// No description provided for @momentCharacterNotFound.
  ///
  /// In zh_Hant, this message translates to:
  /// **'找不到角色資料'**
  String get momentCharacterNotFound;

  /// No description provided for @appUpdateTitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'發現新版本'**
  String get appUpdateTitle;

  /// No description provided for @appUpdateMessage.
  ///
  /// In zh_Hant, this message translates to:
  /// **'戀戀拾光有新的版本可以更新囉。更新後可以獲得最新功能與修正。'**
  String get appUpdateMessage;

  /// No description provided for @appUpdateLater.
  ///
  /// In zh_Hant, this message translates to:
  /// **'稍後再說'**
  String get appUpdateLater;

  /// No description provided for @appUpdateGo.
  ///
  /// In zh_Hant, this message translates to:
  /// **'前往更新'**
  String get appUpdateGo;

  /// No description provided for @appUpdateCurrentVersion.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前版本'**
  String get appUpdateCurrentVersion;

  /// No description provided for @appUpdateLatestVersion.
  ///
  /// In zh_Hant, this message translates to:
  /// **'最新版本'**
  String get appUpdateLatestVersion;

  /// No description provided for @appUpdateStoreOpenFailed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前無法開啟商店頁面，請稍後再試。'**
  String get appUpdateStoreOpenFailed;

  /// No description provided for @auth_error_requires_recent_login.
  ///
  /// In zh_Hant, this message translates to:
  /// **'登入狀態已過期，請重新登入後再更改密碼。'**
  String get auth_error_requires_recent_login;

  /// No description provided for @auth_error_too_many_requests.
  ///
  /// In zh_Hant, this message translates to:
  /// **'嘗試次數過多，請稍後再試。'**
  String get auth_error_too_many_requests;

  /// No description provided for @auth_error_network_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前網路連線不穩定，請稍後再試。'**
  String get auth_error_network_failed;

  /// No description provided for @change_password_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'更改密碼失敗，請稍後再試。'**
  String get change_password_failed;

  /// No description provided for @change_password_account_not_found.
  ///
  /// In zh_Hant, this message translates to:
  /// **'找不到目前登入帳號，請重新登入後再試。'**
  String get change_password_account_not_found;

  /// No description provided for @change_password_not_password_account.
  ///
  /// In zh_Hant, this message translates to:
  /// **'此帳號不是使用 Email 密碼登入，無法在此變更密碼。'**
  String get change_password_not_password_account;

  /// No description provided for @change_password_same_as_current.
  ///
  /// In zh_Hant, this message translates to:
  /// **'新密碼不能與目前密碼相同。'**
  String get change_password_same_as_current;

  /// No description provided for @change_password_success_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'密碼已更新'**
  String get change_password_success_title;

  /// No description provided for @change_password_success_message.
  ///
  /// In zh_Hant, this message translates to:
  /// **'新的密碼已經設定完成，下次登入請使用新密碼。'**
  String get change_password_success_message;

  /// No description provided for @change_password_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'更改密碼'**
  String get change_password_title;

  /// No description provided for @change_password_security_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'帳號安全'**
  String get change_password_security_title;

  /// No description provided for @change_password_description.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請先輸入目前密碼完成身分驗證，再設定新的登入密碼。'**
  String get change_password_description;

  /// No description provided for @change_password_current_label.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前密碼'**
  String get change_password_current_label;

  /// No description provided for @change_password_current_required.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請輸入目前密碼'**
  String get change_password_current_required;

  /// No description provided for @change_password_new_label.
  ///
  /// In zh_Hant, this message translates to:
  /// **'新密碼'**
  String get change_password_new_label;

  /// No description provided for @change_password_new_required.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請輸入新密碼'**
  String get change_password_new_required;

  /// No description provided for @change_password_new_min_length.
  ///
  /// In zh_Hant, this message translates to:
  /// **'新密碼至少需要 6 個字元'**
  String get change_password_new_min_length;

  /// No description provided for @change_password_confirm_label.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確認新密碼'**
  String get change_password_confirm_label;

  /// No description provided for @change_password_confirm_required.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請再次輸入新密碼'**
  String get change_password_confirm_required;

  /// No description provided for @change_password_mismatch.
  ///
  /// In zh_Hant, this message translates to:
  /// **'兩次輸入的新密碼不一致'**
  String get change_password_mismatch;

  /// No description provided for @change_password_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'密碼至少 6 個字元。更改完成後，其他裝置下次重新登入時需使用新密碼。'**
  String get change_password_hint;

  /// No description provided for @character_npc_add.
  ///
  /// In zh_Hant, this message translates to:
  /// **'＋ 新增配角'**
  String get character_npc_add;

  /// No description provided for @character_npc_added_count.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已加入的配角 {count}'**
  String character_npc_added_count(int count);

  /// No description provided for @character_npc_unnamed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'未命名配角'**
  String get character_npc_unnamed;

  /// No description provided for @character_npc_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'配角設定'**
  String get character_npc_title;

  /// No description provided for @character_npc_description.
  ///
  /// In zh_Hant, this message translates to:
  /// **'建立會在故事裡登場的重要人物，讓角色世界更完整。'**
  String get character_npc_description;

  /// No description provided for @character_npc_empty_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前尚未新增配角'**
  String get character_npc_empty_title;

  /// No description provided for @character_npc_empty_description.
  ///
  /// In zh_Hant, this message translates to:
  /// **'新增後可以在這裡查看、編輯與管理配角設定。'**
  String get character_npc_empty_description;

  /// No description provided for @character_npc_age.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{age}歲'**
  String character_npc_age(String age);

  /// No description provided for @character_npc_relationship_with_main.
  ///
  /// In zh_Hant, this message translates to:
  /// **'與主角色：{relationship}'**
  String character_npc_relationship_with_main(String relationship);

  /// No description provided for @character_management_login_required.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請先登入系統'**
  String get character_management_login_required;

  /// No description provided for @character_management_character_tab.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色'**
  String get character_management_character_tab;

  /// No description provided for @character_management_creator_tab.
  ///
  /// In zh_Hant, this message translates to:
  /// **'創作者'**
  String get character_management_creator_tab;

  /// No description provided for @character_management_blocked_characters_empty.
  ///
  /// In zh_Hant, this message translates to:
  /// **'若你暫停與角色聯繫，會顯示在這裡。'**
  String get character_management_blocked_characters_empty;

  /// No description provided for @character_management_blocked_creators_load_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'讀取封鎖創作者失敗'**
  String get character_management_blocked_creators_load_failed;

  /// No description provided for @character_management_blocked_creators_empty.
  ///
  /// In zh_Hant, this message translates to:
  /// **'若你封鎖創作者，會顯示在這裡。'**
  String get character_management_blocked_creators_empty;

  /// No description provided for @character_management_creator_fallback.
  ///
  /// In zh_Hant, this message translates to:
  /// **'創作者'**
  String get character_management_creator_fallback;

  /// No description provided for @character_management_blocked_creator_status.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已封鎖創作者'**
  String get character_management_blocked_creator_status;

  /// No description provided for @character_management_blocked_creator_description.
  ///
  /// In zh_Hant, this message translates to:
  /// **'其公開角色與後續新增角色不會出現在推薦中。'**
  String get character_management_blocked_creator_description;

  /// No description provided for @character_management_unblock_creator_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'解除封鎖創作者'**
  String get character_management_unblock_creator_title;

  /// No description provided for @character_management_unblock_creator_confirm.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確定要解除封鎖「{creatorName}」嗎？\n\n解除後，這位創作者與其角色可能會再次出現在推薦內容中。你先前「單獨封鎖」的角色仍會維持封鎖。'**
  String character_management_unblock_creator_confirm(String creatorName);

  /// No description provided for @character_management_unblock_creator_success.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已解除封鎖「{creatorName}」'**
  String character_management_unblock_creator_success(String creatorName);

  /// No description provided for @character_management_unblock_creator_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'解除封鎖失敗，請稍後再試'**
  String get character_management_unblock_creator_failed;

  /// No description provided for @character_management_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色管理'**
  String get character_management_title;

  /// No description provided for @character_management_subtitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'管理暫停聯繫的角色'**
  String get character_management_subtitle;

  /// No description provided for @character_management_character_fallback.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色'**
  String get character_management_character_fallback;

  /// No description provided for @character_management_blocked_character_status.
  ///
  /// In zh_Hant, this message translates to:
  /// **'暫停聯繫中'**
  String get character_management_blocked_character_status;

  /// No description provided for @character_management_blocked_character_description.
  ///
  /// In zh_Hant, this message translates to:
  /// **'暫停對話與通知，不會刪除相關資料。'**
  String get character_management_blocked_character_description;

  /// No description provided for @character_management_unblock_character_confirm.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確定要解除封鎖「{charName}」嗎？解除後，相關內容可能會再次顯示。'**
  String character_management_unblock_character_confirm(String charName);

  /// No description provided for @creator_follow_following_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'我追蹤的創作者'**
  String get creator_follow_following_title;

  /// No description provided for @creator_follow_followers_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'追蹤我的玩家'**
  String get creator_follow_followers_title;

  /// No description provided for @creator_follow_load_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'讀取失敗：{error}'**
  String creator_follow_load_failed(String error);

  /// No description provided for @creator_follow_empty_following_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'還沒有追蹤創作者'**
  String get creator_follow_empty_following_title;

  /// No description provided for @creator_follow_empty_followers_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前還沒有追蹤者'**
  String get creator_follow_empty_followers_title;

  /// No description provided for @creator_follow_empty_following_description.
  ///
  /// In zh_Hant, this message translates to:
  /// **'在角色檔案或創作者工作坊追蹤喜歡的創作者吧。'**
  String get creator_follow_empty_following_description;

  /// No description provided for @creator_follow_empty_followers_description.
  ///
  /// In zh_Hant, this message translates to:
  /// **'當其他玩家追蹤你時，會顯示在這裡。'**
  String get creator_follow_empty_followers_description;

  /// No description provided for @creator_follow_unknown_player.
  ///
  /// In zh_Hant, this message translates to:
  /// **'未知玩家'**
  String get creator_follow_unknown_player;

  /// No description provided for @creator_follow_player_id.
  ///
  /// In zh_Hant, this message translates to:
  /// **'ID：{playerId}'**
  String creator_follow_player_id(String playerId);

  /// No description provided for @creator_follow_no_player_id.
  ///
  /// In zh_Hant, this message translates to:
  /// **'尚未設定玩家 ID'**
  String get creator_follow_no_player_id;

  /// No description provided for @creator_follow_following.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已追蹤'**
  String get creator_follow_following;

  /// No description provided for @creator_follow_unfollow_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'取消追蹤'**
  String get creator_follow_unfollow_title;

  /// No description provided for @creator_follow_unfollow_confirm.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確定要取消追蹤這位創作者嗎？'**
  String get creator_follow_unfollow_confirm;

  /// No description provided for @creator_follow_unfollow.
  ///
  /// In zh_Hant, this message translates to:
  /// **'取消追蹤'**
  String get creator_follow_unfollow;

  /// No description provided for @interaction_history_load_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'讀取失敗：{error}'**
  String interaction_history_load_failed(String error);

  /// No description provided for @creator_profile_report_creator.
  ///
  /// In zh_Hant, this message translates to:
  /// **'檢舉創作者'**
  String get creator_profile_report_creator;

  /// No description provided for @creator_profile_block_creator.
  ///
  /// In zh_Hant, this message translates to:
  /// **'封鎖創作者'**
  String get creator_profile_block_creator;

  /// No description provided for @creator_profile_report_login_required.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請先登入後再檢舉創作者'**
  String get creator_profile_report_login_required;

  /// No description provided for @creator_profile_report_self_not_allowed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'無法檢舉自己的創作者頁面'**
  String get creator_profile_report_self_not_allowed;

  /// No description provided for @creator_profile_report_reason_prompt1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請選擇檢舉「{creatorName}」的原因：'**
  String creator_profile_report_reason_prompt1(String creatorName);

  /// No description provided for @creator_profile_report_reason_inappropriate.
  ///
  /// In zh_Hant, this message translates to:
  /// **'不當或違規內容'**
  String get creator_profile_report_reason_inappropriate;

  /// No description provided for @creator_profile_report_reason_harassment.
  ///
  /// In zh_Hant, this message translates to:
  /// **'騷擾、攻擊或仇恨內容'**
  String get creator_profile_report_reason_harassment;

  /// No description provided for @creator_profile_report_reason_impersonation.
  ///
  /// In zh_Hant, this message translates to:
  /// **'冒充他人或偽造身分'**
  String get creator_profile_report_reason_impersonation;

  /// No description provided for @creator_profile_report_reason_spam.
  ///
  /// In zh_Hant, this message translates to:
  /// **'垃圾內容或惡意宣傳'**
  String get creator_profile_report_reason_spam;

  /// No description provided for @creator_profile_report_success.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已收到檢舉，感謝你的回報'**
  String get creator_profile_report_success;

  /// No description provided for @creator_profile_report_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'檢舉送出失敗，請稍後再試'**
  String get creator_profile_report_failed;

  /// No description provided for @creator_profile_block_login_required.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請先登入後再封鎖創作者'**
  String get creator_profile_block_login_required;

  /// No description provided for @creator_profile_block_self_not_allowed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'無法封鎖自己'**
  String get creator_profile_block_self_not_allowed;

  /// No description provided for @creator_profile_block_confirm.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確定要封鎖「{creatorName}」嗎？\n\n封鎖後，你將不會再看到這位創作者的公開頁面，目前由他建立的公開角色也會一併加入封鎖名單。'**
  String creator_profile_block_confirm(String creatorName);

  /// No description provided for @creator_profile_block_confirm_button.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確認封鎖'**
  String get creator_profile_block_confirm_button;

  /// No description provided for @creator_profile_block_success.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已封鎖「{creatorName}」'**
  String creator_profile_block_success(String creatorName);

  /// No description provided for @creator_profile_block_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'封鎖失敗，請稍後再試'**
  String get creator_profile_block_failed;

  /// No description provided for @creator_scene_edit_title_edit.
  ///
  /// In zh_Hant, this message translates to:
  /// **'編輯劇場'**
  String get creator_scene_edit_title_edit;

  /// No description provided for @creator_scene_edit_title_add.
  ///
  /// In zh_Hant, this message translates to:
  /// **'新增劇場'**
  String get creator_scene_edit_title_add;

  /// No description provided for @creator_scene_edit_heading_edit.
  ///
  /// In zh_Hant, this message translates to:
  /// **'調整這段故事的入口'**
  String get creator_scene_edit_heading_edit;

  /// No description provided for @creator_scene_edit_heading_add.
  ///
  /// In zh_Hant, this message translates to:
  /// **'寫下一個新的故事入口'**
  String get creator_scene_edit_heading_add;

  /// No description provided for @creator_scene_edit_scene_title_label.
  ///
  /// In zh_Hant, this message translates to:
  /// **'劇場標題'**
  String get creator_scene_edit_scene_title_label;

  /// No description provided for @creator_scene_edit_scene_title_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'例如：雨夜重逢'**
  String get creator_scene_edit_scene_title_hint;

  /// No description provided for @creator_scene_edit_description_label.
  ///
  /// In zh_Hant, this message translates to:
  /// **'場景說明'**
  String get creator_scene_edit_description_label;

  /// No description provided for @creator_scene_edit_description_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'描述故事發生的時間、地點、關係與情境。'**
  String get creator_scene_edit_description_hint;

  /// No description provided for @creator_scene_edit_opening_label.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色開場'**
  String get creator_scene_edit_opening_label;

  /// No description provided for @creator_scene_edit_opening_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'寫下角色進入這段劇情時的第一個反應或第一句話。'**
  String get creator_scene_edit_opening_hint;

  /// No description provided for @creator_scene_edit_opening_note.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色開場會作為這段劇場的第一幕；後續對話仍會以角色原本人設為核心繼續。'**
  String get creator_scene_edit_opening_note;

  /// No description provided for @creator_scene_edit_save_changes.
  ///
  /// In zh_Hant, this message translates to:
  /// **'儲存修改'**
  String get creator_scene_edit_save_changes;

  /// No description provided for @creator_scene_edit_save_scene.
  ///
  /// In zh_Hant, this message translates to:
  /// **'儲存劇場'**
  String get creator_scene_edit_save_scene;

  /// No description provided for @creator_scene_edit_error_title_required.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請先填寫劇場標題。'**
  String get creator_scene_edit_error_title_required;

  /// No description provided for @creator_scene_edit_error_description_required.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請先填寫場景說明。'**
  String get creator_scene_edit_error_description_required;

  /// No description provided for @creator_scene_edit_error_opening_required.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請先填寫角色開場。'**
  String get creator_scene_edit_error_opening_required;

  /// No description provided for @creator_scene_edit_save_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'儲存失敗，請稍後再試。'**
  String get creator_scene_edit_save_failed;

  /// No description provided for @creator_scene_delete_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除劇場？'**
  String get creator_scene_delete_title;

  /// No description provided for @creator_scene_delete_target_fallback.
  ///
  /// In zh_Hant, this message translates to:
  /// **'這個劇場'**
  String get creator_scene_delete_target_fallback;

  /// No description provided for @creator_scene_delete_confirm.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確定要刪除「{sceneTitle}」嗎？刪除後無法復原。'**
  String creator_scene_delete_confirm(String sceneTitle);

  /// No description provided for @creator_scene_delete_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除失敗，請稍後再試。'**
  String get creator_scene_delete_failed;

  /// No description provided for @creator_scene_empty_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'還沒有創作者劇場'**
  String get creator_scene_empty_title;

  /// No description provided for @creator_scene_empty_description.
  ///
  /// In zh_Hant, this message translates to:
  /// **'替 {characterName} 寫下不同世界線，\n讓玩家可以從另一段故事開始。'**
  String creator_scene_empty_description(String characterName);

  /// No description provided for @creator_scene_add.
  ///
  /// In zh_Hant, this message translates to:
  /// **'新增劇場'**
  String get creator_scene_add;

  /// No description provided for @creator_scene_unnamed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'未命名劇場'**
  String get creator_scene_unnamed;

  /// No description provided for @creator_scene_opening.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色開場：{opening}'**
  String creator_scene_opening(String opening);

  /// No description provided for @creator_scene_edit.
  ///
  /// In zh_Hant, this message translates to:
  /// **'編輯'**
  String get creator_scene_edit;

  /// No description provided for @creator_scene_delete.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除'**
  String get creator_scene_delete;

  /// No description provided for @creator_scene_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'創作者劇場'**
  String get creator_scene_title;

  /// No description provided for @creator_scene_character_unavailable.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前無法讀取角色資料。'**
  String get creator_scene_character_unavailable;

  /// No description provided for @creator_scene_load_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'劇場讀取失敗，請稍後再試。'**
  String get creator_scene_load_failed;

  /// No description provided for @creator_scene_heading.
  ///
  /// In zh_Hant, this message translates to:
  /// **'為角色建立不同故事入口'**
  String get creator_scene_heading;

  /// No description provided for @custom_scene_edit_heading_edit.
  ///
  /// In zh_Hant, this message translates to:
  /// **'調整這段只屬於你的故事'**
  String get custom_scene_edit_heading_edit;

  /// No description provided for @custom_scene_edit_heading_add.
  ///
  /// In zh_Hant, this message translates to:
  /// **'寫下一個只屬於這間聊天室的故事'**
  String get custom_scene_edit_heading_add;

  /// No description provided for @custom_scene_edit_description_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'描述故事發生的時間、地點、關係與你想開始的情境。'**
  String get custom_scene_edit_description_hint;

  /// No description provided for @custom_scene_edit_note.
  ///
  /// In zh_Hant, this message translates to:
  /// **'自行創建的劇場沒有預設角色開場。開始後，角色會依照場景說明與原本人設進入故事。'**
  String get custom_scene_edit_note;

  /// No description provided for @moment_create_no_mentionable_characters.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前沒有可以標記的角色。'**
  String get moment_create_no_mentionable_characters;

  /// No description provided for @moment_create_mention_my_characters.
  ///
  /// In zh_Hant, this message translates to:
  /// **'標記我的角色'**
  String get moment_create_mention_my_characters;

  /// No description provided for @moment_create_no_matching_characters.
  ///
  /// In zh_Hant, this message translates to:
  /// **'找不到符合的角色'**
  String get moment_create_no_matching_characters;

  /// No description provided for @moment_create_my_character.
  ///
  /// In zh_Hant, this message translates to:
  /// **'我的角色'**
  String get moment_create_my_character;

  /// No description provided for @moment_create_friend_character.
  ///
  /// In zh_Hant, this message translates to:
  /// **'好友角色'**
  String get moment_create_friend_character;

  /// No description provided for @moment_create_public_visibility_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'動態將顯示在拾光牆上'**
  String get moment_create_public_visibility_hint;

  /// No description provided for @moment_create_private_visibility_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'只有專屬範圍內可見'**
  String get moment_create_private_visibility_hint;

  /// No description provided for @moment_create_add_image.
  ///
  /// In zh_Hant, this message translates to:
  /// **'添加圖片'**
  String get moment_create_add_image;

  /// No description provided for @moment_create_mention_character.
  ///
  /// In zh_Hant, this message translates to:
  /// **'提及角色'**
  String get moment_create_mention_character;

  /// No description provided for @moment_edit_content_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'分享你的心情...'**
  String get moment_edit_content_hint;

  /// No description provided for @moment_forward_chat_preview.
  ///
  /// In zh_Hant, this message translates to:
  /// **'【轉發了一則動態】'**
  String get moment_forward_chat_preview;

  /// No description provided for @feedback_image_too_large.
  ///
  /// In zh_Hant, this message translates to:
  /// **'圖片大小不能超過 10 MB'**
  String get feedback_image_too_large;

  /// No description provided for @feedback_image_pick_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'無法選擇圖片，請稍後再試'**
  String get feedback_image_pick_failed;

  /// No description provided for @feedback_category_general.
  ///
  /// In zh_Hant, this message translates to:
  /// **'一般問題'**
  String get feedback_category_general;

  /// No description provided for @feedback_category_bug.
  ///
  /// In zh_Hant, this message translates to:
  /// **'Bug 回報'**
  String get feedback_category_bug;

  /// No description provided for @feedback_category_suggestion.
  ///
  /// In zh_Hant, this message translates to:
  /// **'功能建議'**
  String get feedback_category_suggestion;

  /// No description provided for @feedback_category_flower.
  ///
  /// In zh_Hant, this message translates to:
  /// **'花花點數問題'**
  String get feedback_category_flower;

  /// No description provided for @feedback_category_payment.
  ///
  /// In zh_Hant, this message translates to:
  /// **'儲值／付款問題'**
  String get feedback_category_payment;

  /// No description provided for @feedback_category_ai_reply.
  ///
  /// In zh_Hant, this message translates to:
  /// **'AI 回覆異常'**
  String get feedback_category_ai_reply;

  /// No description provided for @feedback_category_character_report.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色檢舉'**
  String get feedback_category_character_report;

  /// No description provided for @feedback_category_moment_report.
  ///
  /// In zh_Hant, this message translates to:
  /// **'貼文檢舉'**
  String get feedback_category_moment_report;

  /// No description provided for @feedback_screenshot_required_error.
  ///
  /// In zh_Hant, this message translates to:
  /// **'此類問題請附上畫面截圖，方便我們確認狀況'**
  String get feedback_screenshot_required_error;

  /// No description provided for @feedback_login_required.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請先登入後再送出回報'**
  String get feedback_login_required;

  /// No description provided for @feedback_mail_received_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'【案件已建立】已收到你的回報'**
  String get feedback_mail_received_title;

  /// No description provided for @feedback_mail_received_body.
  ///
  /// In zh_Hant, this message translates to:
  /// **'我們已收到你的回報，會盡快協助確認。\n\n案件編號：{caseNumber}\n\n若客服有進一步回覆，會再透過戀戀拾光信箱通知你。'**
  String feedback_mail_received_body(String caseNumber);

  /// No description provided for @feedback_submit_success.
  ///
  /// In zh_Hant, this message translates to:
  /// **'回報已成功送出，謝謝你的意見！'**
  String get feedback_submit_success;

  /// No description provided for @feedback_submit_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'送出失敗，請確認網路後再試'**
  String get feedback_submit_failed;

  /// No description provided for @feedback_category_section_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'問題類型'**
  String get feedback_category_section_title;

  /// No description provided for @feedback_reported_content_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'被回報的內容'**
  String get feedback_reported_content_title;

  /// No description provided for @feedback_screenshot_required_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'問題截圖（必填）'**
  String get feedback_screenshot_required_title;

  /// No description provided for @feedback_image_optional_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'附加圖片（選填）'**
  String get feedback_image_optional_title;

  /// No description provided for @feedback_screenshot_required_description.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請附上問題發生時的畫面截圖，方便官方確認實際狀況。'**
  String get feedback_screenshot_required_description;

  /// No description provided for @feedback_image_optional_description.
  ///
  /// In zh_Hant, this message translates to:
  /// **'若有相關畫面，也可以附上截圖協助官方確認。'**
  String get feedback_image_optional_description;

  /// No description provided for @feedback_footer_message.
  ///
  /// In zh_Hant, this message translates to:
  /// **'您的意見將協助我們持續優化遊戲體驗，謝謝您！'**
  String get feedback_footer_message;

  /// No description provided for @feedback_select_image_semantics.
  ///
  /// In zh_Hant, this message translates to:
  /// **'選擇回報圖片'**
  String get feedback_select_image_semantics;

  /// No description provided for @feedback_opening_gallery.
  ///
  /// In zh_Hant, this message translates to:
  /// **'開啟相簿中…'**
  String get feedback_opening_gallery;

  /// No description provided for @feedback_select_image_upload.
  ///
  /// In zh_Hant, this message translates to:
  /// **'點擊此處選擇圖片上傳'**
  String get feedback_select_image_upload;

  /// No description provided for @feedback_image_requirements.
  ///
  /// In zh_Hant, this message translates to:
  /// **'支援 jpg、png，單張不超過 10 MB'**
  String get feedback_image_requirements;

  /// No description provided for @feedback_submitting_semantics.
  ///
  /// In zh_Hant, this message translates to:
  /// **'送出中'**
  String get feedback_submitting_semantics;

  /// No description provided for @feedback_submit_semantics.
  ///
  /// In zh_Hant, this message translates to:
  /// **'送出回報'**
  String get feedback_submit_semantics;

  /// No description provided for @feedback_submit_button.
  ///
  /// In zh_Hant, this message translates to:
  /// **'送出'**
  String get feedback_submit_button;

  /// No description provided for @feedback_remove_image.
  ///
  /// In zh_Hant, this message translates to:
  /// **'移除圖片'**
  String get feedback_remove_image;

  /// No description provided for @feedback_selected_image.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已選擇圖片'**
  String get feedback_selected_image;

  /// No description provided for @feedback_change_image.
  ///
  /// In zh_Hant, this message translates to:
  /// **'更換'**
  String get feedback_change_image;

  /// No description provided for @profile_backpack_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'我的專屬背包與特權'**
  String get profile_backpack_title;

  /// No description provided for @profile_backpack_total_spent.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前累積浪漫羈絆'**
  String get profile_backpack_total_spent;

  /// No description provided for @profile_backpack_total_spent_amount.
  ///
  /// In zh_Hant, this message translates to:
  /// **'NT\$ {amount}'**
  String profile_backpack_total_spent_amount(int amount);

  /// No description provided for @profile_backpack_physical_gift_status.
  ///
  /// In zh_Hant, this message translates to:
  /// **'實體禮盒解鎖狀態：'**
  String get profile_backpack_physical_gift_status;

  /// No description provided for @profile_backpack_vip_gift_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'【頂級摯愛】實體 VIP 專屬禮盒'**
  String get profile_backpack_vip_gift_title;

  /// No description provided for @profile_backpack_vip_gift_contents.
  ///
  /// In zh_Hant, this message translates to:
  /// **'含：專屬手寫信 + 角色代表娃 + 官方感謝信'**
  String get profile_backpack_vip_gift_contents;

  /// No description provided for @profile_backpack_edit_shipping_info.
  ///
  /// In zh_Hant, this message translates to:
  /// **'修改收件地址資訊'**
  String get profile_backpack_edit_shipping_info;

  /// No description provided for @profile_backpack_unlock_shipping_info.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已解鎖！點此填寫收件資訊'**
  String get profile_backpack_unlock_shipping_info;

  /// No description provided for @profile_backpack_shipping_registered.
  ///
  /// In zh_Hant, this message translates to:
  /// **'您已成功登記收件地址，我們會盡快為您準備！'**
  String get profile_backpack_shipping_registered;

  /// No description provided for @profile_backpack_amount_remaining.
  ///
  /// In zh_Hant, this message translates to:
  /// **'還差 NT\$ {amount} 即可解鎖實體大賞！'**
  String profile_backpack_amount_remaining(int amount);

  /// No description provided for @profile_backpack_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'小提示：其他外觀與頭像框可以在背包裡查看喔。'**
  String get profile_backpack_hint;

  /// No description provided for @profile_backpack_close.
  ///
  /// In zh_Hant, this message translates to:
  /// **'關閉'**
  String get profile_backpack_close;

  /// No description provided for @profile_physical_gift_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'【頂級摯愛】實體禮盒解鎖'**
  String get profile_physical_gift_title;

  /// No description provided for @profile_physical_gift_description.
  ///
  /// In zh_Hant, this message translates to:
  /// **'感謝玩家對《戀戀拾光》的極致守候！\n請填寫以下收件資訊，我們將為您寄送專屬手寫信與角色代表娃娃：'**
  String get profile_physical_gift_description;

  /// No description provided for @profile_physical_gift_recipient_name.
  ///
  /// In zh_Hant, this message translates to:
  /// **'收件人真實姓名'**
  String get profile_physical_gift_recipient_name;

  /// No description provided for @profile_physical_gift_phone.
  ///
  /// In zh_Hant, this message translates to:
  /// **'聯絡電話'**
  String get profile_physical_gift_phone;

  /// No description provided for @profile_physical_gift_address.
  ///
  /// In zh_Hant, this message translates to:
  /// **'完整收件地址（含郵遞區號）'**
  String get profile_physical_gift_address;

  /// No description provided for @profile_physical_gift_character_name.
  ///
  /// In zh_Hant, this message translates to:
  /// **'想要收到的角色代表娃名字'**
  String get profile_physical_gift_character_name;

  /// No description provided for @profile_physical_gift_character_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'例如：欲輸入的角色名稱'**
  String get profile_physical_gift_character_hint;

  /// No description provided for @profile_physical_gift_fill_later.
  ///
  /// In zh_Hant, this message translates to:
  /// **'稍後填寫'**
  String get profile_physical_gift_fill_later;

  /// No description provided for @profile_physical_gift_required_error.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請完整填寫收件資訊與心儀的角色名稱喔！'**
  String get profile_physical_gift_required_error;

  /// No description provided for @profile_physical_gift_submit_success.
  ///
  /// In zh_Hant, this message translates to:
  /// **'收件資訊已成功送出！請期待我們的實體驚喜！'**
  String get profile_physical_gift_submit_success;

  /// No description provided for @profile_physical_gift_confirm_submit.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確認送出'**
  String get profile_physical_gift_confirm_submit;

  /// No description provided for @profile_tooltip_announcement.
  ///
  /// In zh_Hant, this message translates to:
  /// **'公告'**
  String get profile_tooltip_announcement;

  /// No description provided for @profile_tooltip_settings.
  ///
  /// In zh_Hant, this message translates to:
  /// **'設定'**
  String get profile_tooltip_settings;

  /// No description provided for @profile_tooltip_backpack.
  ///
  /// In zh_Hant, this message translates to:
  /// **'我的背包'**
  String get profile_tooltip_backpack;

  /// No description provided for @profile_backpack_menu_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'我的背包'**
  String get profile_backpack_menu_title;

  /// No description provided for @profile_about_me_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'關於我'**
  String get profile_about_me_title;

  /// No description provided for @profile_tab_bio_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'自我介紹'**
  String get profile_tab_bio_title;

  /// No description provided for @profile_check_in_done.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已簽到'**
  String get profile_check_in_done;

  /// No description provided for @profile_check_in.
  ///
  /// In zh_Hant, this message translates to:
  /// **'簽到'**
  String get profile_check_in;

  /// No description provided for @profile_check_in_done_subtitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'今天已留下足跡'**
  String get profile_check_in_done_subtitle;

  /// No description provided for @profile_check_in_not_done_subtitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'今日尚未簽到'**
  String get profile_check_in_not_done_subtitle;

  /// No description provided for @profile_likes_label.
  ///
  /// In zh_Hant, this message translates to:
  /// **'喜歡'**
  String get profile_likes_label;

  /// No description provided for @profile_heartbeat_diary_subtitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'記下心動瞬間'**
  String get profile_heartbeat_diary_subtitle;

  /// No description provided for @profile_create_scene.
  ///
  /// In zh_Hant, this message translates to:
  /// **'創建劇場'**
  String get profile_create_scene;

  /// No description provided for @profile_link_invalid.
  ///
  /// In zh_Hant, this message translates to:
  /// **'連結格式不正確'**
  String get profile_link_invalid;

  /// No description provided for @profile_link_open_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'無法開啟這個連結'**
  String get profile_link_open_failed;

  /// No description provided for @profile_link_default_name.
  ///
  /// In zh_Hant, this message translates to:
  /// **'我的連結'**
  String get profile_link_default_name;

  /// No description provided for @profile_publish_moment_short.
  ///
  /// In zh_Hant, this message translates to:
  /// **'寫下此刻'**
  String get profile_publish_moment_short;

  /// No description provided for @edit_profile_default_link_name.
  ///
  /// In zh_Hant, this message translates to:
  /// **'我的連結 {index}'**
  String edit_profile_default_link_name(int index);

  /// No description provided for @edit_profile_done.
  ///
  /// In zh_Hant, this message translates to:
  /// **'完成'**
  String get edit_profile_done;

  /// No description provided for @edit_profile_social_links.
  ///
  /// In zh_Hant, this message translates to:
  /// **'社群與連結'**
  String get edit_profile_social_links;

  /// No description provided for @edit_profile_add_link.
  ///
  /// In zh_Hant, this message translates to:
  /// **'新增連結'**
  String get edit_profile_add_link;

  /// No description provided for @edit_profile_link_name_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'連結名稱'**
  String get edit_profile_link_name_hint;

  /// No description provided for @edit_profile_link_url_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'輸入連結'**
  String get edit_profile_link_url_hint;

  /// No description provided for @theme_name_starlight.
  ///
  /// In zh_Hant, this message translates to:
  /// **'拾光紫'**
  String get theme_name_starlight;

  /// No description provided for @theme_name_sakura.
  ///
  /// In zh_Hant, this message translates to:
  /// **'櫻花粉'**
  String get theme_name_sakura;

  /// No description provided for @theme_name_ocean.
  ///
  /// In zh_Hant, this message translates to:
  /// **'湛藍海'**
  String get theme_name_ocean;

  /// No description provided for @theme_name_sunset.
  ///
  /// In zh_Hant, this message translates to:
  /// **'夕陽橙'**
  String get theme_name_sunset;

  /// No description provided for @theme_name_mint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'薄荷森'**
  String get theme_name_mint;

  /// No description provided for @theme_name_midnight.
  ///
  /// In zh_Hant, this message translates to:
  /// **'深夜模式'**
  String get theme_name_midnight;

  /// No description provided for @theme_name_custom.
  ///
  /// In zh_Hant, this message translates to:
  /// **'自定義色彩'**
  String get theme_name_custom;

  /// No description provided for @theme_selection_choose_theme.
  ///
  /// In zh_Hant, this message translates to:
  /// **'選擇主題色'**
  String get theme_selection_choose_theme;

  /// No description provided for @theme_selection_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'更換氛圍'**
  String get theme_selection_title;

  /// No description provided for @theme_selection_description.
  ///
  /// In zh_Hant, this message translates to:
  /// **'挑選你喜歡的主題色，讓戀戀拾光更像你的樣子。'**
  String get theme_selection_description;

  /// No description provided for @theme_selection_preview.
  ///
  /// In zh_Hant, this message translates to:
  /// **'預覽效果'**
  String get theme_selection_preview;

  /// No description provided for @theme_selection_characters.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色'**
  String get theme_selection_characters;

  /// No description provided for @theme_selection_posts.
  ///
  /// In zh_Hant, this message translates to:
  /// **'動態'**
  String get theme_selection_posts;

  /// No description provided for @theme_selection_previewing.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前預覽：{themeName}'**
  String theme_selection_previewing(String themeName);

  /// No description provided for @theme_selection_apply.
  ///
  /// In zh_Hant, this message translates to:
  /// **'套用主題'**
  String get theme_selection_apply;

  /// No description provided for @theme_selection_restore_default.
  ///
  /// In zh_Hant, this message translates to:
  /// **'恢復預設'**
  String get theme_selection_restore_default;

  /// No description provided for @theme_selection_choose_color.
  ///
  /// In zh_Hant, this message translates to:
  /// **'挑選你的專屬色彩'**
  String get theme_selection_choose_color;

  /// No description provided for @theme_selection_applied.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已套用「{themeName}」'**
  String theme_selection_applied(String themeName);

  /// No description provided for @welcome_guide_help.
  ///
  /// In zh_Hant, this message translates to:
  /// **'遊玩指南'**
  String get welcome_guide_help;

  /// No description provided for @welcome_guide_start.
  ///
  /// In zh_Hant, this message translates to:
  /// **'開始旅程'**
  String get welcome_guide_start;

  /// No description provided for @welcome_guide_next.
  ///
  /// In zh_Hant, this message translates to:
  /// **'下一步'**
  String get welcome_guide_next;

  /// No description provided for @welcome_guide_welcome_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'歡迎來到《戀戀拾光》'**
  String get welcome_guide_welcome_title;

  /// No description provided for @welcome_guide_welcome_description.
  ///
  /// In zh_Hant, this message translates to:
  /// **'在這裡，每一次相遇，都可能成為一段難忘的故事。希望《戀戀拾光》能陪伴你，創造屬於你們的美好回憶。'**
  String get welcome_guide_welcome_description;

  /// No description provided for @welcome_guide_chat_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'聊天模式'**
  String get welcome_guide_chat_title;

  /// No description provided for @welcome_guide_chat_description.
  ///
  /// In zh_Hant, this message translates to:
  /// **'《戀戀拾光》提供多種聊天模式，每種模式都有不同的互動體驗。'**
  String get welcome_guide_chat_description;

  /// No description provided for @welcome_guide_daily_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'日常模式'**
  String get welcome_guide_daily_title;

  /// No description provided for @welcome_guide_daily_description.
  ///
  /// In zh_Hant, this message translates to:
  /// **'陪伴彼此、分享生活，享受輕鬆自在的聊天時光。'**
  String get welcome_guide_daily_description;

  /// No description provided for @welcome_guide_story_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'劇情模式'**
  String get welcome_guide_story_title;

  /// No description provided for @welcome_guide_story_description.
  ///
  /// In zh_Hant, this message translates to:
  /// **'推進角色故事，解鎖更多專屬劇情與互動。'**
  String get welcome_guide_story_description;

  /// No description provided for @welcome_guide_immersive_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'沉浸模式'**
  String get welcome_guide_immersive_title;

  /// No description provided for @welcome_guide_immersive_description.
  ///
  /// In zh_Hant, this message translates to:
  /// **'體驗更投入、更有臨場感的對話。'**
  String get welcome_guide_immersive_description;

  /// No description provided for @welcome_guide_chat_more.
  ///
  /// In zh_Hant, this message translates to:
  /// **'更多聊天模式介紹，可於「遊戲說明」查看。'**
  String get welcome_guide_chat_more;

  /// No description provided for @welcome_guide_encounter_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'邂逅'**
  String get welcome_guide_encounter_title;

  /// No description provided for @welcome_guide_encounter_description.
  ///
  /// In zh_Hant, this message translates to:
  /// **'每位角色都擁有獨特的個性、故事與聲音。遇見喜歡的角色後，可以加入好友，與他聊天互動、分享生活，一起創造屬於你們的回憶。'**
  String get welcome_guide_encounter_description;

  /// No description provided for @welcome_guide_more_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'更多內容'**
  String get welcome_guide_more_title;

  /// No description provided for @welcome_guide_more_description.
  ///
  /// In zh_Hant, this message translates to:
  /// **'還有收藏、創作者、商城等豐富功能，歡迎前往「遊戲說明」了解更多。'**
  String get welcome_guide_more_description;

  /// No description provided for @preference_selection_max_error.
  ///
  /// In zh_Hant, this message translates to:
  /// **'最多選擇 {count} 個偏好。'**
  String preference_selection_max_error(int count);

  /// No description provided for @preference_selection_save_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前無法儲存偏好，請稍後再試。'**
  String get preference_selection_save_failed;

  /// No description provided for @preference_selection_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'你想遇見怎樣的人？'**
  String get preference_selection_title;

  /// No description provided for @preference_selection_description.
  ///
  /// In zh_Hant, this message translates to:
  /// **'選擇 3～5 個你喜歡的類型，戀戀會先從這裡開始認識你。'**
  String get preference_selection_description;

  /// No description provided for @preference_selection_recommendation_note.
  ///
  /// In zh_Hant, this message translates to:
  /// **'之後也會依照你的實際互動，慢慢調整更適合你的推薦。'**
  String get preference_selection_recommendation_note;

  /// No description provided for @preference_selection_selected.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已選'**
  String get preference_selection_selected;

  /// No description provided for @preference_selection_start.
  ///
  /// In zh_Hant, this message translates to:
  /// **'就從這裡開始'**
  String get preference_selection_start;

  /// No description provided for @preference_group_personality.
  ///
  /// In zh_Hant, this message translates to:
  /// **'性格氣質'**
  String get preference_group_personality;

  /// No description provided for @preference_group_relationship_age.
  ///
  /// In zh_Hant, this message translates to:
  /// **'關係・年齡感'**
  String get preference_group_relationship_age;

  /// No description provided for @preference_group_story.
  ///
  /// In zh_Hant, this message translates to:
  /// **'故事氛圍'**
  String get preference_group_story;

  /// No description provided for @preference_tag_gentle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'溫柔'**
  String get preference_tag_gentle;

  /// No description provided for @preference_tag_cold.
  ///
  /// In zh_Hant, this message translates to:
  /// **'高冷'**
  String get preference_tag_cold;

  /// No description provided for @preference_tag_scheming.
  ///
  /// In zh_Hant, this message translates to:
  /// **'腹黑'**
  String get preference_tag_scheming;

  /// No description provided for @preference_tag_tsundere.
  ///
  /// In zh_Hant, this message translates to:
  /// **'傲嬌'**
  String get preference_tag_tsundere;

  /// No description provided for @preference_tag_loyal.
  ///
  /// In zh_Hant, this message translates to:
  /// **'忠犬'**
  String get preference_tag_loyal;

  /// No description provided for @preference_tag_yandere.
  ///
  /// In zh_Hant, this message translates to:
  /// **'病嬌'**
  String get preference_tag_yandere;

  /// No description provided for @preference_tag_mysterious.
  ///
  /// In zh_Hant, this message translates to:
  /// **'神秘'**
  String get preference_tag_mysterious;

  /// No description provided for @preference_tag_healing.
  ///
  /// In zh_Hant, this message translates to:
  /// **'治癒'**
  String get preference_tag_healing;

  /// No description provided for @preference_tag_gap_moe.
  ///
  /// In zh_Hant, this message translates to:
  /// **'反差感'**
  String get preference_tag_gap_moe;

  /// No description provided for @preference_tag_older.
  ///
  /// In zh_Hant, this message translates to:
  /// **'年上'**
  String get preference_tag_older;

  /// No description provided for @preference_tag_younger.
  ///
  /// In zh_Hant, this message translates to:
  /// **'年下'**
  String get preference_tag_younger;

  /// No description provided for @preference_tag_ceo.
  ///
  /// In zh_Hant, this message translates to:
  /// **'霸總'**
  String get preference_tag_ceo;

  /// No description provided for @preference_tag_school.
  ///
  /// In zh_Hant, this message translates to:
  /// **'校園'**
  String get preference_tag_school;

  /// No description provided for @preference_tag_workplace.
  ///
  /// In zh_Hant, this message translates to:
  /// **'職場'**
  String get preference_tag_workplace;

  /// No description provided for @preference_tag_ancient.
  ///
  /// In zh_Hant, this message translates to:
  /// **'古風'**
  String get preference_tag_ancient;

  /// No description provided for @preference_tag_nonhuman.
  ///
  /// In zh_Hant, this message translates to:
  /// **'非人'**
  String get preference_tag_nonhuman;

  /// No description provided for @encounter_load_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'邂逅資料載入失敗，請稍後再試。'**
  String get encounter_load_failed;

  /// No description provided for @encounter_no_available_characters.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前還沒有可以邂逅的角色'**
  String get encounter_no_available_characters;

  /// No description provided for @encounter_category_empty.
  ///
  /// In zh_Hant, this message translates to:
  /// **'這個分類目前還沒有角色'**
  String get encounter_category_empty;

  /// No description provided for @encounter_category_all.
  ///
  /// In zh_Hant, this message translates to:
  /// **'全部'**
  String get encounter_category_all;

  /// No description provided for @encounter_category_new_characters.
  ///
  /// In zh_Hant, this message translates to:
  /// **'新角色'**
  String get encounter_category_new_characters;

  /// No description provided for @encounter_category_xianxia.
  ///
  /// In zh_Hant, this message translates to:
  /// **'仙俠'**
  String get encounter_category_xianxia;

  /// No description provided for @encounter_category_childhood_friend.
  ///
  /// In zh_Hant, this message translates to:
  /// **'青梅竹馬'**
  String get encounter_category_childhood_friend;

  /// No description provided for @encounter_category_master_disciple.
  ///
  /// In zh_Hant, this message translates to:
  /// **'師徒'**
  String get encounter_category_master_disciple;

  /// No description provided for @encounter_category_sweet_romance.
  ///
  /// In zh_Hant, this message translates to:
  /// **'甜寵'**
  String get encounter_category_sweet_romance;

  /// No description provided for @encounter_category_other.
  ///
  /// In zh_Hant, this message translates to:
  /// **'其他'**
  String get encounter_category_other;

  /// No description provided for @character_edit_tab_character_settings.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色設定'**
  String get character_edit_tab_character_settings;

  /// No description provided for @character_edit_test.
  ///
  /// In zh_Hant, this message translates to:
  /// **'測試'**
  String get character_edit_test;

  /// No description provided for @character_edit_supporting_basic_info.
  ///
  /// In zh_Hant, this message translates to:
  /// **'基本資料'**
  String get character_edit_supporting_basic_info;

  /// No description provided for @character_edit_supporting_main_setting.
  ///
  /// In zh_Hant, this message translates to:
  /// **'與主角色的設定'**
  String get character_edit_supporting_main_setting;

  /// No description provided for @character_edit_supporting_main_description.
  ///
  /// In zh_Hant, this message translates to:
  /// **'描述這名配角與主角色之間的關係，以及他在故事中的位置。'**
  String get character_edit_supporting_main_description;

  /// No description provided for @character_edit_banner_preview_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'點擊圖片可預覽大圖'**
  String get character_edit_banner_preview_hint;

  /// No description provided for @character_edit_main_photo_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'第一張圖片將作為主要頭像'**
  String get character_edit_main_photo_hint;

  /// No description provided for @character_edit_other_photos.
  ///
  /// In zh_Hant, this message translates to:
  /// **'其他角色照片'**
  String get character_edit_other_photos;

  /// No description provided for @character_edit_photo_action_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'點擊照片可預覽；鉛筆可編輯照片設定'**
  String get character_edit_photo_action_hint;

  /// No description provided for @character_edit_over_limit_warning.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{label} 已超出 {count} 字，請修正後再發布。'**
  String character_edit_over_limit_warning(String label, String count);

  /// No description provided for @memo_notification_channel_name.
  ///
  /// In zh_Hant, this message translates to:
  /// **'備忘錄提醒'**
  String get memo_notification_channel_name;

  /// No description provided for @memo_notification_channel_description.
  ///
  /// In zh_Hant, this message translates to:
  /// **'由角色提醒玩家已設定的備忘事項'**
  String get memo_notification_channel_description;

  /// No description provided for @memo_notification_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{characterName} 提醒你'**
  String memo_notification_title(String characterName);

  /// No description provided for @memo_notification_tsundere.
  ///
  /// In zh_Hant, this message translates to:
  /// **'我才不是擔心你，只是怕你忘記而已。今天別忘了：{memoContent}'**
  String memo_notification_tsundere(String memoContent);

  /// No description provided for @memo_notification_dominant.
  ///
  /// In zh_Hant, this message translates to:
  /// **'行程已經替你記好了，準時完成。今天別忘了：{memoContent}'**
  String memo_notification_dominant(String memoContent);

  /// No description provided for @memo_notification_yandere.
  ///
  /// In zh_Hant, this message translates to:
  /// **'不可以忘記喔，我可是會一直記得的。今天別忘了：{memoContent}'**
  String memo_notification_yandere(String memoContent);

  /// No description provided for @memo_notification_gentle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'怕你忙著忙著就忘了，所以想提醒你一下。今天別忘了：{memoContent}'**
  String memo_notification_gentle(String memoContent);

  /// No description provided for @memo_notification_cold.
  ///
  /// In zh_Hant, this message translates to:
  /// **'提醒你一件事。今天別忘了：{memoContent}'**
  String memo_notification_cold(String memoContent);

  /// No description provided for @memo_notification_sunny.
  ///
  /// In zh_Hant, this message translates to:
  /// **'嘿，今天還有一件重要的事喔！別忘了：{memoContent}'**
  String memo_notification_sunny(String memoContent);

  /// No description provided for @memo_notification_lazy.
  ///
  /// In zh_Hant, this message translates to:
  /// **'雖然很想繼續躺著，但還是得提醒你。今天別忘了：{memoContent}'**
  String memo_notification_lazy(String memoContent);

  /// No description provided for @memo_notification_older.
  ///
  /// In zh_Hant, this message translates to:
  /// **'乖，今天的事情別忘記了。記得：{memoContent}'**
  String memo_notification_older(String memoContent);

  /// No description provided for @memo_notification_younger.
  ///
  /// In zh_Hant, this message translates to:
  /// **'我有乖乖幫你記住喔！今天別忘了：{memoContent}'**
  String memo_notification_younger(String memoContent);

  /// No description provided for @memo_notification_mechanical.
  ///
  /// In zh_Hant, this message translates to:
  /// **'提醒事項已啟動。今日任務：{memoContent}'**
  String memo_notification_mechanical(String memoContent);

  /// No description provided for @memo_notification_default.
  ///
  /// In zh_Hant, this message translates to:
  /// **'今天別忘了：{memoContent}'**
  String memo_notification_default(String memoContent);

  /// No description provided for @recommendation_load_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前無法載入推薦，請稍後再試。'**
  String get recommendation_load_failed;

  /// No description provided for @recommendation_reload.
  ///
  /// In zh_Hant, this message translates to:
  /// **'重新載入'**
  String get recommendation_reload;

  /// No description provided for @recommendation_empty.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前還沒有可以推薦的角色。'**
  String get recommendation_empty;

  /// No description provided for @recommendation_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'為你挑選的相遇'**
  String get recommendation_title;

  /// No description provided for @recommendation_featured_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'先看看這幾位'**
  String get recommendation_featured_title;

  /// No description provided for @recommendation_featured_subtitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'會先放最適合你的幾個相遇。'**
  String get recommendation_featured_subtitle;

  /// No description provided for @recommendation_matched_behavior_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'越來越像你的偏好'**
  String get recommendation_matched_behavior_title;

  /// No description provided for @recommendation_matched_initial_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'依照你一開始喜歡的方向'**
  String get recommendation_matched_initial_title;

  /// No description provided for @recommendation_matched_behavior_subtitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'第 4 天後開始，最近互動會一起影響排序。'**
  String get recommendation_matched_behavior_subtitle;

  /// No description provided for @recommendation_matched_initial_subtitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'現在先用你剛開始勾選的標籤，幫你縮小範圍。'**
  String get recommendation_matched_initial_subtitle;

  /// No description provided for @recommendation_explore_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'也許你會喜歡'**
  String get recommendation_explore_title;

  /// No description provided for @recommendation_explore_subtitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'保留一些隨機探索，讓你也能偶爾遇見不一樣的人。'**
  String get recommendation_explore_subtitle;

  /// No description provided for @recommendation_refreshing.
  ///
  /// In zh_Hant, this message translates to:
  /// **'正在為你整理新的相遇……'**
  String get recommendation_refreshing;

  /// No description provided for @recommendation_badge_for_you.
  ///
  /// In zh_Hant, this message translates to:
  /// **'為你推薦'**
  String get recommendation_badge_for_you;

  /// No description provided for @recommendation_badge_featured.
  ///
  /// In zh_Hant, this message translates to:
  /// **'精選相遇'**
  String get recommendation_badge_featured;

  /// No description provided for @recommendation_badge_explore.
  ///
  /// In zh_Hant, this message translates to:
  /// **'探索'**
  String get recommendation_badge_explore;

  /// No description provided for @recommendation_default_occupation_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'點開看看，也許剛好就是你下一次心動。'**
  String get recommendation_default_occupation_hint;

  /// No description provided for @recommendation_explore_fallback.
  ///
  /// In zh_Hant, this message translates to:
  /// **'換個方向，也許會剛好對上你的心動點。'**
  String get recommendation_explore_fallback;

  /// No description provided for @recommendation_behavior_hint_similar_type.
  ///
  /// In zh_Hant, this message translates to:
  /// **'最近常停留在這類型角色'**
  String get recommendation_behavior_hint_similar_type;

  /// No description provided for @recommendation_behavior_hint_forming.
  ///
  /// In zh_Hant, this message translates to:
  /// **'最近互動偏好正在慢慢成形'**
  String get recommendation_behavior_hint_forming;

  /// No description provided for @recommendation_behavior_hint_recent.
  ///
  /// In zh_Hant, this message translates to:
  /// **'依照你最近的互動為你整理'**
  String get recommendation_behavior_hint_recent;

  /// No description provided for @recommendation_reason_liked_tags.
  ///
  /// In zh_Hant, this message translates to:
  /// **'因為你喜歡・{tags}'**
  String recommendation_reason_liked_tags(String tags);

  /// No description provided for @recommendation_reason_popular.
  ///
  /// In zh_Hant, this message translates to:
  /// **'最近也有不少人點進去看看'**
  String get recommendation_reason_popular;

  /// No description provided for @recommendation_reason_default.
  ///
  /// In zh_Hant, this message translates to:
  /// **'也許會是你下一次剛好的相遇'**
  String get recommendation_reason_default;

  /// No description provided for @scene_delete_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除劇場？'**
  String get scene_delete_title;

  /// No description provided for @scene_delete_content.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確定要刪除「{title}」嗎？刪除後無法復原。'**
  String scene_delete_content(String title);

  /// No description provided for @scene_unnamed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'未命名劇場'**
  String get scene_unnamed;

  /// No description provided for @scene_cancel.
  ///
  /// In zh_Hant, this message translates to:
  /// **'取消'**
  String get scene_cancel;

  /// No description provided for @scene_delete.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除'**
  String get scene_delete;

  /// No description provided for @scene_delete_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除失敗，請稍後再試。'**
  String get scene_delete_failed;

  /// No description provided for @scene_start_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前無法開始劇場，請稍後再試。'**
  String get scene_start_failed;

  /// No description provided for @scene_end_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'結束劇場？'**
  String get scene_end_title;

  /// No description provided for @scene_end_content.
  ///
  /// In zh_Hant, this message translates to:
  /// **'結束後會回到一般聊天，但目前的對話紀錄不會被刪除。'**
  String get scene_end_content;

  /// No description provided for @scene_end_action.
  ///
  /// In zh_Hant, this message translates to:
  /// **'結束劇場'**
  String get scene_end_action;

  /// No description provided for @scene_ended.
  ///
  /// In zh_Hant, this message translates to:
  /// **'劇場已結束'**
  String get scene_ended;

  /// No description provided for @scene_end_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前無法結束劇場，請稍後再試。'**
  String get scene_end_failed;

  /// No description provided for @scene_active_label.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前正在進行'**
  String get scene_active_label;

  /// No description provided for @scene_opening.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色開場：{opening}'**
  String scene_opening(String opening);

  /// No description provided for @scene_edit.
  ///
  /// In zh_Hant, this message translates to:
  /// **'編輯'**
  String get scene_edit;

  /// No description provided for @scene_start.
  ///
  /// In zh_Hant, this message translates to:
  /// **'開始劇場'**
  String get scene_start;

  /// No description provided for @scene_creator_load_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'創作者劇場讀取失敗。'**
  String get scene_creator_load_failed;

  /// No description provided for @scene_creator_empty_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前還沒有創作者劇場'**
  String get scene_creator_empty_title;

  /// No description provided for @scene_creator_empty_body.
  ///
  /// In zh_Hant, this message translates to:
  /// **'這個角色的創作者還沒有建立額外故事。'**
  String get scene_creator_empty_body;

  /// No description provided for @scene_custom_load_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'自行創建劇場讀取失敗。'**
  String get scene_custom_load_failed;

  /// No description provided for @scene_custom_empty_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'還沒有自己的劇場'**
  String get scene_custom_empty_title;

  /// No description provided for @scene_custom_empty_body.
  ///
  /// In zh_Hant, this message translates to:
  /// **'為這間聊天室建立一段只屬於你的故事。'**
  String get scene_custom_empty_body;

  /// No description provided for @scene_add.
  ///
  /// In zh_Hant, this message translates to:
  /// **'新增劇場'**
  String get scene_add;

  /// No description provided for @scene_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'劇場'**
  String get scene_title;

  /// No description provided for @scene_tab_creator.
  ///
  /// In zh_Hant, this message translates to:
  /// **'創作者劇場'**
  String get scene_tab_creator;

  /// No description provided for @scene_tab_custom.
  ///
  /// In zh_Hant, this message translates to:
  /// **'自行創建'**
  String get scene_tab_custom;

  /// No description provided for @chat_book_player.
  ///
  /// In zh_Hant, this message translates to:
  /// **'玩家'**
  String get chat_book_player;

  /// No description provided for @chat_book_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'對話紀錄'**
  String get chat_book_title;

  /// No description provided for @chat_book_export_pdf.
  ///
  /// In zh_Hant, this message translates to:
  /// **'匯出 PDF'**
  String get chat_book_export_pdf;

  /// No description provided for @chat_book_brand.
  ///
  /// In zh_Hant, this message translates to:
  /// **'— 戀戀拾光'**
  String get chat_book_brand;

  /// No description provided for @chat_book_change_cover.
  ///
  /// In zh_Hant, this message translates to:
  /// **'更換封面'**
  String get chat_book_change_cover;

  /// No description provided for @chat_book_cover_subtitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'與你的拾光 · 對話紀念書'**
  String get chat_book_cover_subtitle;

  /// No description provided for @chat_book_choose_cover.
  ///
  /// In zh_Hant, this message translates to:
  /// **'選擇紀念書封面'**
  String get chat_book_choose_cover;

  /// No description provided for @chat_book_initial_story.
  ///
  /// In zh_Hant, this message translates to:
  /// **'初始故事'**
  String get chat_book_initial_story;

  /// No description provided for @chat_book_transcript_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{characterName} · 對話紀錄'**
  String chat_book_transcript_title(String characterName);

  /// No description provided for @chat_book_continuation.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{name} · 續'**
  String chat_book_continuation(String name);

  /// No description provided for @chat_book_previous_page.
  ///
  /// In zh_Hant, this message translates to:
  /// **'上一頁'**
  String get chat_book_previous_page;

  /// No description provided for @chat_book_next_page.
  ///
  /// In zh_Hant, this message translates to:
  /// **'下一頁'**
  String get chat_book_next_page;

  /// No description provided for @chat_book_photo_message.
  ///
  /// In zh_Hant, this message translates to:
  /// **'〔照片〕'**
  String get chat_book_photo_message;

  /// No description provided for @chat_book_audio_message.
  ///
  /// In zh_Hant, this message translates to:
  /// **'〔語音訊息〕'**
  String get chat_book_audio_message;

  /// No description provided for @chat_book_generic_message.
  ///
  /// In zh_Hant, this message translates to:
  /// **'〔訊息〕'**
  String get chat_book_generic_message;

  /// No description provided for @chat_book_export_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'匯出 PDF 失敗：{error}'**
  String chat_book_export_failed(String error);

  /// No description provided for @email_policy_open_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'無法開啟{title}，請確認網路後再試。'**
  String email_policy_open_failed(String title);

  /// No description provided for @email_policy_read_instruction.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請先開啟並閱讀完整{title}。閱讀後回到《戀戀拾光》，即可按下「我已閱讀並同意」。'**
  String email_policy_read_instruction(String title);

  /// No description provided for @email_policy_opening.
  ///
  /// In zh_Hant, this message translates to:
  /// **'正在開啟……'**
  String get email_policy_opening;

  /// No description provided for @email_policy_read_full.
  ///
  /// In zh_Hant, this message translates to:
  /// **'閱讀完整{title}'**
  String email_policy_read_full(String title);

  /// No description provided for @email_policy_opened_ready.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已開啟{title}，可以確認同意。'**
  String email_policy_opened_ready(String title);

  /// No description provided for @email_policy_not_opened.
  ///
  /// In zh_Hant, this message translates to:
  /// **'尚未開啟{title}。'**
  String email_policy_not_opened(String title);

  /// No description provided for @email_policy_cancel_login.
  ///
  /// In zh_Hant, this message translates to:
  /// **'取消登入'**
  String get email_policy_cancel_login;

  /// No description provided for @email_policy_agree.
  ///
  /// In zh_Hant, this message translates to:
  /// **'我已閱讀並同意'**
  String get email_policy_agree;

  /// No description provided for @email_policy_status_check_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前無法確認條款狀態，請稍後再試。'**
  String get email_policy_status_check_failed;

  /// No description provided for @email_policy_login_notice.
  ///
  /// In zh_Hant, this message translates to:
  /// **'首次登入或條款更新時，系統將請您閱讀並同意服務條款及隱私權政策。'**
  String get email_policy_login_notice;

  /// No description provided for @email_policy_refresh.
  ///
  /// In zh_Hant, this message translates to:
  /// **'重新整理'**
  String get email_policy_refresh;

  /// No description provided for @email_policy_page_load_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'頁面載入失敗'**
  String get email_policy_page_load_failed;

  /// No description provided for @email_policy_check_network.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請確認網路連線後再試一次。'**
  String get email_policy_check_network;

  /// No description provided for @email_policy_reload.
  ///
  /// In zh_Hant, this message translates to:
  /// **'重新載入'**
  String get email_policy_reload;

  /// No description provided for @login_method_info_google_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'Google 快速登入'**
  String get login_method_info_google_title;

  /// No description provided for @login_method_info_apple_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'Apple 登入'**
  String get login_method_info_apple_title;

  /// No description provided for @login_method_info_facebook_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'Facebook 登入'**
  String get login_method_info_facebook_title;

  /// No description provided for @login_method_info_email_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'戀戀帳號（Email）'**
  String get login_method_info_email_title;

  /// No description provided for @login_method_info_email_provider.
  ///
  /// In zh_Hant, this message translates to:
  /// **'戀戀帳號（Email）'**
  String get login_method_info_email_provider;

  /// No description provided for @login_method_info_content.
  ///
  /// In zh_Hant, this message translates to:
  /// **'使用 {providerName} 登入《戀戀拾光》。\n\n請注意：\n\n• {providerName} 與其他登入方式為不同帳號系統。\n\n• 若使用 {providerName} 建立帳號，請持續使用相同方式登入。\n\n• 角色資料、聊天紀錄與購買內容不會與其他登入方式互通。\n\n建議首次登入後持續使用相同的登入方式，以避免建立不同帳號而導致資料無法共用。'**
  String login_method_info_content(String providerName);

  /// No description provided for @login_method_info_got_it.
  ///
  /// In zh_Hant, this message translates to:
  /// **'知道了'**
  String get login_method_info_got_it;

  /// No description provided for @creator_studio_delete_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除失敗：{error}'**
  String creator_studio_delete_failed(String error);

  /// No description provided for @creator_studio_subtitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'收藏靈感，整理角色，慢慢完成你的作品'**
  String get creator_studio_subtitle;

  /// No description provided for @creator_studio_load_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'工作室讀取失敗：{error}'**
  String creator_studio_load_failed(String error);

  /// No description provided for @creator_studio_add_character.
  ///
  /// In zh_Hant, this message translates to:
  /// **'新增角色'**
  String get creator_studio_add_character;

  /// No description provided for @creator_studio_public_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'公開角色'**
  String get creator_studio_public_title;

  /// No description provided for @creator_studio_public_subtitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已上架，可被其他玩家認識'**
  String get creator_studio_public_subtitle;

  /// No description provided for @creator_studio_public_empty.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前沒有公開角色'**
  String get creator_studio_public_empty;

  /// No description provided for @creator_studio_private_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'私人角色'**
  String get creator_studio_private_title;

  /// No description provided for @creator_studio_private_subtitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'只有你自己看得到'**
  String get creator_studio_private_subtitle;

  /// No description provided for @creator_studio_private_empty.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前沒有私人角色'**
  String get creator_studio_private_empty;

  /// No description provided for @creator_studio_draft_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'草稿'**
  String get creator_studio_draft_title;

  /// No description provided for @creator_studio_draft_subtitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'尚未完成的創作'**
  String get creator_studio_draft_subtitle;

  /// No description provided for @creator_studio_draft_empty.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前沒有尚未完成的草稿'**
  String get creator_studio_draft_empty;

  /// No description provided for @creator_studio_draft_empty_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'這裡還沒有草稿'**
  String get creator_studio_draft_empty_title;

  /// No description provided for @creator_studio_draft_empty_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'靈感來了，就先記在這裡吧'**
  String get creator_studio_draft_empty_hint;

  /// No description provided for @creator_studio_status_public.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已公開'**
  String get creator_studio_status_public;

  /// No description provided for @creator_studio_status_private.
  ///
  /// In zh_Hant, this message translates to:
  /// **'私人'**
  String get creator_studio_status_private;

  /// No description provided for @creator_studio_status_draft.
  ///
  /// In zh_Hant, this message translates to:
  /// **'草稿'**
  String get creator_studio_status_draft;

  /// No description provided for @creator_studio_character_load_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色資料讀取失敗'**
  String get creator_studio_character_load_failed;

  /// No description provided for @creator_studio_delete_draft_tooltip.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除草稿'**
  String get creator_studio_delete_draft_tooltip;

  /// No description provided for @creator_studio_unnamed_creator.
  ///
  /// In zh_Hant, this message translates to:
  /// **'未命名創作者'**
  String get creator_studio_unnamed_creator;

  /// No description provided for @creator_studio_no_bio.
  ///
  /// In zh_Hant, this message translates to:
  /// **'尚未填寫自我介紹'**
  String get creator_studio_no_bio;

  /// No description provided for @chat_input_tools.
  ///
  /// In zh_Hant, this message translates to:
  /// **'功能'**
  String get chat_input_tools;

  /// No description provided for @chat_input_expand_tools.
  ///
  /// In zh_Hant, this message translates to:
  /// **'展開功能'**
  String get chat_input_expand_tools;

  /// No description provided for @chat_input_stop.
  ///
  /// In zh_Hant, this message translates to:
  /// **'停止'**
  String get chat_input_stop;

  /// No description provided for @chat_input_send.
  ///
  /// In zh_Hant, this message translates to:
  /// **'傳送'**
  String get chat_input_send;

  /// No description provided for @chat_side_menu_section_chat.
  ///
  /// In zh_Hant, this message translates to:
  /// **'聊天'**
  String get chat_side_menu_section_chat;

  /// No description provided for @chat_side_menu_section_relationship.
  ///
  /// In zh_Hant, this message translates to:
  /// **'關係'**
  String get chat_side_menu_section_relationship;

  /// No description provided for @chat_side_menu_section_memory.
  ///
  /// In zh_Hant, this message translates to:
  /// **'記憶管理'**
  String get chat_side_menu_section_memory;

  /// No description provided for @character_navigator_confidential_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'機密檔案'**
  String get character_navigator_confidential_title;

  /// No description provided for @character_navigator_unavailable_message.
  ///
  /// In zh_Hant, this message translates to:
  /// **'此角色可能已轉為私人、下架、違規封存或刪除。'**
  String get character_navigator_unavailable_message;

  /// No description provided for @character_navigator_got_it.
  ///
  /// In zh_Hant, this message translates to:
  /// **'我知道了'**
  String get character_navigator_got_it;

  /// No description provided for @character_navigator_load_failed_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'讀取失敗'**
  String get character_navigator_load_failed_title;

  /// No description provided for @character_navigator_load_failed_message.
  ///
  /// In zh_Hant, this message translates to:
  /// **'暫時無法讀取角色資料，請稍後再試。'**
  String get character_navigator_load_failed_message;

  /// No description provided for @character_navigator_confirm.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確定'**
  String get character_navigator_confirm;

  /// No description provided for @character_profile_add_bookmark.
  ///
  /// In zh_Hant, this message translates to:
  /// **'收藏角色'**
  String get character_profile_add_bookmark;

  /// No description provided for @character_profile_remove_bookmark.
  ///
  /// In zh_Hant, this message translates to:
  /// **'取消收藏'**
  String get character_profile_remove_bookmark;

  /// No description provided for @character_profile_pronoun_female.
  ///
  /// In zh_Hant, this message translates to:
  /// **'她'**
  String get character_profile_pronoun_female;

  /// No description provided for @character_profile_pronoun_male.
  ///
  /// In zh_Hant, this message translates to:
  /// **'他'**
  String get character_profile_pronoun_male;

  /// No description provided for @character_profile_pronoun_neutral.
  ///
  /// In zh_Hant, this message translates to:
  /// **'它'**
  String get character_profile_pronoun_neutral;

  /// No description provided for @chat_home_pin_limit_reached.
  ///
  /// In zh_Hant, this message translates to:
  /// **'最多可置頂 3 個聊天室，請先取消其他置頂聊天室。'**
  String get chat_home_pin_limit_reached;

  /// No description provided for @chat_home_pinned_success.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已置頂聊天室'**
  String get chat_home_pinned_success;

  /// No description provided for @chat_home_unpinned_success.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已取消置頂'**
  String get chat_home_unpinned_success;

  /// No description provided for @chat_home_pin_update_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'更新置頂狀態失敗：{error}'**
  String chat_home_pin_update_failed(String error);

  /// No description provided for @chat_home_unpin.
  ///
  /// In zh_Hant, this message translates to:
  /// **'取消置頂'**
  String get chat_home_unpin;

  /// No description provided for @chat_home_pin.
  ///
  /// In zh_Hant, this message translates to:
  /// **'置頂聊天室'**
  String get chat_home_pin;

  /// No description provided for @chat_home_time_label.
  ///
  /// In zh_Hant, this message translates to:
  /// **'時間：{time}'**
  String chat_home_time_label(String time);

  /// No description provided for @main_check_in_already_done.
  ///
  /// In zh_Hant, this message translates to:
  /// **'今天已經簽到過囉'**
  String get main_check_in_already_done;

  /// No description provided for @nav_recommend.
  ///
  /// In zh_Hant, this message translates to:
  /// **'推薦'**
  String get nav_recommend;

  /// No description provided for @moments_auto_reply_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'允許 AI 自動回覆玩家動態'**
  String get moments_auto_reply_title;

  /// No description provided for @moments_auto_reply_description.
  ///
  /// In zh_Hant, this message translates to:
  /// **'開啟後，角色才會被系統安排回覆玩家。'**
  String get moments_auto_reply_description;

  /// No description provided for @mailOriginalQuestionLabel.
  ///
  /// In zh_Hant, this message translates to:
  /// **'你原本詢問'**
  String get mailOriginalQuestionLabel;

  /// No description provided for @hidden_moments_empty_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'暫時還沒有被隱藏的動態喔'**
  String get hidden_moments_empty_hint;

  /// No description provided for @moment_search_unavailable.
  ///
  /// In zh_Hant, this message translates to:
  /// **'搜尋暫時無法使用，請稍後再試。'**
  String get moment_search_unavailable;

  /// No description provided for @moment_search_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'搜尋公開貼文、角色或創作者'**
  String get moment_search_hint;

  /// No description provided for @moment_search_instruction.
  ///
  /// In zh_Hant, this message translates to:
  /// **'輸入貼文內容、角色名稱或創作者名稱'**
  String get moment_search_instruction;

  /// No description provided for @moment_search_no_results.
  ///
  /// In zh_Hant, this message translates to:
  /// **'找不到相關的公開貼文'**
  String get moment_search_no_results;

  /// No description provided for @settingsErrorTitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'發生錯誤'**
  String get settingsErrorTitle;

  /// No description provided for @settingsChangePasswordSubtitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'驗證目前密碼後設定新的登入密碼'**
  String get settingsChangePasswordSubtitle;

  /// No description provided for @settingsCreatorGuidelines.
  ///
  /// In zh_Hant, this message translates to:
  /// **'創作者規範'**
  String get settingsCreatorGuidelines;

  /// No description provided for @settingsPlayGuide.
  ///
  /// In zh_Hant, this message translates to:
  /// **'遊玩指南'**
  String get settingsPlayGuide;

  /// No description provided for @language_selection_subtitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'選擇你習慣的語言'**
  String get language_selection_subtitle;

  /// No description provided for @search_character_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'搜尋角色、創作者、職業或標籤'**
  String get search_character_hint;

  /// No description provided for @search_character_clear.
  ///
  /// In zh_Hant, this message translates to:
  /// **'清除'**
  String get search_character_clear;

  /// No description provided for @search_character_recent.
  ///
  /// In zh_Hant, this message translates to:
  /// **'最近搜尋'**
  String get search_character_recent;

  /// No description provided for @search_character_load_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'搜尋資料載入失敗，請稍後再試。'**
  String get search_character_load_failed;

  /// No description provided for @search_character_popular.
  ///
  /// In zh_Hant, this message translates to:
  /// **'大家最近都在喜歡'**
  String get search_character_popular;

  /// No description provided for @search_character_result_count.
  ///
  /// In zh_Hant, this message translates to:
  /// **'找到 {count} 位角色'**
  String search_character_result_count(int count);

  /// No description provided for @shop_tab_monthly.
  ///
  /// In zh_Hant, this message translates to:
  /// **'月卡專區'**
  String get shop_tab_monthly;

  /// No description provided for @shop_joined_days.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已來到戀戀拾光 {days} 天'**
  String shop_joined_days(int days);

  /// No description provided for @shop_vip_tier_1_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'初見傾心'**
  String get shop_vip_tier_1_title;

  /// No description provided for @shop_vip_tier_1_reward.
  ///
  /// In zh_Hant, this message translates to:
  /// **'20 點花花 + 專屬新手稱號'**
  String get shop_vip_tier_1_reward;

  /// No description provided for @shop_vip_tier_2_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'微光悸動'**
  String get shop_vip_tier_2_title;

  /// No description provided for @shop_vip_tier_2_reward.
  ///
  /// In zh_Hant, this message translates to:
  /// **'專屬頭像框【微光悸動】'**
  String get shop_vip_tier_2_reward;

  /// No description provided for @shop_vip_tier_3_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'星空呢喃'**
  String get shop_vip_tier_3_title;

  /// No description provided for @shop_vip_tier_3_reward.
  ///
  /// In zh_Hant, this message translates to:
  /// **'專屬聊天氣泡 + 50 點花花'**
  String get shop_vip_tier_3_reward;

  /// No description provided for @shop_vip_tier_4_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'浪漫夕陽'**
  String get shop_vip_tier_4_title;

  /// No description provided for @shop_vip_tier_4_reward.
  ///
  /// In zh_Hant, this message translates to:
  /// **'專屬 App 桌面圖示 (Icon)'**
  String get shop_vip_tier_4_reward;

  /// No description provided for @shop_vip_tier_5_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'怦然心動'**
  String get shop_vip_tier_5_title;

  /// No description provided for @shop_vip_tier_5_reward.
  ///
  /// In zh_Hant, this message translates to:
  /// **'點擊螢幕特效 (Lottie) + 100 點花花'**
  String get shop_vip_tier_5_reward;

  /// No description provided for @shop_vip_tier_6_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'永恆誓約'**
  String get shop_vip_tier_6_title;

  /// No description provided for @shop_vip_tier_6_reward.
  ///
  /// In zh_Hant, this message translates to:
  /// **'進階動態頭像框 + 200 點花花'**
  String get shop_vip_tier_6_reward;

  /// No description provided for @shop_vip_tier_7_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'靈魂交會'**
  String get shop_vip_tier_7_title;

  /// No description provided for @shop_vip_tier_7_reward.
  ///
  /// In zh_Hant, this message translates to:
  /// **'動態聊天氣泡特效 + 專屬進階稱號'**
  String get shop_vip_tier_7_reward;

  /// No description provided for @shop_vip_tier_8_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'專屬守候'**
  String get shop_vip_tier_8_title;

  /// No description provided for @shop_vip_tier_8_reward.
  ///
  /// In zh_Hant, this message translates to:
  /// **'頂級動態名牌 + 500 點花花'**
  String get shop_vip_tier_8_reward;

  /// No description provided for @shop_vip_tier_9_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'璀璨星河'**
  String get shop_vip_tier_9_title;

  /// No description provided for @shop_vip_tier_9_reward.
  ///
  /// In zh_Hant, this message translates to:
  /// **'專屬進場 Lottie 特效 + 專屬客服'**
  String get shop_vip_tier_9_reward;

  /// No description provided for @shop_vip_tier_10_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'頂級摯愛'**
  String get shop_vip_tier_10_title;

  /// No description provided for @shop_vip_tier_10_reward.
  ///
  /// In zh_Hant, this message translates to:
  /// **'【實體 VIP 專屬禮盒】(手寫信+代表娃)'**
  String get shop_vip_tier_10_reward;

  /// No description provided for @shop_vip_total_bond.
  ///
  /// In zh_Hant, this message translates to:
  /// **'累積浪漫羈絆'**
  String get shop_vip_total_bond;

  /// No description provided for @shop_vip_all_unlocked.
  ///
  /// In zh_Hant, this message translates to:
  /// **'您已解鎖所有頂級特權！'**
  String get shop_vip_all_unlocked;

  /// No description provided for @shop_vip_next_unlock.
  ///
  /// In zh_Hant, this message translates to:
  /// **'再儲值 NT\$ {amount} 即可解鎖下一階'**
  String shop_vip_next_unlock(int amount);

  /// No description provided for @call_connecting.
  ///
  /// In zh_Hant, this message translates to:
  /// **'電話接通中...'**
  String get call_connecting;

  /// No description provided for @call_listening_auto_send.
  ///
  /// In zh_Hant, this message translates to:
  /// **'正在聆聽... (講完會自動發送)'**
  String get call_listening_auto_send;

  /// No description provided for @call_listening_release_to_send.
  ///
  /// In zh_Hant, this message translates to:
  /// **'正在聆聽... (鬆開手指發送)'**
  String get call_listening_release_to_send;

  /// No description provided for @call_sending_transcript.
  ///
  /// In zh_Hant, this message translates to:
  /// **' {text}\n\n(發送中...)'**
  String call_sending_transcript(String text);

  /// No description provided for @help_translation_fallback.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前尚未提供此語言的遊玩指南，暫時顯示繁體中文。'**
  String get help_translation_fallback;

  /// No description provided for @help_all_categories.
  ///
  /// In zh_Hant, this message translates to:
  /// **'全部'**
  String get help_all_categories;

  /// No description provided for @help_subtitle_companion.
  ///
  /// In zh_Hant, this message translates to:
  /// **'日常功能與貼心小幫手'**
  String get help_subtitle_companion;

  /// No description provided for @help_subtitle_ai_chat.
  ///
  /// In zh_Hant, this message translates to:
  /// **'聊天、語音與智慧互動相關'**
  String get help_subtitle_ai_chat;

  /// No description provided for @help_subtitle_creation.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色設定與創作功能相關'**
  String get help_subtitle_creation;

  /// No description provided for @help_subtitle_explore.
  ///
  /// In zh_Hant, this message translates to:
  /// **'探索角色與遊戲內容'**
  String get help_subtitle_explore;

  /// No description provided for @help_subtitle_care.
  ///
  /// In zh_Hant, this message translates to:
  /// **'溫柔陪伴與日常關懷'**
  String get help_subtitle_care;

  /// No description provided for @help_subtitle_general.
  ///
  /// In zh_Hant, this message translates to:
  /// **'常見功能與操作說明'**
  String get help_subtitle_general;

  /// No description provided for @chat_interact_fun.
  ///
  /// In zh_Hant, this message translates to:
  /// **'趣味玩法'**
  String get chat_interact_fun;

  /// No description provided for @memo_notification_permission_missing.
  ///
  /// In zh_Hant, this message translates to:
  /// **'尚未開啟通知權限，備忘錄仍會儲存，但不會顯示系統提醒。'**
  String get memo_notification_permission_missing;

  /// No description provided for @memo_saved_with_reminder.
  ///
  /// In zh_Hant, this message translates to:
  /// **'備忘錄已儲存，{characterName} 會提醒你！'**
  String memo_saved_with_reminder(String characterName);

  /// No description provided for @memo_saved_without_notification.
  ///
  /// In zh_Hant, this message translates to:
  /// **'備忘錄已儲存，但尚未開啟通知權限。'**
  String get memo_saved_without_notification;

  /// No description provided for @memo_updated_with_reminder.
  ///
  /// In zh_Hant, this message translates to:
  /// **'備忘錄已更新，{characterName} 會提醒你！'**
  String memo_updated_with_reminder(String characterName);

  /// No description provided for @memo_updated_without_notification.
  ///
  /// In zh_Hant, this message translates to:
  /// **'備忘錄已更新，但目前沒有通知權限。'**
  String get memo_updated_without_notification;

  /// No description provided for @memo_load_error.
  ///
  /// In zh_Hant, this message translates to:
  /// **'讀取資料時發生錯誤: {error}'**
  String memo_load_error(String error);

  /// No description provided for @story_summary_content_required.
  ///
  /// In zh_Hant, this message translates to:
  /// **'故事內容不能是空的'**
  String get story_summary_content_required;

  /// No description provided for @story_summary_edit_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'寫下你們的故事...'**
  String get story_summary_edit_hint;

  /// No description provided for @profile_section_basic_info.
  ///
  /// In zh_Hant, this message translates to:
  /// **'基本資料'**
  String get profile_section_basic_info;

  /// No description provided for @profile_section_about_me.
  ///
  /// In zh_Hant, this message translates to:
  /// **'關於這個我'**
  String get profile_section_about_me;

  /// No description provided for @dice_duel_you.
  ///
  /// In zh_Hant, this message translates to:
  /// **'你'**
  String get dice_duel_you;

  /// No description provided for @dice_duel_result_saved.
  ///
  /// In zh_Hant, this message translates to:
  /// **'對決結果已封存！'**
  String get dice_duel_result_saved;

  /// No description provided for @dice_duel_rolling.
  ///
  /// In zh_Hant, this message translates to:
  /// **'宇宙能量匯聚中...'**
  String get dice_duel_rolling;

  /// No description provided for @butterfly_loading_connecting.
  ///
  /// In zh_Hant, this message translates to:
  /// **'正在與時光連結...'**
  String get butterfly_loading_connecting;

  /// No description provided for @character_block_login_required.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請先登入後再封鎖角色'**
  String get character_block_login_required;

  /// No description provided for @character_block_self_forbidden.
  ///
  /// In zh_Hant, this message translates to:
  /// **'無法封鎖自己建立的角色'**
  String get character_block_self_forbidden;

  /// No description provided for @character_block_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'封鎖角色'**
  String get character_block_title;

  /// No description provided for @character_block_confirm_message.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確定要封鎖「{characterName}」嗎？\n\n封鎖後，你將不會再於邂逅、瞬間等推薦內容中看到這個角色。'**
  String character_block_confirm_message(String characterName);

  /// No description provided for @character_block_confirm.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確認封鎖'**
  String get character_block_confirm;

  /// No description provided for @character_block_success.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已封鎖「{characterName}」'**
  String character_block_success(String characterName);

  /// No description provided for @character_block_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'封鎖失敗，請稍後再試'**
  String get character_block_failed;

  /// No description provided for @character_unblock_success.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已解除封鎖'**
  String get character_unblock_success;

  /// No description provided for @character_unblock_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'解除封鎖失敗，請稍後再試'**
  String get character_unblock_failed;

  /// No description provided for @character_report_login_required.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請先登入後再檢舉角色'**
  String get character_report_login_required;

  /// No description provided for @character_report_self_forbidden.
  ///
  /// In zh_Hant, this message translates to:
  /// **'無法檢舉自己建立的角色'**
  String get character_report_self_forbidden;

  /// No description provided for @character_report_submitted.
  ///
  /// In zh_Hant, this message translates to:
  /// **'檢舉已送出，我們會進行審核'**
  String get character_report_submitted;

  /// No description provided for @character_report_open_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'無法開啟檢舉頁面，請稍後再試'**
  String get character_report_open_failed;

  /// No description provided for @chat_loader_error.
  ///
  /// In zh_Hant, this message translates to:
  /// **'讀取失敗：{error}'**
  String chat_loader_error(String error);

  /// No description provided for @announcement_connection_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'連線失敗，請稍後再試'**
  String get announcement_connection_failed;

  /// No description provided for @announcement_latest.
  ///
  /// In zh_Hant, this message translates to:
  /// **'最新'**
  String get announcement_latest;

  /// No description provided for @announcement_published_at.
  ///
  /// In zh_Hant, this message translates to:
  /// **'發布時間：{date}'**
  String announcement_published_at(String date);

  /// No description provided for @announcement_operations_team.
  ///
  /// In zh_Hant, this message translates to:
  /// **'戀戀拾光營運團隊'**
  String get announcement_operations_team;

  /// No description provided for @legal_creator_guidelines.
  ///
  /// In zh_Hant, this message translates to:
  /// **'創作者規範'**
  String get legal_creator_guidelines;

  /// No description provided for @legal_refresh.
  ///
  /// In zh_Hant, this message translates to:
  /// **'重新整理'**
  String get legal_refresh;

  /// No description provided for @legal_page_load_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'頁面載入失敗'**
  String get legal_page_load_failed;

  /// No description provided for @legal_check_connection_retry.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請確認網路連線後再試一次。'**
  String get legal_check_connection_retry;

  /// No description provided for @legal_reload.
  ///
  /// In zh_Hant, this message translates to:
  /// **'重新載入'**
  String get legal_reload;

  /// No description provided for @chat_web_purchase_unavailable.
  ///
  /// In zh_Hant, this message translates to:
  /// **'網頁版目前不提供儲值服務，請使用《戀戀拾光》App 購買花花或訂閱。'**
  String get chat_web_purchase_unavailable;

  /// No description provided for @chat_dont_show_again.
  ///
  /// In zh_Hant, this message translates to:
  /// **'不再顯示此提示'**
  String get chat_dont_show_again;

  /// No description provided for @chat_menu_save_transcript.
  ///
  /// In zh_Hant, this message translates to:
  /// **'保存對話紀錄'**
  String get chat_menu_save_transcript;

  /// No description provided for @chat_menu_reply_model.
  ///
  /// In zh_Hant, this message translates to:
  /// **'回覆模型'**
  String get chat_menu_reply_model;

  /// No description provided for @chat_reply_model_menu_tip.
  ///
  /// In zh_Hant, this message translates to:
  /// **'回覆模型搬家囉！現在可以從右上角選單找到它。'**
  String get chat_reply_model_menu_tip;

  /// No description provided for @defaultProfileName.
  ///
  /// In zh_Hant, this message translates to:
  /// **'預設檔案'**
  String get defaultProfileName;

  /// No description provided for @creator_social_links_manage.
  ///
  /// In zh_Hant, this message translates to:
  /// **'管理社群連結'**
  String get creator_social_links_manage;

  /// No description provided for @creator_social_links_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'個人／社群連結'**
  String get creator_social_links_title;

  /// No description provided for @creator_social_links_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'填入想公開顯示在創作者頁面的連結，未填寫的項目不會顯示。'**
  String get creator_social_links_hint;

  /// No description provided for @creator_social_links_website.
  ///
  /// In zh_Hant, this message translates to:
  /// **'個人網站'**
  String get creator_social_links_website;

  /// No description provided for @creator_social_links_saved.
  ///
  /// In zh_Hant, this message translates to:
  /// **'社群連結已儲存'**
  String get creator_social_links_saved;

  /// No description provided for @creator_social_links_load_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'讀取社群連結失敗，請稍後再試'**
  String get creator_social_links_load_failed;

  /// No description provided for @creator_social_links_save_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'儲存社群連結失敗，請稍後再試'**
  String get creator_social_links_save_failed;

  /// No description provided for @creator_social_links_open_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'無法開啟此連結'**
  String get creator_social_links_open_failed;

  /// No description provided for @chat_regenerate_bottom_tip.
  ///
  /// In zh_Hant, this message translates to:
  /// **'「重新生成」搬到這裡囉！想換一個回覆時，可以從這裡重新生成。'**
  String get chat_regenerate_bottom_tip;

  /// No description provided for @chat_continue_bottom_tip.
  ///
  /// In zh_Hant, this message translates to:
  /// **'「繼續」搬到這裡囉！想讓角色接著說時，可以從這裡繼續。'**
  String get chat_continue_bottom_tip;

  /// Subtitle shown below the language settings title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'選擇你習慣的語言'**
  String get languageSelectionSubtitle;

  /// Title for per-chat status display settings.
  ///
  /// In zh_Hant, this message translates to:
  /// **'狀態欄'**
  String get chatStatusBarTitle;

  /// Subtitle explaining status display settings.
  ///
  /// In zh_Hant, this message translates to:
  /// **'選擇想在聊天中顯示的資訊'**
  String get chatStatusBarSubtitle;

  /// Status field: mood.
  ///
  /// In zh_Hant, this message translates to:
  /// **'心情'**
  String get chatStatusMood;

  /// Status field: outfit.
  ///
  /// In zh_Hant, this message translates to:
  /// **'衣著'**
  String get chatStatusOutfit;

  /// Status field: relationship.
  ///
  /// In zh_Hant, this message translates to:
  /// **'關係'**
  String get chatStatusRelationship;

  /// Status field: thoughts.
  ///
  /// In zh_Hant, this message translates to:
  /// **'想法'**
  String get chatStatusThought;

  /// Status field: weather.
  ///
  /// In zh_Hant, this message translates to:
  /// **'天氣'**
  String get chatStatusWeather;

  /// Status field: current state.
  ///
  /// In zh_Hant, this message translates to:
  /// **'當前狀態'**
  String get chatStatusCurrentState;

  /// Status field: action.
  ///
  /// In zh_Hant, this message translates to:
  /// **'動作'**
  String get chatStatusAction;

  /// Status field: affection/affinity.
  ///
  /// In zh_Hant, this message translates to:
  /// **'好感度'**
  String get chatStatusAffinity;

  /// Title for persistent chat preferences.
  ///
  /// In zh_Hant, this message translates to:
  /// **'聊天偏好'**
  String get chatPreferenceTitle;

  /// Explanation for per-chat persistent preferences.
  ///
  /// In zh_Hant, this message translates to:
  /// **'這些設定只套用在目前聊天室，會持續生效，直到你修改或清除。'**
  String get chatPreferenceSubtitle;

  /// Example text shown in the persistent preference field.
  ///
  /// In zh_Hant, this message translates to:
  /// **'例如：\\n不要叫我寶貝\\n回覆短一點\\n不要頻繁替我補動作或表情'**
  String get chatPreferenceHint;

  /// Button to clear persistent chat preferences.
  ///
  /// In zh_Hant, this message translates to:
  /// **'清除'**
  String get chatPreferenceClear;

  /// Done button shared by chat settings sheets.
  ///
  /// In zh_Hant, this message translates to:
  /// **'完成'**
  String get chatSettingsDone;

  /// Label for the Resonance chat mode.
  ///
  /// In zh_Hant, this message translates to:
  /// **'共鳴'**
  String get chat_mode_resonance;

  /// No description provided for @chat_mode_gemini_cost.
  ///
  /// In zh_Hant, this message translates to:
  /// **'每日前 10 次免費，之後 1 點'**
  String get chat_mode_gemini_cost;

  /// No description provided for @chat_mode_gemini_desc.
  ///
  /// In zh_Hant, this message translates to:
  /// **'適合輕鬆聊天與日常陪伴。'**
  String get chat_mode_gemini_desc;

  /// No description provided for @chat_mode_story_cost.
  ///
  /// In zh_Hant, this message translates to:
  /// **'5 點'**
  String get chat_mode_story_cost;

  /// No description provided for @chat_mode_immersive_cost.
  ///
  /// In zh_Hant, this message translates to:
  /// **'7 點'**
  String get chat_mode_immersive_cost;

  /// No description provided for @chat_mode_resonance_cost.
  ///
  /// In zh_Hant, this message translates to:
  /// **'10 點'**
  String get chat_mode_resonance_cost;

  /// No description provided for @chat_mode_resonance_desc.
  ///
  /// In zh_Hant, this message translates to:
  /// **'更細膩地延伸情緒、關係張力與角色反應。'**
  String get chat_mode_resonance_desc;

  /// No description provided for @chat_mode_gemini_cost_short.
  ///
  /// In zh_Hant, this message translates to:
  /// **'1花'**
  String get chat_mode_gemini_cost_short;

  /// No description provided for @chat_mode_story_cost_short.
  ///
  /// In zh_Hant, this message translates to:
  /// **'5花'**
  String get chat_mode_story_cost_short;

  /// No description provided for @chat_mode_immersive_cost_short.
  ///
  /// In zh_Hant, this message translates to:
  /// **'7花'**
  String get chat_mode_immersive_cost_short;

  /// No description provided for @chat_mode_resonance_cost_short.
  ///
  /// In zh_Hant, this message translates to:
  /// **'10花'**
  String get chat_mode_resonance_cost_short;

  /// No description provided for @notification_channel_chat_description.
  ///
  /// In zh_Hant, this message translates to:
  /// **'用於接收角色的最新回覆與遊戲提醒。'**
  String get notification_channel_chat_description;

  /// No description provided for @subscription_star_contract_name.
  ///
  /// In zh_Hant, this message translates to:
  /// **'戀戀拾光．星之契約'**
  String get subscription_star_contract_name;

  /// No description provided for @moment_notification_comment_on_your_post.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{senderNickname}在妳的動態下留言：「{commentText}」'**
  String moment_notification_comment_on_your_post(
      Object commentText, Object senderNickname);

  /// No description provided for @moment_notification_new_reply_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'動態有新回應！💬'**
  String get moment_notification_new_reply_title;

  /// No description provided for @moment_notification_character_popularity_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色人氣爆發！🔥'**
  String get moment_notification_character_popularity_title;

  /// No description provided for @font_size_small.
  ///
  /// In zh_Hant, this message translates to:
  /// **'小'**
  String get font_size_small;

  /// No description provided for @font_size_standard.
  ///
  /// In zh_Hant, this message translates to:
  /// **'標準'**
  String get font_size_standard;

  /// No description provided for @font_size_slightly_large.
  ///
  /// In zh_Hant, this message translates to:
  /// **'稍大'**
  String get font_size_slightly_large;

  /// No description provided for @font_size_large.
  ///
  /// In zh_Hant, this message translates to:
  /// **'大'**
  String get font_size_large;

  /// No description provided for @font_size_extra_large.
  ///
  /// In zh_Hant, this message translates to:
  /// **'特大'**
  String get font_size_extra_large;

  /// No description provided for @font_selection_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'字體'**
  String get font_selection_title;

  /// No description provided for @font_selection_description.
  ///
  /// In zh_Hant, this message translates to:
  /// **'選一種最適合妳閱讀故事與聊天的字體。'**
  String get font_selection_description;

  /// No description provided for @font_size_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'字體大小'**
  String get font_size_title;

  /// No description provided for @font_selection_tagline.
  ///
  /// In zh_Hant, this message translates to:
  /// **'與你喜歡的他，再次寫下屬於你們的故事。'**
  String get font_selection_tagline;

  /// No description provided for @font_selection_applied_message.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已套用「{value1}」'**
  String font_selection_applied_message(Object value1);

  /// No description provided for @font_selection_local_storage_note.
  ///
  /// In zh_Hant, this message translates to:
  /// **'字體與字級會立即套用並保存在這台裝置；恢復預設外觀時會回到「拾光宋體＋標準大小」。'**
  String get font_selection_local_storage_note;

  /// No description provided for @inbox_customer_service_report.
  ///
  /// In zh_Hant, this message translates to:
  /// **'客服回報'**
  String get inbox_customer_service_report;

  /// No description provided for @inbox_content_text_message_player_title_send.
  ///
  /// In zh_Hant, this message translates to:
  /// **'玩家送出的標題'**
  String get inbox_content_text_message_player_title_send;

  /// No description provided for @inbox_content_text_message_player_content_send.
  ///
  /// In zh_Hant, this message translates to:
  /// **'玩家送出的內容'**
  String get inbox_content_text_message_player_content_send;

  /// No description provided for @avatar_frame_equipped_message.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已裝備「{value1}」'**
  String avatar_frame_equipped_message(Object value1);

  /// No description provided for @avatar_frame_unequip_frame_snackbar.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已卸下頭像框'**
  String get avatar_frame_unequip_frame_snackbar;

  /// No description provided for @avatar_frame_unequip_frame_message_event.
  ///
  /// In zh_Hant, this message translates to:
  /// **'活動頭像框'**
  String get avatar_frame_unequip_frame_message_event;

  /// No description provided for @avatar_frame_message.
  ///
  /// In zh_Hant, this message translates to:
  /// **'頭像框'**
  String get avatar_frame_message;

  /// No description provided for @avatar_frame_load_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'讀取頭像框失敗：{value1}'**
  String avatar_frame_load_failed(Object value1);

  /// No description provided for @avatar_frame_parse_frames_message_select.
  ///
  /// In zh_Hant, this message translates to:
  /// **'選擇你想使用的頭像框'**
  String get avatar_frame_parse_frames_message_select;

  /// No description provided for @avatar_frame_parse_frames_message_event.
  ///
  /// In zh_Hant, this message translates to:
  /// **'活動取得後永久保留，可隨時更換或卸下。'**
  String get avatar_frame_parse_frames_message_event;

  /// No description provided for @avatar_frame_parse_frames_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'不使用頭像框'**
  String get avatar_frame_parse_frames_title;

  /// No description provided for @avatar_frame_parse_frames_subtitle_avatar.
  ///
  /// In zh_Hant, this message translates to:
  /// **'顯示原本的頭像'**
  String get avatar_frame_parse_frames_subtitle_avatar;

  /// No description provided for @avatar_frame_parse_frames_message_event_shop_redeem_current.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前還沒有已擁有的頭像框。\n活動商店兌換後會出現在這裡。'**
  String get avatar_frame_parse_frames_message_event_shop_redeem_current;

  /// No description provided for @avatar_frame_parse_frames_message_event_variant_b.
  ///
  /// In zh_Hant, this message translates to:
  /// **'活動限定頭像框'**
  String get avatar_frame_parse_frames_message_event_variant_b;

  /// No description provided for @background_settings_message.
  ///
  /// In zh_Hant, this message translates to:
  /// **'限定背景'**
  String get background_settings_message;

  /// No description provided for @background_title_exclusive_photo_current.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前沒有專屬照片'**
  String get background_title_exclusive_photo_current;

  /// No description provided for @background_subtitle_unlock_character_photo.
  ///
  /// In zh_Hant, this message translates to:
  /// **'之後解鎖的角色照片會出現在這裡。'**
  String get background_subtitle_unlock_character_photo;

  /// No description provided for @background_title_login.
  ///
  /// In zh_Hant, this message translates to:
  /// **'登入後即可查看限定背景'**
  String get background_title_login;

  /// No description provided for @background_subtitle_redeem_chat_event.
  ///
  /// In zh_Hant, this message translates to:
  /// **'活動兌換取得的聊天室背景會保存在這裡。'**
  String get background_subtitle_redeem_chat_event;

  /// No description provided for @background_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'還沒有取得限定背景'**
  String get background_title;

  /// No description provided for @background_subtitle_event_shop_redeem_chat.
  ///
  /// In zh_Hant, this message translates to:
  /// **'活動商店兌換的聊天室背景，之後會出現在這裡。'**
  String get background_subtitle_event_shop_redeem_chat;

  /// No description provided for @background_is_limited_background_type_message_chat_event.
  ///
  /// In zh_Hant, this message translates to:
  /// **'活動限定聊天室背景'**
  String get background_is_limited_background_type_message_chat_event;

  /// No description provided for @background_is_limited_background_type_message_current_chat.
  ///
  /// In zh_Hant, this message translates to:
  /// **'要將「{value1}」設為目前聊天室的背景嗎？'**
  String background_is_limited_background_type_message_current_chat(
      Object value1);

  /// No description provided for @character_edit_message_character_settings.
  ///
  /// In zh_Hant, this message translates to:
  /// **'【角色性格與設定】\n{value1}'**
  String character_edit_message_character_settings(Object value1);

  /// No description provided for @character_edit_message.
  ///
  /// In zh_Hant, this message translates to:
  /// **'【說話語氣與風格】\n{value1}'**
  String character_edit_message(Object value1);

  /// No description provided for @character_edit_message_variant_b.
  ///
  /// In zh_Hant, this message translates to:
  /// **'【社交與環境互動】\n{value1}'**
  String character_edit_message_variant_b(Object value1);

  /// No description provided for @character_edit_save_to_draft_message_current_character.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前主要角色：【{value1}】\n'**
  String character_edit_save_to_draft_message_current_character(Object value1);

  /// No description provided for @character_edit_message_back.
  ///
  /// In zh_Hant, this message translates to:
  /// **'🚪 返回原本的 ProfilePage：{result}'**
  String character_edit_message_back(Object result);

  /// No description provided for @character_edit_save_character_message.
  ///
  /// In zh_Hant, this message translates to:
  /// **'📦 準備搬移 {value1} 則記憶碎片：'**
  String character_edit_save_character_message(Object value1);

  /// No description provided for @character_edit_message_complete.
  ///
  /// In zh_Hant, this message translates to:
  /// **'✅ 已完成搬移 {value1} 則記憶碎片'**
  String character_edit_message_complete(Object value1);

  /// No description provided for @character_edit_preload_first_voice_sample_message_background_start.
  ///
  /// In zh_Hant, this message translates to:
  /// **'⏳ 開始背景預載第一個 Voice：{voiceId}'**
  String character_edit_preload_first_voice_sample_message_background_start(
      Object voiceId);

  /// No description provided for @character_edit_preload_first_voice_sample_message_update.
  ///
  /// In zh_Hant, this message translates to:
  /// **'⚠️ Voice 清單已更新，略過舊的預載結果'**
  String get character_edit_preload_first_voice_sample_message_update;

  /// No description provided for @character_edit_preload_first_voice_sample_message_background_complete.
  ///
  /// In zh_Hant, this message translates to:
  /// **'✅ 第一個 Voice 已背景預載完成'**
  String
      get character_edit_preload_first_voice_sample_message_background_complete;

  /// No description provided for @character_edit_preload_first_voice_sample_message_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'⚠️ 第一個 Voice 預載失敗：'**
  String get character_edit_preload_first_voice_sample_message_failed;

  /// No description provided for @character_edit_preload_first_voice_sample_message.
  ///
  /// In zh_Hant, this message translates to:
  /// **'✅ matchVoiceFromBank 回傳：{value1}'**
  String character_edit_preload_first_voice_sample_message(Object value1);

  /// No description provided for @character_edit_error_voice.
  ///
  /// In zh_Hant, this message translates to:
  /// **'語音服務回傳格式錯誤'**
  String get character_edit_error_voice;

  /// No description provided for @character_edit_error_voice_variant_b.
  ///
  /// In zh_Hant, this message translates to:
  /// **'語音服務沒有回傳 previews'**
  String get character_edit_error_voice_variant_b;

  /// No description provided for @character_edit_message_success_voice_match.
  ///
  /// In zh_Hant, this message translates to:
  /// **'✅ 成功配對 {value1} 個 Voice Bank 聲音'**
  String character_edit_message_success_voice_match(Object value1);

  /// No description provided for @character_edit_message_failed_match.
  ///
  /// In zh_Hant, this message translates to:
  /// **'========== Voice Bank 配對失敗 =========='**
  String get character_edit_message_failed_match;

  /// No description provided for @character_edit_message_error_match.
  ///
  /// In zh_Hant, this message translates to:
  /// **'========== Voice Bank 配對未知錯誤 =========='**
  String get character_edit_message_error_match;

  /// No description provided for @character_edit_preview_voice_sample_error_preview.
  ///
  /// In zh_Hant, this message translates to:
  /// **'試聽服務回傳格式錯誤'**
  String get character_edit_preview_voice_sample_error_preview;

  /// No description provided for @character_edit_preview_voice_sample_error_preview_variant_b.
  ///
  /// In zh_Hant, this message translates to:
  /// **'試聽音訊資料為空'**
  String get character_edit_preview_voice_sample_error_preview_variant_b;

  /// No description provided for @character_edit_preview_voice_sample_error_failed_preview.
  ///
  /// In zh_Hant, this message translates to:
  /// **'試聽音訊解析失敗'**
  String get character_edit_preview_voice_sample_error_failed_preview;

  /// No description provided for @character_edit_test_voice_settings_message_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'========== testVoiceSettings 失敗 =========='**
  String get character_edit_test_voice_settings_message_failed;

  /// No description provided for @character_edit_confirm_voice_selection_message_selected.
  ///
  /// In zh_Hant, this message translates to:
  /// **'✅ Voice選定正式 Voice ID：{realVoiceId}'**
  String character_edit_confirm_voice_selection_message_selected(
      Object realVoiceId);

  /// No description provided for @character_edit_confirm_voice_selection_message_save_failed_select.
  ///
  /// In zh_Hant, this message translates to:
  /// **'========== 儲存 Voice Bank 選擇失敗 =========='**
  String get character_edit_confirm_voice_selection_message_save_failed_select;

  /// No description provided for @character_edit_confirm_voice_selection_message_failed_voice_selected.
  ///
  /// In zh_Hant, this message translates to:
  /// **'========== 選定 Voice Bank 聲音失敗 =========='**
  String
      get character_edit_confirm_voice_selection_message_failed_voice_selected;

  /// No description provided for @character_to_map_message_creator.
  ///
  /// In zh_Hant, this message translates to:
  /// **'神祕創作者'**
  String get character_to_map_message_creator;

  /// No description provided for @character_get_character_by_id_message_load_background_story.
  ///
  /// In zh_Hant, this message translates to:
  /// **'背景故事載入中...'**
  String get character_get_character_by_id_message_load_background_story;

  /// No description provided for @character_get_character_by_id_message_sync.
  ///
  /// In zh_Hant, this message translates to:
  /// **'初始劇情同步中...'**
  String get character_get_character_by_id_message_sync;

  /// No description provided for @character_get_character_by_id_message.
  ///
  /// In zh_Hant, this message translates to:
  /// **'正在準備開場白...'**
  String get character_get_character_by_id_message;

  /// No description provided for @character_get_character_by_id_message_background.
  ///
  /// In zh_Hant, this message translates to:
  /// **'正在加載背景...'**
  String get character_get_character_by_id_message_background;

  /// No description provided for @character_get_character_by_id_message_load.
  ///
  /// In zh_Hant, this message translates to:
  /// **'世界觀載入中...'**
  String get character_get_character_by_id_message_load;

  /// No description provided for @character_get_character_by_id_message_load_settings.
  ///
  /// In zh_Hant, this message translates to:
  /// **'正在載入角色核心設定...'**
  String get character_get_character_by_id_message_load_settings;

  /// No description provided for @character_get_character_by_id_message_variant_b.
  ///
  /// In zh_Hant, this message translates to:
  /// **'正在加載性格...'**
  String get character_get_character_by_id_message_variant_b;

  /// No description provided for @character_get_character_by_id_message_appearance.
  ///
  /// In zh_Hant, this message translates to:
  /// **'外貌描述加載中...'**
  String get character_get_character_by_id_message_appearance;

  /// No description provided for @character_get_character_by_id_message_variant_c.
  ///
  /// In zh_Hant, this message translates to:
  /// **'正在加載語氣...'**
  String get character_get_character_by_id_message_variant_c;

  /// No description provided for @character_get_character_by_id_message_load_variant_b.
  ///
  /// In zh_Hant, this message translates to:
  /// **'尚未讀取'**
  String get character_get_character_by_id_message_load_variant_b;

  /// No description provided for @character_get_character_by_id_message_variant_d.
  ///
  /// In zh_Hant, this message translates to:
  /// **'陌生人'**
  String get character_get_character_by_id_message_variant_d;

  /// No description provided for @character_get_character_by_id_message_load_variant_c.
  ///
  /// In zh_Hant, this message translates to:
  /// **'對話範例讀取中...'**
  String get character_get_character_by_id_message_load_variant_c;

  /// No description provided for @character_get_character_by_id_message_variant_e.
  ///
  /// In zh_Hant, this message translates to:
  /// **'初識'**
  String get character_get_character_by_id_message_variant_e;

  /// No description provided for @character_get_character_by_id_message_variant_f.
  ///
  /// In zh_Hant, this message translates to:
  /// **'熟識'**
  String get character_get_character_by_id_message_variant_f;

  /// No description provided for @character_get_character_by_id_message_variant_g.
  ///
  /// In zh_Hant, this message translates to:
  /// **'曖昧'**
  String get character_get_character_by_id_message_variant_g;

  /// No description provided for @chat_input_message_sticker.
  ///
  /// In zh_Hant, this message translates to:
  /// **'貼紙'**
  String get chat_input_message_sticker;

  /// No description provided for @chat_text.
  ///
  /// In zh_Hant, this message translates to:
  /// **'今日免費閒聊已達上限'**
  String get chat_text;

  /// No description provided for @chat_message_flowers_today_continue.
  ///
  /// In zh_Hant, this message translates to:
  /// **'今天的 10 次免費閒聊已使用完畢。\n\n接下來每次閒聊需支付 1 朵花花，是否繼續？'**
  String get chat_message_flowers_today_continue;

  /// No description provided for @chat_text_continue.
  ///
  /// In zh_Hant, this message translates to:
  /// **'同意並繼續'**
  String get chat_text_continue;

  /// No description provided for @chat_empty_message_label_current_sticker.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前還沒有可使用的貼紙。'**
  String get chat_empty_message_label_current_sticker;

  /// No description provided for @chat_empty_message_label_sticker.
  ///
  /// In zh_Hant, this message translates to:
  /// **'還沒有最近使用的貼紙'**
  String get chat_empty_message_label_sticker;

  /// No description provided for @chat_empty_message_label_sticker_variant_b.
  ///
  /// In zh_Hant, this message translates to:
  /// **'還沒有喜愛的貼紙'**
  String get chat_empty_message_label_sticker_variant_b;

  /// No description provided for @chat_empty_message_label_current_sticker_variant_b.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前還沒有可使用的貼紙'**
  String get chat_empty_message_label_current_sticker_variant_b;

  /// No description provided for @chat_empty_message_sticker.
  ///
  /// In zh_Hant, this message translates to:
  /// **'我的貼紙'**
  String get chat_empty_message_sticker;

  /// No description provided for @chat_empty_message.
  ///
  /// In zh_Hant, this message translates to:
  /// **'最近使用'**
  String get chat_empty_message;

  /// No description provided for @chat_empty_message_variant_b.
  ///
  /// In zh_Hant, this message translates to:
  /// **'喜愛'**
  String get chat_empty_message_variant_b;

  /// No description provided for @chat_send_sticker_message_current_unavailable_sticker.
  ///
  /// In zh_Hant, this message translates to:
  /// **'這張貼紙目前無法使用'**
  String get chat_send_sticker_message_current_unavailable_sticker;

  /// No description provided for @chat_message_theater.
  ///
  /// In zh_Hant, this message translates to:
  /// **'—— 劇場・{sceneTitle} ——'**
  String chat_message_theater(Object sceneTitle);

  /// No description provided for @chat_handle_regenerate_button_message_character_reply_again.
  ///
  /// In zh_Hant, this message translates to:
  /// **'將重新產生角色上一則回覆。'**
  String get chat_handle_regenerate_button_message_character_reply_again;

  /// No description provided for @creator_profile_reason_tile_message_report_select_reason.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請選擇檢舉「{creatorName}」的原因：'**
  String creator_profile_reason_tile_message_report_select_reason(
      Object creatorName);

  /// No description provided for @widget_key_message.
  ///
  /// In zh_Hant, this message translates to:
  /// **'狀態'**
  String get widget_key_message;

  /// No description provided for @widget_key_message_variant_b.
  ///
  /// In zh_Hant, this message translates to:
  /// **'地點'**
  String get widget_key_message_variant_b;

  /// No description provided for @widget_label_character.
  ///
  /// In zh_Hant, this message translates to:
  /// **'尚未有角色狀態'**
  String get widget_label_character;

  /// No description provided for @widget_format_post_time_label_moment_latest.
  ///
  /// In zh_Hant, this message translates to:
  /// **'最新動態'**
  String get widget_format_post_time_label_moment_latest;

  /// No description provided for @widget_format_post_time_label_update_moment.
  ///
  /// In zh_Hant, this message translates to:
  /// **'剛剛更新了動態'**
  String get widget_format_post_time_label_update_moment;

  /// No description provided for @widget_format_post_time_label_minutes_ago_update_moment.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{value1} 分鐘前更新了動態'**
  String widget_format_post_time_label_minutes_ago_update_moment(Object value1);

  /// No description provided for @widget_format_post_time_label_hours_ago_update_moment.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{value1} 小時前更新了動態'**
  String widget_format_post_time_label_hours_ago_update_moment(Object value1);

  /// No description provided for @widget_format_post_time_label_update_moment_days.
  ///
  /// In zh_Hant, this message translates to:
  /// **'昨天更新了動態'**
  String get widget_format_post_time_label_update_moment_days;

  /// No description provided for @widget_format_post_time_label_update_moment_days_ago.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{value1} 天前更新了動態'**
  String widget_format_post_time_label_update_moment_days_ago(Object value1);

  /// No description provided for @widget_format_post_time_label_update_moment_variant_b.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{value1}/{value2} 更新了動態'**
  String widget_format_post_time_label_update_moment_variant_b(
      Object value1, Object value2);

  /// No description provided for @widget_format_post_time_message_share_photo.
  ///
  /// In zh_Hant, this message translates to:
  /// **'分享了一張照片'**
  String get widget_format_post_time_message_share_photo;

  /// No description provided for @widget_format_post_time_message_update_moment.
  ///
  /// In zh_Hant, this message translates to:
  /// **'更新了一則動態'**
  String get widget_format_post_time_message_update_moment;

  /// No description provided for @widget_format_post_time_message_current_character_moment.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前還沒有角色動態'**
  String get widget_format_post_time_message_current_character_moment;

  /// No description provided for @widget_extract_daily_quote_message.
  ///
  /// In zh_Hant, this message translates to:
  /// **'地點：'**
  String get widget_extract_daily_quote_message;

  /// No description provided for @widget_format_daily_quote_time_message_today.
  ///
  /// In zh_Hant, this message translates to:
  /// **'還沒有留下今天的一句話'**
  String get widget_format_daily_quote_time_message_today;

  /// No description provided for @widget_load_period_care_state_message_today.
  ///
  /// In zh_Hant, this message translates to:
  /// **'「今天別太勉強自己，我陪妳慢慢來。」'**
  String get widget_load_period_care_state_message_today;

  /// No description provided for @widget_load_period_care_state_message_period_days.
  ///
  /// In zh_Hant, this message translates to:
  /// **'生理期第 {dayCount} 天'**
  String widget_load_period_care_state_message_period_days(Object dayCount);

  /// No description provided for @widget_load_period_care_state_message_days.
  ///
  /// In zh_Hant, this message translates to:
  /// **'「這幾天記得早點休息，別把自己累壞。」'**
  String get widget_load_period_care_state_message_days;

  /// No description provided for @widget_load_period_care_state_message_today_start.
  ///
  /// In zh_Hant, this message translates to:
  /// **'預計今天開始'**
  String get widget_load_period_care_state_message_today_start;

  /// No description provided for @widget_load_period_care_state_message_days_variant_b.
  ///
  /// In zh_Hant, this message translates to:
  /// **'預計還有 {daysUntil} 天'**
  String widget_load_period_care_state_message_days_variant_b(Object daysUntil);

  /// No description provided for @widget_load_period_care_state_message_today_variant_b.
  ///
  /// In zh_Hant, this message translates to:
  /// **'「辛苦了，今天也要好好照顧自己。」'**
  String get widget_load_period_care_state_message_today_variant_b;

  /// No description provided for @widget_load_period_care_state_message_period_end.
  ///
  /// In zh_Hant, this message translates to:
  /// **'生理期剛結束'**
  String get widget_load_period_care_state_message_period_end;

  /// No description provided for @widget_load_period_care_state_message_today_variant_c.
  ///
  /// In zh_Hant, this message translates to:
  /// **'「今天也記得好好照顧自己。」'**
  String get widget_load_period_care_state_message_today_variant_c;

  /// No description provided for @widget_load_period_care_state_message_current_reminder.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前沒有特別的週期提醒'**
  String get widget_load_period_care_state_message_current_reminder;

  /// No description provided for @widget_load_period_care_state_message.
  ///
  /// In zh_Hant, this message translates to:
  /// **'尚未有足夠的週期紀錄'**
  String get widget_load_period_care_state_message;

  /// No description provided for @widget_parse_character_birthday_message.
  ///
  /// In zh_Hant, this message translates to:
  /// **'年'**
  String get widget_parse_character_birthday_message;

  /// No description provided for @widget_parse_character_birthday_message_variant_b.
  ///
  /// In zh_Hant, this message translates to:
  /// **'月'**
  String get widget_parse_character_birthday_message_variant_b;

  /// No description provided for @widget_build_birthday_countdown_lines_message_character_birthday.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色生日'**
  String get widget_build_birthday_countdown_lines_message_character_birthday;

  /// No description provided for @widget_build_birthday_countdown_lines_message_birthday_settings.
  ///
  /// In zh_Hant, this message translates to:
  /// **'尚未設定生日'**
  String get widget_build_birthday_countdown_lines_message_birthday_settings;

  /// No description provided for @widget_build_birthday_countdown_lines_message_birthday_countdown.
  ///
  /// In zh_Hant, this message translates to:
  /// **'距離他的生日・{birthdayLabel}'**
  String widget_build_birthday_countdown_lines_message_birthday_countdown(
      Object birthdayLabel);

  /// No description provided for @widget_build_birthday_countdown_lines_message_today.
  ///
  /// In zh_Hant, this message translates to:
  /// **'就是今天'**
  String get widget_build_birthday_countdown_lines_message_today;

  /// No description provided for @widget_build_birthday_countdown_lines_message_days.
  ///
  /// In zh_Hant, this message translates to:
  /// **'還有 {days} 天'**
  String widget_build_birthday_countdown_lines_message_days(Object days);

  /// No description provided for @widget_build_birthday_countdown_lines_message.
  ///
  /// In zh_Hant, this message translates to:
  /// **'和他相遇'**
  String get widget_build_birthday_countdown_lines_message;

  /// No description provided for @widget_build_birthday_countdown_lines_message_variant_b.
  ///
  /// In zh_Hant, this message translates to:
  /// **'尚未有相遇紀錄'**
  String get widget_build_birthday_countdown_lines_message_variant_b;

  /// No description provided for @widget_build_birthday_countdown_lines_message_days_variant_b.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{value1} 天'**
  String widget_build_birthday_countdown_lines_message_days_variant_b(
      Object value1);

  /// No description provided for @widget_build_birthday_countdown_lines_message_variant_c.
  ///
  /// In zh_Hant, this message translates to:
  /// **'重要的日子'**
  String get widget_build_birthday_countdown_lines_message_variant_c;

  /// No description provided for @widget_build_birthday_countdown_lines_message_date_select.
  ///
  /// In zh_Hant, this message translates to:
  /// **'尚未選擇日期'**
  String get widget_build_birthday_countdown_lines_message_date_select;

  /// No description provided for @widget_build_birthday_countdown_lines_message_elapsed_days.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已過 {value1} 天'**
  String widget_build_birthday_countdown_lines_message_elapsed_days(
      Object value1);

  /// No description provided for @widget_settings_remove_title_character_latest.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色最新貼文'**
  String get widget_settings_remove_title_character_latest;

  /// No description provided for @widget_settings_remove_subtitle_moment_latest.
  ///
  /// In zh_Hant, this message translates to:
  /// **'不用打開 App，也能看到他的最新動態。'**
  String get widget_settings_remove_subtitle_moment_latest;

  /// No description provided for @widget_settings_remove_title_period.
  ///
  /// In zh_Hant, this message translates to:
  /// **'生理期陪伴'**
  String get widget_settings_remove_title_period;

  /// No description provided for @widget_settings_remove_subtitle_character_end.
  ///
  /// In zh_Hant, this message translates to:
  /// **'快到、進行中與結束後，都多一點角色的關心。'**
  String get widget_settings_remove_subtitle_character_end;

  /// No description provided for @widget_settings_remove_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'今日一句'**
  String get widget_settings_remove_title;

  /// No description provided for @widget_settings_remove_subtitle_days.
  ///
  /// In zh_Hant, this message translates to:
  /// **'每天打開手機，都有一句話在桌面等著妳。'**
  String get widget_settings_remove_subtitle_days;

  /// No description provided for @widget_settings_remove_title_reminder.
  ///
  /// In zh_Hant, this message translates to:
  /// **'紀念日／提醒'**
  String get widget_settings_remove_title_reminder;

  /// No description provided for @widget_settings_remove_subtitle_character_birthday_reminder.
  ///
  /// In zh_Hant, this message translates to:
  /// **'一起記住相遇、生日，也讓角色提醒妳重要的事。'**
  String get widget_settings_remove_subtitle_character_birthday_reminder;

  /// No description provided for @widget_settings_remove_title_character.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色狀態'**
  String get widget_settings_remove_title_character;

  /// No description provided for @widget_settings_remove_subtitle_chat_latest_mood.
  ///
  /// In zh_Hant, this message translates to:
  /// **'把聊天室最新的心情、狀態與地點帶到桌面。'**
  String get widget_settings_remove_subtitle_chat_latest_mood;

  /// No description provided for @widget_settings_size_label.
  ///
  /// In zh_Hant, this message translates to:
  /// **'中'**
  String get widget_settings_size_label;

  /// No description provided for @widget_settings_size_label_message_send.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已送出新增到桌面的請求。'**
  String get widget_settings_size_label_message_send;

  /// No description provided for @widget_settings_size_label_message_try_again_later_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'新增到桌面失敗，請稍後再試。'**
  String get widget_settings_size_label_message_try_again_later_failed;

  /// No description provided for @widget_settings_edit_saved_widget_message_character_reminder_again.
  ///
  /// In zh_Hant, this message translates to:
  /// **'舊版「角色待辦提醒」已併入「紀念日／提醒」，請重新建立。'**
  String get widget_settings_edit_saved_widget_message_character_reminder_again;

  /// No description provided for @widget_settings_delete_saved_widget_title_delete_small.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除小工具？'**
  String get widget_settings_delete_saved_widget_title_delete_small;

  /// No description provided for @widget_settings_delete_saved_widget_message_stop_display_long_press_home_after_delete.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確定要刪除「{value1}・{value2}」嗎？\n\n刪除後，桌面上的這顆小工具會停止顯示角色內容，並提示玩家長按桌面移除。'**
  String
      widget_settings_delete_saved_widget_message_stop_display_long_press_home_after_delete(
          Object value1, Object value2);

  /// No description provided for @widget_settings_delete_saved_widget_message_delete_settings_small.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已刪除小工具設定；桌面上的對應小工具已停用。'**
  String get widget_settings_delete_saved_widget_message_delete_settings_small;

  /// No description provided for @widget_settings_message_desktop_widget.
  ///
  /// In zh_Hant, this message translates to:
  /// **'桌面小工具'**
  String get widget_settings_message_desktop_widget;

  /// No description provided for @widget_settings_message_character_days.
  ///
  /// In zh_Hant, this message translates to:
  /// **'讓喜歡的角色陪妳出現在每一天。'**
  String get widget_settings_message_character_days;

  /// No description provided for @widget_settings_message_small.
  ///
  /// In zh_Hant, this message translates to:
  /// **'我的小工具'**
  String get widget_settings_message_small;

  /// No description provided for @widget_settings_message_desktop_widget_variant_b.
  ///
  /// In zh_Hant, this message translates to:
  /// **'還沒有桌面小工具'**
  String get widget_settings_message_desktop_widget_variant_b;

  /// No description provided for @widget_settings_message_character_reminder.
  ///
  /// In zh_Hant, this message translates to:
  /// **'選一個喜歡的角色，讓他的提醒、貼文或狀態出現在桌面上。'**
  String get widget_settings_message_character_reminder;

  /// No description provided for @widget_settings_message_size.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{value1}尺寸'**
  String widget_settings_message_size(Object value1);

  /// No description provided for @widget_settings_tooltip.
  ///
  /// In zh_Hant, this message translates to:
  /// **'新增到桌面'**
  String get widget_settings_tooltip;

  /// No description provided for @widget_settings_tooltip_small.
  ///
  /// In zh_Hant, this message translates to:
  /// **'編輯小工具'**
  String get widget_settings_tooltip_small;

  /// No description provided for @widget_settings_tooltip_delete_small.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除小工具'**
  String get widget_settings_tooltip_delete_small;

  /// No description provided for @widget_settings_message_desktop_widget_variant_c.
  ///
  /// In zh_Hant, this message translates to:
  /// **'新增桌面小工具'**
  String get widget_settings_message_desktop_widget_variant_c;

  /// No description provided for @widget_settings_message_character_photo_content_select_small.
  ///
  /// In zh_Hant, this message translates to:
  /// **'每個小工具都可以獨立選擇角色、角色照片與顯示內容，也可以同時放多個角色在桌面上。'**
  String get widget_settings_message_character_photo_content_select_small;

  /// No description provided for @widget_settings_desktop_type_selection_message_select_small.
  ///
  /// In zh_Hant, this message translates to:
  /// **'選擇小工具'**
  String get widget_settings_desktop_type_selection_message_select_small;

  /// No description provided for @widget_settings_desktop_type_selection_message_select.
  ///
  /// In zh_Hant, this message translates to:
  /// **'先選擇妳想放到桌面的陪伴方式。'**
  String get widget_settings_desktop_type_selection_message_select;

  /// No description provided for @widget_settings_go_to_photo_step_message_try_again_later_failed_load_character_photo.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色照片載入失敗，請稍後再試。'**
  String
      get widget_settings_go_to_photo_step_message_try_again_later_failed_load_character_photo;

  /// No description provided for @widget_settings_message_character_select.
  ///
  /// In zh_Hant, this message translates to:
  /// **'選擇角色'**
  String get widget_settings_message_character_select;

  /// No description provided for @widget_settings_message_character_friend_days.
  ///
  /// In zh_Hant, this message translates to:
  /// **'只顯示妳已加好友或曾經聊過天的角色。'**
  String get widget_settings_message_character_friend_days;

  /// No description provided for @widget_settings_hint_character_search.
  ///
  /// In zh_Hant, this message translates to:
  /// **'搜尋角色'**
  String get widget_settings_hint_character_search;

  /// No description provided for @widget_settings_message_try_again_later_failed_load_character.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色載入失敗，請稍後再試。'**
  String get widget_settings_message_try_again_later_failed_load_character;

  /// No description provided for @widget_settings_message_current_character_chat_friend_add.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前沒有符合的角色。先和角色聊聊天，或把他加入好友吧。'**
  String get widget_settings_message_current_character_chat_friend_add;

  /// No description provided for @widget_settings_message_character_photo_select.
  ///
  /// In zh_Hant, this message translates to:
  /// **'下一步・選擇角色照片'**
  String get widget_settings_message_character_photo_select;

  /// No description provided for @widget_settings_desktop_photo_selection_message_character_photo_select.
  ///
  /// In zh_Hant, this message translates to:
  /// **'選擇角色照片'**
  String
      get widget_settings_desktop_photo_selection_message_character_photo_select;

  /// No description provided for @widget_settings_desktop_photo_selection_message_current_affection_unlocked_photo.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前好感度 {value1}・已解鎖的照片可以直接使用。'**
  String
      widget_settings_desktop_photo_selection_message_current_affection_unlocked_photo(
          Object value1);

  /// No description provided for @widget_settings_desktop_photo_selection_message_current_character_photo.
  ///
  /// In zh_Hant, this message translates to:
  /// **'這個角色目前沒有可用照片。'**
  String
      get widget_settings_desktop_photo_selection_message_current_character_photo;

  /// No description provided for @widget_settings_desktop_photo_selection_message_required_affection_unlock_photo.
  ///
  /// In zh_Hant, this message translates to:
  /// **'需要好感度 {value1} 才能解鎖這張照片。'**
  String
      widget_settings_desktop_photo_selection_message_required_affection_unlock_photo(
          Object value1);

  /// No description provided for @widget_settings_message_photo_public.
  ///
  /// In zh_Hant, this message translates to:
  /// **'公開照片'**
  String get widget_settings_message_photo_public;

  /// No description provided for @widget_settings_message_unlock.
  ///
  /// In zh_Hant, this message translates to:
  /// **'好感 {value1} 解鎖'**
  String widget_settings_message_unlock(Object value1);

  /// No description provided for @widget_settings_message_unlocked.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已解鎖・好感 {value1}'**
  String widget_settings_message_unlocked(Object value1);

  /// No description provided for @widget_settings_message_content_settings.
  ///
  /// In zh_Hant, this message translates to:
  /// **'下一步・設定顯示內容'**
  String get widget_settings_message_content_settings;

  /// No description provided for @widget_settings_open_preview_message_player_select.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請先選擇一個玩家建立的事件／待辦。'**
  String get widget_settings_open_preview_message_player_select;

  /// No description provided for @widget_settings_pick_custom_memo_event_message_login_account.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請先登入帳號。'**
  String get widget_settings_pick_custom_memo_event_message_login_account;

  /// No description provided for @widget_settings_pick_custom_memo_event_message_memo_current_character.
  ///
  /// In zh_Hant, this message translates to:
  /// **'這個角色目前還沒有建立任何事件／備忘錄。'**
  String
      get widget_settings_pick_custom_memo_event_message_memo_current_character;

  /// No description provided for @widget_settings_pick_custom_memo_event_message_player_select.
  ///
  /// In zh_Hant, this message translates to:
  /// **'選擇玩家建立的事件'**
  String get widget_settings_pick_custom_memo_event_message_player_select;

  /// No description provided for @widget_settings_message_try_again_later_failed_load.
  ///
  /// In zh_Hant, this message translates to:
  /// **'事件讀取失敗，請稍後再試。'**
  String get widget_settings_message_try_again_later_failed_load;

  /// No description provided for @widget_settings_message_content_settings_variant_b.
  ///
  /// In zh_Hant, this message translates to:
  /// **'設定顯示內容'**
  String get widget_settings_message_content_settings_variant_b;

  /// No description provided for @widget_settings_subtitle_content.
  ///
  /// In zh_Hant, this message translates to:
  /// **'調整妳想在桌面上看到的內容。'**
  String get widget_settings_subtitle_content;

  /// No description provided for @widget_settings_message_small_variant_b.
  ///
  /// In zh_Hant, this message translates to:
  /// **'下一步・預覽小工具'**
  String get widget_settings_message_small_variant_b;

  /// No description provided for @widget_settings_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'貼文顯示'**
  String get widget_settings_title;

  /// No description provided for @widget_settings_title_variant_b.
  ///
  /// In zh_Hant, this message translates to:
  /// **'顯示貼文圖片'**
  String get widget_settings_title_variant_b;

  /// No description provided for @widget_settings_title_variant_c.
  ///
  /// In zh_Hant, this message translates to:
  /// **'顯示心動數'**
  String get widget_settings_title_variant_c;

  /// No description provided for @widget_settings_title_comment.
  ///
  /// In zh_Hant, this message translates to:
  /// **'顯示留言數'**
  String get widget_settings_title_comment;

  /// No description provided for @widget_settings_title_variant_d.
  ///
  /// In zh_Hant, this message translates to:
  /// **'隱私與陪伴'**
  String get widget_settings_title_variant_d;

  /// No description provided for @widget_settings_title_variant_e.
  ///
  /// In zh_Hant, this message translates to:
  /// **'隱私模式'**
  String get widget_settings_title_variant_e;

  /// No description provided for @widget_settings_subtitle_period_character.
  ///
  /// In zh_Hant, this message translates to:
  /// **'桌面只顯示角色關心，不直接寫出生理期資訊。'**
  String get widget_settings_subtitle_period_character;

  /// No description provided for @widget_settings_title_variant_f.
  ///
  /// In zh_Hant, this message translates to:
  /// **'詳細模式'**
  String get widget_settings_title_variant_f;

  /// No description provided for @widget_settings_subtitle_end.
  ///
  /// In zh_Hant, this message translates to:
  /// **'可顯示快到了、進行中或剛結束等週期狀態。'**
  String get widget_settings_subtitle_end;

  /// No description provided for @widget_settings_title_variant_g.
  ///
  /// In zh_Hant, this message translates to:
  /// **'顯示週期狀態'**
  String get widget_settings_title_variant_g;

  /// No description provided for @widget_settings_title_time.
  ///
  /// In zh_Hant, this message translates to:
  /// **'顯示時間'**
  String get widget_settings_title_time;

  /// No description provided for @widget_settings_title_update.
  ///
  /// In zh_Hant, this message translates to:
  /// **'更新方式'**
  String get widget_settings_title_update;

  /// No description provided for @widget_settings_message_update_days.
  ///
  /// In zh_Hant, this message translates to:
  /// **'每天更新一次'**
  String get widget_settings_message_update_days;

  /// No description provided for @widget_settings_message_update.
  ///
  /// In zh_Hant, this message translates to:
  /// **'每次打開 App 後更新'**
  String get widget_settings_message_update;

  /// No description provided for @widget_settings_text_update.
  ///
  /// In zh_Hant, this message translates to:
  /// **'打開 App 後更新'**
  String get widget_settings_text_update;

  /// No description provided for @widget_settings_title_content.
  ///
  /// In zh_Hant, this message translates to:
  /// **'紀念日內容'**
  String get widget_settings_title_content;

  /// No description provided for @widget_settings_title_days.
  ///
  /// In zh_Hant, this message translates to:
  /// **'相遇天數'**
  String get widget_settings_title_days;

  /// No description provided for @widget_settings_subtitle_character_today_days.
  ///
  /// In zh_Hant, this message translates to:
  /// **'顯示妳和角色認識到今天的天數。'**
  String get widget_settings_subtitle_character_today_days;

  /// No description provided for @widget_settings_subtitle_character_birthday.
  ///
  /// In zh_Hant, this message translates to:
  /// **'顯示距離角色生日還有多久。'**
  String get widget_settings_subtitle_character_birthday;

  /// No description provided for @widget_settings_title_player.
  ///
  /// In zh_Hant, this message translates to:
  /// **'玩家建立的事件／待辦'**
  String get widget_settings_title_player;

  /// No description provided for @widget_settings_message_memo_character_select_reminder.
  ///
  /// In zh_Hant, this message translates to:
  /// **'從這個角色的備忘錄／提醒中選擇一個事件或待辦。'**
  String get widget_settings_message_memo_character_select_reminder;

  /// No description provided for @widget_settings_message_selected.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已選：{_selectedMemoContent}'**
  String widget_settings_message_selected(Object _selectedMemoContent);

  /// No description provided for @widget_settings_message_select.
  ///
  /// In zh_Hant, this message translates to:
  /// **'最多選擇 3 項'**
  String get widget_settings_message_select;

  /// No description provided for @widget_settings_message_character.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色狀態最多顯示 3 項。'**
  String get widget_settings_message_character;

  /// No description provided for @widget_settings_message_small_variant_c.
  ///
  /// In zh_Hant, this message translates to:
  /// **'預覽小工具'**
  String get widget_settings_message_small_variant_c;

  /// No description provided for @widget_settings_title_confirm.
  ///
  /// In zh_Hant, this message translates to:
  /// **'最後確認'**
  String get widget_settings_title_confirm;

  /// No description provided for @widget_settings_subtitle_large.
  ///
  /// In zh_Hant, this message translates to:
  /// **'先看看放到桌面上大概會長什麼樣子。'**
  String get widget_settings_subtitle_large;

  /// No description provided for @widget_settings_title_size.
  ///
  /// In zh_Hant, this message translates to:
  /// **'尺寸'**
  String get widget_settings_title_size;

  /// No description provided for @widget_settings_title_variant_h.
  ///
  /// In zh_Hant, this message translates to:
  /// **'版型'**
  String get widget_settings_title_variant_h;

  /// No description provided for @widget_settings_label_photo.
  ///
  /// In zh_Hant, this message translates to:
  /// **'滿版照片'**
  String get widget_settings_label_photo;

  /// No description provided for @widget_settings_label_character.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色卡式'**
  String get widget_settings_label_character;

  /// No description provided for @widget_settings_message_sync.
  ///
  /// In zh_Hant, this message translates to:
  /// **'正在同步…'**
  String get widget_settings_message_sync;

  /// No description provided for @widget_settings_message_desktop_widget_add.
  ///
  /// In zh_Hant, this message translates to:
  /// **'加入桌面小工具'**
  String get widget_settings_message_desktop_widget_add;

  /// No description provided for @widget_settings_sample_lines_message_today_end.
  ///
  /// In zh_Hant, this message translates to:
  /// **'「今天比預想中早一點結束。」'**
  String get widget_settings_sample_lines_message_today_end;

  /// No description provided for @widget_settings_sample_lines_message_days.
  ///
  /// In zh_Hant, this message translates to:
  /// **'「這幾天別太勉強自己。」'**
  String get widget_settings_sample_lines_message_days;

  /// No description provided for @widget_settings_sample_lines_message_period.
  ///
  /// In zh_Hant, this message translates to:
  /// **'生理期進行中'**
  String get widget_settings_sample_lines_message_period;

  /// No description provided for @widget_settings_sample_lines_message_today.
  ///
  /// In zh_Hant, this message translates to:
  /// **'「今天多休息一點。」'**
  String get widget_settings_sample_lines_message_today;

  /// No description provided for @widget_settings_sample_lines_message_today_variant_b.
  ///
  /// In zh_Hant, this message translates to:
  /// **'「今天也別忘了好好吃飯。」'**
  String get widget_settings_sample_lines_message_today_variant_b;

  /// No description provided for @widget_settings_sample_lines_label_birthday_countdown.
  ///
  /// In zh_Hant, this message translates to:
  /// **'距離他的生日'**
  String get widget_settings_sample_lines_label_birthday_countdown;

  /// No description provided for @widget_settings_sample_lines_label_days.
  ///
  /// In zh_Hant, this message translates to:
  /// **'還有 12 天'**
  String get widget_settings_sample_lines_label_days;

  /// No description provided for @widget_settings_sample_lines_label_days_variant_b.
  ///
  /// In zh_Hant, this message translates to:
  /// **'128 天'**
  String get widget_settings_sample_lines_label_days_variant_b;

  /// No description provided for @widget_settings_sample_lines_message_mood.
  ///
  /// In zh_Hant, this message translates to:
  /// **'心情｜有點疲倦'**
  String get widget_settings_sample_lines_message_mood;

  /// No description provided for @widget_settings_sample_lines_message_end.
  ///
  /// In zh_Hant, this message translates to:
  /// **'狀態｜剛結束工作'**
  String get widget_settings_sample_lines_message_end;

  /// No description provided for @widget_settings_sample_lines_message.
  ///
  /// In zh_Hant, this message translates to:
  /// **'地點｜公司樓下'**
  String get widget_settings_sample_lines_message;

  /// No description provided for @widget_settings_sample_lines_message_variant_b.
  ///
  /// In zh_Hant, this message translates to:
  /// **'關係｜戀人'**
  String get widget_settings_sample_lines_message_variant_b;

  /// No description provided for @widget_settings_sample_lines_message_variant_c.
  ///
  /// In zh_Hant, this message translates to:
  /// **'衣著｜淺灰色針織衫'**
  String get widget_settings_sample_lines_message_variant_c;

  /// No description provided for @widget_settings_sample_lines_message_days_variant_b.
  ///
  /// In zh_Hant, this message translates to:
  /// **'天氣｜微涼'**
  String get widget_settings_sample_lines_message_days_variant_b;

  /// No description provided for @widget_settings_sample_lines_message_variant_d.
  ///
  /// In zh_Hant, this message translates to:
  /// **'想法｜想早點見到妳'**
  String get widget_settings_sample_lines_message_variant_d;

  /// No description provided for @widget_settings_sample_lines_message_variant_e.
  ///
  /// In zh_Hant, this message translates to:
  /// **'動作｜正在收拾桌面'**
  String get widget_settings_sample_lines_message_variant_e;

  /// No description provided for @widget_settings_sample_lines_message_affection.
  ///
  /// In zh_Hant, this message translates to:
  /// **'好感度｜安定而親近'**
  String get widget_settings_sample_lines_message_affection;

  /// No description provided for @edit_profile_message.
  ///
  /// In zh_Hant, this message translates to:
  /// **'個人裝扮'**
  String get edit_profile_message;

  /// No description provided for @edit_profile_message_current.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前未使用'**
  String get edit_profile_message_current;

  /// No description provided for @event_memory_character_load_characters_message_login_character_select.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請先登入後再選擇角色'**
  String
      get event_memory_character_load_characters_message_login_character_select;

  /// No description provided for @event_memory_character_center_message_memory_select.
  ///
  /// In zh_Hant, this message translates to:
  /// **'選擇想一起留下這段回憶的人'**
  String get event_memory_character_center_message_memory_select;

  /// No description provided for @event_memory_character_center_message_character_friend_add.
  ///
  /// In zh_Hant, this message translates to:
  /// **'只有你自己建立的角色，以及已加入好友的角色會出現在這裡。'**
  String get event_memory_character_center_message_character_friend_add;

  /// No description provided for @event_memory_character_center_message_current_character_select.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前沒有可以選擇的角色'**
  String get event_memory_character_center_message_current_character_select;

  /// No description provided for @event_memory_character_center_message_public_character_character_friend_add.
  ///
  /// In zh_Hant, this message translates to:
  /// **'建立自己的角色，或先將喜歡的公開角色加入好友。'**
  String
      get event_memory_character_center_message_public_character_character_friend_add;

  /// No description provided for @event_memory_character_message_character_select.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請先選擇角色'**
  String get event_memory_character_message_character_select;

  /// No description provided for @event_memory_character_message_continue.
  ///
  /// In zh_Hant, this message translates to:
  /// **'與 {value1} 繼續'**
  String event_memory_character_message_continue(Object value1);

  /// No description provided for @event_memory_character_card_message_private.
  ///
  /// In zh_Hant, this message translates to:
  /// **'我的・私人'**
  String get event_memory_character_card_message_private;

  /// No description provided for @event_memory_character_error_label_load_again.
  ///
  /// In zh_Hant, this message translates to:
  /// **'重新讀取'**
  String get event_memory_character_error_label_load_again;

  /// No description provided for @event_memory_collection_show_collection_intro_if_needed_message_collection.
  ///
  /// In zh_Hant, this message translates to:
  /// **'拾光收藏'**
  String
      get event_memory_collection_show_collection_intro_if_needed_message_collection;

  /// No description provided for @event_memory_collection_show_collection_intro_if_needed_message_collection_content.
  ///
  /// In zh_Hant, this message translates to:
  /// **'這裡是收藏列表，可以看看自己所有收藏的內容'**
  String
      get event_memory_collection_show_collection_intro_if_needed_message_collection_content;

  /// No description provided for @event_memory_collection_text_collection_login.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請先登入後查看收藏'**
  String get event_memory_collection_text_collection_login;

  /// No description provided for @event_memory_collection_message_memory.
  ///
  /// In zh_Hant, this message translates to:
  /// **'回憶'**
  String get event_memory_collection_message_memory;

  /// No description provided for @event_memory_collection_message_chat_background.
  ///
  /// In zh_Hant, this message translates to:
  /// **'聊天室背景'**
  String get event_memory_collection_message_chat_background;

  /// No description provided for @event_memory_collection_message_avatar_frame_collection.
  ///
  /// In zh_Hant, this message translates to:
  /// **'還沒有收藏頭像框喔'**
  String get event_memory_collection_message_avatar_frame_collection;

  /// No description provided for @event_memory_collection_message_avatar_frame.
  ///
  /// In zh_Hant, this message translates to:
  /// **'之後獲得的限定頭像框會出現在這裡。'**
  String get event_memory_collection_message_avatar_frame;

  /// No description provided for @event_memory_collection_message_collection_sticker.
  ///
  /// In zh_Hant, this message translates to:
  /// **'還沒有收藏貼紙喔'**
  String get event_memory_collection_message_collection_sticker;

  /// No description provided for @event_memory_collection_message_sticker.
  ///
  /// In zh_Hant, this message translates to:
  /// **'之後收集到的貼紙都會放在這裡。'**
  String get event_memory_collection_message_sticker;

  /// No description provided for @event_memory_collection_message_collection_chat_background.
  ///
  /// In zh_Hant, this message translates to:
  /// **'還沒有收藏聊天室背景喔'**
  String get event_memory_collection_message_collection_chat_background;

  /// No description provided for @event_memory_collection_message_chat_background_variant_b.
  ///
  /// In zh_Hant, this message translates to:
  /// **'之後獲得的限定聊天室背景會出現在這裡。'**
  String get event_memory_collection_message_chat_background_variant_b;

  /// No description provided for @event_memory_collection_tab_title_collection_temporary.
  ///
  /// In zh_Hant, this message translates to:
  /// **'暫時讀不到收藏'**
  String get event_memory_collection_tab_title_collection_temporary;

  /// No description provided for @event_memory_collection_tab_title_collection_memory.
  ///
  /// In zh_Hant, this message translates to:
  /// **'還沒有收藏回憶喔'**
  String get event_memory_collection_tab_title_collection_memory;

  /// No description provided for @event_memory_collection_tab_subtitle_limited_memory_complete.
  ///
  /// In zh_Hant, this message translates to:
  /// **'完成限定回憶後，可以把喜歡的片段留在這裡。'**
  String get event_memory_collection_tab_subtitle_limited_memory_complete;

  /// No description provided for @event_memory_collection_item_card_label.
  ///
  /// In zh_Hant, this message translates to:
  /// **'限定物品'**
  String get event_memory_collection_item_card_label;

  /// No description provided for @event_memory_collection_confirm_delete_owned_item_message_delete.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除限定物品？'**
  String get event_memory_collection_confirm_delete_owned_item_message_delete;

  /// No description provided for @event_memory_collection_confirm_delete_owned_item_message_after_delete_unavailable.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除後將無法再使用這個{_itemTypeLabel}，'**
  String
      event_memory_collection_confirm_delete_owned_item_message_after_delete_unavailable(
          Object _itemTypeLabel);

  /// No description provided for @event_memory_collection_confirm_delete_owned_item_message_collection.
  ///
  /// In zh_Hant, this message translates to:
  /// **'也不會再出現在「拾光收藏」中。\n\n'**
  String
      get event_memory_collection_confirm_delete_owned_item_message_collection;

  /// No description provided for @event_memory_collection_confirm_delete_owned_item_message_unavailable.
  ///
  /// In zh_Hant, this message translates to:
  /// **'這代表你將放棄這次取得的限定物品，且此操作無法復原。\n\n'**
  String
      get event_memory_collection_confirm_delete_owned_item_message_unavailable;

  /// No description provided for @event_memory_collection_confirm_delete_owned_item_message_delete_variant_b.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確定要刪除「{value1}」嗎？'**
  String
      event_memory_collection_confirm_delete_owned_item_message_delete_variant_b(
          Object value1);

  /// No description provided for @event_memory_collection_confirm_delete_owned_item_message_delete_variant_c.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已刪除限定物品'**
  String
      get event_memory_collection_confirm_delete_owned_item_message_delete_variant_c;

  /// No description provided for @event_memory_collection_confirm_delete_owned_item_message_not_found_delete.
  ///
  /// In zh_Hant, this message translates to:
  /// **'找不到這個限定物品，可能已經刪除了'**
  String
      get event_memory_collection_confirm_delete_owned_item_message_not_found_delete;

  /// No description provided for @event_memory_collection_confirm_delete_owned_item_message_collection_current_delete.
  ///
  /// In zh_Hant, this message translates to:
  /// **'這個收藏目前不能刪除'**
  String
      get event_memory_collection_confirm_delete_owned_item_message_collection_current_delete;

  /// No description provided for @event_memory_collection_show_preview_message.
  ///
  /// In zh_Hant, this message translates to:
  /// **'圖片準備中'**
  String get event_memory_collection_show_preview_message;

  /// No description provided for @event_memory_collection_show_preview_message_failed_load.
  ///
  /// In zh_Hant, this message translates to:
  /// **'圖片載入失敗'**
  String get event_memory_collection_show_preview_message_failed_load;

  /// No description provided for @event_memory_collection_save_to_gallery_message_save_current.
  ///
  /// In zh_Hant, this message translates to:
  /// **'網頁版目前不支援直接儲存到手機相簿'**
  String get event_memory_collection_save_to_gallery_message_save_current;

  /// No description provided for @event_memory_collection_save_to_gallery_message_save_memory.
  ///
  /// In zh_Hant, this message translates to:
  /// **'需要相簿權限才能儲存這段回憶'**
  String get event_memory_collection_save_to_gallery_message_save_memory;

  /// No description provided for @event_memory_collection_save_to_gallery_message_memory.
  ///
  /// In zh_Hant, this message translates to:
  /// **'回憶圖片還沒準備好，請再試一次'**
  String get event_memory_collection_save_to_gallery_message_memory;

  /// No description provided for @event_memory_collection_save_to_gallery_message_failed_memory.
  ///
  /// In zh_Hant, this message translates to:
  /// **'產生回憶圖片失敗'**
  String get event_memory_collection_save_to_gallery_message_failed_memory;

  /// No description provided for @event_memory_collection_save_to_gallery_message_save.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已儲存到手機相簿 ♡'**
  String get event_memory_collection_save_to_gallery_message_save;

  /// No description provided for @event_memory_collection_save_to_gallery_message_save_confirm_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'儲存失敗，請確認相簿權限後再試一次'**
  String
      get event_memory_collection_save_to_gallery_message_save_confirm_failed;

  /// No description provided for @event_memory_collection_delete_collection_title_collection_cancel.
  ///
  /// In zh_Hant, this message translates to:
  /// **'取消收藏？'**
  String get event_memory_collection_delete_collection_title_collection_cancel;

  /// No description provided for @event_memory_collection_delete_collection_message_collection_cancel_memory.
  ///
  /// In zh_Hant, this message translates to:
  /// **'取消收藏後，這段回憶將不會再出現在「拾光收藏」中。\n\n確定要取消收藏嗎？'**
  String
      get event_memory_collection_delete_collection_message_collection_cancel_memory;

  /// No description provided for @event_memory_collection_delete_collection_message_try_again_later_collection_cancel_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'取消收藏失敗，請稍後再試'**
  String
      get event_memory_collection_delete_collection_message_try_again_later_collection_cancel_failed;

  /// No description provided for @event_memory_collection_message_collection_memory.
  ///
  /// In zh_Hant, this message translates to:
  /// **'回憶收藏'**
  String get event_memory_collection_message_collection_memory;

  /// No description provided for @event_memory_collection_label_play.
  ///
  /// In zh_Hant, this message translates to:
  /// **'再次播放'**
  String get event_memory_collection_label_play;

  /// No description provided for @event_memory_collection_label_save.
  ///
  /// In zh_Hant, this message translates to:
  /// **'正在儲存…'**
  String get event_memory_collection_label_save;

  /// No description provided for @event_memory_collection_label_save_variant_b.
  ///
  /// In zh_Hant, this message translates to:
  /// **'儲存到手機相簿'**
  String get event_memory_collection_label_save_variant_b;

  /// No description provided for @event_memory_collection_collected_card_message_limited_memory.
  ///
  /// In zh_Hant, this message translates to:
  /// **'戀戀拾光・限定回憶'**
  String get event_memory_collection_collected_card_message_limited_memory;

  /// No description provided for @event_memory_collection_create_state_message_end_story.
  ///
  /// In zh_Hant, this message translates to:
  /// **'有些瞬間，\n並不會因為故事結束而消失。'**
  String get event_memory_collection_create_state_message_end_story;

  /// No description provided for @event_memory_collection_text_collection.
  ///
  /// In zh_Hant, this message translates to:
  /// **'這段收藏沒有可重播的 Scene'**
  String get event_memory_collection_text_collection;

  /// No description provided for @event_memory_collection_message.
  ///
  /// In zh_Hant, this message translates to:
  /// **'略過'**
  String get event_memory_collection_message;

  /// No description provided for @event_memory_collection_message_end.
  ///
  /// In zh_Hant, this message translates to:
  /// **'點擊結束'**
  String get event_memory_collection_message_end;

  /// No description provided for @event_memory_collection_message_continue.
  ///
  /// In zh_Hant, this message translates to:
  /// **'點擊繼續'**
  String get event_memory_collection_message_continue;

  /// No description provided for @event_memory_collection_message_variant_b.
  ///
  /// In zh_Hant, this message translates to:
  /// **'點擊顯示全文'**
  String get event_memory_collection_message_variant_b;

  /// No description provided for @event_memory_collection_collected_label_collection.
  ///
  /// In zh_Hant, this message translates to:
  /// **'剛剛收藏'**
  String get event_memory_collection_collected_label_collection;

  /// No description provided for @event_memory_collection_collected_item_label_collection_date.
  ///
  /// In zh_Hant, this message translates to:
  /// **'收藏日期未記錄'**
  String get event_memory_collection_collected_item_label_collection_date;

  /// No description provided for @event_memory_collection_collected_item_label_collection.
  ///
  /// In zh_Hant, this message translates to:
  /// **'收藏於 {value1}/{month}/{day}'**
  String event_memory_collection_collected_item_label_collection(
      Object day, Object month, Object value1);

  /// No description provided for @event_memory_text_not_found_event.
  ///
  /// In zh_Hant, this message translates to:
  /// **'找不到活動資料'**
  String get event_memory_text_not_found_event;

  /// No description provided for @event_memory_message_limited_memory_failed_load.
  ///
  /// In zh_Hant, this message translates to:
  /// **'限定回憶讀取失敗'**
  String get event_memory_message_limited_memory_failed_load;

  /// No description provided for @event_memory_as_map_label_unlocked.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已解鎖'**
  String get event_memory_as_map_label_unlocked;

  /// No description provided for @event_memory_as_map_label_unlock.
  ///
  /// In zh_Hant, this message translates to:
  /// **'累積 {currencyIcon} {requiredValue} {currencyName} 解鎖（{currentValue} / {requiredValue}）'**
  String event_memory_as_map_label_unlock(Object currencyIcon,
      Object currencyName, Object currentValue, Object requiredValue);

  /// No description provided for @event_memory_as_map_label_unlock_task_event_complete.
  ///
  /// In zh_Hant, this message translates to:
  /// **'完成指定活動任務後解鎖'**
  String get event_memory_as_map_label_unlock_task_event_complete;

  /// No description provided for @event_memory_as_map_label_redeem_unlock_event.
  ///
  /// In zh_Hant, this message translates to:
  /// **'兌換指定活動商品後解鎖'**
  String get event_memory_as_map_label_redeem_unlock_event;

  /// No description provided for @event_memory_as_map_label_unlock_variant_b.
  ///
  /// In zh_Hant, this message translates to:
  /// **'尚未解鎖'**
  String get event_memory_as_map_label_unlock_variant_b;

  /// No description provided for @event_memory_hero_message.
  ///
  /// In zh_Hant, this message translates to:
  /// **'把只屬於你們的片段，留在這個季節裡。'**
  String get event_memory_hero_message;

  /// No description provided for @event_memory_hero_message_limited_memory.
  ///
  /// In zh_Hant, this message translates to:
  /// **'限定回憶  {unlockedCount} / {totalCount}'**
  String event_memory_hero_message_limited_memory(
      Object totalCount, Object unlockedCount);

  /// No description provided for @event_memory_status_label_unlocked.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已解鎖・尚未觀看'**
  String get event_memory_status_label_unlocked;

  /// No description provided for @event_memory_status_label.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已觀看'**
  String get event_memory_status_label;

  /// No description provided for @event_memory_status_label_collection.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已收藏'**
  String get event_memory_status_label_collection;

  /// No description provided for @event_memory_footer_label_memory_start.
  ///
  /// In zh_Hant, this message translates to:
  /// **'可以開始這段回憶'**
  String get event_memory_footer_label_memory_start;

  /// No description provided for @event_memory_footer_label.
  ///
  /// In zh_Hant, this message translates to:
  /// **'可以再次觀看'**
  String get event_memory_footer_label;

  /// No description provided for @event_memory_footer_label_collection.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已收藏至拾光收藏'**
  String get event_memory_footer_label_collection;

  /// No description provided for @event_memory_empty_message_limited_memory_event_public.
  ///
  /// In zh_Hant, this message translates to:
  /// **'這次活動還沒有公開限定回憶'**
  String get event_memory_empty_message_limited_memory_event_public;

  /// No description provided for @event_memory_performance_finish_message_memory.
  ///
  /// In zh_Hant, this message translates to:
  /// **'這段回憶，留下來了。'**
  String get event_memory_performance_finish_message_memory;

  /// No description provided for @event_memory_performance_finish_message_save_collection.
  ///
  /// In zh_Hant, this message translates to:
  /// **'收藏會保留在遊戲內；只有儲存到手機相簿時，才會向系統要求相簿權限。'**
  String get event_memory_performance_finish_message_save_collection;

  /// No description provided for @event_memory_performance_finish_message.
  ///
  /// In zh_Hant, this message translates to:
  /// **'處理中…'**
  String get event_memory_performance_finish_message;

  /// No description provided for @event_memory_performance_finish_message_collection_memory.
  ///
  /// In zh_Hant, this message translates to:
  /// **'收藏這段回憶'**
  String get event_memory_performance_finish_message_collection_memory;

  /// No description provided for @event_memory_performance_confirm_uncollect_memory_message_collection_cancel_memory_again_remove.
  ///
  /// In zh_Hant, this message translates to:
  /// **'取消後，這段回憶會從「拾光收藏」中移除。之後仍然可以重新觀看並再次收藏。'**
  String
      get event_memory_performance_confirm_uncollect_memory_message_collection_cancel_memory_again_remove;

  /// No description provided for @event_memory_performance_uncollect_memory_message_collection_login.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請先登入後再管理收藏'**
  String get event_memory_performance_uncollect_memory_message_collection_login;

  /// No description provided for @event_memory_performance_collect_memory_message_collection_login_memory.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請先登入後再收藏這段回憶'**
  String
      get event_memory_performance_collect_memory_message_collection_login_memory;

  /// No description provided for @event_memory_performance_collect_memory_message_collection_memory.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已收藏這段回憶 ♡'**
  String get event_memory_performance_collect_memory_message_collection_memory;

  /// No description provided for @event_memory_performance_collect_memory_message_try_again_later_collection_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'收藏失敗，請稍後再試'**
  String
      get event_memory_performance_collect_memory_message_try_again_later_collection_failed;

  /// No description provided for @event_memory_performance_text_panel_message_complete.
  ///
  /// In zh_Hant, this message translates to:
  /// **'點擊完成'**
  String get event_memory_performance_text_panel_message_complete;

  /// No description provided for @event_memory_performance_build_performance_message.
  ///
  /// In zh_Hant, this message translates to:
  /// **'跳過'**
  String get event_memory_performance_build_performance_message;

  /// No description provided for @event_memory_performance_text_play.
  ///
  /// In zh_Hant, this message translates to:
  /// **'沒有可播放的 Scene'**
  String get event_memory_performance_text_play;

  /// No description provided for @event_memory_profile_change_profile_message_profile.
  ///
  /// In zh_Hant, this message translates to:
  /// **'更換拾光檔案'**
  String get event_memory_profile_change_profile_message_profile;

  /// No description provided for @event_memory_profile_message_profile_confirm.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確認拾光檔案'**
  String get event_memory_profile_message_profile_confirm;

  /// No description provided for @event_memory_profile_center_text_profile_not_found.
  ///
  /// In zh_Hant, this message translates to:
  /// **'找不到可使用的拾光檔案'**
  String get event_memory_profile_center_text_profile_not_found;

  /// No description provided for @event_memory_profile_center_message_memory.
  ///
  /// In zh_Hant, this message translates to:
  /// **'這段回憶，會以誰的身分留下？'**
  String get event_memory_profile_center_message_memory;

  /// No description provided for @event_memory_profile_center_message_profile_character_start.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已優先使用你與這個角色最近使用的拾光檔案，也可以在開始前更換。'**
  String get event_memory_profile_center_message_profile_character_start;

  /// No description provided for @event_memory_profile_center_message.
  ///
  /// In zh_Hant, this message translates to:
  /// **'將以「{value1}」與'**
  String event_memory_profile_center_message(Object value1);

  /// No description provided for @event_memory_profile_center_message_memory_variant_b.
  ///
  /// In zh_Hant, this message translates to:
  /// **'「{value1}」留下這段回憶'**
  String event_memory_profile_center_message_memory_variant_b(Object value1);

  /// No description provided for @event_memory_profile_center_label_memory_start.
  ///
  /// In zh_Hant, this message translates to:
  /// **'開始回憶'**
  String get event_memory_profile_center_label_memory_start;

  /// No description provided for @event_message_failed_load.
  ///
  /// In zh_Hant, this message translates to:
  /// **'活動資料讀取失敗'**
  String get event_message_failed_load;

  /// No description provided for @event_message_not_found.
  ///
  /// In zh_Hant, this message translates to:
  /// **'找不到這個活動'**
  String get event_message_not_found;

  /// No description provided for @event_remaining_label.
  ///
  /// In zh_Hant, this message translates to:
  /// **'活動進行中'**
  String get event_remaining_label;

  /// No description provided for @event_remaining_label_days.
  ///
  /// In zh_Hant, this message translates to:
  /// **'剩餘 {value1} 天'**
  String event_remaining_label_days(Object value1);

  /// No description provided for @event_remaining_label_hours.
  ///
  /// In zh_Hant, this message translates to:
  /// **'剩餘 {value1} 小時'**
  String event_remaining_label_hours(Object value1);

  /// No description provided for @event_remaining_label_end.
  ///
  /// In zh_Hant, this message translates to:
  /// **'即將結束'**
  String get event_remaining_label_end;

  /// No description provided for @event_balance_pill_tooltip_back.
  ///
  /// In zh_Hant, this message translates to:
  /// **'返回'**
  String get event_balance_pill_tooltip_back;

  /// No description provided for @event_claim_task_message_claim_current.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已領取 {value1} {reward} {value2}，目前共有 {currency}'**
  String event_claim_task_message_claim_current(
      Object currency, Object reward, Object value1, Object value2);

  /// No description provided for @event_claim_task_message_reward_claim.
  ///
  /// In zh_Hant, this message translates to:
  /// **'獎勵已領取'**
  String get event_claim_task_message_reward_claim;

  /// No description provided for @event_claim_task_message_claim_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'領取失敗'**
  String get event_claim_task_message_claim_failed;

  /// No description provided for @event_claim_task_message_task_claim.
  ///
  /// In zh_Hant, this message translates to:
  /// **'這個任務已經領取過了'**
  String get event_claim_task_message_task_claim;

  /// No description provided for @event_claim_task_message_incomplete_task.
  ///
  /// In zh_Hant, this message translates to:
  /// **'任務尚未完成'**
  String get event_claim_task_message_incomplete_task;

  /// No description provided for @event_task_list_label_task_load.
  ///
  /// In zh_Hant, this message translates to:
  /// **'讀取任務中…'**
  String get event_task_list_label_task_load;

  /// No description provided for @event_task_list_label_task_current.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前沒有任務'**
  String get event_task_list_label_task_current;

  /// No description provided for @event_task_list_label_task_login_progress.
  ///
  /// In zh_Hant, this message translates to:
  /// **'登入後即可查看活動任務進度'**
  String get event_task_list_label_task_login_progress;

  /// No description provided for @event_milestone_progress_label_reward_load.
  ///
  /// In zh_Hant, this message translates to:
  /// **'讀取累積獎勵中…'**
  String get event_milestone_progress_label_reward_load;

  /// No description provided for @event_milestone_progress_label_reward_current.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前沒有累積獎勵'**
  String get event_milestone_progress_label_reward_current;

  /// No description provided for @event_build_with_total_message_current.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前  {totalEarned}'**
  String event_build_with_total_message_current(Object totalEarned);

  /// No description provided for @event_progress_ref_message_redeem_confirm.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確認兌換'**
  String get event_progress_ref_message_redeem_confirm;

  /// No description provided for @event_progress_ref_message_redeem_flowers.
  ///
  /// In zh_Hant, this message translates to:
  /// **'要使用 {value1} {price} 兌換「{itemName}」嗎？\n\n兌換後可獲得 {rewardAmount} 花花。'**
  String event_progress_ref_message_redeem_flowers(
      Object itemName, Object price, Object rewardAmount, Object value1);

  /// No description provided for @event_progress_ref_message_redeem.
  ///
  /// In zh_Hant, this message translates to:
  /// **'要使用 {value1} {price} 兌換「{itemName}」嗎？'**
  String event_progress_ref_message_redeem(
      Object itemName, Object price, Object value1);

  /// No description provided for @event_progress_ref_message_redeem_success_flowers.
  ///
  /// In zh_Hant, this message translates to:
  /// **'兌換成功！獲得 {returnedReward} 花花'**
  String event_progress_ref_message_redeem_success_flowers(
      Object returnedReward);

  /// No description provided for @event_progress_ref_message_event_collection_redeem_success_add.
  ///
  /// In zh_Hant, this message translates to:
  /// **'兌換成功！「{itemName}」已加入活動收藏'**
  String event_progress_ref_message_event_collection_redeem_success_add(
      Object itemName);

  /// No description provided for @event_progress_ref_message_redeem_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'兌換失敗'**
  String get event_progress_ref_message_redeem_failed;

  /// No description provided for @event_progress_ref_message_redeem_variant_b.
  ///
  /// In zh_Hant, this message translates to:
  /// **'這個商品已經兌換過了'**
  String get event_progress_ref_message_redeem_variant_b;

  /// No description provided for @event_progress_ref_message_insufficient.
  ///
  /// In zh_Hant, this message translates to:
  /// **'貨幣不足'**
  String get event_progress_ref_message_insufficient;

  /// No description provided for @event_progress_ref_message_insufficient_variant_b.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{value1}不足'**
  String event_progress_ref_message_insufficient_variant_b(Object value1);

  /// No description provided for @event_progress_ref_message_redeem_variant_c.
  ///
  /// In zh_Hant, this message translates to:
  /// **'兌換'**
  String get event_progress_ref_message_redeem_variant_c;

  /// No description provided for @event_progress_ref_message_redeem_variant_d.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已兌換'**
  String get event_progress_ref_message_redeem_variant_d;

  /// No description provided for @event_message_redeem_flowers.
  ///
  /// In zh_Hant, this message translates to:
  /// **'兌換後可獲得 {rewardAmount} 花花'**
  String event_message_redeem_flowers(Object rewardAmount);

  /// No description provided for @event_message_redeem.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已兌換 {redeemedCount} 次'**
  String event_message_redeem(Object redeemedCount);

  /// No description provided for @event_message_event_shop_login.
  ///
  /// In zh_Hant, this message translates to:
  /// **'登入後即可使用活動商店'**
  String get event_message_event_shop_login;

  /// No description provided for @event_message_redeem_current.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前沒有可兌換商品'**
  String get event_message_redeem_current;

  /// No description provided for @event_shop_item_card_message_flowers.
  ///
  /// In zh_Hant, this message translates to:
  /// **'可獲得 {rewardAmount} 花花'**
  String event_shop_item_card_message_flowers(Object rewardAmount);

  /// No description provided for @event_message_insufficient.
  ///
  /// In zh_Hant, this message translates to:
  /// **'不足'**
  String get event_message_insufficient;

  /// No description provided for @notification_message_player.
  ///
  /// In zh_Hant, this message translates to:
  /// **'玩家附加圖片'**
  String get notification_message_player;

  /// No description provided for @notification_message_qixi_letter.
  ///
  /// In zh_Hant, this message translates to:
  /// **'來自 {value1} 的七夕信'**
  String notification_message_qixi_letter(Object value1);

  /// No description provided for @recommendation_remaining_label_days.
  ///
  /// In zh_Hant, this message translates to:
  /// **'剩 {value1} 天'**
  String recommendation_remaining_label_days(Object value1);

  /// No description provided for @recommendation_remaining_label_hours.
  ///
  /// In zh_Hant, this message translates to:
  /// **'剩 {value1} 小時'**
  String recommendation_remaining_label_hours(Object value1);

  /// No description provided for @settings_subtitle_character_days.
  ///
  /// In zh_Hant, this message translates to:
  /// **'讓喜歡的角色陪妳出現在每一天'**
  String get settings_subtitle_character_days;

  /// No description provided for @moment_notification_comment_on_character_post.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{senderNickname}給{authorName}留了話：「{commentText}」'**
  String moment_notification_comment_on_character_post(
      Object authorName, Object commentText, Object senderNickname);

  /// No description provided for @inbox_content_text_message_customer_service_message_send.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已送出的客服信件'**
  String get inbox_content_text_message_customer_service_message_send;

  /// No description provided for @character_edit_relationship_none_label.
  ///
  /// In zh_Hant, this message translates to:
  /// **'无'**
  String get character_edit_relationship_none_label;

  /// No description provided for @auth_cancel_account_deletion_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'取消刪除帳號失敗，請稍後再試'**
  String get auth_cancel_account_deletion_failed;

  /// No description provided for @auth_delete_account_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除帳號失敗'**
  String get auth_delete_account_failed;

  /// No description provided for @auth_request_account_deletion_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'申請刪除帳號失敗，請稍後再試'**
  String get auth_request_account_deletion_failed;

  /// No description provided for @theme_font_shiguang_serif.
  ///
  /// In zh_Hant, this message translates to:
  /// **'拾光宋體'**
  String get theme_font_shiguang_serif;

  /// No description provided for @theme_font_clean_sans.
  ///
  /// In zh_Hant, this message translates to:
  /// **'清雅黑體'**
  String get theme_font_clean_sans;

  /// No description provided for @theme_font_system.
  ///
  /// In zh_Hant, this message translates to:
  /// **'系統字體'**
  String get theme_font_system;

  /// No description provided for @theme_font_shiguang_serif_description.
  ///
  /// In zh_Hant, this message translates to:
  /// **'文青柔和，適合沉浸閱讀'**
  String get theme_font_shiguang_serif_description;

  /// No description provided for @theme_font_clean_sans_description.
  ///
  /// In zh_Hant, this message translates to:
  /// **'清楚俐落，長時間閱讀較輕鬆'**
  String get theme_font_clean_sans_description;

  /// No description provided for @theme_font_system_description.
  ///
  /// In zh_Hant, this message translates to:
  /// **'跟隨手機系統預設字體'**
  String get theme_font_system_description;

  /// No description provided for @font_selection_serif_name.
  ///
  /// In zh_Hant, this message translates to:
  /// **'思源宋體'**
  String get font_selection_serif_name;

  /// No description provided for @font_selection_sans_name.
  ///
  /// In zh_Hant, this message translates to:
  /// **'思源黑體'**
  String get font_selection_sans_name;

  /// No description provided for @font_selection_system_name.
  ///
  /// In zh_Hant, this message translates to:
  /// **'系統字體'**
  String get font_selection_system_name;

  /// No description provided for @font_selection_serif_description.
  ///
  /// In zh_Hant, this message translates to:
  /// **'典雅的襯線字體，適合沉浸閱讀。'**
  String get font_selection_serif_description;

  /// No description provided for @font_selection_sans_description.
  ///
  /// In zh_Hant, this message translates to:
  /// **'清晰柔和的無襯線字體。'**
  String get font_selection_sans_description;

  /// No description provided for @font_selection_system_description.
  ///
  /// In zh_Hant, this message translates to:
  /// **'使用裝置預設字體。'**
  String get font_selection_system_description;

  /// No description provided for @font_selection_preview_sentence.
  ///
  /// In zh_Hant, this message translates to:
  /// **'與你喜歡的他，再次寫下屬於你們的故事。'**
  String get font_selection_preview_sentence;

  /// No description provided for @avatar_frame_error_generic.
  ///
  /// In zh_Hant, this message translates to:
  /// **'錯誤'**
  String get avatar_frame_error_generic;

  /// No description provided for @avatar_frame_sign_in_required.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請先登入'**
  String get avatar_frame_sign_in_required;

  /// No description provided for @avatar_frame_default_name.
  ///
  /// In zh_Hant, this message translates to:
  /// **'活動頭像框'**
  String get avatar_frame_default_name;

  /// No description provided for @background_exclusive_photos_tab.
  ///
  /// In zh_Hant, this message translates to:
  /// **'專屬照片'**
  String get background_exclusive_photos_tab;

  /// No description provided for @background_world_sign_in_chat.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請先登入並進入世界聊天室'**
  String get background_world_sign_in_chat;

  /// No description provided for @background_world_photo_load_error.
  ///
  /// In zh_Hant, this message translates to:
  /// **'錯誤'**
  String get background_world_photo_load_error;

  /// No description provided for @background_world_no_photos.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前尚無可選擇的世界照片'**
  String get background_world_no_photos;

  /// No description provided for @background_world_cover.
  ///
  /// In zh_Hant, this message translates to:
  /// **'世界觀封面'**
  String get background_world_cover;

  /// No description provided for @background_world_cover_confirm.
  ///
  /// In zh_Hant, this message translates to:
  /// **'要將世界觀封面設為這個聊天室的背景嗎？'**
  String get background_world_cover_confirm;

  /// No description provided for @background_world_default_limited.
  ///
  /// In zh_Hant, this message translates to:
  /// **'限定背景'**
  String get background_world_default_limited;

  /// No description provided for @background_world_default_character.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色'**
  String get background_world_default_character;

  /// No description provided for @background_world_no_character_photos.
  ///
  /// In zh_Hant, this message translates to:
  /// **'尚無可使用的角色照片'**
  String get background_world_no_character_photos;

  /// No description provided for @background_world_unlock_required.
  ///
  /// In zh_Hant, this message translates to:
  /// **'需要 {count} 好感度才能解鎖'**
  String background_world_unlock_required(int count);

  /// No description provided for @background_world_character_confirm.
  ///
  /// In zh_Hant, this message translates to:
  /// **'要把「{name}」的照片設為世界聊天室背景嗎？'**
  String background_world_character_confirm(String name);

  /// No description provided for @background_world_affection_count.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{count} 好感度'**
  String background_world_affection_count(int count);

  /// No description provided for @reply_selection.
  ///
  /// In zh_Hant, this message translates to:
  /// **'回覆選擇'**
  String get reply_selection;

  /// No description provided for @chat_home_character_tab.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色聊天'**
  String get chat_home_character_tab;

  /// No description provided for @chat_home_world_tab.
  ///
  /// In zh_Hant, this message translates to:
  /// **'開放世界'**
  String get chat_home_world_tab;

  /// No description provided for @chat_home_world_error_generic.
  ///
  /// In zh_Hant, this message translates to:
  /// **'錯誤'**
  String get chat_home_world_error_generic;

  /// No description provided for @chat_home_world_pinned.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已置頂世界觀聊天室'**
  String get chat_home_world_pinned;

  /// No description provided for @chat_home_world_deleted.
  ///
  /// In zh_Hant, this message translates to:
  /// **'開放世界聊天室與對話紀錄已刪除'**
  String get chat_home_world_deleted;

  /// No description provided for @chat_home_world_action_done.
  ///
  /// In zh_Hant, this message translates to:
  /// **'操作完成'**
  String get chat_home_world_action_done;

  /// No description provided for @chat_home_world_rename_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'為這段記憶命名'**
  String get chat_home_world_rename_title;

  /// No description provided for @chat_home_world_delete_confirm.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確定刪除「{name}」的開放世界聊天紀錄？\n\n這將永久刪除對話、劇情摘要、人物關係和備忘錄，無法復原。創作者公開的世界設定不會受到影響。'**
  String chat_home_world_delete_confirm(String name);

  /// No description provided for @chat_home_world_empty_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'還沒有開放世界聊天紀錄'**
  String get chat_home_world_empty_title;

  /// No description provided for @chat_home_world_empty_desc.
  ///
  /// In zh_Hant, this message translates to:
  /// **'進入開放世界並開始遊玩後，聊天紀錄就會顯示在這裡。'**
  String get chat_home_world_empty_desc;

  /// No description provided for @chat_home_world_unnamed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'未命名世界'**
  String get chat_home_world_unnamed;

  /// No description provided for @chat_home_world_private_test.
  ///
  /// In zh_Hant, this message translates to:
  /// **'私人試玩'**
  String get chat_home_world_private_test;

  /// No description provided for @chat_home_world_no_messages.
  ///
  /// In zh_Hant, this message translates to:
  /// **'尚無訊息'**
  String get chat_home_world_no_messages;

  /// No description provided for @expand_features.
  ///
  /// In zh_Hant, this message translates to:
  /// **'展開功能'**
  String get expand_features;

  /// No description provided for @chat_sticker_all.
  ///
  /// In zh_Hant, this message translates to:
  /// **'全部'**
  String get chat_sticker_all;

  /// No description provided for @chat_mode_short_daily.
  ///
  /// In zh_Hant, this message translates to:
  /// **'日常'**
  String get chat_mode_short_daily;

  /// No description provided for @chat_mode_short_story.
  ///
  /// In zh_Hant, this message translates to:
  /// **'劇情'**
  String get chat_mode_short_story;

  /// No description provided for @chat_mode_short_immersive.
  ///
  /// In zh_Hant, this message translates to:
  /// **'沉浸'**
  String get chat_mode_short_immersive;

  /// No description provided for @chat_mode_short_resonance.
  ///
  /// In zh_Hant, this message translates to:
  /// **'共鳴'**
  String get chat_mode_short_resonance;

  /// No description provided for @chat_mode_short_gemini.
  ///
  /// In zh_Hant, this message translates to:
  /// **'閒聊'**
  String get chat_mode_short_gemini;

  /// No description provided for @chat_theater_tool.
  ///
  /// In zh_Hant, this message translates to:
  /// **'劇場'**
  String get chat_theater_tool;

  /// No description provided for @chat_regenerate_insufficient_flowers.
  ///
  /// In zh_Hant, this message translates to:
  /// **'花花不足，重新生成需要 {cost} 朵'**
  String chat_regenerate_insufficient_flowers(int cost);

  /// No description provided for @chat_regenerate_paid_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'付費重新生成'**
  String get chat_regenerate_paid_title;

  /// No description provided for @chat_regenerate_paid_confirm.
  ///
  /// In zh_Hant, this message translates to:
  /// **'今日免費次數已用完，本次依目前模式收取 {cost} 朵花花。是否繼續？'**
  String chat_regenerate_paid_confirm(int cost);

  /// No description provided for @chat_generic_error.
  ///
  /// In zh_Hant, this message translates to:
  /// **'錯誤'**
  String get chat_generic_error;

  /// No description provided for @chat_regenerate_confirm.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確認'**
  String get chat_regenerate_confirm;

  /// No description provided for @comment_add_photo.
  ///
  /// In zh_Hant, this message translates to:
  /// **'加入照片'**
  String get comment_add_photo;

  /// No description provided for @comment_error_generic.
  ///
  /// In zh_Hant, this message translates to:
  /// **'錯誤'**
  String get comment_error_generic;

  /// No description provided for @creator_profile_report_reason_prompt.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請選擇檢舉「{creatorName}」的原因：'**
  String creator_profile_report_reason_prompt(String creatorName);

  /// No description provided for @creator_profile_open_worlds.
  ///
  /// In zh_Hant, this message translates to:
  /// **'開放世界'**
  String get creator_profile_open_worlds;

  /// No description provided for @creator_profile_generic_error.
  ///
  /// In zh_Hant, this message translates to:
  /// **'錯誤'**
  String get creator_profile_generic_error;

  /// No description provided for @creator_profile_refresh.
  ///
  /// In zh_Hant, this message translates to:
  /// **'重新整理'**
  String get creator_profile_refresh;

  /// No description provided for @creator_profile_no_open_worlds.
  ///
  /// In zh_Hant, this message translates to:
  /// **'這位創作者尚未發布開放世界'**
  String get creator_profile_no_open_worlds;

  /// No description provided for @creator_profile_unnamed_world.
  ///
  /// In zh_Hant, this message translates to:
  /// **'未命名世界'**
  String get creator_profile_unnamed_world;

  /// No description provided for @creator_program_required_fields.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請填寫創作方向與申請原因。'**
  String get creator_program_required_fields;

  /// No description provided for @creator_program_submitted.
  ///
  /// In zh_Hant, this message translates to:
  /// **'申請已送出，審核約需 1～3 天。'**
  String get creator_program_submitted;

  /// No description provided for @creator_program_error.
  ///
  /// In zh_Hant, this message translates to:
  /// **'錯誤'**
  String get creator_program_error;

  /// No description provided for @creator_program_login_required.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請先登入後再申請創作者計畫。'**
  String get creator_program_login_required;

  /// No description provided for @creator_program_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'創作者計畫'**
  String get creator_program_title;

  /// No description provided for @creator_program_headline.
  ///
  /// In zh_Hant, this message translates to:
  /// **'讓創作被更多人看見'**
  String get creator_program_headline;

  /// No description provided for @creator_program_intro.
  ///
  /// In zh_Hant, this message translates to:
  /// **'只要你有公開創作，就歡迎申請加入《戀戀拾光》創作者計畫。申請送出後，官方會在 1～3 天內完成審核。'**
  String get creator_program_intro;

  /// No description provided for @creator_program_benefits_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'計畫福利'**
  String get creator_program_benefits_title;

  /// No description provided for @creator_program_benefit_dashboard.
  ///
  /// In zh_Hant, this message translates to:
  /// **'創作者後台：查看粉絲數、公開角色數、總愛心與本月新增粉絲。'**
  String get creator_program_benefit_dashboard;

  /// No description provided for @creator_program_benefit_fans.
  ///
  /// In zh_Hant, this message translates to:
  /// **'粉絲經營：可寄信、管理粉絲，並用自己的花花贈送粉絲福利。'**
  String get creator_program_benefit_fans;

  /// No description provided for @creator_program_benefit_exposure.
  ///
  /// In zh_Hant, this message translates to:
  /// **'官方曝光：新角色有機會優先登上 IG 與遊戲內創作者推薦。'**
  String get creator_program_benefit_exposure;

  /// No description provided for @creator_program_benefit_monthly.
  ///
  /// In zh_Hant, this message translates to:
  /// **'每月創作獎勵：當月新增並公開至少 3 隻全新角色，次月可獲 520 朵花花。'**
  String get creator_program_benefit_monthly;

  /// No description provided for @creator_program_benefit_merch.
  ///
  /// In zh_Hant, this message translates to:
  /// **'實體合作：旗下角色若進入官方實體商品／禮盒合作，可依合作企劃獲得現金創作獎勵。'**
  String get creator_program_benefit_merch;

  /// No description provided for @creator_program_last_review_note.
  ///
  /// In zh_Hant, this message translates to:
  /// **'上次審核說明：{reason}'**
  String creator_program_last_review_note(String reason);

  /// No description provided for @creator_program_apply_heading.
  ///
  /// In zh_Hant, this message translates to:
  /// **'申請加入'**
  String get creator_program_apply_heading;

  /// No description provided for @creator_program_direction_label.
  ///
  /// In zh_Hant, this message translates to:
  /// **'創作方向'**
  String get creator_program_direction_label;

  /// No description provided for @creator_program_direction_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'例如：現代戀愛、古風、奇幻、BL、GL…'**
  String get creator_program_direction_hint;

  /// No description provided for @creator_program_reason_label.
  ///
  /// In zh_Hant, this message translates to:
  /// **'想加入創作者計畫的原因'**
  String get creator_program_reason_label;

  /// No description provided for @creator_program_reason_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'和我們說說你想怎麼經營自己的角色與粉絲。'**
  String get creator_program_reason_hint;

  /// No description provided for @creator_program_social_label.
  ///
  /// In zh_Hant, this message translates to:
  /// **'社群連結（選填）'**
  String get creator_program_social_label;

  /// No description provided for @creator_program_social_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'IG、Threads、個人網站等'**
  String get creator_program_social_hint;

  /// No description provided for @creator_program_submit.
  ///
  /// In zh_Hant, this message translates to:
  /// **'送出申請'**
  String get creator_program_submit;

  /// No description provided for @creator_program_public_character_note.
  ///
  /// In zh_Hant, this message translates to:
  /// **'送出前系統會確認帳號目前至少有 1 隻公開角色。'**
  String get creator_program_public_character_note;

  /// No description provided for @creator_program_status_pending.
  ///
  /// In zh_Hant, this message translates to:
  /// **'申請審核中'**
  String get creator_program_status_pending;

  /// No description provided for @creator_program_status_pending_desc.
  ///
  /// In zh_Hant, this message translates to:
  /// **'申請已送達，審核約需 1～3 天。完成後會透過戀戀信箱通知你。'**
  String get creator_program_status_pending_desc;

  /// No description provided for @creator_program_status_approved.
  ///
  /// In zh_Hant, this message translates to:
  /// **'創作者資格已通過 🎉'**
  String get creator_program_status_approved;

  /// No description provided for @creator_program_status_approved_desc.
  ///
  /// In zh_Hant, this message translates to:
  /// **'恭喜加入《戀戀拾光》創作者計畫！創作者後台、粉絲管理與推薦橫幅會在接下來的功能中與這個資格連動。'**
  String get creator_program_status_approved_desc;

  /// No description provided for @creator_program_status_suspended.
  ///
  /// In zh_Hant, this message translates to:
  /// **'創作者資格暫停'**
  String get creator_program_status_suspended;

  /// No description provided for @creator_program_status_suspended_desc.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前暫時無法使用創作者專屬功能。請查看戀戀信箱中的官方通知。'**
  String get creator_program_status_suspended_desc;

  /// No description provided for @creator_program_status_revoked.
  ///
  /// In zh_Hant, this message translates to:
  /// **'創作者資格已取消'**
  String get creator_program_status_revoked;

  /// No description provided for @creator_program_status_revoked_desc.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前無法使用創作者專屬功能。若有疑問，可透過客服聯繫官方。'**
  String get creator_program_status_revoked_desc;

  /// No description provided for @creator_program_status_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'創作者資格狀態'**
  String get creator_program_status_title;

  /// No description provided for @creator_program_current_status.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前狀態：{status}'**
  String creator_program_current_status(String status);

  /// No description provided for @creator_program_official_note.
  ///
  /// In zh_Hant, this message translates to:
  /// **'官方說明：{reason}'**
  String creator_program_official_note(String reason);

  /// No description provided for @creator_dashboard_error1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'錯誤'**
  String get creator_dashboard_error1;

  /// No description provided for @creator_dashboard_access_title1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'創作者後台'**
  String get creator_dashboard_access_title1;

  /// No description provided for @creator_dashboard_status_notice_title1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'創作者後台資格通知'**
  String get creator_dashboard_status_notice_title1;

  /// No description provided for @creator_dashboard_apply_title1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'申請創作者後台'**
  String get creator_dashboard_apply_title1;

  /// No description provided for @creator_dashboard_access_subtitle1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色遊玩數據・粉絲新增與移除・粉絲管理'**
  String get creator_dashboard_access_subtitle1;

  /// No description provided for @creator_dashboard_pending1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'申請已送出・官方審核中'**
  String get creator_dashboard_pending1;

  /// No description provided for @creator_dashboard_legacy_pending1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'申請資料待官方確認'**
  String get creator_dashboard_legacy_pending1;

  /// No description provided for @creator_dashboard_syncing1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'後台權限同步中，請稍後再試'**
  String get creator_dashboard_syncing1;

  /// No description provided for @creator_dashboard_suspended1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'後台使用權限已暫停，請聯繫官方'**
  String get creator_dashboard_suspended1;

  /// No description provided for @creator_dashboard_apply_subtitle1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'申請開通角色數據與粉絲管理工具'**
  String get creator_dashboard_apply_subtitle1;

  /// No description provided for @creator_dashboard_rejected1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'申請未通過・可重新申請'**
  String get creator_dashboard_rejected1;

  /// No description provided for @creator_dashboard_submitted1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'申請已送出，請等待官方審核'**
  String get creator_dashboard_submitted1;

  /// No description provided for @creator_dashboard_benefits_title1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'創作者後台提供的功能'**
  String get creator_dashboard_benefits_title1;

  /// No description provided for @creator_dashboard_benefit_monthly1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'🌸 每月創作獎勵：當月新建並公開 3 位不同角色，可手動領取 300 朵花花（每月限一次）。'**
  String get creator_dashboard_benefit_monthly1;

  /// No description provided for @creator_dashboard_benefit_analytics1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'• 查看公開角色遊玩數據、粉絲總數及粉絲新增／移除紀錄'**
  String get creator_dashboard_benefit_analytics1;

  /// No description provided for @creator_dashboard_benefit_mail1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'• 粉絲信件：單人私信與全體公告（依每日額度）'**
  String get creator_dashboard_benefit_mail1;

  /// No description provided for @creator_dashboard_benefit_gifts1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'• 粉絲福利：使用自己的花花贈送追蹤者'**
  String get creator_dashboard_benefit_gifts1;

  /// No description provided for @creator_dashboard_reward_note1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'須經官方審核通過；私人角色、草稿、舊角色重新公開皆不列入每月獎勵。'**
  String get creator_dashboard_reward_note1;

  /// No description provided for @creator_dashboard_apply_cta1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'點此了解並申請後台權限'**
  String get creator_dashboard_apply_cta1;

  /// No description provided for @creator_dashboard_my_characters1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'我的角色'**
  String get creator_dashboard_my_characters1;

  /// No description provided for @creator_dashboard_my_worlds1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'我的開放世界'**
  String get creator_dashboard_my_worlds1;

  /// No description provided for @creator_dashboard_create_world1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'創建開放世界'**
  String get creator_dashboard_create_world1;

  /// No description provided for @creator_dashboard_public_worlds1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已公開世界'**
  String get creator_dashboard_public_worlds1;

  /// No description provided for @creator_dashboard_public_worlds_hint1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'其他玩家可以探索'**
  String get creator_dashboard_public_worlds_hint1;

  /// No description provided for @creator_dashboard_private_worlds1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'私人世界'**
  String get creator_dashboard_private_worlds1;

  /// No description provided for @creator_dashboard_private_worlds_hint1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'只有自己可以查看與編輯'**
  String get creator_dashboard_private_worlds_hint1;

  /// No description provided for @creator_dashboard_world_drafts1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'世界觀草稿'**
  String get creator_dashboard_world_drafts1;

  /// No description provided for @creator_dashboard_world_drafts_hint1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'尚未建立完成的世界'**
  String get creator_dashboard_world_drafts_hint1;

  /// No description provided for @creator_dashboard_no_drafts1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前沒有草稿'**
  String get creator_dashboard_no_drafts1;

  /// No description provided for @creator_dashboard_no_worlds1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前沒有世界觀'**
  String get creator_dashboard_no_worlds1;

  /// No description provided for @creator_dashboard_unnamed_world1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'未命名世界觀'**
  String get creator_dashboard_unnamed_world1;

  /// No description provided for @creator_dashboard_delete_world_draft1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除世界觀草稿'**
  String get creator_dashboard_delete_world_draft1;

  /// No description provided for @creator_dashboard_private_test1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'私人試玩'**
  String get creator_dashboard_private_test1;

  /// No description provided for @creator_dashboard_delete_world_confirm_title1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除世界觀草稿？'**
  String get creator_dashboard_delete_world_confirm_title1;

  /// No description provided for @creator_dashboard_delete_world_confirm_body1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除後無法恢復。已上傳的圖片不會一併刪除。'**
  String get creator_dashboard_delete_world_confirm_body1;

  /// No description provided for @creator_dashboard_draft_deleted1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'世界觀草稿已刪除'**
  String get creator_dashboard_draft_deleted1;

  /// No description provided for @creator_dashboard_validation1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'創作方向須為 2～100 字，申請原因須為 10～500 字'**
  String get creator_dashboard_validation1;

  /// No description provided for @creator_dashboard_confirm_application_title1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確認申請創作者後台'**
  String get creator_dashboard_confirm_application_title1;

  /// No description provided for @creator_dashboard_confirm_application_body1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'申請送出後將由官方審核；通過後即可使用創作者後台。申請後台不代表簽訂合作契約。'**
  String get creator_dashboard_confirm_application_body1;

  /// No description provided for @creator_dashboard_confirm_send1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確認送出'**
  String get creator_dashboard_confirm_send1;

  /// No description provided for @creator_dashboard_form_heading1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'申請開通戀戀拾光創作者後台'**
  String get creator_dashboard_form_heading1;

  /// No description provided for @creator_dashboard_form_description1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請簡單介紹你的創作方向，以及希望如何使用角色數據與粉絲管理功能。審核通過後即可使用創作者後台；此申請不是合作簽約。'**
  String get creator_dashboard_form_description1;

  /// No description provided for @creator_dashboard_direction_label1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'創作方向'**
  String get creator_dashboard_direction_label1;

  /// No description provided for @creator_dashboard_direction_hint1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'例如：現代戀愛、古風、奇幻、BL、GL…'**
  String get creator_dashboard_direction_hint1;

  /// No description provided for @creator_dashboard_reason_label1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'申請後台的原因'**
  String get creator_dashboard_reason_label1;

  /// No description provided for @creator_dashboard_reason_hint1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請介紹創作經驗，以及希望使用哪些後台功能'**
  String get creator_dashboard_reason_hint1;

  /// No description provided for @creator_dashboard_sending1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'送出中…'**
  String get creator_dashboard_sending1;

  /// No description provided for @creator_dashboard_submit1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'提交後台申請'**
  String get creator_dashboard_submit1;

  /// No description provided for @creator_dashboard_privacy_note1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'提醒：申請不保證通過，請勿在欄位內填寫身分證字號、銀行帳號或其他敏感個資。'**
  String get creator_dashboard_privacy_note1;

  /// No description provided for @creator_dashboard_revoked_limit1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'後台申請資格已達上限。如有疑問，請聯繫官方。'**
  String get creator_dashboard_revoked_limit1;

  /// No description provided for @creator_dashboard_revoked_notice1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'創作者後台使用資格已取消。若需重新申請，請依頁面目前的開放狀態操作。'**
  String get creator_dashboard_revoked_notice1;

  /// No description provided for @creator_support_page_title1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'問題回報中心'**
  String get creator_support_page_title1;

  /// No description provided for @creator_support_new_report1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'新增問題回報'**
  String get creator_support_new_report1;

  /// No description provided for @creator_support_error1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'錯誤'**
  String get creator_support_error1;

  /// No description provided for @creator_support_no_cases1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前沒有回報案件'**
  String get creator_support_no_cases1;

  /// No description provided for @creator_support_unread1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'未讀'**
  String get creator_support_unread1;

  /// No description provided for @creator_support_load_more1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'載入更多'**
  String get creator_support_load_more1;

  /// No description provided for @creator_support_category_label1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'問題分類'**
  String get creator_support_category_label1;

  /// No description provided for @creator_support_character_optional1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'相關角色（選填）'**
  String get creator_support_character_optional1;

  /// No description provided for @creator_support_no_character1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'無指定角色'**
  String get creator_support_no_character1;

  /// No description provided for @creator_support_report_title1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'問題標題'**
  String get creator_support_report_title1;

  /// No description provided for @creator_support_report_description1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'問題描述'**
  String get creator_support_report_description1;

  /// No description provided for @creator_support_select_images1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'選擇截圖（{count}/3，單張 2MB 以下）'**
  String creator_support_select_images1(int count);

  /// No description provided for @creator_support_images_private1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'截圖僅限案件創作者及官方查看。'**
  String get creator_support_images_private1;

  /// No description provided for @creator_support_submitting1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'送出中…'**
  String get creator_support_submitting1;

  /// No description provided for @creator_support_submit1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確認提交'**
  String get creator_support_submit1;

  /// No description provided for @creator_support_image_too_large1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'圖片超過 2MB，請換一張'**
  String get creator_support_image_too_large1;

  /// No description provided for @creator_support_fill_title_description1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請填寫標題及內容'**
  String get creator_support_fill_title_description1;

  /// No description provided for @creator_support_case_sent1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'案件已送出'**
  String get creator_support_case_sent1;

  /// No description provided for @creator_support_case_sent_partial1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'案件已送出，但 {count} 張截圖上傳失敗'**
  String creator_support_case_sent_partial1(int count);

  /// No description provided for @creator_support_detail_title1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'案件詳情'**
  String get creator_support_detail_title1;

  /// No description provided for @creator_support_image_max1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'單張截圖不得超過 2MB'**
  String get creator_support_image_max1;

  /// No description provided for @creator_support_jpg_png_only1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'僅支援 JPG / PNG'**
  String get creator_support_jpg_png_only1;

  /// No description provided for @creator_support_reply_sent1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'回覆已送出'**
  String get creator_support_reply_sent1;

  /// No description provided for @creator_support_reply_sent_partial1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'文字已送出，但 {count} 張圖片上傳失敗'**
  String creator_support_reply_sent_partial1(int count);

  /// No description provided for @creator_support_empty_content1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'內容不能為空'**
  String get creator_support_empty_content1;

  /// No description provided for @creator_support_recall_message1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'收回訊息'**
  String get creator_support_recall_message1;

  /// No description provided for @creator_support_delete_message1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除訊息'**
  String get creator_support_delete_message1;

  /// No description provided for @creator_support_recall_warning1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'雙方都會看到「此訊息已收回」，附件將無法查看。'**
  String get creator_support_recall_warning1;

  /// No description provided for @creator_support_delete_warning1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'只從自己的畫面隱藏，對方仍保留訊息。'**
  String get creator_support_delete_warning1;

  /// No description provided for @creator_support_cancel1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'取消'**
  String get creator_support_cancel1;

  /// No description provided for @creator_support_confirm1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確定'**
  String get creator_support_confirm1;

  /// No description provided for @creator_support_operation_success1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'操作成功'**
  String get creator_support_operation_success1;

  /// No description provided for @creator_support_edit_message1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'編輯訊息'**
  String get creator_support_edit_message1;

  /// No description provided for @creator_support_recall_remaining1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'收回訊息（剩餘 {seconds} 秒）'**
  String creator_support_recall_remaining1(int seconds);

  /// No description provided for @creator_support_recall_expired1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'收回訊息（已超過 60 秒）'**
  String get creator_support_recall_expired1;

  /// No description provided for @creator_support_case_updated1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'案件已更新'**
  String get creator_support_case_updated1;

  /// No description provided for @creator_support_loading1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'載入中…'**
  String get creator_support_loading1;

  /// No description provided for @creator_support_creator_uid1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'創作者 UID：{uid}'**
  String creator_support_creator_uid1(String uid);

  /// No description provided for @creator_support_internal_note1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'官方內部備註（創作者看不到）'**
  String get creator_support_internal_note1;

  /// No description provided for @creator_support_save_internal_note1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'儲存內部備註'**
  String get creator_support_save_internal_note1;

  /// No description provided for @creator_support_case_images1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'案件截圖'**
  String get creator_support_case_images1;

  /// No description provided for @creator_support_official1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'戀戀拾光官方'**
  String get creator_support_official1;

  /// No description provided for @creator_support_creator1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'創作者'**
  String get creator_support_creator1;

  /// No description provided for @creator_support_recalled1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'此訊息已收回'**
  String get creator_support_recalled1;

  /// No description provided for @creator_support_edited1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已編輯'**
  String get creator_support_edited1;

  /// No description provided for @creator_support_reply_hint1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'輸入回覆……'**
  String get creator_support_reply_hint1;

  /// No description provided for @creator_support_attach_image1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'附加截圖（最多 3 張）'**
  String get creator_support_attach_image1;

  /// No description provided for @creator_support_send1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'送出'**
  String get creator_support_send1;

  /// No description provided for @creator_support_admin_title1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'創作者案件管理'**
  String get creator_support_admin_title1;

  /// No description provided for @creator_support_new_reply1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'新回覆'**
  String get creator_support_new_reply1;

  /// No description provided for @creator_support_load_more_cases1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'載入更多案件'**
  String get creator_support_load_more_cases1;

  /// No description provided for @creator_support_image_load_error1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'截圖讀取失敗'**
  String get creator_support_image_load_error1;

  /// No description provided for @creator_support_edit_hint1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'修改訊息內容'**
  String get creator_support_edit_hint1;

  /// No description provided for @creator_support_save1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'儲存'**
  String get creator_support_save1;

  /// No description provided for @creator_support_status_pending1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'待處理'**
  String get creator_support_status_pending1;

  /// No description provided for @creator_support_status_progress1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'處理中'**
  String get creator_support_status_progress1;

  /// No description provided for @creator_support_status_waiting1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'等待補充'**
  String get creator_support_status_waiting1;

  /// No description provided for @creator_support_status_resolved1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已結案'**
  String get creator_support_status_resolved1;

  /// No description provided for @creator_support_cat_character1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色管理問題'**
  String get creator_support_cat_character1;

  /// No description provided for @creator_support_cat_ai1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'AI 角色互動異常'**
  String get creator_support_cat_ai1;

  /// No description provided for @creator_support_cat_dashboard1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'創作者後台問題'**
  String get creator_support_cat_dashboard1;

  /// No description provided for @creator_support_cat_cooperation1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'合作與權益問題'**
  String get creator_support_cat_cooperation1;

  /// No description provided for @creator_support_cat_other1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'其他問題'**
  String get creator_support_cat_other1;

  /// No description provided for @desktop_widget_size_small1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'小'**
  String get desktop_widget_size_small1;

  /// No description provided for @desktop_widget_size_medium1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'中'**
  String get desktop_widget_size_medium1;

  /// No description provided for @desktop_widget_size_large1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'大'**
  String get desktop_widget_size_large1;

  /// No description provided for @desktop_widget_cancel1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'取消'**
  String get desktop_widget_cancel1;

  /// No description provided for @desktop_widget_delete1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除'**
  String get desktop_widget_delete1;

  /// No description provided for @desktop_widget_days_remaining1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'還有 {days} 天'**
  String desktop_widget_days_remaining1(int days);

  /// No description provided for @desktop_widget_days_today1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'就是今天'**
  String get desktop_widget_days_today1;

  /// No description provided for @desktop_widget_days_elapsed1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已過 {days} 天'**
  String desktop_widget_days_elapsed1(int days);

  /// No description provided for @desktop_widget_daily_quote1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'今日一句'**
  String get desktop_widget_daily_quote1;

  /// No description provided for @desktop_widget_update_daily1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'每天更新一次'**
  String get desktop_widget_update_daily1;

  /// No description provided for @desktop_widget_character_birthday1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色生日'**
  String get desktop_widget_character_birthday1;

  /// No description provided for @desktop_widget_change1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'更換'**
  String get desktop_widget_change1;

  /// No description provided for @desktop_widget_mood1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'心情'**
  String get desktop_widget_mood1;

  /// No description provided for @desktop_widget_current_state1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'當前狀態'**
  String get desktop_widget_current_state1;

  /// No description provided for @desktop_widget_location1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'地點'**
  String get desktop_widget_location1;

  /// No description provided for @desktop_widget_relationship1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'關係'**
  String get desktop_widget_relationship1;

  /// No description provided for @desktop_widget_outfit1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'衣著'**
  String get desktop_widget_outfit1;

  /// No description provided for @desktop_widget_weather1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'天氣'**
  String get desktop_widget_weather1;

  /// No description provided for @desktop_widget_thought1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'想法'**
  String get desktop_widget_thought1;

  /// No description provided for @desktop_widget_action1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'動作'**
  String get desktop_widget_action1;

  /// No description provided for @desktop_widget_affinity1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'好感度'**
  String get desktop_widget_affinity1;

  /// No description provided for @desktop_widget_character_status1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色狀態'**
  String get desktop_widget_character_status1;

  /// No description provided for @desktop_widget_no_posts1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前還沒有角色動態'**
  String get desktop_widget_no_posts1;

  /// No description provided for @desktop_widget_crop_position1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'調整角色位置'**
  String get desktop_widget_crop_position1;

  /// No description provided for @desktop_widget_crop_action1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'放大／拖曳調整取景'**
  String get desktop_widget_crop_action1;

  /// No description provided for @desktop_widget_crop_hint1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'進入調整畫面後可雙指縮放、單指拖曳，不會再帶著整個頁面一起上下跑。'**
  String get desktop_widget_crop_hint1;

  /// No description provided for @desktop_widget_crop_title1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'調整角色取景'**
  String get desktop_widget_crop_title1;

  /// No description provided for @desktop_widget_reset1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'重設'**
  String get desktop_widget_reset1;

  /// No description provided for @desktop_widget_crop_instructions1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'單指拖曳調整上下左右位置；雙指縮放調整大小。框內看到的，就是桌面小工具會顯示的範圍。'**
  String get desktop_widget_crop_instructions1;

  /// No description provided for @desktop_widget_crop_position_scale1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'位置：{x}% / {y}%　縮放：{scale}×'**
  String desktop_widget_crop_position_scale1(int x, int y, String scale);

  /// No description provided for @desktop_widget_apply1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'套用'**
  String get desktop_widget_apply1;

  /// No description provided for @desktop_widget_just_posted1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'剛剛更新了動態'**
  String get desktop_widget_just_posted1;

  /// No description provided for @desktop_widget_important_day1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'重要的日子'**
  String get desktop_widget_important_day1;

  /// No description provided for @desktop_widget_no_date1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'尚未選擇日期'**
  String get desktop_widget_no_date1;

  /// No description provided for @desktop_widget_first_met1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'和他相遇'**
  String get desktop_widget_first_met1;

  /// No description provided for @desktop_widget_error1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'錯誤'**
  String get desktop_widget_error1;

  /// No description provided for @event_memory_select_character_title1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'選擇角色'**
  String get event_memory_select_character_title1;

  /// No description provided for @event_memory_my_characters1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'我的角色'**
  String get event_memory_my_characters1;

  /// No description provided for @event_memory_friend_characters1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'好友角色'**
  String get event_memory_friend_characters1;

  /// No description provided for @event_memory_friend_badge1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'好友'**
  String get event_memory_friend_badge1;

  /// No description provided for @event_memory_unnamed_character1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'未命名角色'**
  String get event_memory_unnamed_character1;

  /// No description provided for @event_memory_generic_error1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'錯誤'**
  String get event_memory_generic_error1;

  /// No description provided for @memory_collection_title1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'拾光收藏'**
  String get memory_collection_title1;

  /// No description provided for @memory_collection_avatar_frames1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'頭像框'**
  String get memory_collection_avatar_frames1;

  /// No description provided for @memory_collection_stickers1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'貼紙'**
  String get memory_collection_stickers1;

  /// No description provided for @memory_collection_memories1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'回憶'**
  String get memory_collection_memories1;

  /// No description provided for @memory_collection_try_again1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請稍後再試一次。'**
  String get memory_collection_try_again1;

  /// No description provided for @memory_collection_error1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'錯誤'**
  String get memory_collection_error1;

  /// No description provided for @memory_collection_chat_background1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'聊天室背景'**
  String get memory_collection_chat_background1;

  /// No description provided for @memory_collection_got_it1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'知道了'**
  String get memory_collection_got_it1;

  /// No description provided for @memory_collection_not_now1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'先不要'**
  String get memory_collection_not_now1;

  /// No description provided for @memory_collection_confirm_delete1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確定刪除'**
  String get memory_collection_confirm_delete1;

  /// No description provided for @memory_collection_close1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'關閉'**
  String get memory_collection_close1;

  /// No description provided for @memory_collection_delete1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除'**
  String get memory_collection_delete1;

  /// No description provided for @memory_collection_image_preparing1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'圖片準備中'**
  String get memory_collection_image_preparing1;

  /// No description provided for @memory_collection_remove_favorite1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'取消收藏'**
  String get memory_collection_remove_favorite1;

  /// No description provided for @memory_collection_removed1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已取消收藏'**
  String get memory_collection_removed1;

  /// No description provided for @event_memory_performance_opening1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'有些瞬間，\n並不會因為故事結束而消失。'**
  String get event_memory_performance_opening1;

  /// No description provided for @event_memory_performance_generic_error1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'錯誤'**
  String get event_memory_performance_generic_error1;

  /// No description provided for @event_memory_performance_collected1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已收藏'**
  String get event_memory_performance_collected1;

  /// No description provided for @event_memory_performance_saving1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'正在儲存…'**
  String get event_memory_performance_saving1;

  /// No description provided for @event_memory_performance_save_gallery1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'儲存到手機相簿'**
  String get event_memory_performance_save_gallery1;

  /// No description provided for @event_memory_performance_done1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'完成'**
  String get event_memory_performance_done1;

  /// No description provided for @event_memory_performance_uncollect_title1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'取消收藏？'**
  String get event_memory_performance_uncollect_title1;

  /// No description provided for @event_memory_performance_not_now1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'先不要'**
  String get event_memory_performance_not_now1;

  /// No description provided for @event_memory_performance_uncollect1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'取消收藏'**
  String get event_memory_performance_uncollect1;

  /// No description provided for @event_memory_performance_uncollected1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已取消收藏'**
  String get event_memory_performance_uncollected1;

  /// No description provided for @event_memory_performance_login_to_collect1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請先登入後再收藏這段回憶'**
  String get event_memory_performance_login_to_collect1;

  /// No description provided for @event_memory_performance_web_gallery_unsupported1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'網頁版目前不支援直接儲存到手機相簿'**
  String get event_memory_performance_web_gallery_unsupported1;

  /// No description provided for @event_memory_performance_gallery_permission1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'需要相簿權限才能儲存這段回憶'**
  String get event_memory_performance_gallery_permission1;

  /// No description provided for @event_memory_performance_image_not_ready1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'回憶圖片還沒準備好，請再試一次'**
  String get event_memory_performance_image_not_ready1;

  /// No description provided for @event_memory_performance_gallery_saved1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已儲存到手機相簿'**
  String get event_memory_performance_gallery_saved1;

  /// No description provided for @event_memory_performance_skip1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'略過'**
  String get event_memory_performance_skip1;

  /// No description provided for @event_memory_performance_memory_label1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'回憶'**
  String get event_memory_performance_memory_label1;

  /// No description provided for @event_memory_performance_tap_continue1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'點擊繼續'**
  String get event_memory_performance_tap_continue1;

  /// No description provided for @event_memory_performance_tap_show_full1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'點擊顯示全文'**
  String get event_memory_performance_tap_show_full1;

  /// No description provided for @event_memory_performance_brand_limited_memory1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'戀戀拾光・限定回憶'**
  String get event_memory_performance_brand_limited_memory1;

  /// No description provided for @event_ended1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'活動已結束'**
  String get event_ended1;

  /// No description provided for @event_default_name1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'期間限定活動'**
  String get event_default_name1;

  /// No description provided for @event_default_subtitle1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'和他一起留下這個季節的特別回憶。'**
  String get event_default_subtitle1;

  /// No description provided for @event_currency_default1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'活動貨幣'**
  String get event_currency_default1;

  /// No description provided for @event_tasks_today1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'今日任務'**
  String get event_tasks_today1;

  /// No description provided for @event_tasks_subtitle1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'完成任務，收集{currency}，解鎖更多限定內容。'**
  String event_tasks_subtitle1(String currency);

  /// No description provided for @event_milestones_title1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'累積進度'**
  String get event_milestones_title1;

  /// No description provided for @event_milestones_subtitle1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'累積{currency}，領取活動限定獎勵。'**
  String event_milestones_subtitle1(String currency);

  /// No description provided for @event_memory_title1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'限定回憶'**
  String get event_memory_title1;

  /// No description provided for @event_memory_subtitle1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'留下這次活動的專屬回憶。'**
  String get event_memory_subtitle1;

  /// No description provided for @event_shop_title1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'活動商店'**
  String get event_shop_title1;

  /// No description provided for @event_shop_subtitle1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'使用{currency}兌換限定獎勵。'**
  String event_shop_subtitle1(String currency);

  /// No description provided for @event_info_title1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'活動說明'**
  String get event_info_title1;

  /// No description provided for @event_info_default1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'活動期間完成指定任務即可取得活動貨幣。\n兌換的獎勵會依活動規則發放至帳號。\n活動結束後，未使用的活動貨幣將依活動規則處理。'**
  String get event_info_default1;

  /// No description provided for @event_generic_error1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'錯誤'**
  String get event_generic_error1;

  /// No description provided for @event_task_default1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'活動任務'**
  String get event_task_default1;

  /// No description provided for @event_claimed1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已領取'**
  String get event_claimed1;

  /// No description provided for @event_claim1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'領取'**
  String get event_claim1;

  /// No description provided for @event_in_progress1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'進行中'**
  String get event_in_progress1;

  /// No description provided for @event_reward_default1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'限定獎勵'**
  String get event_reward_default1;

  /// No description provided for @event_product_default1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'活動商品'**
  String get event_product_default1;

  /// No description provided for @event_cancel1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'取消'**
  String get event_cancel1;

  /// No description provided for @event_confirm_exchange1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確認兌換'**
  String get event_confirm_exchange1;

  /// No description provided for @event_limited_product1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'限定商品'**
  String get event_limited_product1;

  /// No description provided for @event_insufficient_currency1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{currency}不足'**
  String event_insufficient_currency1(String currency);

  /// No description provided for @event_close1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'關閉'**
  String get event_close1;

  /// No description provided for @event_redeemed_count_limit1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已兌換 {count} / {max} 次'**
  String event_redeemed_count_limit1(int count, int max);

  /// No description provided for @event_redeemed_count1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已兌換 {count} 次'**
  String event_redeemed_count1(int count);

  /// No description provided for @event_redeemed1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已兌換'**
  String get event_redeemed1;

  /// No description provided for @event_exchange1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'兌換'**
  String get event_exchange1;

  /// No description provided for @login_account_deletion_started1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'帳號已進入刪除程序'**
  String get login_account_deletion_started1;

  /// No description provided for @login_account_deletion_expired_description1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'此帳號已超過三天取消期限，無法再恢復使用。如需協助，請聯絡客服。'**
  String get login_account_deletion_expired_description1;

  /// No description provided for @login_account_deletion_confirm1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確定'**
  String get login_account_deletion_confirm1;

  /// No description provided for @event_memory_limited_title1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'限定回憶'**
  String get event_memory_limited_title1;

  /// No description provided for @moment_detail_add_photo1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'加入照片'**
  String get moment_detail_add_photo1;

  /// No description provided for @moment_detail_error1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'錯誤'**
  String get moment_detail_error1;

  /// No description provided for @notification_claim_before_delete1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請先領取花花，再刪除禮物信件'**
  String get notification_claim_before_delete1;

  /// No description provided for @notification_error1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'錯誤'**
  String get notification_error1;

  /// No description provided for @notification_creator_gift_already_claimed1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'這份花花已領取過'**
  String get notification_creator_gift_already_claimed1;

  /// No description provided for @notification_creator_gift_claim_success1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'成功領取 {amount} 朵花花！'**
  String notification_creator_gift_claim_success1(Object amount);

  /// No description provided for @notification_creator_gift_title1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'創作者贈禮'**
  String get notification_creator_gift_title1;

  /// No description provided for @notification_creator_gift_amount1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{amount} 朵花花'**
  String notification_creator_gift_amount1(Object amount);

  /// No description provided for @notification_creator_gift_claimed1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已領取'**
  String get notification_creator_gift_claimed1;

  /// No description provided for @notification_creator_gift_claiming1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'領取中…'**
  String get notification_creator_gift_claiming1;

  /// No description provided for @notification_creator_gift_claim_button1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'領取花花'**
  String get notification_creator_gift_claim_button1;

  /// No description provided for @notification_support_subject1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'玩家送出的標題'**
  String get notification_support_subject1;

  /// No description provided for @notification_support_content1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'玩家送出的內容'**
  String get notification_support_content1;

  /// No description provided for @notification_support_reported1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'被回報的內容'**
  String get notification_support_reported1;

  /// No description provided for @notification_support_reply1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'客服回覆'**
  String get notification_support_reply1;

  /// No description provided for @notification_share_mail1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'分享信件'**
  String get notification_share_mail1;

  /// No description provided for @notification_original_question1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'你原本詢問'**
  String get notification_original_question1;

  /// No description provided for @notification_preferences_chat_title1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色聊天'**
  String get notification_preferences_chat_title1;

  /// No description provided for @notification_preferences_chat_subtitle1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色回覆訊息的推播'**
  String get notification_preferences_chat_subtitle1;

  /// No description provided for @notification_preferences_moments_title1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'新瞬間'**
  String get notification_preferences_moments_title1;

  /// No description provided for @notification_preferences_moments_subtitle1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'關注的創作者及角色發布新貼文'**
  String get notification_preferences_moments_subtitle1;

  /// No description provided for @notification_preferences_social_title1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'社交通知'**
  String get notification_preferences_social_title1;

  /// No description provided for @notification_preferences_social_subtitle1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'按讚、留言、追蹤與角色互動'**
  String get notification_preferences_social_subtitle1;

  /// No description provided for @notification_preferences_announcements_title1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'官方公告'**
  String get notification_preferences_announcements_title1;

  /// No description provided for @notification_preferences_announcements_subtitle1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'一般官方公告推播'**
  String get notification_preferences_announcements_subtitle1;

  /// No description provided for @notification_preferences_events_title1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'活動提醒'**
  String get notification_preferences_events_title1;

  /// No description provided for @notification_preferences_events_subtitle1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'活動即將結束的推播'**
  String get notification_preferences_events_subtitle1;

  /// No description provided for @notification_preferences_save_failed1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'通知設定儲存失敗，請稍後重試'**
  String get notification_preferences_save_failed1;

  /// No description provided for @notification_preferences_page_title1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'通知偏好'**
  String get notification_preferences_page_title1;

  /// No description provided for @notification_preferences_login_required1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請先登入帳號'**
  String get notification_preferences_login_required1;

  /// No description provided for @notification_preferences_load_failed1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'無法讀取通知偏好，請稍後再試'**
  String get notification_preferences_load_failed1;

  /// No description provided for @notification_preferences_footer1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'此處設定同步至同一玩家帳號的所有裝置。手機系統通知權限需在各裝置分別設定。關閉推播不會刪除遊戲內信箱或已收到的通知。'**
  String get notification_preferences_footer1;

  /// No description provided for @official_studio_text_0011.
  ///
  /// In zh_Hant, this message translates to:
  /// **'導覽已結束，但同步觀看紀錄失敗，之後可能再次顯示'**
  String get official_studio_text_0011;

  /// No description provided for @official_studio_text_0021.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請先登入帳號'**
  String get official_studio_text_0021;

  /// No description provided for @official_studio_text_0031.
  ///
  /// In zh_Hant, this message translates to:
  /// **'合作創作者專區'**
  String get official_studio_text_0031;

  /// No description provided for @official_studio_text_0041.
  ///
  /// In zh_Hant, this message translates to:
  /// **'說明'**
  String get official_studio_text_0041;

  /// No description provided for @official_studio_text_0051.
  ///
  /// In zh_Hant, this message translates to:
  /// **'無法驗證合作創作者資格，請稍後再試'**
  String get official_studio_text_0051;

  /// No description provided for @official_studio_text_0061.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前沒有官方合作創作者權限。\n如已審核通過，請聯繫官方確認開通狀態。'**
  String get official_studio_text_0061;

  /// No description provided for @official_studio_text_0071.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已認證合作創作者'**
  String get official_studio_text_0071;

  /// No description provided for @official_studio_text_0081.
  ///
  /// In zh_Hant, this message translates to:
  /// **'歡迎回到戀戀拾光創作者專區。專屬功能將陸續開放。'**
  String get official_studio_text_0081;

  /// No description provided for @official_studio_text_0091.
  ///
  /// In zh_Hant, this message translates to:
  /// **'專屬工具'**
  String get official_studio_text_0091;

  /// No description provided for @official_studio_text_0101.
  ///
  /// In zh_Hant, this message translates to:
  /// **'粉絲管理'**
  String get official_studio_text_0101;

  /// No description provided for @official_studio_text_0111.
  ///
  /// In zh_Hant, this message translates to:
  /// **'查看追蹤者、移除粉絲'**
  String get official_studio_text_0111;

  /// No description provided for @official_studio_text_0121.
  ///
  /// In zh_Hant, this message translates to:
  /// **'創作數據'**
  String get official_studio_text_0121;

  /// No description provided for @official_studio_text_0131.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色人氣與累計遊玩次數'**
  String get official_studio_text_0131;

  /// No description provided for @official_studio_text_0141.
  ///
  /// In zh_Hant, this message translates to:
  /// **'粉絲信件'**
  String get official_studio_text_0141;

  /// No description provided for @official_studio_text_0151.
  ///
  /// In zh_Hant, this message translates to:
  /// **'寄送訊息給追蹤者'**
  String get official_studio_text_0151;

  /// No description provided for @official_studio_text_0161.
  ///
  /// In zh_Hant, this message translates to:
  /// **'粉絲福利'**
  String get official_studio_text_0161;

  /// No description provided for @official_studio_text_0171.
  ///
  /// In zh_Hant, this message translates to:
  /// **'贈送自己的花花給追蹤者'**
  String get official_studio_text_0171;

  /// No description provided for @official_studio_text_0181.
  ///
  /// In zh_Hant, this message translates to:
  /// **'每月創作獎勵'**
  String get official_studio_text_0181;

  /// No description provided for @official_studio_text_0191.
  ///
  /// In zh_Hant, this message translates to:
  /// **'新建並公開 3 位角色，可領取 300 花花'**
  String get official_studio_text_0191;

  /// No description provided for @official_studio_text_0201.
  ///
  /// In zh_Hant, this message translates to:
  /// **'專屬橫幅'**
  String get official_studio_text_0201;

  /// No description provided for @official_studio_text_0211.
  ///
  /// In zh_Hant, this message translates to:
  /// **'設定創作者公開頁面的橫幅圖片'**
  String get official_studio_text_0211;

  /// No description provided for @official_studio_text_0221.
  ///
  /// In zh_Hant, this message translates to:
  /// **'合作資訊'**
  String get official_studio_text_0221;

  /// No description provided for @official_studio_text_0231.
  ///
  /// In zh_Hant, this message translates to:
  /// **'合作狀態、權益與公告'**
  String get official_studio_text_0231;

  /// No description provided for @official_studio_text_0241.
  ///
  /// In zh_Hant, this message translates to:
  /// **'問題回報中心'**
  String get official_studio_text_0241;

  /// No description provided for @official_studio_text_0251.
  ///
  /// In zh_Hant, this message translates to:
  /// **'提出問題、查看官方回覆與處理進度'**
  String get official_studio_text_0251;

  /// No description provided for @official_studio_text_0261.
  ///
  /// In zh_Hant, this message translates to:
  /// **'資格驗證失敗，請稍後重試'**
  String get official_studio_text_0261;

  /// No description provided for @official_studio_text_0271.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前沒有官方合作創作者權限'**
  String get official_studio_text_0271;

  /// No description provided for @official_studio_text_0281.
  ///
  /// In zh_Hant, this message translates to:
  /// **'公開角色資料載入失敗'**
  String get official_studio_text_0281;

  /// No description provided for @official_studio_text_0291.
  ///
  /// In zh_Hant, this message translates to:
  /// **'創作總覽'**
  String get official_studio_text_0291;

  /// No description provided for @official_studio_text_0301.
  ///
  /// In zh_Hant, this message translates to:
  /// **'累計遊玩次數'**
  String get official_studio_text_0301;

  /// No description provided for @official_studio_text_0311.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前追蹤者'**
  String get official_studio_text_0311;

  /// No description provided for @official_studio_text_0321.
  ///
  /// In zh_Hant, this message translates to:
  /// **'暫無法取得'**
  String get official_studio_text_0321;

  /// No description provided for @official_studio_text_0331.
  ///
  /// In zh_Hant, this message translates to:
  /// **'各公開角色'**
  String get official_studio_text_0331;

  /// No description provided for @official_studio_text_0341.
  ///
  /// In zh_Hant, this message translates to:
  /// **'還沒有公開角色，發布後就會顯示在這裡。'**
  String get official_studio_text_0341;

  /// No description provided for @official_studio_text_0351.
  ///
  /// In zh_Hant, this message translates to:
  /// **'未命名角色'**
  String get official_studio_text_0351;

  /// No description provided for @official_studio_text_0361.
  ///
  /// In zh_Hant, this message translates to:
  /// **'累計遊玩次數（playCount）'**
  String get official_studio_text_0361;

  /// No description provided for @official_studio_text_0371.
  ///
  /// In zh_Hant, this message translates to:
  /// **'數據以資料庫現有欄位為準；累計遊玩次數不等於聊天訊息數、獨立玩家數或收入。'**
  String get official_studio_text_0371;

  /// No description provided for @official_studio_text_0381.
  ///
  /// In zh_Hant, this message translates to:
  /// **'追蹤者資料載入失敗'**
  String get official_studio_text_0381;

  /// No description provided for @official_studio_text_0391.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前還沒有追蹤者'**
  String get official_studio_text_0391;

  /// No description provided for @official_studio_text_0401.
  ///
  /// In zh_Hant, this message translates to:
  /// **'追蹤者名單'**
  String get official_studio_text_0401;

  /// No description provided for @official_studio_text_0411.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前顯示最多 100 位追蹤者；僅顯示公開暱稱與頭像。'**
  String get official_studio_text_0411;

  /// No description provided for @official_studio_text_0421.
  ///
  /// In zh_Hant, this message translates to:
  /// **'移除粉絲'**
  String get official_studio_text_0421;

  /// No description provided for @official_studio_text_0431.
  ///
  /// In zh_Hant, this message translates to:
  /// **'取消'**
  String get official_studio_text_0431;

  /// No description provided for @official_studio_text_0441.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確認移除'**
  String get official_studio_text_0441;

  /// No description provided for @official_studio_text_0451.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已移除粉絲'**
  String get official_studio_text_0451;

  /// No description provided for @official_studio_text_0461.
  ///
  /// In zh_Hant, this message translates to:
  /// **'移除失敗，請稍後重試'**
  String get official_studio_text_0461;

  /// No description provided for @official_studio_text_0471.
  ///
  /// In zh_Hant, this message translates to:
  /// **'玩家'**
  String get official_studio_text_0471;

  /// No description provided for @official_studio_text_0481.
  ///
  /// In zh_Hant, this message translates to:
  /// **'無法載入公開資料'**
  String get official_studio_text_0481;

  /// No description provided for @official_studio_text_0491.
  ///
  /// In zh_Hant, this message translates to:
  /// **'這位玩家'**
  String get official_studio_text_0491;

  /// No description provided for @official_studio_text_0501.
  ///
  /// In zh_Hant, this message translates to:
  /// **'裁切後圖片仍過大，請使用其他圖片'**
  String get official_studio_text_0501;

  /// No description provided for @official_studio_text_0511.
  ///
  /// In zh_Hant, this message translates to:
  /// **'橫幅已更新'**
  String get official_studio_text_0511;

  /// No description provided for @official_studio_text_0521.
  ///
  /// In zh_Hant, this message translates to:
  /// **'圖片處理失敗，請重新選擇圖片'**
  String get official_studio_text_0521;

  /// No description provided for @official_studio_text_0531.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已移除橫幅'**
  String get official_studio_text_0531;

  /// No description provided for @official_studio_text_0541.
  ///
  /// In zh_Hant, this message translates to:
  /// **'移除失敗'**
  String get official_studio_text_0541;

  /// No description provided for @official_studio_text_0551.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請先登入'**
  String get official_studio_text_0551;

  /// No description provided for @official_studio_text_0561.
  ///
  /// In zh_Hant, this message translates to:
  /// **'公開頁橫幅'**
  String get official_studio_text_0561;

  /// No description provided for @official_studio_text_0571.
  ///
  /// In zh_Hant, this message translates to:
  /// **'圖片讀取失敗'**
  String get official_studio_text_0571;

  /// No description provided for @official_studio_text_0581.
  ///
  /// In zh_Hant, this message translates to:
  /// **'尚未設定橫幅'**
  String get official_studio_text_0581;

  /// No description provided for @official_studio_text_0591.
  ///
  /// In zh_Hant, this message translates to:
  /// **'選擇照片後可在白色取景框內調整位置、縮放，確認後才上傳。'**
  String get official_studio_text_0591;

  /// No description provided for @official_studio_text_0601.
  ///
  /// In zh_Hant, this message translates to:
  /// **'處理中…'**
  String get official_studio_text_0601;

  /// No description provided for @official_studio_text_0611.
  ///
  /// In zh_Hant, this message translates to:
  /// **'選擇圖片並裁切'**
  String get official_studio_text_0611;

  /// No description provided for @official_studio_text_0621.
  ///
  /// In zh_Hant, this message translates to:
  /// **'移除目前橫幅'**
  String get official_studio_text_0621;

  /// No description provided for @official_studio_text_0631.
  ///
  /// In zh_Hant, this message translates to:
  /// **'無法開啟這張圖片'**
  String get official_studio_text_0631;

  /// No description provided for @official_studio_text_0641.
  ///
  /// In zh_Hant, this message translates to:
  /// **'裁切後檔案過大，請更換照片'**
  String get official_studio_text_0641;

  /// No description provided for @official_studio_text_0651.
  ///
  /// In zh_Hant, this message translates to:
  /// **'裁切失敗，請再試一次'**
  String get official_studio_text_0651;

  /// No description provided for @official_studio_text_0661.
  ///
  /// In zh_Hant, this message translates to:
  /// **'調整橫幅取景'**
  String get official_studio_text_0661;

  /// No description provided for @official_studio_text_0671.
  ///
  /// In zh_Hant, this message translates to:
  /// **'移動照片，選擇橫幅要顯示的範圍'**
  String get official_studio_text_0671;

  /// No description provided for @official_studio_text_0681.
  ///
  /// In zh_Hant, this message translates to:
  /// **'單指拖曳位置・雙指縮放・也可以用下方滑桿'**
  String get official_studio_text_0681;

  /// No description provided for @official_studio_text_0691.
  ///
  /// In zh_Hant, this message translates to:
  /// **'白框內的畫面，就是上傳後的橫幅（2.5：1）'**
  String get official_studio_text_0691;

  /// No description provided for @official_studio_text_0701.
  ///
  /// In zh_Hant, this message translates to:
  /// **'縮放'**
  String get official_studio_text_0701;

  /// No description provided for @official_studio_text_0711.
  ///
  /// In zh_Hant, this message translates to:
  /// **'重設位置'**
  String get official_studio_text_0711;

  /// No description provided for @official_studio_text_0721.
  ///
  /// In zh_Hant, this message translates to:
  /// **'裁切中…'**
  String get official_studio_text_0721;

  /// No description provided for @official_studio_text_0731.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確認裁切並上傳'**
  String get official_studio_text_0731;

  /// No description provided for @official_studio_text_0741.
  ///
  /// In zh_Hant, this message translates to:
  /// **'合作資格'**
  String get official_studio_text_0741;

  /// No description provided for @official_studio_text_0751.
  ///
  /// In zh_Hant, this message translates to:
  /// **'資格確認中'**
  String get official_studio_text_0751;

  /// No description provided for @official_studio_text_0761.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前可使用的專屬工具'**
  String get official_studio_text_0761;

  /// No description provided for @official_studio_text_0771.
  ///
  /// In zh_Hant, this message translates to:
  /// **'粉絲管理、創作數據、粉絲信件、花花福利、每月創作獎勵及專屬橫幅。'**
  String get official_studio_text_0771;

  /// No description provided for @official_studio_text_0781.
  ///
  /// In zh_Hant, this message translates to:
  /// **'依目前系統規則，當月新建且首次公開 3 位符合資格的角色，可申請領取 300 朵花花。實際資格與核發以後端審核結果為準。'**
  String get official_studio_text_0781;

  /// No description provided for @official_studio_text_0791.
  ///
  /// In zh_Hant, this message translates to:
  /// **'官方公告與合約'**
  String get official_studio_text_0791;

  /// No description provided for @official_studio_text_0801.
  ///
  /// In zh_Hant, this message translates to:
  /// **'合作條款以雙方實際簽署的版本與官方正式通知為準；此頁不取代合作契約。若有資格或權益相關疑問，請聯繫官方。'**
  String get official_studio_text_0801;

  /// No description provided for @official_studio_text_0811.
  ///
  /// In zh_Hant, this message translates to:
  /// **'信件標題須在 1～100 字之間'**
  String get official_studio_text_0811;

  /// No description provided for @official_studio_text_0821.
  ///
  /// In zh_Hant, this message translates to:
  /// **'信件內容須在 1～5000 字之間'**
  String get official_studio_text_0821;

  /// No description provided for @official_studio_text_0831.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請選擇一位追蹤者'**
  String get official_studio_text_0831;

  /// No description provided for @official_studio_text_0841.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確認寄送粉絲信件'**
  String get official_studio_text_0841;

  /// No description provided for @official_studio_text_0851.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確定寄送給目前的全部追蹤者嗎？這次將使用 1 次群發額度。'**
  String get official_studio_text_0851;

  /// No description provided for @official_studio_text_0861.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確定寄送給這位粉絲嗎？這次將使用 1 次單人私信額度。'**
  String get official_studio_text_0861;

  /// No description provided for @official_studio_text_0871.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確認寄出'**
  String get official_studio_text_0871;

  /// No description provided for @official_studio_text_0881.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已建立寄送工作；信件將由系統陸續投遞。'**
  String get official_studio_text_0881;

  /// No description provided for @official_studio_text_0891.
  ///
  /// In zh_Hant, this message translates to:
  /// **'今日寄送額度'**
  String get official_studio_text_0891;

  /// No description provided for @official_studio_text_0901.
  ///
  /// In zh_Hant, this message translates to:
  /// **'台灣時間每天 00:00 重置；群發一次可寄送給所有追蹤者。'**
  String get official_studio_text_0901;

  /// No description provided for @official_studio_text_0911.
  ///
  /// In zh_Hant, this message translates to:
  /// **'全體粉絲'**
  String get official_studio_text_0911;

  /// No description provided for @official_studio_text_0921.
  ///
  /// In zh_Hant, this message translates to:
  /// **'單一粉絲'**
  String get official_studio_text_0921;

  /// No description provided for @official_studio_text_0931.
  ///
  /// In zh_Hant, this message translates to:
  /// **'無法取得粉絲名單'**
  String get official_studio_text_0931;

  /// No description provided for @official_studio_text_0941.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前沒有可以寄信的粉絲'**
  String get official_studio_text_0941;

  /// No description provided for @official_studio_text_0951.
  ///
  /// In zh_Hant, this message translates to:
  /// **'選擇追蹤者（前 100 位）'**
  String get official_studio_text_0951;

  /// No description provided for @official_studio_text_0961.
  ///
  /// In zh_Hant, this message translates to:
  /// **'信件標題'**
  String get official_studio_text_0961;

  /// No description provided for @official_studio_text_0971.
  ///
  /// In zh_Hant, this message translates to:
  /// **'信件內容'**
  String get official_studio_text_0971;

  /// No description provided for @official_studio_text_0981.
  ///
  /// In zh_Hant, this message translates to:
  /// **'寫一封給粉絲的信……'**
  String get official_studio_text_0981;

  /// No description provided for @official_studio_text_0991.
  ///
  /// In zh_Hant, this message translates to:
  /// **'提交中…'**
  String get official_studio_text_0991;

  /// No description provided for @official_studio_text_1001.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確認並寄送'**
  String get official_studio_text_1001;

  /// No description provided for @official_studio_text_1011.
  ///
  /// In zh_Hant, this message translates to:
  /// **'寄送紀錄'**
  String get official_studio_text_1011;

  /// No description provided for @official_studio_text_1021.
  ///
  /// In zh_Hant, this message translates to:
  /// **'還沒有寄送紀錄'**
  String get official_studio_text_1021;

  /// No description provided for @official_studio_text_1031.
  ///
  /// In zh_Hant, this message translates to:
  /// **'排隊中'**
  String get official_studio_text_1031;

  /// No description provided for @official_studio_text_1041.
  ///
  /// In zh_Hant, this message translates to:
  /// **'投遞中'**
  String get official_studio_text_1041;

  /// No description provided for @official_studio_text_1051.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已完成'**
  String get official_studio_text_1051;

  /// No description provided for @official_studio_text_1061.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已取消'**
  String get official_studio_text_1061;

  /// No description provided for @official_studio_text_1071.
  ///
  /// In zh_Hant, this message translates to:
  /// **'寄送失敗'**
  String get official_studio_text_1071;

  /// No description provided for @official_studio_text_1081.
  ///
  /// In zh_Hant, this message translates to:
  /// **'未命名信件'**
  String get official_studio_text_1081;

  /// No description provided for @official_studio_text_1091.
  ///
  /// In zh_Hant, this message translates to:
  /// **'寄送紀錄顯示近 20 筆；取消合作資格後，新的寄送與未投遞的工作都會停止。'**
  String get official_studio_text_1091;

  /// No description provided for @official_studio_text_1101.
  ///
  /// In zh_Hant, this message translates to:
  /// **'未設定暱稱的玩家'**
  String get official_studio_text_1101;

  /// No description provided for @official_studio_text_1111.
  ///
  /// In zh_Hant, this message translates to:
  /// **'讀取粉絲失敗，請稍後重試'**
  String get official_studio_text_1111;

  /// No description provided for @official_studio_text_1121.
  ///
  /// In zh_Hant, this message translates to:
  /// **'花花餘額不足'**
  String get official_studio_text_1121;

  /// No description provided for @official_studio_text_1131.
  ///
  /// In zh_Hant, this message translates to:
  /// **'稍後再說'**
  String get official_studio_text_1131;

  /// No description provided for @official_studio_text_1141.
  ///
  /// In zh_Hant, this message translates to:
  /// **'前往商店'**
  String get official_studio_text_1141;

  /// No description provided for @official_studio_text_1151.
  ///
  /// In zh_Hant, this message translates to:
  /// **'每位粉絲可贈送 1～1000 朵花花'**
  String get official_studio_text_1151;

  /// No description provided for @official_studio_text_1161.
  ///
  /// In zh_Hant, this message translates to:
  /// **'每次請選擇 1～20 位粉絲'**
  String get official_studio_text_1161;

  /// No description provided for @official_studio_text_1171.
  ///
  /// In zh_Hant, this message translates to:
  /// **'單次贈送最多 5000 朵花花'**
  String get official_studio_text_1171;

  /// No description provided for @official_studio_text_1181.
  ///
  /// In zh_Hant, this message translates to:
  /// **'祝福文字最多 300 字'**
  String get official_studio_text_1181;

  /// No description provided for @official_studio_text_1191.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確認贈送花花'**
  String get official_studio_text_1191;

  /// No description provided for @official_studio_text_1201.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確認贈送'**
  String get official_studio_text_1201;

  /// No description provided for @official_studio_text_1211.
  ///
  /// In zh_Hant, this message translates to:
  /// **'這筆贈送已建立，沒有重複扣點'**
  String get official_studio_text_1211;

  /// No description provided for @official_studio_text_1221.
  ///
  /// In zh_Hant, this message translates to:
  /// **'粉絲福利・花花贈送'**
  String get official_studio_text_1221;

  /// No description provided for @official_studio_text_1231.
  ///
  /// In zh_Hant, this message translates to:
  /// **'無法讀取花花餘額'**
  String get official_studio_text_1231;

  /// No description provided for @official_studio_text_1241.
  ///
  /// In zh_Hant, this message translates to:
  /// **'我的花花餘額'**
  String get official_studio_text_1241;

  /// No description provided for @official_studio_text_1251.
  ///
  /// In zh_Hant, this message translates to:
  /// **'花花從妳自己的帳戶扣除，不會由平台額外發放。'**
  String get official_studio_text_1251;

  /// No description provided for @official_studio_text_1261.
  ///
  /// In zh_Hant, this message translates to:
  /// **'選擇粉絲（單次最多 20 位）'**
  String get official_studio_text_1261;

  /// No description provided for @official_studio_text_1271.
  ///
  /// In zh_Hant, this message translates to:
  /// **'依玩家目前公開暱稱或 UID 搜尋；實際送出時由伺服器再次驗證。'**
  String get official_studio_text_1271;

  /// No description provided for @official_studio_text_1281.
  ///
  /// In zh_Hant, this message translates to:
  /// **'搜尋粉絲'**
  String get official_studio_text_1281;

  /// No description provided for @official_studio_text_1291.
  ///
  /// In zh_Hant, this message translates to:
  /// **'輸入暱稱或玩家 UID'**
  String get official_studio_text_1291;

  /// No description provided for @official_studio_text_1301.
  ///
  /// In zh_Hant, this message translates to:
  /// **'清除搜尋'**
  String get official_studio_text_1301;

  /// No description provided for @official_studio_text_1311.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前沒有可以贈送的粉絲'**
  String get official_studio_text_1311;

  /// No description provided for @official_studio_text_1321.
  ///
  /// In zh_Hant, this message translates to:
  /// **'這批沒有符合的粉絲，可以繼續搜尋'**
  String get official_studio_text_1321;

  /// No description provided for @official_studio_text_1331.
  ///
  /// In zh_Hant, this message translates to:
  /// **'找不到符合的粉絲'**
  String get official_studio_text_1331;

  /// No description provided for @official_studio_text_1341.
  ///
  /// In zh_Hant, this message translates to:
  /// **'單次最多選擇 20 位粉絲'**
  String get official_studio_text_1341;

  /// No description provided for @official_studio_text_1351.
  ///
  /// In zh_Hant, this message translates to:
  /// **'搜尋中…'**
  String get official_studio_text_1351;

  /// No description provided for @official_studio_text_1361.
  ///
  /// In zh_Hant, this message translates to:
  /// **'載入更多粉絲'**
  String get official_studio_text_1361;

  /// No description provided for @official_studio_text_1371.
  ///
  /// In zh_Hant, this message translates to:
  /// **'繼續搜尋更多粉絲'**
  String get official_studio_text_1371;

  /// No description provided for @official_studio_text_1381.
  ///
  /// In zh_Hant, this message translates to:
  /// **'每位粉絲贈送花花'**
  String get official_studio_text_1381;

  /// No description provided for @official_studio_text_1391.
  ///
  /// In zh_Hant, this message translates to:
  /// **'例如：10'**
  String get official_studio_text_1391;

  /// No description provided for @official_studio_text_1401.
  ///
  /// In zh_Hant, this message translates to:
  /// **'祝福文字（選填）'**
  String get official_studio_text_1401;

  /// No description provided for @official_studio_text_1411.
  ///
  /// In zh_Hant, this message translates to:
  /// **'預計扣除'**
  String get official_studio_text_1411;

  /// No description provided for @official_studio_text_1421.
  ///
  /// In zh_Hant, this message translates to:
  /// **'每次最多 20 位粉絲，單次最多 5000 朵。送出時先扣除創作者花花，玩家須至信箱手動領取後才會入帳。'**
  String get official_studio_text_1421;

  /// No description provided for @official_studio_text_1431.
  ///
  /// In zh_Hant, this message translates to:
  /// **'無法讀取每月任務'**
  String get official_studio_text_1431;

  /// No description provided for @official_studio_text_1441.
  ///
  /// In zh_Hant, this message translates to:
  /// **'讀取進度失敗，請稍後重試'**
  String get official_studio_text_1441;

  /// No description provided for @official_studio_text_1451.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確認領取創作獎勵'**
  String get official_studio_text_1451;

  /// No description provided for @official_studio_text_1461.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確定要領取本月 300 朵花花嗎？同一月份僅能領取一次。'**
  String get official_studio_text_1461;

  /// No description provided for @official_studio_text_1471.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確認領取'**
  String get official_studio_text_1471;

  /// No description provided for @official_studio_text_1481.
  ///
  /// In zh_Hant, this message translates to:
  /// **'本月獎勵已領取'**
  String get official_studio_text_1481;

  /// No description provided for @official_studio_text_1491.
  ///
  /// In zh_Hant, this message translates to:
  /// **'成功領取 300 朵花花！'**
  String get official_studio_text_1491;

  /// No description provided for @official_studio_text_1501.
  ///
  /// In zh_Hant, this message translates to:
  /// **'領取失敗，請稍後重試'**
  String get official_studio_text_1501;

  /// No description provided for @official_studio_text_1511.
  ///
  /// In zh_Hant, this message translates to:
  /// **'無法確認領取結果，請重新整理紀錄'**
  String get official_studio_text_1511;

  /// No description provided for @official_studio_text_1521.
  ///
  /// In zh_Hant, this message translates to:
  /// **'本月'**
  String get official_studio_text_1521;

  /// No description provided for @official_studio_text_1531.
  ///
  /// In zh_Hant, this message translates to:
  /// **'每月新建立並首次公開 3 位不同角色，手動領取 300 朵花花。'**
  String get official_studio_text_1531;

  /// No description provided for @official_studio_text_1541.
  ///
  /// In zh_Hant, this message translates to:
  /// **'規則：僅限已簽約並認證的合作創作者；當月新建、當月首次公開、目前仍公開的不同角色才計入。私人角色、草稿、舊角色重新公開均不計入。台灣時間每月重置，每月限領一次。'**
  String get official_studio_text_1541;

  /// No description provided for @official_studio_text_1551.
  ///
  /// In zh_Hant, this message translates to:
  /// **'如有重複、空白或違反創作規範的角色，官方得依合作條款暫停審查或合作資格。'**
  String get official_studio_text_1551;

  /// No description provided for @official_studio_text_1561.
  ///
  /// In zh_Hant, this message translates to:
  /// **'歡迎加入官方合作創作者'**
  String get official_studio_text_1561;

  /// No description provided for @official_studio_text_1571.
  ///
  /// In zh_Hant, this message translates to:
  /// **'掌握作品表現，與粉絲保持聯繫'**
  String get official_studio_text_1571;

  /// No description provided for @official_studio_text_1581.
  ///
  /// In zh_Hant, this message translates to:
  /// **'分享花花，領取專屬創作獎勵'**
  String get official_studio_text_1581;

  /// No description provided for @official_studio_text_1591.
  ///
  /// In zh_Hant, this message translates to:
  /// **'打造專屬頁面，隨時取得協助'**
  String get official_studio_text_1591;

  /// No description provided for @official_studio_text_1601.
  ///
  /// In zh_Hant, this message translates to:
  /// **'妳的專屬創作空間'**
  String get official_studio_text_1601;

  /// No description provided for @official_studio_text_1611.
  ///
  /// In zh_Hant, this message translates to:
  /// **'粉絲管理・創作數據・粉絲信件'**
  String get official_studio_text_1611;

  /// No description provided for @official_studio_text_1621.
  ///
  /// In zh_Hant, this message translates to:
  /// **'粉絲福利・每月創作獎勵'**
  String get official_studio_text_1621;

  /// No description provided for @official_studio_text_1631.
  ///
  /// In zh_Hant, this message translates to:
  /// **'專屬橫幅・合作資訊・問題回報'**
  String get official_studio_text_1631;

  /// No description provided for @official_studio_text_1641.
  ///
  /// In zh_Hant, this message translates to:
  /// **'歡迎來到《戀戀拾光》官方合作創作者專區。這裡整合了創作管理、粉絲互動、專屬福利及合作資訊，讓妳能更方便地經營自己的角色與創作。'**
  String get official_studio_text_1641;

  /// No description provided for @official_studio_text_1651.
  ///
  /// In zh_Hant, this message translates to:
  /// **'妳可以查看追蹤者、管理粉絲名單，並了解公開角色的遊玩次數與作品表現。也可以透過粉絲信件，向一位粉絲或所有追蹤者傳達訊息。'**
  String get official_studio_text_1651;

  /// No description provided for @official_studio_text_1661.
  ///
  /// In zh_Hant, this message translates to:
  /// **'可以將自己帳戶中的花花贈送給粉絲，傳遞一份小小心意。另外，每月新建並首次公開符合資格的角色，還有機會領取專屬創作獎勵。'**
  String get official_studio_text_1661;

  /// No description provided for @official_studio_text_1671.
  ///
  /// In zh_Hant, this message translates to:
  /// **'上傳專屬橫幅，打造屬於自己的創作者頁面。合作相關規範與權益可以在「合作資訊」查看；遇到問題，也可以透過「問題回報中心」聯繫官方。'**
  String get official_studio_text_1671;

  /// No description provided for @official_studio_text_1681.
  ///
  /// In zh_Hant, this message translates to:
  /// **'只有符合官方合作資格的創作者，才能使用這裡的專屬功能。'**
  String get official_studio_text_1681;

  /// No description provided for @official_studio_text_1691.
  ///
  /// In zh_Hant, this message translates to:
  /// **'粉絲信件設有每日寄送額度，使用前請留意頁面中的額度說明。'**
  String get official_studio_text_1691;

  /// No description provided for @official_studio_text_1701.
  ///
  /// In zh_Hant, this message translates to:
  /// **'贈送花花會扣除自己的餘額；每月創作獎勵依現行活動規則與系統審核結果發放。'**
  String get official_studio_text_1701;

  /// No description provided for @official_studio_text_1711.
  ///
  /// In zh_Hant, this message translates to:
  /// **'未來新增的創作者專屬功能，也會陸續在這裡開放。'**
  String get official_studio_text_1711;

  /// No description provided for @official_studio_text_1721.
  ///
  /// In zh_Hant, this message translates to:
  /// **'創作者專區導覽'**
  String get official_studio_text_1721;

  /// No description provided for @official_studio_text_1731.
  ///
  /// In zh_Hant, this message translates to:
  /// **'略過'**
  String get official_studio_text_1731;

  /// No description provided for @official_studio_text_1741.
  ///
  /// In zh_Hant, this message translates to:
  /// **'上一步'**
  String get official_studio_text_1741;

  /// No description provided for @official_studio_text_1751.
  ///
  /// In zh_Hant, this message translates to:
  /// **'完成'**
  String get official_studio_text_1751;

  /// No description provided for @official_studio_text_1761.
  ///
  /// In zh_Hant, this message translates to:
  /// **'下一步'**
  String get official_studio_text_1761;

  /// No description provided for @official_studio_text_1771.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確定將「{name}」移出追蹤者名單嗎？對方將不再追蹤你，但未來仍可再次追蹤。'**
  String official_studio_text_1771(String name);

  /// No description provided for @official_studio_text_1781.
  ///
  /// In zh_Hant, this message translates to:
  /// **'單人私信：{count} / 30 封'**
  String official_studio_text_1781(int count);

  /// No description provided for @official_studio_text_1791.
  ///
  /// In zh_Hant, this message translates to:
  /// **'全體粉絲群發：{count} / 5 次'**
  String official_studio_text_1791(int count);

  /// No description provided for @official_studio_text_1801.
  ///
  /// In zh_Hant, this message translates to:
  /// **'贈送成功！{count} 朵花花已寄到粉絲信箱，等待領取。'**
  String official_studio_text_1801(int count);

  /// No description provided for @official_studio_text_1811.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{count} 朵 🌸'**
  String official_studio_text_1811(int count);

  /// No description provided for @official_studio_text_1821.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{count} 位'**
  String official_studio_text_1821(int count);

  /// No description provided for @official_studio_text_1831.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{count} 朵'**
  String official_studio_text_1831(int count);

  /// No description provided for @official_studio_text_1841.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{month} 創作獎勵'**
  String official_studio_text_1841(String month);

  /// No description provided for @official_studio_text_1851.
  ///
  /// In zh_Hant, this message translates to:
  /// **'本月進度：{count} / 3 位'**
  String official_studio_text_1851(int count);

  /// No description provided for @official_studio_text_1861.
  ///
  /// In zh_Hant, this message translates to:
  /// **'尚差 {count} 位公開角色'**
  String official_studio_text_1861(int count);

  /// No description provided for @official_studio_text_1871.
  ///
  /// In zh_Hant, this message translates to:
  /// **'花花餘額不足，尚缺 {count} 朵'**
  String official_studio_text_1871(int count);

  /// No description provided for @official_studio_text_1881.
  ///
  /// In zh_Hant, this message translates to:
  /// **'讀取信件額度失敗，請稍後重試'**
  String get official_studio_text_1881;

  /// No description provided for @official_studio_text_1891.
  ///
  /// In zh_Hant, this message translates to:
  /// **'寄送未確認成功，請檢查紀錄后重試'**
  String get official_studio_text_1891;

  /// No description provided for @official_studio_text_1901.
  ///
  /// In zh_Hant, this message translates to:
  /// **'連線失敗，請確認紀錄后再重試'**
  String get official_studio_text_1901;

  /// No description provided for @official_studio_text_1911.
  ///
  /// In zh_Hant, this message translates to:
  /// **'贈送未確認成功，請先查詢紀錄再重試。'**
  String get official_studio_text_1911;

  /// No description provided for @official_studio_text_1921.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前餘額：{balance} 朵\n本次需要：{total} 朵\n尚缺少：{missing} 朵\n\n可以前往商店補充花花。'**
  String official_studio_text_1921(int balance, int total, int missing);

  /// No description provided for @official_studio_text_1931.
  ///
  /// In zh_Hant, this message translates to:
  /// **'即將贈送給 {followers} 位粉絲，每人 {amount} 朵，共扣除 {total} 朵花花。\n贈送完成後無法自行撤回。'**
  String official_studio_text_1931(int followers, int amount, int total);

  /// No description provided for @official_studio_text_1941.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{mode} · {status} · 已投遞 {count} 人'**
  String official_studio_text_1941(String mode, String status, int count);

  /// No description provided for @official_studio_text_1951.
  ///
  /// In zh_Hant, this message translates to:
  /// **'公開角色'**
  String get official_studio_text_1951;

  /// No description provided for @official_studio_text_1961.
  ///
  /// In zh_Hant, this message translates to:
  /// **'讀取中…'**
  String get official_studio_text_1961;

  /// No description provided for @official_studio_text_1971.
  ///
  /// In zh_Hant, this message translates to:
  /// **'選擇粉絲'**
  String get official_studio_text_1971;

  /// No description provided for @official_studio_text_1981.
  ///
  /// In zh_Hant, this message translates to:
  /// **'本月已領取'**
  String get official_studio_text_1981;

  /// No description provided for @preference_selection_title1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'選擇你喜歡的角色類型'**
  String get preference_selection_title1;

  /// No description provided for @preference_selection_description1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'挑選 3～5 個你感興趣的標籤，讓我們推薦更合你心意的角色。'**
  String get preference_selection_description1;

  /// No description provided for @preference_selection_recommendation_note1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'這些偏好只用於改善推薦，你之後仍可以探索其他類型的角色。'**
  String get preference_selection_recommendation_note1;

  /// No description provided for @preference_selection_selected1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已選擇'**
  String get preference_selection_selected1;

  /// No description provided for @preference_selection_start1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'開始探索'**
  String get preference_selection_start1;

  /// No description provided for @preference_selection_max_error1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'最多只能選擇 {count} 個標籤'**
  String preference_selection_max_error1(int count);

  /// No description provided for @preference_selection_save_failed1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'儲存偏好失敗，請稍後再試'**
  String get preference_selection_save_failed1;

  /// No description provided for @preference_group_personality1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'性格氣質'**
  String get preference_group_personality1;

  /// No description provided for @preference_group_relationship_age1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'關係・年齡感'**
  String get preference_group_relationship_age1;

  /// No description provided for @preference_group_story1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'故事氛圍'**
  String get preference_group_story1;

  /// No description provided for @preference_tag_gentle1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'溫柔'**
  String get preference_tag_gentle1;

  /// No description provided for @preference_tag_cold1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'高冷'**
  String get preference_tag_cold1;

  /// No description provided for @preference_tag_scheming1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'腹黑'**
  String get preference_tag_scheming1;

  /// No description provided for @preference_tag_tsundere1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'傲嬌'**
  String get preference_tag_tsundere1;

  /// No description provided for @preference_tag_loyal1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'忠犬'**
  String get preference_tag_loyal1;

  /// No description provided for @preference_tag_yandere1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'病嬌'**
  String get preference_tag_yandere1;

  /// No description provided for @preference_tag_mysterious1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'神秘'**
  String get preference_tag_mysterious1;

  /// No description provided for @preference_tag_healing1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'治癒'**
  String get preference_tag_healing1;

  /// No description provided for @preference_tag_gap_moe1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'反差感'**
  String get preference_tag_gap_moe1;

  /// No description provided for @preference_tag_older1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'年上'**
  String get preference_tag_older1;

  /// No description provided for @preference_tag_younger1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'年下'**
  String get preference_tag_younger1;

  /// No description provided for @preference_tag_ceo1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'霸總'**
  String get preference_tag_ceo1;

  /// No description provided for @preference_tag_school1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'校園'**
  String get preference_tag_school1;

  /// No description provided for @preference_tag_workplace1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'職場'**
  String get preference_tag_workplace1;

  /// No description provided for @preference_tag_ancient1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'古風'**
  String get preference_tag_ancient1;

  /// No description provided for @preference_tag_nonhuman1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'非人'**
  String get preference_tag_nonhuman1;

  /// No description provided for @private_label1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'私密'**
  String get private_label1;

  /// No description provided for @profile_page_world_tab1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'開放世界'**
  String get profile_page_world_tab1;

  /// No description provided for @profile_page_login_required1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請先登入'**
  String get profile_page_login_required1;

  /// No description provided for @profile_page_world_load_failed1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'讀取世界觀失敗，請稍後再試'**
  String get profile_page_world_load_failed1;

  /// No description provided for @profile_page_my_worlds1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'我的開放世界'**
  String get profile_page_my_worlds1;

  /// No description provided for @profile_page_create_world1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'建立世界觀'**
  String get profile_page_create_world1;

  /// No description provided for @profile_page_worlds_empty1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'還沒有建立開放世界'**
  String get profile_page_worlds_empty1;

  /// No description provided for @profile_page_worlds_empty_hint1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'建立妳的第一個世界觀吧'**
  String get profile_page_worlds_empty_hint1;

  /// No description provided for @profile_page_world_untitled1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'未命名世界觀'**
  String get profile_page_world_untitled1;

  /// No description provided for @profile_page_world_public1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'公開'**
  String get profile_page_world_public1;

  /// No description provided for @profile_page_world_private1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'私人'**
  String get profile_page_world_private1;

  /// No description provided for @profile_page_world_character_count1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{count} 位人物'**
  String profile_page_world_character_count1(int count);

  /// No description provided for @profile_page_world_enter_chat1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'進入聊天'**
  String get profile_page_world_enter_chat1;

  /// No description provided for @profile_page_world_edit1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'編輯'**
  String get profile_page_world_edit1;

  /// No description provided for @profile_page_create_character1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'創建角色'**
  String get profile_page_create_character1;

  /// No description provided for @profile_page_event_frame_default1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'活動頭像框'**
  String get profile_page_event_frame_default1;

  /// No description provided for @public_worlds_explore_title1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'探索公開世界'**
  String get public_worlds_explore_title1;

  /// No description provided for @public_worlds_search_tooltip1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'搜尋開放世界'**
  String get public_worlds_search_tooltip1;

  /// No description provided for @public_worlds_load_failed1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'公開世界暫時無法載入'**
  String get public_worlds_load_failed1;

  /// No description provided for @public_worlds_refresh1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'重新整理'**
  String get public_worlds_refresh1;

  /// No description provided for @public_worlds_empty1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'公開世界正在準備中，敬請期待'**
  String get public_worlds_empty1;

  /// No description provided for @public_worlds_unnamed1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'未命名世界'**
  String get public_worlds_unnamed1;

  /// No description provided for @world_explore_subtitle1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'走進不同的世界，探索不一樣的旅程'**
  String get world_explore_subtitle1;

  /// No description provided for @settings_notification_preferences_title1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'通知偏好'**
  String get settings_notification_preferences_title1;

  /// No description provided for @settings_notification_preferences_subtitle1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'設定想收到的通知類型，跨裝置同步'**
  String get settings_notification_preferences_subtitle1;

  /// No description provided for @settings_admin_section1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'管理'**
  String get settings_admin_section1;

  /// No description provided for @settings_admin_dashboard1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'管理後台'**
  String get settings_admin_dashboard1;

  /// No description provided for @settings_admin_tools_subtitle1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'拾光內部管理工具'**
  String get settings_admin_tools_subtitle1;

  /// No description provided for @world_chat_back1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'返回'**
  String get world_chat_back1;

  /// No description provided for @world_chat_mode_tooltip1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'回覆模式（AI 與扣花尚未串接）'**
  String get world_chat_mode_tooltip1;

  /// No description provided for @world_chat_menu1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'世界觀選單'**
  String get world_chat_menu1;

  /// No description provided for @world_chat_mode_story1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'劇情'**
  String get world_chat_mode_story1;

  /// No description provided for @world_chat_mode_immersive1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'沉浸'**
  String get world_chat_mode_immersive1;

  /// No description provided for @world_chat_mode_resonance1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'共鳴'**
  String get world_chat_mode_resonance1;

  /// No description provided for @world_chat_mode_interaction1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'互動'**
  String get world_chat_mode_interaction1;

  /// No description provided for @world_chat_mode_cost1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{mode} · {cost} 花'**
  String world_chat_mode_cost1(String mode, int cost);

  /// No description provided for @world_memo_read_failed1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'備忘錄讀取失敗：{error}'**
  String world_memo_read_failed1(String error);

  /// No description provided for @world_memo_sync_failed1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'同步暫時失敗，目前顯示上次讀取的備忘錄。'**
  String get world_memo_sync_failed1;

  /// No description provided for @world_memo_server_no_id1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'伺服器未回傳備忘錄 ID'**
  String get world_memo_server_no_id1;

  /// No description provided for @world_memo_save_failed1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'儲存失敗：{error}'**
  String world_memo_save_failed1(String error);

  /// No description provided for @world_memo_delete_title1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除備忘錄？'**
  String get world_memo_delete_title1;

  /// No description provided for @world_memo_delete_warning1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除後無法復原。'**
  String get world_memo_delete_warning1;

  /// No description provided for @world_memo_cancel1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'取消'**
  String get world_memo_cancel1;

  /// No description provided for @world_memo_delete1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除'**
  String get world_memo_delete1;

  /// No description provided for @world_memo_cancel_reminder_failed1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'備忘錄已刪除，但舊裝置提醒取消失敗：{error}'**
  String world_memo_cancel_reminder_failed1(String error);

  /// No description provided for @world_memo_delete_failed1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除失敗：{error}'**
  String world_memo_delete_failed1(String error);

  /// No description provided for @world_memo_title1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'備忘錄'**
  String get world_memo_title1;

  /// No description provided for @world_memo_world_personal1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{worldName}｜個人備忘錄'**
  String world_memo_world_personal1(String worldName);

  /// No description provided for @world_memo_sync_notice1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'提醒時間會跨裝置同步，並透過推播通知已登入且允許通知的裝置。'**
  String get world_memo_sync_notice1;

  /// No description provided for @world_memo_loading1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'正在讀取…'**
  String get world_memo_loading1;

  /// No description provided for @world_memo_empty1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'尚無備忘錄，點擊右下角＋新增'**
  String get world_memo_empty1;

  /// No description provided for @world_memo_reminder_date1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'提醒日期：{date}'**
  String world_memo_reminder_date1(String date);

  /// No description provided for @world_memo_reminder_future1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'提醒時間必須晚於現在'**
  String get world_memo_reminder_future1;

  /// No description provided for @world_memo_content_required1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請先輸入備忘錄內容'**
  String get world_memo_content_required1;

  /// No description provided for @world_memo_edit_title1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'編輯備忘錄'**
  String get world_memo_edit_title1;

  /// No description provided for @world_memo_add_title1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'新增備忘錄'**
  String get world_memo_add_title1;

  /// No description provided for @world_memo_content_label1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'備忘錄內容'**
  String get world_memo_content_label1;

  /// No description provided for @world_memo_content_hint1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'寫下想記住的事情…'**
  String get world_memo_content_hint1;

  /// No description provided for @world_memo_reminder_settings1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'提醒設定'**
  String get world_memo_reminder_settings1;

  /// No description provided for @world_memo_no_reminder1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'未設定提醒'**
  String get world_memo_no_reminder1;

  /// No description provided for @world_memo_reminder_choose1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'選擇日期和時間，使用雲端跨裝置提醒'**
  String get world_memo_reminder_choose1;

  /// No description provided for @world_memo_clear_reminder1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'清除提醒日期'**
  String get world_memo_clear_reminder1;

  /// No description provided for @world_memo_save1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'儲存備忘錄'**
  String get world_memo_save1;

  /// No description provided for @world_chat_open_world1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'開放世界'**
  String get world_chat_open_world1;

  /// No description provided for @world_chat_flower_sync1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'花花餘額暫時無法同步'**
  String get world_chat_flower_sync1;

  /// No description provided for @world_chat_web_store_unavailable1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'網頁版暫不支援購買花花'**
  String get world_chat_web_store_unavailable1;

  /// No description provided for @world_chat_sync_unavailable1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'即時同步暫時不可用，仍可重新進入讀取紀錄'**
  String get world_chat_sync_unavailable1;

  /// No description provided for @world_chat_stopped1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已停止生成，本次不扣花花'**
  String get world_chat_stopped1;

  /// No description provided for @world_chat_cannot_stop1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'回覆可能已完成，無法再停止；請確認聊天紀錄與花花'**
  String get world_chat_cannot_stop1;

  /// No description provided for @world_chat_stop_retry1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'停止請求暫時失敗，請再試一次'**
  String get world_chat_stop_retry1;

  /// No description provided for @world_chat_connection_failed1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'連線失敗'**
  String get world_chat_connection_failed1;

  /// No description provided for @world_chat_network_failed1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'網路暫時無法連線'**
  String get world_chat_network_failed1;

  /// No description provided for @world_chat_no_regenerate1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'尚無可重新生成的回覆'**
  String get world_chat_no_regenerate1;

  /// No description provided for @world_chat_paid_regenerate1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'付費重新生成'**
  String get world_chat_paid_regenerate1;

  /// No description provided for @world_chat_cancel1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'取消'**
  String get world_chat_cancel1;

  /// No description provided for @world_chat_confirm1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確認'**
  String get world_chat_confirm1;

  /// No description provided for @world_chat_no_continue1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'尚無可接續的劇情'**
  String get world_chat_no_continue1;

  /// No description provided for @world_chat_no_save1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前還沒有可以保存的對話'**
  String get world_chat_no_save1;

  /// No description provided for @world_chat_loading1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'聊天室仍在載入中'**
  String get world_chat_loading1;

  /// No description provided for @world_chat_unnamed_character1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'未命名角色'**
  String get world_chat_unnamed_character1;

  /// No description provided for @world_chat_bg_wait1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'聊天室載入完成後即可更換背景'**
  String get world_chat_bg_wait1;

  /// No description provided for @world_chat_sign_in1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請先登入帳號'**
  String get world_chat_sign_in1;

  /// No description provided for @world_chat_choose_mode1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'選擇世界觀模式'**
  String get world_chat_choose_mode1;

  /// No description provided for @world_chat_mode_charge_expl1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'每則成功回覆依模式扣花花；失敗不收費'**
  String get world_chat_mode_charge_expl1;

  /// No description provided for @world_chat_photo_selected1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已選取照片'**
  String get world_chat_photo_selected1;

  /// No description provided for @world_chat_got_it1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'知道了'**
  String get world_chat_got_it1;

  /// No description provided for @world_chat_status_settings1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'世界觀狀態欄設定'**
  String get world_chat_status_settings1;

  /// No description provided for @world_chat_save_settings1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'儲存設定'**
  String get world_chat_save_settings1;

  /// No description provided for @world_chat_status_saved1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已儲存此世界的狀態欄顯示偏好'**
  String get world_chat_status_saved1;

  /// No description provided for @world_chat_not_ready1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'世界觀聊天室尚未就緒'**
  String get world_chat_not_ready1;

  /// No description provided for @world_chat_enter_first1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請先進入世界觀聊天室'**
  String get world_chat_enter_first1;

  /// No description provided for @world_chat_photo1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'照片'**
  String get world_chat_photo1;

  /// No description provided for @world_chat_profile1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'拾光檔案'**
  String get world_chat_profile1;

  /// No description provided for @world_chat_interaction1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'互動玩法'**
  String get world_chat_interaction1;

  /// No description provided for @world_chat_theater1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'劇場'**
  String get world_chat_theater1;

  /// No description provided for @world_chat_status1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'狀態欄'**
  String get world_chat_status1;

  /// No description provided for @world_chat_secret1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'秘密篇章'**
  String get world_chat_secret1;

  /// No description provided for @world_chat_mood1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'心情'**
  String get world_chat_mood1;

  /// No description provided for @world_chat_outfit1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'服裝'**
  String get world_chat_outfit1;

  /// No description provided for @world_chat_relationship1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'關係'**
  String get world_chat_relationship1;

  /// No description provided for @world_chat_thought1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'想法'**
  String get world_chat_thought1;

  /// No description provided for @world_chat_weather1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'天氣'**
  String get world_chat_weather1;

  /// No description provided for @world_chat_current_state1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前狀態'**
  String get world_chat_current_state1;

  /// No description provided for @world_chat_action1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'動作'**
  String get world_chat_action1;

  /// No description provided for @world_chat_affinity1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'好感度'**
  String get world_chat_affinity1;

  /// No description provided for @world_chat_generating1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'世界正在悄悄運轉…'**
  String get world_chat_generating1;

  /// No description provided for @world_chat_screenshot1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'截圖分享'**
  String get world_chat_screenshot1;

  /// No description provided for @world_chat_copy1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'複製內容'**
  String get world_chat_copy1;

  /// No description provided for @world_chat_copied1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已複製'**
  String get world_chat_copied1;

  /// No description provided for @world_chat_edit1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'編輯'**
  String get world_chat_edit1;

  /// No description provided for @world_chat_delete1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除'**
  String get world_chat_delete1;

  /// No description provided for @world_chat_report1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'舉報此對話'**
  String get world_chat_report1;

  /// No description provided for @world_chat_feedback1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'給建議'**
  String get world_chat_feedback1;

  /// No description provided for @world_chat_edit_segment1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'編輯角色段落'**
  String get world_chat_edit_segment1;

  /// No description provided for @world_chat_save1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'儲存'**
  String get world_chat_save1;

  /// No description provided for @world_chat_updated1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'訊息已更新'**
  String get world_chat_updated1;

  /// No description provided for @world_chat_delete_segment1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除單一段落'**
  String get world_chat_delete_segment1;

  /// No description provided for @world_chat_deleted_segment1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已刪除這一段'**
  String get world_chat_deleted_segment1;

  /// No description provided for @world_chat_edit_message1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'編輯訊息'**
  String get world_chat_edit_message1;

  /// No description provided for @world_chat_edit_hint1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'修改你的文字'**
  String get world_chat_edit_hint1;

  /// No description provided for @world_chat_delete_conversation1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除對話'**
  String get world_chat_delete_conversation1;

  /// No description provided for @world_chat_no_chat1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'尚無對話'**
  String get world_chat_no_chat1;

  /// No description provided for @world_chat_cancel_select1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'取消選取'**
  String get world_chat_cancel_select1;

  /// No description provided for @world_chat_input_hint1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'書寫你們的故事…'**
  String get world_chat_input_hint1;

  /// No description provided for @world_chat_screenshot_done1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'專屬時光已生成'**
  String get world_chat_screenshot_done1;

  /// No description provided for @world_chat_screenshot_style1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'切換截圖配色'**
  String get world_chat_screenshot_style1;

  /// No description provided for @world_chat_reselect1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'重新選取'**
  String get world_chat_reselect1;

  /// No description provided for @world_chat_download_share1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'下載並分享'**
  String get world_chat_download_share1;

  /// No description provided for @world_records_summary_title1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'劇情摘要'**
  String get world_records_summary_title1;

  /// No description provided for @world_records_loaded_count1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已載入 {count} 筆聊天訊息；依劇情發生順序整理。'**
  String world_records_loaded_count1(int count);

  /// No description provided for @world_records_auto_summary_pending1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前提供已載入對話的劇情回顧；AI 自動濃縮摘要尚未接入。'**
  String get world_records_auto_summary_pending1;

  /// No description provided for @world_records_empty_story1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前沒有可以回顧的劇情'**
  String get world_records_empty_story1;

  /// No description provided for @world_records_narrator_name1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'世界旁白'**
  String get world_records_narrator_name1;

  /// No description provided for @world_records_relationships_title1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'人物關係'**
  String get world_records_relationships_title1;

  /// No description provided for @world_records_affinity_note1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'每位正式角色的好感度獨立計算；臨時 NPC 不計分。'**
  String get world_records_affinity_note1;

  /// No description provided for @world_records_empty_characters1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前沒有正式人物資料'**
  String get world_records_empty_characters1;

  /// No description provided for @world_records_affinity_score_with_next1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'好感度 {score} / {next}'**
  String world_records_affinity_score_with_next1(int score, int next);

  /// No description provided for @world_records_affinity_score_only1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'好感度 {score}'**
  String world_records_affinity_score_only1(int score);

  /// No description provided for @world_records_relationship_stage1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'關係階段 {stage}'**
  String world_records_relationship_stage1(int stage);

  /// No description provided for @world_records_local_memo_read_failed1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'本機備忘錄讀取失敗'**
  String get world_records_local_memo_read_failed1;

  /// No description provided for @world_records_memo_saved_local1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'備忘錄已保存在此裝置'**
  String get world_records_memo_saved_local1;

  /// No description provided for @world_records_memo_save_failed1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'備忘錄保存失敗'**
  String get world_records_memo_save_failed1;

  /// No description provided for @world_records_memo_unsaved1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'備忘錄尚未儲存'**
  String get world_records_memo_unsaved1;

  /// No description provided for @world_records_memo_save_before_exit1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'要先儲存再離開嗎？'**
  String get world_records_memo_save_before_exit1;

  /// No description provided for @world_records_continue_editing1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'繼續編輯'**
  String get world_records_continue_editing1;

  /// No description provided for @world_records_save_and_exit1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'儲存並離開'**
  String get world_records_save_and_exit1;

  /// No description provided for @world_records_world_memo_title1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'給世界的備忘錄'**
  String get world_records_world_memo_title1;

  /// No description provided for @world_records_save1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'儲存'**
  String get world_records_save1;

  /// No description provided for @world_records_memo_local_disclaimer1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'私人備忘錄｜此版本僅儲存於目前裝置，不會傳給 AI，也不會跨裝置同步。'**
  String get world_records_memo_local_disclaimer1;

  /// No description provided for @world_records_memo_hint1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'記下世界裡發現的線索、想完成的事，或想對角色說的話…'**
  String get world_records_memo_hint1;

  /// No description provided for @world_records_narrator_short1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'旁白'**
  String get world_records_narrator_short1;

  /// No description provided for @world_records_summary_service_missing1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'劇情摘要服務尚未部署（worldStoryMemory）。請部署後重新進入。'**
  String get world_records_summary_service_missing1;

  /// No description provided for @world_records_summary_load_failed1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'暫時無法讀取劇情摘要，請稍後重試。'**
  String get world_records_summary_load_failed1;

  /// No description provided for @world_records_summary_intro1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'每段相遇與抉擇，都將成為故事的一部分。重要經歷與人物關係會在此留下紀錄，陪伴故事繼續向前。'**
  String get world_records_summary_intro1;

  /// No description provided for @world_records_summary_empty1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'故事仍在持續，精彩篇章即將收錄於此。'**
  String get world_records_summary_empty1;

  /// No description provided for @world_search_title1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'搜尋對話'**
  String get world_search_title1;

  /// No description provided for @world_search_hint1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'搜尋人物、對白或世界旁白'**
  String get world_search_hint1;

  /// No description provided for @world_search_clear1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'清除搜尋'**
  String get world_search_clear1;

  /// No description provided for @world_search_start1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'輸入關鍵字開始搜尋'**
  String get world_search_start1;

  /// No description provided for @world_search_results1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'找到 {count} 筆結果'**
  String world_search_results1(int count);

  /// No description provided for @world_search_empty_prompt1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'搜尋玩家、人物及世界旁白'**
  String get world_search_empty_prompt1;

  /// No description provided for @world_search_no_results1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'沒有符合的對話'**
  String get world_search_no_results1;

  /// No description provided for @world_search_unknown_speaker1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'未知人物'**
  String get world_search_unknown_speaker1;

  /// No description provided for @world_search_collapse1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'收合'**
  String get world_search_collapse1;

  /// No description provided for @world_search_expand1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'展開'**
  String get world_search_expand1;

  /// No description provided for @world_search_scope1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前搜尋範圍：聊天室已載入的最近 200 筆訊息'**
  String get world_search_scope1;

  /// No description provided for @world_menu_subtitle1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'開放世界 · 功能逐步開放'**
  String get world_menu_subtitle1;

  /// No description provided for @worldAboutUsTitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'關於我們'**
  String get worldAboutUsTitle;

  /// No description provided for @worldAboutUsAddMemory.
  ///
  /// In zh_Hant, this message translates to:
  /// **'新增記憶'**
  String get worldAboutUsAddMemory;

  /// No description provided for @worldAboutUsEditMemory.
  ///
  /// In zh_Hant, this message translates to:
  /// **'編輯記憶'**
  String get worldAboutUsEditMemory;

  /// No description provided for @worldAboutUsAddSharedMemory.
  ///
  /// In zh_Hant, this message translates to:
  /// **'新增共同記憶'**
  String get worldAboutUsAddSharedMemory;

  /// No description provided for @worldAboutUsEditSharedMemory.
  ///
  /// In zh_Hant, this message translates to:
  /// **'編輯共同記憶'**
  String get worldAboutUsEditSharedMemory;

  /// No description provided for @worldAboutUsMemoryHint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'記錄這段世界劇情中值得記住的人物關係或共同事件'**
  String get worldAboutUsMemoryHint;

  /// No description provided for @worldAboutUsCancel.
  ///
  /// In zh_Hant, this message translates to:
  /// **'取消'**
  String get worldAboutUsCancel;

  /// No description provided for @worldAboutUsSave.
  ///
  /// In zh_Hant, this message translates to:
  /// **'儲存'**
  String get worldAboutUsSave;

  /// No description provided for @worldAboutUsDelete.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除'**
  String get worldAboutUsDelete;

  /// No description provided for @worldAboutUsSaved.
  ///
  /// In zh_Hant, this message translates to:
  /// **'共同記憶已儲存'**
  String get worldAboutUsSaved;

  /// No description provided for @worldAboutUsSaveFailed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'儲存失敗：{error}'**
  String worldAboutUsSaveFailed(String error);

  /// No description provided for @worldAboutUsSavePermissionHint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'（請確認 Firestore 存取規則）'**
  String get worldAboutUsSavePermissionHint;

  /// No description provided for @worldAboutUsDeleteConfirmTitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除共同記憶？'**
  String get worldAboutUsDeleteConfirmTitle;

  /// No description provided for @worldAboutUsDeleteConfirmBody.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除後這筆記憶不會再供 AI 讀取。'**
  String get worldAboutUsDeleteConfirmBody;

  /// No description provided for @worldAboutUsDeleted.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已刪除共同記憶'**
  String get worldAboutUsDeleted;

  /// No description provided for @worldAboutUsDeleteFailed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除失敗：{error}'**
  String worldAboutUsDeleteFailed(String error);

  /// No description provided for @worldAboutUsSignInRequired.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請先登入，再查看共同記憶。'**
  String get worldAboutUsSignInRequired;

  /// No description provided for @worldAboutUsDescription.
  ///
  /// In zh_Hant, this message translates to:
  /// **'這裡記錄此世界劇情房間的共同回憶'**
  String get worldAboutUsDescription;

  /// No description provided for @worldAboutUsLoadFailed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'記憶讀取失敗，請檢查 Firestore 權限：{error}'**
  String worldAboutUsLoadFailed(String error);

  /// No description provided for @worldAboutUsEmpty.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前還沒有共同記憶。'**
  String get worldAboutUsEmpty;

  /// No description provided for @worldAboutUsEditTooltip.
  ///
  /// In zh_Hant, this message translates to:
  /// **'編輯記憶'**
  String get worldAboutUsEditTooltip;

  /// No description provided for @worldAboutUsDeleteTooltip.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除記憶'**
  String get worldAboutUsDeleteTooltip;

  /// No description provided for @weeklyRecommendations.
  ///
  /// In zh_Hant, this message translates to:
  /// **'本週推薦'**
  String get weeklyRecommendations;

  /// No description provided for @profile_delete_confirm_message.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除後無法復原。使用此身分的聊天室將取消套用，聊天紀錄不會刪除。'**
  String get profile_delete_confirm_message;

  /// No description provided for @world_menu_chat_section1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'聊天'**
  String get world_menu_chat_section1;

  /// No description provided for @world_menu_search1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'搜尋對話'**
  String get world_menu_search1;

  /// No description provided for @world_menu_save_transcript1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'保存對話紀錄'**
  String get world_menu_save_transcript1;

  /// No description provided for @world_menu_memories_background1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'專屬回憶與背景'**
  String get world_menu_memories_background1;

  /// No description provided for @world_menu_relations_section1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'世界關係'**
  String get world_menu_relations_section1;

  /// No description provided for @world_menu_story_summary1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'劇情摘要'**
  String get world_menu_story_summary1;

  /// No description provided for @world_menu_relationships1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'人物關係'**
  String get world_menu_relationships1;

  /// No description provided for @world_menu_memos1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'備忘錄'**
  String get world_menu_memos1;

  /// No description provided for @world_menu_memory_section1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'記憶管理'**
  String get world_menu_memory_section1;

  /// No description provided for @world_menu_reset_progress1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'重置世界進度'**
  String get world_menu_reset_progress1;

  /// No description provided for @world_chat_book_confirm1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確定'**
  String get world_chat_book_confirm1;

  /// No description provided for @world_custom_scene_title_required1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請先填寫劇場標題。'**
  String get world_custom_scene_title_required1;

  /// No description provided for @world_custom_scene_description_required1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請先填寫場景說明。'**
  String get world_custom_scene_description_required1;

  /// No description provided for @world_custom_scene_save_failed1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'儲存失敗，請稍後再試。'**
  String get world_custom_scene_save_failed1;

  /// No description provided for @world_custom_scene_edit_title1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'編輯劇場'**
  String get world_custom_scene_edit_title1;

  /// No description provided for @world_custom_scene_add_title1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'新增劇場'**
  String get world_custom_scene_add_title1;

  /// No description provided for @world_discovery_share_desc1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'走進創作者的開放世界，展開屬於你的故事。'**
  String get world_discovery_share_desc1;

  /// No description provided for @world_discovery_share_text1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'戀戀拾光・開放世界邀請\n\n「{title}」\n\n{description}\n\n立即探索：{link}'**
  String world_discovery_share_text1(
      String title, String description, String link);

  /// No description provided for @world_discovery_brand1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'戀戀拾光'**
  String get world_discovery_brand1;

  /// No description provided for @world_discovery_invite1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'開放世界邀請'**
  String get world_discovery_invite1;

  /// No description provided for @world_discovery_scan1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'掃描下載'**
  String get world_discovery_scan1;

  /// No description provided for @world_discovery_cancel1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'取消'**
  String get world_discovery_cancel1;

  /// No description provided for @world_discovery_share_button1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'分享邀請卡'**
  String get world_discovery_share_button1;

  /// No description provided for @world_discovery_share_missing_card1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'找不到開放世界邀請卡'**
  String get world_discovery_share_missing_card1;

  /// No description provided for @world_discovery_share_image_failed1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'無法產生分享圖片'**
  String get world_discovery_share_image_failed1;

  /// No description provided for @world_discovery_share_failed1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'分享邀請卡失敗，請再試一次'**
  String get world_discovery_share_failed1;

  /// No description provided for @world_discovery_story_open1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'故事開場'**
  String get world_discovery_story_open1;

  /// No description provided for @world_discovery_story_unset1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'尚未設定故事開場'**
  String get world_discovery_story_unset1;

  /// No description provided for @world_discovery_first_unset1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'尚未設定第一句話'**
  String get world_discovery_first_unset1;

  /// No description provided for @world_discovery_background_title1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'世界觀背景與說明'**
  String get world_discovery_background_title1;

  /// No description provided for @world_discovery_era1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'時空背景：{era}'**
  String world_discovery_era1(String era);

  /// No description provided for @world_discovery_background_unset1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'尚未設定世界觀背景'**
  String get world_discovery_background_unset1;

  /// No description provided for @world_discovery_background_full1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'完整世界背景'**
  String get world_discovery_background_full1;

  /// No description provided for @world_discovery_people_unset1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'尚未設定人物'**
  String get world_discovery_people_unset1;

  /// No description provided for @world_discovery_people_intro1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'人物介紹'**
  String get world_discovery_people_intro1;

  /// No description provided for @world_discovery_appearance_unset1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'未提供外貌特徵'**
  String get world_discovery_appearance_unset1;

  /// No description provided for @world_discovery_creator_unset1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'尚無創作者資料'**
  String get world_discovery_creator_unset1;

  /// No description provided for @world_discovery_creator1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'創作者'**
  String get world_discovery_creator1;

  /// No description provided for @world_discovery_creator_load_failed1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'暫時無法讀取創作者資料'**
  String get world_discovery_creator_load_failed1;

  /// No description provided for @world_discovery_world_load_failed1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'開放世界讀取失敗：{error}'**
  String world_discovery_world_load_failed1(String error);

  /// No description provided for @world_discovery_unpublished1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'此世界觀未公開'**
  String get world_discovery_unpublished1;

  /// No description provided for @world_discovery_open_world1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'開放世界'**
  String get world_discovery_open_world1;

  /// No description provided for @world_discovery_share_tooltip1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'分享開放世界'**
  String get world_discovery_share_tooltip1;

  /// No description provided for @world_discovery_world_background1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'世界背景'**
  String get world_discovery_world_background1;

  /// No description provided for @world_edit_custom_status_title1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'自訂回覆格式／狀態欄'**
  String get world_edit_custom_status_title1;

  /// No description provided for @world_edit_custom_status_hint1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'選填。可設定世界互動時的狀態欄模板，例如時間、地點、人物狀態等；此內容不是公開簡介。'**
  String get world_edit_custom_status_hint1;

  /// No description provided for @world_edit_custom_status_field1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'自訂狀態欄內容'**
  String get world_edit_custom_status_field1;

  /// No description provided for @world_discovery_not_playable1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'這個開放世界尚未開放遊玩。'**
  String get world_discovery_not_playable1;

  /// No description provided for @world_discovery_enter1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'進入世界'**
  String get world_discovery_enter1;

  /// No description provided for @world_edit_login_required1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請先登入'**
  String get world_edit_login_required1;

  /// No description provided for @world_edit_no_edit_permission1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'無權編輯此世界觀'**
  String get world_edit_no_edit_permission1;

  /// No description provided for @world_edit_secret_permission_error1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'秘密篇章讀取權限不足，請確認 Firestore Rules 已部署。已暫停儲存以保護原資料。'**
  String get world_edit_secret_permission_error1;

  /// No description provided for @world_edit_secret_read_error_code1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'秘密篇章讀取失敗（{code}），已暫停儲存以保護原資料。'**
  String world_edit_secret_read_error_code1(String code);

  /// No description provided for @world_edit_secret_read_error1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'秘密篇章讀取失敗，已暫停儲存以保護原資料。'**
  String get world_edit_secret_read_error1;

  /// No description provided for @world_edit_world_read_error1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'讀取世界觀失敗：{error}'**
  String world_edit_world_read_error1(String error);

  /// No description provided for @world_edit_image_max1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'世界觀最多只能放 {count} 張圖片'**
  String world_edit_image_max1(int count);

  /// No description provided for @world_edit_image_read_error1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'讀取圖片失敗：{error}'**
  String world_edit_image_read_error1(String error);

  /// No description provided for @world_edit_tag_heading1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'主題標籤'**
  String get world_edit_tag_heading1;

  /// No description provided for @world_edit_tag_max1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'最多選擇 5 個標籤'**
  String get world_edit_tag_max1;

  /// No description provided for @world_edit_tag_custom1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'標籤（可自訂，以頓號分隔）'**
  String get world_edit_tag_custom1;

  /// No description provided for @world_edit_secret_not_ready1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'秘密篇章尚未成功讀取，為保護既有內容暫時無法發布。請確認權限並重新開啟頁面。'**
  String get world_edit_secret_not_ready1;

  /// No description provided for @world_edit_required_publish1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請完成世界名稱、至少一張圖片、世界背景、故事開場與第一句話'**
  String get world_edit_required_publish1;

  /// No description provided for @world_edit_max_tags_save1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'主題標籤最多 5 個，請刪減後再儲存'**
  String get world_edit_max_tags_save1;

  /// No description provided for @world_edit_secret_validation1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'每章請填寫標題、解鎖條件與秘密內容，最多 12 章'**
  String get world_edit_secret_validation1;

  /// No description provided for @world_edit_draft_saved1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'開放世界草稿與秘密篇章已儲存'**
  String get world_edit_draft_saved1;

  /// No description provided for @world_edit_publish_unconfirmed1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'後端尚未確認公開資格，請稍後再次發布。'**
  String get world_edit_publish_unconfirmed1;

  /// No description provided for @world_edit_publish_backend_error1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'開放世界資料已儲存，但公開啟用失敗（{code}）：{message}。修正後可再次按「發布開放世界」。'**
  String world_edit_publish_backend_error1(String code, String message);

  /// No description provided for @world_edit_publish_service_missing1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請確認 worldPublish 已部署'**
  String get world_edit_publish_service_missing1;

  /// No description provided for @world_edit_public_published1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'公開開放世界已發布'**
  String get world_edit_public_published1;

  /// No description provided for @world_edit_private_saved1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'私人開放世界已儲存'**
  String get world_edit_private_saved1;

  /// No description provided for @world_edit_save_publish_failed1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'儲存／發布失敗：{error}'**
  String world_edit_save_publish_failed1(String error);

  /// No description provided for @world_edit_save_draft_question1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'是否儲存草稿？'**
  String get world_edit_save_draft_question1;

  /// No description provided for @world_edit_save_draft_explain1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'離開前要儲存目前的世界觀嗎？未儲存的內容將會遺失。'**
  String get world_edit_save_draft_explain1;

  /// No description provided for @world_edit_discard1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'不儲存'**
  String get world_edit_discard1;

  /// No description provided for @world_edit_cancel1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'取消'**
  String get world_edit_cancel1;

  /// No description provided for @world_edit_save_draft1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'儲存草稿'**
  String get world_edit_save_draft1;

  /// No description provided for @world_edit_world_name1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'開放世界名稱 *'**
  String get world_edit_world_name1;

  /// No description provided for @world_edit_world_images1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'世界觀圖片（最多 6 張，第一張為主要封面）'**
  String get world_edit_world_images1;

  /// No description provided for @world_edit_cover1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'封面'**
  String get world_edit_cover1;

  /// No description provided for @world_edit_set_cover1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'設為封面'**
  String get world_edit_set_cover1;

  /// No description provided for @world_edit_short_pitch1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'卡片一句話介紹（選填，最多 60 字）'**
  String get world_edit_short_pitch1;

  /// No description provided for @world_edit_public_summary1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'世界觀公開簡介'**
  String get world_edit_public_summary1;

  /// No description provided for @world_edit_creator_message_optional1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'創作者的話（選填）'**
  String get world_edit_creator_message_optional1;

  /// No description provided for @world_discovery_creator_message1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'創作者的話'**
  String get world_discovery_creator_message1;

  /// No description provided for @world_edit_era1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'時空背景（例：架空現代、民國時期）'**
  String get world_edit_era1;

  /// No description provided for @world_edit_world_rules1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'世界觀背景與規則 *'**
  String get world_edit_world_rules1;

  /// No description provided for @world_edit_full_lore1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'完整世界背景／事件與地點（給 AI 的設定）'**
  String get world_edit_full_lore1;

  /// No description provided for @world_edit_npc_intro1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'主要角色與 NPC 都能設定姓名、外貌、生日、人物關係與照片。玩家仍是自己故事的主角。'**
  String get world_edit_npc_intro1;

  /// No description provided for @world_edit_main_characters1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'主要角色'**
  String get world_edit_main_characters1;

  /// No description provided for @world_edit_main_subtitle1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'在世界觀中較常登場的重要人物'**
  String get world_edit_main_subtitle1;

  /// No description provided for @world_edit_npc_subtitle1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'其他登場人物，也能隨劇情成為互動焦點'**
  String get world_edit_npc_subtitle1;

  /// No description provided for @world_edit_people_count1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{count} 位'**
  String world_edit_people_count1(int count);

  /// No description provided for @world_edit_role_unset1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'尚未設定身分／職業'**
  String get world_edit_role_unset1;

  /// No description provided for @world_edit_remove_person1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'移除人物'**
  String get world_edit_remove_person1;

  /// No description provided for @world_edit_add_person1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'新增{type}'**
  String world_edit_add_person1(String type);

  /// No description provided for @world_edit_add_secret1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'新增秘密篇章'**
  String get world_edit_add_secret1;

  /// No description provided for @world_edit_edit_secret1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'編輯秘密篇章'**
  String get world_edit_edit_secret1;

  /// No description provided for @world_edit_chapter_title1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'篇章標題 *'**
  String get world_edit_chapter_title1;

  /// No description provided for @world_edit_unlock_condition1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'解鎖條件（給後端判定的描述）*'**
  String get world_edit_unlock_condition1;

  /// No description provided for @world_edit_secret_content1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'秘密內容 *'**
  String get world_edit_secret_content1;

  /// No description provided for @world_edit_confirm1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確認'**
  String get world_edit_confirm1;

  /// No description provided for @world_edit_story_opening1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'故事開場 *'**
  String get world_edit_story_opening1;

  /// No description provided for @world_edit_first_line1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'故事第一句話 *'**
  String get world_edit_first_line1;

  /// No description provided for @world_edit_secret_chapters1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'秘密篇章'**
  String get world_edit_secret_chapters1;

  /// No description provided for @world_edit_secret_explain1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'秘密篇章只儲存在私密資料區。正式公開不會直接公開內容；玩家需在遊玩中達成劇情條件才可解鎖。'**
  String get world_edit_secret_explain1;

  /// No description provided for @world_edit_add_secret_max1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'新增秘密篇章（最多 12 章）'**
  String get world_edit_add_secret_max1;

  /// No description provided for @world_edit_publish_settings1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'發布設定'**
  String get world_edit_publish_settings1;

  /// No description provided for @world_edit_private_world1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'私人開放世界'**
  String get world_edit_private_world1;

  /// No description provided for @world_edit_private_world_desc1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'僅自己可以遊玩及測試，其他玩家無法進入'**
  String get world_edit_private_world_desc1;

  /// No description provided for @world_edit_public_world1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'公開開放世界'**
  String get world_edit_public_world1;

  /// No description provided for @world_edit_public_world_desc1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'其他玩家可進入遊玩，每位玩家有獨立劇情進度'**
  String get world_edit_public_world_desc1;

  /// No description provided for @world_edit_create_world1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'創立開放世界'**
  String get world_edit_create_world1;

  /// No description provided for @world_edit_basic_tab1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'基本設定'**
  String get world_edit_basic_tab1;

  /// No description provided for @world_edit_characters_tab1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'世界觀人物'**
  String get world_edit_characters_tab1;

  /// No description provided for @world_edit_story_tab1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'故事設定'**
  String get world_edit_story_tab1;

  /// No description provided for @world_edit_publish_world1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'發布開放世界'**
  String get world_edit_publish_world1;

  /// No description provided for @world_edit_name_required1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請先填寫人物姓名'**
  String get world_edit_name_required1;

  /// No description provided for @world_edit_edit_person1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'編輯{type}'**
  String world_edit_edit_person1(String type);

  /// No description provided for @world_edit_upload_photo1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'上傳人物照片（選填）'**
  String get world_edit_upload_photo1;

  /// No description provided for @world_edit_allow_photo1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'允許使用此人物照片生成其他照片'**
  String get world_edit_allow_photo1;

  /// No description provided for @world_edit_allow_photo_explain1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'僅在劇情適合時可將此人物的圖片作為生成參考。不勾選仍可正常聊天及贈送一般禮物；每位人物獨立設定。'**
  String get world_edit_allow_photo_explain1;

  /// No description provided for @world_edit_name1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'姓名 *'**
  String get world_edit_name1;

  /// No description provided for @world_edit_gender1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'性別／性別設定'**
  String get world_edit_gender1;

  /// No description provided for @world_edit_birthday1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'生日（例：5月16日）'**
  String get world_edit_birthday1;

  /// No description provided for @world_edit_age1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'年齡'**
  String get world_edit_age1;

  /// No description provided for @world_edit_role1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'身分／職業'**
  String get world_edit_role1;

  /// No description provided for @world_edit_appearance1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'外貌特徵'**
  String get world_edit_appearance1;

  /// No description provided for @world_edit_personality1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'個性與人物設定'**
  String get world_edit_personality1;

  /// No description provided for @world_edit_background1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'過去經歷'**
  String get world_edit_background1;

  /// No description provided for @world_edit_relationships1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'與其他人物的關係'**
  String get world_edit_relationships1;

  /// No description provided for @world_edit_speech_style1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'說話方式／口吻'**
  String get world_edit_speech_style1;

  /// No description provided for @world_edit_dialogue_examples1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'對話範例（幫助 AI 理解語氣）'**
  String get world_edit_dialogue_examples1;

  /// No description provided for @world_edit_save_person1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'儲存人物設定'**
  String get world_edit_save_person1;

  /// No description provided for @world_edit_tag_mystery1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'懸疑'**
  String get world_edit_tag_mystery1;

  /// No description provided for @world_edit_tag_horror1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'恐怖'**
  String get world_edit_tag_horror1;

  /// No description provided for @world_edit_tag_romance1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'戀愛'**
  String get world_edit_tag_romance1;

  /// No description provided for @world_edit_tag_modern_fantasy1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'現代奇幻'**
  String get world_edit_tag_modern_fantasy1;

  /// No description provided for @world_edit_tag_school1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'校園'**
  String get world_edit_tag_school1;

  /// No description provided for @world_edit_tag_ensemble1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'群像'**
  String get world_edit_tag_ensemble1;

  /// No description provided for @world_edit_tag_adventure1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'冒險'**
  String get world_edit_tag_adventure1;

  /// No description provided for @world_edit_tag_daily1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'日常'**
  String get world_edit_tag_daily1;

  /// No description provided for @world_edit_tag_detective1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'推理'**
  String get world_edit_tag_detective1;

  /// No description provided for @world_edit_tag_otherworld1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'異世界'**
  String get world_edit_tag_otherworld1;

  /// No description provided for @chooseNpc1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請選擇 NPC'**
  String get chooseNpc1;

  /// No description provided for @chooseInteractionTarget1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'選擇互動對象'**
  String get chooseInteractionTarget1;

  /// No description provided for @unnamedCharacter1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'未命名角色'**
  String get unnamedCharacter1;

  /// No description provided for @chooseTargetFirst1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請先選擇互動對象'**
  String get chooseTargetFirst1;

  /// No description provided for @confirmGift1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確認送禮'**
  String get confirmGift1;

  /// No description provided for @giftConfirmDetail1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'送給 {target}：{gift}，消耗 {cost} 朵花花。只有 AI 成功回覆後才正式扣點。'**
  String giftConfirmDetail1(String target, String gift, int cost);

  /// No description provided for @cancel1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'取消'**
  String get cancel1;

  /// No description provided for @send1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'送出'**
  String get send1;

  /// No description provided for @sendLocationTitle1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'傳送地點（3 朵）'**
  String get sendLocationTitle1;

  /// No description provided for @customLocation1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'自訂地點'**
  String get customLocation1;

  /// No description provided for @confirm1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確認'**
  String get confirm1;

  /// No description provided for @cafe1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'咖啡廳'**
  String get cafe1;

  /// No description provided for @park1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'公園'**
  String get park1;

  /// No description provided for @restaurant1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'餐廳'**
  String get restaurant1;

  /// No description provided for @street1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'街道'**
  String get street1;

  /// No description provided for @giftHeart1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'愛心'**
  String get giftHeart1;

  /// No description provided for @giftFlower1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'花朵'**
  String get giftFlower1;

  /// No description provided for @giftSun1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'太陽'**
  String get giftSun1;

  /// No description provided for @giftConfetti1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'彩帶'**
  String get giftConfetti1;

  /// No description provided for @giftCoffee1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'咖啡'**
  String get giftCoffee1;

  /// No description provided for @giftCake1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'蛋糕'**
  String get giftCake1;

  /// No description provided for @interactionPlayTitle1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'互動玩法'**
  String get interactionPlayTitle1;

  /// No description provided for @interactionTargetLabel1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'互動對象：{target}'**
  String interactionTargetLabel1(String target);

  /// No description provided for @intimateInteraction1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'親密互動'**
  String get intimateInteraction1;

  /// No description provided for @poke1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'戳一戳'**
  String get poke1;

  /// No description provided for @hug1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'擁抱'**
  String get hug1;

  /// No description provided for @holdHands1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'牽手'**
  String get holdHands1;

  /// No description provided for @gifts1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'送禮'**
  String get gifts1;

  /// No description provided for @funActivities1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'趣味玩法'**
  String get funActivities1;

  /// No description provided for @sendLocation1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'傳送地點'**
  String get sendLocation1;

  /// No description provided for @diceDuel1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'骰子對決'**
  String get diceDuel1;

  /// No description provided for @world_profile_name_too_long1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'世界觀角色稱呼最多 40 字，請縮短後再儲存'**
  String get world_profile_name_too_long1;

  /// No description provided for @world_profile_identity_too_long1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'世界觀人物資料超過 2000 字，請縮短後再儲存'**
  String get world_profile_identity_too_long1;

  /// No description provided for @world_relationship_live_title1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'人物關係'**
  String get world_relationship_live_title1;

  /// No description provided for @world_relationship_live_load_failed1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'關係資料讀取失敗，請檢查 Firestore 權限'**
  String get world_relationship_live_load_failed1;

  /// No description provided for @world_relationship_live_no_people1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'這個世界尚未建立人物'**
  String get world_relationship_live_no_people1;

  /// No description provided for @world_relationship_live_not_met1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前關係：尚未相遇'**
  String get world_relationship_live_not_met1;

  /// No description provided for @world_relationship_live_first_meeting1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'初次相遇'**
  String get world_relationship_live_first_meeting1;

  /// No description provided for @world_relationship_live_current_relation1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前關係：{relation}'**
  String world_relationship_live_current_relation1(String relation);

  /// No description provided for @world_relationship_live_thought_title1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'對玩家目前的想法'**
  String get world_relationship_live_thought_title1;

  /// No description provided for @world_relationship_live_thought_pending1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'尚待後續互動逐漸形成印象'**
  String get world_relationship_live_thought_pending1;

  /// No description provided for @world_scene_full_load_error1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'讀取劇場失敗：{error}'**
  String world_scene_full_load_error1(String error);

  /// No description provided for @world_scene_full_delete_title1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除劇場'**
  String get world_scene_full_delete_title1;

  /// No description provided for @world_scene_full_delete_confirm1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確定刪除「{title}」嗎？'**
  String world_scene_full_delete_confirm1(String title);

  /// No description provided for @world_scene_full_cancel1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'取消'**
  String get world_scene_full_cancel1;

  /// No description provided for @world_scene_full_delete1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除'**
  String get world_scene_full_delete1;

  /// No description provided for @world_scene_full_delete_error1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除劇場失敗：{error}'**
  String world_scene_full_delete_error1(String error);

  /// No description provided for @world_scene_full_missing_fields1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'劇場內容不足，請先補齊標題與場景說明'**
  String get world_scene_full_missing_fields1;

  /// No description provided for @world_scene_full_activate_error1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'啟用劇場失敗：{error}'**
  String world_scene_full_activate_error1(String error);

  /// No description provided for @world_scene_full_end_title1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'結束劇場'**
  String get world_scene_full_end_title1;

  /// No description provided for @world_scene_full_end_confirm1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確定結束目前進行中的劇場嗎？'**
  String get world_scene_full_end_confirm1;

  /// No description provided for @world_scene_full_end_error1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'結束劇場失敗：{error}'**
  String world_scene_full_end_error1(String error);

  /// No description provided for @world_scene_full_unnamed1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'未命名劇場'**
  String get world_scene_full_unnamed1;

  /// No description provided for @world_scene_full_opening1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'開場：{opening}'**
  String world_scene_full_opening1(String opening);

  /// No description provided for @world_scene_full_edit1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'編輯'**
  String get world_scene_full_edit1;

  /// No description provided for @world_scene_full_start1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'開始劇場'**
  String get world_scene_full_start1;

  /// No description provided for @world_scene_full_creator_empty1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前尚無創作者劇場'**
  String get world_scene_full_creator_empty1;

  /// No description provided for @world_scene_full_custom_empty1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'還沒有自行建立的劇場'**
  String get world_scene_full_custom_empty1;

  /// No description provided for @world_scene_full_add1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'新增劇場'**
  String get world_scene_full_add1;

  /// No description provided for @world_scene_full_page_title1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'劇場'**
  String get world_scene_full_page_title1;

  /// No description provided for @world_scene_full_creator_tab1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'創作者劇場'**
  String get world_scene_full_creator_tab1;

  /// No description provided for @world_scene_full_custom_tab1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'自行創建劇場'**
  String get world_scene_full_custom_tab1;

  /// No description provided for @world_scene_full_active1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'進行中的劇場：{title}'**
  String world_scene_full_active1(String title);

  /// No description provided for @world_scene_required1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請填寫場景標題與內容'**
  String get world_scene_required1;

  /// No description provided for @world_scene_title1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'劇場'**
  String get world_scene_title1;

  /// No description provided for @world_scene_beta_notice1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'世界觀劇場測試版：沿用世界觀聊天 AI 開啟場景；劇場專屬存檔及正式開場 API 尚未串接。'**
  String get world_scene_beta_notice1;

  /// No description provided for @world_scene_creator_scenes1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'創作者劇場'**
  String get world_scene_creator_scenes1;

  /// No description provided for @world_scene_no_creator_scenes1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'這個世界目前沒有可讀取的創作者劇場設定'**
  String get world_scene_no_creator_scenes1;

  /// No description provided for @world_scene_custom_scenes1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'自行創建劇場'**
  String get world_scene_custom_scenes1;

  /// No description provided for @world_scene_name1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'場景名稱'**
  String get world_scene_name1;

  /// No description provided for @world_scene_setup1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'背景、地點、角色及開場情境'**
  String get world_scene_setup1;

  /// No description provided for @world_scene_start1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'開始劇場'**
  String get world_scene_start1;

  /// No description provided for @worldSearchTitle1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'搜尋開放世界'**
  String get worldSearchTitle1;

  /// No description provided for @worldSearchHint1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'搜尋世界名稱、創作者、標籤'**
  String get worldSearchHint1;

  /// No description provided for @worldSearchClear1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'清除搜尋'**
  String get worldSearchClear1;

  /// No description provided for @worldSearchEmpty1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'找不到符合的開放世界'**
  String get worldSearchEmpty1;

  /// No description provided for @worldSearchTrending1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'熱門探索'**
  String get worldSearchTrending1;

  /// No description provided for @worldSearchResults1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'搜尋結果'**
  String get worldSearchResults1;

  /// No description provided for @worldSearchUnnamed1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'未命名世界'**
  String get worldSearchUnnamed1;

  /// No description provided for @worldSearchCreator1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'創作者：{creator}'**
  String worldSearchCreator1(String creator);

  /// No description provided for @world_secret_chapters_title1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'秘密篇章'**
  String get world_secret_chapters_title1;

  /// No description provided for @world_secret_chapters_close1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'關閉'**
  String get world_secret_chapters_close1;

  /// No description provided for @world_secret_chapters_read_failed1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'秘密篇章暫時無法讀取'**
  String get world_secret_chapters_read_failed1;

  /// No description provided for @world_secret_chapters_retry1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'讀取失敗，點此重試'**
  String get world_secret_chapters_retry1;

  /// No description provided for @world_secret_chapters_empty1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'創作者尚未設定秘密篇章'**
  String get world_secret_chapters_empty1;

  /// No description provided for @world_secret_chapters_locked_chapter1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'第 {number} 章 · ？？？'**
  String world_secret_chapters_locked_chapter1(String number);

  /// No description provided for @world_secret_chapters_unlocked1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已解鎖，點擊閱讀'**
  String get world_secret_chapters_unlocked1;

  /// No description provided for @world_secret_chapters_locked1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'尚未解鎖 · 繼續探索劇情'**
  String get world_secret_chapters_locked1;

  /// No description provided for @world_timeline_load_failed1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'劇情摘要讀取失敗：{error}'**
  String world_timeline_load_failed1(String error);

  /// No description provided for @world_timeline_edit_summary1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'編輯劇情摘要'**
  String get world_timeline_edit_summary1;

  /// No description provided for @world_timeline_cancel1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'取消'**
  String get world_timeline_cancel1;

  /// No description provided for @world_timeline_save1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'儲存'**
  String get world_timeline_save1;

  /// No description provided for @world_timeline_save_failed1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'儲存失敗：{error}'**
  String world_timeline_save_failed1(String error);

  /// No description provided for @world_timeline_delete_summary1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除摘要'**
  String get world_timeline_delete_summary1;

  /// No description provided for @world_timeline_delete_confirm1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確定刪除這段故事紀錄嗎？'**
  String get world_timeline_delete_confirm1;

  /// No description provided for @world_timeline_delete1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除'**
  String get world_timeline_delete1;

  /// No description provided for @world_timeline_delete_failed1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除失敗：{error}'**
  String world_timeline_delete_failed1(String error);

  /// No description provided for @world_timeline_our_story1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'我們的故事'**
  String get world_timeline_our_story1;

  /// No description provided for @world_timeline_retry1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'重試'**
  String get world_timeline_retry1;

  /// No description provided for @world_timeline_empty1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'故事還在展開中，累積一些劇情後就會有新的紀錄。'**
  String get world_timeline_empty1;

  /// No description provided for @world_timeline_recent1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'近期紀錄'**
  String get world_timeline_recent1;

  /// No description provided for @world_timeline_edit1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'編輯'**
  String get world_timeline_edit1;

  /// No description provided for @echo_login_to_post1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請先登入後再留下時空迴音'**
  String get echo_login_to_post1;

  /// No description provided for @echo_limit1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'每位玩家在同一個開放世界最多留下 3 則時空迴音'**
  String get echo_limit1;

  /// No description provided for @echo_count_fail1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'無法確認迴音數量，請稍後再試'**
  String get echo_count_fail1;

  /// No description provided for @echo_compose_title1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'留下時空迴音'**
  String get echo_compose_title1;

  /// No description provided for @echo_compose_desc1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'選擇喜歡的卡面，再寫下一段想留下的話。'**
  String get echo_compose_desc1;

  /// No description provided for @echo_compose_hint1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'在這個世界裡，你想留下什麼話？'**
  String get echo_compose_hint1;

  /// No description provided for @echo_send1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'送出迴音'**
  String get echo_send1;

  /// No description provided for @echo_player1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'玩家'**
  String get echo_player1;

  /// No description provided for @echo_sent1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'時空迴音已留下'**
  String get echo_sent1;

  /// No description provided for @echo_post_fail1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'留言失敗，請確認權限與網路'**
  String get echo_post_fail1;

  /// No description provided for @echo_login1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請先登入'**
  String get echo_login1;

  /// No description provided for @echo_like_fail1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'按讚失敗'**
  String get echo_like_fail1;

  /// No description provided for @echo_delete_title1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除時空迴音？'**
  String get echo_delete_title1;

  /// No description provided for @echo_delete_warning1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除後將無法復原。'**
  String get echo_delete_warning1;

  /// No description provided for @echo_cancel1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'取消'**
  String get echo_cancel1;

  /// No description provided for @echo_delete1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除'**
  String get echo_delete1;

  /// No description provided for @echo_deleted1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'時空迴音已刪除'**
  String get echo_deleted1;

  /// No description provided for @echo_delete_fail1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除失敗'**
  String get echo_delete_fail1;

  /// No description provided for @echo_reason_inappropriate1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'不當內容'**
  String get echo_reason_inappropriate1;

  /// No description provided for @echo_reason_harassment1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'騷擾或攻擊'**
  String get echo_reason_harassment1;

  /// No description provided for @echo_reason_spam1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'垃圾訊息'**
  String get echo_reason_spam1;

  /// No description provided for @echo_reason_other1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'其他'**
  String get echo_reason_other1;

  /// No description provided for @echo_report_title1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'檢舉時空迴音'**
  String get echo_report_title1;

  /// No description provided for @echo_already_reported1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'這則迴音已檢舉過'**
  String get echo_already_reported1;

  /// No description provided for @echo_report_received1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已收到檢舉'**
  String get echo_report_received1;

  /// No description provided for @echo_report_fail1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'檢舉失敗'**
  String get echo_report_fail1;

  /// No description provided for @echo_options1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'迴音選項'**
  String get echo_options1;

  /// No description provided for @echo_delete_option1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除迴音'**
  String get echo_delete_option1;

  /// No description provided for @echo_report_option1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'檢舉迴音'**
  String get echo_report_option1;

  /// No description provided for @echo_wall_title1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'時空迴音'**
  String get echo_wall_title1;

  /// No description provided for @echo_add1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'留下迴音'**
  String get echo_add1;

  /// No description provided for @echo_load_fail1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'時空迴音讀取失敗，請檢查 Firestore 權限設定'**
  String get echo_load_fail1;

  /// No description provided for @echo_empty1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'還沒有時空迴音，留下第一段故事吧。'**
  String get echo_empty1;

  /// No description provided for @store_pack_30_name1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'初見禮包'**
  String get store_pack_30_name1;

  /// No description provided for @store_pack_70_name1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'曖昧禮包'**
  String get store_pack_70_name1;

  /// No description provided for @store_pack_120_name1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'心動禮包'**
  String get store_pack_120_name1;

  /// No description provided for @store_pack_190_name1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'熱戀禮包'**
  String get store_pack_190_name1;

  /// No description provided for @store_pack_250_name1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'知己禮包'**
  String get store_pack_250_name1;

  /// No description provided for @store_pack_330_name1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'守候禮包'**
  String get store_pack_330_name1;

  /// No description provided for @store_pack_450_name1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'信賴禮包'**
  String get store_pack_450_name1;

  /// No description provided for @store_pack_520_name1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'我愛你禮包'**
  String get store_pack_520_name1;

  /// No description provided for @store_pack_690_name1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'蜜月禮包'**
  String get store_pack_690_name1;

  /// No description provided for @store_pack_720_name1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'承諾禮包'**
  String get store_pack_720_name1;

  /// No description provided for @store_pack_750_name1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'相伴禮包'**
  String get store_pack_750_name1;

  /// No description provided for @store_pack_830_name1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'深愛禮包'**
  String get store_pack_830_name1;

  /// No description provided for @store_pack_990_name1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'長久禮包'**
  String get store_pack_990_name1;

  /// No description provided for @store_pack_1050_name1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'唯一禮包'**
  String get store_pack_1050_name1;

  /// No description provided for @store_pack_1290_name1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'摯愛禮包'**
  String get store_pack_1290_name1;

  /// No description provided for @store_pack_1314_name1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'一生一世包'**
  String get store_pack_1314_name1;

  /// No description provided for @store_pack_1930_name1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'誓約禮包'**
  String get store_pack_1930_name1;

  /// No description provided for @store_pack_2990_name1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'永恆戀人包'**
  String get store_pack_2990_name1;

  /// No description provided for @characterEditWorldLore.
  ///
  /// In zh_Hant, this message translates to:
  /// **'世界觀（後台設定）'**
  String get characterEditWorldLore;

  /// No description provided for @characterEditWorldLoreDescription.
  ///
  /// In zh_Hant, this message translates to:
  /// **'供 AI 演繹參考的世界背景、規則、地點與事件；不顯示於角色介紹卡。'**
  String get characterEditWorldLoreDescription;

  /// No description provided for @characterEditWorldLoreHint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'例如：世界背景、勢力與組織、特殊規則、重要事件……'**
  String get characterEditWorldLoreHint;

  /// No description provided for @shop_monthly_v2_name.
  ///
  /// In zh_Hant, this message translates to:
  /// **'拾光月契'**
  String get shop_monthly_v2_name;

  /// No description provided for @shop_monthly_v2_renewal.
  ///
  /// In zh_Hant, this message translates to:
  /// **'有效期30天，手動續購，不會自動扣款'**
  String get shop_monthly_v2_renewal;

  /// No description provided for @monthly_v2_daily_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'每日專屬贈禮'**
  String get monthly_v2_daily_title;

  /// No description provided for @monthly_v2_daily_desc.
  ///
  /// In zh_Hant, this message translates to:
  /// **'月卡有效期間，每日可在心動日記領取30朵花花，持續30天。'**
  String get monthly_v2_daily_desc;

  /// No description provided for @monthly_v2_topup_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'會員儲值禮遇'**
  String get monthly_v2_topup_title;

  /// No description provided for @monthly_v2_topup_desc.
  ///
  /// In zh_Hant, this message translates to:
  /// **'有效期間每個花花禮包額外加贈5%，不限次數，可與各禮包首購優惠疊加。'**
  String get monthly_v2_topup_desc;

  /// No description provided for @monthly_v2_collection_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'月契限定收藏'**
  String get monthly_v2_collection_title;

  /// No description provided for @monthly_v2_collection_desc.
  ///
  /// In zh_Hant, this message translates to:
  /// **'頭像框、8張貼圖及聊天室背景，至信箱領取後永久收藏，同一套收藏僅可領取一次。'**
  String get monthly_v2_collection_desc;

  /// No description provided for @monthly_v2_badge_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'月契會員徽章'**
  String get monthly_v2_badge_title;

  /// No description provided for @monthly_v2_badge_desc.
  ///
  /// In zh_Hant, this message translates to:
  /// **'會員有效期間顯示，到期自動隱藏。'**
  String get monthly_v2_badge_desc;

  /// No description provided for @monthly_v2_max_total.
  ///
  /// In zh_Hant, this message translates to:
  /// **'全勤最高可獲1,150朵花花'**
  String get monthly_v2_max_total;

  /// No description provided for @shop_v2_preview.
  ///
  /// In zh_Hant, this message translates to:
  /// **'12/1 測試預覽・請使用平台測試付款'**
  String get shop_v2_preview;

  /// No description provided for @shop_first_bonus_percent.
  ///
  /// In zh_Hant, this message translates to:
  /// **'首購 +{percent}%'**
  String shop_first_bonus_percent(int percent);

  /// No description provided for @shop_member_bonus_percent.
  ///
  /// In zh_Hant, this message translates to:
  /// **'月契 +{percent}%'**
  String shop_member_bonus_percent(int percent);

  /// No description provided for @monthly_v2_task_locked.
  ///
  /// In zh_Hant, this message translates to:
  /// **'開通拾光月契即可解鎖此任務'**
  String get monthly_v2_task_locked;

  /// No description provided for @heartbeat_tasks_load_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'任務資料讀取失敗，請返回後重試。'**
  String get heartbeat_tasks_load_failed;

  /// No description provided for @passGuideV2Title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'適合怎樣的拾光旅人？'**
  String get passGuideV2Title;

  /// No description provided for @passGuideV2Content.
  ///
  /// In zh_Hant, this message translates to:
  /// **'如果你每天都想和角色聊聊天，或平常就有儲值、收藏的習慣，月卡能讓你更從容地安排聊天預算。如果免費福利已經足夠，也不必急著購買。'**
  String get passGuideV2Content;

  /// No description provided for @monthly_v2_collection_claim.
  ///
  /// In zh_Hant, this message translates to:
  /// **'月契限定收藏請至信箱領取'**
  String get monthly_v2_collection_claim;

  /// No description provided for @reward_claim_named.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已領取：{name}'**
  String reward_claim_named(String name);

  /// No description provided for @comment_photo_reload.
  ///
  /// In zh_Hant, this message translates to:
  /// **'重新載入'**
  String get comment_photo_reload;

  /// No description provided for @limited_memory_permission.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前無法生成此回憶，請確認活動及角色資格。'**
  String get limited_memory_permission;

  /// No description provided for @limited_memory_conditions.
  ///
  /// In zh_Hant, this message translates to:
  /// **'活動、費用或花花餘額可能已變更，請確認後重試。'**
  String get limited_memory_conditions;

  /// No description provided for @limited_memory_data_changed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'資料已變更，請重新確認角色圖片及活動設定。'**
  String get limited_memory_data_changed;

  /// No description provided for @limited_memory_status_unknown.
  ///
  /// In zh_Hant, this message translates to:
  /// **'暫時無法確認生成結果，請重新查詢狀態。'**
  String get limited_memory_status_unknown;

  /// No description provided for @limited_memory_refunded.
  ///
  /// In zh_Hant, this message translates to:
  /// **'上次生成未成功，已完成退款處理。'**
  String get limited_memory_refunded;

  /// No description provided for @limited_memory_generate_again.
  ///
  /// In zh_Hant, this message translates to:
  /// **'再次生成限定回憶'**
  String get limited_memory_generate_again;

  /// No description provided for @limited_memory_generate.
  ///
  /// In zh_Hant, this message translates to:
  /// **'生成限定回憶'**
  String get limited_memory_generate;

  /// No description provided for @limited_memory_confirm_cost.
  ///
  /// In zh_Hant, this message translates to:
  /// **'本次消耗 {cost} 花花。每次生成的卡面可能不同，已收藏的卡片不會被覆蓋；失敗自動退款。確定生成？'**
  String limited_memory_confirm_cost(int cost);

  /// No description provided for @limited_memory_confirm_generate.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確認生成'**
  String get limited_memory_confirm_generate;

  /// No description provided for @limited_memory_pending_short.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已有一張回憶正在處理中，請稍後查詢。'**
  String get limited_memory_pending_short;

  /// No description provided for @limited_memory_weaving.
  ///
  /// In zh_Hant, this message translates to:
  /// **'正在編織專屬回憶…'**
  String get limited_memory_weaving;

  /// No description provided for @limited_memory_count.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已收藏 {count} 張專屬限定回憶'**
  String limited_memory_count(int count);

  /// No description provided for @limited_memory_latest.
  ///
  /// In zh_Hant, this message translates to:
  /// **'查看最近一張回憶'**
  String get limited_memory_latest;

  /// No description provided for @limited_memory_all_collection.
  ///
  /// In zh_Hant, this message translates to:
  /// **'查看所有拾光收藏'**
  String get limited_memory_all_collection;

  /// No description provided for @limited_memory_pending.
  ///
  /// In zh_Hant, this message translates to:
  /// **'帳號已有一張回憶正在處理中，請稍後重新查詢。請勿重複付款。'**
  String get limited_memory_pending;

  /// No description provided for @limited_memory_refresh.
  ///
  /// In zh_Hant, this message translates to:
  /// **'重新查詢狀態'**
  String get limited_memory_refresh;

  /// No description provided for @limited_memory_reference.
  ///
  /// In zh_Hant, this message translates to:
  /// **'選擇角色參考圖片'**
  String get limited_memory_reference;

  /// No description provided for @limited_memory_no_image.
  ///
  /// In zh_Hant, this message translates to:
  /// **'這位角色目前沒有可使用的圖片。'**
  String get limited_memory_no_image;

  /// No description provided for @limited_memory_cost.
  ///
  /// In zh_Hant, this message translates to:
  /// **'每次生成：{cost} 花花'**
  String limited_memory_cost(int cost);

  /// No description provided for @limited_memory_generate_again_cost.
  ///
  /// In zh_Hant, this message translates to:
  /// **'再次生成・{cost} 花花'**
  String limited_memory_generate_again_cost(int cost);

  /// No description provided for @limited_memory_generate_cost.
  ///
  /// In zh_Hant, this message translates to:
  /// **'生成限定回憶・{cost} 花花'**
  String limited_memory_generate_cost(int cost);

  /// No description provided for @limited_memory_regenerate_note.
  ///
  /// In zh_Hant, this message translates to:
  /// **'活動期間可再次生成，也可於拾光收藏刪除不想保留的卡片。'**
  String get limited_memory_regenerate_note;

  /// No description provided for @limited_memory_unavailable.
  ///
  /// In zh_Hant, this message translates to:
  /// **'活動或篇章目前未開放生成，既有收藏仍可查看。'**
  String get limited_memory_unavailable;

  /// No description provided for @limited_memory_image_retry.
  ///
  /// In zh_Hant, this message translates to:
  /// **'圖片暫時無法載入，請至收藏重試'**
  String get limited_memory_image_retry;

  /// No description provided for @limited_memory_saved.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已永久收藏至拾光檔案'**
  String get limited_memory_saved;

  /// No description provided for @limited_memory_view_collection.
  ///
  /// In zh_Hant, this message translates to:
  /// **'查看收藏'**
  String get limited_memory_view_collection;

  /// No description provided for @limited_memory_delete_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除限定回憶？'**
  String get limited_memory_delete_title;

  /// No description provided for @limited_memory_delete_notice.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除後將無法復原，已消耗的花花不會退還。活動期間仍可重新付費生成，其他收藏不受影響。'**
  String get limited_memory_delete_notice;

  /// No description provided for @limited_memory_delete.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除限定回憶'**
  String get limited_memory_delete;

  /// No description provided for @role_agreement_call_loading.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色來電・載入中…'**
  String get role_agreement_call_loading;

  /// No description provided for @role_agreement_call_decline.
  ///
  /// In zh_Hant, this message translates to:
  /// **'拒接'**
  String get role_agreement_call_decline;

  /// No description provided for @role_agreement_call_answer.
  ///
  /// In zh_Hant, this message translates to:
  /// **'接聽'**
  String get role_agreement_call_answer;

  /// No description provided for @role_agreement_call_connecting.
  ///
  /// In zh_Hant, this message translates to:
  /// **'正在連線中…'**
  String get role_agreement_call_connecting;

  /// No description provided for @role_agreement_call_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'拾光約定・角色主動來電'**
  String get role_agreement_call_title;

  /// No description provided for @role_agreement_call_ringing.
  ///
  /// In zh_Hant, this message translates to:
  /// **'正在撥打電話給你…'**
  String get role_agreement_call_ringing;

  /// No description provided for @role_agreement_call_cost.
  ///
  /// In zh_Hant, this message translates to:
  /// **'接通後將扣除20朵花花'**
  String get role_agreement_call_cost;

  /// No description provided for @role_agreement_call_decline_error.
  ///
  /// In zh_Hant, this message translates to:
  /// **'拒接失敗：{error}'**
  String role_agreement_call_decline_error(String error);

  /// No description provided for @role_agreement_call_answer_error.
  ///
  /// In zh_Hant, this message translates to:
  /// **'接聽失敗：{error}'**
  String role_agreement_call_answer_error(String error);

  /// No description provided for @role_agreement_call_open_error.
  ///
  /// In zh_Hant, this message translates to:
  /// **'無法開啟約定來電：{error}'**
  String role_agreement_call_open_error(String error);

  /// No description provided for @role_agreement_call_missing.
  ///
  /// In zh_Hant, this message translates to:
  /// **'找不到這通約定來電，請重新建立約定。'**
  String get role_agreement_call_missing;

  /// No description provided for @role_agreement_call_unavailable.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前無法接聽，請稍後再試。'**
  String get role_agreement_call_unavailable;

  /// No description provided for @role_agreement_call_already_answered.
  ///
  /// In zh_Hant, this message translates to:
  /// **'這通電話已被接聽。'**
  String get role_agreement_call_already_answered;

  /// No description provided for @role_agreement_call_closed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'來電頁面已關閉'**
  String get role_agreement_call_closed;

  /// No description provided for @role_agreement_missing.
  ///
  /// In zh_Hant, this message translates to:
  /// **'找不到這筆角色約定'**
  String get role_agreement_missing;

  /// No description provided for @role_agreement_call_ended_or_early.
  ///
  /// In zh_Hant, this message translates to:
  /// **'這通約定來電已結束或尚未到時間'**
  String get role_agreement_call_ended_or_early;

  /// No description provided for @role_agreement_call_character_missing.
  ///
  /// In zh_Hant, this message translates to:
  /// **'無法找到來電角色'**
  String get role_agreement_call_character_missing;

  /// No description provided for @role_agreement_modify_confirm.
  ///
  /// In zh_Hant, this message translates to:
  /// **'修改拾光約定？'**
  String get role_agreement_modify_confirm;

  /// No description provided for @role_agreement_original_time.
  ///
  /// In zh_Hant, this message translates to:
  /// **'原訂：{time}'**
  String role_agreement_original_time(String time);

  /// No description provided for @role_agreement_new_time.
  ///
  /// In zh_Hant, this message translates to:
  /// **'改為：{time}'**
  String role_agreement_new_time(String time);

  /// No description provided for @role_agreement_keep_call.
  ///
  /// In zh_Hant, this message translates to:
  /// **'保留原本的角色來電方式'**
  String get role_agreement_keep_call;

  /// No description provided for @role_agreement_keep_notification.
  ///
  /// In zh_Hant, this message translates to:
  /// **'保留原本的免費訊息提醒'**
  String get role_agreement_keep_notification;

  /// No description provided for @role_agreement_modify_note.
  ///
  /// In zh_Hant, this message translates to:
  /// **'按下確認前，不會變更原本的約定，也不會新增第二通來電。'**
  String get role_agreement_modify_note;

  /// No description provided for @role_agreement_keep_original.
  ///
  /// In zh_Hant, this message translates to:
  /// **'保留原約定'**
  String get role_agreement_keep_original;

  /// No description provided for @role_agreement_future_time.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請選擇未來的約定時間'**
  String get role_agreement_future_time;

  /// No description provided for @role_agreement_modify_error.
  ///
  /// In zh_Hant, this message translates to:
  /// **'修改失敗，原約定維持不變：{error}'**
  String role_agreement_modify_error(String error);

  /// No description provided for @role_agreement_updating.
  ///
  /// In zh_Hant, this message translates to:
  /// **'更新中…'**
  String get role_agreement_updating;

  /// No description provided for @role_agreement_create.
  ///
  /// In zh_Hant, this message translates to:
  /// **'建立拾光約定？'**
  String get role_agreement_create;

  /// No description provided for @role_agreement_confirm_datetime.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請確認日期和時間'**
  String get role_agreement_confirm_datetime;

  /// No description provided for @role_agreement_free_notification.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色訊息提醒（免費）'**
  String get role_agreement_free_notification;

  /// No description provided for @role_agreement_paid_call.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色主動來電（接聽 20 花花）'**
  String get role_agreement_paid_call;

  /// No description provided for @role_agreement_schedule_note.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確認後將安排通知；主動來電只有玩家確認接聽後才扣除 20 花花。'**
  String get role_agreement_schedule_note;

  /// No description provided for @role_agreement_save_error.
  ///
  /// In zh_Hant, this message translates to:
  /// **'約定儲存失敗：{error}'**
  String role_agreement_save_error(String error);

  /// No description provided for @role_agreement_confirm.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確認約定'**
  String get role_agreement_confirm;

  /// No description provided for @role_agreement_modified.
  ///
  /// In zh_Hant, this message translates to:
  /// **'約定時間已修改，原時段不會再通知。'**
  String get role_agreement_modified;

  /// No description provided for @role_agreement_created.
  ///
  /// In zh_Hant, this message translates to:
  /// **'約定已建立！可至角色備忘錄的「角色約定」查看。'**
  String get role_agreement_created;

  /// No description provided for @role_agreement_dnd_on.
  ///
  /// In zh_Hant, this message translates to:
  /// **'約定勿擾已開啟（23:00–08:00）'**
  String get role_agreement_dnd_on;

  /// No description provided for @role_agreement_dnd_settings.
  ///
  /// In zh_Hant, this message translates to:
  /// **'約定勿擾設定'**
  String get role_agreement_dnd_settings;

  /// No description provided for @role_agreement_dnd_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色約定勿擾'**
  String get role_agreement_dnd_title;

  /// No description provided for @role_agreement_dnd_disable_note.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前已啟用 23:00–08:00 勿擾。此時段到期的約定不會發送提醒或來電；不會延後補打。要關閉嗎？'**
  String get role_agreement_dnd_disable_note;

  /// No description provided for @role_agreement_dnd_enable_note.
  ///
  /// In zh_Hant, this message translates to:
  /// **'是否啟用 23:00–08:00 勿擾？此時段到期的約定會標示「勿擾時段未發送」，不會補打電話。'**
  String get role_agreement_dnd_enable_note;

  /// No description provided for @role_agreement_dnd_disable.
  ///
  /// In zh_Hant, this message translates to:
  /// **'關閉勿擾'**
  String get role_agreement_dnd_disable;

  /// No description provided for @role_agreement_dnd_enable.
  ///
  /// In zh_Hant, this message translates to:
  /// **'啟用勿擾'**
  String get role_agreement_dnd_enable;

  /// No description provided for @role_agreement_dnd_error.
  ///
  /// In zh_Hant, this message translates to:
  /// **'設定勿擾失敗：{error}'**
  String role_agreement_dnd_error(String error);

  /// No description provided for @role_agreement_cancel_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'取消角色約定？'**
  String get role_agreement_cancel_title;

  /// No description provided for @role_agreement_cancel_note.
  ///
  /// In zh_Hant, this message translates to:
  /// **'取消後，這項約定將不再執行。'**
  String get role_agreement_cancel_note;

  /// No description provided for @role_agreement_confirm_cancel.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確認取消'**
  String get role_agreement_confirm_cancel;

  /// No description provided for @role_agreement_cancelled.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已取消角色約定'**
  String get role_agreement_cancelled;

  /// No description provided for @role_agreement_cannot_edit.
  ///
  /// In zh_Hant, this message translates to:
  /// **'此約定已開始執行或不允許修改'**
  String get role_agreement_cannot_edit;

  /// No description provided for @role_agreement_chat_missing.
  ///
  /// In zh_Hant, this message translates to:
  /// **'找不到約定聊天室資訊'**
  String get role_agreement_chat_missing;

  /// No description provided for @role_agreement_edit.
  ///
  /// In zh_Hant, this message translates to:
  /// **'修改角色約定'**
  String get role_agreement_edit;

  /// No description provided for @role_agreement_edit_datetime.
  ///
  /// In zh_Hant, this message translates to:
  /// **'點選修改日期與時間'**
  String get role_agreement_edit_datetime;

  /// No description provided for @role_agreement_keep_time.
  ///
  /// In zh_Hant, this message translates to:
  /// **'保留原時間'**
  String get role_agreement_keep_time;

  /// No description provided for @role_agreement_time_updated.
  ///
  /// In zh_Hant, this message translates to:
  /// **'約定時間已更新'**
  String get role_agreement_time_updated;

  /// No description provided for @role_agreement_delete_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'刪除角色約定？'**
  String get role_agreement_delete_title;

  /// No description provided for @role_agreement_delete_note.
  ///
  /// In zh_Hant, this message translates to:
  /// **'尚未送出的提醒會同步取消，刪除後將無法復原。'**
  String get role_agreement_delete_note;

  /// No description provided for @role_agreement_deleted.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色約定已刪除'**
  String get role_agreement_deleted;

  /// No description provided for @role_agreement_sign_in.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請先登入後查看角色約定'**
  String get role_agreement_sign_in;

  /// No description provided for @role_agreement_load_error.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色約定載入失敗：{error}'**
  String role_agreement_load_error(String error);

  /// No description provided for @role_agreement_empty.
  ///
  /// In zh_Hant, this message translates to:
  /// **'還沒有角色約定'**
  String get role_agreement_empty;

  /// No description provided for @role_agreement_empty_note.
  ///
  /// In zh_Hant, this message translates to:
  /// **'在角色的閒聊模式中，約好提醒時間並完成確認後，約定就會顯示在這裡。'**
  String get role_agreement_empty_note;

  /// No description provided for @role_agreement_incoming.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色主動來電'**
  String get role_agreement_incoming;

  /// No description provided for @role_agreement_reminder.
  ///
  /// In zh_Hant, this message translates to:
  /// **'訊息提醒'**
  String get role_agreement_reminder;

  /// No description provided for @role_agreement_no_content.
  ///
  /// In zh_Hant, this message translates to:
  /// **'未填寫約定內容'**
  String get role_agreement_no_content;

  /// No description provided for @role_agreement_charge_note.
  ///
  /// In zh_Hant, this message translates to:
  /// **'接聽前確認扣除 20 花花；未接聽不扣費'**
  String get role_agreement_charge_note;

  /// No description provided for @role_agreement_time_pending.
  ///
  /// In zh_Hant, this message translates to:
  /// **'時間待確認'**
  String get role_agreement_time_pending;

  /// No description provided for @role_agreement_status_scheduled.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已約定'**
  String get role_agreement_status_scheduled;

  /// No description provided for @role_agreement_status_pending.
  ///
  /// In zh_Hant, this message translates to:
  /// **'待啟用提醒'**
  String get role_agreement_status_pending;

  /// No description provided for @role_agreement_status_missed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'未接聽'**
  String get role_agreement_status_missed;

  /// No description provided for @role_agreement_status_ringing.
  ///
  /// In zh_Hant, this message translates to:
  /// **'等待接聽'**
  String get role_agreement_status_ringing;

  /// No description provided for @role_agreement_status_accepted.
  ///
  /// In zh_Hant, this message translates to:
  /// **'通話中'**
  String get role_agreement_status_accepted;

  /// No description provided for @role_agreement_status_refunded.
  ///
  /// In zh_Hant, this message translates to:
  /// **'連線失敗（已退花）'**
  String get role_agreement_status_refunded;

  /// No description provided for @role_agreement_status_delivery_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'通知發送失敗'**
  String get role_agreement_status_delivery_failed;

  /// No description provided for @role_agreement_status_dnd.
  ///
  /// In zh_Hant, this message translates to:
  /// **'勿擾時段未發送'**
  String get role_agreement_status_dnd;

  /// No description provided for @role_agreement_status_unknown.
  ///
  /// In zh_Hant, this message translates to:
  /// **'狀態：{status}'**
  String role_agreement_status_unknown(String status);

  /// No description provided for @role_agreement_status_completed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已完成'**
  String get role_agreement_status_completed;

  /// No description provided for @role_agreement_status_cancelled.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已取消'**
  String get role_agreement_status_cancelled;

  /// No description provided for @ui_sign_in_again.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請重新登入後再試。'**
  String get ui_sign_in_again;

  /// No description provided for @world_regenerate_insufficient.
  ///
  /// In zh_Hant, this message translates to:
  /// **'花花不足，重新生成需要 {price} 朵'**
  String world_regenerate_insufficient(int price);

  /// No description provided for @world_regenerate_paid_confirm.
  ///
  /// In zh_Hant, this message translates to:
  /// **'今日 3 次免費額度已用完，依原回覆模式收取 {price} 朵花花。是否繼續？'**
  String world_regenerate_paid_confirm(int price);

  /// No description provided for @world_mode_cost_success.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{price} 朵花花／成功回覆'**
  String world_mode_cost_success(int price);

  /// No description provided for @world_photo_unavailable.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前世界觀 AI 尚未串接照片上傳與辨識。照片不會傳送，也不會扣花花；待世界觀媒體 API 完成後才能正式送出。'**
  String get world_photo_unavailable;

  /// No description provided for @world_character_state.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{name} · 角色狀態'**
  String world_character_state(String name);

  /// No description provided for @world_delete_segment_confirm.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確定只刪除「{speaker}」的這一段嗎？其他角色與旁白會保留。刪除後無法復原。'**
  String world_delete_segment_confirm(String speaker);

  /// No description provided for @world_delete_selected_confirm.
  ///
  /// In zh_Hant, this message translates to:
  /// **'確定刪除選取的 {count} 段對話？其他未選取的角色與旁白會保留。刪除後無法還原。'**
  String world_delete_selected_confirm(int count);

  /// No description provided for @world_screenshot_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'與{name}的專屬時光'**
  String world_screenshot_title(String name);

  /// No description provided for @world_selected_count.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已選 {count} 段（可繼續點選）'**
  String world_selected_count(int count);

  /// No description provided for @world_regenerate_tooltip.
  ///
  /// In zh_Hant, this message translates to:
  /// **'重新生成（每日前 3 次免費，之後依模式扣花花）'**
  String get world_regenerate_tooltip;

  /// No description provided for @world_continue_tooltip.
  ///
  /// In zh_Hant, this message translates to:
  /// **'繼續回覆（依目前模式扣花花）'**
  String get world_continue_tooltip;

  /// No description provided for @world_retry_after_back.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{error}\n可返回後重試'**
  String world_retry_after_back(String error);

  /// No description provided for @world_brand_footer.
  ///
  /// In zh_Hant, this message translates to:
  /// **'戀戀拾光 · 開放世界'**
  String get world_brand_footer;

  /// No description provided for @activity_daily_checkin.
  ///
  /// In zh_Hant, this message translates to:
  /// **'每日活動簽到'**
  String get activity_daily_checkin;

  /// No description provided for @activity_daily_note.
  ///
  /// In zh_Hant, this message translates to:
  /// **'每天簽到領取活動專屬獎勵（台灣時間 00:00 重置）'**
  String get activity_daily_note;

  /// No description provided for @activity_checkin_success.
  ///
  /// In zh_Hant, this message translates to:
  /// **'簽到成功，獲得 {amount} {reward}！'**
  String activity_checkin_success(int amount, String reward);

  /// No description provided for @activity_checkin_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'簽到失敗，請稍後再試'**
  String get activity_checkin_failed;

  /// No description provided for @activity_checkin_closed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'活動簽到目前未開放'**
  String get activity_checkin_closed;

  /// No description provided for @activity_checkin_login.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請先登入才能領取活動簽到獎勵'**
  String get activity_checkin_login;

  /// No description provided for @activity_checkin_load_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'簽到紀錄讀取失敗'**
  String get activity_checkin_load_failed;

  /// No description provided for @activity_today_reward.
  ///
  /// In zh_Hant, this message translates to:
  /// **'今日獎勵：{reward}'**
  String activity_today_reward(String reward);

  /// No description provided for @activity_checkin_days.
  ///
  /// In zh_Hant, this message translates to:
  /// **'本活動累計簽到 {days} 天'**
  String activity_checkin_days(int days);

  /// No description provided for @activity_checkin_claim.
  ///
  /// In zh_Hant, this message translates to:
  /// **'領取今日簽到獎勵'**
  String get activity_checkin_claim;

  /// No description provided for @creator_monthly_combined_note.
  ///
  /// In zh_Hant, this message translates to:
  /// **'公開角色與公開世界合計完成 3 個，即可領取 300 朵花花。'**
  String get creator_monthly_combined_note;

  /// No description provided for @creator_monthly_breakdown.
  ///
  /// In zh_Hant, this message translates to:
  /// **'公開角色 {characters} 個・公開世界 {worlds} 個'**
  String creator_monthly_breakdown(int characters, int worlds);

  /// No description provided for @creator_monthly_progress.
  ///
  /// In zh_Hant, this message translates to:
  /// **'本月公開作品進度：{count} / 3'**
  String creator_monthly_progress(int count);

  /// No description provided for @creator_monthly_claim.
  ///
  /// In zh_Hant, this message translates to:
  /// **'領取 300 朵花花'**
  String get creator_monthly_claim;

  /// No description provided for @creator_monthly_count_rule.
  ///
  /// In zh_Hant, this message translates to:
  /// **'計算方式：公開角色與公開世界合併計算；同一作品只計一次，私人或未公開作品不計入。'**
  String get creator_monthly_count_rule;

  /// No description provided for @creator_monthly_verify_note.
  ///
  /// In zh_Hant, this message translates to:
  /// **'達成 3 個公開作品後可領取 300 朵花花；獎勵領取狀態仍由伺服器驗證。'**
  String get creator_monthly_verify_note;

  /// No description provided for @role_agreement_tab_memo.
  ///
  /// In zh_Hant, this message translates to:
  /// **'我的備忘'**
  String get role_agreement_tab_memo;

  /// No description provided for @role_agreement_tab_appointments.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色約定'**
  String get role_agreement_tab_appointments;

  /// No description provided for @role_agreement_notice_call.
  ///
  /// In zh_Hant, this message translates to:
  /// **'拾光約定・角色來電'**
  String get role_agreement_notice_call;

  /// No description provided for @role_agreement_notice_reminder.
  ///
  /// In zh_Hant, this message translates to:
  /// **'拾光約定提醒'**
  String get role_agreement_notice_reminder;

  /// No description provided for @role_agreement_notice_due.
  ///
  /// In zh_Hant, this message translates to:
  /// **'約定時間到了'**
  String get role_agreement_notice_due;

  /// No description provided for @role_agreement_notice_view_call.
  ///
  /// In zh_Hant, this message translates to:
  /// **'查看來電'**
  String get role_agreement_notice_view_call;

  /// No description provided for @role_agreement_notice_view_reminder.
  ///
  /// In zh_Hant, this message translates to:
  /// **'查看提醒'**
  String get role_agreement_notice_view_reminder;

  /// No description provided for @creator_monthly_remaining.
  ///
  /// In zh_Hant, this message translates to:
  /// **'尚差 {count} 個公開作品'**
  String creator_monthly_remaining(int count);

  /// No description provided for @limited_memory_character_partial_failure.
  ///
  /// In zh_Hant, this message translates to:
  /// **'部分角色讀取失敗，可下拉重新整理。'**
  String get limited_memory_character_partial_failure;

  /// No description provided for @limited_memory_character_prompt.
  ///
  /// In zh_Hant, this message translates to:
  /// **'選擇曾經聊過的角色，留下本次活動的專屬回憶。'**
  String get limited_memory_character_prompt;

  /// No description provided for @limited_memory_character_searching.
  ///
  /// In zh_Hant, this message translates to:
  /// **'正在尋找聊過的角色… {checked} / {total}'**
  String limited_memory_character_searching(int checked, int total);

  /// No description provided for @limited_memory_character_public_chatted.
  ///
  /// In zh_Hant, this message translates to:
  /// **'聊過的公開角色'**
  String get limited_memory_character_public_chatted;

  /// No description provided for @limited_memory_character_chat_first.
  ///
  /// In zh_Hant, this message translates to:
  /// **'先與喜歡的角色聊聊天，再來生成限定回憶吧。'**
  String get limited_memory_character_chat_first;

  /// No description provided for @limited_memory_character_chatted.
  ///
  /// In zh_Hant, this message translates to:
  /// **'聊過的角色'**
  String get limited_memory_character_chatted;

  /// No description provided for @social_promotion_invite_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'恭喜您成功公開作品！'**
  String get social_promotion_invite_title;

  /// No description provided for @social_promotion_invite_body.
  ///
  /// In zh_Hant, this message translates to:
  /// **'想讓更多玩家認識您的創作嗎？戀戀拾光官方很樂意免費協助您宣傳！'**
  String get social_promotion_invite_body;

  /// No description provided for @social_promotion_invite_later.
  ///
  /// In zh_Hant, this message translates to:
  /// **'下次再說'**
  String get social_promotion_invite_later;

  /// No description provided for @social_promotion_invite_accept.
  ///
  /// In zh_Hant, this message translates to:
  /// **'我想讓官方幫忙宣傳！'**
  String get social_promotion_invite_accept;

  /// No description provided for @social_promotion_unsupported_format.
  ///
  /// In zh_Hant, this message translates to:
  /// **'不支援此格式，請選擇 JPG、PNG、WEBP、MP4 或 MOV。'**
  String get social_promotion_unsupported_format;

  /// No description provided for @social_promotion_media_limit.
  ///
  /// In zh_Hant, this message translates to:
  /// **'圖片最多 10 MB，影片最多 50 MB。'**
  String get social_promotion_media_limit;

  /// No description provided for @social_promotion_media_size_invalid.
  ///
  /// In zh_Hant, this message translates to:
  /// **'素材大小不符合限制。'**
  String get social_promotion_media_size_invalid;

  /// No description provided for @social_promotion_incomplete.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請完成文案、素材、創作者名稱與 ID，並勾選授權同意。'**
  String get social_promotion_incomplete;

  /// No description provided for @social_promotion_submitted.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已送出宣傳申請，謝謝您的創作！'**
  String get social_promotion_submitted;

  /// No description provided for @social_promotion_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'官方宣傳計畫'**
  String get social_promotion_title;

  /// No description provided for @social_promotion_hero_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'讓更多人遇見您的作品'**
  String get social_promotion_hero_title;

  /// No description provided for @social_promotion_hero_subtitle.
  ///
  /// In zh_Hant, this message translates to:
  /// **'每一份創作，都值得被更多人看見。'**
  String get social_promotion_hero_subtitle;

  /// No description provided for @social_promotion_intro.
  ///
  /// In zh_Hant, this message translates to:
  /// **'感謝您在戀戀拾光創造了獨一無二的故事！如果您願意讓官方免費協助宣傳作品，歡迎填寫以下宣傳內文並上傳素材。文末將自動附上您的創作者名稱及 ID。'**
  String get social_promotion_intro;

  /// No description provided for @social_promotion_no_works.
  ///
  /// In zh_Hant, this message translates to:
  /// **'目前沒有可投稿的公開作品。請先公開角色或世界。'**
  String get social_promotion_no_works;

  /// No description provided for @social_promotion_work.
  ///
  /// In zh_Hant, this message translates to:
  /// **'宣傳作品'**
  String get social_promotion_work;

  /// No description provided for @social_promotion_world.
  ///
  /// In zh_Hant, this message translates to:
  /// **'世界'**
  String get social_promotion_world;

  /// No description provided for @social_promotion_published.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已完成宣傳'**
  String get social_promotion_published;

  /// No description provided for @social_promotion_pending.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已送出，等待官方處理'**
  String get social_promotion_pending;

  /// No description provided for @social_promotion_return_reason.
  ///
  /// In zh_Hant, this message translates to:
  /// **'退回原因：'**
  String get social_promotion_return_reason;

  /// No description provided for @social_promotion_incomplete_previous.
  ///
  /// In zh_Hant, this message translates to:
  /// **'上次投稿尚未完成，請重新選擇素材並送出。'**
  String get social_promotion_incomplete_previous;

  /// No description provided for @social_promotion_caption.
  ///
  /// In zh_Hant, this message translates to:
  /// **'宣傳內文'**
  String get social_promotion_caption;

  /// No description provided for @social_promotion_caption_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'在這裡介紹您的角色或世界，讓更多玩家認識您的創作吧！'**
  String get social_promotion_caption_hint;

  /// No description provided for @social_promotion_not_set.
  ///
  /// In zh_Hant, this message translates to:
  /// **'未設定'**
  String get social_promotion_not_set;

  /// No description provided for @social_promotion_creator_id.
  ///
  /// In zh_Hant, this message translates to:
  /// **'創作者 ID'**
  String get social_promotion_creator_id;

  /// No description provided for @social_promotion_appended.
  ///
  /// In zh_Hant, this message translates to:
  /// **'將自動附於宣傳文末，無須重複輸入。'**
  String get social_promotion_appended;

  /// No description provided for @social_promotion_identity_required.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請先至個人主頁設定暱稱與 ID。'**
  String get social_promotion_identity_required;

  /// No description provided for @social_promotion_media.
  ///
  /// In zh_Hant, this message translates to:
  /// **'宣傳素材'**
  String get social_promotion_media;

  /// No description provided for @social_promotion_video.
  ///
  /// In zh_Hant, this message translates to:
  /// **'影片'**
  String get social_promotion_video;

  /// No description provided for @social_promotion_image.
  ///
  /// In zh_Hant, this message translates to:
  /// **'圖片'**
  String get social_promotion_image;

  /// No description provided for @social_promotion_preview.
  ///
  /// In zh_Hant, this message translates to:
  /// **'素材預覽'**
  String get social_promotion_preview;

  /// No description provided for @social_promotion_preview_unavailable.
  ///
  /// In zh_Hant, this message translates to:
  /// **'此裝置無法預覽這個檔案，但仍可上傳原始素材。'**
  String get social_promotion_preview_unavailable;

  /// No description provided for @social_promotion_preview_original.
  ///
  /// In zh_Hant, this message translates to:
  /// **'預覽原始素材'**
  String get social_promotion_preview_original;

  /// No description provided for @social_promotion_upload.
  ///
  /// In zh_Hant, this message translates to:
  /// **'上傳一張圖片或一部影片'**
  String get social_promotion_upload;

  /// No description provided for @social_promotion_replace.
  ///
  /// In zh_Hant, this message translates to:
  /// **'更換素材'**
  String get social_promotion_replace;

  /// No description provided for @social_promotion_format_limits.
  ///
  /// In zh_Hant, this message translates to:
  /// **'JPG / PNG / WEBP：10 MB｜MP4 / MOV：50 MB'**
  String get social_promotion_format_limits;

  /// No description provided for @social_promotion_media_use.
  ///
  /// In zh_Hant, this message translates to:
  /// **'宣傳素材處理說明'**
  String get social_promotion_media_use;

  /// No description provided for @social_promotion_images_use.
  ///
  /// In zh_Hant, this message translates to:
  /// **'圖片：官方將加上「戀戀拾光」、「新角色公開／新世界公開」及您的創作者名稱。'**
  String get social_promotion_images_use;

  /// No description provided for @social_promotion_videos_use.
  ///
  /// In zh_Hant, this message translates to:
  /// **'影片：保留您的原始創作，不進行額外修改。素材將用於官方 IG 與 Threads 宣傳。'**
  String get social_promotion_videos_use;

  /// No description provided for @social_promotion_consent.
  ///
  /// In zh_Hant, this message translates to:
  /// **'我確認擁有素材的使用權利，並同意戀戀拾光官方依上述方式使用本次提交的文案及素材進行社群宣傳。'**
  String get social_promotion_consent;

  /// No description provided for @social_promotion_sending.
  ///
  /// In zh_Hant, this message translates to:
  /// **'投稿處理中，請勿離開'**
  String get social_promotion_sending;

  /// No description provided for @social_promotion_submit.
  ///
  /// In zh_Hant, this message translates to:
  /// **'送出宣傳申請'**
  String get social_promotion_submit;

  /// No description provided for @social_promotion_footer.
  ///
  /// In zh_Hant, this message translates to:
  /// **'免費宣傳・自願參加・由官方審核後安排發布'**
  String get social_promotion_footer;

  /// No description provided for @social_promotion_studio_entry.
  ///
  /// In zh_Hant, this message translates to:
  /// **'申請官方免費宣傳'**
  String get social_promotion_studio_entry;

  /// No description provided for @social_promotion_load_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'讀取作品失敗：{error}'**
  String social_promotion_load_failed(String error);

  /// No description provided for @social_promotion_status_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'讀取投稿狀態失敗：{error}'**
  String social_promotion_status_failed(String error);

  /// No description provided for @social_promotion_select_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'無法選取素材：{error}'**
  String social_promotion_select_failed(String error);

  /// No description provided for @social_promotion_submit_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'投稿未完成：{error}'**
  String social_promotion_submit_failed(String error);

  /// No description provided for @social_promotion_file_type.
  ///
  /// In zh_Hant, this message translates to:
  /// **'圖片 / 影片'**
  String get social_promotion_file_type;

  /// No description provided for @world_secret_required_field.
  ///
  /// In zh_Hant, this message translates to:
  /// **'此欄位不可留白'**
  String get world_secret_required_field;

  /// No description provided for @world_secret_editor_explanation.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請撰寫秘密篇章正文。AI 優先比對玩家已發生的劇情；也可以選填「備援解鎖條件」，供正文判斷未通過時再審核。兩者都需要真實的劇情證據。'**
  String get world_secret_editor_explanation;

  /// No description provided for @world_secret_backup_condition.
  ///
  /// In zh_Hant, this message translates to:
  /// **'備援解鎖條件（選填）'**
  String get world_secret_backup_condition;

  /// No description provided for @world_secret_condition_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'只有實際劇情達成才會解鎖；不能只填數字或關鍵字。'**
  String get world_secret_condition_hint;

  /// No description provided for @world_secret_locked_toast.
  ///
  /// In zh_Hant, this message translates to:
  /// **'劇情還未解鎖喔~'**
  String get world_secret_locked_toast;

  /// No description provided for @world_secret_untitled.
  ///
  /// In zh_Hant, this message translates to:
  /// **'未命名篇章'**
  String get world_secret_untitled;

  /// No description provided for @world_secret_chapter_label.
  ///
  /// In zh_Hant, this message translates to:
  /// **'第{number}篇章　{title}'**
  String world_secret_chapter_label(String number, String title);

  /// No description provided for @world_secret_unlock_count.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已解鎖 {unlocked} / {total}'**
  String world_secret_unlock_count(int unlocked, int total);

  /// No description provided for @call_realtime_status.
  ///
  /// In zh_Hant, this message translates to:
  /// **'即時通話中'**
  String get call_realtime_status;

  /// No description provided for @call_realtime_speaking.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{name} 正在說話'**
  String call_realtime_speaking(String name);

  /// No description provided for @call_realtime_unavailable.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{name} 暫時無法接聽。'**
  String call_realtime_unavailable(String name);

  /// No description provided for @role_agreement_no_reschedule_target.
  ///
  /// In zh_Hant, this message translates to:
  /// **'沒有找到可修改的未來約定，請先建立約定。'**
  String get role_agreement_no_reschedule_target;

  /// No description provided for @role_agreement_multiple_reschedule_targets.
  ///
  /// In zh_Hant, this message translates to:
  /// **'找到多筆約定，請到拾光約定列表選擇要修改的那一筆。'**
  String get role_agreement_multiple_reschedule_targets;

  /// No description provided for @role_agreement_reschedule_time_unknown.
  ///
  /// In zh_Hant, this message translates to:
  /// **'新時間無法自動判定，請在接下來的視窗手動選擇日期與時間。'**
  String get role_agreement_reschedule_time_unknown;

  /// No description provided for @role_agreement_lookup_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'查詢約定失敗，請稍後再試。'**
  String get role_agreement_lookup_failed;

  /// No description provided for @mail_reward_limited_frame.
  ///
  /// In zh_Hant, this message translates to:
  /// **'限定頭像框'**
  String get mail_reward_limited_frame;

  /// No description provided for @mail_reward_limited_sticker.
  ///
  /// In zh_Hant, this message translates to:
  /// **'限定貼圖'**
  String get mail_reward_limited_sticker;

  /// No description provided for @character_public_intro_description.
  ///
  /// In zh_Hant, this message translates to:
  /// **'將顯示於前台角色介紹卡，請填寫提供給玩家閱讀的角色介紹。'**
  String get character_public_intro_description;

  /// No description provided for @character_public_intro_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'介紹角色背景、人物故事，以及想讓玩家了解的資訊……'**
  String get character_public_intro_hint;

  /// No description provided for @desktop_chat_select_room.
  ///
  /// In zh_Hant, this message translates to:
  /// **'選擇一個聊天室吧！'**
  String get desktop_chat_select_room;

  /// No description provided for @world_new_story_failed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'無法建立新故事，請重試'**
  String get world_new_story_failed;

  /// No description provided for @creator_support_case_load_error.
  ///
  /// In zh_Hant, this message translates to:
  /// **'創作者案件載入失敗：{error}'**
  String creator_support_case_load_error(String error);

  /// No description provided for @legal_web_document_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'網頁版將在新分頁開啟正式文件，方便完整閱讀。'**
  String get legal_web_document_hint;

  /// No description provided for @legal_web_open_document.
  ///
  /// In zh_Hant, this message translates to:
  /// **'開啟正式文件'**
  String get legal_web_open_document;

  /// No description provided for @sharedWorkUnavailable.
  ///
  /// In zh_Hant, this message translates to:
  /// **'作品目前無法開啟，可能已下架或網路異常。'**
  String get sharedWorkUnavailable;

  /// No description provided for @sharedWorkCopyLink.
  ///
  /// In zh_Hant, this message translates to:
  /// **'複製連結'**
  String get sharedWorkCopyLink;

  /// No description provided for @sharedWorkCopied.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已複製作品連結'**
  String get sharedWorkCopied;

  /// No description provided for @sharedWorkCopyFailed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'無法複製網址'**
  String get sharedWorkCopyFailed;

  /// No description provided for @sharedWorkSignIn.
  ///
  /// In zh_Hant, this message translates to:
  /// **'登入即可開啟故事！'**
  String get sharedWorkSignIn;

  /// No description provided for @sharedWorkEnterWorld.
  ///
  /// In zh_Hant, this message translates to:
  /// **'踏入世界'**
  String get sharedWorkEnterWorld;

  /// No description provided for @statusMasterLabelText.
  ///
  /// In zh_Hant, this message translates to:
  /// **'啟用狀態欄'**
  String get statusMasterLabelText;

  /// No description provided for @statusMasterDescriptionText.
  ///
  /// In zh_Hant, this message translates to:
  /// **'包含創作者自訂狀態欄；關閉仍會正常推進故事。'**
  String get statusMasterDescriptionText;

  /// No description provided for @worldModeSyncFailed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'模式已在本機保留，但跨裝置同步失敗，請連線後重新選擇一次。'**
  String get worldModeSyncFailed;

  /// No description provided for @worldReplyUnconfirmed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'尚未確認本輪回覆。'**
  String get worldReplyUnconfirmed;

  /// No description provided for @worldReplyRetrySame.
  ///
  /// In zh_Hant, this message translates to:
  /// **'尚未確認本輪新回覆，請重試同一筆請求以避免重複扣花。'**
  String get worldReplyRetrySame;

  /// No description provided for @worldRoomMismatch.
  ///
  /// In zh_Hant, this message translates to:
  /// **'房間資料不一致，為避免顯示其他劇情，已停止載入。請稍後再試。'**
  String get worldRoomMismatch;

  /// No description provided for @worldResetWait.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請先等目前的回覆完成，再重置記憶。'**
  String get worldResetWait;

  /// No description provided for @worldResetFailed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'重置記憶失敗，請稍後再試。'**
  String get worldResetFailed;

  /// No description provided for @worldStatusSaveFailed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'狀態欄設定失敗，請稍後再試。'**
  String get worldStatusSaveFailed;

  /// No description provided for @worldProfileSynced.
  ///
  /// In zh_Hant, this message translates to:
  /// **'世界觀拾光檔案已同步，下一輪 AI 對話將使用。'**
  String get worldProfileSynced;

  /// No description provided for @sharedWorkStoryBegins.
  ///
  /// In zh_Hant, this message translates to:
  /// **'屬於你的故事，從這裡開始。'**
  String get sharedWorkStoryBegins;

  /// No description provided for @sharedWorkOpenApp.
  ///
  /// In zh_Hant, this message translates to:
  /// **'開啟戀戀拾光 App'**
  String get sharedWorkOpenApp;

  /// No description provided for @sharedWorkAndroidHint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已安裝 App 將開啟作品介紹；尚未安裝請前往 Google Play。'**
  String get sharedWorkAndroidHint;

  /// No description provided for @sharedWorkGooglePlay.
  ///
  /// In zh_Hant, this message translates to:
  /// **'前往 Google Play'**
  String get sharedWorkGooglePlay;

  /// No description provided for @sharedWorkDownloadApp.
  ///
  /// In zh_Hant, this message translates to:
  /// **'下載戀戀拾光 App'**
  String get sharedWorkDownloadApp;

  /// No description provided for @sharedWorkReadFailed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'暫時無法讀取作品，請稍後再試。'**
  String get sharedWorkReadFailed;

  /// No description provided for @memoryRoomNotCreated.
  ///
  /// In zh_Hant, this message translates to:
  /// **'聊天室尚未建立，無法讀取記憶。'**
  String get memoryRoomNotCreated;

  /// No description provided for @memoryRoomOwnerMismatch.
  ///
  /// In zh_Hant, this message translates to:
  /// **'聊天室與目前玩家／角色不相符，無法讀取記憶。'**
  String get memoryRoomOwnerMismatch;

  /// No description provided for @memoryProfileSyncing.
  ///
  /// In zh_Hant, this message translates to:
  /// **'拾光檔案同步中，請返回聊天室後重新開啟。'**
  String get memoryProfileSyncing;

  /// No description provided for @memoryProfileNotBound.
  ///
  /// In zh_Hant, this message translates to:
  /// **'聊天室尚未綁定拾光檔案，無法確認記憶範圍。'**
  String get memoryProfileNotBound;

  /// No description provided for @memoryProfileUnverified.
  ///
  /// In zh_Hant, this message translates to:
  /// **'無法確認目前拾光檔案，請返回聊天室重新選擇。'**
  String get memoryProfileUnverified;

  /// No description provided for @worldFeaturePreviewNotice.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{feature} 的正式資料與後端尚未串接，目前是聊天室介面預覽。'**
  String worldFeaturePreviewNotice(String feature);

  /// No description provided for @worldSceneSendDraftFirst.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請先送出目前輸入框內容，再開始劇場。'**
  String get worldSceneSendDraftFirst;

  /// No description provided for @worldDialogueSegmentsDeleted.
  ///
  /// In zh_Hant, this message translates to:
  /// **'已刪除 {count} 段對話。'**
  String worldDialogueSegmentsDeleted(int count);

  /// No description provided for @worldScreenshotContinued.
  ///
  /// In zh_Hant, this message translates to:
  /// **'{name}（續）'**
  String worldScreenshotContinued(String name);

  /// No description provided for @worldScreenshotNoDialogue.
  ///
  /// In zh_Hant, this message translates to:
  /// **'沒有可以輸出的對話。'**
  String get worldScreenshotNoDialogue;

  /// No description provided for @worldScreenshotTooLong.
  ///
  /// In zh_Hant, this message translates to:
  /// **'選取的對話太長，請減少勾選段數後再截圖。'**
  String get worldScreenshotTooLong;

  /// No description provided for @worldScreenshotEncodeFailed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'長截圖編碼失敗。'**
  String get worldScreenshotEncodeFailed;

  /// No description provided for @worldScreenshotShareFailed.
  ///
  /// In zh_Hant, this message translates to:
  /// **'截圖分享失敗：{error}'**
  String worldScreenshotShareFailed(String error);

  /// No description provided for @creator_unique_players_v1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色遊玩人數（不重複）'**
  String get creator_unique_players_v1;

  /// No description provided for @creator_unique_players_scope_v1.
  ///
  /// In zh_Hant, this message translates to:
  /// **'僅統計功能啟用後成功遊玩的不同帳號，不含創作者本人；歷史資料尚未回填。'**
  String get creator_unique_players_scope_v1;

  /// No description provided for @creator_scene_background_label.
  ///
  /// In zh_Hant, this message translates to:
  /// **'劇情背景設定（選填）'**
  String get creator_scene_background_label;

  /// No description provided for @creator_scene_background_hint.
  ///
  /// In zh_Hant, this message translates to:
  /// **'填寫本劇場專屬的世界線、前情、事件、人物關係及伏筆。'**
  String get creator_scene_background_hint;

  /// No description provided for @creator_scene_background_note.
  ///
  /// In zh_Hant, this message translates to:
  /// **'此設定僅供創作者編輯及 AI 演繹，不直接顯示給玩家。故事可能自然揭露設定，請勿填入真實個資或機密。'**
  String get creator_scene_background_note;

  /// No description provided for @creator_scene_background_retry.
  ///
  /// In zh_Hant, this message translates to:
  /// **'背景讀取失敗，點此重試'**
  String get creator_scene_background_retry;

  /// No description provided for @creator_scene_background_too_long.
  ///
  /// In zh_Hant, this message translates to:
  /// **'劇情背景設定最多 6,000 字。'**
  String get creator_scene_background_too_long;

  /// No description provided for @shiguang_guide_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'小戀導航｜拾光指南'**
  String get shiguang_guide_title;

  /// No description provided for @shiguang_guide_view.
  ///
  /// In zh_Hant, this message translates to:
  /// **'查看教學'**
  String get shiguang_guide_view;

  /// No description provided for @shiguang_guide_skip.
  ///
  /// In zh_Hant, this message translates to:
  /// **'跳過'**
  String get shiguang_guide_skip;

  /// No description provided for @shiguang_guide_back.
  ///
  /// In zh_Hant, this message translates to:
  /// **'上一步'**
  String get shiguang_guide_back;

  /// No description provided for @shiguang_guide_next.
  ///
  /// In zh_Hant, this message translates to:
  /// **'下一步'**
  String get shiguang_guide_next;

  /// No description provided for @shiguang_guide_done.
  ///
  /// In zh_Hant, this message translates to:
  /// **'完成'**
  String get shiguang_guide_done;

  /// No description provided for @shiguang_guide_library_intro.
  ///
  /// In zh_Hant, this message translates to:
  /// **'想了解哪個功能？點選即可重新觀看，無須重置紀錄。'**
  String get shiguang_guide_library_intro;

  /// Number of steps in a guide
  ///
  /// In zh_Hant, this message translates to:
  /// **'{count} 個步驟'**
  String shiguang_guide_step_count(int count);

  /// No description provided for @shiguang_guide_notice_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'拾光指南正式登場！'**
  String get shiguang_guide_notice_title;

  /// No description provided for @shiguang_guide_notice_body.
  ///
  /// In zh_Hant, this message translates to:
  /// **'現在可以從設定隨時查看各項功能的使用教學囉！'**
  String get shiguang_guide_notice_body;

  /// No description provided for @shiguang_guide_notice_dismiss.
  ///
  /// In zh_Hant, this message translates to:
  /// **'我知道了'**
  String get shiguang_guide_notice_dismiss;

  /// No description provided for @shiguang_guide_notice_open.
  ///
  /// In zh_Hant, this message translates to:
  /// **'前往看看'**
  String get shiguang_guide_notice_open;

  /// No description provided for @shiguang_guide_topic_home.
  ///
  /// In zh_Hant, this message translates to:
  /// **'首頁與探索'**
  String get shiguang_guide_topic_home;

  /// No description provided for @shiguang_guide_topic_chat.
  ///
  /// In zh_Hant, this message translates to:
  /// **'一般聊天室'**
  String get shiguang_guide_topic_chat;

  /// No description provided for @shiguang_guide_topic_chatSettings.
  ///
  /// In zh_Hant, this message translates to:
  /// **'聊天設定與記憶'**
  String get shiguang_guide_topic_chatSettings;

  /// No description provided for @shiguang_guide_topic_world.
  ///
  /// In zh_Hant, this message translates to:
  /// **'開放世界'**
  String get shiguang_guide_topic_world;

  /// No description provided for @shiguang_guide_topic_agreement.
  ///
  /// In zh_Hant, this message translates to:
  /// **'拾光約定'**
  String get shiguang_guide_topic_agreement;

  /// No description provided for @shiguang_guide_topic_affection.
  ///
  /// In zh_Hant, this message translates to:
  /// **'好感度'**
  String get shiguang_guide_topic_affection;

  /// No description provided for @shiguang_guide_topic_moments.
  ///
  /// In zh_Hant, this message translates to:
  /// **'拾光牆'**
  String get shiguang_guide_topic_moments;

  /// No description provided for @shiguang_guide_topic_event.
  ///
  /// In zh_Hant, this message translates to:
  /// **'活動頁'**
  String get shiguang_guide_topic_event;

  /// No description provided for @shiguang_guide_topic_shop.
  ///
  /// In zh_Hant, this message translates to:
  /// **'活動商店'**
  String get shiguang_guide_topic_shop;

  /// No description provided for @shiguang_guide_topic_character.
  ///
  /// In zh_Hant, this message translates to:
  /// **'角色創作'**
  String get shiguang_guide_topic_character;

  /// No description provided for @shiguang_guide_topic_worldCreate.
  ///
  /// In zh_Hant, this message translates to:
  /// **'世界創作'**
  String get shiguang_guide_topic_worldCreate;

  /// No description provided for @shiguang_guide_topic_profile.
  ///
  /// In zh_Hant, this message translates to:
  /// **'個人主頁與收藏'**
  String get shiguang_guide_topic_profile;

  /// No description provided for @shiguang_guide_step_1_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'找到喜歡的角色'**
  String get shiguang_guide_step_1_title;

  /// No description provided for @shiguang_guide_step_1_body.
  ///
  /// In zh_Hant, this message translates to:
  /// **'在推薦與邂逅探索角色，也可以搜尋或收藏作品。開放世界則有獨立世界觀與多名人物。'**
  String get shiguang_guide_step_1_body;

  /// No description provided for @shiguang_guide_step_2_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'每日花花與通知'**
  String get shiguang_guide_step_2_title;

  /// No description provided for @shiguang_guide_step_2_body.
  ///
  /// In zh_Hant, this message translates to:
  /// **'記得查看每日任務、登入獎勵與信箱；活動入口及公告可能有期間限定消息。'**
  String get shiguang_guide_step_2_body;

  /// No description provided for @shiguang_guide_step_3_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'切換聊天模式'**
  String get shiguang_guide_step_3_title;

  /// No description provided for @shiguang_guide_step_3_body.
  ///
  /// In zh_Hant, this message translates to:
  /// **'點上方目前模式旁的箭頭，可以切換閒聊、劇情、沉浸、共鳴。每輪所需花花以模式選單顯示為準。'**
  String get shiguang_guide_step_3_body;

  /// No description provided for @shiguang_guide_step_4_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'重新生成與繼續'**
  String get shiguang_guide_step_4_title;

  /// No description provided for @shiguang_guide_step_4_body.
  ///
  /// In zh_Hant, this message translates to:
  /// **'輸入框附近的重新生成可改寫上一則 AI 回覆；繼續則讓故事接著演下去。操作前請留意花花與免費次數提示。'**
  String get shiguang_guide_step_4_body;

  /// No description provided for @shiguang_guide_step_5_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'管理對話'**
  String get shiguang_guide_step_5_title;

  /// No description provided for @shiguang_guide_step_5_body.
  ///
  /// In zh_Hant, this message translates to:
  /// **'長按訊息（網頁依畫面操作選單）可查看可用的編輯、刪除與分享等操作。刪除可能影響後續劇情，請先確認。'**
  String get shiguang_guide_step_5_body;

  /// No description provided for @shiguang_guide_step_6_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'更多聊天室功能'**
  String get shiguang_guide_step_6_title;

  /// No description provided for @shiguang_guide_step_6_body.
  ///
  /// In zh_Hant, this message translates to:
  /// **'右上方選單與輸入框工具箱內有對話紀錄、記憶、拾光檔案及狀態欄等功能。也可在設定的拾光指南重看教學。'**
  String get shiguang_guide_step_6_body;

  /// No description provided for @shiguang_guide_step_7_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'拾光檔案'**
  String get shiguang_guide_step_7_title;

  /// No description provided for @shiguang_guide_step_7_body.
  ///
  /// In zh_Hant, this message translates to:
  /// **'在聊天室工具箱選擇拾光檔案，提供角色可使用的稱呼、身分與設定。不同聊天室可有不同設定。'**
  String get shiguang_guide_step_7_body;

  /// No description provided for @shiguang_guide_step_8_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'狀態欄與記憶'**
  String get shiguang_guide_step_8_title;

  /// No description provided for @shiguang_guide_step_8_body.
  ///
  /// In zh_Hant, this message translates to:
  /// **'依需要開啟玩家狀態欄；創作者自訂狀態欄由作品決定。記憶及摘要可幫助延續故事，但生成內容仍可能有誤差。'**
  String get shiguang_guide_step_8_body;

  /// No description provided for @shiguang_guide_step_9_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'世界的四種模式'**
  String get shiguang_guide_step_9_title;

  /// No description provided for @shiguang_guide_step_9_body.
  ///
  /// In zh_Hant, this message translates to:
  /// **'點上方模式箭頭切換劇情、沉浸、共鳴、互動，消耗以選單顯示為準。'**
  String get shiguang_guide_step_9_body;

  /// No description provided for @shiguang_guide_step_10_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'與世界人物互動'**
  String get shiguang_guide_step_10_title;

  /// No description provided for @shiguang_guide_step_10_body.
  ///
  /// In zh_Hant, this message translates to:
  /// **'依世界設定與主角、NPC 互動，使用文字描述行動。可以明確說出對誰說話、去了哪裡，幫助故事延續。'**
  String get shiguang_guide_step_10_body;

  /// No description provided for @shiguang_guide_step_11_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'故事時間及狀態欄'**
  String get shiguang_guide_step_11_title;

  /// No description provided for @shiguang_guide_step_11_body.
  ///
  /// In zh_Hant, this message translates to:
  /// **'用明確的時間描述推進故事，例如「隔天早上」。創作者可設定狀態欄；若有時間或狀態異常，可回報完整上下文。'**
  String get shiguang_guide_step_11_body;

  /// No description provided for @shiguang_guide_step_12_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'世界記憶與對話'**
  String get shiguang_guide_step_12_title;

  /// No description provided for @shiguang_guide_step_12_body.
  ///
  /// In zh_Hant, this message translates to:
  /// **'右上角選單可查看劇情摘要、人物關係、記憶與對話紀錄；重新生成與繼續在輸入框附近。'**
  String get shiguang_guide_step_12_body;

  /// No description provided for @shiguang_guide_step_13_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'拾光約定'**
  String get shiguang_guide_step_13_title;

  /// No description provided for @shiguang_guide_step_13_body.
  ///
  /// In zh_Hant, this message translates to:
  /// **'支援的角色與模式中，可透過拾光約定安排角色來電或生活委託。依畫面提示確認時間與內容。'**
  String get shiguang_guide_step_13_body;

  /// No description provided for @shiguang_guide_step_14_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'來電與通知'**
  String get shiguang_guide_step_14_title;

  /// No description provided for @shiguang_guide_step_14_body.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請確認裝置的通知與通話權限。可用性依裝置、系統與角色設定而異；未接時請查看相關紀錄。'**
  String get shiguang_guide_step_14_body;

  /// No description provided for @shiguang_guide_step_15_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'好感度與專屬收藏'**
  String get shiguang_guide_step_15_title;

  /// No description provided for @shiguang_guide_step_15_body.
  ///
  /// In zh_Hant, this message translates to:
  /// **'聊天室頂部可查看好感度。隨互動及作品設定，有機會解鎖專屬圖片；可從角色相關選單查看已解鎖內容。'**
  String get shiguang_guide_step_15_body;

  /// No description provided for @shiguang_guide_step_16_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'拾光牆'**
  String get shiguang_guide_step_16_title;

  /// No description provided for @shiguang_guide_step_16_body.
  ///
  /// In zh_Hant, this message translates to:
  /// **'探索公開對話與角色動態，使用搜尋或依頁面提供的選項瀏覽、收藏與互動。'**
  String get shiguang_guide_step_16_body;

  /// No description provided for @shiguang_guide_step_17_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'分享前先確認'**
  String get shiguang_guide_step_17_title;

  /// No description provided for @shiguang_guide_step_17_body.
  ///
  /// In zh_Hant, this message translates to:
  /// **'分享對話前先確認選取內容與公開範圍，避免將個人資料或不希望公開的訊息一起分享。'**
  String get shiguang_guide_step_17_body;

  /// No description provided for @shiguang_guide_step_18_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'活動時間'**
  String get shiguang_guide_step_18_title;

  /// No description provided for @shiguang_guide_step_18_body.
  ///
  /// In zh_Hant, this message translates to:
  /// **'先查看活動期間與頁面說明。部分活動的任務截止和商品兌換截止不同，以該活動公告為準。'**
  String get shiguang_guide_step_18_body;

  /// No description provided for @shiguang_guide_step_19_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'簽到與任務'**
  String get shiguang_guide_step_19_title;

  /// No description provided for @shiguang_guide_step_19_body.
  ///
  /// In zh_Hant, this message translates to:
  /// **'若活動開放簽到或任務，完成指定條件後記得領取獎勵。每日重置與有效次數依活動規則。'**
  String get shiguang_guide_step_19_body;

  /// No description provided for @shiguang_guide_step_20_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'活動貨幣與商店'**
  String get shiguang_guide_step_20_title;

  /// No description provided for @shiguang_guide_step_20_body.
  ///
  /// In zh_Hant, this message translates to:
  /// **'活動貨幣與一般花花不同（依活動設定）。有商店時可從活動頁進入，查看兌換價格與限量條件。'**
  String get shiguang_guide_step_20_body;

  /// No description provided for @shiguang_guide_step_21_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'兌換限定商品'**
  String get shiguang_guide_step_21_title;

  /// No description provided for @shiguang_guide_step_21_body.
  ///
  /// In zh_Hant, this message translates to:
  /// **'先確認活動貨幣餘額、商品價格、兌換上限及截止時間，再確認兌換。不同商品的使用入口可能不同。'**
  String get shiguang_guide_step_21_body;

  /// No description provided for @shiguang_guide_step_22_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'建立人物設定'**
  String get shiguang_guide_step_22_title;

  /// No description provided for @shiguang_guide_step_22_body.
  ///
  /// In zh_Hant, this message translates to:
  /// **'先填寫角色基本資料、個性、背景、故事開場及第一句。清楚的設定能幫助角色維持一致。'**
  String get shiguang_guide_step_22_body;

  /// No description provided for @shiguang_guide_step_23_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'自訂回覆格式'**
  String get shiguang_guide_step_23_title;

  /// No description provided for @shiguang_guide_step_23_body.
  ///
  /// In zh_Hant, this message translates to:
  /// **'可在創作設定中描述固定狀態欄及顯示條件。多人心聲可一人一行，也可依作品指定特殊格式。'**
  String get shiguang_guide_step_23_body;

  /// No description provided for @shiguang_guide_step_24_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'測試再發布'**
  String get shiguang_guide_step_24_title;

  /// No description provided for @shiguang_guide_step_24_body.
  ///
  /// In zh_Hant, this message translates to:
  /// **'使用上方試玩檢查對話風格及設定，再依頁面選項儲存或發布。只發布有權使用的原創內容與素材。'**
  String get shiguang_guide_step_24_body;

  /// No description provided for @shiguang_guide_step_25_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'建立世界規則'**
  String get shiguang_guide_step_25_title;

  /// No description provided for @shiguang_guide_step_25_body.
  ///
  /// In zh_Hant, this message translates to:
  /// **'在基本設定中說明時空背景、世界觀規則與故事背景。玩家公開簡介與完整世界設定用途不同。'**
  String get shiguang_guide_step_25_body;

  /// No description provided for @shiguang_guide_step_26_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'人物與 NPC'**
  String get shiguang_guide_step_26_title;

  /// No description provided for @shiguang_guide_step_26_body.
  ///
  /// In zh_Hant, this message translates to:
  /// **'在人物分頁建立主角及 NPC，明確寫出姓名、性格與關係，避免人物設定混淆。'**
  String get shiguang_guide_step_26_body;

  /// No description provided for @shiguang_guide_step_27_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'故事、秘密與狀態欄'**
  String get shiguang_guide_step_27_title;

  /// No description provided for @shiguang_guide_step_27_body.
  ///
  /// In zh_Hant, this message translates to:
  /// **'設定故事開場、第一句、自訂狀態欄及秘密篇章。秘密內容依條件出現，不應放在公開簡介。發布前先確認內容與可見性。'**
  String get shiguang_guide_step_27_body;

  /// No description provided for @shiguang_guide_step_28_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'裝飾與收藏'**
  String get shiguang_guide_step_28_title;

  /// No description provided for @shiguang_guide_step_28_body.
  ///
  /// In zh_Hant, this message translates to:
  /// **'個人主頁與設定可管理個人資料、主題及已取得的裝飾；聊天室專屬背景及收藏品依各自入口操作。'**
  String get shiguang_guide_step_28_body;

  /// No description provided for @shiguang_guide_step_29_title.
  ///
  /// In zh_Hant, this message translates to:
  /// **'重新查看教學'**
  String get shiguang_guide_step_29_title;

  /// No description provided for @shiguang_guide_step_29_body.
  ///
  /// In zh_Hant, this message translates to:
  /// **'設定 → 小戀導航｜拾光指南，可以隨時重看各項教學，不會清除已完成的紀錄。'**
  String get shiguang_guide_step_29_body;

  /// No description provided for @shiguang_guide_choose_chat.
  ///
  /// In zh_Hant, this message translates to:
  /// **'先選擇一位角色並進入聊天室，小戀會接著引導你。'**
  String get shiguang_guide_choose_chat;

  /// No description provided for @shiguang_guide_choose_world.
  ///
  /// In zh_Hant, this message translates to:
  /// **'先選擇一個開放世界並進入故事，小戀會接著引導你。'**
  String get shiguang_guide_choose_world;

  /// No description provided for @shiguang_guide_choose_event.
  ///
  /// In zh_Hant, this message translates to:
  /// **'請從首頁進入目前開放的活動；若暫無活動，請等活動開始後再試。'**
  String get shiguang_guide_choose_event;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
        'ar',
        'en',
        'es',
        'fr',
        'hi',
        'id',
        'ja',
        'ko',
        'ms',
        'pt',
        'th',
        'vi',
        'zh'
      ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+script codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.scriptCode) {
          case 'Hans':
            return AppLocalizationsZhHans();
          case 'Hant':
            return AppLocalizationsZhHant();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'id':
      return AppLocalizationsId();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'ms':
      return AppLocalizationsMs();
    case 'pt':
      return AppLocalizationsPt();
    case 'th':
      return AppLocalizationsTh();
    case 'vi':
      return AppLocalizationsVi();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
