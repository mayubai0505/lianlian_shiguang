// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get settingsTitle => 'Settings';

  @override
  String get changeTheme => 'Change Theme';

  @override
  String get feedback => 'Feedback';

  @override
  String get changeLanguage => 'Change Language';

  @override
  String get allFriendsTitle => 'All Friends';

  @override
  String get noFriendsMessage => 'You don\'t have any friends yet.';

  @override
  String get unknownCharacter => 'Unknown Character';

  @override
  String errorLoadingFriends(String error) {
    return 'Error loading friends list: $error';
  }

  @override
  String get tagGentle => 'Gentle';

  @override
  String get tagCheerful => 'Cheerful';

  @override
  String get tagLively => 'Lively';

  @override
  String get tagMischievous => 'Mischievous';

  @override
  String get tagRichYoungLady => 'Heiress';

  @override
  String get tagRichYoungMaster => 'Young Master';

  @override
  String get tagWealthyFamily => 'Wealthy Family';

  @override
  String get tagScheming => 'Scheming';

  @override
  String get tagPossessive => 'Possessive';

  @override
  String get tagParanoid => 'Paranoid';

  @override
  String get tagPersistent => 'Persistent';

  @override
  String get tagUncle => 'Uncle';

  @override
  String get tagAuntie => 'Auntie';

  @override
  String get tagSeniorSister => 'Senior (female)';

  @override
  String get tagJuniorBrother => 'Junior (male)';

  @override
  String get tagHandsome => 'Handsome';

  @override
  String get tagStunning => 'Stunning';

  @override
  String get tagContrast => 'Contrast';

  @override
  String get tagFlirty => 'Flirty';

  @override
  String get tagAgeGap => 'Age Gap';

  @override
  String get userNotFoundError => 'User not found';

  @override
  String get imageDataMismatchError =>
      'Image data mismatch, please reselect images.';

  @override
  String get createCharacterTitle => 'Create Character';

  @override
  String get charAlbumTitle => 'Character Album (First is main avatar)';

  @override
  String get charNameLabel => 'Character Name:';

  @override
  String get charDescSection => 'Description';

  @override
  String get charAgeLabel => 'Age';

  @override
  String get charJobLabel => 'Occupation:';

  @override
  String get charBirthdayLabel => 'Birthday (MMDD)';

  @override
  String get charGenderLabel => 'Gender ';

  @override
  String get genderNotSelected => 'Not Selected';

  @override
  String get genderMale => 'Male';

  @override
  String get genderFemale => 'Female';

  @override
  String get genderOther => 'Other';

  @override
  String get charHeightLabel => 'Height (cm)';

  @override
  String get charAppearanceLabel => 'Appearance';

  @override
  String get charPersonalityTagsSection => 'Personality Tags';

  @override
  String get charOtherPersonalityTagsHint => 'Other personality tags...';

  @override
  String get otherSectionTitle => 'Other';

  @override
  String get charLikesLabel =>
      'Likes (e.g., strawberry cake, cats, rainy days)';

  @override
  String get charDislikesLabel => 'Dislikes (e.g., bitter melon, noisy places)';

  @override
  String get charSecretsLabel =>
      'Little secrets (e.g., actually has no sense of direction)';

  @override
  String get charMannerismsSection => 'Mannerisms';

  @override
  String get charToneLabel => 'Tone & Style (e.g., cold to strangers)';

  @override
  String get charDialogueExampleLabel =>
      'Dialogue Example (Player: You\'re so kind! Character: ...Oh.)';

  @override
  String get charBackgroundSection => 'Background:';

  @override
  String get charBackgroundHint =>
      'Enter character\'s background story (max 2500 chars)';

  @override
  String get charStoryStartSection => 'Story Opening:';

  @override
  String get charStoryStartHint =>
      'Enter character\'s story opening (max 2500 chars)';

  @override
  String get charStorySummaryLabel =>
      'Story Summary (max 50 chars, shown on encounter card)';

  @override
  String get charExtraInfoSection => 'Additional Info:';

  @override
  String get charExtraInfoHint => 'Enter additional info...';

  @override
  String get charPublicToggleLabel => 'Make public for other players?';

  @override
  String get yes => 'Yes';

  @override
  String get no => 'No';

  @override
  String get createButton => 'Create';

  @override
  String get saveButton => 'Save';

  @override
  String get cancelButton => 'Cancel';

  @override
  String get exitCreationTitle => 'Exit Character Creation';

  @override
  String get saveDraftPrompt => 'Save as draft?';

  @override
  String get draftNeeded => 'Yes, save';

  @override
  String get draftNotNeeded => 'No, discard';

  @override
  String get editExtraInfoTitle => 'Edit Additional Info';

  @override
  String get nameAndAvatarError =>
      'Please enter a name and upload at least one avatar!';

  @override
  String get savingStatus => 'Saving...';

  @override
  String get uploadingImagesStatus => 'Uploading images...';

  @override
  String get maxImagesError => 'You can upload a maximum of 10 images.';

  @override
  String get uploadingImagesStatusShort => 'Processing images...';

  @override
  String get savingCharacterData => 'Saving character data...';

  @override
  String characterCreatedSuccess(String charName) {
    return 'Character \"$charName\" created!';
  }

  @override
  String get uploadImageTimeoutError =>
      'Character creation failed: image upload timed out, please check your internet connection.';

  @override
  String createCharacterGenericError(String error) {
    return 'Character creation failed: $error';
  }

  @override
  String get settingsSectionAppearance => 'Appearance & Content';

  @override
  String get settingsSectionAccount => 'Account & Content Management';

  @override
  String get settingsSectionAbout => 'About Us';

  @override
  String get accountManagement => 'Account Management';

  @override
  String get userId => 'ID:';

  @override
  String get authMethodGoogle => 'Google';

  @override
  String get authMethodUnknown => 'Unknown';

  @override
  String get userIdCopied => 'User ID copied to clipboard';

  @override
  String get characterManagement => 'Character Management';

  @override
  String get viewBlockedCharacters => 'View blocked characters';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String get termsOfService => 'Terms of Service';

  @override
  String get logoutButton => 'Log Out';

  @override
  String get logoutDialogTitle => 'Are you sure you want to log out? (´;ω;`)';

  @override
  String get logoutDialogActionCancel => 'Oops, cancel';

  @override
  String get logoutDialogActionConfirm => 'Confirm';

  @override
  String get logoutSuccessSnackbar =>
      'Okay! I\'ll be waiting for your return (´∀` )';

  @override
  String get deleteAccountButton => 'Delete Account';

  @override
  String get deleteAccountDialogTitle =>
      'Are you sure you want to delete this account? இдஇ';

  @override
  String get deleteAccountDialogContent =>
      'This action cannot be undone. All data will be permanently deleted!';

  @override
  String get deleteAccountDialogActionCancel => 'No, I don\'t want to delete';

  @override
  String get deleteAccountDialogActionConfirm => 'Confirm';

  @override
  String get deleteAccountSuccessSnackbar => 'Account successfully deleted.';

  @override
  String get appDisclaimer =>
      'The characters and scenes in the game are purely fictional. Please do not project them into reality!';

  @override
  String appVersion(String version) {
    return 'App Version: $version';
  }

  @override
  String get dialogTitleHint => 'Hint';

  @override
  String get completeProfilePrompt =>
      'Please edit your profile to complete your information!';

  @override
  String get goToEdit => 'Go to Edit';

  @override
  String get later => 'Later';

  @override
  String chattingWith(String friendName) {
    return 'Chat with $friendName';
  }

  @override
  String chatContentWith(String friendName) {
    return 'Chat content with $friendName';
  }

  @override
  String get chatInputHint => 'Type a message...';

  @override
  String get characterNotFoundError => 'Character not found';

  @override
  String errorLoadingCharacterDetails(String errorDetails) {
    return 'Failed to load character details: $errorDetails';
  }

  @override
  String get charInitialRelationshipLabel => 'Initial Relationship';

  @override
  String get relationship_childhood_friend => 'Childhood Friends';

  @override
  String get relationship_senior_junior => 'Senior/Junior';

  @override
  String get relationship_bickering_couple => 'Bickering Couple';

  @override
  String get relationship_colleagues => 'Colleagues';

  @override
  String get relationship_other => 'Other (Please enter manually)';

  @override
  String get chatModeDaily => 'Daily Mode';

  @override
  String get chatModeStory => 'Story Mode';

  @override
  String get chatModeImmersive => 'Immersive Mode';

  @override
  String get chatModeGemini => 'Life Companion';

  @override
  String get announcement_new => 'New Announcement';

  @override
  String get mail_notification =>
      'A new Time Letter has arrived! Go check the Parchment Scroll now!';

  @override
  String get customer_service_reply => 'Customer Service Reply';

  @override
  String get system_announcement => 'System Announcement';

  @override
  String get empty_announcement => 'No announcements at the moment.';

  @override
  String get untitled => 'Untitled';

  @override
  String get no_content => 'No Content';

  @override
  String get privacy_policy_title => 'Lianlian Shiguang Privacy Policy';

  @override
  String get privacy_policy_date => 'Last Updated: April 10, 2026';

  @override
  String get privacy_policy_body =>
      '\"Lianlian Shiguang\" Privacy Policy\nLast Updated: April 10, 2026\n\nWelcome to \"Lianlian Shiguang\" (hereinafter referred to as \"the Service\"). We value your privacy. This policy explains how we collect, use, and protect your personal information.\n\n1. Account Information:\nThird-party Login: When you log in via Google, Facebook, or Apple, we collect your Firebase UID, email, and public nickname.\nEmail Registration: When you choose to register by email, we collect your email address. Your login password is managed and stored using Firebase encryption; the development team cannot access your original password. We commit to adopting industry-standard security measures to safeguard your personal data.\n\nInteraction Data: To enable AI characters to have continuous memory, we collect and store your conversation records with the AI and the content you write for characters within the game.\n\nDevice Information: Including device model, operating system version, and unique device identifier (UDID) for system optimization.\n\n2. Use of Information\nEnhancing AI Experience: Utilizing conversation records to optimize AI response quality and personality consistency.\nService Operations: Used for processing point recharges, consumption records, and user identity verification.\nSecurity Protection: Monitoring malicious behavior to protect the server from attacks.\n\n3. Third-party Technical Cooperation\nThe Service is supported by the following major international technologies:\nGoogle Cloud / Firebase: Data storage and identity verification.\nOpenRouter / xAI / Meta: Providing AI model computational logic.\nNote: We do not sell your original conversation records to any advertisers.\n\n4. Data Storage and Deletion\nYour data will be securely stored on cloud servers.\nYou may contact us at any time to request the permanent deletion of your account and all associated conversation data.';

  @override
  String get terms_title => 'Terms of Service';

  @override
  String get terms_date => 'Last Updated: April 10, 2026';

  @override
  String get terms_body =>
      '\"Lianlian Shiguang\" Terms of Service\nLast Updated: April 10, 2026\n\nPlease read the following terms carefully before using \"Lianlian Shiguang\" (hereinafter referred to as \"the Service\"). Starting to use the Service means you agree to the following:\n\n1. Nature of Service and Disclaimer\nNon-human Interaction: All character responses in the Service are generated by Artificial Intelligence (Generative AI). Character statements do not represent the creator\'s position.\nNarrative Risk: AI may generate fictional, inaccurate, or uncomfortable content. Users should have the ability to distinguish between fiction and reality.\n\n2. Virtual Credits and Payment Models\nNature of Credits: Credits within the Service are virtual goods. Once consumed (e.g., entering a story, immersive mode, sending gifts, voice calls), they cannot be refunded.\nCost Differences: Credit consumption standards for different modes (e.g., Daily, Story, Immersive, Calls) are set based on AI computational costs. The Service reserves the right to adjust these costs.\n\n3. User Conduct Code\nProhibitions: It is prohibited to use AI to generate extreme violence, criminal guidance, or content that violates the law.\nSystem Interference: It is strictly forbidden to illegally obtain data from the Service through any automated tools or reverse engineering.\n\n4. Intellectual Property and Content Ownership\nOriginal Content: Intellectual property rights for character names (such as Cheng An and others created by the official), background settings, plot scripts, dialogue texts, game logic, and exclusive brand names belong to the \"Lianlian Shiguang Development Team.\"\nThird-party Licensed Resources: Icons, fonts, and emojis used in the Service interface belong to their original licensors (such as Google Material Design, Apple Inc., etc.), used legally under their open-source or licensing agreements.\nAI-Generated Content: Some artistic images in the Service are generated using AI tools (such as Niji.journey). The development team guarantees it has obtained commercial use licenses for these tools. Usage and operating rights for related images belong to the team.\nProhibited Acts: Without formal authorization, it is strictly forbidden to use any of the above content for commercial profit, secondary distribution, or malicious model training.\n\n5. Service Termination\nIf a player violates the above regulations, the Service has the right to suspend or permanently disable the account without prior notice.';

  @override
  String get login_required => 'Please login first';

  @override
  String get cloud_character_mgmt => 'Cloud Character Management';

  @override
  String get connection_error => 'Connection Error';

  @override
  String get no_characters_met => 'You haven\'t met any characters yet!';

  @override
  String get status_paused => 'Status: Connection Paused';

  @override
  String get status_in_progress => 'Status: Bonding';

  @override
  String get unblock => 'Unblock';

  @override
  String get block => 'Block';

  @override
  String get confirm_block_title => 'Confirm Block?';

  @override
  String block_warning_msg(String charName) {
    return 'After blocking, you will temporarily not receive messages from $charName.';
  }

  @override
  String get think_again => 'Think Again';

  @override
  String get confirm_block_btn => 'Confirm Block';

  @override
  String get no_char_info => 'No detailed info for this character yet...';

  @override
  String get private_mailbox => 'Private Mailbox';

  @override
  String get user_info_not_found => 'User info not found';

  @override
  String get load_failed => 'Load failed, please try again later';

  @override
  String get empty_mailbox => 'Mailbox is currently empty~';

  @override
  String get system_notification => 'System Notification';

  @override
  String get interaction_records => 'Interaction History';

  @override
  String get liked_content => 'Liked Content';

  @override
  String get my_favorites => 'My Favorites';

  @override
  String get login_to_view_records => 'Please login to view history';

  @override
  String get no_likes_yet => 'You haven\'t liked any posts yet!';

  @override
  String get empty_favorites =>
      'Your favorites folder is empty, explore the Lobby!';

  @override
  String get theme_sakura_pink => 'Sakura Pink';

  @override
  String get theme_ocean_blue => 'Ocean Blue';

  @override
  String get theme_sunset_orange => 'Sunset Orange';

  @override
  String get theme_mint_forest => 'Mint Forest';

  @override
  String get theme_midnight => 'Midnight Mode';

  @override
  String get change_atmosphere => 'Change Atmosphere';

  @override
  String get custom_color => 'Custom Color';

  @override
  String get custom_color_desc => 'Mix your exclusive atmosphere color';

  @override
  String get cancel => 'Cancel';

  @override
  String get confirm => 'Confirm';

  @override
  String get confirm_delete_title => 'Confirm Deletion';

  @override
  String get confirm_delete_memory_msg =>
      'Are you sure you want him to forget this? This action cannot be undone.';

  @override
  String get delete_btn => 'Delete';

  @override
  String get memory_erased_msg => 'This memory has been erased.';

  @override
  String get delete_failed_msg => 'Deletion failed';

  @override
  String get edit_memory_title => 'Edit Memory';

  @override
  String get modify_memory_hint => 'Modify this memory...';

  @override
  String get memory_re_recorded_msg => 'Memory re-recorded';

  @override
  String get update_failed_msg => 'Update failed';

  @override
  String get update_favorite_failed_msg => 'Failed to update favorite status';

  @override
  String char_notebook_title(String charName) {
    return '$charName\'s Notebook';
  }

  @override
  String get error_loading_memory => 'Error loading memory';

  @override
  String get empty_notebook_msg =>
      'The notebook is empty...\nGo chat so he can write down every little thing about you!';

  @override
  String get date_format_text => 'MMM d, yyyy';

  @override
  String get remove_special_focus => 'Remove Special Focus';

  @override
  String get mark_special_focus => 'Mark as Special Focus';

  @override
  String get edit_btn => 'Edit';

  @override
  String get load_gallery_failed => 'Failed to load gallery';

  @override
  String get traditional_chinese => 'Traditional Chinese';

  @override
  String get all => 'All';

  @override
  String get official_recommendation => 'Official Recommendation';

  @override
  String get my_exclusive => 'My Exclusive';

  @override
  String encounter_count(int count) {
    return '$count Encounters';
  }

  @override
  String get official => 'Official';

  @override
  String get private => 'Private';

  @override
  String get first_encounter => 'First Encounter';

  @override
  String char_exclusive_memory(String charName) {
    return '$charName\'s Exclusive Memory';
  }

  @override
  String affection_required_to_unlock(int affectionLevel) {
    return 'Affection must reach $affectionLevel to unlock this memory!';
  }

  @override
  String get affection => 'Affection';

  @override
  String get unlock => 'Unlock';

  @override
  String get change_chat_bg => 'Change Chat Background';

  @override
  String confirm_change_chat_bg(String cgDesc, String charName) {
    return 'Set \"$cgDesc\" as the chat background with $charName?';
  }

  @override
  String bg_changed_to(String cgDesc) {
    return 'Background changed to \"$cgDesc\"';
  }

  @override
  String get confirm_change => 'Confirm';

  @override
  String get empty_treasure_box =>
      'The treasure box is empty...\nGo chat to find hidden easter eggs!';

  @override
  String get unknown_story => 'Unknown Story';

  @override
  String get open_this_memory => 'Open this memory';

  @override
  String get open_exclusive_story => 'Open exclusive story';

  @override
  String confirm_use_egg(String eggTitle) {
    return 'Experience \"$eggTitle\" now?\n\n(This item is consumable and will automatically enter the story upon use)';
  }

  @override
  String get wait_a_bit => 'Wait a bit';

  @override
  String guiding_into_story(String eggTitle) {
    return 'Guiding into story...';
  }

  @override
  String get use_now => 'Use Now';

  @override
  String playback_failed_status(String statusCode) {
    return 'Playback failed, status code: $statusCode';
  }

  @override
  String get playback_error => 'Playback error occurred';

  @override
  String get unknown_contact => 'Unknown Contact';

  @override
  String call_memory_with(String charName) {
    return 'Call Memory with $charName';
  }

  @override
  String unlock_affection_requirement(int affection) {
    return 'Unlocks at affection $affection';
  }

  @override
  String get no_call_record =>
      'There seems to be no conversation record for this call...';

  @override
  String get me => 'Me';

  @override
  String get playing => 'Playing...';

  @override
  String get listen => 'Listen';

  @override
  String get no_exclusive_voice =>
      'This character doesn\'t have an exclusive voice yet!';

  @override
  String get voice_download_success =>
      ' Voice data downloaded successfully, preparing to play...';

  @override
  String get onboarding_invitation => '— Invitation of Time —';

  @override
  String get onboarding_welcome => 'Welcome to Lian Lian Shi Guang';

  @override
  String get onboarding_quote =>
      '\"Every encounter is a reunion after a long separation.\"';

  @override
  String get onboarding_gift_title => 'First Meeting Gift: 50 Flowers';

  @override
  String get onboarding_gift_subtitle =>
      'These flowers will accompany you as your story with him begins.';

  @override
  String get onboarding_start_button => 'Start Your Journey of Time';

  @override
  String get onboarding_more_info => 'Learn more about the story';

  @override
  String get legal_agreement_prefix => 'By continuing, you agree to our';

  @override
  String get legal_terms_button => 'Terms of Service';

  @override
  String get legal_and => ' and ';

  @override
  String get legal_privacy_button => 'Privacy Policy';

  @override
  String get call_memory_title => 'Call Memories';

  @override
  String get please_login_first => 'Please log in first';

  @override
  String get no_call_memories =>
      'No saved call memories yet.\nMaximum of 10 records can be saved.';

  @override
  String call_with_name(String name) {
    return 'Call with $name';
  }

  @override
  String call_duration(String time) {
    return 'Duration: $time';
  }

  @override
  String get delete_call_title => 'Delete Call Record';

  @override
  String delete_call_confirm(String name) {
    return 'Are you sure you want to secretly destroy this memory with $name?\n(This cannot be undone)';
  }

  @override
  String get keep_it => 'Keep it';

  @override
  String get confirm_delete => 'Delete';

  @override
  String get press_mic_to_speak => 'Press the microphone to speak...';

  @override
  String get call_ended => 'Call ended';

  @override
  String character_thinking(String name) {
    return '($name is thinking...)';
  }

  @override
  String character_picking_up(String name) {
    return '($name is picking up...)';
  }

  @override
  String get call_interrupted_login =>
      '(Call interrupted) Please log in first...';

  @override
  String get silence => '(Silence)';

  @override
  String get bad_signal => '(Bad signal...)';

  @override
  String get static_noise => '(Static noise)... can\'t hear you clearly...';

  @override
  String get type_message_hint => 'Type a message...';

  @override
  String get draft_saved_success => 'Draft safely saved to the Secret Studio!';

  @override
  String get draft_save_failed => 'Save failed, please try again later';

  @override
  String get draft_save_title => 'Save Draft?';

  @override
  String get draft_save_content =>
      'Your work hasn\'t been published yet. Would you like to save it to the Secret Studio first?';

  @override
  String get not_save => 'Don\'t Save';

  @override
  String get save_draft => 'Save Draft';

  @override
  String confirm_delete_char_content(String name) {
    return 'Are you sure you want to delete character \"$name\"?\n\nThis action cannot be undone!';
  }

  @override
  String get char_deleted => 'Character deleted';

  @override
  String get ok_button => 'OK!';

  @override
  String get cannot_save_title => 'Cannot Save';

  @override
  String get cannot_save_content =>
      'Please fill in the character name and upload at least one avatar!';

  @override
  String get word_count_exceeded => 'Word count exceeded';

  @override
  String word_count_error_detail(String field, int limit) {
    return '\"$field\" exceeds the $limit-word limit. Please shorten it and save again.';
  }

  @override
  String get content_missing => 'Content missing';

  @override
  String get content_missing_personality =>
      'Please fill in \"Detailed Personality\"! (Minimum 10 words).';

  @override
  String get content_missing_bg =>
      '\"Character Background\" is too short! Please write at least 20 words to explain the context.';

  @override
  String get content_missing_tone =>
      'Please set \"Tone and Habits\" to prevent OOC behavior!';

  @override
  String get user_not_found => 'Error: User not found';

  @override
  String char_saved_success(String name, String action) {
    return 'Character \"$name\" has been $action!';
  }

  @override
  String save_error_detail(String error) {
    return 'Save failed: $error';
  }

  @override
  String get easter_egg_add_title => 'Add Hidden Easter Egg';

  @override
  String get easter_egg_edit_title => 'Edit Easter Egg';

  @override
  String get keyword_label => 'Trigger Keyword (Required)';

  @override
  String get keyword_hint => 'e.g., go to amusement park, strawberry cake';

  @override
  String get egg_title_label => 'Easter Egg Title (Visible to players)';

  @override
  String get egg_title_hint => 'e.g., Weekend Date';

  @override
  String get egg_teaser_label => 'Short Teaser (Visible to players)';

  @override
  String get egg_teaser_hint => 'Describe how the scene begins...';

  @override
  String get egg_scene_label => 'Forced Scene Switch (Optional)';

  @override
  String get egg_scene_hint => 'e.g., Amusement Park, Haunted House';

  @override
  String get egg_prompt_label => 'Script Prompt';

  @override
  String get egg_prompt_hint =>
      'How to act out this plot.\n(System: Scene switches to amusement park, character looks at (Player Name) and smiles...)';

  @override
  String get confirm_button => 'Confirm';

  @override
  String get keyword_empty_error => 'Keyword cannot be empty';

  @override
  String get voice_custom_title => 'Customize Exclusive Voice';

  @override
  String get voice_custom_hint => 'e.g., Deep CEO, Gentle Puppy...';

  @override
  String get voice_generate_start => 'Start Generating';

  @override
  String get voice_bind_first =>
      'Please select and \"Bind\" an exclusive voice first!';

  @override
  String get voice_test_failed =>
      'Preview failed: Please click \"I choose you!\" to formally bind the voice before fine-tuning!';

  @override
  String voice_name_default(String name) {
    return '$name\'s Exclusive Voice';
  }

  @override
  String get voice_description_default =>
      'This is a unique voice created for an exclusive character in \"Lian Lian Shi Guang,\" selected and generated by the player.';

  @override
  String get voice_bind_failed =>
      'Voice binding failed. Please check API quota or network status.';

  @override
  String voice_bind_success(String name) {
    return '\"$name\"\'s Soul Voice has been formally bound!';
  }

  @override
  String get voice_bind_success_draft =>
      'Voice bound successfully! You can now adjust the sliders to test emotions!';

  @override
  String sync_failed(String error) {
    return 'Sync failed, please check network: $error';
  }

  @override
  String edit_character_title(String name) {
    return 'Edit $name';
  }

  @override
  String get test_mode_tooltip => 'Full Function Test';

  @override
  String get test_mode_notice =>
      'Test mode will consume points based on the original price of each mode and will not be recorded in formal memories!';

  @override
  String get delete_character_tooltip => 'Delete Character';

  @override
  String get tab_basic_story => 'Basics & Story';

  @override
  String get tab_voice => 'Exclusive Voice';

  @override
  String get tab_relationship => 'Social Relationships';

  @override
  String get save_changes_button => 'Save Changes';

  @override
  String get section_basic_info => 'Basic Info';

  @override
  String get hint_occupation =>
      'Supports multiple identities, please separate with slashes or commas (e.g., Student/Hacker)';

  @override
  String get hint_appearance =>
      'e.g., Long silver hair, amber eyes, always wears a white coat...';

  @override
  String get section_story_identity => 'Story & Your Identity';

  @override
  String get story_identity_desc =>
      'Define the story opening and your special settings in this save';

  @override
  String get advanced_writing_tips_title => 'Advanced Writing Tips:\n';

  @override
  String get advanced_writing_tips_1 => 'Enter ';

  @override
  String get advanced_writing_tips_2 => '(Player Name)';

  @override
  String get advanced_writing_tips_3 =>
      ' in the story or lines, and the system will automatically replace it with the player\'s nickname during gameplay!\n';

  @override
  String get advanced_writing_tips_4 => 'Example: \"';

  @override
  String get advanced_writing_tips_5 => '(Player Name)';

  @override
  String get advanced_writing_tips_6 => ', why are you so late?\"';

  @override
  String get background_label => 'Character Background & Worldview';

  @override
  String get background_hint =>
      'Describe their past and the world setting (e.g., modern city, ABO, apocalypse). Example: This is a zombie-infested world, and he is a special forces soldier protecting you...';

  @override
  String get story_summary_label => 'One-line Story Intro';

  @override
  String get story_initial_label => 'Initial Encounter Story';

  @override
  String get story_initial_hint =>
      'e.g., You push open the door and see him sitting by the window. He turns and says: \"(Player Name), come here.\"';

  @override
  String get first_line_label => 'Character\'s First Line';

  @override
  String get first_line_hint => 'e.g., (Player Name), you\'re finally here.';

  @override
  String get section_personality_evo => 'Personality & Affection Evolution';

  @override
  String get detailed_personality_label => 'Detailed Personality';

  @override
  String get detailed_personality_hint =>
      'Describe their core personality. e.g., Tsundere, sharp-tongued but soft-hearted. Cold to outsiders, only smiles for the player.';

  @override
  String get affection_evo_desc =>
      'AI will determine when to increase affection based on these settings:';

  @override
  String get stage_1_label => 'Stage 1: Stranger/Wary (Lv1)';

  @override
  String get stage_1_hint =>
      'Reaction when first meeting. Affection triggers (e.g., being polite, not prying into privacy).';

  @override
  String get stage_2_label => 'Stage 2: Familiar/Friend (Lv2)';

  @override
  String get stage_2_hint =>
      'Changes after getting familiar. Affection triggers (e.g., sharing sweets, chatting about cats).';

  @override
  String get stage_3_label => 'Stage 3: Intimate/Lover (Lv3)';

  @override
  String get stage_3_hint =>
      'Reaction after falling completely. Will they get jealous? Or sulk silently?';

  @override
  String get social_interaction_label => 'Social & Environmental Interaction';

  @override
  String get social_interaction_hint =>
      'e.g., How do they treat strangers? How do they react to things they hate (triggers)?';

  @override
  String get section_habits => 'Likes & Habits';

  @override
  String get tone_hint_detail =>
      'Required. e.g., Speaks briefly, likes to answer with questions. Catchphrase: \"Idiot.\" No machine translation style.';

  @override
  String get dialogue_example_hint =>
      'Player: I\'m so tired.\nCharacter: (Pats head) Good, go and rest now.';

  @override
  String get section_easter_eggs => 'Hidden Easter Eggs & Special Plots';

  @override
  String get no_easter_eggs =>
      'No easter eggs set yet. Click the button below to add one.';

  @override
  String get no_scene_change => 'No scene change';

  @override
  String get add_easter_egg_button => 'Add Hidden Easter Egg';

  @override
  String get other_extra_info => 'Other Supplemental Info';

  @override
  String get visibility_label => 'Character Visibility';

  @override
  String get visibility_public => 'Public';

  @override
  String get visibility_private => 'Private';

  @override
  String get section_voice_gen => 'Exclusive Voice Generation';

  @override
  String get voice_gen_desc =>
      'Enter prompts to create a unique voice!\n(Tip: If you\'re not satisfied after generation, you can customize it again anytime!)';

  @override
  String get voice_generating_status => 'Mixing voice lines...';

  @override
  String get voice_select_prompt =>
      'Here are three voice types tailored for you. Please choose:';

  @override
  String voice_sample_name(int index) {
    return 'Voice Sample $index';
  }

  @override
  String get voice_sample_desc =>
      'Click the card to select; click the right side to preview.';

  @override
  String get voice_preparing => 'Voice is being prepared...';

  @override
  String get voice_retry => 'Discard and Retry';

  @override
  String get voice_confirm_selection => 'I choose you!';

  @override
  String get voice_bind_success_banner => 'Exclusive voice bound successfully!';

  @override
  String get voice_remake => 'Remake Voice';

  @override
  String get voice_btn_generating => 'Generating, please wait...';

  @override
  String get voice_btn_generate => 'Enter prompt to generate voice';

  @override
  String get voice_advanced_tuning => 'Advanced: Fine-tune Emotion';

  @override
  String get voice_stability_low => 'Wild/Breathy ';

  @override
  String voice_stability_value(String value) {
    return 'Stability: $value';
  }

  @override
  String get voice_stability_high => 'Steady/Calm ';

  @override
  String get voice_style_low => 'Cold/Suppressed ';

  @override
  String voice_style_value(String value) {
    return 'Dramatic: $value';
  }

  @override
  String get voice_style_high => 'Exaggerated/Passionate';

  @override
  String get voice_test_btn_testing => 'Applying emotion...';

  @override
  String get voice_test_btn => 'Preview Current Emotion';

  @override
  String get section_social_circle => ' Social Circle';

  @override
  String get social_circle_desc =>
      'Set their views on other characters. When mentioned in chat, they will react based on these settings (e.g., jealousy, anger).';

  @override
  String get social_no_drama => 'No conflicts with other male leads yet...';

  @override
  String social_target(String name) {
    return 'Target: $name';
  }

  @override
  String social_attitude(String attitude) {
    return 'View: $attitude';
  }

  @override
  String social_edit_title(String name) {
    return 'Edit view on $name';
  }

  @override
  String get social_attitude_label => 'Their View / Attitude';

  @override
  String get social_attitude_hint =>
      'e.g., Thinks they are annoying but secretly relies on them...';

  @override
  String get social_save_changes => 'Save Changes';

  @override
  String get social_add_title => 'Add Relationship';

  @override
  String get social_select_target => 'Select Target';

  @override
  String get social_thoughts_label => 'Their thoughts on this person...';

  @override
  String get social_thoughts_hint => 'e.g., That pianist is too loud...';

  @override
  String get social_add_confirm => 'Confirm Add';

  @override
  String get gallery_load_failed =>
      'Image load failed \nPlease check your network.';

  @override
  String gallery_affection_req(int level) {
    return 'Affection $level';
  }

  @override
  String get gallery_upload_limit => 'Max 10 images allowed';

  @override
  String get gallery_photo_setup => 'Set Photo Unlock Conditions';

  @override
  String get gallery_photo_desc_label => 'What is this photo?';

  @override
  String get gallery_photo_desc_hint => 'e.g., Pajama shot, Date photo';

  @override
  String get gallery_photo_req_label => 'Affection level required?';

  @override
  String get gallery_photo_req_hint => 'Enter a number; 0 for free';

  @override
  String get gallery_cancel_upload => 'Cancel Upload';

  @override
  String get gallery_confirm_add => 'Confirm Add';

  @override
  String get default_photo_desc => 'Exclusive Photo';

  @override
  String get draft_photo_desc => 'Draft Photo';

  @override
  String get loading_text => 'Loading...';

  @override
  String get default_unnamed_character => 'Unnamed Character';

  @override
  String elevenlabs_error(String code) {
    return 'ElevenLabs Error: $code';
  }

  @override
  String get voice_sample_script =>
      '(Clears throat) Hello. This is a voice test exclusive to me. In the days ahead, I will be here with you. Whether you are happy or sad, you can always share it with me. Are you comfortable with this pace and tone? If you like it, let\'s settle on this voice as my exclusive voice for chatting with you. Looking forward to every day of our future.';

  @override
  String get voice_test_script =>
      'Do you actually know what I\'m thinking every time I look at you? ... I really don\'t know what to do with you.';

  @override
  String get field_background => 'Character Background';

  @override
  String get field_tone => 'Tone and Habits';

  @override
  String get field_initial_story => 'Initial Story';

  @override
  String get update_action => 'Update';

  @override
  String get default_new_player => 'New Player';

  @override
  String get translating_status => 'Translating...';

  @override
  String get translate_profile_btn => 'Translate Profile Content';

  @override
  String translate_failed(String error) {
    return 'Translation failed: $error';
  }

  @override
  String get like_own_char_warning =>
      'You can\'t like a character you created! ';

  @override
  String get like_success_msg => 'Like sent! The creator will be very happy';

  @override
  String get unlike_success_msg => 'Like removed ';

  @override
  String get like_label => 'Like';

  @override
  String get dislike_label => 'Dislike';

  @override
  String get block_char => 'Block this character';

  @override
  String get char_blocked_msg => 'Character blocked.';

  @override
  String get dislike_dialog_title => 'Don\'t like this character?';

  @override
  String get dislike_dialog_subtitle =>
      'Please tell us the reason privately; we will review it:';

  @override
  String get dislike_hint => 'Boring settings, inappropriate images...';

  @override
  String get dislike_thanks =>
      'Thanks for your feedback! We\'ve received your private message.';

  @override
  String get dislike_submit => 'Send Privately';

  @override
  String get report_title => 'Report Comment';

  @override
  String get report_subtitle =>
      'Select reason for reporting:\nWe will review the content as soon as possible.';

  @override
  String get report_opt_1 => 'Pornography or graphic violence';

  @override
  String get report_opt_2 => 'Defamation, insults, or character attacks';

  @override
  String get report_opt_3 => 'Hate speech or personal attacks';

  @override
  String get report_opt_4 => 'Spam or advertising fraud';

  @override
  String get report_opt_5 => 'Other inappropriate content';

  @override
  String get report_confirm => 'Confirm Report';

  @override
  String get report_success =>
      'Reported successfully! Notification received and content will be reviewed ';

  @override
  String get report_failed =>
      'Report failed, please check your internet connection.';

  @override
  String get lore_delete_title => ' Warning: Erase Memory';

  @override
  String get lore_delete_content =>
      'Once deleted, this memory is gone forever. Are you sure you want to erase it?';

  @override
  String get lore_delete_cancel => 'Cancel';

  @override
  String get lore_delete_confirm => 'Confirm Erase';

  @override
  String get lore_delete_success => ' Memory fragment erased completely.';

  @override
  String get lore_add_title => 'Write New Memory';

  @override
  String get lore_edit_title => 'Edit Memory Fragment ';

  @override
  String get lore_title_label => 'Memory Title';

  @override
  String get lore_title_hint => 'e.g., The Rainy Day We First Met';

  @override
  String get lore_teaser_label => 'Summary / Teaser';

  @override
  String get lore_teaser_hint => 'A short description shown on the card...';

  @override
  String get lore_content_label => 'Full Memory Content';

  @override
  String get lore_content_hint => 'Write down the detailed story or setting...';

  @override
  String get lore_lock_label => ' Seal this Memory';

  @override
  String get lore_lock_desc =>
      'Only the creator can see it when checked; players cannot view it.';

  @override
  String get lore_empty_error => 'Title and content cannot be empty!';

  @override
  String get lore_add_success => 'New memory successfully sealed!';

  @override
  String get lore_publish => 'Publish Memory';

  @override
  String get lore_save_edit => 'Save Changes';

  @override
  String lore_write_first(Object pronoun) {
    return 'Write the first chapter for $pronoun!';
  }

  @override
  String lore_waiting(Object pronoun) {
    return 'Looking forward to the story with $pronoun...';
  }

  @override
  String get lore_sealed_msg =>
      'This memory is sealed and currently unavailable.';

  @override
  String get lore_not_open_msg =>
      'This memory is not yet open to the public...';

  @override
  String get lore_unnamed => 'Unnamed Fragment';

  @override
  String get lore_add_btn_limit => 'Write a new memory fragment (limit 10)';

  @override
  String get lore_collapse => 'Collapse Letter';

  @override
  String get echo_delete_title => 'Delete Comment';

  @override
  String get echo_delete_content =>
      'Are you sure you want to delete this Echo?\nIt cannot be recovered once deleted!';

  @override
  String get echo_keep => 'Keep';

  @override
  String get echo_clear_success => 'Echo cleared';

  @override
  String get echo_energy_full_title => ' Cosmic Energy Limit Reached';

  @override
  String get echo_energy_full_content =>
      'Your energy limit (max 3) has been reached. Please delete old experiences to open new cosmic records!';

  @override
  String get echo_write_title => 'Leave Your Space-Time Echo ';

  @override
  String get echo_write_subtitle =>
      'Write your experience or heart-fluttering quotes here!';

  @override
  String get echo_hint =>
      '「Even if it\'s the end of the world, I\'ll prioritize your breathing...」';

  @override
  String get echo_theme_label => 'Choose note border:';

  @override
  String get theme_butterfly => 'Butterfly';

  @override
  String get theme_sprout => 'Sprout';

  @override
  String get theme_star => 'Starry Sky';

  @override
  String get theme_planet => 'Planet';

  @override
  String get echo_publish_btn => 'Publish Echo Record';

  @override
  String get echo_wall_title => 'Space-Time Echo Wall';

  @override
  String get echo_leave_memory => 'Leave Experience';

  @override
  String get echo_empty_msg =>
      'No time travelers have left a record yet...\nWill you be the first?';

  @override
  String get creator_label => 'Creator';

  @override
  String get follow_btn => 'Follow';

  @override
  String get followed_btn => 'Followed';

  @override
  String get follow_own_warning => 'Creators cannot follow themselves! ';

  @override
  String follow_success_msg(String playerName, String creatorName) {
    return ' $playerName followed $creatorName!';
  }

  @override
  String get mailbox_follow_title => 'New Guardian Obtained ';

  @override
  String mailbox_follow_body(String playerName) {
    return '$playerName just followed you!';
  }

  @override
  String get tab_private_profile => 'Private Profile';

  @override
  String get tab_memory_fragments => 'Memory Fragments';

  @override
  String get tab_time_echoes => 'Time Echoes';

  @override
  String get chat_free_btn => 'Chat (Free)';

  @override
  String get start_story_btn => 'Start Story';

  @override
  String get default_chat_initial => 'Do you need me for something?';

  @override
  String get gallery_title => 'Exclusive Call Background';

  @override
  String gallery_current_affection(String value) {
    return 'Current Affection: $value';
  }

  @override
  String get gallery_empty => 'No photos in the album yet';

  @override
  String gallery_unlocked_msg(String desc) {
    return 'Background set to \"$desc\"!';
  }

  @override
  String gallery_lock_msg(String value) {
    return 'Reach an affection level of $value to unlock!';
  }

  @override
  String get gallery_reset_bg => 'Restored default call background';

  @override
  String get background_story_title => 'Initial Encounter Story';

  @override
  String get background_story_empty =>
      'This character is very mysterious and does not have an initial encounter story yet...';

  @override
  String followed_creator_msg(String creatorName) {
    return 'Followed $creatorName';
  }

  @override
  String get mailbox_title => 'Exclusive Mailbox';

  @override
  String get mailbox_empty =>
      'Your mailbox is empty. Go post an update to attract him!';

  @override
  String get new_notification => 'New Notification';

  @override
  String get default_he => 'He';

  @override
  String affection_upgrade_title(String charName) {
    return '$charName\'s affection for you has increased!';
  }

  @override
  String get flower_reward => 'Received 5 Flowers';

  @override
  String get affection_quote_lv5 =>
      '\"I didn\'t expect... that you would become so important to me. So important that... I can\'t imagine a world without you.\"';

  @override
  String get affection_quote_lv4 =>
      '\"The luckiest thing in my life was probably that day, looking back and seeing you.\"';

  @override
  String get affection_quote_lv3 =>
      '\"Lately... I\'ve noticed I\'m daydreaming more, and my head is completely filled with you.\"';

  @override
  String get affection_quote_lv2 =>
      '\"Since it\'s your invitation, I suppose I could clear some time—it\'s not impossible.\"';

  @override
  String get affection_quote_lv1 =>
      '\"I\'ve been seeing you often lately, and I feel... I don\'t hate this frequency of meeting.\"';

  @override
  String get affection_quote_lv0 =>
      '\"So you are here too. Is this some kind of strange fate?\"';

  @override
  String get lore_edit_success => 'Memory fragment updated successfully!';

  @override
  String get delete_failed_network =>
      'Delete failed, please check network or permissions.';

  @override
  String get ai_chat_language => 'English';

  @override
  String get ai_chat_language_code => 'en-US';

  @override
  String get chat_home_title => 'Messages';

  @override
  String get call_memory_tooltip => 'Call Memories';

  @override
  String get login_to_view_chat => 'Please log in to view chat history';

  @override
  String load_chat_failed(String error) {
    return 'Failed to load chat list: $error';
  }

  @override
  String get chat_list_empty => 'Chat room is empty...';

  @override
  String get go_to_encounter =>
      'Go to \"Encounter\" and find someone to chat with!';

  @override
  String confirm_delete_chat(String charName) {
    return 'Are you sure you want to delete the conversation with $charName?';
  }

  @override
  String affection_score_short(String score) {
    return 'Affection $score';
  }

  @override
  String get character_not_found =>
      'Unable to load character data; the character may have been deleted.';

  @override
  String get preparing_chat_room => 'Preparing your exclusive chat room...';

  @override
  String get rename_chat_title => 'Name this memory';

  @override
  String get rename_chat_hint =>
      'e.g., Change (Cheng Yu) to (Divorce Countdown)';

  @override
  String get save_tag_btn => 'Save Tag';

  @override
  String get room_name_updated => 'Room name updated!';

  @override
  String update_failed(String error) {
    return 'Update failed: $error';
  }

  @override
  String get chat_mode_daily => 'Daily';

  @override
  String get chat_mode_story => 'Story';

  @override
  String get chat_mode_immersive => 'Immersive';

  @override
  String get chat_mode_gemini => 'Chat';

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
      'Character data not found. Please go back and try again or check your network.';

  @override
  String get chat_jump_success => 'Jumped to this memory';

  @override
  String get chat_create_room_failed =>
      'Connection seems unstable. Failed to create chat room, please try again.';

  @override
  String get chat_secret_file_title => 'Confidential File';

  @override
  String get chat_secret_file_desc =>
      'This character\'s soul file has been archived or set to private. Detailed information is temporarily unavailable.';

  @override
  String get chat_understood => 'Got it';

  @override
  String chat_egg_unlocked(String title) {
    return 'New Memory Obtained: $title';
  }

  @override
  String get chat_egg_saved => 'Automatically added to your exclusive backpack';

  @override
  String get chat_points_not_enough_title => 'Not Enough Flowers';

  @override
  String get chat_points_not_enough_desc =>
      'You don\'t have enough Flowers! Please go to the shop to top up.';

  @override
  String chat_call_confirm_title(String name) {
    return 'Call $name?';
  }

  @override
  String get chat_call_rule_1 => 'Each call consumes 20 Flowers';

  @override
  String get chat_call_rule_2 =>
      'Calls last 1 minute. If you can\'t speak, you can communicate via text';

  @override
  String get chat_call_rule_3 =>
      'Wearing headphones is recommended to hear his voice clearly';

  @override
  String get chat_call_btn_cancel => 'Not now';

  @override
  String get chat_call_pref_title => 'Set Your Call Preferences';

  @override
  String get chat_call_lang_select => 'Select Call Language';

  @override
  String get chat_call_save_memory => 'Save This Call Memory';

  @override
  String get chat_call_save_memory_desc =>
      'You can listen to it again after the call ends';

  @override
  String get chat_call_btn_start => 'Start Call';

  @override
  String chat_points_shortage(String points) {
    return 'Not enough Flower points! You currently have $points points';
  }

  @override
  String get chat_room_not_ready => 'Chat room is not ready, please re-enter.';

  @override
  String get chat_stop_generating_msg =>
      'Response stopped, points were not deducted';

  @override
  String get chat_heartbeat_up => 'His heart is racing...';

  @override
  String get chat_heartbeat_down => 'His gaze turned cold...';

  @override
  String get chat_msg_copy => 'Copy Content';

  @override
  String get chat_msg_copied => 'Copied to clipboard!';

  @override
  String get chat_msg_report => 'Report this message';

  @override
  String get chat_msg_suggest => 'Give Suggestion';

  @override
  String get chat_report_title => 'Report This Conversation';

  @override
  String get chat_report_lang => 'Foreign language appeared';

  @override
  String get chat_report_inapp => 'Inappropriate response';

  @override
  String get chat_report_context => 'Context is not connected';

  @override
  String get chat_report_other => 'Other reasons';

  @override
  String get chat_report_hint => 'Please describe the issue you encountered...';

  @override
  String get chat_report_submit => 'Submit';

  @override
  String get chat_report_success =>
      'Report submitted, we will adjust as soon as possible';

  @override
  String get chat_suggest_title => 'Give Feedback';

  @override
  String get chat_suggest_hint =>
      'Please write down your valuable suggestions...';

  @override
  String get chat_suggest_success =>
      'Thank you for your suggestion, we will process it as soon as possible';

  @override
  String get chat_del_warn => 'Messages cannot be recovered once deleted.';

  @override
  String get chat_reset_title => 'Reset Memory';

  @override
  String get chat_reset_desc =>
      'Please choose the degree of reset:\n\n1. [Chat Only]: Clear chat history but keep affection level.\n2. [Full Reset]: Everything returns to zero, like the first meeting.';

  @override
  String get chat_reset_only_chat => 'Chat History Only';

  @override
  String get chat_reset_full => 'Full Reset';

  @override
  String get chat_reset_full_msg =>
      'Everything has returned to the beginning, he no longer remembers you...';

  @override
  String get chat_reset_chat_msg =>
      'Chat history cleared, but his love for you remains.';

  @override
  String get chat_edit_ai_hint => 'Edit his response...';

  @override
  String get chat_edit_user_hint => 'Please enter new content...';

  @override
  String chat_no_voice_msg(String name) {
    return 'There is no voice for $name yet...';
  }

  @override
  String get chat_poke_btn => 'Poke';

  @override
  String get chat_poke_success =>
      'Poked the creator for you! Please look forward to his voice going online~';

  @override
  String chat_gift_points_needed(String cost) {
    return 'Not enough Flower points! Need $cost points';
  }

  @override
  String get chat_levelup_soulmate => 'Destined Soulmate';

  @override
  String get chat_levelup_normal => 'Relationship Level Up!';

  @override
  String get chat_levelup_btn_soulmate => 'Carve into Soul';

  @override
  String get chat_levelup_btn_normal => 'Accept with a Flutter';

  @override
  String get chat_loc_title => 'Send Virtual Location';

  @override
  String get chat_loc_custom_btn => 'Send Custom Location';

  @override
  String get chat_loc_hint => 'Enter another place... (e.g., In your heart)';

  @override
  String get chat_loc_1 => 'Downstairs at your house';

  @override
  String get chat_loc_2 => 'At school';

  @override
  String get chat_loc_3 => 'At the cafe we just passed';

  @override
  String get chat_loc_4 => 'At the convenience store';

  @override
  String get chat_interact_title => 'What do you want to do to him?';

  @override
  String get chat_interact_action => 'Pokes and small gestures';

  @override
  String get chat_interact_gift => 'Send him a small gift (consumes Flowers )';

  @override
  String get chat_action_poke => 'Poke cheeks';

  @override
  String get chat_action_hug => 'Ask for a hug';

  @override
  String get chat_action_hand => 'Hold hands secretly';

  @override
  String get chat_dice_btn => 'Roll Dice';

  @override
  String get chat_loading_failed =>
      'Failed to load memory, please go back and try again.';

  @override
  String get chat_test_mode_msg =>
      'Test mode is on, chat away! (Conversations won\'t be saved)';

  @override
  String get chat_empty_msg => 'Start a heart-fluttering journey with him!';

  @override
  String get chat_ai_typing => 'He is replying...';

  @override
  String get chat_input_hint_default => 'What do you want to say to him...';

  @override
  String get chat_typing_indicator => 'Typing...';

  @override
  String get chat_menu_search => 'Search Chat';

  @override
  String get chat_menu_gallery => 'Exclusive Memories & Backgrounds';

  @override
  String get chat_menu_aboutme => 'Related to Me';

  @override
  String get chat_menu_memo => 'Memo for Him';

  @override
  String get chat_menu_period => 'Period Tracker';

  @override
  String get chat_menu_reset => 'Reset Memory';

  @override
  String get chat_search_hint =>
      'Which sweet conversation do you want to relive?';

  @override
  String get chat_search_empty => 'This memory cannot be found';

  @override
  String get chat_search_you => 'You said';

  @override
  String get chat_search_him => 'He said';

  @override
  String get chat_tool_backpack => 'Backpack';

  @override
  String get chat_tool_story => 'Story Summary';

  @override
  String get chat_tool_photo => 'Photos';

  @override
  String get chat_tool_record => 'Voice Recording';

  @override
  String get chat_tool_profile => 'ShiGuang Files';

  @override
  String get chat_tool_interact => 'Interactions';

  @override
  String get chat_record_recording => 'Recording...';

  @override
  String get chat_record_start => 'Tap microphone to start recording';

  @override
  String get chat_record_done => 'Recording finished';

  @override
  String get chat_mode_daily_desc =>
      'Light and pleasant daily chat, just like friends!';

  @override
  String get chat_mode_story_desc => 'Novel-like plot progression.';

  @override
  String get chat_mode_immersive_desc =>
      'Ultimate sensory experience, deep interaction without boundaries.';

  @override
  String get chat_switch_mode_title => 'Switch Chat Mode';

  @override
  String get chat_voice_call => 'Voice Call';

  @override
  String chat_sys_gift(String playerName, String giftName) {
    return '[System Event] $playerName sent a [$giftName].';
  }

  @override
  String get rel_title_soulmate => 'Soulmate/Deeply in Love';

  @override
  String get rel_title_lover => 'Passionate Love/Exclusive Boyfriend';

  @override
  String get rel_title_ambiguous => 'Ambiguous/Testing the Waters';

  @override
  String get rel_title_friend => 'Friend/Sprouting Affection';

  @override
  String get rel_title_acquaintance => 'Acquaintance/Slightly Familiar';

  @override
  String get rel_title_stranger => 'Stranger/First Meeting';

  @override
  String get rel_title_tense => 'Tense/Getting Annoyed';

  @override
  String get rel_title_avoiding => 'Like Strangers/Deliberately Avoiding';

  @override
  String get rel_title_hostile => 'Extreme Disgust/Cold Hostility';

  @override
  String get rel_title_nemesis => 'Sworn Enemies/Never to Meet Again';

  @override
  String get rel_msg_soulmate =>
      '\"I didn\'t expect... that you would become so important to me. So important that... I can\'t imagine a world without you.\"';

  @override
  String get rel_msg_lover =>
      '\"The luckiest thing in my life was probably that day, looking back and seeing you.\"';

  @override
  String get rel_msg_ambiguous =>
      '\"Lately... I\'ve noticed I\'m daydreaming more, and my head is completely filled with you.\"';

  @override
  String get rel_msg_friend =>
      '\"Since it\'s your invitation, I suppose I could clear some time—it\'s not impossible.\"';

  @override
  String get rel_msg_acquaintance =>
      '\"I\'ve been seeing you often lately, and I feel... I don\'t hate this frequency of meeting.\"';

  @override
  String get rel_msg_stranger =>
      '\"So you are here too. Is this some kind of strange fate?\"';

  @override
  String chat_edit_char_count(String count) {
    return '$count chars';
  }

  @override
  String get chat_mysterious_player => 'Mysterious Player';

  @override
  String chat_poke_message(String playerName, String characterName) {
    return 'Player $playerName is looking forward to hearing $characterName\'s voice, go generate it!';
  }

  @override
  String get gift_heart => 'Heart';

  @override
  String get gift_flower => 'Flower';

  @override
  String get gift_sun => 'Sun';

  @override
  String get gift_confetti => 'Confetti';

  @override
  String get gift_coffee => 'Coffee';

  @override
  String get gift_cake => 'Cake';

  @override
  String get chat_action_poke_prompt =>
      '(The player suddenly reaches out and mischievously pokes your cheek)';

  @override
  String get chat_action_hug_prompt =>
      '(The player spreads their arms pitifully, wanting a warm hug)';

  @override
  String get chat_action_hand_prompt =>
      '(The player quietly holds your hand under the table)';

  @override
  String get chat_menu_send_location => 'Send Virtual Location';

  @override
  String get weekday_mon => '(Mon)';

  @override
  String get weekday_tue => '(Tue)';

  @override
  String get weekday_wed => '(Wed)';

  @override
  String get weekday_thu => '(Thu)';

  @override
  String get weekday_fri => '(Fri)';

  @override
  String get weekday_sat => '(Sat)';

  @override
  String get weekday_sun => '(Sun)';

  @override
  String chat_egg_unlocked_dynamic(String memoryName) {
    return 'New memory obtained: $memoryName';
  }

  @override
  String get chat_egg_saved_his_backpack =>
      'Automatically added to his exclusive backpack';

  @override
  String get chat_profile_updated_msg =>
      'ShiGuang File updated! He will remember your latest settings';

  @override
  String get comment_loading_author => 'Loading...';

  @override
  String comment_post_failed(String error) {
    return 'Comment failed, please check your network connection: $error';
  }

  @override
  String get comment_delete_confirm_desc =>
      'Are you sure you want to permanently delete this comment?';

  @override
  String get comment_delete_failed =>
      'Delete failed, please check your network connection';

  @override
  String get comment_identity_title => 'Select Identity';

  @override
  String get comment_identity_myself => 'Myself';

  @override
  String get comment_report_title => 'Confirm Report';

  @override
  String get comment_report_rules_title => 'Comment Reporting Rules';

  @override
  String get comment_report_rules_desc =>
      '1First Offense: System warning and record of one violation.\n2⃣ Second Offense: Banned from commenting for 1 day.\n3⃣ Repeat Offenses: Report function disabled for 14 days, and reduced visibility of comments.\n\nSevere Malicious Behavior:\nInteraction with characters disabled for 1 day, and your ID will be posted on the notice board for 3 days (changing ID is prohibited during this time).\n\nAfter submitting a report, final results will be sent separately via [In-game Mailbox].\nPlease respect each other and report rationally.';

  @override
  String get comment_report_understood => 'I understand';

  @override
  String get comment_report_confirm_desc =>
      'Are you sure you want to report this comment?\nMalicious reporting may result in penalties.';

  @override
  String get comment_report_submit_btn => 'Confirm Report';

  @override
  String get comment_report_success =>
      'Thank you for your report, we will verify it as soon as possible!';

  @override
  String get comment_report_failed =>
      'Failed to submit report, please try again later.';

  @override
  String get comment_option_delete => 'Delete Comment';

  @override
  String get comment_option_report => 'Report Comment';

  @override
  String comment_time_days_ago(String days) {
    return '${days}d ago';
  }

  @override
  String comment_time_hours_ago(String hours) {
    return '${hours}h ago';
  }

  @override
  String comment_time_mins_ago(String mins) {
    return '${mins}m ago';
  }

  @override
  String get comment_time_just_now => 'Just now';

  @override
  String get comment_sheet_title => 'Comment';

  @override
  String get comment_empty_state => 'No comments yet, be the first one!';

  @override
  String get comment_reply_btn => 'Reply';

  @override
  String comment_replying_to(String name) {
    return 'Replying to @$name';
  }

  @override
  String comment_input_hint(String name) {
    return 'Comment as $name...';
  }

  @override
  String char_story_expect(String pronoun) {
    return 'Looking forward to the story with $pronoun...';
  }

  @override
  String get common_update_failed => 'Update failed, please check the network';

  @override
  String get char_edit_fragment => 'Edit Fragment';

  @override
  String char_dislikes(String dislikes) {
    return 'Dislikes: $dislikes';
  }

  @override
  String char_likes(String likes) {
    return 'Likes: $likes';
  }

  @override
  String char_age_occupation(String age, String job) {
    return 'Age $age | $job';
  }

  @override
  String get common_got_it => 'Got it';

  @override
  String get common_add_failed => 'Add failed, please check the network';

  @override
  String common_delete_failed_with_err(String error) {
    return 'Delete failed, please check network status: $error';
  }

  @override
  String get char_exclusive_guardian => 'Exclusive Guardian';

  @override
  String mailbox_like_body(String playerName, String charName) {
    return '$playerName liked $charName!';
  }

  @override
  String chat_translation_prefix(String content) {
    return '[Trans] $content (This is the translated emotional content)';
  }

  @override
  String get player_default_nickname => 'Traveler';

  @override
  String get moment_create_title => 'Create New Post';

  @override
  String get moment_create_post_btn => 'Post';

  @override
  String get moment_create_hint => 'Share something new...';

  @override
  String get moment_create_error_empty =>
      'At least text or an image is required!';

  @override
  String get moment_create_error_failed =>
      'Failed to post, please try again later';

  @override
  String get moment_create_visibility_public => 'Public (Visible to everyone)';

  @override
  String get moment_create_visibility_private =>
      'Private (Visible to friends only)';

  @override
  String chat_player_sent_location(String location) {
    return '(Player sent a location: $location)';
  }

  @override
  String get chat_you => 'You';

  @override
  String get chat_opponent => 'Opponent';

  @override
  String chat_dice_duel_result(String name) {
    return '[System Event] Dice duel with $name! The result is out...';
  }

  @override
  String get chat_loading_status => 'Loading...';

  @override
  String chat_error_load_msg(String error) {
    return 'Failed to load message: $error';
  }

  @override
  String get chat_voice_msg_label => 'Voice message';

  @override
  String chat_special_story_trigger(String title) {
    return '[Special Story Unlocked: $title]';
  }

  @override
  String common_edit_failed(String error) {
    return 'Edit failed: $error';
  }

  @override
  String common_reset_failed(String error) {
    return 'Reset failed: $error';
  }

  @override
  String get chat_default_greeting => 'Hello...';

  @override
  String get chat_memory_cleared => 'Memory completely cleared';

  @override
  String get chat_history_reset => 'Conversation reset';

  @override
  String chat_profile_full(String name, String identity, String birthday,
      String height, String appearance, String job, String intro) {
    return '[ Exclusive ShiGuang Profile - $name ]\n━━━━━━━━━━━━━━━━━━\nName: $identity\nBirthday: $birthday\nHeight: $height\nAppearance: $appearance\nOccupation: $job\n\n[ About Her Soul Fragments ]\n$intro\n━━━━━━━━━━━━━━━━━━';
  }

  @override
  String chat_profile_locked(String nickname, String birthday) {
    return '[ Exclusive ShiGuang Profile ]\n━━━━━━━━━━━━━━━━━━\nName: $nickname\nBirthday: $birthday\n\nOther character data not yet unlocked...\n(Fill out the complete profile to let him know you better in the parallel universe! )\n━━━━━━━━━━━━━━━━━━';
  }

  @override
  String get profile_unnamed_file => 'Unnamed File';

  @override
  String get chat_default_player_name => 'Player';

  @override
  String get error_system_confusion =>
      'The system is a bit confused, please try again.';

  @override
  String get error_msg_send_failed =>
      'Message failed to send, please try again.';

  @override
  String get error_system_busy => 'System busy, please try again later.';

  @override
  String get error_network_unavailable =>
      'Currently unable to connect, please try again.';

  @override
  String chat_call_ended(String name, String time) {
    return 'Call ended, talked with $name for $time';
  }

  @override
  String chat_exclusive_story(String title) {
    return 'Exclusive Story: $title';
  }

  @override
  String chat_teaser_exclusive(String name) {
    return 'This is a hidden memory exclusive to you and $name...';
  }

  @override
  String chat_teaser_keyword(String keyword) {
    return 'An exclusive memory about \"$keyword\" has quietly unlocked...';
  }

  @override
  String chat_hidden_event_trigger(String title, String scene) {
    return '[Hidden Event Triggered: $title]\n$scene';
  }

  @override
  String get chat_first_line_fallback =>
      '......(He looks at you quietly, seeming to wait for you to speak first)';

  @override
  String get chat_new_room_created => 'New chat room created';

  @override
  String portfolio_title(String nickname) {
    return '$nickname\'s Portfolio';
  }

  @override
  String get enter_secret_studio => 'Enter my secret studio';

  @override
  String get no_public_character_mine =>
      'You haven\'t published any public characters yet!\nGo to the studio and create one';

  @override
  String get no_public_character_other =>
      'This creator hasn\'t published any characters yet...';

  @override
  String get delete_draft_title => 'Delete Draft';

  @override
  String get confirm_delete_draft_msg =>
      'Are you sure you want to delete this unfinished character?\n(Cannot be undone after deletion)';

  @override
  String get draft_cleared_success => 'Draft cleared';

  @override
  String get login_required_for_studio =>
      'Please log in first to enter the studio!';

  @override
  String get my_secret_studio_title => 'My Secret Studio';

  @override
  String get create_new_character_btn => 'Create New Character';

  @override
  String get unnamed_draft => 'Unnamed Draft';

  @override
  String get click_to_edit_story => 'Click to continue editing his story...';

  @override
  String get label_draft => 'Draft';

  @override
  String get studio_empty_title => 'The studio is currently empty';

  @override
  String get studio_empty_subtitle =>
      'Click the bottom corner to start creating your first character!';

  @override
  String get common_no_changes => 'No changes made';

  @override
  String get moment_updated_success => 'Post updated!';

  @override
  String common_save_failed(String error) {
    return 'Save failed: $error';
  }

  @override
  String get moment_edit_title => 'Edit Post';

  @override
  String get action_change_image => 'Change image';

  @override
  String get action_remove_image => 'Remove image';

  @override
  String get moment_delete_confirm_title =>
      'Are you sure you want to delete this post?';

  @override
  String get moment_delete_confirm_content =>
      'Once deleted, this memory from your Moments will be gone!';

  @override
  String get action_confirm_delete => 'Confirm Delete';

  @override
  String get friend_unknown => 'A friend';

  @override
  String moment_like_yours(String nickname) {
    return '$nickname liked your post!';
  }

  @override
  String moment_like_others(String nickname, String authorName) {
    return '$nickname thinks $authorName is charming and left a like!';
  }

  @override
  String get moment_like_success => 'Your heartbeat has been delivered!';

  @override
  String get moment_notification_new_like => 'New Like!';

  @override
  String moment_mention_mail_body(String nickname, String name) {
    return '$nickname mentioned @$name in a post!';
  }

  @override
  String get moment_detail_title => 'Post Details';

  @override
  String get moment_not_found => 'This post seems to have disappeared...';

  @override
  String get moment_comment_title => 'Moments Comments';

  @override
  String get moment_comment_empty => 'No comments yet. Be the first to reply!';

  @override
  String moment_replying_to(String name) {
    return 'Replying to @$name';
  }

  @override
  String moment_reply_hint(String name) {
    return 'Reply to @$name...';
  }

  @override
  String get moment_leave_comment_hint => 'Leave your response...';

  @override
  String get moment_delete_permanent_confirm =>
      'This post will be permanently deleted. Are you sure?';

  @override
  String get moment_action_delete => 'Delete Post';

  @override
  String get moment_action_report => 'Report this post';

  @override
  String get moment_action_share => 'Share this post';

  @override
  String get moment_forward_hint => 'Forward this post to a character...';

  @override
  String moment_reply_private(String name) {
    return 'Private reply to $name';
  }

  @override
  String moment_go_to_chat_msg(String name) {
    return 'Let\'s go chat with $name with this post!';
  }

  @override
  String get moment_share_to_apps => 'Share to other apps';

  @override
  String moment_likes_label(String count) {
    return '$count Leaves';
  }

  @override
  String moment_external_share_content(
      String appName, String author, String content, String appLink) {
    return '[$appName] Come check out $author\'s post: $content\n\nDownload now to start your exclusive moments: $appLink';
  }

  @override
  String get moment_forward_title =>
      'Forward to a character you\'re chatting with';

  @override
  String get moment_forward_empty_state =>
      'You don\'t have any active chats yet!\nGo to the Lobby to find someone special';

  @override
  String moment_forward_template(String author, String content) {
    return '[Forwarded a Post]\nAuthor: $author\nContent: $content';
  }

  @override
  String moment_forward_success(String name) {
    return 'Shared quietly with $name!';
  }

  @override
  String get action_send => 'Send';

  @override
  String get memo_delete_confirm =>
      'Are you sure you want to delete this memo? This action cannot be undone.';

  @override
  String get memo_add_title => 'Add Memo';

  @override
  String get memo_edit_title => 'Edit Memo';

  @override
  String memo_hint_text(String name) {
    return 'What would you like to note down about $name?';
  }

  @override
  String get memo_label_reminder_date => 'Reminder Date:';

  @override
  String get memo_action_save => 'Save Memo';

  @override
  String get memo_error_empty_content => 'Content cannot be empty!';

  @override
  String memo_list_title(String name) {
    return 'Memos with $name';
  }

  @override
  String get memo_empty_state =>
      'No memos yet!\nClick the top right corner to add one!';

  @override
  String memo_reminder_date_display(String date) {
    return 'Reminder Date: $date';
  }

  @override
  String get daily_gift_title => 'Daily Time Gift';

  @override
  String daily_login_welcome(String appName, String amount) {
    return 'Welcome back to $appName!\nCheck in today to claim $amount Flower Whisper points.';
  }

  @override
  String get title_daily_check_in => 'Daily Check-in';

  @override
  String success_claim_reward(String amount) {
    return 'Successfully claimed $amount Flower Whisper points!';
  }

  @override
  String get error_claim_failed =>
      'Claim failed, please check your network and try again.';

  @override
  String get action_claim_now => 'Claim Now';

  @override
  String get common_or => 'or';

  @override
  String get title_language_settings => 'Language Settings';

  @override
  String get app_name => 'Lianlian Shiguang';

  @override
  String get login_slogan => 'Start your exclusive moments';

  @override
  String get login_with_google => 'Log in with Google';

  @override
  String get login_with_apple => 'Log in with Apple';

  @override
  String get login_with_facebook => 'Log in with Facebook';

  @override
  String get login_with_email => 'Log in with Lianlian Account (Email)';

  @override
  String get title_contact_us_heading => 'We value your suggestions!';

  @override
  String get desc_contact_us_body =>
      'Please write down your thoughts here to help us make the game better.';

  @override
  String get error_feedback_empty => 'Feedback content cannot be empty!';

  @override
  String get email_subject_feedback => 'Lianlian Shiguang - Player Feedback';

  @override
  String get msg_email_app_not_found_copied =>
      'Cannot open mail app automatically. Official email address has been copied to clipboard!';

  @override
  String get title_contact_us => 'Contact Us';

  @override
  String get desc_contact_us =>
      'We value your suggestions!\nPlease write down your thoughts here to help us make the game better.';

  @override
  String get hint_enter_feedback => 'Please enter your feedback here...';

  @override
  String get action_send_via_email => 'Send via Email';

  @override
  String get error_email_password_empty =>
      'Email and password cannot be empty!';

  @override
  String get auth_error_default => 'An error occurred, please try again later.';

  @override
  String get auth_error_user_not_found =>
      'Email not found, please register first!';

  @override
  String get auth_error_wrong_password => 'Wrong password, please try again!';

  @override
  String get auth_error_email_in_use =>
      'This email is already registered! Please log in directly.';

  @override
  String get auth_error_weak_password =>
      'Password is too weak, please enter at least 6 characters!';

  @override
  String get auth_error_invalid_email => 'Invalid email format!';

  @override
  String get title_welcome_back => 'Welcome back';

  @override
  String get title_register_account => 'Register exclusive account';

  @override
  String get label_email => 'Email';

  @override
  String get label_password => 'Password';

  @override
  String get action_login => 'Log in';

  @override
  String get action_register => 'Register';

  @override
  String get prompt_no_account =>
      'Don\'t have an account yet? Click here to register';

  @override
  String get prompt_has_account =>
      'Already have an account? Click here to log in';

  @override
  String get error_nickname_empty => 'Nickname cannot be empty!';

  @override
  String get profile_saved_success => 'Profile saved!';

  @override
  String get error_id_empty => 'ID cannot be empty!';

  @override
  String get error_id_too_long => 'ID length cannot exceed 10 characters!';

  @override
  String get error_id_already_used =>
      'This ID is already in use, please choose another one!';

  @override
  String profile_save_failed(String error) {
    return 'Save failed: $error';
  }

  @override
  String get draft_saved_success_msg =>
      'Got it! Saved in drafts for you, you can come back and edit anytime!';

  @override
  String get dialog_reminder_title => 'Reminder';

  @override
  String get warning_id_not_edited =>
      'The exclusive ID hasn\'t been edited yet. Are you sure you want to save now?';

  @override
  String get action_continue_editing => 'Continue editing';

  @override
  String get action_edit_later => 'Edit later';

  @override
  String get action_edit_later_short => 'Edit later';

  @override
  String get action_cancel_changes => 'Cancel changes';

  @override
  String get error_birthdate_locked =>
      'Birthdate has been set and cannot be changed!';

  @override
  String get action_select_avatar => 'Select avatar';

  @override
  String get action_choose_from_gallery => 'Choose from gallery';

  @override
  String get title_adjust_avatar => 'Adjust your avatar';

  @override
  String get avatar_updated_success => 'Avatar updated for you';

  @override
  String get title_create_profile => 'Create your profile';

  @override
  String get title_edit_profile => 'Edit profile';

  @override
  String get label_your_nickname => 'Your nickname';

  @override
  String get label_player_exclusive_id => 'Player exclusive ID';

  @override
  String get msg_id_locked => 'ID is locked and cannot be changed again.';

  @override
  String get msg_id_change_chance =>
      'You have one free chance to change your ID.';

  @override
  String get action_select_birthdate => 'Please select a birthdate';

  @override
  String label_birthdate(String date) {
    return 'Birthdate: $date';
  }

  @override
  String get msg_birthdate_immutable => 'Birthday cannot be changed once set';

  @override
  String get action_start_journey => 'Start the journey';

  @override
  String get action_add_image => 'Add image';

  @override
  String moment_like_self(String nickname) {
    return '$nickname liked your post!';
  }

  @override
  String moment_like_other(String nickname, String authorName) {
    return '$nickname thinks $authorName is charming and left a like!';
  }

  @override
  String get task_social_tour_complete =>
      'Social Tour task completed! Remember to claim your flowers!';

  @override
  String get wall_title_shiguang => 'ShiGuang Wall';

  @override
  String get wall_tab_explore => 'Explore';

  @override
  String get wall_tab_exclusive => 'Exclusive';

  @override
  String get more_options => 'More Options';

  @override
  String get delete_warning => 'Once deleted, the post cannot be recovered';

  @override
  String get delete_success => 'Deleted successfully';

  @override
  String get notification_new_comment => 'New Comment!';

  @override
  String notification_like_from_sender(String senderName) {
    return '$senderName liked your post!';
  }

  @override
  String get empty_public_moments_prompt =>
      'It\'s empty here right now,\ngo publish your first public post!';

  @override
  String get empty_private_moments_prompt =>
      'No moments in your circle yet,\ngo create memories with him!';

  @override
  String get profile_archived_or_deleted_message =>
      'This soul file has been archived by the creator, set to private, or has vanished into the torrent of time...\n\nPerhaps in a parallel universe, you will have the chance to meet again.';

  @override
  String get leave_silently => 'Leave silently';

  @override
  String get character_post_schedule => 'Character Post Schedule';

  @override
  String get creator_self => 'Creator (Self)';

  @override
  String get post_identity_prompt => 'Which identity are you posting as today?';

  @override
  String get identity_creator => 'Creator Identity';

  @override
  String get identity_character => 'Character Identity';

  @override
  String get decide_post_time_prompt => 'Help them decide the posting time!';

  @override
  String get auto_post_schedule_hint =>
      'Once enabled, daily posts will be published automatically at the specified time\n( Pro-tip: Set non-hourly times to make it look more human!)';

  @override
  String get no_characters_created_yet =>
      'You haven\'t created any characters yet!';

  @override
  String time_hour(String hour) {
    return '$hour o\'clock';
  }

  @override
  String time_minute(String minute) {
    return '$minute min';
  }

  @override
  String get empty_public_moments_short => 'No public posts yet';

  @override
  String get empty_private_moments_short => 'The circle is still quiet';

  @override
  String get my_created_characters => 'My Created Characters';

  @override
  String get no_characters_yet => 'No characters created yet';

  @override
  String play_count_display(int count) {
    return 'Play count: $count';
  }

  @override
  String care_calendar_title(String characterName) {
    return '$characterName\'s Care Calendar';
  }

  @override
  String get care_calendar_greeting => 'How are you feeling today?';

  @override
  String get care_calendar_save_btn => 'Save record, let him care for you';

  @override
  String get care_calendar_delete_confirm => 'Delete this record?';

  @override
  String care_calendar_save_success(String characterName) {
    return '$characterName: \"I\'ve noted it down. It\'s been tough for you lately. I will always be right here by your side.\"';
  }

  @override
  String get daily_gift_success => 'Successfully claimed daily gift!';

  @override
  String get check_in_fail_network =>
      'Check-in failed, please check your network connection';

  @override
  String task_completed(String taskName) {
    return 'Task completed: $taskName';
  }

  @override
  String task_reward_claimed(String taskName, String rewardAmount) {
    return 'Successfully claimed $rewardAmount Flowers for \"$taskName\"!';
  }

  @override
  String claim_failed_error(String e) {
    return 'Claim failed: $e';
  }

  @override
  String get tab_heartbeat_diary => 'Heartbeat Diary';

  @override
  String get tab_daily_chit_chat => 'Daily Chit Chat';

  @override
  String get task_desc_chat_3_times =>
      'Chat with a character 3 times in Daily Mode';

  @override
  String get tab_story_progression => 'Story Progression';

  @override
  String get task_desc_story_1_time => 'Complete 1 story mode interaction';

  @override
  String get tab_social_tour => 'Social Tour';

  @override
  String get task_like_three_moments => 'Like 3 Moments to get Leaves';

  @override
  String get btn_claimed => 'Claimed';

  @override
  String get btn_claim => 'Claim';

  @override
  String get btn_incomplete => 'Incomplete';

  @override
  String get network_unstable_retry =>
      'Unstable network connection, please try again later';

  @override
  String get title_time_travel => 'Time Travel';

  @override
  String get select_chat_mode => 'Select Chat Mode';

  @override
  String get mode_chat => 'Chat';

  @override
  String get mode_daily_desc => 'Casual chat to maintain your bond';

  @override
  String get mode_story_desc =>
      'Dive deep into the story for an immersive experience';

  @override
  String get greeting_hello => 'Hello!';

  @override
  String get greeting_default_daily => 'Looking for me?';

  @override
  String get title_personal_homepage => 'Personal Homepage';

  @override
  String get title_time_letters => 'Time Letters';

  @override
  String get status_signed_in_today => 'Signed in today';

  @override
  String get status_signing_in => 'Signing in...';

  @override
  String get status_daily_sign_in => 'Daily Sign-in (+10 Flowers)';

  @override
  String get toast_id_copied => 'ID copied!';

  @override
  String get hint_click_avatar_to_edit => 'Click avatar to edit profile';

  @override
  String get title_my_friends => 'My Friends';

  @override
  String get action_show_all => 'Show All';

  @override
  String get empty_no_characters_created =>
      'You haven\'t created any characters yet.';

  @override
  String get common_close => 'Close';

  @override
  String get search_companion_title => 'Search ShiGuang Companion';

  @override
  String get search_name_placeholder => 'Enter his name...';

  @override
  String get search_no_match_hint => 'Character not found. Try another name?';

  @override
  String character_info_full(String age, String occupation) {
    return '$age yrs | $occupation';
  }

  @override
  String character_info_age_only(String age) {
    return '$age yrs';
  }

  @override
  String get empty_state_warmth =>
      'The lingering warmth of time and space remains here...';

  @override
  String get error_login_required_add_friend =>
      'Please log in first to add friends!';

  @override
  String get dialog_title_remove_friend => 'Confirm Remove Friend';

  @override
  String dialog_msg_remove_friend(String characterName) {
    return 'Are you sure you want to remove $characterName from your friend list?';
  }

  @override
  String get action_remove => 'Remove';

  @override
  String snackbar_friend_removed(String characterName) {
    return 'Removed $characterName from friends';
  }

  @override
  String get action_remove_friend => 'Remove Friend';

  @override
  String get dialog_title_block => 'Confirm Block';

  @override
  String dialog_msg_block(String characterName) {
    return 'Once blocked, you will no longer see any information about $characterName. Are you sure you want to block them?';
  }

  @override
  String snackbar_blocked(String characterName) {
    return 'Blocked $characterName';
  }

  @override
  String get action_block_character => 'Block this character';

  @override
  String dialog_title_report(String characterName) {
    return 'Report $characterName';
  }

  @override
  String get input_hint_report_reason =>
      'Please enter the reason for reporting...';

  @override
  String get action_submit => 'Submit';

  @override
  String get snackbar_report_success =>
      'Thank you for your report, we will review it as soon as possible.';

  @override
  String get snackbar_report_fail =>
      'Submission failed, please try again later';

  @override
  String get action_report_character => 'Report this character';

  @override
  String get title_meet_him => 'Meet Your Crush';

  @override
  String text_character_count(int count) {
    return 'Character count: $count';
  }

  @override
  String get msg_no_more_encounters_today =>
      'That\'s all for today\'s encounters!';

  @override
  String get msg_check_new_encounters =>
      'Check back to see if there are new encounters!';

  @override
  String get action_refresh => 'Refresh';

  @override
  String get tab_friends => 'Friends';

  @override
  String get msg_mysterious_profile =>
      'This person is very mysterious and left nothing behind...';

  @override
  String text_age_and_identities(String age, String identities) {
    return '$age yrs | $identities';
  }

  @override
  String get snackbar_operation_failed =>
      'Operation failed, please try again later';

  @override
  String get action_view_translation => 'View Translation';

  @override
  String get label_translation_result => 'Translation Result:';

  @override
  String get errorWebPageUnavailable =>
      'Temporarily unable to open the webpage, please try again later';

  @override
  String get resetAppearanceTitle => 'Reset appearance?';

  @override
  String get resetAppearanceWarning =>
      'This will remove your carefully selected background image and colors!';

  @override
  String get appearanceRestored => 'Restored to default appearance';

  @override
  String get confirmReset => 'Confirm Reset';

  @override
  String get resetToDefaultAppearance => 'Restore default appearance';

  @override
  String get clearCustomSettings =>
      'Clear all custom colors and background images';

  @override
  String get contactUs => 'Contact Us';

  @override
  String get contactDescription =>
      'Feel free to share your thoughts or report any bugs';

  @override
  String get vibrationHapticTitle => 'Heartbeat Haptic Feedback';

  @override
  String get vibrationHapticDescription =>
      'Triggers phone vibration when affection level changes significantly';

  @override
  String get splash_loading_universe =>
      'Awakening the universe of Love in Time...';

  @override
  String get shop_title => 'Flower Shop';

  @override
  String get shop_current_points_label => 'Current Flower Points';

  @override
  String get shop_tab_top_up => 'Top Up Points';

  @override
  String get shop_tab_history => 'Transaction History';

  @override
  String get shop_empty_history => 'No flower records yet!';

  @override
  String get shop_unknown_item => 'Unknown Item';

  @override
  String get shop_first_purchase_bonus => 'First +100%';

  @override
  String get story_summary_title => 'Our Story';

  @override
  String get story_summary_empty_content => 'Summary content is empty.';

  @override
  String get story_summary_deleted_toast => 'Removed this memory';

  @override
  String story_summary_empty_list(String name) {
    return 'Your story hasn\'t started yet...\nChat more and let $name\nwrite down your first memory!';
  }

  @override
  String get gallery_photo_edit_title => 'Edit Photo Settings';

  @override
  String get gallery_photo_edit_desc => 'Photo Name/Description';

  @override
  String get gallery_photo_edit_req =>
      'Unlock Affection Level (Set to 0 to make it an avatar)';

  @override
  String get reset_to_default => 'Reset to Default';

  @override
  String get reset_bg_title => 'Restore Default Background';

  @override
  String get reset_bg_content =>
      'Are you sure you want to cancel the exclusive photo and restore the default theme background?';

  @override
  String get reset_bg_success => 'Restored to default background';

  @override
  String get confirm_reset => 'Confirm Reset';

  @override
  String selectedMessagesCount(int count) {
    return 'Selected $count';
  }

  @override
  String get screenshotShare => 'Screenshot Share';

  @override
  String exclusiveMomentsWith(String name) {
    return 'Exclusive moments with $name';
  }

  @override
  String get downloadToUnlock =>
      'Download \'Lianlian ShiGuang\' to unlock exclusive romance';

  @override
  String get exclusiveMomentsGenerated => 'Exclusive moments generated';

  @override
  String get selectAgain => 'Select again';

  @override
  String get downloadAndShare => 'Download and share';

  @override
  String inviteToMeet(String name) {
    return 'Come to \'Lianlian ShiGuang\' and meet your $name!';
  }

  @override
  String get shop_log_monthly_card =>
      'Activated: Starlight Contract (Monthly Card Instant Points)';

  @override
  String shop_log_top_up_double(int points) {
    return 'Top-up: $points points (includes 100% first-purchase bonus)';
  }

  @override
  String shop_log_top_up_normal(int points) {
    return 'Top-up: $points pts';
  }

  @override
  String get shop_purchase_success_title => 'Purchase Successful!';

  @override
  String shop_purchase_success_body(int points) {
    return '$points Flower Points have been added.';
  }

  @override
  String get shop_purchase_success_double_bonus =>
      'Congratulations! You\'ve unlocked a 100% first-purchase bonus!';

  @override
  String get shop_purchase_awesome => 'Awesome';

  @override
  String get shop_purchase_failed_title => 'Purchase Canceled or Failed';

  @override
  String shop_purchase_failed_body(String errorCode) {
    return 'No charge was made.\n\n(Error Code: $errorCode)';
  }

  @override
  String get shop_monthly_card_name => '【Lianlian ShiGuang: Star Contract】';

  @override
  String shop_monthly_card_status_active(int days) {
    return 'Contract active: $days days remaining';
  }

  @override
  String get shop_monthly_card_status_inactive =>
      'Activate 30-day Starlight bonus rewards now';

  @override
  String get shop_monthly_card_limit_reached => 'Limit reached';

  @override
  String get shop_monthly_card_promo_desc =>
      'Get 250 Flowers instantly, claim 10 Flowers daily';

  @override
  String get task_monthly_title => 'Star Contract: Daily Privilege';

  @override
  String get task_monthly_locked => 'Locked';

  @override
  String get task_monthly_subtitle_active =>
      'Monthly Card exclusive benefits distributed ';

  @override
  String get task_monthly_subtitle_inactive =>
      'Unlock 【Star Contract】 Monthly Card to open this task ';

  @override
  String get task_monthly_log_name => 'Monthly Card Daily Privilege';

  @override
  String get profile_id_locked => 'Exclusive ID locked';

  @override
  String get profile_copy_id => 'Click to copy ID';

  @override
  String get referral_log_newbie_reward => 'Star Invitation: Newbie Reward';

  @override
  String get referral_log_inviter_reward =>
      'Star Invitation: Friend Milestone Reward';

  @override
  String get referral_success_title => 'Star Invitation Unlocked!';

  @override
  String get referral_success_content =>
      'Congratulations! You have successfully chatted deeply with a character for 15 lines!\n\n\'Newbie Reward: 50 Points\' has been delivered to your account, and your friend has also received a 50-point reward simultaneously!';

  @override
  String get profile_referral_title => 'Star Invitation';

  @override
  String get profile_referral_hint => 'Enter friend\'s invitation code';

  @override
  String get profile_referral_bind_btn => 'Link';

  @override
  String profile_referral_pending(Object id) {
    return 'Accepted invitation from player $id\nGo chat with a character for 15 lines to unlock 50 Flower Points!';
  }

  @override
  String get profile_referral_err_self =>
      'You cannot enter your own invitation code!';

  @override
  String get profile_referral_err_duplicate =>
      'You have already linked an invitation code!';

  @override
  String get profile_referral_err_not_found =>
      'Player not found. Please check the invitation code!';

  @override
  String get profile_referral_success =>
      'Linked successfully! Go chat with the characters now!';

  @override
  String get profile_referral_err_expired =>
      'Sorry, newbie invitation codes must be linked within 3 days of registration!';

  @override
  String profile_share_message(String character, String code) {
    return 'I\'ve started a heart-fluttering journey with $character in \'Lianlian ShiGuang\'! Download the app now and enter my Star Invitation Code: 【$code】 on your profile page. Both of us will get 50 Flowers for free!\n\nDownload link:\nhttps://lianlianshiguang.web.app/download/';
  }

  @override
  String get chat_levelup_share_btn =>
      'Show off this heart-fluttering moment to friends';

  @override
  String profile_my_invite_code_with_char(String character) {
    return 'My exclusive invite code (Current favorite: $character)';
  }

  @override
  String get profile_send_invite_btn => 'Send Star Invitation to friends';

  @override
  String get profile_fallback_character => 'Favorite Character';

  @override
  String get profile_copy_success => 'Invitation code copied to clipboard!';

  @override
  String get profile_referral_rule_title => 'Star Invitation Rules';

  @override
  String get profile_referral_rule_receiver =>
      'After linking, simply chat with any favorite character for 15 lines, and both you and your inviter will receive a 50 Flowers reward at the same time!\n\nNote: Please enter the invitation code within 3 days of account registration to be valid.';

  @override
  String get profile_referral_rule_inviter =>
      'Invite new friends to download and enter your invitation code. Once they complete the linking within 3 days of registration and chat with any character for 15 lines, both of you will receive a 50 Flowers reward simultaneously!';

  @override
  String get error_user_not_found => 'User not found, please log in again';

  @override
  String get error_id_taken =>
      'This ID is already taken, please choose another one!';

  @override
  String get error_id_taken_short => 'This ID is already taken!';

  @override
  String get shop_restocking => 'The shop is restocking...';

  @override
  String get shop_preview_mode => 'Currently in Shop Preview Mode';

  @override
  String get friendlyReminderTitle => 'Friendly Reminder';

  @override
  String get editProfileHint =>
      'Sure! If you want to edit your profile, please click on \'Shiguang Profile\' inside the cloud in the bottom-left corner to fill it out!';

  @override
  String get starlightContractTitle => 'Starlight Contract Activated';

  @override
  String get dailyLimitReachedPrefix => 'Today\'s limit has been used up!\n\n';

  @override
  String get monthlyPassExhausted =>
      'Your Monthly Pass limit has been exhausted.';

  @override
  String get subscribeMonthlyPassPrompt =>
      'Subscribe to 【Lianlian Monthly Pass】 to enjoy 20 regenerate opportunities daily, making every response of his closer to your heart.';

  @override
  String get goToSubscribeButton => 'Go to Subscribe';

  @override
  String get profileUpdatedSuccess => 'Shiguang Profile updated!';

  @override
  String get continueChatTitle => 'Continue Chat';

  @override
  String continueChatCostWarning(int cost) {
    return 'Letting him continue will consume $cost Flowers\nAre you sure you want to continue?';
  }

  @override
  String get dontShowAgainToday => 'Don\'t show again today';

  @override
  String get confirmContinue => 'Confirm';

  @override
  String get hiddenPromptContinue => 'Please continue';

  @override
  String confirmDeleteMessagesTitle(int count) {
    return 'Are you sure you want to delete these $count messages?';
  }

  @override
  String regenerateButtonLabel(int current, int max) {
    return 'Regenerate ($current/$max)';
  }

  @override
  String get systemPreparingWait =>
      'The system is still preparing, please wait...';

  @override
  String get noMessagesToRegenerate =>
      'There are currently no messages that can be regenerated!';

  @override
  String get continueButton => 'Continue';

  @override
  String get creatorExclusive => 'Creator Exclusive';

  @override
  String ageAndOccupation(String age, String occupation) {
    return '$age y/o | $occupation';
  }

  @override
  String get likesLabel => 'Likes';

  @override
  String get dislikesLabel => 'Dislikes';

  @override
  String birthdayLabel(String birthday) {
    return 'Birthday: $birthday';
  }

  @override
  String heightLabel(String height) {
    return 'Height: $height cm';
  }

  @override
  String get backgroundStoryLabel => 'Background Story';

  @override
  String get noneLabel => 'None';

  @override
  String flowerPointsCount(String points) {
    return '$points Flowers';
  }

  @override
  String get passGuideTitle => 'Why do I need a Monthly Pass?';

  @override
  String get passGuideRegenerateTitle => 'Why do you need \'Regenerate\'?';

  @override
  String get passGuideRegenerateContent =>
      'AI can sometimes act like a clueless block of wood. When you encounter an unsatisfying response, just press \'Regenerate\' to turn back time! You can make him rethink his words until he says that perfect line that makes your heart race.';

  @override
  String get passGuideAffectionTitle => 'What is the use of Affection Boost?';

  @override
  String get passGuideAffectionContent =>
      'In the game, Affection is the only key to unlocking a character\'s \'deepest secrets\' and \'intimate private photos\'. A 20% boost allows you to walk into the depths of his heart faster than anyone else.';

  @override
  String get passGuideUnlockButton => 'Close';

  @override
  String get pleaseWait => 'Please wait';

  @override
  String get createNewProfileTitle => 'Create New Shiguang Profile';

  @override
  String get editProfileTitle => 'Edit Shiguang Profile';

  @override
  String get profileEditDescription =>
      'Create different personas to let him know a different you in parallel universes!';

  @override
  String get profileNameLabel => 'Profile Name (Only visible to yourself)';

  @override
  String get profileNameHint => 'e.g., School Junior, Bossy Female CEO';

  @override
  String get profileNicknameLabel => 'Name / Nickname';

  @override
  String get profileNicknameHint => 'e.g., Sakura, President Li';

  @override
  String get profileHeightLabel => 'Height';

  @override
  String get profileHeightHint => 'e.g., 160cm';

  @override
  String get profileAppearanceLabel => 'Appearance';

  @override
  String get profileAppearanceHint =>
      'e.g., Long black hair, likes wearing dresses';

  @override
  String get profileOccupationLabel => 'Occupation';

  @override
  String get profileOccupationHint => 'e.g., Freelance Artist';

  @override
  String get profileIntroLabel => 'Personality & Self-Introduction';

  @override
  String get profileIntroHint => 'e.g., A bit clumsy, loves eating sweets...';

  @override
  String get profileNameEmptyWarning => 'Please give this profile a name!';

  @override
  String profileSaveError(String error) {
    return 'Failed to save: $error';
  }

  @override
  String get saveProfileButton => 'Save Profile';

  @override
  String get fillLaterButton => 'Fill Out Later';

  @override
  String get exclusiveProfileTitle => 'Exclusive Shiguang Profile';

  @override
  String get profileSelectionDescription =>
      'Select the persona you want to use to interact with him (shared list per character, up to 10)';

  @override
  String profileSwitchError(String error) {
    return 'Failed to switch: $error';
  }

  @override
  String get unnamedProfile => 'Unnamed Profile';

  @override
  String get noOccupationYet => 'No occupation filled yet';

  @override
  String get createNewProfileButton => 'Create New Shiguang Profile';

  @override
  String snackbar_friend_added(String characterName) {
    return '$characterName has been added as a friend';
  }

  @override
  String reward_points_added(Object amount) {
    return '+$amount Flowers';
  }

  @override
  String get task_reward_already_claimed =>
      'This task reward has already been claimed today';

  @override
  String get do_not_show_again_today => 'Don\'t show again today';

  @override
  String add_friend_success(String characterName) {
    return 'Successfully added $characterName as a friend!';
  }

  @override
  String get chat_menu_aboutus => 'About Us';

  @override
  String get about_us_empty_hint =>
      'Add important memories / storylines in the top-right corner\nto move forward together hand in hand';

  @override
  String get about_us_limit_error =>
      'Exclusive memories have reached the limit of 10. Please delete old memories first!';

  @override
  String get about_us_add_title => 'Add Exclusive Memory';

  @override
  String get about_us_field_title => 'Title';

  @override
  String get about_us_hint_title => 'e.g., First Encounter';

  @override
  String get about_us_field_subtitle => 'Subtitle';

  @override
  String get about_us_hint_subtitle => 'e.g., Early Summer 2025';

  @override
  String get about_us_field_content => 'Content';

  @override
  String get about_us_hint_content =>
      'Write down your important storylines or promises...';

  @override
  String get about_us_add_button => 'Add';

  @override
  String get about_us_delete_tooltip => 'Delete this memory';

  @override
  String get about_us_delete_title => 'Delete Memory';

  @override
  String get about_us_delete_confirm =>
      'Are you sure you want to delete this memory? It cannot be recovered once deleted!';

  @override
  String get about_us_delete_success => 'Memory deleted';

  @override
  String get pack_first_meet => 'First Encounter Pack';

  @override
  String get pack_crush => 'Ambiguous Romance Pack';

  @override
  String get pack_heartbeat => 'Heart-Fluttering Pack';

  @override
  String get pack_passionate => 'Passionate Love Pack';

  @override
  String get pack_soulmate => 'Soulmate Pack';

  @override
  String get pack_waiting => 'Waiting for You Pack';

  @override
  String get pack_trust => 'Trust & Reliance Pack';

  @override
  String get pack_iloveyou => 'I Love You Pack';

  @override
  String get pack_honeymoon => 'Honeymoon Pack';

  @override
  String get pack_promise => 'Commitment Pack';

  @override
  String get pack_companion => 'Companionship Pack';

  @override
  String get pack_deep_love => 'Deep Love Pack';

  @override
  String get pack_long_lasting => 'Everlasting Pack';

  @override
  String get pack_the_one => 'The Only One Pack';

  @override
  String get pack_beloved => 'Dearest Love Pack';

  @override
  String get pack_lifetime => 'Lifetime Devotion Pack';

  @override
  String get pack_vow => 'Sacred Vow Pack';

  @override
  String get pack_eternal => 'Eternal Lovers Pack';

  @override
  String get pack_exclusive => 'Exclusive Pack';

  @override
  String get monthly_privilege_reroll_title =>
      'Unlock Exclusive \'Regenerate\'';

  @override
  String get monthly_privilege_reroll_desc =>
      'Up to 20 reroll opportunities daily, until he says the words you want to hear most!';

  @override
  String get monthly_privilege_affinity_title => 'Rapid Affection Boost';

  @override
  String get monthly_privilege_affinity_desc =>
      'Get a 20% bonus on interaction affection points to unlock exclusive private photos and easter eggs faster!';

  @override
  String get monthly_manual_button => 'Why do I need a Monthly Pass?';

  @override
  String get nav_encounter => 'Encounter';

  @override
  String get nav_moments => 'Moments';

  @override
  String get birthday_dialog_title => 'Birthday Surprise';

  @override
  String get birthday_dialog_content =>
      'Today is your exclusive anniversary!\n\nPlease accept this gift:\nAll chats today are C.O.M.P.L.E.T.E.L.Y F.R.E.E!';

  @override
  String get birthday_dialog_button => 'Start a Romantic Day';

  @override
  String get about_us_edit_title => 'Edit Memory';

  @override
  String get about_us_edit_confirm => 'Confirm Edit';

  @override
  String get save => 'Save';

  @override
  String get openSourceLicenses => 'Open Source Licenses';

  @override
  String get openSourceLicensesDescription =>
      'View third-party open-source software licenses';

  @override
  String get call_login_title => 'Login Required';

  @override
  String get call_login_content =>
      'Log in now to unlock the exclusive voice call feature!';

  @override
  String get cancel_later => 'Maybe Later';

  @override
  String get go_to_login => 'Go to Login';

  @override
  String get easter_egg_title => 'Hidden Easter Egg Discovered';

  @override
  String easter_egg_content(String title) {
    return 'You have triggered \'$title\'.\n\nWould you like to use this special storyline?';
  }

  @override
  String get easter_egg_cancel => 'Do Not Use';

  @override
  String get easter_egg_confirm => 'Use Easter Egg';

  @override
  String get common_update_success => 'Updated successfully';

  @override
  String get common_update_failed_try_again =>
      'Update failed. Please try again later';

  @override
  String get no_voice_available => 'No voice clip available yet';

  @override
  String get gift_insufficient_title => 'Insufficient Balance';

  @override
  String get gift_insufficient_prompt =>
      'Would you like to go get more Fanhua Coins?';

  @override
  String get not_now => 'Not Now';

  @override
  String get go_to_get => 'Go to Get';

  @override
  String get status_published => 'Published';

  @override
  String get monthly_card_success_title => 'Premium Monthly Pass Unlocked!';

  @override
  String get monthly_card_success_subtitle =>
      'Thank you for subscribing! Your exclusive privileges are now active:';

  @override
  String get monthly_card_perk_1 => 'Instantly receive 250 Time Flowers';

  @override
  String get monthly_card_perk_2 =>
      'Claim an extra 10 Time Flowers upon daily login';

  @override
  String get monthly_card_perk_3 =>
      'Unlock the exclusive interaction cap for affection points';

  @override
  String get monthly_card_start_perks => 'Start Enjoying Perks';

  @override
  String get tip_post_like => 'After liking, you can view it in\nLiked Content';

  @override
  String get tip_post_bookmark =>
      'After bookmarking, you can view it in\n\"My Bookmarks\"';

  @override
  String get tip_time_echoes =>
      'After leaving your experience\nfloating comments will appear during search';

  @override
  String get tip_call_memory =>
      'Voice recordings bookmarked after calls\nwill be right here!';

  @override
  String get tip_chat_notifications =>
      'Right here you can\nview new notifications';

  @override
  String get tip_moments_wall_menu => 'Tap here to\nschedule character posts';

  @override
  String get forgot_password => 'Forgot Password?';

  @override
  String get forgot_password_empty_email =>
      'Please enter your email first, then click Forgot Password';

  @override
  String get forgot_password_email_sent =>
      'Password reset email has been sent. Please check your inbox';

  @override
  String get forgot_password_error_default =>
      'Failed to send password reset email. Please try again later';

  @override
  String get forgot_password_error_invalid_email => 'Invalid email format';

  @override
  String get forgot_password_error_user_not_found =>
      'No account found with this email';

  @override
  String forgot_password_error_with_message(String error) {
    return 'Failed to send password reset email: $error';
  }

  @override
  String get terms_not_accepted_toast =>
      'Please read and agree to the Terms of Service and Community Guidelines first';

  @override
  String get terms_content =>
      'Welcome to Lian Lian Shi Guang.\n\nBefore using this service, you must agree to comply with these Terms of Service and Community Guidelines.\n\nYou must not upload, create, publish, or transmit any content that is illegal, infringing, pornographic, nude, violent, hateful, harassing, abusive, fraudulent, spam, or otherwise objectionable, offensive, or harmful to the rights of others.\n\nLian Lian Shi Guang enforces a zero-tolerance policy against inappropriate content and abusive behavior. If a user violates these guidelines, we may remove the relevant content, restrict features, or suspend/terminate the account.\n\nUsers can report inappropriate content or abusive users through the built-in reporting and blocking features within the App.';

  @override
  String get community_rules_title => 'Community Guidelines';

  @override
  String get community_rules_content =>
      'Lian Lian Shi Guang aims to provide a safe, friendly, and respectful interactive environment for creators and users.\n\nWe do not allow the following content or behaviors:\n1. Pornography, nudity, or inappropriate sexually suggestive content\n2. Harassment, abuse, bullying, or threatening others\n3. Hate speech, discrimination, or inciting violence\n4. Gory, violent, or dangerous behavioral content\n5. Infringement of others\' copyright, portrait rights, or other rights\n6. Spam, scams, or malicious activities\n7. Other objectionable content or content unsuitable for public display\n\nUsers can report inappropriate content and block abusive users. Once blocked, that user\'s content will no longer be displayed on your screen.';

  @override
  String get block_self_error => 'You cannot block your own content';

  @override
  String get block_user_title => 'Block this user?';

  @override
  String get block_user_content =>
      'Once blocked, you will no longer see content published by this user.\nWe will also be notified and will conduct a review.';

  @override
  String get block_user_success =>
      'User blocked successfully. Related content has been removed from your Moments Wall';

  @override
  String get block_user_failed =>
      'Failed to block user. Please try again later';

  @override
  String get terms_checkbox_read_agree => 'I have read and agree to the';

  @override
  String get terms_checkbox_terms => '\"Terms of Service\"';

  @override
  String get terms_checkbox_and => 'and';

  @override
  String get terms_checkbox_rules => '\"Community Guidelines\"';

  @override
  String get hidden_moments => 'Hidden Moments';

  @override
  String get hide_moment_title => 'Hide this Moment?';

  @override
  String get hide_moment_content =>
      'Once hidden, this post will no longer appear on your Moments Wall.';

  @override
  String get hide => 'Hide';

  @override
  String get hide_moment_success => 'Moment hidden successfully';

  @override
  String get hide_moment_failed => 'Failed to hide. Please try again later';

  @override
  String get block_character_not_found =>
      'Character data not found. Unable to block';

  @override
  String get block_character_title => 'Block this character?';

  @override
  String block_character_content(String authorName) {
    return 'Once blocked, you will no longer see moments published by \"$authorName\". If this content violates guidelines, we will also be notified and conduct a review.';
  }

  @override
  String block_character_success(String authorName) {
    return '\"$authorName\" blocked successfully. Related moments have been hidden';
  }

  @override
  String get block_character_failed =>
      'Failed to block. Please try again later';

  @override
  String get hidden_moments_title => 'Hidden Moments';

  @override
  String get hidden_moments_empty => 'No hidden moments at the moment';

  @override
  String get hidden_moments_load_failed => 'Failed to load hidden moments';

  @override
  String get hidden_moment_unknown_author => 'Unknown Character';

  @override
  String get hidden_moment_no_preview =>
      'There is no previewable content for this moment';

  @override
  String get unhide_moment_title => 'Unhide this Moment?';

  @override
  String get unhide_moment_content =>
      'Once unhidden, if this post still exists, it may appear on your Moments Wall again in the future.';

  @override
  String get unhide_moment_action => 'Unhide';

  @override
  String get unhide_moment_success => 'Unhidden successfully';

  @override
  String get report_moment_title => 'Report this Moment';

  @override
  String get report_moment_content =>
      'Are you sure you want to report this moment to the management team? Malicious content will be hidden or deleted.';

  @override
  String get report_confirm_button => 'Confirm Report';

  @override
  String get report_success_message =>
      'We have received your report. The review team will investigate and handle it as soon as possible.';

  @override
  String get accountDeletionSubmittedTitle =>
      'Account Deletion Request Submitted';

  @override
  String get accountDeletionSubmittedContent =>
      'Got it! We will hold a 3-day grace period for your account.\n\nIf you wish to cancel the deletion, simply log in again within this period to restore your account.';

  @override
  String get restoreAccountDialogTitle => 'Account Deletion Request';

  @override
  String get restoreAccountDialogContent =>
      'Your account is currently pending deletion.\n\nIf you proceed with logging in, the deletion request will be canceled and your account will be restored.';

  @override
  String get cancelLoginButton => 'Cancel Login';

  @override
  String get restoreAccountButton => 'Restore Account';

  @override
  String get voice_preview => 'Play Voice';

  @override
  String get voice_preview_failed => 'Failed to play voice';

  @override
  String get characterBannerSectionTitle => 'Character Homepage Banner';

  @override
  String get characterBannerDescription => 'Banner Description';

  @override
  String get characterBannerRemove => 'Remove';

  @override
  String get characterBannerSelect => 'Select Banner Image';

  @override
  String get characterBannerChange => 'Change Banner Image';

  @override
  String get characterBannerSpecs =>
      'Recommended ratio 16:9, recommended resolution 1920 × 1080';

  @override
  String get characterBannerDefaultHint =>
      'If unset, the homepage will automatically use the character\'s main avatar.';

  @override
  String get characterBannerHelpContent =>
      'The banner displays in the large horizontal section on the character\'s homepage.\n\nIt is recommended to use a 16:9 horizontal image, such as 1920 × 1080.\n\nPlease place main subjects and faces near the center to avoid cropping on different phone screen sizes.\n\nIf no banner is set, the system will automatically fall back to the character\'s main avatar.';

  @override
  String get first_meeting_title => 'First Encounter';

  @override
  String get common_delete_network_failed =>
      'Deletion failed. Please check your network connection and try again';

  @override
  String get common_operation_failed_retry =>
      'Operation failed. Please try again later';

  @override
  String exclusive_photo_number(int number) {
    return 'Exclusive Photo $number';
  }

  @override
  String get unlock_after_affection_increase =>
      'Unlock after increasing Affection Level';

  @override
  String get first_meeting_empty => 'First encounter, yet to begin...';

  @override
  String photo_load_failed(String error) {
    return 'Failed to load photo: $error';
  }

  @override
  String get add_friend_failed_retry =>
      'Failed to add friend. Please try again later.';

  @override
  String get remove_friend => 'Remove Friend';

  @override
  String get report_character => 'Report Character';

  @override
  String get block_character => 'Block Character';

  @override
  String get daily_encounter => 'Daily Encounter';

  @override
  String get discovery_hall => 'Discovery Hall';

  @override
  String get latest_recommendation => 'Latest Recommendations';

  @override
  String get popular_ranking => 'Popularity Ranking';

  @override
  String get character_features => 'Character Traits';

  @override
  String get featured_new_star => 'Shining New Star · Featured Recommendation';

  @override
  String get recently_added_characters => 'Recently Added Characters';

  @override
  String get no_tag_data => 'No tag data available at the moment~';

  @override
  String get no_character_with_tag => 'No characters found with this tag';

  @override
  String get voice_search_failed_retry =>
      'Voice search failed. Please try again';

  @override
  String get voice_search_incomplete_retry =>
      'Voice search incomplete. Please try again later';

  @override
  String get voice_data_incomplete => 'Voice data is incomplete';

  @override
  String get voice_generation_failed_retry =>
      'Voice generation failed. Please try again later';

  @override
  String get voice_playback_failed_retry =>
      'Voice playback failed. Please try again';

  @override
  String get selected_voice_data_incomplete =>
      'Selected voice data is incomplete';

  @override
  String get private_voice_user_not_found =>
      'User not found. Unable to update private character voice';

  @override
  String get voice_selected_character_save_failed =>
      'Voice selected, but failed to save character data';

  @override
  String get voice_binding_failed => 'Voice binding failed';

  @override
  String get play_voice_tooltip => 'Play Voice';

  @override
  String get avatar_label => 'Avatar';

  @override
  String get message_preview_image => '[Image]';

  @override
  String get message_preview_recording => '[Recording]';

  @override
  String get message_preview_voice => '[Voice Message]';

  @override
  String get send_failed_retry => 'Failed to send. Please try again later';

  @override
  String get media_upload_failed_retry =>
      'Media upload failed. Please try again';

  @override
  String get ai_thinking_too_long =>
      'He seems deep in thought. Please try again later...';

  @override
  String get ai_reply_in_progress =>
      'He is currently replying. Please wait a moment and do not resend';

  @override
  String get ai_response_blocked =>
      'His thoughts were interrupted. Try phrasing it more gently!';

  @override
  String get microphone_permission_required =>
      'Microphone permission is required to record';

  @override
  String get no_recording_to_send => 'No recording available to send';

  @override
  String get voice_uploading => 'Uploading voice message...';

  @override
  String get change_watermark_color => 'Change Watermark Color';

  @override
  String get other_party_typing => 'The other party is typing...';

  @override
  String get chat_input_hint => 'Please enter a message...';

  @override
  String get regenerate_sync_failed =>
      'Failed to sync regeneration count. Please try again';

  @override
  String get creator_public_works => 'Public Works';

  @override
  String get creator_received_likes => 'Likes Received';

  @override
  String get about_me => 'About Me';

  @override
  String get moment_input_hint => 'Share your thoughts...';

  @override
  String character_play_count(int count) {
    return 'Plays: $count';
  }

  @override
  String tag_page_title(String tag) {
    return 'Tag: #$tag';
  }

  @override
  String voice_preview_failed_detail(String code, String message) {
    return 'Voice preview failed: $code $message';
  }

  @override
  String messages_deleted_success(int count) {
    return 'Successfully deleted $count messages';
  }

  @override
  String creator_work_load_failed(String error) {
    return 'Failed to load works: $error';
  }

  @override
  String age_years_old(String age) {
    return '$age years old';
  }

  @override
  String deleteFailedMessage(String error) {
    return 'Deletion failed: $error';
  }

  @override
  String loadCharacterDataFailed(String error) {
    return 'Failed to load character data: $error';
  }

  @override
  String get draftAvatarLoadFailed => 'Failed to load draft avatar:';

  @override
  String get unnamedCreator => 'Unnamed Creator';

  @override
  String get profileNotYetFilled => 'Bio not yet filled in';

  @override
  String get reportImageSizeLimit => 'Image size cannot exceed 10 MB';

  @override
  String reportImageSelectFailed(String error) {
    return 'Failed to select report image: $error';
  }

  @override
  String get reportImageCannotSelect =>
      'Unable to select image. Please try again later';

  @override
  String get reportLoginRequired => 'Please log in before submitting a report';

  @override
  String get reportAnonymousPlayer => 'Anonymous Player';

  @override
  String get reportSendSuccess =>
      'Report submitted successfully. Thank you for your feedback!';

  @override
  String reportSendFailed(String error) {
    return 'Failed to send player report: $error';
  }

  @override
  String get reportNetworkFailed =>
      'Failed to send. Please check your network and try again';

  @override
  String get reportAttachImageLabel => 'Attach Image (Optional)';

  @override
  String get reportAttachImageHint =>
      'When reporting bugs or missing currency, attaching screenshots helps our team investigate faster.';

  @override
  String get reportOpeningAlbum => 'Opening photo album...';

  @override
  String get reportSelectFromAlbum => 'Select from Photo Album';

  @override
  String get reportSending => 'Submitting...';

  @override
  String get reportSubmit => 'Submit Report';

  @override
  String get reportRemoveImage => 'Remove Image';

  @override
  String get reportImageSelected => 'Image Selected';

  @override
  String get reportChangeImage => 'Change';

  @override
  String get reloadTranslation => 'Reload Translation';

  @override
  String get guideNotAvailableInLanguage =>
      'Play guide is not currently available in this language; displaying Traditional Chinese temporarily.';

  @override
  String get clearSearch => 'Clear Search';

  @override
  String get memoPermissionWarning =>
      'Notification permission is not enabled. The memo will be saved, but system reminders will not be shown.';

  @override
  String memoSavedWithNotification(String name) {
    return 'Memo saved! $name will remind you!';
  }

  @override
  String get memoSavedNoPermission =>
      'Memo saved, but notification permission is not enabled.';

  @override
  String memoUpdatedWithNotification(String name) {
    return 'Memo updated! $name will remind you!';
  }

  @override
  String get memoUpdatedNoPermission =>
      'Memo updated, but notification permission is not enabled.';

  @override
  String dataLoadError(String error) {
    return 'An error occurred while loading data: $error';
  }

  @override
  String loadFailed(String error) {
    return 'Loading failed: $error';
  }

  @override
  String get dateFormatMonthDay => 'MMM d';

  @override
  String get timeFormatHourMinute => 'HH:mm';

  @override
  String get likeFeedPrompt => 'Enjoying this moment? Send them some love!';

  @override
  String get saveFeedPocket => 'Tuck special moments quietly into your pocket.';

  @override
  String get newComment => 'New Comment';

  @override
  String get someFriend => 'A friend';

  @override
  String get myBackpackAndPrivileges => 'My Backpack & Privileges';

  @override
  String get currentRomanticBond => 'Current Romantic Bond Accumulated';

  @override
  String get physicalGiftBoxUnlockStatus => 'Physical Gift Box Unlock Status:';

  @override
  String get topLovePhysicalVipBox =>
      '[Top Beloved] Physical VIP Exclusive Gift Box';

  @override
  String get physicalGiftBoxContents =>
      'Includes: Handwritten Letter + Plush Doll + Official Thank-You Letter';

  @override
  String get modifyShippingAddress => 'Edit Shipping Address Information';

  @override
  String get addressUnlockedFillNow =>
      'Unlocked! Tap here to fill in shipping info';

  @override
  String get addressSuccessfullyRegistered =>
      'You have successfully registered your shipping address. We will prepare it for you soon!';

  @override
  String amountNeededForPhysicalPrize(String amount) {
    return 'NT\$ $amount more needed to unlock the physical grand prize!';
  }

  @override
  String get avatarFrameHint =>
      'Hint: Additional digital skins and avatar frames can be viewed and equipped in the Shop or Profile Settings.';

  @override
  String get closeButton => 'Close';

  @override
  String get physicalGiftBoxUnlockTitle =>
      '[Top Beloved] Physical Gift Box Unlocked';

  @override
  String get physicalGiftBoxUnlockThanks =>
      'Thank you for your ultimate devotion to Lian Lian Shi Guang!';

  @override
  String get physicalGiftBoxUnlockPrompt =>
      'Please fill out the following shipping details so we can send your handwritten letter and plush doll:';

  @override
  String get recipientRealName => 'Recipient\'s Real Name';

  @override
  String get contactPhone => 'Contact Phone Number';

  @override
  String get fullShippingAddress =>
      'Full Shipping Address (including Postal Code)';

  @override
  String get desiredCharacterDollName => 'Desired Character Doll Name';

  @override
  String get characterNameExample => 'E.g., Name of desired character';

  @override
  String get fillLater => 'Fill Out Later';

  @override
  String get fillCompleteAddressAndRoleHint =>
      'Please fill out all shipping info and your chosen character name!';

  @override
  String get shippingInfoSubmittedSuccess =>
      'Shipping info submitted successfully! Look forward to your physical surprise!';

  @override
  String get confirmSubmit => 'Confirm & Submit';

  @override
  String get aboutMe => 'About Me';

  @override
  String get myBackpack => 'My Backpack';

  @override
  String get ownerExclusiveArea => 'Owner Exclusive Portal';

  @override
  String get enterShiguangAdminBackend => 'Enter Shiguang Admin Console';

  @override
  String get errorOccurred => 'An error occurred';

  @override
  String get creatorGuidelines => 'Creator Guidelines';

  @override
  String get playGuide => 'Play Guide';

  @override
  String get lianlianShiguang => 'Lian Lian Shi Guang';

  @override
  String get copyrightNotice => '© 2026 Mo Yu Bai';

  @override
  String get cumulativeBenefits => 'Cumulative Rewards';

  @override
  String get perkFirstEncounter => 'First Encounter';

  @override
  String get perkFirstEncounterReward => '20 Flowers + Exclusive Novice Title';

  @override
  String get perkGlimmerThrob => 'Glimmer Flutter';

  @override
  String get perkGlimmerThrobReward =>
      'Exclusive Avatar Frame [Glimmer Flutter]';

  @override
  String get perkStarryWhisper => 'Starry Whisper';

  @override
  String get perkStarryWhisperReward => 'Exclusive Chat Bubble + 50 Flowers';

  @override
  String get perkRomanticSunset => 'Romantic Sunset';

  @override
  String get perkRomanticSunsetReward => 'Exclusive App Desktop Icon';

  @override
  String get perkHeartbeat => 'Heartbeat';

  @override
  String get perkHeartbeatReward => 'Screen Tap Effect + 100 Flowers';

  @override
  String get perkEternalVow => 'Eternal Vow';

  @override
  String get perkEternalVowReward =>
      'Advanced Animated Avatar Frame + 200 Flowers';

  @override
  String get perkSoulIntersection => 'Soul Intersection';

  @override
  String get perkSoulIntersectionReward =>
      'Animated Chat Bubble Effect + Exclusive Advanced Title';

  @override
  String get perkExclusiveWait => 'Exclusive Devotion';

  @override
  String get perkExclusiveWaitReward => 'Top Animated Nameplate + 500 Flowers';

  @override
  String get perkBrilliantGalaxy => 'Brilliant Galaxy';

  @override
  String get perkBrilliantGalaxyReward =>
      'Exclusive Entrance Effect + Dedicated Support';

  @override
  String get perkTopBeloved => 'Top Beloved';

  @override
  String get perkTopBelovedReward => 'Physical VIP Exclusive Gift Box';

  @override
  String get cumulativeRomanticBond => 'Cumulative Romantic Bond';

  @override
  String get allTopPrivilegesUnlocked =>
      'You have unlocked all top privileges!';

  @override
  String rechargeAmountForNextTier(String amount) {
    return 'Top up NT\$ $amount more to unlock the next tier';
  }

  @override
  String get storyContentCannotBeEmpty => 'Story content cannot be empty';

  @override
  String get writeYourStoryHint => 'Write down your story...';

  @override
  String get characterBannerTitle => 'Character Homepage Banner';

  @override
  String get mailDeleteTitle => 'Delete Messages';

  @override
  String mailDeleteConfirm(int count) {
    return 'Are you sure you want to delete $count messages?\nDeleted messages cannot be recovered.';
  }

  @override
  String mailDeleteSuccess(int count) {
    return 'Deleted $count messages';
  }

  @override
  String get mailDeleteFailed => 'Deletion failed. Please try again later.';

  @override
  String get mailCancelSelection => 'Cancel Selection';

  @override
  String mailSelectedCount(int count) {
    return '$count selected';
  }

  @override
  String get moreOptions => 'More';

  @override
  String mailDeleteSelected(int count) {
    return 'Delete $count messages';
  }

  @override
  String get officialManagementTeam => 'LoveyDovey Management Team';

  @override
  String get rewardCampaignTitle => 'Event Gift';

  @override
  String get rewardCampaignMissingData =>
      'This gift message is missing event data. Please try again later.';

  @override
  String rewardCampaignClaimSuccess(int amount) {
    return 'Claimed $amount Flowers';
  }

  @override
  String get rewardCampaignAlreadyClaimed =>
      'This gift has already been claimed';

  @override
  String get rewardCampaignClaimFailed =>
      'Claim failed. Please try again later.';

  @override
  String get rewardCampaignContains => 'This message contains';

  @override
  String rewardCampaignFlowerAmount(int amount) {
    return '$amount Flowers';
  }

  @override
  String rewardCampaignDeadline(String date) {
    return 'Claim deadline: $date';
  }

  @override
  String get rewardCampaignClaiming => 'Claiming…';

  @override
  String get rewardCampaignClaimed => 'Claimed';

  @override
  String get rewardCampaignEnded => 'Event Ended';

  @override
  String get rewardCampaignClaimButton => 'Claim Gift';

  @override
  String get mailDetailTitle => 'Message';

  @override
  String mailSender(String name) {
    return 'Sender: $name';
  }

  @override
  String get mailCaseNumber => 'Case Number';

  @override
  String get mailCopyCaseNumber => 'Copy Case Number';

  @override
  String get mailCaseNumberCopied => 'Case number copied';

  @override
  String get profilePageAboutMe => 'About Me';

  @override
  String get profilePageTabBio => 'Bio';

  @override
  String get profilePageTabCharacters => 'Characters';

  @override
  String get profilePageTabMoments => 'Moments';

  @override
  String get profilePageEditProfile => 'Edit Profile';

  @override
  String get profilePageFriends => 'Friends';

  @override
  String get profilePageWorks => 'Works';

  @override
  String get profilePageFollowing => 'Following';

  @override
  String get profilePageFollowers => 'Followers';

  @override
  String get profilePageHeartbeatDiary => 'Heartbeat Diary';

  @override
  String get profilePageEditCharacter => 'Edit Character';

  @override
  String get profilePagePreviewCharacter => 'Preview Character Profile';

  @override
  String get profilePageNoBio => 'No bio yet';

  @override
  String get profilePageNoBioHint => 'Tap to write something about yourself.';

  @override
  String get profilePageCreateCharacter => 'Create New Character';

  @override
  String get profilePageNoCharacters => 'No characters created yet';

  @override
  String get profilePageNoCharactersHint =>
      'Start creating your first character.';

  @override
  String get profilePageCharacterActions => 'Character Actions';

  @override
  String get profilePagePublic => 'Public';

  @override
  String get profilePagePrivate => 'Private';

  @override
  String get profilePageCreator => 'Creator';

  @override
  String get profilePageSelectPostingIdentity => 'Select Posting Identity';

  @override
  String get profilePagePostAsCreator => 'Post as Creator';

  @override
  String get profilePagePublicCharacter => 'Public Character';

  @override
  String get profilePagePrivateCharacter => 'Private Character';

  @override
  String get profilePagePleaseSignIn => 'Please sign in first';

  @override
  String get profilePagePublishMoment => 'Publish Moment';

  @override
  String get profilePageFilterAll => 'All';

  @override
  String get profilePageFilterCreator => 'Me';

  @override
  String get profilePageFilterCharacter => 'Characters';

  @override
  String get profilePageMomentsLoadFailed => 'Failed to load moments';

  @override
  String get profilePageTryAgainLater => 'Please try again later.';

  @override
  String get profilePageNoCreatorMoments =>
      'You haven\'t published any moments yet';

  @override
  String get profilePageNoCreatorMomentsHint =>
      'Content published as the creator will appear here.';

  @override
  String get profilePageNoCharacterMoments =>
      'Your characters haven\'t published any moments yet';

  @override
  String get profilePageNoCharacterMomentsHint =>
      'Content published as a character will appear here.';

  @override
  String get profilePageNoMoments => 'No moments yet';

  @override
  String get profilePageNoMomentsHint =>
      'Moments published by you and your characters will appear here.';

  @override
  String get profilePageDeleteMomentTitle => 'Delete Moment';

  @override
  String get profilePageDeleteMomentConfirm =>
      'Are you sure you want to permanently delete this moment?';

  @override
  String get profilePageCancel => 'Cancel';

  @override
  String get profilePageDelete => 'Delete';

  @override
  String get profilePageMomentDeleted => 'Moment deleted';

  @override
  String get profilePageDeleteFailed =>
      'Deletion failed. Please try again later.';

  @override
  String get profilePageReferralCompleted => 'Star Invitation Completed';

  @override
  String profilePageInviter(String inviterId) {
    return 'Inviter: $inviterId';
  }

  @override
  String get profilePageReferralRewardReceived =>
      'Both parties have received 50 Flowers';

  @override
  String get profilePageClaimed => 'Claimed';

  @override
  String profilePageInviterBound(String inviterId) {
    return 'Inviter linked: $inviterId';
  }

  @override
  String get profilePageReferralProgressHint =>
      'After completing 15 chat messages, both parties will receive 50 Flowers each';

  @override
  String get profilePageAlreadyCheckedIn => 'You\'ve already checked in today';

  @override
  String get profilePageReferralBindFailed =>
      'Linking failed. Please try again later.';

  @override
  String get profilePageCharacterNotFound =>
      'Unable to find this character\'s data';

  @override
  String get periodGuideTitle => 'How Do I Use the Period Diary?';

  @override
  String get periodGuideContent =>
      '① First, select a date on the calendar.\n② Select “Started Today,” “Still on My Period,” or “Ended Today.”\n③ Select your mood and physical condition for the day. You can also add your own notes.\n④ Tap Save so the character can understand how you\'re feeling today while chatting with you.\n\nPredicted dates will be adjusted based on your history and are for personal tracking purposes only.';

  @override
  String get periodGotIt => 'Got It';

  @override
  String get periodSelectAtLeastOne =>
      'Please select at least one item to record';

  @override
  String get periodFutureDateError =>
      'You cannot mark a period status for a future date.';

  @override
  String get periodAlreadyOngoingError =>
      'There is already an ongoing period. Please end it first.';

  @override
  String get periodNoOngoingError =>
      'There is no ongoing period. Please select “Started Today” first.';

  @override
  String get periodBeforeStartError =>
      'The date cannot be earlier than the start date of this period.';

  @override
  String get periodEndBeforeStartError =>
      'The end date cannot be earlier than the start date.';

  @override
  String periodRecordSaved(String date) {
    return 'Record for $date saved';
  }

  @override
  String get periodSaveFailed => 'Failed to save. Please try again later.';

  @override
  String get periodDeleteTitle => 'Delete This Period Record?';

  @override
  String get periodDeleteContent =>
      'After deletion, your average cycle and next prediction will be recalculated.';

  @override
  String get periodCancel => 'Cancel';

  @override
  String get periodDelete => 'Delete';

  @override
  String get periodNoOngoing => 'There is currently no ongoing period';

  @override
  String periodDayCount(int count) {
    return 'Day $count of your period';
  }

  @override
  String get periodHelp => 'How to Use';

  @override
  String get periodAverageCycle => 'Average Cycle';

  @override
  String get periodAverageDuration => 'Average Period';

  @override
  String periodDays(int count) {
    return '$count days';
  }

  @override
  String get periodNextPrediction => 'Next Prediction';

  @override
  String get periodCalculatedAfterRecording => 'Calculated after recording';

  @override
  String get periodInsufficientData =>
      'There is currently insufficient data. For now, predictions will use a 28-day cycle and a 5-day period.';

  @override
  String get periodPredictionDisclaimer =>
      'Predictions are based on your existing records. Dates are for personal tracking purposes only.';

  @override
  String get periodStartedToday => 'Started Today';

  @override
  String get periodStillOngoing => 'Still on My Period';

  @override
  String get periodEndedToday => 'Ended Today';

  @override
  String get periodDateNotReached => 'This day hasn\'t arrived yet～';

  @override
  String get periodDateBeforeStart =>
      'This date is earlier than the start date of your current period.';

  @override
  String get periodMoodOkay => 'Pretty Good';

  @override
  String get periodMoodHappy => 'Happy';

  @override
  String get periodMoodLow => 'Feeling Low';

  @override
  String get periodMoodUnwell => 'Unwell';

  @override
  String get periodMoodIrritable => 'Irritable';

  @override
  String get periodMoodTired => 'Tired';

  @override
  String get periodMoodAnxious => 'Anxious';

  @override
  String get periodSymptomAbdominalPain => 'Abdominal Pain';

  @override
  String get periodSymptomLowerBackPain => 'Lower Back Pain';

  @override
  String get periodSymptomHeadache => 'Headache';

  @override
  String get periodSymptomBreastTenderness => 'Breast Tenderness';

  @override
  String get periodSymptomSwelling => 'Bloating';

  @override
  String get periodSymptomSleepy => 'Sleepy';

  @override
  String get periodSymptomIncreasedAppetite => 'Increased Appetite';

  @override
  String get periodSymptomDigestiveDiscomfort => 'Digestive Discomfort';

  @override
  String periodDiaryTitle(String characterName) {
    return '$characterName\'s Caring Diary';
  }

  @override
  String get periodLoadFailed =>
      'Failed to load records. Please try again later.';

  @override
  String get periodWeekdaySun => 'Sun';

  @override
  String get periodWeekdayMon => 'Mon';

  @override
  String get periodWeekdayTue => 'Tue';

  @override
  String get periodWeekdayWed => 'Wed';

  @override
  String get periodWeekdayThu => 'Thu';

  @override
  String get periodWeekdayFri => 'Fri';

  @override
  String get periodWeekdaySat => 'Sat';

  @override
  String get periodSaveInstruction =>
      'After selecting a status, tap “Save Today\'s Record” at the bottom to save it.';

  @override
  String get periodTodayMood => 'Today\'s Mood (Select all that apply)';

  @override
  String get periodMoodDescription =>
      'These are diary entries for the day, not icons displayed on the calendar.';

  @override
  String get periodOtherMood => 'Other Mood';

  @override
  String get periodOtherMoodHint => 'For example: hurt, insecure……';

  @override
  String get periodTodaySymptoms =>
      'Today\'s Physical Condition (Select all that apply)';

  @override
  String get periodOtherSymptom => 'Other Physical Condition';

  @override
  String get periodOtherSymptomHint =>
      'For example: feeling cold, no appetite……';

  @override
  String periodNoteForCharacter(String characterName) {
    return 'What would you like $characterName to know? (Optional)';
  }

  @override
  String get periodNoteHint =>
      'For example: I want to rest quietly today and don\'t want to be pressured……';

  @override
  String get periodSaving => 'Saving…';

  @override
  String get periodSaveToday => 'Save Today\'s Record';

  @override
  String get periodHistory => 'Period History';

  @override
  String get periodOngoing => 'Ongoing';

  @override
  String periodTotalDays(int count) {
    return '$count days total';
  }

  @override
  String get periodDeleteRecord => 'Delete Record';

  @override
  String get privateProfilePleaseSignIn => 'Please sign in first';

  @override
  String privateProfileLoreLoadFailed(String error) {
    return 'Failed to load Memory Fragments: $error';
  }

  @override
  String privateProfileWriteNewLore(int count, int limit) {
    return 'Write a New Memory Fragment ($count / $limit)';
  }

  @override
  String get privateProfileNoLore => 'No Memory Fragments yet';

  @override
  String get privateProfileNoLoreHint =>
      'You can organize test settings, story clues, and important character memories here.';

  @override
  String get privateProfileUntitledLore => 'Untitled Fragment';

  @override
  String get privateProfileEdit => 'Edit';

  @override
  String get privateProfileDelete => 'Delete';

  @override
  String get privateProfileAddLore => 'Add Memory Fragment';

  @override
  String get privateProfileLoreTitle => 'Title';

  @override
  String get privateProfileLoreTeaser => 'Short Hint';

  @override
  String get privateProfileLoreContent => 'Full Content';

  @override
  String get privateProfileLockLore => 'Lock Fragment';

  @override
  String get privateProfileLockLoreHint =>
      'Private characters are currently visible only to their creators. This setting will be retained for use if the character is made public.';

  @override
  String get privateProfileCancel => 'Cancel';

  @override
  String get privateProfileTitleContentRequired =>
      'Please enter a title and content';

  @override
  String get privateProfileLoreAdded => 'Memory Fragment added';

  @override
  String get privateProfileAddFailed =>
      'Failed to add. Please try again later.';

  @override
  String get privateProfilePublish => 'Publish';

  @override
  String get privateProfileDeleteLoreTitle => 'Delete Memory Fragment';

  @override
  String get privateProfileDeleteLoreConfirm =>
      'Are you sure you want to permanently delete this Memory Fragment?';

  @override
  String get privateProfileLoreDeleted => 'Memory Fragment deleted';

  @override
  String get privateProfileDeleteFailed =>
      'Deletion failed. Please try again later.';

  @override
  String get privateProfileEditLore => 'Edit Memory Fragment';

  @override
  String get privateProfileSave => 'Save';

  @override
  String get editProfileBirthdayReminderTitle => 'A Quick Reminder';

  @override
  String get editProfileBirthdayReminderContent =>
      'Your birthday will affect birthday wishes from characters, birthday gifts, and related events.\n\nWe recommend confirming your birthday before completing the setup\nto avoid affecting future birthday rewards.';

  @override
  String get editProfileGotIt => 'Got It';

  @override
  String get editProfileBirthdayConfirmTitle => 'Confirm Birthday';

  @override
  String get editProfileBirthdayConfirmContent =>
      'Please make sure your birthday is correct.\n\nYour birthday will be used for birthday wishes, birthday gifts, and related events.\n\nTo prevent birthday rewards from being claimed more than once, your birthday cannot be changed after the setup is completed.\n\nAre you sure you want to use this birthday?';

  @override
  String get editProfileReturnToEdit => 'Return to Edit';

  @override
  String get editProfileConfirmSetting => 'Confirm';

  @override
  String get editProfileDefaultNickname => 'Newly Met Traveler';

  @override
  String get editProfileNoChanges => 'There are no changes to save';

  @override
  String editProfileCreateFailed(String error) {
    return 'Failed to create data: $error';
  }

  @override
  String editProfileAvatarNumber(int number) {
    return 'Avatar $number';
  }

  @override
  String get editProfileImageSelectionFailed =>
      'Failed to select image. Please select another image.';

  @override
  String get editProfileCancel => 'Cancel';

  @override
  String get editProfileConfirm => 'Confirm';

  @override
  String get editProfileImageProcessingFailed =>
      'Failed to process image. Please select another image.';

  @override
  String editProfileLoadFailed(String error) {
    return 'Failed to load data: $error';
  }

  @override
  String get editProfileBioLabel => 'Bio';

  @override
  String get editProfileBioHelper =>
      'Briefly introduce yourself or your creative style';

  @override
  String get editProfileBioHint =>
      'For example: I enjoy creating fantasy, obsessive, and immersive romance characters.';

  @override
  String get editProfileUserNotFound => 'User not found';

  @override
  String get editProfileGenerateIdFailed =>
      'Failed to generate Player ID. Please try again.';

  @override
  String get editProfileSignedInUserNotFound =>
      'The currently signed-in user could not be found';

  @override
  String editProfileAvatarReadFailed(int statusCode) {
    return 'Failed to load avatar. Status code: $statusCode';
  }

  @override
  String editProfileAvatarFileNotFound(String path) {
    return 'The selected avatar file could not be found: $path';
  }

  @override
  String get editProfileAvatarEmpty => 'The avatar image data is empty';

  @override
  String get chatPageSendFailed => 'Failed to send. Please try again later';

  @override
  String get chatPageRegenerateFailed =>
      'Regeneration failed. The original message has been kept. Please try again.';

  @override
  String get chatPageRegenerating => 'Rethinking...';

  @override
  String get chatPageThinkingTooLong =>
      'He seems to be deep in thought. Please try again later……';

  @override
  String get chatPageAlreadyReplying =>
      'He is replying. Please wait a moment and do not send again.';

  @override
  String get chatPageMediaUploadFailed =>
      'Failed to upload media. Please try again.';

  @override
  String get chatPageReportReceived =>
      'Thank you for your report. We\'ll review it as soon as possible.';

  @override
  String chatPageMessagesDeleted(int count) {
    return 'Successfully deleted $count messages';
  }

  @override
  String chatPageSelectPhotoFailed(String error) {
    return 'Unable to select photo: $error';
  }

  @override
  String get chatPageRecordingNotFound => 'Recording file not found';

  @override
  String get chatPageRecordingEmpty => 'The recording file is empty';

  @override
  String chatPageAudioPlaybackFailed(String error) {
    return 'Failed to play audio: $error';
  }

  @override
  String get chatPageMicrophonePermissionRequired =>
      'Microphone permission is required to record audio';

  @override
  String chatPageStartRecordingFailed(String error) {
    return 'Unable to start recording: $error';
  }

  @override
  String get chatPageRecordingCreationFailed =>
      'Failed to create the recording file. Please record again.';

  @override
  String chatPageRecordingFailed(String error) {
    return 'Recording failed: $error';
  }

  @override
  String get chatPageRecordingNotFoundRetry =>
      'Recording file not found. Please record again.';

  @override
  String get chatPageRecordingEmptyRetry =>
      'The recording file is empty. Please record again.';

  @override
  String get chatPageNoRecordingToSend => 'There is no recording to send';

  @override
  String chatPagePointCost(int count) {
    return '$count points';
  }

  @override
  String get chatPageVoiceUploading => 'Uploading voice recording……';

  @override
  String get chatPageChangeWatermarkColor => 'Change Watermark Color';

  @override
  String chatPageMinutesSeconds(int minutes, int seconds) {
    return '$minutes min $seconds sec';
  }

  @override
  String chatPageSeconds(int seconds) {
    return '$seconds sec';
  }

  @override
  String get characterEditSelectSupportingCharacter =>
      'Please select a supporting character.';

  @override
  String get characterEditSelectGender =>
      'Please select the character\'s gender.';

  @override
  String get characterEditCharacterSettings => 'Character Settings';

  @override
  String get characterEditWorldview => 'World Setting';

  @override
  String get characterEditSettingsMinLength =>
      'Character settings must contain at least 10 characters.';

  @override
  String get characterEditWorldviewMinLength =>
      'The world setting must contain at least 20 characters.';

  @override
  String get characterEditSupportingCharacters => 'Supporting Characters';

  @override
  String get characterEditCharacterImage => 'Character Image';

  @override
  String get characterEditWorldviewHint =>
      'Describe the world\'s background, history, era, regions, factions, systems, technology, magic, and rules.';

  @override
  String get characterEditSettingsHint =>
      'Describe the character\'s personality, values, thought process, emotional responses, behavioral habits, speaking style, and core beliefs.';

  @override
  String get characterEditUnknownCharacter => 'Unknown Character';

  @override
  String get characterEditEditSupportingCharacter =>
      'Edit Supporting Character';

  @override
  String get characterEditAddSupportingCharacter => 'Add Supporting Character';

  @override
  String get characterEditSupportingCharacterName =>
      'Supporting Character Name';

  @override
  String get characterEditGender => 'Gender';

  @override
  String get characterEditMale => 'Male';

  @override
  String get characterEditFemale => 'Female';

  @override
  String get characterEditOther => 'Other';

  @override
  String get characterEditAge => 'Age';

  @override
  String get characterEditIdentityOccupation => 'Identity／Occupation';

  @override
  String get characterEditRelationshipWithMain =>
      'Relationship with the Main Character';

  @override
  String get characterEditRelationshipHint =>
      'Describe their history, positions, emotions, secrets, and current relationship with the main character.';

  @override
  String get characterEditCharacterProfile => 'Character Profile';

  @override
  String get characterEditCharacterProfileHint =>
      'Describe the character\'s personality, appearance, habits, values, abilities, preferences, dislikes, and important experiences.';

  @override
  String get characterEditSpeakingStyle => 'Speaking Style';

  @override
  String get characterEditSpeakingStyleHint =>
      'For example: speaks quickly, makes sarcastic remarks, and speaks directly.';

  @override
  String get characterEditSupportingNameRequired =>
      'Please enter the supporting character\'s name.';

  @override
  String get characterEditSupportingGenderRequired =>
      'Please select the supporting character\'s gender.';

  @override
  String get characterEditProfileRequired =>
      'Please enter the character profile.';

  @override
  String get characterEditRelationshipTooLong =>
      'The relationship with the main character has exceeded 1,500 characters.';

  @override
  String get characterEditProfileTooLong =>
      'The character profile has exceeded 1,500 characters.';

  @override
  String get characterEditSave => 'Save';

  @override
  String get characterEditAdd => 'Add';

  @override
  String get creatorProfileNoBio => 'No bio yet';

  @override
  String get creatorProfileNoBioHint => 'This creator hasn\'t added a bio yet.';

  @override
  String get creatorProfileNoCreatorMoments =>
      'The creator hasn\'t published any moments yet';

  @override
  String get creatorProfileNoCreatorMomentsHint =>
      'Public content posted as the creator will appear here.';

  @override
  String get creatorProfileNoCharacterMoments =>
      'The creator\'s characters haven\'t published any moments yet';

  @override
  String get creatorProfileNoCharacterMomentsHint =>
      'Content published by the creator\'s public characters will appear here.';

  @override
  String get creatorProfileNoPublicMoments => 'No public moments yet';

  @override
  String get creatorProfileNoPublicMomentsHint =>
      'Public moments published by the creator and their characters will appear here.';

  @override
  String get creatorProfilePublicWorks => 'Public Works';

  @override
  String get creatorProfileLikesReceived => 'Likes Received';

  @override
  String get creatorProfileFollow => 'Follow';

  @override
  String get creatorProfileFollowing => 'Following';

  @override
  String get creatorProfileUnfollowed => 'Unfollowed';

  @override
  String creatorProfileFollowedCreator(String creatorName) {
    return 'Following $creatorName';
  }

  @override
  String get creatorProfileOperationFailed =>
      'Operation failed. Please try again later.';

  @override
  String creatorProfileWorksLoadFailed(String error) {
    return 'Failed to load works: $error';
  }

  @override
  String get characterProfileShareInvitation =>
      'An Invitation to Meet from LoveyDovey';

  @override
  String characterProfileShareCreator(String creatorName) {
    return 'Creator: $creatorName';
  }

  @override
  String characterProfileShareMessage(String characterName) {
    return 'Search for “$characterName” in LoveyDovey and begin a story that belongs only to the two of you.';
  }

  @override
  String get characterProfileInvitationLabel => 'Character Invitation Card';

  @override
  String characterProfileCardCreator(String creatorName) {
    return 'Creator  $creatorName';
  }

  @override
  String get characterProfileCardSearchHint =>
      'Search for the character and begin your encounter';

  @override
  String get characterProfileScanToDownload => 'Scan to Download';

  @override
  String characterProfileShareTitle(String characterName) {
    return 'Share “$characterName”';
  }

  @override
  String characterProfileShareSubject(String characterName) {
    return 'Meet $characterName on LoveyDovey';
  }

  @override
  String get characterProfileShareFailed =>
      'Failed to create the invitation card. Please try again later.';

  @override
  String get characterProfilePrivateShareUnavailable =>
      'Private characters cannot currently be shared';

  @override
  String get characterProfileShareCard => 'Share Invitation Card';

  @override
  String get characterProfileShareCharacter => 'Share Character';

  @override
  String get characterProfileReportCharacter => 'Report Character';

  @override
  String get characterProfileTranslate => 'Translate';

  @override
  String get loginMethodInfoTooltip => 'Login Method Information';

  @override
  String get characterEditCoreSetting => 'Core Character Settings';

  @override
  String get characterEditCoreSettingHint =>
      'Describe the character\'s personality, behavior patterns, interactions with others, and speaking style.\n\nFor example: He appears cold and reserved, but is actually very thoughtful. He keeps his distance from strangers, cares for the person he likes through his actions, speaks briefly and directly, and avoids overly sweet or flirtatious terms of endearment.';

  @override
  String get characterEditNameDescription =>
      'This is the character\'s publicly displayed name. A character username will be generated automatically after creation.';

  @override
  String get characterEditNameHint => 'Enter the character\'s name';

  @override
  String get characterEditAgeDescription =>
      'Set the character\'s age. You may also enter their apparent age based on the setting.';

  @override
  String get characterEditAgeHint => 'For example: 25';

  @override
  String get characterEditOccupationDescription =>
      'The character\'s current identity or occupation, such as a student, doctor, knight, or entrepreneur.';

  @override
  String get characterEditBirthdayDescription =>
      'Set the character\'s birthday using four digits or a slash to separate the month and day.';

  @override
  String get characterEditBirthdayHint => 'For example: 0825 or 08/25';

  @override
  String get characterEditHeightDescription =>
      'Set the character\'s height in centimeters.';

  @override
  String get characterEditHeightHint => 'For example: 182';

  @override
  String get characterEditGenderDescription =>
      'The system will use appropriate pronouns based on the character\'s gender.';

  @override
  String get characterEditAppearanceDescription =>
      'Describe the character\'s facial features, hairstyle, clothing, and other physical characteristics.';

  @override
  String get characterEditPlayerIdentityDescription =>
      'Set the player\'s identity in the story, such as an assistant, classmate, or childhood friend.';

  @override
  String get characterEditWorldviewDescription =>
      'Describe the era, location, social background, and special rules of the story. This content will be displayed publicly under “Character Introduction” on the character page, so avoid including secrets or plot details you do not want players to know in advance.';

  @override
  String get characterEditStorySummaryDescription =>
      'Briefly introduce the story in one sentence so the character\'s situation can be understood quickly.';

  @override
  String get characterEditStorySummaryHint =>
      'For example: A love story that begins with a contractual relationship with a cold and aloof doctor';

  @override
  String get characterEditInitialStoryDescription =>
      'The story scenario the player will see when entering the chat room for the first time.';

  @override
  String get characterEditFirstLineDescription =>
      'The first line the character says when meeting the player for the first time.';

  @override
  String get characterEditCustomStatusBar => 'Story Status Bar (Optional)';

  @override
  String get characterEditCustomStatusBarDescription =>
      'Only applies to Story Mode and Immersive Mode. You can set character status, location, clothing, or relationship information to always appear at the end of replies. If left blank, no status bar will be generated.';

  @override
  String get characterProfileCharacterIntro => 'Character Introduction';

  @override
  String get characterProfileNoIntroduction =>
      'The creator has not added a character introduction yet';

  @override
  String get characterProfileViewMore => 'View More';

  @override
  String get characterProfileCollapse => 'Show Less';

  @override
  String get characterEditSelectedTagOrder =>
      'Drag the selected tags to adjust their display order';

  @override
  String get mailActivityGiftFallback => 'Event Gift';

  @override
  String get mailFilterAll => 'All';

  @override
  String get mailFilterCollected => 'Saved';

  @override
  String get mailCollectedEmptyTitle => 'No saved letters yet';

  @override
  String get mailCollectedEmptyHint =>
      'Open a letter you want to save and tap the save button in the upper-right corner.';

  @override
  String get mailQixiLimitedBadge => 'Qixi Limited';

  @override
  String get mailQixiThreeDayPromise => 'LoveyDovey Qixi・A Three-Day Promise';

  @override
  String mailQixiFromCharacter(String characterName) {
    return 'A Qixi letter from $characterName';
  }

  @override
  String mailFromCharacter(String characterName) {
    return 'From $characterName';
  }

  @override
  String get mailQixiCollectionLabel => '2026 Qixi Limited Collection';

  @override
  String get mailShareGenerating => 'Creating share image……';

  @override
  String mailShareQixiMessage(String characterName) {
    return 'I received a limited-edition Qixi letter from $characterName';
  }

  @override
  String get mailShareDefaultMessage => 'A letter from LoveyDovey';

  @override
  String get mailShareImageFailed =>
      'Failed to create the share image. Please try again later';

  @override
  String get mailCollectedSuccess => 'Letter saved';

  @override
  String get mailCollectedCancelled => 'Removed from saved letters';

  @override
  String get mailCollectedUpdateFailed =>
      'Failed to update the saved status. Please try again later';

  @override
  String get mailRemoveCollectionTooltip => 'Remove from saved';

  @override
  String get mailAddCollectionTooltip => 'Save letter';

  @override
  String get mailShareTooltip => 'Share Letter';

  @override
  String mailQixiDayNumber(int day) {
    return 'Day $day';
  }

  @override
  String get mailQixiDetailTitle => 'Qixi Limited Letter';

  @override
  String get mailQixiShareTooltip => 'Share Qixi letter';

  @override
  String get qixiMaxThreeFriends =>
      'You can select up to 3 friend characters for this event';

  @override
  String get qixiLoginRequired => 'Please log in before joining the Qixi event';

  @override
  String get qixiOutsideEventPeriod => 'The Qixi event is not currently active';

  @override
  String get qixiSelectAtLeastOne =>
      'Please select at least one friend character first';

  @override
  String get qixiMysteryCharacter => 'Mystery Character';

  @override
  String qixiOpeningStory(String characterName) {
    return '(As Qixi draws near, the Milky Way sleeping deep within the night quietly awakens. Scattered starlight slowly gathers along the horizon, as though waiting for two people willing to keep their promise to write their names together.)\n\n(Legend says that the Magpie Bridge only lights up for those who truly wish to meet. When your name and \"$characterName\" appear together among the stars, a faint light pierces the night and falls into this chatroom that belongs only to the two of you.)\n\n(From this moment on, you share a \"Three-Day Qixi Promise.\" The days do not need to be consecutive, nor do you need to prepare a grand confession. During the event, simply return here on three different days and share a greeting, a feeling, or something small that happened today.)\n\n(Each successful meeting will light another star upon the Magpie Bridge. Once all three days of starlight are illuminated, the feelings and memories scattered throughout your conversations will become a Qixi limited letter written only for you after the third completed day has ended.)\n\n(Now, the first ray of starlight has already fallen. At the other end of the Magpie Bridge, \"$characterName\" seems to have received this promise as well.)\n\n——The Three-Day Qixi Promise begins now.';
  }

  @override
  String get qixiRoomOpenedLastMessage =>
      'The Three-Day Qixi Promise has begun';

  @override
  String get qixiCompanionSlotsFull =>
      'All Qixi companion slots have been filled';

  @override
  String get qixiSingleRoomOpened => 'Your Qixi-exclusive chatroom is now open';

  @override
  String qixiMultipleRoomsOpened(int count) {
    return '$count Qixi-exclusive chatrooms are now open';
  }

  @override
  String get qixiCreateRoomFailed =>
      'Failed to create the Qixi chatroom. Please try again later';

  @override
  String get qixiEventStartsAt => 'Event begins on 8/19 at 00:00';

  @override
  String get qixiEventActiveUntil => 'Event in progress · Ends 8/26 at 23:59';

  @override
  String get qixiEventEnded => 'This Qixi event has ended';

  @override
  String get qixiEventHeroTitle =>
      'Lovey Time Qixi · Meet Me at the Magpie Bridge';

  @override
  String get qixiCharacterSelected => 'Selected';

  @override
  String get qixiFriendListLoadFailed =>
      'Failed to load your friend list. Please try again later';

  @override
  String get qixiNoFriendCharacters =>
      'You don\'t have any friend characters yet';

  @override
  String get qixiNoFriendCharactersHint =>
      'Meet a character you like first, then come back and cross the Magpie Bridge together!';

  @override
  String get qixiLoadingCharacter => 'Loading character data…';

  @override
  String get qixiEventPageTitle => 'Qixi Limited Event';

  @override
  String get qixiEventRules =>
      'During the event, choose any 3 different dates and send a message in the Qixi-exclusive chatroom. Successfully receive a reply from the character to light up one day of starlight. The limited letter will be delivered after the third completed day has ended. Event dates and daily progress are based on Taiwan Time (UTC+8).';

  @override
  String qixiSelectCompanions(int count) {
    return 'Select Companions ($count/3)';
  }

  @override
  String get qixiSelectionLockedHint =>
      'You may select up to 3 characters you\'ve added as friends. Once selected, they cannot be changed.';

  @override
  String get qixiConfirmCompanions => 'Confirm Companions';

  @override
  String get encounterDailyQuote1 =>
      'Today, perhaps a new story is waiting to begin.';

  @override
  String get encounterDailyQuote2 => 'Today, let your heart speak first.';

  @override
  String get encounterDailyQuote3 =>
      'Today, perhaps someone is waiting to meet you.';

  @override
  String get encounterDailyQuote4 => 'Today, try stepping into a new story.';

  @override
  String get encounterDailyQuote5 => 'What kind of spark will you find today?';

  @override
  String get encounterDailyQuote6 =>
      'Today, leave a little room for anticipation.';

  @override
  String get encounterDailyQuote7 =>
      'Today, a new encounter is already beginning.';

  @override
  String get encounterDailyQuote8 =>
      'Today, perhaps fate has a little surprise for you.';

  @override
  String get encounterDailyQuote9 => 'Today, let a new encounter begin slowly.';

  @override
  String get encounterDailyQuote10 =>
      'Today, perhaps someone will make you stop for a moment.';

  @override
  String get encounterDailyQuote11 => 'Who would you like to meet today?';

  @override
  String get encounterDailyQuote12 =>
      'Today, don\'t miss the connection quietly drawing near.';

  @override
  String get encounterJoinedToday => 'Joined Lovey Time Today';

  @override
  String get encounterPopularChats => 'Popular in Chats Recently';

  @override
  String get qixiBannerActiveUntil => 'Limited Time · Ends 8/26 at 23:59';

  @override
  String get qixiBannerStartsAt => 'Limited Event Opens 8/19';

  @override
  String get encounterRecentlyArrived => 'Recently Arrived at Lovey Time';

  @override
  String get encounterRecentlyArrivedPlain => 'Recently Arrived at Lovey Time';

  @override
  String get encounterViewMore => 'View More';

  @override
  String get encounterLovePrompt =>
      'What kind of love are you in the mood for today?';

  @override
  String get encounterNoCharacters => 'No characters yet';

  @override
  String get encounterAllLoveTags => 'All Love Tags';

  @override
  String get chatQixiLetterSent => 'Limited letter sent';

  @override
  String get chatQixiLetterPendingTonight =>
      'All three stars are lit · Your letter will be sent after tonight';

  @override
  String get chatQixiTodayCompleted => 'Today\'s star is lit';

  @override
  String get chatQixiTodayNotCompleted =>
      'Today\'s progress is not complete yet';

  @override
  String get chatQixiPromiseTitle => 'Lovey Time Qixi · Three-Day Promise';

  @override
  String chatQixiStarProgress(int count) {
    return 'Starlight $count/3';
  }

  @override
  String get chatQixiProgressRule =>
      'Complete a chat on any three different days to light up the stars. The limited letter will be sent after the third day ends. Daily progress is calculated based on Taiwan Time (UTC+8).';

  @override
  String chatQixiDayNumber(int day) {
    return 'Day $day';
  }

  @override
  String get chatWebPurchaseUnavailable =>
      'Purchases are currently unavailable on the web version. Please use the Lovey Time app to purchase Flowers or subscribe.';

  @override
  String get chatAiThinkingTimeout =>
      'He seems lost in thought. Please try again in a moment……';

  @override
  String get chatAiResponseBlocked =>
      'His thoughts seem a little disrupted. Try saying it again in a gentler way.';

  @override
  String get chatRecordingStartFailed =>
      'Unable to start recording. Please try again later.';

  @override
  String get chatRecordingPlaybackFailed =>
      'Unable to play the recording. Please try again later.';

  @override
  String get chatRoomNotReady =>
      'The chatroom isn\'t ready yet. Please try again later.';

  @override
  String get chatRegenerateLimitReached =>
      'You\'ve used all your regenerations for today';

  @override
  String get chatTypingIndicator => 'They\'re typing……';

  @override
  String get chatRegenerateCountSyncFailed =>
      'Regeneration succeeded, but the count failed to sync. Please refresh later.';

  @override
  String get chatRoomNotFound => 'Couldn\'t find a chatroom for this character';

  @override
  String get momentsSearchTooltip => 'Search Moments Wall';

  @override
  String get momentsCreatorNotFound =>
      'Couldn\'t find this creator\'s information';

  @override
  String get momentCommentLoadFailed =>
      'Failed to load comments. Please try again later';

  @override
  String get momentCollapseReplies => 'Collapse replies';

  @override
  String momentViewOtherReplies(int count) {
    return 'View $count more replies';
  }

  @override
  String get momentSwitchCommentIdentity => 'Switch comment identity';

  @override
  String get momentSendCommentTooltip => 'Send comment';

  @override
  String get momentShareCharactersLoadFailed =>
      'Failed to load chat characters. Please try again later';

  @override
  String get momentReportLoginRequired =>
      'Please log in before reporting this post';

  @override
  String get momentReportSubmitted => 'Report submitted. We\'ll review it';

  @override
  String get momentSelectShareCharacter =>
      'Choose a character you\'ve chatted with to share this post';

  @override
  String get momentTagCharacterUnavailable =>
      'This tag isn\'t linked to a character profile';

  @override
  String get momentCharacterNotFound => 'Character data not found';

  @override
  String get appUpdateTitle => 'New Version Available';

  @override
  String get appUpdateMessage =>
      'A new version of LoveyDovey is available. Update now to get the latest features and fixes.';

  @override
  String get appUpdateLater => 'Later';

  @override
  String get appUpdateGo => 'Update Now';

  @override
  String get appUpdateCurrentVersion => 'Current version';

  @override
  String get appUpdateLatestVersion => 'Latest version';

  @override
  String get appUpdateStoreOpenFailed =>
      'Unable to open the store right now. Please try again later.';

  @override
  String get auth_error_requires_recent_login =>
      'Your login session has expired. Please sign in again before changing your password.';

  @override
  String get auth_error_too_many_requests =>
      'Too many attempts. Please try again later.';

  @override
  String get auth_error_network_failed =>
      'Your network connection is currently unstable. Please try again later.';

  @override
  String get change_password_failed =>
      'Failed to change your password. Please try again later.';

  @override
  String get change_password_account_not_found =>
      'Could not find the currently signed-in account. Please sign in again and try again.';

  @override
  String get change_password_not_password_account =>
      'This account does not use email and password sign-in, so its password cannot be changed here.';

  @override
  String get change_password_same_as_current =>
      'Your new password cannot be the same as your current password.';

  @override
  String get change_password_success_title => 'Password Updated';

  @override
  String get change_password_success_message =>
      'Your new password has been set. Please use it the next time you sign in.';

  @override
  String get change_password_title => 'Change Password';

  @override
  String get change_password_security_title => 'Account Security';

  @override
  String get change_password_description =>
      'Enter your current password to verify your identity, then set a new sign-in password.';

  @override
  String get change_password_current_label => 'Current Password';

  @override
  String get change_password_current_required =>
      'Please enter your current password';

  @override
  String get change_password_new_label => 'New Password';

  @override
  String get change_password_new_required => 'Please enter a new password';

  @override
  String get change_password_new_min_length =>
      'Your new password must be at least 6 characters long';

  @override
  String get change_password_confirm_label => 'Confirm New Password';

  @override
  String get change_password_confirm_required =>
      'Please enter your new password again';

  @override
  String get change_password_mismatch => 'The new passwords do not match';

  @override
  String get change_password_hint =>
      'Your password must be at least 6 characters long. After changing it, use your new password the next time you sign in on other devices.';

  @override
  String get character_npc_add => '＋ Add Supporting Character';

  @override
  String character_npc_added_count(int count) {
    return 'Supporting Characters Added: $count';
  }

  @override
  String get character_npc_unnamed => 'Unnamed Supporting Character';

  @override
  String get character_npc_title => 'Supporting Character Settings';

  @override
  String get character_npc_description =>
      'Create important characters who appear in the story to make the character’s world feel more complete.';

  @override
  String get character_npc_empty_title => 'No Supporting Characters Added Yet';

  @override
  String get character_npc_empty_description =>
      'Once added, you can view, edit, and manage supporting character settings here.';

  @override
  String character_npc_age(String age) {
    return 'Age $age';
  }

  @override
  String character_npc_relationship_with_main(String relationship) {
    return 'Relationship to Main Character: $relationship';
  }

  @override
  String get character_management_login_required => 'Please sign in first';

  @override
  String get character_management_character_tab => 'Characters';

  @override
  String get character_management_creator_tab => 'Creators';

  @override
  String get character_management_blocked_characters_empty =>
      'Characters you pause contact with will appear here.';

  @override
  String get character_management_blocked_creators_load_failed =>
      'Failed to load blocked creators';

  @override
  String get character_management_blocked_creators_empty =>
      'Creators you block will appear here.';

  @override
  String get character_management_creator_fallback => 'Creator';

  @override
  String get character_management_blocked_creator_status => 'Creator Blocked';

  @override
  String get character_management_blocked_creator_description =>
      'Their public characters and any characters they add later will not appear in recommendations.';

  @override
  String get character_management_unblock_creator_title => 'Unblock Creator';

  @override
  String character_management_unblock_creator_confirm(String creatorName) {
    return 'Are you sure you want to unblock “$creatorName”?\n\nAfter unblocking, this creator and their characters may appear in recommendations again. Characters you previously blocked individually will remain blocked.';
  }

  @override
  String character_management_unblock_creator_success(String creatorName) {
    return 'Unblocked “$creatorName”';
  }

  @override
  String get character_management_unblock_creator_failed =>
      'Failed to unblock. Please try again later';

  @override
  String get character_management_title => 'Character Management';

  @override
  String get character_management_subtitle =>
      'Manage characters you have paused contact with';

  @override
  String get character_management_character_fallback => 'Character';

  @override
  String get character_management_blocked_character_status => 'Contact Paused';

  @override
  String get character_management_blocked_character_description =>
      'Pauses conversations and notifications without deleting related data.';

  @override
  String character_management_unblock_character_confirm(String charName) {
    return 'Are you sure you want to unblock “$charName”? Related content may appear again after unblocking.';
  }

  @override
  String get creator_follow_following_title => 'Creators I Follow';

  @override
  String get creator_follow_followers_title => 'Players Following Me';

  @override
  String creator_follow_load_failed(String error) {
    return 'Failed to load: $error';
  }

  @override
  String get creator_follow_empty_following_title =>
      'You’re Not Following Any Creators Yet';

  @override
  String get creator_follow_empty_followers_title => 'No Followers Yet';

  @override
  String get creator_follow_empty_following_description =>
      'Follow creators you like from a character profile or Creator Workshop.';

  @override
  String get creator_follow_empty_followers_description =>
      'Players who follow you will appear here.';

  @override
  String get creator_follow_unknown_player => 'Unknown Player';

  @override
  String creator_follow_player_id(String playerId) {
    return 'ID: $playerId';
  }

  @override
  String get creator_follow_no_player_id => 'Player ID not set';

  @override
  String get creator_follow_following => 'Following';

  @override
  String get creator_follow_unfollow_title => 'Unfollow';

  @override
  String get creator_follow_unfollow_confirm =>
      'Are you sure you want to unfollow this creator?';

  @override
  String get creator_follow_unfollow => 'Unfollow';

  @override
  String interaction_history_load_failed(String error) {
    return 'Failed to load: $error';
  }

  @override
  String get creator_profile_report_creator => 'Report Creator';

  @override
  String get creator_profile_block_creator => 'Block Creator';

  @override
  String get creator_profile_report_login_required =>
      'Please sign in before reporting a creator';

  @override
  String get creator_profile_report_self_not_allowed =>
      'You cannot report your own creator profile';

  @override
  String creator_profile_report_reason_prompt1(String creatorName) {
    return 'Select a reason for reporting “$creatorName”:';
  }

  @override
  String get creator_profile_report_reason_inappropriate =>
      'Inappropriate or prohibited content';

  @override
  String get creator_profile_report_reason_harassment =>
      'Harassment, abuse, or hateful content';

  @override
  String get creator_profile_report_reason_impersonation =>
      'Impersonation or false identity';

  @override
  String get creator_profile_report_reason_spam =>
      'Spam or malicious promotion';

  @override
  String get creator_profile_report_success =>
      'Report received. Thank you for letting us know';

  @override
  String get creator_profile_report_failed =>
      'Failed to submit the report. Please try again later';

  @override
  String get creator_profile_block_login_required =>
      'Please sign in before blocking a creator';

  @override
  String get creator_profile_block_self_not_allowed =>
      'You cannot block yourself';

  @override
  String creator_profile_block_confirm(String creatorName) {
    return 'Are you sure you want to block “$creatorName”?\n\nAfter blocking, you will no longer see this creator’s public profile. Their existing public characters will also be added to your block list.';
  }

  @override
  String get creator_profile_block_confirm_button => 'Confirm Block';

  @override
  String creator_profile_block_success(String creatorName) {
    return 'Blocked “$creatorName”';
  }

  @override
  String get creator_profile_block_failed =>
      'Failed to block. Please try again later';

  @override
  String get creator_scene_edit_title_edit => 'Edit Scene';

  @override
  String get creator_scene_edit_title_add => 'Add Scene';

  @override
  String get creator_scene_edit_heading_edit =>
      'Refine the opening to this story';

  @override
  String get creator_scene_edit_heading_add => 'Create a new story opening';

  @override
  String get creator_scene_edit_scene_title_label => 'Scene Title';

  @override
  String get creator_scene_edit_scene_title_hint =>
      'Example: Reunion on a Rainy Night';

  @override
  String get creator_scene_edit_description_label => 'Scene Description';

  @override
  String get creator_scene_edit_description_hint =>
      'Describe when and where the story takes place, the relationships involved, and the situation.';

  @override
  String get creator_scene_edit_opening_label => 'Character Opening';

  @override
  String get creator_scene_edit_opening_hint =>
      'Write the character’s first reaction or first line upon entering this story.';

  @override
  String get creator_scene_edit_opening_note =>
      'The character opening will serve as the first act of this scene. Future conversations will continue to center on the character’s original persona.';

  @override
  String get creator_scene_edit_save_changes => 'Save Changes';

  @override
  String get creator_scene_edit_save_scene => 'Save Scene';

  @override
  String get creator_scene_edit_error_title_required =>
      'Please enter a scene title first.';

  @override
  String get creator_scene_edit_error_description_required =>
      'Please enter a scene description first.';

  @override
  String get creator_scene_edit_error_opening_required =>
      'Please enter a character opening first.';

  @override
  String get creator_scene_edit_save_failed =>
      'Failed to save. Please try again later.';

  @override
  String get creator_scene_delete_title => 'Delete Scene?';

  @override
  String get creator_scene_delete_target_fallback => 'this scene';

  @override
  String creator_scene_delete_confirm(String sceneTitle) {
    return 'Are you sure you want to delete “$sceneTitle”? This action cannot be undone.';
  }

  @override
  String get creator_scene_delete_failed =>
      'Failed to delete. Please try again later.';

  @override
  String get creator_scene_empty_title => 'No Creator Scenes Yet';

  @override
  String creator_scene_empty_description(String characterName) {
    return 'Create alternate storylines for $characterName,\nso players can begin from a different story.';
  }

  @override
  String get creator_scene_add => 'Add Scene';

  @override
  String get creator_scene_unnamed => 'Untitled Scene';

  @override
  String creator_scene_opening(String opening) {
    return 'Character Opening: $opening';
  }

  @override
  String get creator_scene_edit => 'Edit';

  @override
  String get creator_scene_delete => 'Delete';

  @override
  String get creator_scene_title => 'Creator Scenes';

  @override
  String get creator_scene_character_unavailable =>
      'Character information is currently unavailable.';

  @override
  String get creator_scene_load_failed =>
      'Failed to load scenes. Please try again later.';

  @override
  String get creator_scene_heading =>
      'Create different story openings for your character';

  @override
  String get custom_scene_edit_heading_edit =>
      'Refine this story that belongs only to you';

  @override
  String get custom_scene_edit_heading_add =>
      'Create a story just for this chat';

  @override
  String get custom_scene_edit_description_hint =>
      'Describe when and where the story takes place, the relationships involved, and the situation you want to begin with.';

  @override
  String get custom_scene_edit_note =>
      'Custom scenes do not include a preset character opening. Once you begin, the character will enter the story based on the scene description and their original persona.';

  @override
  String get moment_create_no_mentionable_characters =>
      'There are currently no characters you can mention.';

  @override
  String get moment_create_mention_my_characters => 'Mention My Characters';

  @override
  String get moment_create_no_matching_characters =>
      'No matching characters found';

  @override
  String get moment_create_my_character => 'My Character';

  @override
  String get moment_create_friend_character => 'Friend’s Character';

  @override
  String get moment_create_public_visibility_hint =>
      'This post will appear on the Moments Wall';

  @override
  String get moment_create_private_visibility_hint =>
      'Visible only within the designated circle';

  @override
  String get moment_create_add_image => 'Add Image';

  @override
  String get moment_create_mention_character => 'Mention Character';

  @override
  String get moment_edit_content_hint => 'Share what’s on your mind...';

  @override
  String get moment_forward_chat_preview => '[Forwarded a post]';

  @override
  String get feedback_image_too_large => 'Image size cannot exceed 10 MB';

  @override
  String get feedback_image_pick_failed =>
      'Unable to select an image. Please try again later';

  @override
  String get feedback_category_general => 'General Issue';

  @override
  String get feedback_category_bug => 'Bug Report';

  @override
  String get feedback_category_suggestion => 'Feature Suggestion';

  @override
  String get feedback_category_flower => 'Flower Points Issue';

  @override
  String get feedback_category_payment => 'Top-up / Payment Issue';

  @override
  String get feedback_category_ai_reply => 'AI Reply Issue';

  @override
  String get feedback_category_character_report => 'Report Character';

  @override
  String get feedback_category_moment_report => 'Report Post';

  @override
  String get feedback_screenshot_required_error =>
      'Please attach a screenshot for this type of issue so we can investigate';

  @override
  String get feedback_login_required =>
      'Please sign in before submitting a report';

  @override
  String get feedback_mail_received_title =>
      '【Case Created】We’ve Received Your Report';

  @override
  String feedback_mail_received_body(String caseNumber) {
    return 'We’ve received your report and will look into it as soon as possible.\n\nCase number: $caseNumber\n\nIf our support team has any updates, you’ll be notified through your LoveyDovey mailbox.';
  }

  @override
  String get feedback_submit_success =>
      'Your report was submitted successfully. Thank you for your feedback!';

  @override
  String get feedback_submit_failed =>
      'Failed to submit. Please check your connection and try again';

  @override
  String get feedback_category_section_title => 'Issue Type';

  @override
  String get feedback_reported_content_title => 'Reported Content';

  @override
  String get feedback_screenshot_required_title =>
      'Issue Screenshot (Required)';

  @override
  String get feedback_image_optional_title => 'Additional Image (Optional)';

  @override
  String get feedback_screenshot_required_description =>
      'Please attach a screenshot showing the issue so our team can verify what happened.';

  @override
  String get feedback_image_optional_description =>
      'If you have a relevant image, you can attach it to help our team investigate.';

  @override
  String get feedback_footer_message =>
      'Your feedback helps us continue improving the game experience. Thank you!';

  @override
  String get feedback_select_image_semantics => 'Select report image';

  @override
  String get feedback_opening_gallery => 'Opening gallery…';

  @override
  String get feedback_select_image_upload =>
      'Tap here to select an image to upload';

  @override
  String get feedback_image_requirements =>
      'Supports JPG and PNG, up to 10 MB per image';

  @override
  String get feedback_submitting_semantics => 'Submitting';

  @override
  String get feedback_submit_semantics => 'Submit report';

  @override
  String get feedback_submit_button => 'Submit';

  @override
  String get feedback_remove_image => 'Remove Image';

  @override
  String get feedback_selected_image => 'Image Selected';

  @override
  String get feedback_change_image => 'Change';

  @override
  String get profile_backpack_title => 'My Exclusive Backpack & Perks';

  @override
  String get profile_backpack_total_spent => 'Total Romantic Bond';

  @override
  String profile_backpack_total_spent_amount(int amount) {
    return 'NT\$ $amount';
  }

  @override
  String get profile_backpack_physical_gift_status =>
      'Physical Gift Box Unlock Status:';

  @override
  String get profile_backpack_vip_gift_title =>
      '【Ultimate Beloved】Exclusive Physical VIP Gift Box';

  @override
  String get profile_backpack_vip_gift_contents =>
      'Includes: exclusive handwritten letter + character-themed doll + official thank-you letter';

  @override
  String get profile_backpack_edit_shipping_info => 'Edit Shipping Information';

  @override
  String get profile_backpack_unlock_shipping_info =>
      'Unlocked! Tap here to enter your shipping information';

  @override
  String get profile_backpack_shipping_registered =>
      'Your shipping address has been registered successfully. We’ll prepare your gift as soon as possible!';

  @override
  String profile_backpack_amount_remaining(int amount) {
    return 'Spend another NT\$ $amount to unlock the grand physical reward!';
  }

  @override
  String get profile_backpack_hint =>
      'Tip: You can view other appearances and avatar frames in your backpack.';

  @override
  String get profile_backpack_close => 'Close';

  @override
  String get profile_physical_gift_title =>
      '【Ultimate Beloved】Physical Gift Box Unlocked';

  @override
  String get profile_physical_gift_description =>
      'Thank you for your extraordinary devotion to LoveyDovey!\nPlease enter your shipping information below, and we’ll send you an exclusive handwritten letter and a character-themed doll:';

  @override
  String get profile_physical_gift_recipient_name =>
      'Recipient’s Full Legal Name';

  @override
  String get profile_physical_gift_phone => 'Contact Number';

  @override
  String get profile_physical_gift_address =>
      'Full Shipping Address (Including Postal Code)';

  @override
  String get profile_physical_gift_character_name =>
      'Name of the Character Doll You Want';

  @override
  String get profile_physical_gift_character_hint =>
      'Example: Enter the character’s name';

  @override
  String get profile_physical_gift_fill_later => 'Fill In Later';

  @override
  String get profile_physical_gift_required_error =>
      'Please complete all shipping information and enter the name of your chosen character!';

  @override
  String get profile_physical_gift_submit_success =>
      'Your shipping information has been submitted successfully! Look forward to your special physical surprise!';

  @override
  String get profile_physical_gift_confirm_submit => 'Confirm Submission';

  @override
  String get profile_tooltip_announcement => 'Announcements';

  @override
  String get profile_tooltip_settings => 'Settings';

  @override
  String get profile_tooltip_backpack => 'My Backpack';

  @override
  String get profile_backpack_menu_title => 'My Backpack';

  @override
  String get profile_about_me_title => 'About Me';

  @override
  String get profile_tab_bio_title => 'Bio';

  @override
  String get profile_check_in_done => 'Checked In';

  @override
  String get profile_check_in => 'Check In';

  @override
  String get profile_check_in_done_subtitle => 'You’ve left your mark today';

  @override
  String get profile_check_in_not_done_subtitle =>
      'You haven’t checked in today';

  @override
  String get profile_likes_label => 'Likes';

  @override
  String get profile_heartbeat_diary_subtitle =>
      'Capture every heart-fluttering moment';

  @override
  String get profile_create_scene => 'Create Scene';

  @override
  String get profile_link_invalid => 'Invalid link format';

  @override
  String get profile_link_open_failed => 'Unable to open this link';

  @override
  String get profile_link_default_name => 'My Link';

  @override
  String get profile_publish_moment_short => 'Write This Moment';

  @override
  String edit_profile_default_link_name(int index) {
    return 'My Link $index';
  }

  @override
  String get edit_profile_done => 'Done';

  @override
  String get edit_profile_social_links => 'Social Media & Links';

  @override
  String get edit_profile_add_link => 'Add Link';

  @override
  String get edit_profile_link_name_hint => 'Link Name';

  @override
  String get edit_profile_link_url_hint => 'Enter Link';

  @override
  String get theme_name_starlight => 'Starlight Purple';

  @override
  String get theme_name_sakura => 'Sakura Pink';

  @override
  String get theme_name_ocean => 'Ocean Blue';

  @override
  String get theme_name_sunset => 'Sunset Orange';

  @override
  String get theme_name_mint => 'Forest Mint';

  @override
  String get theme_name_midnight => 'Midnight Mode';

  @override
  String get theme_name_custom => 'Custom Color';

  @override
  String get theme_selection_choose_theme => 'Choose Theme Color';

  @override
  String get theme_selection_title => 'Change the Mood';

  @override
  String get theme_selection_description =>
      'Choose a theme color you love and make LoveyDovey feel more like you.';

  @override
  String get theme_selection_preview => 'Preview';

  @override
  String get theme_selection_characters => 'Characters';

  @override
  String get theme_selection_posts => 'Posts';

  @override
  String theme_selection_previewing(String themeName) {
    return 'Currently previewing: $themeName';
  }

  @override
  String get theme_selection_apply => 'Apply Theme';

  @override
  String get theme_selection_restore_default => 'Restore Default';

  @override
  String get theme_selection_choose_color => 'Choose Your Signature Color';

  @override
  String theme_selection_applied(String themeName) {
    return 'Applied “$themeName”';
  }

  @override
  String get welcome_guide_help => 'How to Play';

  @override
  String get welcome_guide_start => 'Start Your Journey';

  @override
  String get welcome_guide_next => 'Next';

  @override
  String get welcome_guide_welcome_title => 'Welcome to LoveyDovey';

  @override
  String get welcome_guide_welcome_description =>
      'Here, every encounter could become an unforgettable story. We hope LoveyDovey will be by your side as you create beautiful memories together.';

  @override
  String get welcome_guide_chat_title => 'Chat Modes';

  @override
  String get welcome_guide_chat_description =>
      'LoveyDovey offers several chat modes, each with a different interactive experience.';

  @override
  String get welcome_guide_daily_title => 'Daily Mode';

  @override
  String get welcome_guide_daily_description =>
      'Keep each other company, share everyday moments, and enjoy relaxed conversations together.';

  @override
  String get welcome_guide_story_title => 'Story Mode';

  @override
  String get welcome_guide_story_description =>
      'Advance the character’s story and unlock more exclusive plots and interactions.';

  @override
  String get welcome_guide_immersive_title => 'Immersive Mode';

  @override
  String get welcome_guide_immersive_description =>
      'Experience more engaging and immersive conversations.';

  @override
  String get welcome_guide_chat_more =>
      'Learn more about chat modes in “Game Help.”';

  @override
  String get welcome_guide_encounter_title => 'Encounters';

  @override
  String get welcome_guide_encounter_description =>
      'Every character has a unique personality, story, and voice. When you meet a character you like, add them as a friend to chat, interact, share your life, and create memories together.';

  @override
  String get welcome_guide_more_title => 'More to Explore';

  @override
  String get welcome_guide_more_description =>
      'Discover collections, creators, the shop, and many other features. Visit “Game Help” to learn more.';

  @override
  String preference_selection_max_error(int count) {
    return 'You can select up to $count preferences.';
  }

  @override
  String get preference_selection_save_failed =>
      'Unable to save your preferences right now. Please try again later.';

  @override
  String get preference_selection_title => 'Who Would You Like to Meet?';

  @override
  String get preference_selection_description =>
      'Choose 3–5 types you like, and LoveyDovey will start getting to know you from here.';

  @override
  String get preference_selection_recommendation_note =>
      'Recommendations will gradually adapt to your actual interactions and become better suited to you.';

  @override
  String get preference_selection_selected => 'Selected';

  @override
  String get preference_selection_start => 'Let’s Start Here';

  @override
  String get preference_group_personality => 'Personality & Vibe';

  @override
  String get preference_group_relationship_age => 'Relationship・Age Dynamic';

  @override
  String get preference_group_story => 'Story Setting';

  @override
  String get preference_tag_gentle => 'Gentle';

  @override
  String get preference_tag_cold => 'Aloof';

  @override
  String get preference_tag_scheming => 'Cunning';

  @override
  String get preference_tag_tsundere => 'Tsundere';

  @override
  String get preference_tag_loyal => 'Devoted';

  @override
  String get preference_tag_yandere => 'Yandere';

  @override
  String get preference_tag_mysterious => 'Mysterious';

  @override
  String get preference_tag_healing => 'Comforting';

  @override
  String get preference_tag_gap_moe => 'Unexpected Contrast';

  @override
  String get preference_tag_older => 'Older';

  @override
  String get preference_tag_younger => 'Younger';

  @override
  String get preference_tag_ceo => 'Dominant CEO';

  @override
  String get preference_tag_school => 'School';

  @override
  String get preference_tag_workplace => 'Workplace';

  @override
  String get preference_tag_ancient => 'Historical';

  @override
  String get preference_tag_nonhuman => 'Nonhuman';

  @override
  String get encounter_load_failed =>
      'Failed to load encounter data. Please try again later.';

  @override
  String get encounter_no_available_characters =>
      'There are no characters available to encounter yet';

  @override
  String get encounter_category_empty =>
      'There are currently no characters in this category';

  @override
  String get encounter_category_all => 'All';

  @override
  String get encounter_category_new_characters => 'New Characters';

  @override
  String get encounter_category_xianxia => 'Xianxia';

  @override
  String get encounter_category_childhood_friend => 'Childhood Friends';

  @override
  String get encounter_category_master_disciple => 'Master & Disciple';

  @override
  String get encounter_category_sweet_romance => 'Sweet Romance';

  @override
  String get encounter_category_other => 'Other';

  @override
  String get character_edit_tab_character_settings => 'Character Settings';

  @override
  String get character_edit_test => 'Test';

  @override
  String get character_edit_supporting_basic_info => 'Basic Information';

  @override
  String get character_edit_supporting_main_setting =>
      'Relationship with Main Character';

  @override
  String get character_edit_supporting_main_description =>
      'Describe this supporting character’s relationship with the main character and their role in the story.';

  @override
  String get character_edit_banner_preview_hint =>
      'Tap the image to preview it in full size';

  @override
  String get character_edit_main_photo_hint =>
      'The first image will be used as the main avatar';

  @override
  String get character_edit_other_photos => 'Other Character Photos';

  @override
  String get character_edit_photo_action_hint =>
      'Tap a photo to preview it; tap the pencil to edit its settings';

  @override
  String character_edit_over_limit_warning(String label, String count) {
    return '$label exceeds the $count-character limit. Please revise it before publishing.';
  }

  @override
  String get memo_notification_channel_name => 'Memo Reminders';

  @override
  String get memo_notification_channel_description =>
      'Characters remind players about the memos they’ve set';

  @override
  String memo_notification_title(String characterName) {
    return '$characterName Reminds You';
  }

  @override
  String memo_notification_tsundere(String memoContent) {
    return 'It’s not like I’m worried about you. I just don’t want you to forget. Remember today: $memoContent';
  }

  @override
  String memo_notification_dominant(String memoContent) {
    return 'I’ve noted your schedule for you. Get it done on time. Remember today: $memoContent';
  }

  @override
  String memo_notification_yandere(String memoContent) {
    return 'You’re not allowed to forget, okay? I’ll always remember. Remember today: $memoContent';
  }

  @override
  String memo_notification_gentle(String memoContent) {
    return 'I was worried you might get busy and forget, so I wanted to remind you. Remember today: $memoContent';
  }

  @override
  String memo_notification_cold(String memoContent) {
    return 'A reminder for you. Remember today: $memoContent';
  }

  @override
  String memo_notification_sunny(String memoContent) {
    return 'Hey, you still have something important to do today! Don’t forget: $memoContent';
  }

  @override
  String memo_notification_lazy(String memoContent) {
    return 'I’d rather keep lying here, but I still have to remind you. Remember today: $memoContent';
  }

  @override
  String memo_notification_older(String memoContent) {
    return 'Be good and don’t forget what you need to do today. Remember: $memoContent';
  }

  @override
  String memo_notification_younger(String memoContent) {
    return 'I remembered it for you, just like I promised! Don’t forget today: $memoContent';
  }

  @override
  String memo_notification_mechanical(String memoContent) {
    return 'Reminder activated. Today’s task: $memoContent';
  }

  @override
  String memo_notification_default(String memoContent) {
    return 'Don’t forget today: $memoContent';
  }

  @override
  String get recommendation_load_failed =>
      'Unable to load recommendations right now. Please try again later.';

  @override
  String get recommendation_reload => 'Reload';

  @override
  String get recommendation_empty =>
      'There are no characters to recommend yet.';

  @override
  String get recommendation_title => 'Encounters Picked for You';

  @override
  String get recommendation_featured_title => 'Meet These Characters First';

  @override
  String get recommendation_featured_subtitle =>
      'We’ll place your best-matched encounters here first.';

  @override
  String get recommendation_matched_behavior_title =>
      'More Like Your Preferences';

  @override
  String get recommendation_matched_initial_title =>
      'Based on What You Liked at the Start';

  @override
  String get recommendation_matched_behavior_subtitle =>
      'Starting after day 4, your recent interactions will also influence the order.';

  @override
  String get recommendation_matched_initial_subtitle =>
      'For now, we’ll use the tags you initially selected to narrow down your matches.';

  @override
  String get recommendation_explore_title => 'You Might Also Like';

  @override
  String get recommendation_explore_subtitle =>
      'We’ll keep a little room for random discoveries, so you can occasionally meet someone unexpected.';

  @override
  String get recommendation_refreshing => 'Finding new encounters for you……';

  @override
  String get recommendation_badge_for_you => 'For You';

  @override
  String get recommendation_badge_featured => 'Featured Encounter';

  @override
  String get recommendation_badge_explore => 'Explore';

  @override
  String get recommendation_default_occupation_hint =>
      'Take a look—this might just be your next heart-fluttering encounter.';

  @override
  String get recommendation_explore_fallback =>
      'Try something different—it might be exactly what makes your heart skip a beat.';

  @override
  String get recommendation_behavior_hint_similar_type =>
      'You’ve recently spent more time with characters like this';

  @override
  String get recommendation_behavior_hint_forming =>
      'Your interaction preferences are gradually taking shape';

  @override
  String get recommendation_behavior_hint_recent =>
      'Selected based on your recent interactions';

  @override
  String recommendation_reason_liked_tags(String tags) {
    return 'Because you like・$tags';
  }

  @override
  String get recommendation_reason_popular =>
      'A lot of people have been checking this character out recently';

  @override
  String get recommendation_reason_default =>
      'This might be your next perfectly timed encounter';

  @override
  String get scene_delete_title => 'Delete Scene?';

  @override
  String scene_delete_content(String title) {
    return 'Are you sure you want to delete “$title”? This action cannot be undone.';
  }

  @override
  String get scene_unnamed => 'Untitled Scene';

  @override
  String get scene_cancel => 'Cancel';

  @override
  String get scene_delete => 'Delete';

  @override
  String get scene_delete_failed => 'Failed to delete. Please try again later.';

  @override
  String get scene_start_failed =>
      'Unable to start the scene right now. Please try again later.';

  @override
  String get scene_end_title => 'End Scene?';

  @override
  String get scene_end_content =>
      'You’ll return to the regular chat after ending the scene. Your current conversation history will not be deleted.';

  @override
  String get scene_end_action => 'End Scene';

  @override
  String get scene_ended => 'Scene Ended';

  @override
  String get scene_end_failed =>
      'Unable to end the scene right now. Please try again later.';

  @override
  String get scene_active_label => 'Currently Active';

  @override
  String scene_opening(String opening) {
    return 'Character Opening: $opening';
  }

  @override
  String get scene_edit => 'Edit';

  @override
  String get scene_start => 'Start Scene';

  @override
  String get scene_creator_load_failed => 'Failed to load creator scenes.';

  @override
  String get scene_creator_empty_title => 'No Creator Scenes Yet';

  @override
  String get scene_creator_empty_body =>
      'This character’s creator has not created any additional stories yet.';

  @override
  String get scene_custom_load_failed => 'Failed to load custom scenes.';

  @override
  String get scene_custom_empty_title => 'You Haven’t Created Any Scenes Yet';

  @override
  String get scene_custom_empty_body =>
      'Create a story that belongs only to you in this chat.';

  @override
  String get scene_add => 'Add Scene';

  @override
  String get scene_title => 'Scenes';

  @override
  String get scene_tab_creator => 'Creator Scenes';

  @override
  String get scene_tab_custom => 'Create Your Own';

  @override
  String get chat_book_player => 'Player';

  @override
  String get chat_book_title => 'Conversation History';

  @override
  String get chat_book_export_pdf => 'Export PDF';

  @override
  String get chat_book_brand => '— LoveyDovey';

  @override
  String get chat_book_change_cover => 'Change Cover';

  @override
  String get chat_book_cover_subtitle =>
      'Our Moments Together · Conversation Keepsake';

  @override
  String get chat_book_choose_cover => 'Choose Keepsake Cover';

  @override
  String get chat_book_initial_story => 'Initial Story';

  @override
  String chat_book_transcript_title(String characterName) {
    return '$characterName · Conversation History';
  }

  @override
  String chat_book_continuation(String name) {
    return '$name · Continued';
  }

  @override
  String get chat_book_previous_page => 'Previous Page';

  @override
  String get chat_book_next_page => 'Next Page';

  @override
  String get chat_book_photo_message => '〔Photo〕';

  @override
  String get chat_book_audio_message => '〔Voice Message〕';

  @override
  String get chat_book_generic_message => '〔Message〕';

  @override
  String chat_book_export_failed(String error) {
    return 'Failed to export PDF: $error';
  }

  @override
  String email_policy_open_failed(String title) {
    return 'Unable to open $title. Please check your connection and try again.';
  }

  @override
  String email_policy_read_instruction(String title) {
    return 'Please open and read the full $title first. After reading, return to LoveyDovey and tap “I Have Read and Agree.”';
  }

  @override
  String get email_policy_opening => 'Opening……';

  @override
  String email_policy_read_full(String title) {
    return 'Read Full $title';
  }

  @override
  String email_policy_opened_ready(String title) {
    return '$title has been opened. You can now confirm your agreement.';
  }

  @override
  String email_policy_not_opened(String title) {
    return '$title has not been opened yet.';
  }

  @override
  String get email_policy_cancel_login => 'Cancel Sign-In';

  @override
  String get email_policy_agree => 'I Have Read and Agree';

  @override
  String get email_policy_status_check_failed =>
      'Unable to verify your agreement status right now. Please try again later.';

  @override
  String get email_policy_login_notice =>
      'When you sign in for the first time or the terms are updated, you’ll be asked to read and agree to the Terms of Service and Privacy Policy.';

  @override
  String get email_policy_refresh => 'Refresh';

  @override
  String get email_policy_page_load_failed => 'Failed to Load Page';

  @override
  String get email_policy_check_network =>
      'Please check your connection and try again.';

  @override
  String get email_policy_reload => 'Reload';

  @override
  String get login_method_info_google_title => 'Quick Sign-In with Google';

  @override
  String get login_method_info_apple_title => 'Sign In with Apple';

  @override
  String get login_method_info_facebook_title => 'Sign In with Facebook';

  @override
  String get login_method_info_email_title => 'LoveyDovey Account (Email)';

  @override
  String get login_method_info_email_provider => 'LoveyDovey Account (Email)';

  @override
  String login_method_info_content(String providerName) {
    return 'Sign in to LoveyDovey using $providerName.\n\nPlease note:\n\n• $providerName and other sign-in methods use separate account systems.\n\n• If you create an account using $providerName, please continue signing in the same way.\n\n• Character data, chat history, and purchases are not shared between different sign-in methods.\n\nWe recommend continuing to use the same sign-in method after your first login to avoid creating separate accounts whose data cannot be shared.';
  }

  @override
  String get login_method_info_got_it => 'Got It';

  @override
  String creator_studio_delete_failed(String error) {
    return 'Failed to delete: $error';
  }

  @override
  String get creator_studio_subtitle =>
      'Collect inspiration, organize characters, and bring your creations to life at your own pace';

  @override
  String creator_studio_load_failed(String error) {
    return 'Failed to load Creator Studio: $error';
  }

  @override
  String get creator_studio_add_character => 'Add Character';

  @override
  String get creator_studio_public_title => 'Public Characters';

  @override
  String get creator_studio_public_subtitle =>
      'Published and discoverable by other players';

  @override
  String get creator_studio_public_empty => 'No public characters yet';

  @override
  String get creator_studio_private_title => 'Private Characters';

  @override
  String get creator_studio_private_subtitle => 'Visible only to you';

  @override
  String get creator_studio_private_empty => 'No private characters yet';

  @override
  String get creator_studio_draft_title => 'Drafts';

  @override
  String get creator_studio_draft_subtitle => 'Creations still in progress';

  @override
  String get creator_studio_draft_empty => 'No unfinished drafts yet';

  @override
  String get creator_studio_draft_empty_title => 'No Drafts Here Yet';

  @override
  String get creator_studio_draft_empty_hint =>
      'When inspiration strikes, save it here first';

  @override
  String get creator_studio_status_public => 'Public';

  @override
  String get creator_studio_status_private => 'Private';

  @override
  String get creator_studio_status_draft => 'Draft';

  @override
  String get creator_studio_character_load_failed =>
      'Failed to load character data';

  @override
  String get creator_studio_delete_draft_tooltip => 'Delete Draft';

  @override
  String get creator_studio_unnamed_creator => 'Unnamed Creator';

  @override
  String get creator_studio_no_bio => 'No bio added yet';

  @override
  String get chat_input_tools => 'Tools';

  @override
  String get chat_input_expand_tools => 'Show Tools';

  @override
  String get chat_input_stop => 'Stop';

  @override
  String get chat_input_send => 'Send';

  @override
  String get chat_side_menu_section_chat => 'Chat';

  @override
  String get chat_side_menu_section_relationship => 'Relationship';

  @override
  String get chat_side_menu_section_memory => 'Memory Management';

  @override
  String get character_navigator_confidential_title => 'Confidential File';

  @override
  String get character_navigator_unavailable_message =>
      'This character may have been made private, unpublished, archived for a policy violation, or deleted.';

  @override
  String get character_navigator_got_it => 'Got It';

  @override
  String get character_navigator_load_failed_title => 'Failed to Load';

  @override
  String get character_navigator_load_failed_message =>
      'Character data is temporarily unavailable. Please try again later.';

  @override
  String get character_navigator_confirm => 'OK';

  @override
  String get character_profile_add_bookmark => 'Save Character';

  @override
  String get character_profile_remove_bookmark => 'Remove from Saved';

  @override
  String get character_profile_pronoun_female => 'She';

  @override
  String get character_profile_pronoun_male => 'He';

  @override
  String get character_profile_pronoun_neutral => 'They';

  @override
  String get chat_home_pin_limit_reached =>
      'You can pin up to 3 chats. Please unpin another chat first.';

  @override
  String get chat_home_pinned_success => 'Chat Pinned';

  @override
  String get chat_home_unpinned_success => 'Chat Unpinned';

  @override
  String chat_home_pin_update_failed(String error) {
    return 'Failed to update pin status: $error';
  }

  @override
  String get chat_home_unpin => 'Unpin';

  @override
  String get chat_home_pin => 'Pin Chat';

  @override
  String chat_home_time_label(String time) {
    return 'Time: $time';
  }

  @override
  String get main_check_in_already_done => 'You’ve already checked in today';

  @override
  String get nav_recommend => 'For You';

  @override
  String get moments_auto_reply_title =>
      'Allow AI to Automatically Reply to Player Posts';

  @override
  String get moments_auto_reply_description =>
      'When enabled, the system may have this character reply to player posts.';

  @override
  String get mailOriginalQuestionLabel => 'Your Original Question';

  @override
  String get hidden_moments_empty_hint => 'There are no hidden posts yet';

  @override
  String get moment_search_unavailable =>
      'Search is temporarily unavailable. Please try again later.';

  @override
  String get moment_search_hint =>
      'Search public posts, characters, or creators';

  @override
  String get moment_search_instruction =>
      'Enter post content, a character name, or a creator name';

  @override
  String get moment_search_no_results => 'No related public posts found';

  @override
  String get settingsErrorTitle => 'Something Went Wrong';

  @override
  String get settingsChangePasswordSubtitle =>
      'Verify your current password, then set a new sign-in password';

  @override
  String get settingsCreatorGuidelines => 'Creator Guidelines';

  @override
  String get settingsPlayGuide => 'How to Play';

  @override
  String get language_selection_subtitle => 'Choose your preferred language';

  @override
  String get search_character_hint =>
      'Search characters, creators, occupations, or tags';

  @override
  String get search_character_clear => 'Clear';

  @override
  String get search_character_recent => 'Recent Searches';

  @override
  String get search_character_load_failed =>
      'Failed to load search data. Please try again later.';

  @override
  String get search_character_popular => 'Popular Right Now';

  @override
  String search_character_result_count(int count) {
    return 'Found $count characters';
  }

  @override
  String get shop_tab_monthly => 'Monthly Pass';

  @override
  String shop_joined_days(int days) {
    return 'You’ve been with LoveyDovey for $days days';
  }

  @override
  String get shop_vip_tier_1_title => 'Love at First Sight';

  @override
  String get shop_vip_tier_1_reward =>
      '20 Flower Points + Exclusive Newcomer Title';

  @override
  String get shop_vip_tier_2_title => 'Glimmering Heartbeat';

  @override
  String get shop_vip_tier_2_reward =>
      'Exclusive Avatar Frame 【Glimmering Heartbeat】';

  @override
  String get shop_vip_tier_3_title => 'Whispers Beneath the Stars';

  @override
  String get shop_vip_tier_3_reward =>
      'Exclusive Chat Bubble + 50 Flower Points';

  @override
  String get shop_vip_tier_4_title => 'Romantic Sunset';

  @override
  String get shop_vip_tier_4_reward => 'Exclusive App Icon';

  @override
  String get shop_vip_tier_5_title => 'Heart Aflutter';

  @override
  String get shop_vip_tier_5_reward =>
      'Screen Tap Effect (Lottie) + 100 Flower Points';

  @override
  String get shop_vip_tier_6_title => 'Eternal Vow';

  @override
  String get shop_vip_tier_6_reward =>
      'Advanced Animated Avatar Frame + 200 Flower Points';

  @override
  String get shop_vip_tier_7_title => 'Souls Entwined';

  @override
  String get shop_vip_tier_7_reward =>
      'Animated Chat Bubble Effect + Exclusive Advanced Title';

  @override
  String get shop_vip_tier_8_title => 'Devoted Only to You';

  @override
  String get shop_vip_tier_8_reward =>
      'Premium Animated Nameplate + 500 Flower Points';

  @override
  String get shop_vip_tier_9_title => 'Brilliant Galaxy';

  @override
  String get shop_vip_tier_9_reward =>
      'Exclusive Entrance Lottie Effect + Dedicated Customer Support';

  @override
  String get shop_vip_tier_10_title => 'Ultimate Beloved';

  @override
  String get shop_vip_tier_10_reward =>
      '【Exclusive Physical VIP Gift Box】 (Handwritten Letter + Character Doll)';

  @override
  String get shop_vip_total_bond => 'Total Romantic Bond';

  @override
  String get shop_vip_all_unlocked => 'You’ve unlocked all premium privileges!';

  @override
  String shop_vip_next_unlock(int amount) {
    return 'Top up another NT\$ $amount to unlock the next tier';
  }

  @override
  String get call_connecting => 'Connecting call...';

  @override
  String get call_listening_auto_send =>
      'Listening... (Will send automatically when you finish speaking)';

  @override
  String get call_listening_release_to_send => 'Listening... (Release to send)';

  @override
  String call_sending_transcript(String text) {
    return ' $text\n\n(Sending...)';
  }

  @override
  String get help_translation_fallback =>
      'The game guide is not yet available in this language. Traditional Chinese will be displayed for now.';

  @override
  String get help_all_categories => 'All';

  @override
  String get help_subtitle_companion => 'Everyday features and helpful tools';

  @override
  String get help_subtitle_ai_chat => 'Chat, voice, and smart interactions';

  @override
  String get help_subtitle_creation =>
      'Character settings and creation features';

  @override
  String get help_subtitle_explore => 'Explore characters and game content';

  @override
  String get help_subtitle_care => 'Gentle companionship and everyday care';

  @override
  String get help_subtitle_general => 'Common features and how to use them';

  @override
  String get chat_interact_fun => 'Fun Activities';

  @override
  String get memo_notification_permission_missing =>
      'Notifications are not enabled. The memo will still be saved, but you will not receive a system reminder.';

  @override
  String memo_saved_with_reminder(String characterName) {
    return 'Memo saved. $characterName will remind you!';
  }

  @override
  String get memo_saved_without_notification =>
      'Memo saved, but notifications are not enabled.';

  @override
  String memo_updated_with_reminder(String characterName) {
    return 'Memo updated. $characterName will remind you!';
  }

  @override
  String get memo_updated_without_notification =>
      'Memo updated, but notification permission is currently unavailable.';

  @override
  String memo_load_error(String error) {
    return 'An error occurred while loading data: $error';
  }

  @override
  String get story_summary_content_required => 'Story content cannot be empty';

  @override
  String get story_summary_edit_hint => 'Write your story together...';

  @override
  String get profile_section_basic_info => 'Basic Information';

  @override
  String get profile_section_about_me => 'About Me';

  @override
  String get dice_duel_you => 'You';

  @override
  String get dice_duel_result_saved => 'Duel result saved!';

  @override
  String get dice_duel_rolling => 'Gathering cosmic energy...';

  @override
  String get butterfly_loading_connecting => 'Connecting with time...';

  @override
  String get character_block_login_required =>
      'Please log in before blocking a character';

  @override
  String get character_block_self_forbidden =>
      'You cannot block a character you created';

  @override
  String get character_block_title => 'Block Character';

  @override
  String character_block_confirm_message(String characterName) {
    return 'Are you sure you want to block “$characterName”?\n\nAfter blocking, you will no longer see this character in recommended content such as Encounters and Moments.';
  }

  @override
  String get character_block_confirm => 'Block';

  @override
  String character_block_success(String characterName) {
    return 'Blocked “$characterName”';
  }

  @override
  String get character_block_failed =>
      'Failed to block the character. Please try again later';

  @override
  String get character_unblock_success => 'Character unblocked';

  @override
  String get character_unblock_failed =>
      'Failed to unblock the character. Please try again later';

  @override
  String get character_report_login_required =>
      'Please log in before reporting a character';

  @override
  String get character_report_self_forbidden =>
      'You cannot report a character you created';

  @override
  String get character_report_submitted =>
      'Report submitted. We will review it';

  @override
  String get character_report_open_failed =>
      'Unable to open the report page. Please try again later';

  @override
  String chat_loader_error(String error) {
    return 'Failed to load: $error';
  }

  @override
  String get announcement_connection_failed =>
      'Connection failed. Please try again later';

  @override
  String get announcement_latest => 'Latest';

  @override
  String announcement_published_at(String date) {
    return 'Published: $date';
  }

  @override
  String get announcement_operations_team => 'LoveyDovey Operations Team';

  @override
  String get legal_creator_guidelines => 'Creator Guidelines';

  @override
  String get legal_refresh => 'Refresh';

  @override
  String get legal_page_load_failed => 'Failed to load page';

  @override
  String get legal_check_connection_retry =>
      'Please check your internet connection and try again.';

  @override
  String get legal_reload => 'Reload';

  @override
  String get chat_web_purchase_unavailable =>
      'Purchases are currently unavailable on the web version. Please use the LoveyDovey app to purchase Flower Points or a subscription.';

  @override
  String get chat_dont_show_again => 'Don’t show this again';

  @override
  String get chat_menu_save_transcript => 'Save Chat History';

  @override
  String get chat_menu_reply_model => 'Response Model';

  @override
  String get chat_reply_model_menu_tip =>
      'The response model has moved! You can now find it in the menu at the top right.';

  @override
  String get defaultProfileName => 'Default Profile';

  @override
  String get creator_social_links_manage => 'Manage Social Links';

  @override
  String get creator_social_links_title => 'Personal & Social Links';

  @override
  String get creator_social_links_hint =>
      'Add the links you want to display publicly on your creator page. Blank fields will not be shown.';

  @override
  String get creator_social_links_website => 'Personal Website';

  @override
  String get creator_social_links_saved => 'Social links saved';

  @override
  String get creator_social_links_load_failed =>
      'Failed to load social links. Please try again later';

  @override
  String get creator_social_links_save_failed =>
      'Failed to save social links. Please try again later';

  @override
  String get creator_social_links_open_failed => 'Unable to open this link';

  @override
  String get chat_regenerate_bottom_tip =>
      'Regenerate has moved here! Use this when you want a different reply.';

  @override
  String get chat_continue_bottom_tip =>
      'Continue has moved here! Use this when you want the character to keep talking.';

  @override
  String get languageSelectionSubtitle =>
      'Choose the language you\'re most comfortable with';

  @override
  String get chatStatusBarTitle => 'Status';

  @override
  String get chatStatusBarSubtitle => 'Choose what to display in the chat';

  @override
  String get chatStatusMood => 'Mood';

  @override
  String get chatStatusOutfit => 'Outfit';

  @override
  String get chatStatusRelationship => 'Relationship';

  @override
  String get chatStatusThought => 'Thoughts';

  @override
  String get chatStatusWeather => 'Weather';

  @override
  String get chatStatusCurrentState => 'Current state';

  @override
  String get chatStatusAction => 'Action';

  @override
  String get chatStatusAffinity => 'Affection';

  @override
  String get chatPreferenceTitle => 'Chat Preferences';

  @override
  String get chatPreferenceSubtitle =>
      'These settings apply only to this chat and stay active until you edit or clear them.';

  @override
  String get chatPreferenceHint =>
      'For example:\\nDon\'t call me baby\\nKeep replies shorter\\nDon\'t frequently add actions or expressions for me';

  @override
  String get chatPreferenceClear => 'Clear';

  @override
  String get chatSettingsDone => 'Done';

  @override
  String get chat_mode_resonance => 'Resonance';

  @override
  String get chat_mode_gemini_cost => 'First 10 per day free, then 1 point';

  @override
  String get chat_mode_gemini_desc =>
      'Best for casual chats and everyday companionship.';

  @override
  String get chat_mode_story_cost => '5 points';

  @override
  String get chat_mode_immersive_cost => '7 points';

  @override
  String get chat_mode_resonance_cost => '10 points';

  @override
  String get chat_mode_resonance_desc =>
      'Extends emotions, relationship tension, and character reactions with greater nuance.';

  @override
  String get chat_mode_gemini_cost_short => '1 Flower';

  @override
  String get chat_mode_story_cost_short => '5 Flowers';

  @override
  String get chat_mode_immersive_cost_short => '7 Flowers';

  @override
  String get chat_mode_resonance_cost_short => '10 Flowers';

  @override
  String get notification_channel_chat_description =>
      'Used to receive the latest replies from characters and game reminders.';

  @override
  String get subscription_star_contract_name =>
      'Lianlian Shiguang · Star Covenant';

  @override
  String moment_notification_comment_on_your_post(
      Object commentText, Object senderNickname) {
    return '$senderNickname commented on your post: “$commentText”';
  }

  @override
  String get moment_notification_new_reply_title =>
      'New reply on your post! 💬';

  @override
  String get moment_notification_character_popularity_title =>
      'Character popularity is soaring! 🔥';

  @override
  String get font_size_small => 'Small';

  @override
  String get font_size_standard => 'Standard';

  @override
  String get font_size_slightly_large => 'Slightly Large';

  @override
  String get font_size_large => 'Large';

  @override
  String get font_size_extra_large => 'Extra Large';

  @override
  String get font_selection_title => 'Font';

  @override
  String get font_selection_description =>
      'Choose the font that feels best for reading stories and chatting.';

  @override
  String get font_size_title => 'Font Size';

  @override
  String get font_selection_tagline =>
      'Write your story with the one you love, once again.';

  @override
  String font_selection_applied_message(Object value1) {
    return 'Applied “$value1”';
  }

  @override
  String get font_selection_local_storage_note =>
      'Font and size are applied immediately and saved on this device. Restoring the default appearance will reset to “Shiguang Serif + Standard”.';

  @override
  String get inbox_customer_service_report => 'Customer Support Report';

  @override
  String get inbox_content_text_message_player_title_send =>
      'Title submitted by player';

  @override
  String get inbox_content_text_message_player_content_send =>
      'Content submitted by player';

  @override
  String avatar_frame_equipped_message(Object value1) {
    return 'Equipped “$value1”';
  }

  @override
  String get avatar_frame_unequip_frame_snackbar => 'Avatar frame removed';

  @override
  String get avatar_frame_unequip_frame_message_event => 'Event Avatar Frame';

  @override
  String get avatar_frame_message => 'Avatar Frame';

  @override
  String avatar_frame_load_failed(Object value1) {
    return 'Failed to load avatar frames: $value1';
  }

  @override
  String get avatar_frame_parse_frames_message_select =>
      'Choose the avatar frame you want to use';

  @override
  String get avatar_frame_parse_frames_message_event =>
      'Event avatar frames are kept permanently after obtaining them and can be changed or removed at any time.';

  @override
  String get avatar_frame_parse_frames_title => 'Do not use an avatar frame';

  @override
  String get avatar_frame_parse_frames_subtitle_avatar =>
      'Show original avatar';

  @override
  String get avatar_frame_parse_frames_message_event_shop_redeem_current =>
      'You do not own any avatar frames yet.\nRedeemed event-shop frames will appear here.';

  @override
  String get avatar_frame_parse_frames_message_event_variant_b =>
      'Limited Event Avatar Frame';

  @override
  String get background_settings_message => 'Limited Backgrounds';

  @override
  String get background_title_exclusive_photo_current =>
      'No exclusive photos yet';

  @override
  String get background_subtitle_unlock_character_photo =>
      'Character photos you unlock later will appear here.';

  @override
  String get background_title_login => 'Log in to view limited backgrounds';

  @override
  String get background_subtitle_redeem_chat_event =>
      'Chat backgrounds obtained from events are saved here.';

  @override
  String get background_title => 'No limited backgrounds obtained yet';

  @override
  String get background_subtitle_event_shop_redeem_chat =>
      'Chat backgrounds redeemed from event shops will appear here.';

  @override
  String get background_is_limited_background_type_message_chat_event =>
      'Limited Event Chat Background';

  @override
  String background_is_limited_background_type_message_current_chat(
      Object value1) {
    return 'Set “$value1” as the background for the current chat?';
  }

  @override
  String character_edit_message_character_settings(Object value1) {
    return '[Character personality and settings]\n$value1';
  }

  @override
  String character_edit_message(Object value1) {
    return '[Speech tone and style]\n$value1';
  }

  @override
  String character_edit_message_variant_b(Object value1) {
    return '[Social and environmental interactions]\n$value1';
  }

  @override
  String character_edit_save_to_draft_message_current_character(Object value1) {
    return 'Current main character: [$value1]\n';
  }

  @override
  String character_edit_message_back(Object result) {
    return '🚪 Returning to the original ProfilePage: $result';
  }

  @override
  String character_edit_save_character_message(Object value1) {
    return '📦 Preparing to migrate $value1 memory fragments:';
  }

  @override
  String character_edit_message_complete(Object value1) {
    return '✅ Migrated $value1 memory fragments';
  }

  @override
  String character_edit_preload_first_voice_sample_message_background_start(
      Object voiceId) {
    return '⏳ Starting background preload of the first Voice: $voiceId';
  }

  @override
  String get character_edit_preload_first_voice_sample_message_update =>
      '⚠️ Voice list updated; skipping outdated preload results';

  @override
  String
      get character_edit_preload_first_voice_sample_message_background_complete =>
          '✅ Background preload of the first Voice completed';

  @override
  String get character_edit_preload_first_voice_sample_message_failed =>
      '⚠️ Failed to preload the first Voice:';

  @override
  String character_edit_preload_first_voice_sample_message(Object value1) {
    return '✅ matchVoiceFromBank returned: $value1';
  }

  @override
  String get character_edit_error_voice =>
      'Invalid voice service response format';

  @override
  String get character_edit_error_voice_variant_b =>
      'Voice service did not return previews';

  @override
  String character_edit_message_success_voice_match(Object value1) {
    return '✅ Successfully matched $value1 Voice Bank voices';
  }

  @override
  String get character_edit_message_failed_match =>
      '========== Voice Bank matching failed ==========';

  @override
  String get character_edit_message_error_match =>
      '========== Unknown Voice Bank matching error ==========';

  @override
  String get character_edit_preview_voice_sample_error_preview =>
      'Invalid preview service response format';

  @override
  String get character_edit_preview_voice_sample_error_preview_variant_b =>
      'Preview audio data is empty';

  @override
  String get character_edit_preview_voice_sample_error_failed_preview =>
      'Failed to parse preview audio';

  @override
  String get character_edit_test_voice_settings_message_failed =>
      '========== testVoiceSettings failed ==========';

  @override
  String character_edit_confirm_voice_selection_message_selected(
      Object realVoiceId) {
    return '✅ Selected actual Voice ID: $realVoiceId';
  }

  @override
  String
      get character_edit_confirm_voice_selection_message_save_failed_select =>
          '========== Failed to save Voice Bank selection ==========';

  @override
  String
      get character_edit_confirm_voice_selection_message_failed_voice_selected =>
          '========== Failed to select Voice Bank voice ==========';

  @override
  String get character_to_map_message_creator => 'Mysterious Creator';

  @override
  String get character_get_character_by_id_message_load_background_story =>
      'Loading backstory...';

  @override
  String get character_get_character_by_id_message_sync =>
      'Syncing opening story...';

  @override
  String get character_get_character_by_id_message =>
      'Preparing opening line...';

  @override
  String get character_get_character_by_id_message_background =>
      'Loading background...';

  @override
  String get character_get_character_by_id_message_load =>
      'Loading world setting...';

  @override
  String get character_get_character_by_id_message_load_settings =>
      'Loading core character settings...';

  @override
  String get character_get_character_by_id_message_variant_b =>
      'Loading personality...';

  @override
  String get character_get_character_by_id_message_appearance =>
      'Loading appearance description...';

  @override
  String get character_get_character_by_id_message_variant_c =>
      'Loading speaking style...';

  @override
  String get character_get_character_by_id_message_load_variant_b =>
      'Not loaded yet';

  @override
  String get character_get_character_by_id_message_variant_d => 'Stranger';

  @override
  String get character_get_character_by_id_message_load_variant_c =>
      'Loading dialogue examples...';

  @override
  String get character_get_character_by_id_message_variant_e => 'First Meeting';

  @override
  String get character_get_character_by_id_message_variant_f => 'Acquainted';

  @override
  String get character_get_character_by_id_message_variant_g => 'Flirting';

  @override
  String get chat_input_message_sticker => 'Sticker';

  @override
  String get chat_text => 'You’ve reached today’s free casual chat limit';

  @override
  String get chat_message_flowers_today_continue =>
      'You’ve used all 10 free casual chats for today.\n\nEach casual chat will now cost 1 Flower. Continue?';

  @override
  String get chat_text_continue => 'Agree and Continue';

  @override
  String get chat_empty_message_label_current_sticker =>
      'No stickers are currently available.';

  @override
  String get chat_empty_message_label_sticker =>
      'No recently used stickers yet';

  @override
  String get chat_empty_message_label_sticker_variant_b =>
      'No favorite stickers yet';

  @override
  String get chat_empty_message_label_current_sticker_variant_b =>
      'No stickers are currently available';

  @override
  String get chat_empty_message_sticker => 'My Stickers';

  @override
  String get chat_empty_message => 'Recently Used';

  @override
  String get chat_empty_message_variant_b => 'Favorites';

  @override
  String get chat_send_sticker_message_current_unavailable_sticker =>
      'This sticker is currently unavailable';

  @override
  String chat_message_theater(Object sceneTitle) {
    return '—— Theater · $sceneTitle ——';
  }

  @override
  String get chat_handle_regenerate_button_message_character_reply_again =>
      'The character’s previous reply will be regenerated.';

  @override
  String creator_profile_reason_tile_message_report_select_reason(
      Object creatorName) {
    return 'Choose a reason for reporting “$creatorName”:';
  }

  @override
  String get widget_key_message => 'Status';

  @override
  String get widget_key_message_variant_b => 'Location';

  @override
  String get widget_label_character => 'No character status yet';

  @override
  String get widget_format_post_time_label_moment_latest => 'Latest Post';

  @override
  String get widget_format_post_time_label_update_moment =>
      'Just updated a post';

  @override
  String widget_format_post_time_label_minutes_ago_update_moment(
      Object value1) {
    return 'Updated a post $value1 minutes ago';
  }

  @override
  String widget_format_post_time_label_hours_ago_update_moment(Object value1) {
    return 'Updated a post $value1 hours ago';
  }

  @override
  String get widget_format_post_time_label_update_moment_days =>
      'Updated a post yesterday';

  @override
  String widget_format_post_time_label_update_moment_days_ago(Object value1) {
    return 'Updated a post $value1 days ago';
  }

  @override
  String widget_format_post_time_label_update_moment_variant_b(
      Object value1, Object value2) {
    return 'Updated a post on $value1/$value2';
  }

  @override
  String get widget_format_post_time_message_share_photo => 'Shared a photo';

  @override
  String get widget_format_post_time_message_update_moment =>
      'Posted an update';

  @override
  String get widget_format_post_time_message_current_character_moment =>
      'No character posts yet';

  @override
  String get widget_extract_daily_quote_message => 'Location:';

  @override
  String get widget_format_daily_quote_time_message_today =>
      'No quote for today yet';

  @override
  String get widget_load_period_care_state_message_today =>
      '“Don’t push yourself too hard today. I’ll stay with you and take it slow.”';

  @override
  String widget_load_period_care_state_message_period_days(Object dayCount) {
    return 'Day $dayCount of your period';
  }

  @override
  String get widget_load_period_care_state_message_days =>
      '“Try to rest a little earlier these days. Don’t wear yourself out.”';

  @override
  String get widget_load_period_care_state_message_today_start =>
      'Expected to start today';

  @override
  String widget_load_period_care_state_message_days_variant_b(
      Object daysUntil) {
    return 'Expected in $daysUntil days';
  }

  @override
  String get widget_load_period_care_state_message_today_variant_b =>
      '“You’ve worked hard. Take good care of yourself today.”';

  @override
  String get widget_load_period_care_state_message_period_end =>
      'Period just ended';

  @override
  String get widget_load_period_care_state_message_today_variant_c =>
      '“Remember to take good care of yourself today too.”';

  @override
  String get widget_load_period_care_state_message_current_reminder =>
      'No special cycle reminder right now';

  @override
  String get widget_load_period_care_state_message =>
      'Not enough cycle records yet';

  @override
  String get widget_parse_character_birthday_message => 'Year';

  @override
  String get widget_parse_character_birthday_message_variant_b => 'Month';

  @override
  String get widget_build_birthday_countdown_lines_message_character_birthday =>
      'Character Birthday';

  @override
  String get widget_build_birthday_countdown_lines_message_birthday_settings =>
      'Birthday not set';

  @override
  String widget_build_birthday_countdown_lines_message_birthday_countdown(
      Object birthdayLabel) {
    return 'Until his birthday · $birthdayLabel';
  }

  @override
  String get widget_build_birthday_countdown_lines_message_today =>
      'It’s today';

  @override
  String widget_build_birthday_countdown_lines_message_days(Object days) {
    return '$days days left';
  }

  @override
  String get widget_build_birthday_countdown_lines_message => 'Met him';

  @override
  String get widget_build_birthday_countdown_lines_message_variant_b =>
      'No meeting record yet';

  @override
  String widget_build_birthday_countdown_lines_message_days_variant_b(
      Object value1) {
    return '$value1 days';
  }

  @override
  String get widget_build_birthday_countdown_lines_message_variant_c =>
      'Important Day';

  @override
  String get widget_build_birthday_countdown_lines_message_date_select =>
      'No date selected';

  @override
  String widget_build_birthday_countdown_lines_message_elapsed_days(
      Object value1) {
    return '$value1 days ago';
  }

  @override
  String get widget_settings_remove_title_character_latest =>
      'Character’s Latest Post';

  @override
  String get widget_settings_remove_subtitle_moment_latest =>
      'See his latest update without opening the app.';

  @override
  String get widget_settings_remove_title_period => 'Period Care';

  @override
  String get widget_settings_remove_subtitle_character_end =>
      'A little more care from your character before, during, and after your period.';

  @override
  String get widget_settings_remove_title => 'Today’s Quote';

  @override
  String get widget_settings_remove_subtitle_days =>
      'Every day, a line will be waiting for you on your home screen.';

  @override
  String get widget_settings_remove_title_reminder =>
      'Anniversaries / Reminders';

  @override
  String get widget_settings_remove_subtitle_character_birthday_reminder =>
      'Remember when you met and birthdays together, and let your character remind you of important things.';

  @override
  String get widget_settings_remove_title_character => 'Character Status';

  @override
  String get widget_settings_remove_subtitle_chat_latest_mood =>
      'Bring the latest mood, status, and location from your chat to your home screen.';

  @override
  String get widget_settings_size_label => 'Medium';

  @override
  String get widget_settings_size_label_message_send =>
      'Request to add to home screen sent.';

  @override
  String get widget_settings_size_label_message_try_again_later_failed =>
      'Failed to add to home screen. Please try again later.';

  @override
  String get widget_settings_edit_saved_widget_message_character_reminder_again =>
      'The old “Character To-do Reminder” has been merged into “Anniversaries / Reminders”. Please create it again.';

  @override
  String get widget_settings_delete_saved_widget_title_delete_small =>
      'Delete widget?';

  @override
  String
      widget_settings_delete_saved_widget_message_stop_display_long_press_home_after_delete(
          Object value1, Object value2) {
    return 'Delete “$value1 · $value2”?\n\nAfter deletion, this widget will stop showing character content and will prompt the player to long-press the home screen to remove it.';
  }

  @override
  String get widget_settings_delete_saved_widget_message_delete_settings_small =>
      'Widget settings deleted. The corresponding home-screen widget has been disabled.';

  @override
  String get widget_settings_message_desktop_widget => 'Home Screen Widgets';

  @override
  String get widget_settings_message_character_days =>
      'Let your favorite character be part of every day.';

  @override
  String get widget_settings_message_small => 'My Widgets';

  @override
  String get widget_settings_message_desktop_widget_variant_b =>
      'No home-screen widgets yet';

  @override
  String get widget_settings_message_character_reminder =>
      'Choose a favorite character and show their reminders, posts, or status on your home screen.';

  @override
  String widget_settings_message_size(Object value1) {
    return '$value1 size';
  }

  @override
  String get widget_settings_tooltip => 'Add to Home Screen';

  @override
  String get widget_settings_tooltip_small => 'Edit Widget';

  @override
  String get widget_settings_tooltip_delete_small => 'Delete Widget';

  @override
  String get widget_settings_message_desktop_widget_variant_c =>
      'Add Home Screen Widget';

  @override
  String get widget_settings_message_character_photo_content_select_small =>
      'Each widget can independently choose a character, character photo, and displayed content. You can also place multiple characters on your home screen.';

  @override
  String get widget_settings_desktop_type_selection_message_select_small =>
      'Choose Widget';

  @override
  String get widget_settings_desktop_type_selection_message_select =>
      'First choose how you want your character to accompany you on the home screen.';

  @override
  String
      get widget_settings_go_to_photo_step_message_try_again_later_failed_load_character_photo =>
          'Failed to load character photos. Please try again later.';

  @override
  String get widget_settings_message_character_select => 'Choose Character';

  @override
  String get widget_settings_message_character_friend_days =>
      'Only characters you have added as friends or chatted with are shown.';

  @override
  String get widget_settings_hint_character_search => 'Search Characters';

  @override
  String get widget_settings_message_try_again_later_failed_load_character =>
      'Failed to load characters. Please try again later.';

  @override
  String get widget_settings_message_current_character_chat_friend_add =>
      'No matching characters right now. Chat with a character first, or add them as a friend.';

  @override
  String get widget_settings_message_character_photo_select =>
      'Next · Choose Character Photo';

  @override
  String
      get widget_settings_desktop_photo_selection_message_character_photo_select =>
          'Choose Character Photo';

  @override
  String
      widget_settings_desktop_photo_selection_message_current_affection_unlocked_photo(
          Object value1) {
    return 'Current affection $value1 · Unlocked photos can be used directly.';
  }

  @override
  String
      get widget_settings_desktop_photo_selection_message_current_character_photo =>
          'This character currently has no available photos.';

  @override
  String
      widget_settings_desktop_photo_selection_message_required_affection_unlock_photo(
          Object value1) {
    return 'Affection $value1 is required to unlock this photo.';
  }

  @override
  String get widget_settings_message_photo_public => 'Public Photo';

  @override
  String widget_settings_message_unlock(Object value1) {
    return 'Unlock at Affection $value1';
  }

  @override
  String widget_settings_message_unlocked(Object value1) {
    return 'Unlocked · Affection $value1';
  }

  @override
  String get widget_settings_message_content_settings =>
      'Next · Set Display Content';

  @override
  String get widget_settings_open_preview_message_player_select =>
      'Please select an event / to-do created by a player first.';

  @override
  String get widget_settings_pick_custom_memo_event_message_login_account =>
      'Please log in first.';

  @override
  String
      get widget_settings_pick_custom_memo_event_message_memo_current_character =>
          'This character has no events / memos yet.';

  @override
  String get widget_settings_pick_custom_memo_event_message_player_select =>
      'Select a player-created event';

  @override
  String get widget_settings_message_try_again_later_failed_load =>
      'Failed to load events. Please try again later.';

  @override
  String get widget_settings_message_content_settings_variant_b =>
      'Set Display Content';

  @override
  String get widget_settings_subtitle_content =>
      'Adjust what you want to see on your home screen.';

  @override
  String get widget_settings_message_small_variant_b => 'Next · Preview Widget';

  @override
  String get widget_settings_title => 'Post Display';

  @override
  String get widget_settings_title_variant_b => 'Show Post Image';

  @override
  String get widget_settings_title_variant_c => 'Show Like Count';

  @override
  String get widget_settings_title_comment => 'Show Comment Count';

  @override
  String get widget_settings_title_variant_d => 'Privacy & Companionship';

  @override
  String get widget_settings_title_variant_e => 'Privacy Mode';

  @override
  String get widget_settings_subtitle_period_character =>
      'Only show the character’s care on the home screen without directly displaying period information.';

  @override
  String get widget_settings_title_variant_f => 'Detailed Mode';

  @override
  String get widget_settings_subtitle_end =>
      'Can show cycle states such as approaching, ongoing, or just ended.';

  @override
  String get widget_settings_title_variant_g => 'Show Cycle Status';

  @override
  String get widget_settings_title_time => 'Show Time';

  @override
  String get widget_settings_title_update => 'Update Method';

  @override
  String get widget_settings_message_update_days => 'Update once a day';

  @override
  String get widget_settings_message_update =>
      'Update whenever the app is opened';

  @override
  String get widget_settings_text_update => 'Update after opening the app';

  @override
  String get widget_settings_title_content => 'Anniversary Content';

  @override
  String get widget_settings_title_days => 'Days Since Meeting';

  @override
  String get widget_settings_subtitle_character_today_days =>
      'Show the number of days since you and the character met.';

  @override
  String get widget_settings_subtitle_character_birthday =>
      'Show how long until the character’s birthday.';

  @override
  String get widget_settings_title_player => 'Player-created Event / To-do';

  @override
  String get widget_settings_message_memo_character_select_reminder =>
      'Choose an event or to-do from this character’s memos / reminders.';

  @override
  String widget_settings_message_selected(Object _selectedMemoContent) {
    return 'Selected: $_selectedMemoContent';
  }

  @override
  String get widget_settings_message_select => 'Select up to 3 items';

  @override
  String get widget_settings_message_character =>
      'Character status can show up to 3 items.';

  @override
  String get widget_settings_message_small_variant_c => 'Preview Widget';

  @override
  String get widget_settings_title_confirm => 'Final Check';

  @override
  String get widget_settings_subtitle_large =>
      'See roughly how it will look on your home screen first.';

  @override
  String get widget_settings_title_size => 'Size';

  @override
  String get widget_settings_title_variant_h => 'Layout';

  @override
  String get widget_settings_label_photo => 'Full-screen Photo';

  @override
  String get widget_settings_label_character => 'Character Card';

  @override
  String get widget_settings_message_sync => 'Syncing…';

  @override
  String get widget_settings_message_desktop_widget_add =>
      'Add Home Screen Widget';

  @override
  String get widget_settings_sample_lines_message_today_end =>
      '“Finished a little earlier than expected today.”';

  @override
  String get widget_settings_sample_lines_message_days =>
      '“Don’t push yourself too hard these days.”';

  @override
  String get widget_settings_sample_lines_message_period =>
      'Period in progress';

  @override
  String get widget_settings_sample_lines_message_today =>
      '“Get a little more rest today.”';

  @override
  String get widget_settings_sample_lines_message_today_variant_b =>
      '“Don’t forget to eat properly today too.”';

  @override
  String get widget_settings_sample_lines_label_birthday_countdown =>
      'Until his birthday';

  @override
  String get widget_settings_sample_lines_label_days => '12 days left';

  @override
  String get widget_settings_sample_lines_label_days_variant_b => '128 days';

  @override
  String get widget_settings_sample_lines_message_mood =>
      'Mood | A little tired';

  @override
  String get widget_settings_sample_lines_message_end =>
      'Status | Just finished work';

  @override
  String get widget_settings_sample_lines_message =>
      'Location | Downstairs at the office';

  @override
  String get widget_settings_sample_lines_message_variant_b =>
      'Relationship | Lover';

  @override
  String get widget_settings_sample_lines_message_variant_c =>
      'Outfit | Light gray knit sweater';

  @override
  String get widget_settings_sample_lines_message_days_variant_b =>
      'Weather | Slightly cool';

  @override
  String get widget_settings_sample_lines_message_variant_d =>
      'Thought | Want to see you sooner';

  @override
  String get widget_settings_sample_lines_message_variant_e =>
      'Action | Tidying the desk';

  @override
  String get widget_settings_sample_lines_message_affection =>
      'Affection | Calm and close';

  @override
  String get edit_profile_message => 'Profile Decoration';

  @override
  String get edit_profile_message_current => 'Not in use';

  @override
  String
      get event_memory_character_load_characters_message_login_character_select =>
          'Please log in before choosing a character';

  @override
  String get event_memory_character_center_message_memory_select =>
      'Choose who you want to share this memory with';

  @override
  String get event_memory_character_center_message_character_friend_add =>
      'Only characters you created yourself and characters added as friends will appear here.';

  @override
  String get event_memory_character_center_message_current_character_select =>
      'No characters are available to select right now';

  @override
  String get event_memory_character_center_message_public_character_character_friend_add =>
      'Create your own character, or add a public character you like as a friend first.';

  @override
  String get event_memory_character_message_character_select =>
      'Please select a character first';

  @override
  String event_memory_character_message_continue(Object value1) {
    return 'Continue with $value1';
  }

  @override
  String get event_memory_character_card_message_private => 'Mine · Private';

  @override
  String get event_memory_character_error_label_load_again => 'Reload';

  @override
  String
      get event_memory_collection_show_collection_intro_if_needed_message_collection =>
          'Shiguang Collection';

  @override
  String get event_memory_collection_show_collection_intro_if_needed_message_collection_content =>
      'This is your collection list, where you can view everything you’ve saved.';

  @override
  String get event_memory_collection_text_collection_login =>
      'Please log in to view your collection';

  @override
  String get event_memory_collection_message_memory => 'Memories';

  @override
  String get event_memory_collection_message_chat_background =>
      'Chat Backgrounds';

  @override
  String get event_memory_collection_message_avatar_frame_collection =>
      'No avatar frames collected yet';

  @override
  String get event_memory_collection_message_avatar_frame =>
      'Limited avatar frames you obtain later will appear here.';

  @override
  String get event_memory_collection_message_collection_sticker =>
      'No stickers collected yet';

  @override
  String get event_memory_collection_message_sticker =>
      'Stickers you collect later will be stored here.';

  @override
  String get event_memory_collection_message_collection_chat_background =>
      'No chat backgrounds collected yet';

  @override
  String get event_memory_collection_message_chat_background_variant_b =>
      'Limited chat backgrounds you obtain later will appear here.';

  @override
  String get event_memory_collection_tab_title_collection_temporary =>
      'Temporarily unable to load collection';

  @override
  String get event_memory_collection_tab_title_collection_memory =>
      'No memories collected yet';

  @override
  String get event_memory_collection_tab_subtitle_limited_memory_complete =>
      'After completing a limited memory, you can keep your favorite moments here.';

  @override
  String get event_memory_collection_item_card_label => 'Limited Item';

  @override
  String get event_memory_collection_confirm_delete_owned_item_message_delete =>
      'Delete limited item?';

  @override
  String
      event_memory_collection_confirm_delete_owned_item_message_after_delete_unavailable(
          Object _itemTypeLabel) {
    return 'After deletion, you will no longer be able to use this $_itemTypeLabel,';
  }

  @override
  String
      get event_memory_collection_confirm_delete_owned_item_message_collection =>
          'and it will no longer appear in “Shiguang Collection”.\n\n';

  @override
  String get event_memory_collection_confirm_delete_owned_item_message_unavailable =>
      'This means you will give up the limited item you obtained, and this action cannot be undone.\n\n';

  @override
  String
      event_memory_collection_confirm_delete_owned_item_message_delete_variant_b(
          Object value1) {
    return 'Are you sure you want to delete “$value1”?';
  }

  @override
  String
      get event_memory_collection_confirm_delete_owned_item_message_delete_variant_c =>
          'Limited item deleted';

  @override
  String get event_memory_collection_confirm_delete_owned_item_message_not_found_delete =>
      'This limited item could not be found and may already have been deleted';

  @override
  String
      get event_memory_collection_confirm_delete_owned_item_message_collection_current_delete =>
          'This collection cannot be deleted right now';

  @override
  String get event_memory_collection_show_preview_message => 'Preparing image';

  @override
  String get event_memory_collection_show_preview_message_failed_load =>
      'Failed to load image';

  @override
  String get event_memory_collection_save_to_gallery_message_save_current =>
      'The web version does not currently support saving directly to your phone’s photo library';

  @override
  String get event_memory_collection_save_to_gallery_message_save_memory =>
      'Photo library permission is required to save this memory';

  @override
  String get event_memory_collection_save_to_gallery_message_memory =>
      'The memory image is not ready yet. Please try again.';

  @override
  String get event_memory_collection_save_to_gallery_message_failed_memory =>
      'Failed to generate memory image';

  @override
  String get event_memory_collection_save_to_gallery_message_save =>
      'Saved to your phone’s photo library ♡';

  @override
  String
      get event_memory_collection_save_to_gallery_message_save_confirm_failed =>
          'Save failed. Check photo library permission and try again.';

  @override
  String
      get event_memory_collection_delete_collection_title_collection_cancel =>
          'Remove from collection?';

  @override
  String get event_memory_collection_delete_collection_message_collection_cancel_memory =>
      'After removing it from your collection, this memory will no longer appear in “Shiguang Collection”.\n\nAre you sure you want to remove it?';

  @override
  String
      get event_memory_collection_delete_collection_message_try_again_later_collection_cancel_failed =>
          'Failed to remove from collection. Please try again later.';

  @override
  String get event_memory_collection_message_collection_memory =>
      'Memory Collection';

  @override
  String get event_memory_collection_label_play => 'Play Again';

  @override
  String get event_memory_collection_label_save => 'Saving…';

  @override
  String get event_memory_collection_label_save_variant_b =>
      'Save to Photo Library';

  @override
  String get event_memory_collection_collected_card_message_limited_memory =>
      'Lianlian Shiguang · Limited Memory';

  @override
  String get event_memory_collection_create_state_message_end_story =>
      'Some moments\nwon’t disappear just because the story ends.';

  @override
  String get event_memory_collection_text_collection =>
      'There is no replayable Scene in this saved memory';

  @override
  String get event_memory_collection_message => 'Skip';

  @override
  String get event_memory_collection_message_end => 'Tap to End';

  @override
  String get event_memory_collection_message_continue => 'Tap to Continue';

  @override
  String get event_memory_collection_message_variant_b =>
      'Tap to Show Full Text';

  @override
  String get event_memory_collection_collected_label_collection =>
      'Just Collected';

  @override
  String get event_memory_collection_collected_item_label_collection_date =>
      'Collection date not recorded';

  @override
  String event_memory_collection_collected_item_label_collection(
      Object day, Object month, Object value1) {
    return 'Collected on $value1/$month/$day';
  }

  @override
  String get event_memory_text_not_found_event => 'Event data not found';

  @override
  String get event_memory_message_limited_memory_failed_load =>
      'Failed to load limited memories';

  @override
  String get event_memory_as_map_label_unlocked => 'Unlocked';

  @override
  String event_memory_as_map_label_unlock(Object currencyIcon,
      Object currencyName, Object currentValue, Object requiredValue) {
    return 'Accumulate $currencyIcon $requiredValue $currencyName to unlock ($currentValue / $requiredValue)';
  }

  @override
  String get event_memory_as_map_label_unlock_task_event_complete =>
      'Unlock after completing the specified event task';

  @override
  String get event_memory_as_map_label_redeem_unlock_event =>
      'Unlock after redeeming the specified event item';

  @override
  String get event_memory_as_map_label_unlock_variant_b => 'Not Unlocked Yet';

  @override
  String get event_memory_hero_message =>
      'Keep a moment that belongs only to the two of you in this season.';

  @override
  String event_memory_hero_message_limited_memory(
      Object totalCount, Object unlockedCount) {
    return 'Limited Memories  $unlockedCount / $totalCount';
  }

  @override
  String get event_memory_status_label_unlocked => 'Unlocked · Not Viewed';

  @override
  String get event_memory_status_label => 'Viewed';

  @override
  String get event_memory_status_label_collection => 'Collected';

  @override
  String get event_memory_footer_label_memory_start =>
      'You can start this memory';

  @override
  String get event_memory_footer_label => 'You can watch again';

  @override
  String get event_memory_footer_label_collection =>
      'Saved to Shiguang Collection';

  @override
  String get event_memory_empty_message_limited_memory_event_public =>
      'No limited memories have been published for this event yet';

  @override
  String get event_memory_performance_finish_message_memory =>
      'This memory has been preserved.';

  @override
  String get event_memory_performance_finish_message_save_collection =>
      'Collections stay in the game. Photo library permission is requested only when saving to your phone’s photo library.';

  @override
  String get event_memory_performance_finish_message => 'Processing…';

  @override
  String get event_memory_performance_finish_message_collection_memory =>
      'Save This Memory';

  @override
  String get event_memory_performance_confirm_uncollect_memory_message_collection_cancel_memory_again_remove =>
      'After removing it, this memory will be removed from “Shiguang Collection”. You can still watch it again and save it again later.';

  @override
  String
      get event_memory_performance_uncollect_memory_message_collection_login =>
          'Please log in before managing collections';

  @override
  String
      get event_memory_performance_collect_memory_message_collection_login_memory =>
          'Please log in before saving this memory';

  @override
  String
      get event_memory_performance_collect_memory_message_collection_memory =>
          'Memory saved ♡';

  @override
  String
      get event_memory_performance_collect_memory_message_try_again_later_collection_failed =>
          'Failed to save. Please try again later.';

  @override
  String get event_memory_performance_text_panel_message_complete =>
      'Tap to Finish';

  @override
  String get event_memory_performance_build_performance_message => 'Skip';

  @override
  String get event_memory_performance_text_play => 'No Scene available to play';

  @override
  String get event_memory_profile_change_profile_message_profile =>
      'Change Shiguang Profile';

  @override
  String get event_memory_profile_message_profile_confirm =>
      'Confirm Shiguang Profile';

  @override
  String get event_memory_profile_center_text_profile_not_found =>
      'No usable Shiguang Profile found';

  @override
  String get event_memory_profile_center_message_memory =>
      'Who will you be in this memory?';

  @override
  String get event_memory_profile_center_message_profile_character_start =>
      'The Shiguang Profile you most recently used with this character has been selected first. You can change it before starting.';

  @override
  String event_memory_profile_center_message(Object value1) {
    return 'As “$value1” with';
  }

  @override
  String event_memory_profile_center_message_memory_variant_b(Object value1) {
    return '“$value1” in this memory';
  }

  @override
  String get event_memory_profile_center_label_memory_start => 'Start Memory';

  @override
  String get event_message_failed_load => 'Failed to load event data';

  @override
  String get event_message_not_found => 'Event not found';

  @override
  String get event_remaining_label => 'Event in Progress';

  @override
  String event_remaining_label_days(Object value1) {
    return '$value1 days left';
  }

  @override
  String event_remaining_label_hours(Object value1) {
    return '$value1 hours left';
  }

  @override
  String get event_remaining_label_end => 'Ending Soon';

  @override
  String get event_balance_pill_tooltip_back => 'Back';

  @override
  String event_claim_task_message_claim_current(
      Object currency, Object reward, Object value1, Object value2) {
    return 'Claimed $value1 $reward $value2. You now have $currency';
  }

  @override
  String get event_claim_task_message_reward_claim => 'Reward claimed';

  @override
  String get event_claim_task_message_claim_failed => 'Failed to claim';

  @override
  String get event_claim_task_message_task_claim =>
      'This task has already been claimed';

  @override
  String get event_claim_task_message_incomplete_task =>
      'Task not completed yet';

  @override
  String get event_task_list_label_task_load => 'Loading tasks…';

  @override
  String get event_task_list_label_task_current => 'No tasks right now';

  @override
  String get event_task_list_label_task_login_progress =>
      'Log in to view event task progress';

  @override
  String get event_milestone_progress_label_reward_load =>
      'Loading milestone rewards…';

  @override
  String get event_milestone_progress_label_reward_current =>
      'No milestone rewards right now';

  @override
  String event_build_with_total_message_current(Object totalEarned) {
    return 'Current  $totalEarned';
  }

  @override
  String get event_progress_ref_message_redeem_confirm => 'Confirm Redemption';

  @override
  String event_progress_ref_message_redeem_flowers(
      Object itemName, Object price, Object rewardAmount, Object value1) {
    return 'Use $value1 $price to redeem “$itemName”?\n\nYou will receive $rewardAmount Flowers after redemption.';
  }

  @override
  String event_progress_ref_message_redeem(
      Object itemName, Object price, Object value1) {
    return 'Use $value1 $price to redeem “$itemName”?';
  }

  @override
  String event_progress_ref_message_redeem_success_flowers(
      Object returnedReward) {
    return 'Redemption successful! Received $returnedReward Flowers';
  }

  @override
  String event_progress_ref_message_event_collection_redeem_success_add(
      Object itemName) {
    return 'Redemption successful! “$itemName” has been added to Event Collection';
  }

  @override
  String get event_progress_ref_message_redeem_failed => 'Redemption failed';

  @override
  String get event_progress_ref_message_redeem_variant_b =>
      'This item has already been redeemed';

  @override
  String get event_progress_ref_message_insufficient => 'Not enough currency';

  @override
  String event_progress_ref_message_insufficient_variant_b(Object value1) {
    return 'Not enough $value1';
  }

  @override
  String get event_progress_ref_message_redeem_variant_c => 'Redeem';

  @override
  String get event_progress_ref_message_redeem_variant_d => 'Redeemed';

  @override
  String event_message_redeem_flowers(Object rewardAmount) {
    return 'You will receive $rewardAmount Flowers after redemption';
  }

  @override
  String event_message_redeem(Object redeemedCount) {
    return 'Redeemed $redeemedCount times';
  }

  @override
  String get event_message_event_shop_login => 'Log in to use the event shop';

  @override
  String get event_message_redeem_current =>
      'No items available for redemption right now';

  @override
  String event_shop_item_card_message_flowers(Object rewardAmount) {
    return 'Receive $rewardAmount Flowers';
  }

  @override
  String get event_message_insufficient => 'Insufficient';

  @override
  String get notification_message_player => 'Image attached by player';

  @override
  String notification_message_qixi_letter(Object value1) {
    return 'Qixi letter from $value1';
  }

  @override
  String recommendation_remaining_label_days(Object value1) {
    return '$value1 days left';
  }

  @override
  String recommendation_remaining_label_hours(Object value1) {
    return '$value1 hours left';
  }

  @override
  String get settings_subtitle_character_days =>
      'Let your favorite character be part of every day';

  @override
  String moment_notification_comment_on_character_post(
      Object authorName, Object commentText, Object senderNickname) {
    return '$senderNickname left a comment for $authorName: “$commentText”';
  }

  @override
  String get inbox_content_text_message_customer_service_message_send =>
      'Sent customer support messages';

  @override
  String get character_edit_relationship_none_label => 'None';

  @override
  String get auth_cancel_account_deletion_failed =>
      'Failed to cancel account deletion. Please try again later.';

  @override
  String get auth_delete_account_failed => 'Failed to delete account';

  @override
  String get auth_request_account_deletion_failed =>
      'Failed to request account deletion. Please try again later.';

  @override
  String get theme_font_shiguang_serif => 'Shiguang Serif';

  @override
  String get theme_font_clean_sans => 'Clean Sans';

  @override
  String get theme_font_system => 'System Font';

  @override
  String get theme_font_shiguang_serif_description =>
      'Soft and literary, ideal for immersive reading';

  @override
  String get theme_font_clean_sans_description =>
      'Clear and crisp, comfortable for long reading sessions';

  @override
  String get theme_font_system_description =>
      'Follow the device’s default system font';

  @override
  String get font_selection_serif_name => 'Noto Serif TC';

  @override
  String get font_selection_sans_name => 'Noto Sans TC';

  @override
  String get font_selection_system_name => 'System font';

  @override
  String get font_selection_serif_description =>
      'Elegant serif typeface for immersive reading.';

  @override
  String get font_selection_sans_description =>
      'Clear, gentle sans-serif typeface.';

  @override
  String get font_selection_system_description =>
      'Use your device’s default font.';

  @override
  String get font_selection_preview_sentence =>
      'Write another chapter of your story with the one you love.';

  @override
  String get avatar_frame_error_generic => 'Error';

  @override
  String get avatar_frame_sign_in_required => 'Please sign in first';

  @override
  String get avatar_frame_default_name => 'Event avatar frame';

  @override
  String get background_exclusive_photos_tab => 'Exclusive Photos';

  @override
  String get background_world_sign_in_chat =>
      'Please sign in and enter a world chat';

  @override
  String get background_world_photo_load_error => 'Error';

  @override
  String get background_world_no_photos => 'No world photos available';

  @override
  String get background_world_cover => 'World Cover';

  @override
  String get background_world_cover_confirm =>
      'Set the world cover as this chat background?';

  @override
  String get background_world_default_limited => 'Limited Background';

  @override
  String get background_world_default_character => 'Character';

  @override
  String get background_world_no_character_photos =>
      'No character photos available';

  @override
  String background_world_unlock_required(int count) {
    return 'Requires $count affection to unlock';
  }

  @override
  String background_world_character_confirm(String name) {
    return 'Set $name’s photo as the world chat background?';
  }

  @override
  String background_world_affection_count(int count) {
    return '$count Affection';
  }

  @override
  String get reply_selection => 'Reply options';

  @override
  String get chat_home_character_tab => 'Character chats';

  @override
  String get chat_home_world_tab => 'Open Worlds';

  @override
  String get chat_home_world_error_generic => 'Error';

  @override
  String get chat_home_world_pinned => 'World chat pinned';

  @override
  String get chat_home_world_deleted =>
      'World chat and conversation history deleted';

  @override
  String get chat_home_world_action_done => 'Done';

  @override
  String get chat_home_world_rename_title => 'Name this memory';

  @override
  String chat_home_world_delete_confirm(String name) {
    return 'Delete the chat history for “$name”?\n\nThis permanently deletes conversations, story summaries, relationships, and memos. This cannot be undone. The creator’s published world will remain.';
  }

  @override
  String get chat_home_world_empty_title => 'No Open World chats yet';

  @override
  String get chat_home_world_empty_desc =>
      'Start playing an Open World to see your chats here.';

  @override
  String get chat_home_world_unnamed => 'Untitled world';

  @override
  String get chat_home_world_private_test => 'Private test';

  @override
  String get chat_home_world_no_messages => 'No messages yet';

  @override
  String get expand_features => 'Expand features';

  @override
  String get chat_sticker_all => 'All';

  @override
  String get chat_mode_short_daily => 'Daily';

  @override
  String get chat_mode_short_story => 'Story';

  @override
  String get chat_mode_short_immersive => 'Immersive';

  @override
  String get chat_mode_short_resonance => 'Resonance';

  @override
  String get chat_mode_short_gemini => 'Chat';

  @override
  String get chat_theater_tool => 'Theater';

  @override
  String chat_regenerate_insufficient_flowers(int cost) {
    return 'Not enough Flowers. Regenerating requires $cost Flowers.';
  }

  @override
  String get chat_regenerate_paid_title => 'Paid regeneration';

  @override
  String chat_regenerate_paid_confirm(int cost) {
    return 'You have used all free regenerations today. This will cost $cost Flowers in the current mode. Continue?';
  }

  @override
  String get chat_generic_error => 'Error';

  @override
  String get chat_regenerate_confirm => 'Confirm';

  @override
  String get comment_add_photo => 'Add photo';

  @override
  String get comment_error_generic => 'Error';

  @override
  String creator_profile_report_reason_prompt(String creatorName) {
    return 'Select a reason for reporting “$creatorName”:';
  }

  @override
  String get creator_profile_open_worlds => 'Open Worlds';

  @override
  String get creator_profile_generic_error => 'Error';

  @override
  String get creator_profile_refresh => 'Refresh';

  @override
  String get creator_profile_no_open_worlds =>
      'This creator has not published any Open Worlds yet.';

  @override
  String get creator_profile_unnamed_world => 'Unnamed World';

  @override
  String get creator_program_required_fields =>
      'Please enter your creative direction and reason for applying.';

  @override
  String get creator_program_submitted =>
      'Application submitted. Review takes about 1–3 days.';

  @override
  String get creator_program_error => 'Error';

  @override
  String get creator_program_login_required =>
      'Please sign in before applying to the Creator Program.';

  @override
  String get creator_program_title => 'Creator Program';

  @override
  String get creator_program_headline =>
      'Let more people discover your creations';

  @override
  String get creator_program_intro =>
      'If you have public creations, you are welcome to join the 《戀戀拾光》 Creator Program. Applications are reviewed within 1–3 days.';

  @override
  String get creator_program_benefits_title => 'Program benefits';

  @override
  String get creator_program_benefit_dashboard =>
      'Creator dashboard: View followers, public characters, total likes, and new followers this month.';

  @override
  String get creator_program_benefit_fans =>
      'Fan engagement: Send letters, manage fans, and reward them using your own flowers.';

  @override
  String get creator_program_benefit_exposure =>
      'Official exposure: New characters may be featured on Instagram and in-game creator recommendations.';

  @override
  String get creator_program_benefit_monthly =>
      'Monthly creation reward: Publish at least 3 brand-new characters in a month to receive 520 flowers the next month.';

  @override
  String get creator_program_benefit_merch =>
      'Merchandise collaboration: If your characters join an official product or gift-box project, you may receive a cash creative reward under that project.';

  @override
  String creator_program_last_review_note(String reason) {
    return 'Previous review notes: $reason';
  }

  @override
  String get creator_program_apply_heading => 'Apply to join';

  @override
  String get creator_program_direction_label => 'Creative direction';

  @override
  String get creator_program_direction_hint =>
      'e.g., contemporary romance, historical, fantasy, BL, GL…';

  @override
  String get creator_program_reason_label => 'Why do you want to join?';

  @override
  String get creator_program_reason_hint =>
      'Tell us how you plan to develop your characters and engage with fans.';

  @override
  String get creator_program_social_label => 'Social link (optional)';

  @override
  String get creator_program_social_hint =>
      'Instagram, Threads, personal website, etc.';

  @override
  String get creator_program_submit => 'Submit application';

  @override
  String get creator_program_public_character_note =>
      'Before submission, the system checks that your account has at least one public character.';

  @override
  String get creator_program_status_pending => 'Application under review';

  @override
  String get creator_program_status_pending_desc =>
      'Your application has been received. Review takes about 1–3 days. We will notify you through the in-game mailbox.';

  @override
  String get creator_program_status_approved => 'Creator status approved 🎉';

  @override
  String get creator_program_status_approved_desc =>
      'Welcome to the 《戀戀拾光》 Creator Program! The creator dashboard, fan tools, and recommendation banners will be linked to this status in upcoming features.';

  @override
  String get creator_program_status_suspended => 'Creator status suspended';

  @override
  String get creator_program_status_suspended_desc =>
      'Creator-only features are temporarily unavailable. Please check the official notice in your in-game mailbox.';

  @override
  String get creator_program_status_revoked => 'Creator status revoked';

  @override
  String get creator_program_status_revoked_desc =>
      'Creator-only features are unavailable. If you have questions, please contact support.';

  @override
  String get creator_program_status_title => 'Creator status';

  @override
  String creator_program_current_status(String status) {
    return 'Current status: $status';
  }

  @override
  String creator_program_official_note(String reason) {
    return 'Official note: $reason';
  }

  @override
  String get creator_dashboard_error1 => 'Error';

  @override
  String get creator_dashboard_access_title1 => 'Creator Dashboard';

  @override
  String get creator_dashboard_status_notice_title1 =>
      'Creator Dashboard Access Notice';

  @override
  String get creator_dashboard_apply_title1 => 'Apply for Creator Dashboard';

  @override
  String get creator_dashboard_access_subtitle1 =>
      'Character play analytics · New and lost followers · Follower management';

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
  String get creator_dashboard_my_characters1 => 'My characters';

  @override
  String get creator_dashboard_my_worlds1 => 'My open worlds';

  @override
  String get creator_dashboard_create_world1 => 'Create open world';

  @override
  String get creator_dashboard_public_worlds1 => 'Published worlds';

  @override
  String get creator_dashboard_public_worlds_hint1 =>
      'Other players can explore';

  @override
  String get creator_dashboard_private_worlds1 => 'Private worlds';

  @override
  String get creator_dashboard_private_worlds_hint1 =>
      'Only you can view and edit';

  @override
  String get creator_dashboard_world_drafts1 => 'World drafts';

  @override
  String get creator_dashboard_world_drafts_hint1 => 'Worlds not yet finished';

  @override
  String get creator_dashboard_no_drafts1 => 'No drafts yet';

  @override
  String get creator_dashboard_no_worlds1 => 'No worlds yet';

  @override
  String get creator_dashboard_unnamed_world1 => 'Untitled world';

  @override
  String get creator_dashboard_delete_world_draft1 => 'Delete world draft';

  @override
  String get creator_dashboard_private_test1 => 'Private test';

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
  String get creator_dashboard_confirm_send1 => 'Submit application';

  @override
  String get creator_dashboard_form_heading1 =>
      'Apply for the Lianlian Shiguang Creator Dashboard';

  @override
  String get creator_dashboard_form_description1 =>
      'Tell us about your creative direction and how you plan to use character analytics and follower management. This is not a partnership contract.';

  @override
  String get creator_dashboard_direction_label1 => 'Creative direction';

  @override
  String get creator_dashboard_direction_hint1 =>
      'e.g., contemporary romance, historical, fantasy, BL, GL…';

  @override
  String get creator_dashboard_reason_label1 => 'Reason for dashboard access';

  @override
  String get creator_dashboard_reason_hint1 =>
      'Share your experience and which dashboard features you need';

  @override
  String get creator_dashboard_sending1 => 'Submitting…';

  @override
  String get creator_dashboard_submit1 => 'Apply for dashboard access';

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
  String get creator_support_page_title1 => 'Support Center';

  @override
  String get creator_support_new_report1 => 'New Support Request';

  @override
  String get creator_support_error1 => 'Error';

  @override
  String get creator_support_no_cases1 => 'No support requests yet';

  @override
  String get creator_support_unread1 => 'Unread';

  @override
  String get creator_support_load_more1 => 'Load more';

  @override
  String get creator_support_category_label1 => 'Issue category';

  @override
  String get creator_support_character_optional1 =>
      'Related character (optional)';

  @override
  String get creator_support_no_character1 => 'No character selected';

  @override
  String get creator_support_report_title1 => 'Issue title';

  @override
  String get creator_support_report_description1 => 'Issue description';

  @override
  String creator_support_select_images1(int count) {
    return 'Select screenshots ($count/3, under 2 MB each)';
  }

  @override
  String get creator_support_images_private1 =>
      'Screenshots are visible only to the creator and the official team.';

  @override
  String get creator_support_submitting1 => 'Submitting…';

  @override
  String get creator_support_submit1 => 'Submit request';

  @override
  String get creator_support_image_too_large1 =>
      'Image exceeds 2 MB. Choose another.';

  @override
  String get creator_support_fill_title_description1 =>
      'Enter a title and description.';

  @override
  String get creator_support_case_sent1 => 'Request submitted';

  @override
  String creator_support_case_sent_partial1(int count) {
    return 'Request submitted, but $count screenshots failed to upload';
  }

  @override
  String get creator_support_detail_title1 => 'Request details';

  @override
  String get creator_support_image_max1 => 'Each screenshot must be under 2 MB';

  @override
  String get creator_support_jpg_png_only1 => 'JPG / PNG only';

  @override
  String get creator_support_reply_sent1 => 'Reply sent';

  @override
  String creator_support_reply_sent_partial1(int count) {
    return 'Message sent, but $count images failed to upload';
  }

  @override
  String get creator_support_empty_content1 => 'Content cannot be empty';

  @override
  String get creator_support_recall_message1 => 'Recall message';

  @override
  String get creator_support_delete_message1 => 'Delete message';

  @override
  String get creator_support_recall_warning1 =>
      'Both parties will see “This message was recalled”; attachments will be unavailable.';

  @override
  String get creator_support_delete_warning1 =>
      'Hide only from your view; the other party keeps the message.';

  @override
  String get creator_support_cancel1 => 'Cancel';

  @override
  String get creator_support_confirm1 => 'Confirm';

  @override
  String get creator_support_operation_success1 => 'Operation successful';

  @override
  String get creator_support_edit_message1 => 'Edit message';

  @override
  String creator_support_recall_remaining1(int seconds) {
    return 'Recall message (${seconds}s left)';
  }

  @override
  String get creator_support_recall_expired1 => 'Recall message (over 60s)';

  @override
  String get creator_support_case_updated1 => 'Request updated';

  @override
  String get creator_support_loading1 => 'Loading…';

  @override
  String creator_support_creator_uid1(String uid) {
    return 'Creator UID: $uid';
  }

  @override
  String get creator_support_internal_note1 =>
      'Internal staff notes (hidden from creator)';

  @override
  String get creator_support_save_internal_note1 => 'Save internal notes';

  @override
  String get creator_support_case_images1 => 'Request screenshots';

  @override
  String get creator_support_official1 => 'Lianlian Shiguang Official';

  @override
  String get creator_support_creator1 => 'Creator';

  @override
  String get creator_support_recalled1 => 'This message was recalled';

  @override
  String get creator_support_edited1 => 'Edited';

  @override
  String get creator_support_reply_hint1 => 'Type a reply…';

  @override
  String get creator_support_attach_image1 => 'Attach screenshots (up to 3)';

  @override
  String get creator_support_send1 => 'Send';

  @override
  String get creator_support_admin_title1 => 'Creator Request Management';

  @override
  String get creator_support_new_reply1 => 'New reply';

  @override
  String get creator_support_load_more_cases1 => 'Load more requests';

  @override
  String get creator_support_image_load_error1 => 'Failed to load screenshot';

  @override
  String get creator_support_edit_hint1 => 'Edit message content';

  @override
  String get creator_support_save1 => 'Save';

  @override
  String get creator_support_status_pending1 => 'Pending';

  @override
  String get creator_support_status_progress1 => 'In progress';

  @override
  String get creator_support_status_waiting1 => 'Awaiting details';

  @override
  String get creator_support_status_resolved1 => 'Resolved';

  @override
  String get creator_support_cat_character1 => 'Character management';

  @override
  String get creator_support_cat_ai1 => 'AI character interaction issue';

  @override
  String get creator_support_cat_dashboard1 => 'Creator dashboard issue';

  @override
  String get creator_support_cat_cooperation1 => 'Collaboration and benefits';

  @override
  String get creator_support_cat_other1 => 'Other issue';

  @override
  String get desktop_widget_size_small1 => 'Small';

  @override
  String get desktop_widget_size_medium1 => 'Medium';

  @override
  String get desktop_widget_size_large1 => 'Large';

  @override
  String get desktop_widget_cancel1 => 'Cancel';

  @override
  String get desktop_widget_delete1 => 'Delete';

  @override
  String desktop_widget_days_remaining1(int days) {
    return '$days days remaining';
  }

  @override
  String get desktop_widget_days_today1 => 'Today is the day';

  @override
  String desktop_widget_days_elapsed1(int days) {
    return '$days days ago';
  }

  @override
  String get desktop_widget_daily_quote1 => 'Daily quote';

  @override
  String get desktop_widget_update_daily1 => 'Update once daily';

  @override
  String get desktop_widget_character_birthday1 => 'Character birthday';

  @override
  String get desktop_widget_change1 => 'Change';

  @override
  String get desktop_widget_mood1 => 'Mood';

  @override
  String get desktop_widget_current_state1 => 'Current state';

  @override
  String get desktop_widget_location1 => 'Location';

  @override
  String get desktop_widget_relationship1 => 'Relationship';

  @override
  String get desktop_widget_outfit1 => 'Outfit';

  @override
  String get desktop_widget_weather1 => 'Weather';

  @override
  String get desktop_widget_thought1 => 'Thoughts';

  @override
  String get desktop_widget_action1 => 'Actions';

  @override
  String get desktop_widget_affinity1 => 'Affection';

  @override
  String get desktop_widget_character_status1 => 'Character status';

  @override
  String get desktop_widget_no_posts1 => 'No character posts yet';

  @override
  String get desktop_widget_crop_position1 => 'Adjust character position';

  @override
  String get desktop_widget_crop_action1 => 'Zoom / drag to adjust framing';

  @override
  String get desktop_widget_crop_hint1 =>
      'Use two fingers to zoom and one finger to drag without moving the whole page.';

  @override
  String get desktop_widget_crop_title1 => 'Adjust character framing';

  @override
  String get desktop_widget_reset1 => 'Reset';

  @override
  String get desktop_widget_crop_instructions1 =>
      'Drag with one finger to position; pinch with two fingers to resize. The frame shows what the home screen widget will display.';

  @override
  String desktop_widget_crop_position_scale1(int x, int y, String scale) {
    return 'Position: $x% / $y% · Zoom: $scale×';
  }

  @override
  String get desktop_widget_apply1 => 'Apply';

  @override
  String get desktop_widget_just_posted1 => 'Just posted an update';

  @override
  String get desktop_widget_important_day1 => 'Special day';

  @override
  String get desktop_widget_no_date1 => 'No date selected';

  @override
  String get desktop_widget_first_met1 => 'The day we met';

  @override
  String get desktop_widget_error1 => 'Error';

  @override
  String get event_memory_select_character_title1 => 'Select a character';

  @override
  String get event_memory_my_characters1 => 'My characters';

  @override
  String get event_memory_friend_characters1 => 'Friend characters';

  @override
  String get event_memory_friend_badge1 => 'Friend';

  @override
  String get event_memory_unnamed_character1 => 'Unnamed character';

  @override
  String get event_memory_generic_error1 => 'Error';

  @override
  String get memory_collection_title1 => 'Memory Collection';

  @override
  String get memory_collection_avatar_frames1 => 'Avatar Frames';

  @override
  String get memory_collection_stickers1 => 'Stickers';

  @override
  String get memory_collection_memories1 => 'Memories';

  @override
  String get memory_collection_try_again1 => 'Please try again later.';

  @override
  String get memory_collection_error1 => 'Error';

  @override
  String get memory_collection_chat_background1 => 'Chat Backgrounds';

  @override
  String get memory_collection_got_it1 => 'Got it';

  @override
  String get memory_collection_not_now1 => 'Not now';

  @override
  String get memory_collection_confirm_delete1 => 'Confirm deletion';

  @override
  String get memory_collection_close1 => 'Close';

  @override
  String get memory_collection_delete1 => 'Delete';

  @override
  String get memory_collection_image_preparing1 => 'Preparing image';

  @override
  String get memory_collection_remove_favorite1 => 'Remove from collection';

  @override
  String get memory_collection_removed1 => 'Removed from collection';

  @override
  String get event_memory_performance_opening1 =>
      'Some moments remain,\neven after the story ends.';

  @override
  String get event_memory_performance_generic_error1 => 'Error';

  @override
  String get event_memory_performance_collected1 => 'Saved';

  @override
  String get event_memory_performance_saving1 => 'Saving…';

  @override
  String get event_memory_performance_save_gallery1 => 'Save to photo gallery';

  @override
  String get event_memory_performance_done1 => 'Done';

  @override
  String get event_memory_performance_uncollect_title1 =>
      'Remove from collection?';

  @override
  String get event_memory_performance_not_now1 => 'Not now';

  @override
  String get event_memory_performance_uncollect1 => 'Remove from collection';

  @override
  String get event_memory_performance_uncollected1 => 'Removed from collection';

  @override
  String get event_memory_performance_login_to_collect1 =>
      'Sign in to save this memory';

  @override
  String get event_memory_performance_web_gallery_unsupported1 =>
      'Saving directly to your phone gallery is not supported on the web';

  @override
  String get event_memory_performance_gallery_permission1 =>
      'Photo access is required to save this memory';

  @override
  String get event_memory_performance_image_not_ready1 =>
      'The memory image is not ready. Please try again';

  @override
  String get event_memory_performance_gallery_saved1 =>
      'Saved to your photo gallery';

  @override
  String get event_memory_performance_skip1 => 'Skip';

  @override
  String get event_memory_performance_memory_label1 => 'Memory';

  @override
  String get event_memory_performance_tap_continue1 => 'Tap to continue';

  @override
  String get event_memory_performance_tap_show_full1 =>
      'Tap to reveal all text';

  @override
  String get event_memory_performance_brand_limited_memory1 =>
      'Lianlian Shiguang · Limited Memory';

  @override
  String get event_ended1 => 'Event ended';

  @override
  String get event_default_name1 => 'Limited-time event';

  @override
  String get event_default_subtitle1 =>
      'Make special memories with him this season.';

  @override
  String get event_currency_default1 => 'Event currency';

  @override
  String get event_tasks_today1 => 'Today’s tasks';

  @override
  String event_tasks_subtitle1(String currency) {
    return 'Complete tasks, collect $currency, and unlock more exclusive content.';
  }

  @override
  String get event_milestones_title1 => 'Milestone progress';

  @override
  String event_milestones_subtitle1(String currency) {
    return 'Accumulate $currency to claim exclusive event rewards.';
  }

  @override
  String get event_memory_title1 => 'Exclusive memories';

  @override
  String get event_memory_subtitle1 =>
      'Keep an exclusive memory of this event.';

  @override
  String get event_shop_title1 => 'Event shop';

  @override
  String event_shop_subtitle1(String currency) {
    return 'Exchange $currency for exclusive rewards.';
  }

  @override
  String get event_info_title1 => 'Event details';

  @override
  String get event_info_default1 =>
      'Complete specified tasks during the event to earn event currency.\nRedeemed rewards will be delivered to your account according to event rules.\nUnused event currency will be handled according to event rules after the event ends.';

  @override
  String get event_generic_error1 => 'Error';

  @override
  String get event_task_default1 => 'Event task';

  @override
  String get event_claimed1 => 'Claimed';

  @override
  String get event_claim1 => 'Claim';

  @override
  String get event_in_progress1 => 'In progress';

  @override
  String get event_reward_default1 => 'Exclusive reward';

  @override
  String get event_product_default1 => 'Event item';

  @override
  String get event_cancel1 => 'Cancel';

  @override
  String get event_confirm_exchange1 => 'Confirm exchange';

  @override
  String get event_limited_product1 => 'Exclusive item';

  @override
  String event_insufficient_currency1(String currency) {
    return 'Not enough $currency';
  }

  @override
  String get event_close1 => 'Close';

  @override
  String event_redeemed_count_limit1(int count, int max) {
    return 'Redeemed $count / $max times';
  }

  @override
  String event_redeemed_count1(int count) {
    return 'Redeemed $count times';
  }

  @override
  String get event_redeemed1 => 'Redeemed';

  @override
  String get event_exchange1 => 'Exchange';

  @override
  String get login_account_deletion_started1 => 'Account deletion in progress';

  @override
  String get login_account_deletion_expired_description1 =>
      'The three-day cancellation period has expired, and this account can no longer be restored. Please contact support if you need assistance.';

  @override
  String get login_account_deletion_confirm1 => 'OK';

  @override
  String get event_memory_limited_title1 => 'Limited Memory';

  @override
  String get moment_detail_add_photo1 => 'Add photo';

  @override
  String get moment_detail_error1 => 'Error';

  @override
  String get notification_claim_before_delete1 =>
      'Claim the flowers before deleting the gift message';

  @override
  String get notification_error1 => 'Error';

  @override
  String get notification_creator_gift_already_claimed1 =>
      'You have already claimed these flowers';

  @override
  String notification_creator_gift_claim_success1(Object amount) {
    return 'Successfully claimed $amount flowers!';
  }

  @override
  String get notification_creator_gift_title1 => 'Creator Gift';

  @override
  String notification_creator_gift_amount1(Object amount) {
    return '$amount flowers';
  }

  @override
  String get notification_creator_gift_claimed1 => 'Claimed';

  @override
  String get notification_creator_gift_claiming1 => 'Claiming…';

  @override
  String get notification_creator_gift_claim_button1 => 'Claim Flowers';

  @override
  String get notification_support_subject1 => 'Title submitted by player';

  @override
  String get notification_support_content1 => 'Content submitted by player';

  @override
  String get notification_support_reported1 => 'Reported content';

  @override
  String get notification_support_reply1 => 'Support reply';

  @override
  String get notification_share_mail1 => 'Share message';

  @override
  String get notification_original_question1 => 'Your original question';

  @override
  String get notification_preferences_chat_title1 => 'Character chats';

  @override
  String get notification_preferences_chat_subtitle1 =>
      'Push notifications for character replies';

  @override
  String get notification_preferences_moments_title1 => 'New posts';

  @override
  String get notification_preferences_moments_subtitle1 =>
      'New posts from creators and characters you follow';

  @override
  String get notification_preferences_social_title1 => 'Social notifications';

  @override
  String get notification_preferences_social_subtitle1 =>
      'Likes, comments, follows, and character interactions';

  @override
  String get notification_preferences_announcements_title1 =>
      'Official announcements';

  @override
  String get notification_preferences_announcements_subtitle1 =>
      'General official announcement notifications';

  @override
  String get notification_preferences_events_title1 => 'Event reminders';

  @override
  String get notification_preferences_events_subtitle1 =>
      'Notifications when events are about to end';

  @override
  String get notification_preferences_save_failed1 =>
      'Could not save notification settings. Please try again later.';

  @override
  String get notification_preferences_page_title1 => 'Notification preferences';

  @override
  String get notification_preferences_login_required1 =>
      'Please sign in to your account';

  @override
  String get notification_preferences_load_failed1 =>
      'Could not load notification preferences. Please try again later.';

  @override
  String get notification_preferences_footer1 =>
      'These settings sync across all devices signed in to the same player account. System notification permissions must be configured separately on each device. Turning off push notifications does not delete your in-game mailbox or notifications you have already received.';

  @override
  String get official_studio_text_0011 =>
      'Guide completed, but the viewed status could not sync and may appear again.';

  @override
  String get official_studio_text_0021 => 'Please sign in first';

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
  String get official_studio_text_0101 => 'Follower Management';

  @override
  String get official_studio_text_0111 => 'View and remove followers';

  @override
  String get official_studio_text_0121 => 'Creator Analytics';

  @override
  String get official_studio_text_0131 =>
      'Character popularity and total play count';

  @override
  String get official_studio_text_0141 => 'Fan Mail';

  @override
  String get official_studio_text_0151 => 'Send messages to your followers';

  @override
  String get official_studio_text_0161 => 'Fan Benefits';

  @override
  String get official_studio_text_0171 => 'Gift your own flowers to followers';

  @override
  String get official_studio_text_0181 => 'Monthly Creator Reward';

  @override
  String get official_studio_text_0191 =>
      'Publish 3 new characters to claim 300 flowers';

  @override
  String get official_studio_text_0201 => 'Creator Banner';

  @override
  String get official_studio_text_0211 => 'Set your public creator-page banner';

  @override
  String get official_studio_text_0221 => 'Partnership Info';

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
  String get official_studio_text_0431 => 'Cancel';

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
  String get official_studio_text_1141 => 'Go to Shop';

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
  String get official_studio_text_1281 => 'Search Followers';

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
  String get official_studio_text_1731 => 'Skip';

  @override
  String get official_studio_text_1741 => 'Back';

  @override
  String get official_studio_text_1751 => 'Done';

  @override
  String get official_studio_text_1761 => 'Next';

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
      'Choose your favorite character types';

  @override
  String get preference_selection_description1 =>
      'Pick 3–5 tags you like so we can recommend characters that suit your tastes.';

  @override
  String get preference_selection_recommendation_note1 =>
      'These preferences help personalize recommendations. You can still explore every type of character.';

  @override
  String get preference_selection_selected1 => 'Selected';

  @override
  String get preference_selection_start1 => 'Start exploring';

  @override
  String preference_selection_max_error1(int count) {
    return 'You can select up to $count tags.';
  }

  @override
  String get preference_selection_save_failed1 =>
      'Could not save your preferences. Please try again later.';

  @override
  String get preference_group_personality1 => 'Personality';

  @override
  String get preference_group_relationship_age1 => 'Relationship & age dynamic';

  @override
  String get preference_group_story1 => 'Story setting';

  @override
  String get preference_tag_gentle1 => 'Gentle';

  @override
  String get preference_tag_cold1 => 'Cool and aloof';

  @override
  String get preference_tag_scheming1 => 'Cunning';

  @override
  String get preference_tag_tsundere1 => 'Tsundere';

  @override
  String get preference_tag_loyal1 => 'Devoted';

  @override
  String get preference_tag_yandere1 => 'Yandere';

  @override
  String get preference_tag_mysterious1 => 'Mysterious';

  @override
  String get preference_tag_healing1 => 'Comforting';

  @override
  String get preference_tag_gap_moe1 => 'Unexpected contrast';

  @override
  String get preference_tag_older1 => 'Older';

  @override
  String get preference_tag_younger1 => 'Younger';

  @override
  String get preference_tag_ceo1 => 'Powerful CEO';

  @override
  String get preference_tag_school1 => 'School life';

  @override
  String get preference_tag_workplace1 => 'Workplace';

  @override
  String get preference_tag_ancient1 => 'Historical';

  @override
  String get preference_tag_nonhuman1 => 'Non-human';

  @override
  String get private_label1 => 'Private';

  @override
  String get profile_page_world_tab1 => 'Open Worlds';

  @override
  String get profile_page_login_required1 => 'Please sign in';

  @override
  String get profile_page_world_load_failed1 =>
      'Could not load worlds. Please try again later.';

  @override
  String get profile_page_my_worlds1 => 'My Open Worlds';

  @override
  String get profile_page_create_world1 => 'Create World';

  @override
  String get profile_page_worlds_empty1 => 'No open worlds yet';

  @override
  String get profile_page_worlds_empty_hint1 => 'Create your first world';

  @override
  String get profile_page_world_untitled1 => 'Untitled World';

  @override
  String get profile_page_world_public1 => 'Public';

  @override
  String get profile_page_world_private1 => 'Private';

  @override
  String profile_page_world_character_count1(int count) {
    return '$count characters';
  }

  @override
  String get profile_page_world_enter_chat1 => 'Enter Chat';

  @override
  String get profile_page_world_edit1 => 'Edit';

  @override
  String get profile_page_create_character1 => 'Create Character';

  @override
  String get profile_page_event_frame_default1 => 'Event Avatar Frame';

  @override
  String get public_worlds_explore_title1 => 'Explore Public Worlds';

  @override
  String get public_worlds_search_tooltip1 => 'Search Open Worlds';

  @override
  String get public_worlds_load_failed1 =>
      'Public worlds are temporarily unavailable';

  @override
  String get public_worlds_refresh1 => 'Refresh';

  @override
  String get public_worlds_empty1 =>
      'Public worlds are being prepared. Stay tuned!';

  @override
  String get public_worlds_unnamed1 => 'Untitled World';

  @override
  String get world_explore_subtitle1 =>
      'Step into different worlds and discover unique journeys';

  @override
  String get settings_notification_preferences_title1 =>
      'Notification preferences';

  @override
  String get settings_notification_preferences_subtitle1 =>
      'Choose which notifications to receive; sync across devices';

  @override
  String get settings_admin_section1 => 'Administration';

  @override
  String get settings_admin_dashboard1 => 'Admin dashboard';

  @override
  String get settings_admin_tools_subtitle1 => 'Internal management tools';

  @override
  String get world_chat_back1 => 'Back';

  @override
  String get world_chat_mode_tooltip1 =>
      'Reply mode (AI and flower deductions not connected yet)';

  @override
  String get world_chat_menu1 => 'World menu';

  @override
  String get world_chat_mode_story1 => 'Story';

  @override
  String get world_chat_mode_immersive1 => 'Immersive';

  @override
  String get world_chat_mode_resonance1 => 'Resonance';

  @override
  String get world_chat_mode_interaction1 => 'Interaction';

  @override
  String world_chat_mode_cost1(String mode, int cost) {
    return '$mode · $cost flowers';
  }

  @override
  String world_memo_read_failed1(String error) {
    return 'Failed to load memos: $error';
  }

  @override
  String get world_memo_sync_failed1 =>
      'Sync temporarily failed. Showing your previously loaded memos.';

  @override
  String get world_memo_server_no_id1 => 'Server did not return a memo ID';

  @override
  String world_memo_save_failed1(String error) {
    return 'Failed to save: $error';
  }

  @override
  String get world_memo_delete_title1 => 'Delete memo?';

  @override
  String get world_memo_delete_warning1 => 'This cannot be undone.';

  @override
  String get world_memo_cancel1 => 'Cancel';

  @override
  String get world_memo_delete1 => 'Delete';

  @override
  String world_memo_cancel_reminder_failed1(String error) {
    return 'Memo deleted, but failed to cancel the reminder on the old device: $error';
  }

  @override
  String world_memo_delete_failed1(String error) {
    return 'Failed to delete: $error';
  }

  @override
  String get world_memo_title1 => 'Memos';

  @override
  String world_memo_world_personal1(String worldName) {
    return '$worldName | Personal memos';
  }

  @override
  String get world_memo_sync_notice1 =>
      'Reminder times sync across devices. Push notifications are sent to signed-in devices with notifications enabled.';

  @override
  String get world_memo_loading1 => 'Loading…';

  @override
  String get world_memo_empty1 => 'No memos yet. Tap + below to add one.';

  @override
  String world_memo_reminder_date1(String date) {
    return 'Reminder: $date';
  }

  @override
  String get world_memo_reminder_future1 =>
      'Reminder time must be in the future';

  @override
  String get world_memo_content_required1 => 'Enter memo content first';

  @override
  String get world_memo_edit_title1 => 'Edit memo';

  @override
  String get world_memo_add_title1 => 'New memo';

  @override
  String get world_memo_content_label1 => 'Memo content';

  @override
  String get world_memo_content_hint1 =>
      'Write something you want to remember…';

  @override
  String get world_memo_reminder_settings1 => 'Reminder settings';

  @override
  String get world_memo_no_reminder1 => 'No reminder set';

  @override
  String get world_memo_reminder_choose1 =>
      'Choose a date and time for cloud-synced reminders';

  @override
  String get world_memo_clear_reminder1 => 'Clear reminder date';

  @override
  String get world_memo_save1 => 'Save memo';

  @override
  String get world_chat_open_world1 => 'Open World';

  @override
  String get world_chat_flower_sync1 =>
      'Unable to sync flower balance right now';

  @override
  String get world_chat_web_store_unavailable1 =>
      'Flower purchases are not available on the web';

  @override
  String get world_chat_sync_unavailable1 =>
      'Live sync is unavailable. Reopen the chat to load your history.';

  @override
  String get world_chat_stopped1 => 'Generation stopped. No flowers charged.';

  @override
  String get world_chat_cannot_stop1 =>
      'The reply may already be complete and cannot be stopped. Check your chat and flowers.';

  @override
  String get world_chat_stop_retry1 =>
      'Unable to stop right now. Please try again.';

  @override
  String get world_chat_connection_failed1 => 'Connection failed';

  @override
  String get world_chat_network_failed1 => 'Network temporarily unavailable';

  @override
  String get world_chat_no_regenerate1 => 'No reply available to regenerate';

  @override
  String get world_chat_paid_regenerate1 => 'Paid regeneration';

  @override
  String get world_chat_cancel1 => 'Cancel';

  @override
  String get world_chat_confirm1 => 'Confirm';

  @override
  String get world_chat_no_continue1 => 'No story available to continue';

  @override
  String get world_chat_no_save1 => 'No conversations to save yet';

  @override
  String get world_chat_loading1 => 'Chat is still loading';

  @override
  String get world_chat_unnamed_character1 => 'Unnamed character';

  @override
  String get world_chat_bg_wait1 =>
      'You can change the background once the chat loads';

  @override
  String get world_chat_sign_in1 => 'Please sign in first';

  @override
  String get world_chat_choose_mode1 => 'Choose a world mode';

  @override
  String get world_chat_mode_charge_expl1 =>
      'Flowers are charged per successful reply by mode; failures are free.';

  @override
  String get world_chat_photo_selected1 => 'Photo selected';

  @override
  String get world_chat_got_it1 => 'Got it';

  @override
  String get world_chat_status_settings1 => 'World status display settings';

  @override
  String get world_chat_save_settings1 => 'Save settings';

  @override
  String get world_chat_status_saved1 =>
      'Status display preferences saved for this world';

  @override
  String get world_chat_not_ready1 => 'World chat is not ready yet';

  @override
  String get world_chat_enter_first1 => 'Enter the world chat first';

  @override
  String get world_chat_photo1 => 'Photo';

  @override
  String get world_chat_profile1 => 'Profile';

  @override
  String get world_chat_interaction1 => 'Interactions';

  @override
  String get world_chat_theater1 => 'Theater';

  @override
  String get world_chat_status1 => 'Status';

  @override
  String get world_chat_secret1 => 'Secret Chapters';

  @override
  String get world_chat_mood1 => 'Mood';

  @override
  String get world_chat_outfit1 => 'Outfit';

  @override
  String get world_chat_relationship1 => 'Relationship';

  @override
  String get world_chat_thought1 => 'Thoughts';

  @override
  String get world_chat_weather1 => 'Weather';

  @override
  String get world_chat_current_state1 => 'Current state';

  @override
  String get world_chat_action1 => 'Action';

  @override
  String get world_chat_affinity1 => 'Affinity';

  @override
  String get world_chat_generating1 => 'The world is quietly unfolding…';

  @override
  String get world_chat_screenshot1 => 'Share screenshot';

  @override
  String get world_chat_copy1 => 'Copy content';

  @override
  String get world_chat_copied1 => 'Copied';

  @override
  String get world_chat_edit1 => 'Edit';

  @override
  String get world_chat_delete1 => 'Delete';

  @override
  String get world_chat_report1 => 'Report conversation';

  @override
  String get world_chat_feedback1 => 'Send feedback';

  @override
  String get world_chat_edit_segment1 => 'Edit character passage';

  @override
  String get world_chat_save1 => 'Save';

  @override
  String get world_chat_updated1 => 'Message updated';

  @override
  String get world_chat_delete_segment1 => 'Delete passage';

  @override
  String get world_chat_deleted_segment1 => 'Passage deleted';

  @override
  String get world_chat_edit_message1 => 'Edit message';

  @override
  String get world_chat_edit_hint1 => 'Edit your text';

  @override
  String get world_chat_delete_conversation1 => 'Delete conversation';

  @override
  String get world_chat_no_chat1 => 'No conversations yet';

  @override
  String get world_chat_cancel_select1 => 'Cancel selection';

  @override
  String get world_chat_input_hint1 => 'Write your story…';

  @override
  String get world_chat_screenshot_done1 => 'Your special moment is ready';

  @override
  String get world_chat_screenshot_style1 => 'Change screenshot colors';

  @override
  String get world_chat_reselect1 => 'Select again';

  @override
  String get world_chat_download_share1 => 'Download and share';

  @override
  String get world_records_summary_title1 => 'Story Summary';

  @override
  String world_records_loaded_count1(int count) {
    return 'Loaded $count chat messages, arranged in story order.';
  }

  @override
  String get world_records_auto_summary_pending1 =>
      'This review covers loaded conversations only; AI-generated summaries are not available yet.';

  @override
  String get world_records_empty_story1 => 'No story events to review yet';

  @override
  String get world_records_narrator_name1 => 'World Narrator';

  @override
  String get world_records_relationships_title1 => 'Character Relationships';

  @override
  String get world_records_affinity_note1 =>
      'Affection is tracked separately for each official character; temporary NPCs do not receive scores.';

  @override
  String get world_records_empty_characters1 =>
      'No official character data yet';

  @override
  String world_records_affinity_score_with_next1(int score, int next) {
    return 'Affection $score / $next';
  }

  @override
  String world_records_affinity_score_only1(int score) {
    return 'Affection $score';
  }

  @override
  String world_records_relationship_stage1(int stage) {
    return 'Relationship stage $stage';
  }

  @override
  String get world_records_local_memo_read_failed1 =>
      'Could not load the local memo';

  @override
  String get world_records_memo_saved_local1 => 'Memo saved on this device';

  @override
  String get world_records_memo_save_failed1 => 'Could not save the memo';

  @override
  String get world_records_memo_unsaved1 => 'Unsaved memo';

  @override
  String get world_records_memo_save_before_exit1 => 'Save before leaving?';

  @override
  String get world_records_continue_editing1 => 'Continue editing';

  @override
  String get world_records_save_and_exit1 => 'Save and leave';

  @override
  String get world_records_world_memo_title1 => 'Memo for this world';

  @override
  String get world_records_save1 => 'Save';

  @override
  String get world_records_memo_local_disclaimer1 =>
      'Private memo | This version saves only on this device. It is not sent to AI or synced across devices.';

  @override
  String get world_records_memo_hint1 =>
      'Write down clues, plans, or anything you want to tell a character…';

  @override
  String get world_records_narrator_short1 => 'Narrator';

  @override
  String get world_records_summary_service_missing1 =>
      'The story summary service (worldStoryMemory) is not deployed. Deploy it and reopen this page.';

  @override
  String get world_records_summary_load_failed1 =>
      'Could not load the story summary. Please try again later.';

  @override
  String get world_records_summary_intro1 =>
      'Every encounter and choice becomes part of your story. Important experiences and relationships are recorded here as your journey unfolds.';

  @override
  String get world_records_summary_empty1 =>
      'Your story continues. Memorable chapters will appear here soon.';

  @override
  String get world_search_title1 => 'Search Conversations';

  @override
  String get world_search_hint1 => 'Search characters, dialogue, or narration';

  @override
  String get world_search_clear1 => 'Clear search';

  @override
  String get world_search_start1 => 'Enter a keyword to start searching';

  @override
  String world_search_results1(int count) {
    return 'Found $count results';
  }

  @override
  String get world_search_empty_prompt1 =>
      'Search players, characters, and narration';

  @override
  String get world_search_no_results1 => 'No matching conversations';

  @override
  String get world_search_unknown_speaker1 => 'Unknown character';

  @override
  String get world_search_collapse1 => 'Collapse';

  @override
  String get world_search_expand1 => 'Expand';

  @override
  String get world_search_scope1 =>
      'Search scope: the most recent 200 messages loaded in this chat';

  @override
  String get world_menu_subtitle1 => 'Open World · Features coming gradually';

  @override
  String get worldAboutUsTitle => 'About Us';

  @override
  String get worldAboutUsAddMemory => 'Add Memory';

  @override
  String get worldAboutUsEditMemory => 'Edit Memory';

  @override
  String get worldAboutUsAddSharedMemory => 'Add Shared Memory';

  @override
  String get worldAboutUsEditSharedMemory => 'Edit Shared Memory';

  @override
  String get worldAboutUsMemoryHint =>
      'Record relationships or shared events worth remembering in this world story';

  @override
  String get worldAboutUsCancel => 'Cancel';

  @override
  String get worldAboutUsSave => 'Save';

  @override
  String get worldAboutUsDelete => 'Delete';

  @override
  String get worldAboutUsSaved => 'Shared memory saved';

  @override
  String worldAboutUsSaveFailed(String error) {
    return 'Could not save: $error';
  }

  @override
  String get worldAboutUsSavePermissionHint =>
      ' (Check your Firestore access rules.)';

  @override
  String get worldAboutUsDeleteConfirmTitle => 'Delete shared memory?';

  @override
  String get worldAboutUsDeleteConfirmBody =>
      'Once deleted, this memory will no longer be available to the AI.';

  @override
  String get worldAboutUsDeleted => 'Shared memory deleted';

  @override
  String worldAboutUsDeleteFailed(String error) {
    return 'Could not delete: $error';
  }

  @override
  String get worldAboutUsSignInRequired => 'Sign in to view shared memories.';

  @override
  String get worldAboutUsDescription =>
      'Shared memories from this world story room appear here.';

  @override
  String worldAboutUsLoadFailed(String error) {
    return 'Could not load memories. Check Firestore permissions: $error';
  }

  @override
  String get worldAboutUsEmpty => 'No shared memories yet.';

  @override
  String get worldAboutUsEditTooltip => 'Edit memory';

  @override
  String get worldAboutUsDeleteTooltip => 'Delete memory';

  @override
  String get weeklyRecommendations => 'This Week\'s Picks';

  @override
  String get profile_delete_confirm_message =>
      'This identity will be permanently deleted and deselected from any chat using it. Your chat history will be kept.';

  @override
  String get world_menu_chat_section1 => 'Chat';

  @override
  String get world_menu_search1 => 'Search conversations';

  @override
  String get world_menu_save_transcript1 => 'Save chat history';

  @override
  String get world_menu_memories_background1 => 'Memories & backgrounds';

  @override
  String get world_menu_relations_section1 => 'World relationships';

  @override
  String get world_menu_story_summary1 => 'Story summary';

  @override
  String get world_menu_relationships1 => 'Character relationships';

  @override
  String get world_menu_memos1 => 'Memos';

  @override
  String get world_menu_memory_section1 => 'Memory management';

  @override
  String get world_menu_reset_progress1 => 'Reset world progress';

  @override
  String get world_chat_book_confirm1 => 'OK';

  @override
  String get world_custom_scene_title_required1 =>
      'Please enter a scene title.';

  @override
  String get world_custom_scene_description_required1 =>
      'Please enter a scene description.';

  @override
  String get world_custom_scene_save_failed1 =>
      'Could not save. Please try again later.';

  @override
  String get world_custom_scene_edit_title1 => 'Edit Scene';

  @override
  String get world_custom_scene_add_title1 => 'Add Scene';

  @override
  String get world_discovery_share_desc1 =>
      'Step into a creator’s open world and begin your own story.';

  @override
  String world_discovery_share_text1(
      String title, String description, String link) {
    return 'Lianlian Shiguang · Open World Invitation\n\n“$title”\n\n$description\n\nExplore now: $link';
  }

  @override
  String get world_discovery_brand1 => 'Lianlian Shiguang';

  @override
  String get world_discovery_invite1 => 'Open World Invitation';

  @override
  String get world_discovery_scan1 => 'Scan to download';

  @override
  String get world_discovery_cancel1 => 'Cancel';

  @override
  String get world_discovery_share_button1 => 'Share invitation card';

  @override
  String get world_discovery_share_missing_card1 =>
      'Open world invitation card not found';

  @override
  String get world_discovery_share_image_failed1 =>
      'Unable to generate sharing image';

  @override
  String get world_discovery_share_failed1 =>
      'Could not share the invitation card. Please try again.';

  @override
  String get world_discovery_story_open1 => 'Story opening';

  @override
  String get world_discovery_story_unset1 => 'No story opening yet';

  @override
  String get world_discovery_first_unset1 => 'No opening line yet';

  @override
  String get world_discovery_background_title1 =>
      'World setting and description';

  @override
  String world_discovery_era1(String era) {
    return 'Setting: $era';
  }

  @override
  String get world_discovery_background_unset1 => 'No world setting yet';

  @override
  String get world_discovery_background_full1 => 'Full world lore';

  @override
  String get world_discovery_people_unset1 => 'No characters yet';

  @override
  String get world_discovery_people_intro1 => 'Character introductions';

  @override
  String get world_discovery_appearance_unset1 => 'Appearance not provided';

  @override
  String get world_discovery_creator_unset1 => 'No creator information';

  @override
  String get world_discovery_creator1 => 'Creator';

  @override
  String get world_discovery_creator_load_failed1 =>
      'Unable to load creator information';

  @override
  String world_discovery_world_load_failed1(String error) {
    return 'Failed to load open world: $error';
  }

  @override
  String get world_discovery_unpublished1 => 'This world is not public';

  @override
  String get world_discovery_open_world1 => 'Open World';

  @override
  String get world_discovery_share_tooltip1 => 'Share open world';

  @override
  String get world_discovery_world_background1 => 'World Background';

  @override
  String get world_edit_custom_status_title1 =>
      'Custom Reply Format / Status Bar';

  @override
  String get world_edit_custom_status_hint1 =>
      'Optional. Set a status bar template for world interactions, such as time, location, or character status. This is not part of the public description.';

  @override
  String get world_edit_custom_status_field1 => 'Custom status bar content';

  @override
  String get world_discovery_not_playable1 =>
      'This open world is not yet available to play.';

  @override
  String get world_discovery_enter1 => 'Enter World';

  @override
  String get world_edit_login_required1 => 'Please sign in first';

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
  String get world_edit_save_draft_question1 => 'Save as draft?';

  @override
  String get world_edit_save_draft_explain1 =>
      'Save this world before leaving? Unsaved changes will be lost.';

  @override
  String get world_edit_discard1 => 'Don\'t save';

  @override
  String get world_edit_cancel1 => 'Cancel';

  @override
  String get world_edit_save_draft1 => 'Save draft';

  @override
  String get world_edit_world_name1 => 'Open world name *';

  @override
  String get world_edit_world_images1 =>
      'World images (up to 6; first image is the cover)';

  @override
  String get world_edit_cover1 => 'Cover';

  @override
  String get world_edit_set_cover1 => 'Set as cover';

  @override
  String get world_edit_short_pitch1 =>
      'One-line card description (optional, up to 60 characters)';

  @override
  String get world_edit_public_summary1 => 'Public world description ';

  @override
  String get world_edit_creator_message_optional1 =>
      'A Message from the Creator (Optional)';

  @override
  String get world_discovery_creator_message1 => 'A Message from the Creator';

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
  String get world_edit_main_characters1 => 'Main characters';

  @override
  String get world_edit_main_subtitle1 =>
      'Important characters who appear frequently in this world';

  @override
  String get world_edit_npc_subtitle1 =>
      'Other characters who may become interaction partners as the story unfolds';

  @override
  String world_edit_people_count1(int count) {
    return '$count characters';
  }

  @override
  String get world_edit_role_unset1 => 'Role / occupation not set';

  @override
  String get world_edit_remove_person1 => 'Remove character';

  @override
  String world_edit_add_person1(String type) {
    return 'Add $type';
  }

  @override
  String get world_edit_add_secret1 => 'Add secret chapter';

  @override
  String get world_edit_edit_secret1 => 'Edit secret chapter';

  @override
  String get world_edit_chapter_title1 => 'Chapter title *';

  @override
  String get world_edit_unlock_condition1 =>
      'Unlock condition (description for server evaluation) *';

  @override
  String get world_edit_secret_content1 => 'Secret content *';

  @override
  String get world_edit_confirm1 => 'Confirm';

  @override
  String get world_edit_story_opening1 => 'Story opening *';

  @override
  String get world_edit_first_line1 => 'First line of the story *';

  @override
  String get world_edit_secret_chapters1 => 'Secret chapters';

  @override
  String get world_edit_secret_explain1 =>
      'Secret chapters are stored privately. Publishing the world does not reveal them; players must meet story conditions to unlock them.';

  @override
  String get world_edit_add_secret_max1 => 'Add secret chapter (up to 12)';

  @override
  String get world_edit_publish_settings1 => 'Publishing settings';

  @override
  String get world_edit_private_world1 => 'Private open world';

  @override
  String get world_edit_private_world_desc1 =>
      'Only you can play and test; other players cannot enter';

  @override
  String get world_edit_public_world1 => 'Public open world';

  @override
  String get world_edit_public_world_desc1 =>
      'Other players can enter, each with independent story progress';

  @override
  String get world_edit_create_world1 => 'Create open world';

  @override
  String get world_edit_basic_tab1 => 'Basic settings';

  @override
  String get world_edit_characters_tab1 => 'World characters';

  @override
  String get world_edit_story_tab1 => 'Story settings';

  @override
  String get world_edit_publish_world1 => 'Publish open world';

  @override
  String get world_edit_name_required1 => 'Enter a character name first';

  @override
  String world_edit_edit_person1(String type) {
    return 'Edit $type';
  }

  @override
  String get world_edit_upload_photo1 => 'Upload character photo (optional)';

  @override
  String get world_edit_allow_photo1 =>
      'Allow generating other images from this character\'s photo';

  @override
  String get world_edit_allow_photo_explain1 =>
      'Use this character\'s photo as a reference only when appropriate for the story. Chatting and ordinary gifts still work if disabled. Set separately for each character.';

  @override
  String get world_edit_name1 => 'Name *';

  @override
  String get world_edit_gender1 => 'Gender / gender identity';

  @override
  String get world_edit_birthday1 => 'Birthday (e.g. May 16)';

  @override
  String get world_edit_age1 => 'Age';

  @override
  String get world_edit_role1 => 'Role / occupation';

  @override
  String get world_edit_appearance1 => 'Appearance';

  @override
  String get world_edit_personality1 => 'Personality and character details';

  @override
  String get world_edit_background1 => 'Backstory';

  @override
  String get world_edit_relationships1 => 'Relationships with other characters';

  @override
  String get world_edit_speech_style1 => 'Speaking style / tone';

  @override
  String get world_edit_dialogue_examples1 =>
      'Dialogue examples (help AI understand the tone)';

  @override
  String get world_edit_save_person1 => 'Save character settings';

  @override
  String get world_edit_tag_mystery1 => 'Suspense';

  @override
  String get world_edit_tag_horror1 => 'Horror';

  @override
  String get world_edit_tag_romance1 => 'Romance';

  @override
  String get world_edit_tag_modern_fantasy1 => 'Urban fantasy';

  @override
  String get world_edit_tag_school1 => 'School';

  @override
  String get world_edit_tag_ensemble1 => 'Ensemble cast';

  @override
  String get world_edit_tag_adventure1 => 'Adventure';

  @override
  String get world_edit_tag_daily1 => 'Slice of life';

  @override
  String get world_edit_tag_detective1 => 'Mystery';

  @override
  String get world_edit_tag_otherworld1 => 'Another world';

  @override
  String get chooseNpc1 => 'Choose an NPC';

  @override
  String get chooseInteractionTarget1 => 'Choose interaction partner';

  @override
  String get unnamedCharacter1 => 'Unnamed character';

  @override
  String get chooseTargetFirst1 => 'Please select an interaction partner first';

  @override
  String get confirmGift1 => 'Confirm gift';

  @override
  String giftConfirmDetail1(String target, String gift, int cost) {
    return 'Send to $target: $gift. Costs $cost flowers. Points are only deducted after AI responds successfully.';
  }

  @override
  String get cancel1 => 'Cancel';

  @override
  String get send1 => 'Send';

  @override
  String get sendLocationTitle1 => 'Send location (3 flowers)';

  @override
  String get customLocation1 => 'Custom location';

  @override
  String get confirm1 => 'Confirm';

  @override
  String get cafe1 => 'Café';

  @override
  String get park1 => 'Park';

  @override
  String get restaurant1 => 'Restaurant';

  @override
  String get street1 => 'Street';

  @override
  String get giftHeart1 => 'Heart';

  @override
  String get giftFlower1 => 'Flower';

  @override
  String get giftSun1 => 'Sun';

  @override
  String get giftConfetti1 => 'Confetti';

  @override
  String get giftCoffee1 => 'Coffee';

  @override
  String get giftCake1 => 'Cake';

  @override
  String get interactionPlayTitle1 => 'Interactions';

  @override
  String interactionTargetLabel1(String target) {
    return 'Interaction partner: $target';
  }

  @override
  String get intimateInteraction1 => 'Close interactions';

  @override
  String get poke1 => 'Poke';

  @override
  String get hug1 => 'Hug';

  @override
  String get holdHands1 => 'Hold hands';

  @override
  String get gifts1 => 'Gifts';

  @override
  String get funActivities1 => 'Fun activities';

  @override
  String get sendLocation1 => 'Send location';

  @override
  String get diceDuel1 => 'Dice duel';

  @override
  String get world_profile_name_too_long1 =>
      'World character name must be 40 characters or fewer. Shorten it before saving.';

  @override
  String get world_profile_identity_too_long1 =>
      'World character details exceed 2,000 characters. Shorten them before saving.';

  @override
  String get world_relationship_live_title1 => 'Character Relationships';

  @override
  String get world_relationship_live_load_failed1 =>
      'Unable to load relationship data. Check Firestore permissions.';

  @override
  String get world_relationship_live_no_people1 =>
      'No characters have been created in this world yet.';

  @override
  String get world_relationship_live_not_met1 =>
      'Current relationship: Not yet met';

  @override
  String get world_relationship_live_first_meeting1 => 'First meeting';

  @override
  String world_relationship_live_current_relation1(String relation) {
    return 'Current relationship: $relation';
  }

  @override
  String get world_relationship_live_thought_title1 =>
      'Current thoughts about the player';

  @override
  String get world_relationship_live_thought_pending1 =>
      'An impression will develop through future interactions.';

  @override
  String world_scene_full_load_error1(String error) {
    return 'Failed to load scenes: $error';
  }

  @override
  String get world_scene_full_delete_title1 => 'Delete scene';

  @override
  String world_scene_full_delete_confirm1(String title) {
    return 'Delete “$title”?';
  }

  @override
  String get world_scene_full_cancel1 => 'Cancel';

  @override
  String get world_scene_full_delete1 => 'Delete';

  @override
  String world_scene_full_delete_error1(String error) {
    return 'Failed to delete scene: $error';
  }

  @override
  String get world_scene_full_missing_fields1 =>
      'Please provide a title and scene description first.';

  @override
  String world_scene_full_activate_error1(String error) {
    return 'Failed to activate scene: $error';
  }

  @override
  String get world_scene_full_end_title1 => 'End scene';

  @override
  String get world_scene_full_end_confirm1 => 'End the current scene?';

  @override
  String world_scene_full_end_error1(String error) {
    return 'Failed to end scene: $error';
  }

  @override
  String get world_scene_full_unnamed1 => 'Untitled scene';

  @override
  String world_scene_full_opening1(String opening) {
    return 'Opening: $opening';
  }

  @override
  String get world_scene_full_edit1 => 'Edit';

  @override
  String get world_scene_full_start1 => 'Start scene';

  @override
  String get world_scene_full_creator_empty1 => 'No creator scenes yet';

  @override
  String get world_scene_full_custom_empty1 =>
      'You have not created any scenes yet';

  @override
  String get world_scene_full_add1 => 'New scene';

  @override
  String get world_scene_full_page_title1 => 'Scenes';

  @override
  String get world_scene_full_creator_tab1 => 'Creator scenes';

  @override
  String get world_scene_full_custom_tab1 => 'My scenes';

  @override
  String world_scene_full_active1(String title) {
    return 'Active scene: $title';
  }

  @override
  String get world_scene_required1 =>
      'Please enter a scene title and description';

  @override
  String get world_scene_title1 => 'Scenes';

  @override
  String get world_scene_beta_notice1 =>
      'World scene beta: scenes use the world chat AI. Scene-specific saves and the official scene-start API are not yet available.';

  @override
  String get world_scene_creator_scenes1 => 'Creator scenes';

  @override
  String get world_scene_no_creator_scenes1 =>
      'No creator scenes are currently available for this world';

  @override
  String get world_scene_custom_scenes1 => 'Create your own scene';

  @override
  String get world_scene_name1 => 'Scene title';

  @override
  String get world_scene_setup1 =>
      'Background, location, characters, and opening situation';

  @override
  String get world_scene_start1 => 'Start scene';

  @override
  String get worldSearchTitle1 => 'Search Open Worlds';

  @override
  String get worldSearchHint1 => 'Search worlds, creators, or tags';

  @override
  String get worldSearchClear1 => 'Clear search';

  @override
  String get worldSearchEmpty1 => 'No matching open worlds found';

  @override
  String get worldSearchTrending1 => 'Popular worlds';

  @override
  String get worldSearchResults1 => 'Search results';

  @override
  String get worldSearchUnnamed1 => 'Untitled world';

  @override
  String worldSearchCreator1(String creator) {
    return 'Creator: $creator';
  }

  @override
  String get world_secret_chapters_title1 => 'Secret Chapters';

  @override
  String get world_secret_chapters_close1 => 'Close';

  @override
  String get world_secret_chapters_read_failed1 =>
      'Unable to read this secret chapter right now';

  @override
  String get world_secret_chapters_retry1 => 'Failed to load. Tap to retry';

  @override
  String get world_secret_chapters_empty1 =>
      'The creator has not added any secret chapters yet';

  @override
  String world_secret_chapters_locked_chapter1(String number) {
    return 'Chapter $number · ???';
  }

  @override
  String get world_secret_chapters_unlocked1 => 'Unlocked · Tap to read';

  @override
  String get world_secret_chapters_locked1 =>
      'Locked · Keep exploring the story';

  @override
  String world_timeline_load_failed1(String error) {
    return 'Failed to load story summary: $error';
  }

  @override
  String get world_timeline_edit_summary1 => 'Edit story summary';

  @override
  String get world_timeline_cancel1 => 'Cancel';

  @override
  String get world_timeline_save1 => 'Save';

  @override
  String world_timeline_save_failed1(String error) {
    return 'Failed to save: $error';
  }

  @override
  String get world_timeline_delete_summary1 => 'Delete summary';

  @override
  String get world_timeline_delete_confirm1 => 'Delete this story entry?';

  @override
  String get world_timeline_delete1 => 'Delete';

  @override
  String world_timeline_delete_failed1(String error) {
    return 'Failed to delete: $error';
  }

  @override
  String get world_timeline_our_story1 => 'Our Story';

  @override
  String get world_timeline_retry1 => 'Retry';

  @override
  String get world_timeline_empty1 =>
      'Your story is still unfolding. New entries will appear as the story progresses.';

  @override
  String get world_timeline_recent1 => 'Recent entry';

  @override
  String get world_timeline_edit1 => 'Edit';

  @override
  String get echo_login_to_post1 => 'Sign in to leave a time echo';

  @override
  String get echo_limit1 =>
      'Each player can leave up to 3 echoes in the same open world';

  @override
  String get echo_count_fail1 =>
      'Unable to check the number of echoes. Try again later.';

  @override
  String get echo_compose_title1 => 'Leave a Time Echo';

  @override
  String get echo_compose_desc1 =>
      'Choose a card design and write something you want to leave behind.';

  @override
  String get echo_compose_hint1 => 'What would you like to say in this world?';

  @override
  String get echo_send1 => 'Post Echo';

  @override
  String get echo_player1 => 'Player';

  @override
  String get echo_sent1 => 'Your time echo has been posted';

  @override
  String get echo_post_fail1 =>
      'Could not post. Check your connection and permissions.';

  @override
  String get echo_login1 => 'Please sign in';

  @override
  String get echo_like_fail1 => 'Failed to like';

  @override
  String get echo_delete_title1 => 'Delete this time echo?';

  @override
  String get echo_delete_warning1 => 'This cannot be undone.';

  @override
  String get echo_cancel1 => 'Cancel';

  @override
  String get echo_delete1 => 'Delete';

  @override
  String get echo_deleted1 => 'Time echo deleted';

  @override
  String get echo_delete_fail1 => 'Failed to delete';

  @override
  String get echo_reason_inappropriate1 => 'Inappropriate content';

  @override
  String get echo_reason_harassment1 => 'Harassment or abuse';

  @override
  String get echo_reason_spam1 => 'Spam';

  @override
  String get echo_reason_other1 => 'Other';

  @override
  String get echo_report_title1 => 'Report Time Echo';

  @override
  String get echo_already_reported1 => 'You have already reported this echo';

  @override
  String get echo_report_received1 => 'Report received';

  @override
  String get echo_report_fail1 => 'Failed to report';

  @override
  String get echo_options1 => 'Echo options';

  @override
  String get echo_delete_option1 => 'Delete echo';

  @override
  String get echo_report_option1 => 'Report echo';

  @override
  String get echo_wall_title1 => 'Time Echoes';

  @override
  String get echo_add1 => 'Leave an echo';

  @override
  String get echo_load_fail1 =>
      'Unable to load time echoes. Check Firestore permissions.';

  @override
  String get echo_empty1 => 'No time echoes yet. Leave the first story.';

  @override
  String get store_pack_30_name1 => 'First Encounter Pack';

  @override
  String get store_pack_70_name1 => 'Sweet Attraction Pack';

  @override
  String get store_pack_120_name1 => 'Heartflutter Pack';

  @override
  String get store_pack_190_name1 => 'Passionate Love Pack';

  @override
  String get store_pack_250_name1 => 'Soulmate Pack';

  @override
  String get store_pack_330_name1 => 'Devotion Pack';

  @override
  String get store_pack_450_name1 => 'Trust Pack';

  @override
  String get store_pack_520_name1 => 'I Love You Pack';

  @override
  String get store_pack_690_name1 => 'Honeymoon Pack';

  @override
  String get store_pack_720_name1 => 'Promise Pack';

  @override
  String get store_pack_750_name1 => 'Together Pack';

  @override
  String get store_pack_830_name1 => 'Deep Love Pack';

  @override
  String get store_pack_990_name1 => 'Everlasting Pack';

  @override
  String get store_pack_1050_name1 => 'The One Pack';

  @override
  String get store_pack_1290_name1 => 'True Love Pack';

  @override
  String get store_pack_1314_name1 => 'Forever and Always Pack';

  @override
  String get store_pack_1930_name1 => 'Vow Pack';

  @override
  String get store_pack_2990_name1 => 'Eternal Lovers Pack';

  @override
  String get characterEditWorldLore => 'World Setting (Backend)';

  @override
  String get characterEditWorldLoreDescription =>
      'World background, rules, locations, and events for AI roleplay. This content is not displayed on the character profile card.';

  @override
  String get characterEditWorldLoreHint =>
      'e.g., world background, factions and organizations, special rules, important events…';

  @override
  String get shop_monthly_v2_name => 'Moonlight Pact';

  @override
  String get shop_monthly_v2_renewal =>
      'Valid for 30 days. Renew manually; no automatic charges.';

  @override
  String get monthly_v2_daily_title => 'Daily gift';

  @override
  String get monthly_v2_daily_desc =>
      'Claim 30 Flowers every day in the Heartbeat Diary for 30 days while your pass is active.';

  @override
  String get monthly_v2_topup_title => 'Member top-up bonus';

  @override
  String get monthly_v2_topup_desc =>
      'Get 5% extra on every Flower pack while your pass is active, with no purchase limit. Stacks with each pack’s first-purchase bonus.';

  @override
  String get monthly_v2_collection_title => 'Exclusive collection';

  @override
  String get monthly_v2_collection_desc =>
      'An avatar frame, 8 stickers and a chat background. Claim them from your mailbox to keep forever. Each set can be claimed once.';

  @override
  String get monthly_v2_badge_title => 'Moonlight Pact badge';

  @override
  String get monthly_v2_badge_desc =>
      'Displayed while your pass is active and hidden when it expires.';

  @override
  String get monthly_v2_max_total => 'Up to 1,150 Flowers if claimed every day';

  @override
  String get shop_v2_preview =>
      'Dec 1 test preview · Use the platform’s test payment method';

  @override
  String shop_first_bonus_percent(int percent) {
    return 'First +$percent%';
  }

  @override
  String shop_member_bonus_percent(int percent) {
    return 'Member +$percent%';
  }

  @override
  String get monthly_v2_task_locked =>
      'Activate the Moonlight Pact to unlock this task.';

  @override
  String get heartbeat_tasks_load_failed =>
      'Could not load tasks. Go back and try again.';

  @override
  String get passGuideV2Title => 'Who is the pass for?';

  @override
  String get passGuideV2Content =>
      'If you chat every day, often top up or enjoy collecting, the pass can help you plan your chat budget. If the free rewards already meet your needs, there is no need to buy it.';

  @override
  String get monthly_v2_collection_claim =>
      'Claim your exclusive collection from your mailbox.';

  @override
  String reward_claim_named(String name) {
    return 'Claimed: $name';
  }

  @override
  String get comment_photo_reload => 'Reload';

  @override
  String get limited_memory_permission =>
      'This memory cannot be generated right now. Check event and character eligibility.';

  @override
  String get limited_memory_conditions =>
      'The event, cost or flower balance may have changed. Check and try again.';

  @override
  String get limited_memory_data_changed =>
      'Data has changed. Check the character image and event settings again.';

  @override
  String get limited_memory_status_unknown =>
      'Unable to confirm the result. Check the status again.';

  @override
  String get limited_memory_refunded =>
      'The last generation failed. Your refund is complete.';

  @override
  String get limited_memory_generate_again =>
      'Generate another exclusive memory';

  @override
  String get limited_memory_generate => 'Generate exclusive memory';

  @override
  String limited_memory_confirm_cost(int cost) {
    return 'This costs $cost flowers. Each card may differ. Saved cards will not be overwritten; failures are automatically refunded. Generate now?';
  }

  @override
  String get limited_memory_confirm_generate => 'Confirm generation';

  @override
  String get limited_memory_pending_short =>
      'A memory is already being processed. Check again later.';

  @override
  String get limited_memory_weaving => 'Weaving your special memory…';

  @override
  String limited_memory_count(int count) {
    return 'Exclusive memories collected: $count';
  }

  @override
  String get limited_memory_latest => 'View latest memory';

  @override
  String get limited_memory_all_collection => 'View all collections';

  @override
  String get limited_memory_pending =>
      'A memory is already processing on your account. Check again later. Do not pay twice.';

  @override
  String get limited_memory_refresh => 'Check status again';

  @override
  String get limited_memory_reference => 'Choose a character reference image';

  @override
  String get limited_memory_no_image =>
      'This character currently has no usable images.';

  @override
  String limited_memory_cost(int cost) {
    return 'Per generation: $cost flowers';
  }

  @override
  String limited_memory_generate_again_cost(int cost) {
    return 'Generate again · $cost flowers';
  }

  @override
  String limited_memory_generate_cost(int cost) {
    return 'Generate exclusive memory · $cost flowers';
  }

  @override
  String get limited_memory_regenerate_note =>
      'Generate again during the event, or remove unwanted cards from your collection.';

  @override
  String get limited_memory_unavailable =>
      'Generation is unavailable for this event or chapter. Existing collections can still be viewed.';

  @override
  String get limited_memory_image_retry =>
      'Image unavailable. Try again from your collection.';

  @override
  String get limited_memory_saved =>
      'Permanently saved to your Shiguang archive';

  @override
  String get limited_memory_view_collection => 'View collection';

  @override
  String get limited_memory_delete_title => 'Delete exclusive memory?';

  @override
  String get limited_memory_delete_notice =>
      'Deletion is permanent and spent flowers will not be refunded. You can pay to generate again during the event. Other collections are unaffected.';

  @override
  String get limited_memory_delete => 'Delete exclusive memory';

  @override
  String get role_agreement_call_loading =>
      'Incoming character call · Loading…';

  @override
  String get role_agreement_call_decline => 'Decline';

  @override
  String get role_agreement_call_answer => 'Answer';

  @override
  String get role_agreement_call_connecting => 'Connecting…';

  @override
  String get role_agreement_call_title =>
      'Shiguang appointment · Incoming character call';

  @override
  String get role_agreement_call_ringing => 'Calling you…';

  @override
  String get role_agreement_call_cost =>
      '20 flowers will be charged when connected';

  @override
  String role_agreement_call_decline_error(String error) {
    return 'Could not decline: $error';
  }

  @override
  String role_agreement_call_answer_error(String error) {
    return 'Could not answer: $error';
  }

  @override
  String role_agreement_call_open_error(String error) {
    return 'Unable to open scheduled call: $error';
  }

  @override
  String get role_agreement_call_missing =>
      'Scheduled call not found. Create the appointment again.';

  @override
  String get role_agreement_call_unavailable =>
      'Unable to answer right now. Try again later.';

  @override
  String get role_agreement_call_already_answered =>
      'This call has already been answered.';

  @override
  String get role_agreement_call_closed => 'The call screen is closed';

  @override
  String get role_agreement_missing => 'Character appointment not found';

  @override
  String get role_agreement_call_ended_or_early =>
      'This scheduled call has ended or is not due yet';

  @override
  String get role_agreement_call_character_missing =>
      'Calling character not found';

  @override
  String get role_agreement_modify_confirm => 'Change Shiguang appointment?';

  @override
  String role_agreement_original_time(String time) {
    return 'Originally: $time';
  }

  @override
  String role_agreement_new_time(String time) {
    return 'Change to: $time';
  }

  @override
  String get role_agreement_keep_call =>
      'Keep the original character call method';

  @override
  String get role_agreement_keep_notification =>
      'Keep the original free message reminder';

  @override
  String get role_agreement_modify_note =>
      'Until you confirm, the original appointment remains unchanged and no second call is created.';

  @override
  String get role_agreement_keep_original => 'Keep original appointment';

  @override
  String get role_agreement_future_time => 'Choose a future appointment time';

  @override
  String role_agreement_modify_error(String error) {
    return 'Change failed. Original appointment unchanged: $error';
  }

  @override
  String get role_agreement_updating => 'Updating…';

  @override
  String get role_agreement_create => 'Create Shiguang appointment?';

  @override
  String get role_agreement_confirm_datetime => 'Confirm the date and time';

  @override
  String get role_agreement_free_notification =>
      'Character message reminder (free)';

  @override
  String get role_agreement_paid_call =>
      'Incoming character call (20 flowers to answer)';

  @override
  String get role_agreement_schedule_note =>
      'A notification will be scheduled after confirmation. Incoming calls cost 20 flowers only after you confirm answering.';

  @override
  String role_agreement_save_error(String error) {
    return 'Could not save appointment: $error';
  }

  @override
  String get role_agreement_confirm => 'Confirm appointment';

  @override
  String get role_agreement_modified =>
      'Appointment updated. No reminder will be sent at the original time.';

  @override
  String get role_agreement_created =>
      'Appointment created! View it under Character Appointments in the character memo.';

  @override
  String get role_agreement_dnd_on => 'Appointment DND on (23:00–08:00)';

  @override
  String get role_agreement_dnd_settings => 'Appointment DND settings';

  @override
  String get role_agreement_dnd_title => 'Do not disturb for appointments';

  @override
  String get role_agreement_dnd_disable_note =>
      'Do not disturb is on from 23:00–08:00. Appointments due then send no reminders or calls and are not retried later. Turn it off?';

  @override
  String get role_agreement_dnd_enable_note =>
      'Enable do not disturb from 23:00–08:00? Appointments due then will be marked as not sent during DND. Calls will not be retried.';

  @override
  String get role_agreement_dnd_disable => 'Turn off DND';

  @override
  String get role_agreement_dnd_enable => 'Turn on DND';

  @override
  String role_agreement_dnd_error(String error) {
    return 'Could not change DND: $error';
  }

  @override
  String get role_agreement_cancel_title => 'Cancel character appointment?';

  @override
  String get role_agreement_cancel_note =>
      'This appointment will no longer take place after cancellation.';

  @override
  String get role_agreement_confirm_cancel => 'Confirm cancellation';

  @override
  String get role_agreement_cancelled => 'Character appointment cancelled';

  @override
  String get role_agreement_cannot_edit =>
      'This appointment has started or cannot be changed';

  @override
  String get role_agreement_chat_missing =>
      'Appointment chat information not found';

  @override
  String get role_agreement_edit => 'Edit character appointment';

  @override
  String get role_agreement_edit_datetime => 'Tap to change date and time';

  @override
  String get role_agreement_keep_time => 'Keep original time';

  @override
  String get role_agreement_time_updated => 'Appointment time updated';

  @override
  String get role_agreement_delete_title => 'Delete character appointment?';

  @override
  String get role_agreement_delete_note =>
      'Unsent reminders will also be cancelled. Deletion cannot be undone.';

  @override
  String get role_agreement_deleted => 'Character appointment deleted';

  @override
  String get role_agreement_sign_in => 'Sign in to view character appointments';

  @override
  String role_agreement_load_error(String error) {
    return 'Could not load appointments: $error';
  }

  @override
  String get role_agreement_empty => 'No character appointments yet';

  @override
  String get role_agreement_empty_note =>
      'Set and confirm a reminder time in the character’s casual chat. The appointment will appear here.';

  @override
  String get role_agreement_incoming => 'Incoming character call';

  @override
  String get role_agreement_reminder => 'Message reminder';

  @override
  String get role_agreement_no_content => 'No appointment details';

  @override
  String get role_agreement_charge_note =>
      'Confirm a charge of 20 flowers before answering; unanswered calls are free.';

  @override
  String get role_agreement_time_pending => 'Time pending confirmation';

  @override
  String get role_agreement_status_scheduled => 'Scheduled';

  @override
  String get role_agreement_status_pending => 'Reminder pending activation';

  @override
  String get role_agreement_status_missed => 'Missed';

  @override
  String get role_agreement_status_ringing => 'Waiting for answer';

  @override
  String get role_agreement_status_accepted => 'In call';

  @override
  String get role_agreement_status_refunded =>
      'Connection failed (flowers refunded)';

  @override
  String get role_agreement_status_delivery_failed =>
      'Notification delivery failed';

  @override
  String get role_agreement_status_dnd => 'Not sent during DND';

  @override
  String role_agreement_status_unknown(String status) {
    return 'Status: $status';
  }

  @override
  String get role_agreement_status_completed => 'Completed';

  @override
  String get role_agreement_status_cancelled => 'Cancelled';

  @override
  String get ui_sign_in_again => 'Sign in again and retry.';

  @override
  String world_regenerate_insufficient(int price) {
    return 'Not enough flowers. Regeneration costs $price flowers.';
  }

  @override
  String world_regenerate_paid_confirm(int price) {
    return 'Today\'s 3 free regenerations are used. The original reply mode costs $price flowers. Continue?';
  }

  @override
  String world_mode_cost_success(int price) {
    return '$price flowers per successful reply';
  }

  @override
  String get world_photo_unavailable =>
      'World AI does not yet support photo uploads or recognition. The photo will not be sent and no flowers will be charged until the media API is ready.';

  @override
  String world_character_state(String name) {
    return '$name · Character status';
  }

  @override
  String world_delete_segment_confirm(String speaker) {
    return 'Delete only this segment by “$speaker”? Other characters and narration will remain. This cannot be undone.';
  }

  @override
  String world_delete_selected_confirm(int count) {
    return 'Delete the $count selected dialogue segments? Unselected characters and narration will remain. This cannot be undone.';
  }

  @override
  String world_screenshot_title(String name) {
    return 'Special moments with $name';
  }

  @override
  String world_selected_count(int count) {
    return '$count segments selected (tap to select more)';
  }

  @override
  String get world_regenerate_tooltip =>
      'Regenerate (first 3 per day free, then charged by mode)';

  @override
  String get world_continue_tooltip =>
      'Continue reply (charged by current mode)';

  @override
  String world_retry_after_back(String error) {
    return '$error\nGo back and try again.';
  }

  @override
  String get world_brand_footer => 'Lianlian Shiguang · Open World';

  @override
  String get activity_daily_checkin => 'Daily event check-in';

  @override
  String get activity_daily_note =>
      'Check in daily for event rewards (resets at 00:00 Taiwan time).';

  @override
  String activity_checkin_success(int amount, String reward) {
    return 'Check-in successful! Received $amount $reward!';
  }

  @override
  String get activity_checkin_failed => 'Check-in failed. Try again later.';

  @override
  String get activity_checkin_closed =>
      'Event check-in is not available right now';

  @override
  String get activity_checkin_login =>
      'Sign in to claim event check-in rewards';

  @override
  String get activity_checkin_load_failed => 'Could not load check-in history';

  @override
  String activity_today_reward(String reward) {
    return 'Today\'s reward: $reward';
  }

  @override
  String activity_checkin_days(int days) {
    return 'Total event check-in days: $days';
  }

  @override
  String get activity_checkin_claim => 'Claim today\'s check-in reward';

  @override
  String get creator_monthly_combined_note =>
      'Publish 3 characters or worlds in total to claim 300 flowers.';

  @override
  String creator_monthly_breakdown(int characters, int worlds) {
    return 'Public characters: $characters · Public worlds: $worlds';
  }

  @override
  String creator_monthly_progress(int count) {
    return 'Public works this month: $count / 3';
  }

  @override
  String get creator_monthly_claim => 'Claim 300 flowers';

  @override
  String get creator_monthly_count_rule =>
      'Public characters and worlds count together. Each work counts once; private or unpublished works are excluded.';

  @override
  String get creator_monthly_verify_note =>
      'Claim 300 flowers after completing 3 public works; reward eligibility and claim status are verified by the server.';

  @override
  String get role_agreement_tab_memo => 'My notes';

  @override
  String get role_agreement_tab_appointments => 'Character appointments';

  @override
  String get role_agreement_notice_call =>
      'Shiguang appointment · Character call';

  @override
  String get role_agreement_notice_reminder => 'Shiguang appointment reminder';

  @override
  String get role_agreement_notice_due => 'It\'s time for your appointment';

  @override
  String get role_agreement_notice_view_call => 'View call';

  @override
  String get role_agreement_notice_view_reminder => 'View reminder';

  @override
  String creator_monthly_remaining(int count) {
    return '$count public works remaining';
  }

  @override
  String get limited_memory_character_partial_failure =>
      'Some characters failed to load. Pull down to refresh.';

  @override
  String get limited_memory_character_prompt =>
      'Choose a character you\'ve chatted with to create a special event memory.';

  @override
  String limited_memory_character_searching(int checked, int total) {
    return 'Finding characters you\'ve chatted with… $checked / $total';
  }

  @override
  String get limited_memory_character_public_chatted =>
      'Public characters you\'ve chatted with';

  @override
  String get limited_memory_character_chat_first =>
      'Chat with a character you like first, then create a exclusive memory.';

  @override
  String get limited_memory_character_chatted => 'Chatted characters';

  @override
  String get social_promotion_invite_title => 'Your work is now public!';

  @override
  String get social_promotion_invite_body =>
      'Let more players discover your work. We would love to promote it for free!';

  @override
  String get social_promotion_invite_later => 'Maybe later';

  @override
  String get social_promotion_invite_accept => 'Request promotion';

  @override
  String get social_promotion_unsupported_format =>
      'Unsupported format. Choose JPG, PNG, WEBP, MP4 or MOV.';

  @override
  String get social_promotion_media_limit =>
      'Images: max 10 MB; videos: max 50 MB.';

  @override
  String get social_promotion_media_size_invalid =>
      'File size is outside the limit.';

  @override
  String get social_promotion_incomplete =>
      'Please complete the caption, media, creator name and ID, and consent.';

  @override
  String get social_promotion_submitted =>
      'Promotion request submitted. Thank you for creating!';

  @override
  String get social_promotion_title => 'Official promotion';

  @override
  String get social_promotion_hero_title =>
      'Let more people discover your work';

  @override
  String get social_promotion_hero_subtitle =>
      'Every creation deserves to be seen.';

  @override
  String get social_promotion_intro =>
      'Thank you for creating a unique story in Lianlian Shiguang! If you would like free official promotion, submit a caption and one media file. Your creator name and ID will be appended automatically.';

  @override
  String get social_promotion_no_works =>
      'You have no eligible public works yet. Publish a character or world first.';

  @override
  String get social_promotion_work => 'Work to promote';

  @override
  String get social_promotion_world => 'World';

  @override
  String get social_promotion_published => 'Promotion completed';

  @override
  String get social_promotion_pending => 'Submitted · Awaiting review';

  @override
  String get social_promotion_return_reason => 'Revision requested: ';

  @override
  String get social_promotion_incomplete_previous =>
      'Your previous submission was incomplete. Please select your media again.';

  @override
  String get social_promotion_caption => 'Caption';

  @override
  String get social_promotion_caption_hint =>
      'Tell players about your character or world.';

  @override
  String get social_promotion_not_set => 'Not set';

  @override
  String get social_promotion_creator_id => 'Creator ID';

  @override
  String get social_promotion_appended =>
      'Automatically appended to your caption.';

  @override
  String get social_promotion_identity_required =>
      'Please set your nickname and player ID in your profile.';

  @override
  String get social_promotion_media => 'Media';

  @override
  String get social_promotion_video => 'Video';

  @override
  String get social_promotion_image => 'Image';

  @override
  String get social_promotion_preview => 'Media preview';

  @override
  String get social_promotion_preview_unavailable =>
      'This device cannot preview the file, but you can still upload the original.';

  @override
  String get social_promotion_preview_original => 'Preview original';

  @override
  String get social_promotion_upload => 'Upload one image or video';

  @override
  String get social_promotion_replace => 'Replace media';

  @override
  String get social_promotion_format_limits =>
      'JPG / PNG / WEBP: 10 MB · MP4 / MOV: 50 MB';

  @override
  String get social_promotion_media_use => 'How we use your media';

  @override
  String get social_promotion_images_use =>
      'Images: we will add the game title Lianlian Shiguang, the new character or world announcement, and your creator name.';

  @override
  String get social_promotion_videos_use =>
      'Videos: your original work will be kept unchanged. Media will be used for promotion on our official Instagram and Threads accounts.';

  @override
  String get social_promotion_consent =>
      'I confirm that I have the rights to use the media and agree that the official team may use the submitted caption and media for social media promotion as described above.';

  @override
  String get social_promotion_sending => 'Submitting… Please stay on this page';

  @override
  String get social_promotion_submit => 'Submit promotion request';

  @override
  String get social_promotion_footer =>
      'Free · Optional · Subject to official review';

  @override
  String get social_promotion_studio_entry => 'Request free official promotion';

  @override
  String social_promotion_load_failed(String error) {
    return 'Unable to load works: $error';
  }

  @override
  String social_promotion_status_failed(String error) {
    return 'Unable to load submission: $error';
  }

  @override
  String social_promotion_select_failed(String error) {
    return 'Unable to select media: $error';
  }

  @override
  String social_promotion_submit_failed(String error) {
    return 'Submission failed: $error';
  }

  @override
  String get social_promotion_file_type => 'Image / Video';

  @override
  String get world_secret_required_field => 'This field is required';

  @override
  String get world_secret_editor_explanation =>
      'Write the secret chapter content. The AI first compares it with events that have actually occurred in the story. You may also specify an optional backup unlock condition to be evaluated if the content does not pass the initial check. Both require actual evidence from the story.';

  @override
  String get world_secret_backup_condition =>
      'Backup unlock condition (optional)';

  @override
  String get world_secret_condition_hint =>
      'Unlocks only when the condition is actually met in the story; numbers or keywords alone are not enough.';

  @override
  String get world_secret_locked_toast =>
      'This part of the story is not unlocked yet';

  @override
  String get world_secret_untitled => 'Untitled chapter';

  @override
  String world_secret_chapter_label(String number, String title) {
    return 'Chapter $number · $title';
  }

  @override
  String world_secret_unlock_count(int unlocked, int total) {
    return 'Unlocked $unlocked / $total';
  }

  @override
  String get call_realtime_status => 'Live call in progress';

  @override
  String call_realtime_speaking(String name) {
    return '$name is speaking';
  }

  @override
  String call_realtime_unavailable(String name) {
    return '$name cannot answer right now.';
  }

  @override
  String get role_agreement_no_reschedule_target =>
      'No upcoming appointment to edit. Please create one first.';

  @override
  String get role_agreement_multiple_reschedule_targets =>
      'Multiple appointments found. Choose the one to edit from the appointment list.';

  @override
  String get role_agreement_reschedule_time_unknown =>
      'The new time could not be determined automatically. Select the date and time in the next dialog.';

  @override
  String get role_agreement_lookup_failed =>
      'Unable to load appointments. Please try again later.';

  @override
  String get mail_reward_limited_frame => 'Exclusive avatar frame';

  @override
  String get mail_reward_limited_sticker => 'Exclusive sticker';

  @override
  String get character_public_intro_description =>
      'Shown on the public character profile card. Write an introduction for players to read.';

  @override
  String get character_public_intro_hint =>
      'Introduce the character, their background, story, and anything players should know…';

  @override
  String get desktop_chat_select_room => 'Choose a chat room!';

  @override
  String get world_new_story_failed =>
      'Unable to start a new story. Please try again.';

  @override
  String creator_support_case_load_error(String error) {
    return 'Unable to load creator support cases: $error';
  }

  @override
  String get legal_web_document_hint =>
      'Open the official document in a new browser tab to read it in full.';

  @override
  String get legal_web_open_document => 'Open official document';

  @override
  String get sharedWorkUnavailable =>
      'This work is unavailable. It may have been unpublished, or there may be a network issue.';

  @override
  String get sharedWorkCopyLink => 'Copy link';

  @override
  String get sharedWorkCopied => 'Work link copied';

  @override
  String get sharedWorkCopyFailed => 'Unable to copy link';

  @override
  String get sharedWorkSignIn => 'Sign in to begin your story!';

  @override
  String get sharedWorkEnterWorld => 'Enter world';

  @override
  String get statusMasterLabelText => 'Enable status bar';

  @override
  String get statusMasterDescriptionText =>
      'Includes the creator’s custom status bar. The story continues when it is hidden.';

  @override
  String get worldModeSyncFailed =>
      'Your mode is saved on this device, but cross-device sync failed. Reconnect and select it again.';

  @override
  String get worldReplyUnconfirmed => 'This reply has not been confirmed yet.';

  @override
  String get worldReplyRetrySame =>
      'The new reply has not been confirmed. Retry the same request to avoid duplicate Flower charges.';

  @override
  String get worldRoomMismatch =>
      'The room data does not match. Loading stopped to avoid showing another story. Please try again later.';

  @override
  String get worldResetWait =>
      'Wait for the current reply to finish before resetting memory.';

  @override
  String get worldResetFailed =>
      'Could not reset memory. Please try again later.';

  @override
  String get worldStatusSaveFailed =>
      'Could not save status bar settings. Please try again later.';

  @override
  String get worldProfileSynced =>
      'Your world profile is synced and will be used in the next AI conversation.';

  @override
  String get sharedWorkStoryBegins => 'Your story begins here.';

  @override
  String get sharedWorkOpenApp => 'Open Lianlian Shiguang app';

  @override
  String get sharedWorkAndroidHint =>
      'Open the work in the installed app, or install it from Google Play.';

  @override
  String get sharedWorkGooglePlay => 'Open Google Play';

  @override
  String get sharedWorkDownloadApp => 'Download the Lianlian Shiguang app';

  @override
  String get sharedWorkReadFailed =>
      'Unable to load this work right now. Please try again later.';

  @override
  String get memoryRoomNotCreated =>
      'The chat room has not been created yet. Memories cannot be loaded.';

  @override
  String get memoryRoomOwnerMismatch =>
      'This chat room does not match the current player or character. Memories cannot be loaded.';

  @override
  String get memoryProfileSyncing =>
      'Your Shiguang Profile is syncing. Return to the chat room and open this page again.';

  @override
  String get memoryProfileNotBound =>
      'No Shiguang Profile is linked to this chat room. The memory scope cannot be verified.';

  @override
  String get memoryProfileUnverified =>
      'The current Shiguang Profile cannot be verified. Return to the chat room and select it again.';

  @override
  String worldFeaturePreviewNotice(String feature) {
    return '$feature is not connected to the backend yet. This is a preview of the chat interface.';
  }

  @override
  String get worldSceneSendDraftFirst =>
      'Send your current draft before starting a scene.';

  @override
  String worldDialogueSegmentsDeleted(int count) {
    return 'Deleted $count dialogue segments.';
  }

  @override
  String worldScreenshotContinued(String name) {
    return '$name (cont.)';
  }

  @override
  String get worldScreenshotNoDialogue => 'There is no dialogue to export.';

  @override
  String get worldScreenshotTooLong =>
      'The selected dialogue is too long. Select fewer segments and try capturing it again.';

  @override
  String get worldScreenshotEncodeFailed =>
      'Failed to encode the long screenshot.';

  @override
  String worldScreenshotShareFailed(String error) {
    return 'Unable to share screenshot: $error';
  }

  @override
  String get creator_unique_players_v1 => 'Unique players';

  @override
  String get creator_unique_players_scope_v1 =>
      'Counts distinct accounts with successful chats since tracking began, excluding the creator. Historical data has not been backfilled.';

  @override
  String get creator_scene_background_label => 'Story background (optional)';

  @override
  String get creator_scene_background_hint =>
      'Describe this scene’s timeline, backstory, events, relationships and foreshadowing.';

  @override
  String get creator_scene_background_note =>
      'Editable by the creator and used by AI, not displayed directly to players. The story may reveal details naturally; do not enter real personal or confidential information.';

  @override
  String get creator_scene_background_retry =>
      'Could not load background. Tap to retry.';

  @override
  String get creator_scene_background_too_long =>
      'Story background must not exceed 6,000 characters.';

  @override
  String get shiguang_guide_title => 'Shiguang guide';

  @override
  String get shiguang_guide_view => 'View guide';

  @override
  String get shiguang_guide_skip => 'Skip';

  @override
  String get shiguang_guide_back => 'Back';

  @override
  String get shiguang_guide_next => 'Next';

  @override
  String get shiguang_guide_done => 'Done';

  @override
  String get shiguang_guide_library_intro =>
      'Choose a feature to replay its guide. Your progress is kept.';

  @override
  String shiguang_guide_step_count(int count) {
    return '$count steps';
  }

  @override
  String get shiguang_guide_notice_title => 'The Shiguang guide is here!';

  @override
  String get shiguang_guide_notice_body =>
      'You can revisit guides for every feature anytime in Settings.';

  @override
  String get shiguang_guide_notice_dismiss => 'Got it';

  @override
  String get shiguang_guide_notice_open => 'Open guide';

  @override
  String get shiguang_guide_topic_home => 'Home & discovery';

  @override
  String get shiguang_guide_topic_chat => 'Character chat';

  @override
  String get shiguang_guide_topic_chatSettings => 'Chat settings & memory';

  @override
  String get shiguang_guide_topic_world => 'Open world';

  @override
  String get shiguang_guide_topic_agreement => 'Role agreements';

  @override
  String get shiguang_guide_topic_affection => 'Affection';

  @override
  String get shiguang_guide_topic_moments => 'Moments';

  @override
  String get shiguang_guide_topic_event => 'Events';

  @override
  String get shiguang_guide_topic_shop => 'Event shop';

  @override
  String get shiguang_guide_topic_character => 'Character creation';

  @override
  String get shiguang_guide_topic_worldCreate => 'World creation';

  @override
  String get shiguang_guide_topic_profile => 'Profile & collections';

  @override
  String get shiguang_guide_step_1_title => 'Find a character';

  @override
  String get shiguang_guide_step_1_body =>
      'Explore characters in Recommendations and Encounters, search or bookmark works. Open worlds have their own settings and cast.';

  @override
  String get shiguang_guide_step_2_title => 'Daily flowers and notices';

  @override
  String get shiguang_guide_step_2_body =>
      'Check daily tasks, login rewards and your mailbox. Events and announcements may have limited-time news.';

  @override
  String get shiguang_guide_step_3_title => 'Switch chat modes';

  @override
  String get shiguang_guide_step_3_body =>
      'Tap the arrow beside the current mode to switch between chat, story, immersive and resonance. See the menu for the current cost.';

  @override
  String get shiguang_guide_step_4_title => 'Regenerate or continue';

  @override
  String get shiguang_guide_step_4_body =>
      'Regenerate revises the previous AI reply; Continue carries the story forward. Check costs and free-use notices first.';

  @override
  String get shiguang_guide_step_5_title => 'Manage messages';

  @override
  String get shiguang_guide_step_5_body =>
      'Long-press a message (or use its web menu) to see available edit, delete and share options. Deletion may affect the story.';

  @override
  String get shiguang_guide_step_6_title => 'More chat tools';

  @override
  String get shiguang_guide_step_6_body =>
      'The top-right menu and input toolbox contain chat records, memories, persona and status options. Replay guides from Settings.';

  @override
  String get shiguang_guide_step_7_title => 'Your persona';

  @override
  String get shiguang_guide_step_7_body =>
      'Choose a persona in the chat toolbox to provide your name, identity and details. Rooms can use different settings.';

  @override
  String get shiguang_guide_step_8_title => 'Status and memories';

  @override
  String get shiguang_guide_step_8_body =>
      'Enable your desired status fields. Creator-defined fields depend on the work. Memories and summaries support continuity, but generated text may still be imperfect.';

  @override
  String get shiguang_guide_step_9_title => 'Four world modes';

  @override
  String get shiguang_guide_step_9_body =>
      'Tap the mode arrow to switch story, immersive, resonance or interaction. See the menu for costs.';

  @override
  String get shiguang_guide_step_10_title => 'Interact with the cast';

  @override
  String get shiguang_guide_step_10_body =>
      'Interact with main characters and NPCs according to the world rules. State who you address and where you go to support continuity.';

  @override
  String get shiguang_guide_step_11_title => 'Story time and status';

  @override
  String get shiguang_guide_step_11_body =>
      'Use clear time descriptions such as “the next morning.” Creators can define status fields; report inconsistencies with context.';

  @override
  String get shiguang_guide_step_12_title => 'World memories and chat';

  @override
  String get shiguang_guide_step_12_body =>
      'The top-right menu includes summaries, relationships, memories and records. Regenerate and Continue are near the input.';

  @override
  String get shiguang_guide_step_13_title => 'Role agreements';

  @override
  String get shiguang_guide_step_13_body =>
      'Where supported, role agreements allow character calls or daily-life requests. Confirm the time and details on screen.';

  @override
  String get shiguang_guide_step_14_title => 'Calls and notifications';

  @override
  String get shiguang_guide_step_14_body =>
      'Check notification and call permissions. Availability depends on device, system and character settings; review records for missed calls.';

  @override
  String get shiguang_guide_step_15_title => 'Affection and rewards';

  @override
  String get shiguang_guide_step_15_body =>
      'View affection at the top of the chat. Interactions and work settings may unlock exclusive images; view them from character menus.';

  @override
  String get shiguang_guide_step_16_title => 'Moments wall';

  @override
  String get shiguang_guide_step_16_body =>
      'Explore public conversations and character posts, search, browse, bookmark and interact using available controls.';

  @override
  String get shiguang_guide_step_17_title => 'Check before sharing';

  @override
  String get shiguang_guide_step_17_body =>
      'Check selected messages and visibility before posting. Avoid sharing personal or private details.';

  @override
  String get shiguang_guide_step_18_title => 'Event dates';

  @override
  String get shiguang_guide_step_18_body =>
      'Check event dates and rules. Task and redemption deadlines may differ; follow the event announcement.';

  @override
  String get shiguang_guide_step_19_title => 'Check-in and tasks';

  @override
  String get shiguang_guide_step_19_body =>
      'If check-ins or tasks are available, complete the requirements and claim rewards. Resets and eligible actions follow event rules.';

  @override
  String get shiguang_guide_step_20_title => 'Event currency and shop';

  @override
  String get shiguang_guide_step_20_body =>
      'Event currency may differ from regular flowers. If a shop is available, enter it from the event page to see costs and limits.';

  @override
  String get shiguang_guide_step_21_title => 'Redeem event items';

  @override
  String get shiguang_guide_step_21_body =>
      'Check your event balance, item price, redemption limit and deadline before confirming. Item usage varies by type.';

  @override
  String get shiguang_guide_step_22_title => 'Build a character';

  @override
  String get shiguang_guide_step_22_body =>
      'Start with the character profile, personality, background, opening and first line. Clear settings help maintain consistency.';

  @override
  String get shiguang_guide_step_23_title => 'Custom reply format';

  @override
  String get shiguang_guide_step_23_body =>
      'Describe fixed status fields and display conditions in the creation settings. Multiple thoughts can use one line per person or your own format.';

  @override
  String get shiguang_guide_step_24_title => 'Test before publishing';

  @override
  String get shiguang_guide_step_24_body =>
      'Use the test chat to check style and settings, then save or publish using the available controls. Publish only original content and assets you have rights to use.';

  @override
  String get shiguang_guide_step_25_title => 'Define the world';

  @override
  String get shiguang_guide_step_25_body =>
      'Define the era, rules and story background. The public introduction and full world settings serve different purposes.';

  @override
  String get shiguang_guide_step_26_title => 'Characters and NPCs';

  @override
  String get shiguang_guide_step_26_body =>
      'Create main characters and NPCs in the character tab. Specify names, personalities and relationships to avoid confusion.';

  @override
  String get shiguang_guide_step_27_title => 'Story, secrets and status';

  @override
  String get shiguang_guide_step_27_body =>
      'Set the opening, first line, custom status and secret chapters. Keep conditional secrets out of public descriptions. Check content and visibility before publishing.';

  @override
  String get shiguang_guide_step_28_title => 'Decorations and collection';

  @override
  String get shiguang_guide_step_28_body =>
      'Manage your profile, themes and owned decorations in your profile and settings. Chat backgrounds and collections have their own entry points.';

  @override
  String get shiguang_guide_step_29_title => 'Replay guides';

  @override
  String get shiguang_guide_step_29_body =>
      'Settings → Shiguang guide lets you revisit any guide without resetting completion records.';

  @override
  String get shiguang_guide_choose_chat =>
      'Choose a character and open a chat. Xiao Lian will continue the guide there.';

  @override
  String get shiguang_guide_choose_world =>
      'Choose a world and enter its story to continue the guide.';

  @override
  String get shiguang_guide_choose_event =>
      'Open an available event from the home page to continue. If none is available, try again when an event starts.';
}
