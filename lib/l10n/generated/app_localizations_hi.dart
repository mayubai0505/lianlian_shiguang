// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get settingsTitle => 'सेटिंग्स';

  @override
  String get changeTheme => 'थीम का रंग बदलें';

  @override
  String get feedback => 'प्रतिक्रिया और सुझाव';

  @override
  String get changeLanguage => 'भाषा बदलें';

  @override
  String get allFriendsTitle => 'सभी मित्र';

  @override
  String get noFriendsMessage => 'आपके पास अभी तक कोई मित्र नहीं है।';

  @override
  String get unknownCharacter => 'अज्ञात चरित्र';

  @override
  String errorLoadingFriends(String error) {
    return 'मित्र सूची लोड करते समय एक त्रुटि हुई: $error';
  }

  @override
  String get tagGentle => 'सौम्य';

  @override
  String get tagCheerful => 'खुशमिजाज';

  @override
  String get tagLively => 'जीवंत';

  @override
  String get tagMischievous => 'शरारती';

  @override
  String get tagRichYoungLady => 'अमीर युवा महिला';

  @override
  String get tagRichYoungMaster => 'अमीर युवा पुरुष';

  @override
  String get tagWealthyFamily => 'धनी परिवार';

  @override
  String get tagScheming => 'साजिश';

  @override
  String get tagPossessive => 'अधिकारवादी';

  @override
  String get tagParanoid => 'अति-संदेही';

  @override
  String get tagPersistent => 'हठी';

  @override
  String get tagUncle => 'चाचा';

  @override
  String get tagAuntie => 'चाची';

  @override
  String get tagSeniorSister => 'सीनियर बहन';

  @override
  String get tagJuniorBrother => 'जूनियर भाई';

  @override
  String get tagHandsome => 'सुंदर';

  @override
  String get tagStunning => 'आश्चर्यजनक रूप से सुंदर';

  @override
  String get tagContrast => 'विपरीत';

  @override
  String get tagFlirty => 'फ्लर्टी';

  @override
  String get tagAgeGap => 'उम्र का अंतर';

  @override
  String get userNotFoundError => 'उपयोगकर्ता नहीं मिला';

  @override
  String get imageDataMismatchError =>
      'छवि डेटा बेमेल है, कृपया छवि को फिर से चुनें।';

  @override
  String get createCharacterTitle => 'चरित्र बनाएं';

  @override
  String get charAlbumTitle => 'चरित्र एल्बम (पहली तस्वीर मुख्य अवतार है)';

  @override
  String get charNameLabel => 'चरित्र का नाम:';

  @override
  String get charDescSection => 'चरित्र का विवरण:';

  @override
  String get charAgeLabel => 'आयु:';

  @override
  String get charJobLabel => 'पेशा:';

  @override
  String get charBirthdayLabel => 'जन्मदिन:(MMDD)';

  @override
  String get charGenderLabel => 'लिंग ';

  @override
  String get genderNotSelected => 'चयनित नहीं';

  @override
  String get genderMale => 'पुरुष';

  @override
  String get genderFemale => 'महिला';

  @override
  String get genderOther => 'अन्य';

  @override
  String get charHeightLabel => 'ऊंचाई:(cm)';

  @override
  String get charAppearanceLabel => 'रूप का वर्णन:';

  @override
  String get charPersonalityTagsSection => 'व्यक्तित्व टैग';

  @override
  String get charOtherPersonalityTagsHint => 'अन्य व्यक्तित्व टैग...';

  @override
  String get otherSectionTitle => 'अन्य';

  @override
  String get charLikesLabel =>
      'पसंदीदा चीजें:(उदाहरण: स्ट्रॉबेरी केक, बिल्लियाँ, बारिश के दिन)';

  @override
  String get charDislikesLabel =>
      'नापसंद चीजें:(उदाहरण: करेला, शोरगुल वाली जगह)';

  @override
  String get charSecretsLabel =>
      'अज्ञात छोटे रहस्य: (उदाहरण: वास्तव में रास्ता भूलने वाला है)';

  @override
  String get charMannerismsSection => 'आचरण और व्यवहार';

  @override
  String get charToneLabel =>
      'बोलने का लहजा और शैली: (उदाहरण: अजनबियों के प्रति ठंडा)';

  @override
  String get charDialogueExampleLabel =>
      'संवाद का उदाहरण: (खिलाड़ी: आप बहुत अच्छे हैं! चरित्र: ...ओह।)';

  @override
  String get charBackgroundSection => 'चरित्र की पृष्ठभूमि:';

  @override
  String get charBackgroundHint =>
      'चरित्र की पृष्ठभूमि कहानी दर्ज करें (अधिकतम 2500 शब्द)';

  @override
  String get charStoryStartSection => 'कहानी की शुरुआत:';

  @override
  String get charStoryStartHint =>
      'चरित्र की कहानी दर्ज करें (अधिकतम 2500 शब्द)';

  @override
  String get charStorySummaryLabel =>
      'कहानी का सारांश (अधिकतम 50 शब्द, यह मुठभेड़ कार्ड पर प्रदर्शित होगा)';

  @override
  String get charExtraInfoSection => 'चरित्र की अतिरिक्त जानकारी:';

  @override
  String get charExtraInfoHint => 'अतिरिक्त सामग्री दर्ज करें...';

  @override
  String get charPublicToggleLabel =>
      'क्या इसे अन्य खिलाड़ियों के लिए खेलने के लिए सार्वजनिक करना है?';

  @override
  String get yes => 'हाँ';

  @override
  String get no => 'नहीं';

  @override
  String get createButton => 'बनाएं';

  @override
  String get saveButton => 'सहेजें';

  @override
  String get cancelButton => 'रद्द करें';

  @override
  String get exitCreationTitle =>
      'आप चरित्र निर्माण स्क्रीन से बाहर निकल रहे हैं';

  @override
  String get saveDraftPrompt =>
      'क्या इसे ड्राफ्ट के रूप में सहेजने की आवश्यकता है?';

  @override
  String get draftNeeded => 'हाँ';

  @override
  String get draftNotNeeded => 'नहीं';

  @override
  String get editExtraInfoTitle => 'अतिरिक्त सामग्री संपादित करें';

  @override
  String get nameAndAvatarError =>
      'कृपया चरित्र का नाम भरें और कम से कम एक अवतार अपलोड करें!';

  @override
  String get savingStatus => 'सहेजा जा रहा है...';

  @override
  String get uploadingImagesStatus => 'छवियां अपलोड की जा रही हैं...';

  @override
  String get maxImagesError => 'अधिकतम 10 तस्वीरें ही अपलोड की जा सकती हैं।';

  @override
  String get uploadingImagesStatusShort => 'छवियां प्रोसेस हो रही हैं...';

  @override
  String get savingCharacterData => 'चरित्र डेटा सहेजा जा रहा है...';

  @override
  String characterCreatedSuccess(String charName) {
    return 'चरित्र \"$charName\" बनाया गया!';
  }

  @override
  String get uploadImageTimeoutError =>
      'चरित्र निर्माण विफल: छवि अपलोड का समय समाप्त हो गया है, कृपया अपना इंटरनेट कनेक्शन जांचें।';

  @override
  String createCharacterGenericError(String error) {
    return 'चरित्र निर्माण विफल: $error';
  }

  @override
  String get settingsSectionAppearance => 'रूप और सामग्री';

  @override
  String get settingsSectionAccount => 'खाता और सामग्री प्रबंधन';

  @override
  String get settingsSectionAbout => 'हमारे बारे में';

  @override
  String get accountManagement => 'खाता प्रबंधन';

  @override
  String get userId => 'आईडी:';

  @override
  String get authMethodGoogle => 'Google';

  @override
  String get authMethodUnknown => 'अज्ञात';

  @override
  String get userIdCopied => 'उपयोगकर्ता आईडी क्लिपबोर्ड पर कॉपी हो गया है';

  @override
  String get characterManagement => 'चरित्र प्रबंधन';

  @override
  String get viewBlockedCharacters => 'ब्लॉक किए गए चरित्र देखें';

  @override
  String get privacyPolicy => 'गोपनीयता नीति';

  @override
  String get termsOfService => 'सेवा की शर्तें';

  @override
  String get logoutButton => 'लॉग आउट';

  @override
  String get logoutDialogTitle => 'क्या आप लॉग आउट करना चाहते हैं?(´;ω;`)';

  @override
  String get logoutDialogActionCancel => 'मैंने गलती से दबा दिया';

  @override
  String get logoutDialogActionConfirm => 'पुष्टि करें';

  @override
  String get logoutSuccessSnackbar =>
      'ठीक है! मैं आपके वापस आने का इंतज़ार करूँगा(´∀` )';

  @override
  String get deleteAccountButton => 'खाता हटाएँ';

  @override
  String get deleteAccountDialogTitle =>
      'क्या आप वाकई इस खाते को हटाना चाहते हैं?இдஇ';

  @override
  String get deleteAccountDialogContent =>
      'यह कार्रवाई पूर्ववत नहीं की जा सकती है, सभी डेटा स्थायी रूप से हटा दिए जाएंगे!';

  @override
  String get deleteAccountDialogActionCancel =>
      'नहीं, मैं इसे हटाना नहीं चाहता';

  @override
  String get deleteAccountDialogActionConfirm => 'पुष्टि करें';

  @override
  String get deleteAccountSuccessSnackbar =>
      'खाता सफलतापूर्वक हटा दिया गया है।';

  @override
  String get appDisclaimer =>
      'खेल के सभी पात्र और दृश्य काल्पनिक हैं, कृपया इन्हें वास्तविकता से न जोड़ें!';

  @override
  String appVersion(String version) {
    return 'ऐप संस्करण: $version';
  }

  @override
  String get dialogTitleHint => 'संकेत';

  @override
  String get completeProfilePrompt =>
      'कृपया अपनी जानकारी पूरी करने के लिए पहले अपनी प्रोफ़ाइल संपादित करें!';

  @override
  String get goToEdit => 'संपादन पर जाएं';

  @override
  String get later => 'बाद में';

  @override
  String chattingWith(String friendName) {
    return '$friendName के साथ चैट कर रहे हैं';
  }

  @override
  String chatContentWith(String friendName) {
    return '$friendName के साथ चैट की सामग्री';
  }

  @override
  String get chatInputHint => 'संदेश लिखें...';

  @override
  String get characterNotFoundError => 'चरित्र डेटा नहीं मिला';

  @override
  String errorLoadingCharacterDetails(String errorDetails) {
    return 'चरित्र विवरण लोड करने में विफल रहा: $errorDetails';
  }

  @override
  String get charInitialRelationshipLabel => 'प्रारंभिक संबंध';

  @override
  String get relationship_childhood_friend => 'बचपन के दोस्त';

  @override
  String get relationship_senior_junior => 'सीनियर/जूनियर स्कूली दोस्त';

  @override
  String get relationship_bickering_couple => 'झगड़ालू युगल';

  @override
  String get relationship_colleagues => 'सहकर्मी';

  @override
  String get relationship_other => 'अन्य (कृपया मैन्युअल रूप से दर्ज करें)';

  @override
  String get chatModeDaily => 'दैनिक मोड';

  @override
  String get chatModeStory => 'कहानी मोड';

  @override
  String get chatModeImmersive => 'इमर्सिव मोड';

  @override
  String get chatModeGemini => 'जीवन साथी';

  @override
  String get announcement_new => 'नई घोषणा';

  @override
  String get mail_notification =>
      'एक नया समय पत्र आया है! अभी चर्मपत्र स्क्रॉल देखें!';

  @override
  String get customer_service_reply => 'ग्राहक सेवा प्रतिक्रिया';

  @override
  String get system_announcement => 'सिस्टम घोषणा';

  @override
  String get empty_announcement => 'फिलहाल कोई घोषणा नहीं है';

  @override
  String get untitled => 'बिना शीर्षक';

  @override
  String get no_content => 'कोई सामग्री नहीं';

  @override
  String get privacy_policy_title => 'Lianlian Shiguang गोपनीयता नीति';

  @override
  String get privacy_policy_date => 'अंतिम अपडेट: 10 अप्रैल, 2026';

  @override
  String get privacy_policy_body =>
      '\"Lianlian Shiguang\" गोपनीयता नीति\nअंतिम अपडेट: 10 अप्रैल, 2026\n\n\"Lianlian Shiguang\" (इसके बाद \"सेवा\") में आपका स्वागत है। हम आपकी गोपनीयता को महत्व देते हैं।\n\n1. खाता जानकारी:\nतृतीय-पक्ष लॉगिन: Google, Facebook, Apple के माध्यम से UID, ईमेल और उपनाम। पासवर्ड Firebase द्वारा एन्क्रिप्ट किया गया है।\nबातचीत डेटा: AI पात्रों की याददाश्त के लिए हम आपके संवादों को सहेजते हैं।\nडिवाइस जानकारी: सिस्टम अनुकूलन के लिए डिवाइस मॉडल और OS संस्करण।\n\n2. उपयोग:\nAI अनुभव को बेहतर बनाना, भुगतान प्रक्रिया (पॉइंट्स), और सुरक्षा।\n\n3. भागीदार:\nGoogle Cloud, Firebase, OpenRouter, xAI, Meta। हम आपका डेटा विज्ञापनदाताओं को नहीं बेचते।\n\n4. हटाना:\nआप किसी भी समय खाता और डेटा स्थायी रूप से हटाने का अनुरोध कर सकते हैं।';

  @override
  String get terms_title => 'उपयोग की शर्तें';

  @override
  String get terms_date => 'अंतिम अपडेट: 10 अप्रैल, 2026';

  @override
  String get terms_body =>
      '\"Lianlian Shiguang\" सेवा की शर्तें\nअंतिम अपडेट: 10 अप्रैल, 2026\n\nसेवा का उपयोग करने से पहले कृपया इन शर्तों को पढ़ें:\n\n1. सेवा की प्रकृति:\nAI द्वारा उत्पन्न उत्तर। यह निर्माता के विचारों का प्रतिनिधित्व नहीं करता। सामग्री काल्पनिक हो सकती है।\n\n2. वर्चुअल पॉइंट्स:\nपॉइंट्स वर्चुअल सामान हैं। उपयोग के बाद रिफंड संभव नहीं है।\n\n3. आचरण नियम:\nअवैध सामग्री बनाना या सिस्टम में हस्तक्षेप करना प्रतिबंधित है।\n\n4. बौद्धिक संपदा:\nपात्र (जैसे: Cheng An) और गेम लॉजिक विकास टीम के स्वामित्व में हैं। आइकन लाइसेंस के तहत उपयोग किए जाते हैं।\n\n5. समाप्ति:\nनियमों के उल्लंघन पर खाते को निलंबित किया जा सकता है।';

  @override
  String get login_required => 'कृपया पहले लॉगिन करें';

  @override
  String get cloud_character_mgmt => 'क्लाउड कैरेक्टर प्रबंधन';

  @override
  String get connection_error => 'कनेक्शन त्रुटि';

  @override
  String get no_characters_met => 'आप अभी तक किसी पात्र से नहीं मिले हैं!';

  @override
  String get status_paused => 'स्थिति: संपर्क रुका हुआ';

  @override
  String get status_in_progress => 'स्थिति: प्रगति पर';

  @override
  String get unblock => 'अनब्लॉक करें';

  @override
  String get block => 'ब्लॉक करें';

  @override
  String get confirm_block_title => 'ब्लॉक करने की पुष्टि करें?';

  @override
  String block_warning_msg(String charName) {
    return 'ब्लॉक करने के बाद, आपको अस्थायी रूप से $charName के संदेश प्राप्त नहीं होंगे।';
  }

  @override
  String get think_again => 'फिर से सोचें';

  @override
  String get confirm_block_btn => 'ब्लॉक की पुष्टि करें';

  @override
  String get no_char_info =>
      'इस पात्र के लिए अभी तक कोई विस्तृत जानकारी नहीं है...';

  @override
  String get private_mailbox => 'निजी मेलबॉक्स';

  @override
  String get user_info_not_found => 'उपयोगकर्ता जानकारी नहीं मिली';

  @override
  String get load_failed => 'लोड विफल, बाद में पुन: प्रयास करें';

  @override
  String get empty_mailbox => 'मेलबॉक्स फिलहाल खाली है~';

  @override
  String get system_notification => 'सिस्टम अधिसूचना';

  @override
  String get interaction_records => 'बातचीत रिकॉर्ड';

  @override
  String get liked_content => 'पसंद की गई सामग्री';

  @override
  String get my_favorites => 'मेरे पसंदीदा';

  @override
  String get login_to_view_records => 'रिकॉर्ड देखने के लिए लॉगिन करें';

  @override
  String get no_likes_yet => 'आपने अभी तक कोई पोस्ट पसंद नहीं की है!';

  @override
  String get empty_favorites => 'पसंदीदा फ़ोल्डर खाली है, लॉबी में घूमें!';

  @override
  String get theme_sakura_pink => 'साकुरा पिंक';

  @override
  String get theme_ocean_blue => 'समुद्री नीला';

  @override
  String get theme_sunset_orange => 'सूर्यास्त संतरा';

  @override
  String get theme_mint_forest => 'पुदीना वन';

  @override
  String get theme_midnight => 'मिडनाइट मोड';

  @override
  String get change_atmosphere => 'माहौल बदलें';

  @override
  String get custom_color => 'कस्टम रंग';

  @override
  String get custom_color_desc => 'अपना विशिष्ट माहौल रंग बनाएं';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get confirm => 'पुष्टि करें';

  @override
  String get confirm_delete_title => 'हटाने की पुष्टि करें';

  @override
  String get confirm_delete_memory_msg =>
      'क्या आप वाकई चाहते हैं कि वह इसे भूल जाए? इस क्रिया को पूर्ववत नहीं किया जा सकता है।';

  @override
  String get delete_btn => 'हटाएं';

  @override
  String get memory_erased_msg => 'यह याद मिटा दी गई है।';

  @override
  String get delete_failed_msg => 'हटाना विफल रहा';

  @override
  String get edit_memory_title => 'यादें संपादित करें';

  @override
  String get modify_memory_hint => 'इस याद को संशोधित करें...';

  @override
  String get memory_re_recorded_msg => 'याद फिर से रिकॉर्ड की गई';

  @override
  String get update_failed_msg => 'अपडेट विफल रहा';

  @override
  String get update_favorite_failed_msg => 'पसंदीदा स्थिति अपडेट करने में विफल';

  @override
  String char_notebook_title(String charName) {
    return '$charName की नोटबुक';
  }

  @override
  String get error_loading_memory => 'यादें लोड करते समय त्रुटि';

  @override
  String get empty_notebook_msg =>
      'नोटबुक खाली है...\nजाकर चैट करें ताकि वह आपके बारे में हर छोटी बात लिख सके!';

  @override
  String get date_format_text => 'd MMM yyyy';

  @override
  String get remove_special_focus => 'विशेष ध्यान हटाएं';

  @override
  String get mark_special_focus => 'विशेष ध्यान के रूप में चिह्नित करें';

  @override
  String get edit_btn => 'संपादित करें';

  @override
  String get load_gallery_failed => 'गैलरी लोड करने में विफल';

  @override
  String get traditional_chinese => 'पारंपरिक चीनी';

  @override
  String get all => 'सभी';

  @override
  String get official_recommendation => 'आधिकारिक अनुशंसा';

  @override
  String get my_exclusive => 'मेरा विशेष';

  @override
  String encounter_count(int count) {
    return '$count मुलाकातें';
  }

  @override
  String get official => 'आधिकारिक';

  @override
  String get private => 'निजी';

  @override
  String get first_encounter => 'पहली मुलाकात';

  @override
  String char_exclusive_memory(String charName) {
    return '$charName की विशेष यादें';
  }

  @override
  String affection_required_to_unlock(int affectionLevel) {
    return 'इस याद को अनलॉक करने के लिए स्नेह $affectionLevel तक पहुंचना चाहिए!';
  }

  @override
  String get affection => 'स्नेह';

  @override
  String get unlock => 'अनलॉक';

  @override
  String get change_chat_bg => 'चैट बैकग्राउंड बदलें';

  @override
  String confirm_change_chat_bg(String cgDesc, String charName) {
    return 'क्या \"$cgDesc\" को $charName के साथ चैट बैकग्राउंड के रूप में सेट करें?';
  }

  @override
  String bg_changed_to(String cgDesc) {
    return 'बैकग्राउंड को \"$cgDesc\" में बदल दिया गया';
  }

  @override
  String get confirm_change => 'पुष्टि करें';

  @override
  String get empty_treasure_box =>
      'खजाना बॉक्स खाली है...\nछिपे हुए सरप्राइज खोजने के लिए चैट करें!';

  @override
  String get unknown_story => 'अज्ञात कहानी';

  @override
  String get open_this_memory => 'यह याद खोलें';

  @override
  String get open_exclusive_story => 'विशेष कहानी खोलें';

  @override
  String confirm_use_egg(String eggTitle) {
    return 'क्या आप अभी \"$eggTitle\" का अनुभव करना चाहते हैं?\n\n(यह आइटम केवल एक बार उपयोग के लिए है और उपयोग के बाद स्वचालित रूप से कहानी शुरू हो जाएगी)';
  }

  @override
  String get wait_a_bit => 'थोड़ी देर रुकें';

  @override
  String guiding_into_story(String eggTitle) {
    return 'कहानी में निर्देशित कर रहा है...';
  }

  @override
  String get use_now => 'अभी उपयोग करें';

  @override
  String playback_failed_status(String statusCode) {
    return 'प्लेबैक विफल, स्थिति कोड: $statusCode';
  }

  @override
  String get playback_error => 'प्लेबैक त्रुटि हुई';

  @override
  String get unknown_contact => 'अज्ञात संपर्क';

  @override
  String call_memory_with(String charName) {
    return '$charName के साथ कॉल की यादें';
  }

  @override
  String unlock_affection_requirement(int affection) {
    return 'आत्मीयता $affection पर अनलॉक होता है';
  }

  @override
  String get no_call_record =>
      'ऐसा लगता है कि इस कॉल के लिए कोई वार्तालाप रिकॉर्ड नहीं है...';

  @override
  String get me => 'मैं';

  @override
  String get playing => 'चल रहा है...';

  @override
  String get listen => 'सुनें';

  @override
  String get no_exclusive_voice =>
      'इस पात्र के लिए अभी तक कोई विशेष आवाज़ सेट नहीं की गई है!';

  @override
  String get voice_download_success =>
      'वॉयस डेटा सफलतापूर्वक डाउनलोड हो गया, प्ले करने की तैयारी...';

  @override
  String get onboarding_invitation => '— समय का निमंत्रण —';

  @override
  String get onboarding_welcome => 'Lian Lian Shi Guang में आपका स्वागत है';

  @override
  String get onboarding_quote =>
      '「हर मुलाकात लंबे समय के बाद का पुनर्मिलन है।」';

  @override
  String get onboarding_gift_title => 'पहली मुलाकात का उपहार: 50 फूल';

  @override
  String get onboarding_gift_subtitle =>
      'उसके साथ आपकी कहानी शुरू होने पर ये फूल आपके साथ रहेंगे।';

  @override
  String get onboarding_start_button => 'अपनी समय यात्रा शुरू करें';

  @override
  String get onboarding_more_info => 'कहानी के बारे में और जानें';

  @override
  String get legal_agreement_prefix => 'जारी रखने का अर्थ है कि आप सहमत हैं:';

  @override
  String get legal_terms_button => 'सेवा की शर्तें';

  @override
  String get legal_and => ' और ';

  @override
  String get legal_privacy_button => 'गोपनीयता नीति';

  @override
  String get call_memory_title => 'कॉल की यादें';

  @override
  String get please_login_first => 'कृपया पहले लॉग इन करें';

  @override
  String get no_call_memories =>
      'अभी तक कोई कॉल यादें सहेजी नहीं गई हैं।\nअधिकतम 10 रिकॉर्ड सहेजे जा सकते हैं।';

  @override
  String call_with_name(String name) {
    return '$name के साथ कॉल';
  }

  @override
  String call_duration(String time) {
    return 'अवधि: $time';
  }

  @override
  String get delete_call_title => 'कॉल रिकॉर्ड हटाएं';

  @override
  String delete_call_confirm(String name) {
    return 'क्या आप वाकई $name के साथ इस स्मृति को हटाना चाहते हैं?\n(इसे पूर्ववत नहीं किया जा सकता)';
  }

  @override
  String get keep_it => 'इसे रखें';

  @override
  String get confirm_delete => 'हटाएं';

  @override
  String get press_mic_to_speak => 'बोलने के लिए माइक्रोफ़ोन दबाएं...';

  @override
  String get call_ended => 'कॉल समाप्त';

  @override
  String character_thinking(String name) {
    return '($name सोच रहा है...)';
  }

  @override
  String character_picking_up(String name) {
    return '($name फोन उठा रहा है...)';
  }

  @override
  String get call_interrupted_login => '(कॉल बाधित) कृपया पहले लॉग इन करें...';

  @override
  String get silence => '(सन्नाटा)';

  @override
  String get bad_signal => '(खराब सिग्नल...)';

  @override
  String get static_noise => '(स्थिर शोर)... साफ़ सुनाई नहीं दे रहा...';

  @override
  String get type_message_hint => 'संदेश टाइप करें...';

  @override
  String get draft_saved_success =>
      'ड्राफ्ट गुप्त स्टूडियो में सुरक्षित रूप से सहेजा गया!';

  @override
  String get draft_save_failed =>
      'सहेजने में विफल, कृपया बाद में पुनः प्रयास करें';

  @override
  String get draft_save_title => 'क्या ड्राफ्ट सहेजना चाहते हैं?';

  @override
  String get draft_save_content =>
      'आपका काम अभी तक प्रकाशित नहीं हुआ है, क्या इसे पहले गुप्त स्टूडियो में सहेजना चाहते हैं?';

  @override
  String get not_save => 'न सहेजें';

  @override
  String get save_draft => 'ड्राफ्ट सहेजें';

  @override
  String confirm_delete_char_content(String name) {
    return 'क्या आप वाकई पात्र \"$name\" को हटाना चाहते हैं?\n\nयह क्रिया वापस नहीं ली जा सकती!';
  }

  @override
  String get char_deleted => 'पात्र हटा दिया गया';

  @override
  String get ok_button => 'ठीक है!';

  @override
  String get cannot_save_title => 'सहेज नहीं सकते';

  @override
  String get cannot_save_content =>
      'कृपया पात्र का नाम भरें और कम से कम एक अवतार अपलोड करें!';

  @override
  String get word_count_exceeded => 'शब्द सीमा पार हो गई';

  @override
  String word_count_error_detail(String field, int limit) {
    return '\"$field\" में $limit शब्दों की सीमा पार हो गई है, कृपया कम करें और पुनः सहेजें।';
  }

  @override
  String get content_missing => 'सामग्री गायब है';

  @override
  String get content_missing_personality =>
      'कृपया \"विस्तृत व्यक्तित्व\" भरें! कम से कम 10 शब्द लिखें।';

  @override
  String get content_missing_bg =>
      '\"पात्र परिचय\" बहुत छोटा है! पृष्ठभूमि बताने के लिए कम से कम 20 शब्द लिखें।';

  @override
  String get content_missing_tone =>
      'कृपया \"लहजा और आदतें\" सेट करें, अन्यथा पात्र का व्यवहार बदल सकता है!';

  @override
  String get user_not_found => 'त्रुटि: उपयोगकर्ता नहीं मिला';

  @override
  String char_saved_success(String name, String action) {
    return 'पात्र \"$name\" को $action कर दिया गया है!';
  }

  @override
  String save_error_detail(String error) {
    return 'सहेजने में विफल: $error';
  }

  @override
  String get easter_egg_add_title => 'नया गुप्त ईस्टर एग जोड़ें';

  @override
  String get easter_egg_edit_title => 'ईस्टर एग संपादित करें';

  @override
  String get keyword_label => 'ट्रिगर कीवर्ड (अनिवार्य)';

  @override
  String get keyword_hint => 'जैसे: एम्यूजमेंट पार्क जाना, स्ट्रॉबेरी केक';

  @override
  String get egg_title_label => 'ईस्टर एग शीर्षक (खिलाड़ियों के लिए)';

  @override
  String get egg_title_hint => 'जैसे: सप्ताहांत की डेट';

  @override
  String get egg_teaser_label => 'लघु पूर्वावलोकन (खिलाड़ियों के लिए)';

  @override
  String get egg_teaser_hint => 'होने वाली घटना की शुरुआत का वर्णन करें...';

  @override
  String get egg_scene_label => 'अनिवार्य दृश्य परिवर्तन (वैकल्पिक)';

  @override
  String get egg_scene_hint => 'जैसे: एम्यूजमेंट पार्क, डरावना घर';

  @override
  String get egg_prompt_label => 'स्क्रिप्ट निर्देश';

  @override
  String get egg_prompt_hint =>
      'इस दृश्य को कैसे निभाया जाए।\n(सिस्टम: दृश्य एम्यूजमेंट पार्क में बदलता है, पात्र (खिलाड़ी का नाम) को देखकर मुस्कुराता है...)';

  @override
  String get confirm_button => 'पुष्टि करें';

  @override
  String get keyword_empty_error => 'कीवर्ड खाली नहीं हो सकता';

  @override
  String get voice_custom_title => 'विशेष आवाज अनुकूलित करें';

  @override
  String get voice_custom_hint => 'जैसे: गंभीर बॉस, कोमल स्वभाव का लड़का...';

  @override
  String get voice_generate_start => 'बनाना शुरू करें';

  @override
  String get voice_bind_first =>
      'कृपया पहले एक विशेष आवाज चुनें और उसे \"बाइंड\" करें!';

  @override
  String get voice_test_failed =>
      'सुनने में विफल: सूक्ष्म बदलाव करने से पहले आवाज को औपचारिक रूप से बाइंड करने के लिए \"मैंने तुम्हें चुना!\" पर क्लिक करें!';

  @override
  String voice_name_default(String name) {
    return '$name की विशेष आवाज';
  }

  @override
  String get voice_description_default =>
      'यह \"लियन लियन शी गुआंग\" में विशेष पात्र के लिए बनाई गई अनूठी आवाज है, जिसे खिलाड़ी ने स्वयं चुना है।';

  @override
  String get voice_bind_failed =>
      'आवाज बाइंड करने में विफल, कृपया API सीमा या नेटवर्क स्थिति जांचें';

  @override
  String voice_bind_success(String name) {
    return '\"$name\" की रूहानी आवाज आधिकारिक तौर पर बाइंड हो गई है!';
  }

  @override
  String get voice_bind_success_draft =>
      'आवाज सफलतापूर्वक बाइंड हो गई! अब आप भावनाओं का परीक्षण करने के लिए स्लाइडर खींच सकते हैं!';

  @override
  String sync_failed(String error) {
    return 'सिंक विफल, नेटवर्क जांचें: $error';
  }

  @override
  String edit_character_title(String name) {
    return '$name को संपादित करें';
  }

  @override
  String get test_mode_tooltip => 'पूर्ण कार्यक्षमता परीक्षण';

  @override
  String get test_mode_notice =>
      'परीक्षण मोड में प्रत्येक मोड की मूल कीमत के अनुसार अंक काटे जाएंगे, और यह आधिकारिक यादों में नहीं गिना जाएगा!';

  @override
  String get delete_character_tooltip => 'पात्र हटाएं';

  @override
  String get tab_basic_story => 'मूल और कहानी';

  @override
  String get tab_voice => 'विशेष आवाज';

  @override
  String get tab_relationship => 'सामाजिक संबंध';

  @override
  String get save_changes_button => 'परिवर्तन सहेजें';

  @override
  String get section_basic_info => 'मूल जानकारी';

  @override
  String get hint_occupation =>
      'एकाधिक पहचान का समर्थन करता है, कृपया स्लैश या अल्पविराम से अलग करें (जैसे: छात्र/हैकर)';

  @override
  String get hint_appearance =>
      'जैसे: लंबे चांदी के बाल, एम्बर आंखें, हमेशा सफेद कोट पहनता है...';

  @override
  String get section_story_identity => 'कहानी और आपकी पहचान';

  @override
  String get story_identity_desc =>
      'कहानी की शुरुआत और इस सेव फ़ाइल में \"आपकी\" विशेष सेटिंग्स परिभाषित करें';

  @override
  String get advanced_writing_tips_title => 'उन्नत लेखन युक्तियाँ:\n';

  @override
  String get advanced_writing_tips_1 => 'कहानी या संवाद में ';

  @override
  String get advanced_writing_tips_2 => '(खिलाड़ी का नाम)';

  @override
  String get advanced_writing_tips_3 =>
      ' दर्ज करें, खेलते समय सिस्टम इसे खिलाड़ी के वास्तविक उपनाम से बदल देगा!\n';

  @override
  String get advanced_writing_tips_4 => 'उदाहरण: \"';

  @override
  String get advanced_writing_tips_5 => '(खिलाड़ी का नाम)';

  @override
  String get advanced_writing_tips_6 => ', तुम इतनी देर से क्यों आए?\"';

  @override
  String get background_label => 'पात्र की पृष्ठभूमि और विश्वदृष्टि';

  @override
  String get background_hint =>
      'उसके अतीत और विश्वदृष्टि का वर्णन करें (जैसे: आधुनिक शहर, ABO, सर्वनाश)। उदाहरण: यह लाशों से भरी दुनिया है, और वह आपकी रक्षा करने वाला विशेष सैनिक है...';

  @override
  String get story_summary_label => 'एक वाक्य में कहानी का परिचय';

  @override
  String get story_initial_label => 'पहली मुलाकात की कहानी';

  @override
  String get story_initial_hint =>
      'जैसे: आप दरवाजा खोलते हैं और उसे खिड़की के पास बैठे देखते हैं। वह मुड़कर कहता है: \"(खिलाड़ी का नाम), इधर आओ।\"...';

  @override
  String get first_line_label => 'पात्र की पहली बात';

  @override
  String get first_line_hint => 'जैसे: (खिलाड़ी का नाम), तुम आखिरकार आ ही गए।';

  @override
  String get section_personality_evo => 'व्यक्तित्व और आत्मीयता का विकास';

  @override
  String get detailed_personality_label => 'विस्तृत व्यक्तित्व';

  @override
  String get detailed_personality_hint =>
      'उसके मुख्य स्वभाव का वर्णन करें। जैसे: सुंदरे, ऊपर से सख्त अंदर से कोमल। अजनबियों के लिए ठंडा, केवल खिलाड़ी के लिए मुस्कान।';

  @override
  String get affection_evo_desc =>
      'AI इन सेटिंग्स के आधार पर तय करेगा कि आत्मीयता कब बढ़ानी है:';

  @override
  String get stage_1_label => 'चरण 1: अजनबी/सतर्क (Lv1)';

  @override
  String get stage_1_hint =>
      'पहली बार मिलने पर प्रतिक्रिया। आत्मीयता की शर्तें (जैसे: विनम्रता, निजता में दखल न देना)।';

  @override
  String get stage_2_label => 'चरण 2: परिचित/मित्र (Lv2)';

  @override
  String get stage_2_hint =>
      'परिचित होने के बाद बदलाव। आत्मीयता की शर्तें (जैसे: मिठाई बांटना, बिल्लियों के बारे में बात करना)।';

  @override
  String get stage_3_label => 'चरण 3: घनिष्ठ/प्रेमी (Lv3)';

  @override
  String get stage_3_hint =>
      'पूरी तरह से प्यार में पड़ने के बाद प्रतिक्रिया। क्या वह ईर्ष्या करेगा? या चुपचाप उदास हो जाएगा?';

  @override
  String get social_interaction_label => 'सामाजिक और पर्यावरणीय बातचीत';

  @override
  String get social_interaction_hint =>
      'जैसे: राहगीरों के साथ कैसा व्यवहार करता है? अपनी नापसंद चीजों का सामना करने पर कैसे प्रतिक्रिया देता है?';

  @override
  String get section_habits => 'पसंद और आदतें';

  @override
  String get tone_hint_detail =>
      'अनिवार्य। जैसे: संक्षेप में बात करता है, प्रश्न पूछना पसंद करता है। तकियाकलाम है \"बेवकूफ\"। अनुवादित लहजे का प्रयोग वर्जित है।';

  @override
  String get dialogue_example_hint =>
      'खिलाड़ी: मैं बहुत थक गया हूँ।\nपात्र: (सिर सहलाते हुए) अच्छे बच्चे बनो, जाओ और आराम करो।';

  @override
  String get section_easter_eggs => 'गुप्त ईस्टर एग्स और विशेष कहानी';

  @override
  String get no_easter_eggs =>
      'अभी तक कोई ईस्टर एग सेट नहीं किया गया है, जोड़ने के लिए नीचे दिए गए बटन पर क्लिक करें';

  @override
  String get no_scene_change => 'दृश्य न बदलें';

  @override
  String get add_easter_egg_button => 'नया गुप्त ईस्टर एग जोड़ें';

  @override
  String get other_extra_info => 'अन्य पूरक जानकारी';

  @override
  String get visibility_label => 'पात्र की दृश्यता';

  @override
  String get visibility_public => 'सार्वजनिक';

  @override
  String get visibility_private => 'निजी';

  @override
  String get section_voice_gen => 'उसकी विशेष आवाज बनाना';

  @override
  String get voice_gen_desc =>
      'संकेत शब्द दर्ज करें, ताकि उसके पास दुनिया की सबसे अनोखी आवाज हो!\n(सुझाव: यदि बनाने के बाद पसंद न आए, तो आप किसी भी समय फिर से बना सकते हैं!)';

  @override
  String get voice_generating_status => 'आवाज तैयार की जा रही है...';

  @override
  String get voice_select_prompt =>
      ' मैंने आपके लिए तीन प्रकार की आवाजें तैयार की हैं, कृपया चुनें:';

  @override
  String voice_sample_name(int index) {
    return 'आवाज का नमूना $index';
  }

  @override
  String get voice_sample_desc =>
      'चुनने के लिए कार्ड पर क्लिक करें, सुनने के लिए दाईं ओर क्लिक करें';

  @override
  String get voice_preparing => 'आवाज अभी भी तैयार हो रही है...';

  @override
  String get voice_retry => 'छोड़ें और पुनः प्रयास करें';

  @override
  String get voice_confirm_selection => 'मैंने तुम्हें चुना!';

  @override
  String get voice_bind_success_banner => 'विशेष आवाज सफलतापूर्वक बाइंड हो गई!';

  @override
  String get voice_remake => 'आवाज फिर से बनाएं';

  @override
  String get voice_btn_generating => 'बन रहा है, कृपया प्रतीक्षा करें...';

  @override
  String get voice_btn_generate =>
      'विशेष आवाज बनाने के लिए संकेत शब्द दर्ज करें';

  @override
  String get voice_advanced_tuning => 'उन्नत: बोलने की भावना को नियंत्रित करें';

  @override
  String get voice_stability_low => 'जंगली/सांसों की आवाज';

  @override
  String voice_stability_value(String value) {
    return 'तर्कसंगतता: $value';
  }

  @override
  String get voice_stability_high => 'स्थिर/शांत';

  @override
  String get voice_style_low => 'ठंडा/दबा हुआ';

  @override
  String voice_style_value(String value) {
    return 'नाटकीय प्रदर्शन: $value';
  }

  @override
  String get voice_style_high => 'अतिरंजित/भावुक';

  @override
  String get voice_test_btn_testing => 'भावना लागू की जा रही है...';

  @override
  String get voice_test_btn => 'वर्तमान भावना को सुनें';

  @override
  String get section_social_circle => ' उसका सामाजिक दायरा';

  @override
  String get social_circle_desc =>
      'अन्य पात्रों पर उसके विचार सेट करें। जब खिलाड़ी बातचीत में उनका उल्लेख करेगा, तो वह यहाँ की सेटिंग्स के आधार पर प्रतिक्रिया देगा (जैसे: ईर्ष्या, क्रोध)।';

  @override
  String get social_no_drama =>
      'फिलहाल अन्य पात्रों के साथ कोई विवाद नहीं है...';

  @override
  String social_target(String name) {
    return 'लक्ष्य: $name';
  }

  @override
  String social_attitude(String attitude) {
    return 'विचार: $attitude';
  }

  @override
  String social_edit_title(String name) {
    return '$name के बारे में विचार संपादित करें';
  }

  @override
  String get social_attitude_label => 'उसके विचार / दृष्टिकोण';

  @override
  String get social_attitude_hint =>
      'जैसे: उसे बहुत परेशान करने वाला मानता है, लेकिन वास्तव में उस पर निर्भर है...';

  @override
  String get social_save_changes => 'परिवर्तन सहेजें';

  @override
  String get social_add_title => 'पात्र संबंध जोड़ें';

  @override
  String get social_select_target => 'लक्ष्य चुनें';

  @override
  String get social_thoughts_label => 'इस व्यक्ति के बारे में उसके विचार...';

  @override
  String get social_thoughts_hint => 'जैसे: वह पियानोवादक बहुत शोर करता है...';

  @override
  String get social_add_confirm => 'जोड़ने की पुष्टि करें';

  @override
  String get gallery_load_failed =>
      'छवि लोड करने में विफल \nकृपया सुनिश्चित करें कि नेटवर्क सामान्य है। यदि वेब पर है';

  @override
  String gallery_affection_req(int level) {
    return 'आत्मीयता $level';
  }

  @override
  String get gallery_upload_limit => 'अधिकतम 10 चित्र ही अपलोड किए जा सकते हैं';

  @override
  String get gallery_photo_setup => 'तस्वीर अनलॉक करने की शर्तें सेट करें';

  @override
  String get gallery_photo_desc_label => 'यह तस्वीर क्या है?';

  @override
  String get gallery_photo_desc_hint => 'जैसे: पजामे में तस्वीर, डेट की तस्वीर';

  @override
  String get gallery_photo_req_label =>
      'अनलॉक करने के लिए कितनी आत्मीयता चाहिए?';

  @override
  String get gallery_photo_req_hint => 'संख्या दर्ज करें, 0 का मतलब मुफ़्त है';

  @override
  String get gallery_cancel_upload => 'अपलोड रद्द करें';

  @override
  String get gallery_confirm_add => 'जोड़ने की पुष्टि करें';

  @override
  String get default_photo_desc => 'विशेष तस्वीर';

  @override
  String get draft_photo_desc => 'ड्राफ्ट तस्वीर';

  @override
  String get loading_text => 'लोड हो रहा है...';

  @override
  String get default_unnamed_character => 'अनाम पात्र';

  @override
  String elevenlabs_error(String code) {
    return 'ElevenLabs त्रुटि: $code';
  }

  @override
  String get voice_sample_script =>
      '(गला साफ़ करते हुए) नमस्ते। यह मेरे लिए एक विशेष वॉयस टेस्ट है। आने वाले दिनों में, मैं यहाँ तुम्हारे साथ रहूँगा। चाहे तुम खुश हो या उदास, तुम मुझसे साझा कर सकते हो। क्या तुम्हें मेरी बोलने की गति और आवाज़ पसंद आ रही है? यदि तुम्हें यह अच्छा लगे, तो चलो इसे मेरी विशेष आवाज़ के रूप में तय कर लेते हैं। हमारे भविष्य के हर दिन का इंतज़ार रहेगा।';

  @override
  String get voice_test_script =>
      'क्या तुम सच में जानते हो कि हर बार जब मैं तुम्हें देखता हूँ, तो मेरे दिल में क्या चल रहा होता है? ... सच में तुम्हारा कोई इलाज नहीं है।';

  @override
  String get field_background => 'पात्र की पृष्ठभूमि';

  @override
  String get field_tone => 'लहजा और आदतें';

  @override
  String get field_initial_story => 'प्रारंभिक कहानी';

  @override
  String get update_action => 'अपडेट';

  @override
  String get default_new_player => 'नया खिलाड़ी';

  @override
  String get translating_status => 'अनुवाद हो रहा है...';

  @override
  String get translate_profile_btn => 'प्रोफ़ाइल सामग्री का अनुवाद करें';

  @override
  String translate_failed(String error) {
    return 'अनुवाद विफल रहा: $error';
  }

  @override
  String get like_own_char_warning =>
      'आप अपने द्वारा बनाए गए पात्र को लाइक नहीं कर सकते!';

  @override
  String get like_success_msg => 'लाइक भेज दिया गया! निर्माता बहुत खुश होगा';

  @override
  String get unlike_success_msg => 'लाइक वापस ले लिया गया ';

  @override
  String get like_label => 'लाइक';

  @override
  String get dislike_label => 'नापसंद';

  @override
  String get block_char => 'इस पात्र को ब्लॉक करें';

  @override
  String get char_blocked_msg => 'इस पात्र को ब्लॉक कर दिया गया है।';

  @override
  String get dislike_dialog_title => 'यह पात्र पसंद नहीं आया?';

  @override
  String get dislike_dialog_subtitle =>
      'कृपया हमें चुपके से कारण बताएं, हम इसकी समीक्षा करेंगे:';

  @override
  String get dislike_hint =>
      'सेटिंग्स बहुत उबाऊ हैं, चित्र उपयुक्त नहीं हैं...';

  @override
  String get dislike_thanks =>
      'आपकी प्रतिक्रिया के लिए धन्यवाद! हमें आपका गुप्त संदेश मिल गया है।';

  @override
  String get dislike_submit => 'गुप्त रूप से भेजें';

  @override
  String get report_title => 'कमेंट की रिपोर्ट करें';

  @override
  String get report_subtitle =>
      'रिपोर्ट का कारण चुनें:\nरिपोर्ट के बाद हम जल्द ही सामग्री की समीक्षा करेंगे।';

  @override
  String get report_opt_1 => 'अश्लील या हिंसक सामग्री';

  @override
  String get report_opt_2 => 'पात्र की बदनामी, अपमान या हमला';

  @override
  String get report_opt_3 => 'नफरत फैलाने वाला भाषण या व्यक्तिगत हमला';

  @override
  String get report_opt_4 => 'स्पैम या विज्ञापन धोखाधड़ी';

  @override
  String get report_opt_5 => 'अन्य अनुचित सामग्री';

  @override
  String get report_confirm => 'रिपोर्ट की पुष्टि करें';

  @override
  String get report_success =>
      'रिपोर्ट सफल रही, सूचना मिल गई है! जल्द ही समीक्षा की जाएगी';

  @override
  String get report_failed =>
      'रिपोर्ट विफल रही, कृपया अपना नेटवर्क कनेक्शन जांचें।';

  @override
  String get lore_delete_title => 'चेतावनी: यादें मिटाना';

  @override
  String get lore_delete_content =>
      'एक बार मिटा दिए जाने के बाद यह याद पूरी तरह से गायब हो जाएगी, क्या आप वाकई इसे मिटाना चाहते हैं?';

  @override
  String get lore_delete_cancel => 'गलती से दब गया';

  @override
  String get lore_delete_confirm => 'मिटाने की पुष्टि करें';

  @override
  String get lore_delete_success => 'यादों के टुकड़े पूरी तरह मिटा दिए गए हैं।';

  @override
  String get lore_add_title => 'नई याद लिखें ';

  @override
  String get lore_edit_title => 'यादों के टुकड़े को संपादित करें ';

  @override
  String get lore_title_label => 'यादों का शीर्षक';

  @override
  String get lore_title_hint => 'उदाहरण: पहली मुलाकात का बरसाती दिन';

  @override
  String get lore_teaser_label => 'सारांश / परिचय';

  @override
  String get lore_teaser_hint => 'कार्ड पर प्रदर्शित संक्षिप्त विवरण...';

  @override
  String get lore_content_label => 'यादों की पूरी सामग्री';

  @override
  String get lore_content_hint => 'यह विस्तृत कहानी या सेटिंग्स यहाँ लिखें...';

  @override
  String get lore_lock_label => 'इस याद को सील करें';

  @override
  String get lore_lock_desc =>
      'चेक करने के बाद, इसे केवल निर्माता देख सकता है, खिलाड़ी नहीं देख पाएंगे';

  @override
  String get lore_empty_error => 'शीर्षक और सामग्री खाली नहीं हो सकते!';

  @override
  String get lore_add_success => 'नई याद सफलतापूर्वक सील कर दी गई है!';

  @override
  String get lore_publish => 'यादें प्रकाशित करें';

  @override
  String get lore_save_edit => 'परिवर्तन सहेजें';

  @override
  String lore_write_first(Object pronoun) {
    return '$pronoun के लिए पहली याद लिखें!';
  }

  @override
  String lore_waiting(Object pronoun) {
    return '$pronoun के साथ कहानी का इंतज़ार...';
  }

  @override
  String get lore_sealed_msg =>
      'यह याद सील कर दी गई है और वर्तमान में उपलब्ध नहीं है।';

  @override
  String get lore_not_open_msg => 'यह याद अभी जनता के लिए खुली नहीं है...';

  @override
  String get lore_unnamed => 'बिना नाम का टुकड़ा';

  @override
  String get lore_add_btn_limit => 'यादों का नया टुकड़ा लिखें (अधिकतम 10)';

  @override
  String get lore_collapse => 'पत्र समेटें';

  @override
  String get echo_delete_title => ' कमेंट हटाएं';

  @override
  String get echo_delete_content =>
      'क्या आप वाकई इस \'टाइम इको\' को हटाना चाहते हैं?\nहटाने के बाद इसे कभी वापस नहीं पाया जा सकेगा!';

  @override
  String get echo_keep => 'रखें';

  @override
  String get echo_clear_success => 'टाइम इको साफ कर दिया गया';

  @override
  String get echo_energy_full_title => 'ब्रह्मांडीय ऊर्जा सीमा तक पहुँच गई है';

  @override
  String get echo_energy_full_content =>
      'आपकी समय ऊर्जा सीमा तक पहुँच गई है (अधिकतम 3), कृपया अपने पुराने अनुभव हटाएं ताकि आप नए ब्रह्मांडीय रिकॉर्ड खोल सकें!';

  @override
  String get echo_write_title => 'अपना टाइम इको छोड़ें';

  @override
  String get echo_write_subtitle =>
      'अपने अनुभव या दिल को छू लेने वाले विचार यहाँ लिखें!';

  @override
  String get echo_hint =>
      '「चाहे दुनिया का अंत ही क्यों न हो जाए, मैं तुम्हारी सांसों को प्राथमिकता दूँगा...」';

  @override
  String get echo_theme_label => 'नोट का बॉर्डर चुनें:';

  @override
  String get theme_butterfly => 'तितली';

  @override
  String get theme_sprout => 'अंकुर';

  @override
  String get theme_star => 'तारों भरा आसमान';

  @override
  String get theme_planet => 'ग्रह';

  @override
  String get echo_publish_btn => 'समय रिकॉर्ड प्रकाशित करें';

  @override
  String get echo_wall_title => 'टाइम इको वॉल';

  @override
  String get echo_leave_memory => 'अनुभव साझा करें';

  @override
  String get echo_empty_msg =>
      'अभी तक किसी समय यात्री ने कोई रिकॉर्ड नहीं छोड़ा है...\nक्या आप पहले बनना चाहते हैं?';

  @override
  String get creator_label => 'निर्माता';

  @override
  String get follow_btn => 'फॉलो करें';

  @override
  String get followed_btn => 'फॉलो किया गया';

  @override
  String get follow_own_warning => 'निर्माता खुद को फॉलो नहीं कर सकते! ';

  @override
  String follow_success_msg(String playerName, String creatorName) {
    return '$playerName ने $creatorName को फॉलो किया!';
  }

  @override
  String get mailbox_follow_title => 'नया रक्षक मिला';

  @override
  String mailbox_follow_body(String playerName) {
    return '$playerName ने अभी आपको फॉलो किया है!';
  }

  @override
  String get tab_private_profile => 'निजी प्रोफ़ाइल';

  @override
  String get tab_memory_fragments => 'यादों के टुकड़े';

  @override
  String get tab_time_echoes => 'टाइम इको';

  @override
  String get chat_free_btn => 'बातचीत (मुफ्त)';

  @override
  String get start_story_btn => 'कहानी शुरू करें';

  @override
  String get default_chat_initial => 'क्या आपको मुझसे कुछ काम है?';

  @override
  String get gallery_title => 'विशेष कॉल बैकग्राउंड';

  @override
  String gallery_current_affection(String value) {
    return 'वर्तमान आत्मीयता: $value';
  }

  @override
  String get gallery_empty => 'एल्बम में अभी कोई फोटो नहीं है';

  @override
  String gallery_unlocked_msg(String desc) {
    return 'बैकग्राउंड को \"$desc\" पर सेट किया गया है!';
  }

  @override
  String gallery_lock_msg(String value) {
    return 'अनलॉक करने के लिए $value आत्मीयता स्तर तक पहुँचें!';
  }

  @override
  String get gallery_reset_bg => 'डिफ़ॉल्ट कॉल बैकग्राउंड रिस्टोर किया गया';

  @override
  String get background_story_title => 'पहली मुलाकात की कहानी';

  @override
  String get background_story_empty =>
      'यह पात्र बहुत रहस्यमय है और अभी तक इसकी पहली मुलाकात की कोई कहानी नहीं है...';

  @override
  String followed_creator_msg(String creatorName) {
    return '$creatorName को फॉलो किया गया';
  }

  @override
  String get mailbox_title => 'विशेष मेलबॉक्स';

  @override
  String get mailbox_empty =>
      'मेलबॉक्स खाली है, उसे आकर्षित करने के लिए कुछ पोस्ट करें!';

  @override
  String get new_notification => 'नई सूचना';

  @override
  String get default_he => 'वह';

  @override
  String affection_upgrade_title(String charName) {
    return 'तुम्हारे लिए $charName की आत्मीयता बढ़ गई है!';
  }

  @override
  String get flower_reward => '5 फूल अंक प्राप्त हुए';

  @override
  String get affection_quote_lv5 =>
      '「मैंने सोचा नहीं था... कि तुम मेरे लिए इतनी महत्वपूर्ण हो जाओगी। इतनी महत्वपूर्ण कि... मैं तुम्हारे बिना दुनिया की कल्पना भी नहीं कर सकता।」';

  @override
  String get affection_quote_lv4 =>
      '「मेरी ज़िंदगी की सबसे खुशकिस्मती शायद वही दिन था, जब मैंने मुड़कर तुम्हें देखा था।」';

  @override
  String get affection_quote_lv3 =>
      '「हाल ही में... मैंने गौर किया है कि मैं ज़्यादा खोया-खोया रहता हूँ, और मेरे दिमाग में सिर्फ़ तुम ही रहती हो।」';

  @override
  String get affection_quote_lv2 =>
      '「चूँकि यह तुम्हारा आमंत्रण है, तो मैं थोड़ा समय निकाल ही सकता हूँ, ऐसा भी नहीं कि नहीं हो सकता।」';

  @override
  String get affection_quote_lv1 =>
      '「आजकल तुम्हें अक्सर देखता हूँ, मुझे लगता है... मुझे मिलने की यह आवृत्ति बुरी नहीं लगती।」';

  @override
  String get affection_quote_lv0 =>
      '「तो तुम भी यहाँ हो, क्या यह एक तरह का अनोखा इत्तफ़ाक़ है?」';

  @override
  String get lore_edit_success => 'यादों का टुकड़ा सफलतापूर्वक अपडेट किया गया!';

  @override
  String get delete_failed_network =>
      'हटाना विफल रहा, कृपया नेटवर्क या अनुमतियाँ जाँचें।';

  @override
  String get ai_chat_language => 'हिन्दी';

  @override
  String get ai_chat_language_code => 'hi-IN';

  @override
  String get chat_home_title => 'संदेश';

  @override
  String get call_memory_tooltip => 'कॉल यादें';

  @override
  String get login_to_view_chat => 'चैट इतिहास देखने के लिए कृपया लॉगिन करें';

  @override
  String load_chat_failed(String error) {
    return 'चैट सूची लोड करने में विफल: $error';
  }

  @override
  String get chat_list_empty => 'चैट रूम खाली है...';

  @override
  String get go_to_encounter => 'किसी से बात करने के लिए \"एनकाउंटर\" पर जाएं!';

  @override
  String confirm_delete_chat(String charName) {
    return 'क्या आप $charName के साथ बातचीत हटाना चाहते हैं?';
  }

  @override
  String affection_score_short(String score) {
    return 'आत्मीयता $score';
  }

  @override
  String get character_not_found =>
      'पात्र डेटा लोड करने में असमर्थ, वह हटाया जा चुका हो सकता है।';

  @override
  String get preparing_chat_room =>
      'आपके लिए विशेष चैट रूम तैयार किया जा रहा है...';

  @override
  String get rename_chat_title => 'इस स्मृति को नाम दें';

  @override
  String get rename_chat_hint =>
      'उदाहरण: (चेंग यू) से (तलाक उलटी गिनती) में बदलें';

  @override
  String get save_tag_btn => 'टैग सहेजें';

  @override
  String get room_name_updated => 'कमरे का नाम अपडेट किया गया!';

  @override
  String update_failed(String error) {
    return 'अपडेट विफल: $error';
  }

  @override
  String get chat_mode_daily => 'दैनिक';

  @override
  String get chat_mode_story => 'कहानी';

  @override
  String get chat_mode_immersive => 'इमर्सिव';

  @override
  String get chat_mode_gemini => 'बातचीत';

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
  String get chat_load_char_failed =>
      'पात्र डेटा नहीं मिला, कृपया वापस जाएं और पुनः प्रयास करें या अपना नेटवर्क जांचें।';

  @override
  String get chat_jump_success => 'इस स्मृति पर पहुंच गए';

  @override
  String get chat_create_room_failed =>
      'कनेक्शन अस्थिर लग रहा है, चैट रूम बनाने में विफल, कृपया पुनः प्रयास करें।';

  @override
  String get chat_secret_file_title => 'गोपनीय फ़ाइल';

  @override
  String get chat_secret_file_desc =>
      'इस पात्र की सोल फ़ाइल को आर्काइव कर दिया गया है या निजी कर दिया गया है, वर्तमान में विवरण उपलब्ध नहीं हैं।';

  @override
  String get chat_understood => 'समझ गया';

  @override
  String chat_egg_unlocked(String title) {
    return 'नई स्मृति प्राप्त हुई: $title';
  }

  @override
  String get chat_egg_saved =>
      'स्वचालित रूप से आपके विशेष बैकपैक में जोड़ा गया';

  @override
  String get chat_points_not_enough_title => 'फूल कम हैं';

  @override
  String get chat_points_not_enough_desc =>
      'आपके पास पर्याप्त फूल नहीं हैं! कृपया टॉप अप करने के लिए दुकान पर जाएं।';

  @override
  String chat_call_confirm_title(String name) {
    return 'क्या $name को कॉल करना है?';
  }

  @override
  String get chat_call_rule_1 => 'प्रत्येक कॉल के लिए 20 फूल काटे जाएंगे';

  @override
  String get chat_call_rule_2 =>
      'कॉल की अवधि एक मिनट है, यदि बोलना सुविधाजनक न हो तो टेक्स्ट के माध्यम से संवाद कर सकते हैं';

  @override
  String get chat_call_rule_3 =>
      'हेडफ़ोन पहनने की सलाह दी जाती है ताकि उसकी आवाज़ साफ़ सुनी जा सके';

  @override
  String get chat_call_btn_cancel => 'अभी नहीं';

  @override
  String get chat_call_pref_title => 'अपनी कॉल प्राथमिकताएं सेट करें';

  @override
  String get chat_call_lang_select => 'कॉल की भाषा चुनें';

  @override
  String get chat_call_save_memory => 'इस कॉल की स्मृति को सहेजें';

  @override
  String get chat_call_save_memory_desc =>
      'कॉल समाप्त होने के बाद इसे पुनः सुन सकते हैं';

  @override
  String get chat_call_btn_start => 'कॉल शुरू करें';

  @override
  String chat_points_shortage(String points) {
    return 'फूल अंक पर्याप्त नहीं हैं! वर्तमान में $points अंक हैं';
  }

  @override
  String get chat_room_not_ready =>
      'चैट रूम अभी तैयार नहीं है, कृपया पुनः प्रवेश करें।';

  @override
  String get chat_stop_generating_msg =>
      'जवाब रोक दिया गया है, कोई अंक नहीं काटे गए';

  @override
  String get chat_heartbeat_up => 'उसका दिल तेज़ धड़क रहा है...';

  @override
  String get chat_heartbeat_down => 'उसकी नज़रें ठंडी हो गईं...';

  @override
  String get chat_msg_copy => 'सामग्री कॉपी करें';

  @override
  String get chat_msg_copied => 'क्लिपबोर्ड पर कॉपी किया गया!';

  @override
  String get chat_msg_report => 'इस संदेश की रिपोर्ट करें';

  @override
  String get chat_msg_suggest => 'सुझाव दें';

  @override
  String get chat_report_title => 'इस बातचीत की रिपोर्ट करें';

  @override
  String get chat_report_lang => 'विदेशी भाषा दिखाई दी';

  @override
  String get chat_report_inapp => 'अनुचित प्रतिक्रिया';

  @override
  String get chat_report_context => 'संदर्भ जुड़ा हुआ नहीं है';

  @override
  String get chat_report_other => 'अन्य कारण';

  @override
  String get chat_report_hint => 'कृपया आपको जो समस्या हुई उसका वर्णन करें...';

  @override
  String get chat_report_submit => 'भेजें';

  @override
  String get chat_report_success =>
      ' रिपोर्ट भेज दी गई है, हम जल्द ही इसमें सुधार करेंगे';

  @override
  String get chat_suggest_title => 'सुझाव दें';

  @override
  String get chat_suggest_hint => 'कृपया अपनी बहुमूल्य राय लिखें...';

  @override
  String get chat_suggest_success =>
      'आपके सुझाव के लिए धन्यवाद, हम जल्द ही इस पर काम करेंगे';

  @override
  String get chat_del_warn =>
      'संदेश हटाने के बाद पुनः प्राप्त नहीं किए जा सकेंगे।';

  @override
  String get chat_reset_title => 'स्मृति रीसेट करें';

  @override
  String get chat_reset_desc =>
      'कृपया रीसेट का स्तर चुनें:\n\n1. 【केवल चैट】: चैट इतिहास साफ़ करें, लेकिन आत्मीयता बनाए रखें।\n2. 【पूर्ण रीसेट】: सब कुछ शून्य पर वापस, पहली मुलाकात की तरह।';

  @override
  String get chat_reset_only_chat => 'केवल चैट इतिहास';

  @override
  String get chat_reset_full => 'पूर्ण रीसेट';

  @override
  String get chat_reset_full_msg =>
      'सब कुछ शुरुआत में लौट आया है, वह अब आपको याद नहीं रखता...';

  @override
  String get chat_reset_chat_msg =>
      'चैट खाली कर दी गई है, लेकिन आपके प्रति उसका प्रेम अभी भी बना हुआ है।';

  @override
  String get chat_edit_ai_hint => 'उसके जवाब को संपादित करें...';

  @override
  String get chat_edit_user_hint => 'कृपया नई सामग्री दर्ज करें...';

  @override
  String chat_no_voice_msg(String name) {
    return 'फिलहाल $name की कोई आवाज़ नहीं है...';
  }

  @override
  String get chat_poke_btn => 'पोक करें';

  @override
  String get chat_poke_success =>
      'आपके लिए क्रिएटर को पोक कर दिया गया है! कृपया उसकी आवाज़ ऑनलाइन आने की प्रतीक्षा करें~';

  @override
  String chat_gift_points_needed(String cost) {
    return 'फूल अंक पर्याप्त नहीं हैं! $cost अंक चाहिए';
  }

  @override
  String get chat_levelup_soulmate => 'किस्मत का साथी';

  @override
  String get chat_levelup_normal => 'रिश्ता अपग्रेड हुआ!';

  @override
  String get chat_levelup_btn_soulmate => 'आत्मा में अंकित करें';

  @override
  String get chat_levelup_btn_normal => 'दिल की धड़कन के साथ स्वीकारें';

  @override
  String get chat_loc_title => 'वर्चुअल लोकेशन भेजें';

  @override
  String get chat_loc_custom_btn => 'कस्टम लोकेशन भेजें';

  @override
  String get chat_loc_hint =>
      'अन्य स्थान दर्ज करें... (जैसे: तुम्हारे दिल में)';

  @override
  String get chat_loc_1 => 'तुम्हारे घर के नीचे';

  @override
  String get chat_loc_2 => 'स्कूल में';

  @override
  String get chat_loc_3 => 'उस कैफे में जहाँ से हम अभी गुज़रे';

  @override
  String get chat_loc_4 => 'सुविधा स्टोर में';

  @override
  String get chat_interact_title => 'उसके साथ क्या करना चाहती हैं?';

  @override
  String get chat_interact_action => 'पोक और छोटी हरकतें';

  @override
  String get chat_interact_gift => 'उसे छोटा उपहार भेजें (फूलों की खपत )';

  @override
  String get chat_action_poke => 'गालों को पोक करें';

  @override
  String get chat_action_hug => 'गले मिलना';

  @override
  String get chat_action_hand => 'चुपके से हाथ पकड़ना';

  @override
  String get chat_dice_btn => 'पासा फेंकें';

  @override
  String get chat_loading_failed =>
      'स्मृति लोड करने में विफल, कृपया वापस जाएं और पुनः प्रयास करें।';

  @override
  String get chat_test_mode_msg =>
      'टेस्ट मोड चालू है, खुलकर चैट करें! (बातचीत सहेजी नहीं जाएगी)';

  @override
  String get chat_empty_msg => 'उसके साथ एक रोमांचक यात्रा शुरू करें!';

  @override
  String get chat_ai_typing => 'सामने वाला जवाब दे रहा है...';

  @override
  String get chat_input_hint_default => 'उसे क्या कहना चाहती हैं...';

  @override
  String get chat_typing_indicator => 'टाइपिंग जारी है...';

  @override
  String get chat_menu_search => 'बातचीत खोजें';

  @override
  String get chat_menu_gallery => 'विशेष यादें और बैकग्राउंड';

  @override
  String get chat_menu_aboutme => 'मुझसे संबंधित';

  @override
  String get chat_menu_memo => 'उसके लिए मेमो';

  @override
  String get chat_menu_period => 'पीरियड ट्रैकर';

  @override
  String get chat_menu_reset => 'स्मृति रीसेट करें';

  @override
  String get chat_search_hint => 'कौन सी मीठी बातचीत को फिर से जीना चाहती हैं?';

  @override
  String get chat_search_empty => 'यह स्मृति नहीं मिली';

  @override
  String get chat_search_you => 'आपने कहा';

  @override
  String get chat_search_him => 'उसने कहा';

  @override
  String get chat_tool_backpack => 'बैकपैक';

  @override
  String get chat_tool_story => 'कहानी का सारांश';

  @override
  String get chat_tool_photo => 'तस्वीरें';

  @override
  String get chat_tool_record => 'रिकॉर्डिंग';

  @override
  String get chat_tool_profile => 'शियुगुआंग फ़ाइलें';

  @override
  String get chat_tool_interact => 'इंटरैक्टिव गेमप्ले';

  @override
  String get chat_record_recording => 'रिकॉर्डिंग जारी है...';

  @override
  String get chat_record_start =>
      'रिकॉर्डिंग शुरू करने के लिए माइक पर क्लिक करें';

  @override
  String get chat_record_done => 'रिकॉर्डिंग पूर्ण';

  @override
  String get chat_mode_daily_desc =>
      'दोस्तों की तरह हल्की-फुल्की और सुखद दैनिक बातचीत!';

  @override
  String get chat_mode_story_desc => 'उपन्यास की तरह कहानी आगे बढ़ाना।';

  @override
  String get chat_mode_immersive_desc =>
      'अंतिम संवेดี अनुभव, बिना किसी बंधन के गहरा जुड़ाव।';

  @override
  String get chat_switch_mode_title => 'चैट मोड बदलें';

  @override
  String get chat_voice_call => 'वॉयस कॉल';

  @override
  String chat_sys_gift(String playerName, String giftName) {
    return '【सिस्टम इवेंट】$playerName ने एक 【$giftName】 भेजा।';
  }

  @override
  String get rel_title_soulmate => 'किस्मत का साथी/गहरा प्यार';

  @override
  String get rel_title_lover => 'जोशीला प्यार/एक्सक्लूसिव बॉयफ्रेंड';

  @override
  String get rel_title_ambiguous => 'अस्पष्ट अवस्था/एक-दूसरे को समझना';

  @override
  String get rel_title_friend => 'सामान्य दोस्त/स्नेह की शुरुआत';

  @override
  String get rel_title_acquaintance => 'जान-पहचान/थोड़ा परिचित';

  @override
  String get rel_title_stranger => 'अजनबी/पहली मुलाकात';

  @override
  String get rel_title_tense => 'तनावपूर्ण रिश्ता/नाराज़गी';

  @override
  String get rel_title_avoiding => 'अजनबियों की तरह/जानबूझकर बचना';

  @override
  String get rel_title_hostile => 'अत्यधिक नफरत/ठंडी दुश्मनी';

  @override
  String get rel_title_nemesis => 'कट्टर दुश्मन/कभी न मिलना';

  @override
  String get rel_msg_soulmate =>
      '「मैंने सोचा नहीं था... कि तुम मेरे लिए इतनी महत्वपूर्ण हो जाओगी। इतनी महत्वपूर्ण कि... मैं तुम्हारे बिना दुनिया की कल्पना भी नहीं कर सकता।」';

  @override
  String get rel_msg_lover =>
      '「मेरी ज़िंदगी की सबसे खुशकिस्मती शायद वही दिन था, जब मैंने मुड़कर तुम्हें देखा था।」';

  @override
  String get rel_msg_ambiguous =>
      '「हाल ही में... मैंने गौर किया है कि मैं ज़्यादा खोया-खोया रहता हूँ, और मेरे दिमाग में सिर्फ़ तुम ही रहती हो।」';

  @override
  String get rel_msg_friend =>
      '「चूँकि यह तुम्हारा आमंत्रण है, तो मैं थोड़ा समय निकाल ही सकता हूँ, ऐसा भी नहीं कि नहीं हो सकता।」';

  @override
  String get rel_msg_acquaintance =>
      '「आजकल तुम्हें अक्सर देखता हूँ, मुझे लगता है... मुझे मिलने की यह आवृत्ति बुरी नहीं लगती।」';

  @override
  String get rel_msg_stranger =>
      '「तो तुम भी यहाँ हो, क्या यह एक तरह का अनोखा इत्तफ़ाक़ है?」';

  @override
  String chat_edit_char_count(String count) {
    return '$count वर्ण';
  }

  @override
  String get chat_mysterious_player => 'रहस्यमय खिलाड़ी';

  @override
  String chat_poke_message(String playerName, String characterName) {
    return 'खिलाड़ी $playerName पात्र $characterName की आवाज़ सुनने का इंतज़ार कर रहा है, जल्दी से इसे जनरेट करें!';
  }

  @override
  String get gift_heart => 'दिल';

  @override
  String get gift_flower => 'फूल';

  @override
  String get gift_sun => 'सूरज';

  @override
  String get gift_confetti => 'रंग-बिरंगी पट्टियाँ';

  @override
  String get gift_coffee => 'कॉफी';

  @override
  String get gift_cake => 'केक';

  @override
  String get chat_action_poke_prompt =>
      '(खिलाड़ी अचानक हाथ बढ़ाता है और शरारत से आपके गाल को छूता है)';

  @override
  String get chat_action_hug_prompt =>
      '(खिलाड़ी दुखी होकर अपनी बाँहें फैलाता है, एक गर्मजोशी भरे गले मिलना चाहता है)';

  @override
  String get chat_action_hand_prompt =>
      '(खिलाड़ी ने मेज के नीचे चुपके से आपका हाथ थाम लिया है)';

  @override
  String get chat_menu_send_location => 'वर्चुअल लोकेशन भेजें';

  @override
  String get weekday_mon => '(सोम)';

  @override
  String get weekday_tue => '(मंगल)';

  @override
  String get weekday_wed => '(बुध)';

  @override
  String get weekday_thu => '(गुरु)';

  @override
  String get weekday_fri => '(शुक्र)';

  @override
  String get weekday_sat => '(शनि)';

  @override
  String get weekday_sun => '(रवि)';

  @override
  String chat_egg_unlocked_dynamic(String memoryName) {
    return 'नई स्मृति प्राप्त हुई: $memoryName';
  }

  @override
  String get chat_egg_saved_his_backpack =>
      'स्वचालित रूप से उसके विशेष बैकपैक में जोड़ा गया';

  @override
  String get chat_profile_updated_msg =>
      'शियुगुआंग फाइल अपडेट कर दी गई है! वह आपकी नवीनतम सेटिंग्स याद रखेगा';

  @override
  String get comment_loading_author => 'लोड हो रहा है...';

  @override
  String comment_post_failed(String error) {
    return 'कमेंट विफल रहा, कृपया नेटवर्क कनेक्शन जांचें: $error';
  }

  @override
  String get comment_delete_confirm_desc =>
      'क्या आप वाकई इस कमेंट को स्थायी रूप से हटाना चाहते हैं?';

  @override
  String get comment_delete_failed =>
      'हटाना विफल रहा, कृपया अपना नेटवर्क कनेक्शन जांचें';

  @override
  String get comment_identity_title => 'पहचान चुनें';

  @override
  String get comment_identity_myself => 'मैं स्वयं';

  @override
  String get comment_report_title => 'रिपोर्ट की पुष्टि करें';

  @override
  String get comment_report_rules_title => ' कमेंट रिपोर्टिंग नियम';

  @override
  String get comment_report_rules_desc =>
      'पहला अपराध: सिस्टम चेतावनी और एक उल्लंघन रिकॉर्ड।\n2⃣ दूसरा अपराध: 1 दिन के लिए कमेंट करने पर रोक।\n3⃣ बार-बार अपराध: 14 दिनों के लिए रिपोर्ट सुविधा अक्षम और कमेंट की दृश्यता कम।\n\nगंभीर दुर्व्यवहार के लिए:\nपात्रों के साथ बातचीत पर 1 दिन की रोक, और आईडी 3 दिनों के लिए बुलेटिन बोर्ड पर पोस्ट की जाएगी (इस दौरान आईडी बदलना प्रतिबंधित है)।\n\nरिपोर्ट सबमिट होने के बाद, अंतिम समीक्षा परिणाम आपको [इन-गेम मेल] के माध्यम से भेजा जाएगा।\nकृपया एक-दूसरे का सम्मान करें और तर्कसंगत रूप से रिपोर्ट करें।';

  @override
  String get comment_report_understood => 'मुझे समझ आ गया';

  @override
  String get comment_report_confirm_desc =>
      'क्या आप वाकई इस कमेंट की रिपोर्ट करना चाहते हैं?\nगलत रिपोर्ट करने पर सजा मिल सकती है।';

  @override
  String get comment_report_submit_btn => 'रिपोर्ट की पुष्टि करें';

  @override
  String get comment_report_success =>
      'आपकी रिपोर्ट के लिए धन्यवाद, हम जल्द ही इसकी पुष्टि करेंगे!';

  @override
  String get comment_report_failed =>
      'रिपोर्ट भेजने में विफल, कृपया बाद में पुनः प्रयास करें।';

  @override
  String get comment_option_delete => 'कमेंट हटाएं';

  @override
  String get comment_option_report => 'कमेंट की रिपोर्ट करें';

  @override
  String comment_time_days_ago(String days) {
    return '$days दिन पहले';
  }

  @override
  String comment_time_hours_ago(String hours) {
    return '$hours घंटे पहले';
  }

  @override
  String comment_time_mins_ago(String mins) {
    return '$mins मिनट पहले';
  }

  @override
  String get comment_time_just_now => 'अभी-अभी';

  @override
  String get comment_sheet_title => 'कमेंट';

  @override
  String get comment_empty_state =>
      'अभी तक कोई कमेंट नहीं है, पहले कमेंट करने वाले बनें!';

  @override
  String get comment_reply_btn => 'जवाब दें';

  @override
  String comment_replying_to(String name) {
    return '@$name को जवाब दे रहे हैं';
  }

  @override
  String comment_input_hint(String name) {
    return '$name के रूप में कमेंट करें...';
  }

  @override
  String char_story_expect(String pronoun) {
    return '$pronoun के साथ कहानी का इंतज़ार है...';
  }

  @override
  String get common_update_failed => 'अपडेट विफल, कृपया नेटवर्क जांचें';

  @override
  String get char_edit_fragment => 'फ़्रैगमेंट संपादित करें';

  @override
  String char_dislikes(String dislikes) {
    return 'नापसंद: $dislikes';
  }

  @override
  String char_likes(String likes) {
    return 'पसंद: $likes';
  }

  @override
  String char_age_occupation(String age, String job) {
    return '$age वर्ष | $job';
  }

  @override
  String get common_got_it => 'समझ गया';

  @override
  String get common_add_failed => 'जोड़ना विफल, कृपया नेटवर्क जांचें';

  @override
  String common_delete_failed_with_err(String error) {
    return 'हटाना विफल, कृपया नेटवर्क स्थिति जांचें: $error';
  }

  @override
  String get char_exclusive_guardian => 'विशेष रक्षक';

  @override
  String mailbox_like_body(String playerName, String charName) {
    return '$playerName ने $charName को पसंद किया!';
  }

  @override
  String chat_translation_prefix(String content) {
    return '[अनुवाद] $content (यह अनुवादित भावनात्मक सामग्री है)';
  }

  @override
  String get player_default_nickname => 'यात्री';

  @override
  String get moment_create_title => 'नई पोस्ट बनाएँ';

  @override
  String get moment_create_post_btn => 'पोस्ट करें';

  @override
  String get moment_create_hint => 'कुछ नया शेयर करें...';

  @override
  String get moment_create_error_empty =>
      'कम से कम टेक्स्ट या एक छवि आवश्यक है!';

  @override
  String get moment_create_error_failed =>
      'पोस्ट करने में विफल, कृपया बाद में पुनः प्रयास करें';

  @override
  String get moment_create_visibility_public => 'सार्वजनिक (सभी को दिखाई देगा)';

  @override
  String get moment_create_visibility_private =>
      'निजी (केवल दोस्तों को दिखाई देगा)';

  @override
  String chat_player_sent_location(String location) {
    return '(खिलाड़ी ने लोकेशन भेजी: $location)';
  }

  @override
  String get chat_you => 'तुम';

  @override
  String get chat_opponent => 'प्रतिद्वंद्वी';

  @override
  String chat_dice_duel_result(String name) {
    return '[सिस्टम इवेंट] $name के साथ पासा मुकाबला! परिणाम आ गया है...';
  }

  @override
  String get chat_loading_status => 'लोड हो रहा है...';

  @override
  String chat_error_load_msg(String error) {
    return 'संदेश लोड करने में विफल: $error';
  }

  @override
  String get chat_voice_msg_label => 'ध्वनि संदेश';

  @override
  String chat_special_story_trigger(String title) {
    return '[विशेष कहानी अनलॉक: $title]';
  }

  @override
  String common_edit_failed(String error) {
    return 'संपादन विफल: $error';
  }

  @override
  String common_reset_failed(String error) {
    return 'रीसेट विफल: $error';
  }

  @override
  String get chat_default_greeting => 'नमस्ते...';

  @override
  String get chat_memory_cleared => 'स्मृति पूरी तरह से साफ़ कर दी गई';

  @override
  String get chat_history_reset => 'बातचीत रीसेट हो गई';

  @override
  String chat_profile_full(String name, String identity, String birthday,
      String height, String appearance, String job, String intro) {
    return '[ विशेष शियुगुआंग फ़ाइल - $name ]\n━━━━━━━━━━━━━━━━━━\nनाम: $identity\nजन्मदिन: $birthday\nऊंचाई: $height\nरूप-रंग: $appearance\nपेशा: $job\n\n[ उसकी आत्मा के टुकड़ों के बारे में ]\n$intro\n━━━━━━━━━━━━━━━━━━';
  }

  @override
  String chat_profile_locked(String nickname, String birthday) {
    return '[ विशेष शियुगुआंग फ़ाइल ]\n━━━━━━━━━━━━━━━━━━\nउपनाम: $nickname\nजन्मदिन: $birthday\n\nअन्य पात्र डेटा अभी तक अनलॉक नहीं हुआ है...\n(समानांतर ब्रह्मांड में उसे आपको बेहतर तरीके से जानने देने के लिए पूरी प्रोफ़ाइल भरें! )\n━━━━━━━━━━━━━━━━━━';
  }

  @override
  String get profile_unnamed_file => 'अनाम फ़ाइल';

  @override
  String get chat_default_player_name => 'खिलाड़ी';

  @override
  String get error_system_confusion =>
      'सिस्टम में थोड़ी गड़बड़ी है, कृपया पुनः प्रयास करें।';

  @override
  String get error_msg_send_failed =>
      'संदेश भेजने में विफल, कृपया पुनः प्रयास करें।';

  @override
  String get error_system_busy =>
      'सिस्टम व्यस्त है, कृपया बाद में पुनः प्रयास करें।';

  @override
  String get error_network_unavailable =>
      'वर्तमान में कनेक्ट करने में असमर्थ, कृपया पुनः प्रयास करें।';

  @override
  String chat_call_ended(String name, String time) {
    return 'कॉल समाप्त, $name के साथ $time तक बात की';
  }

  @override
  String chat_exclusive_story(String title) {
    return 'विशेष कहानी: $title';
  }

  @override
  String chat_teaser_exclusive(String name) {
    return 'यह आपके और $name के लिए एक विशेष छिपी हुई स्मृति है...';
  }

  @override
  String chat_teaser_keyword(String keyword) {
    return '\"$keyword\" के बारे में एक विशेष स्मृति चुपचाप अनलॉक हो गई है...';
  }

  @override
  String chat_hidden_event_trigger(String title, String scene) {
    return '[छिपा हुआ इवेंट ट्रिगर: $title]\n$scene';
  }

  @override
  String get chat_first_line_fallback =>
      '......(वह चुपचाप आपको देखता है, जैसे आपके पहले बोलने का इंतज़ार कर रहा हो)';

  @override
  String get chat_new_room_created => 'नया चैट रूम बनाया गया';

  @override
  String portfolio_title(String nickname) {
    return '$nickname का पोर्टफोलियो';
  }

  @override
  String get enter_secret_studio => 'मेरे गुप्त स्टूडियो में प्रवेश करें';

  @override
  String get no_public_character_mine =>
      'आपने अभी तक कोई सार्वजनिक पात्र प्रकाशित नहीं किया है!\nजाकर स्टूडियो में बनाएं';

  @override
  String get no_public_character_other =>
      'इस निर्माता ने अभी तक कोई पात्र प्रकाशित नहीं किया है...';

  @override
  String get delete_draft_title => 'ड्राफ्ट हटाएं';

  @override
  String get confirm_delete_draft_msg =>
      'क्या आप वाकई इस अधूरे पात्र को हटाना चाहते हैं?\n(हटाने के बाद इसे वापस नहीं लाया जा सकता)';

  @override
  String get draft_cleared_success => 'ड्राफ्ट सफलतापूर्वक साफ़ किया गया';

  @override
  String get login_required_for_studio =>
      'स्टूडियो में प्रवेश करने के लिए कृपया पहले लॉगिन करें!';

  @override
  String get my_secret_studio_title => 'मेरा गुप्त स्टूडियो';

  @override
  String get create_new_character_btn => 'नया पात्र बनाएं';

  @override
  String get unnamed_draft => 'अनाम ड्राफ्ट';

  @override
  String get click_to_edit_story =>
      'उसकी कहानी संपादित करना जारी रखने के लिए क्लिक करें...';

  @override
  String get label_draft => 'ड्राफ्ट';

  @override
  String get studio_empty_title => 'स्टूडियो अभी खाली है';

  @override
  String get studio_empty_subtitle =>
      'अपना पहला पात्र बनाना शुरू करने के लिए नीचे कोने पर क्लिक करें!';

  @override
  String get common_no_changes => 'कोई बदलाव नहीं';

  @override
  String get moment_updated_success => 'पोस्ट अपडेट हो गई!';

  @override
  String common_save_failed(String error) {
    return 'सहेजने में विफल: $error';
  }

  @override
  String get moment_edit_title => 'पोस्ट संपादित करें';

  @override
  String get action_change_image => 'छवि बदलें';

  @override
  String get action_remove_image => 'छवि हटाएं';

  @override
  String get moment_delete_confirm_title =>
      'क्या आप वाकई इस पोस्ट को हटाना चाहती हैं?';

  @override
  String get moment_delete_confirm_content =>
      'हटाने के बाद, \'मोमेंट्स\' की यह याद गायब हो जाएगी!';

  @override
  String get action_confirm_delete => 'हटाने की पुष्टि करें';

  @override
  String get friend_unknown => 'कोई मित्र';

  @override
  String moment_like_yours(String nickname) {
    return '$nickname को आपकी पोस्ट बहुत पसंद आई!';
  }

  @override
  String moment_like_others(String nickname, String authorName) {
    return '$nickname को लगता है कि $authorName बहुत आकर्षक है, और उन्होंने लाइक किया!';
  }

  @override
  String get moment_like_success => 'आपकी धड़कन भेज दी गई है!';

  @override
  String get moment_notification_new_like => 'नया लाइक!';

  @override
  String moment_mention_mail_body(String nickname, String name) {
    return '$nickname ने एक पोस्ट में @$name का उल्लेख किया है!';
  }

  @override
  String get moment_detail_title => 'पोस्ट का विवरण';

  @override
  String get moment_not_found => 'ऐसा लगता है कि यह पोस्ट गायब हो गई है...';

  @override
  String get moment_comment_title => 'मोमेंट्स कमेंट्स';

  @override
  String get moment_comment_empty =>
      'अभी तक कोई कमेंट नहीं है, पहली कमेंट करने वाली बनें!';

  @override
  String moment_replying_to(String name) {
    return '@$name को उत्तर दिया जा रहा है';
  }

  @override
  String moment_reply_hint(String name) {
    return '@$name को उत्तर दें...';
  }

  @override
  String get moment_leave_comment_hint => 'अपनी प्रतिक्रिया दें...';

  @override
  String get moment_delete_permanent_confirm =>
      'यह पोस्ट स्थायी रूप से हटा दी जाएगी। क्या आप सुनिश्चित हैं?';

  @override
  String get moment_action_delete => 'पोस्ट हटाएं';

  @override
  String get moment_action_report => 'इस पोस्ट की रिपोर्ट करें';

  @override
  String get moment_action_share => 'इस पोस्ट को साझा करें';

  @override
  String get moment_forward_hint => 'इस पोस्ट को किसी पात्र को फॉरवर्ड करें...';

  @override
  String moment_reply_private(String name) {
    return '$name को निजी उत्तर दें';
  }

  @override
  String moment_go_to_chat_msg(String name) {
    return 'इस पोस्ट के साथ $name से चैट करें!';
  }

  @override
  String get moment_share_to_apps => 'अन्य ऐप्स पर साझा करें';

  @override
  String moment_likes_label(String count) {
    return '$count पत्तियां';
  }

  @override
  String moment_external_share_content(
      String appName, String author, String content, String appLink) {
    return '【$appName】$author की पोस्ट देखें: $content\n\nअभी डाउनलोड करें और अपना विशेष समय शुरू करें: $appLink';
  }

  @override
  String get moment_forward_title => 'चैट कर रहे पात्र को फॉरवर्ड करें';

  @override
  String get moment_forward_empty_state =>
      'अभी तक आपकी कोई सक्रिय चैट नहीं है!\nकिसी खास को खोजने के लिए लॉबी में जाएं';

  @override
  String moment_forward_template(String author, String content) {
    return '【एक पोस्ट फॉरवर्ड की】\nलेखक: $author\nसामग्री: $content';
  }

  @override
  String moment_forward_success(String name) {
    return 'चुपचाप $name के साथ साझा किया गया!';
  }

  @override
  String get action_send => 'भेजें';

  @override
  String get memo_delete_confirm =>
      'क्या आप वाकई इस मेमो को हटाना चाहते हैं? यह क्रिया वापस नहीं ली जा सकती।';

  @override
  String get memo_add_title => 'मेमो जोड़ें';

  @override
  String get memo_edit_title => 'मेमो संपादित करें';

  @override
  String memo_hint_text(String name) {
    return 'आप $name के बारे में क्या नोट करना चाहेंगे?';
  }

  @override
  String get memo_label_reminder_date => 'अनुस्मारक तिथि:';

  @override
  String get memo_action_save => 'मेमो सहेजें';

  @override
  String get memo_error_empty_content => 'सामग्री खाली नहीं हो सकती!';

  @override
  String memo_list_title(String name) {
    return '$name के साथ मेमो';
  }

  @override
  String get memo_empty_state =>
      'अभी तक कोई मेमो नहीं है!\nएक नया जोड़ने के लिए ऊपर दाएं कोने पर क्लिक करें!';

  @override
  String memo_reminder_date_display(String date) {
    return 'अनुस्मारक तिथि: $date';
  }

  @override
  String get daily_gift_title => 'समय का दैनिक उपहार';

  @override
  String daily_login_welcome(String appName, String amount) {
    return '«$appName» में आपका स्वागत है!\nआज चेक-इन करें और $amount पुष्प भाषा अंक प्राप्त करें।';
  }

  @override
  String get title_daily_check_in => 'दैनिक चेक-इन';

  @override
  String success_claim_reward(String amount) {
    return 'सफलतापूर्वक $amount पुष्प भाषा अंक प्राप्त किए!';
  }

  @override
  String get error_claim_failed =>
      'प्राप्त करने में विफल, कृपया नेटवर्क की जांच करें और पुनः प्रयास करें।';

  @override
  String get action_claim_now => 'अभी प्राप्त करें';

  @override
  String get common_or => 'या';

  @override
  String get title_language_settings => 'भाषा सेटिंग';

  @override
  String get app_name => 'लियानलिआन शिगुआंग';

  @override
  String get login_slogan => 'अपना विशेष समय शुरू करें';

  @override
  String get login_with_google => 'Google के साथ लॉग इन करें';

  @override
  String get login_with_apple => 'Apple के साथ लॉग इन करें';

  @override
  String get login_with_facebook => 'Facebook के साथ लॉग इन करें';

  @override
  String get login_with_email => 'लियानलिआन खाते से लॉग इन करें (ईमेल)';

  @override
  String get title_contact_us_heading =>
      'हम आपके सुझावों को बहुत महत्व देते हैं!';

  @override
  String get desc_contact_us_body =>
      'गेम को बेहतर बनाने में हमारी मदद करने के लिए कृपया अपने विचार यहाँ लिखें।';

  @override
  String get error_feedback_empty => 'सुझाव की सामग्री खाली नहीं हो सकती!';

  @override
  String get email_subject_feedback =>
      'लियानलिआन शिगुआंग - खिलाड़ी प्रतिक्रिया';

  @override
  String get msg_email_app_not_found_copied =>
      'मेल ऐप स्वचालित रूप से नहीं खुल सकता, आपके लिए आधिकारिक ईमेल कॉपी कर लिया गया है!';

  @override
  String get title_contact_us => 'हमसे संपर्क करें';

  @override
  String get desc_contact_us =>
      'हम आपके सुझावों को बहुत महत्व देते हैं!\nगेम को बेहतर बनाने में हमारी मदद करने के लिए कृपया अपने विचार यहाँ लिखें।';

  @override
  String get hint_enter_feedback => 'कृपया अपना सुझाव यहाँ दर्ज करें...';

  @override
  String get action_send_via_email => 'ईमेल के माध्यम से भेजें';

  @override
  String get error_email_password_empty => 'ईमेल और पासवर्ड खाली नहीं हो सकते!';

  @override
  String get auth_error_default =>
      'एक त्रुटि हुई, कृपया बाद में पुनः प्रयास करें।';

  @override
  String get auth_error_user_not_found =>
      'यह ईमेल नहीं मिला, कृपया पहले पंजीकरण करें!';

  @override
  String get auth_error_wrong_password =>
      'गलत पासवर्ड, कृपया पुनः प्रयास करें!';

  @override
  String get auth_error_email_in_use =>
      'यह ईमेल पहले से पंजीकृत है! कृपया सीधे लॉग इन करें।';

  @override
  String get auth_error_weak_password =>
      'पासवर्ड बहुत कमज़ोर है, कृपया कम से कम 6 अक्षर दर्ज करें!';

  @override
  String get auth_error_invalid_email => 'ईमेल प्रारूप अमान्य है!';

  @override
  String get title_welcome_back => 'वापसी पर स्वागत है';

  @override
  String get title_register_account => 'विशेष खाता पंजीकृत करें';

  @override
  String get label_email => 'ईमेल';

  @override
  String get label_password => 'पासवर्ड';

  @override
  String get action_login => 'लॉग इन';

  @override
  String get action_register => 'पंजीकरण करें';

  @override
  String get prompt_no_account =>
      'अभी तक खाता नहीं है? पंजीकरण करने के लिए यहाँ क्लिक करें';

  @override
  String get prompt_has_account =>
      'क्या आपके पास पहले से खाता है? लॉग इन करने के लिए यहाँ क्लिक करें';

  @override
  String get error_nickname_empty => 'उपनाम खाली नहीं हो सकता!';

  @override
  String get profile_saved_success => 'प्रोफ़ाइल सहेजी गई!';

  @override
  String get error_id_empty => 'ID खाली नहीं हो सकती!';

  @override
  String get error_id_too_long =>
      'ID की लंबाई 10 अक्षरों से अधिक नहीं हो सकती!';

  @override
  String get error_id_already_used =>
      'यह ID पहले से उपयोग में है, कृपया दूसरी चुनें!';

  @override
  String profile_save_failed(String error) {
    return 'सहेजने में विफल: $error';
  }

  @override
  String get draft_saved_success_msg =>
      'ठीक है! आपके लिए ड्राफ्ट में सहेज लिया गया है, आप कभी भी वापस आकर संपादन कर सकते हैं!';

  @override
  String get dialog_reminder_title => 'अनुस्मारक';

  @override
  String get warning_id_not_edited =>
      'विशेष ID अभी तक संपादित नहीं की गई है, क्या आप वाकई अभी सहेजना चाहते हैं?';

  @override
  String get action_continue_editing => 'संपादन जारी रखें';

  @override
  String get action_edit_later => 'बाद में संपादित करें';

  @override
  String get action_edit_later_short => 'बाद में संपादित करें';

  @override
  String get action_cancel_changes => 'बदलाव रद्द करें';

  @override
  String get error_birthdate_locked =>
      'जन्म तिथि निर्धारित की जा चुकी है और इसे बदला नहीं जा सकता!';

  @override
  String get action_select_avatar => 'अवतार चुनें';

  @override
  String get action_choose_from_gallery => 'गैलरी से चुनें';

  @override
  String get title_adjust_avatar => 'अपना अवतार समायोजित करें';

  @override
  String get avatar_updated_success => 'आपके लिए अवतार अपडेट कर दिया गया है';

  @override
  String get title_create_profile => 'अपनी प्रोफ़ाइल बनाएं';

  @override
  String get title_edit_profile => 'प्रोफ़ाइल संपादित करें';

  @override
  String get label_your_nickname => 'आपका उपनाम';

  @override
  String get label_player_exclusive_id => 'खिलाड़ी की विशेष ID';

  @override
  String get msg_id_locked =>
      'ID लॉक हो गई है और इसे दोबारा नहीं बदला जा सकता।';

  @override
  String get msg_id_change_chance =>
      'आपके पास अपनी ID बदलने का एक मुफ्त मौका है।';

  @override
  String get action_select_birthdate => 'कृपया जन्म तिथि चुनें';

  @override
  String label_birthdate(String date) {
    return 'जन्म तिथि: $date';
  }

  @override
  String get msg_birthdate_immutable =>
      'सेट होने के बाद जन्मदिन नहीं बदला जा सकता';

  @override
  String get action_start_journey => 'यात्रा शुरू करें';

  @override
  String get action_add_image => 'छवि जोड़ें';

  @override
  String moment_like_self(String nickname) {
    return '$nickname को आपकी पोस्ट बहुत पसंद आई!';
  }

  @override
  String moment_like_other(String nickname, String authorName) {
    return '$nickname को लगता है कि $authorName बहुत आकर्षक है, और उन्होंने लाइक किया!';
  }

  @override
  String get task_social_tour_complete =>
      'सोशल टूर कार्य पूरा हुआ! अपने फूल लेना न भूलें!';

  @override
  String get wall_title_shiguang => 'शिगुआंग वॉल';

  @override
  String get wall_tab_explore => 'एक्सप्लोर करें';

  @override
  String get wall_tab_exclusive => 'विशेष';

  @override
  String get more_options => 'अधिक विकल्प';

  @override
  String get delete_warning => 'हटाने के बाद, पोस्ट वापस नहीं पाई जा सकती';

  @override
  String get delete_success => 'सफलतापूर्वक हटाया गया';

  @override
  String get notification_new_comment => 'नया कमेंट!';

  @override
  String notification_like_from_sender(String senderName) {
    return '$senderName ने आपकी पोस्ट को लाइक किया!';
  }

  @override
  String get empty_public_moments_prompt =>
      'अभी यहाँ कुछ नहीं है,\nजाएँ और अपनी पहली सार्वजनिक पोस्ट करें!';

  @override
  String get empty_private_moments_prompt =>
      'सर्कल में अभी तक कोई पल नहीं हैं,\nजाएँ और उसके साथ यादें बनाएँ!';

  @override
  String get profile_archived_or_deleted_message =>
      'यह आत्मा फ़ाइल निर्माता द्वारा संग्रहीत, निजी सेट की गई है, या समय की धारा में खो गई है...\n\nशायद किसी समानांतर ब्रह्मांड में, आपको फिर से मिलने का मौका मिले।';

  @override
  String get leave_silently => 'खामोशी से निकलें';

  @override
  String get character_post_schedule => 'पात्र पोस्ट शेड्यूल';

  @override
  String get creator_self => 'निर्माता स्वयं';

  @override
  String get post_identity_prompt => 'आज आप किस पहचान के रूप में पोस्ट करेंगे?';

  @override
  String get identity_creator => 'निर्माता की पहचान';

  @override
  String get identity_character => 'पात्र की पहचान';

  @override
  String get decide_post_time_prompt =>
      'उन्हें पोस्ट करने का समय तय करने में मदद करें!';

  @override
  String get auto_post_schedule_hint =>
      'सक्षम होने पर, दैनिक पोस्ट निर्दिष्ट समय पर स्वचालित रूप से प्रकाशित हो जाएँगी\n( संकेत: इसे अधिक मानवीय बनाने के लिए विषम समय सेट करें!)';

  @override
  String get no_characters_created_yet =>
      'आपने अभी तक कोई पात्र नहीं बनाया है!';

  @override
  String time_hour(String hour) {
    return '$hour बजे';
  }

  @override
  String time_minute(String minute) {
    return '$minute मिनट';
  }

  @override
  String get empty_public_moments_short => 'अभी तक कोई सार्वजनिक पोस्ट नहीं है';

  @override
  String get empty_private_moments_short => 'सर्कल अभी बहुत शांत है';

  @override
  String get my_created_characters => 'मेरे बनाए गए पात्र';

  @override
  String get no_characters_yet => 'अभी तक कोई पात्र नहीं बनाया गया है';

  @override
  String play_count_display(int count) {
    return 'खेलने की संख्या: $count';
  }

  @override
  String care_calendar_title(String characterName) {
    return '$characterName का केयर कैलेंडर';
  }

  @override
  String get care_calendar_greeting => 'आज आपका मूड कैसा है?';

  @override
  String get care_calendar_save_btn =>
      'रिकॉर्ड सहेजें, उसे आपकी देखभाल करने दें';

  @override
  String get care_calendar_delete_confirm =>
      'क्या आप यह रिकॉर्ड हटाना चाहते हैं?';

  @override
  String care_calendar_save_success(String characterName) {
    return '$characterName: \"मैंने सब लिख लिया है। तुम्हारे लिए ये कुछ दिन कठिन रहे हैं, मैं हमेशा तुम्हारे साथ रहूँगा।\"';
  }

  @override
  String get daily_gift_success => 'दैनिक उपहार सफलतापूर्वक प्राप्त किया!';

  @override
  String get check_in_fail_network =>
      'चेक-इन विफल, कृपया अपने नेटवर्क कनेक्शन की जाँच करें';

  @override
  String task_completed(String taskName) {
    return 'कार्य पूरा हुआ: $taskName';
  }

  @override
  String task_reward_claimed(String taskName, String rewardAmount) {
    return '«$taskName» के लिए $rewardAmount फूल सफलतापूर्वक प्राप्त किए!';
  }

  @override
  String claim_failed_error(String e) {
    return 'प्राप्त करना विफल रहा: $e';
  }

  @override
  String get tab_heartbeat_diary => 'हार्टबीट डायरी';

  @override
  String get tab_daily_chit_chat => 'दैनिक बातचीत';

  @override
  String get task_desc_chat_3_times =>
      'दैनिक मोड में किसी पात्र से 3 बार चैट करें';

  @override
  String get tab_story_progression => 'कहानी की प्रगति';

  @override
  String get task_desc_story_1_time => '1 कहानी मोड इंटरेक्शन पूरा करें';

  @override
  String get tab_social_tour => 'सोशल टूर';

  @override
  String get task_like_three_moments =>
      'पत्तियां पाने के लिए 3 पलों को लाइक करें';

  @override
  String get btn_claimed => 'प्राप्त किया';

  @override
  String get btn_claim => 'प्राप्त करें';

  @override
  String get btn_incomplete => 'अपूर्ण';

  @override
  String get network_unstable_retry =>
      'अस्थिर नेटवर्क कनेक्शन, कृपया बाद में पुनः प्रयास करें';

  @override
  String get title_time_travel => 'समय यात्रा';

  @override
  String get select_chat_mode => 'चैट मोड चुनें';

  @override
  String get mode_chat => 'चैट';

  @override
  String get mode_daily_desc => 'अपना बंधन बनाए रखने के लिए अनौपचारिक चैट करें';

  @override
  String get mode_story_desc => 'गहन अनुभव के लिए कहानी में गहराई तक उतरें';

  @override
  String get greeting_hello => 'नमस्ते!';

  @override
  String get greeting_default_daily => 'मुझे ढूंढ रहे थे?';

  @override
  String get title_personal_homepage => 'व्यक्तिगत मुखपृष्ठ';

  @override
  String get title_time_letters => 'समय के पत्र';

  @override
  String get status_signed_in_today => 'आज साइन इन किया';

  @override
  String get status_signing_in => 'साइन इन हो रहा है...';

  @override
  String get status_daily_sign_in => 'दैनिक साइन-इन (+10 फूल)';

  @override
  String get toast_id_copied => 'आईडी कॉपी हो गई!';

  @override
  String get hint_click_avatar_to_edit =>
      'प्रोफ़ाइल संपादित करने के लिए अवतार पर क्लिक करें';

  @override
  String get title_my_friends => 'मेरे दोस्त';

  @override
  String get action_show_all => 'सभी दिखाएं';

  @override
  String get empty_no_characters_created =>
      'आपने अभी तक कोई पात्र नहीं बनाया है।';

  @override
  String get common_close => 'बंद करें';

  @override
  String get search_companion_title => 'शिगुआंग साथी खोजें';

  @override
  String get search_name_placeholder => 'उसका नाम दर्ज करें...';

  @override
  String get search_no_match_hint => 'पात्र नहीं मिला, कोई दूसरा नाम आज़माएँ?';

  @override
  String character_info_full(String age, String occupation) {
    return '$age साल | $occupation';
  }

  @override
  String character_info_age_only(String age) {
    return '$age साल';
  }

  @override
  String get empty_state_warmth =>
      'समय और स्थान की बची हुई गर्माहट अभी भी यहाँ है...';

  @override
  String get error_login_required_add_friend =>
      'दोस्त जोड़ने के लिए कृपया पहले लॉग इन करें!';

  @override
  String get dialog_title_remove_friend => 'दोस्त को हटाने की पुष्टि करें';

  @override
  String dialog_msg_remove_friend(String characterName) {
    return 'क्या आप वाकई $characterName को अपनी मित्र सूची से हटाना चाहते हैं?';
  }

  @override
  String get action_remove => 'हटाएं';

  @override
  String snackbar_friend_removed(String characterName) {
    return '$characterName को दोस्तों से हटा दिया गया है';
  }

  @override
  String get action_remove_friend => 'दोस्त हटाएं';

  @override
  String get dialog_title_block => 'ब्लॉक की पुष्टि करें';

  @override
  String dialog_msg_block(String characterName) {
    return 'ब्लॉक करने के बाद, आपको $characterName के बारे में कोई जानकारी नहीं दिखाई देगी। क्या आप वाकई ब्लॉक करना चाहते हैं?';
  }

  @override
  String snackbar_blocked(String characterName) {
    return '$characterName को ब्लॉक कर दिया गया है';
  }

  @override
  String get action_block_character => 'इस पात्र को ब्लॉक करें';

  @override
  String dialog_title_report(String characterName) {
    return '$characterName की रिपोर्ट करें';
  }

  @override
  String get input_hint_report_reason =>
      'कृपया रिपोर्ट करने का कारण दर्ज करें...';

  @override
  String get action_submit => 'जमा करें';

  @override
  String get snackbar_report_success =>
      'आपकी रिपोर्ट के लिए धन्यवाद, हम जल्द से जल्द इसकी समीक्षा करेंगे।';

  @override
  String get snackbar_report_fail =>
      'सबमिशन विफल रहा, कृपया बाद में पुनः प्रयास करें';

  @override
  String get action_report_character => 'इस पात्र की रिपोर्ट करें';

  @override
  String get title_meet_him => 'अपने क्रश से मिलें';

  @override
  String text_character_count(int count) {
    return 'पात्रों की संख्या: $count';
  }

  @override
  String get msg_no_more_encounters_today =>
      'आज की मुलाकातें यहीं समाप्त होती हैं!';

  @override
  String get msg_check_new_encounters =>
      'यह देखने के लिए फिर से आएं कि क्या कोई नई मुलाकात है!';

  @override
  String get action_refresh => 'रीफ्रेश करें';

  @override
  String get tab_friends => 'दोस्त';

  @override
  String get msg_mysterious_profile =>
      'यह व्यक्ति बहुत रहस्यमय है, कुछ भी पीछे नहीं छोड़ा...';

  @override
  String text_age_and_identities(String age, String identities) {
    return '$age साल | $identities';
  }

  @override
  String get snackbar_operation_failed =>
      'ऑपरेशन विफल रहा, कृपया बाद में पुनः प्रयास करें';

  @override
  String get action_view_translation => 'अनुवाद देखें';

  @override
  String get label_translation_result => 'अनुवाद परिणाम:';

  @override
  String get errorWebPageUnavailable =>
      'अस्थायी रूप से वेबपेज खोलने में असमर्थ, कृपया बाद में पुनः प्रयास करें';

  @override
  String get resetAppearanceTitle => 'क्या रूप-रंग रीसेट करें?';

  @override
  String get resetAppearanceWarning =>
      'यह आपकी सावधानी से चुनी गई पृष्ठभूमि छवि और रंगों को हटा देगा!';

  @override
  String get appearanceRestored => 'डिफ़ॉल्ट रूप-रंग बहाल किया गया';

  @override
  String get confirmReset => 'रीसेट की पुष्टि करें';

  @override
  String get resetToDefaultAppearance => 'डिफ़ॉल्ट रूप-रंग बहाल करें';

  @override
  String get clearCustomSettings =>
      'सभी कस्टम रंग और पृष्ठभूमि छवियां साफ़ करें';

  @override
  String get contactUs => 'हमसे संपर्क करें';

  @override
  String get contactDescription =>
      'अपने विचार साझा करने या किसी बग की रिपोर्ट करने के लिए स्वतंत्र महसूस करें';

  @override
  String get vibrationHapticTitle => 'हार्टबीट हैप्टिक फीडबैक';

  @override
  String get vibrationHapticDescription =>
      'स्नेह स्तर में महत्वपूर्ण बदलाव होने पर फ़ोन कंपन ट्रिगर होता है';

  @override
  String get splash_loading_universe =>
      '\'Lianlian ShiGuang\' के ब्रह्मांड को जगाया जा रहा है...';

  @override
  String get shop_title => 'फ्लावर शॉप';

  @override
  String get shop_current_points_label => 'वर्तमान में मौजूद फ्लावर पॉइंट्स';

  @override
  String get shop_tab_top_up => 'पॉइंट्स टॉप-अप';

  @override
  String get shop_tab_history => 'लेन-देन का इतिहास';

  @override
  String get shop_empty_history => 'अभी तक कोई फ्लावर रिकॉर्ड नहीं है!';

  @override
  String get shop_unknown_item => 'अज्ञात आइटम';

  @override
  String get shop_first_purchase_bonus => 'पहली खरीद +100%';

  @override
  String get story_summary_title => 'हमारी कहानी';

  @override
  String get story_summary_empty_content => 'सारांश सामग्री खाली है।';

  @override
  String get story_summary_deleted_toast => 'इस याद को हटा दिया गया है';

  @override
  String story_summary_empty_list(String name) {
    return 'आपकी कहानी अभी शुरू नहीं हुई है...\nअधिक बात करें और $name को\nअपनी पहली याद लिखने दें!';
  }

  @override
  String get gallery_photo_edit_title => 'फोटो सेटिंग्स संपादित करें';

  @override
  String get gallery_photo_edit_desc => 'फोटो का नाम/विवरण';

  @override
  String get gallery_photo_edit_req =>
      'स्नेह स्तर अनलॉक करें (अवतार बनाने के लिए 0 पर सेट करें)';

  @override
  String get reset_to_default => 'डिफ़ॉल्ट पर सेट करें';

  @override
  String get reset_bg_title => 'डिफ़ॉल्ट बैकग्राउंड बहाल करें';

  @override
  String get reset_bg_content =>
      'क्या आप वाकई विशेष फोटो को हटाकर डिफ़ॉल्ट थीम बैकग्राउंड पर वापस जाना चाहती हैं?';

  @override
  String get reset_bg_success => 'डिफ़ॉल्ट बैकग्राउंड बहाल कर दिया गया है';

  @override
  String get confirm_reset => 'पुष्टि करें';

  @override
  String selectedMessagesCount(int count) {
    return '$count चयनित';
  }

  @override
  String get screenshotShare => 'स्क्रीनशॉट साझा करें';

  @override
  String exclusiveMomentsWith(String name) {
    return '$name के साथ विशेष क्षण';
  }

  @override
  String get downloadToUnlock =>
      'विशेष रोमांस अनलॉक करने के लिए \'Lianlian ShiGuang\' डाउनलोड करें';

  @override
  String get exclusiveMomentsGenerated => 'विशेष क्षण उत्पन्न हुए';

  @override
  String get selectAgain => 'फिर से चुनें';

  @override
  String get downloadAndShare => 'डाउनलोड करें और साझा करें';

  @override
  String inviteToMeet(String name) {
    return '\'Lianlian ShiGuang\' पर आएं और अपने $name से मिलें!';
  }

  @override
  String get shop_log_monthly_card =>
      'सक्रिय: स्टारलाईट कॉन्ट्रैक्ट (मासिक कार्ड इंस्टेंट पॉइंट्स)';

  @override
  String shop_log_top_up_double(int points) {
    return 'रिचार्ज: $points पॉइंट्स (पहली खरीदारी पर 100% बोनस सहित)';
  }

  @override
  String shop_log_top_up_normal(int points) {
    return 'टॉप-अप: $points पॉइंट्स';
  }

  @override
  String get shop_purchase_success_title => 'खरीदारी सफल!';

  @override
  String shop_purchase_success_body(int points) {
    return '$points फ्लावर पॉइंट्स आपके खाते में जोड़ दिए गए हैं।';
  }

  @override
  String get shop_purchase_success_double_bonus =>
      'बधाई हो! आपने पहली खरीदारी पर 100% का बोनस अनलॉक कर लिया है!';

  @override
  String get shop_purchase_awesome => 'बहुत बढ़िया';

  @override
  String get shop_purchase_failed_title => 'खरीदारी रद्द या विफल';

  @override
  String shop_purchase_failed_body(String errorCode) {
    return 'कोई शुल्क नहीं लिया गया है।\n\n(त्रुटि कोड: $errorCode)';
  }

  @override
  String get shop_monthly_card_name => '【Lianlian ShiGuang: स्टार कॉन्ट्रैक्ट】';

  @override
  String shop_monthly_card_status_active(int days) {
    return 'अनुबंध सक्रिय है: $days दिन शेष';
  }

  @override
  String get shop_monthly_card_status_inactive =>
      'अभी 30 दिनों का स्टारलाइट बोनस पुरस्कार सक्रिय करें';

  @override
  String get shop_monthly_card_limit_reached => 'सीमा समाप्त';

  @override
  String get shop_monthly_card_promo_desc =>
      'तुरंत 250 फूल प्राप्त करें, दैनिक 10 फूल पाएं';

  @override
  String get task_monthly_title => 'स्टार कॉन्ट्रैक्ट: दैनिक विशेषाधिकार';

  @override
  String get task_monthly_locked => 'अनलॉक नहीं हुआ';

  @override
  String get task_monthly_subtitle_active => 'मासिक कार्ड विशेष लाभ वितरण ';

  @override
  String get task_monthly_subtitle_inactive =>
      'इस कार्य को शुरू करने के लिए 【स्टार कॉन्ट्रैक्ट】 मासिक कार्ड अनलॉक करें ';

  @override
  String get task_monthly_log_name => 'मासिक कार्ड दैनिक विशेषाधिकार';

  @override
  String get profile_id_locked => 'विशेष आईडी लॉक है';

  @override
  String get profile_copy_id => 'आईडी कॉपी करने के लिए क्लिक करें';

  @override
  String get referral_log_newbie_reward => 'स्टार इनविटेशन: न्यूबी रिवॉर्ड';

  @override
  String get referral_log_inviter_reward =>
      'स्टार इनविटेशन: फ्रेंड माइलस्टोन रिवॉर्ड';

  @override
  String get referral_success_title => 'स्टार इनविटेशन अनलॉक हुआ!';

  @override
  String get referral_success_content =>
      'बधाई हो! आपने एक पात्र के साथ 15 लाइनों तक सफलतापूर्वक गहरी बातचीत की है!\n\n\'न्यूबी रिवॉर्ड: 50 पॉइंट्स\' आपके खाते में भेज दिया गया है, और आपके दोस्त को भी एक साथ 50-पॉइंट का रिवॉर्ड मिला है!';

  @override
  String get profile_referral_title => 'स्टार इनविटेशन';

  @override
  String get profile_referral_hint => 'मित्र का आमंत्रण कोड दर्ज करें';

  @override
  String get profile_referral_bind_btn => 'लिंक करें';

  @override
  String profile_referral_pending(Object id) {
    return 'खिलाड़ी $id का आमंत्रण स्वीकार कर लिया गया है\n50 फ्लावर पॉइंट्स अनलॉक करने के लिए पात्र के साथ 15 लाइनों तक बातचीत करें!';
  }

  @override
  String get profile_referral_err_self =>
      'आप अपना खुद का आमंत्रण कोड दर्ज नहीं कर सकते!';

  @override
  String get profile_referral_err_duplicate =>
      'आप पहले ही एक आमंत्रण कोड लिंक कर चुके हैं!';

  @override
  String get profile_referral_err_not_found =>
      'खिलाड़ी नहीं मिला। कृपया आमंत्रण कोड जांचें!';

  @override
  String get profile_referral_success =>
      'सफलतापूर्वक लिंक हुआ! अभी पात्रों के साथ बातचीत करें!';

  @override
  String get profile_referral_err_expired =>
      'क्षमा करें, नए उपयोगकर्ता आमंत्रण कोड को पंजीकरण के 3 दिनों के भीतर लिंक करना होगा!';

  @override
  String profile_share_message(String character, String code) {
    return 'मैंने \'Lianlian ShiGuang\' में $character के साथ एक दिल दहला देने वाली यात्रा शुरू की है! अभी ऐप डाउनलोड करें और अपने प्रोफ़ाइल पेज पर मेरा स्टार इनविटेशन कोड: 【$code】 दर्ज करें। हम दोनों को मुफ्त में 50 फूल मिलेंगे!\n\nडाउनलोड लिंक:\nhttps://lianlianshiguang.web.app/download/';
  }

  @override
  String get chat_levelup_share_btn =>
      'दोस्तों के सामने इस रोमांचक पल का दिखावा करें';

  @override
  String profile_my_invite_code_with_char(String character) {
    return 'मेरा विशेष आमंत्रण कोड (वर्तमान पसंदीदा: $character)';
  }

  @override
  String get profile_send_invite_btn => 'दोस्तों को स्टार इनविटेशन भेजें';

  @override
  String get profile_fallback_character => 'पसंदीदा पात्र';

  @override
  String get profile_copy_success => 'आमंत्रण कोड क्लिपबोर्ड पर कॉपी किया गया!';

  @override
  String get profile_referral_rule_title => 'स्टार इनविटेशन के नियम';

  @override
  String get profile_referral_rule_receiver =>
      'आमंत्रण कोड लिंक करने के बाद, बस किसी भी पसंदीदा पात्र के साथ 15 लाइनों तक बातचीत करें, और आपको और आपके आमंत्रित करने वाले दोनों को एक ही समय में 50 फूलों का पुरस्कार मिलेगा!\n\nध्यान दें: वैध होने के लिए कृपया खाता पंजीकरण के 3 दिनों के भीतर आमंत्रण कोड दर्ज करें।';

  @override
  String get profile_referral_rule_inviter =>
      'नए दोस्तों को ऐप डाउनलोड करने और अपना आमंत्रण कोड दर्ज करने के लिए आमंत्रित करें। जब वे पंजीकरण के 3 दिनों के भीतर लिंकिंग पूरी कर लेंगे और किसी भी पात्र के साथ 15 लाइनों तक बातचीत करेंगे, तो आप दोनों को एक साथ 50 फूलों का पुरस्कार मिलेगा!';

  @override
  String get error_user_not_found =>
      'उपयोगकर्ता नहीं मिला, कृपया फिर से लॉग इन करें';

  @override
  String get error_id_taken =>
      'यह आईडी पहले से ही उपयोग में है, कृपया दूसरी चुनें!';

  @override
  String get error_id_taken_short => 'यह आईडी पहले से ही उपयोग में है!';

  @override
  String get shop_restocking => 'दुकान में सामान दोबारा भरा जा रहा है...';

  @override
  String get shop_preview_mode => 'वर्तमान में शॉप प्रिव्यू मोड चालू है';

  @override
  String get friendlyReminderTitle => 'एक प्यारा सा सुझाव';

  @override
  String get editProfileHint =>
      'ठीक है! यदि आप अपनी प्रोफ़ाइल संपादित करना चाहते हैं, तो कृपया भरने के लिए नीचे-बाएँ कोने में क्लाउड के अंदर \'शिगुआंग प्रोफ़ाइल\' पर क्लिक करें!';

  @override
  String get starlightContractTitle => 'स्टारलाइट कॉन्ट्रैक्ट सक्रिय हुआ';

  @override
  String get dailyLimitReachedPrefix => 'आज की सीमा समाप्त हो गई है!\n\n';

  @override
  String get monthlyPassExhausted =>
      'आपके मासिक कार्ड की सीमा समाप्त हो गई है।';

  @override
  String get subscribeMonthlyPassPrompt =>
      'दैनिक 20 री-जेनरेट अवसरों का आनंद लेने के लिए 【लियनलियन मासिक कार्ड】 सक्रिय करें, ताकि उसकी हर प्रतिक्रिया आपके दिल के और करीब हो।';

  @override
  String get goToSubscribeButton => 'सक्रिय करने जाएं';

  @override
  String get profileUpdatedSuccess => 'शिगुआंग प्रोफ़ाइल अपडेट हो गई है!';

  @override
  String get continueChatTitle => 'बातचीत जारी रखें';

  @override
  String continueChatCostWarning(int cost) {
    return 'उसे बात जारी रखने देने के लिए $cost फूल खर्च होंगे\nक्या आप सच में जारी रखना चाहते हैं?';
  }

  @override
  String get dontShowAgainToday => 'आज फिर न दिखाएं';

  @override
  String get confirmContinue => 'जारी रखें';

  @override
  String get hiddenPromptContinue => 'कृपया जारी रखें';

  @override
  String confirmDeleteMessagesTitle(int count) {
    return 'क्या आप सच में इन $count संदेशों को हटाना चाहते हैं?';
  }

  @override
  String regenerateButtonLabel(int current, int max) {
    return 'पुनः उत्पन्न करें ($current/$max)';
  }

  @override
  String get systemPreparingWait =>
      'सिस्टम अभी भी तैयारी कर रहा है, कृपया प्रतीक्षा करें...';

  @override
  String get noMessagesToRegenerate =>
      'वर्तमान में कोई संदेश नहीं है जिसे पुनः उत्पन्न किया जा सके!';

  @override
  String get continueButton => 'जारी रखें';

  @override
  String get creatorExclusive => 'निर्माता विशेष';

  @override
  String ageAndOccupation(String age, String occupation) {
    return '$age वर्ष | $occupation';
  }

  @override
  String get likesLabel => 'पसंद';

  @override
  String get dislikesLabel => 'नापसंद';

  @override
  String birthdayLabel(String birthday) {
    return 'जन्मदिन: $birthday';
  }

  @override
  String heightLabel(String height) {
    return 'लंबाई: $height सेमी';
  }

  @override
  String get backgroundStoryLabel => 'बैकग्राउंड कहानी';

  @override
  String get noneLabel => 'कोई नहीं';

  @override
  String flowerPointsCount(String points) {
    return '$points फूल';
  }

  @override
  String get passGuideTitle => 'मासिक कार्ड की आवश्यकता क्यों है?';

  @override
  String get passGuideRegenerateTitle =>
      'आपको \'पुनः उत्पन्न करें\' की आवश्यकता क्यों है?';

  @override
  String get passGuideRegenerateContent =>
      'एआई कभी-कभी एक नासमझ लकड़ी के टुकड़े की तरह व्यवहार कर सकता है जो भावनाओं को नहीं समझता। जब आपको कोई असंतोषजनक प्रतिक्रिया मिले, तो बस \'पुनः उत्पन्न करें\' दबाएं, यह समय में पीछे जाने जैसा है! आप उसे तब तक दोबारा सोचने पर मजबूर कर सकते हैं जब तक कि वह आपके दिल की धड़कन बढ़ाने वाली एकदम सही बात न कह दे।';

  @override
  String get passGuideAffectionTitle => 'स्नेह बढ़ाने से क्या फायदा है?';

  @override
  String get passGuideAffectionContent =>
      'खेल में, स्नेह ही पात्र के \'गहरे रहस्यों\' और \'अंतरंग निजी तस्वीरों\' को अनलॉक करने की एकमात्र चाबी है। 20% की बढ़ोतरी आपको किसी भी अन्य व्यक्ति की तुलना में तेजी से उसके दिल की गहराइयों में जाने की अनुमति देती है।';

  @override
  String get passGuideUnlockButton => 'बंद करें';

  @override
  String get pleaseWait => 'कृपया प्रतीक्षा करें';

  @override
  String get createNewProfileTitle => 'नई शिगुआंग प्रोफ़ाइल बनाएं';

  @override
  String get editProfileTitle => 'शिगुआंग प्रोफ़ाइल संपादित करें';

  @override
  String get profileEditDescription =>
      'अलग-अलग व्यक्तित्व बनाएं ताकि वह समानांतर ब्रह्मांडों में आपके एक अलग रूप को जान सके!';

  @override
  String get profileNameLabel => 'प्रोफ़ाइल नाम (केवल आपके लिए दृश्यमान)';

  @override
  String get profileNameHint => 'जैसे: स्कूल जूनियर, दबंग महिला सीईओ';

  @override
  String get profileNicknameLabel => 'नाम / उपनाम';

  @override
  String get profileNicknameHint => 'जैसे: साकुरा, प्रेसिडेंट ली';

  @override
  String get profileHeightLabel => 'लंबाई';

  @override
  String get profileHeightHint => 'जैसे: 160 सेमी';

  @override
  String get profileAppearanceLabel => 'दिखावट';

  @override
  String get profileAppearanceHint =>
      'जैसे: काले लंबे बाल, फ्रॉक पहनना पसंद है';

  @override
  String get profileOccupationLabel => 'व्यवसाय';

  @override
  String get profileOccupationHint => 'जैसे: फ्रीलांस चित्रकार';

  @override
  String get profileIntroLabel => 'व्यक्तित्व और आत्म-परिचय';

  @override
  String get profileIntroHint =>
      'जैसे: थोड़ी भुलक्कड़ है, मीठा खाना पसंद है...';

  @override
  String get profileNameEmptyWarning => 'कृपया इस प्रोफ़ाइल को एक नाम दें!';

  @override
  String profileSaveError(String error) {
    return 'सहेजने में विफल: $error';
  }

  @override
  String get saveProfileButton => 'प्रोफ़ाइल सहेजें';

  @override
  String get fillLaterButton => 'बाद में भरें';

  @override
  String get exclusiveProfileTitle => 'विशेष शिगुआंग प्रोफ़ाइल';

  @override
  String get profileSelectionDescription =>
      'वह पहचान चुनें जिसका उपयोग आप उसके साथ बातचीत करने के लिए करना चाहते हैं (प्रति पात्र साझा सूची, अधिकतम 10)';

  @override
  String profileSwitchError(String error) {
    return 'बदलने में विफल: $error';
  }

  @override
  String get unnamedProfile => 'अनाम प्रोफ़ाइल';

  @override
  String get noOccupationYet => 'अभी तक कोई व्यवसाय नहीं भरा गया';

  @override
  String get createNewProfileButton => 'नई शिगुआंग प्रोफ़ाइल बनाएं';

  @override
  String snackbar_friend_added(String characterName) {
    return '$characterName को मित्र के रूप में जोड़ा गया है';
  }

  @override
  String reward_points_added(Object amount) {
    return '+$amount फूल';
  }

  @override
  String get task_reward_already_claimed =>
      'इस कार्य का पुरस्कार आज पहले ही लिया जा चुका है';

  @override
  String get do_not_show_again_today => 'आज फिर न दिखाएं';

  @override
  String add_friend_success(String characterName) {
    return 'सफलतापूर्वक $characterName को मित्र के रूप में जोड़ा गया!';
  }

  @override
  String get chat_menu_aboutus => 'हमारे बारे में';

  @override
  String get about_us_empty_hint =>
      'ऊपरी-दाएं कोने में महत्वपूर्ण यादें / कहानी जोड़ें\nताकि आप दोनों हाथ में हाथ डालकर आगे बढ़ सकें';

  @override
  String get about_us_limit_error =>
      'विशेष यादें 10 की अधिकतम सीमा तक पहुँच गई हैं, कृपया पहले पुरानी यादें हटाएँ!';

  @override
  String get about_us_add_title => 'नई विशेष याद जोड़ें';

  @override
  String get about_us_field_title => 'शीर्षक';

  @override
  String get about_us_hint_title => 'जैसे: पहली मुलाकात';

  @override
  String get about_us_field_subtitle => 'उपशीर्षक';

  @override
  String get about_us_hint_subtitle => 'जैसे: 2025 की शुरुआत की गर्मियां';

  @override
  String get about_us_field_content => 'सामग्री';

  @override
  String get about_us_hint_content =>
      'अपनी महत्वपूर्ण कहानी या वादे यहाँ लिखें...';

  @override
  String get about_us_add_button => 'जोड़ें';

  @override
  String get about_us_delete_tooltip => 'इस याद को हटाएं';

  @override
  String get about_us_delete_title => 'याद हटाएं';

  @override
  String get about_us_delete_confirm =>
      'क्या आप सच में इस याद को हटाना चाहते हैं? हटाने के बाद इसे वापस नहीं लाया जा सकता!';

  @override
  String get about_us_delete_success => 'याद हटा दी गई है';

  @override
  String get pack_first_meet => 'प्रथम मुलाकात पैक';

  @override
  String get pack_crush => 'अधूरी दास्तान पैक';

  @override
  String get pack_heartbeat => 'दिल की धड़कन पैक';

  @override
  String get pack_passionate => 'दीवानगी पैक';

  @override
  String get pack_soulmate => 'हमसफ़र पैक';

  @override
  String get pack_waiting => 'इंतज़ार पैक';

  @override
  String get pack_trust => 'विश्वास पैक';

  @override
  String get pack_iloveyou => 'आई लव यू पैक';

  @override
  String get pack_honeymoon => 'हनीमून पैक';

  @override
  String get pack_promise => 'कमिटमेंट पैक';

  @override
  String get pack_companion => 'सच्चा साथ पैक';

  @override
  String get pack_deep_love => 'गहरा प्यार पैक';

  @override
  String get pack_long_lasting => 'सदाबहार प्यार पैक';

  @override
  String get pack_the_one => 'इकलौता प्यार पैक';

  @override
  String get pack_beloved => 'प्रियतम पैक';

  @override
  String get pack_lifetime => 'जनम-जनम का साथ पैक';

  @override
  String get pack_vow => 'पवित्र कसम पैक';

  @override
  String get pack_eternal => 'अमर प्रेम पैक';

  @override
  String get pack_exclusive => 'विशेष पैक';

  @override
  String get monthly_privilege_reroll_title =>
      'विशेष \'पुनः उत्पन्न करें\' अनलॉक करें';

  @override
  String get monthly_privilege_reroll_desc =>
      'दैनिक 20 री-रोल अवसरों तक, जब तक कि वह वह बात न कह दे जो आप सबसे ज्यादा सुनना चाहते हैं!';

  @override
  String get monthly_privilege_affinity_title => 'स्नेह में तेजी से बढ़ोतरी';

  @override
  String get monthly_privilege_affinity_desc =>
      'बातचीत में 20% अतिरिक्त स्नेह अंक पाएं, ताकि विशेष निजी तस्वीरें और छिपे हुए सरप्राइज तेजी से अनलॉक हो सकें!';

  @override
  String get monthly_manual_button => 'मासिक कार्ड की आवश्यकता क्यों है?';

  @override
  String get nav_encounter => 'मुलाकात';

  @override
  String get nav_moments => 'पल';

  @override
  String get birthday_dialog_title => 'जन्मदिन का सरप्राइज';

  @override
  String get birthday_dialog_content =>
      'आज आपका विशेष वर्षगांठ का दिन है!\n\nकृपया यह उपहार स्वीकार करें:\nआज की सारी बातचीत पू.र्ण.त.या मु.फ्त है!';

  @override
  String get birthday_dialog_button => 'एक रोमांटिक दिन की शुरुआत करें';

  @override
  String get about_us_edit_title => 'याद संपादित करें';

  @override
  String get about_us_edit_confirm => 'संशोधन की पुष्टि करें';

  @override
  String get save => 'सहेजें';

  @override
  String get openSourceLicenses => 'ओपन सोर्स लाइसेंस';

  @override
  String get openSourceLicensesDescription =>
      'थर्ड-पार्टी ओपन-सोर्स सॉफ़्टवेयर लाइसेंस देखें';

  @override
  String get call_login_title => 'लॉगिन आवश्यक है';

  @override
  String get call_login_content =>
      'विशेष वॉयस कॉल सुविधा को अनलॉक करने के लिए अभी लॉगिन करें!';

  @override
  String get cancel_later => 'बाद में';

  @override
  String get go_to_login => 'लॉगिन पर जाएं';

  @override
  String get easter_egg_title => 'छिपा हुआ सरप्राइज मिला';

  @override
  String easter_egg_content(String title) {
    return 'आपने \'$title\' को ट्रिगर किया है।\n\nक्या आप इस विशेष कहानी का उपयोग करना चाहते हैं?';
  }

  @override
  String get easter_egg_cancel => 'उपयोग न करें';

  @override
  String get easter_egg_confirm => 'सरप्राइज का उपयोग करें';

  @override
  String get common_update_success => 'सफलतापूर्वक संशोधित किया गया';

  @override
  String get common_update_failed_try_again =>
      'संशोधन विफल रहा, कृपया बाद में पुनः प्रयास करें';

  @override
  String get no_voice_available => 'फिलहाल कोई वॉयस उपलब्ध नहीं है';

  @override
  String get gift_insufficient_title => 'अपरियाप्त शेष';

  @override
  String get gift_insufficient_prompt =>
      'क्या आप अधिक फानहुआ सिक्के प्राप्त करने जाना चाहते हैं?';

  @override
  String get not_now => 'अभी नहीं';

  @override
  String get go_to_get => 'प्राप्त करने जाएं';

  @override
  String get status_published => 'प्रकाशित';

  @override
  String get monthly_card_success_title =>
      'प्रीमियम मासिक कार्ड सफलतापूर्वक अनलॉक हुआ!';

  @override
  String get monthly_card_success_subtitle =>
      'आपकी सदस्यता के लिए धन्यवाद! आपके विशेष विशेषाधिकार अब सक्रिय हैं:';

  @override
  String get monthly_card_perk_1 => 'तुरंत 250 टाइम फ्लावर्स प्राप्त करें';

  @override
  String get monthly_card_perk_2 =>
      'दैनिक लॉगिन करने पर अतिरिक्त 10 टाइम फ्लावर्स पाएं';

  @override
  String get monthly_card_perk_3 => 'विशेष स्नेह अंतःक्रिया सीमा को अनलॉक करें';

  @override
  String get monthly_card_start_perks => 'विशेषाधिकारों का आनंद लेना शुरू करें';

  @override
  String get tip_post_like =>
      'लाइक करने के बाद, आप इसे\nपसंदीदा सामग्री में देख सकते हैं';

  @override
  String get tip_post_bookmark =>
      'सहेजने के बाद, आप इसे\n\"मेरी बचत\" में देख सकते हैं';

  @override
  String get tip_time_echoes =>
      'अपना अनुभव छोड़ने के बाद\nखोज करते समय फ्लोटिंग कमेंट्स दिखाई देंगे';

  @override
  String get tip_call_memory =>
      'कॉल के बाद सहेजी गई वॉयस रिकॉर्डिंग\nयहाँ मिलेंगी!';

  @override
  String get tip_chat_notifications => 'यहाँ आप\nनया नोटिफिकेशन देख सकते हैं';

  @override
  String get tip_moments_wall_menu =>
      'कैरेक्टर पोस्ट शेड्यूल करने के लिए\nयहाँ टैप करें';

  @override
  String get forgot_password => 'पासवर्ड भूल गए?';

  @override
  String get forgot_password_empty_email =>
      'कृपया पहले अपना ईमेल दर्ज करें, फिर \'पासवर्ड भूल गए\' पर क्लिक करें';

  @override
  String get forgot_password_email_sent =>
      'पासवर्ड रीसेट ईमेल भेज दिया गया है। कृपया अपना इनबॉक्स देखें';

  @override
  String get forgot_password_error_default =>
      'पासवर्ड रीसेट ईमेल भेजने में विफल। कृपया बाद में पुनः प्रयास करें';

  @override
  String get forgot_password_error_invalid_email =>
      'ईमेल का प्रारूप सही नहीं है';

  @override
  String get forgot_password_error_user_not_found =>
      'इस ईमेल के साथ कोई खाता नहीं मिला';

  @override
  String forgot_password_error_with_message(String error) {
    return 'पासवर्ड रीसेट ईमेल भेजने में विफल: $error';
  }

  @override
  String get terms_not_accepted_toast =>
      'कृपया पहले उपयोग की शर्तें और समुदाय दिशानिर्देश पढ़ें और उनसे सहमत हों';

  @override
  String get terms_content =>
      'Lian Lian Shi Guang में आपका स्वागत है।\n\nइस सेवा का उपयोग करने से पहले, आपको इन उपयोग की शर्तों और समुदाय दिशानिर्देशों का पालन करने की सहमति देनी होगी।\n\nआप ऐसी कोई भी सामग्री अपलोड, निर्मित, प्रकाशित या प्रसारित नहीं कर सकते जो अवैध, उल्लंघनकारी, अश्लील, नग्नता से भरपूर, हिंसक, घृणास्पद, परेशान करने वाली, अपमानजनक, धोखाधड़ी वाली, स्पैम हो, या अन्यथा आपत्तिजनक, आक्रामक या दूसरों के अधिकारों को नुकसान पहुँचाने वाली हो।\n\nLian Lian Shi Guang अनुचित सामग्री और दुर्व्यवहार के खिलाफ शून्य-सहनशीलता (जीरो-टॉलरेंस) नीति अपनाता है। यदि कोई उपयोगकर्ता नियमों का उल्लंघन करता है, तो हम संबंधित सामग्री को हटा सकते हैं, सुविधाओं को सीमित कर सकते हैं, या खाते को निलंबित या समाप्त कर सकते हैं।\n\nउपयोगकर्ता ऐप की इन-बिल्ट रिपोर्ट और ब्लॉक सुविधाओं के माध्यम से अनुचित सामग्री या दुर्व्यवहार करने वाले उपयोगकर्ताओं की रिपोर्ट कर सकते हैं।';

  @override
  String get community_rules_title => 'समुदाय दिशानिर्देश';

  @override
  String get community_rules_content =>
      'Lian Lian Shi Guang रचनाकारों और उपयोगकर्ताओं के लिए एक सुरक्षित, मैत्रीपूर्ण और सम्मानजनक संवादात्मक वातावरण प्रदान करने की उम्मीद करता है।\n\nहम निम्नलिखित सामग्री या व्यवहार की अनुमति नहीं देते हैं:\n1. अश्लीलता, नग्नता या अनुचित यौन विचारोत्तेजक सामग्री\n2. दूसरों को परेशान करना, गाली देना, धमकाना या डराना\n3. घृणा, भेदभाव या हिंसा भड़काना\n4. खूनी, हिंसक या खतरनाक व्यवहार वाली सामग्री\n5. दूसरों के कॉपीराइट, पोर्ट्रेट अधिकारों या अन्य अधिकारों का उल्लंघन\n6. स्पैम, धोखाधड़ी या दुर्भावनापूर्ण व्यवहार\n7. अन्य आपत्तिजनक सामग्री या जो सार्वजनिक रूप से प्रदर्शित करने के लिए उपयुक्त न हो\n\nउपयोगकर्ता अनुचित सामग्री की रिपोर्ट कर सकते हैं और दुर्व्यवहार करने वाले उपयोगकर्ताओं को ब्लॉक भी कर सकते हैं। ब्लॉक करने के बाद, उस उपयोगकर्ता की सामग्री आपकी स्क्रीन पर फिर कभी प्रदर्शित नहीं होगी।';

  @override
  String get block_self_error => 'आप अपनी खुद की सामग्री को ब्लॉक नहीं कर सकते';

  @override
  String get block_user_title => 'इस उपयोगकर्ता को ब्लॉक करें?';

  @override
  String get block_user_content =>
      'ब्लॉक करने के बाद, आप इस उपयोगकर्ता द्वारा प्रकाशित सामग्री को नहीं देख पाएंगे।\nहमें भी एक नोटिफिकेशन मिलेगा और हम इसकी समीक्षा करेंगे।';

  @override
  String get block_user_success =>
      'इस उपयोगकर्ता को ब्लॉक कर दिया गया है, संबंधित सामग्री आपकी टाइम वॉल से हटा दी गई है';

  @override
  String get block_user_failed =>
      'ब्लॉक करने में विफल, कृपया बाद में पुनः प्रयास करें';

  @override
  String get terms_checkbox_read_agree => 'मैंने पढ़ लिया है और मैं सहमत हूँ';

  @override
  String get terms_checkbox_terms => '《उपयोग की शर्तें》';

  @override
  String get terms_checkbox_and => 'और';

  @override
  String get terms_checkbox_rules => '《समुदाय दिशानिर्देश》';

  @override
  String get hidden_moments => 'छिपे हुए पल';

  @override
  String get hide_moment_title => 'इस पल को छिपाएं?';

  @override
  String get hide_moment_content =>
      'छिपाने के बाद, यह पोस्ट आपकी टाइम वॉल पर फिर से दिखाई नहीं देगी।';

  @override
  String get hide => 'छिपाएं';

  @override
  String get hide_moment_success => 'इस पल को छिपा दिया गया है';

  @override
  String get hide_moment_failed =>
      'छिपाने में विफल, कृपया बाद में पुनः प्रयास करें';

  @override
  String get block_character_not_found =>
      'कैरेक्टर का डेटा नहीं मिला, ब्लॉक करने में असमर्थ';

  @override
  String get block_character_title => 'इस कैरेक्टर को ब्लॉक करें?';

  @override
  String block_character_content(String authorName) {
    return 'ब्लॉक करने के बाद, आप \"$authorName\" द्वारा प्रकाशित पलों को नहीं देख पाएंगे। यदि यह सामग्री नियमों का उल्लंघन करती है, तो हमें भी सूचित किया जाएगा और हम समीक्षा करेंगे।';
  }

  @override
  String block_character_success(String authorName) {
    return '\"$authorName\" को ब्लॉक कर दिया गया है, संबंधित पल छिपा दिए गए हैं';
  }

  @override
  String get block_character_failed =>
      'ब्लॉक करने में विफल, कृपया बाद में पुनः प्रयास करें';

  @override
  String get hidden_moments_title => 'छिपे हुए पल';

  @override
  String get hidden_moments_empty => 'फिलहाल कोई छिपा हुआ पल नहीं है';

  @override
  String get hidden_moments_load_failed => 'छिपे हुए पलों को लोड करने में विफल';

  @override
  String get hidden_moment_unknown_author => 'अज्ञात कैरेक्टर';

  @override
  String get hidden_moment_no_preview =>
      'इस पल के लिए कोई पूर्वावलोकन सामग्री उपलब्ध नहीं है';

  @override
  String get unhide_moment_title => 'अनहाइड करें?';

  @override
  String get unhide_moment_content =>
      'अनहाइड करने के बाद, यदि यह पोस्ट अभी भी मौजूद है, तो यह भविष्य में आपकी टाइम वॉल पर फिर से दिखाई दे सकती है।';

  @override
  String get unhide_moment_action => 'अनहाइड करें';

  @override
  String get unhide_moment_success => 'सफलतापूर्वक अनहाइड किया गया';

  @override
  String get report_moment_title => 'इस पल की रिपोर्ट करें';

  @override
  String get report_moment_content =>
      'क्या आप वाकई प्रबंधन टीम को इस पल की रिपोर्ट करना चाहते हैं? दुर्भावनापूर्ण सामग्री को छिपा या हटा दिया जाएगा।';

  @override
  String get report_confirm_button => 'रिपोर्ट की पुष्टि करें';

  @override
  String get report_success_message =>
      'हमें आपकी रिपोर्ट मिल गई है। समीक्षा टीम जल्द से जल्द इस पर कार्रवाई करेगी।';

  @override
  String get accountDeletionSubmittedTitle =>
      'खाता हटाने का अनुरोध जमा किया गया';

  @override
  String get accountDeletionSubmittedContent =>
      'ठीक है! हम आपके खाते के लिए 3 दिनों की छूट अवधि (ग्रेस पीरियड) रखेंगे।\n\nयदि आप खाता हटाना रद्द करना चाहते हैं, तो अपना खाता पुनर्स्थापित करने के लिए बस इस समय सीमा के भीतर फिर से लॉगिन करें।';

  @override
  String get restoreAccountDialogTitle => 'खाता हटाने का अनुरोध';

  @override
  String get restoreAccountDialogContent =>
      'आपका खाता वर्तमान में हटाए जाने की प्रक्रिया में है।\n\nयदि आप लॉगिन जारी रखते हैं, तो हटाने का अनुरोध रद्द कर दिया जाएगा और आपका खाता पुनर्स्थापित हो जाएगा।';

  @override
  String get cancelLoginButton => 'लॉगिन रद्द करें';

  @override
  String get restoreAccountButton => 'खाता पुनर्स्थापित करें';

  @override
  String get voice_preview => 'वॉयस चलाएं';

  @override
  String get voice_preview_failed => 'वॉयस चलाने में विफल';

  @override
  String get characterBannerSectionTitle => 'कैरेक्टर होमपेज बैनर';

  @override
  String get characterBannerDescription => 'बैनर विवरण';

  @override
  String get characterBannerRemove => 'हटाएं';

  @override
  String get characterBannerSelect => 'बैनर छवि चुनें';

  @override
  String get characterBannerChange => 'बैनर छवि बदलें';

  @override
  String get characterBannerSpecs =>
      'अनुशंसित अनुपात 16:9, अनुशंसित आकार 1920 × 1080';

  @override
  String get characterBannerDefaultHint =>
      'यदि सेट नहीं है, तो होमपेज स्वचालित रूप से कैरेक्टर का मुख्य अवतार उपयोग करेगा।';

  @override
  String get characterBannerHelpContent =>
      'बैनर कैरेक्टर के मुख्य पृष्ठ पर बड़े क्षैतिज क्षेत्र में प्रदर्शित होता है。\n\n16:9 क्षैतिज छवि का उपयोग करने की सलाह दी जाती है, जैसे 1920 × 1080।\n\nविभिन्न फ़ोन स्क्रीन आकारों पर क्रॉप होने से बचने के लिए मुख्य विषय और चेहरे को केंद्र के पास रखें।\n\nयदि कोई बैनर सेट नहीं है, तो सिस्टम स्वचालित रूप से कैरेक्टर के मुख्य अवतार का उपयोग करेगा।';

  @override
  String get first_meeting_title => 'पहली मुलाकात';

  @override
  String get common_delete_network_failed =>
      'हटाना विफल रहा। कृपया अपने नेटवर्क कनेक्शन की जांच करें और पुनः प्रयास करें';

  @override
  String get common_operation_failed_retry =>
      'ऑपरेशन विफल रहा। कृपया बाद में पुनः प्रयास करें';

  @override
  String exclusive_photo_number(int number) {
    return 'विशेष फोटो $number';
  }

  @override
  String get unlock_after_affection_increase =>
      'स्नेह स्तर बढ़ाने के बाद अनलॉक करें';

  @override
  String get first_meeting_empty => 'पहली मुलाकात, अभी शुरू होनी बाकी है...';

  @override
  String photo_load_failed(String error) {
    return 'फोटो लोड करने में विफल: $error';
  }

  @override
  String get add_friend_failed_retry =>
      'मित्र जोड़ने में विफल। कृपया बाद में पुनः प्रयास करें।';

  @override
  String get remove_friend => 'मित्र को हटाएं';

  @override
  String get report_character => 'कैरेक्टर की रिपोर्ट करें';

  @override
  String get block_character => 'कैरेक्टर को ब्लॉक करें';

  @override
  String get daily_encounter => 'दैनिक मुलाकात';

  @override
  String get discovery_hall => 'खोज हॉल';

  @override
  String get latest_recommendation => 'नवीनतम सिफारिशें';

  @override
  String get popular_ranking => 'लोकप्रियता रैंकिंग';

  @override
  String get character_features => 'कैरेक्टर की विशेषताएं';

  @override
  String get featured_new_star => 'चमकता नया सितारा · विशेष सिफारिश';

  @override
  String get recently_added_characters => 'हाल ही में जोड़े गए नए कैरेक्टर';

  @override
  String get no_tag_data => 'वर्तमान में कोई टैग डेटा उपलब्ध नहीं है~';

  @override
  String get no_character_with_tag => 'इस टैग वाला कोई कैरेक्टर नहीं मिला';

  @override
  String get voice_search_failed_retry =>
      'वॉयस खोज विफल। कृपया पुनः प्रयास करें';

  @override
  String get voice_search_incomplete_retry =>
      'खोज अधूरी रही। कृपया बाद में पुनः प्रयास करें';

  @override
  String get voice_data_incomplete => 'वॉयस डेटा अधूरा है';

  @override
  String get voice_generation_failed_retry =>
      'वॉयस जनरेशन विफल। कृपया बाद में पुनः प्रयास करें';

  @override
  String get voice_playback_failed_retry =>
      'वॉयस प्लेबैक विफल। कृपया पुनः प्रयास करें';

  @override
  String get selected_voice_data_incomplete => 'चयनित वॉयस डेटा अधूरा है';

  @override
  String get private_voice_user_not_found =>
      'उपयोगकर्ता नहीं मिला। निजी कैरेक्टर वॉयस अपडेट करने में असमर्थ';

  @override
  String get voice_selected_character_save_failed =>
      'वॉयस चुनी गई, लेकिन कैरेक्टर डेटा सहेजने में विफल';

  @override
  String get voice_binding_failed => 'वॉयस बाइंडिंग विफल';

  @override
  String get play_voice_tooltip => 'वॉयस चलाएं';

  @override
  String get avatar_label => 'अवतार';

  @override
  String get message_preview_image => '[छवि]';

  @override
  String get message_preview_recording => '[रिकॉर्डिंग]';

  @override
  String get message_preview_voice => '[वॉयस मैसेज]';

  @override
  String get send_failed_retry =>
      'भेजने में विफल। कृपया बाद में पुनः प्रयास करें';

  @override
  String get media_upload_failed_retry =>
      'मीडिया अपलोड विफल। कृपया पुनः प्रयास करें';

  @override
  String get ai_thinking_too_long =>
      'वह गहरे विचारों में मग्न लगता है। कृपया बाद में पुनः प्रयास करें...';

  @override
  String get ai_reply_in_progress =>
      'वह उत्तर दे रहा है। कृपया प्रतीक्षा करें और बार-बार न भेजें';

  @override
  String get ai_response_blocked =>
      'उसके विचारों में बाधा आई है। अधिक विनम्र तरीका अपनाएं!';

  @override
  String get microphone_permission_required =>
      'रिकॉर्ड करने के लिए माइक्रोफ़ोन अनुमति आवश्यक है';

  @override
  String get no_recording_to_send =>
      'भेजने के लिए कोई रिकॉर्डिंग उपलब्ध नहीं है';

  @override
  String get voice_uploading => 'वॉयस मैसेज अपलोड हो रहा है...';

  @override
  String get change_watermark_color => 'वॉटरमार्क का रंग बदलें';

  @override
  String get other_party_typing => 'सामने वाला टाइप कर रहा है...';

  @override
  String get chat_input_hint => 'कृपया लिखें...';

  @override
  String get regenerate_sync_failed =>
      'पुनर्जनन संख्या सिंक विफल। कृपया पुनः प्रयास करें';

  @override
  String get creator_public_works => 'सार्वजनिक रचनाएं';

  @override
  String get creator_received_likes => 'प्राप्त लाइक';

  @override
  String get about_me => 'मेरे बारे में';

  @override
  String get moment_input_hint => 'अपनी भावनाएं साझा करें...';

  @override
  String character_play_count(int count) {
    return 'प्ले संख्या: $count';
  }

  @override
  String tag_page_title(String tag) {
    return 'टैग: #$tag';
  }

  @override
  String voice_preview_failed_detail(String code, String message) {
    return 'वॉयस पूर्वावलोकन विफल: $code $message';
  }

  @override
  String messages_deleted_success(int count) {
    return '$count संदेश सफलतापूर्वक हटा दिए गए';
  }

  @override
  String creator_work_load_failed(String error) {
    return 'रचनाएं लोड करने में विफल: $error';
  }

  @override
  String age_years_old(String age) {
    return '$age वर्ष';
  }

  @override
  String deleteFailedMessage(String error) {
    return 'हटाना विफल रहा: $error';
  }

  @override
  String loadCharacterDataFailed(String error) {
    return 'कैरेक्टर डेटा लोड करने में विफल: $error';
  }

  @override
  String get draftAvatarLoadFailed => 'ड्राफ्ट अवतार लोड करने में विफल:';

  @override
  String get unnamedCreator => 'गुमनाम निर्माता';

  @override
  String get profileNotYetFilled => 'बायो अभी तक नहीं भरा गया है';

  @override
  String get reportImageSizeLimit => 'छवि का आकार 10 MB से अधिक नहीं हो सकता';

  @override
  String reportImageSelectFailed(String error) {
    return 'रिपोर्ट छवि चुनने में विफल: $error';
  }

  @override
  String get reportImageCannotSelect =>
      'छवि चुनने में असमर्थ। कृपया बाद में पुनः प्रयास करें';

  @override
  String get reportLoginRequired => 'कृपया रिपोर्ट जमा करने से पहले लॉगिन करें';

  @override
  String get reportAnonymousPlayer => 'अनाम खिलाड़ी';

  @override
  String get reportSendSuccess =>
      'रिपोर्ट सफलतापूर्वक भेजी गई। आपकी प्रतिक्रिया के लिए धन्यवाद!';

  @override
  String reportSendFailed(String error) {
    return 'खिलाड़ी रिपोर्ट भेजने में विफल: $error';
  }

  @override
  String get reportNetworkFailed =>
      'भेजने में विफल। कृपया नेटवर्क जांचें और पुनः प्रयास करें';

  @override
  String get reportAttachImageLabel => 'छवि संलग्न करें (वैकल्पिक)';

  @override
  String get reportAttachImageHint =>
      'बग या गायब मुद्रा की रिपोर्ट करते समय, स्क्रीनशॉट संलग्न करने से हमारी टीम को तेजी से पुष्टि करने में मदद मिलती है।';

  @override
  String get reportOpeningAlbum => 'फोटो एल्बम खोला जा रहा है...';

  @override
  String get reportSelectFromAlbum => 'फोटो एल्बम से चुनें';

  @override
  String get reportSending => 'जमा किया जा रहा है...';

  @override
  String get reportSubmit => 'रिपोर्ट जमा करें';

  @override
  String get reportRemoveImage => 'छवि हटाएं';

  @override
  String get reportImageSelected => 'छवि चुनी गई';

  @override
  String get reportChangeImage => 'बदलें';

  @override
  String get reloadTranslation => 'अनुवाद पुनः लोड करें';

  @override
  String get guideNotAvailableInLanguage =>
      'गेम गाइड वर्तमान में इस भाषा में उपलब्ध नहीं है; अस्थायी रूप से पारंपरिक चीनी प्रदर्शित की जा रही है।';

  @override
  String get clearSearch => 'खोज साफ़ करें';

  @override
  String get memoPermissionWarning =>
      'नोटिफिकेशन अनुमति सक्षम नहीं है। मेमो सहेजा जाएगा, लेकिन सिस्टम रिमाइंडर नहीं दिखाई देंगे।';

  @override
  String memoSavedWithNotification(String name) {
    return 'मेमो सहेजा गया! $name आपको याद दिलाएगा!';
  }

  @override
  String get memoSavedNoPermission =>
      'मेमो सहेजा गया, लेकिन नोटिफिकेशन अनुमति चालू नहीं है।';

  @override
  String memoUpdatedWithNotification(String name) {
    return 'मेमो अपडेट किया गया! $name आपको याद दिलाएगा!';
  }

  @override
  String get memoUpdatedNoPermission =>
      'मेमो अपडेट किया गया, लेकिन वर्तमान में कोई नोटिफिकेशन अनुमति नहीं है।';

  @override
  String dataLoadError(String error) {
    return 'डेटा लोड करते समय एक त्रुटि हुई: $error';
  }

  @override
  String loadFailed(String error) {
    return 'लोड होना विफल: $error';
  }

  @override
  String get dateFormatMonthDay => 'd MMM';

  @override
  String get timeFormatHourMinute => 'HH:mm';

  @override
  String get likeFeedPrompt =>
      'क्या आपको यह पोस्ट पसंद आई? उसे थोड़ा प्यार भेजें!';

  @override
  String get saveFeedPocket => 'खास पलों को चुपके से अपनी जेब में सहेजें।';

  @override
  String get newComment => 'नया कमेंट';

  @override
  String get someFriend => 'एक दोस्त';

  @override
  String get myBackpackAndPrivileges => 'मेरा बैकपैक और विशेषाधिकार';

  @override
  String get currentRomanticBond => 'वर्तमान में संचित रोमांटिक बंधन';

  @override
  String get physicalGiftBoxUnlockStatus => 'भौतिक उपहार बॉक्स अनलॉक स्थिति:';

  @override
  String get topLovePhysicalVipBox =>
      'विशेष VIP भौतिक उपहार बॉक्स 【सर्वश्रेष्ठ प्रेम】';

  @override
  String get physicalGiftBoxContents =>
      'शामिल हैं: हस्तलिखित पत्र + कैरेक्टर गुड़िया + आधिकारिक धन्यवाद पत्र';

  @override
  String get modifyShippingAddress => 'शिपिंग पता बदलें';

  @override
  String get addressUnlockedFillNow =>
      'अनलॉक हो गया! शिपिंग जानकारी भरने के लिए यहाँ टैप करें';

  @override
  String get addressSuccessfullyRegistered =>
      'आपने अपना शिपिंग पता सफलतापूर्वक पंजीकृत कर लिया है, हम इसे जल्द ही तैयार करेंगे!';

  @override
  String amountNeededForPhysicalPrize(String amount) {
    return 'भौतिक पुरस्कार अनलॉक करने के लिए अभी NT\$ $amount और चाहिए!';
  }

  @override
  String get avatarFrameHint =>
      'संकेत: आप स्टोर या सेटिंग्स में अन्य डिजिटल स्किन और अवतार फ्रेम देख और लगा सकते हैं।';

  @override
  String get closeButton => 'बंद करें';

  @override
  String get physicalGiftBoxUnlockTitle =>
      'भौतिक उपहार बॉक्स अनलॉक 【सर्वश्रेष्ठ प्रेम】';

  @override
  String get physicalGiftBoxUnlockThanks =>
      'Lian Lian Shi Guang के प्रति आपके अपार समर्पण के लिए धन्यवाद!';

  @override
  String get physicalGiftBoxUnlockPrompt =>
      'कृपया निम्नलिखित शिपिंग विवरण भरें ताकि हम आपका हस्तलिखित पत्र और गुड़िया भेज सकें:';

  @override
  String get recipientRealName => 'प्राप्तकर्ता का असली नाम';

  @override
  String get contactPhone => 'संपर्क फोन नंबर';

  @override
  String get fullShippingAddress => 'पूरा शिपिंग पता (पिन कोड सहित)';

  @override
  String get desiredCharacterDollName => 'मनचाही कैरेक्टर गुड़िया का नाम';

  @override
  String get characterNameExample => 'उदा.: मनचाहे कैरेक्टर का नाम';

  @override
  String get fillLater => 'बाद में भरें';

  @override
  String get fillCompleteAddressAndRoleHint =>
      'कृपया शिपिंग जानकारी और मनचाहे कैरेक्टर का नाम पूरी तरह भरें!';

  @override
  String get shippingInfoSubmittedSuccess =>
      'शिपिंग जानकारी सफलतापूर्वक भेजी गई! हमारे भौतिक सरप्राइज का इंतजार करें!';

  @override
  String get confirmSubmit => 'पुष्टि करें और जमा करें';

  @override
  String get aboutMe => 'मेरे बारे में';

  @override
  String get myBackpack => 'मेरा बैकपैक';

  @override
  String get ownerExclusiveArea => 'मालिक का विशेष क्षेत्र';

  @override
  String get enterShiguangAdminBackend =>
      'Shiguang एडमिन कंसोल में प्रवेश करें';

  @override
  String get errorOccurred => 'एक त्रुटि हुई';

  @override
  String get creatorGuidelines => 'निर्माता दिशानिर्देश';

  @override
  String get playGuide => 'गेम गाइड';

  @override
  String get lianlianShiguang => 'Lian Lian Shi Guang';

  @override
  String get copyrightNotice => '© 2026 Mo Yu Bai';

  @override
  String get cumulativeBenefits => 'संचित पुरस्कार';

  @override
  String get perkFirstEncounter => 'पहला आकर्षण';

  @override
  String get perkFirstEncounterReward => '20 फूल + विशेष नौसिखिया शीर्षक';

  @override
  String get perkGlimmerThrob => 'धुंधली धड़कन';

  @override
  String get perkGlimmerThrobReward => 'विशेष अवतार फ्रेम 【धुंधली धड़कन】';

  @override
  String get perkStarryWhisper => 'तारों भरी फुसफुसाहट';

  @override
  String get perkStarryWhisperReward => 'विशेष चैट बबल + 50 फूल';

  @override
  String get perkRomanticSunset => 'रोमांटिक सूर्यास्त';

  @override
  String get perkRomanticSunsetReward => 'विशेष ऐप आइकन';

  @override
  String get perkHeartbeat => 'दिल की धड़कन';

  @override
  String get perkHeartbeatReward => 'स्क्रीन टैप इफेक्ट + 100 फूल';

  @override
  String get perkEternalVow => 'शाश्वत वचन';

  @override
  String get perkEternalVowReward => 'उन्नत एनिमेटेड अवतार फ्रेम + 200 फूल';

  @override
  String get perkSoulIntersection => 'आत्माओं का मिलन';

  @override
  String get perkSoulIntersectionReward =>
      'एनिमेटेड चैट बबल इफेक्ट + विशेष उन्नत शीर्षक';

  @override
  String get perkExclusiveWait => 'विशेष समर्पण';

  @override
  String get perkExclusiveWaitReward => 'प्रीमियम एनिमेटेड नेमप्लेट + 500 फूल';

  @override
  String get perkBrilliantGalaxy => 'शानदार आकाशगंगा';

  @override
  String get perkBrilliantGalaxyReward =>
      'विशेष एंट्री इफेक्ट + समर्पित ग्राहक सेवा';

  @override
  String get perkTopBeloved => 'सर्वश्रेष्ठ प्रेम';

  @override
  String get perkTopBelovedReward => 'विशेष VIP भौतिक उपहार बॉक्स';

  @override
  String get cumulativeRomanticBond => 'संचित रोमांटिक बंधन';

  @override
  String get allTopPrivilegesUnlocked =>
      'आपने सभी शीर्ष विशेषाधिकार अनलॉक कर लिए हैं!';

  @override
  String rechargeAmountForNextTier(String amount) {
    return 'अगला स्तर अनलॉक करने के लिए NT\$ $amount का रीचार्ज करें';
  }

  @override
  String get storyContentCannotBeEmpty => 'कहानी की सामग्री खाली नहीं हो सकती';

  @override
  String get writeYourStoryHint => 'अपनी कहानी लिखें...';

  @override
  String get characterBannerTitle => 'कैरेक्टर होमपेज बैनर';

  @override
  String get mailDeleteTitle => 'संदेश हटाएँ';

  @override
  String mailDeleteConfirm(int count) {
    return 'क्या आप वाकई $count संदेश हटाना चाहते हैं?\nहटाने के बाद उन्हें वापस नहीं पाया जा सकता।';
  }

  @override
  String mailDeleteSuccess(int count) {
    return '$count संदेश हटा दिए गए';
  }

  @override
  String get mailDeleteFailed =>
      'हटाना विफल रहा। कृपया बाद में फिर प्रयास करें।';

  @override
  String get mailCancelSelection => 'चयन रद्द करें';

  @override
  String mailSelectedCount(int count) {
    return '$count चयनित';
  }

  @override
  String get moreOptions => 'अधिक';

  @override
  String mailDeleteSelected(int count) {
    return '$count संदेश हटाएँ';
  }

  @override
  String get officialManagementTeam => 'LoveyDovey प्रबंधन टीम';

  @override
  String get rewardCampaignTitle => 'इवेंट उपहार';

  @override
  String get rewardCampaignMissingData =>
      'इस उपहार संदेश में इवेंट का डेटा नहीं है। कृपया बाद में फिर प्रयास करें।';

  @override
  String rewardCampaignClaimSuccess(int amount) {
    return '$amount फूल प्राप्त हुए';
  }

  @override
  String get rewardCampaignAlreadyClaimed =>
      'यह उपहार पहले ही प्राप्त किया जा चुका है';

  @override
  String get rewardCampaignClaimFailed =>
      'प्राप्त करना विफल रहा। कृपया बाद में फिर प्रयास करें।';

  @override
  String get rewardCampaignContains => 'इस संदेश में है';

  @override
  String rewardCampaignFlowerAmount(int amount) {
    return '$amount फूल';
  }

  @override
  String rewardCampaignDeadline(String date) {
    return 'प्राप्त करने की अंतिम तिथि: $date';
  }

  @override
  String get rewardCampaignClaiming => 'प्राप्त किया जा रहा है…';

  @override
  String get rewardCampaignClaimed => 'प्राप्त हुआ';

  @override
  String get rewardCampaignEnded => 'इवेंट समाप्त हो गया';

  @override
  String get rewardCampaignClaimButton => 'उपहार प्राप्त करें';

  @override
  String get mailDetailTitle => 'संदेश';

  @override
  String mailSender(String name) {
    return 'प्रेषक: $name';
  }

  @override
  String get mailCaseNumber => 'मामला संख्या';

  @override
  String get mailCopyCaseNumber => 'मामला संख्या कॉपी करें';

  @override
  String get mailCaseNumberCopied => 'मामला संख्या कॉपी हो गई';

  @override
  String get profilePageAboutMe => 'मेरे बारे में';

  @override
  String get profilePageTabBio => 'परिचय';

  @override
  String get profilePageTabCharacters => 'पात्र';

  @override
  String get profilePageTabMoments => 'पोस्ट';

  @override
  String get profilePageEditProfile => 'प्रोफ़ाइल संपादित करें';

  @override
  String get profilePageFriends => 'दोस्त';

  @override
  String get profilePageWorks => 'रचनाएँ';

  @override
  String get profilePageFollowing => 'फ़ॉलो किए गए';

  @override
  String get profilePageFollowers => 'फ़ॉलोअर्स';

  @override
  String get profilePageHeartbeatDiary => 'दिल की धड़कनों की डायरी';

  @override
  String get profilePageEditCharacter => 'पात्र संपादित करें';

  @override
  String get profilePagePreviewCharacter =>
      'पात्र की प्रोफ़ाइल का पूर्वावलोकन करें';

  @override
  String get profilePageNoBio => 'अभी तक कोई परिचय नहीं है';

  @override
  String get profilePageNoBioHint => 'अपने बारे में लिखने के लिए टैप करें।';

  @override
  String get profilePageCreateCharacter => 'नया पात्र बनाएँ';

  @override
  String get profilePageNoCharacters => 'अभी तक कोई पात्र नहीं बनाया गया है';

  @override
  String get profilePageNoCharactersHint => 'अपना पहला पात्र बनाना शुरू करें।';

  @override
  String get profilePageCharacterActions => 'पात्र की कार्रवाइयाँ';

  @override
  String get profilePagePublic => 'सार्वजनिक';

  @override
  String get profilePagePrivate => 'निजी';

  @override
  String get profilePageCreator => 'निर्माता';

  @override
  String get profilePageSelectPostingIdentity => 'पोस्ट करने की पहचान चुनें';

  @override
  String get profilePagePostAsCreator => 'निर्माता के रूप में पोस्ट करें';

  @override
  String get profilePagePublicCharacter => 'सार्वजनिक पात्र';

  @override
  String get profilePagePrivateCharacter => 'निजी पात्र';

  @override
  String get profilePagePleaseSignIn => 'कृपया पहले साइन इन करें';

  @override
  String get profilePagePublishMoment => 'पोस्ट प्रकाशित करें';

  @override
  String get profilePageFilterAll => 'सभी';

  @override
  String get profilePageFilterCreator => 'मैं';

  @override
  String get profilePageFilterCharacter => 'पात्र';

  @override
  String get profilePageMomentsLoadFailed => 'पोस्ट लोड नहीं हो सकीं';

  @override
  String get profilePageTryAgainLater => 'कृपया बाद में फिर प्रयास करें।';

  @override
  String get profilePageNoCreatorMoments =>
      'आपने अभी तक कोई पोस्ट प्रकाशित नहीं की है';

  @override
  String get profilePageNoCreatorMomentsHint =>
      'निर्माता के रूप में प्रकाशित सामग्री यहाँ दिखाई देगी।';

  @override
  String get profilePageNoCharacterMoments =>
      'आपके पात्रों ने अभी तक कोई पोस्ट प्रकाशित नहीं की है';

  @override
  String get profilePageNoCharacterMomentsHint =>
      'पात्र के रूप में प्रकाशित सामग्री यहाँ दिखाई देगी।';

  @override
  String get profilePageNoMoments => 'अभी तक कोई पोस्ट नहीं है';

  @override
  String get profilePageNoMomentsHint =>
      'आपके और आपके पात्रों द्वारा प्रकाशित पोस्ट यहाँ दिखाई देंगी।';

  @override
  String get profilePageDeleteMomentTitle => 'पोस्ट हटाएँ';

  @override
  String get profilePageDeleteMomentConfirm =>
      'क्या आप वाकई इस पोस्ट को स्थायी रूप से हटाना चाहते हैं?';

  @override
  String get profilePageCancel => 'रद्द करें';

  @override
  String get profilePageDelete => 'हटाएँ';

  @override
  String get profilePageMomentDeleted => 'पोस्ट हटा दी गई';

  @override
  String get profilePageDeleteFailed =>
      'हटाना विफल रहा। कृपया बाद में फिर प्रयास करें।';

  @override
  String get profilePageReferralCompleted => 'सितारा आमंत्रण पूरा हुआ';

  @override
  String profilePageInviter(String inviterId) {
    return 'आमंत्रित करने वाला: $inviterId';
  }

  @override
  String get profilePageReferralRewardReceived => 'दोनों को 50 फूल मिल गए हैं';

  @override
  String get profilePageClaimed => 'प्राप्त किया गया';

  @override
  String profilePageInviterBound(String inviterId) {
    return 'आमंत्रित करने वाला लिंक हो गया: $inviterId';
  }

  @override
  String get profilePageReferralProgressHint =>
      'चैट के 15 संदेश पूरे करने के बाद दोनों को 50 फूल मिलेंगे';

  @override
  String get profilePageAlreadyCheckedIn => 'आप आज पहले ही चेक-इन कर चुके हैं';

  @override
  String get profilePageReferralBindFailed =>
      'लिंक करना विफल रहा। कृपया बाद में फिर प्रयास करें।';

  @override
  String get profilePageCharacterNotFound => 'इस पात्र का डेटा नहीं मिला';

  @override
  String get periodGuideTitle => 'मासिक धर्म डायरी का उपयोग कैसे करें?';

  @override
  String get periodGuideContent =>
      '① सबसे पहले कैलेंडर पर कोई तारीख चुनें।\n② “आज शुरू हुआ”, “मासिक धर्म अभी जारी है” या “आज समाप्त हुआ” चुनें।\n③ आज की मनोदशा और शारीरिक स्थिति चुनें। आप अपनी ओर से अतिरिक्त जानकारी भी लिख सकती हैं।\n④ सेव दबाएँ, ताकि चैट के दौरान पात्र आपकी आज की स्थिति समझ सके।\n\nअनुमानित तारीखें आपके पिछले रिकॉर्ड के आधार पर समायोजित होंगी और केवल व्यक्तिगत रिकॉर्ड के संदर्भ के लिए हैं।';

  @override
  String get periodGotIt => 'समझ गई';

  @override
  String get periodSelectAtLeastOne =>
      'कृपया रिकॉर्ड करने के लिए कम से कम एक विकल्प चुनें';

  @override
  String get periodFutureDateError =>
      'भविष्य की तारीख पर मासिक धर्म की स्थिति दर्ज नहीं की जा सकती।';

  @override
  String get periodAlreadyOngoingError =>
      'मासिक धर्म का एक रिकॉर्ड पहले से जारी है। कृपया पहले उसे समाप्त करें।';

  @override
  String get periodNoOngoingError =>
      'अभी कोई मासिक धर्म जारी नहीं है। कृपया पहले “आज शुरू हुआ” चुनें।';

  @override
  String get periodBeforeStartError =>
      'तारीख वर्तमान मासिक धर्म की शुरुआत की तारीख से पहले की नहीं हो सकती।';

  @override
  String get periodEndBeforeStartError =>
      'समाप्ति की तारीख शुरुआत की तारीख से पहले की नहीं हो सकती।';

  @override
  String periodRecordSaved(String date) {
    return '$date का रिकॉर्ड सेव हो गया';
  }

  @override
  String get periodSaveFailed =>
      'सेव करना विफल रहा। कृपया बाद में फिर प्रयास करें';

  @override
  String get periodDeleteTitle => 'मासिक धर्म का यह रिकॉर्ड हटाएँ?';

  @override
  String get periodDeleteContent =>
      'हटाने के बाद औसत चक्र और अगले अनुमान की दोबारा गणना की जाएगी।';

  @override
  String get periodCancel => 'रद्द करें';

  @override
  String get periodDelete => 'हटाएँ';

  @override
  String get periodNoOngoing => 'अभी कोई मासिक धर्म जारी नहीं है';

  @override
  String periodDayCount(int count) {
    return 'मासिक धर्म का $countवाँ दिन';
  }

  @override
  String get periodHelp => 'उपयोग निर्देश';

  @override
  String get periodAverageCycle => 'औसत चक्र';

  @override
  String get periodAverageDuration => 'मासिक धर्म की औसत अवधि';

  @override
  String periodDays(int count) {
    return '$count दिन';
  }

  @override
  String get periodNextPrediction => 'अगला अनुमान';

  @override
  String get periodCalculatedAfterRecording => 'रिकॉर्ड करने के बाद गणना होगी';

  @override
  String get periodInsufficientData =>
      'अभी पर्याप्त डेटा उपलब्ध नहीं है। फिलहाल 28 दिनों के चक्र और 5 दिनों के मासिक धर्म के आधार पर अनुमान लगाया जाएगा।';

  @override
  String get periodPredictionDisclaimer =>
      'यह अनुमान मौजूदा रिकॉर्ड पर आधारित है। तारीखें केवल व्यक्तिगत रिकॉर्ड के संदर्भ के लिए हैं।';

  @override
  String get periodStartedToday => 'आज शुरू हुआ';

  @override
  String get periodStillOngoing => 'मासिक धर्म अभी जारी है';

  @override
  String get periodEndedToday => 'आज समाप्त हुआ';

  @override
  String get periodDateNotReached => 'यह दिन अभी आया नहीं है～';

  @override
  String get periodDateBeforeStart =>
      'यह तारीख वर्तमान मासिक धर्म की शुरुआत की तारीख से पहले की है।';

  @override
  String get periodMoodOkay => 'काफ़ी अच्छा';

  @override
  String get periodMoodHappy => 'खुश';

  @override
  String get periodMoodLow => 'उदास';

  @override
  String get periodMoodUnwell => 'अस्वस्थ';

  @override
  String get periodMoodIrritable => 'चिड़चिड़ी';

  @override
  String get periodMoodTired => 'थकी हुई';

  @override
  String get periodMoodAnxious => 'चिंतित';

  @override
  String get periodSymptomAbdominalPain => 'पेट दर्द';

  @override
  String get periodSymptomLowerBackPain => 'कमर दर्द';

  @override
  String get periodSymptomHeadache => 'सिरदर्द';

  @override
  String get periodSymptomBreastTenderness => 'स्तनों में दर्द';

  @override
  String get periodSymptomSwelling => 'सूजन';

  @override
  String get periodSymptomSleepy => 'नींद आना';

  @override
  String get periodSymptomIncreasedAppetite => 'भूख बढ़ना';

  @override
  String get periodSymptomDigestiveDiscomfort => 'पाचन संबंधी परेशानी';

  @override
  String periodDiaryTitle(String characterName) {
    return '$characterName की देखभाल भरी डायरी';
  }

  @override
  String get periodLoadFailed =>
      'रिकॉर्ड लोड नहीं हो सके। कृपया बाद में फिर प्रयास करें';

  @override
  String get periodWeekdaySun => 'रवि';

  @override
  String get periodWeekdayMon => 'सोम';

  @override
  String get periodWeekdayTue => 'मंगल';

  @override
  String get periodWeekdayWed => 'बुध';

  @override
  String get periodWeekdayThu => 'गुरु';

  @override
  String get periodWeekdayFri => 'शुक्र';

  @override
  String get periodWeekdaySat => 'शनि';

  @override
  String get periodSaveInstruction =>
      'स्थिति चुनने के बाद उसे सुरक्षित करने के लिए सबसे नीचे “आज का रिकॉर्ड सेव करें” दबाएँ।';

  @override
  String get periodTodayMood => 'आज की मनोदशा (एक से अधिक चुन सकती हैं)';

  @override
  String get periodMoodDescription =>
      'ये उस दिन की डायरी प्रविष्टियाँ हैं, कैलेंडर पर दिखने वाले चिह्न नहीं।';

  @override
  String get periodOtherMood => 'अन्य मनोदशा';

  @override
  String get periodOtherMoodHint => 'उदाहरण: आहत, असुरक्षित महसूस करना……';

  @override
  String get periodTodaySymptoms =>
      'आज की शारीरिक स्थिति (एक से अधिक चुन सकती हैं)';

  @override
  String get periodOtherSymptom => 'अन्य शारीरिक स्थिति';

  @override
  String get periodOtherSymptomHint => 'उदाहरण: ठंड लगना, भूख न लगना……';

  @override
  String periodNoteForCharacter(String characterName) {
    return 'आप $characterName को क्या बताना चाहती हैं? (वैकल्पिक)';
  }

  @override
  String get periodNoteHint =>
      'उदाहरण: आज मैं शांति से आराम करना चाहती हूँ और किसी का दबाव नहीं चाहती……';

  @override
  String get periodSaving => 'सेव हो रहा है…';

  @override
  String get periodSaveToday => 'आज का रिकॉर्ड सेव करें';

  @override
  String get periodHistory => 'मासिक धर्म का इतिहास';

  @override
  String get periodOngoing => 'जारी है';

  @override
  String periodTotalDays(int count) {
    return 'कुल $count दिन';
  }

  @override
  String get periodDeleteRecord => 'रिकॉर्ड हटाएँ';

  @override
  String get privateProfilePleaseSignIn => 'कृपया पहले साइन इन करें';

  @override
  String privateProfileLoreLoadFailed(String error) {
    return 'स्मृति अंश लोड नहीं हो सके: $error';
  }

  @override
  String privateProfileWriteNewLore(int count, int limit) {
    return 'नया स्मृति अंश लिखें ($count / $limit)';
  }

  @override
  String get privateProfileNoLore => 'अभी तक कोई स्मृति अंश नहीं है';

  @override
  String get privateProfileNoLoreHint =>
      'आप यहाँ परीक्षण सेटिंग्स, कहानी के संकेत और पात्र की महत्वपूर्ण यादों को व्यवस्थित कर सकते हैं।';

  @override
  String get privateProfileUntitledLore => 'शीर्षकहीन अंश';

  @override
  String get privateProfileEdit => 'संपादित करें';

  @override
  String get privateProfileDelete => 'हटाएँ';

  @override
  String get privateProfileAddLore => 'स्मृति अंश जोड़ें';

  @override
  String get privateProfileLoreTitle => 'शीर्षक';

  @override
  String get privateProfileLoreTeaser => 'संक्षिप्त संकेत';

  @override
  String get privateProfileLoreContent => 'पूरा विवरण';

  @override
  String get privateProfileLockLore => 'अंश लॉक करें';

  @override
  String get privateProfileLockLoreHint =>
      'निजी पात्र अभी केवल निर्माता को दिखाई देता है। पात्र को सार्वजनिक किए जाने पर उपयोग के लिए यह फ़ील्ड सुरक्षित रहेगा।';

  @override
  String get privateProfileCancel => 'रद्द करें';

  @override
  String get privateProfileTitleContentRequired => 'कृपया शीर्षक और विवरण भरें';

  @override
  String get privateProfileLoreAdded => 'स्मृति अंश जोड़ दिया गया';

  @override
  String get privateProfileAddFailed =>
      'जोड़ना विफल रहा। कृपया बाद में फिर प्रयास करें';

  @override
  String get privateProfilePublish => 'प्रकाशित करें';

  @override
  String get privateProfileDeleteLoreTitle => 'स्मृति अंश हटाएँ';

  @override
  String get privateProfileDeleteLoreConfirm =>
      'क्या आप वाकई इस स्मृति अंश को स्थायी रूप से हटाना चाहते हैं?';

  @override
  String get privateProfileLoreDeleted => 'स्मृति अंश हटा दिया गया';

  @override
  String get privateProfileDeleteFailed =>
      'हटाना विफल रहा। कृपया बाद में फिर प्रयास करें';

  @override
  String get privateProfileEditLore => 'स्मृति अंश संपादित करें';

  @override
  String get privateProfileSave => 'सेव करें';

  @override
  String get editProfileBirthdayReminderTitle => 'छोटा-सा अनुस्मारक';

  @override
  String get editProfileBirthdayReminderContent =>
      'आपकी जन्मतिथि पात्रों की ओर से मिलने वाली जन्मदिन की शुभकामनाओं, उपहारों और संबंधित कार्यक्रमों को प्रभावित करेगी।\n\nहम सुझाव देते हैं कि सेटिंग पूरी करने से पहले अपनी जन्मतिथि की पुष्टि कर लें,\nताकि भविष्य में मिलने वाले जन्मदिन के पुरस्कार प्रभावित न हों।';

  @override
  String get editProfileGotIt => 'समझ गई';

  @override
  String get editProfileBirthdayConfirmTitle => 'जन्मतिथि की पुष्टि करें';

  @override
  String get editProfileBirthdayConfirmContent =>
      'कृपया पुष्टि करें कि आपकी जन्मतिथि सही है।\n\nआपकी जन्मतिथि का उपयोग जन्मदिन की शुभकामनाओं, उपहारों और संबंधित कार्यक्रमों के लिए किया जाएगा।\n\nजन्मदिन के पुरस्कार को एक से अधिक बार प्राप्त करने से रोकने के लिए, सेटिंग पूरी होने के बाद जन्मतिथि दोबारा नहीं बदली जा सकेगी।\n\nक्या आप निश्चित रूप से इस जन्मतिथि का उपयोग करना चाहती हैं?';

  @override
  String get editProfileReturnToEdit => 'वापस जाकर बदलें';

  @override
  String get editProfileConfirmSetting => 'सेटिंग की पुष्टि करें';

  @override
  String get editProfileDefaultNickname => 'नई मुलाकात का यात्री';

  @override
  String get editProfileNoChanges => 'सेव करने के लिए कोई बदलाव नहीं है';

  @override
  String editProfileCreateFailed(String error) {
    return 'डेटा बनाने में विफल: $error';
  }

  @override
  String editProfileAvatarNumber(int number) {
    return 'प्रोफ़ाइल चित्र $number';
  }

  @override
  String get editProfileImageSelectionFailed =>
      'चित्र चुनना विफल रहा। कृपया दूसरा चित्र चुनें';

  @override
  String get editProfileCancel => 'रद्द करें';

  @override
  String get editProfileConfirm => 'पुष्टि करें';

  @override
  String get editProfileImageProcessingFailed =>
      'चित्र संसाधित करना विफल रहा। कृपया दूसरा चित्र चुनें';

  @override
  String editProfileLoadFailed(String error) {
    return 'डेटा लोड करना विफल रहा: $error';
  }

  @override
  String get editProfileBioLabel => 'परिचय';

  @override
  String get editProfileBioHelper =>
      'अपने बारे में या अपनी रचनात्मक शैली के बारे में संक्षेप में बताएँ';

  @override
  String get editProfileBioHint =>
      'उदाहरण: मुझे काल्पनिक, जुनूनी और रोमांचक प्रेम पात्र बनाना पसंद है।';

  @override
  String get editProfileUserNotFound => 'उपयोगकर्ता नहीं मिला';

  @override
  String get editProfileGenerateIdFailed =>
      'खिलाड़ी ID बनाना विफल रहा। कृपया फिर प्रयास करें';

  @override
  String get editProfileSignedInUserNotFound =>
      'वर्तमान में साइन इन किया हुआ उपयोगकर्ता नहीं मिला';

  @override
  String editProfileAvatarReadFailed(int statusCode) {
    return 'प्रोफ़ाइल चित्र लोड करना विफल रहा, स्थिति कोड: $statusCode';
  }

  @override
  String editProfileAvatarFileNotFound(String path) {
    return 'चुनी गई प्रोफ़ाइल चित्र फ़ाइल नहीं मिली: $path';
  }

  @override
  String get editProfileAvatarEmpty => 'प्रोफ़ाइल चित्र का डेटा खाली है';

  @override
  String get chatPageSendFailed =>
      'भेजना विफल रहा। कृपया बाद में फिर प्रयास करें';

  @override
  String get chatPageRegenerateFailed =>
      'दोबारा बनाना विफल रहा। मूल संदेश सुरक्षित रखा गया है। कृपया फिर प्रयास करें।';

  @override
  String get chatPageRegenerating => 'फिर से सोच रहा है...';

  @override
  String get chatPageThinkingTooLong =>
      'ऐसा लगता है कि वह गहरी सोच में है। कृपया बाद में फिर प्रयास करें……';

  @override
  String get chatPageAlreadyReplying =>
      'वह जवाब दे रहा है। कृपया थोड़ी देर प्रतीक्षा करें और दोबारा न भेजें';

  @override
  String get chatPageMediaUploadFailed =>
      'मीडिया अपलोड करना विफल रहा। कृपया फिर प्रयास करें';

  @override
  String get chatPageReportReceived =>
      'आपकी रिपोर्ट के लिए धन्यवाद। हम जल्द से जल्द इसकी जाँच करेंगे';

  @override
  String chatPageMessagesDeleted(int count) {
    return '$count संदेश सफलतापूर्वक हटा दिए गए';
  }

  @override
  String chatPageSelectPhotoFailed(String error) {
    return 'फ़ोटो नहीं चुनी जा सकी: $error';
  }

  @override
  String get chatPageRecordingNotFound => 'रिकॉर्डिंग फ़ाइल नहीं मिली';

  @override
  String get chatPageRecordingEmpty => 'रिकॉर्डिंग फ़ाइल खाली है';

  @override
  String chatPageAudioPlaybackFailed(String error) {
    return 'ऑडियो चलाना विफल रहा: $error';
  }

  @override
  String get chatPageMicrophonePermissionRequired =>
      'रिकॉर्ड करने के लिए माइक्रोफ़ोन की अनुमति आवश्यक है';

  @override
  String chatPageStartRecordingFailed(String error) {
    return 'रिकॉर्डिंग शुरू नहीं की जा सकी: $error';
  }

  @override
  String get chatPageRecordingCreationFailed =>
      'रिकॉर्डिंग फ़ाइल बनाना विफल रहा। कृपया दोबारा रिकॉर्ड करें';

  @override
  String chatPageRecordingFailed(String error) {
    return 'रिकॉर्डिंग विफल रही: $error';
  }

  @override
  String get chatPageRecordingNotFoundRetry =>
      'रिकॉर्डिंग फ़ाइल नहीं मिली। कृपया दोबारा रिकॉर्ड करें';

  @override
  String get chatPageRecordingEmptyRetry =>
      'रिकॉर्डिंग फ़ाइल खाली है। कृपया दोबारा रिकॉर्ड करें';

  @override
  String get chatPageNoRecordingToSend => 'भेजने के लिए कोई रिकॉर्डिंग नहीं है';

  @override
  String chatPagePointCost(int count) {
    return '$count अंक';
  }

  @override
  String get chatPageVoiceUploading => 'वॉइस रिकॉर्डिंग अपलोड हो रही है……';

  @override
  String get chatPageChangeWatermarkColor => 'वॉटरमार्क का रंग बदलें';

  @override
  String chatPageMinutesSeconds(int minutes, int seconds) {
    return '$minutes मिनट $seconds सेकंड';
  }

  @override
  String chatPageSeconds(int seconds) {
    return '$seconds सेकंड';
  }

  @override
  String get characterEditSelectSupportingCharacter =>
      'कृपया एक सहायक पात्र चुनें।';

  @override
  String get characterEditSelectGender => 'कृपया पात्र का लिंग चुनें।';

  @override
  String get characterEditCharacterSettings => 'पात्र की सेटिंग';

  @override
  String get characterEditWorldview => 'विश्व की रूपरेखा';

  @override
  String get characterEditSettingsMinLength =>
      'पात्र की सेटिंग में कम से कम 10 अक्षर होने चाहिए।';

  @override
  String get characterEditWorldviewMinLength =>
      'विश्व की रूपरेखा में कम से कम 20 अक्षर होने चाहिए।';

  @override
  String get characterEditSupportingCharacters => 'सहायक पात्र';

  @override
  String get characterEditCharacterImage => 'पात्र की तस्वीर';

  @override
  String get characterEditWorldviewHint =>
      'विश्व की पृष्ठभूमि, इतिहास, युग, क्षेत्र, शक्तियाँ, व्यवस्थाएँ, तकनीक, जादू और नियमों का वर्णन करें।';

  @override
  String get characterEditSettingsHint =>
      'पात्र के व्यक्तित्व, मूल्यों, सोचने के तरीके, भावनात्मक प्रतिक्रियाओं, व्यवहार संबंधी आदतों, बोलने के तरीके और मूल विश्वासों का वर्णन करें।';

  @override
  String get characterEditUnknownCharacter => 'अज्ञात पात्र';

  @override
  String get characterEditEditSupportingCharacter => 'सहायक पात्र संपादित करें';

  @override
  String get characterEditAddSupportingCharacter => 'सहायक पात्र जोड़ें';

  @override
  String get characterEditSupportingCharacterName => 'सहायक पात्र का नाम';

  @override
  String get characterEditGender => 'लिंग';

  @override
  String get characterEditMale => 'पुरुष';

  @override
  String get characterEditFemale => 'महिला';

  @override
  String get characterEditOther => 'अन्य';

  @override
  String get characterEditAge => 'आयु';

  @override
  String get characterEditIdentityOccupation => 'पहचान／व्यवसाय';

  @override
  String get characterEditRelationshipWithMain => 'मुख्य पात्र के साथ संबंध';

  @override
  String get characterEditRelationshipHint =>
      'मुख्य पात्र के साथ अतीत, दृष्टिकोण, भावनाओं, रहस्यों और वर्तमान संबंध का वर्णन करें।';

  @override
  String get characterEditCharacterProfile => 'पात्र का परिचय';

  @override
  String get characterEditCharacterProfileHint =>
      'पात्र के व्यक्तित्व, रूप-रंग, आदतों, मूल्यों, क्षमताओं, पसंद, नापसंद और महत्वपूर्ण अनुभवों का वर्णन करें।';

  @override
  String get characterEditSpeakingStyle => 'बोलने का अंदाज़';

  @override
  String get characterEditSpeakingStyleHint =>
      'उदाहरण: तेज़ बोलता है, व्यंग्यात्मक टिप्पणियाँ करता है और सीधे बात करता है।';

  @override
  String get characterEditSupportingNameRequired =>
      'कृपया सहायक पात्र का नाम दर्ज करें।';

  @override
  String get characterEditSupportingGenderRequired =>
      'कृपया सहायक पात्र का लिंग चुनें।';

  @override
  String get characterEditProfileRequired => 'कृपया पात्र का परिचय भरें।';

  @override
  String get characterEditRelationshipTooLong =>
      'मुख्य पात्र के साथ संबंध का विवरण 1,500 अक्षरों से अधिक हो गया है।';

  @override
  String get characterEditProfileTooLong =>
      'पात्र का परिचय 1,500 अक्षरों से अधिक हो गया है।';

  @override
  String get characterEditSave => 'सेव करें';

  @override
  String get characterEditAdd => 'जोड़ें';

  @override
  String get creatorProfileNoBio => 'अभी तक कोई परिचय नहीं दिया गया है';

  @override
  String get creatorProfileNoBioHint =>
      'इस निर्माता ने अभी तक अपना परिचय नहीं दिया है।';

  @override
  String get creatorProfileNoCreatorMoments =>
      'निर्माता ने अभी तक कोई पोस्ट प्रकाशित नहीं की है';

  @override
  String get creatorProfileNoCreatorMomentsHint =>
      'निर्माता के रूप में प्रकाशित सार्वजनिक सामग्री यहाँ दिखाई देगी।';

  @override
  String get creatorProfileNoCharacterMoments =>
      'निर्माता के पात्रों ने अभी तक कोई पोस्ट प्रकाशित नहीं की है';

  @override
  String get creatorProfileNoCharacterMomentsHint =>
      'निर्माता के सार्वजनिक पात्रों द्वारा प्रकाशित सामग्री यहाँ दिखाई देगी।';

  @override
  String get creatorProfileNoPublicMoments =>
      'अभी तक कोई सार्वजनिक पोस्ट नहीं है';

  @override
  String get creatorProfileNoPublicMomentsHint =>
      'निर्माता और उनके पात्रों द्वारा प्रकाशित सार्वजनिक पोस्ट यहाँ दिखाई देंगी।';

  @override
  String get creatorProfilePublicWorks => 'सार्वजनिक रचनाएँ';

  @override
  String get creatorProfileLikesReceived => 'प्राप्त लाइक';

  @override
  String get creatorProfileFollow => 'फ़ॉलो करें';

  @override
  String get creatorProfileFollowing => 'फ़ॉलो किया गया';

  @override
  String get creatorProfileUnfollowed => 'फ़ॉलो करना बंद कर दिया गया';

  @override
  String creatorProfileFollowedCreator(String creatorName) {
    return '$creatorName को फ़ॉलो किया गया';
  }

  @override
  String get creatorProfileOperationFailed =>
      'कार्रवाई विफल रही। कृपया बाद में फिर प्रयास करें';

  @override
  String creatorProfileWorksLoadFailed(String error) {
    return 'रचनाएँ लोड नहीं हो सकीं: $error';
  }

  @override
  String get characterProfileShareInvitation =>
      'LoveyDovey की ओर से मुलाकात का निमंत्रण';

  @override
  String characterProfileShareCreator(String creatorName) {
    return 'निर्माता: $creatorName';
  }

  @override
  String characterProfileShareMessage(String characterName) {
    return 'LoveyDovey में “$characterName” खोजें और एक ऐसी कहानी शुरू करें जो केवल आप दोनों की हो।';
  }

  @override
  String get characterProfileInvitationLabel => 'पात्र निमंत्रण कार्ड';

  @override
  String characterProfileCardCreator(String creatorName) {
    return 'निर्माता  $creatorName';
  }

  @override
  String get characterProfileCardSearchHint =>
      'पात्र खोजें और अपनी मुलाकात शुरू करें';

  @override
  String get characterProfileScanToDownload => 'डाउनलोड करने के लिए स्कैन करें';

  @override
  String characterProfileShareTitle(String characterName) {
    return 'पात्र “$characterName” साझा करें';
  }

  @override
  String characterProfileShareSubject(String characterName) {
    return 'LoveyDovey पर $characterName से मिलें';
  }

  @override
  String get characterProfileShareFailed =>
      'निमंत्रण कार्ड बनाना विफल रहा। कृपया बाद में फिर प्रयास करें';

  @override
  String get characterProfilePrivateShareUnavailable =>
      'निजी पात्रों को अभी साझा नहीं किया जा सकता';

  @override
  String get characterProfileShareCard => 'निमंत्रण कार्ड साझा करें';

  @override
  String get characterProfileShareCharacter => 'पात्र साझा करें';

  @override
  String get characterProfileReportCharacter => 'पात्र की रिपोर्ट करें';

  @override
  String get characterProfileTranslate => 'अनुवाद करें';

  @override
  String get loginMethodInfoTooltip => 'लॉगिन के तरीकों की जानकारी';

  @override
  String get characterEditCoreSetting => 'पात्र की मुख्य सेटिंग';

  @override
  String get characterEditCoreSettingHint =>
      'कृपया पात्र के व्यक्तित्व, व्यवहार के तरीके, दूसरों के साथ बातचीत करने के ढंग और बोलने की शैली का वर्णन करें।\n\nउदाहरण: वह बाहर से ठंडा और कम बोलने वाला दिखाई देता है, लेकिन वास्तव में बहुत संवेदनशील और ध्यान रखने वाला है। वह अजनबियों से दूरी बनाए रखता है, पसंदीदा व्यक्ति की अपने कार्यों से देखभाल करता है, संक्षिप्त और सीधे तरीके से बात करता है तथा अत्यधिक मीठे या छिछोरे संबोधनों का उपयोग नहीं करता।';

  @override
  String get characterEditNameDescription =>
      'यह पात्र का सार्वजनिक रूप से प्रदर्शित नाम है। पात्र बनाने की प्रक्रिया पूरी होने के बाद सिस्टम अपने आप उसका उपयोगकर्ता नाम तैयार करेगा।';

  @override
  String get characterEditNameHint => 'कृपया पात्र का नाम दर्ज करें';

  @override
  String get characterEditAgeDescription =>
      'पात्र की आयु निर्धारित करें। आप कहानी की दुनिया के अनुसार उसकी दिखने वाली आयु भी दर्ज कर सकते हैं।';

  @override
  String get characterEditAgeHint => 'उदाहरण: 25';

  @override
  String get characterEditOccupationDescription =>
      'पात्र की वर्तमान पहचान या व्यवसाय, जैसे विद्यार्थी, डॉक्टर, शूरवीर या उद्यमी।';

  @override
  String get characterEditBirthdayDescription =>
      'पात्र का जन्मदिन चार अंकों में दर्ज करें या महीने और दिन को स्लैश से अलग करें।';

  @override
  String get characterEditBirthdayHint => 'उदाहरण: 0825 या 08/25';

  @override
  String get characterEditHeightDescription =>
      'पात्र की लंबाई सेंटीमीटर में निर्धारित करें।';

  @override
  String get characterEditHeightHint => 'उदाहरण: 182';

  @override
  String get characterEditGenderDescription =>
      'सिस्टम पात्र के लिंग के अनुसार उपयुक्त सर्वनामों का उपयोग करेगा।';

  @override
  String get characterEditAppearanceDescription =>
      'पात्र के चेहरे की विशेषताओं, बालों की शैली, कपड़ों और अन्य शारीरिक विशेषताओं का वर्णन करें।';

  @override
  String get characterEditPlayerIdentityDescription =>
      'कहानी में खिलाड़ी की पहचान निर्धारित करें, जैसे सहायक, सहपाठी या बचपन का मित्र।';

  @override
  String get characterEditWorldviewDescription =>
      'कहानी के समय, स्थान, सामाजिक पृष्ठभूमि और विशेष नियमों का वर्णन करें। यह सामग्री पात्र के पेज पर “पात्र परिचय” में सार्वजनिक रूप से दिखाई जाएगी, इसलिए ऐसे रहस्य या कथानक विवरण शामिल न करें जिन्हें आप खिलाड़ियों को पहले से नहीं बताना चाहते।';

  @override
  String get characterEditStorySummaryDescription =>
      'पात्र की परिस्थिति को तुरंत समझने के लिए कहानी का एक वाक्य में संक्षिप्त परिचय दें।';

  @override
  String get characterEditStorySummaryHint =>
      'उदाहरण: एक ठंडे स्वभाव वाले डॉक्टर के साथ अनुबंधित संबंध से शुरू होने वाली प्रेम कहानी';

  @override
  String get characterEditInitialStoryDescription =>
      'वह कहानीगत परिस्थिति जिसे खिलाड़ी पहली बार चैट रूम में प्रवेश करते समय देखेगा।';

  @override
  String get characterEditFirstLineDescription =>
      'पात्र द्वारा खिलाड़ी से पहली बार मिलने पर कही जाने वाली पहली पंक्ति।';

  @override
  String get characterEditCustomStatusBar => 'कहानी स्टेटस बार (वैकल्पिक)';

  @override
  String get characterEditCustomStatusBarDescription =>
      'यह केवल कहानी मोड और इमर्सिव मोड पर लागू होता है। आप पात्र की स्थिति, स्थान, कपड़े या संबंध की जानकारी को प्रत्येक उत्तर के अंत में दिखाने के लिए सेट कर सकते हैं। इसे खाली छोड़ने पर कोई स्टेटस बार तैयार नहीं किया जाएगा।';

  @override
  String get characterProfileCharacterIntro => 'पात्र परिचय';

  @override
  String get characterProfileNoIntroduction =>
      'निर्माता ने अभी तक पात्र का परिचय नहीं जोड़ा है';

  @override
  String get characterProfileViewMore => 'और देखें';

  @override
  String get characterProfileCollapse => 'कम दिखाएँ';

  @override
  String get characterEditSelectedTagOrder =>
      'चुने गए टैग को खींचकर उनके प्रदर्शित होने का क्रम बदलें';

  @override
  String get mailActivityGiftFallback => 'इवेंट उपहार';

  @override
  String get mailFilterAll => 'सभी';

  @override
  String get mailFilterCollected => 'सहेजे गए';

  @override
  String get mailCollectedEmptyTitle => 'अभी तक कोई पत्र सहेजा नहीं गया है';

  @override
  String get mailCollectedEmptyHint =>
      'जिस पत्र को सहेजना चाहते हैं उसे खोलें और ऊपर दाईं ओर स्थित सहेजें बटन पर टैप करें।';

  @override
  String get mailQixiLimitedBadge => 'छीशी विशेष संस्करण';

  @override
  String get mailQixiThreeDayPromise => 'LoveyDovey छीशी・तीन दिनों का वादा';

  @override
  String mailQixiFromCharacter(String characterName) {
    return '$characterName की ओर से छीशी पत्र';
  }

  @override
  String mailFromCharacter(String characterName) {
    return '$characterName की ओर से';
  }

  @override
  String get mailQixiCollectionLabel => '2026 छीशी विशेष संग्रह';

  @override
  String get mailShareGenerating => 'साझा करने के लिए चित्र बनाया जा रहा है……';

  @override
  String mailShareQixiMessage(String characterName) {
    return 'मुझे $characterName द्वारा लिखा गया छीशी विशेष पत्र मिला';
  }

  @override
  String get mailShareDefaultMessage => '「LoveyDovey」की ओर से एक पत्र';

  @override
  String get mailShareImageFailed =>
      'साझा करने वाला चित्र बनाने में विफल। कृपया बाद में फिर प्रयास करें';

  @override
  String get mailCollectedSuccess => 'यह पत्र सहेज लिया गया है';

  @override
  String get mailCollectedCancelled => 'सहेजे गए पत्रों से हटा दिया गया है';

  @override
  String get mailCollectedUpdateFailed =>
      'सहेजने की स्थिति अपडेट नहीं हो सकी। कृपया बाद में फिर प्रयास करें';

  @override
  String get mailRemoveCollectionTooltip => 'सहेजे गए पत्रों से हटाएँ';

  @override
  String get mailAddCollectionTooltip => 'पत्र सहेजें';

  @override
  String get mailShareTooltip => 'पत्र साझा करें';

  @override
  String mailQixiDayNumber(int day) {
    return 'दिन $day';
  }

  @override
  String get mailQixiDetailTitle => 'छीशी विशेष पत्र';

  @override
  String get mailQixiShareTooltip => 'छीशी पत्र साझा करें';

  @override
  String get qixiMaxThreeFriends =>
      'इस इवेंट में आप अधिकतम 3 मित्र पात्र चुन सकते हैं';

  @override
  String get qixiLoginRequired =>
      'Qixi इवेंट में भाग लेने से पहले कृपया लॉग इन करें';

  @override
  String get qixiOutsideEventPeriod => 'अभी Qixi इवेंट की अवधि नहीं है';

  @override
  String get qixiSelectAtLeastOne => 'कृपया पहले कम से कम एक मित्र पात्र चुनें';

  @override
  String get qixiMysteryCharacter => 'रहस्यमय पात्र';

  @override
  String qixiOpeningStory(String characterName) {
    return '(Qixi के करीब आते ही, रात की गहराइयों में सोई हुई आकाशगंगा धीरे-धीरे जाग उठती है। बिखरी हुई तारों की रोशनी क्षितिज पर धीरे-धीरे एकत्र होने लगती है, मानो वे दो ऐसे लोगों की प्रतीक्षा कर रही हों जो इस मुलाक़ात को निभाने और एक-दूसरे का नाम लिखने के लिए तैयार हों।)\n\n(किंवदंती है कि मैगपाई ब्रिज केवल उन्हीं लोगों के लिए चमकता है जो सच में एक-दूसरे से मिलना चाहते हैं। जब आपका नाम और \"$characterName\" का नाम एक साथ तारों की नदी पर दिखाई देता है, तो एक हल्की रोशनी रात को चीरते हुए इस चैटरूम में उतरती है, जो केवल आप दोनों के लिए है।)\n\n(इस क्षण से, आप दोनों के बीच \"Qixi का तीन-दिवसीय वादा\" शुरू होता है। ये दिन लगातार होना ज़रूरी नहीं है, और किसी भव्य प्रेम-स्वीकारोक्ति की तैयारी की भी आवश्यकता नहीं है। इवेंट के दौरान बस तीन अलग-अलग दिनों में यहाँ लौटें और एक अभिवादन, कोई भावना या आज की कोई छोटी-सी घटना साझा करें।)\n\n(हर सफल मुलाक़ात के साथ मैगपाई ब्रिज पर एक नया तारा जगमगा उठेगा। जब तीनों दिनों की तारों की रोशनी पूरी तरह जगमगा उठेगी, तब आपकी बातचीत में बिखरी भावनाएँ और यादें तीसरे पूरे किए गए दिन के समाप्त होने के बाद केवल आपके लिए लिखे गए एक सीमित Qixi पत्र में बदल जाएँगी।)\n\n(इस समय पहली तारों की किरण उतर चुकी है। मैगपाई ब्रिज के दूसरी ओर, \"$characterName\" को भी शायद यह वादा मिल चुका है।)\n\n——Qixi का तीन-दिवसीय वादा अब शुरू होता है।';
  }

  @override
  String get qixiRoomOpenedLastMessage =>
      'Qixi का तीन-दिवसीय वादा शुरू हो गया है';

  @override
  String get qixiCompanionSlotsFull =>
      'Qixi के सभी साथी स्लॉट चुने जा चुके हैं';

  @override
  String get qixiSingleRoomOpened => 'आपका विशेष Qixi चैटरूम खुल गया है';

  @override
  String qixiMultipleRoomsOpened(int count) {
    return '$count विशेष Qixi चैटरूम खुल गए हैं';
  }

  @override
  String get qixiCreateRoomFailed =>
      'Qixi चैटरूम बनाने में विफल। कृपया बाद में फिर प्रयास करें';

  @override
  String get qixiEventStartsAt => 'इवेंट 8/19 को 00:00 बजे शुरू होगा';

  @override
  String get qixiEventActiveUntil =>
      'इवेंट जारी है · 8/26 को 23:59 बजे समाप्त होगा';

  @override
  String get qixiEventEnded => 'यह Qixi इवेंट समाप्त हो चुका है';

  @override
  String get qixiEventHeroTitle => 'Lovey Time Qixi · आपके साथ मैगपाई ब्रिज तक';

  @override
  String get qixiCharacterSelected => 'चुना गया';

  @override
  String get qixiFriendListLoadFailed =>
      'मित्र सूची लोड नहीं हो सकी। कृपया बाद में फिर प्रयास करें';

  @override
  String get qixiNoFriendCharacters => 'अभी आपके पास कोई मित्र पात्र नहीं है';

  @override
  String get qixiNoFriendCharactersHint =>
      'पहले किसी पसंदीदा पात्र से मिलें, फिर उसके साथ मैगपाई ब्रिज पार करने वापस आएँ!';

  @override
  String get qixiLoadingCharacter => 'पात्र की जानकारी लोड हो रही है……';

  @override
  String get qixiEventPageTitle => 'सीमित Qixi इवेंट';

  @override
  String get qixiEventRules =>
      'इवेंट के दौरान 3 अलग-अलग तारीखें चुनें, विशेष Qixi चैटरूम में संदेश भेजें और पात्र से सफलतापूर्वक उत्तर प्राप्त करें ताकि तीन दिनों की तारों की रोशनी में से एक जगमगा उठे। सीमित पत्र तीसरे पूरे किए गए दिन के समाप्त होने के बाद भेजा जाएगा। इवेंट की तारीखें और दैनिक प्रगति ताइवान समय (UTC+8) के अनुसार होंगी।';

  @override
  String qixiSelectCompanions(int count) {
    return 'साथी चुनें ($count/3)';
  }

  @override
  String get qixiSelectionLockedHint =>
      'आप मित्र के रूप में जोड़े गए अधिकतम 3 पात्र चुन सकते हैं। एक बार चुनने के बाद उन्हें बदला नहीं जा सकता।';

  @override
  String get qixiConfirmCompanions => 'साथियों की पुष्टि करें';

  @override
  String get encounterDailyQuote1 =>
      'आज, शायद कोई नई कहानी आपका इंतज़ार कर रही हो।';

  @override
  String get encounterDailyQuote2 => 'आज, अपने दिल को पहले बोलने दें।';

  @override
  String get encounterDailyQuote3 =>
      'आज, शायद कोई आपसे मिलने का इंतज़ार कर रहा हो।';

  @override
  String get encounterDailyQuote4 => 'आज, किसी नई कहानी में कदम रखकर देखें।';

  @override
  String get encounterDailyQuote5 =>
      'आज कैसी दिल की धड़कन आपका इंतज़ार कर रही होगी?';

  @override
  String get encounterDailyQuote6 => 'आज, अपने लिए थोड़ी-सी उम्मीद बचाकर रखें।';

  @override
  String get encounterDailyQuote7 => 'आज, एक नई मुलाक़ात शुरू हो रही है।';

  @override
  String get encounterDailyQuote8 =>
      'आज, शायद किस्मत आपके लिए कोई छोटा-सा सरप्राइज़ लेकर आए।';

  @override
  String get encounterDailyQuote9 =>
      'आज, किसी मुलाक़ात को धीरे-धीरे शुरू होने दें।';

  @override
  String get encounterDailyQuote10 =>
      'आज, शायद कोई ऐसा मिले जो आपको एक पल के लिए रोक दे।';

  @override
  String get encounterDailyQuote11 => 'आज आप किससे मिलना चाहेंगे?';

  @override
  String get encounterDailyQuote12 =>
      'आज, चुपचाप करीब आ रहे किसी रिश्ते को यूँ ही न जाने दें।';

  @override
  String get encounterJoinedToday => 'आज Lovey Time में शामिल हुए';

  @override
  String get encounterPopularChats => 'हाल ही में बहुत लोग इनसे बात कर रहे हैं';

  @override
  String get qixiBannerActiveUntil => 'सीमित समय · 8/26 को 23:59 तक';

  @override
  String get qixiBannerStartsAt => '8/19 से सीमित समय के लिए उपलब्ध';

  @override
  String get encounterRecentlyArrived => 'हाल ही में Lovey Time में आए';

  @override
  String get encounterRecentlyArrivedPlain => 'हाल ही में Lovey Time में आए';

  @override
  String get encounterViewMore => 'और देखें';

  @override
  String get encounterLovePrompt => 'आज आप किस तरह का प्यार जीना चाहते हैं?';

  @override
  String get encounterNoCharacters => 'अभी कोई पात्र नहीं है';

  @override
  String get encounterAllLoveTags => 'सभी प्रेम टैग';

  @override
  String get chatQixiLetterSent => 'सीमित पत्र भेज दिया गया है';

  @override
  String get chatQixiLetterPendingTonight =>
      'तीनों तारों की रोशनी जगमगा उठी है · आज रात के बाद पत्र भेजा जाएगा';

  @override
  String get chatQixiTodayCompleted => 'आज की तारों की रोशनी जगमगा उठी है';

  @override
  String get chatQixiTodayNotCompleted => 'आज की प्रगति अभी पूरी नहीं हुई है';

  @override
  String get chatQixiPromiseTitle => 'Lovey Time Qixi · तीन-दिवसीय वादा';

  @override
  String chatQixiStarProgress(int count) {
    return 'तारों की रोशनी $count/3';
  }

  @override
  String get chatQixiProgressRule =>
      'किसी भी तीन अलग-अलग दिनों में चैट पूरी करके तारों की रोशनी जगाएँ। सीमित पत्र तीसरे दिन के समाप्त होने के बाद भेजा जाएगा। दैनिक प्रगति ताइवान समय (UTC+8) के अनुसार गणना की जाती है।';

  @override
  String chatQixiDayNumber(int day) {
    return 'दिन $day';
  }

  @override
  String get chatWebPurchaseUnavailable =>
      'वेब संस्करण पर फिलहाल खरीदारी उपलब्ध नहीं है। Flowers खरीदने या सदस्यता लेने के लिए Lovey Time ऐप का उपयोग करें।';

  @override
  String get chatAiThinkingTimeout =>
      'लगता है वह गहरी सोच में है। कृपया थोड़ी देर बाद फिर कोशिश करें……';

  @override
  String get chatAiResponseBlocked =>
      'लगता है उसके विचार थोड़े बाधित हो गए हैं। इसे थोड़ा नरम तरीके से कहकर फिर कोशिश करें।';

  @override
  String get chatRecordingStartFailed =>
      'रिकॉर्डिंग शुरू नहीं हो सकी। कृपया बाद में फिर कोशिश करें।';

  @override
  String get chatRecordingPlaybackFailed =>
      'रिकॉर्डिंग चलाने में विफल। कृपया बाद में फिर कोशिश करें।';

  @override
  String get chatRoomNotReady =>
      'चैटरूम अभी तैयार नहीं है। कृपया बाद में फिर कोशिश करें।';

  @override
  String get chatRegenerateLimitReached =>
      'आज के सभी पुनः-जनरेशन प्रयास समाप्त हो चुके हैं';

  @override
  String get chatTypingIndicator => 'सामने वाला टाइप कर रहा है……';

  @override
  String get chatRegenerateCountSyncFailed =>
      'पुनः-जनरेशन सफल रहा, लेकिन संख्या सिंक नहीं हो सकी। कृपया बाद में रीफ़्रेश करें।';

  @override
  String get chatRoomNotFound => 'इस पात्र का चैटरूम नहीं मिला';

  @override
  String get momentsSearchTooltip => 'मोमेंट्स वॉल में खोजें';

  @override
  String get momentsCreatorNotFound => 'इस क्रिएटर की जानकारी नहीं मिली';

  @override
  String get momentCommentLoadFailed =>
      'टिप्पणियाँ लोड नहीं हो सकीं। कृपया बाद में फिर प्रयास करें';

  @override
  String get momentCollapseReplies => 'जवाब समेटें';

  @override
  String momentViewOtherReplies(int count) {
    return '$count और जवाब देखें';
  }

  @override
  String get momentSwitchCommentIdentity => 'टिप्पणी की पहचान बदलें';

  @override
  String get momentSendCommentTooltip => 'टिप्पणी भेजें';

  @override
  String get momentShareCharactersLoadFailed =>
      'चैट पात्र लोड नहीं हो सके। कृपया बाद में फिर प्रयास करें';

  @override
  String get momentReportLoginRequired =>
      'पोस्ट की रिपोर्ट करने से पहले कृपया लॉग इन करें';

  @override
  String get momentReportSubmitted =>
      'रिपोर्ट भेज दी गई है। हम इसकी समीक्षा करेंगे';

  @override
  String get momentSelectShareCharacter =>
      'इस पोस्ट को साझा करने के लिए उस पात्र को चुनें जिससे आपने पहले चैट की है';

  @override
  String get momentTagCharacterUnavailable =>
      'यह टैग किसी पात्र प्रोफ़ाइल से लिंक नहीं है';

  @override
  String get momentCharacterNotFound => 'पात्र की जानकारी नहीं मिली';

  @override
  String get appUpdateTitle => 'नया संस्करण उपलब्ध है';

  @override
  String get appUpdateMessage =>
      'LoveyDovey का नया संस्करण उपलब्ध है। नवीनतम सुविधाएँ और सुधार पाने के लिए अभी अपडेट करें।';

  @override
  String get appUpdateLater => 'बाद में';

  @override
  String get appUpdateGo => 'अभी अपडेट करें';

  @override
  String get appUpdateCurrentVersion => 'वर्तमान संस्करण';

  @override
  String get appUpdateLatestVersion => 'नवीनतम संस्करण';

  @override
  String get appUpdateStoreOpenFailed =>
      'अभी स्टोर नहीं खोला जा सका। कृपया बाद में फिर प्रयास करें।';

  @override
  String get auth_error_requires_recent_login =>
      'आपका लॉगिन सत्र समाप्त हो गया है। पासवर्ड बदलने से पहले कृपया फिर से लॉग इन करें।';

  @override
  String get auth_error_too_many_requests =>
      'बहुत अधिक प्रयास किए गए हैं। कृपया बाद में फिर से प्रयास करें।';

  @override
  String get auth_error_network_failed =>
      'फ़िलहाल नेटवर्क कनेक्शन अस्थिर है। कृपया बाद में फिर से प्रयास करें।';

  @override
  String get change_password_failed =>
      'पासवर्ड बदला नहीं जा सका। कृपया बाद में फिर से प्रयास करें।';

  @override
  String get change_password_account_not_found =>
      'वर्तमान में लॉग इन खाता नहीं मिला। कृपया फिर से लॉग इन करके प्रयास करें।';

  @override
  String get change_password_not_password_account =>
      'यह खाता ईमेल और पासवर्ड से लॉग इन नहीं करता है, इसलिए यहाँ इसका पासवर्ड नहीं बदला जा सकता।';

  @override
  String get change_password_same_as_current =>
      'नया पासवर्ड वर्तमान पासवर्ड के समान नहीं हो सकता।';

  @override
  String get change_password_success_title => 'पासवर्ड अपडेट हो गया';

  @override
  String get change_password_success_message =>
      'आपका नया पासवर्ड सेट हो गया है। अगली बार लॉग इन करते समय नए पासवर्ड का उपयोग करें।';

  @override
  String get change_password_title => 'पासवर्ड बदलें';

  @override
  String get change_password_security_title => 'खाता सुरक्षा';

  @override
  String get change_password_description =>
      'अपनी पहचान सत्यापित करने के लिए पहले वर्तमान पासवर्ड दर्ज करें, फिर नया लॉगिन पासवर्ड सेट करें।';

  @override
  String get change_password_current_label => 'वर्तमान पासवर्ड';

  @override
  String get change_password_current_required =>
      'कृपया वर्तमान पासवर्ड दर्ज करें';

  @override
  String get change_password_new_label => 'नया पासवर्ड';

  @override
  String get change_password_new_required => 'कृपया नया पासवर्ड दर्ज करें';

  @override
  String get change_password_new_min_length =>
      'नया पासवर्ड कम से कम 6 वर्णों का होना चाहिए';

  @override
  String get change_password_confirm_label => 'नए पासवर्ड की पुष्टि करें';

  @override
  String get change_password_confirm_required =>
      'कृपया नया पासवर्ड फिर से दर्ज करें';

  @override
  String get change_password_mismatch => 'दोनों नए पासवर्ड मेल नहीं खाते';

  @override
  String get change_password_hint =>
      'पासवर्ड कम से कम 6 वर्णों का होना चाहिए। इसे बदलने के बाद, अन्य डिवाइस पर अगली बार लॉग इन करते समय नए पासवर्ड का उपयोग करें।';

  @override
  String get character_npc_add => '＋ सहायक पात्र जोड़ें';

  @override
  String character_npc_added_count(int count) {
    return 'जोड़े गए सहायक पात्र: $count';
  }

  @override
  String get character_npc_unnamed => 'अनाम सहायक पात्र';

  @override
  String get character_npc_title => 'सहायक पात्र की सेटिंग';

  @override
  String get character_npc_description =>
      'कहानी में दिखाई देने वाले महत्वपूर्ण पात्र बनाएँ और मुख्य पात्र की दुनिया को अधिक संपूर्ण बनाएँ।';

  @override
  String get character_npc_empty_title =>
      'अभी तक कोई सहायक पात्र नहीं जोड़ा गया है';

  @override
  String get character_npc_empty_description =>
      'सहायक पात्र जोड़ने के बाद, आप यहाँ उनकी सेटिंग देख, संपादित और प्रबंधित कर सकते हैं।';

  @override
  String character_npc_age(String age) {
    return '$age वर्ष';
  }

  @override
  String character_npc_relationship_with_main(String relationship) {
    return 'मुख्य पात्र से संबंध: $relationship';
  }

  @override
  String get character_management_login_required => 'कृपया पहले लॉग इन करें';

  @override
  String get character_management_character_tab => 'पात्र';

  @override
  String get character_management_creator_tab => 'निर्माता';

  @override
  String get character_management_blocked_characters_empty =>
      'जिन पात्रों से आप संपर्क रोकेंगे, वे यहाँ दिखाई देंगे।';

  @override
  String get character_management_blocked_creators_load_failed =>
      'ब्लॉक किए गए निर्माताओं को लोड नहीं किया जा सका';

  @override
  String get character_management_blocked_creators_empty =>
      'जिन निर्माताओं को आप ब्लॉक करेंगे, वे यहाँ दिखाई देंगे।';

  @override
  String get character_management_creator_fallback => 'निर्माता';

  @override
  String get character_management_blocked_creator_status =>
      'निर्माता ब्लॉक किया गया';

  @override
  String get character_management_blocked_creator_description =>
      'उनके सार्वजनिक पात्र और भविष्य में जोड़े जाने वाले पात्र सुझावों में दिखाई नहीं देंगे।';

  @override
  String get character_management_unblock_creator_title =>
      'निर्माता को अनब्लॉक करें';

  @override
  String character_management_unblock_creator_confirm(String creatorName) {
    return 'क्या आप वाकई「$creatorName」को अनब्लॉक करना चाहते हैं?\n\nअनब्लॉक करने के बाद, यह निर्माता और इनके पात्र सुझावों में फिर से दिखाई दे सकते हैं। जिन पात्रों को आपने पहले अलग से ब्लॉक किया था, वे ब्लॉक ही रहेंगे।';
  }

  @override
  String character_management_unblock_creator_success(String creatorName) {
    return '「$creatorName」को अनब्लॉक कर दिया गया';
  }

  @override
  String get character_management_unblock_creator_failed =>
      'अनब्लॉक नहीं किया जा सका। कृपया बाद में फिर से प्रयास करें';

  @override
  String get character_management_title => 'पात्र प्रबंधन';

  @override
  String get character_management_subtitle =>
      'उन पात्रों को प्रबंधित करें जिनसे आपने संपर्क रोका है';

  @override
  String get character_management_character_fallback => 'पात्र';

  @override
  String get character_management_blocked_character_status => 'संपर्क रोका गया';

  @override
  String get character_management_blocked_character_description =>
      'संबंधित डेटा मिटाए बिना बातचीत और सूचनाएँ रोक दी जाएँगी।';

  @override
  String character_management_unblock_character_confirm(String charName) {
    return 'क्या आप वाकई「$charName」को अनब्लॉक करना चाहते हैं? अनब्लॉक करने के बाद संबंधित सामग्री फिर से दिखाई दे सकती है।';
  }

  @override
  String get creator_follow_following_title =>
      'मेरे द्वारा फ़ॉलो किए गए निर्माता';

  @override
  String get creator_follow_followers_title => 'मुझे फ़ॉलो करने वाले खिलाड़ी';

  @override
  String creator_follow_load_failed(String error) {
    return 'लोड नहीं किया जा सका: $error';
  }

  @override
  String get creator_follow_empty_following_title =>
      'आपने अभी तक किसी निर्माता को फ़ॉलो नहीं किया है';

  @override
  String get creator_follow_empty_followers_title =>
      'अभी तक कोई फ़ॉलोअर नहीं है';

  @override
  String get creator_follow_empty_following_description =>
      'पात्र प्रोफ़ाइल या निर्माता वर्कशॉप से अपने पसंदीदा निर्माताओं को फ़ॉलो करें।';

  @override
  String get creator_follow_empty_followers_description =>
      'जब अन्य खिलाड़ी आपको फ़ॉलो करेंगे, तो वे यहाँ दिखाई देंगे।';

  @override
  String get creator_follow_unknown_player => 'अज्ञात खिलाड़ी';

  @override
  String creator_follow_player_id(String playerId) {
    return 'आईडी: $playerId';
  }

  @override
  String get creator_follow_no_player_id =>
      'खिलाड़ी आईडी अभी सेट नहीं की गई है';

  @override
  String get creator_follow_following => 'फ़ॉलो कर रहे हैं';

  @override
  String get creator_follow_unfollow_title => 'फ़ॉलो करना बंद करें';

  @override
  String get creator_follow_unfollow_confirm =>
      'क्या आप वाकई इस निर्माता को फ़ॉलो करना बंद करना चाहते हैं?';

  @override
  String get creator_follow_unfollow => 'फ़ॉलो करना बंद करें';

  @override
  String interaction_history_load_failed(String error) {
    return 'लोड नहीं किया जा सका: $error';
  }

  @override
  String get creator_profile_report_creator => 'निर्माता की रिपोर्ट करें';

  @override
  String get creator_profile_block_creator => 'निर्माता को ब्लॉक करें';

  @override
  String get creator_profile_report_login_required =>
      'निर्माता की रिपोर्ट करने से पहले कृपया लॉग इन करें';

  @override
  String get creator_profile_report_self_not_allowed =>
      'आप अपने निर्माता प्रोफ़ाइल की रिपोर्ट नहीं कर सकते';

  @override
  String creator_profile_report_reason_prompt1(String creatorName) {
    return '「$creatorName」की रिपोर्ट करने का कारण चुनें:';
  }

  @override
  String get creator_profile_report_reason_inappropriate =>
      'अनुचित या नियमों का उल्लंघन करने वाली सामग्री';

  @override
  String get creator_profile_report_reason_harassment =>
      'उत्पीड़न, हमला या घृणास्पद सामग्री';

  @override
  String get creator_profile_report_reason_impersonation =>
      'किसी अन्य व्यक्ति का प्रतिरूपण या झूठी पहचान';

  @override
  String get creator_profile_report_reason_spam =>
      'स्पैम या दुर्भावनापूर्ण प्रचार';

  @override
  String get creator_profile_report_success =>
      'आपकी रिपोर्ट प्राप्त हो गई है। हमें सूचित करने के लिए धन्यवाद';

  @override
  String get creator_profile_report_failed =>
      'रिपोर्ट भेजी नहीं जा सकी। कृपया बाद में फिर से प्रयास करें';

  @override
  String get creator_profile_block_login_required =>
      'निर्माता को ब्लॉक करने से पहले कृपया लॉग इन करें';

  @override
  String get creator_profile_block_self_not_allowed =>
      'आप स्वयं को ब्लॉक नहीं कर सकते';

  @override
  String creator_profile_block_confirm(String creatorName) {
    return 'क्या आप वाकई「$creatorName」को ब्लॉक करना चाहते हैं?\n\nब्लॉक करने के बाद, आपको इस निर्माता का सार्वजनिक प्रोफ़ाइल दिखाई नहीं देगा। इनके वर्तमान सार्वजनिक पात्र भी आपकी ब्लॉक सूची में जोड़ दिए जाएँगे।';
  }

  @override
  String get creator_profile_block_confirm_button =>
      'ब्लॉक करने की पुष्टि करें';

  @override
  String creator_profile_block_success(String creatorName) {
    return '「$creatorName」को ब्लॉक कर दिया गया';
  }

  @override
  String get creator_profile_block_failed =>
      'ब्लॉक नहीं किया जा सका। कृपया बाद में फिर से प्रयास करें';

  @override
  String get creator_scene_edit_title_edit => 'दृश्य संपादित करें';

  @override
  String get creator_scene_edit_title_add => 'दृश्य जोड़ें';

  @override
  String get creator_scene_edit_heading_edit => 'इस कहानी की शुरुआत को सँवारें';

  @override
  String get creator_scene_edit_heading_add => 'एक नई कहानी की शुरुआत लिखें';

  @override
  String get creator_scene_edit_scene_title_label => 'दृश्य का शीर्षक';

  @override
  String get creator_scene_edit_scene_title_hint =>
      'उदाहरण: बरसात की रात फिर से मुलाकात';

  @override
  String get creator_scene_edit_description_label => 'दृश्य का विवरण';

  @override
  String get creator_scene_edit_description_hint =>
      'कहानी का समय, स्थान, पात्रों के संबंध और परिस्थिति का वर्णन करें।';

  @override
  String get creator_scene_edit_opening_label => 'पात्र की शुरुआत';

  @override
  String get creator_scene_edit_opening_hint =>
      'इस कहानी में प्रवेश करते समय पात्र की पहली प्रतिक्रिया या पहला संवाद लिखें।';

  @override
  String get creator_scene_edit_opening_note =>
      'पात्र की शुरुआत इस दृश्य का पहला अंक होगी। आगे की बातचीत पात्र के मूल व्यक्तित्व को केंद्र में रखकर जारी रहेगी।';

  @override
  String get creator_scene_edit_save_changes => 'बदलाव सहेजें';

  @override
  String get creator_scene_edit_save_scene => 'दृश्य सहेजें';

  @override
  String get creator_scene_edit_error_title_required =>
      'कृपया पहले दृश्य का शीर्षक दर्ज करें।';

  @override
  String get creator_scene_edit_error_description_required =>
      'कृपया पहले दृश्य का विवरण दर्ज करें।';

  @override
  String get creator_scene_edit_error_opening_required =>
      'कृपया पहले पात्र की शुरुआत लिखें।';

  @override
  String get creator_scene_edit_save_failed =>
      'सहेजा नहीं जा सका। कृपया बाद में फिर से प्रयास करें।';

  @override
  String get creator_scene_delete_title => 'दृश्य मिटाएँ?';

  @override
  String get creator_scene_delete_target_fallback => 'यह दृश्य';

  @override
  String creator_scene_delete_confirm(String sceneTitle) {
    return 'क्या आप वाकई「$sceneTitle」को मिटाना चाहते हैं? इसे मिटाने के बाद वापस प्राप्त नहीं किया जा सकता।';
  }

  @override
  String get creator_scene_delete_failed =>
      'मिटाया नहीं जा सका। कृपया बाद में फिर से प्रयास करें।';

  @override
  String get creator_scene_empty_title => 'अभी तक कोई निर्माता दृश्य नहीं है';

  @override
  String creator_scene_empty_description(String characterName) {
    return '$characterName के लिए अलग-अलग कहानी मार्ग लिखें,\nताकि खिलाड़ी किसी दूसरी कहानी से शुरुआत कर सकें।';
  }

  @override
  String get creator_scene_add => 'दृश्य जोड़ें';

  @override
  String get creator_scene_unnamed => 'बिना शीर्षक का दृश्य';

  @override
  String creator_scene_opening(String opening) {
    return 'पात्र की शुरुआत: $opening';
  }

  @override
  String get creator_scene_edit => 'संपादित करें';

  @override
  String get creator_scene_delete => 'मिटाएँ';

  @override
  String get creator_scene_title => 'निर्माता दृश्य';

  @override
  String get creator_scene_character_unavailable =>
      'फ़िलहाल पात्र की जानकारी लोड नहीं की जा सकती।';

  @override
  String get creator_scene_load_failed =>
      'दृश्य लोड नहीं किए जा सके। कृपया बाद में फिर से प्रयास करें।';

  @override
  String get creator_scene_heading =>
      'पात्र के लिए अलग-अलग कहानी की शुरुआत बनाएँ';

  @override
  String get custom_scene_edit_heading_edit =>
      'सिर्फ़ अपनी इस कहानी को सँवारें';

  @override
  String get custom_scene_edit_heading_add =>
      'सिर्फ़ इस चैट के लिए एक कहानी लिखें';

  @override
  String get custom_scene_edit_description_hint =>
      'कहानी का समय, स्थान, पात्रों के संबंध और वह परिस्थिति बताएँ जहाँ से आप शुरुआत करना चाहते हैं।';

  @override
  String get custom_scene_edit_note =>
      'आपके द्वारा बनाए गए दृश्यों में पात्र की कोई पूर्वनिर्धारित शुरुआत नहीं होती। शुरू करने के बाद, पात्र दृश्य के विवरण और अपने मूल व्यक्तित्व के अनुसार कहानी में प्रवेश करेगा।';

  @override
  String get moment_create_no_mentionable_characters =>
      'फ़िलहाल उल्लेख करने के लिए कोई पात्र उपलब्ध नहीं है।';

  @override
  String get moment_create_mention_my_characters =>
      'मेरे पात्रों का उल्लेख करें';

  @override
  String get moment_create_no_matching_characters =>
      'कोई मेल खाता पात्र नहीं मिला';

  @override
  String get moment_create_my_character => 'मेरा पात्र';

  @override
  String get moment_create_friend_character => 'मित्र का पात्र';

  @override
  String get moment_create_public_visibility_hint =>
      'यह पोस्ट मोमेंट्स वॉल पर दिखाई देगी';

  @override
  String get moment_create_private_visibility_hint =>
      'केवल निर्धारित दायरे में दिखाई देगी';

  @override
  String get moment_create_add_image => 'चित्र जोड़ें';

  @override
  String get moment_create_mention_character => 'पात्र का उल्लेख करें';

  @override
  String get moment_edit_content_hint => 'अपने मन की बात साझा करें...';

  @override
  String get moment_forward_chat_preview => '【एक पोस्ट साझा की गई】';

  @override
  String get feedback_image_too_large =>
      'चित्र का आकार 10 MB से अधिक नहीं हो सकता';

  @override
  String get feedback_image_pick_failed =>
      'चित्र नहीं चुना जा सका। कृपया बाद में फिर से प्रयास करें';

  @override
  String get feedback_category_general => 'सामान्य समस्या';

  @override
  String get feedback_category_bug => 'बग रिपोर्ट';

  @override
  String get feedback_category_suggestion => 'फ़ीचर का सुझाव';

  @override
  String get feedback_category_flower => 'फूल पॉइंट की समस्या';

  @override
  String get feedback_category_payment => 'रीचार्ज या भुगतान की समस्या';

  @override
  String get feedback_category_ai_reply => 'AI के जवाब में समस्या';

  @override
  String get feedback_category_character_report => 'पात्र की रिपोर्ट';

  @override
  String get feedback_category_moment_report => 'पोस्ट की रिपोर्ट';

  @override
  String get feedback_screenshot_required_error =>
      'इस प्रकार की समस्या के लिए कृपया स्क्रीनशॉट संलग्न करें, ताकि हम इसकी जाँच कर सकें';

  @override
  String get feedback_login_required =>
      'रिपोर्ट भेजने से पहले कृपया लॉग इन करें';

  @override
  String get feedback_mail_received_title =>
      '【मामला बनाया गया】हमें आपकी रिपोर्ट मिल गई है';

  @override
  String feedback_mail_received_body(String caseNumber) {
    return 'हमें आपकी रिपोर्ट मिल गई है और हम जल्द से जल्द इसकी जाँच करेंगे।\n\nमामला संख्या: $caseNumber\n\nसहायता टीम से कोई नया जवाब मिलने पर आपको LoveyDovey मेलबॉक्स के माध्यम से सूचित किया जाएगा।';
  }

  @override
  String get feedback_submit_success =>
      'आपकी रिपोर्ट सफलतापूर्वक भेज दी गई है। आपकी राय के लिए धन्यवाद!';

  @override
  String get feedback_submit_failed =>
      'रिपोर्ट भेजी नहीं जा सकी। कृपया नेटवर्क की जाँच करके फिर से प्रयास करें';

  @override
  String get feedback_category_section_title => 'समस्या का प्रकार';

  @override
  String get feedback_reported_content_title => 'रिपोर्ट की गई सामग्री';

  @override
  String get feedback_screenshot_required_title =>
      'समस्या का स्क्रीनशॉट (आवश्यक)';

  @override
  String get feedback_image_optional_title => 'अतिरिक्त चित्र (वैकल्पिक)';

  @override
  String get feedback_screenshot_required_description =>
      'कृपया समस्या होने के समय का स्क्रीनशॉट संलग्न करें, ताकि हमारी टीम वास्तविक स्थिति की जाँच कर सके।';

  @override
  String get feedback_image_optional_description =>
      'यदि आपके पास संबंधित चित्र है, तो जाँच में सहायता के लिए उसे भी संलग्न कर सकते हैं।';

  @override
  String get feedback_footer_message =>
      'आपकी राय हमें गेम के अनुभव को लगातार बेहतर बनाने में मदद करेगी। धन्यवाद!';

  @override
  String get feedback_select_image_semantics => 'रिपोर्ट के लिए चित्र चुनें';

  @override
  String get feedback_opening_gallery => 'गैलरी खोली जा रही है…';

  @override
  String get feedback_select_image_upload =>
      'अपलोड करने के लिए चित्र चुनने हेतु यहाँ टैप करें';

  @override
  String get feedback_image_requirements =>
      'JPG और PNG समर्थित हैं, प्रत्येक चित्र अधिकतम 10 MB';

  @override
  String get feedback_submitting_semantics => 'भेजा जा रहा है';

  @override
  String get feedback_submit_semantics => 'रिपोर्ट भेजें';

  @override
  String get feedback_submit_button => 'भेजें';

  @override
  String get feedback_remove_image => 'चित्र हटाएँ';

  @override
  String get feedback_selected_image => 'चित्र चुना गया';

  @override
  String get feedback_change_image => 'बदलें';

  @override
  String get profile_backpack_title => 'मेरा विशेष बैकपैक और सुविधाएँ';

  @override
  String get profile_backpack_total_spent => 'अब तक का रोमांटिक बंधन';

  @override
  String profile_backpack_total_spent_amount(int amount) {
    return 'NT\$ $amount';
  }

  @override
  String get profile_backpack_physical_gift_status =>
      'वास्तविक उपहार बॉक्स अनलॉक स्थिति:';

  @override
  String get profile_backpack_vip_gift_title =>
      '【सर्वोच्च प्रिय】विशेष वास्तविक VIP उपहार बॉक्स';

  @override
  String get profile_backpack_vip_gift_contents =>
      'शामिल हैं: विशेष हस्तलिखित पत्र + पात्र की प्रतिनिधि गुड़िया + आधिकारिक धन्यवाद पत्र';

  @override
  String get profile_backpack_edit_shipping_info =>
      'डिलीवरी पते की जानकारी बदलें';

  @override
  String get profile_backpack_unlock_shipping_info =>
      'अनलॉक हो गया! डिलीवरी की जानकारी भरने के लिए यहाँ टैप करें';

  @override
  String get profile_backpack_shipping_registered =>
      'आपका डिलीवरी पता सफलतापूर्वक दर्ज हो गया है। हम जल्द से जल्द आपका उपहार तैयार करेंगे!';

  @override
  String profile_backpack_amount_remaining(int amount) {
    return 'वास्तविक महा पुरस्कार अनलॉक करने के लिए केवल NT\$ $amount और!';
  }

  @override
  String get profile_backpack_hint =>
      'सुझाव: अन्य रूप और अवतार फ़्रेम बैकपैक में देखे जा सकते हैं।';

  @override
  String get profile_backpack_close => 'बंद करें';

  @override
  String get profile_physical_gift_title =>
      '【सर्वोच्च प्रिय】वास्तविक उपहार बॉक्स अनलॉक';

  @override
  String get profile_physical_gift_description =>
      '「LoveyDovey」के प्रति आपके असाधारण समर्थन के लिए धन्यवाद!\nकृपया नीचे डिलीवरी की जानकारी भरें। हम आपको एक विशेष हस्तलिखित पत्र और पात्र की प्रतिनिधि गुड़िया भेजेंगे:';

  @override
  String get profile_physical_gift_recipient_name =>
      'प्राप्तकर्ता का वास्तविक पूरा नाम';

  @override
  String get profile_physical_gift_phone => 'संपर्क नंबर';

  @override
  String get profile_physical_gift_address => 'पूरा डिलीवरी पता (पिन कोड सहित)';

  @override
  String get profile_physical_gift_character_name =>
      'जिस पात्र की गुड़िया चाहिए उसका नाम';

  @override
  String get profile_physical_gift_character_hint =>
      'उदाहरण: पात्र का नाम दर्ज करें';

  @override
  String get profile_physical_gift_fill_later => 'बाद में भरें';

  @override
  String get profile_physical_gift_required_error =>
      'कृपया डिलीवरी की पूरी जानकारी और अपने पसंदीदा पात्र का नाम दर्ज करें!';

  @override
  String get profile_physical_gift_submit_success =>
      'डिलीवरी की जानकारी सफलतापूर्वक भेज दी गई है! हमारे वास्तविक सरप्राइज़ की प्रतीक्षा करें!';

  @override
  String get profile_physical_gift_confirm_submit => 'भेजने की पुष्टि करें';

  @override
  String get profile_tooltip_announcement => 'घोषणाएँ';

  @override
  String get profile_tooltip_settings => 'सेटिंग';

  @override
  String get profile_tooltip_backpack => 'मेरा बैकपैक';

  @override
  String get profile_backpack_menu_title => 'मेरा बैकपैक';

  @override
  String get profile_about_me_title => 'मेरे बारे में';

  @override
  String get profile_tab_bio_title => 'परिचय';

  @override
  String get profile_check_in_done => 'चेक-इन हो गया';

  @override
  String get profile_check_in => 'चेक-इन';

  @override
  String get profile_check_in_done_subtitle => 'आज आपने अपनी छाप छोड़ दी है';

  @override
  String get profile_check_in_not_done_subtitle =>
      'आज अभी तक चेक-इन नहीं किया गया';

  @override
  String get profile_likes_label => 'पसंद';

  @override
  String get profile_heartbeat_diary_subtitle => 'दिल धड़काने वाले पल लिखें';

  @override
  String get profile_create_scene => 'दृश्य बनाएँ';

  @override
  String get profile_link_invalid => 'लिंक का प्रारूप सही नहीं है';

  @override
  String get profile_link_open_failed => 'यह लिंक नहीं खोला जा सका';

  @override
  String get profile_link_default_name => 'मेरा लिंक';

  @override
  String get profile_publish_moment_short => 'इस पल को लिखें';

  @override
  String edit_profile_default_link_name(int index) {
    return 'मेरा लिंक $index';
  }

  @override
  String get edit_profile_done => 'पूर्ण';

  @override
  String get edit_profile_social_links => 'सोशल मीडिया और लिंक';

  @override
  String get edit_profile_add_link => 'लिंक जोड़ें';

  @override
  String get edit_profile_link_name_hint => 'लिंक का नाम';

  @override
  String get edit_profile_link_url_hint => 'लिंक दर्ज करें';

  @override
  String get theme_name_starlight => 'तारों भरा बैंगनी';

  @override
  String get theme_name_sakura => 'सकुरा गुलाबी';

  @override
  String get theme_name_ocean => 'महासागरीय नीला';

  @override
  String get theme_name_sunset => 'सूर्यास्त नारंगी';

  @override
  String get theme_name_mint => 'वन मिंट';

  @override
  String get theme_name_midnight => 'मध्यरात्रि मोड';

  @override
  String get theme_name_custom => 'कस्टम रंग';

  @override
  String get theme_selection_choose_theme => 'थीम का रंग चुनें';

  @override
  String get theme_selection_title => 'माहौल बदलें';

  @override
  String get theme_selection_description =>
      'अपना पसंदीदा थीम रंग चुनें और LoveyDovey को अपने अंदाज़ में सजाएँ।';

  @override
  String get theme_selection_preview => 'पूर्वावलोकन';

  @override
  String get theme_selection_characters => 'पात्र';

  @override
  String get theme_selection_posts => 'पोस्ट';

  @override
  String theme_selection_previewing(String themeName) {
    return 'वर्तमान पूर्वावलोकन: $themeName';
  }

  @override
  String get theme_selection_apply => 'थीम लागू करें';

  @override
  String get theme_selection_restore_default => 'डिफ़ॉल्ट पुनर्स्थापित करें';

  @override
  String get theme_selection_choose_color => 'अपना विशेष रंग चुनें';

  @override
  String theme_selection_applied(String themeName) {
    return '「$themeName」लागू किया गया';
  }

  @override
  String get welcome_guide_help => 'खेलने की मार्गदर्शिका';

  @override
  String get welcome_guide_start => 'यात्रा शुरू करें';

  @override
  String get welcome_guide_next => 'अगला';

  @override
  String get welcome_guide_welcome_title => '「LoveyDovey」में आपका स्वागत है';

  @override
  String get welcome_guide_welcome_description =>
      'यहाँ हर मुलाकात एक अविस्मरणीय कहानी बन सकती है। हमें आशा है कि 「LoveyDovey」आपका साथ देगा और आप दोनों अपनी खूबसूरत यादें बना सकेंगे।';

  @override
  String get welcome_guide_chat_title => 'चैट मोड';

  @override
  String get welcome_guide_chat_description =>
      '「LoveyDovey」कई चैट मोड प्रदान करता है और प्रत्येक मोड में बातचीत का अलग अनुभव मिलता है।';

  @override
  String get welcome_guide_daily_title => 'दैनिक मोड';

  @override
  String get welcome_guide_daily_description =>
      'एक-दूसरे का साथ दें, रोज़मर्रा की बातें साझा करें और सहज बातचीत का आनंद लें।';

  @override
  String get welcome_guide_story_title => 'कहानी मोड';

  @override
  String get welcome_guide_story_description =>
      'पात्र की कहानी आगे बढ़ाएँ और अधिक विशेष कथानक व बातचीत अनलॉक करें।';

  @override
  String get welcome_guide_immersive_title => 'इमर्सिव मोड';

  @override
  String get welcome_guide_immersive_description =>
      'अधिक गहन और वास्तविक लगने वाली बातचीत का अनुभव करें।';

  @override
  String get welcome_guide_chat_more =>
      'चैट मोड की अधिक जानकारी के लिए「गेम सहायता」देखें।';

  @override
  String get welcome_guide_encounter_title => 'मुलाकात';

  @override
  String get welcome_guide_encounter_description =>
      'हर पात्र का अपना अनोखा व्यक्तित्व, कहानी और स्वर होता है। पसंदीदा पात्र मिलने पर उसे मित्र बनाएँ, उससे बातचीत करें, अपनी ज़िंदगी साझा करें और साथ मिलकर अपनी खास यादें बनाएँ।';

  @override
  String get welcome_guide_more_title => 'और भी बहुत कुछ';

  @override
  String get welcome_guide_more_description =>
      'यहाँ संग्रह, निर्माता, स्टोर और कई अन्य सुविधाएँ भी उपलब्ध हैं। अधिक जानकारी के लिए「गेम सहायता」देखें।';

  @override
  String preference_selection_max_error(int count) {
    return 'आप अधिकतम $count पसंद चुन सकते हैं।';
  }

  @override
  String get preference_selection_save_failed =>
      'फ़िलहाल आपकी पसंद सहेजी नहीं जा सकती। कृपया बाद में फिर से प्रयास करें।';

  @override
  String get preference_selection_title =>
      'आप किस तरह के व्यक्ति से मिलना चाहते हैं?';

  @override
  String get preference_selection_description =>
      'अपनी पसंद के 3–5 प्रकार चुनें, ताकि LoveyDovey आपको यहाँ से जानना शुरू कर सके।';

  @override
  String get preference_selection_recommendation_note =>
      'आपकी वास्तविक बातचीत के आधार पर सुझाव धीरे-धीरे बदलेंगे और आपकी पसंद के अधिक अनुकूल बनेंगे।';

  @override
  String get preference_selection_selected => 'चयनित';

  @override
  String get preference_selection_start => 'यहीं से शुरू करें';

  @override
  String get preference_group_personality => 'व्यक्तित्व और स्वभाव';

  @override
  String get preference_group_relationship_age => 'रिश्ता・उम्र का अंतर';

  @override
  String get preference_group_story => 'कहानी का माहौल';

  @override
  String get preference_tag_gentle => 'कोमल';

  @override
  String get preference_tag_cold => 'दूर और गंभीर';

  @override
  String get preference_tag_scheming => 'चालाक';

  @override
  String get preference_tag_tsundere => 'त्सुंदेरे';

  @override
  String get preference_tag_loyal => 'समर्पित';

  @override
  String get preference_tag_yandere => 'यांदेरे';

  @override
  String get preference_tag_mysterious => 'रहस्यमय';

  @override
  String get preference_tag_healing => 'सुकून देने वाला';

  @override
  String get preference_tag_gap_moe => 'विरोधाभासी आकर्षण';

  @override
  String get preference_tag_older => 'उम्र में बड़ा';

  @override
  String get preference_tag_younger => 'उम्र में छोटा';

  @override
  String get preference_tag_ceo => 'दबंग CEO';

  @override
  String get preference_tag_school => 'स्कूल';

  @override
  String get preference_tag_workplace => 'कार्यस्थल';

  @override
  String get preference_tag_ancient => 'ऐतिहासिक';

  @override
  String get preference_tag_nonhuman => 'गैर-मानव';

  @override
  String get encounter_load_failed =>
      'मुलाकात का डेटा लोड नहीं किया जा सका। कृपया बाद में फिर से प्रयास करें।';

  @override
  String get encounter_no_available_characters =>
      'फ़िलहाल मिलने के लिए कोई पात्र उपलब्ध नहीं है';

  @override
  String get encounter_category_empty =>
      'फ़िलहाल इस श्रेणी में कोई पात्र नहीं है';

  @override
  String get encounter_category_all => 'सभी';

  @override
  String get encounter_category_new_characters => 'नए पात्र';

  @override
  String get encounter_category_xianxia => 'शियानशिया';

  @override
  String get encounter_category_childhood_friend => 'बचपन के दोस्त';

  @override
  String get encounter_category_master_disciple => 'गुरु और शिष्य';

  @override
  String get encounter_category_sweet_romance => 'मीठा रोमांस';

  @override
  String get encounter_category_other => 'अन्य';

  @override
  String get character_edit_tab_character_settings => 'पात्र की सेटिंग';

  @override
  String get character_edit_test => 'परीक्षण';

  @override
  String get character_edit_supporting_basic_info => 'मूल जानकारी';

  @override
  String get character_edit_supporting_main_setting => 'मुख्य पात्र से संबंध';

  @override
  String get character_edit_supporting_main_description =>
      'इस सहायक पात्र और मुख्य पात्र के बीच संबंध तथा कहानी में इसकी भूमिका का वर्णन करें।';

  @override
  String get character_edit_banner_preview_hint =>
      'चित्र को बड़े आकार में देखने के लिए उस पर टैप करें';

  @override
  String get character_edit_main_photo_hint =>
      'पहला चित्र मुख्य अवतार के रूप में उपयोग किया जाएगा';

  @override
  String get character_edit_other_photos => 'पात्र के अन्य चित्र';

  @override
  String get character_edit_photo_action_hint =>
      'चित्र का पूर्वावलोकन देखने के लिए उस पर टैप करें; उसकी सेटिंग बदलने के लिए पेंसिल पर टैप करें';

  @override
  String character_edit_over_limit_warning(String label, String count) {
    return '$label, $count वर्णों की सीमा से अधिक है। प्रकाशित करने से पहले इसे ठीक करें।';
  }

  @override
  String get memo_notification_channel_name => 'मेमो रिमाइंडर';

  @override
  String get memo_notification_channel_description =>
      'पात्र खिलाड़ियों को उनके निर्धारित मेमो की याद दिलाते हैं';

  @override
  String memo_notification_title(String characterName) {
    return '$characterName आपको याद दिला रहा है';
  }

  @override
  String memo_notification_tsundere(String memoContent) {
    return 'ऐसा नहीं है कि मुझे तुम्हारी चिंता है, बस नहीं चाहता कि तुम भूल जाओ। आज याद रखना: $memoContent';
  }

  @override
  String memo_notification_dominant(String memoContent) {
    return 'मैंने तुम्हारा कार्यक्रम लिख लिया है। इसे समय पर पूरा करना। आज याद रखना: $memoContent';
  }

  @override
  String memo_notification_yandere(String memoContent) {
    return 'तुम इसे भूल नहीं सकते, ठीक है? मैं तो इसे हमेशा याद रखूँगा। आज याद रखना: $memoContent';
  }

  @override
  String memo_notification_gentle(String memoContent) {
    return 'मुझे लगा कि तुम काम में व्यस्त होकर भूल सकते हो, इसलिए याद दिलाना चाहता था। आज याद रखना: $memoContent';
  }

  @override
  String memo_notification_cold(String memoContent) {
    return 'तुम्हें एक बात याद दिलानी है। आज मत भूलना: $memoContent';
  }

  @override
  String memo_notification_sunny(String memoContent) {
    return 'अरे, आज अभी एक ज़रूरी काम बाकी है! मत भूलना: $memoContent';
  }

  @override
  String memo_notification_lazy(String memoContent) {
    return 'मन तो अभी भी लेटे रहने का है, लेकिन तुम्हें याद दिलाना ज़रूरी है। आज मत भूलना: $memoContent';
  }

  @override
  String memo_notification_older(String memoContent) {
    return 'अच्छे बच्चे बनो और आज का काम मत भूलना। याद रखना: $memoContent';
  }

  @override
  String memo_notification_younger(String memoContent) {
    return 'मैंने तुम्हारे लिए अच्छे से याद रखा है! आज मत भूलना: $memoContent';
  }

  @override
  String memo_notification_mechanical(String memoContent) {
    return 'रिमाइंडर सक्रिय किया गया। आज का कार्य: $memoContent';
  }

  @override
  String memo_notification_default(String memoContent) {
    return 'आज मत भूलना: $memoContent';
  }

  @override
  String get recommendation_load_failed =>
      'फ़िलहाल सुझाव लोड नहीं किए जा सकते। कृपया बाद में फिर से प्रयास करें।';

  @override
  String get recommendation_reload => 'फिर से लोड करें';

  @override
  String get recommendation_empty =>
      'फ़िलहाल सुझाव देने के लिए कोई पात्र उपलब्ध नहीं है।';

  @override
  String get recommendation_title => 'आपके लिए चुनी गई मुलाकातें';

  @override
  String get recommendation_featured_title => 'पहले इनसे मिलें';

  @override
  String get recommendation_featured_subtitle =>
      'सबसे पहले वे मुलाकातें दिखाई जाएँगी जो आपके लिए सबसे उपयुक्त हैं।';

  @override
  String get recommendation_matched_behavior_title => 'आपकी पसंद के और करीब';

  @override
  String get recommendation_matched_initial_title =>
      'आपकी शुरुआती पसंद के आधार पर';

  @override
  String get recommendation_matched_behavior_subtitle =>
      'चौथे दिन के बाद से आपकी हाल की बातचीत भी क्रम को प्रभावित करेगी।';

  @override
  String get recommendation_matched_initial_subtitle =>
      'फ़िलहाल विकल्पों को सीमित करने के लिए शुरुआत में चुने गए टैग का उपयोग किया जाएगा।';

  @override
  String get recommendation_explore_title => 'शायद आपको ये भी पसंद आएँ';

  @override
  String get recommendation_explore_subtitle =>
      'कुछ सुझाव अनायास खोज के लिए रखे जाएँगे, ताकि आप कभी-कभी किसी अलग व्यक्ति से भी मिल सकें।';

  @override
  String get recommendation_refreshing =>
      'आपके लिए नई मुलाकातें तैयार की जा रही हैं……';

  @override
  String get recommendation_badge_for_you => 'आपके लिए';

  @override
  String get recommendation_badge_featured => 'विशेष मुलाकात';

  @override
  String get recommendation_badge_explore => 'खोजें';

  @override
  String get recommendation_default_occupation_hint =>
      'खोलकर देखें—शायद यही आपकी अगली दिल छू लेने वाली मुलाकात हो।';

  @override
  String get recommendation_explore_fallback =>
      'कुछ अलग आज़माएँ—शायद वही आपके दिल को छू जाए।';

  @override
  String get recommendation_behavior_hint_similar_type =>
      'हाल में आप इस प्रकार के पात्रों पर अधिक समय बिताते हैं';

  @override
  String get recommendation_behavior_hint_forming =>
      'आपकी बातचीत की पसंद धीरे-धीरे आकार ले रही है';

  @override
  String get recommendation_behavior_hint_recent =>
      'आपकी हाल की बातचीत के आधार पर चुना गया';

  @override
  String recommendation_reason_liked_tags(String tags) {
    return 'क्योंकि आपको पसंद है・$tags';
  }

  @override
  String get recommendation_reason_popular =>
      'हाल में कई लोगों ने इस पात्र को देखा है';

  @override
  String get recommendation_reason_default =>
      'शायद यही आपकी अगली सही मुलाकात हो';

  @override
  String get scene_delete_title => 'दृश्य मिटाएँ?';

  @override
  String scene_delete_content(String title) {
    return 'क्या आप वाकई「$title」को मिटाना चाहते हैं? इसे मिटाने के बाद वापस प्राप्त नहीं किया जा सकता।';
  }

  @override
  String get scene_unnamed => 'बिना शीर्षक का दृश्य';

  @override
  String get scene_cancel => 'रद्द करें';

  @override
  String get scene_delete => 'मिटाएँ';

  @override
  String get scene_delete_failed =>
      'मिटाया नहीं जा सका। कृपया बाद में फिर से प्रयास करें।';

  @override
  String get scene_start_failed =>
      'फ़िलहाल दृश्य शुरू नहीं किया जा सकता। कृपया बाद में फिर से प्रयास करें।';

  @override
  String get scene_end_title => 'दृश्य समाप्त करें?';

  @override
  String get scene_end_content =>
      'दृश्य समाप्त करने के बाद आप सामान्य चैट में लौट जाएँगे। वर्तमान बातचीत का इतिहास नहीं मिटाया जाएगा।';

  @override
  String get scene_end_action => 'दृश्य समाप्त करें';

  @override
  String get scene_ended => 'दृश्य समाप्त हो गया';

  @override
  String get scene_end_failed =>
      'फ़िलहाल दृश्य समाप्त नहीं किया जा सकता। कृपया बाद में फिर से प्रयास करें।';

  @override
  String get scene_active_label => 'अभी जारी है';

  @override
  String scene_opening(String opening) {
    return 'पात्र की शुरुआत: $opening';
  }

  @override
  String get scene_edit => 'संपादित करें';

  @override
  String get scene_start => 'दृश्य शुरू करें';

  @override
  String get scene_creator_load_failed =>
      'निर्माता के दृश्य लोड नहीं किए जा सके।';

  @override
  String get scene_creator_empty_title =>
      'फ़िलहाल निर्माता का कोई दृश्य नहीं है';

  @override
  String get scene_creator_empty_body =>
      'इस पात्र के निर्माता ने अभी तक कोई अतिरिक्त कहानी नहीं बनाई है।';

  @override
  String get scene_custom_load_failed => 'आपके बनाए दृश्य लोड नहीं किए जा सके।';

  @override
  String get scene_custom_empty_title =>
      'आपने अभी तक अपना कोई दृश्य नहीं बनाया है';

  @override
  String get scene_custom_empty_body =>
      'इस चैट के लिए सिर्फ़ अपनी एक कहानी बनाएँ।';

  @override
  String get scene_add => 'दृश्य जोड़ें';

  @override
  String get scene_title => 'दृश्य';

  @override
  String get scene_tab_creator => 'निर्माता के दृश्य';

  @override
  String get scene_tab_custom => 'स्वयं बनाएँ';

  @override
  String get chat_book_player => 'खिलाड़ी';

  @override
  String get chat_book_title => 'बातचीत का रिकॉर्ड';

  @override
  String get chat_book_export_pdf => 'PDF निर्यात करें';

  @override
  String get chat_book_brand => '— LoveyDovey';

  @override
  String get chat_book_change_cover => 'कवर बदलें';

  @override
  String get chat_book_cover_subtitle =>
      'हमारे साथ बिताए पल · बातचीत की स्मृति-पुस्तक';

  @override
  String get chat_book_choose_cover => 'स्मृति-पुस्तक का कवर चुनें';

  @override
  String get chat_book_initial_story => 'आरंभिक कहानी';

  @override
  String chat_book_transcript_title(String characterName) {
    return '$characterName · बातचीत का रिकॉर्ड';
  }

  @override
  String chat_book_continuation(String name) {
    return '$name · जारी';
  }

  @override
  String get chat_book_previous_page => 'पिछला पृष्ठ';

  @override
  String get chat_book_next_page => 'अगला पृष्ठ';

  @override
  String get chat_book_photo_message => '〔चित्र〕';

  @override
  String get chat_book_audio_message => '〔वॉइस संदेश〕';

  @override
  String get chat_book_generic_message => '〔संदेश〕';

  @override
  String chat_book_export_failed(String error) {
    return 'PDF निर्यात नहीं किया जा सका: $error';
  }

  @override
  String email_policy_open_failed(String title) {
    return '$title नहीं खोला जा सका। कृपया नेटवर्क की जाँच करके फिर से प्रयास करें।';
  }

  @override
  String email_policy_read_instruction(String title) {
    return 'कृपया पहले पूरा $title खोलकर पढ़ें। पढ़ने के बाद「LoveyDovey」पर वापस आएँ और「मैंने पढ़ लिया है और सहमत हूँ」दबाएँ।';
  }

  @override
  String get email_policy_opening => 'खोला जा रहा है……';

  @override
  String email_policy_read_full(String title) {
    return 'पूरा $title पढ़ें';
  }

  @override
  String email_policy_opened_ready(String title) {
    return '$title खोल लिया गया है। अब आप अपनी सहमति की पुष्टि कर सकते हैं।';
  }

  @override
  String email_policy_not_opened(String title) {
    return '$title अभी तक नहीं खोला गया है।';
  }

  @override
  String get email_policy_cancel_login => 'लॉगिन रद्द करें';

  @override
  String get email_policy_agree => 'मैंने पढ़ लिया है और सहमत हूँ';

  @override
  String get email_policy_status_check_failed =>
      'फ़िलहाल शर्तों की सहमति की स्थिति की पुष्टि नहीं की जा सकती। कृपया बाद में फिर से प्रयास करें।';

  @override
  String get email_policy_login_notice =>
      'पहली बार लॉग इन करने या शर्तें अपडेट होने पर आपको सेवा की शर्तें और गोपनीयता नीति पढ़कर उनसे सहमत होना होगा।';

  @override
  String get email_policy_refresh => 'रीफ़्रेश करें';

  @override
  String get email_policy_page_load_failed => 'पृष्ठ लोड नहीं किया जा सका';

  @override
  String get email_policy_check_network =>
      'कृपया नेटवर्क की जाँच करके फिर से प्रयास करें।';

  @override
  String get email_policy_reload => 'फिर से लोड करें';

  @override
  String get login_method_info_google_title => 'Google से तुरंत लॉग इन करें';

  @override
  String get login_method_info_apple_title => 'Apple से लॉग इन करें';

  @override
  String get login_method_info_facebook_title => 'Facebook से लॉग इन करें';

  @override
  String get login_method_info_email_title => 'LoveyDovey खाता (ईमेल)';

  @override
  String get login_method_info_email_provider => 'LoveyDovey खाता (ईमेल)';

  @override
  String login_method_info_content(String providerName) {
    return '$providerName का उपयोग करके「LoveyDovey」में लॉग इन करें।\n\nकृपया ध्यान दें:\n\n• $providerName और अन्य लॉगिन विधियाँ अलग-अलग खाता प्रणालियाँ हैं।\n\n• यदि आपने $providerName से खाता बनाया है, तो कृपया आगे भी इसी विधि से लॉग इन करें।\n\n• पात्रों का डेटा, बातचीत का इतिहास और खरीदी गई सामग्री अन्य लॉगिन विधियों के साथ साझा नहीं की जाएगी।\n\nअलग-अलग खाते बनने और डेटा साझा न हो पाने से बचने के लिए, पहली बार लॉग इन करने के बाद भी उसी लॉगिन विधि का उपयोग करते रहने की सलाह दी जाती है।';
  }

  @override
  String get login_method_info_got_it => 'समझ गया';

  @override
  String creator_studio_delete_failed(String error) {
    return 'मिटाया नहीं जा सका: $error';
  }

  @override
  String get creator_studio_subtitle =>
      'प्रेरणाएँ सहेजें, पात्रों को व्यवस्थित करें और धीरे-धीरे अपनी रचना पूरी करें';

  @override
  String creator_studio_load_failed(String error) {
    return 'स्टूडियो लोड नहीं किया जा सका: $error';
  }

  @override
  String get creator_studio_add_character => 'पात्र जोड़ें';

  @override
  String get creator_studio_public_title => 'सार्वजनिक पात्र';

  @override
  String get creator_studio_public_subtitle =>
      'प्रकाशित और अन्य खिलाड़ियों के लिए उपलब्ध';

  @override
  String get creator_studio_public_empty =>
      'फ़िलहाल कोई सार्वजनिक पात्र नहीं है';

  @override
  String get creator_studio_private_title => 'निजी पात्र';

  @override
  String get creator_studio_private_subtitle => 'केवल आपको दिखाई देते हैं';

  @override
  String get creator_studio_private_empty => 'फ़िलहाल कोई निजी पात्र नहीं है';

  @override
  String get creator_studio_draft_title => 'ड्राफ़्ट';

  @override
  String get creator_studio_draft_subtitle => 'अभी अधूरी रचनाएँ';

  @override
  String get creator_studio_draft_empty => 'फ़िलहाल कोई अधूरा ड्राफ़्ट नहीं है';

  @override
  String get creator_studio_draft_empty_title =>
      'यहाँ अभी कोई ड्राफ़्ट नहीं है';

  @override
  String get creator_studio_draft_empty_hint =>
      'प्रेरणा मिलते ही उसे पहले यहाँ लिख लें';

  @override
  String get creator_studio_status_public => 'सार्वजनिक';

  @override
  String get creator_studio_status_private => 'निजी';

  @override
  String get creator_studio_status_draft => 'ड्राफ़्ट';

  @override
  String get creator_studio_character_load_failed =>
      'पात्र का डेटा लोड नहीं किया जा सका';

  @override
  String get creator_studio_delete_draft_tooltip => 'ड्राफ़्ट मिटाएँ';

  @override
  String get creator_studio_unnamed_creator => 'अनाम निर्माता';

  @override
  String get creator_studio_no_bio => 'परिचय अभी तक नहीं लिखा गया है';

  @override
  String get chat_input_tools => 'टूल';

  @override
  String get chat_input_expand_tools => 'टूल दिखाएँ';

  @override
  String get chat_input_stop => 'रोकें';

  @override
  String get chat_input_send => 'भेजें';

  @override
  String get chat_side_menu_section_chat => 'चैट';

  @override
  String get chat_side_menu_section_relationship => 'रिश्ता';

  @override
  String get chat_side_menu_section_memory => 'स्मृति प्रबंधन';

  @override
  String get character_navigator_confidential_title => 'गोपनीय फ़ाइल';

  @override
  String get character_navigator_unavailable_message =>
      'यह पात्र निजी किया गया, प्लेटफ़ॉर्म से हटाया गया, नियमों के उल्लंघन के कारण संग्रहित किया गया या मिटाया गया हो सकता है।';

  @override
  String get character_navigator_got_it => 'समझ गया';

  @override
  String get character_navigator_load_failed_title => 'लोड नहीं किया जा सका';

  @override
  String get character_navigator_load_failed_message =>
      'पात्र का डेटा अस्थायी रूप से उपलब्ध नहीं है। कृपया बाद में फिर से प्रयास करें।';

  @override
  String get character_navigator_confirm => 'ठीक है';

  @override
  String get character_profile_add_bookmark => 'पात्र सहेजें';

  @override
  String get character_profile_remove_bookmark => 'सहेजे गए पात्रों से हटाएँ';

  @override
  String get character_profile_pronoun_female => 'वह';

  @override
  String get character_profile_pronoun_male => 'वह';

  @override
  String get character_profile_pronoun_neutral => 'वे';

  @override
  String get chat_home_pin_limit_reached =>
      'आप अधिकतम 3 चैट पिन कर सकते हैं। कृपया पहले किसी अन्य चैट को अनपिन करें।';

  @override
  String get chat_home_pinned_success => 'चैट पिन कर दी गई';

  @override
  String get chat_home_unpinned_success => 'चैट अनपिन कर दी गई';

  @override
  String chat_home_pin_update_failed(String error) {
    return 'पिन की स्थिति अपडेट नहीं की जा सकी: $error';
  }

  @override
  String get chat_home_unpin => 'अनपिन करें';

  @override
  String get chat_home_pin => 'चैट पिन करें';

  @override
  String chat_home_time_label(String time) {
    return 'समय: $time';
  }

  @override
  String get main_check_in_already_done => 'आप आज पहले ही चेक-इन कर चुके हैं';

  @override
  String get nav_recommend => 'सुझाव';

  @override
  String get moments_auto_reply_title =>
      'AI को खिलाड़ियों की पोस्ट का अपने आप जवाब देने दें';

  @override
  String get moments_auto_reply_description =>
      'इसे चालू करने पर सिस्टम इस पात्र को खिलाड़ियों की पोस्ट का जवाब देने के लिए चुन सकता है।';

  @override
  String get mailOriginalQuestionLabel => 'आपका मूल प्रश्न';

  @override
  String get hidden_moments_empty_hint => 'अभी तक कोई छिपी हुई पोस्ट नहीं है';

  @override
  String get moment_search_unavailable =>
      'खोज अस्थायी रूप से उपलब्ध नहीं है। कृपया बाद में फिर से प्रयास करें।';

  @override
  String get moment_search_hint => 'सार्वजनिक पोस्ट, पात्र या निर्माता खोजें';

  @override
  String get moment_search_instruction =>
      'पोस्ट की सामग्री, पात्र का नाम या निर्माता का नाम दर्ज करें';

  @override
  String get moment_search_no_results =>
      'कोई संबंधित सार्वजनिक पोस्ट नहीं मिली';

  @override
  String get settingsErrorTitle => 'कोई त्रुटि हुई';

  @override
  String get settingsChangePasswordSubtitle =>
      'वर्तमान पासवर्ड सत्यापित करें, फिर नया लॉगिन पासवर्ड सेट करें';

  @override
  String get settingsCreatorGuidelines => 'निर्माता दिशानिर्देश';

  @override
  String get settingsPlayGuide => 'खेलने की मार्गदर्शिका';

  @override
  String get language_selection_subtitle => 'अपनी पसंदीदा भाषा चुनें';

  @override
  String get search_character_hint => 'पात्र, निर्माता, पेशा या टैग खोजें';

  @override
  String get search_character_clear => 'साफ़ करें';

  @override
  String get search_character_recent => 'हाल की खोजें';

  @override
  String get search_character_load_failed =>
      'खोज का डेटा लोड नहीं किया जा सका। कृपया बाद में फिर से प्रयास करें।';

  @override
  String get search_character_popular => 'अभी सबकी पसंद';

  @override
  String search_character_result_count(int count) {
    return '$count पात्र मिले';
  }

  @override
  String get shop_tab_monthly => 'मासिक पास';

  @override
  String shop_joined_days(int days) {
    return 'आपको LoveyDovey में आए $days दिन हो गए हैं';
  }

  @override
  String get shop_vip_tier_1_title => 'पहली नज़र का प्यार';

  @override
  String get shop_vip_tier_1_reward => '20 फूल पॉइंट + विशेष शुरुआती उपाधि';

  @override
  String get shop_vip_tier_2_title => 'रोशनी की धड़कन';

  @override
  String get shop_vip_tier_2_reward => 'विशेष अवतार फ़्रेम 【रोशनी की धड़कन】';

  @override
  String get shop_vip_tier_3_title => 'तारों की फुसफुसाहट';

  @override
  String get shop_vip_tier_3_reward => 'विशेष चैट बबल + 50 फूल पॉइंट';

  @override
  String get shop_vip_tier_4_title => 'रोमांटिक सूर्यास्त';

  @override
  String get shop_vip_tier_4_reward => 'विशेष ऐप आइकन';

  @override
  String get shop_vip_tier_5_title => 'धड़कता दिल';

  @override
  String get shop_vip_tier_5_reward =>
      'स्क्रीन टैप प्रभाव (Lottie) + 100 फूल पॉइंट';

  @override
  String get shop_vip_tier_6_title => 'अनंत वचन';

  @override
  String get shop_vip_tier_6_reward =>
      'उन्नत एनिमेटेड अवतार फ़्रेम + 200 फूल पॉइंट';

  @override
  String get shop_vip_tier_7_title => 'आत्माओं का मिलन';

  @override
  String get shop_vip_tier_7_reward =>
      'एनिमेटेड चैट बबल प्रभाव + विशेष उन्नत उपाधि';

  @override
  String get shop_vip_tier_8_title => 'सिर्फ़ तुम्हारे लिए';

  @override
  String get shop_vip_tier_8_reward =>
      'प्रीमियम एनिमेटेड नेमप्लेट + 500 फूल पॉइंट';

  @override
  String get shop_vip_tier_9_title => 'चमकती आकाशगंगा';

  @override
  String get shop_vip_tier_9_reward =>
      'विशेष प्रवेश Lottie प्रभाव + विशेष ग्राहक सहायता';

  @override
  String get shop_vip_tier_10_title => 'सर्वोच्च प्रिय';

  @override
  String get shop_vip_tier_10_reward =>
      '【विशेष वास्तविक VIP उपहार बॉक्स】 (हस्तलिखित पत्र + पात्र की गुड़िया)';

  @override
  String get shop_vip_total_bond => 'कुल रोमांटिक बंधन';

  @override
  String get shop_vip_all_unlocked =>
      'आपने सभी प्रीमियम सुविधाएँ अनलॉक कर ली हैं!';

  @override
  String shop_vip_next_unlock(int amount) {
    return 'अगला स्तर अनलॉक करने के लिए NT\$ $amount और रीचार्ज करें';
  }

  @override
  String get call_connecting => 'कॉल कनेक्ट हो रही है...';

  @override
  String get call_listening_auto_send =>
      'सुना जा रहा है... (बोलना पूरा होने पर अपने आप भेज दिया जाएगा)';

  @override
  String get call_listening_release_to_send =>
      'सुना जा रहा है... (भेजने के लिए उँगली छोड़ें)';

  @override
  String call_sending_transcript(String text) {
    return ' $text\n\n(भेजा जा रहा है...)';
  }

  @override
  String get help_translation_fallback =>
      'इस भाषा में खेलने की गाइड अभी उपलब्ध नहीं है। फिलहाल इसे पारंपरिक चीनी भाषा में दिखाया जाएगा।';

  @override
  String get help_all_categories => 'सभी';

  @override
  String get help_subtitle_companion =>
      'रोज़मर्रा की सुविधाएँ और उपयोगी सहायक टूल';

  @override
  String get help_subtitle_ai_chat => 'चैट, आवाज़ और स्मार्ट इंटरैक्शन';

  @override
  String get help_subtitle_creation => 'पात्र सेटिंग और रचना संबंधी सुविधाएँ';

  @override
  String get help_subtitle_explore =>
      'पात्रों और गेम की सामग्री को एक्सप्लोर करें';

  @override
  String get help_subtitle_care => 'स्नेहपूर्ण साथ और रोज़मर्रा की देखभाल';

  @override
  String get help_subtitle_general =>
      'सामान्य सुविधाएँ और उपयोग संबंधी निर्देश';

  @override
  String get chat_interact_fun => 'मज़ेदार गतिविधियाँ';

  @override
  String get memo_notification_permission_missing =>
      'सूचनाओं की अनुमति अभी चालू नहीं है। मेमो फिर भी सहेजा जाएगा, लेकिन सिस्टम रिमाइंडर दिखाई नहीं देगा।';

  @override
  String memo_saved_with_reminder(String characterName) {
    return 'मेमो सहेज लिया गया है। $characterName आपको याद दिलाएगा!';
  }

  @override
  String get memo_saved_without_notification =>
      'मेमो सहेज लिया गया है, लेकिन सूचनाओं की अनुमति अभी चालू नहीं है।';

  @override
  String memo_updated_with_reminder(String characterName) {
    return 'मेमो अपडेट कर दिया गया है। $characterName आपको याद दिलाएगा!';
  }

  @override
  String get memo_updated_without_notification =>
      'मेमो अपडेट कर दिया गया है, लेकिन फ़िलहाल सूचनाओं की अनुमति उपलब्ध नहीं है।';

  @override
  String memo_load_error(String error) {
    return 'डेटा लोड करते समय त्रुटि हुई: $error';
  }

  @override
  String get story_summary_content_required =>
      'कहानी की सामग्री खाली नहीं हो सकती';

  @override
  String get story_summary_edit_hint => 'अपनी साझा कहानी लिखें...';

  @override
  String get profile_section_basic_info => 'बुनियादी जानकारी';

  @override
  String get profile_section_about_me => 'मेरे बारे में';

  @override
  String get dice_duel_you => 'आप';

  @override
  String get dice_duel_result_saved => 'मुकाबले का परिणाम सहेज लिया गया है!';

  @override
  String get dice_duel_rolling => 'ब्रह्मांडीय ऊर्जा एकत्रित हो रही है...';

  @override
  String get butterfly_loading_connecting => 'समय से जुड़ रहे हैं...';

  @override
  String get character_block_login_required =>
      'किसी पात्र को ब्लॉक करने से पहले लॉग इन करें';

  @override
  String get character_block_self_forbidden =>
      'आप अपने बनाए हुए पात्र को ब्लॉक नहीं कर सकते';

  @override
  String get character_block_title => 'पात्र को ब्लॉक करें';

  @override
  String character_block_confirm_message(String characterName) {
    return 'क्या आप वाकई “$characterName” को ब्लॉक करना चाहते हैं?\n\nब्लॉक करने के बाद यह पात्र मुलाकात और मोमेंट्स जैसी सुझाई गई सामग्री में दिखाई नहीं देगा।';
  }

  @override
  String get character_block_confirm => 'ब्लॉक करने की पुष्टि करें';

  @override
  String character_block_success(String characterName) {
    return '“$characterName” को ब्लॉक कर दिया गया है';
  }

  @override
  String get character_block_failed =>
      'पात्र को ब्लॉक नहीं किया जा सका। कृपया बाद में फिर प्रयास करें';

  @override
  String get character_unblock_success => 'पात्र को अनब्लॉक कर दिया गया है';

  @override
  String get character_unblock_failed =>
      'पात्र को अनब्लॉक नहीं किया जा सका। कृपया बाद में फिर प्रयास करें';

  @override
  String get character_report_login_required =>
      'किसी पात्र की रिपोर्ट करने से पहले लॉग इन करें';

  @override
  String get character_report_self_forbidden =>
      'आप अपने बनाए हुए पात्र की रिपोर्ट नहीं कर सकते';

  @override
  String get character_report_submitted =>
      'रिपोर्ट भेज दी गई है। हम इसकी समीक्षा करेंगे';

  @override
  String get character_report_open_failed =>
      'रिपोर्ट पेज नहीं खोला जा सका। कृपया बाद में फिर प्रयास करें';

  @override
  String chat_loader_error(String error) {
    return 'लोड नहीं हो सका: $error';
  }

  @override
  String get announcement_connection_failed =>
      'कनेक्शन विफल रहा। कृपया बाद में फिर प्रयास करें';

  @override
  String get announcement_latest => 'नवीनतम';

  @override
  String announcement_published_at(String date) {
    return 'प्रकाशित होने की तारीख: $date';
  }

  @override
  String get announcement_operations_team => 'LoveyDovey संचालन टीम';

  @override
  String get legal_creator_guidelines => 'क्रिएटर दिशानिर्देश';

  @override
  String get legal_refresh => 'रीफ़्रेश करें';

  @override
  String get legal_page_load_failed => 'पेज लोड नहीं हो सका';

  @override
  String get legal_check_connection_retry =>
      'कृपया अपना इंटरनेट कनेक्शन जाँचें और फिर से प्रयास करें।';

  @override
  String get legal_reload => 'फिर से लोड करें';

  @override
  String get chat_web_purchase_unavailable =>
      'वेब संस्करण पर फ़िलहाल खरीदारी उपलब्ध नहीं है। फ़्लावर पॉइंट्स या सदस्यता खरीदने के लिए कृपया LoveyDovey ऐप का उपयोग करें।';

  @override
  String get chat_dont_show_again => 'यह संदेश दोबारा न दिखाएँ';

  @override
  String get chat_menu_save_transcript => 'चैट इतिहास सहेजें';

  @override
  String get chat_menu_reply_model => 'जवाब देने वाला मॉडल';

  @override
  String get chat_reply_model_menu_tip =>
      'जवाब देने वाला मॉडल अब दूसरी जगह मिल सकता है! इसे अब ऊपर दाईं ओर मौजूद मेन्यू में देखें।';

  @override
  String get defaultProfileName => 'डिफ़ॉल्ट प्रोफ़ाइल';

  @override
  String get creator_social_links_manage => 'सोशल लिंक प्रबंधित करें';

  @override
  String get creator_social_links_title => 'व्यक्तिगत और सोशल लिंक';

  @override
  String get creator_social_links_hint =>
      'वे लिंक जोड़ें जिन्हें आप अपने क्रिएटर पेज पर सार्वजनिक रूप से दिखाना चाहते हैं। खाली छोड़े गए फ़ील्ड दिखाई नहीं देंगे।';

  @override
  String get creator_social_links_website => 'व्यक्तिगत वेबसाइट';

  @override
  String get creator_social_links_saved => 'सोशल लिंक सहेज लिए गए हैं';

  @override
  String get creator_social_links_load_failed =>
      'सोशल लिंक लोड नहीं हो सके। कृपया बाद में फिर प्रयास करें';

  @override
  String get creator_social_links_save_failed =>
      'सोशल लिंक सहेजे नहीं जा सके। कृपया बाद में फिर प्रयास करें';

  @override
  String get creator_social_links_open_failed => 'यह लिंक नहीं खोला जा सका';

  @override
  String get chat_regenerate_bottom_tip =>
      '“फिर से बनाएँ” अब यहाँ है! अलग जवाब चाहिए तो इस बटन का उपयोग करें।';

  @override
  String get chat_continue_bottom_tip =>
      '“जारी रखें” अब यहाँ है! पात्र से आगे बात करवानी हो तो इस बटन का उपयोग करें।';

  @override
  String get languageSelectionSubtitle =>
      'वह भाषा चुनें जिसका उपयोग करना आपको सबसे सहज लगता है';

  @override
  String get chatStatusBarTitle => 'स्थिति';

  @override
  String get chatStatusBarSubtitle => 'चैट में दिखाने वाली जानकारी चुनें';

  @override
  String get chatStatusMood => 'मूड';

  @override
  String get chatStatusOutfit => 'पोशाक';

  @override
  String get chatStatusRelationship => 'रिश्ता';

  @override
  String get chatStatusThought => 'विचार';

  @override
  String get chatStatusWeather => 'मौसम';

  @override
  String get chatStatusCurrentState => 'वर्तमान स्थिति';

  @override
  String get chatStatusAction => 'क्रिया';

  @override
  String get chatStatusAffinity => 'लगाव';

  @override
  String get chatPreferenceTitle => 'चैट प्राथमिकताएँ';

  @override
  String get chatPreferenceSubtitle =>
      'ये सेटिंग केवल इस चैट पर लागू होती हैं और तब तक सक्रिय रहेंगी जब तक आप उन्हें बदल या साफ़ नहीं करते।';

  @override
  String get chatPreferenceHint =>
      'उदाहरण:\\nमुझे बेबी मत कहो\\nजवाब थोड़े छोटे रखो\\nमेरी ओर से बार-बार हरकतें या भाव न जोड़ो';

  @override
  String get chatPreferenceClear => 'साफ़ करें';

  @override
  String get chatSettingsDone => 'पूरा';

  @override
  String get chat_mode_resonance => 'अनुनाद';

  @override
  String get chat_mode_gemini_cost =>
      'हर दिन पहली 10 बार मुफ्त, उसके बाद 1 अंक';

  @override
  String get chat_mode_gemini_desc =>
      'हल्की-फुल्की बातचीत और रोज़मर्रा के साथ के लिए उपयुक्त।';

  @override
  String get chat_mode_story_cost => '5 अंक';

  @override
  String get chat_mode_immersive_cost => '7 अंक';

  @override
  String get chat_mode_resonance_cost => '10 अंक';

  @override
  String get chat_mode_resonance_desc =>
      'भावनाओं, रिश्ते के तनाव और किरदार की प्रतिक्रियाओं को अधिक बारीकी से आगे बढ़ाता है।';

  @override
  String get chat_mode_gemini_cost_short => '1 फूल';

  @override
  String get chat_mode_story_cost_short => '5 फूल';

  @override
  String get chat_mode_immersive_cost_short => '7 फूल';

  @override
  String get chat_mode_resonance_cost_short => '10 फूल';

  @override
  String get notification_channel_chat_description =>
      'किरदारों के नवीनतम जवाब और गेम रिमाइंडर प्राप्त करने के लिए उपयोग किया जाता है।';

  @override
  String get subscription_star_contract_name =>
      'Lianlian Shiguang · स्टार कॉन्ट्रैक्ट';

  @override
  String moment_notification_comment_on_your_post(
      Object commentText, Object senderNickname) {
    return '$senderNickname ने आपकी पोस्ट पर टिप्पणी की: “$commentText”';
  }

  @override
  String get moment_notification_new_reply_title =>
      'आपकी पोस्ट पर नया जवाब! 💬';

  @override
  String get moment_notification_character_popularity_title =>
      'किरदार की लोकप्रियता तेजी से बढ़ रही है! 🔥';

  @override
  String get font_size_small => 'छोटा';

  @override
  String get font_size_standard => 'मानक';

  @override
  String get font_size_slightly_large => 'थोड़ा बड़ा';

  @override
  String get font_size_large => 'बड़ा';

  @override
  String get font_size_extra_large => 'बहुत बड़ा';

  @override
  String get font_selection_title => 'फ़ॉन्ट';

  @override
  String get font_selection_description =>
      'कहानियाँ पढ़ने और चैट करने के लिए सबसे आरामदायक फ़ॉन्ट चुनें।';

  @override
  String get font_size_title => 'फ़ॉन्ट आकार';

  @override
  String get font_selection_tagline =>
      'जिसे आप पसंद करते हैं, उसके साथ अपनी कहानी एक बार फिर लिखें।';

  @override
  String font_selection_applied_message(Object value1) {
    return '“$value1” लागू किया गया';
  }

  @override
  String get font_selection_local_storage_note =>
      'फ़ॉन्ट और आकार तुरंत लागू होकर इस डिवाइस पर सहेजे जाएंगे। डिफ़ॉल्ट रूप वापस करने पर सेटिंग “Shiguang Serif + मानक” पर लौट जाएगी।';

  @override
  String get inbox_customer_service_report => 'ग्राहक सहायता रिपोर्ट';

  @override
  String get inbox_content_text_message_player_title_send =>
      'खिलाड़ी द्वारा भेजा गया शीर्षक';

  @override
  String get inbox_content_text_message_player_content_send =>
      'खिलाड़ी द्वारा भेजी गई सामग्री';

  @override
  String avatar_frame_equipped_message(Object value1) {
    return '“$value1” लगाया गया';
  }

  @override
  String get avatar_frame_unequip_frame_snackbar => 'अवतार फ़्रेम हटाया गया';

  @override
  String get avatar_frame_unequip_frame_message_event => 'इवेंट अवतार फ़्रेम';

  @override
  String get avatar_frame_message => 'अवतार फ़्रेम';

  @override
  String avatar_frame_load_failed(Object value1) {
    return 'अवतार फ़्रेम लोड करने में विफल: $value1';
  }

  @override
  String get avatar_frame_parse_frames_message_select =>
      'वह अवतार फ़्रेम चुनें जिसे आप उपयोग करना चाहते हैं';

  @override
  String get avatar_frame_parse_frames_message_event =>
      'इवेंट से मिले अवतार फ़्रेम स्थायी रूप से रखे जाते हैं और किसी भी समय बदले या हटाए जा सकते हैं।';

  @override
  String get avatar_frame_parse_frames_title => 'अवतार फ़्रेम का उपयोग न करें';

  @override
  String get avatar_frame_parse_frames_subtitle_avatar => 'मूल अवतार दिखाएँ';

  @override
  String get avatar_frame_parse_frames_message_event_shop_redeem_current =>
      'आपके पास अभी कोई अवतार फ़्रेम नहीं है।\nइवेंट शॉप से रिडीम किए गए फ़्रेम यहाँ दिखाई देंगे।';

  @override
  String get avatar_frame_parse_frames_message_event_variant_b =>
      'सीमित इवेंट अवतार फ़्रेम';

  @override
  String get background_settings_message => 'सीमित बैकग्राउंड';

  @override
  String get background_title_exclusive_photo_current =>
      'अभी कोई विशेष फ़ोटो नहीं है';

  @override
  String get background_subtitle_unlock_character_photo =>
      'बाद में अनलॉक की गई किरदार फ़ोटो यहाँ दिखाई देंगी।';

  @override
  String get background_title_login =>
      'सीमित बैकग्राउंड देखने के लिए लॉग इन करें';

  @override
  String get background_subtitle_redeem_chat_event =>
      'इवेंट से मिले चैट बैकग्राउंड यहाँ सहेजे जाएंगे।';

  @override
  String get background_title =>
      'आपने अभी कोई सीमित बैकग्राउंड प्राप्त नहीं किया है';

  @override
  String get background_subtitle_event_shop_redeem_chat =>
      'इवेंट शॉप से रिडीम किए गए चैट बैकग्राउंड यहाँ दिखाई देंगे।';

  @override
  String get background_is_limited_background_type_message_chat_event =>
      'सीमित इवेंट चैट बैकग्राउंड';

  @override
  String background_is_limited_background_type_message_current_chat(
      Object value1) {
    return '“$value1” को मौजूदा चैट का बैकग्राउंड बनाना चाहते हैं?';
  }

  @override
  String character_edit_message_character_settings(Object value1) {
    return '[किरदार का व्यक्तित्व और सेटिंग्स]\n$value1';
  }

  @override
  String character_edit_message(Object value1) {
    return '[बोलने का लहजा और शैली]\n$value1';
  }

  @override
  String character_edit_message_variant_b(Object value1) {
    return '[सामाजिक और परिवेश के साथ बातचीत]\n$value1';
  }

  @override
  String character_edit_save_to_draft_message_current_character(Object value1) {
    return 'मौजूदा मुख्य किरदार: 【$value1】\n';
  }

  @override
  String character_edit_message_back(Object result) {
    return '🚪 मूल ProfilePage पर वापस जा रहे हैं: $result';
  }

  @override
  String character_edit_save_character_message(Object value1) {
    return '📦 यादों के $value1 अंश स्थानांतरित करने की तैयारी:';
  }

  @override
  String character_edit_message_complete(Object value1) {
    return '✅ यादों के $value1 अंशों का स्थानांतरण पूरा हुआ';
  }

  @override
  String character_edit_preload_first_voice_sample_message_background_start(
      Object voiceId) {
    return '⏳ पहले Voice को बैकग्राउंड में प्रीलोड करना शुरू: $voiceId';
  }

  @override
  String get character_edit_preload_first_voice_sample_message_update =>
      '⚠️ Voice सूची अपडेट हुई; पुराने प्रीलोड परिणाम छोड़े जा रहे हैं';

  @override
  String
      get character_edit_preload_first_voice_sample_message_background_complete =>
          '✅ पहले Voice का बैकग्राउंड प्रीलोड पूरा हुआ';

  @override
  String get character_edit_preload_first_voice_sample_message_failed =>
      '⚠️ पहला Voice प्रीलोड नहीं हो सका:';

  @override
  String character_edit_preload_first_voice_sample_message(Object value1) {
    return '✅ matchVoiceFromBank ने लौटाया: $value1';
  }

  @override
  String get character_edit_error_voice =>
      'वॉइस सेवा के जवाब का प्रारूप गलत है';

  @override
  String get character_edit_error_voice_variant_b =>
      'वॉइस सेवा ने previews नहीं लौटाए';

  @override
  String character_edit_message_success_voice_match(Object value1) {
    return '✅ Voice Bank की $value1 आवाज़ों का सफलतापूर्वक मिलान हुआ';
  }

  @override
  String get character_edit_message_failed_match =>
      '========== Voice Bank मिलान विफल ==========';

  @override
  String get character_edit_message_error_match =>
      '========== Voice Bank मिलान में अज्ञात त्रुटि ==========';

  @override
  String get character_edit_preview_voice_sample_error_preview =>
      'पूर्वावलोकन सेवा के जवाब का प्रारूप गलत है';

  @override
  String get character_edit_preview_voice_sample_error_preview_variant_b =>
      'पूर्वावलोकन ऑडियो डेटा खाली है';

  @override
  String get character_edit_preview_voice_sample_error_failed_preview =>
      'पूर्वावलोकन ऑडियो का विश्लेषण विफल';

  @override
  String get character_edit_test_voice_settings_message_failed =>
      '========== testVoiceSettings विफल ==========';

  @override
  String character_edit_confirm_voice_selection_message_selected(
      Object realVoiceId) {
    return '✅ वास्तविक Voice ID चुनी गई: $realVoiceId';
  }

  @override
  String
      get character_edit_confirm_voice_selection_message_save_failed_select =>
          '========== Voice Bank चयन सहेजना विफल ==========';

  @override
  String
      get character_edit_confirm_voice_selection_message_failed_voice_selected =>
          '========== Voice Bank की आवाज़ का चयन विफल ==========';

  @override
  String get character_to_map_message_creator => 'रहस्यमय क्रिएटर';

  @override
  String get character_get_character_by_id_message_load_background_story =>
      'बैकस्टोरी लोड हो रही है...';

  @override
  String get character_get_character_by_id_message_sync =>
      'शुरुआती कहानी सिंक हो रही है...';

  @override
  String get character_get_character_by_id_message =>
      'पहली पंक्ति तैयार की जा रही है...';

  @override
  String get character_get_character_by_id_message_background =>
      'बैकग्राउंड लोड हो रहा है...';

  @override
  String get character_get_character_by_id_message_load =>
      'विश्व सेटिंग लोड हो रही है...';

  @override
  String get character_get_character_by_id_message_load_settings =>
      'किरदार की मुख्य सेटिंग लोड हो रही है...';

  @override
  String get character_get_character_by_id_message_variant_b =>
      'व्यक्तित्व लोड हो रहा है...';

  @override
  String get character_get_character_by_id_message_appearance =>
      'दिखावट का विवरण लोड हो रहा है...';

  @override
  String get character_get_character_by_id_message_variant_c =>
      'बोलने का अंदाज़ लोड हो रहा है...';

  @override
  String get character_get_character_by_id_message_load_variant_b =>
      'अभी लोड नहीं हुआ';

  @override
  String get character_get_character_by_id_message_variant_d => 'अजनबी';

  @override
  String get character_get_character_by_id_message_load_variant_c =>
      'संवाद उदाहरण लोड हो रहे हैं...';

  @override
  String get character_get_character_by_id_message_variant_e => 'पहली मुलाकात';

  @override
  String get character_get_character_by_id_message_variant_f => 'परिचित';

  @override
  String get character_get_character_by_id_message_variant_g => 'नज़दीकियाँ';

  @override
  String get chat_input_message_sticker => 'स्टिकर';

  @override
  String get chat_text => 'आज की मुफ़्त कैज़ुअल चैट सीमा पूरी हो गई है';

  @override
  String get chat_message_flowers_today_continue =>
      'आज की 10 मुफ़्त कैज़ुअल चैट पूरी हो चुकी हैं।\n\nअब हर कैज़ुअल चैट के लिए 1 फूल लगेगा। जारी रखें?';

  @override
  String get chat_text_continue => 'सहमत होकर जारी रखें';

  @override
  String get chat_empty_message_label_current_sticker =>
      'अभी उपयोग के लिए कोई स्टिकर उपलब्ध नहीं है।';

  @override
  String get chat_empty_message_label_sticker =>
      'हाल में उपयोग किए गए कोई स्टिकर नहीं हैं';

  @override
  String get chat_empty_message_label_sticker_variant_b =>
      'कोई पसंदीदा स्टिकर नहीं हैं';

  @override
  String get chat_empty_message_label_current_sticker_variant_b =>
      'अभी उपयोग के लिए कोई स्टिकर उपलब्ध नहीं है';

  @override
  String get chat_empty_message_sticker => 'मेरे स्टिकर';

  @override
  String get chat_empty_message => 'हाल में उपयोग किए गए';

  @override
  String get chat_empty_message_variant_b => 'पसंदीदा';

  @override
  String get chat_send_sticker_message_current_unavailable_sticker =>
      'यह स्टिकर अभी उपलब्ध नहीं है';

  @override
  String chat_message_theater(Object sceneTitle) {
    return '—— थिएटर・$sceneTitle ——';
  }

  @override
  String get chat_handle_regenerate_button_message_character_reply_again =>
      'किरदार का पिछला जवाब फिर से बनाया जाएगा।';

  @override
  String creator_profile_reason_tile_message_report_select_reason(
      Object creatorName) {
    return '“$creatorName” की रिपोर्ट करने का कारण चुनें:';
  }

  @override
  String get widget_key_message => 'स्थिति';

  @override
  String get widget_key_message_variant_b => 'स्थान';

  @override
  String get widget_label_character => 'अभी किरदार की कोई स्थिति नहीं है';

  @override
  String get widget_format_post_time_label_moment_latest => 'नवीनतम पोस्ट';

  @override
  String get widget_format_post_time_label_update_moment =>
      'अभी-अभी पोस्ट अपडेट की';

  @override
  String widget_format_post_time_label_minutes_ago_update_moment(
      Object value1) {
    return '$value1 मिनट पहले पोस्ट अपडेट की';
  }

  @override
  String widget_format_post_time_label_hours_ago_update_moment(Object value1) {
    return '$value1 घंटे पहले पोस्ट अपडेट की';
  }

  @override
  String get widget_format_post_time_label_update_moment_days =>
      'कल पोस्ट अपडेट की';

  @override
  String widget_format_post_time_label_update_moment_days_ago(Object value1) {
    return '$value1 दिन पहले पोस्ट अपडेट की';
  }

  @override
  String widget_format_post_time_label_update_moment_variant_b(
      Object value1, Object value2) {
    return '$value1/$value2 को पोस्ट अपडेट की';
  }

  @override
  String get widget_format_post_time_message_share_photo => 'एक फ़ोटो साझा की';

  @override
  String get widget_format_post_time_message_update_moment =>
      'एक पोस्ट अपडेट की';

  @override
  String get widget_format_post_time_message_current_character_moment =>
      'अभी किरदार की कोई पोस्ट नहीं है';

  @override
  String get widget_extract_daily_quote_message => 'स्थान:';

  @override
  String get widget_format_daily_quote_time_message_today =>
      'आज की पंक्ति अभी नहीं है';

  @override
  String get widget_load_period_care_state_message_today =>
      '“आज खुद पर बहुत ज़ोर मत डालो। मैं तुम्हारे साथ हूँ, धीरे-धीरे चलते हैं।”';

  @override
  String widget_load_period_care_state_message_period_days(Object dayCount) {
    return 'पीरियड का दिन $dayCount';
  }

  @override
  String get widget_load_period_care_state_message_days =>
      '“इन दिनों थोड़ा जल्दी आराम करने की कोशिश करो। खुद को बहुत मत थकाओ।”';

  @override
  String get widget_load_period_care_state_message_today_start =>
      'आज शुरू होने की उम्मीद';

  @override
  String widget_load_period_care_state_message_days_variant_b(
      Object daysUntil) {
    return 'लगभग $daysUntil दिन बाकी';
  }

  @override
  String get widget_load_period_care_state_message_today_variant_b =>
      '“तुमने बहुत मेहनत की है। आज अपना अच्छी तरह ख़याल रखना।”';

  @override
  String get widget_load_period_care_state_message_period_end =>
      'पीरियड अभी-अभी समाप्त हुआ';

  @override
  String get widget_load_period_care_state_message_today_variant_c =>
      '“आज भी अपना अच्छी तरह ख़याल रखना मत भूलना।”';

  @override
  String get widget_load_period_care_state_message_current_reminder =>
      'अभी कोई विशेष चक्र रिमाइंडर नहीं है';

  @override
  String get widget_load_period_care_state_message =>
      'अभी पर्याप्त चक्र रिकॉर्ड नहीं हैं';

  @override
  String get widget_parse_character_birthday_message => 'वर्ष';

  @override
  String get widget_parse_character_birthday_message_variant_b => 'माह';

  @override
  String get widget_build_birthday_countdown_lines_message_character_birthday =>
      'किरदार का जन्मदिन';

  @override
  String get widget_build_birthday_countdown_lines_message_birthday_settings =>
      'जन्मदिन सेट नहीं है';

  @override
  String widget_build_birthday_countdown_lines_message_birthday_countdown(
      Object birthdayLabel) {
    return 'उसके जन्मदिन तक・$birthdayLabel';
  }

  @override
  String get widget_build_birthday_countdown_lines_message_today => 'आज ही है';

  @override
  String widget_build_birthday_countdown_lines_message_days(Object days) {
    return '$days दिन बाकी';
  }

  @override
  String get widget_build_birthday_countdown_lines_message => 'उससे मिले हुए';

  @override
  String get widget_build_birthday_countdown_lines_message_variant_b =>
      'अभी मुलाकात का कोई रिकॉर्ड नहीं है';

  @override
  String widget_build_birthday_countdown_lines_message_days_variant_b(
      Object value1) {
    return '$value1 दिन';
  }

  @override
  String get widget_build_birthday_countdown_lines_message_variant_c =>
      'महत्वपूर्ण दिन';

  @override
  String get widget_build_birthday_countdown_lines_message_date_select =>
      'कोई तारीख नहीं चुनी गई';

  @override
  String widget_build_birthday_countdown_lines_message_elapsed_days(
      Object value1) {
    return '$value1 दिन बीत चुके';
  }

  @override
  String get widget_settings_remove_title_character_latest =>
      'किरदार की नवीनतम पोस्ट';

  @override
  String get widget_settings_remove_subtitle_moment_latest =>
      'ऐप खोले बिना उसकी नवीनतम अपडेट देखें।';

  @override
  String get widget_settings_remove_title_period => 'पीरियड के दौरान साथ';

  @override
  String get widget_settings_remove_subtitle_character_end =>
      'पीरियड से पहले, दौरान और बाद में किरदार की थोड़ी और देखभाल।';

  @override
  String get widget_settings_remove_title => 'आज की पंक्ति';

  @override
  String get widget_settings_remove_subtitle_days =>
      'हर दिन होम स्क्रीन पर एक पंक्ति आपका इंतज़ार करेगी।';

  @override
  String get widget_settings_remove_title_reminder => 'सालगिरह / रिमाइंडर';

  @override
  String get widget_settings_remove_subtitle_character_birthday_reminder =>
      'मुलाकात और जन्मदिन साथ में याद रखें, और किरदार को ज़रूरी बातें याद दिलाने दें।';

  @override
  String get widget_settings_remove_title_character => 'किरदार की स्थिति';

  @override
  String get widget_settings_remove_subtitle_chat_latest_mood =>
      'चैट का नवीनतम मूड, स्थिति और स्थान होम स्क्रीन पर दिखाएँ।';

  @override
  String get widget_settings_size_label => 'मध्यम';

  @override
  String get widget_settings_size_label_message_send =>
      'होम स्क्रीन पर जोड़ने का अनुरोध भेज दिया गया है।';

  @override
  String get widget_settings_size_label_message_try_again_later_failed =>
      'होम स्क्रीन पर जोड़ने में विफल। बाद में फिर कोशिश करें।';

  @override
  String get widget_settings_edit_saved_widget_message_character_reminder_again =>
      'पुराना “किरदार टू-डू रिमाइंडर” अब “सालगिरह / रिमाइंडर” में शामिल है। कृपया इसे फिर से बनाएँ।';

  @override
  String get widget_settings_delete_saved_widget_title_delete_small =>
      'विजेट हटाएँ?';

  @override
  String
      widget_settings_delete_saved_widget_message_stop_display_long_press_home_after_delete(
          Object value1, Object value2) {
    return '“$value1・$value2” हटाएँ?\n\nहटाने के बाद यह विजेट किरदार की सामग्री दिखाना बंद कर देगा और खिलाड़ी को होम स्क्रीन पर लंबे समय तक दबाकर इसे हटाने का संकेत देगा।';
  }

  @override
  String get widget_settings_delete_saved_widget_message_delete_settings_small =>
      'विजेट सेटिंग हटा दी गई हैं; संबंधित होम स्क्रीन विजेट निष्क्रिय कर दिया गया है।';

  @override
  String get widget_settings_message_desktop_widget => 'होम स्क्रीन विजेट';

  @override
  String get widget_settings_message_character_days =>
      'अपने पसंदीदा किरदार को हर दिन अपने साथ रखें।';

  @override
  String get widget_settings_message_small => 'मेरे विजेट';

  @override
  String get widget_settings_message_desktop_widget_variant_b =>
      'अभी कोई होम स्क्रीन विजेट नहीं है';

  @override
  String get widget_settings_message_character_reminder =>
      'पसंदीदा किरदार चुनें और उसके रिमाइंडर, पोस्ट या स्थिति होम स्क्रीन पर दिखाएँ।';

  @override
  String widget_settings_message_size(Object value1) {
    return '$value1 आकार';
  }

  @override
  String get widget_settings_tooltip => 'होम स्क्रीन पर जोड़ें';

  @override
  String get widget_settings_tooltip_small => 'विजेट संपादित करें';

  @override
  String get widget_settings_tooltip_delete_small => 'विजेट हटाएँ';

  @override
  String get widget_settings_message_desktop_widget_variant_c =>
      'होम स्क्रीन विजेट जोड़ें';

  @override
  String get widget_settings_message_character_photo_content_select_small =>
      'हर विजेट के लिए किरदार, किरदार की फ़ोटो और दिखाई जाने वाली सामग्री अलग-अलग चुनी जा सकती है। आप होम स्क्रीन पर एक साथ कई किरदार भी रख सकते हैं।';

  @override
  String get widget_settings_desktop_type_selection_message_select_small =>
      'विजेट चुनें';

  @override
  String get widget_settings_desktop_type_selection_message_select =>
      'पहले चुनें कि आप होम स्क्रीन पर किरदार को किस तरह अपने साथ रखना चाहते हैं।';

  @override
  String
      get widget_settings_go_to_photo_step_message_try_again_later_failed_load_character_photo =>
          'किरदार की फ़ोटो लोड करने में विफल। बाद में फिर कोशिश करें।';

  @override
  String get widget_settings_message_character_select => 'किरदार चुनें';

  @override
  String get widget_settings_message_character_friend_days =>
      'केवल वे किरदार दिखाए जाते हैं जिन्हें आपने मित्र बनाया है या जिनसे पहले चैट की है।';

  @override
  String get widget_settings_hint_character_search => 'किरदार खोजें';

  @override
  String get widget_settings_message_try_again_later_failed_load_character =>
      'किरदार लोड करने में विफल। बाद में फिर कोशिश करें।';

  @override
  String get widget_settings_message_current_character_chat_friend_add =>
      'अभी कोई मेल खाता किरदार नहीं है। पहले किसी किरदार से चैट करें या उसे मित्र बनाएँ।';

  @override
  String get widget_settings_message_character_photo_select =>
      'अगला・किरदार की फ़ोटो चुनें';

  @override
  String
      get widget_settings_desktop_photo_selection_message_character_photo_select =>
          'किरदार की फ़ोटो चुनें';

  @override
  String
      widget_settings_desktop_photo_selection_message_current_affection_unlocked_photo(
          Object value1) {
    return 'मौजूदा लगाव $value1・अनलॉक फ़ोटो सीधे इस्तेमाल की जा सकती हैं।';
  }

  @override
  String
      get widget_settings_desktop_photo_selection_message_current_character_photo =>
          'इस किरदार के पास अभी कोई उपलब्ध फ़ोटो नहीं है।';

  @override
  String
      widget_settings_desktop_photo_selection_message_required_affection_unlock_photo(
          Object value1) {
    return 'इस फ़ोटो को अनलॉक करने के लिए लगाव $value1 चाहिए।';
  }

  @override
  String get widget_settings_message_photo_public => 'सार्वजनिक फ़ोटो';

  @override
  String widget_settings_message_unlock(Object value1) {
    return 'लगाव $value1 पर अनलॉक';
  }

  @override
  String widget_settings_message_unlocked(Object value1) {
    return 'अनलॉक・लगाव $value1';
  }

  @override
  String get widget_settings_message_content_settings =>
      'अगला・दिखाई जाने वाली सामग्री सेट करें';

  @override
  String get widget_settings_open_preview_message_player_select =>
      'पहले खिलाड़ी द्वारा बनाया गया कोई इवेंट / टू-डू चुनें।';

  @override
  String get widget_settings_pick_custom_memo_event_message_login_account =>
      'कृपया पहले लॉग इन करें।';

  @override
  String
      get widget_settings_pick_custom_memo_event_message_memo_current_character =>
          'इस किरदार के पास अभी कोई इवेंट / मेमो नहीं है।';

  @override
  String get widget_settings_pick_custom_memo_event_message_player_select =>
      'खिलाड़ी द्वारा बनाया गया इवेंट चुनें';

  @override
  String get widget_settings_message_try_again_later_failed_load =>
      'इवेंट लोड करने में विफल। बाद में फिर कोशिश करें।';

  @override
  String get widget_settings_message_content_settings_variant_b =>
      'दिखाई जाने वाली सामग्री सेट करें';

  @override
  String get widget_settings_subtitle_content =>
      'होम स्क्रीन पर जो देखना चाहते हैं उसे समायोजित करें।';

  @override
  String get widget_settings_message_small_variant_b =>
      'अगला・विजेट पूर्वावलोकन';

  @override
  String get widget_settings_title => 'पोस्ट प्रदर्शन';

  @override
  String get widget_settings_title_variant_b => 'पोस्ट की तस्वीर दिखाएँ';

  @override
  String get widget_settings_title_variant_c => 'लाइक की संख्या दिखाएँ';

  @override
  String get widget_settings_title_comment => 'टिप्पणियों की संख्या दिखाएँ';

  @override
  String get widget_settings_title_variant_d => 'गोपनीयता और साथ';

  @override
  String get widget_settings_title_variant_e => 'गोपनीयता मोड';

  @override
  String get widget_settings_subtitle_period_character =>
      'होम स्क्रीन पर केवल किरदार की देखभाल दिखाएँ, पीरियड की जानकारी सीधे न दिखाएँ।';

  @override
  String get widget_settings_title_variant_f => 'विस्तृत मोड';

  @override
  String get widget_settings_subtitle_end =>
      'चक्र की स्थिति जैसे जल्द शुरू होने वाला, जारी या अभी समाप्त हुआ दिखा सकता है।';

  @override
  String get widget_settings_title_variant_g => 'चक्र स्थिति दिखाएँ';

  @override
  String get widget_settings_title_time => 'समय दिखाएँ';

  @override
  String get widget_settings_title_update => 'अपडेट तरीका';

  @override
  String get widget_settings_message_update_days => 'दिन में एक बार अपडेट';

  @override
  String get widget_settings_message_update => 'हर बार ऐप खोलने पर अपडेट';

  @override
  String get widget_settings_text_update => 'ऐप खोलने के बाद अपडेट';

  @override
  String get widget_settings_title_content => 'सालगिरह सामग्री';

  @override
  String get widget_settings_title_days => 'मुलाकात से अब तक के दिन';

  @override
  String get widget_settings_subtitle_character_today_days =>
      'आप और किरदार के मिलने से आज तक के दिनों की संख्या दिखाएँ।';

  @override
  String get widget_settings_subtitle_character_birthday =>
      'किरदार के जन्मदिन तक कितना समय बाकी है, दिखाएँ।';

  @override
  String get widget_settings_title_player =>
      'खिलाड़ी द्वारा बनाया गया इवेंट / टू-डू';

  @override
  String get widget_settings_message_memo_character_select_reminder =>
      'इस किरदार के मेमो / रिमाइंडर से कोई इवेंट या टू-डू चुनें।';

  @override
  String widget_settings_message_selected(Object _selectedMemoContent) {
    return 'चुना गया: $_selectedMemoContent';
  }

  @override
  String get widget_settings_message_select => 'अधिकतम 3 आइटम चुनें';

  @override
  String get widget_settings_message_character =>
      'किरदार की स्थिति अधिकतम 3 आइटम दिखा सकती है।';

  @override
  String get widget_settings_message_small_variant_c => 'विजेट पूर्वावलोकन';

  @override
  String get widget_settings_title_confirm => 'अंतिम पुष्टि';

  @override
  String get widget_settings_subtitle_large =>
      'पहले देखें कि होम स्क्रीन पर यह लगभग कैसा दिखेगा।';

  @override
  String get widget_settings_title_size => 'आकार';

  @override
  String get widget_settings_title_variant_h => 'लेआउट';

  @override
  String get widget_settings_label_photo => 'फुल-स्क्रीन फ़ोटो';

  @override
  String get widget_settings_label_character => 'किरदार कार्ड';

  @override
  String get widget_settings_message_sync => 'सिंक हो रहा है…';

  @override
  String get widget_settings_message_desktop_widget_add =>
      'होम स्क्रीन विजेट जोड़ें';

  @override
  String get widget_settings_sample_lines_message_today_end =>
      '“आज उम्मीद से थोड़ा पहले काम खत्म हो गया।”';

  @override
  String get widget_settings_sample_lines_message_days =>
      '“इन दिनों खुद पर बहुत ज़ोर मत डालो।”';

  @override
  String get widget_settings_sample_lines_message_period => 'पीरियड जारी है';

  @override
  String get widget_settings_sample_lines_message_today =>
      '“आज थोड़ा और आराम करो।”';

  @override
  String get widget_settings_sample_lines_message_today_variant_b =>
      '“आज भी ठीक से खाना मत भूलना।”';

  @override
  String get widget_settings_sample_lines_label_birthday_countdown =>
      'उसके जन्मदिन तक';

  @override
  String get widget_settings_sample_lines_label_days => '12 दिन बाकी';

  @override
  String get widget_settings_sample_lines_label_days_variant_b => '128 दिन';

  @override
  String get widget_settings_sample_lines_message_mood => 'मूड｜थोड़ा थका हुआ';

  @override
  String get widget_settings_sample_lines_message_end =>
      'स्थिति｜अभी काम खत्म किया';

  @override
  String get widget_settings_sample_lines_message => 'स्थान｜ऑफ़िस के नीचे';

  @override
  String get widget_settings_sample_lines_message_variant_b => 'रिश्ता｜प्रेमी';

  @override
  String get widget_settings_sample_lines_message_variant_c =>
      'पोशाक｜हल्का ग्रे निट स्वेटर';

  @override
  String get widget_settings_sample_lines_message_days_variant_b =>
      'मौसम｜थोड़ा ठंडा';

  @override
  String get widget_settings_sample_lines_message_variant_d =>
      'विचार｜तुमसे जल्दी मिलना चाहता हूँ';

  @override
  String get widget_settings_sample_lines_message_variant_e =>
      'क्रिया｜डेस्क समेट रहा है';

  @override
  String get widget_settings_sample_lines_message_affection =>
      'लगाव｜स्थिर और करीब';

  @override
  String get edit_profile_message => 'प्रोफ़ाइल सजावट';

  @override
  String get edit_profile_message_current => 'अभी उपयोग में नहीं';

  @override
  String
      get event_memory_character_load_characters_message_login_character_select =>
          'किरदार चुनने से पहले लॉग इन करें';

  @override
  String get event_memory_character_center_message_memory_select =>
      'चुनें कि आप यह याद किसके साथ सहेजना चाहते हैं';

  @override
  String get event_memory_character_center_message_character_friend_add =>
      'यहाँ केवल आपके बनाए किरदार और मित्र के रूप में जोड़े गए किरदार दिखेंगे।';

  @override
  String get event_memory_character_center_message_current_character_select =>
      'अभी चुनने के लिए कोई किरदार उपलब्ध नहीं है';

  @override
  String get event_memory_character_center_message_public_character_character_friend_add =>
      'अपना किरदार बनाएँ या किसी पसंदीदा सार्वजनिक किरदार को पहले मित्र बनाएँ।';

  @override
  String get event_memory_character_message_character_select =>
      'कृपया पहले किरदार चुनें';

  @override
  String event_memory_character_message_continue(Object value1) {
    return '$value1 के साथ जारी रखें';
  }

  @override
  String get event_memory_character_card_message_private => 'मेरा・निजी';

  @override
  String get event_memory_character_error_label_load_again => 'फिर से लोड करें';

  @override
  String
      get event_memory_collection_show_collection_intro_if_needed_message_collection =>
          'Shiguang संग्रह';

  @override
  String get event_memory_collection_show_collection_intro_if_needed_message_collection_content =>
      'यह आपकी संग्रह सूची है, जहाँ आप अपनी सभी सहेजी गई चीज़ें देख सकते हैं।';

  @override
  String get event_memory_collection_text_collection_login =>
      'संग्रह देखने के लिए लॉग इन करें';

  @override
  String get event_memory_collection_message_memory => 'यादें';

  @override
  String get event_memory_collection_message_chat_background =>
      'चैट बैकग्राउंड';

  @override
  String get event_memory_collection_message_avatar_frame_collection =>
      'अभी कोई अवतार फ़्रेम संग्रहित नहीं है';

  @override
  String get event_memory_collection_message_avatar_frame =>
      'बाद में मिलने वाले सीमित अवतार फ़्रेम यहाँ दिखाई देंगे।';

  @override
  String get event_memory_collection_message_collection_sticker =>
      'अभी कोई स्टिकर संग्रहित नहीं है';

  @override
  String get event_memory_collection_message_sticker =>
      'बाद में इकट्ठा किए गए स्टिकर यहाँ रखे जाएंगे।';

  @override
  String get event_memory_collection_message_collection_chat_background =>
      'अभी कोई चैट बैकग्राउंड संग्रहित नहीं है';

  @override
  String get event_memory_collection_message_chat_background_variant_b =>
      'बाद में मिलने वाले सीमित चैट बैकग्राउंड यहाँ दिखाई देंगे।';

  @override
  String get event_memory_collection_tab_title_collection_temporary =>
      'अभी संग्रह लोड नहीं किया जा सकता';

  @override
  String get event_memory_collection_tab_title_collection_memory =>
      'अभी कोई याद संग्रहित नहीं है';

  @override
  String get event_memory_collection_tab_subtitle_limited_memory_complete =>
      'सीमित याद पूरी करने के बाद, आप अपने पसंदीदा पल यहाँ रख सकते हैं।';

  @override
  String get event_memory_collection_item_card_label => 'सीमित आइटम';

  @override
  String get event_memory_collection_confirm_delete_owned_item_message_delete =>
      'सीमित आइटम हटाएँ?';

  @override
  String
      event_memory_collection_confirm_delete_owned_item_message_after_delete_unavailable(
          Object _itemTypeLabel) {
    return 'हटाने के बाद आप इस $_itemTypeLabel का उपयोग नहीं कर पाएँगे,';
  }

  @override
  String
      get event_memory_collection_confirm_delete_owned_item_message_collection =>
          'और यह “Shiguang संग्रह” में भी दिखाई नहीं देगा।\n\n';

  @override
  String get event_memory_collection_confirm_delete_owned_item_message_unavailable =>
      'इसका मतलब है कि आप इस बार मिले सीमित आइटम को छोड़ देंगे, और यह कार्रवाई वापस नहीं की जा सकती।\n\n';

  @override
  String
      event_memory_collection_confirm_delete_owned_item_message_delete_variant_b(
          Object value1) {
    return 'क्या आप वाकई “$value1” हटाना चाहते हैं?';
  }

  @override
  String
      get event_memory_collection_confirm_delete_owned_item_message_delete_variant_c =>
          'सीमित आइटम हटा दिया गया';

  @override
  String
      get event_memory_collection_confirm_delete_owned_item_message_not_found_delete =>
          'यह सीमित आइटम नहीं मिला; हो सकता है इसे पहले ही हटा दिया गया हो';

  @override
  String
      get event_memory_collection_confirm_delete_owned_item_message_collection_current_delete =>
          'यह संग्रह अभी हटाया नहीं जा सकता';

  @override
  String get event_memory_collection_show_preview_message =>
      'चित्र तैयार किया जा रहा है';

  @override
  String get event_memory_collection_show_preview_message_failed_load =>
      'चित्र लोड करने में विफल';

  @override
  String get event_memory_collection_save_to_gallery_message_save_current =>
      'वेब संस्करण में अभी फ़ोन की फ़ोटो गैलरी में सीधे सहेजना समर्थित नहीं है';

  @override
  String get event_memory_collection_save_to_gallery_message_save_memory =>
      'इस याद को सहेजने के लिए फ़ोटो गैलरी की अनुमति चाहिए';

  @override
  String get event_memory_collection_save_to_gallery_message_memory =>
      'याद की तस्वीर अभी तैयार नहीं है। फिर कोशिश करें।';

  @override
  String get event_memory_collection_save_to_gallery_message_failed_memory =>
      'याद की तस्वीर बनाने में विफल';

  @override
  String get event_memory_collection_save_to_gallery_message_save =>
      'फ़ोन की फ़ोटो गैलरी में सहेजा गया ♡';

  @override
  String
      get event_memory_collection_save_to_gallery_message_save_confirm_failed =>
          'सहेजने में विफल। फ़ोटो गैलरी की अनुमति जाँचें और फिर कोशिश करें।';

  @override
  String
      get event_memory_collection_delete_collection_title_collection_cancel =>
          'संग्रह से हटाएँ?';

  @override
  String get event_memory_collection_delete_collection_message_collection_cancel_memory =>
      'संग्रह से हटाने के बाद यह याद “Shiguang संग्रह” में दिखाई नहीं देगी।\n\nक्या आप वाकई इसे संग्रह से हटाना चाहते हैं?';

  @override
  String
      get event_memory_collection_delete_collection_message_try_again_later_collection_cancel_failed =>
          'संग्रह से हटाने में विफल। बाद में फिर कोशिश करें।';

  @override
  String get event_memory_collection_message_collection_memory =>
      'यादों का संग्रह';

  @override
  String get event_memory_collection_label_play => 'फिर से चलाएँ';

  @override
  String get event_memory_collection_label_save => 'सहेजा जा रहा है…';

  @override
  String get event_memory_collection_label_save_variant_b =>
      'फ़ोटो गैलरी में सहेजें';

  @override
  String get event_memory_collection_collected_card_message_limited_memory =>
      'Lianlian Shiguang・सीमित याद';

  @override
  String get event_memory_collection_create_state_message_end_story =>
      'कुछ पल\nसिर्फ कहानी खत्म होने से गायब नहीं होते।';

  @override
  String get event_memory_collection_text_collection =>
      'इस सहेजी गई याद में दोबारा चलाने योग्य कोई Scene नहीं है';

  @override
  String get event_memory_collection_message => 'छोड़ें';

  @override
  String get event_memory_collection_message_end =>
      'समाप्त करने के लिए टैप करें';

  @override
  String get event_memory_collection_message_continue =>
      'जारी रखने के लिए टैप करें';

  @override
  String get event_memory_collection_message_variant_b =>
      'पूरा टेक्स्ट दिखाने के लिए टैप करें';

  @override
  String get event_memory_collection_collected_label_collection =>
      'अभी संग्रहित किया';

  @override
  String get event_memory_collection_collected_item_label_collection_date =>
      'संग्रह की तारीख दर्ज नहीं है';

  @override
  String event_memory_collection_collected_item_label_collection(
      Object day, Object month, Object value1) {
    return '$value1/$month/$day को संग्रहित';
  }

  @override
  String get event_memory_text_not_found_event => 'इवेंट डेटा नहीं मिला';

  @override
  String get event_memory_message_limited_memory_failed_load =>
      'सीमित यादें लोड करने में विफल';

  @override
  String get event_memory_as_map_label_unlocked => 'अनलॉक';

  @override
  String event_memory_as_map_label_unlock(Object currencyIcon,
      Object currencyName, Object currentValue, Object requiredValue) {
    return 'अनलॉक करने के लिए $currencyIcon $requiredValue $currencyName जमा करें ($currentValue / $requiredValue)';
  }

  @override
  String get event_memory_as_map_label_unlock_task_event_complete =>
      'निर्धारित इवेंट कार्य पूरा करने के बाद अनलॉक';

  @override
  String get event_memory_as_map_label_redeem_unlock_event =>
      'निर्धारित इवेंट आइटम रिडीम करने के बाद अनलॉक';

  @override
  String get event_memory_as_map_label_unlock_variant_b => 'अभी अनलॉक नहीं';

  @override
  String get event_memory_hero_message =>
      'इस मौसम में एक ऐसा पल सहेजें जो केवल आप दोनों का हो।';

  @override
  String event_memory_hero_message_limited_memory(
      Object totalCount, Object unlockedCount) {
    return 'सीमित यादें  $unlockedCount / $totalCount';
  }

  @override
  String get event_memory_status_label_unlocked => 'अनलॉक・अभी नहीं देखा';

  @override
  String get event_memory_status_label => 'देखा गया';

  @override
  String get event_memory_status_label_collection => 'संग्रहित';

  @override
  String get event_memory_footer_label_memory_start =>
      'आप यह याद शुरू कर सकते हैं';

  @override
  String get event_memory_footer_label => 'आप इसे फिर देख सकते हैं';

  @override
  String get event_memory_footer_label_collection =>
      'Shiguang संग्रह में सहेजा गया';

  @override
  String get event_memory_empty_message_limited_memory_event_public =>
      'इस इवेंट के लिए अभी कोई सीमित याद प्रकाशित नहीं हुई है';

  @override
  String get event_memory_performance_finish_message_memory =>
      'यह याद सहेज ली गई है।';

  @override
  String get event_memory_performance_finish_message_save_collection =>
      'संग्रह गेम के भीतर रहेगा। फ़ोटो गैलरी की अनुमति केवल फ़ोन में सहेजते समय माँगी जाएगी।';

  @override
  String get event_memory_performance_finish_message => 'प्रोसेस हो रहा है…';

  @override
  String get event_memory_performance_finish_message_collection_memory =>
      'इस याद को संग्रहित करें';

  @override
  String get event_memory_performance_confirm_uncollect_memory_message_collection_cancel_memory_again_remove =>
      'हटाने के बाद यह याद “Shiguang संग्रह” से हटा दी जाएगी। बाद में आप इसे फिर देख और दोबारा संग्रहित कर सकते हैं।';

  @override
  String
      get event_memory_performance_uncollect_memory_message_collection_login =>
          'संग्रह प्रबंधित करने से पहले लॉग इन करें';

  @override
  String
      get event_memory_performance_collect_memory_message_collection_login_memory =>
          'इस याद को संग्रहित करने से पहले लॉग इन करें';

  @override
  String
      get event_memory_performance_collect_memory_message_collection_memory =>
          'याद संग्रहित की गई ♡';

  @override
  String
      get event_memory_performance_collect_memory_message_try_again_later_collection_failed =>
          'संग्रहित करने में विफल। बाद में फिर कोशिश करें।';

  @override
  String get event_memory_performance_text_panel_message_complete =>
      'समाप्त करने के लिए टैप करें';

  @override
  String get event_memory_performance_build_performance_message => 'छोड़ें';

  @override
  String get event_memory_performance_text_play =>
      'चलाने के लिए कोई Scene उपलब्ध नहीं है';

  @override
  String get event_memory_profile_change_profile_message_profile =>
      'Shiguang प्रोफ़ाइल बदलें';

  @override
  String get event_memory_profile_message_profile_confirm =>
      'Shiguang प्रोफ़ाइल की पुष्टि करें';

  @override
  String get event_memory_profile_center_text_profile_not_found =>
      'कोई उपयोग योग्य Shiguang प्रोफ़ाइल नहीं मिली';

  @override
  String get event_memory_profile_center_message_memory =>
      'इस याद में आप किस रूप में रहेंगे?';

  @override
  String get event_memory_profile_center_message_profile_character_start =>
      'इस किरदार के साथ सबसे हाल में उपयोग की गई Shiguang प्रोफ़ाइल पहले चुनी गई है। शुरू करने से पहले आप इसे बदल सकते हैं।';

  @override
  String event_memory_profile_center_message(Object value1) {
    return '“$value1” के रूप में';
  }

  @override
  String event_memory_profile_center_message_memory_variant_b(Object value1) {
    return '“$value1” के साथ यह याद';
  }

  @override
  String get event_memory_profile_center_label_memory_start => 'याद शुरू करें';

  @override
  String get event_message_failed_load => 'इवेंट डेटा लोड करने में विफल';

  @override
  String get event_message_not_found => 'इवेंट नहीं मिला';

  @override
  String get event_remaining_label => 'इवेंट जारी है';

  @override
  String event_remaining_label_days(Object value1) {
    return '$value1 दिन बाकी';
  }

  @override
  String event_remaining_label_hours(Object value1) {
    return '$value1 घंटे बाकी';
  }

  @override
  String get event_remaining_label_end => 'जल्द समाप्त होगा';

  @override
  String get event_balance_pill_tooltip_back => 'वापस';

  @override
  String event_claim_task_message_claim_current(
      Object currency, Object reward, Object value1, Object value2) {
    return '$value1 $reward $value2 प्राप्त हुआ। अब आपके पास $currency है';
  }

  @override
  String get event_claim_task_message_reward_claim => 'इनाम प्राप्त हुआ';

  @override
  String get event_claim_task_message_claim_failed => 'प्राप्त करने में विफल';

  @override
  String get event_claim_task_message_task_claim =>
      'इस कार्य का इनाम पहले ही लिया जा चुका है';

  @override
  String get event_claim_task_message_incomplete_task =>
      'कार्य अभी पूरा नहीं हुआ है';

  @override
  String get event_task_list_label_task_load => 'कार्य लोड हो रहे हैं…';

  @override
  String get event_task_list_label_task_current => 'अभी कोई कार्य नहीं है';

  @override
  String get event_task_list_label_task_login_progress =>
      'इवेंट कार्य की प्रगति देखने के लिए लॉग इन करें';

  @override
  String get event_milestone_progress_label_reward_load =>
      'संचित इनाम लोड हो रहे हैं…';

  @override
  String get event_milestone_progress_label_reward_current =>
      'अभी कोई संचित इनाम नहीं है';

  @override
  String event_build_with_total_message_current(Object totalEarned) {
    return 'वर्तमान  $totalEarned';
  }

  @override
  String get event_progress_ref_message_redeem_confirm =>
      'रिडीम की पुष्टि करें';

  @override
  String event_progress_ref_message_redeem_flowers(
      Object itemName, Object price, Object rewardAmount, Object value1) {
    return '“$itemName” को रिडीम करने के लिए $value1 $price उपयोग करें?\n\nरिडीम के बाद आपको $rewardAmount फूल मिलेंगे।';
  }

  @override
  String event_progress_ref_message_redeem(
      Object itemName, Object price, Object value1) {
    return '“$itemName” को रिडीम करने के लिए $value1 $price उपयोग करें?';
  }

  @override
  String event_progress_ref_message_redeem_success_flowers(
      Object returnedReward) {
    return 'रिडीम सफल! $returnedReward फूल मिले';
  }

  @override
  String event_progress_ref_message_event_collection_redeem_success_add(
      Object itemName) {
    return 'रिडीम सफल! “$itemName” इवेंट संग्रह में जोड़ दिया गया';
  }

  @override
  String get event_progress_ref_message_redeem_failed => 'रिडीम विफल';

  @override
  String get event_progress_ref_message_redeem_variant_b =>
      'यह आइटम पहले ही रिडीम हो चुका है';

  @override
  String get event_progress_ref_message_insufficient =>
      'मुद्रा पर्याप्त नहीं है';

  @override
  String event_progress_ref_message_insufficient_variant_b(Object value1) {
    return '$value1 पर्याप्त नहीं है';
  }

  @override
  String get event_progress_ref_message_redeem_variant_c => 'रिडीम';

  @override
  String get event_progress_ref_message_redeem_variant_d => 'रिडीम किया गया';

  @override
  String event_message_redeem_flowers(Object rewardAmount) {
    return 'रिडीम के बाद आपको $rewardAmount फूल मिलेंगे';
  }

  @override
  String event_message_redeem(Object redeemedCount) {
    return '$redeemedCount बार रिडीम किया गया';
  }

  @override
  String get event_message_event_shop_login =>
      'इवेंट शॉप उपयोग करने के लिए लॉग इन करें';

  @override
  String get event_message_redeem_current =>
      'अभी रिडीम करने के लिए कोई आइटम उपलब्ध नहीं है';

  @override
  String event_shop_item_card_message_flowers(Object rewardAmount) {
    return '$rewardAmount फूल प्राप्त करें';
  }

  @override
  String get event_message_insufficient => 'अपर्याप्त';

  @override
  String get notification_message_player => 'खिलाड़ी द्वारा संलग्न चित्र';

  @override
  String notification_message_qixi_letter(Object value1) {
    return '$value1 से Qixi पत्र';
  }

  @override
  String recommendation_remaining_label_days(Object value1) {
    return '$value1 दिन बाकी';
  }

  @override
  String recommendation_remaining_label_hours(Object value1) {
    return '$value1 घंटे बाकी';
  }

  @override
  String get settings_subtitle_character_days =>
      'अपने पसंदीदा किरदार को हर दिन अपने साथ रखें';

  @override
  String moment_notification_comment_on_character_post(
      Object authorName, Object commentText, Object senderNickname) {
    return '$senderNickname ने $authorName के लिए टिप्पणी छोड़ी: “$commentText”';
  }

  @override
  String get inbox_content_text_message_customer_service_message_send =>
      'भेजे गए ग्राहक सहायता संदेश';

  @override
  String get character_edit_relationship_none_label => 'कोई नहीं';

  @override
  String get auth_cancel_account_deletion_failed =>
      'खाता हटाना रद्द करने में विफल। बाद में फिर कोशिश करें।';

  @override
  String get auth_delete_account_failed => 'खाता हटाने में विफल';

  @override
  String get auth_request_account_deletion_failed =>
      'खाता हटाने का अनुरोध करने में विफल। बाद में फिर कोशिश करें।';

  @override
  String get theme_font_shiguang_serif => 'Shiguang Serif';

  @override
  String get theme_font_clean_sans => 'क्लीन सैन्स';

  @override
  String get theme_font_system => 'सिस्टम फ़ॉन्ट';

  @override
  String get theme_font_shiguang_serif_description =>
      'मुलायम और साहित्यिक, डूबकर पढ़ने के लिए उपयुक्त';

  @override
  String get theme_font_clean_sans_description =>
      'साफ़ और स्पष्ट, लंबे समय तक पढ़ने में आरामदायक';

  @override
  String get theme_font_system_description =>
      'डिवाइस के डिफ़ॉल्ट सिस्टम फ़ॉन्ट का अनुसरण करें';

  @override
  String get font_selection_serif_name => 'नोटो सेरिफ़ टीसी';

  @override
  String get font_selection_sans_name => 'नोटो सैन्स टीसी';

  @override
  String get font_selection_system_name => 'सिस्टम फ़ॉन्ट';

  @override
  String get font_selection_serif_description =>
      'गहराई से पढ़ने के अनुभव के लिए सुंदर सेरिफ़ फ़ॉन्ट।';

  @override
  String get font_selection_sans_description =>
      'स्पष्ट और सौम्य सैन्स-सेरिफ़ फ़ॉन्ट।';

  @override
  String get font_selection_system_description =>
      'डिवाइस का डिफ़ॉल्ट फ़ॉन्ट इस्तेमाल करें।';

  @override
  String get font_selection_preview_sentence =>
      'अपने प्रिय के साथ अपनी कहानी का एक नया अध्याय लिखें।';

  @override
  String get avatar_frame_error_generic => 'त्रुटि';

  @override
  String get avatar_frame_sign_in_required => 'कृपया पहले साइन इन करें';

  @override
  String get avatar_frame_default_name => 'इवेंट अवतार फ़्रेम';

  @override
  String get background_exclusive_photos_tab => 'विशेष फ़ोटो';

  @override
  String get background_world_sign_in_chat =>
      'कृपया साइन इन करके वर्ल्ड चैट में जाएँ';

  @override
  String get background_world_photo_load_error => 'त्रुटि';

  @override
  String get background_world_no_photos => 'विश्व की कोई फ़ोटो उपलब्ध नहीं है';

  @override
  String get background_world_cover => 'विश्व कवर';

  @override
  String get background_world_cover_confirm =>
      'क्या विश्व कवर को इस चैट की पृष्ठभूमि बनाना है?';

  @override
  String get background_world_default_limited => 'सीमित पृष्ठभूमि';

  @override
  String get background_world_default_character => 'पात्र';

  @override
  String get background_world_no_character_photos =>
      'पात्र की कोई फ़ोटो उपलब्ध नहीं है';

  @override
  String background_world_unlock_required(int count) {
    return 'अनलॉक करने के लिए $count स्नेह अंक चाहिए';
  }

  @override
  String background_world_character_confirm(String name) {
    return 'क्या $name की फ़ोटो को वर्ल्ड चैट की पृष्ठभूमि बनाना है?';
  }

  @override
  String background_world_affection_count(int count) {
    return '$count स्नेह अंक';
  }

  @override
  String get reply_selection => 'उत्तर विकल्प';

  @override
  String get chat_home_character_tab => 'पात्र चैट';

  @override
  String get chat_home_world_tab => 'खुली दुनियाएँ';

  @override
  String get chat_home_world_error_generic => 'त्रुटि';

  @override
  String get chat_home_world_pinned => 'विश्व चैट पिन कर दी गई';

  @override
  String get chat_home_world_deleted =>
      'विश्व चैट और वार्तालाप इतिहास हटा दिया गया';

  @override
  String get chat_home_world_action_done => 'हो गया';

  @override
  String get chat_home_world_rename_title => 'इस याद को नाम दें';

  @override
  String chat_home_world_delete_confirm(String name) {
    return '“$name” का चैट इतिहास हटाएँ?\n\nइससे बातचीत, कहानी सारांश, रिश्ते और नोट्स हमेशा के लिए हट जाएँगे। इसे वापस नहीं लाया जा सकता। रचनाकार की प्रकाशित दुनिया बनी रहेगी।';
  }

  @override
  String get chat_home_world_empty_title => 'अभी कोई खुली दुनिया चैट नहीं है';

  @override
  String get chat_home_world_empty_desc =>
      'खुली दुनिया में खेलना शुरू करें; आपकी चैट यहाँ दिखेगी।';

  @override
  String get chat_home_world_unnamed => 'बिना नाम की दुनिया';

  @override
  String get chat_home_world_private_test => 'निजी परीक्षण';

  @override
  String get chat_home_world_no_messages => 'अभी कोई संदेश नहीं';

  @override
  String get expand_features => 'और सुविधाएँ दिखाएँ';

  @override
  String get chat_sticker_all => 'सभी';

  @override
  String get chat_mode_short_daily => 'दैनिक';

  @override
  String get chat_mode_short_story => 'कहानी';

  @override
  String get chat_mode_short_immersive => 'इमर्सिव';

  @override
  String get chat_mode_short_resonance => 'अनुनाद';

  @override
  String get chat_mode_short_gemini => 'चैट';

  @override
  String get chat_theater_tool => 'रंगमंच';

  @override
  String chat_regenerate_insufficient_flowers(int cost) {
    return 'फूल पर्याप्त नहीं हैं। फिर से जनरेट करने के लिए $cost फूल चाहिए।';
  }

  @override
  String get chat_regenerate_paid_title => 'सशुल्क पुनर्जनरेशन';

  @override
  String chat_regenerate_paid_confirm(int cost) {
    return 'आज के मुफ़्त पुनर्जनरेशन समाप्त हो गए हैं। वर्तमान मोड में इसके लिए $cost फूल लगेंगे। जारी रखें?';
  }

  @override
  String get chat_generic_error => 'त्रुटि';

  @override
  String get chat_regenerate_confirm => 'पुष्टि करें';

  @override
  String get comment_add_photo => 'फ़ोटो जोड़ें';

  @override
  String get comment_error_generic => 'त्रुटि';

  @override
  String creator_profile_report_reason_prompt(String creatorName) {
    return '“$creatorName” की रिपोर्ट करने का कारण चुनें:';
  }

  @override
  String get creator_profile_open_worlds => 'खुली दुनियाएँ';

  @override
  String get creator_profile_generic_error => 'त्रुटि';

  @override
  String get creator_profile_refresh => 'रीफ़्रेश करें';

  @override
  String get creator_profile_no_open_worlds =>
      'इस क्रिएटर ने अभी तक कोई खुली दुनिया प्रकाशित नहीं की है।';

  @override
  String get creator_profile_unnamed_world => 'बिना नाम की दुनिया';

  @override
  String get creator_program_required_fields =>
      'कृपया रचनात्मक दिशा और आवेदन का कारण भरें।';

  @override
  String get creator_program_submitted =>
      'आवेदन भेज दिया गया है। समीक्षा में लगभग 1–3 दिन लगेंगे।';

  @override
  String get creator_program_error => 'त्रुटि';

  @override
  String get creator_program_login_required =>
      'क्रिएटर कार्यक्रम में आवेदन करने से पहले लॉग इन करें।';

  @override
  String get creator_program_title => 'क्रिएटर कार्यक्रम';

  @override
  String get creator_program_headline => 'अपनी रचनाएँ और लोगों तक पहुँचाएँ';

  @override
  String get creator_program_intro =>
      'यदि आपकी सार्वजनिक रचनाएँ हैं, तो आप 《戀戀拾光》 क्रिएटर कार्यक्रम के लिए आवेदन कर सकते हैं। समीक्षा 1–3 दिनों में होगी।';

  @override
  String get creator_program_benefits_title => 'कार्यक्रम के लाभ';

  @override
  String get creator_program_benefit_dashboard =>
      'क्रिएटर डैशबोर्ड: प्रशंसक, सार्वजनिक पात्र, कुल लाइक और इस महीने के नए प्रशंसक देखें।';

  @override
  String get creator_program_benefit_fans =>
      'प्रशंसक प्रबंधन: पत्र भेजें, प्रशंसकों को प्रबंधित करें और अपने फूलों से इनाम दें।';

  @override
  String get creator_program_benefit_exposure =>
      'आधिकारिक प्रचार: नए पात्र Instagram और गेम की क्रिएटर अनुशंसाओं में दिखाए जा सकते हैं।';

  @override
  String get creator_program_benefit_monthly =>
      'मासिक सृजन पुरस्कार: महीने में कम से कम 3 नए सार्वजनिक पात्र प्रकाशित करें और अगले महीने 520 फूल पाएँ।';

  @override
  String get creator_program_benefit_merch =>
      'मर्चेंडाइज़ सहयोग: आपके पात्र आधिकारिक उत्पाद या गिफ्ट बॉक्स परियोजना में चुने जाने पर संबंधित योजना के अनुसार नकद पुरस्कार पा सकते हैं।';

  @override
  String creator_program_last_review_note(String reason) {
    return 'पिछली समीक्षा की टिप्पणी: $reason';
  }

  @override
  String get creator_program_apply_heading => 'शामिल होने के लिए आवेदन करें';

  @override
  String get creator_program_direction_label => 'रचनात्मक दिशा';

  @override
  String get creator_program_direction_hint =>
      'जैसे: आधुनिक रोमांस, ऐतिहासिक, फ़ैंटेसी, BL, GL…';

  @override
  String get creator_program_reason_label => 'शामिल होने का कारण';

  @override
  String get creator_program_reason_hint =>
      'बताएँ कि आप अपने पात्र और प्रशंसक समुदाय को कैसे विकसित करना चाहते हैं।';

  @override
  String get creator_program_social_label => 'सोशल लिंक (वैकल्पिक)';

  @override
  String get creator_program_social_hint =>
      'Instagram, Threads, निजी वेबसाइट आदि';

  @override
  String get creator_program_submit => 'आवेदन भेजें';

  @override
  String get creator_program_public_character_note =>
      'भेजने से पहले सिस्टम जाँचेगा कि आपके खाते में कम से कम 1 सार्वजनिक पात्र है।';

  @override
  String get creator_program_status_pending => 'आवेदन की समीक्षा जारी है';

  @override
  String get creator_program_status_pending_desc =>
      'आपका आवेदन मिल गया है। समीक्षा में लगभग 1–3 दिन लगेंगे। खेल के मेलबॉक्स में सूचना मिलेगी।';

  @override
  String get creator_program_status_approved => 'क्रिएटर की मंज़ूरी मिल गई ';

  @override
  String get creator_program_status_approved_desc =>
      '《戀戀拾光》 क्रिएटर कार्यक्रम में आपका स्वागत है! आगामी सुविधाओं में डैशबोर्ड, प्रशंसक प्रबंधन और अनुशंसा बैनर इस स्थिति से जुड़ेंगे।';

  @override
  String get creator_program_status_suspended => 'क्रिएटर स्थिति निलंबित';

  @override
  String get creator_program_status_suspended_desc =>
      'क्रिएटर सुविधाएँ फ़िलहाल उपलब्ध नहीं हैं। गेम मेलबॉक्स में आधिकारिक सूचना देखें।';

  @override
  String get creator_program_status_revoked => 'क्रिएटर स्थिति रद्द';

  @override
  String get creator_program_status_revoked_desc =>
      'क्रिएटर सुविधाएँ उपलब्ध नहीं हैं। प्रश्न होने पर सहायता टीम से संपर्क करें।';

  @override
  String get creator_program_status_title => 'क्रिएटर स्थिति';

  @override
  String creator_program_current_status(String status) {
    return 'वर्तमान स्थिति: $status';
  }

  @override
  String creator_program_official_note(String reason) {
    return 'आधिकारिक टिप्पणी: $reason';
  }

  @override
  String get creator_dashboard_error1 => 'त्रुटि';

  @override
  String get creator_dashboard_access_title1 => 'क्रिएटर डैशबोर्ड';

  @override
  String get creator_dashboard_status_notice_title1 =>
      'Creator Dashboard Access Notice';

  @override
  String get creator_dashboard_apply_title1 => 'क्रिएटर डैशबोर्ड के लिए आवेदन';

  @override
  String get creator_dashboard_access_subtitle1 =>
      'पात्र खेलने के आँकड़े · नए और हटे फ़ॉलोअर · फ़ॉलोअर प्रबंधन';

  @override
  String get creator_dashboard_pending1 =>
      'Application submitted · Under review';

  @override
  String get creator_dashboard_legacy_pending1 =>
      'Application pending confirmation';

  @override
  String get creator_dashboard_syncing1 =>
      'Syncing dashboard access. Please try again later.';

  @override
  String get creator_dashboard_suspended1 =>
      'Dashboard access suspended. Contact support.';

  @override
  String get creator_dashboard_apply_subtitle1 =>
      'Apply for access to character analytics and follower management';

  @override
  String get creator_dashboard_rejected1 =>
      'Application declined · You may apply again';

  @override
  String get creator_dashboard_submitted1 =>
      'Application submitted. Please wait for review.';

  @override
  String get creator_dashboard_benefits_title1 => 'Creator Dashboard features';

  @override
  String get creator_dashboard_benefit_monthly1 =>
      '🌸 Monthly creation reward: Publish 3 distinct new characters this month to claim 300 Flowers once.';

  @override
  String get creator_dashboard_benefit_analytics1 =>
      '• View public-character play metrics, follower totals, and follow/unfollow activity';

  @override
  String get creator_dashboard_benefit_mail1 =>
      '• Fan messages: private messages and announcements (daily limits apply)';

  @override
  String get creator_dashboard_benefit_gifts1 =>
      '• Fan rewards: gift your own Flowers to followers';

  @override
  String get creator_dashboard_reward_note1 =>
      'Approval required. Private characters, drafts, and republished older characters do not count toward the monthly reward.';

  @override
  String get creator_dashboard_apply_cta1 =>
      'Learn more and request dashboard access';

  @override
  String get creator_dashboard_my_characters1 => 'मेरे पात्र';

  @override
  String get creator_dashboard_my_worlds1 => 'मेरी खुली दुनियाएँ';

  @override
  String get creator_dashboard_create_world1 => 'खुली दुनिया बनाएँ';

  @override
  String get creator_dashboard_public_worlds1 => 'प्रकाशित दुनियाएँ';

  @override
  String get creator_dashboard_public_worlds_hint1 =>
      'Other players can explore';

  @override
  String get creator_dashboard_private_worlds1 => 'निजी दुनियाएँ';

  @override
  String get creator_dashboard_private_worlds_hint1 =>
      'Only you can view and edit';

  @override
  String get creator_dashboard_world_drafts1 => 'दुनिया के ड्राफ़्ट';

  @override
  String get creator_dashboard_world_drafts_hint1 => 'Worlds not yet finished';

  @override
  String get creator_dashboard_no_drafts1 => 'No drafts yet';

  @override
  String get creator_dashboard_no_worlds1 => 'No worlds yet';

  @override
  String get creator_dashboard_unnamed_world1 => 'बेनाम दुनिया';

  @override
  String get creator_dashboard_delete_world_draft1 => 'Delete world draft';

  @override
  String get creator_dashboard_private_test1 => 'निजी परीक्षण';

  @override
  String get creator_dashboard_delete_world_confirm_title1 =>
      'Delete world draft?';

  @override
  String get creator_dashboard_delete_world_confirm_body1 =>
      'This cannot be undone. Uploaded images will not be deleted.';

  @override
  String get creator_dashboard_draft_deleted1 => 'World draft deleted';

  @override
  String get creator_dashboard_validation1 =>
      'Creative direction must be 2–100 characters and application reason 10–500 characters.';

  @override
  String get creator_dashboard_confirm_application_title1 =>
      'Confirm dashboard application';

  @override
  String get creator_dashboard_confirm_application_body1 =>
      'Your request will be reviewed. Approval grants dashboard access and does not constitute a partnership agreement.';

  @override
  String get creator_dashboard_confirm_send1 => 'आवेदन भेजें';

  @override
  String get creator_dashboard_form_heading1 =>
      'Apply for the Lianlian Shiguang Creator Dashboard';

  @override
  String get creator_dashboard_form_description1 =>
      'Tell us about your creative direction and how you plan to use character analytics and follower management. This is not a partnership contract.';

  @override
  String get creator_dashboard_direction_label1 => 'रचनात्मक दिशा';

  @override
  String get creator_dashboard_direction_hint1 =>
      'जैसे: आधुनिक रोमांस, ऐतिहासिक, फ़ैंटेसी, BL, GL…';

  @override
  String get creator_dashboard_reason_label1 => 'डैशबोर्ड के लिए आवेदन का कारण';

  @override
  String get creator_dashboard_reason_hint1 =>
      'Share your experience and which dashboard features you need';

  @override
  String get creator_dashboard_sending1 => 'भेजा जा रहा है…';

  @override
  String get creator_dashboard_submit1 => 'डैशबोर्ड पहुँच के लिए आवेदन करें';

  @override
  String get creator_dashboard_privacy_note1 =>
      'Approval is not guaranteed. Do not enter identity numbers, banking details, or other sensitive information.';

  @override
  String get creator_dashboard_revoked_limit1 =>
      'Dashboard application limit reached. Please contact support.';

  @override
  String get creator_dashboard_revoked_notice1 =>
      'Your dashboard access was revoked. Check the page for available reapplication options.';

  @override
  String get creator_support_page_title1 => 'सहायता केंद्र';

  @override
  String get creator_support_new_report1 => 'नई समस्या दर्ज करें';

  @override
  String get creator_support_error1 => 'त्रुटि';

  @override
  String get creator_support_no_cases1 => 'अभी कोई शिकायत नहीं है';

  @override
  String get creator_support_unread1 => 'अपठित';

  @override
  String get creator_support_load_more1 => 'और लोड करें';

  @override
  String get creator_support_category_label1 => 'समस्या की श्रेणी';

  @override
  String get creator_support_character_optional1 => 'संबंधित पात्र (वैकल्पिक)';

  @override
  String get creator_support_no_character1 => 'कोई पात्र नहीं';

  @override
  String get creator_support_report_title1 => 'समस्या का शीर्षक';

  @override
  String get creator_support_report_description1 => 'समस्या का विवरण';

  @override
  String creator_support_select_images1(int count) {
    return 'स्क्रीनशॉट चुनें ($count/3, प्रत्येक 2 MB से कम)';
  }

  @override
  String get creator_support_images_private1 =>
      'स्क्रीनशॉट केवल निर्माता और आधिकारिक टीम देख सकते हैं।';

  @override
  String get creator_support_submitting1 => 'भेजा जा रहा है…';

  @override
  String get creator_support_submit1 => 'भेजने की पुष्टि करें';

  @override
  String get creator_support_image_too_large1 =>
      'चित्र 2 MB से बड़ा है। दूसरा चुनें।';

  @override
  String get creator_support_fill_title_description1 =>
      'शीर्षक और विवरण दर्ज करें।';

  @override
  String get creator_support_case_sent1 => 'अनुरोध भेज दिया गया';

  @override
  String creator_support_case_sent_partial1(int count) {
    return 'अनुरोध भेजा गया, लेकिन $count स्क्रीनशॉट अपलोड नहीं हुए';
  }

  @override
  String get creator_support_detail_title1 => 'अनुरोध का विवरण';

  @override
  String get creator_support_image_max1 =>
      'हर स्क्रीनशॉट 2 MB से कम होना चाहिए';

  @override
  String get creator_support_jpg_png_only1 => 'केवल JPG / PNG';

  @override
  String get creator_support_reply_sent1 => 'उत्तर भेज दिया गया';

  @override
  String creator_support_reply_sent_partial1(int count) {
    return 'संदेश भेजा गया, लेकिन $count चित्र अपलोड नहीं हुए';
  }

  @override
  String get creator_support_empty_content1 => 'सामग्री खाली नहीं हो सकती';

  @override
  String get creator_support_recall_message1 => 'संदेश वापस लें';

  @override
  String get creator_support_delete_message1 => 'संदेश हटाएँ';

  @override
  String get creator_support_recall_warning1 =>
      'दोनों पक्षों को “यह संदेश वापस लिया गया” दिखेगा और संलग्न फ़ाइलें उपलब्ध नहीं होंगी।';

  @override
  String get creator_support_delete_warning1 =>
      'केवल अपनी स्क्रीन से छिपाएँ; दूसरे व्यक्ति के पास संदेश रहेगा।';

  @override
  String get creator_support_cancel1 => 'रद्द करें';

  @override
  String get creator_support_confirm1 => 'पुष्टि करें';

  @override
  String get creator_support_operation_success1 => 'कार्रवाई सफल';

  @override
  String get creator_support_edit_message1 => 'संदेश संपादित करें';

  @override
  String creator_support_recall_remaining1(int seconds) {
    return 'संदेश वापस लें ($seconds सेकंड शेष)';
  }

  @override
  String get creator_support_recall_expired1 =>
      'संदेश वापस लें (60 सेकंड से अधिक)';

  @override
  String get creator_support_case_updated1 => 'अनुरोध अपडेट किया गया';

  @override
  String get creator_support_loading1 => 'लोड हो रहा है…';

  @override
  String creator_support_creator_uid1(String uid) {
    return 'निर्माता UID: $uid';
  }

  @override
  String get creator_support_internal_note1 =>
      'आंतरिक नोट (निर्माता को नहीं दिखेंगे)';

  @override
  String get creator_support_save_internal_note1 => 'आंतरिक नोट सहेजें';

  @override
  String get creator_support_case_images1 => 'अनुरोध के स्क्रीनशॉट';

  @override
  String get creator_support_official1 => 'लियनलियन शिगुआंग आधिकारिक टीम';

  @override
  String get creator_support_creator1 => 'निर्माता';

  @override
  String get creator_support_recalled1 => 'यह संदेश वापस लिया गया';

  @override
  String get creator_support_edited1 => 'संपादित';

  @override
  String get creator_support_reply_hint1 => 'उत्तर लिखें…';

  @override
  String get creator_support_attach_image1 =>
      'स्क्रीनशॉट संलग्न करें (अधिकतम 3)';

  @override
  String get creator_support_send1 => 'भेजें';

  @override
  String get creator_support_admin_title1 => 'निर्माता अनुरोध प्रबंधन';

  @override
  String get creator_support_new_reply1 => 'नया उत्तर';

  @override
  String get creator_support_load_more_cases1 => 'और अनुरोध लोड करें';

  @override
  String get creator_support_image_load_error1 => 'स्क्रीनशॉट लोड नहीं हुआ';

  @override
  String get creator_support_edit_hint1 => 'संदेश की सामग्री बदलें';

  @override
  String get creator_support_save1 => 'सहेजें';

  @override
  String get creator_support_status_pending1 => 'लंबित';

  @override
  String get creator_support_status_progress1 => 'प्रक्रिया में';

  @override
  String get creator_support_status_waiting1 => 'अतिरिक्त जानकारी की प्रतीक्षा';

  @override
  String get creator_support_status_resolved1 => 'समाधान हुआ';

  @override
  String get creator_support_cat_character1 => 'पात्र प्रबंधन';

  @override
  String get creator_support_cat_ai1 => 'AI पात्र बातचीत में समस्या';

  @override
  String get creator_support_cat_dashboard1 => 'निर्माता डैशबोर्ड';

  @override
  String get creator_support_cat_cooperation1 => 'सहयोग और लाभ';

  @override
  String get creator_support_cat_other1 => 'अन्य समस्या';

  @override
  String get desktop_widget_size_small1 => 'छोटा';

  @override
  String get desktop_widget_size_medium1 => 'मध्यम';

  @override
  String get desktop_widget_size_large1 => 'बड़ा';

  @override
  String get desktop_widget_cancel1 => 'रद्द करें';

  @override
  String get desktop_widget_delete1 => 'हटाएँ';

  @override
  String desktop_widget_days_remaining1(int days) {
    return '$days दिन बाकी';
  }

  @override
  String get desktop_widget_days_today1 => 'आज ही है';

  @override
  String desktop_widget_days_elapsed1(int days) {
    return '$days दिन पहले';
  }

  @override
  String get desktop_widget_daily_quote1 => 'आज का वाक्य';

  @override
  String get desktop_widget_update_daily1 => 'हर दिन एक बार अपडेट';

  @override
  String get desktop_widget_character_birthday1 => 'पात्र का जन्मदिन';

  @override
  String get desktop_widget_change1 => 'बदलें';

  @override
  String get desktop_widget_mood1 => 'मनोदशा';

  @override
  String get desktop_widget_current_state1 => 'वर्तमान स्थिति';

  @override
  String get desktop_widget_location1 => 'स्थान';

  @override
  String get desktop_widget_relationship1 => 'संबंध';

  @override
  String get desktop_widget_outfit1 => 'पोशाक';

  @override
  String get desktop_widget_weather1 => 'मौसम';

  @override
  String get desktop_widget_thought1 => 'विचार';

  @override
  String get desktop_widget_action1 => 'क्रियाएँ';

  @override
  String get desktop_widget_affinity1 => 'स्नेह स्तर';

  @override
  String get desktop_widget_character_status1 => 'पात्र की स्थिति';

  @override
  String get desktop_widget_no_posts1 => 'अभी कोई पात्र पोस्ट नहीं है';

  @override
  String get desktop_widget_crop_position1 => 'पात्र की स्थिति समायोजित करें';

  @override
  String get desktop_widget_crop_action1 =>
      'फ़्रेम समायोजन के लिए ज़ूम / खींचें';

  @override
  String get desktop_widget_crop_hint1 =>
      'दो उँगलियों से ज़ूम और एक से खींचें; पूरा पेज नहीं खिसकेगा।';

  @override
  String get desktop_widget_crop_title1 => 'पात्र का फ़्रेम समायोजित करें';

  @override
  String get desktop_widget_reset1 => 'रीसेट';

  @override
  String get desktop_widget_crop_instructions1 =>
      'स्थान बदलने के लिए एक उँगली से खींचें, आकार बदलने के लिए दो से ज़ूम करें। फ़्रेम में दिखा भाग विजेट पर दिखेगा।';

  @override
  String desktop_widget_crop_position_scale1(int x, int y, String scale) {
    return 'स्थिति: $x% / $y% · ज़ूम: $scale×';
  }

  @override
  String get desktop_widget_apply1 => 'लागू करें';

  @override
  String get desktop_widget_just_posted1 => 'अभी पोस्ट किया';

  @override
  String get desktop_widget_important_day1 => 'खास दिन';

  @override
  String get desktop_widget_no_date1 => 'तारीख़ नहीं चुनी गई';

  @override
  String get desktop_widget_first_met1 => 'हमारी पहली मुलाक़ात';

  @override
  String get desktop_widget_error1 => 'त्रुटि';

  @override
  String get event_memory_select_character_title1 => 'पात्र चुनें';

  @override
  String get event_memory_my_characters1 => 'मेरे पात्र';

  @override
  String get event_memory_friend_characters1 => 'मित्र पात्र';

  @override
  String get event_memory_friend_badge1 => 'मित्र';

  @override
  String get event_memory_unnamed_character1 => 'बिना नाम वाला पात्र';

  @override
  String get event_memory_generic_error1 => 'त्रुटि';

  @override
  String get memory_collection_title1 => 'यादों का संग्रह';

  @override
  String get memory_collection_avatar_frames1 => 'अवतार फ़्रेम';

  @override
  String get memory_collection_stickers1 => 'स्टिकर';

  @override
  String get memory_collection_memories1 => 'यादें';

  @override
  String get memory_collection_try_again1 => 'कृपया बाद में पुनः प्रयास करें।';

  @override
  String get memory_collection_error1 => 'त्रुटि';

  @override
  String get memory_collection_chat_background1 => 'चैट पृष्ठभूमि';

  @override
  String get memory_collection_got_it1 => 'समझ गया';

  @override
  String get memory_collection_not_now1 => 'अभी नहीं';

  @override
  String get memory_collection_confirm_delete1 => 'हटाने की पुष्टि करें';

  @override
  String get memory_collection_close1 => 'बंद करें';

  @override
  String get memory_collection_delete1 => 'हटाएँ';

  @override
  String get memory_collection_image_preparing1 => 'चित्र तैयार हो रहा है';

  @override
  String get memory_collection_remove_favorite1 => 'संग्रह से हटाएँ';

  @override
  String get memory_collection_removed1 => 'संग्रह से हटा दिया गया';

  @override
  String get event_memory_performance_opening1 =>
      'कुछ पल कहानी समाप्त होने के बाद भी\nहमेशा बने रहते हैं।';

  @override
  String get event_memory_performance_generic_error1 => 'त्रुटि';

  @override
  String get event_memory_performance_collected1 => 'सहेजा गया';

  @override
  String get event_memory_performance_saving1 => 'सहेजा जा रहा है…';

  @override
  String get event_memory_performance_save_gallery1 => 'फ़ोटो गैलरी में सहेजें';

  @override
  String get event_memory_performance_done1 => 'पूर्ण';

  @override
  String get event_memory_performance_uncollect_title1 => 'संग्रह से हटाएँ?';

  @override
  String get event_memory_performance_not_now1 => 'अभी नहीं';

  @override
  String get event_memory_performance_uncollect1 => 'संग्रह से हटाएँ';

  @override
  String get event_memory_performance_uncollected1 => 'संग्रह से हटा दिया गया';

  @override
  String get event_memory_performance_login_to_collect1 =>
      'यह स्मृति सहेजने के लिए लॉग इन करें';

  @override
  String get event_memory_performance_web_gallery_unsupported1 =>
      'वेब संस्करण से सीधे फ़ोन गैलरी में सहेजना समर्थित नहीं है';

  @override
  String get event_memory_performance_gallery_permission1 =>
      'इस स्मृति को सहेजने के लिए फ़ोटो अनुमति चाहिए';

  @override
  String get event_memory_performance_image_not_ready1 =>
      'स्मृति की छवि तैयार नहीं है। फिर कोशिश करें';

  @override
  String get event_memory_performance_gallery_saved1 =>
      'फ़ोटो गैलरी में सहेजा गया';

  @override
  String get event_memory_performance_skip1 => 'छोड़ें';

  @override
  String get event_memory_performance_memory_label1 => 'स्मृति';

  @override
  String get event_memory_performance_tap_continue1 =>
      'जारी रखने के लिए टैप करें';

  @override
  String get event_memory_performance_tap_show_full1 =>
      'पूरा पाठ देखने के लिए टैप करें';

  @override
  String get event_memory_performance_brand_limited_memory1 =>
      'लियानलियान शिगुआंग · सीमित स्मृति';

  @override
  String get event_ended1 => 'इवेंट समाप्त हो गया';

  @override
  String get event_default_name1 => 'सीमित समय का इवेंट';

  @override
  String get event_default_subtitle1 => 'इस मौसम में उसके साथ खास यादें बनाएं।';

  @override
  String get event_currency_default1 => 'इवेंट मुद्रा';

  @override
  String get event_tasks_today1 => 'आज के कार्य';

  @override
  String event_tasks_subtitle1(String currency) {
    return 'कार्य पूरे करें, $currency इकट्ठा करें और विशेष सामग्री अनलॉक करें।';
  }

  @override
  String get event_milestones_title1 => 'संचयी प्रगति';

  @override
  String event_milestones_subtitle1(String currency) {
    return '$currency जमा करके इवेंट के विशेष इनाम पाएं।';
  }

  @override
  String get event_memory_title1 => 'विशेष यादें';

  @override
  String get event_memory_subtitle1 => 'इस इवेंट की खास याद सहेजें।';

  @override
  String get event_shop_title1 => 'इवेंट दुकान';

  @override
  String event_shop_subtitle1(String currency) {
    return '$currency से विशेष पुरस्कार प्राप्त करें।';
  }

  @override
  String get event_info_title1 => 'इवेंट विवरण';

  @override
  String get event_info_default1 =>
      'इवेंट के दौरान तय कार्य पूरे करके मुद्रा पाएं।\nभुनाए गए इनाम नियमों के अनुसार खाते में मिलेंगे।\nइवेंट के बाद बची मुद्रा नियमों के अनुसार संभाली जाएगी।';

  @override
  String get event_generic_error1 => 'त्रुटि';

  @override
  String get event_task_default1 => 'इवेंट कार्य';

  @override
  String get event_claimed1 => 'प्राप्त किया';

  @override
  String get event_claim1 => 'प्राप्त करें';

  @override
  String get event_in_progress1 => 'जारी है';

  @override
  String get event_reward_default1 => 'विशेष इनाम';

  @override
  String get event_product_default1 => 'इवेंट आइटम';

  @override
  String get event_cancel1 => 'रद्द करें';

  @override
  String get event_confirm_exchange1 => 'विनिमय की पुष्टि करें';

  @override
  String get event_limited_product1 => 'विशेष आइटम';

  @override
  String event_insufficient_currency1(String currency) {
    return 'पर्याप्त $currency नहीं है';
  }

  @override
  String get event_close1 => 'बंद करें';

  @override
  String event_redeemed_count_limit1(int count, int max) {
    return '$count / $max बार भुनाया';
  }

  @override
  String event_redeemed_count1(int count) {
    return '$count बार भुनाया';
  }

  @override
  String get event_redeemed1 => 'भुना लिया';

  @override
  String get event_exchange1 => 'विनिमय';

  @override
  String get login_account_deletion_started1 =>
      'खाता हटाने की प्रक्रिया शुरू हो गई है';

  @override
  String get login_account_deletion_expired_description1 =>
      'खाता हटाना रद्द करने की तीन दिन की समय-सीमा समाप्त हो गई है। अब यह खाता बहाल नहीं किया जा सकता। सहायता के लिए सहायता टीम से संपर्क करें।';

  @override
  String get login_account_deletion_confirm1 => 'ठीक है';

  @override
  String get event_memory_limited_title1 => 'विशेष स्मृति';

  @override
  String get moment_detail_add_photo1 => 'फ़ोटो जोड़ें';

  @override
  String get moment_detail_error1 => 'त्रुटि';

  @override
  String get notification_claim_before_delete1 =>
      'उपहार संदेश हटाने से पहले फूल प्राप्त करें';

  @override
  String get notification_error1 => 'त्रुटि';

  @override
  String get notification_creator_gift_already_claimed1 =>
      'आप ये फूल पहले ही प्राप्त कर चुके हैं';

  @override
  String notification_creator_gift_claim_success1(Object amount) {
    return '$amount फूल सफलतापूर्वक प्राप्त हुए!';
  }

  @override
  String get notification_creator_gift_title1 => 'रचनाकार का उपहार';

  @override
  String notification_creator_gift_amount1(Object amount) {
    return '$amount फूल';
  }

  @override
  String get notification_creator_gift_claimed1 => 'प्राप्त हो चुका';

  @override
  String get notification_creator_gift_claiming1 => 'प्राप्त किया जा रहा है…';

  @override
  String get notification_creator_gift_claim_button1 => 'फूल प्राप्त करें';

  @override
  String get notification_support_subject1 => 'खिलाड़ी द्वारा भेजा गया शीर्षक';

  @override
  String get notification_support_content1 => 'खिलाड़ी द्वारा भेजी गई सामग्री';

  @override
  String get notification_support_reported1 => 'रिपोर्ट की गई सामग्री';

  @override
  String get notification_support_reply1 => 'सहायता का जवाब';

  @override
  String get notification_share_mail1 => 'संदेश साझा करें';

  @override
  String get notification_original_question1 => 'आपका मूल प्रश्न';

  @override
  String get notification_preferences_chat_title1 => 'पात्र चैट';

  @override
  String get notification_preferences_chat_subtitle1 =>
      'पात्रों के जवाबों के पुश नोटिफ़िकेशन';

  @override
  String get notification_preferences_moments_title1 => 'नई पोस्ट';

  @override
  String get notification_preferences_moments_subtitle1 =>
      'आपके फ़ॉलो किए हुए क्रिएटर्स और पात्रों की नई पोस्ट';

  @override
  String get notification_preferences_social_title1 => 'सामाजिक सूचनाएँ';

  @override
  String get notification_preferences_social_subtitle1 =>
      'लाइक, टिप्पणियाँ, फ़ॉलो और पात्रों से बातचीत';

  @override
  String get notification_preferences_announcements_title1 =>
      'आधिकारिक घोषणाएँ';

  @override
  String get notification_preferences_announcements_subtitle1 =>
      'सामान्य आधिकारिक घोषणा सूचनाएँ';

  @override
  String get notification_preferences_events_title1 => 'इवेंट रिमाइंडर';

  @override
  String get notification_preferences_events_subtitle1 =>
      'इवेंट समाप्त होने से पहले की सूचनाएँ';

  @override
  String get notification_preferences_save_failed1 =>
      'नोटिफ़िकेशन सेटिंग सहेजी नहीं जा सकीं। बाद में फिर कोशिश करें।';

  @override
  String get notification_preferences_page_title1 => 'नोटिफ़िकेशन प्राथमिकताएँ';

  @override
  String get notification_preferences_login_required1 =>
      'कृपया पहले अपने खाते में साइन इन करें';

  @override
  String get notification_preferences_load_failed1 =>
      'नोटिफ़िकेशन प्राथमिकताएँ लोड नहीं हो सकीं। बाद में फिर कोशिश करें।';

  @override
  String get notification_preferences_footer1 =>
      'ये सेटिंग एक ही खिलाड़ी खाते से जुड़े सभी डिवाइस पर सिंक होती हैं। सिस्टम नोटिफ़िकेशन की अनुमति हर डिवाइस पर अलग से सेट करनी होगी। पुश नोटिफ़िकेशन बंद करने से इन-गेम मेलबॉक्स या पहले से मिली सूचनाएँ नहीं मिटेंगी।';

  @override
  String get official_studio_text_0011 =>
      'Guide completed, but the viewed status could not sync and may appear again.';

  @override
  String get official_studio_text_0021 => 'पहले साइन इन करें';

  @override
  String get official_studio_text_0031 => 'Creator Partnership Studio';

  @override
  String get official_studio_text_0041 => 'Guide';

  @override
  String get official_studio_text_0051 =>
      'Unable to verify creator eligibility. Try again later.';

  @override
  String get official_studio_text_0061 =>
      'You do not currently have official creator access.\\nIf approved, contact support to verify activation.';

  @override
  String get official_studio_text_0071 => 'Verified Partner Creator';

  @override
  String get official_studio_text_0081 =>
      'Welcome back to the creator studio. More features are coming soon.';

  @override
  String get official_studio_text_0091 => 'Creator Tools';

  @override
  String get official_studio_text_0101 => 'फ़ॉलोअर प्रबंधन';

  @override
  String get official_studio_text_0111 => 'View and remove followers';

  @override
  String get official_studio_text_0121 => 'क्रिएटर आँकड़े';

  @override
  String get official_studio_text_0131 =>
      'Character popularity and total play count';

  @override
  String get official_studio_text_0141 => 'प्रशंसक संदेश';

  @override
  String get official_studio_text_0151 => 'Send messages to your followers';

  @override
  String get official_studio_text_0161 => 'Fan Benefits';

  @override
  String get official_studio_text_0171 => 'Gift your own flowers to followers';

  @override
  String get official_studio_text_0181 => 'मासिक क्रिएटर पुरस्कार';

  @override
  String get official_studio_text_0191 =>
      'Publish 3 new characters to claim 300 flowers';

  @override
  String get official_studio_text_0201 => 'क्रिएटर बैनर';

  @override
  String get official_studio_text_0211 => 'Set your public creator-page banner';

  @override
  String get official_studio_text_0221 => 'साझेदारी जानकारी';

  @override
  String get official_studio_text_0231 =>
      'Partnership status, benefits and notices';

  @override
  String get official_studio_text_0241 => 'Support Center';

  @override
  String get official_studio_text_0251 =>
      'Report issues and track support replies';

  @override
  String get official_studio_text_0261 =>
      'Eligibility verification failed. Try again later.';

  @override
  String get official_studio_text_0271 =>
      'Official creator access is not available';

  @override
  String get official_studio_text_0281 => 'Unable to load public characters';

  @override
  String get official_studio_text_0291 => 'Creator Overview';

  @override
  String get official_studio_text_0301 => 'Total Plays';

  @override
  String get official_studio_text_0311 => 'Current Followers';

  @override
  String get official_studio_text_0321 => 'Unavailable';

  @override
  String get official_studio_text_0331 => 'Public Character Breakdown';

  @override
  String get official_studio_text_0341 =>
      'No public characters yet. They will appear here after publishing.';

  @override
  String get official_studio_text_0351 => 'Unnamed Character';

  @override
  String get official_studio_text_0361 => 'Total plays (playCount)';

  @override
  String get official_studio_text_0371 =>
      'Statistics reflect available database fields. Plays are not messages, unique players, or revenue.';

  @override
  String get official_studio_text_0381 => 'Unable to load followers';

  @override
  String get official_studio_text_0391 => 'No followers yet';

  @override
  String get official_studio_text_0401 => 'Follower List';

  @override
  String get official_studio_text_0411 =>
      'Up to 100 followers shown; only public nicknames and avatars are displayed.';

  @override
  String get official_studio_text_0421 => 'Remove Follower';

  @override
  String get official_studio_text_0431 => 'रद्द करें';

  @override
  String get official_studio_text_0441 => 'Confirm Removal';

  @override
  String get official_studio_text_0451 => 'Follower removed';

  @override
  String get official_studio_text_0461 =>
      'Removal failed. Please try again later.';

  @override
  String get official_studio_text_0471 => 'Player';

  @override
  String get official_studio_text_0481 => 'Unable to load public data';

  @override
  String get official_studio_text_0491 => 'This player';

  @override
  String get official_studio_text_0501 =>
      'Cropped image is still too large. Choose another.';

  @override
  String get official_studio_text_0511 => 'Banner updated';

  @override
  String get official_studio_text_0521 =>
      'Image processing failed. Choose another image.';

  @override
  String get official_studio_text_0531 => 'Banner removed';

  @override
  String get official_studio_text_0541 => 'Removal failed';

  @override
  String get official_studio_text_0551 => 'Please sign in';

  @override
  String get official_studio_text_0561 => 'Public Profile Banner';

  @override
  String get official_studio_text_0571 => 'Image failed to load';

  @override
  String get official_studio_text_0581 => 'No banner set';

  @override
  String get official_studio_text_0591 =>
      'Select a photo, position it within the white frame and confirm to upload.';

  @override
  String get official_studio_text_0601 => 'Processing…';

  @override
  String get official_studio_text_0611 => 'Select and Crop Image';

  @override
  String get official_studio_text_0621 => 'Remove Current Banner';

  @override
  String get official_studio_text_0631 => 'Cannot open this image';

  @override
  String get official_studio_text_0641 =>
      'Cropped file is too large. Choose another image.';

  @override
  String get official_studio_text_0651 => 'Cropping failed. Try again.';

  @override
  String get official_studio_text_0661 => 'Adjust Banner Crop';

  @override
  String get official_studio_text_0671 =>
      'Move the image to select the banner area';

  @override
  String get official_studio_text_0681 =>
      'Drag to move · Pinch or use slider to zoom';

  @override
  String get official_studio_text_0691 =>
      'The white frame shows the final banner (2.5:1)';

  @override
  String get official_studio_text_0701 => 'Zoom';

  @override
  String get official_studio_text_0711 => 'Reset Position';

  @override
  String get official_studio_text_0721 => 'Cropping…';

  @override
  String get official_studio_text_0731 => 'Crop and Upload';

  @override
  String get official_studio_text_0741 => 'Partnership Eligibility';

  @override
  String get official_studio_text_0751 => 'Verifying Eligibility';

  @override
  String get official_studio_text_0761 => 'Available Creator Tools';

  @override
  String get official_studio_text_0771 =>
      'Follower management, analytics, fan mail, flower gifts, monthly rewards and banners.';

  @override
  String get official_studio_text_0781 =>
      'Under current rules, create and first publish three eligible characters this month to claim 300 flowers. Final eligibility is verified by the server.';

  @override
  String get official_studio_text_0791 => 'Official Notices and Agreement';

  @override
  String get official_studio_text_0801 =>
      'Signed agreement terms and official notices take precedence. This page does not replace an agreement. Contact support for questions.';

  @override
  String get official_studio_text_0811 =>
      'Mail subject must contain 1–100 characters';

  @override
  String get official_studio_text_0821 =>
      'Mail body must contain 1–5000 characters';

  @override
  String get official_studio_text_0831 => 'Please select a follower';

  @override
  String get official_studio_text_0841 => 'Confirm Fan Mail';

  @override
  String get official_studio_text_0851 =>
      'Send to all current followers? This uses one broadcast credit.';

  @override
  String get official_studio_text_0861 =>
      'Send to this follower? This uses one private-message credit.';

  @override
  String get official_studio_text_0871 => 'Confirm Send';

  @override
  String get official_studio_text_0881 =>
      'Mail job created. Messages will be delivered gradually.';

  @override
  String get official_studio_text_0891 => 'Today’s Sending Quota';

  @override
  String get official_studio_text_0901 =>
      'Resets daily at 00:00 Taiwan time. A broadcast reaches all followers.';

  @override
  String get official_studio_text_0911 => 'All Followers';

  @override
  String get official_studio_text_0921 => 'One Follower';

  @override
  String get official_studio_text_0931 => 'Unable to get follower list';

  @override
  String get official_studio_text_0941 =>
      'No followers available for messaging';

  @override
  String get official_studio_text_0951 => 'Select a follower (first 100)';

  @override
  String get official_studio_text_0961 => 'Mail Subject';

  @override
  String get official_studio_text_0971 => 'Message';

  @override
  String get official_studio_text_0981 => 'Write a letter to your fans…';

  @override
  String get official_studio_text_0991 => 'Submitting…';

  @override
  String get official_studio_text_1001 => 'Confirm and Send';

  @override
  String get official_studio_text_1011 => 'Sending History';

  @override
  String get official_studio_text_1021 => 'No sending history yet';

  @override
  String get official_studio_text_1031 => 'Queued';

  @override
  String get official_studio_text_1041 => 'Delivering';

  @override
  String get official_studio_text_1051 => 'Completed';

  @override
  String get official_studio_text_1061 => 'Cancelled';

  @override
  String get official_studio_text_1071 => 'Delivery Failed';

  @override
  String get official_studio_text_1081 => 'Untitled Message';

  @override
  String get official_studio_text_1091 =>
      'Shows the latest 20 sending jobs. New and pending jobs stop when creator access is revoked.';

  @override
  String get official_studio_text_1101 => 'Player without a nickname';

  @override
  String get official_studio_text_1111 =>
      'Unable to load followers. Try again later.';

  @override
  String get official_studio_text_1121 => 'Insufficient Flowers';

  @override
  String get official_studio_text_1131 => 'Maybe Later';

  @override
  String get official_studio_text_1141 => 'स्टोर पर जाएं';

  @override
  String get official_studio_text_1151 =>
      'You may gift 1–1000 flowers per follower';

  @override
  String get official_studio_text_1161 => 'Select 1–20 followers';

  @override
  String get official_studio_text_1171 => 'Maximum 5000 flowers per gift';

  @override
  String get official_studio_text_1181 =>
      'Gift message is limited to 300 characters';

  @override
  String get official_studio_text_1191 => 'Confirm Flower Gift';

  @override
  String get official_studio_text_1201 => 'Confirm Gift';

  @override
  String get official_studio_text_1211 =>
      'Gift already submitted; flowers were not deducted twice';

  @override
  String get official_studio_text_1221 => 'Fan Benefits · Flower Gifts';

  @override
  String get official_studio_text_1231 => 'Unable to load flower balance';

  @override
  String get official_studio_text_1241 => 'My Flower Balance';

  @override
  String get official_studio_text_1251 =>
      'Flowers are deducted from your own balance, not paid by the platform.';

  @override
  String get official_studio_text_1261 => 'Select followers (up to 20)';

  @override
  String get official_studio_text_1271 =>
      'Search by public nickname or UID; eligibility is verified by the server at submission.';

  @override
  String get official_studio_text_1281 => 'फ़ॉलोअर खोजें';

  @override
  String get official_studio_text_1291 => 'Enter nickname or player UID';

  @override
  String get official_studio_text_1301 => 'Clear Search';

  @override
  String get official_studio_text_1311 => 'No eligible followers available';

  @override
  String get official_studio_text_1321 =>
      'No matching followers on this page. Continue searching.';

  @override
  String get official_studio_text_1331 => 'No matching followers found';

  @override
  String get official_studio_text_1341 => 'Select up to 20 followers';

  @override
  String get official_studio_text_1351 => 'Searching…';

  @override
  String get official_studio_text_1361 => 'Load More Followers';

  @override
  String get official_studio_text_1371 => 'Search More Followers';

  @override
  String get official_studio_text_1381 => 'Flowers per Follower';

  @override
  String get official_studio_text_1391 => 'e.g. 10';

  @override
  String get official_studio_text_1401 => 'Gift Message (Optional)';

  @override
  String get official_studio_text_1411 => 'Estimated Deduction';

  @override
  String get official_studio_text_1421 =>
      'Up to 20 followers and 5000 flowers per gift. Flowers are deducted on submission; recipients must claim them in their mailbox.';

  @override
  String get official_studio_text_1431 => 'Unable to load monthly tasks';

  @override
  String get official_studio_text_1441 =>
      'Unable to load progress. Try again later.';

  @override
  String get official_studio_text_1451 => 'Confirm Creator Reward';

  @override
  String get official_studio_text_1461 =>
      'Claim 300 flowers for this month? Each month can only be claimed once.';

  @override
  String get official_studio_text_1471 => 'Confirm Claim';

  @override
  String get official_studio_text_1481 => 'Monthly reward already claimed';

  @override
  String get official_studio_text_1491 => 'Successfully claimed 300 flowers!';

  @override
  String get official_studio_text_1501 => 'Claim failed. Try again later.';

  @override
  String get official_studio_text_1511 =>
      'Unable to verify claim. Refresh your history.';

  @override
  String get official_studio_text_1521 => 'This month';

  @override
  String get official_studio_text_1531 =>
      'Create and first publish three different characters each month, then claim 300 flowers.';

  @override
  String get official_studio_text_1541 =>
      'Rules: Only signed and verified partner creators are eligible. Counted characters must be created and first published this month and remain public. Private, draft and republished older characters do not count. Resets monthly in Taiwan time, once per month.';

  @override
  String get official_studio_text_1551 =>
      'Duplicate, empty or rule-violating characters may lead to review or partnership suspension under the agreement.';

  @override
  String get official_studio_text_1561 =>
      'Welcome to the Partner Creator Program';

  @override
  String get official_studio_text_1571 => 'Track your work and stay connected';

  @override
  String get official_studio_text_1581 =>
      'Share flowers and earn creator rewards';

  @override
  String get official_studio_text_1591 => 'Build your page and get support';

  @override
  String get official_studio_text_1601 => 'Your own creative space';

  @override
  String get official_studio_text_1611 => 'Followers · Analytics · Fan Mail';

  @override
  String get official_studio_text_1621 => 'Fan Benefits · Monthly Rewards';

  @override
  String get official_studio_text_1631 =>
      'Banners · Partnership Info · Support';

  @override
  String get official_studio_text_1641 =>
      'Welcome to the official creator studio of Lianlian Shiguang, combining creator tools, fan engagement, benefits and partnership information.';

  @override
  String get official_studio_text_1651 =>
      'View and manage followers, track plays and character performance, and send messages to one follower or your entire audience.';

  @override
  String get official_studio_text_1661 =>
      'Gift flowers from your balance to fans. You may also earn monthly rewards for newly created and first-published eligible characters.';

  @override
  String get official_studio_text_1671 =>
      'Upload your personal creator banner. Review partnership rules and benefits in Partnership Info, or contact the Support Center.';

  @override
  String get official_studio_text_1681 =>
      'Only officially eligible partner creators can use these features.';

  @override
  String get official_studio_text_1691 =>
      'Fan mail has daily sending limits. Check your quota before sending.';

  @override
  String get official_studio_text_1701 =>
      'Flower gifts deduct your balance. Monthly rewards follow current rules and server verification.';

  @override
  String get official_studio_text_1711 =>
      'New creator-exclusive features will be added here over time.';

  @override
  String get official_studio_text_1721 => 'Creator Studio Guide';

  @override
  String get official_studio_text_1731 => 'छोड़ें';

  @override
  String get official_studio_text_1741 => 'पिछला';

  @override
  String get official_studio_text_1751 => 'पूर्ण';

  @override
  String get official_studio_text_1761 => 'अगला';

  @override
  String official_studio_text_1771(String name) {
    return 'Confirm removal of $name? They will unfollow you but can follow again.';
  }

  @override
  String official_studio_text_1781(int count) {
    return 'Private messages: $count / 30';
  }

  @override
  String official_studio_text_1791(int count) {
    return 'Broadcasts: $count / 5';
  }

  @override
  String official_studio_text_1801(int count) {
    return 'Gift sent! $count flowers are waiting in your followers’ mailboxes.';
  }

  @override
  String official_studio_text_1811(int count) {
    return '$count flowers 🌸';
  }

  @override
  String official_studio_text_1821(int count) {
    return '$count followers';
  }

  @override
  String official_studio_text_1831(int count) {
    return '$count flowers';
  }

  @override
  String official_studio_text_1841(String month) {
    return '$month creator reward';
  }

  @override
  String official_studio_text_1851(int count) {
    return 'This month: $count / 3';
  }

  @override
  String official_studio_text_1861(int count) {
    return '$count public characters remaining';
  }

  @override
  String official_studio_text_1871(int count) {
    return 'Insufficient flowers: need $count more';
  }

  @override
  String get official_studio_text_1881 => 'Unable to load sending quota';

  @override
  String get official_studio_text_1891 =>
      'Sending is not confirmed. Check your history before retrying.';

  @override
  String get official_studio_text_1901 =>
      'Connection failed. Check your history before trying again.';

  @override
  String get official_studio_text_1911 =>
      'Gift status unconfirmed. Check history before retrying.';

  @override
  String official_studio_text_1921(int balance, int total, int missing) {
    return 'Balance: $balance\\nRequired: $total\\nMissing: $missing\\n\\nVisit the shop to get more flowers.';
  }

  @override
  String official_studio_text_1931(int followers, int amount, int total) {
    return 'Send $followers flowers gifts of $amount each, deducting $total flowers.\\nGifts cannot be revoked.';
  }

  @override
  String official_studio_text_1941(String mode, String status, int count) {
    return '$mode · $status · Delivered to $count';
  }

  @override
  String get official_studio_text_1951 => 'Public characters';

  @override
  String get official_studio_text_1961 => 'Loading…';

  @override
  String get official_studio_text_1971 => 'Select followers';

  @override
  String get official_studio_text_1981 => 'Claimed this month';

  @override
  String get preference_selection_title1 =>
      'अपनी पसंद के पात्रों के प्रकार चुनें';

  @override
  String get preference_selection_description1 =>
      'अपनी पसंद के 3–5 टैग चुनें, ताकि हम आपके अनुरूप पात्र सुझा सकें।';

  @override
  String get preference_selection_recommendation_note1 =>
      'ये पसंद केवल सुझावों को बेहतर बनाने के लिए हैं। आप अन्य प्रकार के पात्र भी देख सकते हैं।';

  @override
  String get preference_selection_selected1 => 'चुने गए';

  @override
  String get preference_selection_start1 => 'खोजना शुरू करें';

  @override
  String preference_selection_max_error1(int count) {
    return 'आप अधिकतम $count टैग चुन सकते हैं।';
  }

  @override
  String get preference_selection_save_failed1 =>
      'आपकी पसंद सेव नहीं हो सकी। कृपया बाद में फिर कोशिश करें।';

  @override
  String get preference_group_personality1 => 'व्यक्तित्व';

  @override
  String get preference_group_relationship_age1 => 'रिश्ते और उम्र का अंतर';

  @override
  String get preference_group_story1 => 'कहानी का परिवेश';

  @override
  String get preference_tag_gentle1 => 'कोमल';

  @override
  String get preference_tag_cold1 => 'ठंडा और दूर रहने वाला';

  @override
  String get preference_tag_scheming1 => 'चालाक';

  @override
  String get preference_tag_tsundere1 => 'त्सुन्देरे';

  @override
  String get preference_tag_loyal1 => 'वफ़ादार';

  @override
  String get preference_tag_yandere1 => 'यांदेरे';

  @override
  String get preference_tag_mysterious1 => 'रहस्यमय';

  @override
  String get preference_tag_healing1 => 'सुकून देने वाला';

  @override
  String get preference_tag_gap_moe1 => 'अनपेक्षित रूप';

  @override
  String get preference_tag_older1 => 'उम्र में बड़ा';

  @override
  String get preference_tag_younger1 => 'उम्र में छोटा';

  @override
  String get preference_tag_ceo1 => 'दबंग सीईओ';

  @override
  String get preference_tag_school1 => 'स्कूल';

  @override
  String get preference_tag_workplace1 => 'दफ़्तर';

  @override
  String get preference_tag_ancient1 => 'ऐतिहासिक';

  @override
  String get preference_tag_nonhuman1 => 'ग़ैर-मानव';

  @override
  String get private_label1 => 'निजी';

  @override
  String get profile_page_world_tab1 => 'खुली दुनियाएँ';

  @override
  String get profile_page_login_required1 => 'पहले लॉग इन करें';

  @override
  String get profile_page_world_load_failed1 =>
      'दुनियाएँ लोड नहीं हो सकीं। बाद में पुनः प्रयास करें।';

  @override
  String get profile_page_my_worlds1 => 'मेरी खुली दुनियाएँ';

  @override
  String get profile_page_create_world1 => 'दुनिया बनाएँ';

  @override
  String get profile_page_worlds_empty1 => 'अभी कोई दुनिया नहीं बनाई गई है';

  @override
  String get profile_page_worlds_empty_hint1 => 'अपनी पहली दुनिया बनाएँ';

  @override
  String get profile_page_world_untitled1 => 'बिना नाम की दुनिया';

  @override
  String get profile_page_world_public1 => 'सार्वजनिक';

  @override
  String get profile_page_world_private1 => 'निजी';

  @override
  String profile_page_world_character_count1(int count) {
    return '$count पात्र';
  }

  @override
  String get profile_page_world_enter_chat1 => 'चैट में जाएँ';

  @override
  String get profile_page_world_edit1 => 'संपादित करें';

  @override
  String get profile_page_create_character1 => 'पात्र बनाएँ';

  @override
  String get profile_page_event_frame_default1 => 'इवेंट अवतार फ़्रेम';

  @override
  String get public_worlds_explore_title1 => 'सार्वजनिक दुनियाओं को खोजें';

  @override
  String get public_worlds_search_tooltip1 => 'खुली दुनियाएँ खोजें';

  @override
  String get public_worlds_load_failed1 =>
      'सार्वजनिक दुनियाएँ फ़िलहाल लोड नहीं हो सकतीं';

  @override
  String get public_worlds_refresh1 => 'रीफ़्रेश करें';

  @override
  String get public_worlds_empty1 =>
      'सार्वजनिक दुनियाएँ तैयार की जा रही हैं। जल्द मिलेंगी!';

  @override
  String get public_worlds_unnamed1 => 'बेनाम दुनिया';

  @override
  String get world_explore_subtitle1 =>
      'अलग-अलग दुनियाओं में कदम रखें और अनोखी यात्राओं का अनुभव करें';

  @override
  String get settings_notification_preferences_title1 => 'सूचना प्राथमिकताएँ';

  @override
  String get settings_notification_preferences_subtitle1 =>
      'तय करें कि कौन-सी सूचनाएँ मिलें और सेटिंग सभी डिवाइस पर सिंक करें';

  @override
  String get settings_admin_section1 => 'प्रशासन';

  @override
  String get settings_admin_dashboard1 => 'एडमिन डैशबोर्ड';

  @override
  String get settings_admin_tools_subtitle1 => 'आंतरिक प्रबंधन टूल';

  @override
  String get world_chat_back1 => 'वापस';

  @override
  String get world_chat_mode_tooltip1 =>
      'उत्तर मोड (AI और फूल कटौती अभी जुड़ी नहीं है)';

  @override
  String get world_chat_menu1 => 'विश्व मेनू';

  @override
  String get world_chat_mode_story1 => 'कहानी';

  @override
  String get world_chat_mode_immersive1 => 'तल्लीनता';

  @override
  String get world_chat_mode_resonance1 => 'अनुनाद';

  @override
  String get world_chat_mode_interaction1 => 'बातचीत';

  @override
  String world_chat_mode_cost1(String mode, int cost) {
    return '$mode · $cost फूल';
  }

  @override
  String world_memo_read_failed1(String error) {
    return 'मेमो लोड नहीं हो सके: $error';
  }

  @override
  String get world_memo_sync_failed1 =>
      'सिंक अस्थायी रूप से विफल हुआ। पहले लोड किए गए मेमो दिखाए जा रहे हैं।';

  @override
  String get world_memo_server_no_id1 => 'सर्वर ने मेमो ID वापस नहीं दी';

  @override
  String world_memo_save_failed1(String error) {
    return 'सहेजने में विफल: $error';
  }

  @override
  String get world_memo_delete_title1 => 'मेमो हटाएँ?';

  @override
  String get world_memo_delete_warning1 => 'इसे वापस नहीं लाया जा सकता।';

  @override
  String get world_memo_cancel1 => 'रद्द करें';

  @override
  String get world_memo_delete1 => 'हटाएँ';

  @override
  String world_memo_cancel_reminder_failed1(String error) {
    return 'मेमो हट गया, लेकिन पुराने डिवाइस पर रिमाइंडर रद्द नहीं हुआ: $error';
  }

  @override
  String world_memo_delete_failed1(String error) {
    return 'हटाने में विफल: $error';
  }

  @override
  String get world_memo_title1 => 'मेमो';

  @override
  String world_memo_world_personal1(String worldName) {
    return '$worldName | निजी मेमो';
  }

  @override
  String get world_memo_sync_notice1 =>
      'रिमाइंडर का समय सभी डिवाइस पर सिंक होता है। साइन इन किए हुए और नोटिफिकेशन की अनुमति वाले डिवाइस पर पुश सूचना भेजी जाती है।';

  @override
  String get world_memo_loading1 => 'लोड हो रहा है…';

  @override
  String get world_memo_empty1 =>
      'अभी कोई मेमो नहीं है। नया जोड़ने के लिए + दबाएँ।';

  @override
  String world_memo_reminder_date1(String date) {
    return 'रिमाइंडर: $date';
  }

  @override
  String get world_memo_reminder_future1 =>
      'रिमाइंडर का समय भविष्य का होना चाहिए';

  @override
  String get world_memo_content_required1 => 'पहले मेमो की सामग्री लिखें';

  @override
  String get world_memo_edit_title1 => 'मेमो संपादित करें';

  @override
  String get world_memo_add_title1 => 'नया मेमो';

  @override
  String get world_memo_content_label1 => 'मेमो की सामग्री';

  @override
  String get world_memo_content_hint1 => 'जो याद रखना चाहते हैं, लिखें…';

  @override
  String get world_memo_reminder_settings1 => 'रिमाइंडर सेटिंग';

  @override
  String get world_memo_no_reminder1 => 'कोई रिमाइंडर सेट नहीं';

  @override
  String get world_memo_reminder_choose1 =>
      'क्लाउड-सिंक रिमाइंडर के लिए तारीख और समय चुनें';

  @override
  String get world_memo_clear_reminder1 => 'रिमाइंडर की तारीख हटाएँ';

  @override
  String get world_memo_save1 => 'मेमो सहेजें';

  @override
  String get world_chat_open_world1 => 'खुली दुनिया';

  @override
  String get world_chat_flower_sync1 => 'फूलों का बैलेंस अभी सिंक नहीं हो सका';

  @override
  String get world_chat_web_store_unavailable1 =>
      'वेब पर फूल खरीदना उपलब्ध नहीं है';

  @override
  String get world_chat_sync_unavailable1 =>
      'लाइव सिंक उपलब्ध नहीं है। इतिहास लोड करने के लिए चैट दोबारा खोलें।';

  @override
  String get world_chat_stopped1 => 'जनरेशन रोक दिया गया। फूल नहीं कटेंगे।';

  @override
  String get world_chat_cannot_stop1 =>
      'जवाब पूरा हो चुका हो सकता है। चैट और फूलों का बैलेंस देखें।';

  @override
  String get world_chat_stop_retry1 => 'अभी रोका नहीं जा सका। फिर कोशिश करें।';

  @override
  String get world_chat_connection_failed1 => 'कनेक्शन विफल';

  @override
  String get world_chat_network_failed1 => 'नेटवर्क अस्थायी रूप से अनुपलब्ध है';

  @override
  String get world_chat_no_regenerate1 =>
      'दोबारा जनरेट करने के लिए कोई जवाब नहीं है';

  @override
  String get world_chat_paid_regenerate1 => 'भुगतान करके फिर जनरेट करें';

  @override
  String get world_chat_cancel1 => 'रद्द करें';

  @override
  String get world_chat_confirm1 => 'पुष्टि करें';

  @override
  String get world_chat_no_continue1 => 'आगे बढ़ाने के लिए कोई कहानी नहीं है';

  @override
  String get world_chat_no_save1 => 'अभी सहेजने के लिए कोई बातचीत नहीं है';

  @override
  String get world_chat_loading1 => 'चैट अभी लोड हो रही है';

  @override
  String get world_chat_unnamed_character1 => 'बेनाम पात्र';

  @override
  String get world_chat_bg_wait1 => 'चैट लोड होने पर पृष्ठभूमि बदल सकते हैं';

  @override
  String get world_chat_sign_in1 => 'पहले साइन इन करें';

  @override
  String get world_chat_choose_mode1 => 'दुनिया का मोड चुनें';

  @override
  String get world_chat_mode_charge_expl1 =>
      'सफल जवाब पर मोड के अनुसार फूल कटेंगे; असफल होने पर नहीं।';

  @override
  String get world_chat_photo_selected1 => 'फ़ोटो चुनी गई';

  @override
  String get world_chat_got_it1 => 'समझ गया';

  @override
  String get world_chat_status_settings1 => 'दुनिया की स्थिति सेटिंग';

  @override
  String get world_chat_save_settings1 => 'सेटिंग सहेजें';

  @override
  String get world_chat_status_saved1 =>
      'इस दुनिया की स्थिति दिखाने की सेटिंग सहेजी गई';

  @override
  String get world_chat_not_ready1 => 'दुनिया की चैट अभी तैयार नहीं है';

  @override
  String get world_chat_enter_first1 => 'पहले दुनिया की चैट में जाएँ';

  @override
  String get world_chat_photo1 => 'फ़ोटो';

  @override
  String get world_chat_profile1 => 'प्रोफ़ाइल';

  @override
  String get world_chat_interaction1 => 'इंटरैक्शन';

  @override
  String get world_chat_theater1 => 'रंगमंच';

  @override
  String get world_chat_status1 => 'स्थिति';

  @override
  String get world_chat_secret1 => 'गुप्त अध्याय';

  @override
  String get world_chat_mood1 => 'मनोदशा';

  @override
  String get world_chat_outfit1 => 'पोशाक';

  @override
  String get world_chat_relationship1 => 'संबंध';

  @override
  String get world_chat_thought1 => 'विचार';

  @override
  String get world_chat_weather1 => 'मौसम';

  @override
  String get world_chat_current_state1 => 'वर्तमान स्थिति';

  @override
  String get world_chat_action1 => 'क्रिया';

  @override
  String get world_chat_affinity1 => 'निकटता';

  @override
  String get world_chat_generating1 => 'दुनिया चुपचाप आगे बढ़ रही है…';

  @override
  String get world_chat_screenshot1 => 'स्क्रीनशॉट साझा करें';

  @override
  String get world_chat_copy1 => 'सामग्री कॉपी करें';

  @override
  String get world_chat_copied1 => 'कॉपी किया गया';

  @override
  String get world_chat_edit1 => 'संपादित करें';

  @override
  String get world_chat_delete1 => 'हटाएँ';

  @override
  String get world_chat_report1 => 'बातचीत की रिपोर्ट करें';

  @override
  String get world_chat_feedback1 => 'सुझाव दें';

  @override
  String get world_chat_edit_segment1 => 'पात्र का अंश संपादित करें';

  @override
  String get world_chat_save1 => 'सहेजें';

  @override
  String get world_chat_updated1 => 'संदेश अपडेट हो गया';

  @override
  String get world_chat_delete_segment1 => 'अंश हटाएँ';

  @override
  String get world_chat_deleted_segment1 => 'अंश हटा दिया गया';

  @override
  String get world_chat_edit_message1 => 'संदेश संपादित करें';

  @override
  String get world_chat_edit_hint1 => 'अपना पाठ बदलें';

  @override
  String get world_chat_delete_conversation1 => 'बातचीत हटाएँ';

  @override
  String get world_chat_no_chat1 => 'अभी कोई बातचीत नहीं है';

  @override
  String get world_chat_cancel_select1 => 'चयन रद्द करें';

  @override
  String get world_chat_input_hint1 => 'अपनी कहानी लिखें…';

  @override
  String get world_chat_screenshot_done1 => 'आपका खास पल तैयार है';

  @override
  String get world_chat_screenshot_style1 => 'स्क्रीनशॉट के रंग बदलें';

  @override
  String get world_chat_reselect1 => 'फिर चुनें';

  @override
  String get world_chat_download_share1 => 'डाउनलोड और साझा करें';

  @override
  String get world_records_summary_title1 => 'कहानी का सारांश';

  @override
  String world_records_loaded_count1(int count) {
    return '$count चैट संदेश लोड हुए, कहानी के क्रम में व्यवस्थित।';
  }

  @override
  String get world_records_auto_summary_pending1 =>
      'अभी केवल लोड हुई बातचीत की समीक्षा उपलब्ध है; AI सारांश अभी नहीं जुड़ा है।';

  @override
  String get world_records_empty_story1 =>
      'अभी समीक्षा करने के लिए कोई कहानी नहीं है';

  @override
  String get world_records_narrator_name1 => 'दुनिया का कथावाचक';

  @override
  String get world_records_relationships_title1 => 'पात्रों के रिश्ते';

  @override
  String get world_records_affinity_note1 =>
      'हर आधिकारिक पात्र का स्नेह स्तर अलग गिना जाता है; अस्थायी NPC को अंक नहीं मिलते।';

  @override
  String get world_records_empty_characters1 =>
      'अभी आधिकारिक पात्रों का डेटा नहीं है';

  @override
  String world_records_affinity_score_with_next1(int score, int next) {
    return 'स्नेह $score / $next';
  }

  @override
  String world_records_affinity_score_only1(int score) {
    return 'स्नेह $score';
  }

  @override
  String world_records_relationship_stage1(int stage) {
    return 'रिश्ते का स्तर $stage';
  }

  @override
  String get world_records_local_memo_read_failed1 =>
      'स्थानीय नोट लोड नहीं हुआ';

  @override
  String get world_records_memo_saved_local1 => 'नोट इस डिवाइस पर सहेजा गया';

  @override
  String get world_records_memo_save_failed1 => 'नोट सहेजा नहीं जा सका';

  @override
  String get world_records_memo_unsaved1 => 'नोट सहेजा नहीं गया';

  @override
  String get world_records_memo_save_before_exit1 => 'जाने से पहले सहेजें?';

  @override
  String get world_records_continue_editing1 => 'संपादन जारी रखें';

  @override
  String get world_records_save_and_exit1 => 'सहेजकर निकलें';

  @override
  String get world_records_world_memo_title1 => 'इस दुनिया के लिए नोट';

  @override
  String get world_records_save1 => 'सहेजें';

  @override
  String get world_records_memo_local_disclaimer1 =>
      'निजी नोट | यह संस्करण केवल इसी डिवाइस पर सहेजा जाता है। इसे AI को नहीं भेजा जाता और डिवाइसों में सिंक नहीं किया जाता।';

  @override
  String get world_records_memo_hint1 =>
      'मिली हुई जानकारी, योजनाएँ या पात्रों से कहने की बातें लिखें…';

  @override
  String get world_records_narrator_short1 => 'कथावाचक';

  @override
  String get world_records_summary_service_missing1 =>
      'कहानी सारांश सेवा (worldStoryMemory) अभी डिप्लॉय नहीं हुई है। डिप्लॉय करके फिर खोलें।';

  @override
  String get world_records_summary_load_failed1 =>
      'कहानी का सारांश लोड नहीं हो सका। बाद में फिर कोशिश करें।';

  @override
  String get world_records_summary_intro1 =>
      'हर मुलाकात और चुनाव कहानी का हिस्सा बनता है। महत्वपूर्ण अनुभव और रिश्ते यहाँ दर्ज रहेंगे, ताकि कहानी आगे बढ़ती रहे।';

  @override
  String get world_records_summary_empty1 =>
      'कहानी जारी है। खास अध्याय जल्द यहाँ दिखाई देंगे।';

  @override
  String get world_search_title1 => 'बातचीत खोजें';

  @override
  String get world_search_hint1 => 'पात्र, संवाद या वर्णन खोजें';

  @override
  String get world_search_clear1 => 'खोज साफ़ करें';

  @override
  String get world_search_start1 => 'खोज शुरू करने के लिए कीवर्ड दर्ज करें';

  @override
  String world_search_results1(int count) {
    return '$count परिणाम मिले';
  }

  @override
  String get world_search_empty_prompt1 =>
      'खिलाड़ियों, पात्रों और वर्णन को खोजें';

  @override
  String get world_search_no_results1 => 'कोई मिलती-जुलती बातचीत नहीं मिली';

  @override
  String get world_search_unknown_speaker1 => 'अज्ञात पात्र';

  @override
  String get world_search_collapse1 => 'समेटें';

  @override
  String get world_search_expand1 => 'फैलाएँ';

  @override
  String get world_search_scope1 =>
      'खोज सीमा: चैट में लोड किए गए नवीनतम 200 संदेश';

  @override
  String get world_menu_subtitle1 =>
      'खुली दुनिया · सुविधाएँ धीरे-धीरे उपलब्ध होंगी';

  @override
  String get worldAboutUsTitle => 'हमारे बारे में';

  @override
  String get worldAboutUsAddMemory => 'स्मृति जोड़ें';

  @override
  String get worldAboutUsEditMemory => 'स्मृति संपादित करें';

  @override
  String get worldAboutUsAddSharedMemory => 'साझा स्मृति जोड़ें';

  @override
  String get worldAboutUsEditSharedMemory => 'साझा स्मृति संपादित करें';

  @override
  String get worldAboutUsMemoryHint =>
      'इस दुनिया की कहानी में याद रखने योग्य रिश्तों या साझा घटनाओं को दर्ज करें';

  @override
  String get worldAboutUsCancel => 'रद्द करें';

  @override
  String get worldAboutUsSave => 'सहेजें';

  @override
  String get worldAboutUsDelete => 'हटाएँ';

  @override
  String get worldAboutUsSaved => 'साझा स्मृति सहेजी गई';

  @override
  String worldAboutUsSaveFailed(String error) {
    return 'सहेजा नहीं जा सका: $error';
  }

  @override
  String get worldAboutUsSavePermissionHint =>
      ' (Firestore के एक्सेस नियम जाँचें।)';

  @override
  String get worldAboutUsDeleteConfirmTitle => 'साझा स्मृति हटाएँ?';

  @override
  String get worldAboutUsDeleteConfirmBody =>
      'हटाने के बाद AI इस स्मृति को नहीं पढ़ पाएगा।';

  @override
  String get worldAboutUsDeleted => 'साझा स्मृति हटा दी गई';

  @override
  String worldAboutUsDeleteFailed(String error) {
    return 'हटाया नहीं जा सका: $error';
  }

  @override
  String get worldAboutUsSignInRequired =>
      'साझा स्मृतियाँ देखने के लिए पहले साइन इन करें।';

  @override
  String get worldAboutUsDescription =>
      'इस दुनिया की कहानी के साझा अनुभव यहाँ दर्ज हैं।';

  @override
  String worldAboutUsLoadFailed(String error) {
    return 'स्मृतियाँ लोड नहीं हो सकीं। Firestore की अनुमतियाँ जाँचें: $error';
  }

  @override
  String get worldAboutUsEmpty => 'अभी कोई साझा स्मृति नहीं है।';

  @override
  String get worldAboutUsEditTooltip => 'स्मृति संपादित करें';

  @override
  String get worldAboutUsDeleteTooltip => 'स्मृति हटाएँ';

  @override
  String get weeklyRecommendations => 'इस सप्ताह की सिफारिशें';

  @override
  String get profile_delete_confirm_message =>
      'हटाने के बाद इसे वापस नहीं लाया जा सकता। इस पहचान का उपयोग करने वाली चैट से इसे हटा दिया जाएगा, लेकिन चैट का इतिहास सुरक्षित रहेगा।';

  @override
  String get world_menu_chat_section1 => 'चैट';

  @override
  String get world_menu_search1 => 'बातचीत खोजें';

  @override
  String get world_menu_save_transcript1 => 'चैट इतिहास सहेजें';

  @override
  String get world_menu_memories_background1 => 'यादें और पृष्ठभूमि';

  @override
  String get world_menu_relations_section1 => 'दुनिया के रिश्ते';

  @override
  String get world_menu_story_summary1 => 'कहानी का सारांश';

  @override
  String get world_menu_relationships1 => 'पात्रों के रिश्ते';

  @override
  String get world_menu_memos1 => 'नोट्स';

  @override
  String get world_menu_memory_section1 => 'यादों का प्रबंधन';

  @override
  String get world_menu_reset_progress1 => 'दुनिया की प्रगति रीसेट करें';

  @override
  String get world_chat_book_confirm1 => 'ठीक है';

  @override
  String get world_custom_scene_title_required1 =>
      'कृपया दृश्य का शीर्षक दर्ज करें।';

  @override
  String get world_custom_scene_description_required1 =>
      'कृपया दृश्य का विवरण दर्ज करें।';

  @override
  String get world_custom_scene_save_failed1 =>
      'सहेजने में विफल। कृपया थोड़ी देर बाद पुनः प्रयास करें।';

  @override
  String get world_custom_scene_edit_title1 => 'दृश्य संपादित करें';

  @override
  String get world_custom_scene_add_title1 => 'दृश्य जोड़ें';

  @override
  String get world_discovery_share_desc1 =>
      'रचनाकार की खुली दुनिया में कदम रखें और अपनी कहानी शुरू करें।';

  @override
  String world_discovery_share_text1(
      String title, String description, String link) {
    return 'Lianlian Shiguang · खुली दुनिया का निमंत्रण\n\n“$title”\n\n$description\n\nअभी खोजें: $link';
  }

  @override
  String get world_discovery_brand1 => 'Lianlian Shiguang';

  @override
  String get world_discovery_invite1 => 'खुली दुनिया का निमंत्रण';

  @override
  String get world_discovery_scan1 => 'डाउनलोड करने के लिए स्कैन करें';

  @override
  String get world_discovery_cancel1 => 'रद्द करें';

  @override
  String get world_discovery_share_button1 => 'निमंत्रण कार्ड साझा करें';

  @override
  String get world_discovery_share_missing_card1 =>
      'खुली दुनिया का निमंत्रण कार्ड नहीं मिला';

  @override
  String get world_discovery_share_image_failed1 =>
      'साझा करने के लिए चित्र नहीं बन सका';

  @override
  String get world_discovery_share_failed1 =>
      'निमंत्रण कार्ड साझा नहीं हुआ। फिर प्रयास करें।';

  @override
  String get world_discovery_story_open1 => 'कहानी की शुरुआत';

  @override
  String get world_discovery_story_unset1 => 'कहानी की शुरुआत तय नहीं है';

  @override
  String get world_discovery_first_unset1 => 'पहली पंक्ति तय नहीं है';

  @override
  String get world_discovery_background_title1 =>
      'दुनिया की पृष्ठभूमि और विवरण';

  @override
  String world_discovery_era1(String era) {
    return 'समय की पृष्ठभूमि: $era';
  }

  @override
  String get world_discovery_background_unset1 =>
      'दुनिया की पृष्ठभूमि तय नहीं है';

  @override
  String get world_discovery_background_full1 => 'दुनिया का पूरा इतिहास';

  @override
  String get world_discovery_people_unset1 => 'अभी कोई पात्र नहीं है';

  @override
  String get world_discovery_people_intro1 => 'पात्रों का परिचय';

  @override
  String get world_discovery_appearance_unset1 =>
      'रूप-रंग की जानकारी नहीं दी गई';

  @override
  String get world_discovery_creator_unset1 =>
      'रचनाकार की जानकारी उपलब्ध नहीं है';

  @override
  String get world_discovery_creator1 => 'रचनाकार';

  @override
  String get world_discovery_creator_load_failed1 =>
      'रचनाकार की जानकारी लोड नहीं हो सकी';

  @override
  String world_discovery_world_load_failed1(String error) {
    return 'खुली दुनिया लोड नहीं हुई: $error';
  }

  @override
  String get world_discovery_unpublished1 => 'यह दुनिया सार्वजनिक नहीं है';

  @override
  String get world_discovery_open_world1 => 'खुली दुनिया';

  @override
  String get world_discovery_share_tooltip1 => 'खुली दुनिया साझा करें';

  @override
  String get world_discovery_world_background1 => 'दुनिया की पृष्ठभूमि';

  @override
  String get world_edit_custom_status_title1 =>
      'कस्टम जवाब प्रारूप / स्टेटस बार';

  @override
  String get world_edit_custom_status_hint1 =>
      'वैकल्पिक। दुनिया में बातचीत के लिए समय, स्थान और पात्रों की स्थिति जैसे विवरणों वाला स्टेटस बार टेम्पलेट सेट करें। यह सार्वजनिक परिचय का हिस्सा नहीं है।';

  @override
  String get world_edit_custom_status_field1 => 'कस्टम स्टेटस बार सामग्री';

  @override
  String get world_discovery_not_playable1 =>
      'इस खुली दुनिया को अभी खेला नहीं जा सकता।';

  @override
  String get world_discovery_enter1 => 'दुनिया में प्रवेश करें';

  @override
  String get world_edit_login_required1 => 'पहले लॉग इन करें';

  @override
  String get world_edit_no_edit_permission1 =>
      'You do not have permission to edit this world';

  @override
  String get world_edit_secret_permission_error1 =>
      'Unable to access secret chapters. Check the deployed Firestore rules. Saving is paused to protect existing data.';

  @override
  String world_edit_secret_read_error_code1(String code) {
    return 'Could not load secret chapters ($code). Saving is paused to protect existing data.';
  }

  @override
  String get world_edit_secret_read_error1 =>
      'Could not load secret chapters. Saving is paused to protect existing data.';

  @override
  String world_edit_world_read_error1(String error) {
    return 'Could not load world: $error';
  }

  @override
  String world_edit_image_max1(int count) {
    return 'A world can have up to $count images';
  }

  @override
  String world_edit_image_read_error1(String error) {
    return 'Could not load images: $error';
  }

  @override
  String get world_edit_tag_heading1 => 'Theme tags';

  @override
  String get world_edit_tag_max1 => 'Select up to 5 tags';

  @override
  String get world_edit_tag_custom1 =>
      'Tags (customizable; separate with commas)';

  @override
  String get world_edit_secret_not_ready1 =>
      'Secret chapters have not loaded. Publishing is paused to protect your content. Check permissions and reopen this page.';

  @override
  String get world_edit_required_publish1 =>
      'Enter a world name, at least one image, world background, story opening, and first line';

  @override
  String get world_edit_max_tags_save1 =>
      'Only 5 theme tags are allowed. Remove extras before saving';

  @override
  String get world_edit_secret_validation1 =>
      'Each chapter needs a title, unlock condition, and secret content (up to 12 chapters)';

  @override
  String get world_edit_draft_saved1 => 'World draft and secret chapters saved';

  @override
  String get world_edit_publish_unconfirmed1 =>
      'The server has not confirmed public eligibility. Please try publishing again later.';

  @override
  String world_edit_publish_backend_error1(String code, String message) {
    return 'World data was saved, but public activation failed ($code): $message. Fix the issue and select “Publish open world” again.';
  }

  @override
  String get world_edit_publish_service_missing1 =>
      'Verify that worldPublish is deployed';

  @override
  String get world_edit_public_published1 => 'Public open world published';

  @override
  String get world_edit_private_saved1 => 'Private open world saved';

  @override
  String world_edit_save_publish_failed1(String error) {
    return 'Save or publish failed: $error';
  }

  @override
  String get world_edit_save_draft_question1 => 'ड्राफ़्ट सहेजें?';

  @override
  String get world_edit_save_draft_explain1 =>
      'जाने से पहले यह दुनिया सहेजें? सहेजे नहीं गए बदलाव खो जाएँगे।';

  @override
  String get world_edit_discard1 => 'न सहेजें';

  @override
  String get world_edit_cancel1 => 'रद्द करें';

  @override
  String get world_edit_save_draft1 => 'ड्राफ़्ट सहेजें';

  @override
  String get world_edit_world_name1 => 'ओपन वर्ल्ड का नाम *';

  @override
  String get world_edit_world_images1 =>
      'World images (up to 6; first image is the cover)';

  @override
  String get world_edit_cover1 => 'कवर';

  @override
  String get world_edit_set_cover1 => 'कवर बनाएँ';

  @override
  String get world_edit_short_pitch1 =>
      'One-line card description (optional, up to 60 characters)';

  @override
  String get world_edit_public_summary1 => 'Public world description ';

  @override
  String get world_edit_creator_message_optional1 =>
      'रचनाकार का संदेश (वैकल्पिक)';

  @override
  String get world_discovery_creator_message1 => 'रचनाकार का संदेश';

  @override
  String get world_edit_era1 =>
      'Time period (e.g. fictional present day, Republican era)';

  @override
  String get world_edit_world_rules1 => 'World background and rules *';

  @override
  String get world_edit_full_lore1 =>
      'Full world lore, events and locations (for AI)';

  @override
  String get world_edit_npc_intro1 =>
      'Set names, appearances, birthdays, relationships, and photos for main characters and NPCs. Each player remains the protagonist of their own story.';

  @override
  String get world_edit_main_characters1 => 'मुख्य पात्र';

  @override
  String get world_edit_main_subtitle1 =>
      'Important characters who appear frequently in this world';

  @override
  String get world_edit_npc_subtitle1 =>
      'Other characters who may become interaction partners as the story unfolds';

  @override
  String world_edit_people_count1(int count) {
    return '$count पात्र';
  }

  @override
  String get world_edit_role_unset1 => 'Role / occupation not set';

  @override
  String get world_edit_remove_person1 => 'Remove character';

  @override
  String world_edit_add_person1(String type) {
    return '$type जोड़ें';
  }

  @override
  String get world_edit_add_secret1 => 'गुप्त अध्याय जोड़ें';

  @override
  String get world_edit_edit_secret1 => 'गुप्त अध्याय संपादित करें';

  @override
  String get world_edit_chapter_title1 => 'अध्याय का शीर्षक *';

  @override
  String get world_edit_unlock_condition1 =>
      'Unlock condition (description for server evaluation) *';

  @override
  String get world_edit_secret_content1 => 'गुप्त सामग्री *';

  @override
  String get world_edit_confirm1 => 'पुष्टि करें';

  @override
  String get world_edit_story_opening1 => 'कहानी की शुरुआत *';

  @override
  String get world_edit_first_line1 => 'कहानी की पहली पंक्ति *';

  @override
  String get world_edit_secret_chapters1 => 'गुप्त अध्याय';

  @override
  String get world_edit_secret_explain1 =>
      'Secret chapters are stored privately. Publishing the world does not reveal them; players must meet story conditions to unlock them.';

  @override
  String get world_edit_add_secret_max1 => 'Add secret chapter (up to 12)';

  @override
  String get world_edit_publish_settings1 => 'प्रकाशन सेटिंग';

  @override
  String get world_edit_private_world1 => 'निजी दुनिया';

  @override
  String get world_edit_private_world_desc1 =>
      'केवल आप खेल और परीक्षण कर सकते हैं; अन्य खिलाड़ी प्रवेश नहीं कर सकते';

  @override
  String get world_edit_public_world1 => 'सार्वजनिक दुनिया';

  @override
  String get world_edit_public_world_desc1 =>
      'अन्य खिलाड़ी प्रवेश कर सकते हैं, और हर किसी की कहानी स्वतंत्र होगी';

  @override
  String get world_edit_create_world1 => 'ओपन वर्ल्ड बनाएँ';

  @override
  String get world_edit_basic_tab1 => 'बुनियादी सेटिंग';

  @override
  String get world_edit_characters_tab1 => 'दुनिया के पात्र';

  @override
  String get world_edit_story_tab1 => 'कहानी की सेटिंग';

  @override
  String get world_edit_publish_world1 => 'ओपन वर्ल्ड प्रकाशित करें';

  @override
  String get world_edit_name_required1 => 'पहले पात्र का नाम लिखें';

  @override
  String world_edit_edit_person1(String type) {
    return '$type संपादित करें';
  }

  @override
  String get world_edit_upload_photo1 => 'पात्र की फ़ोटो अपलोड करें (वैकल्पिक)';

  @override
  String get world_edit_allow_photo1 =>
      'Allow generating other images from this character\'s photo';

  @override
  String get world_edit_allow_photo_explain1 =>
      'Use this character\'s photo as a reference only when appropriate for the story. Chatting and ordinary gifts still work if disabled. Set separately for each character.';

  @override
  String get world_edit_name1 => 'नाम *';

  @override
  String get world_edit_gender1 => 'लिंग / लैंगिक पहचान';

  @override
  String get world_edit_birthday1 => 'जन्मदिन (जैसे 16 मई)';

  @override
  String get world_edit_age1 => 'उम्र';

  @override
  String get world_edit_role1 => 'भूमिका / पेशा';

  @override
  String get world_edit_appearance1 => 'रूप-रंग';

  @override
  String get world_edit_personality1 => 'व्यक्तित्व और चरित्र';

  @override
  String get world_edit_background1 => 'पिछला जीवन';

  @override
  String get world_edit_relationships1 => 'दूसरे पात्रों से संबंध';

  @override
  String get world_edit_speech_style1 => 'बोलने की शैली';

  @override
  String get world_edit_dialogue_examples1 => 'संवाद उदाहरण (AI के लिए)';

  @override
  String get world_edit_save_person1 => 'पात्र की सेटिंग सहेजें';

  @override
  String get world_edit_tag_mystery1 => 'रोमांच';

  @override
  String get world_edit_tag_horror1 => 'डरावना';

  @override
  String get world_edit_tag_romance1 => 'प्रेम';

  @override
  String get world_edit_tag_modern_fantasy1 => 'आधुनिक फैंटेसी';

  @override
  String get world_edit_tag_school1 => 'विद्यालय';

  @override
  String get world_edit_tag_ensemble1 => 'समूह कथा';

  @override
  String get world_edit_tag_adventure1 => 'साहसिक';

  @override
  String get world_edit_tag_daily1 => 'रोज़मर्रा';

  @override
  String get world_edit_tag_detective1 => 'रहस्य';

  @override
  String get world_edit_tag_otherworld1 => 'दूसरी दुनिया';

  @override
  String get chooseNpc1 => 'NPC चुनें';

  @override
  String get chooseInteractionTarget1 => 'बातचीत का साथी चुनें';

  @override
  String get unnamedCharacter1 => 'बेनाम पात्र';

  @override
  String get chooseTargetFirst1 => 'पहले बातचीत का साथी चुनें';

  @override
  String get confirmGift1 => 'उपहार की पुष्टि';

  @override
  String giftConfirmDetail1(String target, String gift, int cost) {
    return '$target को $gift भेजने में $cost फूल लगेंगे। AI के सफल जवाब के बाद ही अंक कटेंगे।';
  }

  @override
  String get cancel1 => 'रद्द करें';

  @override
  String get send1 => 'भेजें';

  @override
  String get sendLocationTitle1 => 'स्थान भेजें (3 फूल)';

  @override
  String get customLocation1 => 'अपना स्थान';

  @override
  String get confirm1 => 'पुष्टि करें';

  @override
  String get cafe1 => 'कैफ़े';

  @override
  String get park1 => 'पार्क';

  @override
  String get restaurant1 => 'रेस्तराँ';

  @override
  String get street1 => 'सड़क';

  @override
  String get giftHeart1 => 'दिल';

  @override
  String get giftFlower1 => 'फूल';

  @override
  String get giftSun1 => 'सूरज';

  @override
  String get giftConfetti1 => 'रंगीन कागज़';

  @override
  String get giftCoffee1 => 'कॉफ़ी';

  @override
  String get giftCake1 => 'केक';

  @override
  String get interactionPlayTitle1 => 'बातचीत';

  @override
  String interactionTargetLabel1(String target) {
    return 'साथी: $target';
  }

  @override
  String get intimateInteraction1 => 'करीबी बातचीत';

  @override
  String get poke1 => 'हल्का छूना';

  @override
  String get hug1 => 'गले लगना';

  @override
  String get holdHands1 => 'हाथ पकड़ना';

  @override
  String get gifts1 => 'उपहार';

  @override
  String get funActivities1 => 'मज़ेदार गतिविधियाँ';

  @override
  String get sendLocation1 => 'स्थान भेजें';

  @override
  String get diceDuel1 => 'पासों की बाज़ी';

  @override
  String get world_profile_name_too_long1 =>
      'दुनिया में पात्र का नाम 40 अक्षरों से अधिक नहीं हो सकता। सहेजने से पहले इसे छोटा करें।';

  @override
  String get world_profile_identity_too_long1 =>
      'दुनिया में पात्र की जानकारी 2,000 अक्षरों से अधिक है। सहेजने से पहले इसे छोटा करें।';

  @override
  String get world_relationship_live_title1 => 'पात्रों के संबंध';

  @override
  String get world_relationship_live_load_failed1 =>
      'संबंध डेटा लोड नहीं हो सका। Firestore अनुमतियाँ जाँचें।';

  @override
  String get world_relationship_live_no_people1 =>
      'इस दुनिया में अभी कोई पात्र नहीं बनाया गया है।';

  @override
  String get world_relationship_live_not_met1 =>
      'वर्तमान संबंध: अभी मुलाकात नहीं हुई';

  @override
  String get world_relationship_live_first_meeting1 => 'पहली मुलाकात';

  @override
  String world_relationship_live_current_relation1(String relation) {
    return 'वर्तमान संबंध: $relation';
  }

  @override
  String get world_relationship_live_thought_title1 =>
      'खिलाड़ी के बारे में वर्तमान विचार';

  @override
  String get world_relationship_live_thought_pending1 =>
      'आगे की बातचीत से धीरे-धीरे राय बनेगी।';

  @override
  String world_scene_full_load_error1(String error) {
    return 'दृश्य लोड नहीं हो सका: $error';
  }

  @override
  String get world_scene_full_delete_title1 => 'दृश्य हटाएँ';

  @override
  String world_scene_full_delete_confirm1(String title) {
    return '“$title” हटाएँ?';
  }

  @override
  String get world_scene_full_cancel1 => 'रद्द करें';

  @override
  String get world_scene_full_delete1 => 'हटाएँ';

  @override
  String world_scene_full_delete_error1(String error) {
    return 'दृश्य हटाने में विफल: $error';
  }

  @override
  String get world_scene_full_missing_fields1 =>
      'पहले दृश्य का शीर्षक और विवरण भरें।';

  @override
  String world_scene_full_activate_error1(String error) {
    return 'दृश्य शुरू नहीं हो सका: $error';
  }

  @override
  String get world_scene_full_end_title1 => 'दृश्य समाप्त करें';

  @override
  String get world_scene_full_end_confirm1 =>
      'क्या वर्तमान दृश्य समाप्त करना है?';

  @override
  String world_scene_full_end_error1(String error) {
    return 'दृश्य समाप्त करने में विफल: $error';
  }

  @override
  String get world_scene_full_unnamed1 => 'बिना शीर्षक का दृश्य';

  @override
  String world_scene_full_opening1(String opening) {
    return 'शुरुआत: $opening';
  }

  @override
  String get world_scene_full_edit1 => 'संपादित करें';

  @override
  String get world_scene_full_start1 => 'दृश्य शुरू करें';

  @override
  String get world_scene_full_creator_empty1 => 'अभी कोई क्रिएटर दृश्य नहीं है';

  @override
  String get world_scene_full_custom_empty1 =>
      'आपने अभी कोई दृश्य नहीं बनाया है';

  @override
  String get world_scene_full_add1 => 'नया दृश्य';

  @override
  String get world_scene_full_page_title1 => 'दृश्य';

  @override
  String get world_scene_full_creator_tab1 => 'क्रिएटर दृश्य';

  @override
  String get world_scene_full_custom_tab1 => 'मेरे दृश्य';

  @override
  String world_scene_full_active1(String title) {
    return 'चल रहा दृश्य: $title';
  }

  @override
  String get world_scene_required1 => 'कृपया दृश्य का शीर्षक और विवरण भरें';

  @override
  String get world_scene_title1 => 'दृश्य';

  @override
  String get world_scene_beta_notice1 =>
      'विश्व दृश्य बीटा: दृश्य विश्व चैट AI से शुरू होते हैं। दृश्य के लिए अलग सेव और आधिकारिक शुरुआत API अभी उपलब्ध नहीं हैं।';

  @override
  String get world_scene_creator_scenes1 => 'क्रिएटर के दृश्य';

  @override
  String get world_scene_no_creator_scenes1 =>
      'इस दुनिया के लिए अभी कोई क्रिएटर दृश्य उपलब्ध नहीं है';

  @override
  String get world_scene_custom_scenes1 => 'अपना दृश्य बनाएँ';

  @override
  String get world_scene_name1 => 'दृश्य का शीर्षक';

  @override
  String get world_scene_setup1 => 'पृष्ठभूमि, स्थान, पात्र और शुरुआती स्थिति';

  @override
  String get world_scene_start1 => 'दृश्य शुरू करें';

  @override
  String get worldSearchTitle1 => 'ओपन वर्ल्ड खोजें';

  @override
  String get worldSearchHint1 => 'दुनिया, रचनाकार या टैग खोजें';

  @override
  String get worldSearchClear1 => 'खोज साफ़ करें';

  @override
  String get worldSearchEmpty1 => 'कोई मेल खाती ओपन वर्ल्ड नहीं मिली';

  @override
  String get worldSearchTrending1 => 'लोकप्रिय दुनिया';

  @override
  String get worldSearchResults1 => 'खोज परिणाम';

  @override
  String get worldSearchUnnamed1 => 'बिना नाम की दुनिया';

  @override
  String worldSearchCreator1(String creator) {
    return 'रचनाकार: $creator';
  }

  @override
  String get world_secret_chapters_title1 => 'गुप्त अध्याय';

  @override
  String get world_secret_chapters_close1 => 'बंद करें';

  @override
  String get world_secret_chapters_read_failed1 =>
      'अभी गुप्त अध्याय पढ़ा नहीं जा सकता';

  @override
  String get world_secret_chapters_retry1 =>
      'लोड नहीं हुआ। फिर कोशिश करने के लिए टैप करें';

  @override
  String get world_secret_chapters_empty1 =>
      'रचनाकार ने अभी कोई गुप्त अध्याय नहीं जोड़ा है';

  @override
  String world_secret_chapters_locked_chapter1(String number) {
    return 'अध्याय $number · ???';
  }

  @override
  String get world_secret_chapters_unlocked1 =>
      'अनलॉक है · पढ़ने के लिए टैप करें';

  @override
  String get world_secret_chapters_locked1 => 'लॉक है · कहानी को आगे खोजें';

  @override
  String world_timeline_load_failed1(String error) {
    return 'कहानी का सारांश लोड नहीं हो सका: $error';
  }

  @override
  String get world_timeline_edit_summary1 => 'कहानी का सारांश संपादित करें';

  @override
  String get world_timeline_cancel1 => 'रद्द करें';

  @override
  String get world_timeline_save1 => 'सहेजें';

  @override
  String world_timeline_save_failed1(String error) {
    return 'सहेजने में विफल: $error';
  }

  @override
  String get world_timeline_delete_summary1 => 'सारांश हटाएँ';

  @override
  String get world_timeline_delete_confirm1 =>
      'क्या आप कहानी की यह प्रविष्टि हटाना चाहते हैं?';

  @override
  String get world_timeline_delete1 => 'हटाएँ';

  @override
  String world_timeline_delete_failed1(String error) {
    return 'हटाने में विफल: $error';
  }

  @override
  String get world_timeline_our_story1 => 'हमारी कहानी';

  @override
  String get world_timeline_retry1 => 'पुनः प्रयास करें';

  @override
  String get world_timeline_empty1 =>
      'कहानी अभी आगे बढ़ रही है। आगे की घटनाओं के साथ नई प्रविष्टियाँ जुड़ेंगी।';

  @override
  String get world_timeline_recent1 => 'हाल की प्रविष्टि';

  @override
  String get world_timeline_edit1 => 'संपादित करें';

  @override
  String get echo_login_to_post1 =>
      'समय की प्रतिध्वनि छोड़ने के लिए लॉग इन करें';

  @override
  String get echo_limit1 =>
      'हर खिलाड़ी एक ही खुली दुनिया में अधिकतम 3 प्रतिध्वनियाँ छोड़ सकता है';

  @override
  String get echo_count_fail1 =>
      'प्रतिध्वनियों की संख्या जाँची नहीं जा सकी। बाद में फिर कोशिश करें।';

  @override
  String get echo_compose_title1 => 'समय की प्रतिध्वनि छोड़ें';

  @override
  String get echo_compose_desc1 =>
      'अपना पसंदीदा कार्ड चुनें और अपना संदेश लिखें।';

  @override
  String get echo_compose_hint1 => 'आप इस दुनिया में क्या कहना चाहते हैं?';

  @override
  String get echo_send1 => 'प्रतिध्वनि भेजें';

  @override
  String get echo_player1 => 'खिलाड़ी';

  @override
  String get echo_sent1 => 'आपकी प्रतिध्वनि भेज दी गई है';

  @override
  String get echo_post_fail1 =>
      'संदेश नहीं भेजा जा सका। अनुमति और नेटवर्क जाँचें।';

  @override
  String get echo_login1 => 'कृपया लॉग इन करें';

  @override
  String get echo_like_fail1 => 'पसंद करना विफल रहा';

  @override
  String get echo_delete_title1 => 'यह प्रतिध्वनि हटाएँ?';

  @override
  String get echo_delete_warning1 => 'इसे वापस नहीं लाया जा सकेगा।';

  @override
  String get echo_cancel1 => 'रद्द करें';

  @override
  String get echo_delete1 => 'हटाएँ';

  @override
  String get echo_deleted1 => 'प्रतिध्वनि हटा दी गई';

  @override
  String get echo_delete_fail1 => 'हटाना विफल रहा';

  @override
  String get echo_reason_inappropriate1 => 'अनुचित सामग्री';

  @override
  String get echo_reason_harassment1 => 'उत्पीड़न या हमला';

  @override
  String get echo_reason_spam1 => 'स्पैम';

  @override
  String get echo_reason_other1 => 'अन्य';

  @override
  String get echo_report_title1 => 'प्रतिध्वनि की रिपोर्ट करें';

  @override
  String get echo_already_reported1 =>
      'आप इस प्रतिध्वनि की रिपोर्ट कर चुके हैं';

  @override
  String get echo_report_received1 => 'रिपोर्ट मिल गई है';

  @override
  String get echo_report_fail1 => 'रिपोर्ट विफल रही';

  @override
  String get echo_options1 => 'प्रतिध्वनि विकल्प';

  @override
  String get echo_delete_option1 => 'प्रतिध्वनि हटाएँ';

  @override
  String get echo_report_option1 => 'प्रतिध्वनि रिपोर्ट करें';

  @override
  String get echo_wall_title1 => 'समय की प्रतिध्वनियाँ';

  @override
  String get echo_add1 => 'प्रतिध्वनि छोड़ें';

  @override
  String get echo_load_fail1 =>
      'प्रतिध्वनियाँ लोड नहीं हो सकीं। Firestore अनुमतियाँ जाँचें।';

  @override
  String get echo_empty1 => 'अभी कोई प्रतिध्वनि नहीं है। पहली कहानी छोड़ें।';

  @override
  String get store_pack_30_name1 => 'पहली मुलाकात पैक';

  @override
  String get store_pack_70_name1 => 'प्यार की शुरुआत पैक';

  @override
  String get store_pack_120_name1 => 'धड़कन पैक';

  @override
  String get store_pack_190_name1 => 'गहरा रोमांस पैक';

  @override
  String get store_pack_250_name1 => 'हमसफ़र पैक';

  @override
  String get store_pack_330_name1 => 'समर्पण पैक';

  @override
  String get store_pack_450_name1 => 'भरोसा पैक';

  @override
  String get store_pack_520_name1 => 'आई लव यू पैक';

  @override
  String get store_pack_690_name1 => 'हनीमून पैक';

  @override
  String get store_pack_720_name1 => 'वादा पैक';

  @override
  String get store_pack_750_name1 => 'साथ-साथ पैक';

  @override
  String get store_pack_830_name1 => 'गहरा प्यार पैक';

  @override
  String get store_pack_990_name1 => 'अटूट साथ पैक';

  @override
  String get store_pack_1050_name1 => 'बस तुम पैक';

  @override
  String get store_pack_1290_name1 => 'सच्चा प्यार पैक';

  @override
  String get store_pack_1314_name1 => 'जीवन भर का साथ पैक';

  @override
  String get store_pack_1930_name1 => 'प्रतिज्ञा पैक';

  @override
  String get store_pack_2990_name1 => 'अनंत प्रेमी पैक';

  @override
  String get characterEditWorldLore => 'विश्व की रूपरेखा (बैकएंड सेटिंग)';

  @override
  String get characterEditWorldLoreDescription =>
      'AI के भूमिका-अभिनय के लिए दुनिया की पृष्ठभूमि, नियम, स्थान और घटनाएँ। यह सामग्री पात्र के परिचय कार्ड पर नहीं दिखाई जाएगी।';

  @override
  String get characterEditWorldLoreHint =>
      'उदाहरण: दुनिया की पृष्ठभूमि, गुट और संगठन, विशेष नियम, महत्वपूर्ण घटनाएँ…';

  @override
  String get shop_monthly_v2_name => 'चाँदनी अनुबंध';

  @override
  String get shop_monthly_v2_renewal =>
      '30 दिन तक मान्य। स्वयं नवीनीकरण करें, कोई स्वचालित शुल्क नहीं।';

  @override
  String get monthly_v2_daily_title => 'दैनिक विशेष उपहार';

  @override
  String get monthly_v2_daily_desc =>
      'कार्ड के सक्रिय रहने पर 30 दिनों तक हार्टबीट डायरी में रोज़ 30 फूल प्राप्त करें।';

  @override
  String get monthly_v2_topup_title => 'सदस्य टॉप-अप बोनस';

  @override
  String get monthly_v2_topup_desc =>
      'कार्ड सक्रिय रहने पर हर फूल पैक पर 5% अतिरिक्त पाएँ, खरीद की कोई सीमा नहीं। हर पैक की पहली खरीद के बोनस के साथ भी लागू।';

  @override
  String get monthly_v2_collection_title => 'विशेष संग्रह';

  @override
  String get monthly_v2_collection_desc =>
      'एक अवतार फ़्रेम, 8 स्टिकर और चैट पृष्ठभूमि। मेलबॉक्स से लेकर हमेशा के लिए रखें। हर सेट केवल एक बार प्राप्त किया जा सकता है।';

  @override
  String get monthly_v2_badge_title => 'चाँदनी अनुबंध सदस्य बैज';

  @override
  String get monthly_v2_badge_desc =>
      'कार्ड सक्रिय रहने पर दिखता है और समाप्त होने पर अपने आप छिप जाता है।';

  @override
  String get monthly_v2_max_total => 'हर दिन लेने पर अधिकतम 1,150 फूल';

  @override
  String get shop_v2_preview =>
      '1 दिसंबर परीक्षण पूर्वावलोकन · प्लेटफ़ॉर्म का परीक्षण भुगतान इस्तेमाल करें';

  @override
  String shop_first_bonus_percent(int percent) {
    return 'पहली खरीद +$percent%';
  }

  @override
  String shop_member_bonus_percent(int percent) {
    return 'सदस्य +$percent%';
  }

  @override
  String get monthly_v2_task_locked =>
      'यह कार्य खोलने के लिए चाँदनी अनुबंध सक्रिय करें।';

  @override
  String get heartbeat_tasks_load_failed =>
      'कार्य लोड नहीं हुए। वापस जाकर फिर कोशिश करें।';

  @override
  String get passGuideV2Title => 'यह कार्ड किसके लिए है?';

  @override
  String get passGuideV2Content =>
      'अगर आप रोज़ बातचीत करते हैं, अक्सर टॉप-अप करते हैं या संग्रह पसंद करते हैं, तो कार्ड चैट का बजट तय करने में मदद करता है। मुफ़्त पुरस्कार पर्याप्त हों तो खरीदने की जल्दी नहीं है।';

  @override
  String get monthly_v2_collection_claim =>
      'अपना विशेष संग्रह मेलबॉक्स से लें।';

  @override
  String reward_claim_named(String name) {
    return 'प्राप्त: $name';
  }

  @override
  String get comment_photo_reload => 'फिर लोड करें';

  @override
  String get limited_memory_permission =>
      'अभी यह याद नहीं बनाई जा सकती। इवेंट और पात्र की पात्रता जाँचें।';

  @override
  String get limited_memory_conditions =>
      'इवेंट, लागत या फूलों की शेष राशि बदल गई हो सकती है। जाँचकर फिर प्रयास करें।';

  @override
  String get limited_memory_data_changed =>
      'डेटा बदल गया है। पात्र की तस्वीर और इवेंट सेटिंग फिर जाँचें।';

  @override
  String get limited_memory_status_unknown =>
      'परिणाम की पुष्टि नहीं हो सकी। स्थिति फिर जाँचें।';

  @override
  String get limited_memory_refunded =>
      'पिछला निर्माण विफल हुआ। वापसी पूरी हो गई है।';

  @override
  String get limited_memory_generate_again => 'एक और विशेष याद बनाएँ';

  @override
  String get limited_memory_generate => 'विशेष याद बनाएँ';

  @override
  String limited_memory_confirm_cost(int cost) {
    return 'इसमें $cost फूल लगेंगे। हर कार्ड अलग हो सकता है। सहेजे कार्ड बदले नहीं जाएँगे; विफल होने पर स्वतः वापसी होगी। बनाएँ?';
  }

  @override
  String get limited_memory_confirm_generate => 'निर्माण की पुष्टि करें';

  @override
  String get limited_memory_pending_short =>
      'एक याद पहले से बन रही है। बाद में जाँचें।';

  @override
  String get limited_memory_weaving => 'आपकी खास याद बन रही है…';

  @override
  String limited_memory_count(int count) {
    return 'संग्रहित विशेष यादें: $count';
  }

  @override
  String get limited_memory_latest => 'नवीनतम याद देखें';

  @override
  String get limited_memory_all_collection => 'पूरा संग्रह देखें';

  @override
  String get limited_memory_pending =>
      'आपके खाते में एक याद बन रही है। बाद में जाँचें। दोबारा भुगतान न करें।';

  @override
  String get limited_memory_refresh => 'स्थिति फिर जाँचें';

  @override
  String get limited_memory_reference => 'पात्र की संदर्भ तस्वीर चुनें';

  @override
  String get limited_memory_no_image =>
      'इस पात्र की कोई उपयोग योग्य तस्वीर नहीं है।';

  @override
  String limited_memory_cost(int cost) {
    return 'प्रति निर्माण: $cost फूल';
  }

  @override
  String limited_memory_generate_again_cost(int cost) {
    return 'फिर बनाएँ · $cost फूल';
  }

  @override
  String limited_memory_generate_cost(int cost) {
    return 'विशेष याद बनाएँ · $cost फूल';
  }

  @override
  String get limited_memory_regenerate_note =>
      'इवेंट के दौरान फिर बनाएँ या संग्रह से अनचाहे कार्ड हटाएँ।';

  @override
  String get limited_memory_unavailable =>
      'इस इवेंट या अध्याय में निर्माण उपलब्ध नहीं है। मौजूदा संग्रह देख सकते हैं।';

  @override
  String get limited_memory_image_retry =>
      'तस्वीर उपलब्ध नहीं है। संग्रह से फिर प्रयास करें।';

  @override
  String get limited_memory_saved =>
      'आपके Shiguang संग्रह में स्थायी रूप से सहेजा गया';

  @override
  String get limited_memory_view_collection => 'संग्रह देखें';

  @override
  String get limited_memory_delete_title => 'विशेष याद हटाएँ?';

  @override
  String get limited_memory_delete_notice =>
      'हटाने के बाद वापस नहीं ला सकते और खर्च किए फूल वापस नहीं होंगे। इवेंट के दौरान भुगतान करके फिर बना सकते हैं। अन्य संग्रह प्रभावित नहीं होंगे।';

  @override
  String get limited_memory_delete => 'विशेष याद हटाएँ';

  @override
  String get role_agreement_call_loading => 'पात्र का कॉल · लोड हो रहा है…';

  @override
  String get role_agreement_call_decline => 'अस्वीकार करें';

  @override
  String get role_agreement_call_answer => 'कॉल उठाएँ';

  @override
  String get role_agreement_call_connecting => 'कनेक्ट हो रहा है…';

  @override
  String get role_agreement_call_title => 'Shiguang वादा · पात्र का कॉल';

  @override
  String get role_agreement_call_ringing => 'आपको कॉल कर रहा है…';

  @override
  String get role_agreement_call_cost => 'कनेक्ट होने पर 20 फूल कटेंगे';

  @override
  String role_agreement_call_decline_error(String error) {
    return 'अस्वीकार नहीं कर सके: $error';
  }

  @override
  String role_agreement_call_answer_error(String error) {
    return 'कॉल नहीं उठा सके: $error';
  }

  @override
  String role_agreement_call_open_error(String error) {
    return 'निर्धारित कॉल नहीं खोल सके: $error';
  }

  @override
  String get role_agreement_call_missing =>
      'निर्धारित कॉल नहीं मिला। वादा फिर बनाएँ।';

  @override
  String get role_agreement_call_unavailable =>
      'अभी कॉल नहीं उठा सकते। बाद में प्रयास करें।';

  @override
  String get role_agreement_call_already_answered =>
      'यह कॉल पहले ही उठाया जा चुका है।';

  @override
  String get role_agreement_call_closed => 'कॉल स्क्रीन बंद है';

  @override
  String get role_agreement_missing => 'पात्र का वादा नहीं मिला';

  @override
  String get role_agreement_call_ended_or_early =>
      'निर्धारित कॉल समाप्त हो गया है या अभी समय नहीं हुआ है';

  @override
  String get role_agreement_call_character_missing =>
      'कॉल करने वाला पात्र नहीं मिला';

  @override
  String get role_agreement_modify_confirm => 'Shiguang वादा बदलें?';

  @override
  String role_agreement_original_time(String time) {
    return 'मूल समय: $time';
  }

  @override
  String role_agreement_new_time(String time) {
    return 'नया समय: $time';
  }

  @override
  String get role_agreement_keep_call => 'मूल कॉल तरीका रखें';

  @override
  String get role_agreement_keep_notification =>
      'मूल निःशुल्क संदेश अनुस्मारक रखें';

  @override
  String get role_agreement_modify_note =>
      'पुष्टि से पहले मूल वादा नहीं बदलेगा और दूसरा कॉल नहीं बनेगा।';

  @override
  String get role_agreement_keep_original => 'मूल वादा रखें';

  @override
  String get role_agreement_future_time => 'भविष्य का समय चुनें';

  @override
  String role_agreement_modify_error(String error) {
    return 'बदलाव विफल। मूल वादा बरकरार: $error';
  }

  @override
  String get role_agreement_updating => 'अपडेट हो रहा है…';

  @override
  String get role_agreement_create => 'Shiguang वादा बनाएँ?';

  @override
  String get role_agreement_confirm_datetime => 'तारीख और समय की पुष्टि करें';

  @override
  String get role_agreement_free_notification =>
      'पात्र संदेश अनुस्मारक (मुफ़्त)';

  @override
  String get role_agreement_paid_call => 'पात्र का कॉल (उठाने पर 20 फूल)';

  @override
  String get role_agreement_schedule_note =>
      'पुष्टि के बाद सूचना तय होगी। कॉल उठाने की पुष्टि के बाद ही 20 फूल कटेंगे।';

  @override
  String role_agreement_save_error(String error) {
    return 'वादा सहेज नहीं सके: $error';
  }

  @override
  String get role_agreement_confirm => 'वादे की पुष्टि करें';

  @override
  String get role_agreement_modified =>
      'वादे का समय बदल गया। पुराने समय पर सूचना नहीं आएगी।';

  @override
  String get role_agreement_created =>
      'वादा बन गया! पात्र मेमो में पात्र के वादे देखें।';

  @override
  String get role_agreement_dnd_on => 'वादा डू नॉट डिस्टर्ब चालू (23:00–08:00)';

  @override
  String get role_agreement_dnd_settings => 'डू नॉट डिस्टर्ब सेटिंग';

  @override
  String get role_agreement_dnd_title => 'वादों के लिए डू नॉट डिस्टर्ब';

  @override
  String get role_agreement_dnd_disable_note =>
      '23:00–08:00 डू नॉट डिस्टर्ब चालू है। इस समय कोई अनुस्मारक या कॉल नहीं आएगा और बाद में फिर कॉल नहीं होगा। बंद करें?';

  @override
  String get role_agreement_dnd_enable_note =>
      '23:00–08:00 डू नॉट डिस्टर्ब चालू करें? वादे भेजे नहीं गए के रूप में दिखेंगे और कॉल दोबारा नहीं होगा।';

  @override
  String get role_agreement_dnd_disable => 'डू नॉट डिस्टर्ब बंद करें';

  @override
  String get role_agreement_dnd_enable => 'डू नॉट डिस्टर्ब चालू करें';

  @override
  String role_agreement_dnd_error(String error) {
    return 'डू नॉट डिस्टर्ब सेट नहीं हुआ: $error';
  }

  @override
  String get role_agreement_cancel_title => 'पात्र का वादा रद्द करें?';

  @override
  String get role_agreement_cancel_note =>
      'रद्द करने के बाद यह वादा पूरा नहीं किया जाएगा।';

  @override
  String get role_agreement_confirm_cancel => 'रद्द करने की पुष्टि करें';

  @override
  String get role_agreement_cancelled => 'पात्र का वादा रद्द हुआ';

  @override
  String get role_agreement_cannot_edit =>
      'वादा शुरू हो गया है या बदला नहीं जा सकता।';

  @override
  String get role_agreement_chat_missing => 'वादे की चैट जानकारी नहीं मिली';

  @override
  String get role_agreement_edit => 'पात्र का वादा बदलें';

  @override
  String get role_agreement_edit_datetime =>
      'दिनांक और समय बदलने के लिए टैप करें';

  @override
  String get role_agreement_keep_time => 'मूल समय रखें';

  @override
  String get role_agreement_time_updated => 'वादे का समय अपडेट हुआ';

  @override
  String get role_agreement_delete_title => 'पात्र का वादा हटाएँ?';

  @override
  String get role_agreement_delete_note =>
      'न भेजे गए अनुस्मारक भी रद्द होंगे। हटाना वापस नहीं हो सकता।';

  @override
  String get role_agreement_deleted => 'पात्र का वादा हटाया गया';

  @override
  String get role_agreement_sign_in => 'पात्र के वादे देखने के लिए लॉग इन करें';

  @override
  String role_agreement_load_error(String error) {
    return 'वादे लोड नहीं हुए: $error';
  }

  @override
  String get role_agreement_empty => 'अभी पात्र का कोई वादा नहीं है';

  @override
  String get role_agreement_empty_note =>
      'पात्र की सामान्य चैट में अनुस्मारक समय तय करके पुष्टि करें। वादा यहाँ दिखेगा।';

  @override
  String get role_agreement_incoming => 'पात्र का कॉल';

  @override
  String get role_agreement_reminder => 'संदेश अनुस्मारक';

  @override
  String get role_agreement_no_content => 'वादे का विवरण नहीं है';

  @override
  String get role_agreement_charge_note =>
      'उठाने से पहले 20 फूल कटने की पुष्टि करें; न उठाने पर कोई शुल्क नहीं।';

  @override
  String get role_agreement_time_pending => 'समय की पुष्टि बाकी';

  @override
  String get role_agreement_status_scheduled => 'निर्धारित';

  @override
  String get role_agreement_status_pending => 'अनुस्मारक सक्रिय होना बाकी';

  @override
  String get role_agreement_status_missed => 'मिस्ड कॉल';

  @override
  String get role_agreement_status_ringing => 'उत्तर का इंतज़ार';

  @override
  String get role_agreement_status_accepted => 'कॉल चालू';

  @override
  String get role_agreement_status_refunded => 'कनेक्शन विफल (फूल वापस)';

  @override
  String get role_agreement_status_delivery_failed => 'सूचना भेजना विफल';

  @override
  String get role_agreement_status_dnd => 'डू नॉट डिस्टर्ब में नहीं भेजा गया';

  @override
  String role_agreement_status_unknown(String status) {
    return 'स्थिति: $status';
  }

  @override
  String get role_agreement_status_completed => 'पूरा हुआ';

  @override
  String get role_agreement_status_cancelled => 'रद्द';

  @override
  String get ui_sign_in_again => 'फिर लॉग इन करके प्रयास करें।';

  @override
  String world_regenerate_insufficient(int price) {
    return 'फूल कम हैं। फिर बनाने के लिए $price फूल चाहिए।';
  }

  @override
  String world_regenerate_paid_confirm(int price) {
    return 'आज के 3 मुफ़्त पुनर्जनन पूरे हो गए। मूल जवाब मोड में $price फूल लगेंगे। जारी रखें?';
  }

  @override
  String world_mode_cost_success(int price) {
    return 'प्रति सफल जवाब $price फूल';
  }

  @override
  String get world_photo_unavailable =>
      'विश्व AI अभी फ़ोटो अपलोड या पहचान नहीं करता। मीडिया API तैयार होने तक फ़ोटो नहीं भेजी जाएगी और फूल नहीं कटेंगे।';

  @override
  String world_character_state(String name) {
    return '$name · पात्र की स्थिति';
  }

  @override
  String world_delete_segment_confirm(String speaker) {
    return 'केवल “$speaker” का यह भाग हटाएँ? बाकी पात्र और वर्णन बने रहेंगे। यह वापस नहीं हो सकता।';
  }

  @override
  String world_delete_selected_confirm(int count) {
    return 'चुने हुए $count संवाद भाग हटाएँ? अन्य पात्र और वर्णन बने रहेंगे। वापस नहीं हो सकता।';
  }

  @override
  String world_screenshot_title(String name) {
    return '$name के साथ खास पल';
  }

  @override
  String world_selected_count(int count) {
    return '$count भाग चुने (और चुनने के लिए टैप करें)';
  }

  @override
  String get world_regenerate_tooltip =>
      'फिर बनाएँ (रोज़ पहले 3 मुफ़्त, फिर मोड के अनुसार शुल्क)';

  @override
  String get world_continue_tooltip =>
      'जवाब जारी रखें (वर्तमान मोड के अनुसार शुल्क)';

  @override
  String world_retry_after_back(String error) {
    return '$error\nवापस जाकर फिर प्रयास करें।';
  }

  @override
  String get world_brand_footer => 'लियानलिआन शिगुआंग · खुली दुनिया';

  @override
  String get activity_daily_checkin => 'दैनिक इवेंट चेक-इन';

  @override
  String get activity_daily_note =>
      'रोज़ चेक-इन करके इवेंट पुरस्कार पाएँ (ताइवान समय 00:00 पर रीसेट)।';

  @override
  String activity_checkin_success(int amount, String reward) {
    return 'चेक-इन सफल! $amount $reward मिले!';
  }

  @override
  String get activity_checkin_failed => 'चेक-इन विफल। बाद में फिर प्रयास करें।';

  @override
  String get activity_checkin_closed => 'इवेंट चेक-इन अभी उपलब्ध नहीं है';

  @override
  String get activity_checkin_login =>
      'इवेंट चेक-इन पुरस्कार लेने के लिए लॉग इन करें';

  @override
  String get activity_checkin_load_failed => 'चेक-इन रिकॉर्ड लोड नहीं हुए';

  @override
  String activity_today_reward(String reward) {
    return 'आज का पुरस्कार: $reward';
  }

  @override
  String activity_checkin_days(int days) {
    return 'इवेंट चेक-इन के कुल दिन: $days';
  }

  @override
  String get activity_checkin_claim => 'आज का चेक-इन पुरस्कार लें';

  @override
  String get creator_monthly_combined_note =>
      'कुल 3 पात्र या दुनिया सार्वजनिक करके 300 फूल पाएँ।';

  @override
  String creator_monthly_breakdown(int characters, int worlds) {
    return 'सार्वजनिक पात्र: $characters · सार्वजनिक दुनिया: $worlds';
  }

  @override
  String creator_monthly_progress(int count) {
    return 'इस महीने सार्वजनिक रचनाएँ: $count / 3';
  }

  @override
  String get creator_monthly_claim => '300 फूल लें';

  @override
  String get creator_monthly_count_rule =>
      'सार्वजनिक पात्र और दुनिया साथ गिने जाते हैं। हर रचना एक बार गिनी जाती है; निजी या अप्रकाशित रचनाएँ नहीं।';

  @override
  String get creator_monthly_verify_note =>
      '3 सार्वजनिक रचनाएँ पूरी होने पर 300 फूल लें; पुरस्कार की स्थिति सर्वर जाँचेगा।';

  @override
  String get role_agreement_tab_memo => 'मेरे नोट्स';

  @override
  String get role_agreement_tab_appointments => 'पात्र के वादे';

  @override
  String get role_agreement_notice_call => 'Shiguang वादा · पात्र का कॉल';

  @override
  String get role_agreement_notice_reminder => 'Shiguang वादा अनुस्मारक';

  @override
  String get role_agreement_notice_due => 'वादे का समय आ गया';

  @override
  String get role_agreement_notice_view_call => 'कॉल देखें';

  @override
  String get role_agreement_notice_view_reminder => 'अनुस्मारक देखें';

  @override
  String creator_monthly_remaining(int count) {
    return '$count सार्वजनिक रचनाएँ बाकी';
  }

  @override
  String get limited_memory_character_partial_failure =>
      'कुछ पात्र लोड नहीं हुए। रीफ़्रेश करने के लिए नीचे खींचें।';

  @override
  String get limited_memory_character_prompt =>
      'जिस पात्र से बात की है उसे चुनकर इवेंट की खास याद बनाएँ।';

  @override
  String limited_memory_character_searching(int checked, int total) {
    return 'बात किए गए पात्र खोज रहे हैं… $checked / $total';
  }

  @override
  String get limited_memory_character_public_chatted =>
      'सार्वजनिक पात्र जिनसे बात की';

  @override
  String get limited_memory_character_chat_first =>
      'पहले पसंदीदा पात्र से बात करें, फिर विशेष याद बनाएँ।';

  @override
  String get limited_memory_character_chatted => 'पात्र जिनसे बात की';

  @override
  String get social_promotion_invite_title =>
      'बधाई हो, आपकी रचना अब सार्वजनिक है!';

  @override
  String get social_promotion_invite_body =>
      'चाहते हैं कि अधिक खिलाड़ी आपकी रचना जानें? हमें उसका मुफ़्त प्रचार करने में खुशी होगी!';

  @override
  String get social_promotion_invite_later => 'बाद में';

  @override
  String get social_promotion_invite_accept => 'प्रचार का अनुरोध करें';

  @override
  String get social_promotion_unsupported_format =>
      'यह फ़ॉर्मैट समर्थित नहीं है। JPG, PNG, WEBP, MP4 या MOV चुनें।';

  @override
  String get social_promotion_media_limit =>
      'चित्र अधिकतम 10 MB, वीडियो अधिकतम 50 MB।';

  @override
  String get social_promotion_media_size_invalid =>
      'फ़ाइल का आकार अनुमत सीमा से बाहर है।';

  @override
  String get social_promotion_incomplete =>
      'विवरण, मीडिया, रचनाकार का नाम और ID भरें तथा अनुमति स्वीकार करें।';

  @override
  String get social_promotion_submitted =>
      'प्रचार अनुरोध भेज दिया गया। आपकी रचना के लिए धन्यवाद!';

  @override
  String get social_promotion_title => 'आधिकारिक प्रचार कार्यक्रम';

  @override
  String get social_promotion_hero_title => 'अपनी रचना अधिक लोगों तक पहुँचाएँ';

  @override
  String get social_promotion_hero_subtitle =>
      'हर रचना अधिक लोगों तक पहुँचने की हकदार है।';

  @override
  String get social_promotion_intro =>
      'Lianlian Shiguang में अनोखी कहानी बनाने के लिए धन्यवाद! मुफ़्त आधिकारिक प्रचार के लिए विवरण और एक मीडिया फ़ाइल भेजें। अंत में आपका रचनाकार नाम और ID अपने आप जुड़ जाएगा।';

  @override
  String get social_promotion_no_works =>
      'अभी कोई योग्य सार्वजनिक रचना नहीं है। पहले कोई पात्र या दुनिया प्रकाशित करें।';

  @override
  String get social_promotion_work => 'प्रचार हेतु रचना';

  @override
  String get social_promotion_world => 'दुनिया';

  @override
  String get social_promotion_published => 'प्रचार पूरा हुआ';

  @override
  String get social_promotion_pending => 'भेजा गया · समीक्षा की प्रतीक्षा';

  @override
  String get social_promotion_return_reason => 'वापसी का कारण: ';

  @override
  String get social_promotion_incomplete_previous =>
      'पिछला अनुरोध अधूरा है। मीडिया फिर चुनकर भेजें।';

  @override
  String get social_promotion_caption => 'प्रचार विवरण';

  @override
  String get social_promotion_caption_hint =>
      'खिलाड़ियों को अपने पात्र या दुनिया के बारे में बताएँ।';

  @override
  String get social_promotion_not_set => 'सेट नहीं है';

  @override
  String get social_promotion_creator_id => 'रचनाकार ID';

  @override
  String get social_promotion_appended =>
      'विवरण के अंत में अपने आप जुड़ जाएगा; दोबारा लिखने की ज़रूरत नहीं।';

  @override
  String get social_promotion_identity_required =>
      'पहले प्रोफ़ाइल में अपना उपनाम और खिलाड़ी ID सेट करें।';

  @override
  String get social_promotion_media => 'प्रचार मीडिया';

  @override
  String get social_promotion_video => 'वीडियो';

  @override
  String get social_promotion_image => 'चित्र';

  @override
  String get social_promotion_preview => 'मीडिया पूर्वावलोकन';

  @override
  String get social_promotion_preview_unavailable =>
      'यह डिवाइस पूर्वावलोकन नहीं दिखा सकता, लेकिन मूल फ़ाइल अपलोड कर सकते हैं।';

  @override
  String get social_promotion_preview_original => 'मूल फ़ाइल देखें';

  @override
  String get social_promotion_upload => 'एक चित्र या वीडियो अपलोड करें';

  @override
  String get social_promotion_replace => 'मीडिया बदलें';

  @override
  String get social_promotion_format_limits =>
      'JPG / PNG / WEBP: 10 MB · MP4 / MOV: 50 MB';

  @override
  String get social_promotion_media_use => 'आपके मीडिया का उपयोग कैसे होगा';

  @override
  String get social_promotion_images_use =>
      'चित्र: हम गेम का नाम Lianlian Shiguang, नए पात्र या दुनिया की घोषणा और आपका रचनाकार नाम जोड़ेंगे।';

  @override
  String get social_promotion_videos_use =>
      'वीडियो: मूल रचना बिना बदलाव के रखी जाएगी। मीडिया का इस्तेमाल आधिकारिक Instagram और Threads पर प्रचार के लिए होगा।';

  @override
  String get social_promotion_consent =>
      'मैं पुष्टि करता/करती हूँ कि मुझे मीडिया के उपयोग का अधिकार है और ऊपर बताए अनुसार आधिकारिक टीम को भेजे गए विवरण और मीडिया के सोशल मीडिया प्रचार में उपयोग की अनुमति देता/देती हूँ।';

  @override
  String get social_promotion_sending => 'भेजा जा रहा है… कृपया इस पेज पर रहें';

  @override
  String get social_promotion_submit => 'प्रचार अनुरोध भेजें';

  @override
  String get social_promotion_footer =>
      'मुफ़्त · वैकल्पिक · आधिकारिक समीक्षा के बाद प्रकाशित';

  @override
  String get social_promotion_studio_entry =>
      'मुफ़्त आधिकारिक प्रचार का अनुरोध करें';

  @override
  String social_promotion_load_failed(String error) {
    return 'रचनाएँ लोड नहीं हो सकीं: $error';
  }

  @override
  String social_promotion_status_failed(String error) {
    return 'अनुरोध की स्थिति लोड नहीं हो सकी: $error';
  }

  @override
  String social_promotion_select_failed(String error) {
    return 'मीडिया नहीं चुना जा सका: $error';
  }

  @override
  String social_promotion_submit_failed(String error) {
    return 'अनुरोध पूरा नहीं हो सका: $error';
  }

  @override
  String get social_promotion_file_type => 'चित्र / वीडियो';

  @override
  String get world_secret_required_field => 'यह फ़ील्ड भरना ज़रूरी है';

  @override
  String get world_secret_editor_explanation =>
      'गुप्त अध्याय का मुख्य पाठ लिखें। AI पहले उसे कहानी में वास्तव में हुई घटनाओं से मिलाता है। मुख्य पाठ की जाँच सफल न होने पर वैकल्पिक अनलॉक शर्त भी दे सकते हैं। दोनों के लिए कहानी में वास्तविक प्रमाण आवश्यक हैं।';

  @override
  String get world_secret_backup_condition => 'वैकल्पिक अनलॉक शर्त (वैकल्पिक)';

  @override
  String get world_secret_condition_hint =>
      'कहानी में शर्त सचमुच पूरी होने पर ही अनलॉक होगा; केवल अंक या कीवर्ड पर्याप्त नहीं हैं।';

  @override
  String get world_secret_locked_toast => 'कहानी अभी अनलॉक नहीं हुई है';

  @override
  String get world_secret_untitled => 'बिना शीर्षक का अध्याय';

  @override
  String world_secret_chapter_label(String number, String title) {
    return 'अध्याय $number · $title';
  }

  @override
  String world_secret_unlock_count(int unlocked, int total) {
    return 'अनलॉक किए गए $unlocked / $total';
  }

  @override
  String get call_realtime_status => 'लाइव कॉल जारी है';

  @override
  String call_realtime_speaking(String name) {
    return '$name बोल रहे हैं';
  }

  @override
  String call_realtime_unavailable(String name) {
    return '$name अभी कॉल नहीं उठा सकते।';
  }

  @override
  String get role_agreement_no_reschedule_target =>
      'बदलने के लिए कोई आगामी अपॉइंटमेंट नहीं है। पहले एक बनाएँ।';

  @override
  String get role_agreement_multiple_reschedule_targets =>
      'कई अपॉइंटमेंट मिले। सूची से वह चुनें जिसे बदलना है।';

  @override
  String get role_agreement_reschedule_time_unknown =>
      'नया समय अपने आप तय नहीं हो सका। अगले डायलॉग में तारीख और समय चुनें।';

  @override
  String get role_agreement_lookup_failed =>
      'अपॉइंटमेंट लोड नहीं हो सके। बाद में फिर कोशिश करें।';

  @override
  String get mail_reward_limited_frame => 'विशेष अवतार फ़्रेम';

  @override
  String get mail_reward_limited_sticker => 'विशेष स्टिकर';

  @override
  String get character_public_intro_description =>
      'सार्वजनिक चरित्र परिचय कार्ड पर दिखाई देगा। खिलाड़ियों के लिए परिचय लिखें।';

  @override
  String get character_public_intro_hint =>
      'चरित्र की पृष्ठभूमि, कहानी और खिलाड़ियों के लिए ज़रूरी जानकारी लिखें…';

  @override
  String get desktop_chat_select_room => 'एक चैट रूम चुनें!';

  @override
  String get world_new_story_failed =>
      'नई कहानी शुरू नहीं हो सकी। फिर कोशिश करें।';

  @override
  String creator_support_case_load_error(String error) {
    return 'क्रिएटर सहायता अनुरोध लोड नहीं हो सके: $error';
  }

  @override
  String get legal_web_document_hint =>
      'पूरा पढ़ने के लिए आधिकारिक दस्तावेज़ नए ब्राउज़र टैब में खोलें।';

  @override
  String get legal_web_open_document => 'आधिकारिक दस्तावेज़ खोलें';

  @override
  String get sharedWorkUnavailable =>
      'यह रचना नहीं खुल पा रही है। हो सकता है इसे अप्रकाशित किया गया हो या नेटवर्क में समस्या हो।';

  @override
  String get sharedWorkCopyLink => 'लिंक कॉपी करें';

  @override
  String get sharedWorkCopied => 'रचना का लिंक कॉपी हो गया';

  @override
  String get sharedWorkCopyFailed => 'लिंक कॉपी नहीं हो सका';

  @override
  String get sharedWorkSignIn => 'अपनी कहानी शुरू करने के लिए साइन इन करें!';

  @override
  String get sharedWorkEnterWorld => 'दुनिया में प्रवेश करें';

  @override
  String get statusMasterLabelText => 'स्टेटस बार चालू करें';

  @override
  String get statusMasterDescriptionText =>
      'इसमें रचनाकार का कस्टम स्टेटस बार भी शामिल है। इसे छिपाने पर भी कहानी जारी रहती है।';

  @override
  String get worldModeSyncFailed =>
      'मोड इस डिवाइस पर सेव है, लेकिन डिवाइसों के बीच सिंक नहीं हो सका। दोबारा कनेक्ट करके फिर चुनें।';

  @override
  String get worldReplyUnconfirmed => 'इस जवाब की अभी पुष्टि नहीं हुई है।';

  @override
  String get worldReplyRetrySame =>
      'नए जवाब की अभी पुष्टि नहीं हुई है। फूल दो बार न कटें, इसके लिए उसी अनुरोध को फिर आज़माएँ।';

  @override
  String get worldRoomMismatch =>
      'रूम का डेटा मेल नहीं खाता। दूसरी कहानी दिखने से रोकने के लिए लोडिंग बंद कर दी गई है। बाद में फिर कोशिश करें।';

  @override
  String get worldResetWait =>
      'मेमोरी रीसेट करने से पहले मौजूदा जवाब पूरा होने दें।';

  @override
  String get worldResetFailed =>
      'मेमोरी रीसेट नहीं हो सकी। बाद में फिर कोशिश करें।';

  @override
  String get worldStatusSaveFailed =>
      'स्टेटस बार की सेटिंग सेव नहीं हो सकी। बाद में फिर कोशिश करें।';

  @override
  String get worldProfileSynced =>
      'आपकी दुनिया की प्रोफ़ाइल सिंक हो गई है और अगली AI बातचीत में इस्तेमाल होगी।';

  @override
  String get sharedWorkStoryBegins => 'आपकी कहानी यहाँ से शुरू होती है।';

  @override
  String get sharedWorkOpenApp => 'लियानलिआन शिगुआंग ऐप खोलें';

  @override
  String get sharedWorkAndroidHint =>
      'इंस्टॉल किए गए ऐप में रचना खोलें या Google Play से ऐप इंस्टॉल करें।';

  @override
  String get sharedWorkGooglePlay => 'Google Play खोलें';

  @override
  String get sharedWorkDownloadApp => 'लियानलिआन शिगुआंग ऐप डाउनलोड करें';

  @override
  String get sharedWorkReadFailed =>
      'अभी रचना लोड नहीं हो सकी। बाद में फिर कोशिश करें।';

  @override
  String get memoryRoomNotCreated =>
      'चैट रूम अभी बनाया नहीं गया है, इसलिए यादें लोड नहीं की जा सकतीं।';

  @override
  String get memoryRoomOwnerMismatch =>
      'चैट रूम मौजूदा खिलाड़ी या पात्र से मेल नहीं खाता, इसलिए यादें लोड नहीं की जा सकतीं।';

  @override
  String get memoryProfileSyncing =>
      'आपकी Shiguang प्रोफ़ाइल सिंक हो रही है। चैट रूम में वापस जाकर यह पेज फिर खोलें।';

  @override
  String get memoryProfileNotBound =>
      'इस चैट रूम से कोई Shiguang प्रोफ़ाइल जुड़ी नहीं है। यादों के दायरे की पुष्टि नहीं की जा सकती।';

  @override
  String get memoryProfileUnverified =>
      'मौजूदा Shiguang प्रोफ़ाइल की पुष्टि नहीं हो सकी। चैट रूम में वापस जाकर उसे फिर चुनें।';

  @override
  String worldFeaturePreviewNotice(String feature) {
    return '$feature अभी बैकएंड से जुड़ा नहीं है। यह चैट इंटरफ़ेस का पूर्वावलोकन है।';
  }

  @override
  String get worldSceneSendDraftFirst =>
      'दृश्य शुरू करने से पहले अपना लिखा जा रहा संदेश भेजें।';

  @override
  String worldDialogueSegmentsDeleted(int count) {
    return 'संवाद के $count हिस्से हटा दिए गए।';
  }

  @override
  String worldScreenshotContinued(String name) {
    return '$name (जारी)';
  }

  @override
  String get worldScreenshotNoDialogue =>
      'निर्यात करने के लिए कोई संवाद नहीं है।';

  @override
  String get worldScreenshotTooLong =>
      'चुना गया संवाद बहुत लंबा है। कम हिस्से चुनकर फिर स्क्रीनशॉट लें।';

  @override
  String get worldScreenshotEncodeFailed =>
      'लंबे स्क्रीनशॉट को एन्कोड नहीं किया जा सका।';

  @override
  String worldScreenshotShareFailed(String error) {
    return 'स्क्रीनशॉट शेयर नहीं किया जा सका: $error';
  }

  @override
  String get creator_unique_players_v1 => 'अद्वितीय खिलाड़ी';

  @override
  String get creator_unique_players_scope_v1 =>
      'ट्रैकिंग शुरू होने के बाद सफल चैट वाले अलग-अलग खातों की गिनती, निर्माता और पुराने डेटा को छोड़कर।';

  @override
  String get creator_scene_background_label => 'कहानी की पृष्ठभूमि (वैकल्पिक)';

  @override
  String get creator_scene_background_hint =>
      'इस दृश्य की समयरेखा, पिछली घटनाएँ, रिश्ते और आगे के संकेत लिखें।';

  @override
  String get creator_scene_background_note =>
      'निर्माता संपादित करते हैं और AI उपयोग करता है। खिलाड़ियों को सीधे नहीं दिखाया जाता। कहानी में विवरण सामने आ सकते हैं; वास्तविक निजी या गोपनीय जानकारी न डालें।';

  @override
  String get creator_scene_background_retry =>
      'पृष्ठभूमि लोड नहीं हुई। फिर प्रयास करें।';

  @override
  String get creator_scene_background_too_long => 'अधिकतम 6,000 अक्षर।';

  @override
  String get shiguang_guide_title => 'Shiguang मार्गदर्शिका';

  @override
  String get shiguang_guide_view => 'मार्गदर्शिका देखें';

  @override
  String get shiguang_guide_skip => 'छोड़ें';

  @override
  String get shiguang_guide_back => 'पीछे';

  @override
  String get shiguang_guide_next => 'अगला';

  @override
  String get shiguang_guide_done => 'पूरा';

  @override
  String get shiguang_guide_library_intro =>
      'प्रगति मिटाए बिना किसी सुविधा की मार्गदर्शिका फिर देखने के लिए उसे चुनें।';

  @override
  String shiguang_guide_step_count(int count) {
    return '$count चरण';
  }

  @override
  String get shiguang_guide_notice_title => 'Shiguang मार्गदर्शिका आ गई है!';

  @override
  String get shiguang_guide_notice_body =>
      'सेटिंग में किसी भी समय हर सुविधा की मार्गदर्शिका देखें।';

  @override
  String get shiguang_guide_notice_dismiss => 'समझ गया';

  @override
  String get shiguang_guide_notice_open => 'मार्गदर्शिका खोलें';

  @override
  String get shiguang_guide_topic_home => 'होम और खोज';

  @override
  String get shiguang_guide_topic_chat => 'किरदार चैट';

  @override
  String get shiguang_guide_topic_chatSettings => 'चैट सेटिंग और यादें';

  @override
  String get shiguang_guide_topic_world => 'खुली दुनिया';

  @override
  String get shiguang_guide_topic_agreement => 'Shiguang वादे';

  @override
  String get shiguang_guide_topic_affection => 'लगाव';

  @override
  String get shiguang_guide_topic_moments => 'पलों की दीवार';

  @override
  String get shiguang_guide_topic_event => 'इवेंट';

  @override
  String get shiguang_guide_topic_shop => 'इवेंट दुकान';

  @override
  String get shiguang_guide_topic_character => 'किरदार निर्माण';

  @override
  String get shiguang_guide_topic_worldCreate => 'दुनिया निर्माण';

  @override
  String get shiguang_guide_topic_profile => 'प्रोफ़ाइल और संग्रह';

  @override
  String get shiguang_guide_step_1_title => 'पसंदीदा किरदार खोजें';

  @override
  String get shiguang_guide_step_1_body =>
      'सुझावों और मुलाक़ातों में किरदार खोजें,कृतियाँ ढूँढें या सहेजें। खुली दुनिया की अपनी पृष्ठभूमि और कई किरदार होते हैं।';

  @override
  String get shiguang_guide_step_2_title => 'रोज़ के फूल और सूचनाएँ';

  @override
  String get shiguang_guide_step_2_body =>
      'दैनिक कार्य, लॉगिन पुरस्कार और डाकपेटी देखें। इवेंट और घोषणाओं में सीमित समय की खबरें हो सकती हैं।';

  @override
  String get shiguang_guide_step_3_title => 'चैट मोड बदलें';

  @override
  String get shiguang_guide_step_3_body =>
      'मौजूदा मोड के पास तीर दबाकर बातचीत, कहानी, इमर्सिव और अनुनाद चुनें। फूलों की लागत मेनू में देखें।';

  @override
  String get shiguang_guide_step_4_title => 'फिर बनाएँ या आगे बढ़ें';

  @override
  String get shiguang_guide_step_4_body =>
      'फिर बनाएँ पिछला AI उत्तर दोबारा लिखता है; आगे बढ़ें कहानी जारी रखता है। पहले लागत और मुफ़्त उपयोग की संख्या देखें।';

  @override
  String get shiguang_guide_step_5_title => 'संदेश प्रबंधित करें';

  @override
  String get shiguang_guide_step_5_body =>
      'संदेश को देर तक दबाएँ या वेब मेनू खोलकर संपादन, हटाना या साझा करना चुनें। हटाने से कहानी प्रभावित हो सकती है।';

  @override
  String get shiguang_guide_step_6_title => 'और चैट टूल';

  @override
  String get shiguang_guide_step_6_body =>
      'ऊपरी मेनू और इनपुट टूलबॉक्स में इतिहास, यादें, खिलाड़ी का परिचय और स्थिति हैं। सेटिंग से मार्गदर्शिका फिर देखें।';

  @override
  String get shiguang_guide_step_7_title => 'आपका परिचय';

  @override
  String get shiguang_guide_step_7_body =>
      'चैट टूल से नाम, पहचान और विवरण वाला परिचय चुनें। हर चैट कक्ष में अलग सेटिंग हो सकती है।';

  @override
  String get shiguang_guide_step_8_title => 'स्थिति और यादें';

  @override
  String get shiguang_guide_step_8_body =>
      'ज़रूरत के अनुसार खिलाड़ी की स्थिति के फ़ील्ड चालू करें। रचनाकार के फ़ील्ड कृति पर निर्भर हैं। यादें और सारांश कहानी जोड़ते हैं, पर AI से गलती हो सकती है।';

  @override
  String get shiguang_guide_step_9_title => 'दुनिया के चार मोड';

  @override
  String get shiguang_guide_step_9_body =>
      'ऊपर के तीर से कहानी, तल्लीनता, अनुनाद या बातचीत चुनें। लागत मेनू में देखें।';

  @override
  String get shiguang_guide_step_10_title => 'किरदारों से बातचीत';

  @override
  String get shiguang_guide_step_10_body =>
      'दुनिया के नियमों के अनुसार मुख्य किरदारों और NPC से बातचीत करें। किससे बात कर रहे हैं और कहाँ जा रहे हैं, साफ़ लिखें।';

  @override
  String get shiguang_guide_step_11_title => 'कहानी का समय और स्थिति';

  @override
  String get shiguang_guide_step_11_body =>
      '“अगली सुबह” जैसे स्पष्ट समय का उपयोग करें। रचनाकार स्थिति तय कर सकता है; विसंगति को संदर्भ सहित रिपोर्ट करें।';

  @override
  String get shiguang_guide_step_12_title => 'दुनिया की यादें और चैट';

  @override
  String get shiguang_guide_step_12_body =>
      'ऊपरी मेनू में सारांश, रिश्ते, यादें और इतिहास हैं। फिर बनाएँ और आगे बढ़ें इनपुट के पास हैं।';

  @override
  String get shiguang_guide_step_13_title => 'Shiguang वादे';

  @override
  String get shiguang_guide_step_13_body =>
      'समर्थित किरदारों और मोड में कॉल या रोज़मर्रा के अनुरोध तय करें। स्क्रीन पर समय और विवरण की पुष्टि करें।';

  @override
  String get shiguang_guide_step_14_title => 'कॉल और सूचनाएँ';

  @override
  String get shiguang_guide_step_14_body =>
      'कॉल और सूचना की अनुमतियाँ जाँचें। उपलब्धता डिवाइस, सिस्टम और किरदार पर निर्भर है। छूटी कॉल का इतिहास देखें।';

  @override
  String get shiguang_guide_step_15_title => 'लगाव और विशेष पुरस्कार';

  @override
  String get shiguang_guide_step_15_body =>
      'चैट के ऊपर लगाव देखें। बातचीत और कृति की सेटिंग से विशेष चित्र खुल सकते हैं, जिन्हें किरदार मेनू में देखें।';

  @override
  String get shiguang_guide_step_16_title => 'पलों की दीवार';

  @override
  String get shiguang_guide_step_16_body =>
      'सार्वजनिक बातचीत और किरदार पोस्ट खोजें, सहेजें और उपलब्ध विकल्पों से प्रतिक्रिया दें।';

  @override
  String get shiguang_guide_step_17_title => 'साझा करने से पहले जाँचें';

  @override
  String get shiguang_guide_step_17_body =>
      'पोस्ट करने से पहले चुने संदेश और उनकी दृश्यता जाँचें। निजी जानकारी या निजी संदेश साझा न करें।';

  @override
  String get shiguang_guide_step_18_title => 'इवेंट की अवधि';

  @override
  String get shiguang_guide_step_18_body =>
      'अवधि और नियम देखें। कार्य और वस्तु बदलने की अंतिम तिथि अलग हो सकती है; इवेंट घोषणा का पालन करें।';

  @override
  String get shiguang_guide_step_19_title => 'चेक-इन और कार्य';

  @override
  String get shiguang_guide_step_19_body =>
      'चेक-इन या कार्य उपलब्ध हों तो शर्तें पूरी करके पुरस्कार लें। रीसेट और मान्य उपयोग इवेंट नियमों के अनुसार हैं।';

  @override
  String get shiguang_guide_step_20_title => 'इवेंट मुद्रा और दुकान';

  @override
  String get shiguang_guide_step_20_body =>
      'इवेंट मुद्रा सामान्य फूलों से अलग हो सकती है। दुकान उपलब्ध हो तो कीमत और बदलने की सीमा देखें।';

  @override
  String get shiguang_guide_step_21_title => 'विशेष वस्तुएँ प्राप्त करें';

  @override
  String get shiguang_guide_step_21_body =>
      'पुष्टि से पहले शेष राशि, कीमत, सीमा और अंतिम तिथि देखें। उपयोग वस्तु के प्रकार पर निर्भर है।';

  @override
  String get shiguang_guide_step_22_title => 'किरदार बनाएँ';

  @override
  String get shiguang_guide_step_22_body =>
      'परिचय, व्यक्तित्व, पृष्ठभूमि, कहानी की शुरुआत और पहली पंक्ति तय करें। स्पष्ट विवरण से निरंतरता बनी रहती है।';

  @override
  String get shiguang_guide_step_23_title => 'उत्तर का प्रारूप बदलें';

  @override
  String get shiguang_guide_step_23_body =>
      'स्थायी स्थिति फ़ील्ड और दिखाने की शर्तें तय करें। कई किरदारों के विचार प्रति किरदार एक पंक्ति या अपने प्रारूप में लिखे जा सकते हैं।';

  @override
  String get shiguang_guide_step_24_title => 'प्रकाशित करने से पहले जाँचें';

  @override
  String get shiguang_guide_step_24_body =>
      'टेस्ट चैट से शैली और सेटिंग जाँचें, फिर सहेजें या प्रकाशित करें। केवल मौलिक कृतियाँ और अधिकृत सामग्री प्रकाशित करें।';

  @override
  String get shiguang_guide_step_25_title => 'दुनिया के नियम तय करें';

  @override
  String get shiguang_guide_step_25_body =>
      'काल, नियम और कहानी की पृष्ठभूमि बताएँ। सार्वजनिक परिचय और पूरे विश्व की सेटिंग के उद्देश्य अलग हैं।';

  @override
  String get shiguang_guide_step_26_title => 'किरदार और NPC';

  @override
  String get shiguang_guide_step_26_body =>
      'किरदार टैब में मुख्य किरदार और NPC बनाएँ। भ्रम से बचने के लिए नाम, व्यक्तित्व और संबंध स्पष्ट करें।';

  @override
  String get shiguang_guide_step_27_title => 'कहानी, रहस्य और स्थिति';

  @override
  String get shiguang_guide_step_27_body =>
      'शुरुआत, पहली पंक्ति, स्थिति और गुप्त अध्याय तय करें। शर्त वाले रहस्य सार्वजनिक परिचय में न डालें। प्रकाशित करने से पहले सामग्री और दृश्यता जाँचें।';

  @override
  String get shiguang_guide_step_28_title => 'सजावट और संग्रह';

  @override
  String get shiguang_guide_step_28_body =>
      'प्रोफ़ाइल और सेटिंग से परिचय, थीम और मिली सजावट प्रबंधित करें। चैट पृष्ठभूमि और संग्रह के अलग विकल्प हैं।';

  @override
  String get shiguang_guide_step_29_title => 'मार्गदर्शिका फिर देखें';

  @override
  String get shiguang_guide_step_29_body =>
      'सेटिंग → Shiguang मार्गदर्शिका से प्रगति मिटाए बिना कोई भी गाइड फिर देख सकते हैं।';

  @override
  String get shiguang_guide_choose_chat =>
      'गाइड जारी रखने के लिए कोई पात्र चुनें और उसकी चैट खोलें।';

  @override
  String get shiguang_guide_choose_world =>
      'गाइड जारी रखने के लिए कोई दुनिया चुनें और उसकी कहानी में प्रवेश करें।';

  @override
  String get shiguang_guide_choose_event =>
      'होम पेज से उपलब्ध इवेंट खोलें। अगर कोई इवेंट नहीं है, तो उसके शुरू होने पर फिर कोशिश करें।';
}
