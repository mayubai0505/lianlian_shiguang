// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get settingsTitle => '설정';

  @override
  String get changeTheme => '테마 색상 변경';

  @override
  String get feedback => '피드백';

  @override
  String get changeLanguage => '언어 변경';

  @override
  String get allFriendsTitle => '모든 친구';

  @override
  String get noFriendsMessage => '아직 친구가 없습니다.';

  @override
  String get unknownCharacter => '알 수 없는 캐릭터';

  @override
  String errorLoadingFriends(String error) {
    return '친구 목록을 불러오는 중 오류가 발생했습니다: $error';
  }

  @override
  String get tagGentle => '온화한';

  @override
  String get tagCheerful => '쾌활한';

  @override
  String get tagLively => '활발한';

  @override
  String get tagMischievous => '장난꾸러기';

  @override
  String get tagRichYoungLady => '아가씨';

  @override
  String get tagRichYoungMaster => '도련님';

  @override
  String get tagWealthyFamily => '부잣집';

  @override
  String get tagScheming => '속셈';

  @override
  String get tagPossessive => '집착';

  @override
  String get tagParanoid => '편집증';

  @override
  String get tagPersistent => '고집';

  @override
  String get tagUncle => '아저씨';

  @override
  String get tagAuntie => '아줌마';

  @override
  String get tagSeniorSister => '선배(여자)';

  @override
  String get tagJuniorBrother => '후배(남자)';

  @override
  String get tagHandsome => '멋진';

  @override
  String get tagStunning => '매혹적인';

  @override
  String get tagContrast => '반전';

  @override
  String get tagFlirty => '유혹적';

  @override
  String get tagAgeGap => '나이 차이';

  @override
  String get userNotFoundError => '사용자를 찾을 수 없습니다';

  @override
  String get imageDataMismatchError => '이미지 데이터가 일치하지 않습니다. 이미지를 다시 선택해주세요.';

  @override
  String get createCharacterTitle => '캐릭터 생성';

  @override
  String get charAlbumTitle => '캐릭터 앨범 (첫 번째 이미지가 메인 아바타)';

  @override
  String get charNameLabel => '캐릭터 이름:';

  @override
  String get charDescSection => '캐릭터 설명:';

  @override
  String get charAgeLabel => '나이:';

  @override
  String get charJobLabel => '직업:';

  @override
  String get charBirthdayLabel => '생일:(MMDD)';

  @override
  String get charGenderLabel => '성별 ';

  @override
  String get genderNotSelected => '선택 안함';

  @override
  String get genderMale => '남';

  @override
  String get genderFemale => '여';

  @override
  String get genderOther => '기타';

  @override
  String get charHeightLabel => '키:(cm)';

  @override
  String get charAppearanceLabel => '외모 설명:';

  @override
  String get charPersonalityTagsSection => '성격 태그';

  @override
  String get charOtherPersonalityTagsHint => '기타 성격 태그...';

  @override
  String get otherSectionTitle => '기타';

  @override
  String get charLikesLabel => '좋아하는 것:(예: 딸기 케이크, 고양이, 비 오는 날)';

  @override
  String get charDislikesLabel => '싫어하는 것:(예: 여주, 시끄러운 장소)';

  @override
  String get charSecretsLabel => '아무도 모르는 작은 비밀: (예: 사실 길치)';

  @override
  String get charMannerismsSection => '말과 행동';

  @override
  String get charToneLabel => '말투와 스타일: (예: 낯선 사람에게는 차가운)';

  @override
  String get charDialogueExampleLabel =>
      '대화 예시: (플레이어: 당신은 정말 좋은 사람이에요! 캐릭터: ...아. )';

  @override
  String get charBackgroundSection => '캐릭터 배경:';

  @override
  String get charBackgroundHint => '캐릭터의 배경 이야기를 입력하세요 (최대 2500자)';

  @override
  String get charStoryStartSection => '이야기 시작:';

  @override
  String get charStoryStartHint => '캐릭터의 줄거리를 입력하세요 (최대 2500자)';

  @override
  String get charStorySummaryLabel => '이야기 요약 (최대 50자, 만남 카드에 표시됨)';

  @override
  String get charExtraInfoSection => '캐릭터 추가 내용:';

  @override
  String get charExtraInfoHint => '추가 내용을 입력하세요...';

  @override
  String get charPublicToggleLabel => '다른 플레이어가 플레이할 수 있도록 공개하시겠습니까?';

  @override
  String get yes => '예';

  @override
  String get no => '아니요';

  @override
  String get createButton => '생성';

  @override
  String get saveButton => '저장';

  @override
  String get cancelButton => '취소';

  @override
  String get exitCreationTitle => '캐릭터 생성 화면을 종료합니다';

  @override
  String get saveDraftPrompt => '초안으로 저장하시겠습니까?';

  @override
  String get draftNeeded => '예';

  @override
  String get draftNotNeeded => '아니요';

  @override
  String get editExtraInfoTitle => '추가 내용 편집';

  @override
  String get nameAndAvatarError => '캐릭터 이름을 입력하고 아바타를 하나 이상 업로드해주세요!';

  @override
  String get savingStatus => '저장 중...';

  @override
  String get uploadingImagesStatus => '이미지 업로드 중...';

  @override
  String get maxImagesError => '최대 10장까지 이미지를 업로드할 수 있습니다.';

  @override
  String get uploadingImagesStatusShort => '이미지 처리 중...';

  @override
  String get savingCharacterData => '캐릭터 데이터 저장 중...';

  @override
  String characterCreatedSuccess(String charName) {
    return '캐릭터 \"$charName\"이(가) 생성되었습니다!';
  }

  @override
  String get uploadImageTimeoutError =>
      '캐릭터 생성 실패: 이미지 업로드 시간이 초과되었습니다. 인터넷 연결을 확인해주세요.';

  @override
  String createCharacterGenericError(String error) {
    return '캐릭터 생성 실패: $error';
  }

  @override
  String get settingsSectionAppearance => '외관 및 콘텐츠';

  @override
  String get settingsSectionAccount => '계정 및 콘텐츠 관리';

  @override
  String get settingsSectionAbout => '우리에 대하여';

  @override
  String get accountManagement => '계정 관리';

  @override
  String get userId => 'ID:';

  @override
  String get authMethodGoogle => 'Google';

  @override
  String get authMethodUnknown => '알 수 없음';

  @override
  String get userIdCopied => '사용자 ID가 클립보드에 복사되었습니다';

  @override
  String get characterManagement => '캐릭터 관리';

  @override
  String get viewBlockedCharacters => '차단된 캐릭터 보기';

  @override
  String get privacyPolicy => '개인정보 보호정책';

  @override
  String get termsOfService => '서비스 약관';

  @override
  String get logoutButton => '로그아웃';

  @override
  String get logoutDialogTitle => '로그아웃하시겠습니까?(´;ω;`)';

  @override
  String get logoutDialogActionCancel => '잘못 눌렀어요';

  @override
  String get logoutDialogActionConfirm => '확인';

  @override
  String get logoutSuccessSnackbar => '좋아요! 다시 돌아올 때까지 기다릴게요(´∀` )';

  @override
  String get deleteAccountButton => '계정 삭제';

  @override
  String get deleteAccountDialogTitle => '이 계정을 정말 삭제하시겠습니까?இдஇ';

  @override
  String get deleteAccountDialogContent =>
      '이 작업은 되돌릴 수 없으며, 모든 데이터가 영구적으로 삭제됩니다!';

  @override
  String get deleteAccountDialogActionCancel => '아니요, 삭제하지 않을게요';

  @override
  String get deleteAccountDialogActionConfirm => '확인';

  @override
  String get deleteAccountSuccessSnackbar => '계정이 성공적으로 삭제되었습니다.';

  @override
  String get appDisclaimer => '게임 속 캐릭터와 배경은 모두 허구이오니 현실과 혼동하지 마세요!';

  @override
  String appVersion(String version) {
    return '앱 버전: $version';
  }

  @override
  String get dialogTitleHint => '힌트';

  @override
  String get completeProfilePrompt => '먼저 프로필을 편집하여 정보를 완성해 주세요!';

  @override
  String get goToEdit => '편집으로 이동';

  @override
  String get later => '나중에';

  @override
  String chattingWith(String friendName) {
    return '$friendName 님과 대화 중';
  }

  @override
  String chatContentWith(String friendName) {
    return '$friendName 님과의 대화 내용';
  }

  @override
  String get chatInputHint => '메시지 입력...';

  @override
  String get characterNotFoundError => '캐릭터 데이터를 찾을 수 없습니다';

  @override
  String errorLoadingCharacterDetails(String errorDetails) {
    return '캐릭터 세부 정보 로드 실패: $errorDetails';
  }

  @override
  String get charInitialRelationshipLabel => '초기 관계';

  @override
  String get relationship_childhood_friend => '소꿉친구';

  @override
  String get relationship_senior_junior => '선후배';

  @override
  String get relationship_bickering_couple => '티격태격하는 사이';

  @override
  String get relationship_colleagues => '직장 동료';

  @override
  String get relationship_other => '기타 (수동으로 입력해주세요)';

  @override
  String get chatModeDaily => '일상 모드';

  @override
  String get chatModeStory => '스토리 모드';

  @override
  String get chatModeImmersive => '몰입 모드';

  @override
  String get chatModeGemini => '생활 동반자';

  @override
  String get announcement_new => '새 공지사항';

  @override
  String get mail_notification => '새로운 시간의 편지가 도착했습니다! 지금 바로 양피지 두루마리를 확인하세요!';

  @override
  String get customer_service_reply => '고객센터 답변';

  @override
  String get system_announcement => '시스템 공지';

  @override
  String get empty_announcement => '현재 공지사항이 없습니다';

  @override
  String get untitled => '제목 없음';

  @override
  String get no_content => '내용 없음';

  @override
  String get privacy_policy_title => '「연연습광」 개인정보 처리방침';

  @override
  String get privacy_policy_date => '최근 업데이트: 2026년 4月 10일';

  @override
  String get privacy_policy_body =>
      '「연연습광」 개인정보 처리방침\n최근 업데이트: 2026년 4월 10일\n\n「연연습광」(이하 \"본 서비스\")을 이용해 주셔서 감사합니다. 당사는 귀하의 개인정보를 소중히 여기며, 본 정책은 정보 수집 및 보호 방식을 설명합니다.\n\n1. 계정 정보:\n제3자 로그인: Google, Facebook, Apple 계정으로 로그인 시 Firebase UID, 이메일, 닉네임을 수집합니다.\n이메일 가입: 이메일 가입 시 계정 정보를 수집하며, 비밀번호는 Firebase 암호화 기술로 안전하게 관리됩니다.\n\n상호작용 데이터: AI 캐릭터의 연속적인 기억을 위해 AI와의 대화 기록 및 게임 내 작성 내용을 저장합니다.\n기기 정보: 기기 모델, OS 버전, 고유 식별자를 시스템 최적화를 위해 수집합니다.\n\n2. 정보의 이용 목적\nAI 경험 향상: 대화 기록을 통한 AI 답변 품질 및 성격 일관성 최적화.\n서비스 운영: 포인트 충전, 소비 기록 처리 및 본인 인증.\n보안 보호: 악성 행위 모니터링 및 서버 보호.\n\n3. 제3자 기술 협력\n본 서비스는 Google Cloud / Firebase, OpenRouter / xAI / Meta의 기술을 사용합니다. 당사는 귀하의 대화 기록을 광고주에게 판매하지 않습니다.\n\n4. 데이터 저장 및 삭제\n데이터는 클라우드 서버에 안전하게 저장됩니다. 언제든지 계정 및 모든 데이터의 영구 삭제를 요청할 수 있습니다.';

  @override
  String get terms_title => '이용약관';

  @override
  String get terms_date => '최근 업데이트: 2026년 4月 10일';

  @override
  String get terms_body =>
      '「연연습광」 서비스 이용약관\n최근 업데이트: 2026년 4월 10일\n\n본 서비스를 이용하시기 전에 다음 약관을 주의 깊게 읽어주시기 바랍니다. 이용을 시작함은 다음 내용에 동의함을 의미합니다.\n\n1. 서비스의 성격 및 면책 조항\n비인간 상호작용: 모든 답변은 생성형 AI가 생성하며, 제작자의 입장을 대변하지 않습니다.\n서사적 리스크: AI는 허구적이거나 부정확한 내용을 생성할 수 있습니다. 사용자는 현실과 허구를 구분해야 합니다.\n\n2. 가상 포인트 및 결제\n포인트 성격: 서비스 내 포인트는 가상 상품으로, 소모 시(스토리, 몰입 모드, 선물, 통화 등) 환불이 불가능합니다.\n비용 차이: 각 모드의 포인트 소모 기준은 AI 연산 비용에 따라 설정되며 조정될 수 있습니다.\n\n3. 사용자 행동 규범\n금지 사항: 극단적 폭력, 범죄 유도 또는 법률 위반 내용 생성을 금지합니다.\n시스템 간섭: 자동화 도구나 리버스 엔지니어링을 통한 데이터 탈취를 엄격히 금지합니다.\n\n4. 지식재산권\n독창적 콘텐츠: \'정안(Cheng An)\' 등 공식 캐릭터, 설정, 시나리오, 게임 로직의 권리는 \'연연습광 개발팀\'에 있습니다.\n라이선스 자원: 아이콘, 폰트 등은 원저작권자(Google, Apple 등)의 규정에 따라 적법하게 사용됩니다.\nAI 생성 콘텐츠: 일부 이미지는 AI 도구(Niji.journey 등)를 통해 생성되었으며 상업적 라이선스를 확보하였습니다.\n금지 행위: 허가 없는 상업적 이용, 재배포, 악의적인 모델 학습 이용을 금지합니다.\n\n5. 서비스 종료\n약관 위반 시 사전 통지 없이 계정이 정지 또는 영구 비활성화될 수 있습니다.';

  @override
  String get login_required => '먼저 로그인해 주세요';

  @override
  String get cloud_character_mgmt => '클라우드 캐릭터 관리';

  @override
  String get connection_error => '연결 오류';

  @override
  String get no_characters_met => '아직 만난 캐릭터가 없어요!';

  @override
  String get status_paused => '상태: 연락 중지됨';

  @override
  String get status_in_progress => '상태: 공략 중';

  @override
  String get unblock => '차단 해제';

  @override
  String get block => '차단';

  @override
  String get confirm_block_title => '차단하시겠습니까?';

  @override
  String block_warning_msg(String charName) {
    return '차단 후에는 한동안 $charName의 메시지를 받을 수 없습니다.';
  }

  @override
  String get think_again => '다시 생각하기';

  @override
  String get confirm_block_btn => '차단 확정';

  @override
  String get no_char_info => '이 캐릭터에 대한 상세 정보가 아직 없습니다...';

  @override
  String get private_mailbox => '전용 우체통';

  @override
  String get user_info_not_found => '사용자 정보를 찾을 수 없습니다';

  @override
  String get load_failed => '로드 실패, 나중에 다시 시도하세요';

  @override
  String get empty_mailbox => '현재 우체통이 비어 있습니다~';

  @override
  String get system_notification => '시스템 알림';

  @override
  String get interaction_records => '교류 기록';

  @override
  String get liked_content => '좋아요 표시한 콘텐츠';

  @override
  String get my_favorites => '내 보관함';

  @override
  String get login_to_view_records => '기록을 보려면 로그인하세요';

  @override
  String get no_likes_yet => '아직 좋아요를 누른 게시물이 없어요!';

  @override
  String get empty_favorites => '보관함이 비어 있습니다. 로비에서 찾아보세요!';

  @override
  String get theme_sakura_pink => '사쿠라 핑크';

  @override
  String get theme_ocean_blue => '오션 블루';

  @override
  String get theme_sunset_orange => '선셋 오렌지';

  @override
  String get theme_mint_forest => '민트 포레스트';

  @override
  String get theme_midnight => '심야 모드';

  @override
  String get change_atmosphere => '분위기 변경';

  @override
  String get custom_color => '커스텀 컬러';

  @override
  String get custom_color_desc => '나만의 전용 컬러 조제하기';

  @override
  String get cancel => '취소';

  @override
  String get confirm => '확인';

  @override
  String get confirm_delete_title => '삭제 확인';

  @override
  String get confirm_delete_memory_msg => '정말 이 기억을 지우시겠습니까? 이 작업은 되돌릴 수 없습니다.';

  @override
  String get delete_btn => '삭제';

  @override
  String get memory_erased_msg => '이 기억이 완전히 지워졌습니다';

  @override
  String get delete_failed_msg => '삭제 실패';

  @override
  String get edit_memory_title => '기억 편집';

  @override
  String get modify_memory_hint => '이 기억 수정...';

  @override
  String get memory_re_recorded_msg => '기억이 다시 기록되었습니다';

  @override
  String get update_failed_msg => '업데이트 실패';

  @override
  String get update_favorite_failed_msg => '즐겨찾기 상태 업데이트 실패';

  @override
  String char_notebook_title(String charName) {
    return '$charName의 노트';
  }

  @override
  String get error_loading_memory => '기억을 불러오는 중 오류가 발생했습니다';

  @override
  String get empty_notebook_msg =>
      '노트가 비어있습니다...\n빨리 채팅을 해서 당신에 대한 모든 것을 적게 하세요!';

  @override
  String get date_format_text => 'yyyy년 M월 d일';

  @override
  String get remove_special_focus => '특별 관심 취소';

  @override
  String get mark_special_focus => '특별 관심 표시';

  @override
  String get edit_btn => '편집';

  @override
  String get load_gallery_failed => '갤러리 불러오기 실패';

  @override
  String get traditional_chinese => '번체 중국어';

  @override
  String get all => '전체';

  @override
  String get official_recommendation => '공식 추천';

  @override
  String get my_exclusive => '나만의 독점';

  @override
  String encounter_count(int count) {
    return '$count 번째 만남';
  }

  @override
  String get official => '공식';

  @override
  String get private => '개인';

  @override
  String get first_encounter => '첫 만남';

  @override
  String char_exclusive_memory(String charName) {
    return '$charName의 전용 추억';
  }

  @override
  String affection_required_to_unlock(int affectionLevel) {
    return '이 추억을 잠금 해제하려면 호감도가 $affectionLevel 에 도달해야 합니다!';
  }

  @override
  String get affection => '호감도';

  @override
  String get unlock => '잠금 해제';

  @override
  String get change_chat_bg => '채팅 배경 변경';

  @override
  String confirm_change_chat_bg(String cgDesc, String charName) {
    return '\'$cgDesc\'를 $charName 와의 채팅 배경으로 설정하시겠습니까?';
  }

  @override
  String bg_changed_to(String cgDesc) {
    return '배경이 \'$cgDesc\'(으)로 변경되었습니다';
  }

  @override
  String get confirm_change => '변경 확인';

  @override
  String get empty_treasure_box => '보물상자가 비어있습니다...\n채팅을 통해 숨겨진 이스터에그를 찾아보세요!';

  @override
  String get unknown_story => '알 수 없는 스토리';

  @override
  String get open_this_memory => '이 추억 열기';

  @override
  String get open_exclusive_story => '전용 스토리 열기';

  @override
  String confirm_use_egg(String eggTitle) {
    return '지금 \'$eggTitle\'을(를) 체험하시겠습니까?\n\n(이 아이템은 일회용이며, 사용 후 자동으로 스토리로 진입합니다)';
  }

  @override
  String get wait_a_bit => '조금 기다리기';

  @override
  String guiding_into_story(String eggTitle) {
    return '스토리로 안내 중...';
  }

  @override
  String get use_now => '지금 사용';

  @override
  String playback_failed_status(String statusCode) {
    return '재생 실패, 상태 코드: $statusCode';
  }

  @override
  String get playback_error => '재생 오류 발생';

  @override
  String get unknown_contact => '알 수 없는 연락처';

  @override
  String call_memory_with(String charName) {
    return '$charName 와(과)의 통화 추억';
  }

  @override
  String unlock_affection_requirement(int affection) {
    return '호감도 $affection에서 해제';
  }

  @override
  String get no_call_record => '이 통화에는 대화 기록이 남지 않은 것 같습니다...';

  @override
  String get me => '나';

  @override
  String get playing => '재생 중...';

  @override
  String get listen => '듣기';

  @override
  String get no_exclusive_voice => '이 캐릭터는 아직 전용 음성이 설정되지 않았어요!';

  @override
  String get voice_download_success => '음성 데이터 다운로드 성공, 재생을 준비합니다...';

  @override
  String get onboarding_invitation => '— 시간의 초대장 —';

  @override
  String get onboarding_welcome => '연연습광에 오신 것을 환영합니다';

  @override
  String get onboarding_quote => '\"모든 만남은 오랜만의 재회입니다.\"';

  @override
  String get onboarding_gift_title => '첫 만남 선물: 50송이의 꽃';

  @override
  String get onboarding_gift_subtitle => '이 꽃들이 그와의 이야기를 시작하는 데 함께할 것입니다.';

  @override
  String get onboarding_start_button => '시간 여행 시작하기';

  @override
  String get onboarding_more_info => '시간의 이야기에 대해 더 알아보기';

  @override
  String get legal_agreement_prefix => '계속하면 다음 항목에 동의하는 것으로 간주됩니다:';

  @override
  String get legal_terms_button => '서비스 이용약관';

  @override
  String get legal_and => ' 및 ';

  @override
  String get legal_privacy_button => '개인정보 처리방침';

  @override
  String get call_memory_title => '통화 추억';

  @override
  String get please_login_first => '먼저 로그인해 주세요';

  @override
  String get no_call_memories => '저장된 통화 추억이 없습니다.\n최대 10개까지만 저장할 수 있습니다.';

  @override
  String call_with_name(String name) {
    return '$name와의 통화';
  }

  @override
  String call_duration(String time) {
    return '통화 시간: $time';
  }

  @override
  String get delete_call_title => '통화 기록 삭제';

  @override
  String delete_call_confirm(String name) {
    return '$name와의 통화 추억을 정말 삭제하시겠습니까?\n(삭제 후에는 복구할 수 없습니다)';
  }

  @override
  String get keep_it => '유지하기';

  @override
  String get confirm_delete => '삭제';

  @override
  String get press_mic_to_speak => '마이크를 눌러 말을 시작하세요...';

  @override
  String get call_ended => '통화가 종료되었습니다';

  @override
  String character_thinking(String name) {
    return '($name(이)가 생각 중...)';
  }

  @override
  String character_picking_up(String name) {
    return '($name(이)가 전화를 받는 중...)';
  }

  @override
  String get call_interrupted_login => '(통화 중단) 먼저 로그인해 주세요...';

  @override
  String get silence => '(침묵)';

  @override
  String get bad_signal => '(신호가 약함...)';

  @override
  String get static_noise => '(지지직)... 잘 안 들려요...';

  @override
  String get type_message_hint => '메시지 입력...';

  @override
  String get draft_saved_success => '초안이 비밀 작업실에 안전하게 저장되었습니다!';

  @override
  String get draft_save_failed => '저장 실패, 나중에 다시 시도해 주세요';

  @override
  String get draft_save_title => '초안을 저장하시겠습니까?';

  @override
  String get draft_save_content => '아직 게시하지 않은 작업물이 있습니다. 비밀 작업실에 먼저 저장할까요?';

  @override
  String get not_save => '저장 안 함';

  @override
  String get save_draft => '초안 저장';

  @override
  String confirm_delete_char_content(String name) {
    return '정말로 캐릭터 \"$name\"을(를) 삭제하시겠습니까?\n\n이 작업은 되돌릴 수 없습니다!';
  }

  @override
  String get char_deleted => '캐릭터가 삭제되었습니다';

  @override
  String get ok_button => '확인!';

  @override
  String get cannot_save_title => '저장 불가';

  @override
  String get cannot_save_content => '캐릭터 이름을 입력하고 아바타를 최소 한 장 업로드해 주세요!';

  @override
  String get word_count_exceeded => '글자 수 초과';

  @override
  String word_count_error_detail(String field, int limit) {
    return '\"$field\" 필드가 $limit자를 초과했습니다. 내용을 줄인 후 다시 저장해 주세요.';
  }

  @override
  String get content_missing => '내용 누락';

  @override
  String get content_missing_personality =>
      '\"상세 성격\"을 입력해 주세요! 최소 10자 이상 작성해야 합니다.';

  @override
  String get content_missing_bg =>
      '\"캐릭터 소개\"가 너무 짧습니다! 배경 설명을 위해 최소 20자 이상 작성해 주세요.';

  @override
  String get content_missing_tone =>
      '\"말투와 습관\"을 설정해 주세요. 설정하지 않으면 캐릭터 붕괴(OOC)가 발생하기 쉽습니다!';

  @override
  String get user_not_found => '오류: 사용자를 찾을 수 없음';

  @override
  String char_saved_success(String name, String action) {
    return '캐릭터 \"$name\"이(가) $action되었습니다!';
  }

  @override
  String save_error_detail(String error) {
    return '저장 실패: $error';
  }

  @override
  String get easter_egg_add_title => '숨겨진 이스터 에그 추가';

  @override
  String get easter_egg_edit_title => '이스터 에그 편집';

  @override
  String get keyword_label => '트리거 키워드 (필수)';

  @override
  String get keyword_hint => '예: 놀이공원 가기, 딸기 케이크';

  @override
  String get egg_title_label => '이스터 에그 제목 (플레이어에게 표시)';

  @override
  String get egg_title_hint => '예: 주말 데이트';

  @override
  String get egg_teaser_label => '짧은 예고 (플레이어에게 표시)';

  @override
  String get egg_teaser_hint => '앞으로 일어날 일의 도입부를 설명해 주세요...';

  @override
  String get egg_scene_label => '강제 장면 전환 (선택 사항)';

  @override
  String get egg_scene_hint => '예: 놀이공원, 귀신의 집';

  @override
  String get egg_prompt_label => '시나리오 명령';

  @override
  String get egg_prompt_hint =>
      '이 스토리를 어떻게 연출할지 입력하세요.\n(시스템: 놀이공원으로 장면 전환, 캐릭터가 (플레이어 이름)을(를) 보며 웃는다...)';

  @override
  String get confirm_button => '확인';

  @override
  String get keyword_empty_error => '키워드는 비워둘 수 없습니다';

  @override
  String get voice_custom_title => '전용 보이스 맞춤 제작';

  @override
  String get voice_custom_hint => '예: 저음의 냉철한 본부장, 다정한 연하남...';

  @override
  String get voice_generate_start => '생성 시작';

  @override
  String get voice_bind_first => '먼저 전용 보이스를 선택하고 \"연동\"해 주세요!';

  @override
  String get voice_test_failed =>
      '미리듣기 실패: 세부 조정을 하기 전에 \"너로 정했다!\"를 클릭하여 보이스를 공식 연동해 주세요!';

  @override
  String voice_name_default(String name) {
    return '$name의 전용 보이스';
  }

  @override
  String get voice_description_default =>
      '이것은 \'연연습광\'의 전용 캐릭터를 위해 만들어진 유일무이한 보이스로, 플레이어가 직접 선택하여 생성했습니다.';

  @override
  String get voice_bind_failed => '보이스 연동 실패, API 잔액 또는 네트워크 상태를 확인해 주세요';

  @override
  String voice_bind_success(String name) {
    return '\"$name\"의 소울 보이스가 공식 연동되었습니다!';
  }

  @override
  String get voice_bind_success_draft =>
      '보이스 연동 성공! 이제 슬라이더를 움직여 감정을 테스트해 보세요!';

  @override
  String sync_failed(String error) {
    return '동기화 실패, 네트워크를 확인해 주세요: $error';
  }

  @override
  String edit_character_title(String name) {
    return '$name 편집';
  }

  @override
  String get test_mode_tooltip => '전체 기능 테스트';

  @override
  String get test_mode_notice =>
      '테스트 모드는 각 모드의 원래 가격에 따라 포인트가 차감되며, 공식 추억에는 기록되지 않습니다!';

  @override
  String get delete_character_tooltip => '캐릭터 삭제';

  @override
  String get tab_basic_story => '기본 및 스토리';

  @override
  String get tab_voice => '전용 보이스';

  @override
  String get tab_relationship => '인간 관계';

  @override
  String get save_changes_button => '변경 사항 저장';

  @override
  String get section_basic_info => '기초 정보';

  @override
  String get hint_occupation => '다중 신분 지원, 슬래시나 쉼표로 구분해 주세요 (예: 학생/해커)';

  @override
  String get hint_appearance => '예: 은색 긴 머리, 호박색 눈동자, 항상 가운을 입고 있음...';

  @override
  String get section_story_identity => '스토리와 당신의 신분';

  @override
  String get story_identity_desc =>
      '스토리 시작과 이 세이브 데이터에서의 \'당신\'에 대한 특수 설정을 정의합니다';

  @override
  String get advanced_writing_tips_title => '고급 작성 팁:\n';

  @override
  String get advanced_writing_tips_1 => '스토리나 대사에 ';

  @override
  String get advanced_writing_tips_2 => '(플레이어 이름)';

  @override
  String get advanced_writing_tips_3 =>
      '을(를) 입력하면, 플레이 시 자동으로 플레이어의 실제 닉네임으로 바뀝니다!\n';

  @override
  String get advanced_writing_tips_4 => '예시: \"';

  @override
  String get advanced_writing_tips_5 => '(플레이어 이름)';

  @override
  String get advanced_writing_tips_6 => ', 왜 이렇게 늦게 왔어?\"';

  @override
  String get background_label => '캐릭터 배경 및 세계관';

  @override
  String get background_hint =>
      '그의 과거와 세계관(예: 현대 도시, ABO, 아포칼립스)을 설명해 주세요. 예: 좀비가 창궐하는 세상에서 당신을 지키는 특수부대원...';

  @override
  String get story_summary_label => '한 줄 스토리 소개';

  @override
  String get story_initial_label => '첫 만남 스토리';

  @override
  String get story_initial_hint =>
      '예: 당신이 문을 열자 창가에 앉아 있는 그가 보입니다. 그는 고개를 돌려 말합니다. \"(플레이어 이름), 이쪽으로 와.\"';

  @override
  String get first_line_label => '캐릭터의 첫 마디';

  @override
  String get first_line_hint => '예: (플레이어 이름), 드디어 왔네.';

  @override
  String get section_personality_evo => '성격과 호감도 변화';

  @override
  String get detailed_personality_label => '상세 성격';

  @override
  String get detailed_personality_hint =>
      '그의 핵심 성격을 묘사해 주세요. 예: 츤데레, 겉은 차갑지만 속은 따뜻함. 타인에게는 냉담하지만 플레이어에게만 미소 지음.';

  @override
  String get affection_evo_desc => 'AI는 다음 설정에 따라 호감도를 올릴 타이밍을 판단합니다:';

  @override
  String get stage_1_label => '단계 1: 낯섦/경계 (Lv1)';

  @override
  String get stage_1_hint =>
      '처음 만났을 때의 반응. 호감도 상승 조건(예: 예의 바른 태도, 사생활을 캐묻지 않음).';

  @override
  String get stage_2_label => '단계 2: 친숙/친구 (Lv2)';

  @override
  String get stage_2_hint => '친해진 후의 변화. 호감도 상승 조건(예: 간식을 나눠 먹음, 고양이 화제로 대화).';

  @override
  String get stage_3_label => '단계 3: 친밀/연인 (Lv3)';

  @override
  String get stage_3_hint => '완전히 빠져든 후의 반응. 질투를 할까요? 아니면 조용히 삐질까요?';

  @override
  String get social_interaction_label => '사회 및 환경 상호작용';

  @override
  String get social_interaction_hint =>
      '예: 행인을 어떻게 대하는지? 싫어하는 것(지뢰)을 마주했을 때 어떻게 반응하는지?';

  @override
  String get section_habits => '취향과 습관';

  @override
  String get tone_hint_detail =>
      '필수 입력. 예: 짧게 말함, 되묻는 것을 좋아함. 입버릇은 \"바보\". 번역투 사용 금지.';

  @override
  String get dialogue_example_hint =>
      '플레이어: 너무 힘들어.\n캐릭터: (머리를 쓰다듬으며) 착하지, 어서 가서 쉬어.';

  @override
  String get section_easter_eggs => '숨겨진 이스터 에그와 특수 스토리';

  @override
  String get no_easter_eggs => '설정된 이스터 에그가 없습니다. 아래 버튼을 눌러 추가하세요';

  @override
  String get no_scene_change => '장면 전환 없음';

  @override
  String get add_easter_egg_button => '숨겨진 이스터 에그 추가';

  @override
  String get other_extra_info => '기타 보충 정보';

  @override
  String get visibility_label => '캐릭터 공개 범위';

  @override
  String get visibility_public => '공개';

  @override
  String get visibility_private => '비공개';

  @override
  String get section_voice_gen => '그의 전용 보이스 생성';

  @override
  String get voice_gen_desc =>
      '제시어를 입력하여 세상에 단 하나뿐인 전용 보이스를 만들어 보세요!\n(팁: 생성 후 마음에 들지 않으면 언제든 다시 제작할 수 있습니다!)';

  @override
  String get voice_generating_status => '보이스를 조합하는 중...';

  @override
  String get voice_select_prompt => '세 가지 보이스를 준비했습니다. 선택해 주세요:';

  @override
  String voice_sample_name(int index) {
    return '보이스 샘플 $index';
  }

  @override
  String get voice_sample_desc => '카드를 클릭하여 선택, 오른쪽을 클릭하여 미리듣기';

  @override
  String get voice_preparing => '보이스를 준비 중입니다...';

  @override
  String get voice_retry => '취소하고 다시 시도';

  @override
  String get voice_confirm_selection => '너로 정했다!';

  @override
  String get voice_bind_success_banner => '전용 보이스가 성공적으로 연동되었습니다!';

  @override
  String get voice_remake => '보이스 다시 만들기';

  @override
  String get voice_btn_generating => '생성 중입니다. 잠시만 기다려 주세요...';

  @override
  String get voice_btn_generate => '제시어를 입력하여 전용 보이스 생성';

  @override
  String get voice_advanced_tuning => '고급: 말하는 감정 미세 조정';

  @override
  String get voice_stability_low => '와일드/숨소리 ';

  @override
  String voice_stability_value(String value) {
    return '이성도: $value';
  }

  @override
  String get voice_stability_high => '안정/침착 ';

  @override
  String get voice_style_low => '냉담/억제 ';

  @override
  String voice_style_value(String value) {
    return '드라마틱 표현: $value';
  }

  @override
  String get voice_style_high => '과장/다정';

  @override
  String get voice_test_btn_testing => '감정 적용 중...';

  @override
  String get voice_test_btn => '현재 감정 미리듣기';

  @override
  String get section_social_circle => '그의 인맥';

  @override
  String get social_circle_desc =>
      '다른 캐릭터에 대한 그의 생각을 설정합니다. 플레이어가 대화 중에 상대를 언급하면 여기의 설정에 따라 반응합니다 (예: 질투, 분노).';

  @override
  String get social_no_drama => '아직 다른 남신들과의 갈등이 없습니다...';

  @override
  String social_target(String name) {
    return '대상: $name';
  }

  @override
  String social_attitude(String attitude) {
    return '생각: $attitude';
  }

  @override
  String social_edit_title(String name) {
    return '$name에 대한 생각 편집';
  }

  @override
  String get social_attitude_label => '그의 생각 / 태도';

  @override
  String get social_attitude_hint => '예: 상대가 시끄럽다고 생각하지만 사실 많이 의지함...';

  @override
  String get social_save_changes => '변경 사항 저장';

  @override
  String get social_add_title => '캐릭터 관계 추가';

  @override
  String get social_select_target => '대상 선택';

  @override
  String get social_thoughts_label => '이 사람에 대한 그의 생각...';

  @override
  String get social_thoughts_hint => '예: 저 피아니스트는 너무 시끄러워...';

  @override
  String get social_add_confirm => '추가 확인';

  @override
  String get gallery_load_failed => '이미지 로드 실패 \n네트워크를 확인해 주세요.';

  @override
  String gallery_affection_req(int level) {
    return '호감도 $level';
  }

  @override
  String get gallery_upload_limit => '이미지는 최대 10장까지 업로드 가능합니다';

  @override
  String get gallery_photo_setup => '사진 해제 조건 설정';

  @override
  String get gallery_photo_desc_label => '이 사진은 무엇인가요?';

  @override
  String get gallery_photo_desc_hint => '예: 잠옷 차림, 데이트 사진';

  @override
  String get gallery_photo_req_label => '해제에 필요한 호감도는 얼마인가요?';

  @override
  String get gallery_photo_req_hint => '숫자를 입력하세요 (0은 무료)';

  @override
  String get gallery_cancel_upload => '업로드 취소';

  @override
  String get gallery_confirm_add => '추가 확인';

  @override
  String get default_photo_desc => '전용 사진';

  @override
  String get draft_photo_desc => '초안 사진';

  @override
  String get loading_text => '로딩 중...';

  @override
  String get default_unnamed_character => '이름 없는 캐릭터';

  @override
  String elevenlabs_error(String code) {
    return 'ElevenLabs 오류: $code';
  }

  @override
  String get voice_sample_script =>
      '(큼큼) 안녕하세요. 이건 저만의 전용 목소리 테스트예요. 앞으로의 시간 동안 저는 여기서 당신과 함께할 거예요. 기쁠 때나 슬플 때나 언제든 저에게 들려주세요. 지금의 말하기 속도와 음색은 어떠신가요? 괜찮으시다면 이 목소리를 당신과 대화할 저의 전용 목소리로 정할게요. 우리의 앞날이 매일매일 기대돼요.';

  @override
  String get voice_test_script =>
      '매번 널 바라볼 때마다 내 마음속으로 무슨 생각을 하는지 정말 알기나 해? …… 정말 너란 사람은 못 말리겠다니까.';

  @override
  String get field_background => '캐릭터 배경';

  @override
  String get field_tone => '말투와 습관';

  @override
  String get field_initial_story => '초기 스토리';

  @override
  String get update_action => '업데이트';

  @override
  String get default_new_player => '신규 플레이어';

  @override
  String get translating_status => '번역 중...';

  @override
  String get translate_profile_btn => '프로필 내용 번역';

  @override
  String translate_failed(String error) {
    return '번역 실패: $error';
  }

  @override
  String get like_own_char_warning => '자신이 만든 캐릭터에는 \'좋아요\'를 누를 수 없어요!';

  @override
  String get like_success_msg => '좋아요를 보냈습니다! 제작자가 매우 기뻐할 거예요';

  @override
  String get unlike_success_msg => '좋아요를 취소했습니다';

  @override
  String get like_label => '좋아요';

  @override
  String get dislike_label => '싫어요';

  @override
  String get block_char => '이 캐릭터 차단';

  @override
  String get char_blocked_msg => '캐릭터를 차단했습니다.';

  @override
  String get dislike_dialog_title => '이 캐릭터가 마음에 안 드시나요?';

  @override
  String get dislike_dialog_subtitle => '이유를 비밀스럽게 알려주세요. 운영진에서 검토하겠습니다:';

  @override
  String get dislike_hint => '설정이 지루함, 이미지가 부적절함...';

  @override
  String get dislike_thanks => '피드백 감사합니다! 운영진에게 비밀 메시지가 전달되었습니다.';

  @override
  String get dislike_submit => '비밀리에 전송';

  @override
  String get report_title => '댓글 신고';

  @override
  String get report_subtitle => '신고 이유를 선택해 주세요:\n신고 후 신속하게 내용을 검토하겠습니다.';

  @override
  String get report_opt_1 => '음란물 또는 잔인한 폭력 내용';

  @override
  String get report_opt_2 => '캐릭터 비하, 모욕 또는 공격';

  @override
  String get report_opt_3 => '혐오 발언 또는 인신공격';

  @override
  String get report_opt_4 => '스팸 메시지 또는 광고 사기';

  @override
  String get report_opt_5 => '기타 부적절한 내용';

  @override
  String get report_confirm => '신고 확정';

  @override
  String get report_success => '신고 성공, 알림을 수신했습니다! 신속하게 검토하겠습니다';

  @override
  String get report_failed => '신고 실패, 네트워크 연결을 확인해 주세요.';

  @override
  String get lore_delete_title => '경고: 기억 삭제';

  @override
  String get lore_delete_content => '이 기억은 삭제하면 완전히 사라집니다. 정말로 지우시겠습니까?';

  @override
  String get lore_delete_cancel => '잘못 눌렀어요';

  @override
  String get lore_delete_confirm => '삭제 확정';

  @override
  String get lore_delete_success => '기억의 파편이 완전히 삭제되었습니다.';

  @override
  String get lore_add_title => '새 기억 쓰기';

  @override
  String get lore_edit_title => '기억의 파편 편집';

  @override
  String get lore_title_label => '기억 제목';

  @override
  String get lore_title_hint => '예: 처음 만난 어느 비 오는 날';

  @override
  String get lore_teaser_label => '요약 / 서문';

  @override
  String get lore_teaser_hint => '카드에 표시되는 짧은 설명...';

  @override
  String get lore_content_label => '전체 기억 내용';

  @override
  String get lore_content_hint => '상세한 이야기나 설정을 적어주세요...';

  @override
  String get lore_lock_label => ' 이 기억 봉인하기';

  @override
  String get lore_lock_desc => '체크하면 제작자 본인만 볼 수 있으며, 플레이어는 볼 수 없습니다';

  @override
  String get lore_empty_error => '제목과 내용은 비워둘 수 없어요!';

  @override
  String get lore_add_success => '새 기억이 성공적으로 봉인되었습니다!';

  @override
  String get lore_publish => '기억 게시';

  @override
  String get lore_save_edit => '수정사항 저장';

  @override
  String lore_write_first(Object pronoun) {
    return '$pronoun의 첫 번째 과거를 기록해 보세요!';
  }

  @override
  String lore_waiting(Object pronoun) {
    return '$pronoun와의 이야기를 기다리는 중...';
  }

  @override
  String get lore_sealed_msg => '이 기억은 봉인되어 현재 볼 수 없습니다.';

  @override
  String get lore_not_open_msg => '이 기억은 아직 공개되지 않았습니다...';

  @override
  String get lore_unnamed => '이름 없는 파편';

  @override
  String get lore_add_btn_limit => '새로운 기억의 파편 쓰기 (최대 10개)';

  @override
  String get lore_collapse => '편지 접기';

  @override
  String get echo_delete_title => '댓글 삭제';

  @override
  String get echo_delete_content =>
      '이 시공의 메아리를 삭제하시겠습니까?\n삭제 후에는 다시 복구할 수 없습니다!';

  @override
  String get echo_keep => '유지';

  @override
  String get echo_clear_success => '시공의 메아리가 삭제되었습니다';

  @override
  String get echo_energy_full_title => '우주 에너지가 한계에 도달함';

  @override
  String get echo_energy_full_content =>
      '시공 에너지가 한계(최대 3개)에 도달했습니다. 새로운 우주 기록을 남기려면 기존의 시공 기록을 삭제해 주세요!';

  @override
  String get echo_write_title => '시공의 메아리 남기기 ';

  @override
  String get echo_write_subtitle => '이곳에서의 경험이나 설레는 문구를 남겨보세요!';

  @override
  String get echo_hint => '「세상이 끝난대도, 너의 숨결을 지키는 게 내 우선순위야...」';

  @override
  String get echo_theme_label => '노트 테두리 선택:';

  @override
  String get theme_butterfly => '나비';

  @override
  String get theme_sprout => '새싹';

  @override
  String get theme_star => '별밤';

  @override
  String get theme_planet => '행성';

  @override
  String get echo_publish_btn => '시공 기록 게시';

  @override
  String get echo_wall_title => '시공의 메아리 벽';

  @override
  String get echo_leave_memory => '경험 남기기';

  @override
  String get echo_empty_msg => '아직 기록을 남긴 시공 여행자가 없습니다...\n당신이 첫 번째가 되어보시겠어요?';

  @override
  String get creator_label => '제작자';

  @override
  String get follow_btn => '팔로우';

  @override
  String get followed_btn => '팔로우 중';

  @override
  String get follow_own_warning => '제작자 본인은 팔로우할 수 없어요! ';

  @override
  String follow_success_msg(String playerName, String creatorName) {
    return '$playerName 님이 $creatorName 님을 팔로우했습니다!';
  }

  @override
  String get mailbox_follow_title => '새로운 수호자 획득';

  @override
  String mailbox_follow_body(String playerName) {
    return '$playerName 님이 방금 당신을 팔로우했습니다!';
  }

  @override
  String get tab_private_profile => '비밀 프로필';

  @override
  String get tab_memory_fragments => '기억의 파편';

  @override
  String get tab_time_echoes => '시공의 메아';

  @override
  String get chat_free_btn => '잡담(무료)';

  @override
  String get start_story_btn => '스토리 시작';

  @override
  String get default_chat_initial => '나한테 볼일 있어?';

  @override
  String get gallery_title => '전용 통화 배경';

  @override
  String gallery_current_affection(String value) {
    return '현재 호감도: $value';
  }

  @override
  String get gallery_empty => '앨범에 아직 사진이 없어요';

  @override
  String gallery_unlocked_msg(String desc) {
    return '배경을 「$desc」(으)로 설정했습니다!';
  }

  @override
  String gallery_lock_msg(String value) {
    return '호감도 $value를 달성하면 해제됩니다!';
  }

  @override
  String get gallery_reset_bg => '기본 통화 배경으로 복원되었습니다';

  @override
  String get background_story_title => '첫 만남 이야기';

  @override
  String get background_story_empty => '이 캐릭터는 매우 신비로우며 아직 첫 만남 이야기가 없습니다...';

  @override
  String followed_creator_msg(String creatorName) {
    return '$creatorName 님을 팔로우했습니다';
  }

  @override
  String get mailbox_title => '전용 우체통';

  @override
  String get mailbox_empty => '우체통이 비어 있습니다. 게시물을 올려서 그의 관심을 끌어보세요!';

  @override
  String get new_notification => '새 알림';

  @override
  String get default_he => '그';

  @override
  String affection_upgrade_title(String charName) {
    return '$charName 님의 당신에 대한 호감도가 상승했습니다!';
  }

  @override
  String get flower_reward => '꽃 5포인트 획득';

  @override
  String get affection_quote_lv5 =>
      '「생각지도 못했어... 네가 나에게 이렇게 중요한 사람이 될 줄은. 네가 없는 세상은 상상조차 할 수 없을 만큼 말이야.」';

  @override
  String get affection_quote_lv4 =>
      '「내 인생에서 가장 운이 좋았던 건, 아마 그날 뒤를 돌아봤을 때 네가 있었던 일일 거야.」';

  @override
  String get affection_quote_lv3 =>
      '「요즘... 멍하니 있는 시간이 많아졌어. 머릿속이 온통 너로 가득 차서 말이야.」';

  @override
  String get affection_quote_lv2 => '「네가 제안한 거니까, 시간을 좀 내보는 것도... 안 될 건 없지.」';

  @override
  String get affection_quote_lv1 =>
      '「요즘 너를 자주 보네. 뭐랄까... 이런 만남의 빈도가 나쁘지는 않은 것 같아.」';

  @override
  String get affection_quote_lv0 => '「너도 여기 있었구나. 이것도 일종의 묘한 인연일까?」';

  @override
  String get lore_edit_success => '기억의 파편이 성공적으로 업데이트되었습니다!';

  @override
  String get delete_failed_network => '삭제 실패, 네트워크 또는 권한을 확인해 주세요.';

  @override
  String get ai_chat_language => '한국어';

  @override
  String get ai_chat_language_code => 'ko-KR';

  @override
  String get chat_home_title => '메시지';

  @override
  String get call_memory_tooltip => '통화 추억';

  @override
  String get login_to_view_chat => '로그인하여 채팅 기록을 확인하세요';

  @override
  String load_chat_failed(String error) {
    return '채팅 목록 로드 실패: $error';
  }

  @override
  String get chat_list_empty => '채팅방이 비어 있습니다...';

  @override
  String get go_to_encounter => '\'해후\'에서 대화할 사람을 찾아보세요!';

  @override
  String confirm_delete_chat(String charName) {
    return '$charName 님과의 대화를 삭제하시겠습니까?';
  }

  @override
  String affection_score_short(String score) {
    return '호감도 $score';
  }

  @override
  String get character_not_found => '캐릭터 정보를 불러올 수 없습니다. 삭제되었을 가능성이 있습니다.';

  @override
  String get preparing_chat_room => '전용 채팅방을 준비하고 있습니다...';

  @override
  String get rename_chat_title => '이 기억의 이름 짓기';

  @override
  String get rename_chat_hint => '예: (정율)을 (이혼 카운트다운)으로 변경';

  @override
  String get save_tag_btn => '태그 저장';

  @override
  String get room_name_updated => '방 이름이 업데이트되었습니다!';

  @override
  String update_failed(String error) {
    return '업데이트 실패: $error';
  }

  @override
  String get chat_mode_daily => '일상';

  @override
  String get chat_mode_story => '스토리';

  @override
  String get chat_mode_immersive => '몰입';

  @override
  String get chat_mode_gemini => '잡담';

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
      '캐릭터 정보를 찾을 수 없습니다. 돌아가서 다시 시도하거나 네트워크를 확인해 주세요.';

  @override
  String get chat_jump_success => '해당 기억으로 이동했습니다';

  @override
  String get chat_create_room_failed => '연결이 불안정하여 채팅방 생성에 실패했습니다. 다시 시도해 주세요.';

  @override
  String get chat_secret_file_title => '기밀 파일';

  @override
  String get chat_secret_file_desc =>
      '이 캐릭터의 영혼 파일은 보관되었거나 개인 권한으로 전환되어 상세 정보를 일시적으로 확인할 수 없습니다.';

  @override
  String get chat_understood => '확인';

  @override
  String chat_egg_unlocked(String title) {
    return '새로운 기억 획득: $title';
  }

  @override
  String get chat_egg_saved => '전용 가방에 자동 수록되었습니다';

  @override
  String get chat_points_not_enough_title => '꽃 부족';

  @override
  String get chat_points_not_enough_desc => '꽃이 부족합니다! 상점에서 충전해 주세요.';

  @override
  String chat_call_confirm_title(String name) {
    return '$name 님에게 전화를 걸까요?';
  }

  @override
  String get chat_call_rule_1 => '통화 시마다 꽃 20송이가 차감됩니다';

  @override
  String get chat_call_rule_2 => '통화 시간은 1분이며, 말하기 어려운 상황이라면 텍스트로 전달 가능합니다';

  @override
  String get chat_call_rule_3 => '그의 목소리를 더 선명하게 듣기 위해 이어폰 착용을 권장합니다';

  @override
  String get chat_call_btn_cancel => '다음에';

  @override
  String get chat_call_pref_title => '통화 환경 설정';

  @override
  String get chat_call_lang_select => '통화 언어 선택';

  @override
  String get chat_call_save_memory => '이번 통화 기억 저장';

  @override
  String get chat_call_save_memory_desc => '통화 종료 후 다시 듣기가 가능합니다';

  @override
  String get chat_call_btn_start => '통화 시작';

  @override
  String chat_points_shortage(String points) {
    return '꽃 포인트가 부족해요! 현재 $points송이 보유 중';
  }

  @override
  String get chat_room_not_ready => '채팅방이 준비되지 않았습니다. 다시 입장해 주세요.';

  @override
  String get chat_stop_generating_msg => '답변이 중단되었습니다. 포인트는 차감되지 않았습니다';

  @override
  String get chat_heartbeat_up => '그의 심장이 빨라집니다...';

  @override
  String get chat_heartbeat_down => '그의 눈빛이 차가워집니다...';

  @override
  String get chat_msg_copy => '내용 복사';

  @override
  String get chat_msg_copied => '클립보드에 복사되었습니다!';

  @override
  String get chat_msg_report => '이 대화 신고';

  @override
  String get chat_msg_suggest => '제안하기';

  @override
  String get chat_report_title => '이 대화 신고하기';

  @override
  String get chat_report_lang => '외국어 노출';

  @override
  String get chat_report_inapp => '부적절한 답변';

  @override
  String get chat_report_context => '문맥이 이어지지 않음';

  @override
  String get chat_report_other => '기타 사유';

  @override
  String get chat_report_hint => '겪으신 문제를 설명해 주세요...';

  @override
  String get chat_report_submit => '보내기';

  @override
  String get chat_report_success => '신고가 접수되었습니다. 신속히 조정하겠습니다';

  @override
  String get chat_suggest_title => '의견 보내기';

  @override
  String get chat_suggest_hint => '소중한 의견을 남겨주세요...';

  @override
  String get chat_suggest_success => '제안 감사합니다. 신속히 처리하겠습니다';

  @override
  String get chat_del_warn => '메시지는 삭제 후 복구할 수 없습니다.';

  @override
  String get chat_reset_title => '기억 리셋';

  @override
  String get chat_reset_desc =>
      '리셋 단계를 선택해 주세요:\n\n1. 【대화만】: 대화 기록만 삭제하고 호감도는 유지합니다.\n2. 【완전 리셋】: 모든 것이 초기화되어 처음 만난 것처럼 돌아갑니다.';

  @override
  String get chat_reset_only_chat => '대화 기록만';

  @override
  String get chat_reset_full => '완전 리셋';

  @override
  String get chat_reset_full_msg => '모든 것이 처음으로 돌아갔습니다. 그는 이제 당신을 기억하지 못합니다...';

  @override
  String get chat_reset_chat_msg => '대화 기록이 비워졌지만, 당신을 향한 그의 애정은 그대로입니다.';

  @override
  String get chat_edit_ai_hint => '그의 답변 편집...';

  @override
  String get chat_edit_user_hint => '새로운 내용을 입력하세요...';

  @override
  String chat_no_voice_msg(String name) {
    return '현재 $name 님의 목소리가 아직 준비되지 않았습니다...';
  }

  @override
  String get chat_poke_btn => '찌르기';

  @override
  String get chat_poke_success => '제작자를 콕콕 찔러두었습니다! 그의 목소리가 업데이트되길 기대해 주세요~';

  @override
  String chat_gift_points_needed(String cost) {
    return '꽃 포인트가 부족해요! $cost송이가 필요합니다';
  }

  @override
  String get chat_levelup_soulmate => '운명의 상대';

  @override
  String get chat_levelup_normal => '관계 진전!';

  @override
  String get chat_levelup_btn_soulmate => '영혼에 새기기';

  @override
  String get chat_levelup_btn_normal => '두근거리며 수락';

  @override
  String get chat_loc_title => '가상 위치 전송';

  @override
  String get chat_loc_custom_btn => '사용자 지정 위치 전송';

  @override
  String get chat_loc_hint => '기타 장소 입력... (예: 네 마음속)';

  @override
  String get chat_loc_1 => '네 집 앞이야';

  @override
  String get chat_loc_2 => '학교에 있어';

  @override
  String get chat_loc_3 => '방금 지나친 카페야';

  @override
  String get chat_loc_4 => '편의점에 있어';

  @override
  String get chat_interact_title => '그에게 무엇을 하고 싶나요?';

  @override
  String get chat_interact_action => '찌르기와 작은 스킨십';

  @override
  String get chat_interact_gift => '작은 선물 보내기 (꽃 소모 )';

  @override
  String get chat_action_poke => '볼 콕 찌르기';

  @override
  String get chat_action_hug => '안아달라고 하기';

  @override
  String get chat_action_hand => '몰래 손잡기';

  @override
  String get chat_dice_btn => '주사위 굴리기';

  @override
  String get chat_loading_failed => '기억 로드 실패. 다시 시도해 주세요.';

  @override
  String get chat_test_mode_msg =>
      '테스트 모드 활성화 중. 자유롭게 대화해 보세요! (대화는 저장되지 않습니다)';

  @override
  String get chat_empty_msg => '그와 함께 설레는 여정을 시작해 보세요!';

  @override
  String get chat_ai_typing => '상대방이 답변 중입니다...';

  @override
  String get chat_input_hint_default => '그에게 하고 싶은 말...';

  @override
  String get chat_typing_indicator => '입력 중...';

  @override
  String get chat_menu_search => '대화 검색';

  @override
  String get chat_menu_gallery => '전용 추억과 배경';

  @override
  String get chat_menu_aboutme => '나와 관련된 정보';

  @override
  String get chat_menu_memo => '그를 위한 메모';

  @override
  String get chat_menu_period => '생리 주기 추적';

  @override
  String get chat_menu_reset => '기억 리셋';

  @override
  String get chat_search_hint => '어떤 달콤한 대화를 다시 보고 싶나요?';

  @override
  String get chat_search_empty => '해당 기억을 찾을 수 없어요';

  @override
  String get chat_search_you => '당신의 말';

  @override
  String get chat_search_him => '그의 말';

  @override
  String get chat_tool_backpack => '가방';

  @override
  String get chat_tool_story => '스토리 요약';

  @override
  String get chat_tool_photo => '사진';

  @override
  String get chat_tool_record => '녹음';

  @override
  String get chat_tool_profile => '습광 프로필';

  @override
  String get chat_tool_interact => '상호작용';

  @override
  String get chat_record_recording => '녹음 중...';

  @override
  String get chat_record_start => '마이크를 눌러 녹음 시작';

  @override
  String get chat_record_done => '녹음 완료';

  @override
  String get chat_mode_daily_desc => '친구처럼 즐겁고 가벼운 일상 대화!';

  @override
  String get chat_mode_story_desc => '소설처럼 진행되는 스토리.';

  @override
  String get chat_mode_immersive_desc => '극대화된 감각 체험, 자유롭고 깊은 상호작용.';

  @override
  String get chat_switch_mode_title => '채팅 모드 전환';

  @override
  String get chat_voice_call => '음성 통화';

  @override
  String chat_sys_gift(String playerName, String giftName) {
    return '【시스템 이벤트】$playerName 님이 【$giftName】을(를) 선물했습니다.';
  }

  @override
  String get rel_title_soulmate => '영혼의 동반자/깊은 사랑';

  @override
  String get rel_title_lover => '열애기/전용 남자친구';

  @override
  String get rel_title_ambiguous => '썸/서로 탐색 중';

  @override
  String get rel_title_friend => '일반 친구/호감의 싹';

  @override
  String get rel_title_acquaintance => '안면 있는 사이/약간 낯익음';

  @override
  String get rel_title_stranger => '낯선 사람/초면';

  @override
  String get rel_title_tense => '긴장 관계/짜증남';

  @override
  String get rel_title_avoiding => '남남인 사이/의도적 회피';

  @override
  String get rel_title_hostile => '극도로 혐오함/싸늘한 적의';

  @override
  String get rel_title_nemesis => '불구대천/영원히 만나지 않음';

  @override
  String get rel_msg_soulmate =>
      '「생각지도 못했어... 네가 나에게 이렇게 중요한 사람이 될 줄은. 네가 없는 세상은 상상조차 할 수 없을 만큼 말이야.」';

  @override
  String get rel_msg_lover =>
      '「내 인생에서 가장 운이 좋았던 건, 아마 그날 뒤를 돌아봤을 때 네가 있었던 일일 거야.」';

  @override
  String get rel_msg_ambiguous =>
      '「요즘... 멍하니 있는 시간이 많아졌어. 머릿속이 온통 너로 가득 차서 말이야.」';

  @override
  String get rel_msg_friend => '「네가 제안한 거니까, 시간을 좀 내보는 것도... 안 될 건 없지.」';

  @override
  String get rel_msg_acquaintance =>
      '「요즘 너를 자주 보네. 뭐랄까... 이런 만남의 빈도가 나쁘지는 않은 것 같아.」';

  @override
  String get rel_msg_stranger => '「너도 여기 있었구나. 이것도 일종의 묘한 인연일까?」';

  @override
  String chat_edit_char_count(String count) {
    return '$count 자';
  }

  @override
  String get chat_mysterious_player => '신비로운 플레이어';

  @override
  String chat_poke_message(String playerName, String characterName) {
    return '플레이어 $playerName 님이 $characterName 님의 목소리를 기다리고 있습니다. 어서 생성해 보세요!';
  }

  @override
  String get gift_heart => '하트';

  @override
  String get gift_flower => '꽃';

  @override
  String get gift_sun => '태양';

  @override
  String get gift_confetti => '꽃가루';

  @override
  String get gift_coffee => '커피';

  @override
  String get gift_cake => '케이크';

  @override
  String get chat_action_poke_prompt => '(플레이어가 갑자기 손을 뻗어 당신의 뺨을 장난스럽게 찌릅니다)';

  @override
  String get chat_action_hug_prompt => '(플레이어가 서운한 듯 두 팔을 벌려 따뜻한 포옹을 원합니다)';

  @override
  String get chat_action_hand_prompt => '(플레이어가 테이블 아래에서 몰래 당신의 손을 잡습니다)';

  @override
  String get chat_menu_send_location => '가상 위치 전송';

  @override
  String get weekday_mon => '(월)';

  @override
  String get weekday_tue => '(화)';

  @override
  String get weekday_wed => '(수)';

  @override
  String get weekday_thu => '(목)';

  @override
  String get weekday_fri => '(금)';

  @override
  String get weekday_sat => '(토)';

  @override
  String get weekday_sun => '(일)';

  @override
  String chat_egg_unlocked_dynamic(String memoryName) {
    return '새로운 기억 획득: $memoryName';
  }

  @override
  String get chat_egg_saved_his_backpack => '그의 전용 가방에 자동 수록되었습니다';

  @override
  String get chat_profile_updated_msg =>
      '습광 프로필이 업데이트되었습니다! 그는 당신의 최신 설정을 기억할 거예요';

  @override
  String get comment_loading_author => '불러오는 중...';

  @override
  String comment_post_failed(String error) {
    return '댓글 작성 실패, 네트워크 연결을 확인하세요: $error';
  }

  @override
  String get comment_delete_confirm_desc => '이 댓글을 영구적으로 삭제하시겠습니까?';

  @override
  String get comment_delete_failed => '삭제 실패, 네트워크 연결을 확인하세요';

  @override
  String get comment_identity_title => '댓글 작성자 선택';

  @override
  String get comment_identity_myself => '나 본인';

  @override
  String get comment_report_title => '신고 확인';

  @override
  String get comment_report_rules_title => '댓글 신고 규정';

  @override
  String get comment_report_rules_desc =>
      '첫 번째 위반: 시스템 경고 및 위반 1회 기록.\n2⃣ 두 번째 위반: 1일간 댓글 작성 금지.\n3⃣ 반복 위반: 14일간 신고 기능 제한 및 댓글 노출 우선순위 하락.\n\n심각한 악성 위반자:\n캐릭터와의 상호작용 1일간 금지 및 ID 3일간 게시판 공지 (해당 기간 ID 변경 불가).\n\n신고 접수 후, 최종 심사 결과는 [게임 내 메일]을 통해 개별 발송됩니다.\n서로를 존중하며 이성적으로 신고해 주세요.';

  @override
  String get comment_report_understood => '확인했습니다';

  @override
  String get comment_report_confirm_desc =>
      '이 댓글을 신고하시겠습니까?\n악의적인 신고는 처벌받을 수 있습니다.';

  @override
  String get comment_report_submit_btn => '신고 확정';

  @override
  String get comment_report_success => '신고해 주셔서 감사합니다. 신속히 확인하겠습니다!';

  @override
  String get comment_report_failed => '신고 전송 실패, 나중에 다시 시도해 주세요.';

  @override
  String get comment_option_delete => '댓글 삭제';

  @override
  String get comment_option_report => '댓글 신고';

  @override
  String comment_time_days_ago(String days) {
    return '$days일 전';
  }

  @override
  String comment_time_hours_ago(String hours) {
    return '$hours시간 전';
  }

  @override
  String comment_time_mins_ago(String mins) {
    return '$mins분 전';
  }

  @override
  String get comment_time_just_now => '방금 전';

  @override
  String get comment_sheet_title => '댓글';

  @override
  String get comment_empty_state => '댓글이 없습니다. 첫 번째 댓글을 남겨보세요!';

  @override
  String get comment_reply_btn => '답글';

  @override
  String comment_replying_to(String name) {
    return '@$name 님에게 답글 작성 중';
  }

  @override
  String comment_input_hint(String name) {
    return '$name 님으로 댓글 작성...';
  }

  @override
  String char_story_expect(String pronoun) {
    return '$pronoun와의 이야기가 기대됩니다...';
  }

  @override
  String get common_update_failed => '업데이트 실패, 네트워크를 확인해 주세요';

  @override
  String get char_edit_fragment => '조각 편집';

  @override
  String char_dislikes(String dislikes) {
    return '싫어함: $dislikes';
  }

  @override
  String char_likes(String likes) {
    return '좋아함: $likes';
  }

  @override
  String char_age_occupation(String age, String job) {
    return '$age세 | $job';
  }

  @override
  String get common_got_it => '알겠습니다';

  @override
  String get common_add_failed => '추가 실패, 네트워크를 확인해 주세요';

  @override
  String common_delete_failed_with_err(String error) {
    return '삭제 실패, 네트워크 상태를 확인해 주세요: $error';
  }

  @override
  String get char_exclusive_guardian => '전속 수호자';

  @override
  String mailbox_like_body(String playerName, String charName) {
    return '$playerName 님이 $charName 님을 좋아합니다!';
  }

  @override
  String chat_translation_prefix(String content) {
    return '[번역] $content (번역된 감성적인 내용입니다)';
  }

  @override
  String get player_default_nickname => '여행자';

  @override
  String get moment_create_title => '새 게시물 작성';

  @override
  String get moment_create_post_btn => '게시';

  @override
  String get moment_create_hint => '새로운 소식을 공유해 보세요...';

  @override
  String get moment_create_error_empty => '텍스트나 이미지 중 하나는 최소한 필요합니다!';

  @override
  String get moment_create_error_failed => '게시 실패, 나중에 다시 시도해 주세요';

  @override
  String get moment_create_visibility_public => '전체 공개 (모두 볼 수 있음)';

  @override
  String get moment_create_visibility_private => '비공개 (친구만 볼 수 있음)';

  @override
  String chat_player_sent_location(String location) {
    return '(플레이어가 위치를 전송했습니다: $location)';
  }

  @override
  String get chat_you => '당신';

  @override
  String get chat_opponent => '상대';

  @override
  String chat_dice_duel_result(String name) {
    return '[시스템 이벤트] $name 님과 주사위 대결! 결과가 나왔습니다...';
  }

  @override
  String get chat_loading_status => '불러오는 중...';

  @override
  String chat_error_load_msg(String error) {
    return '메시지 불러오기 실패: $error';
  }

  @override
  String get chat_voice_msg_label => '음성 메시지';

  @override
  String chat_special_story_trigger(String title) {
    return '[특수 스토리 오픈: $title]';
  }

  @override
  String common_edit_failed(String error) {
    return '편집 실패: $error';
  }

  @override
  String common_reset_failed(String error) {
    return '리셋 실패: $error';
  }

  @override
  String get chat_default_greeting => '안녕하세요...';

  @override
  String get chat_memory_cleared => '기억이 완전히 삭제되었습니다';

  @override
  String get chat_history_reset => '대화가 초기화되었습니다';

  @override
  String chat_profile_full(String name, String identity, String birthday,
      String height, String appearance, String job, String intro) {
    return '[ 전속 습광 프로필 - $name ]\n━━━━━━━━━━━━━━━━━━\n이름: $identity\n생일: $birthday\n키: $height\n외모: $appearance\n직업: $job\n\n[ 그녀의 영혼의 조각에 대하여 ]\n$intro\n━━━━━━━━━━━━━━━━━━';
  }

  @override
  String chat_profile_locked(String nickname, String birthday) {
    return '[ 전속 습광 프로필 ]\n━━━━━━━━━━━━━━━━━━\n닉네임: $nickname\n생일: $birthday\n\n다른 캐릭터 데이터는 아직 잠금 해제되지 않았습니다...\n(프로필을 완성하여 평행 우주의 그가 당신을 더 잘 알게 해 주세요! )\n━━━━━━━━━━━━━━━━━━';
  }

  @override
  String get profile_unnamed_file => '이름 없는 파일';

  @override
  String get chat_default_player_name => '플레이어';

  @override
  String get error_system_confusion => '시스템에 작은 오류가 발생했습니다. 다시 시도해 주세요.';

  @override
  String get error_msg_send_failed => '메시지 전송 실패, 다시 시도해 주세요.';

  @override
  String get error_system_busy => '시스템이 혼잡합니다. 나중에 다시 시도해 주세요.';

  @override
  String get error_network_unavailable => '현재 연결할 수 없습니다. 다시 시도해 주세요.';

  @override
  String chat_call_ended(String name, String time) {
    return '통화 종료, $name 님과 $time 동안 통화했습니다';
  }

  @override
  String chat_exclusive_story(String title) {
    return '전속 스토리: $title';
  }

  @override
  String chat_teaser_exclusive(String name) {
    return '이것은 당신과 $name 님만의 숨겨진 기억입니다...';
  }

  @override
  String chat_teaser_keyword(String keyword) {
    return '\"$keyword\"에 대한 전속 기억이 조용히 잠금 해제되었습니다...';
  }

  @override
  String chat_hidden_event_trigger(String title, String scene) {
    return '[숨겨진 이벤트 발생: $title]\n$scene';
  }

  @override
  String get chat_first_line_fallback =>
      '......(그는 당신이 먼저 말하기를 기다리는 듯 조용히 당신을 바라봅니다)';

  @override
  String get chat_new_room_created => '새 채팅방이 생성되었습니다';

  @override
  String portfolio_title(String nickname) {
    return '$nickname의 포트폴리오';
  }

  @override
  String get enter_secret_studio => '나의 비밀 스튜디오 입장하기';

  @override
  String get no_public_character_mine =>
      '아직 공개 캐릭터를 게시하지 않았어요!\n스튜디오로 가서 창작해 보세요';

  @override
  String get no_public_character_other => '이 크리에이터는 아직 캐릭터를 게시하지 않았습니다...';

  @override
  String get delete_draft_title => '초안 삭제';

  @override
  String get confirm_delete_draft_msg =>
      '이 미완성 캐릭터를 삭제하시겠습니까?\n(삭제 후에는 복구할 수 없습니다)';

  @override
  String get draft_cleared_success => '초안이 정리되었습니다';

  @override
  String get login_required_for_studio => '스튜디오에 입장하려면 먼저 로그인해 주세요!';

  @override
  String get my_secret_studio_title => '나의 비밀 스튜디오';

  @override
  String get create_new_character_btn => '새 캐릭터 생성';

  @override
  String get unnamed_draft => '이름 없는 초안';

  @override
  String get click_to_edit_story => '클릭하여 그의 스토리 편집을 계속하세요...';

  @override
  String get label_draft => '초안';

  @override
  String get studio_empty_title => '스튜디오가 현재 비어 있습니다';

  @override
  String get studio_empty_subtitle => '오른쪽 아래를 클릭하여 첫 캐릭터를 만들어 보세요!';

  @override
  String get common_no_changes => '변경 사항 없음';

  @override
  String get moment_updated_success => '게시물이 업데이트되었습니다!';

  @override
  String common_save_failed(String error) {
    return '저장 실패: $error';
  }

  @override
  String get moment_edit_title => '게시물 수정';

  @override
  String get action_change_image => '이미지 변경';

  @override
  String get action_remove_image => '이미지 삭제';

  @override
  String get moment_delete_confirm_title => '이 포스트를 삭제하시겠습니까?';

  @override
  String get moment_delete_confirm_content => '삭제하면 이 모먼트의 추억이 사라져요!';

  @override
  String get action_confirm_delete => '삭제 확인';

  @override
  String get friend_unknown => '어떤 친구';

  @override
  String moment_like_yours(String nickname) {
    return '$nickname님이 당신의 포스트를 좋아합니다!';
  }

  @override
  String moment_like_others(String nickname, String authorName) {
    return '$nickname님이 $authorName님이 매력적이라며 좋아요를 눌렀어요!';
  }

  @override
  String get moment_like_success => '당신의 설렘이 전달되었습니다!';

  @override
  String get moment_notification_new_like => '새로운 좋아요!';

  @override
  String moment_mention_mail_body(String nickname, String name) {
    return '$nickname님이 포스트에서 @$name님을 언급했습니다!';
  }

  @override
  String get moment_detail_title => '포스트 상세';

  @override
  String get moment_not_found => '이 포스트를 찾을 수 없습니다...';

  @override
  String get moment_comment_title => '모먼트 댓글';

  @override
  String get moment_comment_empty => '아직 댓글이 없습니다. 첫 번째로 댓글을 남겨보세요!';

  @override
  String moment_replying_to(String name) {
    return '@$name님에게 답장 중';
  }

  @override
  String moment_reply_hint(String name) {
    return '@$name님에게 답장...';
  }

  @override
  String get moment_leave_comment_hint => '의견을 남겨주세요...';

  @override
  String get moment_delete_permanent_confirm =>
      '이 포스트는 영구적으로 삭제됩니다. 정말 삭제하시겠습니까?';

  @override
  String get moment_action_delete => '포스트 삭제';

  @override
  String get moment_action_report => '이 포스트 신고';

  @override
  String get moment_action_share => '이 포스트 공유';

  @override
  String get moment_forward_hint => '이 포스트를 캐릭터에게 전달...';

  @override
  String moment_reply_private(String name) {
    return '$name님에게 비공개 답장';
  }

  @override
  String moment_go_to_chat_msg(String name) {
    return '이 포스트를 들고 $name님과 채팅하러 가요!';
  }

  @override
  String get moment_share_to_apps => '다른 앱으로 공유';

  @override
  String moment_likes_label(String count) {
    return '나뭇잎 $count개';
  }

  @override
  String moment_external_share_content(
      String appName, String author, String content, String appLink) {
    return '【$appName】$author님의 포스트를 확인해 보세요: $content\n\n지금 다운로드하고 당신만의 전속 시간을 시작하세요: $appLink';
  }

  @override
  String get moment_forward_title => '대화 중인 캐릭터에게 전달';

  @override
  String get moment_forward_empty_state =>
      '현재 대화 중인 캐릭터가 없습니다!\n로비에서 마음에 드는 그를 찾아보세요';

  @override
  String moment_forward_template(String author, String content) {
    return '【포스트를 전달했습니다】\n작성자: $author\n내용: $content';
  }

  @override
  String moment_forward_success(String name) {
    return '$name에게 몰래 공유했습니다!';
  }

  @override
  String get action_send => '보내기';

  @override
  String get memo_delete_confirm => '이 메모를 삭제하시겠습니까? 삭제 후에는 복구할 수 없습니다.';

  @override
  String get memo_add_title => '메모 추가';

  @override
  String get memo_edit_title => '메모 편집';

  @override
  String memo_hint_text(String name) {
    return '$name에 대해 무엇을 적어둘까요?';
  }

  @override
  String get memo_label_reminder_date => '알림 날짜:';

  @override
  String get memo_action_save => '메모 저장';

  @override
  String get memo_error_empty_content => '내용을 입력해 주세요!';

  @override
  String memo_list_title(String name) {
    return '$name님과의 메모';
  }

  @override
  String get memo_empty_state => '아직 메모가 없습니다!\n오른쪽 상단을 눌러 새로 추가해 보세요!';

  @override
  String memo_reminder_date_display(String date) {
    return '알림일: $date';
  }

  @override
  String get daily_gift_title => '시광 데일리 선물';

  @override
  String daily_login_welcome(String appName, String amount) {
    return '《$appName》에 돌아오신 것을 환영합니다!\n오늘 출석하고 $amount 꽃말 포인트를 받으세요.';
  }

  @override
  String get title_daily_check_in => '일일 출석';

  @override
  String success_claim_reward(String amount) {
    return '$amount 꽃말 포인트를 성공적으로 받았습니다!';
  }

  @override
  String get error_claim_failed => '수령 실패, 네트워크 확인 후 다시 시도해 주세요.';

  @override
  String get action_claim_now => '지금 받기';

  @override
  String get common_or => '또는';

  @override
  String get title_language_settings => '언어 설정';

  @override
  String get app_name => '연련습광';

  @override
  String get login_slogan => '당신만의 전속 시간을 시작하세요';

  @override
  String get login_with_google => 'Google로 로그인';

  @override
  String get login_with_apple => 'Apple로 로그인';

  @override
  String get login_with_facebook => 'Facebook으로 로그인';

  @override
  String get login_with_email => '연련 계정으로 로그인 (이메일)';

  @override
  String get title_contact_us_heading => '저희는 여러분의 제안을 매우 소중하게 생각합니다!';

  @override
  String get desc_contact_us_body => '게임 개선에 도움이 되도록 여기에 의견을 남겨주세요.';

  @override
  String get error_feedback_empty => '제안 내용은 비워둘 수 없습니다!';

  @override
  String get email_subject_feedback => '연련습광 - 플레이어 피드백';

  @override
  String get msg_email_app_not_found_copied =>
      '메일 앱을 자동으로 열 수 없습니다. 공식 이메일 주소가 복사되었습니다!';

  @override
  String get title_contact_us => '문의하기';

  @override
  String get desc_contact_us =>
      '저희는 여러분의 제안을 매우 소중하게 생각합니다!\n게임 개선에 도움이 되도록 여기에 의견을 남겨주세요.';

  @override
  String get hint_enter_feedback => '여기에 제안을 입력해 주세요...';

  @override
  String get action_send_via_email => '이메일로 보내기';

  @override
  String get error_email_password_empty => '이메일과 비밀번호는 비워둘 수 없습니다!';

  @override
  String get auth_error_default => '오류가 발생했습니다. 나중에 다시 시도해 주세요.';

  @override
  String get auth_error_user_not_found => '이 이메일을 찾을 수 없습니다. 먼저 가입해 주세요!';

  @override
  String get auth_error_wrong_password => '비밀번호가 틀렸습니다. 다시 시도해 주세요!';

  @override
  String get auth_error_email_in_use => '이미 등록된 이메일입니다! 바로 로그인해 주세요.';

  @override
  String get auth_error_weak_password => '비밀번호가 너무 약합니다. 최소 6자 이상 입력해 주세요!';

  @override
  String get auth_error_invalid_email => '이메일 형식이 올바르지 않습니다!';

  @override
  String get title_welcome_back => '환영합니다';

  @override
  String get title_register_account => '전용 계정 등록';

  @override
  String get label_email => '이메일';

  @override
  String get label_password => '비밀번호';

  @override
  String get action_login => '로그인';

  @override
  String get action_register => '가입하기';

  @override
  String get prompt_no_account => '아직 계정이 없으신가요? 여기를 눌러 가입하세요';

  @override
  String get prompt_has_account => '이미 계정이 있으신가요? 여기를 눌러 로그인하세요';

  @override
  String get error_nickname_empty => '닉네임은 비워둘 수 없습니다!';

  @override
  String get profile_saved_success => '프로필 저장 완료!';

  @override
  String get error_id_empty => 'ID는 비워둘 수 없습니다!';

  @override
  String get error_id_too_long => 'ID 길이는 10자를 초과할 수 없습니다!';

  @override
  String get error_id_already_used => '이미 사용 중인 ID입니다. 다른 ID를 선택해 주세요!';

  @override
  String profile_save_failed(String error) {
    return '저장 실패: $error';
  }

  @override
  String get draft_saved_success_msg =>
      '알겠습니다! 임시 보관함에 저장해 두었으니 언제든 다시 와서 편집할 수 있어요!';

  @override
  String get dialog_reminder_title => '알림';

  @override
  String get warning_id_not_edited => '전용 ID가 아직 편집되지 않았습니다. 지금 저장하시겠습니까?';

  @override
  String get action_continue_editing => '계속 편집';

  @override
  String get action_edit_later => '나중에 편집하기';

  @override
  String get action_edit_later_short => '나중에 편집';

  @override
  String get action_cancel_changes => '변경 취소';

  @override
  String get error_birthdate_locked => '생년월일이 설정되어 변경할 수 없습니다!';

  @override
  String get action_select_avatar => '아바타 선택';

  @override
  String get action_choose_from_gallery => '갤러리에서 선택';

  @override
  String get title_adjust_avatar => '아바타 조정';

  @override
  String get avatar_updated_success => '아바타가 변경되었습니다';

  @override
  String get title_create_profile => '프로필 만들기';

  @override
  String get title_edit_profile => '프로필 편집';

  @override
  String get label_your_nickname => '당신의 닉네임';

  @override
  String get label_player_exclusive_id => '플레이어 전용 ID';

  @override
  String get msg_id_locked => 'ID가 잠겨 있어 다시 변경할 수 없습니다.';

  @override
  String get msg_id_change_chance => 'ID를 무료로 변경할 수 있는 기회가 한 번 있습니다.';

  @override
  String get action_select_birthdate => '생년월일을 선택해 주세요';

  @override
  String label_birthdate(String date) {
    return '생년월일: $date';
  }

  @override
  String get msg_birthdate_immutable => '생일은 한 번 설정하면 변경할 수 없습니다';

  @override
  String get action_start_journey => '여정 시작하기';

  @override
  String get action_add_image => '이미지 추가';

  @override
  String moment_like_self(String nickname) {
    return '$nickname님이 당신의 포스트를 좋아합니다!';
  }

  @override
  String moment_like_other(String nickname, String authorName) {
    return '$nickname님이 $authorName님이 매력적이라며 좋아요를 눌렀어요!';
  }

  @override
  String get task_social_tour_complete => '소셜 투어 미션 달성! 꽃을 잊지 말고 받으세요!';

  @override
  String get wall_title_shiguang => '시광의 벽';

  @override
  String get wall_tab_explore => '탐색';

  @override
  String get wall_tab_exclusive => '전용';

  @override
  String get more_options => '추가 옵션';

  @override
  String get delete_warning => '삭제하면 포스트를 복구할 수 없습니다';

  @override
  String get delete_success => '삭제 성공';

  @override
  String get notification_new_comment => '새로운 댓글!';

  @override
  String notification_like_from_sender(String senderName) {
    return '$senderName님이 당신의 포스트를 좋아합니다!';
  }

  @override
  String get empty_public_moments_prompt =>
      '현재 비어 있습니다.\n첫 번째 공개 포스트를 게시해 보세요!';

  @override
  String get empty_private_moments_prompt =>
      '모먼트에 아직 기록이 없네요.\n그와 함께 추억을 만들어 보세요!';

  @override
  String get profile_archived_or_deleted_message =>
      '이 영혼의 기록은 창작자에 의해 보관되었거나, 비공개로 설정되었거나, 혹은 시간의 흐름 속에 사라졌습니다...\n\n어쩌면 다른 평행 우주에서 다시 만날 기회가 있을지도 모릅니다.';

  @override
  String get leave_silently => '조용히 나가기';

  @override
  String get character_post_schedule => '캐릭터 포스트 일정';

  @override
  String get creator_self => '창작자 본인';

  @override
  String get post_identity_prompt => '오늘은 누구의 신분으로 포스트를 올릴까요?';

  @override
  String get identity_creator => '창작자 신분';

  @override
  String get identity_character => '캐릭터 신분';

  @override
  String get decide_post_time_prompt => '포스트 게시 시간을 결정해 주세요!';

  @override
  String get auto_post_schedule_hint =>
      '활성화하면 지정된 시간에 일상 포스트가 자동으로 게시됩니다\n( 팁: 정각이 아닌 시간으로 설정하면 더 사람처럼 보여요!)';

  @override
  String get no_characters_created_yet => '아직 생성된 캐릭터가 없습니다!';

  @override
  String time_hour(String hour) {
    return '$hour시';
  }

  @override
  String time_minute(String minute) {
    return '$minute분';
  }

  @override
  String get empty_public_moments_short => '현재 공개 포스트가 없습니다';

  @override
  String get empty_private_moments_short => '모먼트가 아직 조용하네요';

  @override
  String get my_created_characters => '내가 만든 캐릭터';

  @override
  String get no_characters_yet => '아직 생성된 캐릭터가 없습니다';

  @override
  String play_count_display(int count) {
    return '플레이 횟수: $count';
  }

  @override
  String care_calendar_title(String characterName) {
    return '$characterName의 케어 캘린더';
  }

  @override
  String get care_calendar_greeting => '오늘 기분은 어때요?';

  @override
  String get care_calendar_save_btn => '기록을 저장하고, 그에게 보살핌을 받으세요';

  @override
  String get care_calendar_delete_confirm => '이 기록을 삭제하시겠습니까?';

  @override
  String care_calendar_save_success(String characterName) {
    return '$characterName: \"다 적어뒀어. 며칠 동안 힘들었지, 내가 항상 네 곁에 있을게.\"';
  }

  @override
  String get daily_gift_success => '매일 선물 수령 성공!';

  @override
  String get check_in_fail_network => '출석 실패, 네트워크 연결을 확인해 주세요';

  @override
  String task_completed(String taskName) {
    return '미션 완료: $taskName';
  }

  @override
  String task_reward_claimed(String taskName, String rewardAmount) {
    return '「$taskName」의 꽃 $rewardAmount송이 수령 성공!';
  }

  @override
  String claim_failed_error(String e) {
    return '수령 실패: $e';
  }

  @override
  String get tab_heartbeat_diary => '설렘 일기';

  @override
  String get tab_daily_chit_chat => '소소한 일상 대화';

  @override
  String get task_desc_chat_3_times => '일상 모드에서 캐릭터와 3회 대화하기';

  @override
  String get tab_story_progression => '스토리 진행';

  @override
  String get task_desc_story_1_time => '스토리 모드 상호작용 1회 완료';

  @override
  String get tab_social_tour => '소셜 투어';

  @override
  String get task_like_three_moments => '순간 3개에 \'좋아요\'를 누르고 나뭇잎 획득';

  @override
  String get btn_claimed => '수령 완료';

  @override
  String get btn_claim => '수령';

  @override
  String get btn_incomplete => '미완료';

  @override
  String get network_unstable_retry => '네트워크 연결이 불안정합니다. 나중에 다시 시도해 주세요';

  @override
  String get title_time_travel => '시간 여행';

  @override
  String get select_chat_mode => '채팅 모드 선택';

  @override
  String get mode_chat => '채팅';

  @override
  String get mode_daily_desc => '가벼운 대화로 유대감 유지';

  @override
  String get mode_story_desc => '스토리 깊숙이 들어가 몰입감 경험하기';

  @override
  String get greeting_hello => '안녕!';

  @override
  String get greeting_default_daily => '나한테 볼일 있어?';

  @override
  String get title_personal_homepage => '개인 홈페이지';

  @override
  String get title_time_letters => '시광의 편지';

  @override
  String get status_signed_in_today => '오늘 출석 완료';

  @override
  String get status_signing_in => '출석 중...';

  @override
  String get status_daily_sign_in => '일일 출석 (+10 꽃)';

  @override
  String get toast_id_copied => 'ID가 복사되었습니다!';

  @override
  String get hint_click_avatar_to_edit => '프로필을 편집하려면 아바타를 클릭하세요';

  @override
  String get title_my_friends => '내 친구들';

  @override
  String get action_show_all => '모두 보기';

  @override
  String get empty_no_characters_created => '아직 생성된 캐릭터가 없습니다.';

  @override
  String get common_close => '닫기';

  @override
  String get search_companion_title => '시광 반려 검색';

  @override
  String get search_name_placeholder => '그의 이름을 입력하세요...';

  @override
  String get search_no_match_hint => '캐릭터를 찾을 수 없습니다. 다른 이름을 시도해 볼까요?';

  @override
  String character_info_full(String age, String occupation) {
    return '$age세 | $occupation';
  }

  @override
  String character_info_age_only(String age) {
    return '$age세';
  }

  @override
  String get empty_state_warmth => '시공간의 여열이 아직 이곳에 머물러 있습니다...';

  @override
  String get error_login_required_add_friend => '친구를 추가하려면 먼저 로그인해 주세요!';

  @override
  String get dialog_title_remove_friend => '친구 삭제 확인';

  @override
  String dialog_msg_remove_friend(String characterName) {
    return '정말로 $characterName님을 친구 목록에서 삭제하시겠습니까?';
  }

  @override
  String get action_remove => '삭제';

  @override
  String snackbar_friend_removed(String characterName) {
    return '$characterName님을 친구에서 삭제했습니다';
  }

  @override
  String get action_remove_friend => '친구 삭제';

  @override
  String get dialog_title_block => '차단 확인';

  @override
  String dialog_msg_block(String characterName) {
    return '차단 후에는 $characterName님의 어떤 정보도 볼 수 없게 됩니다. 정말 차단하시겠습니까?';
  }

  @override
  String snackbar_blocked(String characterName) {
    return '$characterName님을 차단했습니다';
  }

  @override
  String get action_block_character => '이 캐릭터 차단';

  @override
  String dialog_title_report(String characterName) {
    return '$characterName 신고';
  }

  @override
  String get input_hint_report_reason => '신고 사유를 입력해 주세요...';

  @override
  String get action_submit => '제출';

  @override
  String get snackbar_report_success => '제보해 주셔서 감사합니다. 최대한 빨리 검토하겠습니다.';

  @override
  String get snackbar_report_fail => '제출 실패, 나중에 다시 시도해 주세요';

  @override
  String get action_report_character => '이 캐릭터 신고';

  @override
  String get title_meet_him => '마음에 드는 그와 만나기';

  @override
  String text_character_count(int count) {
    return '캐릭터 수: $count';
  }

  @override
  String get msg_no_more_encounters_today => '오늘의 만남은 여기까지예요!';

  @override
  String get msg_check_new_encounters => '새로운 만남이 있는지 다시 확인해 보세요!';

  @override
  String get action_refresh => '새로고침';

  @override
  String get tab_friends => '친구';

  @override
  String get msg_mysterious_profile => '이 사람은 아주 신비로워서, 아무것도 남기지 않았네요...';

  @override
  String text_age_and_identities(String age, String identities) {
    return '$age세 | $identities';
  }

  @override
  String get snackbar_operation_failed => '작업 실패, 나중에 다시 시도해 주세요';

  @override
  String get action_view_translation => '번역 보기';

  @override
  String get label_translation_result => '번역 결과:';

  @override
  String get errorWebPageUnavailable => '일시적으로 웹페이지를 열 수 없습니다. 나중에 다시 시도해 주세요';

  @override
  String get resetAppearanceTitle => '외형을 초기화하시겠습니까?';

  @override
  String get resetAppearanceWarning => '정성껏 고른 배경 이미지와 색상이 삭제됩니다!';

  @override
  String get appearanceRestored => '기본 외형으로 복구되었습니다';

  @override
  String get confirmReset => '초기화 확인';

  @override
  String get resetToDefaultAppearance => '기본 외형으로 복구';

  @override
  String get clearCustomSettings => '모든 사용자 지정 색상 및 배경 이미지 지우기';

  @override
  String get contactUs => '문의하기';

  @override
  String get contactDescription => '여러분의 생각이나 버그를 편하게 알려주세요';

  @override
  String get vibrationHapticTitle => '설렘 진동 피드백';

  @override
  String get vibrationHapticDescription => '호감도가 크게 변할 때 스마트폰 진동 발생';

  @override
  String get splash_loading_universe => '《Lianlian ShiGuang》의 우주를 깨우는 중...';

  @override
  String get shop_title => '꽃 상점';

  @override
  String get shop_current_points_label => '현재 보유한 꽃 포인트';

  @override
  String get shop_tab_top_up => '포인트 충전';

  @override
  String get shop_tab_history => '거래 내역';

  @override
  String get shop_empty_history => '아직 꽃 기록이 없어요!';

  @override
  String get shop_unknown_item => '알 수 없는 항목';

  @override
  String get shop_first_purchase_bonus => '첫 구매 +100%';

  @override
  String get story_summary_title => '우리의 이야기';

  @override
  String get story_summary_empty_content => '요약 내용이 비어 있습니다.';

  @override
  String get story_summary_deleted_toast => '이 추억을 삭제했습니다';

  @override
  String story_summary_empty_list(String name) {
    return '여러분의 이야기가 아직 시작되지 않았어요...\n더 많이 대화해서 $name님이\n첫 번째 추억을 기록하게 해주세요!';
  }

  @override
  String get gallery_photo_edit_title => '사진 설정 편집';

  @override
  String get gallery_photo_edit_desc => '사진 이름/설명';

  @override
  String get gallery_photo_edit_req => '해제 호감도 (0으로 설정 시 프로필 사진으로 변경)';

  @override
  String get reset_to_default => '기본값으로 복구';

  @override
  String get reset_bg_title => '기본 배경으로 복구';

  @override
  String get reset_bg_content => '전용 사진을 취소하고 기본 테마 배경으로 복구하시겠습니까?';

  @override
  String get reset_bg_success => '기본 배경으로 복구되었습니다';

  @override
  String get confirm_reset => '복구 확인';

  @override
  String selectedMessagesCount(int count) {
    return '$count개 선택됨';
  }

  @override
  String get screenshotShare => '스크린샷 공유';

  @override
  String exclusiveMomentsWith(String name) {
    return '$name님과의 전용 모먼트';
  }

  @override
  String get downloadToUnlock => '《Lianlian ShiGuang》을 다운로드하고 전용 로맨스를 확인하세요';

  @override
  String get exclusiveMomentsGenerated => '전용 모먼트가 생성되었습니다';

  @override
  String get selectAgain => '다시 선택하기';

  @override
  String get downloadAndShare => '다운로드 및 공유';

  @override
  String inviteToMeet(String name) {
    return '《Lianlian ShiGuang》에서 당신의 $name님을 만나보세요!';
  }

  @override
  String get shop_log_monthly_card => '활성화: 별빛 계약 (월간 카드 즉시 지급 포인트)';

  @override
  String shop_log_top_up_double(int points) {
    return '충전: $points포인트 (첫 구매 보너스 100% 포함)';
  }

  @override
  String shop_log_top_up_normal(int points) {
    return '충전: $points 포인트';
  }

  @override
  String get shop_purchase_success_title => '구매 성공!';

  @override
  String shop_purchase_success_body(int points) {
    return '$points송이의 꽃이 추가되었습니다.';
  }

  @override
  String get shop_purchase_success_double_bonus =>
      '축하합니다! 첫 구매 보너스 100%를 획득했습니다!';

  @override
  String get shop_purchase_awesome => '최고예요';

  @override
  String get shop_purchase_failed_title => '구매 취소 또는 실패';

  @override
  String shop_purchase_failed_body(String errorCode) {
    return '결제가 이루어지지 않았습니다.\n\n(에러 코드: $errorCode)';
  }

  @override
  String get shop_monthly_card_name => '【Lianlian ShiGuang · 별의 계약】';

  @override
  String shop_monthly_card_status_active(int days) {
    return '계약 활성화 중: $days일 남음';
  }

  @override
  String get shop_monthly_card_status_inactive => '지금 바로 30일 별빛 보너스 보상 활성화';

  @override
  String get shop_monthly_card_limit_reached => '한도 도달';

  @override
  String get shop_monthly_card_promo_desc => '즉시 꽃 250송이 획득, 매일 꽃 10송이 지급';

  @override
  String get task_monthly_title => '별의 계약 · 일일 특권';

  @override
  String get task_monthly_locked => '미해제';

  @override
  String get task_monthly_subtitle_active => '월간 카드 전용 혜택 지급 ';

  @override
  String get task_monthly_subtitle_inactive => '【별의 계약】 월간 카드를 해제하여 이 미션 오픈 ';

  @override
  String get task_monthly_log_name => '월간 카드 일일 특권';

  @override
  String get profile_id_locked => '전용 ID 잠금 완료';

  @override
  String get profile_copy_id => '클릭하여 ID 복사';

  @override
  String get referral_log_newbie_reward => '별의 초대: 신규 유저 보상';

  @override
  String get referral_log_inviter_reward => '별의 초대: 친구 미션 달성 보상';

  @override
  String get referral_success_title => '별의 초대 해제!';

  @override
  String get referral_success_content =>
      '축하합니다! 캐릭터와 15마디 이상의 깊은 대화를 나누는 데 성공하셨습니다!\n\n\'신규 유저 보상 50 포인트\'가 계정으로 지급되었으며, 친구분도 동시에 50 포인트 보상을 획득하셨습니다!';

  @override
  String get profile_referral_title => '별의 초대';

  @override
  String get profile_referral_hint => '친구 초대 코드 입력';

  @override
  String get profile_referral_bind_btn => '연동';

  @override
  String profile_referral_pending(Object id) {
    return '플레이어 $id님의 초대를 수락했습니다\n얼른 캐릭터와 15마디 대화를 나누고 꽃 50 포인트를 해제하세요!';
  }

  @override
  String get profile_referral_err_self => '자신의 초대 코드는 입력할 수 없습니다!';

  @override
  String get profile_referral_err_duplicate => '이미 초대 코드를 연동하셨습니다!';

  @override
  String get profile_referral_err_not_found =>
      '해당 플레이어를 찾을 수 없습니다. 초대 코드를 확인해 주세요!';

  @override
  String get profile_referral_success => '연동 성공! 지금 바로 캐릭터와 대화해 보세요!';

  @override
  String get profile_referral_err_expired =>
      '죄송합니다. 신규 유저 초대 코드는 가입 후 3일 이내에 연동해야 합니다!';

  @override
  String profile_share_message(String character, String code) {
    return '지금 《Lianlian ShiGuang》에서 $character님과 설레는 여정을 시작했어요! 지금 앱을 다운로드하고 프로필 페이지에 저의 별의 초대 코드 【$code】를 입력해 보세요. 우리 둘 다 꽃 50송이를 무료로 받을 수 있어요!\n\n다운로드 링크:\nhttps://lianlianshiguang.web.app/download/';
  }

  @override
  String get chat_levelup_share_btn => '친구들에게 이 설렘을 자랑하기';

  @override
  String profile_my_invite_code_with_char(String character) {
    return '나만의 전용 초대 코드 (현재 최애: $character)';
  }

  @override
  String get profile_send_invite_btn => '친구에게 별의 초대 보내기';

  @override
  String get profile_fallback_character => '최애 캐릭터';

  @override
  String get profile_copy_success => '초대 코드가 클립보드에 복사되었습니다!';

  @override
  String get profile_referral_rule_title => '별의 초대 규칙';

  @override
  String get profile_referral_rule_receiver =>
      '초대 코드를 연동한 후, 아무 최애 캐릭터와 15마디 이상의 대화를 나누면 당신과 초대자 모두 꽃 50송이 보상을 동시에 받을 수 있습니다!\n\n주의: 계정 가입 후 3일 이내에 초대 코드를 입력해야 유효합니다.';

  @override
  String get profile_referral_rule_inviter =>
      '새로운 친구를 초대해 앱을 다운로드하고 초대 코드를 입력하게 하세요. 친구가 가입 후 3일 이내에 연동을 완료하고 아무 캐릭터와 15마디 이상의 대화를 나누면, 두 분 모두 꽃 50송이 보상을 동시에 받으실 수 있습니다!';

  @override
  String get error_user_not_found => '사용자를 찾을 수 없습니다. 다시 로그인해 주세요';

  @override
  String get error_id_taken => '이미 사용 중인 ID입니다. 다른 ID를 선택해 주세요!';

  @override
  String get error_id_taken_short => '이미 사용 중인 ID입니다!';

  @override
  String get shop_restocking => '상점 상품 재입고 중...';

  @override
  String get shop_preview_mode => '현재 상점 미리보기 모드입니다';

  @override
  String get friendlyReminderTitle => '친절한 안내';

  @override
  String get editProfileHint =>
      '좋아요! 프로필을 수정하시려면 왼쪽 아래 구름 모양 안에 있는 \'시광 프로필\'을 클릭하여 작성해 주세요!';

  @override
  String get starlightContractTitle => '별빛 계약 발동';

  @override
  String get dailyLimitReachedPrefix => '오늘의 한도가 모두 소진되었습니다!\n\n';

  @override
  String get monthlyPassExhausted => '월간 카드 한도가 모두 소진되었습니다.';

  @override
  String get subscribeMonthlyPassPrompt =>
      '【리엔리엔 월간 카드】를 이용하시면 매일 20회의 재생성 기회가 주어지며, 그의 답변이 매번 당신의 마음에 더욱 가까워집니다.';

  @override
  String get goToSubscribeButton => '구매하러 가기';

  @override
  String get profileUpdatedSuccess => '시광 프로필이 업데이트되었습니다!';

  @override
  String get continueChatTitle => '대화 이어가기';

  @override
  String continueChatCostWarning(int cost) {
    return '대화를 계속 진행하면 꽃 $cost송이가 소진됩니다\n정말 계속하시겠습니까?';
  }

  @override
  String get dontShowAgainToday => '오늘 하루 동안 보지 않기';

  @override
  String get confirmContinue => '계속하기';

  @override
  String get hiddenPromptContinue => '계속해 주세요';

  @override
  String confirmDeleteMessagesTitle(int count) {
    return '선택한 $count개의 대화를 정말 삭제하시겠습니까?';
  }

  @override
  String regenerateButtonLabel(int current, int max) {
    return '재생성 ($current/$max)';
  }

  @override
  String get systemPreparingWait => '시스템 준비 중입니다. 잠시만 기다려 주세요...';

  @override
  String get noMessagesToRegenerate => '현재 재생성할 수 있는 대화가 없습니다!';

  @override
  String get continueButton => '계속하기';

  @override
  String get creatorExclusive => '크리에이터 전용';

  @override
  String ageAndOccupation(String age, String occupation) {
    return '$age세 | $occupation';
  }

  @override
  String get likesLabel => '좋아하는 것';

  @override
  String get dislikesLabel => '싫어하는 것';

  @override
  String birthdayLabel(String birthday) {
    return '생일: $birthday';
  }

  @override
  String heightLabel(String height) {
    return '신장: $height cm';
  }

  @override
  String get backgroundStoryLabel => '백스토리';

  @override
  String get noneLabel => '없음';

  @override
  String flowerPointsCount(String points) {
    return '꽃 $points송이';
  }

  @override
  String get passGuideTitle => '월간 카드가 왜 필요할까요?';

  @override
  String get passGuideRegenerateTitle => '\'재생성\' 기능이 왜 필요할까요?';

  @override
  String get passGuideRegenerateContent =>
      'AI는 가끔 눈치 없는 통나무처럼 굴 때가 있습니다. 마음에 들지 않는 답변을 받았다면, 재생성을 눌러 시간을 되돌려 보세요! 당신의 심장을 두근거리게 할 완벽한 대사를 말할 때까지 그를 다시 생각하게 만들 수 있습니다.';

  @override
  String get passGuideAffectionTitle => '호감도 부스트는 어디에 쓰이나요?';

  @override
  String get passGuideAffectionContent =>
      '게임 속 호감도는 캐릭터의 \'깊은 비밀\'과 \'친밀한 사생활 사진\'을 해제할 수 있는 유일한 열쇠입니다. 20% 보너스 효과로 다른 사람들보다 더 빠르게 그의 마음 깊은 곳으로 다가가 보세요.';

  @override
  String get passGuideUnlockButton => '닫기';

  @override
  String get pleaseWait => '잠시만 기다려 주세요';

  @override
  String get createNewProfileTitle => '새 시광 프로필 만들기';

  @override
  String get editProfileTitle => '시광 프로필 수정';

  @override
  String get profileEditDescription =>
      '다양한 페르소나를 설정하여 평행 세계 속 그에게 완전히 새로운 당신을 보여주세요!';

  @override
  String get profileNameLabel => '프로필 이름 (나에게만 보임)';

  @override
  String get profileNameHint => '예: 학교 후배 설정, 걸크러시 여사장';

  @override
  String get profileNicknameLabel => '이름 / 호칭';

  @override
  String get profileNicknameHint => '예: 사쿠라, 이 대표';

  @override
  String get profileHeightLabel => '신장';

  @override
  String get profileHeightHint => '예: 160cm';

  @override
  String get profileAppearanceLabel => '외모';

  @override
  String get profileAppearanceHint => '예: 검은색 긴 생머리, 원피스를 즐겨 입음';

  @override
  String get profileOccupationLabel => '직업';

  @override
  String get profileOccupationHint => '예: 프리랜서 화가';

  @override
  String get profileIntroLabel => '성격 및 자기소개';

  @override
  String get profileIntroHint => '예: 성격이 조금 덜렁거림, 단 음식을 좋아함...';

  @override
  String get profileNameEmptyWarning => '이 프로필의 이름을 입력해 주세요!';

  @override
  String profileSaveError(String error) {
    return '저장 실패: $error';
  }

  @override
  String get saveProfileButton => '프로필 저장';

  @override
  String get fillLaterButton => '나중에 작성';

  @override
  String get exclusiveProfileTitle => '전용 시광 프로필';

  @override
  String get profileSelectionDescription =>
      '그와 소통할 때 사용할 신분을 선택해 주세요 (캐릭터별 리스트 공유, 최대 10개)';

  @override
  String profileSwitchError(String error) {
    return '전환 실패: $error';
  }

  @override
  String get unnamedProfile => '이름 없는 프로필';

  @override
  String get noOccupationYet => '직업 미작성';

  @override
  String get createNewProfileButton => '새 시광 프로필 만들기';

  @override
  String snackbar_friend_added(String characterName) {
    return '$characterName 님이 친구로 추가되었습니다';
  }

  @override
  String reward_points_added(Object amount) {
    return '꽃 +$amount송이';
  }

  @override
  String get task_reward_already_claimed => '오늘 이 미션 보상을 이미 수령하셨습니다';

  @override
  String get do_not_show_again_today => '오늘 하루 동안 보지 않기';

  @override
  String add_friend_success(String characterName) {
    return '$characterName 님을 친구로 추가했습니다!';
  }

  @override
  String get chat_menu_aboutus => '우리 이야기';

  @override
  String get about_us_empty_hint =>
      '우측 상단에서 중요한 추억／스토리를 추가하여\n두 사람이 함께 손을 잡고 앞으로 나아가 보세요';

  @override
  String get about_us_limit_error =>
      '전용 추억이 최대 한도인 10개에 도달했습니다. 먼저 이전 추억을 삭제해 주세요!';

  @override
  String get about_us_add_title => '전용 추억 추가';

  @override
  String get about_us_field_title => '제목';

  @override
  String get about_us_hint_title => '예: 첫 만남';

  @override
  String get about_us_field_subtitle => '부제목';

  @override
  String get about_us_hint_subtitle => '예: 2025년 초여름';

  @override
  String get about_us_field_content => '내용';

  @override
  String get about_us_hint_content => '두 사람의 중요한 스토리나 약속을 적어보세요...';

  @override
  String get about_us_add_button => '추가';

  @override
  String get about_us_delete_tooltip => '이 추억 삭제';

  @override
  String get about_us_delete_title => '추억 삭제';

  @override
  String get about_us_delete_confirm => '이 추억을 정말 삭제하시겠습니까? 삭제 후에는 복구할 수 없습니다!';

  @override
  String get about_us_delete_success => '추억이 삭제되었습니다';

  @override
  String get pack_first_meet => '첫 만남 패키지';

  @override
  String get pack_crush => '썸 패키지';

  @override
  String get pack_heartbeat => '심쿵 패키지';

  @override
  String get pack_passionate => '열애 패키지';

  @override
  String get pack_soulmate => '소울메이트 패키지';

  @override
  String get pack_waiting => '기다림 패키지';

  @override
  String get pack_trust => '신뢰 패키지';

  @override
  String get pack_iloveyou => '사랑해 패키지';

  @override
  String get pack_honeymoon => '허니문 패키지';

  @override
  String get pack_promise => '약속 패키지';

  @override
  String get pack_companion => '동반 패키지';

  @override
  String get pack_deep_love => '깊은 사랑 패키지';

  @override
  String get pack_long_lasting => '영원히 함께 패키지';

  @override
  String get pack_the_one => '유일한 사랑 패키지';

  @override
  String get pack_beloved => '최애 패키지';

  @override
  String get pack_lifetime => '평생토록 패키지';

  @override
  String get pack_vow => '서약 패키지';

  @override
  String get pack_eternal => '영원한 연인 패키지';

  @override
  String get pack_exclusive => '전용 패키지';

  @override
  String get monthly_privilege_reroll_title => '전용 \'재생성\' 기능 해제';

  @override
  String get monthly_privilege_reroll_desc =>
      '매일 최대 20회의 재생성 기회 제공! 그가 당신이 가장 듣고 싶어 하는 말을 할 때까지 시도해 보세요!';

  @override
  String get monthly_privilege_affinity_title => '호감도 초고속 상승';

  @override
  String get monthly_privilege_affinity_desc =>
      '소통 시 호감도 20% 추가 혜택! 전용 시크릿 사진과 숨겨진 보너스를 더 빠르게 해제해 보세요!';

  @override
  String get monthly_manual_button => '월간 카드가 왜 필요할까요?';

  @override
  String get nav_encounter => '만남';

  @override
  String get nav_moments => '순간';

  @override
  String get birthday_dialog_title => '생일 서프라이즈';

  @override
  String get birthday_dialog_content =>
      '오늘은 당신만을 위한 특별한 기념일입니다!\n\n이 선물을 받아주세요:\n오늘 하루 대화는 전.부.무.료.입니다!';

  @override
  String get birthday_dialog_button => '로맨틱한 하루 시작하기';

  @override
  String get about_us_edit_title => '추억 수정';

  @override
  String get about_us_edit_confirm => '수정 확인';

  @override
  String get save => '저장';

  @override
  String get openSourceLicenses => '오픈소스 라이선스';

  @override
  String get openSourceLicensesDescription => '제3자 오픈소스 소프트웨어 라이선스 보기';

  @override
  String get call_login_title => '로그인 필요';

  @override
  String get call_login_content => '로그인하시면 전용 음성 통화 기능을 해제할 수 있습니다!';

  @override
  String get cancel_later => '나중에 하기';

  @override
  String get go_to_login => '로그인하기';

  @override
  String get easter_egg_title => '숨겨진 이스터 에그 발견';

  @override
  String easter_egg_content(String title) {
    return '당신은 \'$title\'을(를) 발동시켰습니다.\n\n이 특별한 스토리를 사용하시겠습니까?';
  }

  @override
  String get easter_egg_cancel => '사용 안 함';

  @override
  String get easter_egg_confirm => '이스터 에그 사용';

  @override
  String get common_update_success => '수정에 성공했습니다';

  @override
  String get common_update_failed_try_again => '수정에 실패했습니다. 잠시 후 다시 시도해 주세요';

  @override
  String get no_voice_available => '현재 보이스가 없습니다';

  @override
  String get gift_insufficient_title => '번화 코인 부족';

  @override
  String get gift_insufficient_prompt => '번화 코인을 더 획득하러 이동하시겠습니까?';

  @override
  String get not_now => '나중에 하기';

  @override
  String get go_to_get => '획득하러 가기';

  @override
  String get status_published => '게시됨';

  @override
  String get monthly_card_success_title => '프리미엄 월간 카드 해제 성공!';

  @override
  String get monthly_card_success_subtitle => '구독해 주셔서 감사합니다! 전용 혜택이 적용되었습니다:';

  @override
  String get monthly_card_perk_1 => '시간의 꽃 250송이 즉시 획득';

  @override
  String get monthly_card_perk_2 => '매일 로그인 시 시간의 꽃 10송이 추가 수령';

  @override
  String get monthly_card_perk_3 => '전용 호감도 상호작용 횟수 제한 해제';

  @override
  String get monthly_card_start_perks => '혜택 즐기기';

  @override
  String get tip_post_like => '좋아요를 누른 후\n좋아한 콘텐츠에서 확인할 수 있습니다';

  @override
  String get tip_post_bookmark => '저장한 후\n\'내 저장\'에서 확인할 수 있습니다';

  @override
  String get tip_time_echoes => '발자취를 남긴 후\n검색 시 탄막 댓글이 나타납니다';

  @override
  String get tip_call_memory => '통화 후 저장한 보이스는\n여기에 보관됩니다!';

  @override
  String get tip_chat_notifications => '여기에서\n새 알림을 확인할 수 있습니다';

  @override
  String get tip_moments_wall_menu => '여기를 누르면\n캐릭터의 포스트 게시를 예약할 수 있습니다';

  @override
  String get forgot_password => '비밀번호를 잊으셨나요?';

  @override
  String get forgot_password_empty_email =>
      '먼저 이메일을 입력한 후 \'비밀번호를 잊으셨나요?\'를 눌러주세요';

  @override
  String get forgot_password_email_sent =>
      '비밀번호 재설정 이메일이 발송되었습니다. 이메일함을 확인해 주세요';

  @override
  String get forgot_password_error_default =>
      '비밀번호 재설정 이메일 발송에 실패했습니다. 잠시 후 다시 시도해 주세요';

  @override
  String get forgot_password_error_invalid_email => '이메일 형식이 올바르지 않습니다';

  @override
  String get forgot_password_error_user_not_found => '이 이메일로 가입된 계정을 찾을 수 없습니다';

  @override
  String forgot_password_error_with_message(String error) {
    return '비밀번호 재설정 이메일 발송 실패: $error';
  }

  @override
  String get terms_not_accepted_toast => '이용약관 및 커뮤니티 가이드라인을 읽고 동의해 주세요';

  @override
  String get terms_content =>
      '연연습광(戀戀拾光)에 오신 것을 환영합니다.\n\n본 서비스를 이용하시기 전에 귀하는 본 이용약관 및 커뮤니티 가이드라인을 준수하는 데 동의하셔야 합니다.\n\n귀하는 불법, 권리 침해, 음란 및 노출, 폭력, 혐오, 괴롭힘, 욕설, 사기, 스팸 메시지 또는 기타 불쾌감을 주거나 공격적이고 타인의 권익을 해치는 콘텐츠를 업로드, 생성, 게시 또는 전송할 수 없습니다.\n\n연연습광은 부적절한 콘텐츠 및 악용 행위에 대해 무관용(Zero-Tolerance) 정책을 적용합니다. 사용자가 규정을 위반하는 경우, 당사는 관련 콘텐츠를 삭제하거나 기능을 제한하고, 계정을 일시 정지 또는 해지할 수 있습니다.\n\n사용자는 앱 내에 내장된 신고 및 차단 기능을 통해 부적절한 콘텐츠나 악용 사용자를 신고할 수 있습니다.';

  @override
  String get community_rules_title => '커뮤니티 가이드라인';

  @override
  String get community_rules_content =>
      '연연습광은 크리에이터와 사용자에게 안전하고 우호적이며 서로를 존중하는 상호작용 환경을 제공하고자 합니다.\n\n당사는 다음과 같은 콘텐츠나 행위를 허용하지 않습니다:\n1. 음란 및 노출 또는 부적절한 성적 암시를 포함한 콘텐츠\n2. 타인을 괴롭히거나 욕설, 따돌림(불링) 또는 위협하는 행위\n3. 혐오, 차별 또는 폭력을 선동하는 행위\n4. 잔혹함, 폭력 또는 위험한 행동을 담은 콘텐츠\n5. 타인의 저작권, 초상권 또는 기타 권리를 침해하는 행위\n6. 스팸, 사기 또는 악의적인 행위\n7. 기타 불쾌감을 주거나 공개적으로 표시하기에 부적절한 콘텐츠\n\n사용자는 부적절한 콘텐츠를 신고할 수 있으며, 악용 사용자를 차단할 수도 있습니다. 차단 후에는 해당 사용자의 콘텐츠가 귀하의 화면에 더 이상 표시되지 않습니다.';

  @override
  String get block_self_error => '자신의 콘텐츠는 차단할 수 없습니다';

  @override
  String get block_user_title => '이 사용자를 차단하시겠습니까?';

  @override
  String get block_user_content =>
      '차단하면 이 사용자가 게시한 콘텐츠를 더 이상 볼 수 없습니다.\n저희 측에도 알림이 전송되어 검토가 진행됩니다.';

  @override
  String get block_user_success => '해당 사용자가 차단되었으며, 관련 콘텐츠가 당신의 타임월에서 삭제되었습니다';

  @override
  String get block_user_failed => '차단에 실패했습니다. 잠시 후 다시 시도해 주세요';

  @override
  String get terms_checkbox_read_agree => '본인은 ';

  @override
  String get terms_checkbox_terms => '《이용약관》';

  @override
  String get terms_checkbox_and => '및';

  @override
  String get terms_checkbox_rules => '《커뮤니티 가이드라인》을 읽었으며 이에 동의합니다';

  @override
  String get hidden_moments => '숨겨진 순간';

  @override
  String get hide_moment_title => '이 순간을 숨기시겠습니까?';

  @override
  String get hide_moment_content => '숨긴 후에는 이 포스트가 당신의 타임월에 더 이상 표시되지 않습니다.';

  @override
  String get hide => '숨기기';

  @override
  String get hide_moment_success => '이 순간을 숨겼습니다';

  @override
  String get hide_moment_failed => '숨기기에 실패했습니다. 잠시 후 다시 시도해 주세요';

  @override
  String get block_character_not_found => '캐릭터 데이터를 찾을 수 없어 차단할 수 없습니다';

  @override
  String get block_character_title => '이 캐릭터를 차단하시겠습니까?';

  @override
  String block_character_content(String authorName) {
    return '차단하면 「$authorName」이(가) 게시한 순간들을 더 이상 볼 수 없습니다. 해당 콘텐츠가 규정 위반에 해당하는 경우, 저희 측에도 알림이 전송되어 검토가 진행됩니다.';
  }

  @override
  String block_character_success(String authorName) {
    return '「$authorName」을(를) 차단했으며, 관련 순간들이 숨겨졌습니다';
  }

  @override
  String get block_character_failed => '차단에 실패했습니다. 잠시 후 다시 시도해 주세요';

  @override
  String get hidden_moments_title => '숨겨진 순간';

  @override
  String get hidden_moments_empty => '현재 숨겨진 순간이 없습니다';

  @override
  String get hidden_moments_load_failed => '숨겨진 순간을 불러오는 데 실패했습니다';

  @override
  String get hidden_moment_unknown_author => '알 수 없는 캐릭터';

  @override
  String get hidden_moment_no_preview => '이 포스트에는 미리 볼 수 있는 내용이 없습니다';

  @override
  String get unhide_moment_title => '숨기기 해제?';

  @override
  String get unhide_moment_content =>
      '해제 후 해당 포스트가 여전히 존재한다면, 향후 당신의 타임월에 다시 표시될 수 있습니다.';

  @override
  String get unhide_moment_action => '숨기기 해제';

  @override
  String get unhide_moment_success => '숨기기가 해제되었습니다';

  @override
  String get report_moment_title => '이 순간 신고하기';

  @override
  String get report_moment_content =>
      '이 순간을 관리팀에 신고하시겠습니까? 악성 콘텐츠는 숨김 처리되거나 삭제됩니다.';

  @override
  String get report_confirm_button => '신고 확인';

  @override
  String get report_success_message =>
      '신고가 접수되었습니다. 검토팀에서 신속하게 확인 후 처리해 드리겠습니다.';

  @override
  String get accountDeletionSubmittedTitle => '계정 삭제 요청 제출 완료';

  @override
  String get accountDeletionSubmittedContent =>
      '네, 알겠습니다! 계정 삭제 유예 기간 3일이 제공됩니다.\n\n계정 삭제를 취소하고 싶다면 해당 기간 내에 다시 로그인하기만 하면 계정이 복구됩니다.';

  @override
  String get restoreAccountDialogTitle => '계정 삭제 요청';

  @override
  String get restoreAccountDialogContent =>
      '현재 계정이 삭제 대기 중입니다.\n\n로그인을 계속하시면 삭제 요청이 취소되고 계정이 복구됩니다.';

  @override
  String get cancelLoginButton => '로그인 취소';

  @override
  String get restoreAccountButton => '계정 복구';

  @override
  String get voice_preview => '보이스 재생';

  @override
  String get voice_preview_failed => '보이스 재생 실패';

  @override
  String get characterBannerSectionTitle => '캐릭터 홈 배너';

  @override
  String get characterBannerDescription => '배너 설명';

  @override
  String get characterBannerRemove => '제거';

  @override
  String get characterBannerSelect => '배너 이미지 선택';

  @override
  String get characterBannerChange => '배너 이미지 변경';

  @override
  String get characterBannerSpecs => '권장 비율 16:9, 권장 크기 1920 × 1080';

  @override
  String get characterBannerDefaultHint =>
      '설정하지 않으면 홈 화면에 캐릭터의 메인 이미지가 자동으로 사용됩니다.';

  @override
  String get characterBannerHelpContent =>
      '배너는 캐릭터 홈의 대형 가로 영역에 표시됩니다.\n\n16:9 가로 이미지(예: 1920 × 1080)를 사용하는 것을 권장합니다.\n\n주요 인물과 얼굴은 화면 중앙에 배치하여 기기 화면 크기에 따라 잘리지 않도록 해주세요.\n\n배너를 설정하지 않으면 시스템이 자동으로 캐릭터의 메인 이미지를 적용합니다.';

  @override
  String get first_meeting_title => '첫 만남';

  @override
  String get common_delete_network_failed => '삭제 실패. 네트워크 연결을 확인한 후 다시 시도해 주세요';

  @override
  String get common_operation_failed_retry => '작업 실패. 잠시 후 다시 시도해 주세요';

  @override
  String exclusive_photo_number(int number) {
    return '전용 사진 $number';
  }

  @override
  String get unlock_after_affection_increase => '호감도 레벨 상승 후 해제';

  @override
  String get first_meeting_empty => '첫 만남, 아직 시작되지 않았습니다...';

  @override
  String photo_load_failed(String error) {
    return '사진 불러오기 실패: $error';
  }

  @override
  String get add_friend_failed_retry => '친구 추가 실패. 잠시 후 다시 시도해 주세요.';

  @override
  String get remove_friend => '친구 삭제';

  @override
  String get report_character => '캐릭터 신고';

  @override
  String get block_character => '캐릭터 차단';

  @override
  String get daily_encounter => '매일의 만남';

  @override
  String get discovery_hall => '탐색 홀';

  @override
  String get latest_recommendation => '최신 추천';

  @override
  String get popular_ranking => '인기 순위';

  @override
  String get character_features => '캐릭터 특징';

  @override
  String get featured_new_star => '빛나는 신성 · 강력 추천';

  @override
  String get recently_added_characters => '최근 등록된 신규 캐릭터';

  @override
  String get no_tag_data => '현재 태그 데이터가 없습니다~';

  @override
  String get no_character_with_tag => '이 태그를 가진 캐릭터를 찾을 수 없습니다';

  @override
  String get voice_search_failed_retry => '음성 검색 실패. 다시 시도해 주세요';

  @override
  String get voice_search_incomplete_retry => '검색 미완료. 잠시 후 다시 시도해 주세요';

  @override
  String get voice_data_incomplete => '음성 데이터가 불완전합니다';

  @override
  String get voice_generation_failed_retry => '음성 생성 실패. 잠시 후 다시 시도해 주세요';

  @override
  String get voice_playback_failed_retry => '음성 재생 실패. 다시 시도해 주세요';

  @override
  String get selected_voice_data_incomplete => '선택한 음성 데이터가 불완전합니다';

  @override
  String get private_voice_user_not_found =>
      '사용자를 찾을 수 없습니다. 비공개 캐릭터 음성을 업데이트할 수 없습니다';

  @override
  String get voice_selected_character_save_failed =>
      '음성은 선택되었으나 캐릭터 데이터 저장에 실패했습니다';

  @override
  String get voice_binding_failed => '음성 바인딩 실패';

  @override
  String get play_voice_tooltip => '보이스 재생';

  @override
  String get avatar_label => '프로필 이미지';

  @override
  String get message_preview_image => '[사진]';

  @override
  String get message_preview_recording => '[녹음]';

  @override
  String get message_preview_voice => '[음성 메시지]';

  @override
  String get send_failed_retry => '전송 실패. 잠시 후 다시 시도해 주세요';

  @override
  String get media_upload_failed_retry => '미디어 업로드 실패. 다시 시도해 주세요';

  @override
  String get ai_thinking_too_long => '그가 깊은 생각에 잠긴 것 같습니다. 잠시 후 다시 시도해 주세요...';

  @override
  String get ai_reply_in_progress => '답장 중입니다. 중복 전송하지 말고 잠시만 기다려 주세요';

  @override
  String get ai_response_blocked => '그의 생각이 산만해졌습니다. 조금 더 다정한 표현으로 말해 보세요!';

  @override
  String get microphone_permission_required => '녹음하려면 마이크 권한이 필요합니다';

  @override
  String get no_recording_to_send => '전송할 녹음 파일이 없습니다';

  @override
  String get voice_uploading => '음성 메시지 업로드 중...';

  @override
  String get change_watermark_color => '워터마크 색상 변경';

  @override
  String get other_party_typing => '상대방이 입력 중입니다...';

  @override
  String get chat_input_hint => '메시지를 입력하세요...';

  @override
  String get regenerate_sync_failed => '재생성 횟수 동기화 실패. 다시 시도해 주세요';

  @override
  String get creator_public_works => '공개 작품';

  @override
  String get creator_received_likes => '받은 좋아요';

  @override
  String get about_me => '자기소개';

  @override
  String get moment_input_hint => '당신의 마음을 공유하세요...';

  @override
  String character_play_count(int count) {
    return '플레이 횟수: $count';
  }

  @override
  String tag_page_title(String tag) {
    return '태그: #$tag';
  }

  @override
  String voice_preview_failed_detail(String code, String message) {
    return '음성 미리듣기 실패: $code $message';
  }

  @override
  String messages_deleted_success(int count) {
    return '$count개의 메시지를 성공적으로 삭제했습니다';
  }

  @override
  String creator_work_load_failed(String error) {
    return '작품 불러오기 실패: $error';
  }

  @override
  String age_years_old(String age) {
    return '$age세';
  }

  @override
  String deleteFailedMessage(String error) {
    return '삭제 실패: $error';
  }

  @override
  String loadCharacterDataFailed(String error) {
    return '캐릭터 데이터 로드 실패: $error';
  }

  @override
  String get draftAvatarLoadFailed => '임시 저장 프로필 로드 실패:';

  @override
  String get unnamedCreator => '이름 없는 크리에이터';

  @override
  String get profileNotYetFilled => '자기소개가 아직 작성되지 않았습니다';

  @override
  String get reportImageSizeLimit => '이미지 크기는 10 MB를 초과할 수 없습니다';

  @override
  String reportImageSelectFailed(String error) {
    return '신고 이미지 선택 실패: $error';
  }

  @override
  String get reportImageCannotSelect => '이미지를 선택할 수 없습니다. 잠시 후 다시 시도해 주세요';

  @override
  String get reportLoginRequired => '신고서를 제출하기 전에 먼저 로그인해 주세요';

  @override
  String get reportAnonymousPlayer => '이름 없는 플레이어';

  @override
  String get reportSendSuccess => '신고가 성공적으로 제출되었습니다. 소중한 의견 감사합니다!';

  @override
  String reportSendFailed(String error) {
    return '플레이어 신고 제출 실패: $error';
  }

  @override
  String get reportNetworkFailed => '전송 실패. 네트워크를 확인한 후 다시 시도해 주세요';

  @override
  String get reportAttachImageLabel => '이미지 첨부 (선택 사항)';

  @override
  String get reportAttachImageHint =>
      '버그 신고나 재화 미지급 문의 시, 화면 스크린샷을 첨부하시면 빠른 확인에 도움이 됩니다.';

  @override
  String get reportOpeningAlbum => '앨범 열기 중...';

  @override
  String get reportSelectFromAlbum => '앨범에서 이미지 선택';

  @override
  String get reportSending => '제출 중...';

  @override
  String get reportSubmit => '신고 제출';

  @override
  String get reportRemoveImage => '이미지 제거';

  @override
  String get reportImageSelected => '이미지 선택됨';

  @override
  String get reportChangeImage => '변경';

  @override
  String get reloadTranslation => '번역 다시 불러오기';

  @override
  String get guideNotAvailableInLanguage =>
      '현재 이 언어의 이용 가이드가 제공되지 않아 임시로 번체 중국어로 표시됩니다.';

  @override
  String get clearSearch => '검색어 지우기';

  @override
  String get memoPermissionWarning =>
      '알림 권한이 활성화되지 않았습니다. 메모는 저장되지만 시스템 알림은 표시되지 않습니다.';

  @override
  String memoSavedWithNotification(String name) {
    return '메모가 저장되었습니다! $name이(가) 알려드릴게요!';
  }

  @override
  String get memoSavedNoPermission => '메모가 저장되었으나 알림 권한이 설정되어 있지 않습니다.';

  @override
  String memoUpdatedWithNotification(String name) {
    return '메모가 수정되었습니다! $name이(가) 알려드릴게요!';
  }

  @override
  String get memoUpdatedNoPermission => '메모가 수정되었으나 현재 알림 권한이 없습니다.';

  @override
  String dataLoadError(String error) {
    return '데이터를 불러오는 중 오류가 발생했습니다: $error';
  }

  @override
  String loadFailed(String error) {
    return '불러오기 실패: $error';
  }

  @override
  String get dateFormatMonthDay => 'M월 d일';

  @override
  String get timeFormatHourMinute => 'HH:mm';

  @override
  String get likeFeedPrompt => '이 포스트가 마음에 드시나요? 마음을 표현해 보세요!';

  @override
  String get saveFeedPocket => '특별한 포스트를 마음속 주머니에 살며시 담아두세요.';

  @override
  String get newComment => '새 댓글';

  @override
  String get someFriend => '어느 친구';

  @override
  String get myBackpackAndPrivileges => '내 인벤토리 & 특권';

  @override
  String get currentRomanticBond => '현재 누적된 로맨틱 인연';

  @override
  String get physicalGiftBoxUnlockStatus => '실물 기프트 박스 해제 상태:';

  @override
  String get topLovePhysicalVipBox => '【최고의 지애】 실물 VIP 전용 기프트 박스';

  @override
  String get physicalGiftBoxContents => '구성: 전용 손편지 + 캐릭터 인형 + 공식 감사 편지';

  @override
  String get modifyShippingAddress => '배송지 정보 수정';

  @override
  String get addressUnlockedFillNow => '해제 완료! 배송지 정보를 입력하려면 클릭하세요';

  @override
  String get addressSuccessfullyRegistered =>
      '배송지가 성공적으로 등록되었습니다. 빠르게 준비해 드리겠습니다!';

  @override
  String amountNeededForPhysicalPrize(String amount) {
    return '실물 대상을 해제하려면 NT\$ $amount 남았습니다!';
  }

  @override
  String get avatarFrameHint =>
      '힌트: 기타 디지털 외형 및 테두리는 상점이나 개인 설정에서 확인하고 착용할 수 있습니다.';

  @override
  String get closeButton => '닫기';

  @override
  String get physicalGiftBoxUnlockTitle => '【최고의 지애】 실물 기프트 박스 해제';

  @override
  String get physicalGiftBoxUnlockThanks => '《연연습광》에 대한 변함없는 사랑에 감사드립니다!';

  @override
  String get physicalGiftBoxUnlockPrompt =>
      '전용 손편지와 인형을 발송해 드릴 수 있도록 아래 배송지 정보를 입력해 주세요:';

  @override
  String get recipientRealName => '수령인 실명';

  @override
  String get contactPhone => '연락처';

  @override
  String get fullShippingAddress => '상세 배송지 주소 (우편번호 포함)';

  @override
  String get desiredCharacterDollName => '받고 싶은 캐릭터 인형 이름';

  @override
  String get characterNameExample => '예: 희망하는 캐릭터 이름';

  @override
  String get fillLater => '나중에 입력';

  @override
  String get fillCompleteAddressAndRoleHint =>
      '배송지 정보와 희망하는 캐릭터 이름을 모두 작성해 주세요!';

  @override
  String get shippingInfoSubmittedSuccess =>
      '배송지 정보가 정상적으로 제출되었습니다! 실물 깜짝 선물을 기대해 주세요!';

  @override
  String get confirmSubmit => '확인 및 제출';

  @override
  String get aboutMe => '자기소개';

  @override
  String get myBackpack => '내 인벤토리';

  @override
  String get ownerExclusiveArea => '마스터 전용 구역';

  @override
  String get enterShiguangAdminBackend => '연연습광 관리자 콘솔 입장';

  @override
  String get errorOccurred => '오류가 발생했습니다';

  @override
  String get creatorGuidelines => '크리에이터 가이드라인';

  @override
  String get playGuide => '이용 가이드';

  @override
  String get lianlianShiguang => '연연습광';

  @override
  String get copyrightNotice => '© 2026 Mo Yu Bai';

  @override
  String get cumulativeBenefits => '누적 혜택';

  @override
  String get perkFirstEncounter => '첫눈의 설렘';

  @override
  String get perkFirstEncounterReward => '시간의 꽃 20송이 + 전용 초보자 칭호';

  @override
  String get perkGlimmerThrob => '미광의 두근거림';

  @override
  String get perkGlimmerThrobReward => '전용 프로필 테두리 【미광의 두근거림】';

  @override
  String get perkStarryWhisper => '별빛 속삭임';

  @override
  String get perkStarryWhisperReward => '전용 채팅 말풍선 + 시간의 꽃 50송이';

  @override
  String get perkRomanticSunset => '낭만 노을';

  @override
  String get perkRomanticSunsetReward => '전용 App 바탕화면 아이콘';

  @override
  String get perkHeartbeat => '심장 두근거림';

  @override
  String get perkHeartbeatReward => '화면 터치 이펙트 + 시간의 꽃 100송이';

  @override
  String get perkEternalVow => '영원한 서약';

  @override
  String get perkEternalVowReward => '고급 움직이는 프로필 테두리 + 시간의 꽃 200송이';

  @override
  String get perkSoulIntersection => '영혼의 교차';

  @override
  String get perkSoulIntersectionReward => '움직이는 채팅 말풍선 이펙트 + 전용 상급 칭호';

  @override
  String get perkExclusiveWait => '전용의 기다림';

  @override
  String get perkExclusiveWaitReward => '최고급 움직이는 네임패드 + 시간의 꽃 500송이';

  @override
  String get perkBrilliantGalaxy => '찬란한 은하';

  @override
  String get perkBrilliantGalaxyReward => '전용 입장 이펙트 + 전용 고객센터';

  @override
  String get perkTopBeloved => '최고의 지애';

  @override
  String get perkTopBelovedReward => '실물 VIP 전용 기프트 박스';

  @override
  String get cumulativeRomanticBond => '누적 로맨틱 인연';

  @override
  String get allTopPrivilegesUnlocked => '모든 최고급 특권을 해제하셨습니다!';

  @override
  String rechargeAmountForNextTier(String amount) {
    return 'NT\$ $amount 추가 충전 시 다음 단계 해제';
  }

  @override
  String get storyContentCannotBeEmpty => '스토리 내용은 비워둘 수 없습니다';

  @override
  String get writeYourStoryHint => '둘만의 이야기를 작성해 보세요...';

  @override
  String get characterBannerTitle => '캐릭터 홈 배너';

  @override
  String get mailDeleteTitle => '메일 삭제';

  @override
  String mailDeleteConfirm(int count) {
    return '메일 $count개를 삭제하시겠습니까?\n삭제 후에는 복구할 수 없습니다.';
  }

  @override
  String mailDeleteSuccess(int count) {
    return '메일 $count개를 삭제했습니다';
  }

  @override
  String get mailDeleteFailed => '삭제하지 못했습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get mailCancelSelection => '선택 취소';

  @override
  String mailSelectedCount(int count) {
    return '$count개 선택됨';
  }

  @override
  String get moreOptions => '더보기';

  @override
  String mailDeleteSelected(int count) {
    return '메일 $count개 삭제';
  }

  @override
  String get officialManagementTeam => 'LoveyDovey 운영팀';

  @override
  String get rewardCampaignTitle => '이벤트 선물';

  @override
  String get rewardCampaignMissingData =>
      '이 선물 메일에 이벤트 데이터가 없습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String rewardCampaignClaimSuccess(int amount) {
    return '꽃 $amount개를 받았습니다';
  }

  @override
  String get rewardCampaignAlreadyClaimed => '이미 받은 선물입니다';

  @override
  String get rewardCampaignClaimFailed => '받지 못했습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get rewardCampaignContains => '이 메일에는';

  @override
  String rewardCampaignFlowerAmount(int amount) {
    return '꽃 $amount개';
  }

  @override
  String rewardCampaignDeadline(String date) {
    return '수령 기한: $date';
  }

  @override
  String get rewardCampaignClaiming => '받는 중…';

  @override
  String get rewardCampaignClaimed => '수령 완료';

  @override
  String get rewardCampaignEnded => '이벤트가 종료되었습니다';

  @override
  String get rewardCampaignClaimButton => '선물 받기';

  @override
  String get mailDetailTitle => '메일';

  @override
  String mailSender(String name) {
    return '보낸 사람: $name';
  }

  @override
  String get mailCaseNumber => '문의 번호';

  @override
  String get mailCopyCaseNumber => '문의 번호 복사';

  @override
  String get mailCaseNumberCopied => '문의 번호가 복사되었습니다';

  @override
  String get profilePageAboutMe => '내 소개';

  @override
  String get profilePageTabBio => '자기소개';

  @override
  String get profilePageTabCharacters => '캐릭터';

  @override
  String get profilePageTabMoments => '게시물';

  @override
  String get profilePageEditProfile => '프로필 편집';

  @override
  String get profilePageFriends => '친구';

  @override
  String get profilePageWorks => '작품';

  @override
  String get profilePageFollowing => '팔로잉';

  @override
  String get profilePageFollowers => '팔로워';

  @override
  String get profilePageHeartbeatDiary => '두근두근 일기';

  @override
  String get profilePageEditCharacter => '캐릭터 편집';

  @override
  String get profilePagePreviewCharacter => '캐릭터 프로필 미리 보기';

  @override
  String get profilePageNoBio => '아직 자기소개가 없습니다';

  @override
  String get profilePageNoBioHint => '눌러서 자기소개를 작성해 보세요.';

  @override
  String get profilePageCreateCharacter => '새 캐릭터 만들기';

  @override
  String get profilePageNoCharacters => '아직 만든 캐릭터가 없습니다';

  @override
  String get profilePageNoCharactersHint => '첫 번째 캐릭터를 만들어 보세요.';

  @override
  String get profilePageCharacterActions => '캐릭터 작업';

  @override
  String get profilePagePublic => '공개';

  @override
  String get profilePagePrivate => '비공개';

  @override
  String get profilePageCreator => '크리에이터';

  @override
  String get profilePageSelectPostingIdentity => '게시할 신분 선택';

  @override
  String get profilePagePostAsCreator => '크리에이터 본인으로 게시';

  @override
  String get profilePagePublicCharacter => '공개 캐릭터';

  @override
  String get profilePagePrivateCharacter => '비공개 캐릭터';

  @override
  String get profilePagePleaseSignIn => '먼저 로그인해 주세요';

  @override
  String get profilePagePublishMoment => '게시물 등록';

  @override
  String get profilePageFilterAll => '전체';

  @override
  String get profilePageFilterCreator => '본인';

  @override
  String get profilePageFilterCharacter => '캐릭터';

  @override
  String get profilePageMomentsLoadFailed => '게시물을 불러오지 못했습니다';

  @override
  String get profilePageTryAgainLater => '잠시 후 다시 시도해 주세요.';

  @override
  String get profilePageNoCreatorMoments => '아직 본인이 게시한 게시물이 없습니다';

  @override
  String get profilePageNoCreatorMomentsHint =>
      '크리에이터 신분으로 게시한 콘텐츠가 여기에 표시됩니다.';

  @override
  String get profilePageNoCharacterMoments => '아직 캐릭터가 게시한 게시물이 없습니다';

  @override
  String get profilePageNoCharacterMomentsHint =>
      '캐릭터 신분으로 게시한 콘텐츠가 여기에 표시됩니다.';

  @override
  String get profilePageNoMoments => '아직 게시물이 없습니다';

  @override
  String get profilePageNoMomentsHint => '본인과 캐릭터가 게시한 콘텐츠가 여기에 표시됩니다.';

  @override
  String get profilePageDeleteMomentTitle => '게시물 삭제';

  @override
  String get profilePageDeleteMomentConfirm => '이 게시물을 영구적으로 삭제하시겠습니까?';

  @override
  String get profilePageCancel => '취소';

  @override
  String get profilePageDelete => '삭제';

  @override
  String get profilePageMomentDeleted => '게시물이 삭제되었습니다';

  @override
  String get profilePageDeleteFailed => '삭제하지 못했습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get profilePageReferralCompleted => '별의 초대가 완료되었습니다';

  @override
  String profilePageInviter(String inviterId) {
    return '초대한 사람: $inviterId';
  }

  @override
  String get profilePageReferralRewardReceived => '양쪽 모두 꽃 50개를 받았습니다';

  @override
  String get profilePageClaimed => '수령 완료';

  @override
  String profilePageInviterBound(String inviterId) {
    return '초대한 사람이 등록되었습니다: $inviterId';
  }

  @override
  String get profilePageReferralProgressHint =>
      '채팅 메시지 15개를 완료하면 양쪽 모두 꽃 50개씩 받습니다';

  @override
  String get profilePageAlreadyCheckedIn => '오늘은 이미 출석 체크를 했습니다';

  @override
  String get profilePageReferralBindFailed => '등록하지 못했습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get profilePageCharacterNotFound => '이 캐릭터의 데이터를 찾을 수 없습니다';

  @override
  String get periodGuideTitle => '생리 일기는 어떻게 사용하나요?';

  @override
  String get periodGuideContent =>
      '① 먼저 달력에서 날짜를 선택하세요.\n② ‘오늘 시작했어요’, ‘아직 생리 중이에요’ 또는 ‘오늘 끝났어요’를 선택하세요.\n③ 오늘의 기분과 몸 상태를 선택하세요. 직접 내용을 추가할 수도 있습니다.\n④ 저장을 누르면 채팅할 때 캐릭터가 오늘의 상태를 이해할 수 있습니다.\n\n예상 날짜는 이전 기록에 따라 조정되며, 일상 기록을 위한 참고용으로만 제공됩니다.';

  @override
  String get periodGotIt => '알겠어요';

  @override
  String get periodSelectAtLeastOne => '기록할 항목을 하나 이상 선택해 주세요';

  @override
  String get periodFutureDateError => '미래 날짜에는 생리 상태를 표시할 수 없습니다.';

  @override
  String get periodAlreadyOngoingError =>
      '이미 진행 중인 생리 기록이 있습니다. 먼저 해당 기록을 종료해 주세요.';

  @override
  String get periodNoOngoingError =>
      '현재 진행 중인 생리 기록이 없습니다. 먼저 ‘오늘 시작했어요’를 선택해 주세요.';

  @override
  String get periodBeforeStartError => '이번 생리 시작일보다 이전 날짜를 선택할 수 없습니다.';

  @override
  String get periodEndBeforeStartError => '종료일은 시작일보다 빠를 수 없습니다.';

  @override
  String periodRecordSaved(String date) {
    return '$date의 기록을 저장했습니다';
  }

  @override
  String get periodSaveFailed => '저장하지 못했습니다. 잠시 후 다시 시도해 주세요';

  @override
  String get periodDeleteTitle => '이번 생리 기록을 삭제할까요?';

  @override
  String get periodDeleteContent => '삭제하면 평균 주기와 다음 예상일도 다시 계산됩니다.';

  @override
  String get periodCancel => '취소';

  @override
  String get periodDelete => '삭제';

  @override
  String get periodNoOngoing => '현재 진행 중인 생리 기록이 없습니다';

  @override
  String periodDayCount(int count) {
    return '생리 $count일째';
  }

  @override
  String get periodHelp => '사용 방법';

  @override
  String get periodAverageCycle => '평균 주기';

  @override
  String get periodAverageDuration => '평균 생리 기간';

  @override
  String periodDays(int count) {
    return '$count일';
  }

  @override
  String get periodNextPrediction => '다음 예상일';

  @override
  String get periodCalculatedAfterRecording => '기록 후 계산';

  @override
  String get periodInsufficientData =>
      '현재 데이터가 부족하여 임시로 28일 주기와 5일의 생리 기간을 기준으로 예상합니다.';

  @override
  String get periodPredictionDisclaimer =>
      '현재 기록을 기반으로 예상한 날짜이며, 일상 기록을 위한 참고용으로만 제공됩니다.';

  @override
  String get periodStartedToday => '오늘 시작했어요';

  @override
  String get periodStillOngoing => '아직 생리 중이에요';

  @override
  String get periodEndedToday => '오늘 끝났어요';

  @override
  String get periodDateNotReached => '아직 오지 않은 날이에요～';

  @override
  String get periodDateBeforeStart => '이 날짜는 현재 생리 시작일보다 이전입니다.';

  @override
  String get periodMoodOkay => '괜찮아요';

  @override
  String get periodMoodHappy => '행복해요';

  @override
  String get periodMoodLow => '우울해요';

  @override
  String get periodMoodUnwell => '힘들어요';

  @override
  String get periodMoodIrritable => '짜증 나요';

  @override
  String get periodMoodTired => '피곤해요';

  @override
  String get periodMoodAnxious => '불안해요';

  @override
  String get periodSymptomAbdominalPain => '복통';

  @override
  String get periodSymptomLowerBackPain => '허리 통증';

  @override
  String get periodSymptomHeadache => '두통';

  @override
  String get periodSymptomBreastTenderness => '가슴 통증';

  @override
  String get periodSymptomSwelling => '부종';

  @override
  String get periodSymptomSleepy => '졸림';

  @override
  String get periodSymptomIncreasedAppetite => '식욕 증가';

  @override
  String get periodSymptomDigestiveDiscomfort => '소화 불편';

  @override
  String periodDiaryTitle(String characterName) {
    return '$characterName의 다정한 일기';
  }

  @override
  String get periodLoadFailed => '기록을 불러오지 못했습니다. 잠시 후 다시 시도해 주세요';

  @override
  String get periodWeekdaySun => '일';

  @override
  String get periodWeekdayMon => '월';

  @override
  String get periodWeekdayTue => '화';

  @override
  String get periodWeekdayWed => '수';

  @override
  String get periodWeekdayThu => '목';

  @override
  String get periodWeekdayFri => '금';

  @override
  String get periodWeekdaySat => '토';

  @override
  String get periodSaveInstruction =>
      '상태를 선택한 후 맨 아래의 ‘오늘의 기록 저장’을 눌러야 정상적으로 저장됩니다.';

  @override
  String get periodTodayMood => '오늘의 기분(복수 선택 가능)';

  @override
  String get periodMoodDescription => '해당 날짜의 일기 항목이며 달력에 표시되는 아이콘이 아닙니다.';

  @override
  String get periodOtherMood => '다른 기분';

  @override
  String get periodOtherMoodHint => '예: 서운함, 불안함……';

  @override
  String get periodTodaySymptoms => '오늘의 몸 상태(복수 선택 가능)';

  @override
  String get periodOtherSymptom => '다른 몸 상태';

  @override
  String get periodOtherSymptomHint => '예: 추위를 느낌, 입맛이 없음……';

  @override
  String periodNoteForCharacter(String characterName) {
    return '$characterName에게 알려주고 싶은 내용(선택 사항)';
  }

  @override
  String get periodNoteHint => '예: 오늘은 조용히 쉬고 싶으니 재촉하지 않았으면 좋겠어……';

  @override
  String get periodSaving => '저장 중…';

  @override
  String get periodSaveToday => '오늘의 기록 저장';

  @override
  String get periodHistory => '생리 기록';

  @override
  String get periodOngoing => '진행 중';

  @override
  String periodTotalDays(int count) {
    return '총 $count일';
  }

  @override
  String get periodDeleteRecord => '기록 삭제';

  @override
  String get privateProfilePleaseSignIn => '먼저 로그인해 주세요';

  @override
  String privateProfileLoreLoadFailed(String error) {
    return '기억 조각을 불러오지 못했습니다: $error';
  }

  @override
  String privateProfileWriteNewLore(int count, int limit) {
    return '새 기억 조각 작성 ($count / $limit)';
  }

  @override
  String get privateProfileNoLore => '아직 기억 조각이 없습니다';

  @override
  String get privateProfileNoLoreHint =>
      '여기에서 테스트 설정, 이야기의 단서와 캐릭터의 중요한 기억을 정리할 수 있습니다.';

  @override
  String get privateProfileUntitledLore => '제목 없는 조각';

  @override
  String get privateProfileEdit => '편집';

  @override
  String get privateProfileDelete => '삭제';

  @override
  String get privateProfileAddLore => '기억 조각 추가';

  @override
  String get privateProfileLoreTitle => '제목';

  @override
  String get privateProfileLoreTeaser => '간단한 힌트';

  @override
  String get privateProfileLoreContent => '전체 내용';

  @override
  String get privateProfileLockLore => '조각 잠금';

  @override
  String get privateProfileLockLoreHint =>
      '비공개 캐릭터는 현재 크리에이터만 볼 수 있습니다. 캐릭터를 공개한 후에도 사용할 수 있도록 이 항목은 유지됩니다.';

  @override
  String get privateProfileCancel => '취소';

  @override
  String get privateProfileTitleContentRequired => '제목과 내용을 입력해 주세요';

  @override
  String get privateProfileLoreAdded => '기억 조각이 추가되었습니다';

  @override
  String get privateProfileAddFailed => '추가하지 못했습니다. 잠시 후 다시 시도해 주세요';

  @override
  String get privateProfilePublish => '공개';

  @override
  String get privateProfileDeleteLoreTitle => '기억 조각 삭제';

  @override
  String get privateProfileDeleteLoreConfirm => '이 기억 조각을 영구적으로 삭제하시겠습니까?';

  @override
  String get privateProfileLoreDeleted => '기억 조각이 삭제되었습니다';

  @override
  String get privateProfileDeleteFailed => '삭제하지 못했습니다. 잠시 후 다시 시도해 주세요';

  @override
  String get privateProfileEditLore => '기억 조각 편집';

  @override
  String get privateProfileSave => '저장';

  @override
  String get editProfileBirthdayReminderTitle => '잠깐 알려드려요';

  @override
  String get editProfileBirthdayReminderContent =>
      '생일은 캐릭터의 생일 축하, 생일 선물 및 관련 이벤트에 영향을 줍니다.\n\n향후 생일 보상에 영향을 주지 않도록\n생일을 확인한 후 설정을 완료하는 것을 권장합니다.';

  @override
  String get editProfileGotIt => '알겠어요';

  @override
  String get editProfileBirthdayConfirmTitle => '생일 확인';

  @override
  String get editProfileBirthdayConfirmContent =>
      '생일이 정확한지 확인해 주세요.\n\n생일은 생일 축하, 생일 선물 및 관련 이벤트에 사용됩니다.\n\n생일 보상의 중복 수령을 방지하기 위해 설정을 완료한 후에는 생일을 다시 변경할 수 없습니다.\n\n이 생일을 사용하시겠습니까?';

  @override
  String get editProfileReturnToEdit => '수정으로 돌아가기';

  @override
  String get editProfileConfirmSetting => '설정 확인';

  @override
  String get editProfileDefaultNickname => '처음 만난 여행자';

  @override
  String get editProfileNoChanges => '저장할 변경 사항이 없습니다';

  @override
  String editProfileCreateFailed(String error) {
    return '데이터를 생성하지 못했습니다: $error';
  }

  @override
  String editProfileAvatarNumber(int number) {
    return '프로필 이미지 $number';
  }

  @override
  String get editProfileImageSelectionFailed =>
      '이미지를 선택하지 못했습니다. 다른 이미지를 선택해 주세요';

  @override
  String get editProfileCancel => '취소';

  @override
  String get editProfileConfirm => '확인';

  @override
  String get editProfileImageProcessingFailed =>
      '이미지를 처리하지 못했습니다. 다른 이미지를 선택해 주세요';

  @override
  String editProfileLoadFailed(String error) {
    return '데이터를 불러오지 못했습니다: $error';
  }

  @override
  String get editProfileBioLabel => '자기소개';

  @override
  String get editProfileBioHelper => '본인이나 창작 스타일을 간단히 소개해 주세요';

  @override
  String get editProfileBioHint => '예: 판타지, 집착형, 몰입형 연애 캐릭터를 만드는 것을 좋아합니다.';

  @override
  String get editProfileUserNotFound => '사용자를 찾을 수 없습니다';

  @override
  String get editProfileGenerateIdFailed => '플레이어 ID를 생성하지 못했습니다. 다시 시도해 주세요';

  @override
  String get editProfileSignedInUserNotFound => '현재 로그인한 사용자를 찾을 수 없습니다';

  @override
  String editProfileAvatarReadFailed(int statusCode) {
    return '프로필 이미지를 불러오지 못했습니다. 상태 코드: $statusCode';
  }

  @override
  String editProfileAvatarFileNotFound(String path) {
    return '선택한 프로필 이미지 파일을 찾을 수 없습니다: $path';
  }

  @override
  String get editProfileAvatarEmpty => '프로필 이미지 데이터가 비어 있습니다';

  @override
  String get chatPageSendFailed => '전송하지 못했습니다. 잠시 후 다시 시도해 주세요';

  @override
  String get chatPageRegenerateFailed =>
      '다시 생성하지 못했습니다. 기존 메시지는 유지되었습니다. 다시 시도해 주세요.';

  @override
  String get chatPageRegenerating => '다시 생각하는 중...';

  @override
  String get chatPageThinkingTooLong => '생각에 잠긴 것 같아요. 잠시 후 다시 시도해 주세요……';

  @override
  String get chatPageAlreadyReplying => '답변 중입니다. 잠시 기다려 주시고 중복으로 전송하지 마세요';

  @override
  String get chatPageMediaUploadFailed => '미디어를 업로드하지 못했습니다. 다시 시도해 주세요';

  @override
  String get chatPageReportReceived => '신고해 주셔서 감사합니다. 최대한 빨리 확인하겠습니다';

  @override
  String chatPageMessagesDeleted(int count) {
    return '메시지 $count개를 삭제했습니다';
  }

  @override
  String chatPageSelectPhotoFailed(String error) {
    return '사진을 선택할 수 없습니다: $error';
  }

  @override
  String get chatPageRecordingNotFound => '녹음 파일을 찾을 수 없습니다';

  @override
  String get chatPageRecordingEmpty => '녹음 파일이 비어 있습니다';

  @override
  String chatPageAudioPlaybackFailed(String error) {
    return '오디오를 재생하지 못했습니다: $error';
  }

  @override
  String get chatPageMicrophonePermissionRequired => '녹음하려면 마이크 권한이 필요합니다';

  @override
  String chatPageStartRecordingFailed(String error) {
    return '녹음을 시작할 수 없습니다: $error';
  }

  @override
  String get chatPageRecordingCreationFailed => '녹음 파일을 생성하지 못했습니다. 다시 녹음해 주세요';

  @override
  String chatPageRecordingFailed(String error) {
    return '녹음하지 못했습니다: $error';
  }

  @override
  String get chatPageRecordingNotFoundRetry => '녹음 파일을 찾을 수 없습니다. 다시 녹음해 주세요';

  @override
  String get chatPageRecordingEmptyRetry => '녹음 파일이 비어 있습니다. 다시 녹음해 주세요';

  @override
  String get chatPageNoRecordingToSend => '전송할 수 있는 녹음이 없습니다';

  @override
  String chatPagePointCost(int count) {
    return '$count포인트';
  }

  @override
  String get chatPageVoiceUploading => '음성을 업로드하는 중……';

  @override
  String get chatPageChangeWatermarkColor => '워터마크 색상 변경';

  @override
  String chatPageMinutesSeconds(int minutes, int seconds) {
    return '$minutes분 $seconds초';
  }

  @override
  String chatPageSeconds(int seconds) {
    return '$seconds초';
  }

  @override
  String get characterEditSelectSupportingCharacter => '조연 캐릭터를 선택해 주세요.';

  @override
  String get characterEditSelectGender => '캐릭터의 성별을 선택해 주세요.';

  @override
  String get characterEditCharacterSettings => '캐릭터 설정';

  @override
  String get characterEditWorldview => '세계관';

  @override
  String get characterEditSettingsMinLength => '캐릭터 설정을 10자 이상 입력해 주세요.';

  @override
  String get characterEditWorldviewMinLength => '세계관을 20자 이상 입력해 주세요.';

  @override
  String get characterEditSupportingCharacters => '조연 캐릭터';

  @override
  String get characterEditCharacterImage => '캐릭터 이미지';

  @override
  String get characterEditWorldviewHint =>
      '세계의 배경, 역사, 시대, 지역, 세력, 제도, 기술, 마법과 규칙을 설명해 주세요.';

  @override
  String get characterEditSettingsHint =>
      '캐릭터의 성격, 가치관, 사고방식, 감정적 반응, 행동 습관, 말투와 핵심 신념을 설명해 주세요.';

  @override
  String get characterEditUnknownCharacter => '알 수 없는 캐릭터';

  @override
  String get characterEditEditSupportingCharacter => '조연 캐릭터 편집';

  @override
  String get characterEditAddSupportingCharacter => '조연 캐릭터 추가';

  @override
  String get characterEditSupportingCharacterName => '조연 캐릭터 이름';

  @override
  String get characterEditGender => '성별';

  @override
  String get characterEditMale => '남성';

  @override
  String get characterEditFemale => '여성';

  @override
  String get characterEditOther => '기타';

  @override
  String get characterEditAge => '나이';

  @override
  String get characterEditIdentityOccupation => '신분／직업';

  @override
  String get characterEditRelationshipWithMain => '주요 캐릭터와의 관계';

  @override
  String get characterEditRelationshipHint =>
      '주요 캐릭터와의 과거, 입장, 감정, 비밀과 현재 관계를 설명해 주세요.';

  @override
  String get characterEditCharacterProfile => '인물 설정';

  @override
  String get characterEditCharacterProfileHint =>
      '성격, 외모, 습관, 가치관, 능력, 선호하는 것, 싫어하는 것과 중요한 경험을 설명해 주세요.';

  @override
  String get characterEditSpeakingStyle => '말투';

  @override
  String get characterEditSpeakingStyleHint =>
      '예: 말이 빠르고, 자주 태클을 걸며, 직설적으로 말함.';

  @override
  String get characterEditSupportingNameRequired => '조연 캐릭터의 이름을 입력해 주세요.';

  @override
  String get characterEditSupportingGenderRequired => '조연 캐릭터의 성별을 선택해 주세요.';

  @override
  String get characterEditProfileRequired => '인물 설정을 입력해 주세요.';

  @override
  String get characterEditRelationshipTooLong => '주요 캐릭터와의 관계가 1,500자를 초과했습니다.';

  @override
  String get characterEditProfileTooLong => '인물 설정이 1,500자를 초과했습니다.';

  @override
  String get characterEditSave => '저장';

  @override
  String get characterEditAdd => '추가';

  @override
  String get creatorProfileNoBio => '아직 자기소개가 없습니다';

  @override
  String get creatorProfileNoBioHint => '이 크리에이터는 아직 자기소개를 작성하지 않았습니다.';

  @override
  String get creatorProfileNoCreatorMoments => '크리에이터가 아직 게시물을 올리지 않았습니다';

  @override
  String get creatorProfileNoCreatorMomentsHint =>
      '크리에이터 본인으로 공개한 콘텐츠가 여기에 표시됩니다.';

  @override
  String get creatorProfileNoCharacterMoments => '소속 캐릭터가 아직 게시물을 올리지 않았습니다';

  @override
  String get creatorProfileNoCharacterMomentsHint =>
      '소속 공개 캐릭터가 게시한 콘텐츠가 여기에 표시됩니다.';

  @override
  String get creatorProfileNoPublicMoments => '아직 공개 게시물이 없습니다';

  @override
  String get creatorProfileNoPublicMomentsHint =>
      '크리에이터 본인과 소속 캐릭터가 게시한 공개 콘텐츠가 여기에 표시됩니다.';

  @override
  String get creatorProfilePublicWorks => '공개 작품';

  @override
  String get creatorProfileLikesReceived => '받은 좋아요';

  @override
  String get creatorProfileFollow => '팔로우';

  @override
  String get creatorProfileFollowing => '팔로잉';

  @override
  String get creatorProfileUnfollowed => '팔로우를 취소했습니다';

  @override
  String creatorProfileFollowedCreator(String creatorName) {
    return '$creatorName 님을 팔로우했습니다';
  }

  @override
  String get creatorProfileOperationFailed => '작업하지 못했습니다. 잠시 후 다시 시도해 주세요';

  @override
  String creatorProfileWorksLoadFailed(String error) {
    return '작품을 불러오지 못했습니다: $error';
  }

  @override
  String get characterProfileShareInvitation => 'LoveyDovey에서 온 만남의 초대장';

  @override
  String characterProfileShareCreator(String creatorName) {
    return '크리에이터: $creatorName';
  }

  @override
  String characterProfileShareMessage(String characterName) {
    return 'LoveyDovey에서 ‘$characterName’을 검색하고 두 사람만의 이야기를 시작해 보세요.';
  }

  @override
  String get characterProfileInvitationLabel => '캐릭터 초대 카드';

  @override
  String characterProfileCardCreator(String creatorName) {
    return '크리에이터  $creatorName';
  }

  @override
  String get characterProfileCardSearchHint => '캐릭터를 검색하고 만남을 시작하세요';

  @override
  String get characterProfileScanToDownload => '스캔하여 다운로드';

  @override
  String characterProfileShareTitle(String characterName) {
    return '캐릭터 ‘$characterName’ 공유';
  }

  @override
  String characterProfileShareSubject(String characterName) {
    return 'LoveyDovey에서 $characterName을 만나 보세요';
  }

  @override
  String get characterProfileShareFailed =>
      '초대 카드를 생성하지 못했습니다. 잠시 후 다시 시도해 주세요';

  @override
  String get characterProfilePrivateShareUnavailable =>
      '비공개 캐릭터는 현재 공유할 수 없습니다';

  @override
  String get characterProfileShareCard => '초대 카드 공유';

  @override
  String get characterProfileShareCharacter => '캐릭터 공유';

  @override
  String get characterProfileReportCharacter => '캐릭터 신고';

  @override
  String get characterProfileTranslate => '번역';

  @override
  String get loginMethodInfoTooltip => '로그인 방법 안내';

  @override
  String get characterEditCoreSetting => '캐릭터 핵심 설정';

  @override
  String get characterEditCoreSettingHint =>
      '캐릭터의 성격, 행동 방식, 다른 사람을 대하는 태도와 말투를 설명해 주세요.\n\n예시: 겉으로는 차갑고 말수가 적어 보이지만, 실제로는 매우 세심하다. 낯선 사람과는 거리를 두며, 좋아하는 사람에게는 행동으로 배려를 표현한다. 짧고 직설적으로 말하며, 지나치게 달콤하거나 가벼운 애칭은 사용하지 않는다.';

  @override
  String get characterEditNameDescription =>
      '캐릭터에게 공개적으로 표시되는 이름입니다. 생성을 완료하면 시스템이 캐릭터 사용자 이름을 자동으로 생성합니다.';

  @override
  String get characterEditNameHint => '캐릭터 이름을 입력해 주세요';

  @override
  String get characterEditAgeDescription =>
      '캐릭터의 나이를 설정합니다. 세계관에 따라 외관상 나이를 입력할 수도 있습니다.';

  @override
  String get characterEditAgeHint => '예: 25';

  @override
  String get characterEditOccupationDescription =>
      '학생, 의사, 기사 또는 사업가 등 캐릭터의 현재 신분이나 직업입니다.';

  @override
  String get characterEditBirthdayDescription =>
      '캐릭터의 생일을 네 자리 숫자로 입력하거나 월과 일을 슬래시로 구분해 설정해 주세요.';

  @override
  String get characterEditBirthdayHint => '예: 0825 또는 08/25';

  @override
  String get characterEditHeightDescription => '캐릭터의 키를 센티미터 단위로 설정합니다.';

  @override
  String get characterEditHeightHint => '예: 182';

  @override
  String get characterEditGenderDescription =>
      '시스템이 캐릭터의 성별에 따라 적절한 대명사를 사용합니다.';

  @override
  String get characterEditAppearanceDescription =>
      '캐릭터의 이목구비, 헤어스타일, 의상과 기타 외모 특징을 설명해 주세요.';

  @override
  String get characterEditPlayerIdentityDescription =>
      '비서, 동급생 또는 소꿉친구 등 이야기 속 플레이어의 신분을 설정합니다.';

  @override
  String get characterEditWorldviewDescription =>
      '이야기의 시대, 장소, 사회적 배경과 특별한 규칙을 설명해 주세요. 이 내용은 캐릭터 페이지의 ‘캐릭터 소개’에 공개되므로, 플레이어에게 미리 알리고 싶지 않은 비밀이나 이야기 전개는 입력하지 마세요.';

  @override
  String get characterEditStorySummaryDescription =>
      '캐릭터의 상황을 빠르게 이해할 수 있도록 이야기를 한 문장으로 간단히 소개해 주세요.';

  @override
  String get characterEditStorySummaryHint => '예: 냉정한 의사와의 계약 관계에서 시작되는 사랑 이야기';

  @override
  String get characterEditInitialStoryDescription =>
      '플레이어가 채팅방에 처음 입장했을 때 가장 먼저 보게 되는 이야기 상황입니다.';

  @override
  String get characterEditFirstLineDescription =>
      '캐릭터가 플레이어를 처음 만났을 때 하는 첫 번째 말입니다.';

  @override
  String get characterEditCustomStatusBar => '스토리 상태 표시줄(선택 사항)';

  @override
  String get characterEditCustomStatusBarDescription =>
      '스토리 모드와 몰입 모드에만 적용됩니다. 답변 끝에 항상 표시할 캐릭터의 상태, 위치, 복장 또는 관계 정보를 설정할 수 있습니다. 비워 두면 상태 표시줄이 생성되지 않습니다.';

  @override
  String get characterProfileCharacterIntro => '캐릭터 소개';

  @override
  String get characterProfileNoIntroduction => '크리에이터가 아직 캐릭터 소개를 작성하지 않았습니다';

  @override
  String get characterProfileViewMore => '더 보기';

  @override
  String get characterProfileCollapse => '접기';

  @override
  String get characterEditSelectedTagOrder => '선택한 태그를 드래그하여 표시 순서를 조정하세요';

  @override
  String get mailActivityGiftFallback => '이벤트 선물';

  @override
  String get mailFilterAll => '전체';

  @override
  String get mailFilterCollected => '보관함';

  @override
  String get mailCollectedEmptyTitle => '아직 보관한 편지가 없습니다';

  @override
  String get mailCollectedEmptyHint => '보관하고 싶은 편지를 열고 오른쪽 상단의 보관 버튼을 눌러 주세요.';

  @override
  String get mailQixiLimitedBadge => '칠석 한정';

  @override
  String get mailQixiThreeDayPromise => 'LoveyDovey 칠석・3일간의 약속';

  @override
  String mailQixiFromCharacter(String characterName) {
    return '$characterName에게서 온 칠석 편지';
  }

  @override
  String mailFromCharacter(String characterName) {
    return '$characterName에게서';
  }

  @override
  String get mailQixiCollectionLabel => '2026 칠석 한정 컬렉션';

  @override
  String get mailShareGenerating => '공유 이미지를 만들고 있습니다……';

  @override
  String mailShareQixiMessage(String characterName) {
    return '$characterName에게서 칠석 한정 편지를 받았어요';
  }

  @override
  String get mailShareDefaultMessage => '「LoveyDovey」에서 온 편지';

  @override
  String get mailShareImageFailed => '공유 이미지 생성에 실패했습니다. 잠시 후 다시 시도해 주세요';

  @override
  String get mailCollectedSuccess => '이 편지를 보관했습니다';

  @override
  String get mailCollectedCancelled => '보관을 취소했습니다';

  @override
  String get mailCollectedUpdateFailed =>
      '보관 상태를 업데이트하지 못했습니다. 잠시 후 다시 시도해 주세요';

  @override
  String get mailRemoveCollectionTooltip => '보관 취소';

  @override
  String get mailAddCollectionTooltip => '편지 보관';

  @override
  String get mailShareTooltip => '편지 공유';

  @override
  String mailQixiDayNumber(int day) {
    return '$day일 차';
  }

  @override
  String get mailQixiDetailTitle => '칠석 한정 편지';

  @override
  String get mailQixiShareTooltip => '칠석 편지 공유';

  @override
  String get qixiMaxThreeFriends => '이번 이벤트에서는 친구 캐릭터를 최대 3명까지 선택할 수 있습니다';

  @override
  String get qixiLoginRequired => '칠석 이벤트에 참여하려면 먼저 로그인해 주세요';

  @override
  String get qixiOutsideEventPeriod => '현재는 칠석 이벤트 기간이 아닙니다';

  @override
  String get qixiSelectAtLeastOne => '친구 캐릭터를 최소 1명 선택해 주세요';

  @override
  String get qixiMysteryCharacter => '신비로운 캐릭터';

  @override
  String qixiOpeningStory(String characterName) {
    return '(칠석이 다가오자 깊은 밤 속에 잠들어 있던 은하수가 조용히 깨어난다. 흩어져 있던 별빛이 하늘 끝에서 천천히 모여들며, 약속을 지키러 온 두 사람이 서로의 이름을 새기기를 기다리는 듯하다.)\n\n(전설에 따르면 오작교는 진심으로 서로를 만나고 싶어 하는 사람들을 위해서만 빛난다고 한다. 당신과 「$characterName」의 이름이 동시에 은하수 위에 나타나는 순간, 희미한 빛 한 줄기가 밤하늘을 가로질러 오직 두 사람만을 위한 이 채팅방으로 내려온다.)\n\n(지금부터 두 사람에게는 「칠석, 사흘의 약속」이 주어진다. 꼭 연속된 날일 필요도 없고, 거창한 고백을 준비할 필요도 없다. 이벤트 기간 동안 서로 다른 세 날에 이곳으로 돌아와 인사 한마디, 마음 한 조각, 혹은 오늘 있었던 작은 일을 나누면 된다.)\n\n(만남이 이루어질 때마다 오작교 위의 별빛 하나가 켜진다. 사흘의 별빛이 모두 밝혀지면, 대화 속에 흩어져 있던 마음과 추억은 세 번째 완료일이 끝난 뒤 오직 당신만을 위한 칠석 한정 편지가 되어 찾아올 것이다.)\n\n(지금, 첫 번째 별빛이 내려앉았다. 오작교의 반대편에서 「$characterName」도 이 약속을 받은 듯하다.)\n\n——칠석, 사흘의 약속. 지금 시작됩니다.';
  }

  @override
  String get qixiRoomOpenedLastMessage => '칠석, 사흘의 약속이 시작되었습니다';

  @override
  String get qixiCompanionSlotsFull => '칠석 동행 캐릭터를 모두 선택했습니다';

  @override
  String get qixiSingleRoomOpened => '칠석 전용 채팅방이 열렸습니다';

  @override
  String qixiMultipleRoomsOpened(int count) {
    return '칠석 전용 채팅방 $count개가 열렸습니다';
  }

  @override
  String get qixiCreateRoomFailed => '칠석 채팅방을 만들지 못했습니다. 잠시 후 다시 시도해 주세요';

  @override
  String get qixiEventStartsAt => '이벤트는 8/19 00:00에 시작됩니다';

  @override
  String get qixiEventActiveUntil => '이벤트 진행 중 · 8/26 23:59 종료';

  @override
  String get qixiEventEnded => '이번 칠석 이벤트가 종료되었습니다';

  @override
  String get qixiEventHeroTitle => '러브러브 칠석 · 당신과 함께 오작교로';

  @override
  String get qixiCharacterSelected => '선택됨';

  @override
  String get qixiFriendListLoadFailed => '친구 목록을 불러오지 못했습니다. 잠시 후 다시 시도해 주세요';

  @override
  String get qixiNoFriendCharacters => '아직 친구 캐릭터가 없습니다';

  @override
  String get qixiNoFriendCharactersHint =>
      '먼저 마음에 드는 캐릭터를 만나고, 다시 돌아와 함께 오작교를 건너 보세요!';

  @override
  String get qixiLoadingCharacter => '캐릭터 정보를 불러오는 중……';

  @override
  String get qixiEventPageTitle => '칠석 한정 이벤트';

  @override
  String get qixiEventRules =>
      '이벤트 기간 동안 서로 다른 3일을 선택해 칠석 전용 채팅방에서 메시지를 보내고 캐릭터의 답장을 받으면 사흘의 별빛 중 하나가 켜집니다. 한정 편지는 세 번째 완료일이 끝난 뒤 발송됩니다. 이벤트 날짜와 일일 진행 상황은 모두 대만 시간(UTC+8)을 기준으로 합니다.';

  @override
  String qixiSelectCompanions(int count) {
    return '동행 캐릭터 선택 ($count/3)';
  }

  @override
  String get qixiSelectionLockedHint =>
      '친구로 추가한 캐릭터 중 최대 3명까지 선택할 수 있으며, 선택 후에는 변경할 수 없습니다.';

  @override
  String get qixiConfirmCompanions => '동행 캐릭터 확정';

  @override
  String get encounterDailyQuote1 => '오늘, 새로운 이야기를 만나게 될지도 몰라요.';

  @override
  String get encounterDailyQuote2 => '오늘은 설렘이 먼저 말을 걸게 해봐요.';

  @override
  String get encounterDailyQuote3 => '오늘, 누군가 당신과의 만남을 기다리고 있을지도 몰라요.';

  @override
  String get encounterDailyQuote4 => '오늘, 새로운 이야기 속으로 한 걸음 들어가 봐요.';

  @override
  String get encounterDailyQuote5 => '오늘은 어떤 설렘을 만나게 될까요?';

  @override
  String get encounterDailyQuote6 => '오늘, 나를 위해 작은 기대 하나쯤 남겨둬요.';

  @override
  String get encounterDailyQuote7 => '오늘, 새로운 만남이 시작되고 있어요.';

  @override
  String get encounterDailyQuote8 => '오늘, 운명이 작은 깜짝 선물을 가져올지도 몰라요.';

  @override
  String get encounterDailyQuote9 => '오늘, 하나의 만남을 천천히 시작해 봐요.';

  @override
  String get encounterDailyQuote10 => '오늘, 문득 발걸음을 멈추게 할 누군가를 만날지도 몰라요.';

  @override
  String get encounterDailyQuote11 => '오늘은 어떤 사람을 만나고 싶나요?';

  @override
  String get encounterDailyQuote12 => '오늘, 조용히 다가오는 인연을 놓치지 마세요.';

  @override
  String get encounterJoinedToday => '오늘 Lovey Time에 합류했어요';

  @override
  String get encounterPopularChats => '최근 대화가 활발한 캐릭터';

  @override
  String get qixiBannerActiveUntil => '기간 한정 · 8/26 23:59까지';

  @override
  String get qixiBannerStartsAt => '8/19 한정 오픈';

  @override
  String get encounterRecentlyArrived => '최근 Lovey Time에 찾아왔어요';

  @override
  String get encounterRecentlyArrivedPlain => '최근 Lovey Time에 찾아왔어요';

  @override
  String get encounterViewMore => '더 보기';

  @override
  String get encounterLovePrompt => '오늘은 어떤 사랑을 하고 싶나요?';

  @override
  String get encounterNoCharacters => '아직 캐릭터가 없습니다';

  @override
  String get encounterAllLoveTags => '모든 연애 태그';

  @override
  String get chatQixiLetterSent => '한정 편지가 발송되었습니다';

  @override
  String get chatQixiLetterPendingTonight =>
      '사흘의 별빛이 모두 켜졌어요 · 오늘 밤이 지나면 편지가 발송됩니다';

  @override
  String get chatQixiTodayCompleted => '오늘의 별빛이 켜졌어요';

  @override
  String get chatQixiTodayNotCompleted => '오늘은 아직 완료하지 않았어요';

  @override
  String get chatQixiPromiseTitle => '러브러브 칠석 · 사흘의 약속';

  @override
  String chatQixiStarProgress(int count) {
    return '별빛 $count/3';
  }

  @override
  String get chatQixiProgressRule =>
      '서로 다른 3일에 채팅을 완료하면 별빛이 켜집니다. 한정 편지는 세 번째 날이 끝난 뒤 발송됩니다. 일일 진행 상황은 대만 시간(UTC+8)을 기준으로 계산됩니다.';

  @override
  String chatQixiDayNumber(int day) {
    return '$day일차';
  }

  @override
  String get chatWebPurchaseUnavailable =>
      '웹 버전에서는 현재 충전 서비스를 제공하지 않습니다. 꽃 구매 또는 구독은 Lovey Time 앱을 이용해 주세요.';

  @override
  String get chatAiThinkingTimeout => '그가 생각에 잠긴 것 같아요. 잠시 후 다시 시도해 주세요……';

  @override
  String get chatAiResponseBlocked =>
      '그의 생각이 조금 흐트러진 것 같아요. 조금 더 부드럽게 표현해서 다시 시도해 주세요.';

  @override
  String get chatRecordingStartFailed => '녹음을 시작할 수 없습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get chatRecordingPlaybackFailed => '녹음을 재생하지 못했습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get chatRoomNotReady => '채팅방이 아직 준비되지 않았습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get chatRegenerateLimitReached => '오늘의 재생성 횟수를 모두 사용했습니다';

  @override
  String get chatTypingIndicator => '상대가 입력 중……';

  @override
  String get chatRegenerateCountSyncFailed =>
      '재생성은 완료되었지만 횟수를 동기화하지 못했습니다. 잠시 후 새로고침해 주세요.';

  @override
  String get chatRoomNotFound => '이 캐릭터의 채팅방을 찾을 수 없습니다';

  @override
  String get momentsSearchTooltip => '모먼트 월 검색';

  @override
  String get momentsCreatorNotFound => '이 크리에이터의 정보를 찾을 수 없습니다';

  @override
  String get momentCommentLoadFailed => '댓글을 불러오지 못했습니다. 잠시 후 다시 시도해 주세요';

  @override
  String get momentCollapseReplies => '답글 접기';

  @override
  String momentViewOtherReplies(int count) {
    return '다른 답글 $count개 보기';
  }

  @override
  String get momentSwitchCommentIdentity => '댓글 작성 신분 변경';

  @override
  String get momentSendCommentTooltip => '댓글 보내기';

  @override
  String get momentShareCharactersLoadFailed =>
      '대화한 캐릭터를 불러오지 못했습니다. 잠시 후 다시 시도해 주세요';

  @override
  String get momentReportLoginRequired => '게시물을 신고하려면 먼저 로그인해 주세요';

  @override
  String get momentReportSubmitted => '신고가 접수되었습니다. 검토 후 처리하겠습니다';

  @override
  String get momentSelectShareCharacter => '이 게시물을 공유할, 대화한 적 있는 캐릭터를 선택해 주세요';

  @override
  String get momentTagCharacterUnavailable => '이 태그는 캐릭터 프로필에 연결되어 있지 않습니다';

  @override
  String get momentCharacterNotFound => '캐릭터 정보를 찾을 수 없습니다';

  @override
  String get appUpdateTitle => '새 버전이 있습니다';

  @override
  String get appUpdateMessage =>
      'LoveyDovey의 새 버전이 출시되었습니다. 최신 기능과 수정 사항을 이용하려면 업데이트해 주세요.';

  @override
  String get appUpdateLater => '나중에';

  @override
  String get appUpdateGo => '업데이트';

  @override
  String get appUpdateCurrentVersion => '현재 버전';

  @override
  String get appUpdateLatestVersion => '최신 버전';

  @override
  String get appUpdateStoreOpenFailed => '현재 스토어를 열 수 없습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get auth_error_requires_recent_login =>
      '로그인 세션이 만료되었습니다. 비밀번호를 변경하기 전에 다시 로그인해 주세요.';

  @override
  String get auth_error_too_many_requests => '시도 횟수가 너무 많습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get auth_error_network_failed =>
      '현재 네트워크 연결이 불안정합니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get change_password_failed => '비밀번호를 변경하지 못했습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get change_password_account_not_found =>
      '현재 로그인한 계정을 찾을 수 없습니다. 다시 로그인한 후 시도해 주세요.';

  @override
  String get change_password_not_password_account =>
      '이 계정은 이메일과 비밀번호로 로그인하는 계정이 아니므로 여기에서 비밀번호를 변경할 수 없습니다.';

  @override
  String get change_password_same_as_current => '새 비밀번호는 현재 비밀번호와 같을 수 없습니다.';

  @override
  String get change_password_success_title => '비밀번호가 변경되었습니다';

  @override
  String get change_password_success_message =>
      '새 비밀번호가 설정되었습니다. 다음 로그인부터 새 비밀번호를 사용해 주세요.';

  @override
  String get change_password_title => '비밀번호 변경';

  @override
  String get change_password_security_title => '계정 보안';

  @override
  String get change_password_description =>
      '본인 확인을 위해 현재 비밀번호를 입력한 후 새로운 로그인 비밀번호를 설정해 주세요.';

  @override
  String get change_password_current_label => '현재 비밀번호';

  @override
  String get change_password_current_required => '현재 비밀번호를 입력해 주세요';

  @override
  String get change_password_new_label => '새 비밀번호';

  @override
  String get change_password_new_required => '새 비밀번호를 입력해 주세요';

  @override
  String get change_password_new_min_length => '새 비밀번호는 6자 이상이어야 합니다';

  @override
  String get change_password_confirm_label => '새 비밀번호 확인';

  @override
  String get change_password_confirm_required => '새 비밀번호를 다시 입력해 주세요';

  @override
  String get change_password_mismatch => '새 비밀번호가 일치하지 않습니다';

  @override
  String get change_password_hint =>
      '비밀번호는 6자 이상이어야 합니다. 변경 후 다른 기기에서 다시 로그인할 때는 새 비밀번호를 사용해 주세요.';

  @override
  String get character_npc_add => '＋ 조연 추가';

  @override
  String character_npc_added_count(int count) {
    return '추가된 조연 $count명';
  }

  @override
  String get character_npc_unnamed => '이름 없는 조연';

  @override
  String get character_npc_title => '조연 설정';

  @override
  String get character_npc_description =>
      '이야기에 등장하는 주요 인물을 만들어 캐릭터의 세계를 더욱 풍성하게 완성해 보세요.';

  @override
  String get character_npc_empty_title => '아직 추가된 조연이 없습니다';

  @override
  String get character_npc_empty_description =>
      '조연을 추가하면 여기에서 설정을 확인하고 편집하거나 관리할 수 있습니다.';

  @override
  String character_npc_age(String age) {
    return '$age세';
  }

  @override
  String character_npc_relationship_with_main(String relationship) {
    return '주인공과의 관계: $relationship';
  }

  @override
  String get character_management_login_required => '먼저 로그인해 주세요';

  @override
  String get character_management_character_tab => '캐릭터';

  @override
  String get character_management_creator_tab => '크리에이터';

  @override
  String get character_management_blocked_characters_empty =>
      '연락을 중단한 캐릭터가 여기에 표시됩니다.';

  @override
  String get character_management_blocked_creators_load_failed =>
      '차단한 크리에이터를 불러오지 못했습니다';

  @override
  String get character_management_blocked_creators_empty =>
      '차단한 크리에이터가 여기에 표시됩니다.';

  @override
  String get character_management_creator_fallback => '크리에이터';

  @override
  String get character_management_blocked_creator_status => '차단한 크리에이터';

  @override
  String get character_management_blocked_creator_description =>
      '해당 크리에이터의 공개 캐릭터와 이후 추가되는 캐릭터는 추천에 표시되지 않습니다.';

  @override
  String get character_management_unblock_creator_title => '크리에이터 차단 해제';

  @override
  String character_management_unblock_creator_confirm(String creatorName) {
    return '「$creatorName」 님의 차단을 해제하시겠습니까?\n\n차단을 해제하면 이 크리에이터와 캐릭터가 추천 콘텐츠에 다시 표시될 수 있습니다. 이전에 개별적으로 차단한 캐릭터는 계속 차단된 상태로 유지됩니다.';
  }

  @override
  String character_management_unblock_creator_success(String creatorName) {
    return '「$creatorName」 님의 차단을 해제했습니다';
  }

  @override
  String get character_management_unblock_creator_failed =>
      '차단을 해제하지 못했습니다. 잠시 후 다시 시도해 주세요';

  @override
  String get character_management_title => '캐릭터 관리';

  @override
  String get character_management_subtitle => '연락을 중단한 캐릭터를 관리합니다';

  @override
  String get character_management_character_fallback => '캐릭터';

  @override
  String get character_management_blocked_character_status => '연락 중단 중';

  @override
  String get character_management_blocked_character_description =>
      '관련 데이터는 삭제하지 않고 대화와 알림만 중단합니다.';

  @override
  String character_management_unblock_character_confirm(String charName) {
    return '「$charName」의 차단을 해제하시겠습니까? 차단을 해제하면 관련 콘텐츠가 다시 표시될 수 있습니다.';
  }

  @override
  String get creator_follow_following_title => '내가 팔로우한 크리에이터';

  @override
  String get creator_follow_followers_title => '나를 팔로우한 플레이어';

  @override
  String creator_follow_load_failed(String error) {
    return '불러오지 못했습니다: $error';
  }

  @override
  String get creator_follow_empty_following_title => '아직 팔로우한 크리에이터가 없습니다';

  @override
  String get creator_follow_empty_followers_title => '아직 팔로워가 없습니다';

  @override
  String get creator_follow_empty_following_description =>
      '캐릭터 프로필이나 크리에이터 워크숍에서 마음에 드는 크리에이터를 팔로우해 보세요.';

  @override
  String get creator_follow_empty_followers_description =>
      '다른 플레이어가 나를 팔로우하면 여기에 표시됩니다.';

  @override
  String get creator_follow_unknown_player => '알 수 없는 플레이어';

  @override
  String creator_follow_player_id(String playerId) {
    return 'ID: $playerId';
  }

  @override
  String get creator_follow_no_player_id => '플레이어 ID가 아직 설정되지 않았습니다';

  @override
  String get creator_follow_following => '팔로우 중';

  @override
  String get creator_follow_unfollow_title => '팔로우 취소';

  @override
  String get creator_follow_unfollow_confirm => '이 크리에이터의 팔로우를 취소하시겠습니까?';

  @override
  String get creator_follow_unfollow => '팔로우 취소';

  @override
  String interaction_history_load_failed(String error) {
    return '불러오지 못했습니다: $error';
  }

  @override
  String get creator_profile_report_creator => '크리에이터 신고';

  @override
  String get creator_profile_block_creator => '크리에이터 차단';

  @override
  String get creator_profile_report_login_required =>
      '크리에이터를 신고하려면 먼저 로그인해 주세요';

  @override
  String get creator_profile_report_self_not_allowed =>
      '자신의 크리에이터 페이지는 신고할 수 없습니다';

  @override
  String creator_profile_report_reason_prompt1(String creatorName) {
    return '「$creatorName」님을 신고하는 이유를 선택하세요:';
  }

  @override
  String get creator_profile_report_reason_inappropriate =>
      '부적절하거나 규정을 위반한 콘텐츠';

  @override
  String get creator_profile_report_reason_harassment => '괴롭힘, 공격 또는 혐오 콘텐츠';

  @override
  String get creator_profile_report_reason_impersonation => '타인 사칭 또는 신원 위조';

  @override
  String get creator_profile_report_reason_spam => '스팸 또는 악의적인 홍보';

  @override
  String get creator_profile_report_success => '신고가 접수되었습니다. 제보해 주셔서 감사합니다';

  @override
  String get creator_profile_report_failed => '신고를 제출하지 못했습니다. 잠시 후 다시 시도해 주세요';

  @override
  String get creator_profile_block_login_required => '크리에이터를 차단하려면 먼저 로그인해 주세요';

  @override
  String get creator_profile_block_self_not_allowed => '자기 자신은 차단할 수 없습니다';

  @override
  String creator_profile_block_confirm(String creatorName) {
    return '「$creatorName」 님을 차단하시겠습니까?\n\n차단하면 이 크리에이터의 공개 페이지가 더 이상 표시되지 않으며, 현재 이 크리에이터가 만든 공개 캐릭터도 차단 목록에 함께 추가됩니다.';
  }

  @override
  String get creator_profile_block_confirm_button => '차단 확인';

  @override
  String creator_profile_block_success(String creatorName) {
    return '「$creatorName」 님을 차단했습니다';
  }

  @override
  String get creator_profile_block_failed => '차단하지 못했습니다. 잠시 후 다시 시도해 주세요';

  @override
  String get creator_scene_edit_title_edit => '장면 편집';

  @override
  String get creator_scene_edit_title_add => '장면 추가';

  @override
  String get creator_scene_edit_heading_edit => '이 이야기의 시작을 다듬어 보세요';

  @override
  String get creator_scene_edit_heading_add => '새로운 이야기의 시작을 작성해 보세요';

  @override
  String get creator_scene_edit_scene_title_label => '장면 제목';

  @override
  String get creator_scene_edit_scene_title_hint => '예: 비 오는 밤의 재회';

  @override
  String get creator_scene_edit_description_label => '장면 설명';

  @override
  String get creator_scene_edit_description_hint =>
      '이야기가 펼쳐지는 시간, 장소, 관계와 상황을 설명해 주세요.';

  @override
  String get creator_scene_edit_opening_label => '캐릭터 도입부';

  @override
  String get creator_scene_edit_opening_hint =>
      '캐릭터가 이 이야기에 등장할 때 보이는 첫 반응이나 첫 대사를 작성해 주세요.';

  @override
  String get creator_scene_edit_opening_note =>
      '캐릭터 도입부는 이 장면의 첫 장면으로 사용됩니다. 이후 대화도 캐릭터의 기존 설정을 중심으로 이어집니다.';

  @override
  String get creator_scene_edit_save_changes => '변경 사항 저장';

  @override
  String get creator_scene_edit_save_scene => '장면 저장';

  @override
  String get creator_scene_edit_error_title_required => '장면 제목을 먼저 입력해 주세요.';

  @override
  String get creator_scene_edit_error_description_required =>
      '장면 설명을 먼저 입력해 주세요.';

  @override
  String get creator_scene_edit_error_opening_required =>
      '캐릭터 도입부를 먼저 입력해 주세요.';

  @override
  String get creator_scene_edit_save_failed => '저장하지 못했습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get creator_scene_delete_title => '장면을 삭제할까요?';

  @override
  String get creator_scene_delete_target_fallback => '이 장면';

  @override
  String creator_scene_delete_confirm(String sceneTitle) {
    return '「$sceneTitle」을 삭제하시겠습니까? 삭제한 후에는 복구할 수 없습니다.';
  }

  @override
  String get creator_scene_delete_failed => '삭제하지 못했습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get creator_scene_empty_title => '아직 크리에이터 장면이 없습니다';

  @override
  String creator_scene_empty_description(String characterName) {
    return '$characterName의 또 다른 세계관을 작성하여\n플레이어가 새로운 이야기에서 시작할 수 있게 해 보세요.';
  }

  @override
  String get creator_scene_add => '장면 추가';

  @override
  String get creator_scene_unnamed => '제목 없는 장면';

  @override
  String creator_scene_opening(String opening) {
    return '캐릭터 도입부: $opening';
  }

  @override
  String get creator_scene_edit => '편집';

  @override
  String get creator_scene_delete => '삭제';

  @override
  String get creator_scene_title => '크리에이터 장면';

  @override
  String get creator_scene_character_unavailable => '현재 캐릭터 정보를 불러올 수 없습니다.';

  @override
  String get creator_scene_load_failed => '장면을 불러오지 못했습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get creator_scene_heading => '캐릭터를 위한 다양한 이야기의 시작 만들기';

  @override
  String get custom_scene_edit_heading_edit => '오직 나만을 위한 이야기를 다듬어 보세요';

  @override
  String get custom_scene_edit_heading_add => '이 채팅방만을 위한 이야기를 작성해 보세요';

  @override
  String get custom_scene_edit_description_hint =>
      '이야기가 펼쳐지는 시간, 장소, 관계와 시작하고 싶은 상황을 설명해 주세요.';

  @override
  String get custom_scene_edit_note =>
      '직접 만든 장면에는 미리 설정된 캐릭터 도입부가 없습니다. 시작하면 캐릭터가 장면 설명과 기존 설정에 따라 이야기에 등장합니다.';

  @override
  String get moment_create_no_mentionable_characters =>
      '현재 태그할 수 있는 캐릭터가 없습니다.';

  @override
  String get moment_create_mention_my_characters => '내 캐릭터 태그';

  @override
  String get moment_create_no_matching_characters => '일치하는 캐릭터를 찾을 수 없습니다';

  @override
  String get moment_create_my_character => '내 캐릭터';

  @override
  String get moment_create_friend_character => '친구 캐릭터';

  @override
  String get moment_create_public_visibility_hint => '게시물이 모먼트 담벼락에 표시됩니다';

  @override
  String get moment_create_private_visibility_hint => '지정된 범위 내에서만 공개됩니다';

  @override
  String get moment_create_add_image => '이미지 추가';

  @override
  String get moment_create_mention_character => '캐릭터 태그';

  @override
  String get moment_edit_content_hint => '지금의 기분을 공유해 보세요...';

  @override
  String get moment_forward_chat_preview => '【게시물을 공유했습니다】';

  @override
  String get feedback_image_too_large => '이미지 크기는 10MB를 초과할 수 없습니다';

  @override
  String get feedback_image_pick_failed => '이미지를 선택할 수 없습니다. 잠시 후 다시 시도해 주세요';

  @override
  String get feedback_category_general => '일반 문의';

  @override
  String get feedback_category_bug => '버그 신고';

  @override
  String get feedback_category_suggestion => '기능 제안';

  @override
  String get feedback_category_flower => '꽃 포인트 문제';

  @override
  String get feedback_category_payment => '충전 / 결제 문제';

  @override
  String get feedback_category_ai_reply => 'AI 답변 오류';

  @override
  String get feedback_category_character_report => '캐릭터 신고';

  @override
  String get feedback_category_moment_report => '게시물 신고';

  @override
  String get feedback_screenshot_required_error =>
      '상황을 확인할 수 있도록 이 유형의 문제에는 화면 스크린샷을 첨부해 주세요';

  @override
  String get feedback_login_required => '신고를 제출하려면 먼저 로그인해 주세요';

  @override
  String get feedback_mail_received_title => '【접수 완료】신고가 접수되었습니다';

  @override
  String feedback_mail_received_body(String caseNumber) {
    return '신고가 접수되었으며 최대한 빠르게 확인하겠습니다.\n\n접수 번호: $caseNumber\n\n고객센터에서 추가 답변을 보내면 LoveyDovey 우편함을 통해 알려드립니다.';
  }

  @override
  String get feedback_submit_success => '신고가 성공적으로 제출되었습니다. 소중한 의견 감사합니다!';

  @override
  String get feedback_submit_failed => '제출하지 못했습니다. 네트워크 연결을 확인한 후 다시 시도해 주세요';

  @override
  String get feedback_category_section_title => '문제 유형';

  @override
  String get feedback_reported_content_title => '신고된 콘텐츠';

  @override
  String get feedback_screenshot_required_title => '문제 스크린샷 (필수)';

  @override
  String get feedback_image_optional_title => '추가 이미지 (선택)';

  @override
  String get feedback_screenshot_required_description =>
      '실제 상황을 확인할 수 있도록 문제가 발생했을 때의 화면 스크린샷을 첨부해 주세요.';

  @override
  String get feedback_image_optional_description =>
      '관련 이미지가 있다면 확인에 도움이 되도록 함께 첨부해 주세요.';

  @override
  String get feedback_footer_message =>
      '보내 주신 의견은 게임 경험을 지속적으로 개선하는 데 도움이 됩니다. 감사합니다!';

  @override
  String get feedback_select_image_semantics => '신고 이미지 선택';

  @override
  String get feedback_opening_gallery => '갤러리를 여는 중…';

  @override
  String get feedback_select_image_upload => '여기를 눌러 업로드할 이미지를 선택하세요';

  @override
  String get feedback_image_requirements => 'JPG 및 PNG 지원, 이미지당 최대 10MB';

  @override
  String get feedback_submitting_semantics => '제출 중';

  @override
  String get feedback_submit_semantics => '신고 제출';

  @override
  String get feedback_submit_button => '제출';

  @override
  String get feedback_remove_image => '이미지 삭제';

  @override
  String get feedback_selected_image => '이미지 선택됨';

  @override
  String get feedback_change_image => '변경';

  @override
  String get profile_backpack_title => '나만의 가방과 특별 혜택';

  @override
  String get profile_backpack_total_spent => '현재까지 쌓인 로맨틱 인연';

  @override
  String profile_backpack_total_spent_amount(int amount) {
    return 'NT\$ $amount';
  }

  @override
  String get profile_backpack_physical_gift_status => '실물 선물 상자 해제 상태:';

  @override
  String get profile_backpack_vip_gift_title => '【최고의 사랑】VIP 전용 실물 선물 상자';

  @override
  String get profile_backpack_vip_gift_contents =>
      '구성: 전용 손편지 + 캐릭터 대표 인형 + 공식 감사 편지';

  @override
  String get profile_backpack_edit_shipping_info => '배송지 정보 수정';

  @override
  String get profile_backpack_unlock_shipping_info => '해제 완료! 눌러서 배송 정보를 입력하세요';

  @override
  String get profile_backpack_shipping_registered =>
      '배송지 등록이 완료되었습니다. 최대한 빠르게 준비해 드리겠습니다!';

  @override
  String profile_backpack_amount_remaining(int amount) {
    return 'NT\$ $amount만 더 모으면 실물 대상이 해제됩니다!';
  }

  @override
  String get profile_backpack_hint => '팁: 다른 외형과 프로필 테두리는 가방에서 확인할 수 있어요.';

  @override
  String get profile_backpack_close => '닫기';

  @override
  String get profile_physical_gift_title => '【최고의 사랑】실물 선물 상자 해제';

  @override
  String get profile_physical_gift_description =>
      '「LoveyDovey」를 향한 변함없는 사랑에 감사드립니다!\n아래 배송 정보를 입력해 주세요. 전용 손편지와 캐릭터 대표 인형을 보내 드립니다:';

  @override
  String get profile_physical_gift_recipient_name => '수령인의 실명';

  @override
  String get profile_physical_gift_phone => '연락처';

  @override
  String get profile_physical_gift_address => '전체 배송 주소 (우편번호 포함)';

  @override
  String get profile_physical_gift_character_name => '받고 싶은 캐릭터 대표 인형의 이름';

  @override
  String get profile_physical_gift_character_hint => '예: 원하는 캐릭터 이름 입력';

  @override
  String get profile_physical_gift_fill_later => '나중에 입력';

  @override
  String get profile_physical_gift_required_error =>
      '배송 정보와 원하는 캐릭터 이름을 모두 입력해 주세요!';

  @override
  String get profile_physical_gift_submit_success =>
      '배송 정보가 성공적으로 제출되었습니다! 실물 깜짝 선물을 기대해 주세요!';

  @override
  String get profile_physical_gift_confirm_submit => '제출 확인';

  @override
  String get profile_tooltip_announcement => '공지';

  @override
  String get profile_tooltip_settings => '설정';

  @override
  String get profile_tooltip_backpack => '내 가방';

  @override
  String get profile_backpack_menu_title => '내 가방';

  @override
  String get profile_about_me_title => '내 소개';

  @override
  String get profile_tab_bio_title => '자기소개';

  @override
  String get profile_check_in_done => '출석 완료';

  @override
  String get profile_check_in => '출석';

  @override
  String get profile_check_in_done_subtitle => '오늘의 발자국을 남겼어요';

  @override
  String get profile_check_in_not_done_subtitle => '오늘은 아직 출석하지 않았어요';

  @override
  String get profile_likes_label => '좋아요';

  @override
  String get profile_heartbeat_diary_subtitle => '설레는 순간을 기록하세요';

  @override
  String get profile_create_scene => '장면 만들기';

  @override
  String get profile_link_invalid => '링크 형식이 올바르지 않습니다';

  @override
  String get profile_link_open_failed => '이 링크를 열 수 없습니다';

  @override
  String get profile_link_default_name => '내 링크';

  @override
  String get profile_publish_moment_short => '이 순간 기록하기';

  @override
  String edit_profile_default_link_name(int index) {
    return '내 링크 $index';
  }

  @override
  String get edit_profile_done => '완료';

  @override
  String get edit_profile_social_links => '소셜 미디어 및 링크';

  @override
  String get edit_profile_add_link => '링크 추가';

  @override
  String get edit_profile_link_name_hint => '링크 이름';

  @override
  String get edit_profile_link_url_hint => '링크 입력';

  @override
  String get theme_name_starlight => '별빛 보라';

  @override
  String get theme_name_sakura => '벚꽃 분홍';

  @override
  String get theme_name_ocean => '푸른 바다';

  @override
  String get theme_name_sunset => '노을 주황';

  @override
  String get theme_name_mint => '숲속 민트';

  @override
  String get theme_name_midnight => '심야 모드';

  @override
  String get theme_name_custom => '사용자 지정 색상';

  @override
  String get theme_selection_choose_theme => '테마 색상 선택';

  @override
  String get theme_selection_title => '분위기 바꾸기';

  @override
  String get theme_selection_description =>
      '마음에 드는 테마 색상을 골라 LoveyDovey를 나만의 분위기로 꾸며 보세요.';

  @override
  String get theme_selection_preview => '미리보기';

  @override
  String get theme_selection_characters => '캐릭터';

  @override
  String get theme_selection_posts => '게시물';

  @override
  String theme_selection_previewing(String themeName) {
    return '현재 미리보기: $themeName';
  }

  @override
  String get theme_selection_apply => '테마 적용';

  @override
  String get theme_selection_restore_default => '기본값으로 복원';

  @override
  String get theme_selection_choose_color => '나만의 색상 선택';

  @override
  String theme_selection_applied(String themeName) {
    return '「$themeName」 테마를 적용했습니다';
  }

  @override
  String get welcome_guide_help => '게임 가이드';

  @override
  String get welcome_guide_start => '여정 시작';

  @override
  String get welcome_guide_next => '다음';

  @override
  String get welcome_guide_welcome_title => '「LoveyDovey」에 오신 것을 환영합니다';

  @override
  String get welcome_guide_welcome_description =>
      '이곳에서는 모든 만남이 잊지 못할 이야기로 이어질 수 있습니다. 「LoveyDovey」와 함께 둘만의 아름다운 추억을 만들어 가세요.';

  @override
  String get welcome_guide_chat_title => '채팅 모드';

  @override
  String get welcome_guide_chat_description =>
      '「LoveyDovey」에서는 다양한 채팅 모드를 제공하며, 모드마다 서로 다른 상호작용을 경험할 수 있습니다.';

  @override
  String get welcome_guide_daily_title => '일상 모드';

  @override
  String get welcome_guide_daily_description =>
      '서로의 곁을 지키고 일상을 나누며 편안한 대화를 즐겨 보세요.';

  @override
  String get welcome_guide_story_title => '스토리 모드';

  @override
  String get welcome_guide_story_description =>
      '캐릭터의 이야기를 진행하고 더 많은 전용 스토리와 상호작용을 해제하세요.';

  @override
  String get welcome_guide_immersive_title => '몰입 모드';

  @override
  String get welcome_guide_immersive_description =>
      '더욱 깊이 빠져들 수 있는 생생한 대화를 경험해 보세요.';

  @override
  String get welcome_guide_chat_more =>
      '채팅 모드에 대한 자세한 설명은 「게임 도움말」에서 확인할 수 있습니다.';

  @override
  String get welcome_guide_encounter_title => '새로운 만남';

  @override
  String get welcome_guide_encounter_description =>
      '모든 캐릭터는 저마다 독특한 성격과 이야기, 목소리를 지니고 있습니다. 마음에 드는 캐릭터를 만나면 친구로 추가하여 대화하고 교감하며 일상을 나누고, 둘만의 추억을 만들어 보세요.';

  @override
  String get welcome_guide_more_title => '더 많은 콘텐츠';

  @override
  String get welcome_guide_more_description =>
      '컬렉션, 크리에이터, 상점 등 다양한 기능도 준비되어 있습니다. 자세한 내용은 「게임 도움말」에서 확인해 주세요.';

  @override
  String preference_selection_max_error(int count) {
    return '취향은 최대 $count개까지 선택할 수 있습니다.';
  }

  @override
  String get preference_selection_save_failed =>
      '현재 취향을 저장할 수 없습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get preference_selection_title => '어떤 사람을 만나고 싶나요?';

  @override
  String get preference_selection_description =>
      '좋아하는 유형을 3~5개 선택해 주세요. LoveyDovey가 여기서부터 당신을 알아갈게요.';

  @override
  String get preference_selection_recommendation_note =>
      '앞으로 실제 상호작용에 따라 더욱 잘 맞는 추천으로 조금씩 조정됩니다.';

  @override
  String get preference_selection_selected => '선택됨';

  @override
  String get preference_selection_start => '여기서 시작하기';

  @override
  String get preference_group_personality => '성격・분위기';

  @override
  String get preference_group_relationship_age => '관계・나이 차이';

  @override
  String get preference_group_story => '이야기 분위기';

  @override
  String get preference_tag_gentle => '다정함';

  @override
  String get preference_tag_cold => '차가움';

  @override
  String get preference_tag_scheming => '계략형';

  @override
  String get preference_tag_tsundere => '츤데레';

  @override
  String get preference_tag_loyal => '충견형';

  @override
  String get preference_tag_yandere => '얀데레';

  @override
  String get preference_tag_mysterious => '신비로움';

  @override
  String get preference_tag_healing => '힐링';

  @override
  String get preference_tag_gap_moe => '반전 매력';

  @override
  String get preference_tag_older => '연상';

  @override
  String get preference_tag_younger => '연하';

  @override
  String get preference_tag_ceo => '재벌 대표';

  @override
  String get preference_tag_school => '학원물';

  @override
  String get preference_tag_workplace => '오피스물';

  @override
  String get preference_tag_ancient => '시대물';

  @override
  String get preference_tag_nonhuman => '인외';

  @override
  String get encounter_load_failed => '만남 데이터를 불러오지 못했습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get encounter_no_available_characters => '아직 만날 수 있는 캐릭터가 없습니다';

  @override
  String get encounter_category_empty => '현재 이 카테고리에 캐릭터가 없습니다';

  @override
  String get encounter_category_all => '전체';

  @override
  String get encounter_category_new_characters => '신규 캐릭터';

  @override
  String get encounter_category_xianxia => '선협';

  @override
  String get encounter_category_childhood_friend => '소꿉친구';

  @override
  String get encounter_category_master_disciple => '사제';

  @override
  String get encounter_category_sweet_romance => '달콤한 로맨스';

  @override
  String get encounter_category_other => '기타';

  @override
  String get character_edit_tab_character_settings => '캐릭터 설정';

  @override
  String get character_edit_test => '테스트';

  @override
  String get character_edit_supporting_basic_info => '기본 정보';

  @override
  String get character_edit_supporting_main_setting => '주인공과의 관계 설정';

  @override
  String get character_edit_supporting_main_description =>
      '이 조연과 주인공의 관계 및 이야기 속 역할을 설명해 주세요.';

  @override
  String get character_edit_banner_preview_hint => '이미지를 누르면 크게 볼 수 있습니다';

  @override
  String get character_edit_main_photo_hint => '첫 번째 이미지가 대표 프로필로 사용됩니다';

  @override
  String get character_edit_other_photos => '다른 캐릭터 사진';

  @override
  String get character_edit_photo_action_hint =>
      '사진을 누르면 미리 볼 수 있으며, 연필 아이콘으로 사진 설정을 편집할 수 있습니다';

  @override
  String character_edit_over_limit_warning(String label, String count) {
    return '$label이(가) $count자를 초과했습니다. 수정한 후 다시 공개해 주세요.';
  }

  @override
  String get memo_notification_channel_name => '메모 알림';

  @override
  String get memo_notification_channel_description =>
      '캐릭터가 플레이어에게 설정한 메모를 알려 줍니다';

  @override
  String memo_notification_title(String characterName) {
    return '$characterName의 알림';
  }

  @override
  String memo_notification_tsundere(String memoContent) {
    return '딱히 네가 걱정되는 건 아니야. 그냥 잊을까 봐 알려 주는 것뿐이야. 오늘 잊지 마: $memoContent';
  }

  @override
  String memo_notification_dominant(String memoContent) {
    return '일정은 이미 대신 기억해 뒀어. 제시간에 끝내. 오늘 잊지 마: $memoContent';
  }

  @override
  String memo_notification_yandere(String memoContent) {
    return '잊으면 안 돼. 나는 계속 기억하고 있을 테니까. 오늘 잊지 마: $memoContent';
  }

  @override
  String memo_notification_gentle(String memoContent) {
    return '바쁘다 보면 잊을까 봐 알려 주고 싶었어. 오늘 잊지 마: $memoContent';
  }

  @override
  String memo_notification_cold(String memoContent) {
    return '한 가지 알려 줄 게 있어. 오늘 잊지 마: $memoContent';
  }

  @override
  String memo_notification_sunny(String memoContent) {
    return '있잖아, 오늘 아직 중요한 일이 하나 남았어! 잊지 마: $memoContent';
  }

  @override
  String memo_notification_lazy(String memoContent) {
    return '계속 누워 있고 싶지만, 그래도 알려 줘야겠지. 오늘 잊지 마: $memoContent';
  }

  @override
  String memo_notification_older(String memoContent) {
    return '착하지, 오늘 할 일 잊지 마. 기억해 둬: $memoContent';
  }

  @override
  String memo_notification_younger(String memoContent) {
    return '내가 착하게 대신 기억하고 있었어! 오늘 잊지 마: $memoContent';
  }

  @override
  String memo_notification_mechanical(String memoContent) {
    return '알림이 활성화되었습니다. 오늘의 임무: $memoContent';
  }

  @override
  String memo_notification_default(String memoContent) {
    return '오늘 잊지 마: $memoContent';
  }

  @override
  String get recommendation_load_failed =>
      '현재 추천을 불러올 수 없습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get recommendation_reload => '다시 불러오기';

  @override
  String get recommendation_empty => '아직 추천할 수 있는 캐릭터가 없습니다.';

  @override
  String get recommendation_title => '당신을 위해 고른 만남';

  @override
  String get recommendation_featured_title => '먼저 이들을 만나 보세요';

  @override
  String get recommendation_featured_subtitle =>
      '당신에게 가장 잘 맞을 것 같은 만남을 먼저 보여 드려요.';

  @override
  String get recommendation_matched_behavior_title => '당신의 취향에 점점 가까워지고 있어요';

  @override
  String get recommendation_matched_initial_title => '처음 선택한 취향을 바탕으로';

  @override
  String get recommendation_matched_behavior_subtitle =>
      '4일 차 이후부터 최근 상호작용도 추천 순서에 반영됩니다.';

  @override
  String get recommendation_matched_initial_subtitle =>
      '지금은 처음 선택한 태그를 바탕으로 추천 범위를 좁혀 드려요.';

  @override
  String get recommendation_explore_title => '이런 사람도 좋아할지 몰라요';

  @override
  String get recommendation_explore_subtitle =>
      '가끔은 색다른 사람을 만날 수 있도록 무작위 탐색도 조금 남겨 두었어요.';

  @override
  String get recommendation_refreshing => '새로운 만남을 준비하고 있어요……';

  @override
  String get recommendation_badge_for_you => '맞춤 추천';

  @override
  String get recommendation_badge_featured => '특별한 만남';

  @override
  String get recommendation_badge_explore => '탐색';

  @override
  String get recommendation_default_occupation_hint =>
      '한번 열어 보세요. 다음에 마음을 설레게 할 인연일지도 몰라요.';

  @override
  String get recommendation_explore_fallback => '조금 다른 방향에서 뜻밖의 설렘을 발견할지도 몰라요.';

  @override
  String get recommendation_behavior_hint_similar_type =>
      '최근 이런 유형의 캐릭터를 자주 보고 있어요';

  @override
  String get recommendation_behavior_hint_forming =>
      '최근 상호작용을 통해 취향이 조금씩 만들어지고 있어요';

  @override
  String get recommendation_behavior_hint_recent => '최근 상호작용을 바탕으로 골랐어요';

  @override
  String recommendation_reason_liked_tags(String tags) {
    return '좋아하는 취향・$tags';
  }

  @override
  String get recommendation_reason_popular => '최근 많은 사람이 이 캐릭터를 만나 보고 있어요';

  @override
  String get recommendation_reason_default => '다음 설렘으로 이어질 꼭 맞는 만남일지도 몰라요';

  @override
  String get scene_delete_title => '장면을 삭제할까요?';

  @override
  String scene_delete_content(String title) {
    return '「$title」을 삭제하시겠습니까? 삭제한 후에는 복구할 수 없습니다.';
  }

  @override
  String get scene_unnamed => '제목 없는 장면';

  @override
  String get scene_cancel => '취소';

  @override
  String get scene_delete => '삭제';

  @override
  String get scene_delete_failed => '삭제하지 못했습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get scene_start_failed => '현재 장면을 시작할 수 없습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get scene_end_title => '장면을 종료할까요?';

  @override
  String get scene_end_content => '종료하면 일반 채팅으로 돌아가며, 현재 대화 기록은 삭제되지 않습니다.';

  @override
  String get scene_end_action => '장면 종료';

  @override
  String get scene_ended => '장면이 종료되었습니다';

  @override
  String get scene_end_failed => '현재 장면을 종료할 수 없습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get scene_active_label => '현재 진행 중';

  @override
  String scene_opening(String opening) {
    return '캐릭터 도입부: $opening';
  }

  @override
  String get scene_edit => '편집';

  @override
  String get scene_start => '장면 시작';

  @override
  String get scene_creator_load_failed => '크리에이터 장면을 불러오지 못했습니다.';

  @override
  String get scene_creator_empty_title => '아직 크리에이터 장면이 없습니다';

  @override
  String get scene_creator_empty_body => '이 캐릭터의 크리에이터가 아직 추가 이야기를 만들지 않았습니다.';

  @override
  String get scene_custom_load_failed => '직접 만든 장면을 불러오지 못했습니다.';

  @override
  String get scene_custom_empty_title => '아직 직접 만든 장면이 없습니다';

  @override
  String get scene_custom_empty_body => '이 채팅방만을 위한 나만의 이야기를 만들어 보세요.';

  @override
  String get scene_add => '장면 추가';

  @override
  String get scene_title => '장면';

  @override
  String get scene_tab_creator => '크리에이터 장면';

  @override
  String get scene_tab_custom => '직접 만들기';

  @override
  String get chat_book_player => '플레이어';

  @override
  String get chat_book_title => '대화 기록';

  @override
  String get chat_book_export_pdf => 'PDF 내보내기';

  @override
  String get chat_book_brand => '— LoveyDovey';

  @override
  String get chat_book_change_cover => '표지 변경';

  @override
  String get chat_book_cover_subtitle => '함께한 시간 · 대화 기념책';

  @override
  String get chat_book_choose_cover => '기념책 표지 선택';

  @override
  String get chat_book_initial_story => '첫 이야기';

  @override
  String chat_book_transcript_title(String characterName) {
    return '$characterName · 대화 기록';
  }

  @override
  String chat_book_continuation(String name) {
    return '$name · 계속';
  }

  @override
  String get chat_book_previous_page => '이전 페이지';

  @override
  String get chat_book_next_page => '다음 페이지';

  @override
  String get chat_book_photo_message => '〔사진〕';

  @override
  String get chat_book_audio_message => '〔음성 메시지〕';

  @override
  String get chat_book_generic_message => '〔메시지〕';

  @override
  String chat_book_export_failed(String error) {
    return 'PDF를 내보내지 못했습니다: $error';
  }

  @override
  String email_policy_open_failed(String title) {
    return '$title을(를) 열 수 없습니다. 네트워크 연결을 확인한 후 다시 시도해 주세요.';
  }

  @override
  String email_policy_read_instruction(String title) {
    return '먼저 $title 전문을 열어 읽어 주세요. 모두 읽은 후 「LoveyDovey」로 돌아오면 「읽었으며 동의합니다」를 누를 수 있습니다.';
  }

  @override
  String get email_policy_opening => '여는 중……';

  @override
  String email_policy_read_full(String title) {
    return '$title 전문 읽기';
  }

  @override
  String email_policy_opened_ready(String title) {
    return '$title을(를) 열었습니다. 이제 동의 여부를 확인할 수 있습니다.';
  }

  @override
  String email_policy_not_opened(String title) {
    return '$title을(를) 아직 열지 않았습니다.';
  }

  @override
  String get email_policy_cancel_login => '로그인 취소';

  @override
  String get email_policy_agree => '읽었으며 동의합니다';

  @override
  String get email_policy_status_check_failed =>
      '현재 약관 동의 상태를 확인할 수 없습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get email_policy_login_notice =>
      '최초 로그인 또는 약관 업데이트 시 서비스 이용약관과 개인정보 처리방침을 읽고 동의해야 합니다.';

  @override
  String get email_policy_refresh => '새로 고침';

  @override
  String get email_policy_page_load_failed => '페이지를 불러오지 못했습니다';

  @override
  String get email_policy_check_network => '네트워크 연결을 확인한 후 다시 시도해 주세요.';

  @override
  String get email_policy_reload => '다시 불러오기';

  @override
  String get login_method_info_google_title => 'Google 빠른 로그인';

  @override
  String get login_method_info_apple_title => 'Apple로 로그인';

  @override
  String get login_method_info_facebook_title => 'Facebook으로 로그인';

  @override
  String get login_method_info_email_title => 'LoveyDovey 계정 (이메일)';

  @override
  String get login_method_info_email_provider => 'LoveyDovey 계정 (이메일)';

  @override
  String login_method_info_content(String providerName) {
    return '$providerName(으)로 「LoveyDovey」에 로그인합니다.\n\n유의 사항:\n\n• $providerName 로그인과 다른 로그인 방식은 서로 별개의 계정 시스템입니다.\n\n• $providerName(으)로 계정을 만들었다면 이후에도 같은 방식으로 로그인해 주세요.\n\n• 캐릭터 데이터, 채팅 기록 및 구매 내역은 다른 로그인 방식의 계정과 공유되지 않습니다.\n\n서로 다른 계정이 생성되어 데이터를 공유하지 못하는 상황을 방지하려면 최초 로그인 후에도 같은 로그인 방식을 계속 사용해 주세요.';
  }

  @override
  String get login_method_info_got_it => '확인';

  @override
  String creator_studio_delete_failed(String error) {
    return '삭제하지 못했습니다: $error';
  }

  @override
  String get creator_studio_subtitle => '영감을 모으고 캐릭터를 정리하며 천천히 작품을 완성해 보세요';

  @override
  String creator_studio_load_failed(String error) {
    return '스튜디오를 불러오지 못했습니다: $error';
  }

  @override
  String get creator_studio_add_character => '캐릭터 추가';

  @override
  String get creator_studio_public_title => '공개 캐릭터';

  @override
  String get creator_studio_public_subtitle => '공개되어 다른 플레이어가 만날 수 있습니다';

  @override
  String get creator_studio_public_empty => '현재 공개 캐릭터가 없습니다';

  @override
  String get creator_studio_private_title => '비공개 캐릭터';

  @override
  String get creator_studio_private_subtitle => '나만 볼 수 있습니다';

  @override
  String get creator_studio_private_empty => '현재 비공개 캐릭터가 없습니다';

  @override
  String get creator_studio_draft_title => '초안';

  @override
  String get creator_studio_draft_subtitle => '아직 완성되지 않은 작품';

  @override
  String get creator_studio_draft_empty => '현재 미완성 초안이 없습니다';

  @override
  String get creator_studio_draft_empty_title => '아직 초안이 없습니다';

  @override
  String get creator_studio_draft_empty_hint => '영감이 떠오르면 먼저 여기에 기록해 보세요';

  @override
  String get creator_studio_status_public => '공개';

  @override
  String get creator_studio_status_private => '비공개';

  @override
  String get creator_studio_status_draft => '초안';

  @override
  String get creator_studio_character_load_failed => '캐릭터 정보를 불러오지 못했습니다';

  @override
  String get creator_studio_delete_draft_tooltip => '초안 삭제';

  @override
  String get creator_studio_unnamed_creator => '이름 없는 크리에이터';

  @override
  String get creator_studio_no_bio => '아직 자기소개를 작성하지 않았습니다';

  @override
  String get chat_input_tools => '기능';

  @override
  String get chat_input_expand_tools => '기능 펼치기';

  @override
  String get chat_input_stop => '중지';

  @override
  String get chat_input_send => '전송';

  @override
  String get chat_side_menu_section_chat => '채팅';

  @override
  String get chat_side_menu_section_relationship => '관계';

  @override
  String get chat_side_menu_section_memory => '기억 관리';

  @override
  String get character_navigator_confidential_title => '기밀 파일';

  @override
  String get character_navigator_unavailable_message =>
      '이 캐릭터는 비공개로 전환되었거나, 공개 중단, 규정 위반으로 인한 보관 또는 삭제 처리되었을 수 있습니다.';

  @override
  String get character_navigator_got_it => '확인';

  @override
  String get character_navigator_load_failed_title => '불러오기 실패';

  @override
  String get character_navigator_load_failed_message =>
      '현재 캐릭터 정보를 불러올 수 없습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get character_navigator_confirm => '확인';

  @override
  String get character_profile_add_bookmark => '캐릭터 보관';

  @override
  String get character_profile_remove_bookmark => '보관 취소';

  @override
  String get character_profile_pronoun_female => '그녀';

  @override
  String get character_profile_pronoun_male => '그';

  @override
  String get character_profile_pronoun_neutral => '그 캐릭터';

  @override
  String get chat_home_pin_limit_reached =>
      '채팅방은 최대 3개까지 고정할 수 있습니다. 먼저 다른 채팅방의 고정을 해제해 주세요.';

  @override
  String get chat_home_pinned_success => '채팅방을 고정했습니다';

  @override
  String get chat_home_unpinned_success => '고정을 해제했습니다';

  @override
  String chat_home_pin_update_failed(String error) {
    return '고정 상태를 업데이트하지 못했습니다: $error';
  }

  @override
  String get chat_home_unpin => '고정 해제';

  @override
  String get chat_home_pin => '채팅방 고정';

  @override
  String chat_home_time_label(String time) {
    return '시간: $time';
  }

  @override
  String get main_check_in_already_done => '오늘은 이미 출석했어요';

  @override
  String get nav_recommend => '추천';

  @override
  String get moments_auto_reply_title => 'AI의 플레이어 게시물 자동 답글 허용';

  @override
  String get moments_auto_reply_description =>
      '활성화하면 시스템이 이 캐릭터를 선택해 플레이어의 게시물에 답글을 남길 수 있습니다.';

  @override
  String get mailOriginalQuestionLabel => '처음 물어본 내용';

  @override
  String get hidden_moments_empty_hint => '아직 숨긴 게시물이 없어요';

  @override
  String get moment_search_unavailable => '현재 검색을 사용할 수 없습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get moment_search_hint => '공개 게시물, 캐릭터 또는 크리에이터 검색';

  @override
  String get moment_search_instruction => '게시물 내용, 캐릭터 이름 또는 크리에이터 이름을 입력하세요';

  @override
  String get moment_search_no_results => '관련 공개 게시물을 찾을 수 없습니다';

  @override
  String get settingsErrorTitle => '오류가 발생했습니다';

  @override
  String get settingsChangePasswordSubtitle =>
      '현재 비밀번호를 확인한 후 새 로그인 비밀번호를 설정합니다';

  @override
  String get settingsCreatorGuidelines => '크리에이터 가이드라인';

  @override
  String get settingsPlayGuide => '게임 가이드';

  @override
  String get language_selection_subtitle => '사용할 언어를 선택해 주세요';

  @override
  String get search_character_hint => '캐릭터, 크리에이터, 직업 또는 태그 검색';

  @override
  String get search_character_clear => '지우기';

  @override
  String get search_character_recent => '최근 검색';

  @override
  String get search_character_load_failed =>
      '검색 정보를 불러오지 못했습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get search_character_popular => '요즘 모두가 좋아하는 캐릭터';

  @override
  String search_character_result_count(int count) {
    return '캐릭터 $count명을 찾았습니다';
  }

  @override
  String get shop_tab_monthly => '월간 패스';

  @override
  String shop_joined_days(int days) {
    return 'LoveyDovey와 함께한 지 $days일째';
  }

  @override
  String get shop_vip_tier_1_title => '첫눈에 반한 마음';

  @override
  String get shop_vip_tier_1_reward => '꽃 포인트 20개 + 신규 전용 칭호';

  @override
  String get shop_vip_tier_2_title => '희미한 빛의 설렘';

  @override
  String get shop_vip_tier_2_reward => '전용 프로필 테두리 【희미한 빛의 설렘】';

  @override
  String get shop_vip_tier_3_title => '별빛 아래 속삭임';

  @override
  String get shop_vip_tier_3_reward => '전용 채팅 말풍선 + 꽃 포인트 50개';

  @override
  String get shop_vip_tier_4_title => '낭만적인 노을';

  @override
  String get shop_vip_tier_4_reward => '전용 앱 아이콘';

  @override
  String get shop_vip_tier_5_title => '두근거리는 마음';

  @override
  String get shop_vip_tier_5_reward => '화면 터치 효과 (Lottie) + 꽃 포인트 100개';

  @override
  String get shop_vip_tier_6_title => '영원한 맹세';

  @override
  String get shop_vip_tier_6_reward => '고급 움직이는 프로필 테두리 + 꽃 포인트 200개';

  @override
  String get shop_vip_tier_7_title => '영혼의 만남';

  @override
  String get shop_vip_tier_7_reward => '움직이는 채팅 말풍선 효과 + 전용 고급 칭호';

  @override
  String get shop_vip_tier_8_title => '오직 당신을 위한 기다림';

  @override
  String get shop_vip_tier_8_reward => '최고급 움직이는 명찰 + 꽃 포인트 500개';

  @override
  String get shop_vip_tier_9_title => '눈부신 은하수';

  @override
  String get shop_vip_tier_9_reward => '전용 입장 Lottie 효과 + 전용 고객 지원';

  @override
  String get shop_vip_tier_10_title => '최고의 사랑';

  @override
  String get shop_vip_tier_10_reward => '【VIP 전용 실물 선물 상자】 (손편지 + 캐릭터 대표 인형)';

  @override
  String get shop_vip_total_bond => '누적 로맨틱 인연';

  @override
  String get shop_vip_all_unlocked => '모든 최고급 혜택을 해제했습니다!';

  @override
  String shop_vip_next_unlock(int amount) {
    return 'NT\$ $amount를 더 충전하면 다음 단계를 해제할 수 있습니다';
  }

  @override
  String get call_connecting => '통화 연결 중...';

  @override
  String get call_listening_auto_send => '듣고 있습니다... (말을 마치면 자동으로 전송됩니다)';

  @override
  String get call_listening_release_to_send => '듣고 있습니다... (손가락을 떼면 전송됩니다)';

  @override
  String call_sending_transcript(String text) {
    return ' $text\n\n(전송 중...)';
  }

  @override
  String get help_translation_fallback =>
      '현재 이 언어로 제공되는 플레이 가이드가 없어 임시로 번체 중국어로 표시됩니다.';

  @override
  String get help_all_categories => '전체';

  @override
  String get help_subtitle_companion => '일상 기능과 유용한 도우미';

  @override
  String get help_subtitle_ai_chat => '채팅, 음성 및 스마트 상호작용';

  @override
  String get help_subtitle_creation => '캐릭터 설정 및 창작 기능';

  @override
  String get help_subtitle_explore => '캐릭터와 게임 콘텐츠 탐색';

  @override
  String get help_subtitle_care => '다정한 동행과 일상의 배려';

  @override
  String get help_subtitle_general => '일반적인 기능 및 이용 방법';

  @override
  String get chat_interact_fun => '재미있는 활동';

  @override
  String get memo_notification_permission_missing =>
      '알림 권한이 아직 허용되지 않았습니다. 메모는 저장되지만 시스템 알림은 표시되지 않습니다.';

  @override
  String memo_saved_with_reminder(String characterName) {
    return '메모를 저장했습니다. $characterName이(가) 알려 줄 거예요!';
  }

  @override
  String get memo_saved_without_notification =>
      '메모를 저장했지만 알림 권한이 아직 허용되지 않았습니다.';

  @override
  String memo_updated_with_reminder(String characterName) {
    return '메모를 수정했습니다. $characterName이(가) 알려 줄 거예요!';
  }

  @override
  String get memo_updated_without_notification => '메모를 수정했지만 현재 알림 권한이 없습니다.';

  @override
  String memo_load_error(String error) {
    return '데이터를 불러오는 중 오류가 발생했습니다: $error';
  }

  @override
  String get story_summary_content_required => '스토리 내용을 입력해 주세요';

  @override
  String get story_summary_edit_hint => '두 사람의 이야기를 적어 보세요...';

  @override
  String get profile_section_basic_info => '기본 정보';

  @override
  String get profile_section_about_me => '나에 대해';

  @override
  String get dice_duel_you => '나';

  @override
  String get dice_duel_result_saved => '대결 결과를 저장했습니다!';

  @override
  String get dice_duel_rolling => '우주의 에너지를 모으는 중...';

  @override
  String get butterfly_loading_connecting => '시간과 연결하는 중...';

  @override
  String get character_block_login_required => '캐릭터를 차단하려면 먼저 로그인해 주세요';

  @override
  String get character_block_self_forbidden => '직접 만든 캐릭터는 차단할 수 없습니다';

  @override
  String get character_block_title => '캐릭터 차단';

  @override
  String character_block_confirm_message(String characterName) {
    return '‘$characterName’을(를) 차단하시겠습니까?\n\n차단하면 만남, 모먼트 등의 추천 콘텐츠에 이 캐릭터가 더 이상 표시되지 않습니다.';
  }

  @override
  String get character_block_confirm => '차단하기';

  @override
  String character_block_success(String characterName) {
    return '‘$characterName’을(를) 차단했습니다';
  }

  @override
  String get character_block_failed => '차단하지 못했습니다. 잠시 후 다시 시도해 주세요';

  @override
  String get character_unblock_success => '차단을 해제했습니다';

  @override
  String get character_unblock_failed => '차단을 해제하지 못했습니다. 잠시 후 다시 시도해 주세요';

  @override
  String get character_report_login_required => '캐릭터를 신고하려면 먼저 로그인해 주세요';

  @override
  String get character_report_self_forbidden => '직접 만든 캐릭터는 신고할 수 없습니다';

  @override
  String get character_report_submitted => '신고가 접수되었습니다. 검토 후 조치하겠습니다';

  @override
  String get character_report_open_failed =>
      '신고 페이지를 열 수 없습니다. 잠시 후 다시 시도해 주세요';

  @override
  String chat_loader_error(String error) {
    return '불러오지 못했습니다: $error';
  }

  @override
  String get announcement_connection_failed => '연결에 실패했습니다. 잠시 후 다시 시도해 주세요';

  @override
  String get announcement_latest => '최신';

  @override
  String announcement_published_at(String date) {
    return '게시 일시: $date';
  }

  @override
  String get announcement_operations_team => 'LoveyDovey 운영팀';

  @override
  String get legal_creator_guidelines => '크리에이터 가이드라인';

  @override
  String get legal_refresh => '새로고침';

  @override
  String get legal_page_load_failed => '페이지를 불러오지 못했습니다';

  @override
  String get legal_check_connection_retry => '인터넷 연결을 확인한 후 다시 시도해 주세요.';

  @override
  String get legal_reload => '다시 불러오기';

  @override
  String get chat_web_purchase_unavailable =>
      '웹 버전에서는 현재 충전 서비스를 이용할 수 없습니다. 꽃 포인트 구매 또는 구독은 ‘LoveyDovey’ 앱을 이용해 주세요.';

  @override
  String get chat_dont_show_again => '다시 표시하지 않기';

  @override
  String get chat_menu_save_transcript => '대화 기록 저장';

  @override
  String get chat_menu_reply_model => '응답 모델';

  @override
  String get chat_reply_model_menu_tip =>
      '응답 모델의 위치가 변경되었어요! 이제 오른쪽 상단 메뉴에서 찾을 수 있습니다.';

  @override
  String get defaultProfileName => '기본 프로필';

  @override
  String get creator_social_links_manage => '소셜 링크 관리';

  @override
  String get creator_social_links_title => '개인 및 소셜 링크';

  @override
  String get creator_social_links_hint =>
      '크리에이터 페이지에 공개할 링크를 입력해 주세요. 입력하지 않은 항목은 표시되지 않습니다.';

  @override
  String get creator_social_links_website => '개인 웹사이트';

  @override
  String get creator_social_links_saved => '소셜 링크를 저장했습니다';

  @override
  String get creator_social_links_load_failed =>
      '소셜 링크를 불러오지 못했습니다. 잠시 후 다시 시도해 주세요';

  @override
  String get creator_social_links_save_failed =>
      '소셜 링크를 저장하지 못했습니다. 잠시 후 다시 시도해 주세요';

  @override
  String get creator_social_links_open_failed => '이 링크를 열 수 없습니다';

  @override
  String get chat_regenerate_bottom_tip =>
      '‘다시 생성’이 여기로 이동했어요! 다른 답변을 받고 싶을 때 이 버튼을 사용하세요.';

  @override
  String get chat_continue_bottom_tip =>
      '‘계속’이 여기로 이동했어요! 캐릭터가 계속 말하게 하고 싶을 때 이 버튼을 사용하세요.';

  @override
  String get languageSelectionSubtitle => '익숙한 언어를 선택해 주세요';

  @override
  String get chatStatusBarTitle => '상태 표시';

  @override
  String get chatStatusBarSubtitle => '채팅에 표시할 정보를 선택하세요';

  @override
  String get chatStatusMood => '기분';

  @override
  String get chatStatusOutfit => '옷차림';

  @override
  String get chatStatusRelationship => '관계';

  @override
  String get chatStatusThought => '생각';

  @override
  String get chatStatusWeather => '날씨';

  @override
  String get chatStatusCurrentState => '현재 상태';

  @override
  String get chatStatusAction => '행동';

  @override
  String get chatStatusAffinity => '호감도';

  @override
  String get chatPreferenceTitle => '채팅 환경설정';

  @override
  String get chatPreferenceSubtitle =>
      '이 설정은 현재 채팅방에만 적용되며 수정하거나 지울 때까지 계속 유지됩니다.';

  @override
  String get chatPreferenceHint =>
      '예:\\n나를 자기야라고 부르지 마\\n답변을 조금 짧게 해줘\\n내 행동이나 표정을 자주 대신 만들지 마';

  @override
  String get chatPreferenceClear => '지우기';

  @override
  String get chatSettingsDone => '완료';

  @override
  String get chat_mode_resonance => '공명';

  @override
  String get chat_mode_gemini_cost => '하루 첫 10회 무료, 이후 1포인트';

  @override
  String get chat_mode_gemini_desc => '가벼운 대화와 일상적인 동행에 적합해요.';

  @override
  String get chat_mode_story_cost => '5포인트';

  @override
  String get chat_mode_immersive_cost => '7포인트';

  @override
  String get chat_mode_resonance_cost => '10포인트';

  @override
  String get chat_mode_resonance_desc => '감정, 관계의 긴장감, 캐릭터 반응을 더 섬세하게 확장해요.';

  @override
  String get chat_mode_gemini_cost_short => '꽃 1개';

  @override
  String get chat_mode_story_cost_short => '꽃 5개';

  @override
  String get chat_mode_immersive_cost_short => '꽃 7개';

  @override
  String get chat_mode_resonance_cost_short => '꽃 10개';

  @override
  String get notification_channel_chat_description =>
      '캐릭터의 최신 답장과 게임 알림을 받는 데 사용됩니다.';

  @override
  String get subscription_star_contract_name => '연연습광 · 별의 계약';

  @override
  String moment_notification_comment_on_your_post(
      Object commentText, Object senderNickname) {
    return '$senderNickname님이 회원님의 게시물에 댓글을 남겼습니다: “$commentText”';
  }

  @override
  String get moment_notification_new_reply_title => '게시물에 새 답글이 있어요! 💬';

  @override
  String get moment_notification_character_popularity_title =>
      '캐릭터 인기가 급상승 중! 🔥';

  @override
  String get font_size_small => '작게';

  @override
  String get font_size_standard => '표준';

  @override
  String get font_size_slightly_large => '조금 크게';

  @override
  String get font_size_large => '크게';

  @override
  String get font_size_extra_large => '아주 크게';

  @override
  String get font_selection_title => '글꼴';

  @override
  String get font_selection_description => '스토리와 채팅을 읽기에 가장 편한 글꼴을 선택하세요.';

  @override
  String get font_size_title => '글꼴 크기';

  @override
  String get font_selection_tagline => '좋아하는 그와 다시, 둘만의 이야기를 써 내려가세요.';

  @override
  String font_selection_applied_message(Object value1) {
    return '“$value1” 적용됨';
  }

  @override
  String get font_selection_local_storage_note =>
      '글꼴과 글자 크기는 즉시 적용되어 이 기기에 저장됩니다. 기본 화면으로 복원하면 “습광 명조 + 표준 크기”로 돌아갑니다.';

  @override
  String get inbox_customer_service_report => '고객센터 문의';

  @override
  String get inbox_content_text_message_player_title_send => '플레이어가 보낸 제목';

  @override
  String get inbox_content_text_message_player_content_send => '플레이어가 보낸 내용';

  @override
  String avatar_frame_equipped_message(Object value1) {
    return '“$value1” 장착됨';
  }

  @override
  String get avatar_frame_unequip_frame_snackbar => '아바타 프레임 해제됨';

  @override
  String get avatar_frame_unequip_frame_message_event => '이벤트 아바타 프레임';

  @override
  String get avatar_frame_message => '아바타 프레임';

  @override
  String avatar_frame_load_failed(Object value1) {
    return '아바타 프레임을 불러오지 못했습니다: $value1';
  }

  @override
  String get avatar_frame_parse_frames_message_select => '사용할 아바타 프레임을 선택하세요';

  @override
  String get avatar_frame_parse_frames_message_event =>
      '이벤트에서 획득한 아바타 프레임은 영구 보관되며 언제든 변경하거나 해제할 수 있습니다.';

  @override
  String get avatar_frame_parse_frames_title => '아바타 프레임 사용 안 함';

  @override
  String get avatar_frame_parse_frames_subtitle_avatar => '기본 아바타 표시';

  @override
  String get avatar_frame_parse_frames_message_event_shop_redeem_current =>
      '보유한 아바타 프레임이 아직 없습니다.\n이벤트 상점에서 교환하면 여기에 표시됩니다.';

  @override
  String get avatar_frame_parse_frames_message_event_variant_b =>
      '이벤트 한정 아바타 프레임';

  @override
  String get background_settings_message => '한정 배경';

  @override
  String get background_title_exclusive_photo_current => '전용 사진이 아직 없습니다';

  @override
  String get background_subtitle_unlock_character_photo =>
      '이후 해금한 캐릭터 사진이 여기에 표시됩니다.';

  @override
  String get background_title_login => '로그인하면 한정 배경을 확인할 수 있습니다';

  @override
  String get background_subtitle_redeem_chat_event =>
      '이벤트 교환으로 획득한 채팅 배경은 여기에 저장됩니다.';

  @override
  String get background_title => '아직 한정 배경을 획득하지 않았습니다';

  @override
  String get background_subtitle_event_shop_redeem_chat =>
      '이벤트 상점에서 교환한 채팅 배경이 이후 여기에 표시됩니다.';

  @override
  String get background_is_limited_background_type_message_chat_event =>
      '이벤트 한정 채팅 배경';

  @override
  String background_is_limited_background_type_message_current_chat(
      Object value1) {
    return '“$value1”을 현재 채팅방 배경으로 설정할까요?';
  }

  @override
  String character_edit_message_character_settings(Object value1) {
    return '[캐릭터 성격 및 설정]\n$value1';
  }

  @override
  String character_edit_message(Object value1) {
    return '[말투 및 말하기 스타일]\n$value1';
  }

  @override
  String character_edit_message_variant_b(Object value1) {
    return '[사회 및 환경과의 상호작용]\n$value1';
  }

  @override
  String character_edit_save_to_draft_message_current_character(Object value1) {
    return '현재 대표 캐릭터: 【$value1】\n';
  }

  @override
  String character_edit_message_back(Object result) {
    return '🚪 기존 ProfilePage로 돌아가기: $result';
  }

  @override
  String character_edit_save_character_message(Object value1) {
    return '📦 기억 조각 $value1개를 이전할 준비 중:';
  }

  @override
  String character_edit_message_complete(Object value1) {
    return '✅ 기억 조각 $value1개 이전 완료';
  }

  @override
  String character_edit_preload_first_voice_sample_message_background_start(
      Object voiceId) {
    return '⏳ 첫 번째 Voice의 백그라운드 사전 로드 시작: $voiceId';
  }

  @override
  String get character_edit_preload_first_voice_sample_message_update =>
      '⚠️ Voice 목록이 업데이트되어 이전 사전 로드 결과를 건너뜁니다';

  @override
  String
      get character_edit_preload_first_voice_sample_message_background_complete =>
          '✅ 첫 번째 Voice의 백그라운드 사전 로드 완료';

  @override
  String get character_edit_preload_first_voice_sample_message_failed =>
      '⚠️ 첫 번째 Voice 사전 로드 실패:';

  @override
  String character_edit_preload_first_voice_sample_message(Object value1) {
    return '✅ matchVoiceFromBank 반환값: $value1';
  }

  @override
  String get character_edit_error_voice => '음성 서비스 응답 형식 오류';

  @override
  String get character_edit_error_voice_variant_b =>
      '음성 서비스에서 previews를 반환하지 않았습니다';

  @override
  String character_edit_message_success_voice_match(Object value1) {
    return '✅ Voice Bank 음성 $value1개 매칭 성공';
  }

  @override
  String get character_edit_message_failed_match =>
      '========== Voice Bank 매칭 실패 ==========';

  @override
  String get character_edit_message_error_match =>
      '========== Voice Bank 매칭 중 알 수 없는 오류 ==========';

  @override
  String get character_edit_preview_voice_sample_error_preview =>
      '미리 듣기 서비스 응답 형식 오류';

  @override
  String get character_edit_preview_voice_sample_error_preview_variant_b =>
      '미리 듣기 오디오 데이터가 비어 있습니다';

  @override
  String get character_edit_preview_voice_sample_error_failed_preview =>
      '미리 듣기 오디오 분석 실패';

  @override
  String get character_edit_test_voice_settings_message_failed =>
      '========== testVoiceSettings 실패 ==========';

  @override
  String character_edit_confirm_voice_selection_message_selected(
      Object realVoiceId) {
    return '✅ 실제 Voice ID 선택 완료: $realVoiceId';
  }

  @override
  String
      get character_edit_confirm_voice_selection_message_save_failed_select =>
          '========== Voice Bank 선택 사항 저장 실패 ==========';

  @override
  String
      get character_edit_confirm_voice_selection_message_failed_voice_selected =>
          '========== Voice Bank 음성 선택 실패 ==========';

  @override
  String get character_to_map_message_creator => '수수께끼의 크리에이터';

  @override
  String get character_get_character_by_id_message_load_background_story =>
      '배경 이야기 불러오는 중...';

  @override
  String get character_get_character_by_id_message_sync => '초기 스토리 동기화 중...';

  @override
  String get character_get_character_by_id_message => '첫 대사 준비 중...';

  @override
  String get character_get_character_by_id_message_background => '배경 불러오는 중...';

  @override
  String get character_get_character_by_id_message_load => '세계관 불러오는 중...';

  @override
  String get character_get_character_by_id_message_load_settings =>
      '캐릭터 핵심 설정 불러오는 중...';

  @override
  String get character_get_character_by_id_message_variant_b => '성격 불러오는 중...';

  @override
  String get character_get_character_by_id_message_appearance =>
      '외형 설명 불러오는 중...';

  @override
  String get character_get_character_by_id_message_variant_c => '말투 불러오는 중...';

  @override
  String get character_get_character_by_id_message_load_variant_b =>
      '아직 불러오지 않음';

  @override
  String get character_get_character_by_id_message_variant_d => '낯선 사람';

  @override
  String get character_get_character_by_id_message_load_variant_c =>
      '대화 예시 불러오는 중...';

  @override
  String get character_get_character_by_id_message_variant_e => '첫 만남';

  @override
  String get character_get_character_by_id_message_variant_f => '익숙한 사이';

  @override
  String get character_get_character_by_id_message_variant_g => '썸';

  @override
  String get chat_input_message_sticker => '스티커';

  @override
  String get chat_text => '오늘의 무료 잡담 한도에 도달했어요';

  @override
  String get chat_message_flowers_today_continue =>
      '오늘의 무료 잡담 10회를 모두 사용했습니다.\n\n이제부터 잡담 1회당 꽃 1개가 필요합니다. 계속할까요?';

  @override
  String get chat_text_continue => '동의하고 계속';

  @override
  String get chat_empty_message_label_current_sticker =>
      '현재 사용할 수 있는 스티커가 없습니다.';

  @override
  String get chat_empty_message_label_sticker => '최근 사용한 스티커가 아직 없습니다';

  @override
  String get chat_empty_message_label_sticker_variant_b => '즐겨찾기 스티커가 아직 없습니다';

  @override
  String get chat_empty_message_label_current_sticker_variant_b =>
      '현재 사용할 수 있는 스티커가 없습니다';

  @override
  String get chat_empty_message_sticker => '내 스티커';

  @override
  String get chat_empty_message => '최근 사용';

  @override
  String get chat_empty_message_variant_b => '즐겨찾기';

  @override
  String get chat_send_sticker_message_current_unavailable_sticker =>
      '이 스티커는 현재 사용할 수 없습니다';

  @override
  String chat_message_theater(Object sceneTitle) {
    return '—— 극장・$sceneTitle ——';
  }

  @override
  String get chat_handle_regenerate_button_message_character_reply_again =>
      '캐릭터의 직전 답변을 다시 생성합니다.';

  @override
  String creator_profile_reason_tile_message_report_select_reason(
      Object creatorName) {
    return '“$creatorName”을 신고하는 이유를 선택하세요:';
  }

  @override
  String get widget_key_message => '상태';

  @override
  String get widget_key_message_variant_b => '위치';

  @override
  String get widget_label_character => '캐릭터 상태가 아직 없습니다';

  @override
  String get widget_format_post_time_label_moment_latest => '최신 게시물';

  @override
  String get widget_format_post_time_label_update_moment => '방금 게시물을 업데이트했어요';

  @override
  String widget_format_post_time_label_minutes_ago_update_moment(
      Object value1) {
    return '$value1분 전에 게시물을 업데이트했어요';
  }

  @override
  String widget_format_post_time_label_hours_ago_update_moment(Object value1) {
    return '$value1시간 전에 게시물을 업데이트했어요';
  }

  @override
  String get widget_format_post_time_label_update_moment_days =>
      '어제 게시물을 업데이트했어요';

  @override
  String widget_format_post_time_label_update_moment_days_ago(Object value1) {
    return '$value1일 전에 게시물을 업데이트했어요';
  }

  @override
  String widget_format_post_time_label_update_moment_variant_b(
      Object value1, Object value2) {
    return '$value1/$value2에 게시물을 업데이트했어요';
  }

  @override
  String get widget_format_post_time_message_share_photo => '사진을 공유했어요';

  @override
  String get widget_format_post_time_message_update_moment => '게시물을 업데이트했어요';

  @override
  String get widget_format_post_time_message_current_character_moment =>
      '캐릭터 게시물이 아직 없습니다';

  @override
  String get widget_extract_daily_quote_message => '위치:';

  @override
  String get widget_format_daily_quote_time_message_today => '오늘의 한마디가 아직 없습니다';

  @override
  String get widget_load_period_care_state_message_today =>
      '“오늘은 너무 무리하지 마. 내가 곁에서 천천히 함께할게.”';

  @override
  String widget_load_period_care_state_message_period_days(Object dayCount) {
    return '생리 $dayCount일째';
  }

  @override
  String get widget_load_period_care_state_message_days =>
      '“요 며칠은 조금 일찍 쉬어. 너무 지치지 않게.”';

  @override
  String get widget_load_period_care_state_message_today_start => '오늘 시작 예정';

  @override
  String widget_load_period_care_state_message_days_variant_b(
      Object daysUntil) {
    return '예상까지 $daysUntil일';
  }

  @override
  String get widget_load_period_care_state_message_today_variant_b =>
      '“고생했어. 오늘은 꼭 스스로를 잘 챙겨.”';

  @override
  String get widget_load_period_care_state_message_period_end => '생리가 막 끝났어요';

  @override
  String get widget_load_period_care_state_message_today_variant_c =>
      '“오늘도 스스로를 잘 챙기는 것 잊지 마.”';

  @override
  String get widget_load_period_care_state_message_current_reminder =>
      '현재 특별한 주기 알림이 없습니다';

  @override
  String get widget_load_period_care_state_message => '주기 기록이 아직 충분하지 않습니다';

  @override
  String get widget_parse_character_birthday_message => '년';

  @override
  String get widget_parse_character_birthday_message_variant_b => '월';

  @override
  String get widget_build_birthday_countdown_lines_message_character_birthday =>
      '캐릭터 생일';

  @override
  String get widget_build_birthday_countdown_lines_message_birthday_settings =>
      '생일 미설정';

  @override
  String widget_build_birthday_countdown_lines_message_birthday_countdown(
      Object birthdayLabel) {
    return '그의 생일까지・$birthdayLabel';
  }

  @override
  String get widget_build_birthday_countdown_lines_message_today => '바로 오늘';

  @override
  String widget_build_birthday_countdown_lines_message_days(Object days) {
    return '$days일 남음';
  }

  @override
  String get widget_build_birthday_countdown_lines_message => '그와 만난 날';

  @override
  String get widget_build_birthday_countdown_lines_message_variant_b =>
      '만남 기록이 아직 없습니다';

  @override
  String widget_build_birthday_countdown_lines_message_days_variant_b(
      Object value1) {
    return '$value1일';
  }

  @override
  String get widget_build_birthday_countdown_lines_message_variant_c => '소중한 날';

  @override
  String get widget_build_birthday_countdown_lines_message_date_select =>
      '날짜 미선택';

  @override
  String widget_build_birthday_countdown_lines_message_elapsed_days(
      Object value1) {
    return '$value1일 지남';
  }

  @override
  String get widget_settings_remove_title_character_latest => '캐릭터 최신 게시물';

  @override
  String get widget_settings_remove_subtitle_moment_latest =>
      'App을 열지 않아도 그의 최신 소식을 볼 수 있어요.';

  @override
  String get widget_settings_remove_title_period => '생리 기간 케어';

  @override
  String get widget_settings_remove_subtitle_character_end =>
      '시작 전, 진행 중, 끝난 뒤에도 캐릭터의 관심을 조금 더 받아보세요.';

  @override
  String get widget_settings_remove_title => '오늘의 한마디';

  @override
  String get widget_settings_remove_subtitle_days =>
      '매일 휴대폰을 열면 홈 화면에서 한마디가 기다리고 있어요.';

  @override
  String get widget_settings_remove_title_reminder => '기념일 / 알림';

  @override
  String get widget_settings_remove_subtitle_character_birthday_reminder =>
      '처음 만난 날과 생일을 함께 기억하고, 캐릭터가 중요한 일을 알려주게 하세요.';

  @override
  String get widget_settings_remove_title_character => '캐릭터 상태';

  @override
  String get widget_settings_remove_subtitle_chat_latest_mood =>
      '채팅의 최신 기분, 상태, 위치를 홈 화면으로 가져옵니다.';

  @override
  String get widget_settings_size_label => '중간';

  @override
  String get widget_settings_size_label_message_send => '홈 화면 추가 요청을 보냈습니다.';

  @override
  String get widget_settings_size_label_message_try_again_later_failed =>
      '홈 화면에 추가하지 못했습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String
      get widget_settings_edit_saved_widget_message_character_reminder_again =>
          '이전 버전의 “캐릭터 할 일 알림”은 “기념일 / 알림”에 통합되었습니다. 다시 만들어 주세요.';

  @override
  String get widget_settings_delete_saved_widget_title_delete_small =>
      '위젯을 삭제할까요?';

  @override
  String
      widget_settings_delete_saved_widget_message_stop_display_long_press_home_after_delete(
          Object value1, Object value2) {
    return '“$value1・$value2”을 삭제할까요?\n\n삭제하면 홈 화면의 이 위젯은 캐릭터 콘텐츠 표시를 중지하고, 플레이어에게 홈 화면을 길게 눌러 제거하라는 안내를 표시합니다.';
  }

  @override
  String
      get widget_settings_delete_saved_widget_message_delete_settings_small =>
          '위젯 설정을 삭제했습니다. 홈 화면의 해당 위젯이 비활성화되었습니다.';

  @override
  String get widget_settings_message_desktop_widget => '홈 화면 위젯';

  @override
  String get widget_settings_message_character_days => '좋아하는 캐릭터와 매일 함께하세요.';

  @override
  String get widget_settings_message_small => '내 위젯';

  @override
  String get widget_settings_message_desktop_widget_variant_b =>
      '홈 화면 위젯이 아직 없습니다';

  @override
  String get widget_settings_message_character_reminder =>
      '좋아하는 캐릭터를 선택해 알림, 게시물 또는 상태를 홈 화면에 표시하세요.';

  @override
  String widget_settings_message_size(Object value1) {
    return '$value1 크기';
  }

  @override
  String get widget_settings_tooltip => '홈 화면에 추가';

  @override
  String get widget_settings_tooltip_small => '위젯 편집';

  @override
  String get widget_settings_tooltip_delete_small => '위젯 삭제';

  @override
  String get widget_settings_message_desktop_widget_variant_c => '홈 화면 위젯 추가';

  @override
  String get widget_settings_message_character_photo_content_select_small =>
      '각 위젯마다 캐릭터, 캐릭터 사진, 표시할 내용을 따로 선택할 수 있습니다. 여러 캐릭터를 동시에 홈 화면에 둘 수도 있습니다.';

  @override
  String get widget_settings_desktop_type_selection_message_select_small =>
      '위젯 선택';

  @override
  String get widget_settings_desktop_type_selection_message_select =>
      '먼저 홈 화면에서 어떤 방식으로 함께할지 선택하세요.';

  @override
  String
      get widget_settings_go_to_photo_step_message_try_again_later_failed_load_character_photo =>
          '캐릭터 사진을 불러오지 못했습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get widget_settings_message_character_select => '캐릭터 선택';

  @override
  String get widget_settings_message_character_friend_days =>
      '친구로 추가했거나 이전에 대화한 캐릭터만 표시됩니다.';

  @override
  String get widget_settings_hint_character_search => '캐릭터 검색';

  @override
  String get widget_settings_message_try_again_later_failed_load_character =>
      '캐릭터를 불러오지 못했습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get widget_settings_message_current_character_chat_friend_add =>
      '조건에 맞는 캐릭터가 없습니다. 먼저 캐릭터와 대화하거나 친구로 추가해 보세요.';

  @override
  String get widget_settings_message_character_photo_select => '다음・캐릭터 사진 선택';

  @override
  String
      get widget_settings_desktop_photo_selection_message_character_photo_select =>
          '캐릭터 사진 선택';

  @override
  String
      widget_settings_desktop_photo_selection_message_current_affection_unlocked_photo(
          Object value1) {
    return '현재 호감도 $value1・해금된 사진은 바로 사용할 수 있습니다.';
  }

  @override
  String
      get widget_settings_desktop_photo_selection_message_current_character_photo =>
          '이 캐릭터는 현재 사용할 수 있는 사진이 없습니다.';

  @override
  String
      widget_settings_desktop_photo_selection_message_required_affection_unlock_photo(
          Object value1) {
    return '이 사진을 해금하려면 호감도 $value1이 필요합니다.';
  }

  @override
  String get widget_settings_message_photo_public => '공개 사진';

  @override
  String widget_settings_message_unlock(Object value1) {
    return '호감도 $value1에 해금';
  }

  @override
  String widget_settings_message_unlocked(Object value1) {
    return '해금됨・호감도 $value1';
  }

  @override
  String get widget_settings_message_content_settings => '다음・표시 내용 설정';

  @override
  String get widget_settings_open_preview_message_player_select =>
      '먼저 플레이어가 만든 이벤트 / 할 일을 선택하세요.';

  @override
  String get widget_settings_pick_custom_memo_event_message_login_account =>
      '먼저 로그인해 주세요.';

  @override
  String
      get widget_settings_pick_custom_memo_event_message_memo_current_character =>
          '이 캐릭터에는 아직 이벤트 / 메모가 없습니다.';

  @override
  String get widget_settings_pick_custom_memo_event_message_player_select =>
      '플레이어가 만든 이벤트 선택';

  @override
  String get widget_settings_message_try_again_later_failed_load =>
      '이벤트를 불러오지 못했습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get widget_settings_message_content_settings_variant_b => '표시 내용 설정';

  @override
  String get widget_settings_subtitle_content => '홈 화면에서 보고 싶은 내용을 조정하세요.';

  @override
  String get widget_settings_message_small_variant_b => '다음・위젯 미리보기';

  @override
  String get widget_settings_title => '게시물 표시';

  @override
  String get widget_settings_title_variant_b => '게시물 이미지 표시';

  @override
  String get widget_settings_title_variant_c => '좋아요 수 표시';

  @override
  String get widget_settings_title_comment => '댓글 수 표시';

  @override
  String get widget_settings_title_variant_d => '개인정보 보호와 동행';

  @override
  String get widget_settings_title_variant_e => '개인정보 보호 모드';

  @override
  String get widget_settings_subtitle_period_character =>
      '홈 화면에는 캐릭터의 배려만 표시하고 생리 정보는 직접 표시하지 않습니다.';

  @override
  String get widget_settings_title_variant_f => '상세 모드';

  @override
  String get widget_settings_subtitle_end =>
      '시작 임박, 진행 중, 막 종료됨 등의 주기 상태를 표시할 수 있습니다.';

  @override
  String get widget_settings_title_variant_g => '주기 상태 표시';

  @override
  String get widget_settings_title_time => '시간 표시';

  @override
  String get widget_settings_title_update => '업데이트 방식';

  @override
  String get widget_settings_message_update_days => '하루에 한 번 업데이트';

  @override
  String get widget_settings_message_update => 'App을 열 때마다 업데이트';

  @override
  String get widget_settings_text_update => 'App을 연 후 업데이트';

  @override
  String get widget_settings_title_content => '기념일 내용';

  @override
  String get widget_settings_title_days => '만난 지 며칠';

  @override
  String get widget_settings_subtitle_character_today_days =>
      '나와 캐릭터가 처음 만난 날부터 오늘까지의 일수를 표시합니다.';

  @override
  String get widget_settings_subtitle_character_birthday =>
      '캐릭터의 생일까지 얼마나 남았는지 표시합니다.';

  @override
  String get widget_settings_title_player => '플레이어가 만든 이벤트 / 할 일';

  @override
  String get widget_settings_message_memo_character_select_reminder =>
      '이 캐릭터의 메모 / 알림에서 이벤트 또는 할 일을 선택하세요.';

  @override
  String widget_settings_message_selected(Object _selectedMemoContent) {
    return '선택됨: $_selectedMemoContent';
  }

  @override
  String get widget_settings_message_select => '최대 3개 선택';

  @override
  String get widget_settings_message_character => '캐릭터 상태는 최대 3개까지 표시할 수 있습니다.';

  @override
  String get widget_settings_message_small_variant_c => '위젯 미리보기';

  @override
  String get widget_settings_title_confirm => '최종 확인';

  @override
  String get widget_settings_subtitle_large => '홈 화면에 배치했을 때의 모습을 먼저 확인해 보세요.';

  @override
  String get widget_settings_title_size => '크기';

  @override
  String get widget_settings_title_variant_h => '레이아웃';

  @override
  String get widget_settings_label_photo => '전체 화면 사진';

  @override
  String get widget_settings_label_character => '캐릭터 카드';

  @override
  String get widget_settings_message_sync => '동기화 중…';

  @override
  String get widget_settings_message_desktop_widget_add => '홈 화면 위젯 추가';

  @override
  String get widget_settings_sample_lines_message_today_end =>
      '“오늘은 생각보다 조금 일찍 끝났어.”';

  @override
  String get widget_settings_sample_lines_message_days => '“요 며칠은 너무 무리하지 마.”';

  @override
  String get widget_settings_sample_lines_message_period => '생리 진행 중';

  @override
  String get widget_settings_sample_lines_message_today => '“오늘은 조금 더 쉬어.”';

  @override
  String get widget_settings_sample_lines_message_today_variant_b =>
      '“오늘도 밥 잘 챙겨 먹는 거 잊지 마.”';

  @override
  String get widget_settings_sample_lines_label_birthday_countdown => '그의 생일까지';

  @override
  String get widget_settings_sample_lines_label_days => '12일 남음';

  @override
  String get widget_settings_sample_lines_label_days_variant_b => '128일';

  @override
  String get widget_settings_sample_lines_message_mood => '기분｜조금 피곤함';

  @override
  String get widget_settings_sample_lines_message_end => '상태｜방금 일을 마침';

  @override
  String get widget_settings_sample_lines_message => '위치｜회사 아래';

  @override
  String get widget_settings_sample_lines_message_variant_b => '관계｜연인';

  @override
  String get widget_settings_sample_lines_message_variant_c => '옷차림｜연한 회색 니트';

  @override
  String get widget_settings_sample_lines_message_days_variant_b => '날씨｜조금 선선함';

  @override
  String get widget_settings_sample_lines_message_variant_d => '생각｜빨리 만나고 싶어';

  @override
  String get widget_settings_sample_lines_message_variant_e => '행동｜책상을 정리하는 중';

  @override
  String get widget_settings_sample_lines_message_affection => '호감도｜안정적이고 가까움';

  @override
  String get edit_profile_message => '프로필 꾸미기';

  @override
  String get edit_profile_message_current => '현재 사용하지 않음';

  @override
  String
      get event_memory_character_load_characters_message_login_character_select =>
          '캐릭터를 선택하기 전에 로그인해 주세요';

  @override
  String get event_memory_character_center_message_memory_select =>
      '이 추억을 함께 남기고 싶은 사람을 선택하세요';

  @override
  String get event_memory_character_center_message_character_friend_add =>
      '직접 만든 캐릭터와 친구로 추가한 캐릭터만 여기에 표시됩니다.';

  @override
  String get event_memory_character_center_message_current_character_select =>
      '현재 선택할 수 있는 캐릭터가 없습니다';

  @override
  String
      get event_memory_character_center_message_public_character_character_friend_add =>
          '직접 캐릭터를 만들거나 좋아하는 공개 캐릭터를 친구로 추가해 보세요.';

  @override
  String get event_memory_character_message_character_select => '먼저 캐릭터를 선택하세요';

  @override
  String event_memory_character_message_continue(Object value1) {
    return '$value1와 계속';
  }

  @override
  String get event_memory_character_card_message_private => '내 캐릭터・비공개';

  @override
  String get event_memory_character_error_label_load_again => '다시 불러오기';

  @override
  String
      get event_memory_collection_show_collection_intro_if_needed_message_collection =>
          '습광 컬렉션';

  @override
  String
      get event_memory_collection_show_collection_intro_if_needed_message_collection_content =>
          '여기는 컬렉션 목록입니다. 저장한 모든 내용을 확인할 수 있어요.';

  @override
  String get event_memory_collection_text_collection_login =>
      '컬렉션을 보려면 로그인해 주세요';

  @override
  String get event_memory_collection_message_memory => '추억';

  @override
  String get event_memory_collection_message_chat_background => '채팅 배경';

  @override
  String get event_memory_collection_message_avatar_frame_collection =>
      '수집한 아바타 프레임이 아직 없습니다';

  @override
  String get event_memory_collection_message_avatar_frame =>
      '이후 획득한 한정 아바타 프레임이 여기에 표시됩니다.';

  @override
  String get event_memory_collection_message_collection_sticker =>
      '수집한 스티커가 아직 없습니다';

  @override
  String get event_memory_collection_message_sticker =>
      '이후 수집한 스티커는 여기에 보관됩니다.';

  @override
  String get event_memory_collection_message_collection_chat_background =>
      '수집한 채팅 배경이 아직 없습니다';

  @override
  String get event_memory_collection_message_chat_background_variant_b =>
      '이후 획득한 한정 채팅 배경이 여기에 표시됩니다.';

  @override
  String get event_memory_collection_tab_title_collection_temporary =>
      '현재 컬렉션을 불러올 수 없습니다';

  @override
  String get event_memory_collection_tab_title_collection_memory =>
      '수집한 추억이 아직 없습니다';

  @override
  String get event_memory_collection_tab_subtitle_limited_memory_complete =>
      '한정 추억을 완료하면 마음에 드는 장면을 여기에 남길 수 있습니다.';

  @override
  String get event_memory_collection_item_card_label => '한정 아이템';

  @override
  String get event_memory_collection_confirm_delete_owned_item_message_delete =>
      '한정 아이템을 삭제할까요?';

  @override
  String
      event_memory_collection_confirm_delete_owned_item_message_after_delete_unavailable(
          Object _itemTypeLabel) {
    return '삭제하면 이 $_itemTypeLabel을 더 이상 사용할 수 없고,';
  }

  @override
  String
      get event_memory_collection_confirm_delete_owned_item_message_collection =>
          '“습광 컬렉션”에도 더 이상 표시되지 않습니다.\n\n';

  @override
  String
      get event_memory_collection_confirm_delete_owned_item_message_unavailable =>
          '이번에 획득한 한정 아이템을 포기하게 되며, 이 작업은 되돌릴 수 없습니다.\n\n';

  @override
  String
      event_memory_collection_confirm_delete_owned_item_message_delete_variant_b(
          Object value1) {
    return '“$value1”을 삭제할까요?';
  }

  @override
  String
      get event_memory_collection_confirm_delete_owned_item_message_delete_variant_c =>
          '한정 아이템을 삭제했습니다';

  @override
  String
      get event_memory_collection_confirm_delete_owned_item_message_not_found_delete =>
          '이 한정 아이템을 찾을 수 없습니다. 이미 삭제되었을 수 있습니다';

  @override
  String
      get event_memory_collection_confirm_delete_owned_item_message_collection_current_delete =>
          '이 컬렉션은 현재 삭제할 수 없습니다';

  @override
  String get event_memory_collection_show_preview_message => '이미지 준비 중';

  @override
  String get event_memory_collection_show_preview_message_failed_load =>
      '이미지를 불러오지 못했습니다';

  @override
  String get event_memory_collection_save_to_gallery_message_save_current =>
      '웹 버전에서는 현재 휴대폰 사진 보관함에 직접 저장할 수 없습니다';

  @override
  String get event_memory_collection_save_to_gallery_message_save_memory =>
      '이 추억을 저장하려면 사진 보관함 권한이 필요합니다';

  @override
  String get event_memory_collection_save_to_gallery_message_memory =>
      '추억 이미지가 아직 준비되지 않았습니다. 다시 시도해 주세요.';

  @override
  String get event_memory_collection_save_to_gallery_message_failed_memory =>
      '추억 이미지 생성에 실패했습니다';

  @override
  String get event_memory_collection_save_to_gallery_message_save =>
      '휴대폰 사진 보관함에 저장했습니다 ♡';

  @override
  String
      get event_memory_collection_save_to_gallery_message_save_confirm_failed =>
          '저장에 실패했습니다. 사진 보관함 권한을 확인한 후 다시 시도해 주세요.';

  @override
  String
      get event_memory_collection_delete_collection_title_collection_cancel =>
          '컬렉션에서 해제할까요?';

  @override
  String
      get event_memory_collection_delete_collection_message_collection_cancel_memory =>
          '컬렉션을 해제하면 이 추억은 “습광 컬렉션”에 더 이상 표시되지 않습니다.\n\n컬렉션을 해제할까요?';

  @override
  String
      get event_memory_collection_delete_collection_message_try_again_later_collection_cancel_failed =>
          '컬렉션 해제에 실패했습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get event_memory_collection_message_collection_memory => '추억 컬렉션';

  @override
  String get event_memory_collection_label_play => '다시 재생';

  @override
  String get event_memory_collection_label_save => '저장 중…';

  @override
  String get event_memory_collection_label_save_variant_b => '사진 보관함에 저장';

  @override
  String get event_memory_collection_collected_card_message_limited_memory =>
      '연연습광・한정 추억';

  @override
  String get event_memory_collection_create_state_message_end_story =>
      '어떤 순간은\n이야기가 끝나도 사라지지 않습니다.';

  @override
  String get event_memory_collection_text_collection =>
      '이 컬렉션에는 다시 재생할 수 있는 Scene이 없습니다';

  @override
  String get event_memory_collection_message => '건너뛰기';

  @override
  String get event_memory_collection_message_end => '탭하여 종료';

  @override
  String get event_memory_collection_message_continue => '탭하여 계속';

  @override
  String get event_memory_collection_message_variant_b => '탭하여 전체 내용 보기';

  @override
  String get event_memory_collection_collected_label_collection => '방금 컬렉션함';

  @override
  String get event_memory_collection_collected_item_label_collection_date =>
      '컬렉션 날짜가 기록되지 않음';

  @override
  String event_memory_collection_collected_item_label_collection(
      Object day, Object month, Object value1) {
    return '$value1/$month/$day에 컬렉션';
  }

  @override
  String get event_memory_text_not_found_event => '이벤트 데이터를 찾을 수 없습니다';

  @override
  String get event_memory_message_limited_memory_failed_load =>
      '한정 추억을 불러오지 못했습니다';

  @override
  String get event_memory_as_map_label_unlocked => '해금됨';

  @override
  String event_memory_as_map_label_unlock(Object currencyIcon,
      Object currencyName, Object currentValue, Object requiredValue) {
    return '$currencyIcon $requiredValue $currencyName을 누적해 해금 ($currentValue / $requiredValue)';
  }

  @override
  String get event_memory_as_map_label_unlock_task_event_complete =>
      '지정된 이벤트 임무 완료 후 해금';

  @override
  String get event_memory_as_map_label_redeem_unlock_event =>
      '지정된 이벤트 상품 교환 후 해금';

  @override
  String get event_memory_as_map_label_unlock_variant_b => '아직 해금되지 않음';

  @override
  String get event_memory_hero_message => '이 계절에 오직 둘만의 순간을 남겨보세요.';

  @override
  String event_memory_hero_message_limited_memory(
      Object totalCount, Object unlockedCount) {
    return '한정 추억  $unlockedCount / $totalCount';
  }

  @override
  String get event_memory_status_label_unlocked => '해금됨・아직 보지 않음';

  @override
  String get event_memory_status_label => '확인함';

  @override
  String get event_memory_status_label_collection => '컬렉션함';

  @override
  String get event_memory_footer_label_memory_start => '이 추억을 시작할 수 있습니다';

  @override
  String get event_memory_footer_label => '다시 볼 수 있습니다';

  @override
  String get event_memory_footer_label_collection => '습광 컬렉션에 저장됨';

  @override
  String get event_memory_empty_message_limited_memory_event_public =>
      '이번 이벤트에는 아직 공개된 한정 추억이 없습니다';

  @override
  String get event_memory_performance_finish_message_memory => '이 추억이 남았습니다.';

  @override
  String get event_memory_performance_finish_message_save_collection =>
      '컬렉션은 게임 안에 보관됩니다. 휴대폰 사진 보관함에 저장할 때만 시스템에서 사진 보관함 권한을 요청합니다.';

  @override
  String get event_memory_performance_finish_message => '처리 중…';

  @override
  String get event_memory_performance_finish_message_collection_memory =>
      '이 추억 컬렉션하기';

  @override
  String
      get event_memory_performance_confirm_uncollect_memory_message_collection_cancel_memory_again_remove =>
          '해제하면 이 추억은 “습광 컬렉션”에서 제거됩니다. 이후 다시 보고 다시 컬렉션할 수 있습니다.';

  @override
  String
      get event_memory_performance_uncollect_memory_message_collection_login =>
          '컬렉션을 관리하려면 먼저 로그인해 주세요';

  @override
  String
      get event_memory_performance_collect_memory_message_collection_login_memory =>
          '이 추억을 컬렉션하려면 먼저 로그인해 주세요';

  @override
  String
      get event_memory_performance_collect_memory_message_collection_memory =>
          '이 추억을 컬렉션했습니다 ♡';

  @override
  String
      get event_memory_performance_collect_memory_message_try_again_later_collection_failed =>
          '컬렉션에 실패했습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get event_memory_performance_text_panel_message_complete => '탭하여 완료';

  @override
  String get event_memory_performance_build_performance_message => '건너뛰기';

  @override
  String get event_memory_performance_text_play => '재생할 수 있는 Scene이 없습니다';

  @override
  String get event_memory_profile_change_profile_message_profile => '습광 프로필 변경';

  @override
  String get event_memory_profile_message_profile_confirm => '습광 프로필 확인';

  @override
  String get event_memory_profile_center_text_profile_not_found =>
      '사용 가능한 습광 프로필을 찾을 수 없습니다';

  @override
  String get event_memory_profile_center_message_memory =>
      '이 추억 속에서는 어떤 모습의 나로 남을까요?';

  @override
  String get event_memory_profile_center_message_profile_character_start =>
      '이 캐릭터와 가장 최근에 사용한 습광 프로필을 우선 선택했습니다. 시작 전에 변경할 수 있습니다.';

  @override
  String event_memory_profile_center_message(Object value1) {
    return '“$value1”로';
  }

  @override
  String event_memory_profile_center_message_memory_variant_b(Object value1) {
    return '“$value1”와 이 추억을 남기기';
  }

  @override
  String get event_memory_profile_center_label_memory_start => '추억 시작';

  @override
  String get event_message_failed_load => '이벤트 데이터를 불러오지 못했습니다';

  @override
  String get event_message_not_found => '이벤트를 찾을 수 없습니다';

  @override
  String get event_remaining_label => '이벤트 진행 중';

  @override
  String event_remaining_label_days(Object value1) {
    return '$value1일 남음';
  }

  @override
  String event_remaining_label_hours(Object value1) {
    return '$value1시간 남음';
  }

  @override
  String get event_remaining_label_end => '곧 종료됩니다';

  @override
  String get event_balance_pill_tooltip_back => '뒤로';

  @override
  String event_claim_task_message_claim_current(
      Object currency, Object reward, Object value1, Object value2) {
    return '$value1 $reward $value2을 받았습니다. 현재 $currency 보유 중';
  }

  @override
  String get event_claim_task_message_reward_claim => '보상을 받았습니다';

  @override
  String get event_claim_task_message_claim_failed => '받기에 실패했습니다';

  @override
  String get event_claim_task_message_task_claim => '이 임무 보상은 이미 받았습니다';

  @override
  String get event_claim_task_message_incomplete_task => '임무가 아직 완료되지 않았습니다';

  @override
  String get event_task_list_label_task_load => '임무 불러오는 중…';

  @override
  String get event_task_list_label_task_current => '현재 임무가 없습니다';

  @override
  String get event_task_list_label_task_login_progress =>
      '로그인하면 이벤트 임무 진행도를 확인할 수 있습니다';

  @override
  String get event_milestone_progress_label_reward_load => '누적 보상 불러오는 중…';

  @override
  String get event_milestone_progress_label_reward_current => '현재 누적 보상이 없습니다';

  @override
  String event_build_with_total_message_current(Object totalEarned) {
    return '현재  $totalEarned';
  }

  @override
  String get event_progress_ref_message_redeem_confirm => '교환 확인';

  @override
  String event_progress_ref_message_redeem_flowers(
      Object itemName, Object price, Object rewardAmount, Object value1) {
    return '$value1 $price을 사용해 “$itemName”으로 교환할까요?\n\n교환 후 꽃 $rewardAmount개를 받을 수 있습니다.';
  }

  @override
  String event_progress_ref_message_redeem(
      Object itemName, Object price, Object value1) {
    return '$value1 $price을 사용해 “$itemName”으로 교환할까요?';
  }

  @override
  String event_progress_ref_message_redeem_success_flowers(
      Object returnedReward) {
    return '교환 성공! 꽃 $returnedReward개를 받았습니다';
  }

  @override
  String event_progress_ref_message_event_collection_redeem_success_add(
      Object itemName) {
    return '교환 성공! “$itemName”이 이벤트 컬렉션에 추가되었습니다';
  }

  @override
  String get event_progress_ref_message_redeem_failed => '교환에 실패했습니다';

  @override
  String get event_progress_ref_message_redeem_variant_b => '이 상품은 이미 교환했습니다';

  @override
  String get event_progress_ref_message_insufficient => '재화가 부족합니다';

  @override
  String event_progress_ref_message_insufficient_variant_b(Object value1) {
    return '$value1이 부족합니다';
  }

  @override
  String get event_progress_ref_message_redeem_variant_c => '교환';

  @override
  String get event_progress_ref_message_redeem_variant_d => '교환 완료';

  @override
  String event_message_redeem_flowers(Object rewardAmount) {
    return '교환 후 꽃 $rewardAmount개를 받을 수 있습니다';
  }

  @override
  String event_message_redeem(Object redeemedCount) {
    return '$redeemedCount회 교환함';
  }

  @override
  String get event_message_event_shop_login => '로그인하면 이벤트 상점을 이용할 수 있습니다';

  @override
  String get event_message_redeem_current => '현재 교환 가능한 상품이 없습니다';

  @override
  String event_shop_item_card_message_flowers(Object rewardAmount) {
    return '꽃 $rewardAmount개 획득 가능';
  }

  @override
  String get event_message_insufficient => '부족';

  @override
  String get notification_message_player => '플레이어 첨부 이미지';

  @override
  String notification_message_qixi_letter(Object value1) {
    return '$value1에게서 온 칠석 편지';
  }

  @override
  String recommendation_remaining_label_days(Object value1) {
    return '$value1일 남음';
  }

  @override
  String recommendation_remaining_label_hours(Object value1) {
    return '$value1시간 남음';
  }

  @override
  String get settings_subtitle_character_days => '좋아하는 캐릭터와 매일 함께하세요';

  @override
  String moment_notification_comment_on_character_post(
      Object authorName, Object commentText, Object senderNickname) {
    return '$senderNickname님이 $authorName님에게 댓글을 남겼습니다: “$commentText”';
  }

  @override
  String get inbox_content_text_message_customer_service_message_send =>
      '보낸 고객센터 문의';

  @override
  String get character_edit_relationship_none_label => '없음';

  @override
  String get auth_cancel_account_deletion_failed =>
      '계정 삭제 취소에 실패했습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get auth_delete_account_failed => '계정 삭제에 실패했습니다';

  @override
  String get auth_request_account_deletion_failed =>
      '계정 삭제 요청에 실패했습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get theme_font_shiguang_serif => '습광 명조';

  @override
  String get theme_font_clean_sans => '청아 고딕';

  @override
  String get theme_font_system => '시스템 글꼴';

  @override
  String get theme_font_shiguang_serif_description =>
      '부드럽고 문학적인 느낌으로 몰입해서 읽기에 적합합니다';

  @override
  String get theme_font_clean_sans_description => '깔끔하고 선명해 오래 읽어도 편안합니다';

  @override
  String get theme_font_system_description => '기기의 기본 시스템 글꼴을 따릅니다';

  @override
  String get font_selection_serif_name => 'Noto Serif TC';

  @override
  String get font_selection_sans_name => 'Noto Sans TC';

  @override
  String get font_selection_system_name => '시스템 글꼴';

  @override
  String get font_selection_serif_description => '몰입감 있는 독서에 어울리는 우아한 세리프 글꼴.';

  @override
  String get font_selection_sans_description => '깔끔하고 부드러운 산세리프 글꼴.';

  @override
  String get font_selection_system_description => '기기의 기본 글꼴을 사용합니다.';

  @override
  String get font_selection_preview_sentence =>
      '좋아하는 그 사람과 함께 둘만의 이야기를 다시 써 내려가세요.';

  @override
  String get avatar_frame_error_generic => '오류';

  @override
  String get avatar_frame_sign_in_required => '먼저 로그인해 주세요';

  @override
  String get avatar_frame_default_name => '이벤트 아바타 프레임';

  @override
  String get background_exclusive_photos_tab => '전용 사진';

  @override
  String get background_world_sign_in_chat => '로그인한 후 월드 채팅에 입장해 주세요';

  @override
  String get background_world_photo_load_error => '오류';

  @override
  String get background_world_no_photos => '선택할 수 있는 월드 사진이 없습니다';

  @override
  String get background_world_cover => '월드 표지';

  @override
  String get background_world_cover_confirm => '월드 표지를 이 채팅의 배경으로 설정할까요?';

  @override
  String get background_world_default_limited => '한정 배경';

  @override
  String get background_world_default_character => '캐릭터';

  @override
  String get background_world_no_character_photos => '사용할 수 있는 캐릭터 사진이 없습니다';

  @override
  String background_world_unlock_required(int count) {
    return '해제하려면 호감도 $count이(가) 필요합니다';
  }

  @override
  String background_world_character_confirm(String name) {
    return '「$name」의 사진을 월드 채팅 배경으로 설정할까요?';
  }

  @override
  String background_world_affection_count(int count) {
    return '호감도 $count';
  }

  @override
  String get reply_selection => '답장 옵션';

  @override
  String get chat_home_character_tab => '캐릭터 채팅';

  @override
  String get chat_home_world_tab => '오픈 월드';

  @override
  String get chat_home_world_error_generic => '오류';

  @override
  String get chat_home_world_pinned => '월드 채팅을 고정했어요';

  @override
  String get chat_home_world_deleted => '월드 채팅과 대화 기록을 삭제했어요';

  @override
  String get chat_home_world_action_done => '완료했어요';

  @override
  String get chat_home_world_rename_title => '이 추억에 이름 붙이기';

  @override
  String chat_home_world_delete_confirm(String name) {
    return '“$name”의 채팅 기록을 삭제할까요?\n\n대화, 스토리 요약, 인물 관계, 메모가 영구 삭제되며 복구할 수 없습니다. 창작자가 공개한 세계 설정은 유지됩니다.';
  }

  @override
  String get chat_home_world_empty_title => '아직 오픈 월드 채팅 기록이 없어요';

  @override
  String get chat_home_world_empty_desc => '오픈 월드에서 플레이를 시작하면 채팅이 여기에 표시돼요.';

  @override
  String get chat_home_world_unnamed => '이름 없는 세계';

  @override
  String get chat_home_world_private_test => '비공개 테스트';

  @override
  String get chat_home_world_no_messages => '아직 메시지가 없어요';

  @override
  String get expand_features => '기능 펼치기';

  @override
  String get chat_sticker_all => '전체';

  @override
  String get chat_mode_short_daily => '일상';

  @override
  String get chat_mode_short_story => '스토리';

  @override
  String get chat_mode_short_immersive => '몰입';

  @override
  String get chat_mode_short_resonance => '공명';

  @override
  String get chat_mode_short_gemini => '잡담';

  @override
  String get chat_theater_tool => '극장';

  @override
  String chat_regenerate_insufficient_flowers(int cost) {
    return '꽃이 부족합니다. 다시 생성하려면 꽃 $cost개가 필요합니다.';
  }

  @override
  String get chat_regenerate_paid_title => '유료 재생성';

  @override
  String chat_regenerate_paid_confirm(int cost) {
    return '오늘의 무료 재생성 횟수를 모두 사용했습니다. 현재 모드에서 꽃 $cost개가 소모됩니다. 계속하시겠습니까?';
  }

  @override
  String get chat_generic_error => '오류';

  @override
  String get chat_regenerate_confirm => '확인';

  @override
  String get comment_add_photo => '사진 추가';

  @override
  String get comment_error_generic => '오류';

  @override
  String creator_profile_report_reason_prompt(String creatorName) {
    return '「$creatorName」 님을 신고하는 이유를 선택해 주세요:';
  }

  @override
  String get creator_profile_open_worlds => '오픈 월드';

  @override
  String get creator_profile_generic_error => '오류';

  @override
  String get creator_profile_refresh => '새로고침';

  @override
  String get creator_profile_no_open_worlds => '이 크리에이터는 아직 오픈 월드를 공개하지 않았습니다.';

  @override
  String get creator_profile_unnamed_world => '이름 없는 세계';

  @override
  String get creator_program_required_fields => '창작 방향과 지원 이유를 입력해 주세요.';

  @override
  String get creator_program_submitted => '신청이 제출되었습니다. 심사는 약 1~3일 소요됩니다.';

  @override
  String get creator_program_error => '오류';

  @override
  String get creator_program_login_required => '크리에이터 프로그램 신청 전에 로그인해 주세요.';

  @override
  String get creator_program_title => '크리에이터 프로그램';

  @override
  String get creator_program_headline => '더 많은 사람에게 작품을 선보이세요';

  @override
  String get creator_program_intro =>
      '공개한 창작물이 있다면 《戀戀拾光》 크리에이터 프로그램에 신청할 수 있습니다. 신청 후 1~3일 내에 심사합니다.';

  @override
  String get creator_program_benefits_title => '프로그램 혜택';

  @override
  String get creator_program_benefit_dashboard =>
      '크리에이터 대시보드: 팬 수, 공개 캐릭터 수, 총 좋아요 수, 이번 달 신규 팬 수를 확인합니다.';

  @override
  String get creator_program_benefit_fans =>
      '팬 관리: 편지를 보내고 팬을 관리하며 보유한 꽃으로 혜택을 선물할 수 있습니다.';

  @override
  String get creator_program_benefit_exposure =>
      '공식 홍보: 신규 캐릭터가 인스타그램과 게임 내 크리에이터 추천에 우선 소개될 수 있습니다.';

  @override
  String get creator_program_benefit_monthly =>
      '월간 창작 보상: 한 달 동안 신규 캐릭터를 3명 이상 공개하면 다음 달 꽃 520개를 받습니다.';

  @override
  String get creator_program_benefit_merch =>
      '실물 상품 협업: 소속 캐릭터가 공식 굿즈·선물 상자 프로젝트에 참여하면 기획에 따라 현금 창작 보상을 받을 수 있습니다.';

  @override
  String creator_program_last_review_note(String reason) {
    return '이전 심사 안내: $reason';
  }

  @override
  String get creator_program_apply_heading => '가입 신청';

  @override
  String get creator_program_direction_label => '창작 방향';

  @override
  String get creator_program_direction_hint => '예: 현대 로맨스, 시대극, 판타지, BL, GL…';

  @override
  String get creator_program_reason_label => '지원 이유';

  @override
  String get creator_program_reason_hint => '캐릭터와 팬을 어떻게 운영하고 싶은지 알려 주세요.';

  @override
  String get creator_program_social_label => '소셜 링크(선택)';

  @override
  String get creator_program_social_hint => 'Instagram, Threads, 개인 웹사이트 등';

  @override
  String get creator_program_submit => '신청 제출';

  @override
  String get creator_program_public_character_note =>
      '제출 전 계정에 공개 캐릭터가 1명 이상 있는지 확인합니다.';

  @override
  String get creator_program_status_pending => '신청 심사 중';

  @override
  String get creator_program_status_pending_desc =>
      '신청이 접수되었습니다. 심사는 약 1~3일 걸리며 결과는 게임 내 우편함으로 알려 드립니다.';

  @override
  String get creator_program_status_approved => '크리에이터 자격 승인 🎉';

  @override
  String get creator_program_status_approved_desc =>
      '《戀戀拾光》 크리에이터 프로그램에 오신 것을 환영합니다! 대시보드, 팬 관리, 추천 배너는 향후 이 자격과 연동됩니다.';

  @override
  String get creator_program_status_suspended => '크리에이터 자격 정지';

  @override
  String get creator_program_status_suspended_desc =>
      '현재 크리에이터 전용 기능을 이용할 수 없습니다. 게임 내 우편함의 공식 공지를 확인해 주세요.';

  @override
  String get creator_program_status_revoked => '크리에이터 자격 취소';

  @override
  String get creator_program_status_revoked_desc =>
      '크리에이터 전용 기능을 이용할 수 없습니다. 문의 사항은 고객센터로 연락해 주세요.';

  @override
  String get creator_program_status_title => '크리에이터 자격 상태';

  @override
  String creator_program_current_status(String status) {
    return '현재 상태: $status';
  }

  @override
  String creator_program_official_note(String reason) {
    return '공식 안내: $reason';
  }

  @override
  String get creator_dashboard_error1 => '오류';

  @override
  String get creator_dashboard_access_title1 => '크리에이터 대시보드';

  @override
  String get creator_dashboard_status_notice_title1 =>
      'Creator Dashboard Access Notice';

  @override
  String get creator_dashboard_apply_title1 => '크리에이터 대시보드 신청';

  @override
  String get creator_dashboard_access_subtitle1 =>
      '캐릭터 플레이 현황 · 팔로워 증가 및 감소 · 팔로워 관리';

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
  String get creator_dashboard_my_characters1 => '내 캐릭터';

  @override
  String get creator_dashboard_my_worlds1 => '내 오픈 월드';

  @override
  String get creator_dashboard_create_world1 => '오픈 월드 만들기';

  @override
  String get creator_dashboard_public_worlds1 => '공개된 월드';

  @override
  String get creator_dashboard_public_worlds_hint1 =>
      'Other players can explore';

  @override
  String get creator_dashboard_private_worlds1 => '비공개 월드';

  @override
  String get creator_dashboard_private_worlds_hint1 =>
      'Only you can view and edit';

  @override
  String get creator_dashboard_world_drafts1 => '월드 초안';

  @override
  String get creator_dashboard_world_drafts_hint1 => 'Worlds not yet finished';

  @override
  String get creator_dashboard_no_drafts1 => 'No drafts yet';

  @override
  String get creator_dashboard_no_worlds1 => 'No worlds yet';

  @override
  String get creator_dashboard_unnamed_world1 => '이름 없는 월드';

  @override
  String get creator_dashboard_delete_world_draft1 => 'Delete world draft';

  @override
  String get creator_dashboard_private_test1 => '비공개 테스트';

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
  String get creator_dashboard_confirm_send1 => '제출 확인';

  @override
  String get creator_dashboard_form_heading1 =>
      'Apply for the Lianlian Shiguang Creator Dashboard';

  @override
  String get creator_dashboard_form_description1 =>
      'Tell us about your creative direction and how you plan to use character analytics and follower management. This is not a partnership contract.';

  @override
  String get creator_dashboard_direction_label1 => '창작 방향';

  @override
  String get creator_dashboard_direction_hint1 =>
      '예: 현대 로맨스, 시대극, 판타지, BL, GL…';

  @override
  String get creator_dashboard_reason_label1 => '대시보드 신청 사유';

  @override
  String get creator_dashboard_reason_hint1 =>
      'Share your experience and which dashboard features you need';

  @override
  String get creator_dashboard_sending1 => '제출 중…';

  @override
  String get creator_dashboard_submit1 => '대시보드 신청 제출';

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
  String get creator_support_page_title1 => '문의 센터';

  @override
  String get creator_support_new_report1 => '새 문의 등록';

  @override
  String get creator_support_error1 => '오류';

  @override
  String get creator_support_no_cases1 => '등록된 문의가 없습니다';

  @override
  String get creator_support_unread1 => '읽지 않음';

  @override
  String get creator_support_load_more1 => '더 보기';

  @override
  String get creator_support_category_label1 => '문의 유형';

  @override
  String get creator_support_character_optional1 => '관련 캐릭터(선택)';

  @override
  String get creator_support_no_character1 => '지정된 캐릭터 없음';

  @override
  String get creator_support_report_title1 => '문의 제목';

  @override
  String get creator_support_report_description1 => '문의 내용';

  @override
  String creator_support_select_images1(int count) {
    return '스크린샷 선택 ($count/3, 각 2MB 미만)';
  }

  @override
  String get creator_support_images_private1 => '스크린샷은 작성자와 운영진만 볼 수 있습니다.';

  @override
  String get creator_support_submitting1 => '제출 중…';

  @override
  String get creator_support_submit1 => '제출 확인';

  @override
  String get creator_support_image_too_large1 =>
      '이미지가 2MB를 초과합니다. 다른 이미지를 선택하세요.';

  @override
  String get creator_support_fill_title_description1 => '제목과 내용을 입력하세요';

  @override
  String get creator_support_case_sent1 => '문의가 제출되었습니다';

  @override
  String creator_support_case_sent_partial1(int count) {
    return '문의가 제출되었지만 스크린샷 $count장 업로드에 실패했습니다';
  }

  @override
  String get creator_support_detail_title1 => '문의 상세';

  @override
  String get creator_support_image_max1 => '스크린샷 한 장은 2MB 미만이어야 합니다';

  @override
  String get creator_support_jpg_png_only1 => 'JPG / PNG만 지원';

  @override
  String get creator_support_reply_sent1 => '답변을 보냈습니다';

  @override
  String creator_support_reply_sent_partial1(int count) {
    return '글은 전송됐지만 이미지 $count장 업로드에 실패했습니다';
  }

  @override
  String get creator_support_empty_content1 => '내용을 입력하세요';

  @override
  String get creator_support_recall_message1 => '메시지 회수';

  @override
  String get creator_support_delete_message1 => '메시지 삭제';

  @override
  String get creator_support_recall_warning1 =>
      '양쪽 모두 ‘회수된 메시지입니다’를 보며 첨부 파일은 볼 수 없습니다.';

  @override
  String get creator_support_delete_warning1 => '내 화면에서만 숨깁니다. 상대방에게는 남습니다.';

  @override
  String get creator_support_cancel1 => '취소';

  @override
  String get creator_support_confirm1 => '확인';

  @override
  String get creator_support_operation_success1 => '작업 완료';

  @override
  String get creator_support_edit_message1 => '메시지 수정';

  @override
  String creator_support_recall_remaining1(int seconds) {
    return '메시지 회수 (남은 시간 $seconds초)';
  }

  @override
  String get creator_support_recall_expired1 => '메시지 회수 (60초 초과)';

  @override
  String get creator_support_case_updated1 => '문의가 업데이트되었습니다';

  @override
  String get creator_support_loading1 => '불러오는 중…';

  @override
  String creator_support_creator_uid1(String uid) {
    return '크리에이터 UID: $uid';
  }

  @override
  String get creator_support_internal_note1 => '운영진 내부 메모 (크리에이터에게 비공개)';

  @override
  String get creator_support_save_internal_note1 => '내부 메모 저장';

  @override
  String get creator_support_case_images1 => '문의 스크린샷';

  @override
  String get creator_support_official1 => '연연시광 공식';

  @override
  String get creator_support_creator1 => '크리에이터';

  @override
  String get creator_support_recalled1 => '회수된 메시지입니다';

  @override
  String get creator_support_edited1 => '수정됨';

  @override
  String get creator_support_reply_hint1 => '답변 입력…';

  @override
  String get creator_support_attach_image1 => '스크린샷 첨부 (최대 3장)';

  @override
  String get creator_support_send1 => '보내기';

  @override
  String get creator_support_admin_title1 => '크리에이터 문의 관리';

  @override
  String get creator_support_new_reply1 => '새 답변';

  @override
  String get creator_support_load_more_cases1 => '문의 더 보기';

  @override
  String get creator_support_image_load_error1 => '스크린샷을 불러올 수 없습니다';

  @override
  String get creator_support_edit_hint1 => '메시지 내용 수정';

  @override
  String get creator_support_save1 => '저장';

  @override
  String get creator_support_status_pending1 => '대기 중';

  @override
  String get creator_support_status_progress1 => '처리 중';

  @override
  String get creator_support_status_waiting1 => '추가 정보 대기';

  @override
  String get creator_support_status_resolved1 => '종결';

  @override
  String get creator_support_cat_character1 => '캐릭터 관리';

  @override
  String get creator_support_cat_ai1 => 'AI 캐릭터 상호작용 오류';

  @override
  String get creator_support_cat_dashboard1 => '크리에이터 대시보드';

  @override
  String get creator_support_cat_cooperation1 => '협업 및 혜택';

  @override
  String get creator_support_cat_other1 => '기타';

  @override
  String get desktop_widget_size_small1 => '작게';

  @override
  String get desktop_widget_size_medium1 => '보통';

  @override
  String get desktop_widget_size_large1 => '크게';

  @override
  String get desktop_widget_cancel1 => '취소';

  @override
  String get desktop_widget_delete1 => '삭제';

  @override
  String desktop_widget_days_remaining1(int days) {
    return '$days일 남음';
  }

  @override
  String get desktop_widget_days_today1 => '바로 오늘';

  @override
  String desktop_widget_days_elapsed1(int days) {
    return '$days일 지남';
  }

  @override
  String get desktop_widget_daily_quote1 => '오늘의 한마디';

  @override
  String get desktop_widget_update_daily1 => '하루 한 번 업데이트';

  @override
  String get desktop_widget_character_birthday1 => '캐릭터 생일';

  @override
  String get desktop_widget_change1 => '변경';

  @override
  String get desktop_widget_mood1 => '기분';

  @override
  String get desktop_widget_current_state1 => '현재 상태';

  @override
  String get desktop_widget_location1 => '위치';

  @override
  String get desktop_widget_relationship1 => '관계';

  @override
  String get desktop_widget_outfit1 => '복장';

  @override
  String get desktop_widget_weather1 => '날씨';

  @override
  String get desktop_widget_thought1 => '생각';

  @override
  String get desktop_widget_action1 => '행동';

  @override
  String get desktop_widget_affinity1 => '호감도';

  @override
  String get desktop_widget_character_status1 => '캐릭터 상태';

  @override
  String get desktop_widget_no_posts1 => '아직 캐릭터 게시물이 없습니다';

  @override
  String get desktop_widget_crop_position1 => '캐릭터 위치 조정';

  @override
  String get desktop_widget_crop_action1 => '확대 / 드래그로 구도 조정';

  @override
  String get desktop_widget_crop_hint1 =>
      '조정 화면에서 두 손가락으로 확대하고 한 손가락으로 드래그하세요.';

  @override
  String get desktop_widget_crop_title1 => '캐릭터 구도 조정';

  @override
  String get desktop_widget_reset1 => '초기화';

  @override
  String get desktop_widget_crop_instructions1 =>
      '한 손가락으로 위치를, 두 손가락으로 크기를 조정하세요. 프레임 안이 위젯에 표시됩니다.';

  @override
  String desktop_widget_crop_position_scale1(int x, int y, String scale) {
    return '위치: $x% / $y% · 확대: $scale×';
  }

  @override
  String get desktop_widget_apply1 => '적용';

  @override
  String get desktop_widget_just_posted1 => '방금 새 게시물을 올렸어요';

  @override
  String get desktop_widget_important_day1 => '소중한 날';

  @override
  String get desktop_widget_no_date1 => '날짜가 선택되지 않았습니다';

  @override
  String get desktop_widget_first_met1 => '그와 만난 날';

  @override
  String get desktop_widget_error1 => '오류';

  @override
  String get event_memory_select_character_title1 => '캐릭터 선택';

  @override
  String get event_memory_my_characters1 => '내 캐릭터';

  @override
  String get event_memory_friend_characters1 => '친구 캐릭터';

  @override
  String get event_memory_friend_badge1 => '친구';

  @override
  String get event_memory_unnamed_character1 => '이름 없는 캐릭터';

  @override
  String get event_memory_generic_error1 => '오류';

  @override
  String get memory_collection_title1 => '추억 컬렉션';

  @override
  String get memory_collection_avatar_frames1 => '프로필 테두리';

  @override
  String get memory_collection_stickers1 => '스티커';

  @override
  String get memory_collection_memories1 => '추억';

  @override
  String get memory_collection_try_again1 => '잠시 후 다시 시도해 주세요.';

  @override
  String get memory_collection_error1 => '오류';

  @override
  String get memory_collection_chat_background1 => '채팅 배경';

  @override
  String get memory_collection_got_it1 => '알겠어요';

  @override
  String get memory_collection_not_now1 => '나중에';

  @override
  String get memory_collection_confirm_delete1 => '삭제 확인';

  @override
  String get memory_collection_close1 => '닫기';

  @override
  String get memory_collection_delete1 => '삭제';

  @override
  String get memory_collection_image_preparing1 => '이미지 준비 중';

  @override
  String get memory_collection_remove_favorite1 => '컬렉션에서 제거';

  @override
  String get memory_collection_removed1 => '컬렉션에서 제거됨';

  @override
  String get event_memory_performance_opening1 => '이야기가 끝나도\n사라지지 않는 순간이 있어요.';

  @override
  String get event_memory_performance_generic_error1 => '오류';

  @override
  String get event_memory_performance_collected1 => '저장됨';

  @override
  String get event_memory_performance_saving1 => '저장 중…';

  @override
  String get event_memory_performance_save_gallery1 => '사진 앨범에 저장';

  @override
  String get event_memory_performance_done1 => '완료';

  @override
  String get event_memory_performance_uncollect_title1 => '컬렉션에서 삭제할까요?';

  @override
  String get event_memory_performance_not_now1 => '나중에';

  @override
  String get event_memory_performance_uncollect1 => '컬렉션에서 삭제';

  @override
  String get event_memory_performance_uncollected1 => '컬렉션에서 삭제했어요';

  @override
  String get event_memory_performance_login_to_collect1 => '이 추억을 저장하려면 로그인하세요';

  @override
  String get event_memory_performance_web_gallery_unsupported1 =>
      '웹에서는 휴대폰 앨범에 직접 저장할 수 없어요';

  @override
  String get event_memory_performance_gallery_permission1 =>
      '저장하려면 사진 접근 권한이 필요해요';

  @override
  String get event_memory_performance_image_not_ready1 =>
      '추억 이미지가 아직 준비되지 않았어요. 다시 시도해 주세요';

  @override
  String get event_memory_performance_gallery_saved1 => '사진 앨범에 저장했어요';

  @override
  String get event_memory_performance_skip1 => '건너뛰기';

  @override
  String get event_memory_performance_memory_label1 => '추억';

  @override
  String get event_memory_performance_tap_continue1 => '탭하여 계속';

  @override
  String get event_memory_performance_tap_show_full1 => '탭하여 전체 텍스트 보기';

  @override
  String get event_memory_performance_brand_limited_memory1 => '연연습광・한정 추억';

  @override
  String get event_ended1 => '이벤트 종료';

  @override
  String get event_default_name1 => '기간 한정 이벤트';

  @override
  String get event_default_subtitle1 => '그와 함께 이번 계절의 특별한 추억을 남겨요.';

  @override
  String get event_currency_default1 => '이벤트 재화';

  @override
  String get event_tasks_today1 => '오늘의 임무';

  @override
  String event_tasks_subtitle1(String currency) {
    return '임무를 완료하고 $currency을(를) 모아 한정 콘텐츠를 잠금 해제하세요.';
  }

  @override
  String get event_milestones_title1 => '누적 진행도';

  @override
  String event_milestones_subtitle1(String currency) {
    return '$currency을(를) 모아 이벤트 한정 보상을 받으세요.';
  }

  @override
  String get event_memory_title1 => '한정 추억';

  @override
  String get event_memory_subtitle1 => '이번 이벤트만의 특별한 추억을 남기세요.';

  @override
  String get event_shop_title1 => '이벤트 상점';

  @override
  String event_shop_subtitle1(String currency) {
    return '$currency으로 한정 보상을 교환하세요.';
  }

  @override
  String get event_info_title1 => '이벤트 안내';

  @override
  String get event_info_default1 =>
      '이벤트 기간 동안 지정 임무를 완료하면 이벤트 재화를 획득합니다.\n교환한 보상은 이벤트 규칙에 따라 계정에 지급됩니다.\n종료 후 미사용 재화는 규칙에 따라 처리됩니다.';

  @override
  String get event_generic_error1 => '오류';

  @override
  String get event_task_default1 => '이벤트 임무';

  @override
  String get event_claimed1 => '수령 완료';

  @override
  String get event_claim1 => '받기';

  @override
  String get event_in_progress1 => '진행 중';

  @override
  String get event_reward_default1 => '한정 보상';

  @override
  String get event_product_default1 => '이벤트 상품';

  @override
  String get event_cancel1 => '취소';

  @override
  String get event_confirm_exchange1 => '교환 확인';

  @override
  String get event_limited_product1 => '한정 상품';

  @override
  String event_insufficient_currency1(String currency) {
    return '$currency 부족';
  }

  @override
  String get event_close1 => '닫기';

  @override
  String event_redeemed_count_limit1(int count, int max) {
    return '교환 $count / $max회';
  }

  @override
  String event_redeemed_count1(int count) {
    return '교환 $count회';
  }

  @override
  String get event_redeemed1 => '교환 완료';

  @override
  String get event_exchange1 => '교환';

  @override
  String get login_account_deletion_started1 => '계정 삭제 절차 진행 중';

  @override
  String get login_account_deletion_expired_description1 =>
      '삭제 취소 기한인 3일이 지나 이 계정을 더 이상 복구할 수 없습니다. 도움이 필요하면 고객센터에 문의해 주세요.';

  @override
  String get login_account_deletion_confirm1 => '확인';

  @override
  String get event_memory_limited_title1 => '한정 추억';

  @override
  String get moment_detail_add_photo1 => '사진 추가';

  @override
  String get moment_detail_error1 => '오류';

  @override
  String get notification_claim_before_delete1 => '선물 메시지를 삭제하기 전에 꽃을 수령해 주세요';

  @override
  String get notification_error1 => '오류';

  @override
  String get notification_creator_gift_already_claimed1 => '이미 수령한 꽃입니다';

  @override
  String notification_creator_gift_claim_success1(Object amount) {
    return '꽃 $amount개를 받았습니다!';
  }

  @override
  String get notification_creator_gift_title1 => '크리에이터 선물';

  @override
  String notification_creator_gift_amount1(Object amount) {
    return '꽃 $amount개';
  }

  @override
  String get notification_creator_gift_claimed1 => '수령 완료';

  @override
  String get notification_creator_gift_claiming1 => '수령 중…';

  @override
  String get notification_creator_gift_claim_button1 => '꽃 받기';

  @override
  String get notification_support_subject1 => '플레이어가 보낸 제목';

  @override
  String get notification_support_content1 => '플레이어가 보낸 내용';

  @override
  String get notification_support_reported1 => '신고된 내용';

  @override
  String get notification_support_reply1 => '고객센터 답변';

  @override
  String get notification_share_mail1 => '메시지 공유';

  @override
  String get notification_original_question1 => '이전에 문의한 내용';

  @override
  String get notification_preferences_chat_title1 => '캐릭터 채팅';

  @override
  String get notification_preferences_chat_subtitle1 => '캐릭터 답장 푸시 알림';

  @override
  String get notification_preferences_moments_title1 => '새 게시물';

  @override
  String get notification_preferences_moments_subtitle1 =>
      '팔로우한 크리에이터와 캐릭터의 새 게시물';

  @override
  String get notification_preferences_social_title1 => '소셜 알림';

  @override
  String get notification_preferences_social_subtitle1 =>
      '좋아요, 댓글, 팔로우 및 캐릭터 상호작용';

  @override
  String get notification_preferences_announcements_title1 => '공식 공지';

  @override
  String get notification_preferences_announcements_subtitle1 =>
      '일반 공식 공지 푸시 알림';

  @override
  String get notification_preferences_events_title1 => '이벤트 알림';

  @override
  String get notification_preferences_events_subtitle1 => '이벤트 종료 임박 알림';

  @override
  String get notification_preferences_save_failed1 =>
      '알림 설정을 저장하지 못했습니다. 나중에 다시 시도해 주세요.';

  @override
  String get notification_preferences_page_title1 => '알림 설정';

  @override
  String get notification_preferences_login_required1 => '먼저 로그인해 주세요';

  @override
  String get notification_preferences_load_failed1 =>
      '알림 설정을 불러올 수 없습니다. 나중에 다시 시도해 주세요.';

  @override
  String get notification_preferences_footer1 =>
      '이 설정은 동일한 플레이어 계정의 모든 기기에 동기화됩니다. 시스템 알림 권한은 기기마다 별도로 설정해야 합니다. 푸시 알림을 꺼도 게임 내 우편함이나 이미 받은 알림은 삭제되지 않습니다.';

  @override
  String get official_studio_text_0011 =>
      'Guide completed, but the viewed status could not sync and may appear again.';

  @override
  String get official_studio_text_0021 => '먼저 로그인하세요';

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
  String get official_studio_text_0101 => '팔로워 관리';

  @override
  String get official_studio_text_0111 => 'View and remove followers';

  @override
  String get official_studio_text_0121 => '크리에이터 통계';

  @override
  String get official_studio_text_0131 =>
      'Character popularity and total play count';

  @override
  String get official_studio_text_0141 => '팬 편지';

  @override
  String get official_studio_text_0151 => 'Send messages to your followers';

  @override
  String get official_studio_text_0161 => 'Fan Benefits';

  @override
  String get official_studio_text_0171 => 'Gift your own flowers to followers';

  @override
  String get official_studio_text_0181 => '월간 크리에이터 보상';

  @override
  String get official_studio_text_0191 =>
      'Publish 3 new characters to claim 300 flowers';

  @override
  String get official_studio_text_0201 => '크리에이터 배너';

  @override
  String get official_studio_text_0211 => 'Set your public creator-page banner';

  @override
  String get official_studio_text_0221 => '파트너십 정보';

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
  String get official_studio_text_0431 => '취소';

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
  String get official_studio_text_1141 => '상점으로 이동';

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
  String get official_studio_text_1281 => '팔로워 검색';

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
  String get official_studio_text_1731 => '건너뛰기';

  @override
  String get official_studio_text_1741 => '이전';

  @override
  String get official_studio_text_1751 => '완료';

  @override
  String get official_studio_text_1761 => '다음';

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
  String get preference_selection_title1 => '좋아하는 캐릭터 유형을 선택하세요';

  @override
  String get preference_selection_description1 =>
      '마음에 드는 태그 3~5개를 골라 취향에 맞는 캐릭터를 추천받으세요.';

  @override
  String get preference_selection_recommendation_note1 =>
      '이 설정은 추천을 개선하는 데만 사용됩니다. 다른 유형의 캐릭터도 자유롭게 탐색할 수 있어요.';

  @override
  String get preference_selection_selected1 => '선택됨';

  @override
  String get preference_selection_start1 => '탐색 시작';

  @override
  String preference_selection_max_error1(int count) {
    return '태그는 최대 $count개까지 선택할 수 있습니다.';
  }

  @override
  String get preference_selection_save_failed1 =>
      '취향을 저장하지 못했습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get preference_group_personality1 => '성격과 분위기';

  @override
  String get preference_group_relationship_age1 => '관계·나이 차이';

  @override
  String get preference_group_story1 => '이야기 배경';

  @override
  String get preference_tag_gentle1 => '다정함';

  @override
  String get preference_tag_cold1 => '차가운 매력';

  @override
  String get preference_tag_scheming1 => '속을 알 수 없는 책략가';

  @override
  String get preference_tag_tsundere1 => '츤데레';

  @override
  String get preference_tag_loyal1 => '충견형';

  @override
  String get preference_tag_yandere1 => '얀데레';

  @override
  String get preference_tag_mysterious1 => '신비로움';

  @override
  String get preference_tag_healing1 => '힐링';

  @override
  String get preference_tag_gap_moe1 => '반전 매력';

  @override
  String get preference_tag_older1 => '연상';

  @override
  String get preference_tag_younger1 => '연하';

  @override
  String get preference_tag_ceo1 => '재벌 대표';

  @override
  String get preference_tag_school1 => '학교';

  @override
  String get preference_tag_workplace1 => '직장';

  @override
  String get preference_tag_ancient1 => '시대극';

  @override
  String get preference_tag_nonhuman1 => '인외';

  @override
  String get private_label1 => '비공개';

  @override
  String get profile_page_world_tab1 => '오픈 월드';

  @override
  String get profile_page_login_required1 => '먼저 로그인해 주세요';

  @override
  String get profile_page_world_load_failed1 =>
      '월드를 불러오지 못했습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get profile_page_my_worlds1 => '내 오픈 월드';

  @override
  String get profile_page_create_world1 => '월드 만들기';

  @override
  String get profile_page_worlds_empty1 => '아직 만든 오픈 월드가 없습니다';

  @override
  String get profile_page_worlds_empty_hint1 => '첫 번째 월드를 만들어 보세요';

  @override
  String get profile_page_world_untitled1 => '이름 없는 월드';

  @override
  String get profile_page_world_public1 => '공개';

  @override
  String get profile_page_world_private1 => '비공개';

  @override
  String profile_page_world_character_count1(int count) {
    return '캐릭터 $count명';
  }

  @override
  String get profile_page_world_enter_chat1 => '채팅 시작';

  @override
  String get profile_page_world_edit1 => '편집';

  @override
  String get profile_page_create_character1 => '캐릭터 만들기';

  @override
  String get profile_page_event_frame_default1 => '이벤트 아바타 프레임';

  @override
  String get public_worlds_explore_title1 => '공개 월드 탐색';

  @override
  String get public_worlds_search_tooltip1 => '오픈 월드 검색';

  @override
  String get public_worlds_load_failed1 => '공개 월드를 일시적으로 불러올 수 없습니다';

  @override
  String get public_worlds_refresh1 => '새로고침';

  @override
  String get public_worlds_empty1 => '공개 월드를 준비 중입니다. 기대해 주세요!';

  @override
  String get public_worlds_unnamed1 => '이름 없는 월드';

  @override
  String get world_explore_subtitle1 => '다양한 세계로 발을 들여 특별한 여정을 탐험해 보세요';

  @override
  String get settings_notification_preferences_title1 => '알림 설정';

  @override
  String get settings_notification_preferences_subtitle1 =>
      '받을 알림 유형을 설정하고 기기 간에 동기화합니다';

  @override
  String get settings_admin_section1 => '관리';

  @override
  String get settings_admin_dashboard1 => '관리자 대시보드';

  @override
  String get settings_admin_tools_subtitle1 => '拾光 내부 관리 도구';

  @override
  String get world_chat_back1 => '뒤로';

  @override
  String get world_chat_mode_tooltip1 => '응답 모드 (AI 및 꽃 차감 미연결)';

  @override
  String get world_chat_menu1 => '세계관 메뉴';

  @override
  String get world_chat_mode_story1 => '스토리';

  @override
  String get world_chat_mode_immersive1 => '몰입';

  @override
  String get world_chat_mode_resonance1 => '공명';

  @override
  String get world_chat_mode_interaction1 => '상호작용';

  @override
  String world_chat_mode_cost1(String mode, int cost) {
    return '$mode · 꽃 $cost개';
  }

  @override
  String world_memo_read_failed1(String error) {
    return '메모를 불러오지 못했습니다: $error';
  }

  @override
  String get world_memo_sync_failed1 => '일시적으로 동기화에 실패했습니다. 이전에 불러온 메모를 표시합니다.';

  @override
  String get world_memo_server_no_id1 => '서버에서 메모 ID를 반환하지 않았습니다';

  @override
  String world_memo_save_failed1(String error) {
    return '저장 실패: $error';
  }

  @override
  String get world_memo_delete_title1 => '메모를 삭제할까요?';

  @override
  String get world_memo_delete_warning1 => '삭제 후에는 복구할 수 없습니다.';

  @override
  String get world_memo_cancel1 => '취소';

  @override
  String get world_memo_delete1 => '삭제';

  @override
  String world_memo_cancel_reminder_failed1(String error) {
    return '메모는 삭제되었지만 이전 기기의 알림 취소에 실패했습니다: $error';
  }

  @override
  String world_memo_delete_failed1(String error) {
    return '삭제 실패: $error';
  }

  @override
  String get world_memo_title1 => '메모';

  @override
  String world_memo_world_personal1(String worldName) {
    return '$worldName | 개인 메모';
  }

  @override
  String get world_memo_sync_notice1 =>
      '알림 시간은 기기 간 동기화되며, 로그인하고 알림을 허용한 기기에 푸시 알림이 전송됩니다.';

  @override
  String get world_memo_loading1 => '불러오는 중…';

  @override
  String get world_memo_empty1 => '메모가 없습니다. 오른쪽 아래 +를 눌러 추가하세요.';

  @override
  String world_memo_reminder_date1(String date) {
    return '알림 날짜: $date';
  }

  @override
  String get world_memo_reminder_future1 => '알림 시간은 현재보다 나중이어야 합니다';

  @override
  String get world_memo_content_required1 => '메모 내용을 먼저 입력하세요';

  @override
  String get world_memo_edit_title1 => '메모 편집';

  @override
  String get world_memo_add_title1 => '새 메모';

  @override
  String get world_memo_content_label1 => '메모 내용';

  @override
  String get world_memo_content_hint1 => '기억하고 싶은 일을 적어보세요…';

  @override
  String get world_memo_reminder_settings1 => '알림 설정';

  @override
  String get world_memo_no_reminder1 => '설정된 알림 없음';

  @override
  String get world_memo_reminder_choose1 => '날짜와 시간을 선택해 클라우드 알림 설정';

  @override
  String get world_memo_clear_reminder1 => '알림 날짜 지우기';

  @override
  String get world_memo_save1 => '메모 저장';

  @override
  String get world_chat_open_world1 => '오픈 월드';

  @override
  String get world_chat_flower_sync1 => '꽃 잔액을 동기화할 수 없습니다';

  @override
  String get world_chat_web_store_unavailable1 => '웹에서는 꽃을 구매할 수 없습니다';

  @override
  String get world_chat_sync_unavailable1 =>
      '실시간 동기화를 사용할 수 없습니다. 채팅을 다시 열어 기록을 불러오세요';

  @override
  String get world_chat_stopped1 => '생성을 중지했습니다. 꽃은 차감되지 않습니다';

  @override
  String get world_chat_cannot_stop1 =>
      '답변이 이미 완료되어 중지할 수 없습니다. 채팅 기록과 꽃 잔액을 확인하세요';

  @override
  String get world_chat_stop_retry1 => '중지하지 못했습니다. 다시 시도하세요';

  @override
  String get world_chat_connection_failed1 => '연결 실패';

  @override
  String get world_chat_network_failed1 => '네트워크에 연결할 수 없습니다';

  @override
  String get world_chat_no_regenerate1 => '다시 생성할 답변이 없습니다';

  @override
  String get world_chat_paid_regenerate1 => '유료 재생성';

  @override
  String get world_chat_cancel1 => '취소';

  @override
  String get world_chat_confirm1 => '확인';

  @override
  String get world_chat_no_continue1 => '이어갈 이야기가 없습니다';

  @override
  String get world_chat_no_save1 => '저장할 대화가 없습니다';

  @override
  String get world_chat_loading1 => '채팅을 불러오는 중입니다';

  @override
  String get world_chat_unnamed_character1 => '이름 없는 캐릭터';

  @override
  String get world_chat_bg_wait1 => '채팅 로딩 후 배경을 바꿀 수 있습니다';

  @override
  String get world_chat_sign_in1 => '먼저 로그인하세요';

  @override
  String get world_chat_choose_mode1 => '월드 모드 선택';

  @override
  String get world_chat_mode_charge_expl1 =>
      '답변 성공 시 모드에 따라 꽃이 차감됩니다. 실패 시 무료입니다';

  @override
  String get world_chat_photo_selected1 => '사진을 선택했습니다';

  @override
  String get world_chat_got_it1 => '알겠습니다';

  @override
  String get world_chat_status_settings1 => '월드 상태 표시 설정';

  @override
  String get world_chat_save_settings1 => '설정 저장';

  @override
  String get world_chat_status_saved1 => '이 세계의 상태 표시 설정을 저장했습니다';

  @override
  String get world_chat_not_ready1 => '월드 채팅이 아직 준비되지 않았습니다';

  @override
  String get world_chat_enter_first1 => '먼저 월드 채팅에 입장하세요';

  @override
  String get world_chat_photo1 => '사진';

  @override
  String get world_chat_profile1 => '프로필';

  @override
  String get world_chat_interaction1 => '상호작용';

  @override
  String get world_chat_theater1 => '극장';

  @override
  String get world_chat_status1 => '상태';

  @override
  String get world_chat_secret1 => '비밀 장';

  @override
  String get world_chat_mood1 => '기분';

  @override
  String get world_chat_outfit1 => '복장';

  @override
  String get world_chat_relationship1 => '관계';

  @override
  String get world_chat_thought1 => '생각';

  @override
  String get world_chat_weather1 => '날씨';

  @override
  String get world_chat_current_state1 => '현재 상태';

  @override
  String get world_chat_action1 => '동작';

  @override
  String get world_chat_affinity1 => '호감도';

  @override
  String get world_chat_generating1 => '세상이 조용히 움직이고 있어요…';

  @override
  String get world_chat_screenshot1 => '스크린샷 공유';

  @override
  String get world_chat_copy1 => '내용 복사';

  @override
  String get world_chat_copied1 => '복사됨';

  @override
  String get world_chat_edit1 => '편집';

  @override
  String get world_chat_delete1 => '삭제';

  @override
  String get world_chat_report1 => '대화 신고';

  @override
  String get world_chat_feedback1 => '의견 보내기';

  @override
  String get world_chat_edit_segment1 => '캐릭터 문단 편집';

  @override
  String get world_chat_save1 => '저장';

  @override
  String get world_chat_updated1 => '메시지가 수정되었습니다';

  @override
  String get world_chat_delete_segment1 => '문단 삭제';

  @override
  String get world_chat_deleted_segment1 => '문단이 삭제되었습니다';

  @override
  String get world_chat_edit_message1 => '메시지 편집';

  @override
  String get world_chat_edit_hint1 => '텍스트 수정';

  @override
  String get world_chat_delete_conversation1 => '대화 삭제';

  @override
  String get world_chat_no_chat1 => '아직 대화가 없습니다';

  @override
  String get world_chat_cancel_select1 => '선택 취소';

  @override
  String get world_chat_input_hint1 => '당신들의 이야기를 써보세요…';

  @override
  String get world_chat_screenshot_done1 => '특별한 순간이 완성되었습니다';

  @override
  String get world_chat_screenshot_style1 => '스크린샷 색상 변경';

  @override
  String get world_chat_reselect1 => '다시 선택';

  @override
  String get world_chat_download_share1 => '다운로드 및 공유';

  @override
  String get world_records_summary_title1 => '스토리 요약';

  @override
  String world_records_loaded_count1(int count) {
    return '채팅 메시지 $count개를 불러와 이야기 순서대로 정리했습니다.';
  }

  @override
  String get world_records_auto_summary_pending1 =>
      '불러온 대화만 돌아볼 수 있습니다. AI 자동 요약은 아직 지원되지 않습니다.';

  @override
  String get world_records_empty_story1 => '돌아볼 이야기가 아직 없습니다';

  @override
  String get world_records_narrator_name1 => '세계 해설자';

  @override
  String get world_records_relationships_title1 => '인물 관계';

  @override
  String get world_records_affinity_note1 =>
      '호감도는 정식 캐릭터별로 따로 계산하며 임시 NPC는 점수가 없습니다.';

  @override
  String get world_records_empty_characters1 => '정식 캐릭터 정보가 아직 없습니다';

  @override
  String world_records_affinity_score_with_next1(int score, int next) {
    return '호감도 $score / $next';
  }

  @override
  String world_records_affinity_score_only1(int score) {
    return '호감도 $score';
  }

  @override
  String world_records_relationship_stage1(int stage) {
    return '관계 단계 $stage';
  }

  @override
  String get world_records_local_memo_read_failed1 => '기기 메모를 불러오지 못했습니다';

  @override
  String get world_records_memo_saved_local1 => '이 기기에 메모를 저장했습니다';

  @override
  String get world_records_memo_save_failed1 => '메모를 저장하지 못했습니다';

  @override
  String get world_records_memo_unsaved1 => '저장하지 않은 메모';

  @override
  String get world_records_memo_save_before_exit1 => '저장한 뒤 나가시겠습니까?';

  @override
  String get world_records_continue_editing1 => '계속 편집';

  @override
  String get world_records_save_and_exit1 => '저장하고 나가기';

  @override
  String get world_records_world_memo_title1 => '세계에 남기는 메모';

  @override
  String get world_records_save1 => '저장';

  @override
  String get world_records_memo_local_disclaimer1 =>
      '개인 메모 | 이 버전에서는 현재 기기에만 저장되며 AI로 전송하거나 기기 간 동기화하지 않습니다.';

  @override
  String get world_records_memo_hint1 =>
      '세계에서 발견한 단서, 하고 싶은 일, 캐릭터에게 전할 말을 적어 보세요…';

  @override
  String get world_records_narrator_short1 => '해설';

  @override
  String get world_records_summary_service_missing1 =>
      '스토리 요약 서비스(worldStoryMemory)가 아직 배포되지 않았습니다. 배포 후 다시 열어 주세요.';

  @override
  String get world_records_summary_load_failed1 =>
      '스토리 요약을 불러오지 못했습니다. 나중에 다시 시도해 주세요.';

  @override
  String get world_records_summary_intro1 =>
      '모든 만남과 선택이 이야기의 일부가 됩니다. 중요한 경험과 인물 관계가 이곳에 기록되어 이야기를 이어 갑니다.';

  @override
  String get world_records_summary_empty1 => '이야기는 계속됩니다. 멋진 장면들이 곧 이곳에 기록됩니다.';

  @override
  String get world_search_title1 => '대화 검색';

  @override
  String get world_search_hint1 => '인물, 대사 또는 내레이션 검색';

  @override
  String get world_search_clear1 => '검색 지우기';

  @override
  String get world_search_start1 => '키워드를 입력하여 검색하세요';

  @override
  String world_search_results1(int count) {
    return '검색 결과 $count건';
  }

  @override
  String get world_search_empty_prompt1 => '플레이어, 인물 및 내레이션 검색';

  @override
  String get world_search_no_results1 => '일치하는 대화가 없습니다';

  @override
  String get world_search_unknown_speaker1 => '알 수 없는 인물';

  @override
  String get world_search_collapse1 => '접기';

  @override
  String get world_search_expand1 => '펼치기';

  @override
  String get world_search_scope1 => '검색 범위: 채팅에서 불러온 최근 메시지 200개';

  @override
  String get world_menu_subtitle1 => '오픈 월드 · 기능 순차 공개';

  @override
  String get worldAboutUsTitle => '우리의 이야기';

  @override
  String get worldAboutUsAddMemory => '추억 추가';

  @override
  String get worldAboutUsEditMemory => '추억 편집';

  @override
  String get worldAboutUsAddSharedMemory => '공동 추억 추가';

  @override
  String get worldAboutUsEditSharedMemory => '공동 추억 편집';

  @override
  String get worldAboutUsMemoryHint =>
      '이 세계의 이야기에서 기억할 만한 인물 관계나 함께 겪은 사건을 기록하세요';

  @override
  String get worldAboutUsCancel => '취소';

  @override
  String get worldAboutUsSave => '저장';

  @override
  String get worldAboutUsDelete => '삭제';

  @override
  String get worldAboutUsSaved => '공동 추억을 저장했어요';

  @override
  String worldAboutUsSaveFailed(String error) {
    return '저장하지 못했습니다: $error';
  }

  @override
  String get worldAboutUsSavePermissionHint => ' (Firestore 액세스 규칙을 확인하세요.)';

  @override
  String get worldAboutUsDeleteConfirmTitle => '공동 추억을 삭제할까요?';

  @override
  String get worldAboutUsDeleteConfirmBody => '삭제하면 AI가 더 이상 이 추억을 읽을 수 없습니다.';

  @override
  String get worldAboutUsDeleted => '공동 추억을 삭제했어요';

  @override
  String worldAboutUsDeleteFailed(String error) {
    return '삭제하지 못했습니다: $error';
  }

  @override
  String get worldAboutUsSignInRequired => '공동 추억을 보려면 먼저 로그인하세요.';

  @override
  String get worldAboutUsDescription => '이 세계 이야기방에서 함께한 추억이 여기에 기록됩니다.';

  @override
  String worldAboutUsLoadFailed(String error) {
    return '추억을 불러오지 못했습니다. Firestore 권한을 확인하세요: $error';
  }

  @override
  String get worldAboutUsEmpty => '아직 공동 추억이 없습니다.';

  @override
  String get worldAboutUsEditTooltip => '추억 편집';

  @override
  String get worldAboutUsDeleteTooltip => '추억 삭제';

  @override
  String get weeklyRecommendations => '이번 주 추천';

  @override
  String get profile_delete_confirm_message =>
      '삭제 후에는 복구할 수 없습니다. 이 프로필을 사용하는 채팅방에서는 적용이 해제되지만, 채팅 기록은 삭제되지 않습니다.';

  @override
  String get world_menu_chat_section1 => '채팅';

  @override
  String get world_menu_search1 => '대화 검색';

  @override
  String get world_menu_save_transcript1 => '대화 기록 저장';

  @override
  String get world_menu_memories_background1 => '추억과 배경';

  @override
  String get world_menu_relations_section1 => '세계 속 관계';

  @override
  String get world_menu_story_summary1 => '스토리 요약';

  @override
  String get world_menu_relationships1 => '인물 관계';

  @override
  String get world_menu_memos1 => '메모';

  @override
  String get world_menu_memory_section1 => '기억 관리';

  @override
  String get world_menu_reset_progress1 => '세계 진행 상황 초기화';

  @override
  String get world_chat_book_confirm1 => '확인';

  @override
  String get world_custom_scene_title_required1 => '극장 제목을 입력해 주세요.';

  @override
  String get world_custom_scene_description_required1 => '장면 설명을 입력해 주세요.';

  @override
  String get world_custom_scene_save_failed1 => '저장하지 못했습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get world_custom_scene_edit_title1 => '극장 편집';

  @override
  String get world_custom_scene_add_title1 => '극장 추가';

  @override
  String get world_discovery_share_desc1 => '크리에이터의 오픈 월드에 들어가 나만의 이야기를 시작하세요.';

  @override
  String world_discovery_share_text1(
      String title, String description, String link) {
    return '연련습광 · 오픈 월드 초대\n\n「$title」\n\n$description\n\n지금 탐험하기: $link';
  }

  @override
  String get world_discovery_brand1 => '연련습광';

  @override
  String get world_discovery_invite1 => '오픈 월드 초대';

  @override
  String get world_discovery_scan1 => '스캔하여 다운로드';

  @override
  String get world_discovery_cancel1 => '취소';

  @override
  String get world_discovery_share_button1 => '초대 카드 공유';

  @override
  String get world_discovery_share_missing_card1 => '오픈 월드 초대 카드를 찾을 수 없습니다';

  @override
  String get world_discovery_share_image_failed1 => '공유 이미지를 생성할 수 없습니다';

  @override
  String get world_discovery_share_failed1 => '초대 카드를 공유하지 못했습니다. 다시 시도해 주세요.';

  @override
  String get world_discovery_story_open1 => '이야기 시작';

  @override
  String get world_discovery_story_unset1 => '설정된 이야기 시작이 없습니다';

  @override
  String get world_discovery_first_unset1 => '첫 대사가 설정되지 않았습니다';

  @override
  String get world_discovery_background_title1 => '세계관 배경 및 설명';

  @override
  String world_discovery_era1(String era) {
    return '시대적 배경: $era';
  }

  @override
  String get world_discovery_background_unset1 => '설정된 세계관 배경이 없습니다';

  @override
  String get world_discovery_background_full1 => '전체 세계관 배경';

  @override
  String get world_discovery_people_unset1 => '등록된 인물이 없습니다';

  @override
  String get world_discovery_people_intro1 => '인물 소개';

  @override
  String get world_discovery_appearance_unset1 => '외모 정보 없음';

  @override
  String get world_discovery_creator_unset1 => '크리에이터 정보가 없습니다';

  @override
  String get world_discovery_creator1 => '크리에이터';

  @override
  String get world_discovery_creator_load_failed1 => '크리에이터 정보를 불러올 수 없습니다';

  @override
  String world_discovery_world_load_failed1(String error) {
    return '오픈 월드 로딩 실패: $error';
  }

  @override
  String get world_discovery_unpublished1 => '이 세계는 공개되지 않았습니다';

  @override
  String get world_discovery_open_world1 => '오픈 월드';

  @override
  String get world_discovery_share_tooltip1 => '오픈 월드 공유';

  @override
  String get world_discovery_world_background1 => '세계 배경';

  @override
  String get world_edit_custom_status_title1 => '사용자 지정 응답 형식 / 상태 표시줄';

  @override
  String get world_edit_custom_status_hint1 =>
      '선택 사항입니다. 시간, 장소, 등장인물 상태 등 월드 상호작용에 사용할 상태 표시줄 템플릿을 설정할 수 있습니다. 이 내용은 공개 소개에 포함되지 않습니다.';

  @override
  String get world_edit_custom_status_field1 => '사용자 지정 상태 표시줄 내용';

  @override
  String get world_discovery_not_playable1 => '이 오픈 월드는 아직 플레이할 수 없습니다.';

  @override
  String get world_discovery_enter1 => '세계 입장';

  @override
  String get world_edit_login_required1 => '먼저 로그인하세요';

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
  String get world_edit_save_draft_question1 => '초안을 저장할까요?';

  @override
  String get world_edit_save_draft_explain1 =>
      '나가기 전에 현재 세계를 저장할까요? 저장하지 않은 내용은 사라집니다.';

  @override
  String get world_edit_discard1 => '저장 안 함';

  @override
  String get world_edit_cancel1 => '취소';

  @override
  String get world_edit_save_draft1 => '초안 저장';

  @override
  String get world_edit_world_name1 => '오픈 월드 이름 *';

  @override
  String get world_edit_world_images1 =>
      'World images (up to 6; first image is the cover)';

  @override
  String get world_edit_cover1 => '표지';

  @override
  String get world_edit_set_cover1 => '표지로 설정';

  @override
  String get world_edit_short_pitch1 =>
      'One-line card description (optional, up to 60 characters)';

  @override
  String get world_edit_public_summary1 => 'Public world description ';

  @override
  String get world_edit_creator_message_optional1 => '크리에이터의 메시지 (선택)';

  @override
  String get world_discovery_creator_message1 => '크리에이터의 메시지';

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
  String get world_edit_main_characters1 => '주요 인물';

  @override
  String get world_edit_main_subtitle1 =>
      'Important characters who appear frequently in this world';

  @override
  String get world_edit_npc_subtitle1 =>
      'Other characters who may become interaction partners as the story unfolds';

  @override
  String world_edit_people_count1(int count) {
    return '$count명';
  }

  @override
  String get world_edit_role_unset1 => 'Role / occupation not set';

  @override
  String get world_edit_remove_person1 => 'Remove character';

  @override
  String world_edit_add_person1(String type) {
    return '$type 추가';
  }

  @override
  String get world_edit_add_secret1 => '비밀 챕터 추가';

  @override
  String get world_edit_edit_secret1 => '비밀 챕터 편집';

  @override
  String get world_edit_chapter_title1 => '챕터 제목 *';

  @override
  String get world_edit_unlock_condition1 =>
      'Unlock condition (description for server evaluation) *';

  @override
  String get world_edit_secret_content1 => '비밀 내용 *';

  @override
  String get world_edit_confirm1 => '확인';

  @override
  String get world_edit_story_opening1 => '이야기 시작 *';

  @override
  String get world_edit_first_line1 => '이야기의 첫 대사 *';

  @override
  String get world_edit_secret_chapters1 => '비밀 챕터';

  @override
  String get world_edit_secret_explain1 =>
      'Secret chapters are stored privately. Publishing the world does not reveal them; players must meet story conditions to unlock them.';

  @override
  String get world_edit_add_secret_max1 => 'Add secret chapter (up to 12)';

  @override
  String get world_edit_publish_settings1 => '공개 설정';

  @override
  String get world_edit_private_world1 => '비공개 월드';

  @override
  String get world_edit_private_world_desc1 =>
      '본인만 플레이하고 테스트할 수 있으며 다른 플레이어는 입장할 수 없습니다';

  @override
  String get world_edit_public_world1 => '공개 월드';

  @override
  String get world_edit_public_world_desc1 =>
      '다른 플레이어도 입장할 수 있으며 각자의 스토리가 독립적으로 진행됩니다';

  @override
  String get world_edit_create_world1 => '오픈 월드 만들기';

  @override
  String get world_edit_basic_tab1 => '기본 설정';

  @override
  String get world_edit_characters_tab1 => '세계관 인물';

  @override
  String get world_edit_story_tab1 => '스토리 설정';

  @override
  String get world_edit_publish_world1 => '오픈 월드 게시';

  @override
  String get world_edit_name_required1 => '인물 이름을 입력하세요';

  @override
  String world_edit_edit_person1(String type) {
    return '$type 편집';
  }

  @override
  String get world_edit_upload_photo1 => '인물 사진 업로드(선택)';

  @override
  String get world_edit_allow_photo1 =>
      'Allow generating other images from this character\'s photo';

  @override
  String get world_edit_allow_photo_explain1 =>
      'Use this character\'s photo as a reference only when appropriate for the story. Chatting and ordinary gifts still work if disabled. Set separately for each character.';

  @override
  String get world_edit_name1 => '이름 *';

  @override
  String get world_edit_gender1 => '성별 / 젠더';

  @override
  String get world_edit_birthday1 => '생일 (예: 5월 16일)';

  @override
  String get world_edit_age1 => '나이';

  @override
  String get world_edit_role1 => '역할 / 직업';

  @override
  String get world_edit_appearance1 => '외모 특징';

  @override
  String get world_edit_personality1 => '성격 및 인물 설정';

  @override
  String get world_edit_background1 => '과거 이야기';

  @override
  String get world_edit_relationships1 => '다른 인물과의 관계';

  @override
  String get world_edit_speech_style1 => '말투';

  @override
  String get world_edit_dialogue_examples1 => '대화 예시 (AI 말투 이해용)';

  @override
  String get world_edit_save_person1 => '인물 설정 저장';

  @override
  String get world_edit_tag_mystery1 => '서스펜스';

  @override
  String get world_edit_tag_horror1 => '공포';

  @override
  String get world_edit_tag_romance1 => '로맨스';

  @override
  String get world_edit_tag_modern_fantasy1 => '현대 판타지';

  @override
  String get world_edit_tag_school1 => '학교';

  @override
  String get world_edit_tag_ensemble1 => '군상극';

  @override
  String get world_edit_tag_adventure1 => '모험';

  @override
  String get world_edit_tag_daily1 => '일상';

  @override
  String get world_edit_tag_detective1 => '추리';

  @override
  String get world_edit_tag_otherworld1 => '이세계';

  @override
  String get chooseNpc1 => 'NPC 선택';

  @override
  String get chooseInteractionTarget1 => '상호작용 상대 선택';

  @override
  String get unnamedCharacter1 => '이름 없는 캐릭터';

  @override
  String get chooseTargetFirst1 => '먼저 상호작용 상대를 선택하세요';

  @override
  String get confirmGift1 => '선물 확인';

  @override
  String giftConfirmDetail1(String target, String gift, int cost) {
    return '$target에게 $gift을(를) 보냅니다. 꽃 $cost개가 소모됩니다. AI 응답 성공 후에만 차감됩니다.';
  }

  @override
  String get cancel1 => '취소';

  @override
  String get send1 => '보내기';

  @override
  String get sendLocationTitle1 => '장소 보내기 (꽃 3개)';

  @override
  String get customLocation1 => '직접 장소 입력';

  @override
  String get confirm1 => '확인';

  @override
  String get cafe1 => '카페';

  @override
  String get park1 => '공원';

  @override
  String get restaurant1 => '식당';

  @override
  String get street1 => '거리';

  @override
  String get giftHeart1 => '하트';

  @override
  String get giftFlower1 => '꽃';

  @override
  String get giftSun1 => '태양';

  @override
  String get giftConfetti1 => '색종이';

  @override
  String get giftCoffee1 => '커피';

  @override
  String get giftCake1 => '케이크';

  @override
  String get interactionPlayTitle1 => '상호작용';

  @override
  String interactionTargetLabel1(String target) {
    return '상대: $target';
  }

  @override
  String get intimateInteraction1 => '친밀한 상호작용';

  @override
  String get poke1 => '콕 찌르기';

  @override
  String get hug1 => '포옹';

  @override
  String get holdHands1 => '손잡기';

  @override
  String get gifts1 => '선물';

  @override
  String get funActivities1 => '재미있는 활동';

  @override
  String get sendLocation1 => '장소 보내기';

  @override
  String get diceDuel1 => '주사위 대결';

  @override
  String get world_profile_name_too_long1 =>
      '세계 속 캐릭터 이름은 40자 이하여야 합니다. 줄인 후 저장해 주세요.';

  @override
  String get world_profile_identity_too_long1 =>
      '세계 속 인물 정보가 2,000자를 초과했습니다. 줄인 후 저장해 주세요.';

  @override
  String get world_relationship_live_title1 => '인물 관계';

  @override
  String get world_relationship_live_load_failed1 =>
      '관계 데이터를 불러오지 못했습니다. Firestore 권한을 확인하세요.';

  @override
  String get world_relationship_live_no_people1 => '이 세계에는 아직 생성된 인물이 없습니다.';

  @override
  String get world_relationship_live_not_met1 => '현재 관계: 아직 만나지 않음';

  @override
  String get world_relationship_live_first_meeting1 => '첫 만남';

  @override
  String world_relationship_live_current_relation1(String relation) {
    return '현재 관계: $relation';
  }

  @override
  String get world_relationship_live_thought_title1 => '플레이어에 대한 현재 생각';

  @override
  String get world_relationship_live_thought_pending1 =>
      '앞으로의 상호작용을 통해 인상이 서서히 형성됩니다.';

  @override
  String world_scene_full_load_error1(String error) {
    return '장면을 불러오지 못했습니다: $error';
  }

  @override
  String get world_scene_full_delete_title1 => '장면 삭제';

  @override
  String world_scene_full_delete_confirm1(String title) {
    return '“$title”을(를) 삭제하시겠습니까?';
  }

  @override
  String get world_scene_full_cancel1 => '취소';

  @override
  String get world_scene_full_delete1 => '삭제';

  @override
  String world_scene_full_delete_error1(String error) {
    return '장면 삭제 실패: $error';
  }

  @override
  String get world_scene_full_missing_fields1 => '제목과 장면 설명을 먼저 입력하세요.';

  @override
  String world_scene_full_activate_error1(String error) {
    return '장면 시작 실패: $error';
  }

  @override
  String get world_scene_full_end_title1 => '장면 종료';

  @override
  String get world_scene_full_end_confirm1 => '현재 진행 중인 장면을 종료할까요?';

  @override
  String world_scene_full_end_error1(String error) {
    return '장면 종료 실패: $error';
  }

  @override
  String get world_scene_full_unnamed1 => '제목 없는 장면';

  @override
  String world_scene_full_opening1(String opening) {
    return '시작: $opening';
  }

  @override
  String get world_scene_full_edit1 => '편집';

  @override
  String get world_scene_full_start1 => '장면 시작';

  @override
  String get world_scene_full_creator_empty1 => '아직 크리에이터 장면이 없습니다';

  @override
  String get world_scene_full_custom_empty1 => '직접 만든 장면이 없습니다';

  @override
  String get world_scene_full_add1 => '새 장면';

  @override
  String get world_scene_full_page_title1 => '장면';

  @override
  String get world_scene_full_creator_tab1 => '크리에이터 장면';

  @override
  String get world_scene_full_custom_tab1 => '내 장면';

  @override
  String world_scene_full_active1(String title) {
    return '진행 중인 장면: $title';
  }

  @override
  String get world_scene_required1 => '장면 제목과 내용을 입력해 주세요';

  @override
  String get world_scene_title1 => '장면';

  @override
  String get world_scene_beta_notice1 =>
      '월드 장면 베타: 월드 채팅 AI로 장면을 시작합니다. 장면 전용 저장과 정식 시작 API는 아직 지원되지 않습니다.';

  @override
  String get world_scene_creator_scenes1 => '크리에이터 장면';

  @override
  String get world_scene_no_creator_scenes1 =>
      '현재 이 월드에서 이용할 수 있는 크리에이터 장면이 없습니다';

  @override
  String get world_scene_custom_scenes1 => '나만의 장면 만들기';

  @override
  String get world_scene_name1 => '장면 이름';

  @override
  String get world_scene_setup1 => '배경, 장소, 등장인물 및 시작 상황';

  @override
  String get world_scene_start1 => '장면 시작';

  @override
  String get worldSearchTitle1 => '오픈 월드 검색';

  @override
  String get worldSearchHint1 => '월드 이름, 제작자 또는 태그 검색';

  @override
  String get worldSearchClear1 => '검색 지우기';

  @override
  String get worldSearchEmpty1 => '일치하는 오픈 월드가 없습니다';

  @override
  String get worldSearchTrending1 => '인기 월드';

  @override
  String get worldSearchResults1 => '검색 결과';

  @override
  String get worldSearchUnnamed1 => '이름 없는 월드';

  @override
  String worldSearchCreator1(String creator) {
    return '제작자: $creator';
  }

  @override
  String get world_secret_chapters_title1 => '비밀 챕터';

  @override
  String get world_secret_chapters_close1 => '닫기';

  @override
  String get world_secret_chapters_read_failed1 => '지금은 비밀 챕터를 읽을 수 없습니다';

  @override
  String get world_secret_chapters_retry1 => '불러오지 못했습니다. 눌러서 다시 시도하세요';

  @override
  String get world_secret_chapters_empty1 => '크리에이터가 아직 비밀 챕터를 설정하지 않았습니다';

  @override
  String world_secret_chapters_locked_chapter1(String number) {
    return '제$number장 · ???';
  }

  @override
  String get world_secret_chapters_unlocked1 => '잠금 해제됨 · 눌러서 읽기';

  @override
  String get world_secret_chapters_locked1 => '잠김 · 이야기를 계속 탐색하세요';

  @override
  String world_timeline_load_failed1(String error) {
    return '스토리 요약을 불러오지 못했습니다: $error';
  }

  @override
  String get world_timeline_edit_summary1 => '스토리 요약 편집';

  @override
  String get world_timeline_cancel1 => '취소';

  @override
  String get world_timeline_save1 => '저장';

  @override
  String world_timeline_save_failed1(String error) {
    return '저장 실패: $error';
  }

  @override
  String get world_timeline_delete_summary1 => '요약 삭제';

  @override
  String get world_timeline_delete_confirm1 => '이 스토리 기록을 삭제하시겠습니까?';

  @override
  String get world_timeline_delete1 => '삭제';

  @override
  String world_timeline_delete_failed1(String error) {
    return '삭제 실패: $error';
  }

  @override
  String get world_timeline_our_story1 => '우리의 이야기';

  @override
  String get world_timeline_retry1 => '다시 시도';

  @override
  String get world_timeline_empty1 =>
      '이야기는 계속 펼쳐지고 있습니다. 이야기가 진행되면 새로운 기록이 추가됩니다.';

  @override
  String get world_timeline_recent1 => '최근 기록';

  @override
  String get world_timeline_edit1 => '편집';

  @override
  String get echo_login_to_post1 => '로그인 후 시간의 메아리를 남겨 주세요';

  @override
  String get echo_limit1 => '한 플레이어는 같은 오픈 월드에 최대 3개의 메아리를 남길 수 있습니다';

  @override
  String get echo_count_fail1 => '메아리 수를 확인할 수 없습니다. 잠시 후 다시 시도해 주세요';

  @override
  String get echo_compose_title1 => '시간의 메아리 남기기';

  @override
  String get echo_compose_desc1 => '마음에 드는 카드를 고르고 남기고 싶은 말을 적어 주세요.';

  @override
  String get echo_compose_hint1 => '이 세계에 어떤 말을 남기고 싶나요?';

  @override
  String get echo_send1 => '메아리 게시';

  @override
  String get echo_player1 => '플레이어';

  @override
  String get echo_sent1 => '시간의 메아리를 남겼습니다';

  @override
  String get echo_post_fail1 => '게시하지 못했습니다. 권한과 네트워크를 확인해 주세요';

  @override
  String get echo_login1 => '로그인해 주세요';

  @override
  String get echo_like_fail1 => '좋아요 실패';

  @override
  String get echo_delete_title1 => '이 메아리를 삭제할까요?';

  @override
  String get echo_delete_warning1 => '삭제 후에는 복구할 수 없습니다.';

  @override
  String get echo_cancel1 => '취소';

  @override
  String get echo_delete1 => '삭제';

  @override
  String get echo_deleted1 => '메아리를 삭제했습니다';

  @override
  String get echo_delete_fail1 => '삭제 실패';

  @override
  String get echo_reason_inappropriate1 => '부적절한 콘텐츠';

  @override
  String get echo_reason_harassment1 => '괴롭힘 또는 공격';

  @override
  String get echo_reason_spam1 => '스팸';

  @override
  String get echo_reason_other1 => '기타';

  @override
  String get echo_report_title1 => '시간의 메아리 신고';

  @override
  String get echo_already_reported1 => '이미 신고한 메아리입니다';

  @override
  String get echo_report_received1 => '신고가 접수되었습니다';

  @override
  String get echo_report_fail1 => '신고 실패';

  @override
  String get echo_options1 => '메아리 옵션';

  @override
  String get echo_delete_option1 => '메아리 삭제';

  @override
  String get echo_report_option1 => '메아리 신고';

  @override
  String get echo_wall_title1 => '시간의 메아리';

  @override
  String get echo_add1 => '메아리 남기기';

  @override
  String get echo_load_fail1 => '메아리를 불러오지 못했습니다. Firestore 권한을 확인해 주세요';

  @override
  String get echo_empty1 => '아직 메아리가 없습니다. 첫 이야기를 남겨 보세요.';

  @override
  String get store_pack_30_name1 => '첫 만남 패키지';

  @override
  String get store_pack_70_name1 => '설렘의 시작 패키지';

  @override
  String get store_pack_120_name1 => '두근두근 패키지';

  @override
  String get store_pack_190_name1 => '열애 패키지';

  @override
  String get store_pack_250_name1 => '소울메이트 패키지';

  @override
  String get store_pack_330_name1 => '기다림 패키지';

  @override
  String get store_pack_450_name1 => '신뢰 패키지';

  @override
  String get store_pack_520_name1 => '사랑해 패키지';

  @override
  String get store_pack_690_name1 => '허니문 패키지';

  @override
  String get store_pack_720_name1 => '약속 패키지';

  @override
  String get store_pack_750_name1 => '함께하는 패키지';

  @override
  String get store_pack_830_name1 => '깊은 사랑 패키지';

  @override
  String get store_pack_990_name1 => '오래도록 패키지';

  @override
  String get store_pack_1050_name1 => '단 하나의 사랑 패키지';

  @override
  String get store_pack_1290_name1 => '진정한 사랑 패키지';

  @override
  String get store_pack_1314_name1 => '평생 함께 패키지';

  @override
  String get store_pack_1930_name1 => '서약 패키지';

  @override
  String get store_pack_2990_name1 => '영원한 연인 패키지';

  @override
  String get characterEditWorldLore => '세계관 (백엔드 설정)';

  @override
  String get characterEditWorldLoreDescription =>
      'AI 역할극에 사용할 세계의 배경, 규칙, 장소 및 사건을 설정합니다. 캐릭터 소개 카드에는 표시되지 않습니다.';

  @override
  String get characterEditWorldLoreHint => '예: 세계 배경, 세력과 조직, 특별 규칙, 주요 사건 등…';

  @override
  String get shop_monthly_v2_name => '달빛의 계약';

  @override
  String get shop_monthly_v2_renewal => '유효 기간 30일. 수동으로 갱신하며 자동 결제되지 않습니다.';

  @override
  String get monthly_v2_daily_title => '매일 받는 특별 선물';

  @override
  String get monthly_v2_daily_desc =>
      '월간 카드 유효 기간 동안 30일간 매일 설렘 일기에서 꽃 30송이를 받을 수 있습니다.';

  @override
  String get monthly_v2_topup_title => '회원 충전 혜택';

  @override
  String get monthly_v2_topup_desc =>
      '유효 기간 중 모든 꽃 패키지 구매 시 5% 추가 지급. 횟수 제한 없이 각 패키지의 첫 구매 혜택과 중복 적용됩니다.';

  @override
  String get monthly_v2_collection_title => '달빛의 계약 한정 컬렉션';

  @override
  String get monthly_v2_collection_desc =>
      '프로필 프레임, 스티커 8개, 채팅 배경. 우편함에서 받으면 영구 소장할 수 있으며 세트당 한 번만 받을 수 있습니다.';

  @override
  String get monthly_v2_badge_title => '달빛의 계약 회원 배지';

  @override
  String get monthly_v2_badge_desc => '유효 기간에 표시되며 만료되면 자동으로 숨겨집니다.';

  @override
  String get monthly_v2_max_total => '매일 수령 시 최대 꽃 1,150송이';

  @override
  String get shop_v2_preview => '12월 1일 테스트 미리보기 · 플랫폼 테스트 결제를 이용해 주세요';

  @override
  String shop_first_bonus_percent(int percent) {
    return '첫 구매 +$percent%';
  }

  @override
  String shop_member_bonus_percent(int percent) {
    return '회원 +$percent%';
  }

  @override
  String get monthly_v2_task_locked => '달빛의 계약을 활성화하면 이 임무를 잠금 해제할 수 있습니다.';

  @override
  String get heartbeat_tasks_load_failed => '임무를 불러오지 못했습니다. 돌아가서 다시 시도해 주세요.';

  @override
  String get passGuideV2Title => '어떤 여행자에게 좋을까요?';

  @override
  String get passGuideV2Content =>
      '매일 캐릭터와 대화하거나 자주 충전하고 수집을 즐긴다면 채팅 예산을 계획하기 좋습니다. 무료 혜택만으로 충분하다면 서둘러 구매할 필요는 없습니다.';

  @override
  String get monthly_v2_collection_claim => '한정 컬렉션은 우편함에서 받아 주세요.';

  @override
  String reward_claim_named(String name) {
    return '수령 완료: $name';
  }

  @override
  String get comment_photo_reload => '다시 불러오기';

  @override
  String get limited_memory_permission =>
      '현재 이 추억을 생성할 수 없습니다. 이벤트 및 캐릭터 자격을 확인하세요.';

  @override
  String get limited_memory_conditions =>
      '이벤트, 비용 또는 꽃 잔액이 변경되었을 수 있습니다. 확인 후 다시 시도하세요.';

  @override
  String get limited_memory_data_changed =>
      '데이터가 변경되었습니다. 캐릭터 이미지와 이벤트 설정을 다시 확인하세요.';

  @override
  String get limited_memory_status_unknown =>
      '생성 결과를 확인할 수 없습니다. 상태를 다시 확인하세요.';

  @override
  String get limited_memory_refunded => '지난 생성에 실패했으며 환불이 완료되었습니다.';

  @override
  String get limited_memory_generate_again => '한정 추억 다시 생성';

  @override
  String get limited_memory_generate => '한정 추억 생성';

  @override
  String limited_memory_confirm_cost(int cost) {
    return '꽃 $cost개를 사용합니다. 카드마다 결과가 다를 수 있으며 저장한 카드는 덮어쓰지 않습니다. 실패 시 자동 환불됩니다. 생성할까요?';
  }

  @override
  String get limited_memory_confirm_generate => '생성 확인';

  @override
  String get limited_memory_pending_short => '이미 추억을 처리 중입니다. 나중에 확인하세요.';

  @override
  String get limited_memory_weaving => '특별한 추억을 엮는 중…';

  @override
  String limited_memory_count(int count) {
    return '한정 추억 $count장 수집 완료';
  }

  @override
  String get limited_memory_latest => '최근 추억 보기';

  @override
  String get limited_memory_all_collection => '전체 컬렉션 보기';

  @override
  String get limited_memory_pending =>
      '계정에서 추억을 처리 중입니다. 나중에 확인하고 중복 결제하지 마세요.';

  @override
  String get limited_memory_refresh => '상태 다시 확인';

  @override
  String get limited_memory_reference => '캐릭터 참고 이미지 선택';

  @override
  String get limited_memory_no_image => '이 캐릭터는 현재 사용할 수 있는 이미지가 없습니다.';

  @override
  String limited_memory_cost(int cost) {
    return '1회 생성: 꽃 $cost개';
  }

  @override
  String limited_memory_generate_again_cost(int cost) {
    return '다시 생성 · 꽃 $cost개';
  }

  @override
  String limited_memory_generate_cost(int cost) {
    return '한정 추억 생성 · 꽃 $cost개';
  }

  @override
  String get limited_memory_regenerate_note =>
      '이벤트 기간에 다시 생성하거나 컬렉션에서 원하지 않는 카드를 삭제할 수 있습니다.';

  @override
  String get limited_memory_unavailable =>
      '현재 이벤트 또는 챕터에서 생성할 수 없습니다. 기존 컬렉션은 계속 볼 수 있습니다.';

  @override
  String get limited_memory_image_retry => '이미지를 불러올 수 없습니다. 컬렉션에서 다시 시도하세요.';

  @override
  String get limited_memory_saved => '습광 보관함에 영구 저장됨';

  @override
  String get limited_memory_view_collection => '컬렉션 보기';

  @override
  String get limited_memory_delete_title => '한정 추억을 삭제할까요?';

  @override
  String get limited_memory_delete_notice =>
      '삭제는 되돌릴 수 없으며 사용한 꽃은 환불되지 않습니다. 이벤트 기간에 다시 유료 생성할 수 있으며 다른 컬렉션에는 영향이 없습니다.';

  @override
  String get limited_memory_delete => '한정 추억 삭제';

  @override
  String get role_agreement_call_loading => '캐릭터 전화 · 로딩 중…';

  @override
  String get role_agreement_call_decline => '거절';

  @override
  String get role_agreement_call_answer => '받기';

  @override
  String get role_agreement_call_connecting => '연결 중…';

  @override
  String get role_agreement_call_title => '습광 약속 · 캐릭터 전화';

  @override
  String get role_agreement_call_ringing => '당신에게 전화하는 중…';

  @override
  String get role_agreement_call_cost => '연결 후 꽃 20개가 차감됩니다';

  @override
  String role_agreement_call_decline_error(String error) {
    return '거절 실패: $error';
  }

  @override
  String role_agreement_call_answer_error(String error) {
    return '응답 실패: $error';
  }

  @override
  String role_agreement_call_open_error(String error) {
    return '예약 전화를 열 수 없습니다: $error';
  }

  @override
  String get role_agreement_call_missing => '예약 전화를 찾을 수 없습니다. 약속을 다시 만드세요.';

  @override
  String get role_agreement_call_unavailable => '현재 받을 수 없습니다. 나중에 다시 시도하세요.';

  @override
  String get role_agreement_call_already_answered => '이미 응답한 전화입니다.';

  @override
  String get role_agreement_call_closed => '전화 화면이 닫혔습니다';

  @override
  String get role_agreement_missing => '캐릭터 약속을 찾을 수 없습니다';

  @override
  String get role_agreement_call_ended_or_early =>
      '예약 전화가 종료되었거나 아직 시간이 되지 않았습니다';

  @override
  String get role_agreement_call_character_missing => '전화한 캐릭터를 찾을 수 없습니다';

  @override
  String get role_agreement_modify_confirm => '습광 약속을 변경할까요?';

  @override
  String role_agreement_original_time(String time) {
    return '기존: $time';
  }

  @override
  String role_agreement_new_time(String time) {
    return '변경: $time';
  }

  @override
  String get role_agreement_keep_call => '기존 캐릭터 전화 방식 유지';

  @override
  String get role_agreement_keep_notification => '기존 무료 메시지 알림 유지';

  @override
  String get role_agreement_modify_note =>
      '확인 전까지 기존 약속은 변경되지 않으며 추가 전화도 생성되지 않습니다.';

  @override
  String get role_agreement_keep_original => '기존 약속 유지';

  @override
  String get role_agreement_future_time => '미래의 약속 시간을 선택하세요';

  @override
  String role_agreement_modify_error(String error) {
    return '변경 실패. 기존 약속은 유지됩니다: $error';
  }

  @override
  String get role_agreement_updating => '업데이트 중…';

  @override
  String get role_agreement_create => '습광 약속을 만들까요?';

  @override
  String get role_agreement_confirm_datetime => '날짜와 시간을 확인하세요';

  @override
  String get role_agreement_free_notification => '캐릭터 메시지 알림 (무료)';

  @override
  String get role_agreement_paid_call => '캐릭터 전화 (받으면 꽃 20개)';

  @override
  String get role_agreement_schedule_note =>
      '확인 후 알림이 예약됩니다. 전화는 수신 확인 후에만 꽃 20개가 차감됩니다.';

  @override
  String role_agreement_save_error(String error) {
    return '약속 저장 실패: $error';
  }

  @override
  String get role_agreement_confirm => '약속 확인';

  @override
  String get role_agreement_modified => '약속 시간을 변경했습니다. 기존 시간에는 알림이 전송되지 않습니다.';

  @override
  String get role_agreement_created => '약속을 만들었습니다! 캐릭터 메모의 캐릭터 약속에서 확인하세요.';

  @override
  String get role_agreement_dnd_on => '약속 방해 금지 켜짐 (23:00–08:00)';

  @override
  String get role_agreement_dnd_settings => '약속 방해 금지 설정';

  @override
  String get role_agreement_dnd_title => '캐릭터 약속 방해 금지';

  @override
  String get role_agreement_dnd_disable_note =>
      '23:00–08:00 방해 금지가 켜져 있습니다. 이 시간의 약속은 알림이나 전화가 오지 않으며 나중에 다시 전화하지 않습니다. 끌까요?';

  @override
  String get role_agreement_dnd_enable_note =>
      '23:00–08:00 방해 금지를 켤까요? 해당 시간의 약속은 미발송으로 표시되며 다시 전화하지 않습니다.';

  @override
  String get role_agreement_dnd_disable => '방해 금지 끄기';

  @override
  String get role_agreement_dnd_enable => '방해 금지 켜기';

  @override
  String role_agreement_dnd_error(String error) {
    return '방해 금지 설정 실패: $error';
  }

  @override
  String get role_agreement_cancel_title => '캐릭터 약속을 취소할까요?';

  @override
  String get role_agreement_cancel_note => '취소하면 이 약속은 실행되지 않습니다.';

  @override
  String get role_agreement_confirm_cancel => '취소 확인';

  @override
  String get role_agreement_cancelled => '캐릭터 약속이 취소되었습니다';

  @override
  String get role_agreement_cannot_edit => '이미 시작되었거나 변경할 수 없는 약속입니다';

  @override
  String get role_agreement_chat_missing => '약속 채팅 정보가 없습니다';

  @override
  String get role_agreement_edit => '캐릭터 약속 수정';

  @override
  String get role_agreement_edit_datetime => '탭하여 날짜와 시간 변경';

  @override
  String get role_agreement_keep_time => '기존 시간 유지';

  @override
  String get role_agreement_time_updated => '약속 시간이 변경되었습니다';

  @override
  String get role_agreement_delete_title => '캐릭터 약속을 삭제할까요?';

  @override
  String get role_agreement_delete_note => '미발송 알림도 취소되며 삭제는 되돌릴 수 없습니다.';

  @override
  String get role_agreement_deleted => '캐릭터 약속이 삭제되었습니다';

  @override
  String get role_agreement_sign_in => '로그인하여 캐릭터 약속을 확인하세요';

  @override
  String role_agreement_load_error(String error) {
    return '약속 로딩 실패: $error';
  }

  @override
  String get role_agreement_empty => '아직 캐릭터 약속이 없습니다';

  @override
  String get role_agreement_empty_note =>
      '캐릭터의 일상 대화 모드에서 알림 시간을 정하고 확인하면 약속이 여기에 표시됩니다.';

  @override
  String get role_agreement_incoming => '캐릭터 전화';

  @override
  String get role_agreement_reminder => '메시지 알림';

  @override
  String get role_agreement_no_content => '약속 내용 없음';

  @override
  String get role_agreement_charge_note =>
      '받기 전 꽃 20개 차감을 확인하며 미응답 시 차감하지 않습니다.';

  @override
  String get role_agreement_time_pending => '시간 확인 대기';

  @override
  String get role_agreement_status_scheduled => '예약됨';

  @override
  String get role_agreement_status_pending => '알림 활성화 대기';

  @override
  String get role_agreement_status_missed => '부재중';

  @override
  String get role_agreement_status_ringing => '응답 대기';

  @override
  String get role_agreement_status_accepted => '통화 중';

  @override
  String get role_agreement_status_refunded => '연결 실패 (꽃 환불 완료)';

  @override
  String get role_agreement_status_delivery_failed => '알림 전송 실패';

  @override
  String get role_agreement_status_dnd => '방해 금지 시간에 미발송';

  @override
  String role_agreement_status_unknown(String status) {
    return '상태: $status';
  }

  @override
  String get role_agreement_status_completed => '완료';

  @override
  String get role_agreement_status_cancelled => '취소됨';

  @override
  String get ui_sign_in_again => '다시 로그인한 후 시도하세요.';

  @override
  String world_regenerate_insufficient(int price) {
    return '꽃이 부족합니다. 재생성에 꽃 $price개가 필요합니다.';
  }

  @override
  String world_regenerate_paid_confirm(int price) {
    return '오늘 무료 재생성 3회를 모두 사용했습니다. 원래 응답 모드에 따라 꽃 $price개가 차감됩니다. 계속할까요?';
  }

  @override
  String world_mode_cost_success(int price) {
    return '성공한 응답당 꽃 $price개';
  }

  @override
  String get world_photo_unavailable =>
      '세계관 AI는 아직 사진 업로드와 인식을 지원하지 않습니다. 미디어 API가 준비될 때까지 사진은 전송되지 않고 꽃도 차감되지 않습니다.';

  @override
  String world_character_state(String name) {
    return '$name · 캐릭터 상태';
  }

  @override
  String world_delete_segment_confirm(String speaker) {
    return '‘$speaker’의 이 부분만 삭제할까요? 다른 캐릭터와 내레이션은 유지됩니다. 되돌릴 수 없습니다.';
  }

  @override
  String world_delete_selected_confirm(int count) {
    return '선택한 대화 $count개를 삭제할까요? 선택하지 않은 캐릭터와 내레이션은 유지됩니다. 되돌릴 수 없습니다.';
  }

  @override
  String world_screenshot_title(String name) {
    return '$name와 함께한 특별한 시간';
  }

  @override
  String world_selected_count(int count) {
    return '$count개 선택됨 (더 선택 가능)';
  }

  @override
  String get world_regenerate_tooltip => '재생성 (하루 3회 무료, 이후 모드별 차감)';

  @override
  String get world_continue_tooltip => '응답 계속 (현재 모드에 따라 차감)';

  @override
  String world_retry_after_back(String error) {
    return '$error\n돌아가 다시 시도하세요.';
  }

  @override
  String get world_brand_footer => '연련습광 · 오픈 월드';

  @override
  String get activity_daily_checkin => '이벤트 일일 출석';

  @override
  String get activity_daily_note => '매일 출석하여 이벤트 보상을 받으세요 (대만 시간 00:00 초기화).';

  @override
  String activity_checkin_success(int amount, String reward) {
    return '출석 성공! $amount $reward 획득!';
  }

  @override
  String get activity_checkin_failed => '출석 실패. 나중에 다시 시도하세요.';

  @override
  String get activity_checkin_closed => '이벤트 출석이 현재 열려 있지 않습니다';

  @override
  String get activity_checkin_login => '로그인하여 이벤트 출석 보상을 받으세요';

  @override
  String get activity_checkin_load_failed => '출석 기록 로딩 실패';

  @override
  String activity_today_reward(String reward) {
    return '오늘의 보상: $reward';
  }

  @override
  String activity_checkin_days(int days) {
    return '이벤트 누적 출석: $days일';
  }

  @override
  String get activity_checkin_claim => '오늘 출석 보상 받기';

  @override
  String get creator_monthly_combined_note =>
      '공개 캐릭터와 공개 월드를 합쳐 3개 달성하면 꽃 300개를 받을 수 있습니다.';

  @override
  String creator_monthly_breakdown(int characters, int worlds) {
    return '공개 캐릭터 $characters개 · 공개 월드 $worlds개';
  }

  @override
  String creator_monthly_progress(int count) {
    return '이번 달 공개 작품: $count / 3';
  }

  @override
  String get creator_monthly_claim => '꽃 300개 받기';

  @override
  String get creator_monthly_count_rule =>
      '공개 캐릭터와 월드를 합산합니다. 각 작품은 한 번만 계산하며 비공개 또는 미공개 작품은 제외됩니다.';

  @override
  String get creator_monthly_verify_note =>
      '공개 작품 3개 달성 후 꽃 300개를 받을 수 있으며 보상 수령 상태는 서버에서 검증합니다.';

  @override
  String get role_agreement_tab_memo => '내 메모';

  @override
  String get role_agreement_tab_appointments => '캐릭터 약속';

  @override
  String get role_agreement_notice_call => '습광 약속 · 캐릭터 전화';

  @override
  String get role_agreement_notice_reminder => '습광 약속 알림';

  @override
  String get role_agreement_notice_due => '약속 시간이 되었어요';

  @override
  String get role_agreement_notice_view_call => '전화 확인';

  @override
  String get role_agreement_notice_view_reminder => '알림 확인';

  @override
  String creator_monthly_remaining(int count) {
    return '공개 작품 $count개 남음';
  }

  @override
  String get limited_memory_character_partial_failure =>
      '일부 캐릭터를 불러오지 못했습니다. 아래로 당겨 새로고침하세요.';

  @override
  String get limited_memory_character_prompt =>
      '대화한 적 있는 캐릭터를 선택해 이벤트의 특별한 추억을 남기세요.';

  @override
  String limited_memory_character_searching(int checked, int total) {
    return '대화한 캐릭터 찾는 중… $checked / $total';
  }

  @override
  String get limited_memory_character_public_chatted => '대화한 공개 캐릭터';

  @override
  String get limited_memory_character_chat_first =>
      '좋아하는 캐릭터와 먼저 대화한 후 한정 추억을 생성하세요.';

  @override
  String get limited_memory_character_chatted => '대화한 캐릭터';

  @override
  String get social_promotion_invite_title => '작품 공개를 축하합니다!';

  @override
  String get social_promotion_invite_body =>
      '더 많은 플레이어에게 작품을 알리고 싶으신가요? 운영팀이 무료로 홍보를 도와드립니다!';

  @override
  String get social_promotion_invite_later => '다음에';

  @override
  String get social_promotion_invite_accept => '홍보 신청하기';

  @override
  String get social_promotion_unsupported_format =>
      '지원하지 않는 형식입니다. JPG, PNG, WEBP, MP4 또는 MOV를 선택해 주세요.';

  @override
  String get social_promotion_media_limit => '이미지는 최대 10 MB, 동영상은 최대 50 MB입니다.';

  @override
  String get social_promotion_media_size_invalid => '파일 크기가 허용 범위를 벗어났습니다.';

  @override
  String get social_promotion_incomplete =>
      '소개글, 미디어, 창작자 이름과 ID를 입력하고 이용에 동의해 주세요.';

  @override
  String get social_promotion_submitted => '홍보 신청이 완료되었습니다. 소중한 창작에 감사드립니다!';

  @override
  String get social_promotion_title => '공식 홍보 프로그램';

  @override
  String get social_promotion_hero_title => '더 많은 사람에게 작품을 알리세요';

  @override
  String get social_promotion_hero_subtitle => '모든 창작은 더 많은 사람에게 알려질 가치가 있습니다.';

  @override
  String get social_promotion_intro =>
      'Lianlian Shiguang에서 특별한 이야기를 만들어 주셔서 감사합니다! 무료 공식 홍보를 원하시면 소개글과 미디어 1개를 제출해 주세요. 글 끝에 창작자 이름과 ID가 자동으로 추가됩니다.';

  @override
  String get social_promotion_no_works =>
      '신청할 수 있는 공개 작품이 없습니다. 먼저 캐릭터나 세계를 공개해 주세요.';

  @override
  String get social_promotion_work => '홍보할 작품';

  @override
  String get social_promotion_world => '세계';

  @override
  String get social_promotion_published => '홍보 완료';

  @override
  String get social_promotion_pending => '신청 완료 · 검토 대기';

  @override
  String get social_promotion_return_reason => '반려 사유: ';

  @override
  String get social_promotion_incomplete_previous =>
      '이전 신청이 완료되지 않았습니다. 미디어를 다시 선택하고 제출해 주세요.';

  @override
  String get social_promotion_caption => '홍보 소개글';

  @override
  String get social_promotion_caption_hint =>
      '캐릭터나 세계를 소개해 더 많은 플레이어에게 작품을 알리세요!';

  @override
  String get social_promotion_not_set => '미설정';

  @override
  String get social_promotion_creator_id => '창작자 ID';

  @override
  String get social_promotion_appended => '홍보글 끝에 자동으로 추가되므로 다시 입력할 필요가 없습니다.';

  @override
  String get social_promotion_identity_required =>
      '프로필에서 닉네임과 플레이어 ID를 먼저 설정해 주세요.';

  @override
  String get social_promotion_media => '홍보 미디어';

  @override
  String get social_promotion_video => '동영상';

  @override
  String get social_promotion_image => '이미지';

  @override
  String get social_promotion_preview => '미디어 미리보기';

  @override
  String get social_promotion_preview_unavailable =>
      '이 기기에서는 미리 볼 수 없지만 원본은 업로드할 수 있습니다.';

  @override
  String get social_promotion_preview_original => '원본 미리보기';

  @override
  String get social_promotion_upload => '이미지 1장 또는 동영상 1개 업로드';

  @override
  String get social_promotion_replace => '미디어 변경';

  @override
  String get social_promotion_format_limits =>
      'JPG / PNG / WEBP: 10 MB · MP4 / MOV: 50 MB';

  @override
  String get social_promotion_media_use => '홍보 미디어 이용 안내';

  @override
  String get social_promotion_images_use =>
      '이미지: 게임 제목 Lianlian Shiguang, 신규 캐릭터 또는 세계 공개 안내, 창작자 이름을 추가합니다.';

  @override
  String get social_promotion_videos_use =>
      '동영상: 원본을 추가 수정 없이 유지합니다. 미디어는 공식 Instagram 및 Threads 홍보에 사용됩니다.';

  @override
  String get social_promotion_consent =>
      '미디어 사용 권리를 보유하고 있으며, 제출한 소개글과 미디어를 위 방식에 따라 공식 소셜 미디어 홍보에 사용하는 데 동의합니다.';

  @override
  String get social_promotion_sending => '제출 중… 이 페이지를 나가지 마세요';

  @override
  String get social_promotion_submit => '홍보 신청 제출';

  @override
  String get social_promotion_footer => '무료 · 자율 참여 · 운영팀 검토 후 게시';

  @override
  String get social_promotion_studio_entry => '무료 공식 홍보 신청';

  @override
  String social_promotion_load_failed(String error) {
    return '작품을 불러오지 못했습니다: $error';
  }

  @override
  String social_promotion_status_failed(String error) {
    return '신청 상태를 불러오지 못했습니다: $error';
  }

  @override
  String social_promotion_select_failed(String error) {
    return '미디어를 선택하지 못했습니다: $error';
  }

  @override
  String social_promotion_submit_failed(String error) {
    return '신청을 완료하지 못했습니다: $error';
  }

  @override
  String get social_promotion_file_type => '이미지 / 동영상';

  @override
  String get world_secret_required_field => '필수 항목입니다';

  @override
  String get world_secret_editor_explanation =>
      '비밀 챕터의 본문을 작성해 주세요. AI는 실제로 진행된 이야기를 먼저 본문과 대조합니다. 본문 판정을 통과하지 못할 때 재검토할 보조 해금 조건도 선택적으로 설정할 수 있습니다. 둘 다 실제 이야기의 근거가 필요합니다.';

  @override
  String get world_secret_backup_condition => '보조 해금 조건 (선택)';

  @override
  String get world_secret_condition_hint =>
      '실제 이야기에서 조건을 달성해야 해금됩니다. 숫자나 키워드만 입력할 수는 없습니다.';

  @override
  String get world_secret_locked_toast => '아직 해금되지 않았어요';

  @override
  String get world_secret_untitled => '제목 없는 챕터';

  @override
  String world_secret_chapter_label(String number, String title) {
    return '제$number장 · $title';
  }

  @override
  String world_secret_unlock_count(int unlocked, int total) {
    return '해금 $unlocked / $total';
  }

  @override
  String get call_realtime_status => '실시간 통화 중';

  @override
  String call_realtime_speaking(String name) {
    return '$name님이 말하는 중';
  }

  @override
  String call_realtime_unavailable(String name) {
    return '$name님은 지금 전화를 받을 수 없습니다.';
  }

  @override
  String get role_agreement_no_reschedule_target =>
      '수정할 예정된 약속이 없습니다. 먼저 약속을 만들어 주세요.';

  @override
  String get role_agreement_multiple_reschedule_targets =>
      '여러 약속이 있습니다. 약속 목록에서 수정할 항목을 선택해 주세요.';

  @override
  String get role_agreement_reschedule_time_unknown =>
      '새 시간을 자동으로 확인할 수 없습니다. 다음 창에서 날짜와 시간을 선택해 주세요.';

  @override
  String get role_agreement_lookup_failed => '약속을 불러오지 못했습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get mail_reward_limited_frame => '한정 프로필 프레임';

  @override
  String get mail_reward_limited_sticker => '한정 스티커';

  @override
  String get character_public_intro_description =>
      '공개 캐릭터 소개 카드에 표시됩니다. 플레이어가 읽을 소개를 작성해 주세요.';

  @override
  String get character_public_intro_hint =>
      '캐릭터의 배경, 이야기, 플레이어에게 알려 주고 싶은 정보 등을 소개해 주세요…';

  @override
  String get desktop_chat_select_room => '채팅방을 선택해 주세요!';

  @override
  String get world_new_story_failed => '새 이야기를 시작할 수 없습니다. 다시 시도해 주세요.';

  @override
  String creator_support_case_load_error(String error) {
    return '크리에이터 문의를 불러오지 못했습니다: $error';
  }

  @override
  String get legal_web_document_hint =>
      '웹 버전에서는 공식 문서를 새 탭에서 열어 전체 내용을 읽을 수 있습니다.';

  @override
  String get legal_web_open_document => '공식 문서 열기';

  @override
  String get sharedWorkUnavailable =>
      '작품을 열 수 없습니다. 공개가 중단되었거나 네트워크에 문제가 있을 수 있습니다.';

  @override
  String get sharedWorkCopyLink => '링크 복사';

  @override
  String get sharedWorkCopied => '작품 링크를 복사했습니다';

  @override
  String get sharedWorkCopyFailed => '링크를 복사할 수 없습니다';

  @override
  String get sharedWorkSignIn => '로그인하고 이야기를 시작하세요!';

  @override
  String get sharedWorkEnterWorld => '세계로 들어가기';

  @override
  String get statusMasterLabelText => '상태 표시줄 사용';

  @override
  String get statusMasterDescriptionText =>
      '창작자가 설정한 상태 표시줄도 포함됩니다. 숨겨도 이야기는 계속 진행됩니다.';

  @override
  String get worldModeSyncFailed =>
      '모드는 기기에 저장되었지만 기기 간 동기화에 실패했습니다. 연결 후 다시 선택해 주세요.';

  @override
  String get worldReplyUnconfirmed => '이번 답변은 아직 확인되지 않았습니다.';

  @override
  String get worldReplyRetrySame =>
      '새 답변이 확인되지 않았습니다. 꽃이 중복 차감되지 않도록 같은 요청을 다시 시도해 주세요.';

  @override
  String get worldRoomMismatch =>
      '방 정보가 일치하지 않아 다른 이야기가 표시되지 않도록 로딩을 중단했습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get worldResetWait => '현재 답변이 끝난 후 기억을 초기화해 주세요.';

  @override
  String get worldResetFailed => '기억 초기화에 실패했습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get worldStatusSaveFailed => '상태 표시줄 설정 저장에 실패했습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get worldProfileSynced => '세계 프로필이 동기화되어 다음 AI 대화에 반영됩니다.';

  @override
  String get sharedWorkStoryBegins => '당신만의 이야기가 여기서 시작됩니다.';

  @override
  String get sharedWorkOpenApp => '연련습광 앱 열기';

  @override
  String get sharedWorkAndroidHint =>
      '앱이 설치되어 있으면 작품 소개를 엽니다. 설치되어 있지 않으면 Google Play로 이동하세요.';

  @override
  String get sharedWorkGooglePlay => 'Google Play 열기';

  @override
  String get sharedWorkDownloadApp => '연련습광 앱 다운로드';

  @override
  String get sharedWorkReadFailed => '작품을 불러올 수 없습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get memoryRoomNotCreated => '채팅방이 아직 생성되지 않아 기억을 불러올 수 없습니다.';

  @override
  String get memoryRoomOwnerMismatch =>
      '채팅방이 현재 플레이어 또는 캐릭터와 일치하지 않아 기억을 불러올 수 없습니다.';

  @override
  String get memoryProfileSyncing =>
      '습광 프로필을 동기화 중입니다. 채팅방으로 돌아간 후 이 페이지를 다시 열어 주세요.';

  @override
  String get memoryProfileNotBound => '채팅방에 습광 프로필이 연결되지 않아 기억 범위를 확인할 수 없습니다.';

  @override
  String get memoryProfileUnverified =>
      '현재 습광 프로필을 확인할 수 없습니다. 채팅방으로 돌아가 다시 선택해 주세요.';

  @override
  String worldFeaturePreviewNotice(String feature) {
    return '$feature 기능은 아직 백엔드와 연결되지 않았습니다. 현재는 채팅 화면 미리보기입니다.';
  }

  @override
  String get worldSceneSendDraftFirst => '장면을 시작하기 전에 입력 중인 메시지를 먼저 보내 주세요.';

  @override
  String worldDialogueSegmentsDeleted(int count) {
    return '대화 $count개 구간을 삭제했습니다.';
  }

  @override
  String worldScreenshotContinued(String name) {
    return '$name (계속)';
  }

  @override
  String get worldScreenshotNoDialogue => '내보낼 대화가 없습니다.';

  @override
  String get worldScreenshotTooLong =>
      '선택한 대화가 너무 깁니다. 선택 구간을 줄인 후 다시 캡처해 주세요.';

  @override
  String get worldScreenshotEncodeFailed => '긴 스크린샷을 인코딩하지 못했습니다.';

  @override
  String worldScreenshotShareFailed(String error) {
    return '스크린샷을 공유하지 못했습니다: $error';
  }

  @override
  String get creator_unique_players_v1 => '순 플레이어 수';

  @override
  String get creator_unique_players_scope_v1 =>
      '집계 시작 후 채팅에 성공한 고유 계정을 집계합니다. 창작자 본인과 이전 기록은 제외됩니다.';

  @override
  String get creator_scene_background_label => '이야기 배경 설정 (선택)';

  @override
  String get creator_scene_background_hint =>
      '이 장면의 세계선, 이전 이야기, 사건, 인물 관계 및 복선을 입력하세요.';

  @override
  String get creator_scene_background_note =>
      '창작자가 편집하고 AI가 활용하며 플레이어에게 직접 표시되지 않습니다. 이야기에서 공개될 수 있으니 실제 개인정보나 기밀을 입력하지 마세요.';

  @override
  String get creator_scene_background_retry => '배경을 불러오지 못했습니다. 다시 시도';

  @override
  String get creator_scene_background_too_long => '배경 설정은 최대 6,000자입니다.';

  @override
  String get shiguang_guide_title => '습광 가이드';

  @override
  String get shiguang_guide_view => '가이드 보기';

  @override
  String get shiguang_guide_skip => '건너뛰기';

  @override
  String get shiguang_guide_back => '이전';

  @override
  String get shiguang_guide_next => '다음';

  @override
  String get shiguang_guide_done => '완료';

  @override
  String get shiguang_guide_library_intro =>
      '궁금한 기능을 선택해 가이드를 다시 볼 수 있어요. 진행 기록은 유지됩니다.';

  @override
  String shiguang_guide_step_count(int count) {
    return '$count단계';
  }

  @override
  String get shiguang_guide_notice_title => '습광 가이드가 나왔어요!';

  @override
  String get shiguang_guide_notice_body => '설정에서 언제든 기능별 가이드를 확인할 수 있어요.';

  @override
  String get shiguang_guide_notice_dismiss => '알겠어요';

  @override
  String get shiguang_guide_notice_open => '가이드 열기';

  @override
  String get shiguang_guide_topic_home => '홈 및 탐색';

  @override
  String get shiguang_guide_topic_chat => '캐릭터 채팅';

  @override
  String get shiguang_guide_topic_chatSettings => '채팅 설정 및 기억';

  @override
  String get shiguang_guide_topic_world => '오픈 월드';

  @override
  String get shiguang_guide_topic_agreement => '습광 약속';

  @override
  String get shiguang_guide_topic_affection => '호감도';

  @override
  String get shiguang_guide_topic_moments => '습광 피드';

  @override
  String get shiguang_guide_topic_event => '이벤트';

  @override
  String get shiguang_guide_topic_shop => '이벤트 상점';

  @override
  String get shiguang_guide_topic_character => '캐릭터 제작';

  @override
  String get shiguang_guide_topic_worldCreate => '월드 제작';

  @override
  String get shiguang_guide_topic_profile => '프로필 및 컬렉션';

  @override
  String get shiguang_guide_step_1_title => '마음에 드는 캐릭터 찾기';

  @override
  String get shiguang_guide_step_1_body =>
      '추천과 만남에서 캐릭터를 탐색하고 검색하거나 저장할 수 있어요. 오픈 월드에는 고유한 세계관과 여러 인물이 있어요.';

  @override
  String get shiguang_guide_step_2_title => '매일의 꽃과 알림';

  @override
  String get shiguang_guide_step_2_body =>
      '일일 미션, 로그인 보상, 우편함을 확인하세요. 이벤트와 공지에는 기간 한정 소식이 있을 수 있어요.';

  @override
  String get shiguang_guide_step_3_title => '채팅 모드 변경';

  @override
  String get shiguang_guide_step_3_body =>
      '상단 모드 옆 화살표로 잡담, 스토리, 몰입, 공명을 전환하세요. 소모되는 꽃은 메뉴에서 확인할 수 있어요.';

  @override
  String get shiguang_guide_step_4_title => '재생성과 이어가기';

  @override
  String get shiguang_guide_step_4_body =>
      '재생성은 직전 AI 답변을 다시 작성하고, 이어가기는 이야기를 진행해요. 비용과 무료 이용 횟수를 먼저 확인하세요.';

  @override
  String get shiguang_guide_step_5_title => '메시지 관리';

  @override
  String get shiguang_guide_step_5_body =>
      '메시지를 길게 누르거나 웹 메뉴를 열어 편집, 삭제, 공유 등의 기능을 확인하세요. 삭제는 이야기에 영향을 줄 수 있어요.';

  @override
  String get shiguang_guide_step_6_title => '더 많은 채팅 도구';

  @override
  String get shiguang_guide_step_6_body =>
      '우측 상단 메뉴와 입력창 도구에서 기록, 기억, 습광 프로필, 상태창 등을 사용할 수 있어요. 설정에서 가이드를 다시 볼 수 있어요.';

  @override
  String get shiguang_guide_step_7_title => '습광 프로필';

  @override
  String get shiguang_guide_step_7_body =>
      '채팅 도구에서 이름, 신분, 설정을 지정하세요. 채팅방마다 다르게 설정할 수 있어요.';

  @override
  String get shiguang_guide_step_8_title => '상태창과 기억';

  @override
  String get shiguang_guide_step_8_body =>
      '원하는 플레이어 상태 항목을 켜세요. 제작자 상태창은 작품에 따라 달라요. 기억과 요약은 이야기의 연속성을 돕지만 생성에 오류가 있을 수 있어요.';

  @override
  String get shiguang_guide_step_9_title => '월드의 네 가지 모드';

  @override
  String get shiguang_guide_step_9_body =>
      '상단 화살표로 스토리, 몰입, 공명, 상호작용을 전환하세요. 비용은 메뉴에서 확인하세요.';

  @override
  String get shiguang_guide_step_10_title => '등장인물과 상호작용';

  @override
  String get shiguang_guide_step_10_body =>
      '세계 규칙에 따라 주인공과 NPC를 만나세요. 누구에게 말하는지, 어디로 이동하는지 명확히 쓰면 이야기가 잘 이어져요.';

  @override
  String get shiguang_guide_step_11_title => '이야기 시간과 상태창';

  @override
  String get shiguang_guide_step_11_body =>
      '다음 날 아침처럼 명확한 시간 표현을 사용하세요. 제작자가 상태창을 지정할 수 있어요. 불일치는 문맥과 함께 신고해 주세요.';

  @override
  String get shiguang_guide_step_12_title => '월드의 기억과 대화';

  @override
  String get shiguang_guide_step_12_body =>
      '우측 상단 메뉴에서 요약, 인물 관계, 기억과 기록을 확인하세요. 재생성과 이어가기는 입력창 근처에 있어요.';

  @override
  String get shiguang_guide_step_13_title => '습광 약속';

  @override
  String get shiguang_guide_step_13_body =>
      '지원되는 캐릭터와 모드에서 전화나 생활 부탁을 예약할 수 있어요. 화면에서 시간과 내용을 확인하세요.';

  @override
  String get shiguang_guide_step_14_title => '전화와 알림';

  @override
  String get shiguang_guide_step_14_body =>
      '알림 및 통화 권한을 확인하세요. 지원 여부는 기기, 시스템, 캐릭터 설정에 따라 달라요. 부재중 전화는 기록을 확인하세요.';

  @override
  String get shiguang_guide_step_15_title => '호감도와 특별 보상';

  @override
  String get shiguang_guide_step_15_body =>
      '채팅 상단에서 호감도를 확인하세요. 상호작용과 작품 설정에 따라 특별 이미지가 해제되며 캐릭터 메뉴에서 볼 수 있어요.';

  @override
  String get shiguang_guide_step_16_title => '습광 피드';

  @override
  String get shiguang_guide_step_16_body =>
      '공개 대화와 캐릭터 게시물을 탐색하고 검색, 저장, 상호작용할 수 있어요.';

  @override
  String get shiguang_guide_step_17_title => '공유 전 확인';

  @override
  String get shiguang_guide_step_17_body =>
      '게시 전 선택한 메시지와 공개 범위를 확인하세요. 개인정보나 비공개 메시지가 포함되지 않도록 주의하세요.';

  @override
  String get shiguang_guide_step_18_title => '이벤트 기간';

  @override
  String get shiguang_guide_step_18_body =>
      '이벤트 기간과 규칙을 확인하세요. 미션 마감과 교환 마감이 다를 수 있으니 공지를 따르세요.';

  @override
  String get shiguang_guide_step_19_title => '출석과 미션';

  @override
  String get shiguang_guide_step_19_body =>
      '출석이나 미션을 완료한 뒤 보상을 받으세요. 초기화와 인정 횟수는 이벤트 규칙을 따릅니다.';

  @override
  String get shiguang_guide_step_20_title => '이벤트 재화와 상점';

  @override
  String get shiguang_guide_step_20_body =>
      '이벤트 재화는 일반 꽃과 다를 수 있어요. 상점이 있다면 가격과 교환 한도를 확인하세요.';

  @override
  String get shiguang_guide_step_21_title => '한정 아이템 교환';

  @override
  String get shiguang_guide_step_21_body =>
      '잔액, 가격, 교환 한도와 마감일을 확인하세요. 아이템 사용 방법은 종류에 따라 달라요.';

  @override
  String get shiguang_guide_step_22_title => '캐릭터 설정 만들기';

  @override
  String get shiguang_guide_step_22_body =>
      '기본 정보, 성격, 배경, 이야기 도입과 첫 대사를 설정하세요. 명확한 설정은 일관성을 높여요.';

  @override
  String get shiguang_guide_step_23_title => '응답 형식 설정';

  @override
  String get shiguang_guide_step_23_body =>
      '고정 상태창과 표시 조건을 지정하세요. 여러 인물의 속마음은 한 사람당 한 줄 또는 원하는 형식으로 만들 수 있어요.';

  @override
  String get shiguang_guide_step_24_title => '공개 전 테스트';

  @override
  String get shiguang_guide_step_24_body =>
      '테스트 채팅으로 말투와 설정을 확인한 후 저장하거나 공개하세요. 권리가 있는 창작물과 자료만 공개하세요.';

  @override
  String get shiguang_guide_step_25_title => '세계 규칙 만들기';

  @override
  String get shiguang_guide_step_25_body =>
      '시대, 세계관의 규칙과 배경을 설정하세요. 공개 소개와 상세 설정의 용도는 달라요.';

  @override
  String get shiguang_guide_step_26_title => '인물과 NPC';

  @override
  String get shiguang_guide_step_26_body =>
      '인물 탭에서 주인공과 NPC를 만들고 이름, 성격, 관계를 명확히 설정하세요.';

  @override
  String get shiguang_guide_step_27_title => '이야기, 비밀, 상태창';

  @override
  String get shiguang_guide_step_27_body =>
      '도입, 첫 대사, 상태창과 비밀 챕터를 설정하세요. 조건부 비밀은 공개 소개에 넣지 말고 공개 범위를 확인하세요.';

  @override
  String get shiguang_guide_step_28_title => '장식과 컬렉션';

  @override
  String get shiguang_guide_step_28_body =>
      '프로필과 설정에서 개인정보, 테마, 보유 장식을 관리하세요. 채팅 배경과 컬렉션은 각 메뉴에서 설정할 수 있어요.';

  @override
  String get shiguang_guide_step_29_title => '가이드 다시 보기';

  @override
  String get shiguang_guide_step_29_body =>
      '설정 → 습광 가이드에서 언제든 다시 볼 수 있어요. 완료 기록은 삭제되지 않아요.';

  @override
  String get shiguang_guide_choose_chat => '캐릭터를 선택하고 채팅방에 들어가면 가이드가 이어집니다.';

  @override
  String get shiguang_guide_choose_world => '월드를 선택하고 이야기에 들어가면 가이드가 이어집니다.';

  @override
  String get shiguang_guide_choose_event =>
      '홈에서 진행 중인 이벤트를 열어 주세요. 진행 중인 이벤트가 없다면 시작 후 다시 시도해 주세요.';
}
