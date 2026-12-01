import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:image_picker/image_picker.dart'; // 為了 XFile
import 'package:lianlian_shiguang/l10n/generated/app_localizations.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:lianlian_shiguang/l10n/app_l10n.dart';

// ✨ 定義單張照片的資料結構
class CharacterPhoto {
  String imageUrl;
  XFile? localFile;
  int requiredAffection;
  String description;

  CharacterPhoto({
    required this.imageUrl,
    this.localFile,
    required this.requiredAffection,
    this.description = '',
  });

  Map<String, dynamic> toMap() {
    return {
      'url': imageUrl, // 為了相容 Firebase 的寫法，統一把 key 設為 url
      'req': requiredAffection,
      'desc': description,
    };
  }

  factory CharacterPhoto.fromMap(Map<String, dynamic> map) {
    return CharacterPhoto(
      imageUrl: map['url'] ?? map['imageUrl'] ?? '',
      requiredAffection: map['req'] ?? map['requiredAffection'] ?? 0,
      description: map['desc'] ?? map['description'] ?? '',
    );
  }

  factory CharacterPhoto.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>? ?? {};
    return CharacterPhoto.fromMap(data);
  }
}

// ✨ 定義單一顆「彩蛋 / 特殊劇情」的結構
class EasterEgg {
  final String id;
  final String keyword;
  final String title;
  final String teaser;
  final String contentPrompt;
  final String? setScene;

  EasterEgg({
    required this.id,
    required this.keyword,
    required this.title,
    required this.teaser,
    required this.contentPrompt,
    this.setScene,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'keyword': keyword,
      'title': title,
      'teaser': teaser,
      'contentPrompt': contentPrompt,
      'setScene': setScene,
    };
  }

  factory EasterEgg.fromMap(Map<String, dynamic> map) {
    return EasterEgg(
      id: map['id'] ?? DateTime.now().millisecondsSinceEpoch.toString(),
      keyword: map['keyword'] ?? '',
      title: map['title'] ?? '',
      teaser: map['teaser'] ?? '',
      contentPrompt: map['contentPrompt'] ?? '',
      setScene: map['setScene'],
    );
  }
}

// ✨ 完整的角色模型
class Character {
  final String id;
  final String name;
  final String avatarPath;
  final String bannerImagePath;
  final List<String> galleryPaths;
  final List<CharacterPhoto>? gallery;
  final String createdBy;
  final String worldSetting;
  final String worldLore;
  final String? storyModeFirstLine;
  final List<String>? identities;
  final DateTime createdAt;
  final String creatorName;
  final DateTime lastChatTime;
  final int playCount;
  final String age;
  final String occupation;
  final String birthday;
  final String height;
  final List<String> personalityTags;
  final String storySummary;
  final String initialStory;
  final String firstLine;
  final String background;
  final String coreCharacterSetting;
  final String detailedPersonality;
  final String customOutputFormat;
  final String creatorMessage;
  final String appearance;
  final String gender;
  bool isPublic;
  final String toneAndStyle;
  final String likes;
  final int likesCount;
  final String dislikes;
  final String secrets;
  final String initialRelationship;
  final String dialogueExamples;
  final String playerIdentity;
  final List<EasterEgg> easterEggs;
  final List<String> extraInfoItems;
  final String? contentLanguage;
  final String stageStranger;
  final String stageAcquaintance;
  final String stageIntimate;
  final String? voicePreviewUrl;
  final String socialInteraction;
  final String? voiceId;
  final List<String>? likedGifts;
  final List<String>? dislikedGifts;
  final double? voiceStability;
  final double? voiceStyle;
  final Map<String, String>? relationships;
  final List<Map<String, dynamic>> npcCharacters;
  final Map<String, dynamic>? translations;

  Character({
    required this.id,
    required this.name,
    required this.avatarPath,
    this.bannerImagePath = '',
    required this.galleryPaths,
    this.gallery,
    required this.createdBy,
    required this.worldSetting,
    this.worldLore = '',
    required this.createdAt,
    DateTime? lastChatTime,
    String? creatorName,
    required this.playCount,
    required this.age,
    required this.occupation,
    required this.birthday,
    required this.height,
    required this.personalityTags,
    required this.storySummary,
    required this.initialStory,
    required this.firstLine,
    required this.background,
    required this.appearance,
    required this.gender,
    required this.isPublic,
    this.coreCharacterSetting = '',
    this.detailedPersonality = '',
    this.customOutputFormat = '',
    this.creatorMessage = '',
    required this.toneAndStyle,
    required this.likes,
    required this.likesCount,
    required this.dislikes,
    required this.secrets,
    this.storyModeFirstLine,
    required this.initialRelationship,
    required this.dialogueExamples,
    this.easterEggs = const [],
    required this.extraInfoItems,
    this.contentLanguage,
    this.stageStranger = '',
    this.stageAcquaintance = '',
    this.stageIntimate = '',
    this.socialInteraction = '',
    this.playerIdentity = '',
    this.voiceId,
    this.voicePreviewUrl,
    this.likedGifts,
    this.identities,
    this.dislikedGifts,
    this.voiceStability,
    this.voiceStyle,
    this.translations,
    this.relationships,
    this.npcCharacters = const [],
  })  : this.lastChatTime =
      lastChatTime ?? DateTime.fromMillisecondsSinceEpoch(0),
        this.creatorName =
            creatorName ?? appL10n.character_to_map_message_creator;


  Map<String, dynamic>? translationForLocale(String localeKey) {
    final all = translations;
    if (all == null || all.isEmpty) return null;

    final direct = all[localeKey];
    if (direct is Map) {
      return Map<String, dynamic>.from(direct);
    }

    final normalized = localeKey.replaceAll('-', '_').toLowerCase();
    for (final entry in all.entries) {
      final key = entry.key.replaceAll('-', '_').toLowerCase();
      if (key == normalized && entry.value is Map) {
        return Map<String, dynamic>.from(entry.value as Map);
      }
    }

    return null;
  }

  String localizedText(
      String localeKey,
      String field,
      String originalValue,
      ) {
    final translated = translationForLocale(localeKey)?[field];
    final value = translated?.toString().trim() ?? '';
    return value.isNotEmpty ? value : originalValue;
  }

  List<String> localizedStringList(
      String localeKey,
      String field,
      List<String> originalValue,
      ) {
    final translated = translationForLocale(localeKey)?[field];

    if (translated is List) {
      final values = translated
          .map((item) => item.toString().trim())
          .where((item) => item.isNotEmpty)
          .toList();

      if (values.isNotEmpty) return values;
    }

    return originalValue;
  }

  // 舊版資料提升為核心設定時，一併保留語氣及社交互動。
  static String _resolveCoreCharacterSetting(Map<String, dynamic> data) {
    final core = (data['coreCharacterSetting']?.toString() ?? '').trim();
    if (core.isNotEmpty) return core;
    final detailed = (data['detailedPersonality']?.toString() ?? '').trim();
    final personality = detailed.isNotEmpty
        ? detailed
        : (data['personality']?.toString() ?? '').trim();
    final tone = (data['toneAndStyle']?.toString() ?? '').trim();
    final social = (data['socialInteraction']?.toString() ?? '').trim();
    return [
      if (personality.isNotEmpty) '角色性格與設定：\n$personality',
      if (tone.isNotEmpty) '說話語氣與風格：\n$tone',
      if (social.isNotEmpty) '社交與環境互動：\n$social',
    ].join('\n\n');
  }

  Character copyWith({
    String? initialStory,
    String? firstLine,
    String? coreCharacterSetting,
    String? worldSetting,
    String? worldLore,
    String? customOutputFormat,
    String? creatorMessage,
  }) {
    return Character(
      id: id,
      name: name,
      avatarPath: avatarPath,
      bannerImagePath: bannerImagePath,
      galleryPaths: galleryPaths,
      gallery: gallery,
      createdBy: createdBy,
      worldSetting:
      worldSetting ?? this.worldSetting,
      worldLore: worldLore ?? this.worldLore,
      createdAt: createdAt,
      lastChatTime: lastChatTime,
      creatorName: creatorName,
      playCount: playCount,
      age: age,
      occupation: occupation,
      birthday: birthday,
      height: height,
      personalityTags: personalityTags,
      storySummary: storySummary,

      // 測試時可使用尚未儲存的內容
      initialStory: initialStory ?? this.initialStory,
      firstLine: firstLine ?? this.firstLine,

      background: background,
      appearance: appearance,
      gender: gender,
      isPublic: isPublic,
      coreCharacterSetting:
      coreCharacterSetting ??
          this.coreCharacterSetting,
      detailedPersonality: detailedPersonality,
      customOutputFormat:
      customOutputFormat ??
          this.customOutputFormat,
      creatorMessage: creatorMessage ?? this.creatorMessage,
      toneAndStyle: toneAndStyle,
      likes: likes,
      likesCount: likesCount,
      dislikes: dislikes,
      secrets: secrets,
      storyModeFirstLine:
      firstLine ?? storyModeFirstLine,
      initialRelationship: initialRelationship,
      dialogueExamples: dialogueExamples,
      easterEggs: easterEggs,
      extraInfoItems: extraInfoItems,
      contentLanguage: contentLanguage,
      stageStranger: stageStranger,
      stageAcquaintance: stageAcquaintance,
      stageIntimate: stageIntimate,
      socialInteraction: socialInteraction,
      playerIdentity: playerIdentity,
      voiceId: voiceId,
      voicePreviewUrl: voicePreviewUrl,
      likedGifts: likedGifts,
      identities: identities,
      dislikedGifts: dislikedGifts,
      voiceStability: voiceStability,
      voiceStyle: voiceStyle,
      translations: translations,
      relationships: relationships,
      npcCharacters: npcCharacters,
    );
  }

  /// 推薦／列表頁使用的輕量版解析器。
  ///
  /// 只讀取角色主文件，不查詢 photos 子集合，也不呼叫
  /// Firebase Storage getDownloadURL()，避免角色清單產生 N+1 查詢。
  /// 需要完整相簿資料的頁面請繼續使用 fromFirestoreAsync()。
  static Character fromFirestoreLite(DocumentSnapshot doc) {
    final data =
        doc.data() as Map<String, dynamic>? ?? <String, dynamic>{};

    final eggsData = data['easterEggs'] as List<dynamic>?;
    final List<EasterEgg> eggs = eggsData == null
        ? <EasterEgg>[]
        : eggsData
        .whereType<Map>()
        .map(
          (e) => EasterEgg.fromMap(
        Map<String, dynamic>.from(e),
      ),
    )
        .toList();

    final List<CharacterPhoto> mainDocumentGallery = <CharacterPhoto>[];
    final rawGallery = data['gallery'];

    if (rawGallery is List) {
      for (final item in rawGallery) {
        if (item is Map) {
          mainDocumentGallery.add(
            CharacterPhoto.fromMap(
              Map<String, dynamic>.from(item),
            ),
          );
        }
      }
    }

    final galleryPaths = data['galleryPaths'] is List
        ? List<String>.from(
      (data['galleryPaths'] as List).map((e) => e.toString()),
    )
        : <String>[];

    String avatar = '';
    String? firstGalleryPath;

    for (final path in galleryPaths) {
      final trimmed = path.trim();
      if (trimmed.isNotEmpty) {
        firstGalleryPath = trimmed;
        break;
      }
    }

    if (firstGalleryPath != null) {
      avatar = firstGalleryPath;
    } else if (mainDocumentGallery.isNotEmpty &&
        mainDocumentGallery.first.imageUrl.trim().isNotEmpty) {
      avatar = mainDocumentGallery.first.imageUrl.trim();
    } else {
      avatar =
          (data['avatarPath'] ?? 'assets/images/blank_avatar.webp').toString();
    }

    return Character(
      id: doc.id,
      name: data['name'] ?? '',
      avatarPath: avatar,
      bannerImagePath: data['bannerImagePath']?.toString() ?? '',
      galleryPaths: galleryPaths,
      gallery: mainDocumentGallery,
      storyModeFirstLine:
      data['storyModeFirstLine'] ?? data['firstLine'] ?? '',
      createdBy: data['createdBy'] ?? '',
      createdAt:
      (data['createdAt'] as Timestamp? ?? Timestamp.now()).toDate(),
      playCount: data['playCount'] ?? 0,
      worldSetting:
      data['worldSetting']?.toString().trim().isNotEmpty == true
          ? data['worldSetting'].toString()
          : data['background']?.toString() ?? '',
      worldLore: data['worldLore']?.toString() ?? '',
      likesCount: data['likesCount'] ?? 0,
      age: data['age'] ?? '',
      occupation: data['occupation'] ?? '',
      identities: data['identities'] != null
          ? List<String>.from(data['identities'])
          : <String>[],
      birthday: data['birthday'] ?? '',
      height: data['height'] ?? '',
      personalityTags: data['personalityTags'] != null
          ? List<String>.from(data['personalityTags'])
          : <String>[],
      storySummary: data['storySummary'] ?? '',
      initialStory: data['story'] ?? '',
      firstLine: data['storyModeFirstLine'] ?? '',
      background: data['background'] ?? '',
      coreCharacterSetting:
      _resolveCoreCharacterSetting(data),
      detailedPersonality: data['detailedPersonality'] ?? '',
      customOutputFormat: data['customOutputFormat']?.toString() ?? '',
      creatorMessage: data['creatorMessage']?.toString() ?? '',
      appearance: data['appearance'] ?? '',
      gender: data['gender'] ?? '未選擇',
      isPublic: data['isPublic'] ?? true,
      toneAndStyle: data['toneAndStyle'] ?? '',
      likes: data['likes'] ?? '',
      dislikes: data['dislikes'] ?? '',
      likedGifts: data['likedGifts'] != null
          ? List<String>.from(data['likedGifts'])
          : <String>[],
      dislikedGifts: data['dislikedGifts'] != null
          ? List<String>.from(data['dislikedGifts'])
          : <String>[],
      secrets: data['secrets'] ?? '',
      initialRelationship: data['initialRelationship'] ?? '',
      dialogueExamples: data['dialogueExamples'] ?? '',
      easterEggs: eggs,
      creatorName: data['creatorName'] ?? '神祕創作者',
      extraInfoItems: data['extraInfoItems'] != null
          ? List<String>.from(data['extraInfoItems'])
          : <String>[],
      contentLanguage: data['content_language'],
      stageStranger: data['stageStranger'] ?? '',
      stageAcquaintance: data['stageAcquaintance'] ?? '',
      stageIntimate: data['stageIntimate'] ?? '',
      socialInteraction: data['socialInteraction'] ?? '',
      playerIdentity: data['playerIdentity'] ?? '',
      voiceId: data['voiceId'] ?? data['voice_id'],
      voiceStability: (data['voiceStability'] as num?)?.toDouble(),
      voiceStyle: (data['voiceStyle'] as num?)?.toDouble(),
      voicePreviewUrl:
      data['voice_preview_url'] ?? data['voicePreviewUrl'],
      translations: data['translations'] as Map<String, dynamic>?,
      relationships: data['relationships'] != null
          ? Map<String, String>.from(data['relationships'])
          : <String, String>{},
      npcCharacters: (data['npcCharacters'] as List<dynamic>?)
          ?.whereType<Map>()
          .map(
            (item) => Map<String, dynamic>.from(item),
      )
          .toList() ??
          <Map<String, dynamic>>[],
      lastChatTime: data['lastChatTime'] != null
          ? (data['lastChatTime'] as Timestamp).toDate()
          : null,
    );
  }

  static Future<Character> fromFirestoreAsync(DocumentSnapshot doc) async {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    // 1. 處理 EasterEggs
    var eggsData = data['easterEggs'] as List<dynamic>?;
    List<EasterEgg> eggs = [];
    if (eggsData != null) {
      eggs = eggsData.map((e) => EasterEgg.fromMap(e as Map<String, dynamic>)).toList();
    }

    // 2. ✨ 核心修正：處理相簿 (gallery) 與 子集合 photos
    List<CharacterPhoto> finalGallery = [];

    try {
      // 先嘗試從最新的 photos 子集合抓取
      final photosSnapshot = await doc.reference.collection('photos').orderBy('orderIndex').get();
      if (photosSnapshot.docs.isNotEmpty) {
        finalGallery = photosSnapshot.docs.map((p) => CharacterPhoto.fromFirestore(p)).toList();
      }
      // 如果子集合沒有，才退回使用主文件的 gallery 欄位 (相容舊資料)
      else if (data['gallery'] != null) {
        List rawList = data['gallery'] as List;
        finalGallery = await Future.wait(rawList.map((e) async {
          var photo = CharacterPhoto.fromMap(Map<String, dynamic>.from(e));
          if (photo.imageUrl.startsWith('gs://')) {
            try {
              photo.imageUrl = await FirebaseStorage.instance.refFromURL(photo.imageUrl).getDownloadURL();
            } catch (err) {
              print("相簿圖片網址轉換失敗: $err");
            }
          }
          return photo;
        }).toList());
      }
    } catch (e) {
      print("讀取相簿資料時發生錯誤: $e");
    }

    // 3. ✨ 核心修正：處理大頭貼 (avatarPath)
    // 優先使用相簿裡的第一張照片當作大頭貼，確保更新聲線時絕對不會跳回預設圖！
    String avatar = 'assets/images/blank_avatar.webp';
    if (finalGallery.isNotEmpty && finalGallery.first.imageUrl.isNotEmpty) {
      avatar = finalGallery.first.imageUrl;
    } else {
      // 若真的完全沒有相簿，才去讀舊的 avatarPath
      avatar = data['avatarPath'] ?? 'assets/images/blank_avatar.webp';
      if (avatar.startsWith('gs://')) {
        try {
          avatar = await FirebaseStorage.instance.refFromURL(avatar).getDownloadURL();
        } catch (e) {
          print("大頭貼網址轉換失敗: $e");
        }
      }
    }

    return Character(
      id: doc.id,
      name: data['name'] ?? '',
      avatarPath: avatar,         // ✨ 使用最新的防呆大頭貼
      bannerImagePath: data['bannerImagePath']?.toString() ?? '',
      gallery: finalGallery,      // ✨ 帶入正確讀取到的相簿陣列
      galleryPaths: List<String>.from(data['galleryPaths'] ?? []),
      storyModeFirstLine: data['storyModeFirstLine'] ?? data['firstLine'] ?? '',
      createdBy: data['createdBy'] ?? '',
      createdAt: (data['createdAt'] as Timestamp? ?? Timestamp.now()).toDate(),
      playCount: data['playCount'] ?? 0,
      worldSetting:
      data['worldSetting']?.toString().trim().isNotEmpty == true
          ? data['worldSetting'].toString()
          : data['background']?.toString() ?? '',
      worldLore: data['worldLore']?.toString() ?? '',
      likesCount: data['likesCount'] ?? 0,
      age: data['age'] ?? '',
      occupation: data['occupation'] ?? '',
      identities: data['identities'] != null ? List<String>.from(data['identities']) : [],
      birthday: data['birthday'] ?? '',
      height: data['height'] ?? '',
      personalityTags: List<String>.from(data['personalityTags'] ?? []),
      storySummary: data['storySummary'] ?? '',
      initialStory: data['story'] ?? '',
      firstLine: data['storyModeFirstLine'] ?? '',
      background: data['background'] ?? '',
      coreCharacterSetting:
      _resolveCoreCharacterSetting(data),
      detailedPersonality: data['detailedPersonality'] ?? '',
      customOutputFormat:
      data['customOutputFormat']?.toString() ?? '',
      creatorMessage: data['creatorMessage']?.toString() ?? '',
      appearance: data['appearance'] ?? '',
      gender: data['gender'] ?? '未選擇',
      isPublic: data['isPublic'] ?? true,
      toneAndStyle: data['toneAndStyle'] ?? '',
      likes: data['likes'] ?? '',
      dislikes: data['dislikes'] ?? '',
      likedGifts: data['likedGifts'] != null ? List<String>.from(data['likedGifts']) : [],
      dislikedGifts: data['dislikedGifts'] != null ? List<String>.from(data['dislikedGifts']) : [],
      secrets: data['secrets'] ?? '',
      initialRelationship: data['initialRelationship'] ?? '',
      dialogueExamples: data['dialogueExamples'] ?? '',
      easterEggs: eggs,
      creatorName: data['creatorName'] ?? '神祕創作者',
      extraInfoItems: List<String>.from(data['extraInfoItems'] ?? []),
      contentLanguage: data['content_language'],
      stageStranger: data['stageStranger'] ?? '',
      stageAcquaintance: data['stageAcquaintance'] ?? '',
      stageIntimate: data['stageIntimate'] ?? '',
      socialInteraction: data['socialInteraction'] ?? '',
      playerIdentity: data['playerIdentity'] ?? '',
      voiceId: data['voiceId'] ?? data['voice_id'],
      voiceStability: data['voiceStability']?.toDouble(),
      voiceStyle: data['voiceStyle']?.toDouble(),
      voicePreviewUrl: data['voice_preview_url'] ?? data['voicePreviewUrl'],
      translations: data['translations'] as Map<String, dynamic>?,
      relationships: data['relationships'] != null
          ? Map<String, String>.from(data['relationships'])
          : {},
      npcCharacters:
      (data['npcCharacters'] as List<dynamic>?)
          ?.map(
            (item) => Map<String, dynamic>.from(
          item as Map,
        ),
      )
          .toList() ??
          [],
      lastChatTime: data['lastChatTime'] != null ? (data['lastChatTime'] as Timestamp).toDate() : null,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'avatarPath': avatarPath,
      'bannerImagePath': bannerImagePath,
      'galleryPaths': galleryPaths,
      'gallery': gallery?.map((e) => e.toMap()).toList(),
      'createdBy': createdBy,
      'createdAt': createdAt,
      'creatorName': creatorName,
      'playCount': playCount,
      'age': age,
      'occupation': occupation,
      'identities': identities,
      'birthday': birthday,
      'height': height,
      'personalityTags': personalityTags,
      'storySummary': storySummary,
      'story': initialStory,
      'storyModeFirstLine': firstLine,
      'background': background,
      'coreCharacterSetting': coreCharacterSetting,
      'detailedPersonality': detailedPersonality,
      'customOutputFormat': customOutputFormat,
      'creatorMessage': creatorMessage,
      'worldSetting': worldSetting,
      'worldLore': worldLore,
      'appearance': appearance,
      'gender': gender,
      'isPublic': isPublic,
      'toneAndStyle': toneAndStyle,
      'likes': likes,
      'dislikes': dislikes,
      'likedGifts': likedGifts,
      'dislikedGifts': dislikedGifts,
      'secrets': secrets,
      'initialRelationship': initialRelationship,
      'dialogueExamples': dialogueExamples,
      'lastChatTime': Timestamp.fromDate(lastChatTime),
      'easterEggs': easterEggs.map((egg) => egg.toMap()).toList(),
      'extraInfoItems': extraInfoItems,
      'content_language': contentLanguage,
      'stageStranger': stageStranger,
      'stageAcquaintance': stageAcquaintance,
      'stageIntimate': stageIntimate,
      'socialInteraction': socialInteraction,
      'playerIdentity': playerIdentity,
      'voiceId': voiceId,
      'voice_preview_url': voicePreviewUrl,
      'voiceStability': voiceStability,
      'voiceStyle': voiceStyle,
      'relationships': relationships,
      'npcCharacters': npcCharacters,
      'translations': translations,
    };
  }
}
// ✨ 全域工具函式：當我們只有 ID，但需要一個「預載中」的角色物件時使用
Character getCharacterById(String id) {
  return Character(
    id: id,
    name: "正在讀取中...",
    avatarPath: "assets/images/blank_avatar.webp", // 使用妳定義的預設圖
    galleryPaths: [],
    gallery: [],
    createdBy: "system",
    createdAt: DateTime.now(),
    playCount: 0,
    likesCount: 0,
    age: "0",
    occupation: "未知",
    birthday: "...",
    height: "...",
    personalityTags: [],
    storySummary: appL10n.character_get_character_by_id_message_load_background_story,
    initialStory: appL10n.character_get_character_by_id_message_sync,
    firstLine: appL10n.character_get_character_by_id_message,
    background: appL10n.character_get_character_by_id_message_background,
    worldSetting: appL10n.character_get_character_by_id_message_load,
    coreCharacterSetting: appL10n.character_get_character_by_id_message_load_settings,
    detailedPersonality: appL10n.character_get_character_by_id_message_variant_b,
    appearance: appL10n.character_get_character_by_id_message_appearance,
    gender: "未知",
    isPublic: false,
    toneAndStyle: appL10n.character_get_character_by_id_message_variant_c,
    likes: "...",
    dislikes: appL10n.character_get_character_by_id_message_load_variant_b,
    secrets: "...",
    initialRelationship: appL10n.character_get_character_by_id_message_variant_d,
    dialogueExamples: appL10n.character_get_character_by_id_message_load_variant_c,
    extraInfoItems: [],
    // 以下為妳 model 裡的選填或預設欄位
    stageStranger: appL10n.character_get_character_by_id_message_variant_e,
    stageAcquaintance: appL10n.character_get_character_by_id_message_variant_f,
    stageIntimate: appL10n.character_get_character_by_id_message_variant_g,
    socialInteraction: "",
    playerIdentity: "",
    identities: [],
    likedGifts: [],
    dislikedGifts: [],
    relationships: {},
    npcCharacters: [],
  );
}